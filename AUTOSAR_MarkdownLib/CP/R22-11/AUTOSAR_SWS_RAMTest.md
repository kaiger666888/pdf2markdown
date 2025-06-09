Changed SWS\_RamTst\_00999 to

SWS\_RamTst\_NA\_00999

 Clarificaton on APIs defined as Synchronous / Asynchronous (RamTst\_ErrorNotification,

RamTst\_TestCompletedNotification)

Updated the structure and tables of

the error sections Editorial changes

(CONC\_639)

Editorial changes

Final to published

Header File Cleanup

Updated traceability

MCALMulticoreDistribution

Production errors updated

 MCALMulticoreDistribution (CONC\_639) as DRAFT

Changed Document Status from

 Minor corrections; For details please refer to the ChangeDocumentation

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

1 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Document Change History**

**Document Title** Specification of RAM Test

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 76

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

Removed subsection 7.5 Debugging

"RamTstGetVersionInfoApi" to

Removed SWS\_RamTst\_00167 and

Variants" to the table of the module

 Added sections 7.2.2 Runtime Errors and 7.2.3 Transient Faults Renamed "RS\_SPAL\_12448" to

 Removed BSW00434, BSW00443, BSW00444, SRS\_BSW\_00370,

 Updated Pass/Fail Criterias for Extended Production Errors Debugging support marked as

 Added Pass/Fail Criterias for Extended Production Errors

Removed timing attribute of

Removed chapter(s) on change

requirement SWS\_RamTst\_00110

"RamTstVersionInfoApi"

SWS\_RamTst\_00168

definition in 10.2.1

"SRS\_SPAL\_12448"

SRS\_BSW\_00435, SRS\_BSW\_00436

obsolete

 Diverse corrections Editorial changes

 Editorial changes Updated traceability

Editorial changes

documentation

Added line "Supported Config

2 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Document Change History**

Renamed

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

3 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Document Change History**

Alignment to the new

Production Errors

Autosar documents

Typos correction.

error reporting

parameters

API

SWS\_BSWGeneral document Updated the document for Extended

Alignment to official naming in other

 Adjustment to ISO 26262: major Clarification of some requirements

Clarification of some requirements.

Added a new requirement for DET

Clarification on some configuration

Clarification of some types used in

Allow more than one configuration

Correction of figures in Chapter 1

RAM test concept documented and

 Requirements tables updated; Wording/grammar changes; Sequence diagram changes;

Document meta information

Small layout adaptations made

Improvement of error reporting

Further maintenance for R4.0

Foreground tests added

Legal disclaimer revised

Legal disclaimer revised

and Chapter 9.

 Generated content corrected/modified.

included;

extended

per test algorithm

macros

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2009-02-04 3.1.2 AUTOSAR CM Updated document to new SWS

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

 Fixed bug 18934 (changes only in chapter 8, no changes in chapter 9

models, UML-diagrams linked to UML-model, general improvements of requirements in preparation of CT-development. No changes in

the technical contents of the

 "Advice for users" revised "Revision Information" added

 File include structure updated "Modified Hamming code" test

RamTst\_Continue() changed to

Configuration description corrected

Tables generated from UML-

and chapter 10)

specification.

removed

Initial release

RamTst\_Stop() &

"asynchronous" Dem API updated

 descriptions optimized Legal disclaimer revised

4 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Document Change History**

**Date Release Changed by Change Description**

Technical Office

Technical Office

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

5 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

8 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

Figure 1: Phases of RAM Test module [.......................................................................11](#page-10-0) [Figure 2: Configured memory blocks for background memory test............................14](#page-13-0) Figure 3: Main Function Schedule [..............................................................................14](#page-13-1) [Figure 4: Initialization and foreground Run Full Test of the RAM Test module](#page-60-0) .........61 [Figure 5: Deinitialization and foreground Run Partial Test of the RAM Test module.62](#page-61-0) Figure 6: Change Number of Tested Cells [.................................................................63](#page-62-3) [Figure 7: Set and Select Algorithm Parameters](#page-62-4) .........................................................63 Figure 8: Get Algorithm Parameters [...........................................................................64](#page-63-2) Figure 9: Get test execution status [.............................................................................64](#page-63-3) Figure 10: Get Test Result [..........................................................................................65](#page-64-3) [Figure 11: Get Test Result per Block..........................................................................65](#page-64-4) Figure 12: Get Test Algorithm [.....................................................................................65](#page-64-5) Figure 13: Get Number of Tested Cells [......................................................................66](#page-65-0) [Figure 14: RAM Test Configuration Overview](#page-68-1) ............................................................69 [Figure 15: RamTstCommon........................................................................................81](#page-80-1) Figure 16: RamTstAlgorithms [.....................................................................................84](#page-83-1) [Figure 17: RamTstConfigParams................................................................................87](#page-86-1) [Figure 18: RamTstAlgParams.....................................................................................92](#page-91-1) Figure 19: RamTstBlockParams [.................................................................................96](#page-95-2) Figure 20: RamTstPublishedInformation [....................................................................97](#page-96-1)

**List of Figures**

9 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

test the contents of the RAM. RAM used for registers is also tested.

Basic Software module "RAM Test".

used in the AUTOSAR specification.

the Diagnostic Event Manager (DEM).

for a 16-bit processor.

further parameters).

This document specifies the functionality, API and configuration of the AUTOSAR

The RAM Test is a test of the physical health of the RAM cells. It is not intended to

Within this document, a RAM cell is understood as the unit of memory, which can be individually addressed by the processor. Thus the cell size in bits is for example 16

