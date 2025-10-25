**Document Title** Specification of Core Test

**Document Change History**

• Removed [SWS\_CorTst\_01007]

• Changed [SWS\_CorTst\_00999] to

• Clean up of Error Classification chapter

• Changed Document Status from Final to

• Incorporated changes to support MCALMulticoreDistribution

• Incorporated changes to support MCALMulticoreDistribution (Draft)

published

• Minor corrections

5

1 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

[\[SWS\\_CorTst\\_NA\\_00999\]](#page-55-0)

• Artifact inclusion based on ArtifactAnalysis corrected.

• Editorial changes

• No content changes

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

**Document Identification No** 259

• Replaced Development Error Tracer with

• Removed Debugging Support section

• Correction of [CorTst\\_Init](#page-24-0) prototype

• Debugging support marked as obsolete

• CORTST\_E\_CORE\_FAILURE extended production error formalization, including

[CorTst\\_GetCurrentStatus](#page-28-0)

• Removed chapter(s) on change

• Updated document for Extended

• Alignment to official naming in other

• Clarification of some requirements.

• Removed redundant and useless

[\[SWS\\_CorTst\\_00067\]](#page-32-0)

• Editorial changes

documentation

Production Errors

Autosar documents

• Typos correction.

requirements.

5

2 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

document

• Removed timing attribute of required

• Alignment to new SWS\_BSWGeneral

• Added [CorTst\\_ConfigType](#page-20-0) and

Default Error Tracer

• Removed Variants section

[CorTst\\_ResultType](#page-22-0)

• Minor corrections

healing.

• Correction of

prototype

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Added new requirements for

configuration and error detection.

• Clarification of some requirements.

• Removed obsolete requirements.

• Removed unsued types.

• Added new configuration parameters.

• Improvement of static error detection.

4

Administration • Initial release

3 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-14-0) 15

[7.1 General Behavior](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Background & Rationale](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Error Classification](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Development Errors](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Runtime Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Production Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.4 Extended Production Errors](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [7.2.4.1 CORTST\\_E\\_CORE\\_FAILURE](#page-18-1) . . . . . . . . . . . . . 19

[7.3 General Requirements](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Security Events](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[8.1 Imported types](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 CorTst\\_ConfigType](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 CorTst\\_CsumSignatureType](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [8.2.3 CorTst\\_CsumSignatureBgndType](#page-21-1) . . . . . . . . . . . . . . . . 22 [8.2.4 CorTst\\_ErrOkType](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.5 CorTst\\_ResultType](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.6 CorTst\\_StateType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.7 CorTst\\_TestIdFgndType](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [8.3 Function definitions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.1 CorTst\\_Init](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.2 CorTst\\_DeInit](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.3 CorTst\\_Abort](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[8 API specification](#page-20-1) 21

5 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Applicability to safety related environments](#page-9-3) . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3.4 CorTst\\_GetState](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.5 CorTst\\_GetCurrentStatus](#page-28-1) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.6 CorTst\\_GetSignature](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.7 CorTst\\_GetFgndSignature](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30 [8.3.8 CorTst\\_Start](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.9 CorTst\\_GetVersionInfo](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [8.4 Callback notifications](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.5 Scheduled functions](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6 Expected interfaces](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.6.1 Mandatory interfaces](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.6.2 Optional interfaces](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.6.3 Configurable interfaces](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36

[9 Sequence diagrams](#page-36-0) 37

[10 Configuration specification](#page-39-0) 40

[A Not applicable requirements](#page-55-1) 56

6 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

[10.1 How to read this chapter](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.2 Containers and configuration parameters](#page-39-2) . . . . . . . . . . . . . . . . . . 40 [10.2.1 CorTst](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.2.2 CorTstGeneral](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.3 CorTstSelect](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2.4 CorTstBackgroundConfigSet](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [10.2.5 CorTstForegroundConfigSet](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [10.2.6 CorTstConfigApiServices](#page-50-0) . . . . . . . . . . . . . . . . . . . . . 51 [10.2.7 CorTstDemEventParameterRefs](#page-53-0) . . . . . . . . . . . . . . . . . 54 [10.3 Published Information](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[9.1 Initialization](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.2 Deinitialization](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3 Background Test](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.3.1 Test Result Calculation within Core Test Module](#page-37-1) . . . . . . . . 38 [9.3.2 Core Test Signature provided to Calling Entity](#page-38-0) . . . . . . . . . 39

<span id="page-6-0"></span>**1 Introduction and functional overview**

uations of an ECU or during ECU application runtime.

or synchronous.

This specification specifies the functionality, API and configuration of the AUTOSAR Basic Software module called Core Test Driver. This specification is applicable to drivers for all kind of cores regardless if the driver is executing during power-on sit-

The Core Test Driver provides services for configuring, starting, polling, terminating and notifying the application about Core Test results. It also provides services for returning test results in a predefined way. Furthermore it provides several tests to verify dedicated core functionality like e.g. general purpose registers or Arithmetical and Logical Unit (ALU). It is assumed that every tested core hardware functionality can be exclusively accessed for testing purposes. It is up to the user of Core Test Driver API to choose suitable test combination and a scheduled execution order to fulfill the safety requirements of the system. The behaviour of those services is asynchronous

A Core Test driver accesses the microcontroller core directly without any intermediate

7 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

software layers and is located in the Microcontroller Abstraction Layer (MCAL).

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

*Abbreviation / Acronym: Description:*

MCU Microcontroller Unit BIST Built in Self Test IRQ Interrupt Request

L1 1

L2 2

Partial test

to be known.

(orange block in Figure3)

module that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

st level memory

nd level memory

CSUM/Checksum/signature A numerical representation of the result of a test execution. Background test Background test is called periodically by a SW-scheduler/RTOS.

Foreground test A foreground test is a synchronous test and shall not be interrupted. It is called via user application calls.

'Golden (Ref.) Value' Reference value used for comparison (e.g. Checksum/Signature) to a previously computed test result value.

Resource A 'hardware resource' is the smallest unit (instance) that can be selected by a

Caller/calling entity The caller/calling entity is located on a higher AUTOSAR or ISO layer [\[2\]](#page-8-4). It is the

Test Interval Id Identifier of a test interval, which shall be incremented by each start of a new test

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

8 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

test interval CoreTest test Interval: the sum of all the partial tests (executed in background

CORETest driver user. It can be tested in one or several atomic sequences. It is a core internal unit which executes a unique functionality (e.g. IRQ-controller).

A partial test is defined as the test of one or more 'hardware resources'. (A partial test is interruptible because it is executed in background mode).

mode) on the hardware resources that are configured to make one complete

Atomic sequence/ atomic piece An atomic sequence is a piece of test which shall not be interrupted.

Core A CPU plus closely located functional resources

'Good Case' The execution finished without reporting an error

External device A physical external entity; e.g. a second microcontroller

Entity/unit Hardware functionality inside the core (e.g. CPU, MMU etc.)

Core test.

interval.

user of the API call.

MCAL Microcomputer Abstraction Layer DEM Diagnostic Event Manager DET Default Error Tracer CPU Central Processing Unit MPU Memory Protection Unit

The glossary below includes acronyms and abbreviations relevant to the CoreTest

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-4"></span>[2] Layered Software Architecture

<span id="page-8-6"></span>[4] Requirements on Core Test

AUTOSAR\_CP\_RS\_CoreTest

<span id="page-8-8"></span>[6] General Requirements on SPAL

<span id="page-8-2"></span>**3.2 Related specification**

quired specification for CoreTest.

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

General], which is also valid for CoreTest.

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-8-5"></span>[3] General Specification of Basic Software Modules

<span id="page-8-7"></span>[5] General Requirements on Basic Software Modules

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-9-0"></span>**4 Constraints and assumptions**

A Core test module implementation might be limited to be executed during powerup/start-up time where core resources are not shared among different active AU-TOSAR related software tasks or hardware-entities (e.g. IRQ-controller, DMA, Cache,

might be limited to test resources which are not shared during runtime software execution (e.g. ALU and CPU-registers). This is overall automotive system architecture

There must be a managing entity or architecture available who manages tasks like 'hardware-resource-access-managing' due to the inability of a MCAL-driver to handle

This module can be used within safety related systems if the upper layer software

and the Core Test module implementation is embedded into a system safety architec-

10 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

dependent and cannot be covered in a MCAL Core Test SWS specification.

<span id="page-9-1"></span>**4.1 Limitations**

-**OR**-

MMU/MPU and MemoryIF)

such tasks on its own.

No restrictions.

ture concept.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

• Checksum/signature protection

<span id="page-9-3"></span>**4.3 Applicability to safety related environments**

provides mechanisms to handle the Core Test API results by:

• Checking Core Test code integrity before using it

• External decision execution of Core Test results

• Redundant storage of Checksum/signature

<span id="page-10-0"></span>**5 Dependencies to other modules**

The CoreTest module depends on the following modules:

*Upstream requirements:* [SRS\\_BSW\\_00164,](#page-11-1) [SRS\\_CoreTst\\_14105](#page-12-0)

and even on a silicon revision.

working core clock domain.

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-3"></span>**[SWS\_CorTst\_00002]**

<span id="page-10-2"></span>**5.1.1 Code file structure**

• BSW scheduler is required to trigger main function in background mode

The Core Test library module and/or source code module is dependent on the microcontroller platform and therefore on the silicon manufacturers hardware implementation

The Core Test library module and/or source code module is dependent on an actively

dThe Core Test module shall provide interrupt service routines for test purposes only.c

11 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-14"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-11-13"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-11-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

modules

<span id="page-11-1"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-11-6"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-11-12"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

types

<span id="page-11-7"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-11-10"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

information

<span id="page-11-5"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-11-16"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-11-11"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-11-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-11-17"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-11-18"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-11-15"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

have parameters

The following tables reference the requirements specified in [\[4\]](#page-8-6), [\[5\]](#page-8-7) and [\[6\]](#page-8-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_CorTst\\_00112\]](#page-31-1)

[\[SWS\\_CorTst\\_00112\]](#page-31-1)

[\[SWS\\_CorTst\\_00002\]](#page-10-3)

[\[SWS\\_CorTst\\_00027\]](#page-20-5)

[\[SWS\\_CorTst\\_00161\]](#page-31-2)

[\[SWS\\_CorTst\\_00039\]](#page-23-3)

[\[SWS\\_CorTst\\_00183\]](#page-34-4)

[\[SWS\\_CorTst\\_00064\]](#page-30-1)

[\[SWS\\_CorTst\\_00040\]](#page-24-2)

[\[SWS\\_CorTst\\_00076\]](#page-35-1)

[\[SWS\\_CorTst\\_00076\]](#page-35-1)

[\[SWS\\_CorTst\\_00183\]](#page-34-4)

[\[SWS\\_CorTst\\_00040\]](#page-24-2) [\[SWS\\_CorTst\\_00041\]](#page-24-3)

[\[SWS\\_CorTst\\_00037\]](#page-21-2) [\[SWS\\_CorTst\\_00038\]](#page-22-3)

[\[SWS\\_CorTst\\_00045\]](#page-25-1) [\[SWS\\_CorTst\\_00046\]](#page-25-2)

[\[SWS\\_CorTst\\_00154\]](#page-31-3) [\[SWS\\_CorTst\\_00155\]](#page-33-0) [\[SWS\\_CorTst\\_00177\]](#page-34-3) [\[SWS\\_CorTst\\_01000\]](#page-18-2) [\[SWS\\_CorTst\\_01001\]](#page-31-4) [\[SWS\\_CorTst\\_01002\]](#page-33-1)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

version and identification information

pre-processor check of the versions of all imported include files

service routines shall be done by the Operating System, complex drivers or

Modules shall use only AUTOSAR data types instead of native C data

Modules shall check passed API

<span id="page-11-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_CorTst\\_00016\]](#page-17-3)

strictly separate error and status

<span id="page-11-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_CorTst\\_00016\]](#page-17-3)

Modules shall allow the enabling/ disabling of detection and reporting of

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

Modules shall not return specific development error codes via the API

<span id="page-11-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_CorTst\\_00016\]](#page-17-3) [\[SWS\\_CorTst\\_01000\]](#page-18-2)

5

12 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

development errors.

parameters for validity

able to initialize variables and hardware in a separate initialization

4

<span id="page-12-16"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_CorTst\\_00040\]](#page-24-2) [\[SWS\\_CorTst\\_00044\]](#page-25-3)

[\[SWS\\_CorTst\\_01000\]](#page-18-2)

[\[SWS\\_CorTst\\_00112\]](#page-31-1)

[\[SWS\\_CorTst\\_01004\]](#page-24-4)

[\[SWS\\_CorTst\\_01002\]](#page-33-1)

[\[SWS\\_CorTst\\_00067\]](#page-32-0)

[\[SWS\\_CorTst\\_01002\]](#page-33-1)

[\[SWS\\_CorTst\\_01002\]](#page-33-1)

[\[SWS\\_CorTst\\_00011\]](#page-14-5)

[\[SWS\\_CorTst\\_00012\]](#page-14-6)

[\[SWS\\_CorTst\\_00013\]](#page-14-7)

[\[SWS\\_CorTst\\_00014\]](#page-15-0)

[\[SWS\\_CorTst\\_00144\]](#page-15-1)

[\[SWS\\_CorTst\\_00176\]](#page-21-3)

[\[SWS\\_CorTst\\_00112\]](#page-31-1) [\[SWS\\_CorTst\\_00118\]](#page-32-3)

[\[SWS\\_CorTst\\_00154\]](#page-31-3) [\[SWS\\_CorTst\\_00155\]](#page-33-0) [\[SWS\\_CorTst\\_01001\]](#page-31-4) [\[SWS\\_CorTst\\_01002\]](#page-33-1)

[\[SWS\\_CorTst\\_00040\]](#page-24-2) [\[SWS\\_CorTst\\_01003\]](#page-20-6)

[\[SWS\\_CorTst\\_00154\]](#page-31-3) [\[SWS\\_CorTst\\_00155\]](#page-33-0) [\[SWS\\_CorTst\\_01000\]](#page-18-2) [\[SWS\\_CorTst\\_01001\]](#page-31-4)

[\[SWS\\_CorTst\\_00154\]](#page-31-3) [\[SWS\\_CorTst\\_00155\]](#page-33-0) [\[SWS\\_CorTst\\_01000\]](#page-18-2) [\[SWS\\_CorTst\\_01001\]](#page-31-4)

[\[SWS\\_CorTst\\_00154\]](#page-31-3) [\[SWS\\_CorTst\\_00155\]](#page-33-0) [\[SWS\\_CorTst\\_01000\]](#page-18-2) [\[SWS\\_CorTst\\_01001\]](#page-31-4)

[\[SWS\\_CorTst\\_00002\]](#page-10-3) [\[SWS\\_CorTst\\_00009\]](#page-14-3)

[\[SWS\\_CorTst\\_00064\]](#page-30-1) [\[SWS\\_CorTst\\_00067\]](#page-32-0)

[\[SWS\\_CorTst\\_00064\]](#page-30-1) [\[SWS\\_CorTst\\_00160\]](#page-23-4)

[\[SWS\\_CorTst\\_00067\]](#page-32-0) [\[SWS\\_CorTst\\_00144\]](#page-15-1)

[\[SWS\\_CorTst\\_00057\]](#page-28-3) [\[SWS\\_CorTst\\_00060\]](#page-29-1)

[\[SWS\\_CorTst\\_00057\]](#page-28-3) [\[SWS\\_CorTst\\_00058\]](#page-29-2) [\[SWS\\_CorTst\\_00060\]](#page-29-1) [\[SWS\\_CorTst\\_00061\]](#page-30-2)

**Requirement Description Satisfied by**

detecting an error

implementation

configuration and conditions for

function to read out the version information of a dedicated module

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

information is done within the Dem

allowed to be called from task bodies provided by the BSW Scheduler

production errors and extended

<span id="page-12-1"></span>**[SRS\_CoreTst\_14104]** Core Register Test Shall Be Available [\[SWS\\_CorTst\\_00008\]](#page-14-2)

Detection Tests Shall Be Available

<span id="page-12-2"></span>**[SRS\_CoreTst\_14106]** Core ALU Test Shall Be Available [\[SWS\\_CorTst\\_00010\]](#page-14-4)

(MMU/MPU) Test Shall Be Available

Select Which Component Shall Be

returns a checksum/signature as test

5

13 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-12-10"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-12-19"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-18"></span>**[SRS\_BSW\_00409]** All production code error ID symbols

the API

<span id="page-12-13"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-12-9"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-12-21"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-12-11"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

production errors

<span id="page-12-12"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-12-0"></span>**[SRS\_CoreTst\_14105]** Core Interrupt and Exception

<span id="page-12-3"></span>**[SRS\_CoreTst\_14107]** Core Address Generator Test Shall Be Available

<span id="page-12-4"></span>**[SRS\_CoreTst\_14108]** Core Memory Interfaces Test Shall Be Available

<span id="page-12-6"></span>**[SRS\_CoreTst\_14110]** Cache Controller Test Shall Be Available

<span id="page-12-7"></span>**[SRS\_CoreTst\_14112]** There Shall Be a Single API for the

<span id="page-12-15"></span>**[SRS\_CoreTst\_14113]** The API Shall Have a Parameter to

Tested

<span id="page-12-8"></span>**[SRS\_CoreTst\_14114]** A Main Function for the Core Test

<span id="page-12-17"></span>**[SRS\_CoreTst\_14115]** Test Metrics Shall Be Available to Caller

<span id="page-12-14"></span>**[SRS\_CoreTst\_14116]** A Service shall be provided which

result

Core Test Service

Shall Be Available

<span id="page-12-5"></span>**[SRS\_CoreTst\_14109]** Memory Management/Protection Unit

<span id="page-12-20"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

[\[SWS\\_CorTst\\_00016\]](#page-17-3) [\[SWS\\_CorTst\\_00021\]](#page-17-4)

[\[SWS\\_CorTst\\_00053\]](#page-27-1) [\[SWS\\_CorTst\\_00054\]](#page-27-2)

[\[SWS\\_CorTst\\_00076\]](#page-35-1) [\[SWS\\_CorTst\\_00077\]](#page-35-2)

[\[SWS\\_CorTst\\_00048\]](#page-26-1) [\[SWS\\_CorTst\\_00050\]](#page-26-2)

[\[SWS\\_CorTst\\_00055\]](#page-28-4) [\[SWS\\_CorTst\\_00056\]](#page-28-5)

[\[SWS\\_CorTst\\_00137\]](#page-15-2) [\[SWS\\_CorTst\\_00139\]](#page-33-2)

[\[SWS\\_CorTst\\_00041\]](#page-24-3) [\[SWS\\_CorTst\\_00179\]](#page-24-5)

[\[SWS\\_CorTst\\_00026\]](#page-19-2)

[\[SWS\\_CorTst\\_01005\]](#page-22-4)

[\[SWS\\_CorTst\\_00077\]](#page-35-2)

[\[SWS\\_CorTst\\_00179\]](#page-24-5)

[\[SWS\\_CorTst\\_00045\]](#page-25-1)

4

**Table 6.1: Requirements Tracing**

14 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Requirement Description Satisfied by**

shall be provided to the user

Original State of tested Entity

AUTOSAR Basic Software shall implement notification mechanisms of

drivers and handlers

interface for initialization

the configured resources

interface for de-initialization

returns a Pass/Fail Status Representation as a test result

<span id="page-13-1"></span>**[SRS\_CoreTst\_14117]** Faults Shall Be Treated as Production Errors

<span id="page-13-8"></span>**[SRS\_CoreTst\_14118]** The results of the Core test module

<span id="page-13-9"></span>**[SRS\_CoreTst\_14119]** A Notification of Completion Shall Be Provided

Running Test

<span id="page-13-7"></span>**[SRS\_CoreTst\_14126]** It Shall Be Possible to Cancel a

<span id="page-13-2"></span>**[SRS\_CoreTst\_14130]** Destructive Test Shall Restore

<span id="page-13-10"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-13-3"></span>**[SRS\_CoreTst\_14131]** A Service shall be provided which

<span id="page-13-0"></span>**[SRS\_CoreTst\_14133]** Each Core Test interval shall have an identifier

<span id="page-13-4"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-13-5"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

<span id="page-13-6"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

<span id="page-14-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_CoreTst\\_14104](#page-12-1)

*Upstream requirements:* [SRS\\_CoreTst\\_14105](#page-12-0)

*Upstream requirements:* [SRS\\_CoreTst\\_14106](#page-12-2)

*Upstream requirements:* [SRS\\_CoreTst\\_14107](#page-12-3)

*Upstream requirements:* [SRS\\_CoreTst\\_14108](#page-12-4)

HW documentation e.g. HW safety manual.

*Upstream requirements:* [SRS\\_CoreTst\\_14109](#page-12-5)

dCore Test shall provide a procedure to test all CPU registers.c

exceptions or by a dedicated hardware unit built in silicon.c

dThe Core Test shall provide an address generation test.c

dThe Core Test shall provide an Arithmetic and Logical Unit (ALU) test.c

dThe Core Test shall provide an Interrupt Controller and Exception detection test. Especially the detection of an interrupt itself and a branch to a valid interrupt service address shall be part of the test. It is regardless if the test is triggered by software

dThe Core Test shall provide a core memory interface test. This explicitly excludes tests on memory locations themselves which are connected external to a core itself or

**Note:** Details of the required tests to be executed are provided in the corresponding

dThe Core Test shall provide a memory protection unit test (MPU). This is valid even if

15 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

a Memory Management Unit (MMU) executes MPU functionality.c

<span id="page-14-1"></span>**7.1 General Behavior**

<span id="page-14-2"></span>**[SWS\_CorTst\_00008]**

<span id="page-14-3"></span>**[SWS\_CorTst\_00009]**

<span id="page-14-4"></span>**[SWS\_CorTst\_00010]**

<span id="page-14-5"></span>**[SWS\_CorTst\_00011]**

<span id="page-14-6"></span>**[SWS\_CorTst\_00012]**

reside internal in a core.c

<span id="page-14-7"></span>**[SWS\_CorTst\_00013]**

<span id="page-15-0"></span>**[SWS\_CorTst\_00014]**

<span id="page-15-2"></span>**[SWS\_CorTst\_00137]**

<span id="page-15-1"></span>**[SWS\_CorTst\_00144]**

<span id="page-15-3"></span>**[SWS\_CorTst\_00153]** d

stm CorTst

CorTst\_Abort()

mode.c

c

*Upstream requirements:* [SRS\\_CoreTst\\_14110](#page-12-6)

*Upstream requirements:* [SRS\\_CoreTst\\_14133](#page-13-0)

start of a new test interval in background mode.c

appropriate cache entry representation shall be tested.c

*Upstream requirements:* [SRS\\_CoreTst\\_14112,](#page-12-7) [SRS\\_CoreTst\\_14114](#page-12-8)

Reset

CorTst\_DeInit()

described states are driver states in background operation mode only.

dThe Core Test shall provide a Cache Controller Test. Especially the coherency and consistency between data or instructions located in memory outside the core and its

dEach Core Test Interval shall have an Identifier, which shall be incremented by each

dCore Test module shall provide test execution services in background and foreground

Core Test states in background mode are described in [\[SWS\\_CorTst\\_00153\]](#page-15-3). The

CORTST\_UNINT CORTST\_INIT

CorTst\_DeInit() CorTst\_Init()

CORTST\_ABORT CORTST\_RUNNING\_BGND

CorTst\_Abort()

**[SWS\_CorTst\_00145]** dCore Test is structured in partial tests (sets of hardware re-

16 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

source test) which can be interrupted by a higher priority task.c

CorTst\_Abort()

Test completed

autostart

**Figure 7.1: Background Test: Scheduling of Core Test (CorTst)**

The following picture shows how [CorTst\\_MainFunction](#page-32-4) is called by the scheduler,

**Figure 7.2: MainFunction called by scheduler**

As described in [\[4\]](#page-8-6), the Core Test is focused on testing the core, which includes the

Due to complexity of a core implementation, a very deep knowledge of the core structure is a prerequisite to implement a Core Test. Therefore, it is assumed that a silicon manufacturer is the right entity to implement a Core Test by using an AUTOSAR API

Furthermore, it is assumed that a Core Test implementation may rarely be given away as a plain source code module from the silicon manufacturer to avoid IP draining.

Section "Error Handling" of the document [\[3\]](#page-8-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it

17 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

CPU and locally coupled units like e.g. MMU/MPU and Interrupt controller.

and provides the test as a library to user or application implementer.

<span id="page-16-0"></span>**7.1.1 Background & Rationale**

<span id="page-16-1"></span>**7.2 Error Classification**

Each partial test is made up of atomic sequences which cannot be interrupted.

and how it can be interrupted between atomic pieces by higher priority tasks.

constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

dExcept faults detected inside the CPU itself (e.g.ALU, MAC, etc.), which cannot be reliably reported by software. The errors that cannot be reliably reported by the

Dem\_SetEventStatus API shall be documented by the implementer.c

<span id="page-17-3"></span>**[SWS\_CorTst\_00016] Definiton of development errors in module CorTst**

[CoreTst\\_14117](#page-13-1)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-11-2) [SRS\\_BSW\\_00385,](#page-11-3) [SRS\\_BSW\\_00327,](#page-11-4) [SRS\\_-](#page-13-1)

*Type of error Related error code Error value* A particular API is called in an unexpected state CORTST\_E\_STATUS\_FAILURE 0x01 API service called with wrong parameter range CORTST\_E\_PARAM\_INVALID 0x11 API called without Core Test initialization CORTST\_E\_UNINIT 0x20

18 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-17-8"></span><span id="page-17-7"></span><span id="page-17-6"></span><span id="page-17-5"></span>CORTST\_E\_ALREADY\_INITIALIZED 0x23

<span id="page-17-9"></span>CORTST\_E\_PARAM\_POINTER 0x24

BSW modules.

<span id="page-17-4"></span>**[SWS\_CorTst\_00021]**

<span id="page-17-0"></span>**7.2.1 Development Errors**

API service CorTst\_Init() called again without a

API service called with a NULL pointer for CorTst\_ GetVersionInfo() and CorTst\_GetCurrentStatus()

CorTst\_DeInit() inbetween

<span id="page-17-1"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-17-2"></span>**7.2.3 Production Errors**

There are no production errors.

d

c

the respective subsections below.

*Upstream requirements:* [SRS\\_CoreTst\\_14117](#page-13-1)

<span id="page-18-0"></span>**7.2.4 Extended Production Errors**

<span id="page-18-2"></span>**[SWS\_CorTst\_01000]**

*Detection Criteria:*

*Secondary Parameters:*

c

d

<span id="page-18-1"></span>**7.2.4.1 CORTST\_E\_CORE\_FAILURE**

*Error Name:* CORTST\_E\_CORE\_FAILURE

<span id="page-18-3"></span>a core.

*Short Description:* Core failure during tests

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-11-5) [SRS\\_BSW\\_00422,](#page-12-9) [SRS\\_BSW\\_00385,](#page-11-3) [SRS\\_BSW\\_-](#page-12-10) [00386,](#page-12-10) [SRS\\_BSW\\_00466,](#page-12-11) [SRS\\_BSW\\_00469](#page-12-12)

*Long Description:* This error indicates that the CorTst module detected a failure in

*Time Required:* The time required to detect a failure depends on the frequency

19 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

[\[ECUC\\_CorTst\\_00125\]](#page-39-4)).

failures.

*Monitor Frequency:* Continuous

Fail PREFAILED is reported when [CorTst\\_Start](#page-30-3) or

Pass PREPASSED is reported when [CorTst\\_Start](#page-30-3)

See [\[SWS\\_CorTst\\_01001\]](#page-31-4) and

The PREPASSED and PREFAILED detection is always active. However PREFAILED status may not be reported if the core is not in a state where errors can reliably be reported by software.

of the [CorTst\\_Start](#page-30-3) or [CorTst\\_MainFunction](#page-32-4) invocation

The time required to recover from a failure may be longer as transient hardware failures from a core should be considered as

[\[SWS\\_CorTst\\_01002\]](#page-33-1).

See [\[SWS\\_CorTst\\_00154\]](#page-31-3) and [\[SWS\\_CorTst\\_00155\]](#page-33-0).

and the number of foreground or background tests (see

See [\[SWS\\_CorTst\\_00154\]](#page-31-3), [\[SWS\\_CorTst\\_00155\]](#page-33-0), [\[SWS\\_CorTst\\_01001\]](#page-31-4) and [\[SWS\\_CorTst\\_01002\]](#page-33-1).

core test without detecting an error.

See [\[SWS\\_CorTst\\_00154\]](#page-31-3), [\[SWS\\_CorTst\\_00155\]](#page-33-0).

[CorTst\\_MainFunction](#page-32-4) detect a core failure.

or [CorTst\\_MainFunction](#page-32-4) could complete a

<span id="page-19-0"></span>**7.3 General Requirements**

coverage achievements of a Core Test implementation.c

*Upstream requirements:* [SRS\\_CoreTst\\_14130](#page-13-2)

status before returning to calling service.c

The module does not report security events.

runtime.c

<span id="page-19-2"></span>**[SWS\_CorTst\_00026]**

<span id="page-19-1"></span>**7.4 Security Events**

**[SWS\_CorTst\_00023]** dDue to the fact that Core Test is a MCAL driver module with no knowledge about the hardware/software system architecture, the tested entities and resources (e.g. ALU) shall be exclusively available prior start of test execution during

**[SWS\_CorTst\_00024]** dThe Core Test implementer shall give an indication on the fault

dThe Core Test shall be nondestructive to the tested entity. If Core Test modifies an entity setup, values, settings or selections on its own, it has to restore previous entity

20 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-20-1"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00304](#page-11-6)

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

In this chapter all types included from the following files are listed.

<span id="page-20-5"></span>**[SWS\_CorTst\_00027] Definition of imported datatypes of module CorTst**

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-20-6"></span>**[SWS\_CorTst\_01003] Definition of datatype CorTst\_ConfigType**

21 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-20-2"></span>**8.1 Imported types**

<span id="page-20-3"></span>**8.2 Type definitions**

<span id="page-20-4"></span>**8.2.1 CorTst\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-13)

<span id="page-20-0"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the CorTst module.

*Name* CorTst\_ConfigType

*Kind* Structure

*Available via* CorTst.h

d

c

d

c

*Elements*

<span id="page-21-0"></span>**8.2.2 CorTst\_CsumSignatureType**

*Upstream requirements:* [SRS\\_BSW\\_00331](#page-11-7)

*Name* CorTst\_CsumSignatureType

*Kind* Type

*Available via* CorTst.h

*Kind* Structure

*Available via* CorTst.h

*Derived from*

d

c

d

c

*Elements*

<span id="page-21-2"></span>**[SWS\_CorTst\_00037] Definition of datatype CorTst\_CsumSignatureType**

*Range* 16..32 bit – Size depends on target platform. *Description* This is the type of the Core Test return value if a checksum/signature is returned from API to the

<span id="page-21-3"></span>**[SWS\_CorTst\_00176] Definition of datatype CorTst\_CsumSignatureBgndType**

<span id="page-21-5"></span>*Basetype Variation*

uint16 –

uint32 –

caller of the API.

<span id="page-21-1"></span>**8.2.3 CorTst\_CsumSignatureBgndType**

*Upstream requirements:* [SRS\\_CoreTst\\_14116](#page-12-14)

*Name* CorTst\_CsumSignatureBgndType

implementation specifc

*Description* Type for test signature in background mode

*Type* uint8, uint16, uint 32

*Type* uint8, uint16, uint32

0..<CorTstTestIntervalId EndValue>

*Comment* Implementation specific type

<span id="page-21-4"></span>test interval.

22 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Comment* value of CorTstTestIntervalId, which is incremented by each start of a

<span id="page-22-1"></span>**8.2.4 CorTst\_ErrOkType**

d

c

d

c

*Range*

*Elements*

*Upstream requirements:* [SRS\\_BSW\\_00331](#page-11-7)

returnvalue

*Name* CorTst\_ErrOkType

*Kind* Structure

*Available via* CorTst.h

shall have value zero per default.c

*Upstream requirements:* [SRS\\_CoreTst\\_14131](#page-13-3)

<span id="page-22-2"></span>**8.2.5 CorTst\_ResultType**

*Name* CorTst\_ResultType *Kind* Enumeration

*Available via* CorTst.h

<span id="page-22-3"></span>**[SWS\_CorTst\_00038] Definition of datatype CorTst\_ErrOkType**

<span id="page-22-5"></span>0..<CorTstTestIntervalId EndValue>

*Type* uint8, uint16, uint32

*Type* [CorTst\\_ResultType](#page-22-0)

<span id="page-22-4"></span>**[SWS\_CorTst\_01005] Definition of datatype CorTst\_ResultType**

test interval.

(default) *Description* This is the type of the Core Test test return if a status is retuned from API to the caller of the API.

**[SWS\_CorTst\_00138]** dFor the type [CorTst\\_ErrOkType](#page-22-5), the enumeration value [CORTST\\_E\\_NOT\\_TESTED](#page-22-6) shall be the default value after a reset. CorTstTestIntervalId

*Comment* value of CorTstTestIntervalId, which is incremented by each start of a

*Comment* CORTST\_E\_NOT\_OK The Core Test detected at least one single test

<span id="page-22-8"></span><span id="page-22-0"></span>CORTST\_E\_NOT\_OK 0x00 The Core Test detected at least one single

CORTST\_E\_NOT\_TESTED 0x02 There is no Core Test result available (default)

<span id="page-22-7"></span>CORTST\_E\_OKAY 0x01 The Core test passed without errors.

*Description* This is the type of the Core Test test return if a status is retuned from API to the caller of the API.

23 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-22-6"></span>test errors.

errors. CORTST\_E\_OKAY The Core test passed without errors. CORTST\_E\_NOT\_TESTED There is no Core Test result available

<span id="page-23-0"></span>**8.2.6 CorTst\_StateType**

d

c

d

c

*Range*

*Upstream requirements:* [SRS\\_BSW\\_00331](#page-11-7)

CORTST\_RUNNING\_

*Description* This is a status value returned by the API CorTst\_GetState().

<span id="page-23-4"></span>**[SWS\_CorTst\_00160] Definition of datatype CorTst\_TestIdFgndType**

*Range* 8..32 bit – Size depends on target platform. *Description* This is the type of the parameter (Id) used for a specific foreground test configuration to run. (The

This is a list of functions provided for calling services and upper layer modules.

24 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

Id shall be used in the call to the API CorTst\_Start(CorTst\_TestIdFgndType TestId)).

<span id="page-23-10"></span>*Basetype Variation*

uint16 – uint32 –

uint8 –

<span id="page-23-8"></span>BGND

*Upstream requirements:* [SRS\\_CoreTst\\_14113](#page-12-15)

*Name* CorTst\_TestIdFgndType

*Kind* Type

*Available via* CorTst.h

<span id="page-23-2"></span>**8.3 Function definitions**

*Derived from*

*Name* CorTst\_StateType *Kind* Enumeration

*Available via* CorTst.h

<span id="page-23-1"></span>**8.2.7 CorTst\_TestIdFgndType**

<span id="page-23-3"></span>**[SWS\_CorTst\_00039] Definition of datatype CorTst\_StateType**

<span id="page-23-9"></span><span id="page-23-7"></span>CORTST\_ABORT 0x00 The Core Test has been cancelled by API Cor

<span id="page-23-5"></span>CORTST\_INIT 0x01 The Core Test is initialized and can be

CORTST\_UNINIT 0x02 The Core Test can be initialized.

Tst\_Abort().

<span id="page-23-6"></span>0x03 The Core Test is currently executed

started.

<span id="page-24-1"></span>**8.3.1 CorTst\_Init**

*Service Name* CorTst\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CorTst.h

<span id="page-24-4"></span>**[SWS\_CorTst\_01004]**

be set NULL\_PTR value.

<span id="page-24-3"></span>**[SWS\_CorTst\_00041]**

<span id="page-24-5"></span>**[SWS\_CorTst\_00179]**

for core test.c

*Syntax* void CorTst\_Init (

<span id="page-24-6"></span>)

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-13)

d

c

<span id="page-24-2"></span>**[SWS\_CorTst\_00040] Definition of API function CorTst\_Init**

[00414](#page-12-13)

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-11-8) [SRS\\_BSW\\_00406,](#page-12-16) [SRS\\_BSW\\_00358,](#page-11-9) [SRS\\_BSW\\_-](#page-12-13)

<span id="page-24-0"></span>[const CorTst\\_ConfigType\\*](#page-20-0) ConfigPtr

dThe configuration pointer [ConfigPtr](#page-24-6) shall always have NULL\_PTR value.c

**Note:** The configuration pointer [ConfigPtr](#page-24-6) is currently not used and shall therefore

dThe function [CorTst\\_Init](#page-24-0) shall initialize all CorTst relevant data structures, global variables, registers and special test hardware (if existing) with appropriate values used

dThe function [CorTst\\_Init](#page-24-0) shall only initialize the configured resources and shall not

**[SWS\_CorTst\_00042]** dExecution state will be changed to [CORTST\\_INIT](#page-23-5) if the driver

25 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Description* Service for initialization and change of state of the Core Test

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-11-8) [SRS\\_SPAL\\_12057](#page-13-4)

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-13-4) [SRS\\_SPAL\\_12125](#page-13-5)

is called while in state [CORTST\\_UNINIT](#page-23-6).c

touch resources that are not configured in the configuration file.c

**[SWS\_CorTst\_00178]** dIf [CorTst\\_Init](#page-24-0) is called again while not in state [CORTST\\_-](#page-23-6) [UNINIT](#page-23-6) a development error [CORTST\\_E\\_ALREADY\\_INITIALIZED](#page-17-5) is reported. Exe-

dThe function [CorTst\\_Init](#page-24-0) shall be called first before calling any other CoreTest functions except the functions [CorTst\\_GetState](#page-27-3) and [CorTst\\_GetVersionInfo](#page-31-5).

If this sequence is not respected, the error code [CORTST\\_E\\_UNINIT](#page-17-6) shall be reported

*Description* Service to change from CORTST\_ABORT or CORTST\_INIT to CORTST\_UNINIT state

dThe function API [CorTst\\_DeInit](#page-25-4) shall initialize all data structures, global variables, registers and special test hardware (if existing) with the default values after running the

**[SWS\_CorTst\_00047]** dIf in state [CORTST\\_INIT](#page-23-5): The state shall be changed from

26 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

startup software (variable/structures) or power-on (HW-default).c

cution state remains unchanged, the API call [CorTst\\_Init](#page-24-0) is ignored.c

to the Default Error Tracer (if development error detection is enabled).c

<span id="page-25-1"></span>**[SWS\_CorTst\_00045] Definition of API function CorTst\_DeInit**

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-11-10) [SRS\\_SPAL\\_12163](#page-13-6)

<span id="page-25-3"></span>**[SWS\_CorTst\_00044]**

<span id="page-25-0"></span>**8.3.2 CorTst\_DeInit**

*Service Name* CorTst\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CorTst.h

<span id="page-25-2"></span>**[SWS\_CorTst\_00046]**

*Syntax* void CorTst\_DeInit (

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-11-10)

[CORTST\\_INIT](#page-23-5) to [CORTST\\_UNINIT](#page-23-6) state.c

<span id="page-25-4"></span>void )

d

c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-16)

**[SWS\_CorTst\_00136]** dIf in state [CORTST\\_ABORT](#page-23-7): The state shall be changed from

**[SWS\_CorTst\_00149]** dIf the DET is enabled and the status of the CORE Test module is [CORTST\\_RUNNING\\_BGND](#page-23-8), the function [CorTst\\_DeInit](#page-25-4) shall report the error value

[CORTST\\_E\\_STATUS\\_FAILURE](#page-17-7) to the DET, and then immediately return.c

<span id="page-26-1"></span>**[SWS\_CorTst\_00048] Definition of API function CorTst\_Abort**

*Description* Service to change from CORTST\_INIT to CORTST\_ABORT state

be changed from [CORTST\\_RUNNING\\_BGND](#page-23-8) to [CORTST\\_ABORT](#page-23-7) state.c

changed from [CORTST\\_INIT](#page-23-5) to [CORTST\\_ABORT](#page-23-7) state.c

*Upstream requirements:* [SRS\\_CoreTst\\_14126](#page-13-7)

**[SWS\_CorTst\_00049]** dIf the current state is [CORTST\\_INIT](#page-23-5) the state shall be

**[SWS\_CorTst\_00105]** dIf the current state is [CORTST\\_RUNNING\\_BGND](#page-23-8) the state shall

dWhen the [CorTst\\_Abort](#page-26-3) function is called, [CorTst\\_MainFunction](#page-32-4) shall finish the current atomic sequence it is executing plus shall provide already finished atomic test sequence results, before changing from [CORTST\\_RUNNING\\_BGND](#page-23-8) to [CORTST\\_ABORT](#page-23-7)

27 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

[CORTST\\_ABORT](#page-23-7) to [CORTST\\_UNINIT](#page-23-6) state.c

*Upstream requirements:* [SRS\\_CoreTst\\_14126](#page-13-7)

*Syntax* void CorTst\_Abort (

<span id="page-26-3"></span>void )

*Service Name* CorTst\_Abort

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CorTst.h

<span id="page-26-2"></span>**[SWS\_CorTst\_00050]**

<span id="page-26-0"></span>**8.3.3 CorTst\_Abort**

d

c

state.c

**[SWS\_CorTst\_00051]** dAfter a call to [CorTst\\_Abort](#page-26-3), [CorTst\\_MainFunction](#page-32-4) shall not begin testing again when called by the scheduler before a complete reinitialization of the Core test module takes place by calling [CorTst\\_DeInit](#page-25-4) and

**[SWS\_CorTst\_00052]** dA call to [CorTst\\_Abort](#page-26-3) while already being in state

**[SWS\_CorTst\_00152]** dA call to [CorTst\\_Abort](#page-26-3) shall set the result of function

[CorTst\\_GetCurrentStatus](#page-28-0) to return [CORTST\\_E\\_NOT\\_TESTED](#page-22-6).c

<span id="page-27-1"></span>**[SWS\_CorTst\_00053] Definition of API function CorTst\_GetState**

*Description* Service for Core Test to immediately return status on currently executed Core Test.

dThe function [CorTst\\_GetState](#page-27-3) shall return the current Core Test execution state regardless which state is currently executed. It is allowed to call this function in any

28 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

[CorTst\\_Init](#page-24-0) again.c

<span id="page-27-0"></span>**8.3.4 CorTst\_GetState**

d

c

[CORTST\\_ABORT](#page-23-7) does not change the state.c

*Upstream requirements:* [SRS\\_CoreTst\\_14118](#page-13-8)

*Syntax* [CorTst\\_StateType](#page-23-9) CorTst\_GetState ( void )

*Return value* [CorTst\\_StateType](#page-23-9) See type definition

*Upstream requirements:* [SRS\\_CoreTst\\_14118](#page-13-8)

<span id="page-27-3"></span>*Service Name* CorTst\_GetState

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* CorTst.h

<span id="page-27-2"></span>**[SWS\_CorTst\_00054]**

execution state.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-28-1"></span>**8.3.5 CorTst\_GetCurrentStatus**

d

c

d

*Upstream requirements:* [SRS\\_CoreTst\\_14131](#page-13-3)

)

*Upstream requirements:* [SRS\\_CoreTst\\_14131](#page-13-3)

*Syntax* void CorTst\_GetCurrentStatus (

*Parameters (out)* ErrOk See type definition

[CORTST\\_E\\_NOT\\_TESTED](#page-22-6) per default if no result is available.c

*Upstream requirements:* [SRS\\_CoreTst\\_14115,](#page-12-17) [SRS\\_CoreTst\\_14116](#page-12-14)

*Syntax* [CorTst\\_CsumSignatureBgndType](#page-21-4) CorTst\_GetSignature (

<span id="page-28-0"></span>[CorTst\\_ErrOkType\\*](#page-22-5) ErrOk

*Description* Service for Core Test to get indicator of the last executed Core Test result

dThe function [CorTst\\_GetCurrentStatus](#page-28-0) shall return the result of the last completed Core Test run plus it shall return the Test Interval Id of the last background test.c

**[SWS\_CorTst\_00120]** dThe function [CorTst\\_GetCurrentStatus](#page-28-0) shall return

<span id="page-28-6"></span>5

29 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-28-3"></span>**[SWS\_CorTst\_00057] Definition of API function CorTst\_GetSignature**

*Service Name* CorTst\_GetCurrentStatus

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

<span id="page-28-5"></span>**[SWS\_CorTst\_00056]**

*Available via* CorTst.h

<span id="page-28-2"></span>**8.3.6 CorTst\_GetSignature**

*Service Name* CorTst\_GetSignature

*Service ID [hex]* 0x05

void )

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-28-4"></span>**[SWS\_CorTst\_00055] Definition of API function CorTst\_GetCurrentStatus**

4

dThe function [CorTst\\_GetSignature](#page-28-6) shall return currently pending Core Test result signature and Core Test Interval Id of the last completed test run in background mode.c

**[SWS\_CorTst\_00121]** dThe function [CorTst\\_GetSignature](#page-28-6) shall return value zero per default as signature until a first initial Core Test run has successfully been executed

<span id="page-29-1"></span>**[SWS\_CorTst\_00060] Definition of API function CorTst\_GetFgndSignature**

Implementation specific

30 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Description* Service to get signature of the last executed Core Test in background mode.

Implementation specific

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* [CorTst\\_CsumSignature](#page-21-4)

*Upstream requirements:* [SRS\\_CoreTst\\_14116](#page-12-14)

<span id="page-29-0"></span>**8.3.7 CorTst\_GetFgndSignature**

*Service Name* CorTst\_GetFgndSignature

*Return value* [CorTst\\_CsumSignature](#page-21-5)

[Type](#page-21-5)

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* CorTst.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-29-3"></span>void )

which will provide a first valid signature representation.c

*Upstream requirements:* [SRS\\_CoreTst\\_14115,](#page-12-17) [SRS\\_CoreTst\\_14116](#page-12-14)

*Syntax* [CorTst\\_CsumSignatureType](#page-21-5) CorTst\_GetFgndSignature (

*Description* Service to get signature of the last executed Core Test in foreground mode.

[BgndType](#page-21-4)

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* CorTst.h

<span id="page-29-2"></span>**[SWS\_CorTst\_00058]**

c

d

c

<span id="page-30-2"></span>**[SWS\_CorTst\_00061]**

<span id="page-30-0"></span>**8.3.8 CorTst\_Start**

*Service Name* CorTst\_Start

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* CorTst.h

shall be E\_OK.c

ground mode Core Test operation.c

*Syntax* Std\_ReturnType CorTst\_Start (

*Description* Service for executing foreground Core Test.

)

d

c

*Upstream requirements:* [SRS\\_CoreTst\\_14116](#page-12-14)

dThe function [CorTst\\_GetFgndSignature](#page-29-3) shall return Core Test result signature

**[SWS\_CorTst\_00122]** dThe function [CorTst\\_GetFgndSignature](#page-29-3) shall return value zero per default as signature until a first initial Core Test run has successfully been

type as Core Test result of the last completed test run in foreground mode.c

executed which will provide first valid signature representation.c

<span id="page-30-1"></span>**[SWS\_CorTst\_00064] Definition of API function CorTst\_Start**

*Upstream requirements:* [SRS\\_BSW\\_00357,](#page-11-11) [SRS\\_CoreTst\\_14112,](#page-12-7) [SRS\\_CoreTst\\_14113](#page-12-15)

*Parameters (in)* TestId Id of the foreground test configuration to be executed.

**[SWS\_CorTst\_00065]** dThe function [CorTst\\_Start](#page-30-3) is only applicable for Fore-

**[SWS\_CorTst\_00109]** dIf the execution state is [CORTST\\_RUNNING\\_BGND](#page-23-8) while this function API is called, the function shall return without any action and the return value

31 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

E\_NOT\_OK: Foreground test not accepted

<span id="page-30-3"></span>[CorTst\\_TestIdFgndType](#page-23-10) TestId

*Return value* Std\_ReturnType E\_OK: Foreground test processed

<span id="page-31-3"></span>**[SWS\_CorTst\_00154]**

<span id="page-31-4"></span>**[SWS\_CorTst\_01001]**

<span id="page-31-2"></span>**[SWS\_CorTst\_00161]**

by software.c

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-11-5) [SRS\\_BSW\\_00422,](#page-12-9) [SRS\\_BSW\\_00409,](#page-12-18) [SRS\\_BSW\\_-](#page-12-11)

dIn case an error occurs during test, the [CorTst\\_Start](#page-30-3) function shall report the extended production error [CORTST\\_E\\_CORE\\_FAILURE](#page-18-3) (see [\[ECUC\\_CorTst\\_00157\]](#page-54-1)) as DEM\_EVENT\_STATUS\_PREFAILED to the DEM if the core can still report errors reliably

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-11-5) [SRS\\_BSW\\_00422,](#page-12-9) [SRS\\_BSW\\_00409,](#page-12-18) [SRS\\_BSW\\_-](#page-12-11)

dIn case no errors occured during test, the [CorTst\\_Start](#page-30-3) function shall report the extended production error [CORTST\\_E\\_CORE\\_FAILURE](#page-18-3) (see [\[ECUC\\_CorTst\\_00157\]](#page-54-1))

dIf development error detection is enabled and the parameter TestId is out of the range, the DET error value [CORTST\\_E\\_PARAM\\_INVALID](#page-17-8) shall be raised and the function shall

*Upstream requirements:* [SRS\\_BSW\\_00004,](#page-11-13) [SRS\\_BSW\\_00407,](#page-12-19) [SRS\\_BSW\\_00003,](#page-11-14) [SRS\\_BSW\\_-](#page-12-20)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

32 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-31-1"></span>**[SWS\_CorTst\_00112] Definition of API function CorTst\_GetVersionInfo**

<span id="page-31-5"></span>Std\_VersionInfoType\* versioninfo

[00466,](#page-12-11) [SRS\\_BSW\\_00469](#page-12-12)

[00466,](#page-12-11) [SRS\\_BSW\\_00469](#page-12-12)

as DEM\_EVENT\_STATUS\_PREPASSED to the DEM.c

return without any action with return value E\_NOT\_OK.c

[00411](#page-12-20)

*Syntax* void CorTst\_GetVersionInfo (

*Description* Service returns the version information of this module.

)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-11-12)

<span id="page-31-0"></span>**8.3.9 CorTst\_GetVersionInfo**

*Service Name* CorTst\_GetVersionInfo

*Service ID [hex]* 0x08

*Return value* None

*Available via* CorTst.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

d

c

<span id="page-32-3"></span>**[SWS\_CorTst\_00118]**

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-12-19)

returning without any further action.c

<span id="page-32-1"></span>**8.4 Callback notifications**

functions for lower layered modules.

<span id="page-32-2"></span>**8.5 Scheduled functions**

<span id="page-32-4"></span>*Service Name* CorTst\_MainFunction

*Service ID [hex]* 0x0b

[RUNNING\\_BGND](#page-23-8).c

*Available via* SchM\_CorTst.h

*Syntax* void CorTst\_MainFunction ( void )

*Description* Cyclically called by scheduler to perform processing of Core Test.

[CORTST\\_INIT](#page-23-5), if all work within a Core Test interval has been finished.c

[CORTST\\_INIT](#page-23-5), if no work within a Core Test needs to be done.c

d

c

dIf the function [CorTst\\_GetVersionInfo](#page-31-5) is called with a NULL pointer as parameter, it shall return immediately without any further action. If DET is enabled, this function shall report the error value [CORTST\\_E\\_PARAM\\_POINTER](#page-17-9) to the DET module, before

Since Core Test module is a MCAL driver module, it does not provide any call-back

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-32-0"></span>**[SWS\_CorTst\_00067] Definition of scheduled function CorTst\_MainFunction** *Upstream requirements:* [SRS\\_BSW\\_00433,](#page-12-21) [SRS\\_CoreTst\\_14112,](#page-12-7) [SRS\\_CoreTst\\_14114](#page-12-8)

**[SWS\_CorTst\_00068]** dThe function [CorTst\\_MainFunction](#page-32-4) shall set state to

**[SWS\_CorTst\_00069]** dThe function [CorTst\\_MainFunction](#page-32-4) shall set state to

**[SWS\_CorTst\_00070]** dIf the CoreTest module is in the state [CORTST\\_INIT](#page-23-5), a call to the API [CorTst\\_MainFunction](#page-32-4) shall change the state of the module to [CORTST\\_-](#page-23-8)

33 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**[SWS\_CorTst\_00071]** d[CorTst\\_MainFunction](#page-32-4) shall test all selected core hard-

**[SWS\_CorTst\_00072]** dThe function [CorTst\\_MainFunction](#page-32-4) shall set Core Test result status to [CORTST\\_E\\_OKAY](#page-22-7) or [CORTST\\_E\\_NOT\\_OK](#page-22-8) after each complete test cycle - which may consist itself of many different atomic test cycles - depending on the result

**[SWS\_CorTst\_00073]** d[CORTST\\_E\\_OKAY](#page-22-7) shall be set as status from [CorTst\\_Main-](#page-32-4)[Function](#page-32-4) processing only in the case that every selected atomic part of [CorTst\\_-](#page-32-4) [MainFunction](#page-32-4) has been successfully executed without any kind of errors. In all other cases [CORTST\\_E\\_NOT\\_OK](#page-22-8) is returned as current status. Status can be checked by

**[SWS\_CorTst\_00074]** d[CorTst\\_MainFunction](#page-32-4) shall set [CORTST\\_E\\_NOT\\_OK](#page-22-8) status after first detected error in a sequence of atomic parts of Core Test module. Status

dThe function [CorTst\\_MainFunction](#page-32-4) shall increment Test Interval Id before start of a new test interval. The first test interval shall always have the Test Interval Id = "0" (=zero). If Test Interval Id becomes greater than or equal to [CorTstTestInter](#page-42-0)[valIdEndValue](#page-42-0) Test Interval Id shall start again with value "0" (=zero) for the next test interval. The value shall be provided as part of the return values of [CorTst\\_-](#page-28-6)

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-11-5) [SRS\\_BSW\\_00422,](#page-12-9) [SRS\\_BSW\\_00409,](#page-12-18) [SRS\\_BSW\\_-](#page-12-11)

dIn case an error occurs during test, the [CorTst\\_MainFunction](#page-32-4) function shall report the extended production error [CORTST\\_E\\_CORE\\_FAILURE](#page-18-3) (see [\[ECUC\\_CorTst\\_00157\]](#page-54-1)) as DEM\_EVENT\_STATUS\_PREFAILED to the DEM if the core

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-11-5) [SRS\\_BSW\\_00422,](#page-12-9) [SRS\\_BSW\\_00409,](#page-12-18) [SRS\\_BSW\\_-](#page-12-11)

dIn case a core test is completed during a [CorTst\\_MainFunction](#page-32-4) invocation and no errors occured during this test, the [CorTst\\_MainFunction](#page-32-4) function shall report the extended production error [CORTST\\_E\\_CORE\\_FAILURE](#page-18-3) (see [\[ECUC\\_CorTst\\_00157\]](#page-54-1))

34 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

[GetSignature](#page-28-6) and [CorTst\\_GetCurrentStatus](#page-28-0) in background mode.c

[00466,](#page-12-11) [SRS\\_BSW\\_00469](#page-12-12)

[00466,](#page-12-11) [SRS\\_BSW\\_00469](#page-12-12)

ware entities as configured in [\[ECUC\\_CorTst\\_00087\]](#page-47-1).c

can be checked by calling [CorTst\\_GetCurrentStatus](#page-28-0).c

calling [CorTst\\_GetCurrentStatus](#page-28-0).c

*Upstream requirements:* [SRS\\_CoreTst\\_14133](#page-13-0)

can still report errors reliably by software.c

as DEM\_EVENT\_STATUS\_PREPASSED to the DEM.c

of Core Test.c

<span id="page-33-2"></span>**[SWS\_CorTst\_00139]**

<span id="page-33-0"></span>**[SWS\_CorTst\_00155]**

<span id="page-33-1"></span>**[SWS\_CorTst\_01002]**

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

<span id="page-34-0"></span>**8.6 Expected interfaces**

<span id="page-34-1"></span>**8.6.1 Mandatory interfaces**

<span id="page-34-2"></span>**8.6.2 Optional interfaces**

of the module.

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-11-5)

*API Function Header File Description*

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-11-15) [SRS\\_BSW\\_00350](#page-11-16)

*API Function Header File Description*

ality of the module.

**Tst**

d

c

**Tst**

d

c

In this chapter all interfaces required from other modules are listed.

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-34-3"></span>**[SWS\_CorTst\_00177] Definition of mandatory interfaces required by module Cor**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-34-4"></span>**[SWS\_CorTst\_00183] Definition of optional interfaces requested by module Cor**

35 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

Det\_ReportError Det.h Service to report development errors.

<span id="page-35-0"></span>**8.6.3 Configurable interfaces**

**tion**

d

c

are not fixed because they are configurable.

*Service Name* CorTst\_TestCompletedNotification

)

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CorTst.h

[stNotificationSupported](#page-42-1).c

<span id="page-35-2"></span>**[SWS\_CorTst\_00077]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CorTst\_TestCompletedNotification (

cycle has been executed.

*Upstream requirements:* [SRS\\_CoreTst\\_14119,](#page-13-9) [SRS\\_SPAL\\_00157](#page-13-10)

a combination of atomic parts of Core Test in background mode.c

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-35-1"></span>**[SWS\_CorTst\_00076] Definition of API function CorTst\_TestCompletedNotifica-**

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-11-17) [SRS\\_BSW\\_00360,](#page-11-18) [SRS\\_CoreTst\\_14119](#page-13-9)

[CorTst\\_ErrOkType](#page-22-5) ResultOfLastCorTstRun

*Parameters (in)* ResultOfLastCorTstRun CORTST\_E\_OKAY Last Core Test execution successfully

errors.

*Description* The function CorTst\_TestCompletedNotification shall be called every time when a complete test

dThe Core Test module shall call the callback notification [CorTst\\_TestCompleted-](#page-35-3)[Notification](#page-35-3) every time when it has executed a complete Core Test cycle based on

**[SWS\_CorTst\_00140]** dThe call of function [CorTst\\_TestCompletedNotifica](#page-35-3)[tion](#page-35-3) shall be pre compile time configurable by the configuration parameter [CorT-](#page-42-1)

36 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-35-3"></span>finished with no errors

CORTST\_E\_NOT\_OK Last Core Test execution finished with

«module» CorTst

> «module» CorTst

<span id="page-36-0"></span>**9 Sequence diagrams**

Generic Elements: :CorTst User

> -

Generic Elements: :CorTst User

> -

 - 

 - - --

 - 

 

 - --

 -

**Figure 9.1: Core Test Init**

 - - 

**Figure 9.2: Core Test De-initialization**

37 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

CorTst\_DeInit()

CorTst\_Init(ConfigPtr)

 - 

<span id="page-36-1"></span>**9.1 Initialization**

<span id="page-36-2"></span>**9.2 Deinitialization**

BSW scheduler

<span id="page-37-0"></span>**9.3 Background Test**

Generic Elements: :CorTst User

loop (background test)

<span id="page-37-1"></span>**9.3.1 Test Result Calculation within Core Test Module**

CorTst\_Init(ConfigPtr)

CorTst\_GetCurrentStatus(ErrOk)

CorTst\_TestCompletedNotification()

«module» CorTst

> --

> > --

-- 

-- 

**Figure 9.3: Result Calculation within Core Test Driver**

38 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

 

[running]:CorTst\_MainFunction()

BSW scheduler

<span id="page-38-0"></span>**9.3.2 Core Test Signature provided to Calling Entity**

CorTst\_Init()

CorTst\_CsumSignatureBgndType()

CorTst\_GetSignature()

CorTst\_TestCompletedNotification()

«module» CorTst

> --

-- 

-- 

-- 

**Figure 9.4: Result Calculation on Calling Entity**

39 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

 

CorTst\_MainFunction()

Generic Elements: :CorTst User

<span id="page-39-0"></span>**10 Configuration specification**

<span id="page-39-1"></span>**10.1 How to read this chapter**

CoreTest.

<span id="page-39-3"></span>**10.2.1 CorTst**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-39-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-39-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-8-5).

**[SWS\_CorTst\_01006]** dThe Core Test module shall reject configurations with partition

The following chapters summarize all configuration parameters. The detailed meanings

40 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

intend to leave Chapter [10.1](#page-39-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-54-0) specifies published information of the module CoreTest.

mappings which are not supported by the implementation.c

<span id="page-39-2"></span>**10.2 Containers and configuration parameters**

<span id="page-39-4"></span>**[ECUC\_CorTst\_00125] Definition of EcucModuleDef CorTst** d

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

of the parameters describe Chapter [7](#page-14-0) and Chapter [8.](#page-20-1)

**Description** Configuration of the CorTst module.

<span id="page-39-5"></span>**Module Name** CorTst

**Post-Build Variant Support** false

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

CorTstSelect: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CorTstBackgroundEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CorTstEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

CorTstTestIdFgnd: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1 min = 0 max = 4294967295

CORTST\_E\_CORE\_FAILURE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CorTstForegroundEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

**Included Containers**

CorTst: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

c

**Container Name Multiplicity Scope / Dependency**

CorTstGeneral: EcucParamConfContainerDef

CorTstBackgroundConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CorTstForegroundConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CorTstDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

CorTstConfigApiServices: EcucParamConfContainerDef

[CorTstConfigApiServices](#page-50-1) 1 –

[CorTstGeneral](#page-41-1) 1 –

+container

+container

+container

+container

+container

[CorTstBackgroundConfigSet](#page-47-2) 0..\* Multiple Configuration Set Container, defines background mode.

[CorTstDemEventParameterRefs](#page-54-2) 0..1 Container for the references to DemEventParameter elements

[CorTstForegroundConfigSet](#page-48-1) 1..\* Multiple Configuration Set Container , defines foreground mode.

+reference

+reference

+subContainer

+subContainer

+reference

+reference

**Figure 10.1: CorTst**

41 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

+parameter

+parameter

<span id="page-41-0"></span>**10.2.2 CorTstGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-41-1"></span>**Container Name** CorTstGeneral **Parent Container** [CorTst](#page-39-5) **Description** –

**Parameter Name** CorTstDevErrorDetect **Parent Container** [CorTstGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

c

**tect** d

**[ECUC\_CorTst\_00081] Definition of EcucParamConfContainerDef CorTstGeneral**

<span id="page-41-3"></span>**[ECUC\_CorTst\_00082] Definition of EcucBooleanParamDef CorTstDevErrorDe-**

<span id="page-41-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

42 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Parameter Name Multiplicity ECUC ID**

[CorTstDevErrorDetect](#page-41-2) 1 [\[ECUC\\_CorTst\\_00082\]](#page-41-3) [CorTstFgndTestNumber](#page-42-2) 1 [\[ECUC\\_CorTst\\_00159\]](#page-42-3) [CorTstNotificationSupported](#page-42-1) 1 [\[ECUC\\_CorTst\\_00083\]](#page-42-4) [CorTstTestIntervalIdEndValue](#page-42-0) 0..1 [\[ECUC\\_CorTst\\_00143\]](#page-42-5) [CorTstTestResultMode](#page-43-0) 1 [\[ECUC\\_CorTst\\_00086\]](#page-43-1) [CorTstEcucPartitionRef](#page-43-2) 0..\* [\[ECUC\\_CorTst\\_00160\]](#page-43-3)

<span id="page-42-3"></span>**[ECUC\_CorTst\_00159] Definition of EcucIntegerParamDef CorTstFgndTestNum-**

**Description** This parameter holds the number of test configurations available for the foreground tests as defined in this configuration.

**Link time** –

**Post-build time** –

<span id="page-42-4"></span>**[ECUC\_CorTst\_00083] Definition of EcucBooleanParamDef CorTstNotification**

<span id="page-42-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-42-5"></span>**[ECUC\_CorTst\_00143] Definition of EcucIntegerParamDef CorTstTestIntervalId**

<span id="page-42-0"></span>5

43 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-42-2"></span>**Pre-compile time** X All Variants

**ber** d

c

c

**EndValue** d

**Supported** d

**Parameter Name** CorTstFgndTestNumber

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parent Container** [CorTstGeneral](#page-41-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstNotificationSupported

**Type** EcucBooleanParamDef

**Parameter Name** CorTstTestIntervalIdEndValue

**Description** Defines the end value of the Test Interval Id.

**Description** Switch to indicate that the notification is supported.

**Parent Container** [CorTstGeneral](#page-41-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CorTstGeneral](#page-41-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**Value Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-43-1"></span>**[ECUC\_CorTst\_00086] Definition of EcucBooleanParamDef CorTstTestResult**

**Description** Switch for enabling test result comparison within the Core test driver. In this mode a

**Link time** –

**Post-build time** –

<span id="page-43-3"></span>**[ECUC\_CorTst\_00160] Definition of EcucReferenceDef CorTstEcucPartitionRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Maps the core test to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

44 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-43-2"></span>available in this partition.

<span id="page-43-0"></span>core test result OK or NOTOK shall not be calculated from the core test driver. Within

core test driver no comparison against the reference value is processed.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstTestResultMode **Parent Container** [CorTstGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Parameter Name** CorTstEcucPartitionRef **Parent Container** [CorTstGeneral](#page-41-1)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

**Mode** d

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CorTstGeneral: EcucParamConfContainerDef

<span id="page-44-0"></span>**10.2.3 CorTstSelect**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** CorTstSelect

d

CorTstDevErrorDetect: EcucBooleanParamDef defaultValue = false

CorTstNotificationSupported: EcucBooleanParamDef defaultValue = true

CorTstTestResultMode: EcucBooleanParamDef defaultValue = false

CorTstTestIntervalIdEndValue: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 4294967295

> CorTstFgndTestNumber: EcucIntegerParamDef

CorTstEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

**Figure 10.2: CorTstGeneral**

**[ECUC\_CorTst\_00089] Definition of EcucParamConfContainerDef CorTstSelect**

<span id="page-44-1"></span>foreground mode and background mode. The availability is hardware and

**Description** This container specifies configuration parameters to select individual tests for

[CorTstAddress](#page-45-0) 1 [\[ECUC\\_CorTst\\_00130\]](#page-45-1) [CorTstAlu](#page-45-2) 1 [\[ECUC\\_CorTst\\_00129\]](#page-45-3) [CorTstCache](#page-45-4) 1 [\[ECUC\\_CorTst\\_00133\]](#page-45-5) [CorTstInterrupt](#page-46-0) 1 [\[ECUC\\_CorTst\\_00128\]](#page-46-1) [CorTstMemoryIf](#page-46-2) 1 [\[ECUC\\_CorTst\\_00131\]](#page-46-3) [CorTstMpu](#page-46-4) 1 [\[ECUC\\_CorTst\\_00132\]](#page-46-5) [CorTstRegister](#page-47-3) 1 [\[ECUC\\_CorTst\\_00127\]](#page-47-4)

45 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Parent Container** [CorTstBackgroundConfigSet,](#page-47-2) [CorTstForegroundConfigSet](#page-48-1)

implementation specific.

**Parameter Name Multiplicity ECUC ID**

min = 1 max = 4294967295

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-45-1"></span>**[ECUC\_CorTst\_00130] Definition of EcucBooleanParamDef CorTstAddress** d

<span id="page-45-2"></span>**Post-build time** –

<span id="page-45-3"></span>**[ECUC\_CorTst\_00129] Definition of EcucBooleanParamDef CorTstAlu** d

<span id="page-45-4"></span>**Post-build time** –

<span id="page-45-5"></span>**[ECUC\_CorTst\_00133] Definition of EcucBooleanParamDef CorTstCache** d

**Post-build time** –

46 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-45-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** CorTstAddress **Parent Container** [CorTstSelect](#page-44-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstAlu **Parent Container** [CorTstSelect](#page-44-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstCache **Parent Container** [CorTstSelect](#page-44-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Enable/Disables core cache test.

**Type** EcucBooleanParamDef

**Description** Enable/Disables core ALU test.

**Type** EcucBooleanParamDef

**Description** Enable/Disables core address test.

<span id="page-46-1"></span>**[ECUC\_CorTst\_00128] Definition of EcucBooleanParamDef CorTstInterrupt** d

<span id="page-46-2"></span>**Post-build time** –

<span id="page-46-3"></span>**[ECUC\_CorTst\_00131] Definition of EcucBooleanParamDef CorTstMemoryIf** d

<span id="page-46-4"></span>**Post-build time** –

<span id="page-46-5"></span>**[ECUC\_CorTst\_00132] Definition of EcucBooleanParamDef CorTstMpu** d

**Post-build time** –

47 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-46-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** CorTstInterrupt **Parent Container** [CorTstSelect](#page-44-1)

**Multiplicity** 1

**Value Configuration Class**

c

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstMemoryIf **Parent Container** [CorTstSelect](#page-44-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstMpu **Parent Container** [CorTstSelect](#page-44-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Enable/Disables core MPU test

**Type** EcucBooleanParamDef

**Description** Enable/Disables core memory interface test

**Description** Enable/Disables core interrupt test

**Type** EcucBooleanParamDef

<span id="page-47-4"></span>**[ECUC\_CorTst\_00127] Definition of EcucBooleanParamDef CorTstRegister** d

**Post-build time** –

+parameter

+parameter

<span id="page-47-2"></span>**Figure 10.3: CorTstSelect**

<span id="page-47-1"></span>**[ECUC\_CorTst\_00087] Definition of EcucParamConfContainerDef CorTstBack-**

48 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Description** Multiple Configuration Set Container, defines background mode.

[CorTstBackgroundEcucPartitionRef](#page-48-2) 0..1 [\[ECUC\\_CorTst\\_00161\]](#page-48-3)

**Parameter Name Multiplicity ECUC ID**

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-47-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> CorTstRegister: EcucBooleanParamDef defaultValue = false CorTstInterrupt: EcucBooleanParamDef defaultValue = false CorTstAlu: EcucBooleanParamDef defaultValue = false

CorTstAddress: EcucBooleanParamDef defaultValue = false

CorTstMemoryIf: EcucBooleanParamDef defaultValue = false CorTstMpu: EcucBooleanParamDef defaultValue = false

CorTstCache: EcucBooleanParamDef defaultValue = false

**Parameter Name** CorTstRegister **Parent Container** [CorTstSelect](#page-44-1)

**Multiplicity** 1

**Value Configuration Class**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-47-0"></span>**10.2.4 CorTstBackgroundConfigSet**

**Parent Container** [CorTst](#page-39-5)

**Container Name** CorTstBackgroundConfigSet

**groundConfigSet** d

**Configuration Parameters**

**Included Parameters**

**Description** Enable/Disables core register test

CorTstSelect: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Type** EcucBooleanParamDef

individual tests for foreground mode and background mode. The

<span id="page-48-2"></span>availability is hardware and implementation specific.

partition referenced is a subset of the ECUC partitions where the CorTst driver is

**Included Containers**

**PartitionRef** d

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-48-0"></span>**10.2.5 CorTstForegroundConfigSet**

**Parent Container** [CorTst](#page-39-5)

<span id="page-48-1"></span>**Container Name** CorTstForegroundConfigSet

**Value Configuration Class**

[stEcucPartitionRef](#page-43-2).c

**groundConfigSet** d

**Configuration Parameters**

c

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CorTstBackgroundEcucPartitionRef **Parent Container** [CorTstBackgroundConfigSet](#page-47-2)

**Type** Reference to EcucPartition

mapped to.

of one and reference one of these ECUC partitions as well.c

[CorTstSelect](#page-44-1) 1 This container specifies configuration parameters to select

<span id="page-48-3"></span>**[ECUC\_CorTst\_00161] Definition of EcucReferenceDef CorTstBackgroundEcuc**

**Description** Maps the background test configuration to zero or one ECUC partitions. The ECUC

**Link time** –

**Post-build time** –

**[SWS\_CorTst\_01008]** dThe ECUC partitions referenced by [CorTstBackgroundE](#page-48-2)[cucPartitionRef](#page-48-2) shall be a subset of the ECUC partitions referenced by [CorT-](#page-43-2)

**[SWS\_CorTst\_01010]** dIf [CorTstEcucPartitionRef](#page-43-2) references one or more ECUC partitions, [CorTstBackgroundEcucPartitionRef](#page-48-2) shall have a multiplicity

**[ECUC\_CorTst\_00088] Definition of EcucParamConfContainerDef CorTstFore-**

49 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Description** Multiple Configuration Set Container , defines foreground mode.

**Pre-compile time** X All Variants

individual tests for foreground mode and background mode. The

availability is hardware and implementation specific.

**Included Parameters**

**Included Containers**

c

c

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CorTstTestIdFgnd

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parameter Name** CorTstForegroundEcucPartitionRef **Parent Container** [CorTstForegroundConfigSet](#page-48-1)

**Type** Reference to EcucPartition

mapped to.

**Value Configuration Class**

**PartitionRef** d

**Parent Container** [CorTstForegroundConfigSet](#page-48-1)

[CorTstTestIdFgnd](#page-49-0) 1 [\[ECUC\\_CorTst\\_00158\]](#page-49-1) [CorTstForegroundEcucPartitionRef](#page-49-2) 0..1 [\[ECUC\\_CorTst\\_00162\]](#page-49-3)

[CorTstSelect](#page-44-1) 1 This container specifies configuration parameters to select

<span id="page-49-1"></span>**[ECUC\_CorTst\_00158] Definition of EcucIntegerParamDef CorTstTestIdFgnd** d

**Description** This is the Id of this specific foreground test configuration. The value shall be used in

**Link time** –

**Post-build time** –

<span id="page-49-3"></span>**[ECUC\_CorTst\_00162] Definition of EcucReferenceDef CorTstForegroundEcuc**

**Description** Maps the foreground test configuration to zero or one ECUC partitions. The ECUC

**Link time** –

**Post-build time** –

50 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Pre-compile time** X All Variants

<span id="page-49-2"></span>partition referenced is a subset of the ECUC partitions where the CorTst driver is

<span id="page-49-0"></span>the call to the API CorTst\_Start(CorTst\_TestIdFgndType TestId).

**Pre-compile time** X All Variants

**[SWS\_CorTst\_01011]** dThe ECUC partitions referenced by [CorTstForegroundE](#page-49-2)[cucPartitionRef](#page-49-2) shall be a subset of the ECUC partitions referenced by [CorT-](#page-43-2)

**[SWS\_CorTst\_01012]** dIf [CorTstEcucPartitionRef](#page-43-2) references one or more ECUC partitions, [CorTstForegroundEcucPartitionRef](#page-49-2) shall have a multiplicity

**[ECUC\_CorTst\_00092] Definition of EcucParamConfContainerDef CorTstConfig**

of one and reference one of these ECUC partitions as well.c

**Parameter Name Multiplicity ECUC ID**

**Description** Adds / removes the service CorTst\_Abort() from the code.

**Value Configuration Class Pre-compile time** X All Variants

[CorTstAbortApi](#page-50-2) 1 [\[ECUC\\_CorTst\\_00094\]](#page-50-3) [CorTstGetCurrentStatus](#page-51-0) 1 [\[ECUC\\_CorTst\\_00104\]](#page-51-1) [CorTstGetFgndSignature](#page-51-2) 1 [\[ECUC\\_CorTst\\_00103\]](#page-51-3) [CorTstGetSignature](#page-52-0) 1 [\[ECUC\\_CorTst\\_00097\]](#page-52-1) [CorTstGetStateApi](#page-52-2) 1 [\[ECUC\\_CorTst\\_00096\]](#page-52-3) [CorTstStartApi](#page-52-4) 1 [\[ECUC\\_CorTst\\_00093\]](#page-52-5) [CorTstVersionInfoApi](#page-53-1) 1 [\[ECUC\\_CorTst\\_00098\]](#page-53-2)

<span id="page-50-3"></span>**[ECUC\_CorTst\_00094] Definition of EcucBooleanParamDef CorTstAbortApi** d

<span id="page-50-2"></span>5

51 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

[stEcucPartitionRef](#page-43-2).c

**ApiServices** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** CorTstAbortApi

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Parent Container** [CorTstConfigApiServices](#page-50-1)

**Type** EcucBooleanParamDef

c

<span id="page-50-0"></span>**10.2.6 CorTstConfigApiServices**

**Parent Container** [CorTst](#page-39-5) **Description** –

<span id="page-50-1"></span>**Container Name** CorTstConfigApiServices

4

<span id="page-51-1"></span>**[ECUC\_CorTst\_00104] Definition of EcucBooleanParamDef CorTstGetCurrent**

<span id="page-51-0"></span>**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Adds / removes the service CorTst\_GetCurrentStatus() from the code.

**Link time** –

**Post-build time** –

**Description** Adds / removes the service CorTst\_GetFgndSignature() from the code.

**Link time** –

**Post-build time** –

52 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-51-3"></span>**[ECUC\_CorTst\_00103] Definition of EcucBooleanParamDef CorTstGetFgndSig-**

<span id="page-51-2"></span>**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstGetCurrentStatus **Parent Container** [CorTstConfigApiServices](#page-50-1)

**Type** EcucBooleanParamDef

**Parameter Name** CorTstGetFgndSignature **Parent Container** [CorTstConfigApiServices](#page-50-1)

**Type** EcucBooleanParamDef

c

c

c

**nature** d

**Status** d

<span id="page-52-1"></span>**[ECUC\_CorTst\_00097] Definition of EcucBooleanParamDef CorTstGetSignature**

<span id="page-52-0"></span>**Pre-compile time** X All Variants

**Description** Adds / removes the service CorTst\_GetSignature() from the code.

**Description** Adds / removes the service CorTst\_GetState() from the code.

**Description** Adds / removes the service CorTst\_Start() from the code.

**Link time** –

<span id="page-52-2"></span>**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_CorTst\_00096] Definition of EcucBooleanParamDef CorTstGetStateApi** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-52-4"></span>**Post-build time** –

<span id="page-52-5"></span>**[ECUC\_CorTst\_00093] Definition of EcucBooleanParamDef CorTstStartApi** d

**Link time** –

**Post-build time** –

53 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

d

c

c

c

**Parameter Name** CorTstGetSignature **Parent Container** [CorTstConfigApiServices](#page-50-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstGetStateApi **Parent Container** [CorTstConfigApiServices](#page-50-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstStartApi

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CorTstConfigApiServices](#page-50-1)

**Type** EcucBooleanParamDef

<span id="page-53-2"></span>**[ECUC\_CorTst\_00098] Definition of EcucBooleanParamDef CorTstVersionInfo**

<span id="page-53-1"></span>**Pre-compile time** X All Variants

CorTstStartApi: EcucBooleanParamDef defaultValue = false

CorTstAbortApi: EcucBooleanParamDef defaultValue = false

CorTstGetStateApi: EcucBooleanParamDef defaultValue = false

CorTstGetSignature: EcucBooleanParamDef defaultValue = false

CorTstGetFgndSignature: EcucBooleanParamDef defaultValue = false

CorTstGetCurrentStatus: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

**Figure 10.4: CorTstConfigApiServices**

**[ECUC\_CorTst\_00156] Definition of EcucParamConfContainerDef CorTstDem**

54 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

+parameter

+parameter

+parameter

+parameter

+parameter

CorTstVersionInfoApi: EcucBooleanParamDef defaultValue = false

**Description** Adds / removes the service CorTst\_GetVersionInfo() from the code.

**Link time** –

**Post-build time** –

CorTstConfigApiServices: EcucParamConfContainerDef

**Api** d

c

**Parameter Name** CorTstVersionInfoApi **Parent Container** [CorTstConfigApiServices](#page-50-1)

**Type** EcucBooleanParamDef

<span id="page-53-0"></span>**10.2.7 CorTstDemEventParameterRefs**

**EventParameterRefs** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** CorTstDemEventParameterRefs

**Parameter Name** CORTST\_E\_CORE\_FAILURE **Parent Container** [CorTstDemEventParameterRefs](#page-54-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-54-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Container for the references to DemEventParameter elements which shall be invoked

<span id="page-54-1"></span>**[ECUC\_CorTst\_00157] Definition of EcucReferenceDef CORTST\_E\_CORE\_FAIL-**

**Description** Reference to the DemEventParameter which shall be issued when the error "CORE

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

55 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

vendor-specific error references.

[CORTST\\_E\\_CORE\\_FAILURE](#page-54-3) 0..1 [\[ECUC\\_CorTst\\_00157\]](#page-54-1)

**Parameter Name Multiplicity ECUC ID**

<span id="page-54-3"></span>failure" has occured.

dependency: Dem

For details refer to the chapter 10.3 "Published Information" in [\[3\]](#page-8-5).

**Type** Symbolic name reference to DemEventParameter

<span id="page-54-2"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Parent Container** [CorTst](#page-39-5)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**URE** d

<span id="page-55-1"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00344, SRS\_BSW\_-

56 of 56 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

00375, SRS\_BSW\_00383, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00416, SRS\_BSW\_- 00417, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_- 00432, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_CoreTst\_14125, SRS\_CoreTst\_14124, SRS\_CoreTst\_14121, SRS\_CoreTst\_14127, SRS\_CoreTst\_14128

<span id="page-55-0"></span>**[SWS\_CorTst\_NA\_00999]**