architecture. ISO 26262 only establishes a distinction between three basic coverage levels Low (60%), Medium (90%) and High (99%) [\[11\].](#page-18-4) This basic distinction is also

An ECU safety analysis must be performed to determine which RAM Test diagnostic coverage rate (Low, Medium or High) is required. Appropriate RAM Test algorithms and further configuration parameters are then selected at compile time. At run time, the application software may choose between the compiled algorithms (and between

A RAM Test may be called synchronously by the test environment (hereafter called "foreground test") or may be called in a cyclic manner by an OS task or other cyclic calling method (hereafter called "background test"). The test environment may select test parameters, start and stop the test, and get status reports. Development errors are reported to the Default Error Tracer (DET) and production errors are reported to

Different algorithms exist to test RAM. They target different sets of fault models, achieve different coverages, result in different runtimes and are either destructive or

non-destructive. Coverage also depends on the underlying physical RAM

10 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

 For foreground testing, RamTst\_RunFullTest() or RamTst\_RunPartialTest() is called once, and is not interruptible by routines which access the tested memory area (this has to be controlled by the test environment). It tests with one algorithm

 For background testing, RamTst\_MainFunction() is called periodically by a scheduler, and is interruptible. One complete test consists of testing with one algorithm over the memory space defined by the currently selected configuration.

The RamTst module consists of a RamTst\_MainFunction() for background testing, the APIs for foreground testing, several configuration and status APIs (Application

RamTst\_Init Prepare resources for testing as necessary. Initialize the test

RamTst\_Allow Permit the RamTst\_MainFunction() to perform testing at its next

RamTst\_Stop Prohibit the RamTst\_MainFunction() from performing tests at its

RamTst\_Suspend Temporarily prohibit the RamTst\_MainFunction() from performing

after initialization is complete. RamTst\_DeInit Reset all used registers to reset values, and release all used

test parameters are retained.

RamTst\_MainFunction() is the scheduled function for background testing.

This complete test is split up over many scheduled calls.

RamTst\_Resume Permits the RamTst\_MainFunction() to continue testing at the

RamTst\_RunFullTest Test the entire RAM space without interruption. RamTst\_Stop must be called prior to calling this API. RamTst\_RunPartialTest Test the portion of the RAM defined by the API. RamTst\_Stop or

continues according to the saved test parameters.

RamTst\_Suspend must be called prior to calling this API.

*DEFINITION*

execution state as necessary. Proceed to "test stopped" state

next scheduled call. When RamTst\_Stop is called, testing stops after the current atomic sequence. Test status is retained, but test parameters (block number, loop count, etc.) are discarded.

tests at its next scheduled call. When RamTst\_Suspend is called, testing stops after the current atomic sequence. Test status and

point where it was suspended, at its next scheduled call. Testing

Programming Interface), and several configuration containers.

resources.

*TEST PARAMETER AND FEEDBACK APIs*

RamTst\_GetVersionInfo RamTst\_GetExecutionStatus

RamTst\_GetTestResult

RamTst\_GetAlgParams RamTst\_GetTestAlgorithm

RamTst\_SelectAlgParams

RamTst\_GetTestResultPerBlock

RamTst\_GetNumberOfTestedCells

RamTst\_ChangeNumberOfTestedCells

scheduled call.

*TEST FUNCTION APIs*

Test running

T2 T3

Test stopped

T 1

11 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

over the memory space (or a subset in case of partial test) defined by the selected

(Reset)

T4

T6

T9

T10

T7

T5

The state chart below shows the various states of the test execution.

configuration.

<span id="page-10-0"></span>Figure 1: Phases of RAM Test module

T8

De-initialized

Test suspended

12 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

Event Event Trigger T1 API: RamTst\_Init

T3 API: RamTst\_Stop

T4 API: RamTst\_Suspend

T5 API: RamTst\_Resume

T6 API: RamTst\_DeInit T7 API: RamTst\_Stop T8 API: RamTst\_DeInit T9 API: RamTst\_DeInit T10 API: RamTst\_Init

T2 API: RamTst\_RunFullTest

API: RamTst\_Allow

API: RamTst\_RunPartialTest

(or end of RamTst\_RunFullTest) (or end of RamTst\_RunPartialTest)

(or end of RamTst\_RunPartialTest)

API: RamTst\_RunPartialTest

Note: The state "test running" does not necessarily mean that testing is continuously

background testing, it only means that RamTst\_MainFunction() is permitted to test a

All APIs and configuration variables are fully defined elsewhere within this document.

**Test Stopped**

**Test Ru**

**(or Allowed)**

**nning**

**API allowable in this State?**

**Test**

**Suspended**

**Test** 

**De-initialize**

**d**

The following table shows, which APIs are allowed to be called in each state. For any cell in the table where there is an "N", there should be a corresponding DET error

In the actual specification, this state is further divided into "test allowed" and "test running". The state "test allowed" is only used in the initial phase of a background test; for the big picture given in this overview this difference has been neglected

being performed. For foreground testing, it does mean that the test is directly performed by an API call and RamTst\_MainFunction() is not scheduled. For

small portion of the RAM when it is called periodically by the scheduler.

RamTst\_Init N N N Y RamTst\_RunFullTest Y N N N RamTst\_RunPartialTest Y N Y N RamTst\_Suspend <sup>1</sup> N Y N N RamTst\_Resume N N Y N RamTst\_Stop N Y Y N RamTst\_Allow <sup>2</sup> Y N N N RamTst\_DeInit Y Y Y N

assigned.

**APIs** 

**in the state chart**

API: Application Programming Interface

**which cause a change of state** 

**API allowable in this State?**

**Test**

**Suspended**

**Test**

**De-initialize**

**d**

**Test Stopped**

**Test Running**

**(or Allowed)**

**APIs which do not cause a change of state**

NOTES:

any test itself.

RamTst\_SelectAlgParams.

RamTst\_GetVersionInfo Y Y Y Y RamTst\_GetExecutionStatus Y Y Y N RamTst\_GetTestResult Y Y Y N RamTst\_GetTestResultPerBlock Y Y Y N RamTst\_GetAlgParams Y Y Y N RamTst\_GetTestAlgorithm Y Y Y N RamTst\_GetNumberOfTestedCells Y Y Y N RamTst\_SelectAlgParams <sup>3</sup> Y N N N RamTst\_ChangeNumberOfTestedCells <sup>4</sup> Y N N N

<sup>1</sup>RamTst\_Suspend causes a state change to "test suspended" at the end of the current

<sup>3</sup>RamTst\_Stop must first be called before selecting another configuration parameter set by

RamTst\_ChangeNumberOfTestedCells is not relevant.

RamTst\_MainFunction() atomic sequence if RamTst\_MainFunction() is actively testing. <sup>2</sup>RamTst\_Allow is called to permit the RamTst\_MainFunction() to test when called, it does not initiate

<sup>4</sup> RamTst\_ChangeNumberOfTestedCells operates at the end of the current RamTst\_MainFunction() atomic sequence if RamTst\_MainFunction() is actively testing. For a foreground test,

13 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

i

2

RAMTST\_ALG\_PARAMS\_ID 1

END\_ADDRESS, BLOCK\_ID B

END\_ADDRESS, BLOCK\_ID n-1 START\_ADDRESS, BLOCK\_ID n

END\_ADDRESS, BLOCK\_ID n

14 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

Example of time needed to complete a higher priority task Scheduled task: RamTst\_MainFunction()

Ramtst\_MainFunction() is entered, and is in "test running" state

Ramtst\_MainFunction() returns, but stays in "test running" state until complete test is finished

END\_ADDRESS, BLOCK\_ID n

...

Test is finished . MainFunction() will repeat testing at the first block.

t

The following figure shows how RamTst\_MainFunction() is called by the scheduler,

 After completing a RAM test, RamTst\_MainFunction() begins a new test at the next scheduled time, starting at the START\_ADDRESS of the first RAM block. In the example below, the test is performed using RAMTST\_ALG\_PARAMS\_ID1 over its preconfigured memory block definitions (BLOCK\_ID's A through n),

1 2 3 ... ... ... ………... ... ... ... ... ... ... ... ... ... ... ... ... z

and how it can be interrupted between atomic pieces by higher priority tasks.

Scheduled task: Ramtst\_MainFunction()

Time needed to complete one atomic test unit

<span id="page-13-0"></span>Figure 2: Configured memory blocks for background memory test

START\_ADDRESS, BLOCK\_ID n-1

<span id="page-13-1"></span>Figure 3: Main Function Schedule

Scheduled task: Ramtst\_MainFunction()

in z calls to MainFunction().

START\_ADDRESS, BLOCK\_ID A

Time needed to test RamTstNumberOfTestedCells with the selected algorithm, (if not interrupted by a higher-priority task)

The following figure shows how blocks are configured for an algorithm, and how RamTst\_MainFunction() then tests the memory cells for each block in a background

> END\_ADDRESS, BLOCK\_ID A

START\_ADDRESS, BLOCK\_ID A

START\_ADDRESS, BLOCK\_ID B

START\_ADDRESS, BLOCK\_ID n

 The scheduler calls MainFunction periodically, testing the RamTstNumberOftestedCellds at each scheduled call. A complete RAM test is defined as running one algorithm over all of that algorithm's configured memory blocks.

RAM BLOCK A

RAM BLOCK B

RAM BLOCK n

END\_ADDRESS, BLOCK\_ID A

RamTstNumberOfTestedCells in **one scheduled call to MainFunction**

n = NUMBER\_OF\_BLOCKS

test.

15 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

RamTst\_MainFunction() scheduled call, test status information must be maintained

The RamTstNumberOfTestedCells default is set by configuration (pre-compile or link)

RamTst\_ChangeNumberOfTestedCells. This capability, for example, could be used

bandwidth task in order to prevent task overruns. Such a situation could occur when

RamTstNumberOfTestedCells may not exceed RamTstMaxNumberOfTestedCells.

RamTstAlgParams container is defined and documented by the implementer. This maximum should be equal to the sum of the block sizes as defined by the block descriptions. The integrator sets RamTstExtNumberOfTestedCells to this absolute

in the RamTstAlgParams container and applies to every block defined within an algorithm, but can be different for each RamTstAlgParams, thus can be different for

different algorithms or for different parameter sets for the same algorithm. RamTstNumberOfTestedCells can be changed during runtime using the API

to reduce the duration of the RAM test task before running some other high-

RamTstNumberOfTestedCells is only applicable to background testing.

The absolute maximum size of RamTstNumberOfTestedCells for a given

maximum value (pre-compile or link) in the RamTstAlgParams container. RamTstExtNumberOfTestedCells is not changeable during run time.

RamTstMaxNumberOfTestedCells for each RamTstAlgParams container. The

RamTstExtNumberOfTestedCells. RamTstMaxNumberOfTestedCells is not

integrator must carefully select RamTstMaxNumberOfTestedCells such that it puts an upper limit on the run time of RamTst\_MainFunction() in a background task according

The minimum value of RamTstNumberOfTestedCells is defined and documented by the implementer. The minimum should be defined as one cell unless there is some physical reason for a larger minimum. The integrator configures (pre-compile or link) the RamTstMinNumberOfTestedCells to be greater than or equal to the minimum defined by the implementer. RamTstMinNumberOfTestedCells applies to the entire RAM test module, and not to individual algorithms or parameter sets. It is configured in the RamTstConfigParams container. RamTstMinNumberOfTestedCells is not

The cell size (in terms of bits) is also defined by the implementer and cannot be changed at integration time, as it should be a fixed value for a given processor. Therefore the corresponding parameter is specified as a published parameter (see

The integrator also configures (pre-compile or link) the

to the system needs for throughput. In no case should

changeable during run time.

changeable during run time.

for each block separately.

chapter 10.3).

RamTstMaxNumberOfTestedCells be set to a value greater than

No matter how many blocks or partial blocks are tested in one

unusual conditions in a vehicle cause a normally dormant special algorithm to

RamTstNumberOfTestedCells

become active.

16 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

algorithm) is selected by calling the API RamTst\_SelectAlgParams before calling the

"Full" and "Partial" refers to full or partial memory, and **not** the full or partial set of algorithms over the memory space. The test is performed over the specified memory

area using only one algorithm. The desired parameter set (which includes the

RamTst\_MainFunction() .

during a scheduled call.

RamTst\_MainFunction():

atomic sequence.

question-type APIs.

which block it is in;

 status of the test; overall test results;

test results for each block.

call at the next (saved) address.

regarding crossing into the next block.)

and repeats testing at the first block.

(if configured) and continues testing.

RamTst\_RunFullTest, RamTst\_RunPartialTest

which algorithm it is using;

start and end addresses of each block;

which address to start at in the next call;

further parameters for the test (see chapter [7.5\)](#page-33-0)

When the end of a block is reached during a scheduled call,

number of cells to test at each call

Knows inherently:

Remembers:

foreground test API.

A **background** test is performed by the scheduler periodically calling the

selected algorithm, until the entire defined area of RAM is tested. This

RamTst\_MainFunction() to test a RamTstNumberOfTestedCells of memory using the

Is made up of one or more atomic (i.e. uninterruptable) pieces of code. The

 At the end of each atomic piece, internal flags are checked to see if an OS task has changed any parameter of the state chart, and to respond to

When RamTstNumberOfTestedCells is reached, RamTst\_MainFunction()

ends testing for that scheduled call, and starts testing in the next scheduled

RamTst\_MainFunction() continues testing at the beginning of the next block, and continues until RamTstNumberOfTestedCells is reached. (Note: The atomic test sequence should be careful to take into account any issues

When all blocks are fully tested, RamTst\_MainFunction() issues a notification

If there is an error during testing, RamTst\_MainFunction() issues a notification

number of cells that can be tested in one atomic sequence is considered as implementation specific, thus it is not determined by any (standardized)

RamTstMinNumberOfTestedCells are completely tested during one atomic sequence. It should be noted, that in general the detection of coupling faults between cells is limited to those cells which are tested together in the same

RamTst\_MainFunction() can be interrupted at the end of each atomic sequence

configuration parameter. However, it is expected that at least

which memory blocks must be tested for this algorithm,

17 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

Note that due to the possibility of testing larger memory areas without interruption the fault coverage of foreground tests is in general better than of background test for the

The user calls RamTst\_RunFullTest with no arguments (the test parameter set is selected before). This test is normally used for a full RAM check at system startup or

The user calls RamTst\_RunPartialTest with one argument specifying the desired block to be tested. This test is used for example to check a specified memory section immediately before using that memory. This capability is to enable a system safety

RamTst\_SelectAlgParams to chose the desired parameter set

RamTst\_SelectAlgParams to chose the desired parameter set

RamTst\_RunPartialTest (ChosenBlock)

or if background test shall continue afterwards:

RamTst\_RunPartialTest (ChosenBlock)

same algorithm.

shutdown.

Sequence:

concept.

Sequence:

RamTst\_Stop

RamTst\_Suspend

RamTst\_Stop

RamTst\_RunFullTest

RamTst\_RunPartialTest API:

RamTst\_RunFullTest API:

18 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-17-0"></span>**2 Acronyms and Abbreviations**

CRC Cyclic Redundancy Check DEM Diagnostic Event Manager

DET Default Error Tracer DMA Direct Memory Access ECC Error Correction Code NMI Non Maskable Interrupt RAM Random Access Memory

sending software entity is possible.

*Description:*

API Application Programming Interface

Note: These definition are copied from the AUTOSAR\_TR\_Glossary.pdf

functional units has to be implemented as remote procedure call.

**Synchronous**: A communication is synchronous when the calling software entity is blocked until the called operation is evaluated. The calling software entity continues its operation by getting the result. Synchronous communication between distributed

**Asynchronous**: Asynchronous communication does not block the sending software entity. The sending software entity continues its operation without getting a response from the communication partner(s). There could be an acknowledgement by the communication system about the sending of the information. A later response to the

*Abbreviation / Acronym:*

Definitions

19 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

[8] D1.5-General Architecture; ITEA/EAST-EEA, Version 1.0; chapter 3, page 72

[9] D2.1-Embedded Basic Software Structure Requirements; ITEA/EAST-EEA,

[10] D2.2-Description of existing solutions; ITEA/EAST-EEA, Version 1.0 or

<span id="page-18-4"></span>[11] ISO 26262-5:2018 - Road vehicles - Functional Safety, Part 5: Product

AUTOSAR provides a General Specification on Basic Software modules [\[7\]](#page-18-5) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

development at the hardware level [http://www.iso.org.](http://www.iso.org/)

<span id="page-18-0"></span>**3 Related Documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleLis.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

[5] Requirements on RAM Test AUTOSAR\_SRS\_RAMTest.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[6] Basic Software Module Description Template

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-18-2"></span>**3.2 Related Standards and Norms**

Version 1.0 or higher.

<span id="page-18-3"></span>**3.3 Related specification**

required specification for RAM Test.

BSW General), which is also valid for RAM Test.

et seq.

higher.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-18-5"></span>[7] General Specification of Basic Software Modules

<span id="page-18-6"></span>[3] General Requirements on Basic Software Modules

<span id="page-18-1"></span>**3.1 Input Documents** 

20 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

Full RAM tests shall be allowed whenever atomicity across cores can be guaranteed,

1. Before the master core has activated any other core.

2. When all cores except one have entered sleep mode.

<span id="page-19-0"></span>**4 Constraints and Assumptions**

<span id="page-19-1"></span>**4.1 Limitations**

pieces in order to accomplish this.

Note: To achieve ISO 26262 compliance, the software implementation must be according to the requirements of ISO 26262 for the required safety integrity level

<span id="page-19-3"></span>**[SWS\_RamTst\_00002]** ⌈ During the execution of a RAM test algorithm, no other

In case of background test, the testing code shall be implemented in small atomic

In case of foreground test, it is assumed that the test environment provides the

ensure data consistency (e.g. during an NMI, or during a DMA transfer).

The rationale behind this requirement is the incapability of the RAM test module to

**[SWS\_RamTst\_00082]** ⌈ The implementer shall provide integration hints for each

When testing shared memory in a multi-core system it might not be possible to get exclusive access to more than one memory cell via interrupt locking. In this case, the

In a multi-core system, disabling the interrupts does not guarantee atomicity for more than a single memory access. Since a RAM test operation consists of more than a single memory access, a more sophisticated mechanism is needed to realize

atomicity. Therefore, different solutions for shared and non-shared RAM are required.

A full test shall be executed when only a single core is running. In a Master-Slave system, this is possible during the initial boot phase while only the master core is active. Additionally full tests can be performed during ECU sleep mode. This allows the EcuM to delay the sleep state of one of the cores to perform a RAM tests on that

usage of a test configuration for shared memory blocks must be restricted to foreground tests and to specific ECU states, see [3](#page-18-0) [Related Documentation](#page-18-0) and

(ASIL A, ASIL B, ASIL C or ASIL D) of the safety goals of the system.

software shall be allowed to modify the RAM area under test. ⌋()

conditions for exclusive access to the tested RAM area.

algorithm, e.g. "do not use in parallel with a DMA". ⌋()

[SWS\\_RamTst\\_00203](#page-34-0) for additional information.

<span id="page-19-2"></span>**4.2 Full RAM Test**

known moments are,

core.

21 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

During normal operation, the memory is split into non-shared and shared parts. The integrator has to specify for each ALGORITHM\_ID the memory areas on which the algorithm works. A non-shared area is owned by a specific core and can be tested by

the code running on that core as in the single core case. Lack of atomicity in MC

<span id="page-20-0"></span>**4.3 Partial RAM Test**

No restrictions.

causes problems for shared memory.

<span id="page-20-1"></span>**4.4 Applicability to Car Domains**

22 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-21-0"></span>**5 Dependencies to Other Modules**

blocks are not accessed by other modules.

tests in certain ECU states.

bocks and a test algorithm.

analysis.

An actual selected parameter set for a RAM test basically consists of a set of RAM

Within each parameter set, the detailed definition of the blocks to be tested, e.g. their start/end address, must be configured at pre-compile or link time. Further parameters

The available parameter sets for the RAM blocks and test algorithms must be configured at pre-compile time. The software responsible for monitoring the RAM state of health must then select an appropriate parameter set, (it can also switch between several ones at runtime), according to the results of the ECU safety

controlling the details of the test are explained later in the document (see [7.5\)](#page-33-0).

For background testing, the ECU State Manager or the BSW Scheduler must

In development mode the error-hook function of module DET will be called.

schedule the RAM Test main function. The number of cells tested in one cycle is set as a default at pre-compile or link time based upon the needs of the scheduler. This size may be changed during runtime to accommodate a change in the schedule. In addition, the parameter set used for the background test may be switched during runtime, so that e.g. certain critical blocks can be tested in certain ECU states with higher coverage than in other ECU states or uncritical blocks can be excluded from

immediately (in the foreground), then the test environment is responsible to mask interrupts as desired or to call the test in a particular situation, where the tested

If the test environment calls a RAM Test API to test all or part of the RAM

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00007, SWS\_RamTst\_00099

23 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-22-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

platforms.

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

modules

demands

SRS\_BSW\_00172 The scheduling strategy that

SRS\_BSW\_00168 SW components shall be

SW

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00005 Modules of the \mu C

**Requirement Description Satisfied by**

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

modules above the \mu C Abstraction Layer (MCAL) shall not be processor and compiler dependent.

be documented according to

all Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex drivers or

tested by a function defined in a common API in the Basis-

Components shall provide information about their dependency from faults, signal qualities, driver

is built inside the Basic Software Modules shall be compatible with the strategy

used in the system

a common standard.

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00221

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00067

SWS\_RamTst\_00033, SWS\_RamTst\_00037, SWS\_RamTst\_00039, SWS\_RamTst\_00040, SWS\_RamTst\_00095, SWS\_RamTst\_00097, SWS\_RamTst\_00170, SWS\_RamTst\_00172, SWS\_RamTst\_00210, SWS\_RamTst\_00214

SWS\_RamTst\_00102, SWS\_RamTst\_00103

SWS\_RamTst\_00011, SWS\_RamTst\_00067, SWS\_RamTst\_00071, SWS\_RamTst\_00111,

SWS\_RamTst\_00221

24 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic Software

reentrant

service routine

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00337 Classification of development errors

able to shutdown

relevant error status

SRS\_BSW\_00312 Shared code shall be

Modules shall only import the

necessary information

Modules shall only export information needed by other

Modules shall be compiler and platform independent

Modules shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

shall separate the interrupt frame definition from the

AUTOSAR Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be kept short

Modules shall avoid the duplication of code

shall strictly separate error and status information

shall be specified if it is called from interrupt context or not

SWS\_RamTst\_00213, SWS\_RamTst\_00216, SWS\_RamTst\_01002, SWS\_RamTst\_01005,

SWS\_RamTst\_00026, SWS\_RamTst\_00027

SWS\_RamTst\_01008

SWS\_RamTst\_00058

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00099

SWS\_RamTst\_00110

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00067, SWS\_RamTst\_01002, SWS\_RamTst\_01005, SWS\_RamTst\_01008

SWS\_RamTst\_NA\_00999

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00345 BSW Modules shall support

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00374 All Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall

boolean type

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00379 All software modules shall

SRS\_BSW\_00383 The Basic Software Module

notifications

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00399 Parameter-sets shall be

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00347 A Naming seperation of

informations

contains all needed

link-time configuration

pre-compile configuration

different instances of BSW drivers shall be in place

target and compiler specific scope shall be placed and organized in a single type

functions implemented by AUTOSAR Basic Software Modules shall be void

of each AUTOSAR Basic Software Module shall be named according the defined

shall provide a readable module vendor identification

report wake-up reasons

provide a module identifier in the header file and in the module XML description file.

specifications shall specify which other configuration files from other modules they use at least in the description

configuration and conditions

segment and shall be loaded

for detecting an error

located in a separate

after the code

25 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00081

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00006

SWS\_RamTst\_00109

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_01012

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00093, SWS\_RamTst\_01011,

26 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00402 Each module shall provide

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

state

SRS\_BSW\_00425 The BSW module description

objects

BSW modules

SRS\_BSW\_00426 BSW Modules shall ensure

configurable

fully operational.

within the Dem

the SW-C Template

from multiple sets of parameters after code has been loaded and started

version information

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

dedicated module implementation

the instances of BSW modules shall be done

pointer to a configuration structure as single parameter

the SW-C shall report error events only after the Dem is

status information is done

AUTOSAR interfaces shall be describable with the means of

processing functions shall not be allowed to enter a wait

template shall provide means to model the defined trigger conditions of schedulable

data consistency of data which is shared between

be initialized shall be

SWS\_RamTst\_00221

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00036, SWS\_RamTst\_00107

SWS\_RamTst\_00026, SWS\_RamTst\_00027, SWS\_RamTst\_00063, SWS\_RamTst\_00224, SWS\_RamTst\_00225, SWS\_RamTst\_00226

SWS\_RamTst\_00083, SWS\_RamTst\_00105

SWS\_RamTst\_00008, SWS\_RamTst\_00026, SWS\_RamTst\_00059, SWS\_RamTst\_00107,

SWS\_RamTst\_00175

SWS\_RamTst\_00026

SWS\_RamTst\_00108

SWS\_RamTst\_00221

27 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if

sequence

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00437 Memory mapping shall

startup

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

API

SRS\_BSW\_00441 Naming convention for type,

SRS\_BSW\_00449 BSW Service APIs used by

immediately

SRS\_BSW\_00450 A Main function of a un-

SRS\_RamTst\_13800 The number of tested cells

runtime

SRS\_RamTst\_13802 Multiple RAM areas shall be

time

SRS\_RamTst\_13803 A subset of available RAM

SRS\_RamTst\_13804 A subset of the pre-compile

SRS\_RamTst\_13809 It shall be possible to divide

smaller pieces

SRS\_BSW\_00440 The callback function

and documented in the BSW module description template

executed in a specific order or

separate main processing functions for read/receive and write/transmit data path

provide the possibility to define RAM segments which are not to be initialized during

defined in a structure

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

macro and function

Autosar Application Software shall return a Std\_ReturnType

initialized module shall return

configurable at post build/ link

shall be changeable at

Test algorithms shall be selectable at pre-compile time

time selected RAM Check test algorithms shall be selectable at runtime

the RAM test execution into

handle interrupts

SRS\_BSW\_00429 Access to OS is restricted SWS\_RamTst\_NA\_00999

its main processing function(s) has to be

SWS\_RamTst\_00010, SWS\_RamTst\_00011, SWS\_RamTst\_00019, SWS\_RamTst\_00024, SWS\_RamTst\_00038, SWS\_RamTst\_00104

SWS\_RamTst\_00060, SWS\_RamTst\_00061,

SWS\_RamTst\_00061, SWS\_RamTst\_00201

SWS\_RamTst\_00043, SWS\_RamTst\_00044, SWS\_RamTst\_00045, SWS\_RamTst\_00046, SWS\_RamTst\_00113, SWS\_RamTst\_00114

SWS\_RamTst\_00043, SWS\_RamTst\_00044, SWS\_RamTst\_00045, SWS\_RamTst\_00046

SWS\_RamTst\_00043, SWS\_RamTst\_00044

SWS\_RamTst\_00007, SWS\_RamTst\_00026,

SWS\_RamTst\_00200

SWS\_RamTst\_00062

SWS\_RamTst\_00224

SWS\_RamTst\_00225

SWS\_RamTst\_00226

SWS\_RamTst\_00027

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

28 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

SRS\_RamTst\_13810 Current status of RAM test

SRS\_RamTst\_13811 The RAM test module shall

SRS\_RamTst\_13812 The RAM test module shall

SRS\_RamTst\_13816 Effects of Instruction / Data

SRS\_RamTst\_13820 RAM test execution status

account

SRS\_RamTst\_13822 A safety mechanism with low

SRS\_RamTst\_13823 A Test algorithm with medium

SRS\_SPAL\_00157 All drivers and handlers of the

handlers

initialization

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise

operations

operation mode

wake-up reason

SRS\_SPAL\_12067 All driver modules shall set

SRS\_SPAL\_12068 The modules of the MCAL

SRS\_SPAL\_12069 All drivers of the SPAL that

sequence

SRS\_SPAL\_12056 All driver modules shall allow

SRS\_SPAL\_12057 All driver modules shall

SRS\_RamTst\_13824 A Test algorithm with high

interface

execution per block shall be available through a get status

be able to perform its tests in a non-destructive manner

be able to perform its tests in

a destructive manner

queue shall be taken into

shall be provided by a notification mechanism

coverage shall be available

coverage shall be available

coverage shall be available

AUTOSAR Basic Software shall implement notification mechanisms of drivers and

the static configuration of notification mechanism

implement an interface for

support raw value mode

an error if the change of the operation mode leads to degradation of running

their wake-up conditions depending on the selected

wake up from a wake-up interrupt shall report the

shall be initialized in a defined

SRS\_SPAL\_12075 All drivers with random SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00221

SWS\_RamTst\_00146

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_NA\_00999

SWS\_RamTst\_00026, SWS\_RamTst\_00027

SWS\_RamTst\_00033, SWS\_RamTst\_00037, SWS\_RamTst\_00039, SWS\_RamTst\_00040, SWS\_RamTst\_00084, SWS\_RamTst\_00095

29 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

streaming capabilities shall use application buffers

a way that is most efficient in terms of memory and runtime

accessed by its handler or

initialize the configured

for resetting the interrupt flags and calling the according notification function

implement an interface for de-

driver modules shall allow the configuration of specific module parameter types at

initialized by MCAL drivers and/or the MCU driver

a specific behavior after a development error detection

initialization of controller registers shall apply to all driver implementations

settings shall be published

settings shall be combined

and forwarded

SRS\_SPAL\_12078 The drivers shall be coded in

resources

manager

resources

initialization

link time

kept constant

SRS\_SPAL\_12265 Configuration data shall be

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12448 All driver modules shall have

SRS\_SPAL\_12461 Specific rules regarding

SRS\_SPAL\_12462 The register initialization

SRS\_SPAL\_12463 The register initialization

SRS\_SPAL\_12129 The ISRs shall be responsible

SRS\_SPAL\_12163 All driver modules shall

SRS\_SPAL\_12263 The implementation of all

SRS\_SPAL\_12125 All driver modules shall only

SRS\_SPAL\_12092 The driver's API shall be

30 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-29-0"></span>**7 Functional Specification**

test as an asynchronous service. ⌋()

test as an synchronous service. ⌋()

without interruption. ⌋(SRS\_RamTst\_13811)

after the test without needing additional memory for saving.

to clear its CPU internal cache. ⌋(SRS\_RamTst\_13816)

D.1. ⌋(SRS\_RamTst\_13803, SRS\_RamTst\_13822)

Table D.1. ⌋(SRS\_RamTst\_13803, SRS\_RamTst\_13823)

Test internal variables. ⌋(SRS\_RamTst\_13811, SRS\_RamTst\_13812)

time. ⌋(SRS\_RamTst\_13803)

[SWS\\_RamTst\\_00204](#page-30-4)

**[SWS\_RamTst\_00005]** ⌈ The RAM Test module shall provide the background RAM

**[SWS\_RamTst\_00206]** ⌈ The RAM Test module shall provide the foreground RAM

**[SWS\_RamTst\_00063]** ⌈ The configuration process for the RAM Test module shall allow the selection of a subset of different RAM Test algorithms during pre-compile

This subset is to be chosen from the different RAM Test algorithms as specified in [SWS\\_RamTst\\_00224,](#page-29-2) [SWS\\_RamTst\\_00225,](#page-29-3) [SWS\\_RamTst\\_00226,](#page-30-3)

**[SWS\_RamTst\_00060]** ⌈ If non-destructive RAM Test is chosen, the RAM Test module shall save the RAM area to be tested before the module modifies it. The

RAM Test module shall execute the complete procedure (saving, changing, restoring)

Note: "Saving" and "restoring" does not necessarily mean explicit copying actions. If the test algorithm is "transparent" it restores the original content in the tested cells

**[SWS\_RamTst\_00061]** ⌈ For both the destructive and non-destructive options, the RAM Test module shall ensure that the test algorithm does not overwrite the RAM

**[SWS\_RamTst\_00062]** ⌈ After writing to a cell and before reading back, the RAM Test module shall provide the possibility to inject instruction(s) forcing the controller

<span id="page-29-2"></span>**[SWS\_RamTst\_00224]** ⌈ Unless covered by some hardware mechanism the RAM Test module shall provide a test algorithm with low coverage as stated in [\[11\],](#page-18-4) Table

<span id="page-29-3"></span>**[SWS\_RamTst\_00225]** ⌈ Unless covered by some hardware mechanism the RAM Test module shall provide a test algorithm with medium coverage as stated in [\[11\],](#page-18-4)

<span id="page-29-1"></span>**7.1 Requirements**

*code*

RAMTST\_E\_ STATUS\_ FAILURE

RAMTST\_E\_ OUT\_OF\_ RANGE

RAMTST\_E\_

RAMTST\_E\_ PARAM\_ POINTER

UNINIT 0x03

*Error value*

0x01

0x02

0x04

31 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-30-3"></span>**[SWS\_RamTst\_00226]** ⌈ Unless covered by some hardware mechanism the RAM Test module shall provide a test algorithm with high coverage as stated in [\[11\],](#page-18-4) Table

<span id="page-30-4"></span>**[SWS\_RamTst\_00204]** ⌈ Unless covered by some hardware mechanism the RAM

**[SWS\_RamTst\_00221]** ⌈ A processor specific test algorithm is allowed to make use of hardware macros and/or interrupts supporting the detection of data loss (like CRC, ECC) if appropriate. The implementer must describe any interrupt routine in the Basic

Software Module Description and the implementation must follow the general requirements for interrupt handling (see SRS\_BSW\_00427, SRS\_SPAL\_12129, SRS\_BSW\_00325, SRS\_BSW\_00439, SRS\_BSW\_00314). ⌋(SRS\_BSW\_00427, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00439, SRS\_SPAL\_12129)

*Type of error Related error* 

A particular API is called in an unexpected state (see also: SWS\_

API service used without module initialization (see also: SWS\_

RAMTST\_00033, SWS\_RAMTST\_00037, SWS\_RAMTST\_00095, SWS\_ RAMTST\_00097, SWS\_RamTst\_00170, SWS\_RamTst\_00172, SWS\_

API parameter out of specified range (see also: SWS\_RAMTST\_00039, SWS\_RAMTST\_00040, SWS\_RAMTST\_00084, SWS\_RamTst\_00223)

API service called with a NULL pointer (see also: SWS\_RamTst\_00222)

⌋(SRS\_BSW\_00337, SRS\_BSW\_00339, SRS\_BSW\_00385)

Test module shall provide a test algorithm, the RAM Test module may provide additional vendor or hardware specific test algorithms or different variants of the algorithms listed above. These algorithms must be clearly documented by the implementer, especially their fault coverage (for vendor specific configuration

D.1. ⌋(SRS\_RamTst\_13803, SRS\_RamTst\_13824)

parameters see [SWS\\_RamTst\\_00205\)](#page-97-0). ⌋()

<span id="page-30-0"></span>**7.2 Error Classification**

<span id="page-30-1"></span>**7.2.1 Development Errors [SWS\_RamTst\_00067]**⌈

RamTst\_00210, SWS\_RamTst\_00214)

RAMTST\_00089)

<span id="page-30-2"></span>**7.2.2 Runtime Errors** There are no runtime errors.

32 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

In case of successful test result report Pass. In case of an error always report Fail. *Time Required:* If any block test results RAMTST\_RESULT\_NOT\_OK, it shall be

<span id="page-31-0"></span>**7.2.3 Transient Faults** There are no transient faults.

<span id="page-31-1"></span>**7.2.4 Production Errors** There are no production errors.

*Detection Criteria:*

*Detection Criteria:*

*Secondary Parameters:*

*Monitor Frequency* once-per-trip

*Secondary Parameters:*

*Monitor Frequency* continuous

⌋(SRS\_BSW\_00339, SRS\_BSW\_00385)

<span id="page-31-2"></span>**7.2.5 Extended Production Errors**

RamTst\_MainFunction function as described below: *Error Name:* RAMTST\_MAIN\_RAM\_FAILURE

RamTstAlgParams.

See: [SWS\\_RAMTST\\_00011](#page-54-3)

immediately reported as error.

result of at least one block is RAMTST\_RESULT\_NOT\_OK.⌋()

RamTstAlgParams.

See: [SWS\\_RAMTST\\_00213](#page-51-0)

immediately reported as error.

test result of all the blocks is RAMTST\_RESULT\_OK.⌋()

RamTst\_ RunFullTest function as described below: *Error Name:* RAMTST\_RUNFL\_RAM\_FAILURE

*Short Description:* RAM failure during test.

*Short Description:* RAM failure during test.

**[SWS\_RamTst\_01002]**⌈ The RAM Test shall detect extended production error for

*Long Description:* The function RamTst\_MainFunction shall update the overall test result

In case of successful test result report Pass. In case of an error always report Fail. *Time Required:* If any block test results RAMTST\_RESULT\_NOT\_OK, it shall be

<span id="page-31-3"></span>**[SWS\_RamTst\_01003]**⌈ RAM test for RamTst\_MainFunction function shall Fail if test

<span id="page-31-4"></span>**[SWS\_RamTst\_01004]**⌈ RAM test for RamTst\_MainFunction function shall Pass if

**[SWS\_RamTst\_01005]**⌈ The RAM Test shall detect extended production error for

*Long Description:* The function RamTst\_RunFullTest shall update the overall test result

Fail If test result of at least one block is

See [SWS\\_RamTst\\_01007](#page-32-3)

status and error is updated based on the current status of

Pass If test result of all the blocks is RAMTST\_RESULT\_OK.

RamTst\_RunFullTest() tests entire RAM space without any interruption.

RAMTST\_RESULT\_NOT\_OK. See [SWS\\_RamTst\\_01006](#page-32-2)

Fail If test result of at least one block is

See [SWS\\_RamTst\\_01004](#page-31-4)

status and error is updated based on the current status of

Pass If test result of all the blocks is RAMTST\_RESULT\_OK.

RamTst\_MainFunction() tests memory blocks at its next scheduled call.

RAMTST\_RESULT\_NOT\_OK. See [SWS\\_RamTst\\_01003](#page-31-3)

33 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

⌋(SRS\_BSW\_00339, SRS\_BSW\_00385)

<span id="page-32-2"></span>**[SWS\_RamTst\_01006]**⌈ RAM Test for RamTst\_ RunFullTest function shall Fail if test

<span id="page-32-3"></span>**[SWS\_RamTst\_01007]**⌈ RAM Test for RamTst\_ RunFullTest function shall Pass If

**[SWS\_RamTst\_01008]**⌈ The RAM Test shall detect extended production error for

*Long Description:* The function RamTst\_RunPartialTest shall update the test result status of

Fail If test result of at least one block is

See [SWS\\_RamTst\\_01010](#page-32-5)

RamTst\_RunPartialTest() tests portion of the RAM. In case of successful test result report Pass. In case of an error always report Fail. *Time Required:* If any block test results RAMTST\_RESULT\_NOT\_OK, it shall be

<span id="page-32-4"></span>**[SWS\_RamTst\_01009]**⌈ RAM Test for RamTst\_ RunPartialTest function function

<span id="page-32-5"></span>**[SWS\_RamTst\_01010]**⌈ RAM Test for RamTst\_ RunPartialTest function function

**[SWS\_RamTst\_00089]** ⌈ The function RamTst\_Init shall be called first before

**[SWS\_RamTst\_00069]** ⌈ Additional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the RAM Test

calling any other RAM test functions. If this sequence is not respected, the error code RAMTST\_E\_UNINIT shall be reported to the Default Error Tracer (if development

shall Fail if test result of at least one block is RAMTST\_RESULT\_NOT\_OK.⌋()

shall Pass If test result of all the blocks is RAMTST\_RESULT\_OK.⌋()

the tested block and error is updated based on the current status of

Pass If test result of all the blocks is RAMTST\_RESULT\_OK.

RAMTST\_RESULT\_NOT\_OK. See [SWS\\_RamTst\\_01009](#page-32-4)

result of at least one block is RAMTST\_RESULT\_NOT\_OK.⌋()

test result of all the blocks is RAMTST\_RESULT\_OK.⌋()

RamTst\_ RunPartialTest function as described below: *Error Name:* RAMTST\_PART\_RAM\_FAILURE

RamTstAlgParams.

See: [SWS\\_RAMTST\\_00216](#page-53-0)

immediately reported as error.

*Short Description:* RAM failure during test.

*Detection Criteria:*

*Secondary Parameters:*

<span id="page-32-0"></span>**7.3 Error Detection**

error detection is enabled). ⌋()

<span id="page-32-1"></span>**7.4 Error Notification**

*Monitor Frequency* once-per-trip

⌋(SRS\_BSW\_00339, SRS\_BSW\_00385)

34 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

been tested and no block result is RAMTST\_RESULT\_NOT\_OK.

device specific implementation specification. The classification and enumeration shall

This sections contains detailed specifications items which hold for the foreground test

memory blocks to be tested and several attributes controlling the behavior of the test.

RamTstAlgParams, that none of the RamTstAlgParams must necessarily contain all memory blocks and that (in general) for foreground and background tests different RamTstAlgParams can be selected. This allows for a flexible approach of usings

<span id="page-33-2"></span>**[SWS\_RamTst\_00200]** ⌈ If the configuration parameter RamTstTestPolicy for a block is set to RAMTEST\_NON\_DESTRUCTIVE, the test algorithm shall restore the original memory content of the tested cells of this block after the test (given that no

Hint: For a transparent test algorithm, this behavior is automatically fulfilled without

<span id="page-33-3"></span>**[SWS\_RamTst\_00201]** ⌈ If the configuration parameter RamTstTestPolicy for a block is set to RAMTEST\_DESTRUCTIVE, the test algorithm shall fill the tested cells

RamTst\_FillPattern (given that no error is detected). ⌋(SRS\_RamTst\_13812)

Hint: For a transparent test algorithm, specifying this option would mean runtime overhead. For a non-transparent algorithm, the runtime overhead can be minimized, if the fill pattern corresponds to a constant value left behind by the algorithm anyhow.

<span id="page-33-1"></span>**[SWS\_RamTst\_00202]** ⌈ The overall test result – for the set of blocks in the current

RAMTST\_RESULT\_NOT\_TESTED if no test was started yet (after reset or de-

RAMTST\_RESULT\_UNDEFINED if a test was started, not all blocks have yet

additional overhead. For a non-transparent test algorithm, this option means

overhead in runtime/memory in order to save and restore the content.

after the test with the bit pattern defined for this block by parameter

This requirement shall ensure reproducible behavior.

RamTstAlgParams – shall be

init).

**[SWS\_RamTst\_00071]** ⌈ Production errors shall be reported to Diagnostic Event

Manager (DEM) via the Dem\_SetEventStatus API. ⌋(SRS\_BSW\_00339)

Both foreground of background tests are controlled by the currently selected parameter set RamTstAlgParams which defines the test algorithm, the set of

Note that the same test algorithm can be used as part of several different

the tests differently in specific ECU modes or for different types of memory.

be compatible to the errors listed above in SWS\_RamTst\_00067. ⌋()

<span id="page-33-0"></span>**7.5 General Test Behavior**

and the background test as well.

error is detected). ⌋(SRS\_RamTst\_13811)

35 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

RAMTST\_RESULT\_OK if all blocks have been tested with result status

<span id="page-34-1"></span>**[SWS\_RamTst\_00207]** ⌈ The test result for a specific block (identified in the given

RAMTST\_RESULT\_OK if all memory cells in this block have been tested

RAMTST\_RESULT\_NOT\_OK if a failure has been detected for at least one

combinations of test algorithms, block configurations and their attributes make sense.

The implementer might want to exclude a certain combination of test algorithm

A certain test algorithm might have to be excluded from background tests due

 Some memory blocks might have to be excluded from background tests due to performance reasons or because an exclusive access cannot be guaranteed

<span id="page-34-0"></span>**[SWS\_RamTst\_00203]** ⌈ The implementer shall document possible restrictions for

background/foreground tests. Where applicable, he shall support this by the definition of predefined or recommended configuration parameter values attached to the BSW

RAMTST\_RESULT\_UNDEFINED if a test on this block is running.

For a given processor type, memory layout and fault model, not all possible

under normal operation (e.g. for shared memory).

the combination of configuration parameters and for their usage in

RAMTST\_RESULT\_NOT\_TESTED if this block is considered as not yet tested.

RAMTST\_RESULT\_NOT\_OK regardless whether all blocks have been already

RAMTST\_RESULT\_NOT\_OK if at least one block test result is

RAMTST\_RESULT\_OK.

tested or not. ⌋()

RamTstAlgParams) – shall be

memory cell in this block. ⌋()

and RamTstTestPolicy.

to performance reason.

This leads to the following requirement:

Module Description. ⌋()

sucessfully.

For example:

36 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

RUNNING 0x02 The RAM Test is currently running.

<span id="page-35-0"></span>**8 API Specification**

This chapter lists data type definitions for the included variables and constants.

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

*Type* --

*Comment* --

UNINIT 0x00 The RAM Test is not initialized or not usable.

SUSPENDED 0x03 The background RAM Test is waiting to be resumed.

STOPPED 0x01 The RAM Test is stopped and ready to be started

in foreground or to be allowed in background.

*Module Header File Imported Type*

implementation specific

*Description* Configuration data structure of the RamTst module.

<span id="page-35-1"></span>**8.1 Imported Types** 

**[SWS\_RamTst\_00098]**⌈

<span id="page-35-2"></span>**8.2 Type Definitions**

<span id="page-35-3"></span>**8.2.1 RamTst\_ConfigType [SWS\_RamTst\_01011]**⌈

*Kind* Structure

*Available via* RamTst.h

<span id="page-35-4"></span>**8.2.2 RamTst\_ExecutionStatusType**

*Name* RamTst\_ExecutionStatusType

RAMTST\_EXECUTION\_

RAMTST\_EXECUTION\_

RAMTST\_EXECUTION\_

RAMTST\_EXECUTION\_

⌋(SRS\_BSW\_00414)

**[SWS\_RamTst\_00189]**⌈

*Kind* Enumeration

*Name* RamTst\_ConfigType

Dem

Std

⌋()

*Elements*

*Range*

37 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Description* Data type used to identify a set of configuration parameters for a test algorithm.

*Range* 0...255 -- --

*Description* This is a status value returned by the API service RamTst\_GetExecutionStatus().

**[SWS\_RamTst\_00006]** ⌈ For the type RamTst\_ExecutionStatusType, the

enumeration value RAMTST\_EXECUTION\_UNINIT shall be the default value after a

TESTED 0x00 The RAM Test is not executed.

RAMTST\_RESULT\_OK 0x01 The RAM Test has been tested with OK result

RAMTST\_RESULT\_NOT\_OK 0x02 The RAM Test has been tested with NOT-

UNDEFINED 0x03 The RAM Test is currently running.

*Description* This is a status value returned by the API service RamTst\_GetTestResult().

**[SWS\_RamTst\_00012]** ⌈ For the type RamTst\_TestResultType (of the overall test result), the enumeration value RAMTST\_RESULT\_NOT\_TESTED shall be the

For more details on the usage of this status see chapter [7.5.](#page-33-0)

OK result.

*Available* 

⌋()

*Range*

*Available* 

⌋()

*via* RamTst.h

default value after a reset. ⌋()

**[SWS\_RamTst\_00191]**⌈

*Kind* Type

*Derived from* uint8

*Available via* RamTst.h

<span id="page-36-1"></span>**8.2.4 RamTst\_AlgParamsIdType**

*Name* RamTst\_AlgParamsIdType

*via* RamTst.h

reset. ⌋(SRS\_BSW\_00406)

**[SWS\_RamTst\_00190]**⌈

*Kind* Enumeration

<span id="page-36-0"></span>**8.2.3 RamTst\_TestResultType**

*Name* RamTst\_TestResultType

RAMTST\_RESULT\_NOT\_

RAMTST\_RESULT\_

38 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Range* 1...(2^32-1) -- --

**[SWS\_RamTst\_00188]** ⌈ For the type RamTst\_AlgParamsIdType, the value 0 shall indicate, that no test parameters (and thus no test algorithm) is selected. This

UNDEFINED 0x00 Undefined algorithm (uninitialized

RAMTST\_TRANSP\_GALPAT\_TEST 0x05 Transparent Galpat test algorithm

RAMTST\_CHECKERBOARD\_TEST 0x01 Checkerboard test algorithm

RAMTST\_MARCH\_TEST 0x02 March test algorithm

RAMTST\_GALPAT\_TEST 0x04 Galpat test algorithm

RAMTST\_ABRAHAM\_TEST 0x06 Abraham test algorithm

**[SWS\_RamTst\_00013]** ⌈ For the type RamTst\_AlgorithmType, the enumeration

**[SWS\_RamTst\_00058]** ⌈ The type RamTst\_AlgorithmType shall contain only the

Note that if vendor specific algorithms were defined (see [SWS\\_RamTst\\_00205\)](#page-97-0), the enumeration fields of RamTst\_AlgorithmType should be extended accordingly by

enumerations of the algorithms selected at pre-compile time. ⌋(SRS\_BSW\_00345)

value RAMTST\_ALGORITHM\_UNDEFINED shall be the default value after reset. ⌋()

*Description* This is a value returned by the API service RamTst\_GetTestAlgorithm().

RAMTST\_WALK\_PATH\_TEST 0x03 Walk path test algorithm

value)

shall be the default value of the corresponding variable after reset. ⌋()

⌋()

*Range*

*Available* 

⌋()

*via* RamTst.h

**[SWS\_RamTst\_00173]**⌈

*Kind* Type

*Derived from* uint32

the implementer (or by a code generator).

<span id="page-37-1"></span>**8.2.6 RamTst\_NumberOfTestedCellsType**

*Name* RamTst\_NumberOfTestedCellsType

<span id="page-37-0"></span>**8.2.5 RamTst\_AlgorithmType**

*Name* RamTst\_AlgorithmType

RAMTST\_ALGORITHM\_

**[SWS\_RamTst\_00227]**⌈

*Kind* Enumeration

39 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**[SWS\_RamTst\_01012]**⌈ The Configuration pointer ConfigPtr shall always have a

*Description* Data type of number of tested RAM cells

This is a list of functions provided for upper layer modules.

)

*Description* Service for RAM Test initialization.

*Range* 1...65535 -- --

void RamTst\_Init (

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

const RamTst\_ConfigType\* ConfigPtr

*Description* Data type used to identify or count RAM blocks given in the test configuration

*Available via* RamTst.h

**[SWS\_RamTst\_00174]**⌈

*Kind* Type

*from* uint16

*Available via* RamTst.h

<span id="page-38-2"></span>**8.3.1 RamTst\_Init [SWS\_RamTst\_00099]**⌈

<span id="page-38-1"></span>**8.3 Function Definitions**

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* RamTst.h

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358)

NULL\_PTR value.⌋( SRS\_BSW\_00414)

*Service Name* RamTst\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Derived* 

⌋()

*Syntax*

<span id="page-38-0"></span>**8.2.7 RamTst\_NumberOfBlocksType**

*Name* RamTst\_NumberOfBlocksType

parameters.

⌋()

40 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

RamTst\_DeInit call, a call to any RamTst Module function (except RamTst\_Init)

**[SWS\_RamTst\_00147]** ⌈ The function RamTst\_DeInit shall deinitialize all RAM Test relevant registers and global variables that were initialized by RamTst\_Init

and change the execution status to RAMTST\_EXECUTION\_UNINIT. ⌋()

If the RAM Test is in the RAMTST\_EXECUTION\_UNINIT state after a

The Configuration pointer ConfigPtr is currently not used and shall therefore be set

**[SWS\_RamTst\_00007]** ⌈ The function RamTst\_Init shall initialize all RAM Test

**[SWS\_RamTst\_00096]** ⌈ If the DET is enabled and the execution status of the RAM Test is not RAMTST\_EXECUTION\_UNINIT, the function RamTst\_Init shall report the error value RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately

void RamTst\_DeInit (

void

)

*Description* Service for RAM Test deinitialization.

relevant registers and global variables and change the execution status to RAMTST\_EXECUTION\_STOPPED. The test is initialized to use the default test

parameter set (RamTstDefaultAlgParamsId) as configured by its RamTstAlgParams container. ⌋(SRS\_BSW\_00101, SRS\_SPAL\_12057)

Note: See also **[\[SWS\\_RamTst\\_00093\]](#page-67-1)** in [10.2.1](#page-66-3) [Variants.](#page-66-3)

NULL\_PTR value.

return. ⌋()

*Syntax*

<span id="page-39-0"></span>**8.3.2 RamTst\_DeInit [SWS\_RamTst\_00146]**⌈

*Service Name* RamTst\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x0c

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_SPAL\_12163)

*Available via* RamTst.h

may result in unknown software behavior.

41 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-40-0"></span>**8.3.3 RamTst\_Stop [SWS\_RamTst\_00100]**⌈

*Syntax*

⌋()

call. ⌋()

*Service Name* RamTst\_Stop

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* RamTst.h

void RamTst\_Stop (

void

)

*Description* Service for stopping the RAM Test.

**[SWS\_RamTst\_00014]** ⌈ When the RamTst\_Stop function is called,

The test result is retained, but test parameters and loop data are not. ⌋()

RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately return.

the function RamTst\_Stop shall report the error value

RamTstStopApi within the container RamTstCommon.

⌋(SRS\_BSW\_00323, SRS\_SPAL\_12448)

*Service Name* RamTst\_Allow

<span id="page-40-1"></span>**8.3.4 RamTst\_Allow [SWS\_RamTst\_00149]**⌈

RamTst\_MainFunction shall still finish the current atomic sequence (if it is

executing), and afterward the status shall be set to RAMTST\_EXECUTION\_STOPPED.

**[SWS\_RamTst\_00148]** ⌈ After a RamTst\_Stop call, RamTst\_MainFunction shall

**[SWS\_RamTst\_00033]** ⌈ If the DET is enabled and the execution status of the RAM Test is not RAMTST\_EXECUTION\_RUNNING or RAMTST\_EXECUTION\_SUSPENDED,

The RamTst\_Stop API can be enabled or disabled by the configuration parameter

not begin testing again when called by the scheduler until after a RamTst\_Allow

42 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Syntax*

⌋()

container. ⌋()

*Syntax*

⌋(SRS\_BSW\_00323)

<span id="page-41-0"></span>**8.3.5 RamTst\_Suspend [SWS\_RamTst\_00150]**⌈

*Service ID [hex]* 0x0d

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* RamTst\_Suspend

)

void

void RamTst\_Allow (

*Description* Service for continuing the RAM Test after calling 'RamTst\_Stop.

**[SWS\_RamTst\_00169]** ⌈ The function RamTst\_Allow shall permit the

(RamTstDefaultAlgParamsId) as configured by its RamTstAlgParams

**[SWS\_RamTst\_00170]** ⌈ If DET is enabled and the execution status is not

stopped. Therefore, it shall change the execution status to

RamTstAllowApi within the container RamTstCommon.

void RamTst\_Suspend (

The test shall be continued with the default test parameter set

RamTst\_MainFunction to perform testing at its next scheduled call, if it had been

RAMTST\_EXECUTION\_RUNNING, if it has been RAMTST\_EXECUTION\_STOPPED.

RAMTST\_EXECUTION\_STOPPED, the function RamTst\_Allow shall report the error value RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately return.

The RamTst\_Allow API can be enabled or disabled by the configuration parameter

void

)

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* RamTst.h

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

43 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Description* Service for suspending current operation of background RAM Test, until

**[SWS\_RamTst\_00171]** ⌈ The function RamTst\_Suspend shall temporarily prohibit the RamTst\_MainFunction from performing tests at its next scheduled call. When

RAMTST\_EXECUTION\_RUNNING, testing stops after the current atomic sequence, test result and current test states are retained and the execution status is changed to

RAMTST\_EXECUTION\_RUNNING, the function RamTst\_Suspend shall report the error value RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately return.

**[SWS\_RamTst\_00172]** ⌈ If DET is enabled and the execution status is not

The RamTst\_Suspend API can be enabled or disabled by the configuration

parameter RamTstSuspendApi within the container RamTstCommon.

void RamTst\_Resume (

void

RESUME is called.

RamTst\_Suspend is called and the execution status is

RAMTST\_EXECUTION\_SUSPENDED. ⌋()

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* RamTst.h

⌋(SRS\_BSW\_00323)

<span id="page-42-0"></span>**8.3.6 RamTst\_Resume [SWS\_RamTst\_00101]**⌈

*Service ID [hex]* 0x0e

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Parameters* 

*Syntax*

*Service Name* RamTst\_Resume

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

)

*Parameters* 

⌋()

44 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Return value* RamTst\_ExecutionStatusType See type definition

**[SWS\_RamTst\_00019]** ⌈ The function RamTst\_GetExecutionStatus shall

*Description* Service returns the current RAM Test execution status.

return the current RAM Test execution status. ⌋(SRS\_RamTst\_13810)

*Description* Service for allowing to continue the background RAM Test at the point is was

suspended, at its next scheduled call. Testing continues according to the saved test

RAMTST\_EXECUTION\_RUNNING if it has been RAMTST\_EXECUTION\_SUSPENDED.

**[SWS\_RamTst\_00037]** ⌈ If DET is enabled and the execution status of the RAM

RamTst\_Resume shall report the error value RAMTST\_E\_STATUS\_FAILURE to the

RamTst\_ExecutionStatusType RamTst\_GetExecutionStatus (

DET, and then immediately return. ⌋(SRS\_BSW\_00323, SRS\_SPAL\_12448)

The RamTst\_Resume API can be enabled or disabled by the configuration

parameter RamTstResumeApi within the container RamTstCommon.

**[SWS\_RamTst\_00018]** ⌈ The function RamTst\_Resume shall permit

Test module is not RAMTST\_EXECUTION\_SUSPENDED, the function

the RamTst\_MainFunction to continue testing at the point where it was

states. The function RamTst\_Resume shall change the execution status to

suspended.

<span id="page-43-0"></span>**8.3.7 RamTst\_GetExecutionStatus**

*Service Name* RamTst\_GetExecutionStatus

)

void

**[SWS\_RamTst\_00102]**⌈

*Service ID [hex]* 0x04

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* RamTst.h

⌋(SRS\_BSW\_00331)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Available via* RamTst.h

⌋()

⌋()

45 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Parameters (in)* BlockID Identifies the block

The RamTst\_GetExecutionStatus API can be enabled or disabled by the configuration parameter RamTst GetExecutionStatusApi within the container

*Return value* RamTst\_TestResultType See type definition

**[SWS\_RamTst\_00024]** ⌈ The function RamTst\_GetTestResult shall return the

The RamTst\_GetTestResult API can be enabled or disabled by the configuration

RamTst\_NumberOfBlocksType BlockID

RamTst\_TestResultType RamTst\_GetTestResultPerBlock (

parameter RamTstGetTestResultApi within the container RamTstCommon.

*Description* Service returns the current RAM Test result.

The test result is determined according to [SWS\\_RamTst\\_00202.](#page-33-1)

current RAM test result. ⌋(SRS\_RamTst\_13810)

<span id="page-44-1"></span>**8.3.9 RamTst\_GetTestResultPerBlock**

)

*Service Name* RamTst\_GetTestResultPerBlock

RamTst\_TestResultType RamTst\_GetTestResult (

RamTstCommon.

*Syntax*

<span id="page-44-0"></span>**8.3.8 RamTst\_GetTestResult**

*Service Name* RamTst\_GetTestResult

)

void

**[SWS\_RamTst\_00103]**⌈

*Service ID [hex]* 0x05

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* RamTst.h

⌋(SRS\_BSW\_00331)

**[SWS\_RamTst\_00104]**⌈

*Service ID [hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

46 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Parameters (out)* versioninfo Pointer to the location / address where to store the version information of this module.

*Parameters (inout)* None

*Parameters (out)* None

*Available via* RamTst.h

⌋(SRS\_RamTst\_13810)

RamTstCommon.

*Syntax*

<span id="page-45-0"></span>**8.3.10 RamTst\_GetVersionInfo**

*Service Name* RamTst\_GetVersionInfo

)

**[SWS\_RamTst\_00109]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)* None

*(inout)* None

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Return value* RamTst\_TestResultType See type definition

*Description* Service returns the current RAM Test result for the specified block.

**[SWS\_RamTst\_00038]** ⌈ The function RamTst\_GetTestResultPerBlock shall

return the current RAM test result for the specified block. ⌋(SRS\_RamTst\_13810)

**[SWS\_RamTst\_00039]** ⌈ If DET is enabled and the BlockID is out of range, the

Hint: "Out of range" means here, that the BlockID does not match to one of the

The RamTst\_GetTestResultPerBlock API can be enabled or disabled by the configuration parameter RamTstGetTestResultPerBlockApi within the container

The test result per block is determined according to [SWS\\_RamTst\\_00207.](#page-34-1)

function RamTst\_GetTestResultPerBlock shall report the error value RAMTST\_E\_OUT\_OF\_RANGE to the DET and return the test result value RAMTST\_RESULT\_UNDEFINED. ⌋(SRS\_BSW\_00323, SRS\_SPAL\_12448)

values configured for the currently selected RamTstAlgParams/

void RamTst\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

RamtstBlockParams/ RamTstBlockId, see [ECUC\\_RamTst\\_00143.](#page-92-0)

47 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Return value* None

⌋(SRS\_BSW\_00407)

*Available via* RamTst.h

<span id="page-46-0"></span>**8.3.11 RamTst\_GetAlgParams**

*Service Name* RamTst\_GetAlgParams

)

void

**[SWS\_RamTst\_00193]**⌈

*Service ID [hex]* 0x12

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* RamTst.h

<span id="page-46-1"></span>**8.3.12 RamTst\_GetTestAlgorithm**

**[SWS\_RamTst\_00106]**⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

⌋()

*Description* Service returns the version information of this module.

If DET is enabled, this function shall report the error value

RAMTST\_E\_PARAM\_POINTER to the DET module. ⌋()

**[SWS\_RamTst\_00222**] ⌈ If the function RamTst\_GetVersionInfo is called with a NULL pointer as parameter, it shall return immediately without any further action, and

The RamTst\_GetVersionInfo API can be enabled or disabled by the configuration

RamTst\_AlgParamsIdType RamTst\_GetAlgParams (

parameter RamTstVersionInfoApi within the container RamTstCommon.

*Return value* RamTst\_AlgParamsIdType See type definition.

*Description* Service returns the ID of the current RAM Test algorithm parameter set.

**[SWS\_RamTst\_00194]** ⌈ The function RamTst\_GetAlgParams shall return the ID

The RamTst\_GetAlgParams API can be enabled or disabled by the configuration

of the currently selected test algorithm parameter set (i.e. the ID of the currently

selected RamTstAlgParams in the container RamTstConfigParams). ⌋()

parameter RamTstGetAlgParamsApi within the container RamTstCommon.

RamTst\_AlgorithmType RamTst\_GetTestAlgorithm (

48 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Service Name* RamTst\_GetTestAlgorithm

)

*Service ID [hex]* 0x07

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* RamTst.h

the current RAM Test algorithm. ⌋()

<span id="page-47-0"></span>**8.3.13 RamTst\_GetNumberOfTestedCells**

*Service Name* RamTst\_GetNumberOfTestedCells

Cells ( void

*Return value* RamTst\_NumberOfTestedCells-Type

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void

*Return value* RamTst\_AlgorithmType See type definition

**[SWS\_RamTst\_00021]** ⌈ The function RamTst\_GetTestAlgorithm shall return

RamTst\_NumberOfTestedCellsType RamTst\_GetNumberOfTested

cycle.

Number of currently tested cells per

The RamTst\_GetTestAlgorithm API can be enabled or disabled by the configuration parameter RamTstGetTestAlgorithmApi within the container

*Description* Service returns the current RAM Test algorithm.

*Syntax*

⌋()

RamTstCommon.

*Syntax*

**[SWS\_RamTst\_00108]**⌈

*Service ID [hex]* 0x09

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

49 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**[SWS\_RamTst\_00083]** ⌈ The function RamTst\_SelectAlgParams shall select the

Note: Depending on the configured content of RamTstAlgParams, this function may be used to select a different test algorithm. But the function may also be used to select a different set of blocks (e.g. for foreground testing) for the same test

*Description* Service returns the current number of tested cells per main-function cycle.

**[SWS\_RamTst\_00034]** ⌈ The function RamTst\_GetNumberofTestedCells shall

The RamTst\_ GetNumberOfTestedCells API can be enabled or disabled by the

configuration parameter RamTstGetNumberOfTestedCellsApi within the

void RamTst\_SelectAlgParams (

*Parameters (in)* NewAlgParamsId Identifies the parameter set to be used.

*Description* Service used to set the test algorithm and its parameter set.

test parameter set (i.e. one of the RamTstAlgParams in the container

RamTstConfigParams) to be used by the RAM Test module.

RamTst\_AlgParamsIdType NewAlgParamsId

*Available via* RamTst.h

container RamTstCommon.

**[SWS\_RamTst\_00105]**⌈

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_RamTst\_13804)

⌋(SRS\_RamTst\_13804)

algorithm.

*Available via* RamTst.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-48-0"></span>**8.3.14 RamTst\_SelectAlgParams**

*Service Name* RamTst\_SelectAlgParams

)

read the current number of tested cells per cycle. ⌋()

⌋(SRS\_RamTst\_13809)

50 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

void RamTst\_ChangeNumberOfTestedCells (

RamTst\_NumberOfTestedCellsType NewNumberOfTestedCells

**[SWS\_RamTst\_00085]** ⌈ The function RamTst\_SelectAlgParams shall re-

"NewAlgParamsId". ⌋()

[ECUC\\_RamTst\\_00179.](#page-87-0)

function. ⌋(SRS\_BSW\_00323)

⌋()

RamTstCommon.

*Syntax*

**[SWS\_RamTst\_00107]**⌈

*Service ID [hex]* 0x08

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

unchanged. ⌋(SRS\_SPAL\_12448)

initialize all RAM Test relevant registers and global variables with the values for the

**[SWS\_RamTst\_00084]** ⌈ If DET is enabled and the parameter "NewAlgParamsId" is out of range, the function RamTst\_SelectAlgParams shall report the error value RAMTST\_E\_OUT\_OF\_RANGE to the DET, leaving the current RamTstAlgParams

Hint: "Out of range" means, that the "NewAlgParamsId" does not match to one of

**[SWS\_RamTst\_00097]** ⌈ If DET is enabled and the execution status of the RAM

RAMTST\_E\_STATUS\_FAILURE to the DET, then immediately return from the

**[SWS\_RamTst\_00094]** ⌈ The function RamTst\_SelectAlgParams shall initialize the test result status (according to [SWS\\_RamTst\\_00207](#page-34-1) and [SWS\\_RamTst\\_00202\)](#page-33-1).

Hint: It makes no sense to keep the previous test results at this point (as it was

due to the selected parameter set, so the previous result could no longer be

The RamTst\_SelectAlgParams API can be enabled or disabled by the configuration parameter RamTstSelectAlgParamsApi within the container

specified in former version of this document), since the block structure might change

RamTst\_GetTestResultPerBlock before calling RamTst\_SelectAlgParams.

interpreted. If the test environment wants to save the previous results, it can easily

the configured values for RamTstAlgParams/RamTstAlgParamsId, see

Test module is not RAMTST\_EXECUTION\_STOPPED, the function

RamTst\_SelectAlgParams shall report the error value

retrieve them via RamTst\_GetTestResult or

<span id="page-49-0"></span>**8.3.15 RamTst\_ChangeNumberOfTestedCells**

)

*Service Name* RamTst\_ChangeNumberOfTestedCells

51 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Parameters (in)* NewNumberOfTestedCells See type definition

**[SWS\_RamTst\_00036]** ⌈ The function RamTst\_ChangeNumberOfTestedCells

*Description* Service changes the current number of tested cells.

shall change the current number of tested cells (for background tests).

**[SWS\_RamTst\_00040]** ⌈ If DET is enabled and the parameter

status RAMTST\_EXECUTION\_STOPPED, the function

tested cells and (if DET is enabled) shall report the error value RAMTST\_E\_STATUS\_FAILURE to the DET. ⌋(SRS\_BSW\_00323,

NewNumberOfTestedCells is out of range ⌋(SRS\_BSW\_00323,

(min= MinNumberOfTestedCells / max = MaxNumberOfTestedCells),

the function RamTst\_ChangeNumberOfTestedCells shall report the error value RAMTST\_E\_OUT\_OF\_RANGE to the DET. The function shall leave the number of

**[SWS\_RamTst\_00095]** ⌈ If the execution status of the RAM Test module is not in the

RamTst\_ChangeNumberOfTestedCells shall not change the current number of

The RamTst\_ ChangeNumberOfTestedCells API can be enabled or disabled by the configuration parameter RamTstChangeNumOfTestedCellsApi within the

void RamTst\_RunFullTest (

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_RamTst\_13800)

SRS\_SPAL\_12448)

tested cells unchanged.

SRS\_SPAL\_12448)

*Syntax*

container RamTstCommon.

<span id="page-50-0"></span>**8.3.16 RamTst\_RunFullTest [SWS\_RamTst\_00195]**⌈

*Service ID [hex]* 0x10

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* RamTst\_RunFullTest

void

)

*Available via* RamTst.h

⌋(SRS\_RamTst\_13800, SRS\_RamTst\_13809)

52 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋()

*Available via* RamTst.h

*Description* Service for executing the full RAM Test in the foreground.

RAMTST\_EXECUTION\_STOPPED, the function RamTst\_RunFullTest shall test all

**[SWS\_RamTst\_00210]** ⌈ If DET is enabled and the execution status of the RAM

RamTst\_RunFullTest shall report the error value RAMTST\_E\_STATUS\_FAILURE

RAMTST\_EXECUTION\_STOPPED, the function RamTst\_RunFullTest shall set the execution status to RAMTST\_EXECUTION\_RUNNING during the test and set it back to

**[SWS\_RamTst\_00212]** ⌈ The function RamTst\_RunFullTest shall update the test

<span id="page-51-0"></span>**[SWS\_RamTst\_00213]** ⌈ The function RamTst\_RunFullTest shall update the

The RamTst\_RunFullTest API can be enabled or disabled by the configuration parameter RamTstRunFullTestApi within the container RamTstCommon.

Destruction or restoration of the memory content are handled according to the

For pre-conditions on the function RamTst\_RunFullTest, see requirement

overall test result status according to [SWS\\_RamTst\\_00202.](#page-33-1) If at least one block test result is RAMTST\_RESULT\_NOT\_OK, then the function shall report the production

**[SWS\_RamTst\_00196]** ⌈ If the RAM Test execution status is

RAM blocks defined in the selected RamTstAlgParams. ⌋()

Test module is not RAMTST\_EXECUTION\_STOPPED, the function

to the DET, and then immediately return. ⌋(SRS\_BSW\_00323)

**[SWS\_RamTst\_00211]** ⌈ If the RAM Test execution status is

result status of single blocks according to [SWS\\_RamTst\\_00207.](#page-34-1) ⌋()

error RAMTST\_RUNFL\_RAM\_FAILURE to the DEM. ⌋(SRS\_BSW\_00339)

requirements [SWS\\_RamTst\\_00200](#page-33-2) and [SWS\\_RamTst\\_00201.](#page-33-3)

[SWS\\_RamTst\\_00002.](#page-19-3)

Implementation Hints:

RAMTST\_EXECUTION\_STOPPED before returning. ⌋()

53 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**[SWS\_RamTst\_00214]** ⌈ If DET is enabled and the RAM test execution status is neither RAMTST\_EXECUTION\_STOPPED nor RAMTST\_EXECUTION\_SUSPENDED, the

RAMTST\_EXECUTION\_STOPPED or RAMTST\_EXECUTION\_SUSPENDED, the function

For reasons of effiency and optimum fault coverage, the implementation of

the fault coverage especially for coupling faults.

case, the test behavior must be clearly documented.

void RamTst\_RunPartialTest (

TstAlgParams.

*Description* Service for testing one RAM block in the foreground.

**[SWS\_RamTst\_00198]** ⌈ If the RAM Test execution status is

RamTst\_RunPartialTest shall test the specified RAM block. ⌋()

RamTst\_NumberOfBlocksType BlockId

Identifies the single RAM block to be tested in the selected set of Ram

<span id="page-52-0"></span>**8.3.17 RamTst\_RunPartialTest**

*Service Name* RamTst\_RunPartialTest

)

Id

**[SWS\_RamTst\_00197]**⌈

*Service ID [hex]* 0x11

*Parameters (in)* Block

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* RamTst.h

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

RamTst\_RunFullTest shall assume, that it has exclusive access to all memory blocks contained in its RamTstAlgParams during the call. This allows to apply the test algorithm on a wider range of memory than in background test, which increases

Thus it is the responsibility of the test environment, to either provide appropriate

resource locking, or to call the function in an ECU mode, where the memory blocks of the selected RamTstAlgParams are not in use. The test environment must also ensure, that RamTst\_MainFunction is not scheduled during the foreground test.

A test algorithm usually requires various write and read cycles over a given range of memory. Some algorithms also require multiple walks through this range. It is up to the implementation, whether such a tested range corresponds to one block (which means, that the full test is split into several ranges) or even includes several or all blocks. This depends on performance issues and the assumed fault model. In any

54 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

function RamTst\_RunPartialTest shall report the error value

**[SWS\_RamTst\_00215]** ⌈ If the RAM Test execution status is

RamTst\_RunPartialTest shall set the execution status to

the previous state (the state when the function was called). ⌋()

test result to RAMTST\_RESULT\_NOT\_OK. ⌋()

error RAMTST\_PART\_RAM\_FAILURE to the DEM. ⌋(SRS\_BSW\_00339)

function RamTst\_RunPartialTest shall report the error value

(RamTstAlgParams/ RamtstBlockParams/ RamTstBlockId).

requirements [SWS\\_RamTst\\_00200](#page-33-2) and [SWS\\_RamTst\\_00201.](#page-33-3)

RAMTST\_E\_OUT\_OF\_RANGE to the DET and then immediately return. ⌋()

one of the configured values for the currently selected Block Identifier

the overall test result in case of failure, including the result from a suspended

Destruction or restoration of the memory content is handled according to the

For pre-conditions on the function RamTst\_RunPartialTest, see requirement

⌋(SRS\_BSW\_00323)

Notes:

background test.

[SWS\\_RamTst\\_00002.](#page-19-3)

Implementation Hints:

RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately return.

RAMTST\_EXECUTION\_STOPPED or RAMTST\_EXECUTION\_SUSPENDED, the function

RAMTST\_EXECUTION\_RUNNING during the test, and after the test shall set it back to

<span id="page-53-0"></span>**[SWS\_RamTst\_00216]** ⌈ The function RamTst\_RunPartialTest shall update the test result status of the tested block according to [SWS\\_RamTst\\_00207.](#page-34-1) If this block test result is RAMTST\_RESULT\_NOT\_OK, then the function shall report the production

**[SWS\_RamTst\_00217]** ⌈ A successful partial foreground test shall set the block specific result to RAMTST\_RESULT\_OK. It shall not modify the overall test result. A failing partial foreground test shall set both, the block specific as well as the overall

**[SWS\_RamTst\_00223]** ⌈ If DET is enabled and the BlockId is out of range, the

'Out of range' in [**SWS\_RamTst\_00223**] means that the BlockId does not match to

Updating the test results will overwrite the result from a previous test of this block and

The RamTst\_RunPartialTest API can be enabled or disabled by the configuration parameter RamTstRunPartialTestApi within the container RamTstCommon.

55 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**[SWS\_RamTst\_00010]** ⌈ The function RamTst\_MainFunction shall update the

<span id="page-54-3"></span>**[SWS\_RamTst\_00011]** ⌈ The function RamTst\_MainFunction shall update the overall test result status according to [SWS\\_RamTst\\_00202.](#page-33-1) If at least one block test

The implementation hints given for RamTst\_RunFullTest also apply here, as far

Since the RAM Test is a driver module, it does not implement any callback functions

For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral*

void RamTst\_MainFunction (

**[SWS\_RamTst\_00008]** ⌈ If the RAM Test execution status is

**[SWS\_RamTst\_00009]** ⌈ If the RAM Test execution status is

first configured RAM block in the selected RamTstAlgParams. ⌋()

**[SWS\_RamTst\_00175]** ⌈ If the RAM Test execution status is not

RAMTST\_EXECUTION\_RUNNING when this API is called, the function RamTst\_MainFunction shall return immediately without any actions.

test result status of single blocks according to [SWS\\_RamTst\\_00207.](#page-34-1)

*Description* Scheduled function for executing the RAM Test in the background.

RAMTST\_EXECUTION\_RUNNING, the function RamTst\_MainFunction shall continue to test the RAM blocks defined in the selected RamTstAlgParams.

RAMTST\_EXECUTION\_RUNNING and if no blocks have yet been tested (first call of the function), then the function RamTst\_MainFunction shall start testing with the

as applicable to one single block.

<span id="page-54-0"></span>**8.4 Callback Notifications**

<span id="page-54-1"></span>**8.5 Scheduled Functions**

<span id="page-54-2"></span>**8.5.1 RamTst\_MainFunction**

*Service Name* RamTst\_MainFunction

)

*Available via* SchM\_RamTst.h

void

**[SWS\_RamTst\_00110]**⌈

*Service ID [hex]* 0x01

⌋(SRS\_BSW\_00373)

⌋(SRS\_RamTst\_13809)

⌋(SRS\_BSW\_00450)

⌋(SRS\_RamTst\_13810)

from lower layer modules.

.

*Syntax*

56 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

This chapter defines all interfaces which are required to fulfill the core functionality of

result is RAMTST\_RESULT\_NOT\_OK, then the function shall report the production

completed testing all RAM blocks configured in the selected RamTstAlgParams, the

defined number of RAM cells within one call. The defined number is specified by the

Updating the test results will overwrite the result from a previous test of the current block and the overall test result, including the case that the background test was

Destruction or restoration of the memory content are handled according to the

For pre-conditions on the function RamTst\_MainFunction, see requirement

be performed within one or more atomic sequences. Only within one atomic

background test) is restricted to those cells which are included in one atomic

BSW Scheduler, or be directly implemented via interrupt locking (see [\[3\],](#page-18-6)

In this chapter, all interfaces required from other modules are listed.

In general, the actual test algorithm within one call of RamTst\_MainFunction must

sequence, the memory written by the algorithm is allowed to be corrupted during the test. This means, that the algorithm can be applied only to those cells accessed

within one atomic sequence, so that the detection of coupling faults between cells (by

An atomic sequence can either be declared as exclusive area via the BSW module description (see [\[3\],](#page-18-6) SRS\_BSW\_00426), leaving the actual locking method to the

SRS\_BSW\_00429). The latter is allowed, because the RAM test module belongs to

next call of the function RamTst\_MainFunction shall restart the test from the

**[SWS\_RamTst\_00059]** ⌈ The function RamTst\_MainFunction shall test the

function RamTst\_ChangeNumberOfTestedCells or by initialization.

resumed after a partial foreground test of the current block.

requirements [SWS\\_RamTst\\_00200](#page-33-2) and [SWS\\_RamTst\\_00201.](#page-33-3)

error RAMTST\_MAIN\_RAM\_FAILURE to the DEM. ⌋(SRS\_BSW\_00339,

**[SWS\_RamTst\_00047]** ⌈ After the function RamTst\_MainFunction has

SRS\_RamTst\_13810)

⌋(SRS\_RamTst\_13809)

[SWS\\_RamTst\\_00002.](#page-19-3)

Implementation Hints:

sequence.

the MCAL layer.

the module.

<span id="page-55-0"></span>**8.6 Expected Interfaces**

<span id="page-55-1"></span>**8.6.1 Mandatory Interfaces**

beginning. ⌋()

Notes:

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/Dem EventParameter/DemEventReportingType} == STANDARD\_REPORTING)

This chapter defines all interfaces, which are required to fulfill an optional functionality

In this chapter, all interfaces are listed where the target function could be configured.

**Don't care:** reentrancy of interface not relevant for this module (in general, it is in this

**[SWS\_RamTst\_00043]** ⌈ The callback notifications shall have no parameters and no

return value. ⌋(SRS\_SPAL\_00157, SRS\_SPAL\_12056, SRS\_RamTst\_13820)

RAM Test module shall not execute the callback. ⌋(SRS\_SPAL\_00157,

void RamTst\_TestCompletedNotification (

**[SWS\_RamTst\_00044]** ⌈ If a callback notification is configured as null pointer, the

Det\_ReportError Det.h Service to report development errors.

57 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**[SWS\_RamTst\_00111]**⌈

*Header* 

*File Description*

*API Function Header File Description*

The target function is usually a callback function.

Reentrant: interface is expected to be reentrant

<span id="page-56-2"></span>SRS\_SPAL\_12056, SRS\_RamTst\_13820)

**8.6.3.1 RamTst\_TestCompletedNotification**

*Service Name* RamTst\_TestCompletedNotification

void

)

*API Function*

Dem\_Set-

EventStatus Dem.h

⌋(SRS\_BSW\_00339)

of the module.

⌋()

<span id="page-56-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_RamTst\_00112]**⌈

**Terms and definitions:**

**[SWS\_RamTst\_00113]**⌈

*Syntax*

case not reentrant).

<span id="page-56-1"></span>**8.6.3 Configurable Interfaces**

58 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

*Description* The function RamTst\_Error shall be called every time when a RAM failure has

*Description* The function RamTst\_TestCompleted shall be called every time when all RAM

RamTst\_TestCompletedNotification every time when it has tested all RAM blocks of the selected parameter set in a background test. ⌋(SRS\_SPAL\_00157,

The callback notification RamTst\_TestCompleted requires configuration of the

parameter RamTstTestCompletedNotification within the container

void RamTst\_ErrorNotification (

**[SWS\_RamTst\_00045]** ⌈ The RAM Test module shall call the callback

blocks of the current test configuration have been tested in the background.

*Sync/Async* Synchronous

*Reentrancy* Don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* RamTst.h

⌋(SRS\_RamTst\_13820)

SRS\_RamTst\_13820)

<span id="page-57-0"></span>RamTstConfigParams.

**[SWS\_RamTst\_00114]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

**8.6.3.2 RamTst\_ErrorNotification**

*Service Name* RamTst\_ErrorNotification

)

*Sync/Async* Synchronous

*Reentrancy* Don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

void

*Parameters* 

*Parameters* 

*Parameters* 

59 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

been detected by the selected test algorithm in the background.

RamTst\_ErrorNotification every time when the test algorithm of the selected

The callback notification RamTst\_Error\_Notification requires configuration of

**[SWS\_RamTst\_00046]** ⌈ The RAM test module shall call the callback

the parameter RamTstTestErrorNotification within the container

parameter set has detected a RAM failure in a background test.

⌋(SRS\_SPAL\_00157, SRS\_RamTst\_13820)

*Available via* RamTst.h

⌋(SRS\_RamTst\_13820)

RamTstConfigParams.

60 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-59-0"></span>**9 Sequence Diagrams**

testing.

actions are taken.

<span id="page-59-1"></span>**9.1 RamTst\_MainFunction (Examples)**

The first example sequence shows the initialization of the RAM Test module, a foreground Run Full Test request, error notification, and the cyclic call background

A cyclic background task called by a scheduler consists of several small atomic sequences in succession. At the end of each atomic sequence, the command

variables are checked to see if any command has been received, and corresponding

The stop request is handled following the currently running atomic sequence of the main routine, or at the next cyclic call of the main routine if it is not currently running.

The second example shows the Suspend and Resume commands, a foreground Run

The allow request is handled at the next cyclic call of the main routine.

Partial Test request, a Test Completed notification, and the DeInit command.

> BSW Task (OS task or cyclic call)

61 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

«module» RamTst

STATE: test stopped

testing]

RamTst\_MainFunction() [no

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction() [no testing]RamTst\_MainFunction()

RamTst\_MainFunction() [no

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

STATE: test allowed

STATE: test running

[testing]

STATE: test stopped

[testing] RamTst\_Stop()

STATE: test stopped

testing]

STATE: test running

STATE: test allowed

STATE: test running

[testing]

RamTst User

RamTst\_Init(const RamTst\_ConfigType\*) RamTst\_Init()

RamTst\_Stop

only]()

RamTst\_Allow() RamTst\_Allow()

[stop immediately after current atomic, save status

RamTst\_RunFullTest()

RamTst\_RunFullTest()

RamTst\_Allow() RamTst\_Allow()

RamTst\_ErrorNotification()

<span id="page-60-0"></span>Figure 4: Initialization and foreground Run Full Test of the RAM Test module

[testing] RamTst\_ErrorNotification()

> BSW Task (OS task or cyclic call)

62 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-61-0"></span>Figure 5: Deinitialization and foreground Run Partial Test of the RAM Test module

RamTst\_TestCompletedNotification()

RamTst\_DeInit()

RamTst\_Deinit()

RamTst\_TestCompletedNotification()

RamTst\_Resume()

RamTst\_Resume()

RamTst\_RunPartialTest()

RamTst\_RunPartialTest(RamTst\_NumberOfBlocksType)

RamTst\_Suspend() [stop immediately after current atomic, save status, parameters and results]

RamTst\_Suspend()

STATE: test uninitialized

RamTst\_MainFunction() [testing]

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction() [testing restarted at beginning]

RamTst\_MainFunction() [testing finishes]

RamTst\_MainFunction()

RamTst\_MainFunction() [testing restarted where it was suspended]

«module» RamTst

STATE: test running

RamTst\_MainFunction()

RamTst\_MainFunction() [testing]

RamTst\_MainFunction() [testing]

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction() [no testing]

RamTst\_MainFunction()

RamTst\_MainFunction() [no testing]

STATE: test suspended

STATE: test running

STATE: test suspended

STATE: test running

RamTst User

> «module» RamTst

«module» RamTst

63 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-62-0"></span>**9.2 RamTst\_ChangeNumberOfTestedCells**

<span id="page-62-3"></span>Figure 6: Change Number of Tested Cells

<span id="page-62-1"></span>**9.3 RamTst\_SelectAlgParams**

RamTst User

RamTst\_Stop()

RamTst\_Stop()

RamTst\_ChangeNumberOfTestedCells(RamTst\_NumberOfTestedCellsType)

RamTst\_ChangeNumberOfTestedCells()

RamTst\_Allow() RamTst\_Allow()

RamTst\_Stop() RamTst\_Stop()

RamTst\_Allow()

RamTst\_Allow()

RamTst\_SelectAlgParams()

RamTst\_SelectAlgParams (RamTst\_AlgParamsIdType)

<span id="page-62-4"></span>Figure 7: Set and Select Algorithm Parameters

<span id="page-62-2"></span>**9.4 RamTst\_GetAlgParams**

RamTst User

«module» RamTst

> «module» RamTst

RamTst User

RamTst User

<span id="page-63-2"></span>Figure 8: Get Algorithm Parameters

<span id="page-63-0"></span>**9.5 RamTst\_GetExecutionStatus**

(return):

<span id="page-63-3"></span>Figure 9: Get test execution status

<span id="page-63-1"></span>**9.6 RamTst\_GetTestResult**

RamTst User

RamTst\_GetAlgParams()

RamTst\_GetExecutionStatus

RamTst\_ExecutionStatusType

RamTst\_GetTestResult()

RamTst\_GetTestResult

RamTst\_ResultType

(return):

RamTst\_GetExecutionStatus()

RamTst\_GetAlgParams(return): RamTst\_AlgParamsIdType

64 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

«module» RamTst

«module» RamTst

«module» RamTst

65 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-64-3"></span>Figure 10: Get Test Result

RamTst User

<span id="page-64-0"></span>**9.7 RamTst\_GetTestResultPerBlock**

<span id="page-64-4"></span>Figure 11: Get Test Result per Block

<span id="page-64-1"></span>**9.8 RamTst\_GetTestAlgorithm**

RamTst\_GetTestAlgorithm(return):

RamTst\_GetTestAlgorithm()

RamTst\_AlgorithmType

<span id="page-64-2"></span>**9.9 RamTst\_GetNumberOfTestedCells**

RamTst User

<span id="page-64-5"></span>Figure 12: Get Test Algorithm

RamTst\_GetTestResultPerBlock(return, RamTst\_NumberOfBlocksType): RamTst\_TestResultType

RamTst\_GetTestResultPerBlock()

«module» RamTst

RamTst User

RamTst\_GetNumberOfTestedCells

RamTst\_NumberOfTestedCellsType

RamTst\_GetNumberOfTestedCells()

(return):

<span id="page-65-0"></span>Figure 13: Get Number of Tested Cells

66 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

67 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-66-0"></span>**10 Configuration Specification**

<span id="page-66-1"></span>**10.1 How to read this chapter**

in Chapter [8](#page-35-0) [API Specification.](#page-35-0)

comprehension.

*SWS\_BSWGeneral.*

RAM Test.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) that shall be used for the parameter specification. It is intended to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[SWS\_RamTst\_01013]** ⌈The RAM Test module shall reject configurations with

The following sections summarize the containers of RAM Test configuration

that were pre-compile selected to be available to the user via the container

SRS\_RamTst\_13802, SRS\_RamTst\_13803, SRS\_RamTst\_13809)

each parameter set of type RamTstAlgParams (as required in

SRS\_SPAL\_12263, SRS\_RamTst\_13803)

<span id="page-66-3"></span>**10.2.1 Variants**

parameters. The detailed descriptions of the configuration parameters are described

<span id="page-66-4"></span>**[SWS\_RamTst\_00026]** ⌈ Within the configuration data for the RAM Test module, there shall be a set of configuration containers named RamTstAlgParams. Each one defines a possible test parameter set to be selected at runtime, which includes an algorithm. The algorithms included in RamTstAlgParams are restricted to those

RamTstAlgorithms.⌋(SRS\_BSW\_00344, SRS\_SPAL\_12057, SRS\_SPAL\_12263,

**[SWS\_RamTst\_00027]** ⌈ Within the configuration data for the RAM Test module,

[SWS\\_RamTst\\_00026\)](#page-66-4) shall also have memory block configuration containers. The memory block configuration container is defined in RamTstBlockParams. The number of memory block configuration containers is defined by the integrator according to the RAM test strategy. ⌋(SRS\_BSW\_00344, SRS\_SPAL\_12057,

containers. In order to support the specification, Chapter 10.1 describes

Chapter 10.3 specifies published information of the module RAM Test.

Chapter 10.4 contains additional information for the module RAM Test.

partition mappings which are not supported by the implementation.⌋()

<span id="page-66-2"></span>**10.2 Containers and Configuration Parameters**

68 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-67-1"></span>**[SWS\_RamTst\_00093]** ⌈ Init functions shall have a pointer to a configuration

SRS\_BSW\_00414 only one interface for initialization shall be implemented and it shall not depend on the modules configuration which interface the calling software

structure as single parameter. This means that, in accordance with

**Description** Configuration of the RamTst module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

specific error references.

This container holds a list of all available functions in the RamTst module. Each function is turned ON or OFF before compiling so that only the desired functions and test algorithms are in the compiled

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

Container holding all RamTst specific published information

module shall use. ⌋(SRS\_BSW\_00414)

**Module Name** RamTst

**Post-Build Variant Support** false

0..1

1

**Name Multiplicity Scope / Dependency**

code.

parameter.

**SWS Item** [ECUC\_RamTst\_00150]

<span id="page-67-0"></span>**10.2.2 RamTst**

**Included Containers**

Common <sup>1</sup>

RamTstDem-Event-Parameter-Refs

RamTst-Published-Information

**Container** 

RamTst-

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

+destination

69 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Description** Reference to the DemEventParameter which shall be issued when the error "RAM main test failure" has occurred.

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> RamTstConfigParams: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

RamTstAlgParams: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

RamTstBlockParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+subContainer

+reference

+reference

+reference

+subContainer

RAMTST\_RUNFL\_RAM\_FAILURE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

RAMTST\_PART\_RAM\_FAILURE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true RAMTST\_MAIN\_RAM\_FAILURE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

RamTstAlgorithms: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+container

RamTstPublishedInformation: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

RamTstDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

<span id="page-68-1"></span>Figure 14: RAM Test Configuration Overview

<span id="page-68-0"></span>**10.2.3 RamTstDemEventParameterRefs**

**Name** RamTstDemEventParameterRefs

**SWS Item** [ECUC\_RamTst\_00194]

**Parameter Name** RAMTST\_MAIN\_RAM\_FAILURE

**Parent Container** RamTstDemEventParameterRefs

vendor-specific error references.

**SWS Item** [ECUC\_RamTst\_00188]

**Container** 

**Description**

**Container** RamTst

**Configuration Parameters**

**Parent** 

+container

70 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00192]

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_RamTst\_00193]

**Parameter Name** RAMTST\_PART\_RAM\_FAILURE

**Parent Container** RamTstDemEventParameterRefs

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 

**Class**

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to the DemEventParameter which shall be issued when the error "RAM partial test failure" has occurred.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

71 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Description** Preprocessor switch to disable / enable the function "RamTst\_Allow".

**Parameter Name** RAMTST\_RUNFL\_RAM\_FAILURE

**Parent Container** RamTstDemEventParameterRefs

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

<span id="page-70-0"></span>**10.2.4 RamTstCommon**

**Container** RamTst

**Configuration Parameters**

**Name** RamTstCommon

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00070]

**Multiplicity** 

**Class**

**Container** 

**Description**

**Parent** 

**Description** Reference to the DemEventParameter which shall be issued when the error "RAM full test failure" has occurred.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This container holds a list of all available functions in the RamTst module. Each function is turned ON or OFF before compiling so that only the desired functions and

test algorithms are in the compiled code.

**SWS Item** [ECUC\_RamTst\_00120]

**Parameter Name** RamTstAllowApi

**Parent Container** RamTstCommon

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_Change

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

72 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**SWS Item** [ECUC\_RamTst\_00121]

**Parameter Name** RamTstDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** RamTstCommon

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** RamTstCommon

**SWS Item** [ECUC\_RamTst\_00118]

**Type** EcucBooleanParamDef

**Parameter Name** RamTstChangeNumOfTestedCellsApi

NumberOfTestedCells".

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetAlg

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_Get

**Pre-compile time** X All Variants

73 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** RamTstCommon

**SWS Item** [ECUC\_RamTst\_00183]

**Parameter Name** RamTstGetAlgParamsApi

**Type** EcucBooleanParamDef

Params".

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00122]

**Type** EcucBooleanParamDef

**Parent Container** RamTstCommon

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter Name** RamTstGetExecutionStatusApi

ExecutionStatus"

74 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00123]

**Type** EcucBooleanParamDef

**Parent Container** RamTstCommon

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00124]

**Type** EcucBooleanParamDef

**Parent Container** RamTstCommon

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00125]

**Parameter Name** RamTstGetTestResultApi

**Parent Container** RamTstCommon

**Parameter Name** RamTstGetTestAlgorithmApi

Algorithm"

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter Name** RamTstGetNumberOfTestedCellsApi

OfTestedCells".

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetNumber

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetTest

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

75 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetTest

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetTest

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Result"

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** RamTstCommon

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**SWS Item** [ECUC\_RamTst\_00155]

**Type** EcucBooleanParamDef

Resume".

**Parameter Name** RamTstResumeApi

**Parent Container** RamTstCommon

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_RamTst\_00126]

**Type** EcucBooleanParamDef

**Parameter Name** RamTstGetTestResultPerBlockApi

ResultPerBlock"

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_RunFull

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_Run

76 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00184]

**Parameter Name** RamTstRunFullTestApi

**Type** EcucBooleanParamDef

Test"

**Parent Container** RamTstCommon

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00185]

**Parameter Name** RamTstRunPartialTestApi

**Type** EcucBooleanParamDef

PartialTest"

**Parent Container** RamTstCommon

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration** 

**Class**

77 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Description** Preprocessor switch to disable / enable the function "RamTst\_

Suspend".

**SWS Item** [ECUC\_RamTst\_00182]

**Type** EcucBooleanParamDef

**Parent Container** RamTstCommon

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00156]

**Parameter Name** RamTstSuspendApi

**Parent Container** RamTstCommon

**SWS Item** [ECUC\_RamTst\_00127]

**Type** EcucBooleanParamDef

**Parameter Name** RamTstStopApi

**Parent Container** RamTstCommon

**Parameter Name** RamTstSelectAlgParamsApi

Params".

**Description** Preprocessor switch to disable / enable the function "RamTst\_SelectAlg

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_Stop"

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Maps the RAM test to zero or multiple ECUC partitions to make the modules API available in this partition. The RAM test will operate as an independent

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to disable / enable the function "RamTst\_Get

**Link time** --

**Post-build time** --

78 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

instance in each of the partitions.

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00128]

**Parameter Name** RamTstVersionInfoApi

**Type** EcucBooleanParamDef

VersionInfo"

**Parent Container** RamTstCommon

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** RamTstCommon

**SWS Item** [ECUC\_RamTst\_00190]

**Parameter Name** RamTstEcucPartitionRef

**Type** Reference to EcucPartition

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 0..\*

**Post-Build Variant** false

**Post-Build Variant Multiplicity** false

**Type** EcucBooleanParamDef

79 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This container holds all of the available test algorithms for the specific microcontroller. Each test algorithm is selected ON or OFF before compiling so that only the desired test algorithms are in the compiled

This container specifies configuration parameters which are set at pre-

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Value**

**Class**

**Value** 

**Class**

**Scope /** 

**Container** 

RamTst-

RamTst-Config-Params

Algorithms <sup>1</sup>

is called in.⌋()

**Configuration** 

**Included Containers**

**Dependency** scope: ECU

1

**Name Multiplicity Scope / Dependency**

code.

compile or link time.

**[SWS\_RamTst\_CONSTR\_01015]** ⌈ The module will operate as an independent

instance in each of the partitions, means the called API will only target the partition it

**Multiplicity Configuration** 

> RamTstDevErrorDetect: EcucBooleanParamDef

RamTstVersionInfoApi: EcucBooleanParamDef

RamTstStopApi: EcucBooleanParamDef

RamTstAllowApi: EcucBooleanParamDef

RamTstGetExecutionStatusApi: EcucBooleanParamDef

RamTstGetTestResultApi: EcucBooleanParamDef

RamTstGetTestResultPerBlockApi: EcucBooleanParamDef

RamTstSelectAlgParamsApi: EcucBooleanParamDef

RamTstGetNumberOfTestedCellsApi: EcucBooleanParamDef

RamTstSuspendApi: EcucBooleanParamDef

RamTstChangeNumOfTestedCellsApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

RamTstResumeApi: EcucBooleanParamDef

RamTstRunFullTestApi: EcucBooleanParamDef

RamTstRunPartialTestApi: EcucBooleanParamDef

RamTstEcucPartitionRef: EcucReferenceDef

EcucPartition: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

RamTstGetTestAlgorithmApi: EcucBooleanParamDef

RamTstGetAlgParamsApi: EcucBooleanParamDef

defaultValue = false

defaultValue = false

80 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

81 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Description** Preprocessor switch to select the Checkerboard Test ON or OFF

This container holds all of the available test algorithms for the specific

only the desired test algorithms are in the compiled code.

**Description** Preprocessor switch to select the Abraham Test ON or OFF

microcontroller. Each test algorithm is selected ON or OFF before compiling so that

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

<span id="page-80-1"></span>Figure 15: RamTstCommon

<span id="page-80-0"></span>**10.2.5 RamTstAlgorithms**

**Container** 

**Description**

**Parent** 

**SWS Item** [ECUC\_RamTst\_00065]

**SWS Item** [ECUC\_RamTst\_00129]

**Type** EcucBooleanParamDef

**Parent Container** RamTstAlgorithms

**Parameter Name** RamTstAbrahamTestSelected

**Name** RamTstAlgorithms

**Container** RamTstCommon

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00130]

**Type** EcucBooleanParamDef

**Parent Container** RamTstAlgorithms

**Parameter Name** RamTstCheckerboardTestSelected

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to select the Galpat Test ON or OFF

**Description** Preprocessor switch to select the March Test ON or OFF

82 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Link time** --

**Post-build time** --

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00133]

**Type** EcucBooleanParamDef

**Parent Container** RamTstAlgorithms

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00134]

**Parameter Name** RamTstMarchTestSelected

**SWS Item** [ECUC\_RamTst\_00132]

**Type** EcucBooleanParamDef

**Parent Container** RamTstAlgorithms

**Parameter Name** RamTstGalpatTestSelected

83 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Parameter Name** RamTstTranspGalpatTestSelected

**Description** Preprocessor switch to select the Transparent Galpat Test ON or OFF

**Link time** --

**Post-build time** --

**Description** Preprocessor switch to select the Walking Path Test ON or OFF

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parent Container** RamTstAlgorithms

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00135]

**Type** EcucBooleanParamDef

**Parent Container** RamTstAlgorithms

**Parameter Name** RamTstWalkPathTestSelected

> RamTstCheckerboardTestSelected: EcucBooleanParamDef

RamTstMarchTestSelected: EcucBooleanParamDef

RamTstWalkPathTestSelected: EcucBooleanParamDef

+parameter

+parameter

+parameter

RamTstAlgorithms: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

84 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

<span id="page-83-1"></span>Figure 16: RamTstAlgorithms

<span id="page-83-0"></span>**10.2.6 RamTstConfigParams**

**Parent** 

**Description**

**Post-Build** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Range** 1 .. 255

**SWS Item** [ECUC\_RamTst\_00066]

link time.

**SWS Item** [ECUC\_RamTst\_00181]

**Parent Container** RamTstConfigParams

**Type** EcucIntegerParamDef

**Parameter Name** RamTstDefaultAlgParamsId

**Container Name** RamTstConfigParams

**Container** RamTstCommon

**Configuration Parameters**

RamTstGalpatTestSelected: EcucBooleanParamDef

+parameter

**Description** This container specifies configuration parameters which are set at pre-compile or

by the function "RamTst\_SelectAlgParams".

**Value Pre-compile time** X VARIANT-PRE-COMPILE

This is the identifier for the default "RamTstAlgParams" valid after the "RamTst\_ Init(..)" function. It is the initial value for a RAM variable which could be changed

+parameter

+subContainer

+parameter

RamTstTranspGalpatTestSelected: EcucBooleanParamDef

> RamTstAbrahamTestSelected: EcucBooleanParamDef

85 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Description** Minimum number of tested cells for one cycle of a background test, as

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

defined by implementer.

**Post-build time** --

**Description** Number of configured parameter sets for the available test algorithms.

calculationFormula = count of the container RamTst\_AlgParams

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00180]

**Parent Container** RamTstConfigParams

**Type** EcucIntegerParamDef

**Parameter Name** RamTstNumberOfAlgParamSets

**Post-Build Variant** 

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Configuration** 

**Value** 

**Range** 1 .. 255

**Class**

**SWS Item** [ECUC\_RamTst\_00154]

**Parent Container** RamTstConfigParams

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Parameter Name** RamTstMinNumberOfTestedCells

**Class**

**Scope /** 

dependency: "RamTstNumberOfAlgParamSets" is derived by the count of "RamTstAlgParams" which is part of the same subContainer and has a

**Description** This function will be called from a background test after finishing the RAM

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

86 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Class Post-build time** --

scope: local

**SWS Item** [ECUC\_RamTst\_00138]

**Parent Container** RamTstConfigParams

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_RamTst\_00139]

**Parent Container** RamTstConfigParams

**Type** EcucFunctionNameDef

**Parameter Name** RamTstTestErrorNotification

**Post-Build Variant** 

**Value Configuration** 

**Class**

multiplicity of 1 to 255.

test without an error.

**Post-build time** --

**Description** This function will be called from a background test if an error occurs

during the RAM test.

**Parameter Name** RamTstTestCompletedNotification

**Scope / Dependency**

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

+parameter

min = 1

max = 4294967295

87 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

This container holds parameters for configuring an algorithm. For each algorithm selected in the RamTst\_Algorithms container there can be one or more RamTstAlg Params containers. The multiplicity of the included container RamTstBlockParams depends on the number of separate blocks of RAM which are defined for the

**Post-build time** --

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

RamTstConfigParams: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

RamTstAlgParams: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

particular test configuration.

+subContainer

<span id="page-86-1"></span>Figure 17: RamTstConfigParams

**SWS Item** [ECUC\_RamTst\_00090]

**Name** RamTstAlgParams

**Container** RamTstConfigParams

<span id="page-86-0"></span>**10.2.7 RamTstAlgParams**

**Container** 

**Description**

**Parent** 

This container holds parameters for configuring an algorithm. For each algorithm selected in the RamTst\_Algorithms container there can be one or more RamTstAlgParams containers. The multiplicity of the included container RamTstBlockParams depends on the number of separate blocks of RAM which are defined for the particular test configuration.

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

+container

**Included Containers**

Params 1..255

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Container** 

RamTstAlg-

This is the algorithm for which this RamTstAlgParams set is defined. Note that

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

the same algorithm can be used in more than one RamTstAlgParams. Constraint: Only the algorithms selected by RamTstCommon/ RamTst

88 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Configuration Parameters**

**Description**

**Range**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Range** 1 .. 255

**SWS Item** [ECUC\_RamTst\_00179]

selected.

**Parameter Name** RamTstAlgParamsId

**Parent Container** RamTstAlgParams

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item** [ECUC\_RamTst\_00178]

**Type** EcucEnumerationParamDef

Algorithms can be used.

RAMTST\_ABRAHAM\_TEST --

RAMTST\_CHECKERBOARD\_TEST --

RAMTST\_GALPAT\_TEST --

RAMTST\_MARCH\_TEST --

RAMTST\_TRANSP\_GALPAT\_TEST --

RAMTST\_WALK\_PATH\_TEST --

<span id="page-87-0"></span>**Post-build time** --

**Description** This is the identifier by which this RamTstAlgParams set can be

**Parameter Name** RamTstAlgorithm

**Parent Container** RamTstAlgParams

**Pre-compile time** X VARIANT-PRE-COMPILE

OF\_TESTED\_CELLS and MAX\_NUMBER\_OF\_TESTED\_CELLS can be.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

cycle of a background test.

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

**Description** This is the absolute maximum value for the number of cells that NUMBER\_

89 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Value Configuration Pre-compile time** X VARIANT-PRE-COMPILE

**Description** This is the maximum value for the number of cells that can be tested in one

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Scope / Dependency** scope: local

**Parent Container** RamTstAlgParams

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**SWS Item** [ECUC\_RamTst\_00153]

**Parent Container** RamTstAlgParams

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Parameter Name** RamTstMaxNumberOfTestedCells

**SWS Item** [ECUC\_RamTst\_00152]

**Parameter Name** RamTstExtNumberOfTestedCells

**Class**

90 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Value Configuration Pre-compile time** X VARIANT-PRE-COMPILE

**Description** This is the initial value for a RAM variable, which can be changed by the function "RamTst\_ChangeNumberOfTestedCells"

**Class Link time** X VARIANT-LINK-TIME

**Post-build time** --

Number of RAM blocks configured using the container "RamTst\_BlockParams" calculationFormula = Count of RamTstBlockParams contained in this RamTst

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: "RamTstNumberOfBlocks" is derived by the count of the number of "RamTstBlockParams" containers which are part of the same subcontainer

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

and have a multiplicity of 0..65535.

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00141]

**Parameter Name** RamTstNumberOfBlocks

AlgParams.

scope: local

**SWS Item** [ECUC\_RamTst\_00142]

**Parent Container** RamTstAlgParams

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Parameter Name** RamTstNumberOfTestedCells

**Parent Container** RamTstAlgParams

**Type** EcucIntegerParamDef

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Range** 1 .. 65535

91 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

included in each container RamTst\_AlgParams.

**Class Link time** X VARIANT-LINK-TIME

shall run in the referenced ECUC partition.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Maps the RAM test block parameter configuration of an individual RAM block to zero or one ECUC partitions. The ECUC partition referenced is a subset of the ECUC partitions where the RamTst driver is mapped to. The according test

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This container holds the description for one block of RAM. For each RAM block to be tested by a given algorithm, there is one container which describes the block. Multiple instances of this container are

**Post-build time** --

**Scope /** 

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Container** 

RamTst-Block-Params

**Configuration** 

**Included Containers**

**Multiplicity** 0..1

**Variant Value** false

**Dependency** scope: ECU

**Name Multiplicity Scope / Dependency**

1..65535

**Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00191]

**Type** Reference to EcucPartition

false

**Parent Container** RamTstAlgParams

**Parameter Name** RamTstBlockParamsEcucPartitionRef

> RamTstNumberOfTestedCells: EcucIntegerParamDef

RamTstMaxNumberOfTestedCells: EcucIntegerParamDef

> RamTstNumberOfBlocks: EcucIntegerParamDef

RamTstExtNumberOfTestedCells: EcucIntegerParamDef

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

RamTstAlgorithm: EcucEnumerationParamDef

+parameter

92 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

This container holds the description for one block of RAM. For each RAM block to be

tested by a given algorithm, there is one container which describes the block. Multiple instances of this container are included in each container RamTst\_Alg

**[SWS\_RamTst\_CONSTR\_01016]** ⌈ The ECUC partitions referenced by RamTstBlockParamsEcucPartitionRef shall be a subset of the ECUC partitions

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> RamTstAlgParamsId: EcucIntegerParamDef

RamTstBlockParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

RAMTST\_MARCH\_TEST: EcucEnumerationLiteralDef

RAMTST\_TRANSP\_GALPAT\_TEST: EcucEnumerationLiteralDef

RAMTST\_WALK\_PATH\_TEST: EcucEnumerationLiteralDef

<span id="page-91-1"></span>Figure 18: RamTstAlgParams

<span id="page-91-0"></span>**10.2.8 RamTstBlockParams**

**Container** 

**Description**

**Parent** 

**SWS Item** [ECUC\_RamTst\_00091]

**Name** RamTstBlockParams

**Container** RamTstAlgParams

Params.

referenced by RamTstEcucPartitionRef.⌋()

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

+subContainer

RAMTST\_GALPAT\_TEST: EcucEnumerationLiteralDef

RAMTST\_ABRAHAM\_TEST: EcucEnumerationLiteralDef

RAMTST\_CHECKERBOARD\_TEST: EcucEnumerationLiteralDef

min = 1 max = 255

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container +subContainer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

Constraint: It must be larger than the RamTstStartAddress.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

93 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Post-build time** --

**Configuration Parameters**

<span id="page-92-0"></span>**SWS Item** [ECUC\_RamTst\_00143]

**Parent Container** RamTstBlockParams

**Description** ID of the RAM block

**Type** EcucIntegerParamDef

**Parameter Name** RamTstBlockId

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** RamTstFillPattern

**SWS Item** [ECUC\_RamTst\_00176]

**Post-Build Variant Value** false

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_RamTst\_00144]

**Parameter Name** RamTstEndAddress

**Parent Container** RamTstBlockParams

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Description** End Address of the RAM block.

94 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Description** Policy regarding destruction or non-destruction of memory content.

**Post-build time** --

**Parent Container** RamTstBlockParams

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** RamTstTestPolicy

**Parent Container** RamTstBlockParams

**SWS Item** [ECUC\_RamTst\_00177]

**SWS Item** [ECUC\_RamTst\_00145]

**Parameter Name** RamTstStartAddress

**Parent Container** RamTstBlockParams

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Description** Start Address of the RAM block.

block.

**Description** Pattern to be filled into each memory cell after destructive test of this

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

Constraint: It must be smaller than the RamTstEndAddress.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

RAMTEST\_DESTRUCTIVE RAM test does not restore memory content.

DESTRUCTIVE RAM test restores memory content.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

95 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Type** EcucEnumerationParamDef

RAMTEST\_NON\_

**Post-build time** --

**Range**

**Class**

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Value** false

**Scope / Dependency** scope: local

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

RamTstStartAddress: EcucIntegerParamDef min = 0

max = 4294967295 RamTstEndAddress: EcucIntegerParamDef min = 1

max = 4294967295

RamTstBlockId: EcucIntegerParamDef min = 1 max = 65535

+parameter

+parameter

+parameter

+parameter

RamTstFillPattern: EcucIntegerParamDef max = 4294967295

96 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

**Description** Container holding all RamTst specific published information parameter.

RamTstBlockParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

**[SWS\_RamTst\_CONSTR\_01017]** ⌈ If RamTstEcucPartitionRef references one or more ECUC partitions, RamTstBlockParamsEcucPartitionRef shall have a multiplicity

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

of one and reference one of these ECUC partitions as well. ⌋()

RamTstAlgParams: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

RamTstEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

RamTstBlockParamsEcucPartitionRef: EcucReferenceDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+subContainer

+reference

+subContainer

RAMTEST\_DESTRUCTIVE: EcucEnumerationLiteralDef

RamTstConfigParams: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+container

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

RamTstTestPolicy: EcucEnumerationParamDef

+literal

+literal

+parameter

RAMTEST\_NON\_DESTRUCTIVE: EcucEnumerationLiteralDef

<span id="page-95-2"></span>Figure 19: RamTstBlockParams

<span id="page-95-0"></span>**10.3Published Parameters**

**Parent Container** RamTst

<span id="page-95-1"></span>**10.3.1 RamTstPublishedInformation SWS Item** [ECUC\_RamTst\_00186]

**Container Name** RamTstPublishedInformation

97 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

No of cells/cycle

min = 1 max = 64

**[SWS\_RamTst\_00081]** ⌈ The implementer shall provide measured or calculated

implementation. The information is to be presented as shown in the following table, specifying whether the parameters are measured or calculated. ⌋(SRS\_BSW\_00402)

<span id="page-96-0"></span>**10.4Implementation Specific Information and Parameters**

runtime information in the documentation of the module for each algorithm

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

<span id="page-96-1"></span>Figure 20: RamTstPublishedInformation

Microcontroller Frequency RamCellSize

[bit]:

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Range** 1 .. 64

**SWS Item** [ECUC\_RamTst\_00187]

**Type** EcucIntegerParamDef

**Parent Container** RamTstPublishedInformation

implementation.

**Description** Size of RAM cells (in bits) which can be tested individually by the given

**Class Published Information** <sup>X</sup> All Variants

+container

RamTstPublishedInformation: EcucParamConfContainerDef

RamTstCellSize: EcucIntegerParamDef

Average Runtime

Interrupt lock time Internal used RAM

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Parameter Name** RamTstCellSize

98 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

-- -- -- -- -- -- --

including their documentation (as part of the BSW Module Description). ⌋()

<span id="page-97-0"></span>**[SWS\_RamTst\_00205]** ⌈ If an implementation of the RAM Test module supports vendor specific test algorithms or other additional configuration parameters, the implementer shall provide a formal vendor-specific definition of these parameters

99 of 99 Document ID 76: AUTOSAR\_SWS\_RAMTest 

<span id="page-98-0"></span>**11 Not applicable requirements**

**[SWS\_RamTst\_NA\_00999]** ⌈ These requirements are not applicable to this

specification. ⌋ (SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00336,

SRS\_BSW\_00375, SRS\_BSW\_00383, SRS\_BSW\_00386, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00172, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00321, SRS\_BSW\_00328, SRS\_BSW\_00333, SRS\_BSW\_00341, SRS\_BSW\_00347, SRS\_BSW\_00353, SRS\_BSW\_00374, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00413, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00449, SRS\_SPAL\_12063, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12075, SRS\_SPAL\_12125, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265)