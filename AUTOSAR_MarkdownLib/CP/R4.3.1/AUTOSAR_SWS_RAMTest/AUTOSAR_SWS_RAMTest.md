1 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of RAM Test

Updated traceability

Renamed

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

Removed subsection 7.5 Debugging

"RamTstGetVersionInfoApi" to

Removed SWS\_RamTst\_00167 and

Variants" to the table of the module

 Added sections 7.2.2 Runtime Errors and 7.2.3 Transient Faults Renamed "RS\_SPAL\_12448" to

 Removed BSW00434, BSW00443, BSW00444, SRS\_BSW\_00370,

 Updated Pass/Fail Criterias for Extended Production Errors Debugging support marked as

 Added Pass/Fail Criterias for Extended Production Errors

"RamTstVersionInfoApi"

SWS\_RamTst\_00168

definition in 10.2.1

"SRS\_SPAL\_12448"

SRS\_BSW\_00435, SRS\_BSW\_00436

obsolete

 Diverse corrections Editorial changes

Added line "Supported Config

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 076

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

2009-02-04 3.1.2 AUTOSAR CM Updated document to new SWS

**Document Change History**

 Editorial changes Updated traceability

Editorial changes

documentation

Alignment to the new

Production Errors

Autosar documents

Typos correction.

error reporting

parameters

API

macros

Removed timing attribute of

Removed chapter(s) on change

SWS\_BSWGeneral document Updated the document for Extended

Alignment to official naming in other

 Adjustment to ISO 26262: major Clarification of some requirements

Clarification of some requirements.

Added a new requirement for DET

Clarification on some configuration

Clarification of some types used in

Allow more than one configuration

Correction of figures in Chapter 1

Improvement of error reporting

Further maintenance for R4.0

Foreground tests added

Legal disclaimer revised

Legal disclaimer revised

and Chapter 9.

per test algorithm

requirement SWS\_RamTst\_00110

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

RAM test concept documented and

 Requirements tables updated; Wording/grammar changes; Sequence diagram changes;

Document meta information

Small layout adaptations made

Tables generated from UML-

 Fixed bug 18934 (changes only in chapter 8, no changes in chapter 9

models, UML-diagrams linked to UML-model, general improvements of requirements in preparation of CT-development. No changes in

the technical contents of the

 "Advice for users" revised "Revision Information" added

 File include structure updated "Modified Hamming code" test

RamTst\_Continue() changed to

Configuration description corrected

included;

extended

 Generated content corrected/modified.

and chapter 10)

specification.

removed

Initial release

RamTst\_Stop() &

"asynchronous" Dem API updated

 descriptions optimized Legal disclaimer revised

3 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Technical Office

Technical Office

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

4 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

7 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

[Figure 1: Phases of RAM Test module.....................................................................](#page-9-0) 10 [Figure 2: Configured memory blocks for background memory test](#page-12-0) .......................... 13 Figure 3: Main Function Schedule [............................................................................](#page-12-1) 13 Figure 4: RAM Test module file structure [.................................................................](#page-21-0) 22 [Figure 5: Initialization and foreground Run Full Test of the RAM Test module.........](#page-54-0) 55 [Figure 6: Deinitialization and foreground Run Partial Test of the RAM Test module](#page-55-0) 56 [Figure 7: Change Number of Tested Cells](#page-56-2) ............................................................... 57 [Figure 8: Set and Select Algorithm Parameters........................................................](#page-56-3) 57 Figure 9: Get Algorithm Parameters [.........................................................................](#page-57-2) 58 Figure 10: Get test execution status [.........................................................................](#page-57-3) 58 [Figure 11: Get Test Result........................................................................................](#page-58-2) 59 [Figure 12: Get Test Result per Block........................................................................](#page-58-3) 59 [Figure 13: Get Test Algorithm...................................................................................](#page-59-2) 60 Figure 14: Get Number of Tested Cells [....................................................................](#page-59-3) 60 [Figure 15: RAM Test Configuration Overview](#page-61-2) .......................................................... 62 Figure 16: RamTstCommon [.....................................................................................](#page-67-1) 68 Figure 17: RamTstAlgorithms [...................................................................................](#page-69-1) 70 Figure 18: RamTstConfigParams [.............................................................................](#page-72-1) 73 Figure 19: RamTstAlgParams [..................................................................................](#page-75-1) 76 [Figure 20: RamTstBlockParams...............................................................................](#page-77-2) 78 Figure 21: RamTstPublishedInformation [..................................................................](#page-78-1) 79

**List of Figures**

8 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and Functional Overview**

test the contents of the RAM. RAM used for registers is also tested.

Basic Software module "RAM Test".

used in the AUTOSAR specification.

the Diagnostic Event Manager (DEM).

for a 16-bit processor.

further parameters).

This document specifies the functionality, API and configuration of the AUTOSAR

The RAM Test is a test of the physical health of the RAM cells. It is not intended to

Within this document, a RAM cell is understood as the unit of memory, which can be individually addressed by the processor. Thus the cell size in bits is for example 16

architecture. ISO 26262 only establishes a distinction between three basic coverage levels Low (60%), Medium (90%) and High (99%) [\[11\].](#page-17-4) This basic distinction is also

An ECU safety analysis must be performed to determine which RAM Test diagnostic coverage rate (Low, Medium or High) is required. Appropriate RAM Test algorithms and further configuration parameters are then selected at compile time. At run time, the application software may choose between the compiled algorithms (and between

A RAM Test may be called synchronously by the test environment (hereafter called "foreground test") or may be called in a cyclic manner by an OS task or other cyclic calling method (hereafter called "background test"). The test environment may select test parameters, start and stop the test, and get status reports. Development errors are reported to the Default Error Tracer (DET) and production errors are reported to

Different algorithms exist to test RAM. They target different sets of fault models, achieve different coverages, result in different runtimes and are either destructive or

non-destructive. Coverage also depends on the underlying physical RAM

9 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

 For foreground testing, RamTst\_RunFullTest() or RamTst\_RunPartialTest() is called once, and is not interruptible by routines which access the tested memory area (this has to be controlled by the test environment). It tests with one algorithm

 For background testing, RamTst\_MainFunction() is called periodically by a scheduler, and is interruptible. One complete test consists of testing with one algorithm over the memory space defined by the currently selected configuration.

The RamTst module consists of a RamTst\_MainFunction() for background testing, the APIs for foreground testing, several configuration and status APIs (Application

RamTst\_Init Prepare resources for testing as necessary. Initialize the test

RamTst\_Allow Permit the RamTst\_MainFunction() to perform testing at its next

RamTst\_Stop Prohibit the RamTst\_MainFunction() from performing tests at its

RamTst\_Suspend Temporarily prohibit the RamTst\_MainFunction() from performing

RamTst\_Resume Permits the RamTst\_MainFunction() to continue testing at the

RamTst\_RunFullTest Test the entire RAM space without interruption. RamTst\_Stop must be called prior to calling this API. RamTst\_RunPartialTest Test the portion of the RAM defined by the API. RamTst\_Stop or

continues according to the saved test parameters.

RamTst\_Suspend must be called prior to calling this API.

after initialization is complete. RamTst\_DeInit Reset all used registers to reset values, and release all used

test parameters are retained.

RamTst\_MainFunction() is the scheduled function for background testing.

This complete test is split up over many scheduled calls.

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

T1

10 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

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

<span id="page-9-0"></span>Figure 1: Phases of RAM Test module

T8

De-initialized

Test suspended

11 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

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

Y N N N

**Suspended**

**Test** 

**De-initialize**

**d**

The following table shows, which APIs are allowed to be called in each state. For any cell in the table where there is an "N", there should be a corresponding DET error

In the actual specification, this state is further divided into "test allowed" and "test running". The state "test allowed" is only used in the initial phase of a background test; for the big picture given in this overview this difference has been neglected

being performed. For foreground testing, it does mean that the test is directly performed by an API call and RamTst\_MainFunction() is not scheduled. For

small portion of the RAM when it is called periodically by the scheduler.

RamTst\_Init N N N Y RamTst\_RunFullTest Y N N N RamTst\_RunPartialTest Y N Y N RamTst\_Suspend <sup>1</sup> N Y N N RamTst\_Resume N N Y N RamTst\_Stop N Y Y N

RamTst\_DeInit Y Y Y N

assigned.

**APIs** 

**in the state chart**

RamTst\_Allow <sup>2</sup>

API: Application Programming Interface

**which cause a change of state** 

**API allowable in this State?**

**Test**

Y N N N

Y N N N

**Suspended**

**Test**

**De-initializ**

**e**

**d**

**Test Stopped**

**Test Running**

**(or Allowed)**

**APIs which do not cause a change of state**

RamTst\_SelectAlgParams <sup>3</sup>

any test itself.

NOTES:

RamTst\_ChangeNumberOfTestedCells <sup>4</sup>

RamTst\_SelectAlgParams.

RamTst\_GetVersionInfo Y Y Y Y RamTst\_GetExecutionStatus Y Y Y N RamTst\_GetTestResult Y Y Y N RamTst\_GetTestResultPerBlock Y Y Y N RamTst\_GetAlgParams Y Y Y N RamTst\_GetTestAlgorithm Y Y Y N RamTst\_GetNumberOfTestedCells Y Y Y N

<sup>1</sup>RamTst\_Suspend causes a state change to "test suspended" at the end of the current

<sup>3</sup>RamTst\_Stop must first be called before selecting another configuration parameter set by

RamTst\_ChangeNumberOfTestedCells is not relevant.

RamTst\_MainFunction() atomic sequence if RamTst\_MainFunction() is actively testing. <sup>2</sup>RamTst\_Allow is called to permit the RamTst\_MainFunction() to test when called, it does not initiate

<sup>4</sup> RamTst\_ChangeNumberOfTestedCells operates at the end of the current RamTst\_MainFunction() atomic sequence if RamTst\_MainFunction() is actively testing. For a foreground test,

12 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

i

2

RAMTST\_ALG\_PARAMS\_ID 1

END\_ADDRESS, BLOCK\_ID B

END\_ADDRESS, BLOCK\_ID n-1 START\_ADDRESS, BLOCK\_ID n

END\_ADDRESS, BLOCK\_ID n

13 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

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

<span id="page-12-0"></span>Figure 2: Configured memory blocks for background memory test

START\_ADDRESS, BLOCK\_ID n-1

<span id="page-12-1"></span>Figure 3: Main Function Schedule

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

14 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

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

15 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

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

further parameters for the test (see chapter [7.5\)](#page-32-2)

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

16 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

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

17 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-16-0"></span>**2 Acronyms and Abbreviations**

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

18 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

[8] D1.5-General Architecture; ITEA/EAST-EEA, Version 1.0; chapter 3, page 72

[9] D2.1-Embedded Basic Software Structure Requirements; ITEA/EAST-EEA,

[10] D2.2-Description of existing solutions; ITEA/EAST-EEA, Version 1.0 or

<span id="page-17-4"></span>[11] ISO 26262-5:2011: Road vehicles – Functional safety – Part 5: Product

AUTOSAR provides a General Specification on Basic Software modules [\[7\]](#page-17-5) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-17-0"></span>**3 Related Documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleLis.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

[5] Requirements on RAM Test AUTOSAR\_SRS\_RAMTest.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[6] Basic Software Module Description Template

AUTOSAR\_SWS\_BSWGeneral.pdf

development at the hardware level.

BSW General), which is also valid for RAM Test.

<span id="page-17-2"></span>**3.2 Related Standards and Norms**

Version 1.0 or higher.

<span id="page-17-3"></span>**3.3 Related specification**

required specification for RAM Test.

et seq.

higher.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-17-5"></span>[7] General Specification of Basic Software Modules

<span id="page-17-6"></span>[3] General Requirements on Basic Software Modules

<span id="page-17-1"></span>**3.1 Input Documents** 

19 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

During normal operation, the memory is split into non-shared and shared parts. The integrator has to specify for each ALGORITHM\_ID the memory areas on which the

<span id="page-18-0"></span>**4 Constraints and Assumptions**

<span id="page-18-1"></span>**4.1 Limitations**

<span id="page-18-2"></span>**4.2 Full RAM Test**

known moments are,

<span id="page-18-3"></span>**4.3 Partial RAM Test**

core.

pieces in order to accomplish this.

Note: To achieve ISO 26262 compliance, the software implementation must be according to the requirements of ISO 26262 for the required safety integrity level

<span id="page-18-4"></span>**[SWS\_RamTst\_00002]** ⌈ During the execution of a RAM test algorithm, no other

In case of background test, the testing code shall be implemented in small atomic

In case of foreground test, it is assumed that the test environment provides the

ensure data consistency (e.g. during an NMI, or during a DMA transfer).

The rationale behind this requirement is the incapability of the RAM test module to

**[SWS\_RamTst\_00082]** ⌈ The implementer shall provide integration hints for each

When testing shared memory in a multi-core system it might not be possible to get exclusive access to more than one memory cell via interrupt locking. In this case, the

In a multi-core system, disabling the interrupts does not guarantee atomicity for more than a single memory access. Since a RAM test operation consists of more than a single memory access, a more sophisticated mechanism is needed to realize

atomicity. Therefore, different solutions for shared and non-shared RAM are required.

Full RAM tests shall be allowed whenever atomicity across cores can be guaranteed,

1. Before the master core has activated any other core.

2. When all cores except one have entered sleep mode.

A full test shall be executed when only a single core is running. In a Master-Slave system, this is possible during the initial boot phase while only the master core is active. Additionally full tests can be performed during ECU sleep mode. This allows the EcuM to delay the sleep state of one of the cores to perform a RAM tests on that

usage of a test configuration for shared memory blocks must be restricted to foreground tests and to specific ECU states, see [3](#page-17-0) [Related Documentation](#page-17-0) and

(ASIL A, ASIL B, ASIL C or ASIL D) of the safety goals of the system.

software shall be allowed to modify the RAM area under test. ⌋ ()

conditions for exclusive access to the tested RAM area.

algorithm, e.g. "do not use in parallel with a DMA". ⌋ ()

[SWS\\_RamTst\\_00203](#page-34-0) for additional information.

20 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

algorithm works. A non-shared area is owned by a specific core and can be tested by

the code running on that core as in the single core case. Lack of atomicity in MC

causes problems for shared memory.

No restrictions.

<span id="page-19-0"></span>**4.4 Applicability to Car Domains**

21 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-20-0"></span>**5 Dependencies to Other Modules**

blocks are not accessed by other modules.

tests in certain ECU states.

<span id="page-20-2"></span>**5.1.1 Header File Structure**

module shall be as follows:

<span id="page-20-1"></span>**5.1 File Structure**

bocks and a test algorithm.

analysis.

An actual selected parameter set for a RAM test basically consists of a set of RAM

Within each parameter set, the detailed definition of the blocks to be tested, e.g. their start/end address, must be configured at pre-compile or link time. Further parameters

The available parameter sets for the RAM blocks and test algorithms must be configured at pre-compile time. The software responsible for monitoring the RAM state of health must then select an appropriate parameter set, (it can also switch between several ones at runtime), according to the results of the ECU safety

controlling the details of the test are explained later in the document (see [7.5\)](#page-32-2).

For background testing, the ECU State Manager or the BSW Scheduler must

In development mode the error-hook function of module DET will be called.

immediately (in the foreground), then the test environment is responsible to mask interrupts as desired or to call the test in a particular situation, where the tested

schedule the RAM Test main function. The number of cells tested in one cycle is set as a default at pre-compile or link time based upon the needs of the scheduler. This size may be changed during runtime to accommodate a change in the schedule. In addition, the parameter set used for the background test may be switched during runtime, so that e.g. certain critical blocks can be tested in certain ECU states with higher coverage than in other ECU states or uncritical blocks can be excluded from

**[SWS\_RamTst\_00003]** ⌈ The include structure for the source code of the RAM Test

If the test environment calls a RAM Test API to test all or part of the RAM

22 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-21-0"></span>Figure 4: RAM Test module file structure

⌋ (SRS\_BSW\_00346, SRS\_BSW\_00415, SRS\_BSW\_00447)

23 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-22-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction

interfaces

dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00161 The AUTOSAR Basic Software

layers

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00172 The scheduling strategy that is

system

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

abstraction layer

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00006 The source code of software

**Requirement Description Satisfied by**

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00007, SWS\_RamTst\_00099

Layer (MCAL) may not have hard coded horizontal

Abstraction Layer (MCAL) shall not be processor and compiler

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software

shall provide a hardware

service routines shall be done by the Operating System, complex drivers or modules

tested by a function defined in a common API in the Basis-SW

dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall only import the

necessary information

Components shall provide information about their

common standard.

modules above the µC

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00221

SWS\_RamTst\_00999

SWS\_RamTst\_00221

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00067

SWS\_RamTst\_01008

SWS\_RamTst\_00033, SWS\_RamTst\_00037, SWS\_RamTst\_00039, SWS\_RamTst\_00040, SWS\_RamTst\_00095, SWS\_RamTst\_00097, SWS\_RamTst\_00170, SWS\_RamTst\_00172, SWS\_RamTst\_00210, SWS\_RamTst\_00214

SWS\_RamTst\_00102, SWS\_RamTst\_00103

SWS\_RamTst\_00011, SWS\_RamTst\_00067, SWS\_RamTst\_00071, SWS\_RamTst\_00111, SWS\_RamTst\_00213, SWS\_RamTst\_00216, SWS\_RamTst\_01002, SWS\_RamTst\_01005,

24 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00308 AUTOSAR Basic Software

the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00314 All internal driver modules shall

routine

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00339 Reporting of production

shall be kept short

status information

relevant error status

Modules shall avoid the duplication of code

SRS\_BSW\_00321 The version numbers of

Modules shall only export information needed by other

platform independent

Modules shall be compiler and

Modules shall not define global data in their header files, but in

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_RamTst\_00999

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API parameters for validity

routines and functions that are running in interrupt context

shall strictly separate error and

shall be specified if it is called from interrupt context or not

SRS\_BSW\_00341 Module documentation shall SWS\_RamTst\_00999

Modules shall indicate all global data with read-only purposes by explicitly assigning

the const keyword

SWS\_RamTst\_00026, SWS\_RamTst\_00027

SWS\_RamTst\_00058

SWS\_RamTst\_00003

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00099

SWS\_RamTst\_00999

SWS\_RamTst\_00110

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_01005, SWS\_RamTst\_01008

25 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

SRS\_BSW\_00385 List possible error notifications SWS\_RamTst\_00067, SWS\_RamTst\_01002,

contains all needed

link-time configuration

pre-compile configuration

basic set of module files

different instances of BSW drivers shall be in place

target and compiler specific scope shall be placed and organized in a single type

functions implemented by AUTOSAR Basic Software Modules shall be void

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

of each AUTOSAR Basic Software Module shall be named according the defined

shall provide a readable module vendor identification

report wake-up reasons

provide a module identifier in the header file and in the module XML description file.

specifications shall specify which other configuration files from other modules they use at

configuration for detecting an

least in the description

keyword header

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00374 All Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall

boolean type

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00379 All software modules shall

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

error

Modules shall provide at least a

informations

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00345 BSW Modules shall support

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00361 All mappings of not

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00081

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00006

SWS\_RamTst\_00109

SWS\_RamTst\_00999

SWS\_RamTst\_01012

SWS\_RamTst\_00003

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00093, SWS\_RamTst\_01011,

26 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

SRS\_BSW\_00399 Parameter-sets shall be

code

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00402 Each module shall provide

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to be

fully operational.

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

DEM

shall be done

located in a separate segment and shall be loaded after the

from multiple sets of parameters after code has been loaded and started

version information

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

the instances of BSW modules

pointer to a configuration structure as single parameter

exclusively for one module shall be separated into a dedicated header file

initialized shall be configurable

the SW-C shall report error events only after the DEM is

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed

template shall provide means to model the defined trigger

to enter a wait state

dedicated module implementation

SWS\_RamTst\_00999

SWS\_RamTst\_00221

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00221

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00003

SWS\_RamTst\_00999

SWS\_RamTst\_00175

SWS\_RamTst\_00026

SWS\_RamTst\_00036, SWS\_RamTst\_00107

SWS\_RamTst\_00026, SWS\_RamTst\_00027, SWS\_RamTst\_00063, SWS\_RamTst\_00224, SWS\_RamTst\_00225, SWS\_RamTst\_00226

SWS\_RamTst\_00083, SWS\_RamTst\_00105

27 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

conditions of schedulable

data consistency of data which is shared between BSW

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

SRS\_BSW\_00429 Access to OS is restricted SWS\_RamTst\_00999

main processing functions for read/receive and write/transmit

the possibility to define RAM segments which are not to be initialized during startup

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

defined in a structure

handle interrupts

macro and function

structure of BSW Modules Implementing Autosar Service

Autosar Application Software shall return a Std\_ReturnType

initialized module shall return

shall be changeable at runtime

configurable at post build/ link

algorithms shall be selectable

time selected RAM Check test

order or sequence

objects SRS\_BSW\_00426 BSW Modules shall ensure

modules

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00437 Memory mapping shall provide

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00441 Naming convention for type,

SRS\_BSW\_00447 Standardizing Include file

SRS\_BSW\_00449 BSW Service APIs used by

immediately

SRS\_BSW\_00450 A Main function of a un-

SRS\_RamTst\_13800 The number of tested cells

SRS\_RamTst\_13802 Multiple RAM areas shall be

time

SRS\_RamTst\_13804 A subset of the pre-compile

SRS\_RamTst\_13803 A subset of available RAM Test

at pre-compile time

SRS\_BSW\_00440 The callback function

SWS\_RamTst\_00008, SWS\_RamTst\_00026, SWS\_RamTst\_00059, SWS\_RamTst\_00107,

SWS\_RamTst\_00010, SWS\_RamTst\_00011, SWS\_RamTst\_00019, SWS\_RamTst\_00024, SWS\_RamTst\_00038, SWS\_RamTst\_00104

SWS\_RamTst\_00060, SWS\_RamTst\_00061,

SWS\_RamTst\_00061, SWS\_RamTst\_00201

SWS\_RamTst\_00043, SWS\_RamTst\_00044, SWS\_RamTst\_00045, SWS\_RamTst\_00046, SWS\_RamTst\_00113, SWS\_RamTst\_00114

SWS\_RamTst\_00043, SWS\_RamTst\_00044, SWS\_RamTst\_00045, SWS\_RamTst\_00046

SWS\_RamTst\_00043, SWS\_RamTst\_00044

SWS\_RamTst\_00007, SWS\_RamTst\_00026,

SWS\_RamTst\_00108

SWS\_RamTst\_00200

SWS\_RamTst\_00062

SWS\_RamTst\_00224

SWS\_RamTst\_00225

SWS\_RamTst\_00226

SWS\_RamTst\_00027

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

28 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

algorithms shall be selectable

RAM test execution into

execution per block shall be available through a get status

able to perform its tests in a non-destructive manner

able to perform its tests in a

queue shall be taken into

be provided by a notification

coverage shall be available

coverage shall be available

coverage shall be available

AUTOSAR Basic Software shall implement notification mechanisms of drivers and

the static configuration of notification mechanism

implement an interface for

support raw value mode

an error if the change of the operation mode leads to degradation of running

their wake-up conditions depending on the selected

be initialized in a defined

destructive manner

at runtime SRS\_RamTst\_13809 It shall be possible to divide the

SRS\_RamTst\_13810 Current status of RAM test

interface

SRS\_RamTst\_13811 The RAM test module shall be

SRS\_RamTst\_13812 The RAM test module shall be

SRS\_RamTst\_13816 Effects of Instruction / Data

SRS\_RamTst\_13822 A Test algorithm with low

SRS\_RamTst\_13824 A Test algorithm with high

SRS\_RamTst\_13823 A Test algorithm with medium

SRS\_SPAL\_00157 All drivers and handlers of the

handlers

initialization

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise

operations

SRS\_SPAL\_12068 The modules of the MCAL shall

sequence

operation mode

SRS\_SPAL\_12067 All driver modules shall set

SRS\_SPAL\_12056 All driver modules shall allow

SRS\_SPAL\_12057 All driver modules shall

account

SRS\_RamTst\_13820 RAM test execution status shall

mechanism

smaller pieces

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00221

SWS\_RamTst\_00146

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00999

SWS\_RamTst\_00026, SWS\_RamTst\_00027

SWS\_RamTst\_00033, SWS\_RamTst\_00037, SWS\_RamTst\_00039, SWS\_RamTst\_00040, SWS\_RamTst\_00084, SWS\_RamTst\_00095

29 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

SRS\_SPAL\_12069 All drivers of the SPAL that

SRS\_SPAL\_12075 All drivers with random

up reason

SRS\_SPAL\_12078 The drivers shall be coded in a

resources

manager

resources

initialization

kept constant

SRS\_SPAL\_12263 The implementation of all driver

SRS\_SPAL\_12265 Configuration data shall be

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12461 Specific rules regarding

SRS\_SPAL\_12462 The register initialization

SRS\_SPAL\_12463 The register initialization

forwarded

SRS\_SPAL\_12448 All driver modules shall have a

SRS\_SPAL\_12129 The ISRs shall be responsible

SRS\_SPAL\_12163 All driver modules shall

SRS\_SPAL\_12125 All driver modules shall only

SRS\_SPAL\_12092 The driver's API shall be

application buffers

wake up from a wake-up interrupt shall report the wake-

streaming capabilities shall use

way that is most efficient in terms of memory and runtime

accessed by its handler or

initialize the configured

for resetting the interrupt flags and calling the according notification function

implement an interface for de-

configuration of specific module parameter types at link time

modules shall allow the

initialized by MCAL drivers and/or the MCU driver

specific behavior after a development error detection

initialization of controller

settings shall be published

implementations

registers shall apply to all driver

settings shall be combined and

30 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-29-0"></span>**7 Functional Specification**

test as an asynchronous service. ⌋ ()

test as an synchronous service. ⌋ ()

without interruption. ⌋ (SRS\_RamTst\_13811)

after the test without needing additional memory for saving.

to clear its CPU internal cache. ⌋ (SRS\_RamTst\_13816)

Table D.1. ⌋ (SRS\_RamTst\_13803, SRS\_RamTst\_13823)

D.1. ⌋ (SRS\_RamTst\_13803, SRS\_RamTst\_13822)

D.1. ⌋ (SRS\_RamTst\_13803, SRS\_RamTst\_13824)

time. ⌋ (SRS\_RamTst\_13803)

[SWS\\_RamTst\\_00204](#page-29-5)

**[SWS\_RamTst\_00005]** ⌈ The RAM Test module shall provide the background RAM

**[SWS\_RamTst\_00206]** ⌈ The RAM Test module shall provide the foreground RAM

**[SWS\_RamTst\_00063]** ⌈ The configuration process for the RAM Test module shall allow the selection of a subset of different RAM Test algorithms during pre-compile

This subset is to be chosen from the different RAM Test algorithms as specified in [SWS\\_RamTst\\_00224,](#page-29-2) [SWS\\_RamTst\\_00225,](#page-29-3) [SWS\\_RamTst\\_00226,](#page-29-4)

**[SWS\_RamTst\_00060]** ⌈ If non-destructive RAM Test is chosen, the RAM Test module shall save the RAM area to be tested before the module modifies it. The

RAM Test module shall execute the complete procedure (saving, changing, restoring)

Note: "Saving" and "restoring" does not necessarily mean explicit copying actions. If the test algorithm is "transparent" it restores the original content in the tested cells

**[SWS\_RamTst\_00061]** ⌈ For both the destructive and non-destructive options, the RAM Test module shall ensure that the test algorithm does not overwrite the RAM

**[SWS\_RamTst\_00062]** ⌈ After writing to a cell and before reading back, the RAM Test module shall provide the possibility to inject instruction(s) forcing the controller

<span id="page-29-2"></span>**[SWS\_RamTst\_00224]** ⌈ Unless covered by some hardware mechanism the RAM Test module shall provide a test algorithm with low coverage as stated in [\[11\],](#page-17-4) Table

<span id="page-29-3"></span>**[SWS\_RamTst\_00225]** ⌈ Unless covered by some hardware mechanism the RAM Test module shall provide a test algorithm with medium coverage as stated in [\[11\],](#page-17-4)

<span id="page-29-4"></span>**[SWS\_RamTst\_00226]** ⌈ Unless covered by some hardware mechanism the RAM Test module shall provide a test algorithm with high coverage as stated in [\[11\],](#page-17-4) Table

<span id="page-29-5"></span>**[SWS\_RamTst\_00204]** ⌈ Unless covered by some hardware mechanism the RAM Test module shall provide a test algorithm, the RAM Test module may provide additional vendor or hardware specific test algorithms or different variants of the algorithms listed above. These algorithms must be clearly documented by the

Test internal variables. ⌋ (SRS\_RamTst\_13811, SRS\_RamTst\_13812)

<span id="page-29-1"></span>**7.1 Requirements**

*[hex] Requirement*

[SWS\\_RAMTST\\_00037](#page-40-2) [SWS\\_RAMTST\\_00095](#page-45-1) [SWS\\_RAMTST\\_00097](#page-45-2) [SWS\\_RamTst\\_00170](#page-39-1) [SWS\\_RamTst\\_00172](#page-40-3) [SWS\\_RamTst\\_00210](#page-46-1) [SWS\\_RamTst\\_00214](#page-47-1)

[SWS\\_RAMTST\\_00040](#page-45-3) [SWS\\_RAMTST\\_00084](#page-44-1) [SWS\\_RamTst\\_00223](#page-48-0)

31 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

status and error is updated based on the current status of

*Long Description:* The function RamTst\_MainFunction shall update the overall test result

**[SWS\_RamTst\_01002]**⌈ The RAM Test shall detect extended production error for

implementer, especially their fault coverage (for vendor specific configuration

Software Module Description and the implementation must follow the general requirements for interrupt handling (see SRS\_BSW\_00427, SRS\_SPAL\_12129, SRS\_BSW\_00325, SRS\_BSW\_00439, SRS\_BSW\_00314). ⌋ (SRS\_BSW\_00427, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00439, SRS\_SPAL\_12129)

**[SWS\_RamTst\_00221]** ⌈ A processor specific test algorithm is allowed to make use of hardware macros and/or interrupts supporting the detection of data loss (like CRC, ECC) if appropriate. The implementer must describe any interrupt routine in the Basic

<span id="page-30-6"></span>**[SWS\_RamTst\_00067]** ⌈ The RAM Test shall detect following development errors:

Development RAMTST\_E\_STATUS\_FAILURE 0x01 [SWS\\_RAMTST\\_00033](#page-38-2)

Development RAMTST\_E\_OUT\_OF\_RANGE 0x02 [SWS\\_RAMTST\\_00039](#page-42-2)

Development RAMTST\_E\_UNINIT 0x03 [SWS\\_RAMTST\\_00089](#page-32-3)

Development RAMTST\_E\_PARAM\_POINTER 0x04 [SWS\\_RamTst\\_00222](#page-42-3)

*Type or error Relevance Related error code Value* 

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00339, SRS\_BSW\_00385)

This module does not specify any production errors.

RamTst\_MainFunction function as described below: *Error Name:* RAMTST\_MAIN\_RAM\_FAILURE

*Short Description:* RAM failure during test.

parameters see [SWS\\_RamTst\\_00205\)](#page-78-2). ⌋ ()

<span id="page-30-0"></span>**7.2 Error Classification**

<span id="page-30-1"></span>**7.2.1 Development Errors**

A particular API is called in an unexpected state

API parameter out of specified range

API service used without module initialization

API service called with a NULL pointer

<span id="page-30-2"></span>**7.2.2 Runtime Errors** There are no runtime errors.

<span id="page-30-3"></span>**7.2.3 Transient Faults** There are no transient faults.

<span id="page-30-4"></span>**7.2.4 Production Errors**

<span id="page-30-5"></span>**7.2.5 Extended Production Errors**

32 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Long Description:* The function RamTst\_RunPartialTest shall update the test result status of

the tested block and error is updated based on the current status of

RamTstAlgParams.

*Detection Criteria:*

*Detection Criteria:*

*Secondary Parameters:*

*Monitor Frequency* once-per-trip

⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385)

*Secondary Parameters:*

*Monitor Frequency* continuous

⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385)

See: [SWS\\_RAMTST\\_00011](#page-49-3)

immediately reported as error.

test result of at least one block is RAMTST\_RESULT\_NOT\_OK.⌋ ()

test result of all the blocks is RAMTST\_RESULT\_OK.⌋ ()

RamTstAlgParams.

See: [SWS\\_RAMTST\\_00213](#page-46-2)

immediately reported as error.

test result of at least one block is RAMTST\_RESULT\_NOT\_OK.⌋ ()

test result of all the blocks is RAMTST\_RESULT\_OK.⌋ ()

RamTstAlgParams.

RamTst\_ RunPartialTest function as described below: *Error Name:* RAMTST\_PART\_RAM\_FAILURE

*Short Description:* RAM failure during test.

RamTst\_ RunFullTest function as described below: *Error Name:* RAMTST\_RUNFL\_RAM\_FAILURE

*Short Description:* RAM failure during test.

Fail If test result of at least one block is

In case of successful test result report Pass. In case of an error always report Fail. *Time Required:* If any block test results RAMTST\_RESULT\_NOT\_OK, it shall be

<span id="page-31-0"></span>**[SWS\_RamTst\_01003]**⌈ RAM test for RamTst\_MainFunction function shall Fail if

<span id="page-31-1"></span>**[SWS\_RamTst\_01004]**⌈ RAM test for RamTst\_MainFunction function shall Pass if

**[SWS\_RamTst\_01005]**⌈ The RAM Test shall detect extended production error for

*Long Description:* The function RamTst\_RunFullTest shall update the overall test result

Fail If test result of at least one block is

In case of successful test result report Pass. In case of an error always report Fail. *Time Required:* If any block test results RAMTST\_RESULT\_NOT\_OK, it shall be

<span id="page-31-2"></span>**[SWS\_RamTst\_01006]**⌈ RAM Test for RamTst\_ RunFullTest function shall Fail if

<span id="page-31-3"></span>**[SWS\_RamTst\_01007]**⌈ RAM Test for RamTst\_ RunFullTest function shall Pass If

**[SWS\_RamTst\_01008]**⌈ The RAM Test shall detect extended production error for

See [SWS\\_RamTst\\_01007](#page-31-3)

status and error is updated based on the current status of

Pass If test result of all the blocks is RAMTST\_RESULT\_OK.

RamTst\_RunFullTest() tests entire RAM space without any interruption.

See [SWS\\_RamTst\\_01004](#page-31-1)

RAMTST\_RESULT\_NOT\_OK. See [SWS\\_RamTst\\_01003](#page-31-0)

RAMTST\_RESULT\_NOT\_OK. See [SWS\\_RamTst\\_01006](#page-31-2)

Pass If test result of all the blocks is RAMTST\_RESULT\_OK.

RamTst\_MainFunction() tests memory blocks at its next scheduled call.

33 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-32-6"></span>**[SWS\_RamTst\_00200]** ⌈ If the configuration parameter RamTstTestPolicy for a block is set to RAMTEST\_NON\_DESTRUCTIVE, the test algorithm shall restore the

See: [SWS\\_RAMTST\\_00216](#page-48-1)

immediately reported as error.

shall Pass If test result of all the blocks is RAMTST\_RESULT\_OK.⌋ ()

be compatible to the errors listed above in [SWS\\_RamTst\\_00067.](#page-30-6) ⌋ ()

Fail If test result of at least one block is

See [SWS\\_RamTst\\_01010](#page-32-5)

RamTst\_RunPartialTest() tests portion of the RAM. In case of successful test result report Pass. In case of an error always report Fail. *Time Required:* If any block test results RAMTST\_RESULT\_NOT\_OK, it shall be

<span id="page-32-4"></span>**[SWS\_RamTst\_01009]**⌈ RAM Test for RamTst\_ RunPartialTest function function shall Fail if test result of at least one block is RAMTST\_RESULT\_NOT\_OK.⌋ ()

<span id="page-32-5"></span>**[SWS\_RamTst\_01010]**⌈ RAM Test for RamTst\_ RunPartialTest function function

<span id="page-32-3"></span>**[SWS\_RamTst\_00089]** ⌈ The function RamTst\_Init shall be called first before calling any other RAM test functions. If this sequence is not respected, the error code RAMTST\_E\_UNINIT shall be reported to the Default Error Tracer (if development

**[SWS\_RamTst\_00069]** ⌈ Additional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the RAM Test device specific implementation specification. The classification and enumeration shall

**[SWS\_RamTst\_00071]** ⌈ Production errors shall be reported to Diagnostic Event

This sections contains detailed specifications items which hold for the foreground test

memory blocks to be tested and several attributes controlling the behavior of the test.

RamTstAlgParams, that none of the RamTstAlgParams must necessarily contain all memory blocks and that (in general) for foreground and background tests different RamTstAlgParams can be selected. This allows for a flexible approach of usings

Manager (DEM) via the Dem\_SetEventStatus API. ⌋ (SRS\_BSW\_00339)

Both foreground of background tests are controlled by the currently selected parameter set RamTstAlgParams which defines the test algorithm, the set of

Note that the same test algorithm can be used as part of several different

the tests differently in specific ECU modes or for different types of memory.

RAMTST\_RESULT\_NOT\_OK. See [SWS\\_RamTst\\_01009](#page-32-4)

Pass If test result of all the blocks is RAMTST\_RESULT\_OK.

*Detection Criteria:*

*Secondary Parameters:*

<span id="page-32-0"></span>**7.3 Error Detection**

error detection is enabled). ⌋ ()

<span id="page-32-2"></span>**7.5 General Test Behavior**

and the background test as well.

<span id="page-32-1"></span>**7.4 Error Notification**

*Monitor Frequency* once-per-trip

⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385)

34 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

original memory content of the tested cells of this block after the test (given that no

Hint: For a transparent test algorithm, this behavior is automatically fulfilled without

<span id="page-33-2"></span>**[SWS\_RamTst\_00201]** ⌈ If the configuration parameter RamTstTestPolicy for a block is set to RAMTEST\_DESTRUCTIVE, the test algorithm shall fill the tested cells

RamTst\_FillPattern (given that no error is detected). ⌋ (SRS\_RamTst\_13812)

Hint: For a transparent test algorithm, specifying this option would mean runtime overhead. For a non-transparent algorithm, the runtime overhead can be minimized, if the fill pattern corresponds to a constant value left behind by the algorithm anyhow.

<span id="page-33-0"></span>**[SWS\_RamTst\_00202]** ⌈ The overall test result – for the set of blocks in the current

RAMTST\_RESULT\_NOT\_TESTED if no test was started yet (after reset or de-

RAMTST\_RESULT\_UNDEFINED if a test was started, not all blocks have yet

RAMTST\_RESULT\_NOT\_OK regardless whether all blocks have been already

<span id="page-33-1"></span>**[SWS\_RamTst\_00207]** ⌈ The test result for a specific block (identified in the given

RAMTST\_RESULT\_OK if all memory cells in this block have been tested

RAMTST\_RESULT\_NOT\_OK if a failure has been detected for at least one

combinations of test algorithms, block configurations and their attributes make sense.

The implementer might want to exclude a certain combination of test algorithm

A certain test algorithm might have to be excluded from background tests due

 Some memory blocks might have to be excluded from background tests due to performance reasons or because an exclusive access cannot be guaranteed

RAMTST\_RESULT\_NOT\_TESTED if this block is considered as not yet tested.

been tested and no block result is RAMTST\_RESULT\_NOT\_OK. RAMTST\_RESULT\_OK if all blocks have been tested with result status

RAMTST\_RESULT\_NOT\_OK if at least one block test result is

RAMTST\_RESULT\_UNDEFINED if a test on this block is running.

For a given processor type, memory layout and fault model, not all possible

under normal operation (e.g. for shared memory).

additional overhead. For a non-transparent test algorithm, this option means

overhead in runtime/memory in order to save and restore the content.

after the test with the bit pattern defined for this block by parameter

This requirement shall ensure reproducible behavior.

RamTstAlgParams – shall be

RAMTST\_RESULT\_OK.

tested or not. ⌋ ()

RamTstAlgParams) – shall be

memory cell in this block. ⌋ ()

and RamTstTestPolicy.

to performance reason.

sucessfully.

For example:

init).

error is detected). ⌋ (SRS\_RamTst\_13811)

35 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

This leads to the following requirement:

Module Description. ⌋ ()

<span id="page-34-0"></span>**[SWS\_RamTst\_00203]** ⌈ The implementer shall document possible restrictions for

background/foreground tests. Where applicable, he shall support this by the definition of predefined or recommended configuration parameter values attached to the BSW

the combination of configuration parameters and for their usage in

36 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Description:* This is a status value returned by the API service RamTst\_GetTestResult().

RAMTST\_RESULT\_UNDEFINED 0x03 The RAM Test is currently running.

<span id="page-35-0"></span>**8 API Specification**

This chapter lists data type definitions for the included variables and constants.

--

*Range:* RAMTST\_EXECUTION\_UNINIT 0x00 The RAM Test is not initialized or not

*Description:* This is a status value returned by the API service RamTst\_GetExecutionStatus().

**[SWS\_RamTst\_00006]** ⌈ For the type RamTst\_ExecutionStatusType, the enumeration value RAMTST\_EXECUTION\_UNINIT shall be the default value after a

*Range:* RAMTST\_RESULT\_NOT\_TESTED 0x00 The RAM Test is not executed.

usable. RAMTST\_EXECUTION\_STOPPED 0x01 The RAM Test is stopped and ready to be

RAMTST\_EXECUTION\_RUNNING 0x02 The RAM Test is currently running.

RAMTST\_EXECUTION\_SUSPENDED 0x03 The background RAM Test is waiting to be resumed.

RAMTST\_RESULT\_OK 0x01 The RAM Test has been tested with OK result RAMTST\_RESULT\_NOT\_OK 0x02 The RAM Test has been tested with NOT-OK result.

background.

started in foreground or to be allowed in

*Description:* Configuration data structure of the RamTst module.

<span id="page-35-1"></span>**8.1 Imported Types** 

**[SWS\_RamTst\_00098]** ⌈

<span id="page-35-2"></span>**8.2 Type Definitions**

<span id="page-35-3"></span>**8.2.1 RamTst\_ConfigType [SWS\_RamTst\_01011]**⌈

*Type:* Structure

⌋ (SRS\_BSW\_00414)

**[SWS\_RamTst\_00189]** ⌈

*Type:* Enumeration

reset. ⌋ (SRS\_BSW\_00406)

**[SWS\_RamTst\_00190]** ⌈

*Type:* Enumeration

<span id="page-35-5"></span>**8.2.3 RamTst\_TestResultType**

*Name:* RamTst\_TestResultType

*Name:* RamTst\_ConfigType

<span id="page-35-4"></span>**8.2.2 RamTst\_ExecutionStatusType**

specific

*Name:* RamTst\_ExecutionStatusType

*Range:* implementation

⌋ ()

⌋ ()

⌋ ()

*Module Imported Type* Dem Dem\_EventIdType

Std\_Types Std\_ReturnType

Dem\_EventStatusType

Std\_VersionInfoType

37 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

**[SWS\_RamTst\_00012]** ⌈ For the type RamTst\_TestResultType (of the overall test result), the enumeration value RAMTST\_RESULT\_NOT\_TESTED shall be the

*Description:* Data type used to identify a set of configuration parameters for a test algorithm.

*Range:* RAMTST\_ALGORITHM\_UNDEFINED 0x00 Undefined algorithm (uninitialized value)

RAMTST\_MARCH\_TEST 0x02 March test algorithm RAMTST\_WALK\_PATH\_TEST 0x03Walk path test algorithm RAMTST\_GALPAT\_TEST 0x04Galpat test algorithm

RAMTST\_ABRAHAM\_TEST 0x06Abraham test algorithm

**[SWS\_RamTst\_00013]** ⌈ For the type RamTst\_AlgorithmType, the enumeration value RAMTST\_ALGORITHM\_UNDEFINED shall be the default value after reset. ⌋ ()

**[SWS\_RamTst\_00058]** ⌈ The type RamTst\_AlgorithmType shall contain only the enumerations of the algorithms selected at pre-compile time. ⌋ (SRS\_BSW\_00345)

Note that if vendor specific algorithms were defined (see [SWS\\_RamTst\\_00205\)](#page-78-2), the enumeration fields of RamTst\_AlgorithmType should be extended accordingly by

*Description:* This is a value returned by the API service RamTst\_GetTestAlgorithm().

RAMTST\_CHECKERBOARD\_TEST 0x01 Checkerboard test algorithm

RAMTST\_TRANSP\_GALPAT\_TEST 0x05 Transparent Galpat test algorithm

**[SWS\_RamTst\_00188]** ⌈ For the type RamTst\_AlgParamsIdType, the value 0 shall indicate, that no test parameters (and thus no test algorithm) is selected. This

For more details on the usage of this status see chapter [7.5.](#page-32-2)

*Range:* 0...255 -- --

shall be the default value of the corresponding variable after reset. ⌋ ()

default value after a reset. ⌋ ()

**[SWS\_RamTst\_00191]** ⌈

*Type:* uint8

⌋ ()

⌋ ()

⌋ ()

<span id="page-36-0"></span>**8.2.4 RamTst\_AlgParamsIdType**

<span id="page-36-1"></span>**8.2.5 RamTst\_AlgorithmType**

*Type:* Enumeration

*Name:* RamTst\_AlgorithmType

the implementer (or by a code generator).

<span id="page-36-3"></span>**8.2.7 RamTst\_NumberOfBlocksType**

*Name:* RamTst\_NumberOfBlocksType

**[SWS\_RamTst\_00173]** ⌈

*Type:* uint32

**[SWS\_RamTst\_00174]** ⌈

*Type:* uint16

<span id="page-36-2"></span>**8.2.6 RamTst\_NumberOfTestedCellsType**

*Name:* RamTst\_NumberOfTestedCellsType

*Description:* Data type of number of tested RAM cells

*Range:* 1...(2^32-1) -- --

**[SWS\_RamTst\_00227]** ⌈

*Name:* RamTst\_AlgParamsIdType

38 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Range:* 1...65535 -- --

parameters.

This is a list of functions provided for upper layer modules.

*Parameters (in):* ConfigPtr Pointer to the selected configuration set.

Note: See also **[\[SWS\\_RamTst\\_00093\]](#page-60-4)** in [10.2.1](#page-60-3) [Variants.](#page-60-3)

<span id="page-37-0"></span>**8.3 Function Definitions**

*Syntax:* void RamTst\_Init(

)

None

*Description:* Service for RAM Test initialization.

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358)

NULL\_PTR value.⌋ ( SRS\_BSW\_00414)

<span id="page-37-1"></span>**8.3.1 RamTst\_Init**

**[SWS\_RamTst\_00099]** ⌈ *Service name:* RamTst\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

NULL\_PTR value.

return. ⌋ ()

<span id="page-37-2"></span>**8.3.2 RamTst\_DeInit [SWS\_RamTst\_00146]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (in):* None *Parameters* None

*Service name:* RamTst\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void RamTst\_DeInit(

)

void

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

*Description:* Data type used to identify or count RAM blocks given in the test configuration

const RamTst\_ConfigType\* ConfigPtr

**[SWS\_RamTst\_01012]**⌈ The Configuration pointer ConfigPtr shall always have a

The Configuration pointer ConfigPtr is currently not used and shall therefore be set

**[SWS\_RamTst\_00007]** ⌈ The function RamTst\_Init shall initialize all RAM Test

**[SWS\_RamTst\_00096]** ⌈ If the DET is enabled and the execution status of the RAM Test is not RAMTST\_EXECUTION\_UNINIT, the function RamTst\_Init shall report the error value RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately

relevant registers and global variables and change the execution status to RAMTST\_EXECUTION\_STOPPED. The test is initialized to use the default test

parameter set (RamTstDefaultAlgParamsId) as configured by its RamTstAlgParams container. ⌋ (SRS\_BSW\_00101, SRS\_SPAL\_12057)

39 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

The RamTst\_Stop API can be enabled or disabled by the configuration parameter

*(inout):*

*Parameters (out):* None *Return value:* None

⌋ (SRS\_SPAL\_12163)

<span id="page-38-0"></span>**8.3.3 RamTst\_Stop [SWS\_RamTst\_00100]** ⌈ *Service name:* RamTst\_Stop

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

<span id="page-38-1"></span>**8.3.4 RamTst\_Allow [SWS\_RamTst\_00149]** ⌈

*Service name:* RamTst\_Allow

*Parameters (inout):*

⌋ ()

call. ⌋ ()

*Description:* Service for RAM Test deinitialization.

may result in unknown software behavior.

*Syntax:* void RamTst\_Stop(

)

None

*Description:* Service for stopping the RAM Test.

the function RamTst\_Stop shall report the error value

RamTstStopApi within the container RamTstCommon.

⌋ (SRS\_BSW\_00323, SRS\_SPAL\_12448)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

void

**[SWS\_RamTst\_00147]** ⌈ The function RamTst\_DeInit shall deinitialize all RAM Test relevant registers and global variables that were initialized by RamTst\_Init

RamTst\_DeInit call, a call to any RamTst Module function (except RamTst\_Init)

and change the execution status to RAMTST\_EXECUTION\_UNINIT. ⌋ ()

If the RAM Test is in the RAMTST\_EXECUTION\_UNINIT state after a

**[SWS\_RamTst\_00014]** ⌈ When the RamTst\_Stop function is called,

The test result is retained, but test parameters and loop data are not. ⌋ ()

RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately return.

RamTst\_MainFunction shall still finish the current atomic sequence (if it is

executing), and afterward the status shall be set to RAMTST\_EXECUTION\_STOPPED.

**[SWS\_RamTst\_00148]** ⌈ After a RamTst\_Stop call, RamTst\_MainFunction shall not begin testing again when called by the scheduler until after a RamTst\_Allow

<span id="page-38-2"></span>**[SWS\_RamTst\_00033]** ⌈ If the DET is enabled and the execution status of the RAM Test is not RAMTST\_EXECUTION\_RUNNING or RAMTST\_EXECUTION\_SUSPENDED,

40 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Description:* Service for suspending current operation of background RAM Test, until RESUME

**[SWS\_RamTst\_00171]** ⌈ The function RamTst\_Suspend shall temporarily prohibit the RamTst\_MainFunction from performing tests at its next scheduled call. When

RAMTST\_EXECUTION\_RUNNING, testing stops after the current atomic sequence, test result and current test states are retained and the execution status is changed to

*Syntax:* void RamTst\_Allow(

None

)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x03

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

container. ⌋ ()

⌋ (SRS\_BSW\_00323)

<span id="page-39-0"></span>**8.3.5 RamTst\_Suspend [SWS\_RamTst\_00150]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Service name:* RamTst\_Suspend

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* void RamTst\_Suspend(

None

is called.

RAMTST\_EXECUTION\_SUSPENDED. ⌋ ()

RamTst\_Suspend is called and the execution status is

)

void

⌋ ()

void

*Description:* Service for continuing the RAM Test after calling 'RamTst\_Stop.

**[SWS\_RamTst\_00169]** ⌈ The function RamTst\_Allow shall permit the

(RamTstDefaultAlgParamsId) as configured by its RamTstAlgParams

<span id="page-39-1"></span>**[SWS\_RamTst\_00170]** ⌈ If DET is enabled and the execution status is not

stopped. Therefore, it shall change the execution status to

RamTstAllowApi within the container RamTstCommon.

The test shall be continued with the default test parameter set

RamTst\_MainFunction to perform testing at its next scheduled call, if it had been

RAMTST\_EXECUTION\_RUNNING, if it has been RAMTST\_EXECUTION\_STOPPED.

RAMTST\_EXECUTION\_STOPPED, the function RamTst\_Allow shall report the error value RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately return.

The RamTst\_Allow API can be enabled or disabled by the configuration parameter

41 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-40-3"></span>**[SWS\_RamTst\_00172]** ⌈ If DET is enabled and the execution status is not

The RamTst\_Suspend API can be enabled or disabled by the configuration

parameter RamTstSuspendApi within the container RamTstCommon.

⌋ (SRS\_BSW\_00323)

<span id="page-40-0"></span>**8.3.6 RamTst\_Resume [SWS\_RamTst\_00101]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

⌋ ()

*Service name:* RamTst\_Resume

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* void RamTst\_Resume(

None

<span id="page-40-1"></span>**8.3.7 RamTst\_GetExecutionStatus**

)

*Service name:* RamTst\_GetExecutionStatus

void

**[SWS\_RamTst\_00102]** ⌈

*Service ID[hex]:* 0x04

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None *Parameters* None

suspended.

)

void

RAMTST\_EXECUTION\_RUNNING, the function RamTst\_Suspend shall report the error value RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately return.

*Description:* Service for allowing to continue the background RAM Test at the point is was

suspended, at its next scheduled call. Testing continues according to the saved test

RAMTST\_EXECUTION\_RUNNING if it has been RAMTST\_EXECUTION\_SUSPENDED.

<span id="page-40-2"></span>**[SWS\_RamTst\_00037]** ⌈ If DET is enabled and the execution status of the RAM

RamTst\_Resume shall report the error value RAMTST\_E\_STATUS\_FAILURE to the

DET, and then immediately return. ⌋ (SRS\_BSW\_00323, SRS\_SPAL\_12448)

*Syntax:* RamTst\_ExecutionStatusType RamTst\_GetExecutionStatus(

The RamTst\_Resume API can be enabled or disabled by the configuration

parameter RamTstResumeApi within the container RamTstCommon.

**[SWS\_RamTst\_00018]** ⌈ The function RamTst\_Resume shall permit the RamTst\_MainFunction to continue testing at the point where it was

Test module is not RAMTST\_EXECUTION\_SUSPENDED, the function

states. The function RamTst\_Resume shall change the execution status to

42 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*(inout):*

*Parameters (out):* None

⌋ (SRS\_BSW\_00331)

RamTstCommon.

<span id="page-41-0"></span>**8.3.8 RamTst\_GetTestResult**

*Service name:* RamTst\_GetTestResult

)

None

void

*Description:* Service returns the current RAM Test result.

The test result is determined according to [SWS\\_RamTst\\_00202.](#page-33-0)

current RAM test result. ⌋ (SRS\_RamTst\_13810)

<span id="page-41-1"></span>**8.3.9 RamTst\_GetTestResultPerBlock**

)

None

*Service name:* RamTst\_GetTestResultPerBlock

**[SWS\_RamTst\_00103]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

⌋ (SRS\_BSW\_00331)

**[SWS\_RamTst\_00104]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Return value:* RamTst\_ExecutionStatusType See type definition

**[SWS\_RamTst\_00019]** ⌈ The function RamTst\_GetExecutionStatus shall

The RamTst\_GetExecutionStatus API can be enabled or disabled by the configuration parameter RamTst GetExecutionStatusApi within the container

*Description:* Service returns the current RAM Test execution status.

return the current RAM Test execution status. ⌋ (SRS\_RamTst\_13810)

*Syntax:* RamTst\_TestResultType RamTst\_GetTestResult(

*Return value:* RamTst\_TestResultType See type definition

**[SWS\_RamTst\_00024]** ⌈ The function RamTst\_GetTestResult shall return the

The RamTst\_GetTestResult API can be enabled or disabled by the configuration

parameter RamTstGetTestResultApi within the container RamTstCommon.

*Syntax:* RamTst\_TestResultType RamTst\_GetTestResultPerBlock( RamTst\_NumberOfBlocksType BlockID

*Parameters (in):* BlockID Identifies the block

*Return value:* RamTst\_TestResultType See type definition *Description:* Service returns the current RAM Test result for the specified block.

43 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

**[SWS\_RamTst\_00038]** ⌈ The function RamTst\_GetTestResultPerBlock shall return the current RAM test result for the specified block. ⌋ (SRS\_RamTst\_13810)

The test result per block is determined according to [SWS\\_RamTst\\_00207.](#page-33-1)

function RamTst\_GetTestResultPerBlock shall report the error value RAMTST\_E\_OUT\_OF\_RANGE to the DET and return the test result value RAMTST\_RESULT\_UNDEFINED. ⌋ (SRS\_BSW\_00323, SRS\_SPAL\_12448)

values configured for the currently selected RamTstAlgParams/

of this module.

*Description:* Service returns the version information of this module.

If DET is enabled, this function shall report the error value RAMTST\_E\_PARAM\_POINTER to the DET module. ⌋ ()

RamtstBlockParams/ RamTstBlockId, see [ECUC\\_RamTst\\_00143.](#page-75-2)

<span id="page-42-2"></span>**[SWS\_RamTst\_00039]** ⌈ If DET is enabled and the BlockID is out of range, the

Hint: "Out of range" means here, that the BlockID does not match to one of the

The RamTst\_GetTestResultPerBlock API can be enabled or disabled by the configuration parameter RamTstGetTestResultPerBlockApi within the container

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfoPointer to the location / address where to store the version information

<span id="page-42-3"></span>**[SWS\_RamTst\_00222**] ⌈ If the function RamTst\_GetVersionInfo is called with a NULL pointer as parameter, it shall return immediately without any further action, and

The RamTst\_GetVersionInfo API can be enabled or disabled by the configuration

parameter RamTstVersionInfoApi within the container RamTstCommon.

*Syntax:* RamTst\_AlgParamsIdType RamTst\_GetAlgParams(

⌋ (SRS\_RamTst\_13810)

RamTstCommon.

<span id="page-42-0"></span>**8.3.10 RamTst\_GetVersionInfo**

*Service name:* RamTst\_GetVersionInfo

)

None

*Syntax:* void RamTst\_GetVersionInfo(

**[SWS\_RamTst\_00109]** ⌈

*Service ID[hex]:* 0x0a

*Return value:* None

⌋ (SRS\_BSW\_00407)

<span id="page-42-1"></span>**8.3.11 RamTst\_GetAlgParams**

*Service name:* RamTst\_GetAlgParams

)

void

**[SWS\_RamTst\_00193]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

44 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Service ID[hex]:* 0x12

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

<span id="page-43-0"></span>**8.3.12 RamTst\_GetTestAlgorithm**

)

*Service name:* RamTst\_GetTestAlgorithm

None

the current RAM Test algorithm. ⌋ ()

<span id="page-43-1"></span>**8.3.13 RamTst\_GetNumberOfTestedCells**

)

None

*Service name:* RamTst\_GetNumberOfTestedCells *Syntax:* RamTst\_NumberOfTestedCellsType

void

void

**[SWS\_RamTst\_00106]** ⌈

*Service ID[hex]:* 0x07

*Parameters (in):* None

*Parameters (out):* None

RamTstCommon.

**[SWS\_RamTst\_00108]** ⌈

*Service ID[hex]:* 0x09

*Parameters (in):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Return value:* RamTst\_AlgParamsIdType See type definition. *Description:* Service returns the ID of the current RAM Test algorithm parameter set.

**[SWS\_RamTst\_00194]** ⌈ The function RamTst\_GetAlgParams shall return the ID of the currently selected test algorithm parameter set (i.e. the ID of the currently selected RamTstAlgParams in the container RamTstConfigParams). ⌋ ()

The RamTst\_GetAlgParams API can be enabled or disabled by the configuration

parameter RamTstGetAlgParamsApi within the container RamTstCommon.

*Syntax:* RamTst\_AlgorithmType RamTst\_GetTestAlgorithm(

*Return value:* RamTst\_AlgorithmType See type definition

The RamTst\_GetTestAlgorithm API can be enabled or disabled by the configuration parameter RamTstGetTestAlgorithmApi within the container

RamTst\_GetNumberOfTestedCells(

**[SWS\_RamTst\_00021]** ⌈ The function RamTst\_GetTestAlgorithm shall return

*Description:* Service returns the current RAM Test algorithm.

45 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Return value:* RamTst\_NumberOfTestedCellsType Number of currently tested cells per cycle. *Description:* Service returns the current number of tested cells per main-function cycle.

**[SWS\_RamTst\_00034]** ⌈ The function RamTst\_GetNumberofTestedCells shall

The RamTst\_ GetNumberOfTestedCells API can be enabled or disabled by the

RamTst\_AlgParamsIdType NewAlgParamsId

**[SWS\_RamTst\_00083]** ⌈ The function RamTst\_SelectAlgParams shall select the

Note: Depending on the configured content of RamTstAlgParams, this function may be used to select a different test algorithm. But the function may also be used to select a different set of blocks (e.g. for foreground testing) for the same test

**[SWS\_RamTst\_00085]** ⌈ The function RamTst\_SelectAlgParams shall reinitialize all RAM Test relevant registers and global variables with the values for the

"NewAlgParamsId" is out of range, the function RamTst\_SelectAlgParams shall report the error value RAMTST\_E\_OUT\_OF\_RANGE to the DET, leaving the current

Hint: "Out of range" means, that the "NewAlgParamsId" does not match to one of

the configured values for RamTstAlgParams/RamTstAlgParamsId, see

configuration parameter RamTstGetNumberOfTestedCellsApi within the

*Parameters (in):* NewAlgParamsId Identifies the parameter set to be used.

*Description:* Service used to set the test algorithm and its parameter set.

test parameter set (i.e. one of the RamTstAlgParams in the container

RamTstConfigParams) to be used by the RAM Test module.

<span id="page-44-1"></span>**[SWS\_RamTst\_00084]** ⌈ If DET is enabled and the parameter

RamTstAlgParams unchanged. ⌋ (SRS\_SPAL\_12448)

*Parameters (out):* None

⌋ (SRS\_RamTst\_13809)

container RamTstCommon.

**[SWS\_RamTst\_00105]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None *Return value:* None

⌋ (SRS\_RamTst\_13804)

⌋ (SRS\_RamTst\_13804)

"NewAlgParamsId". ⌋ ()

[ECUC\\_RamTst\\_00179.](#page-73-0)

*Parameters (inout):*

algorithm.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-44-0"></span>**8.3.14 RamTst\_SelectAlgParams**

*Service name:* RamTst\_SelectAlgParams

None

)

*Syntax:* void RamTst\_SelectAlgParams(

read the current number of tested cells per cycle. ⌋ ()

46 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-45-2"></span>**[SWS\_RamTst\_00097]** ⌈ If DET is enabled and the execution status of the RAM

**[SWS\_RamTst\_00094]** ⌈ The function RamTst\_SelectAlgParams shall initialize the test result status (according to [SWS\\_RamTst\\_00207](#page-33-1) and [SWS\\_RamTst\\_00202\)](#page-33-0).

specified in former version of this document), since the block structure might change

RamTst\_GetTestResultPerBlock before calling RamTst\_SelectAlgParams.

RamTst\_NumberOfTestedCellsType NewNumberOfTestedCells

interpreted. If the test environment wants to save the previous results, it can easily

RAMTST\_E\_STATUS\_FAILURE to the DET, then immediately return from the

Hint: It makes no sense to keep the previous test results at this point (as it was

due to the selected parameter set, so the previous result could no longer be

The RamTst\_SelectAlgParams API can be enabled or disabled by the configuration parameter RamTstSelectAlgParamsApi within the container

*Parameters (in):* NewNumberOfTestedCells See type definition

**[SWS\_RamTst\_00036]** ⌈ The function RamTst\_ChangeNumberOfTestedCells

Test module is not RAMTST\_EXECUTION\_STOPPED, the function

RamTst\_SelectAlgParams shall report the error value

retrieve them via RamTst\_GetTestResult or

<span id="page-45-0"></span>**8.3.15 RamTst\_ChangeNumberOfTestedCells**

*Service name:* RamTst\_ChangeNumberOfTestedCells

*Syntax:* void RamTst\_ChangeNumberOfTestedCells(

*Description:* Service changes the current number of tested cells.

<span id="page-45-3"></span>**[SWS\_RamTst\_00040]** ⌈ If DET is enabled and the parameter NewNumberOfTestedCells is out of range ⌋ (SRS\_BSW\_00323,

the status RAMTST\_EXECUTION\_STOPPED, the function

shall change the current number of tested cells (for background tests).

(min= MinNumberOfTestedCells / max = MaxNumberOfTestedCells),

the function RamTst\_ChangeNumberOfTestedCells shall report the error value RAMTST\_E\_OUT\_OF\_RANGE to the DET. The function shall leave the number of

<span id="page-45-1"></span>**[SWS\_RamTst\_00095]** ⌈ If the execution status of the RAM Test module is not in

function. ⌋ (SRS\_BSW\_00323)

⌋ ()

RamTstCommon.

**[SWS\_RamTst\_00107]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None *Return value:* None

⌋ (SRS\_RamTst\_13800)

SRS\_SPAL\_12448)

tested cells unchanged.

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

⌋ (SRS\_RamTst\_13800, SRS\_RamTst\_13809)

47 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

RamTst\_ChangeNumberOfTestedCells shall not change the current number of

The RamTst\_ ChangeNumberOfTestedCells API can be enabled or disabled by the configuration parameter RamTstChangeNumOfTestedCellsApi within the

tested cells and (if DET is enabled) shall report the error value RAMTST\_E\_STATUS\_FAILURE to the DET. ⌋ (SRS\_BSW\_00323,

*Description:* Service for executing the full RAM Test in the foreground.

RAMTST\_EXECUTION\_STOPPED, the function RamTst\_RunFullTest shall test all

<span id="page-46-1"></span>**[SWS\_RamTst\_00210]** ⌈ If DET is enabled and the execution status of the RAM

RamTst\_RunFullTest shall report the error value RAMTST\_E\_STATUS\_FAILURE

RAMTST\_EXECUTION\_STOPPED, the function RamTst\_RunFullTest shall set the execution status to RAMTST\_EXECUTION\_RUNNING during the test and set it back to

**[SWS\_RamTst\_00212]** ⌈ The function RamTst\_RunFullTest shall update the test

<span id="page-46-2"></span>**[SWS\_RamTst\_00213]** ⌈ The function RamTst\_RunFullTest shall update the overall test result status according to [SWS\\_RamTst\\_00202.](#page-33-0) If at least one block test result is RAMTST\_RESULT\_NOT\_OK, then the function shall report the production

The RamTst\_RunFullTest API can be enabled or disabled by the configuration parameter RamTstRunFullTestApi within the container RamTstCommon.

**[SWS\_RamTst\_00196]** ⌈ If the RAM Test execution status is

RAM blocks defined in the selected RamTstAlgParams. ⌋ ()

Test module is not RAMTST\_EXECUTION\_STOPPED, the function

to the DET, and then immediately return. ⌋ (SRS\_BSW\_00323)

**[SWS\_RamTst\_00211]** ⌈ If the RAM Test execution status is

result status of single blocks according to [SWS\\_RamTst\\_00207.](#page-33-1) ⌋ ()

error RAMTST\_E\_RAM\_FAILURE to the DEM. ⌋ (SRS\_BSW\_00339)

RAMTST\_EXECUTION\_STOPPED before returning. ⌋ ()

SRS\_SPAL\_12448)

container RamTstCommon.

<span id="page-46-0"></span>**8.3.16 RamTst\_RunFullTest [SWS\_RamTst\_00195]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x10

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Service name:* RamTst\_RunFullTest

)

None

*Syntax:* void RamTst\_RunFullTest( void

48 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

RAMTST\_EXECUTION\_STOPPED or RAMTST\_EXECUTION\_SUSPENDED, the function

<span id="page-47-1"></span>**[SWS\_RamTst\_00214]** ⌈ If DET is enabled and the RAM test execution status is neither RAMTST\_EXECUTION\_STOPPED nor RAMTST\_EXECUTION\_SUSPENDED, the

Destruction or restoration of the memory content are handled according to the

For pre-conditions on the function RamTst\_RunFullTest, see requirement

For reasons of effiency and optimum fault coverage, the implementation of

RamTst\_RunFullTest shall assume, that it has exclusive access to all memory blocks contained in its RamTstAlgParams during the call. This allows to apply the test algorithm on a wider range of memory than in background test, which increases

Thus it is the responsibility of the test environment, to either provide appropriate

resource locking, or to call the function in an ECU mode, where the memory blocks of the selected RamTstAlgParams are not in use. The test environment must also ensure, that RamTst\_MainFunction is not scheduled during the foreground test.

A test algorithm usually requires various write and read cycles over a given range of memory. Some algorithms also require multiple walks through this range. It is up to the implementation, whether such a tested range corresponds to one block (which means, that the full test is split into several ranges) or even includes several or all blocks. This depends on performance issues and the assumed fault model. In any

RamTst\_NumberOfBlocksType BlockId

*Parameters (in):* BlockId Identifies the single RAM block to be tested in the selected set of

RamTstAlgParams.

*Description:* Service for testing one RAM block in the foreground.

**[SWS\_RamTst\_00198]** ⌈ If the RAM Test execution status is

RamTst\_RunPartialTest shall test the specified RAM block. ⌋ ()

function RamTst\_RunPartialTest shall report the error value

requirements [SWS\\_RamTst\\_00200](#page-32-6) and [SWS\\_RamTst\\_00201.](#page-33-2)

the fault coverage especially for coupling faults.

case, the test behavior must be clearly documented.

*Syntax:* void RamTst\_RunPartialTest(

<span id="page-47-0"></span>**8.3.17 RamTst\_RunPartialTest**

*Service name:* RamTst\_RunPartialTest

)

None

**[SWS\_RamTst\_00197]** ⌈

*Service ID[hex]:* 0x11

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

[SWS\\_RamTst\\_00002.](#page-18-4)

Implementation Hints:

49 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

RAMTST\_E\_STATUS\_FAILURE to the DET, and then immediately return.

RAMTST\_EXECUTION\_STOPPED or RAMTST\_EXECUTION\_SUSPENDED, the function

RAMTST\_EXECUTION\_RUNNING during the test, and after the test shall set it back to

<span id="page-48-1"></span>**[SWS\_RamTst\_00216]** ⌈ The function RamTst\_RunPartialTest shall update the test result status of the tested block according to [SWS\\_RamTst\\_00207.](#page-33-1) If this block test result is RAMTST\_RESULT\_NOT\_OK, then the function shall report the production

**[SWS\_RamTst\_00217]** ⌈ A successful partial foreground test shall set the block specific result to RAMTST\_RESULT\_OK. It shall not modify the overall test result. A failing partial foreground test shall set both, the block specific as well as the overall

<span id="page-48-0"></span>**[SWS\_RamTst\_00223]** ⌈ If DET is enabled and the BlockId is out of range, the

'Out of range' in [**SWS\_RamTst\_00223**] means that the BlockId does not match to

Updating the test results will overwrite the result from a previous test of this block and

The RamTst\_RunPartialTest API can be enabled or disabled by the configuration parameter RamTstRunPartialTestApi within the container RamTstCommon.

**[SWS\_RamTst\_00215]** ⌈ If the RAM Test execution status is

RamTst\_RunPartialTest shall set the execution status to

the previous state (the state when the function was called). ⌋ ()

error RAMTST\_E\_RAM\_FAILURE to the DEM. ⌋ (SRS\_BSW\_00339)

function RamTst\_RunPartialTest shall report the error value

(RamTstAlgParams/ RamtstBlockParams/ RamTstBlockId).

requirements [SWS\\_RamTst\\_00200](#page-32-6) and [SWS\\_RamTst\\_00201.](#page-33-2)

RAMTST\_E\_OUT\_OF\_RANGE to the DET and then immediately return. ⌋ ()

one of the configured values for the currently selected Block Identifier

the overall test result in case of failure, including the result from a suspended

Destruction or restoration of the memory content is handled according to the

For pre-conditions on the function RamTst\_RunPartialTest, see requirement

The implementation hints given for RamTst\_RunFullTest also apply here, as far

test result to RAMTST\_RESULT\_NOT\_OK. ⌋ ()

⌋ (SRS\_BSW\_00323)

Notes:

background test.

[SWS\\_RamTst\\_00002.](#page-18-4)

Implementation Hints:

as applicable to one single block.

50 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

defined number of RAM cells within one call. The defined number is specified by the

completed testing all RAM blocks configured in the selected RamTstAlgParams, the

<span id="page-49-0"></span>**8.4 Callback Notifications**

<span id="page-49-1"></span>**8.5 Scheduled Functions**

<span id="page-49-2"></span>**8.5.1 RamTst\_MainFunction**

*Service name:* RamTst\_MainFunction

)

*Syntax:* void RamTst\_MainFunction( void

**[SWS\_RamTst\_00110]** ⌈

*Service ID[hex]:* 0x01

⌋ (SRS\_BSW\_00373)

⌋ (SRS\_RamTst\_13809)

⌋ (SRS\_BSW\_00450)

⌋ (SRS\_RamTst\_13810)

SRS\_RamTst\_13810)

beginning. ⌋ ()

from lower layer modules.

.

Since the RAM Test is a driver module, it does not implement any callback functions

For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral*

*Description:* Scheduled function for executing the RAM Test in the background.

RAMTST\_EXECUTION\_RUNNING, the function RamTst\_MainFunction shall continue to test the RAM blocks defined in the selected RamTstAlgParams.

RAMTST\_EXECUTION\_RUNNING and if no blocks have yet been tested (first call of the function), then the function RamTst\_MainFunction shall start testing with the

**[SWS\_RamTst\_00010]** ⌈ The function RamTst\_MainFunction shall update the

<span id="page-49-3"></span>**[SWS\_RamTst\_00011]** ⌈ The function RamTst\_MainFunction shall update the overall test result status according to [SWS\\_RamTst\\_00202.](#page-33-0) If at least one block test result is RAMTST\_RESULT\_NOT\_OK, then the function shall report the production

**[SWS\_RamTst\_00008]** ⌈ If the RAM Test execution status is

**[SWS\_RamTst\_00009]** ⌈ If the RAM Test execution status is

first configured RAM block in the selected RamTstAlgParams. ⌋ ()

**[SWS\_RamTst\_00175]** ⌈ If the RAM Test execution status is not

RAMTST\_EXECUTION\_RUNNING when this API is called, the function RamTst\_MainFunction shall return immediately without any actions.

test result status of single blocks according to [SWS\\_RamTst\\_00207.](#page-33-1)

error RAMTST\_E\_RAM\_FAILURE to the DEM. ⌋ (SRS\_BSW\_00339,

**[SWS\_RamTst\_00047]** ⌈ After the function RamTst\_MainFunction has

next call of the function RamTst\_MainFunction shall restart the test from the

**[SWS\_RamTst\_00059]** ⌈ The function RamTst\_MainFunction shall test the

51 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

This chapter defines all interfaces, which are required to fulfill an optional functionality

function RamTst\_ChangeNumberOfTestedCells or by initialization.

resumed after a partial foreground test of the current block.

requirements [SWS\\_RamTst\\_00200](#page-32-6) and [SWS\\_RamTst\\_00201.](#page-33-2)

Updating the test results will overwrite the result from a previous test of the current block and the overall test result, including the case that the background test was

Destruction or restoration of the memory content are handled according to the

For pre-conditions on the function RamTst\_MainFunction, see requirement

be performed within one or more atomic sequences. Only within one atomic

background test) is restricted to those cells which are included in one atomic

BSW Scheduler, or be directly implemented via interrupt locking (see [\[3\],](#page-17-6)

In this chapter, all interfaces required from other modules are listed.

ignore the return value.

In general, the actual test algorithm within one call of RamTst\_MainFunction must

sequence, the memory written by the algorithm is allowed to be corrupted during the test. This means, that the algorithm can be applied only to those cells accessed

within one atomic sequence, so that the detection of coupling faults between cells (by

An atomic sequence can either be declared as exclusive area via the BSW module description (see [\[3\],](#page-17-6) SRS\_BSW\_00426), leaving the actual locking method to the

SRS\_BSW\_00429). The latter is allowed, because the RAM test module belongs to

This chapter defines all interfaces which are required to fulfill the core functionality of

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status information

to the Dem. BSW modules calling Dem\_SetEventStatus can safely

⌋ (SRS\_RamTst\_13809)

[SWS\\_RamTst\\_00002.](#page-18-4)

Implementation Hints:

sequence.

the MCAL layer.

the module.

<span id="page-50-0"></span>**8.6 Expected Interfaces**

<span id="page-50-1"></span>**8.6.1 Mandatory Interfaces**

*API function Description*

**[SWS\_RamTst\_00111]** ⌈

⌋ (SRS\_BSW\_00339)

of the module.

<span id="page-50-2"></span>**8.6.2 Optional Interfaces**

**[SWS\_RamTst\_00112]** ⌈

Notes:

52 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Description:* The function RamTst\_TestCompleted shall be called every time when all RAM

RamTst\_TestCompletedNotification every time when it has tested all RAM blocks of the selected parameter set in a background test. ⌋ (SRS\_SPAL\_00157,

The callback notification RamTst\_TestCompleted requires configuration of the

**[SWS\_RamTst\_00045]** ⌈ The RAM Test module shall call the callback

parameter RamTstTestCompletedNotification within the container

blocks of the current test configuration have been tested in the background.

*API function Description*

<span id="page-51-0"></span>**8.6.3 Configurable Interfaces**

**Terms and definitions:**

**[SWS\_RamTst\_00113]** ⌈

*Reentrancy:* Don't care *Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_RamTst\_13820)

SRS\_RamTst\_13820)

<span id="page-51-2"></span>RamTstConfigParams.

**[SWS\_RamTst\_00114]** ⌈

**8.6.3.2 RamTst\_ErrorNotification**

*Sync/Async:* --

*Parameters (inout):*

case not reentrant).

⌋ ()

Det\_ReportError Service to report development errors.

The target function is usually a callback function.

Reentrant: interface is expected to be reentrant

<span id="page-51-1"></span>SRS\_SPAL\_12056, SRS\_RamTst\_13820)

**8.6.3.1 RamTst\_TestCompletedNotification**

*Service name:* RamTst\_TestCompletedNotification

void

)

None

*Syntax:* void RamTst\_TestCompletedNotification(

In this chapter, all interfaces are listed where the target function could be configured.

**Don't care:** reentrancy of interface not relevant for this module (in general, it is in this

**[SWS\_RamTst\_00043]** ⌈ The callback notifications shall have no parameters and no return value. ⌋ (SRS\_SPAL\_00157, SRS\_SPAL\_12056, SRS\_RamTst\_13820)

**[SWS\_RamTst\_00044]** ⌈ If a callback notification is configured as null pointer, the

RAM Test module shall not execute the callback. ⌋ (SRS\_SPAL\_00157,

53 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Service name:* RamTst\_ErrorNotification

None

⌋ (SRS\_SPAL\_00157, SRS\_RamTst\_13820)

)

*Sync/Async:* --

*Parameters (inout):*

*Reentrancy:* Don't care *Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_RamTst\_13820)

RamTstConfigParams.

*Syntax:* void RamTst\_ErrorNotification( void

*Description:* The function RamTst\_Error shall be called every time when a RAM failure has been detected by the selected test algorithm in the background.

RamTst\_ErrorNotification every time when the test algorithm of the selected

The callback notification RamTst\_Error\_Notification requires configuration of

**[SWS\_RamTst\_00046]** ⌈ The RAM test module shall call the callback

the parameter RamTstTestErrorNotification within the container

parameter set has detected a RAM failure in a background test.

54 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-53-0"></span>**9 Sequence Diagrams**

testing.

actions are taken.

<span id="page-53-1"></span>**9.1 RamTst\_MainFunction (Examples)**

The first example sequence shows the initialization of the RAM Test module, a foreground Run Full Test request, error notification, and the cyclic call background

A cyclic background task called by a scheduler consists of several small atomic sequences in succession. At the end of each atomic sequence, the command

variables are checked to see if any command has been received, and corresponding

The stop request is handled following the currently running atomic sequence of the main routine, or at the next cyclic call of the main routine if it is not currently running.

The second example shows the Suspend and Resume commands, a foreground Run

The allow request is handled at the next cyclic call of the main routine.

Partial Test request, a Test Completed notification, and the DeInit command.

> BSW Task (OS task or cyclic call)

55 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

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

<span id="page-54-0"></span>Figure 5: Initialization and foreground Run Full Test of the RAM Test module

[testing] RamTst\_ErrorNotification()

> BSW Task (OS task or cyclic call)

56 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-55-0"></span>Figure 6: Deinitialization and foreground Run Partial Test of the RAM Test module

RamTst\_Deinit() RamTst\_MainFunction()

RamTst\_TestCompletedNotification() [testing finishes]

[testing] RamTst\_DeInit()

STATE: test uninitialized

«module» RamTst

RamTst\_Suspend() [testing]

atomic, save status, parameters and results] RamTst\_MainFunction()

RamTst\_Suspend() [stop immediately after current

RamTst\_RunPartialTest(RamTst\_NumberOfBlocksType) RamTst\_RunPartialTest()

> RamTst\_Resume() RamTst\_Resume()

RamTst\_TestCompletedNotification()

STATE: test running

[testing]

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction() [no testing]RamTst\_MainFunction()

RamTst\_MainFunction() [no

RamTst\_MainFunction()

RamTst\_MainFunction() [testing restarted where it was suspended]

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction() [testing restarted at beginning] RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction()

STATE: test suspended

STATE: test running

STATE: test suspended

testing]

STATE: test running

RamTst User

> «module» RamTst

«module» RamTst

57 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-56-0"></span>**9.2 RamTst\_ChangeNumberOfTestedCells**

<span id="page-56-2"></span>Figure 7: Change Number of Tested Cells

<span id="page-56-3"></span>Figure 8: Set and Select Algorithm Parameters

<span id="page-56-1"></span>**9.3 RamTst\_SelectAlgParams**

RamTst User

RamTst\_Stop() RamTst\_Stop()

RamTst\_ChangeNumberOfTestedCells(RamTst\_NumberOfTestedCellsType) RamTst\_ChangeNumberOfTestedCells()

> RamTst\_Allow() RamTst\_Allow()

RamTst\_Stop() RamTst\_Stop()

RamTst\_SelectAlgParams(RamTst\_AlgParamsIdType)

RamTst\_SelectAlgParams()

RamTst\_Allow() RamTst\_Allow()

RamTst User

> «module» RamTst

«module» RamTst

58 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

RamTst\_GetAlgParams(return) :RamTst\_AlgParamsIdType

RamTst\_GetAlgParams()

RamTst\_GetExecutionStatus(return) :RamTst\_ExecutionStatusType

RamTst\_GetExecutionStatus()

<span id="page-57-0"></span>**9.4 RamTst\_GetAlgParams**

<span id="page-57-2"></span>Figure 9: Get Algorithm Parameters

<span id="page-57-3"></span>Figure 10: Get test execution status

RamTst User

<span id="page-57-1"></span>**9.5 RamTst\_GetExecutionStatus**

RamTst User

> «module» RamTst

> > «module» RamTst

59 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-58-0"></span>**9.6 RamTst\_GetTestResult**

RamTst\_GetTestResult(return)

RamTst\_GetTestResult()

RamTst\_GetTestResultPerBlock(return, RamTst\_NumberOfBlocksType) :

RamTst\_GetTestResultPerBlock()

RamTst\_TestResultType

:RamTst\_ResultType

RamTst User

<span id="page-58-2"></span>Figure 11: Get Test Result

RamTst User

<span id="page-58-3"></span>Figure 12: Get Test Result per Block

<span id="page-58-1"></span>**9.7 RamTst\_GetTestResultPerBlock**

> «module» RamTst

> > «module» RamTst

60 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-59-0"></span>**9.8 RamTst\_GetTestAlgorithm**

RamTst\_GetTestAlgorithm(return)

RamTst\_GetNumberOfTestedCells(return) :RamTst\_NumberOfTestedCellsType

RamTst\_GetNumberOfTestedCells()

RamTst\_GetTestAlgorithm()

:RamTst\_AlgorithmType

RamTst User

<span id="page-59-2"></span>Figure 13: Get Test Algorithm

RamTst User

<span id="page-59-3"></span>Figure 14: Get Number of Tested Cells

<span id="page-59-1"></span>**9.9 RamTst\_GetNumberOfTestedCells**

61 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-60-0"></span>**10 Configuration Specification**

<span id="page-60-1"></span>**10.1 How to read this chapter**

in Chapter [8](#page-35-0) [API Specification.](#page-35-0)

comprehension.

*SWS\_BSWGeneral.*

SRS\_RamTst\_13809)

<span id="page-60-3"></span>**10.2.1 Variants**

RAM Test.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) that shall be used for the parameter specification. It is intended to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

parameters. The detailed descriptions of the configuration parameters are described

<span id="page-60-5"></span>**[SWS\_RamTst\_00026]** ⌈ Within the configuration data for the RAM Test module, there shall be a set of configuration containers named RamTstAlgParams. Each one defines a possible test parameter set to be selected at runtime, which includes an algorithm. The algorithms included in RamTstAlgParams are restricted to those

**[SWS\_RamTst\_00027]** ⌈ Within the configuration data for the RAM Test module,

[SWS\\_RamTst\\_00026\)](#page-60-5) shall also have memory block configuration containers. The memory block configuration container is defined in RamTstBlockParams. The number of memory block configuration containers is defined by the integrator according to the RAM test strategy. ⌋ (SRS\_BSW\_00344, SRS\_SPAL\_12057,

<span id="page-60-4"></span>**[SWS\_RamTst\_00093]** ⌈ Init functions shall have a pointer to a configuration

SRS\_BSW\_00414 only one interface for initialization shall be implemented and it shall not depend on the modules configuration which interface the calling software

structure as single parameter. This means that, in accordance with

The following sections summarize the containers of RAM Test configuration

that were pre-compile selected to be available to the user via the container

RamTstAlgorithms.⌋ (SRS\_BSW\_00344, SRS\_SPAL\_12057, SRS\_SPAL\_12263, SRS\_RamTst\_13802, SRS\_RamTst\_13803,

each parameter set of type RamTstAlgParams (as required in

SRS\_SPAL\_12263, SRS\_RamTst\_13803)

module shall use. ⌋ (SRS\_BSW\_00414)

containers. In order to support the specification, Chapter 10.1 describes

Chapter 10.3 specifies published information of the module RAM Test.

Chapter 10.4 contains additional information for the module RAM Test.

<span id="page-60-2"></span>**10.2 Containers and Configuration Parameters**

This container holds a list of all available functions in the RamTst module. Each function is turned ON or OFF before compiling so that only the desired functions and test

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can

be extended by vendor-specific error references.

algorithms are in the compiled code.

62 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

error occurs. The EventId is taken from the referenced

<span id="page-61-0"></span>**10.2.2 RamTst**

*Included Containers* 

RamTst :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

s

*SWS Item* **ECUC\_RamTst\_00150 :** 

*Module Description* Configuration of the RamTst module.

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

0..1

RamTstAlgorithms : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

RamTstPublishedInformation : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

RamTstDemEventParameterRefs : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

<span id="page-61-2"></span>Figure 15: RAM Test Configuration Overview

*Container Name* RamTstDemEventParameterRefs

<span id="page-61-1"></span>**10.2.3 RamTstDemEventParameterRefs** *SWS Item* **ECUC\_RamTst\_00188 :** 

*Description* 

+container

RamTstPublishedInformation 1 Container holding all RamTst specific published

RamTstCommon : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer +subContainer

information parameter.

RamTstConfigParams : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

RamTstAlgParams : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

+subContainer

+subContainer

+reference

RamTstBlockParams : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

> RAMTST\_E\_RAM\_FAILURE : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized

DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1 *(from Dem)*

+destination

*Module Name RamTst*

RamTstCommon 1

RamTstDemEventParameterRef

*Post-Build Variant Support* false

errors are provided in this container and can be extended by vendor-

This container holds a list of all available functions in the RamTst module. Each function is turned ON or OFF before compiling so that only the desired functions and test algorithms are in the compiled code.

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the DemEventParameter which shall be issued when the

*Pre-compile time* X All Variants

error "RAM failure" has occurred.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_RamTst\_00070 :** 

*SWS Item* **ECUC\_RamTst\_00120 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00118 :** 

*Type* EcucBooleanParamDef

*Name* RamTstChangeNumOfTestedCellsApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* RamTstCommon

*Name* RamTstAllowApi *Parent Container* RamTstCommon

*Scope / Dependency* scope: local

*Parent Container* RamTstCommon

*Multiplicity Configuration* 

*No Included Containers* 

*Description* 

<span id="page-62-0"></span>**10.2.4 RamTstCommon**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_RamTst\_00189 :**  *Name* RAMTST\_E\_RAM\_FAILURE *Parent Container* RamTstDemEventParameterRefs

63 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

"RamTst\_ChangeNumberOfTestedCells".

*Description* Preprocessor switch to disable / enable the function "RamTst\_Allow".

64 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

"RamTst\_GetNumberOfTestedCells".

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* RamTstCommon

*Parent Container* RamTstCommon

*Parent Container* RamTstCommon

*SWS Item* **ECUC\_RamTst\_00121 :**  *Name* RamTstDevErrorDetect *Parent Container* RamTstCommon

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00183 :**  *Name* RamTstGetAlgParamsApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00122 :**  *Name* RamTstGetExecutionStatusApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00123 :** 

*Type* EcucBooleanParamDef

*Name* RamTstGetNumberOfTestedCellsApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function "RamTst\_GetAlgParams".

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function

"RamTst\_GetExecutionStatus"

65 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Description* Preprocessor switch to disable / enable the function "RamTst\_Resume".

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* RamTstCommon

*Parent Container* RamTstCommon

*Parent Container* RamTstCommon

*SWS Item* **ECUC\_RamTst\_00124 :**  *Name* RamTstGetTestAlgorithmApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00125 :**  *Name* RamTstGetTestResultApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00126 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00155 :**  *Name* RamTstResumeApi *Parent Container* RamTstCommon

*Type* EcucBooleanParamDef

*Name* RamTstGetTestResultPerBlockApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function "RamTst\_GetTestAlgorithm"

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function "RamTst\_GetTestResult"

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

"RamTst\_GetTestResultPerBlock"

66 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function "RamTst\_RunFullTest"

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function "RamTst\_RunPartialTest"

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function "RamTst\_SelectAlgParams".

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function "RamTst\_Stop"

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* RamTstStopApi *Parent Container* RamTstCommon

*Parent Container* RamTstCommon

*Parent Container* RamTstCommon

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_RamTst\_00184 :**  *Name* RamTstRunFullTestApi *Parent Container* RamTstCommon

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00185 :**  *Name* RamTstRunPartialTestApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00182 :**  *Name* RamTstSelectAlgParamsApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00127 :** 

*Type* EcucBooleanParamDef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

67 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Preprocessor switch to disable / enable the function "RamTst\_GetVersionInfo"

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

RamTstAlgorithms 1

*SWS Item* **ECUC\_RamTst\_00156 :**  *Name* RamTstSuspendApi *Parent Container* RamTstCommon

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00128 :**  *Name* RamTstVersionInfoApi *Parent Container* RamTstCommon

*Type* EcucBooleanParamDef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

are in the compiled code.

set at pre-compile or link time.

RamTstConfigParams 1 This container specifies configuration parameters which are

This container holds all of the available test algorithms for the specific microcontroller. Each test algorithm is selected ON or OFF before compiling so that only the desired test algorithms

*Description* Preprocessor switch to disable / enable the function "RamTst\_Suspend".

> RamTstDevErrorDetect : EcucBooleanParamDef

RamTstVersionInfoApi : EcucBooleanParamDef

RamTstStopApi :EcucBooleanParamDef

RamTstAllowApi :EcucBooleanParamDef

RamTstGetExecutionStatusApi : EcucBooleanParamDef

RamTstGetTestResultApi : EcucBooleanParamDef

RamTstGetTestResultPerBlockApi : EcucBooleanParamDef

RamTstSelectAlgParamsApi : EcucBooleanParamDef

RamTstGetNumberOfTestedCellsApi : EcucBooleanParamDef

RamTstSuspendApi :EcucBooleanParamDef

RamTstChangeNumOfTestedCellsApi : EcucBooleanParamDef

RamTstResumeApi :EcucBooleanParamDef

RamTstRunFullTestApi : EcucBooleanParamDef

RamTstRunPartialTestApi : EcucBooleanParamDef

RamTstGetTestAlgorithmApi : EcucBooleanParamDef

RamTstGetAlgParamsApi : EcucBooleanParamDef

defaultValue = false

defaultValue = false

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

+parameter

+parameter

+parameter

+parameter

This container holds all of the available test algorithms for the specific microcontroller. Each test algorithm is selected ON or OFF before

compiling so that only the desired test algorithms are in the compiled code.

68 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

RamTst :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-67-1"></span>Figure 16: RamTstCommon **10.2.5 RamTstAlgorithms**

*Configuration Parameters* 

*Description* 

<span id="page-67-0"></span>*SWS Item* **ECUC\_RamTst\_00065 :**  *Container Name* RamTstAlgorithms

RamTstCommon : EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 1

+container

69 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Description* Preprocessor switch to select the Transparent Galpat Test ON or OFF

*SWS Item* **ECUC\_RamTst\_00129 :**  *Name* RamTstAbrahamTestSelected

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00130 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00132 :**  *Name* RamTstGalpatTestSelected

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00133 :**  *Name* RamTstMarchTestSelected

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00134 :** 

*Parent Container* RamTstAlgorithms

*Name* RamTstTranspGalpatTestSelected

*Parent Container* RamTstAlgorithms

*Parent Container* RamTstAlgorithms

*Parent Container* RamTstAlgorithms

*Name* RamTstCheckerboardTestSelected

*Description* Preprocessor switch to select the Abraham Test ON or OFF

*Link time* -- *Post-build time* --

*Description* Preprocessor switch to select the Checkerboard Test ON or OFF

*Link time* -- *Post-build time* --

*Description* Preprocessor switch to select the Galpat Test ON or OFF

*Link time* -- *Post-build time* --

*Description* Preprocessor switch to select the March Test ON or OFF

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* RamTstAlgorithms

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

> RamTstCheckerboardTestSelected : EcucBooleanParamDef

+parameter

+parameter

+parameter

RamTstMarchTestSelected : EcucBooleanParamDef

RamTstWalkPathTestSelected : EcucBooleanParamDef

70 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Description* This container specifies configuration parameters which are set at pre-

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

RamTst :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

+container

<span id="page-69-1"></span>Figure 17: RamTstAlgorithms

<span id="page-69-0"></span>**10.2.6 RamTstConfigParams**

*Configuration Parameters* 

*SWS Item* **ECUC\_RamTst\_00066 :**  *Container Name* RamTstConfigParams

*SWS Item* **ECUC\_RamTst\_00181 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_RamTst\_00135 :**  *Name* RamTstWalkPathTestSelected

*Type* EcucBooleanParamDef

*Parent Container* RamTstAlgorithms

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

RamTstCommon : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> RamTstGalpatTestSelected : EcucBooleanParamDef

+parameter

+subContainer

+parameter

+parameter

RamTstTranspGalpatTestSelected : EcucBooleanParamDef

> RamTstAbrahamTestSelected : EcucBooleanParamDef

compile or link time.

*Link time* -- *Post-build time* --

*Description* Preprocessor switch to select the Walking Path Test ON or OFF

*Link time* -- *Post-build time* --

> RamTstAlgorithms : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

71 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Description* This function will be called from a background test after finishing the RAM

*Name* RamTstDefaultAlgParamsId *Parent Container* RamTstConfigParams

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_RamTst\_00154 :** 

*Parent Container* RamTstConfigParams

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_RamTst\_00180 :** 

*Parent Container* RamTstConfigParams

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_RamTst\_00138 :** 

*Parent Container* RamTstConfigParams

*Type* EcucFunctionNameDef

*Name* RamTstTestCompletedNotification

*Name* RamTstNumberOfAlgParamSets

*Name* RamTstMinNumberOfTestedCells

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* - *maxLength* --

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* This is the identifier for the default "RamTstAlgParams" valid after the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

defined by implementer.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

multiplicity of 1 to 255.

test without an error.

*Description* Number of configured parameter sets for the available test algorithms.

*Description* Minimum number of tested cells for one cycle of a background test, as

"RamTst\_Init(..)" function. It is the initial value for a RAM variable which

could be changed by the function "RamTst\_SelectAlgParams".

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

calculationFormula = count of the container RamTst\_AlgParams

*Link time* X VARIANT-LINK-TIME

dependency: "RamTstNumberOfAlgParamSets" is derived by the count of "RamTstAlgParams" which is part of the same subContainer and has a

72 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

RamTstAlgParams 1..255

*SWS Item* **ECUC\_RamTst\_00139 :**  *Name* RamTstTestErrorNotification *Parent Container* RamTstConfigParams

*Type* EcucFunctionNameDef

the RAM test.

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

configuration.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

This container holds parameters for configuring an algorithm. For each algorithm selected in the RamTst\_Algorithms container there can be one or more RamTstAlgParams containers. The multiplicity of the included container RamTstBlockParams depends on the number of separate blocks of RAM which are defined for the particular test

*Description* This function will be called from a background test if an error occurs during

> RamTstNumberOfAlgParamSets : EcucIntegerParamDef

RamTstTestCompletedNotification : EcucFunctionNameDef

RamTstTestErrorNotification : EcucFunctionNameDef

RamTstMinNumberOfTestedCells : EcucIntegerParamDef

min = 1 max = 255

RamTstDefaultAlgParamsId : EcucIntegerParamDef

This container holds parameters for configuring an algorithm. For each algorithm selected in the RamTst\_Algorithms container there can be one or more RamTstAlgParams containers. The multiplicity of the included container RamTstBlockParams depends on the number of separate blocks

of RAM which are defined for the particular test configuration.

Constraint: Only the algorithms selected by RamTstCommon/ RamTstAlgorithms

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

+parameter

+parameter

+parameter

+parameter

min = 1 max = 255

+parameter

min = 1

max = 4294967295

73 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Post-build time* --

*Description* This is the algorithm for which this RamTstAlgParams set is defined. Note that the same algorithm can be used in more than one RamTstAlgParams.

> RAMTST\_CHECKERBOARD\_TEST -- RAMTST\_GALPAT\_TEST -- RAMTST\_MARCH\_TEST -- RAMTST\_TRANSP\_GALPAT\_TEST -- RAMTST\_WALK\_PATH\_TEST --

RamTst :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

RamTstCommon : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

RamTstConfigParams : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

RamTstAlgParams : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

+subContainer

*SWS Item* **ECUC\_RamTst\_00090 :**  *Container Name* RamTstAlgParams

<span id="page-72-1"></span>Figure 18: RamTstConfigParams

*SWS Item* **ECUC\_RamTst\_00178 :** 

can be used.

*Range* RAMTST\_ABRAHAM\_TEST --

*Type* EcucEnumerationParamDef

*Name* RamTstAlgorithm *Parent Container* RamTstAlgParams

<span id="page-72-0"></span>**10.2.7 RamTstAlgParams**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Description* 

+container

74 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Scope / Dependency*  <span id="page-73-0"></span>scope: local

*SWS Item* **ECUC\_RamTst\_00179 :**  *Name* RamTstAlgParamsId *Parent Container* RamTstAlgParams

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_RamTst\_00152 :** 

*Parent Container* RamTstAlgParams

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_RamTst\_00153 :** 

*Parent Container* RamTstAlgParams

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_RamTst\_00141 :**  *Name* RamTstNumberOfBlocks *Parent Container* RamTstAlgParams

*Type* EcucIntegerParamDef

*Name* RamTstMaxNumberOfTestedCells

*Name* RamTstExtNumberOfTestedCells

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* This is the identifier by which this RamTstAlgParams set can be selected.

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This is the absolute maximum value for the number of cells that NUMBER\_OF\_TESTED\_CELLS and

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

one cycle of a background test.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Number of RAM blocks configured using the container "RamTst\_BlockParams"

RamTstAlgParams.

*Description* This is the maximum value for the number of cells that can be tested in

MAX\_NUMBER\_OF\_TESTED\_CELLS can be.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

calculationFormula = Count of RamTstBlockParams contained in this

75 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_RamTst\_00142 :**  *Name* RamTstNumberOfTestedCells

*Parent Container* RamTstAlgParams

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

This container holds the description for one block of RAM. For each RAM block to be tested by a given algorithm, there is one container which describes the block. Multiple instances of this container are included in each container RamTst\_AlgParams.

subcontainer and have a multiplicity of 0..65535.

*Description* This is the initial value for a RAM variable, which can be changed by the function "RamTst\_ChangeNumberOfTestedCells"

dependency: "RamTstNumberOfBlocks" is derived by the count of the number of "RamTstBlockParams" containers which are part of the same

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: local

RamTstBlockParams 1..65535

> RamTstNumberOfTestedCells : EcucIntegerParamDef

RamTstMaxNumberOfTestedCells : EcucIntegerParamDef

> RamTstNumberOfBlocks : EcucIntegerParamDef

min = 1 max = 4294967295

min = 1 max = 4294967295 RamTstExtNumberOfTestedCells : EcucIntegerParamDef

min = 1 max = 65535

min = 1 max = 4294967295

RamTstConfigParams : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

This container holds the description for one block of RAM. For each RAM block to be tested by a given algorithm, there is one container which describes the block. Multiple instances of this container are included in

+parameter

RamTstAlgParams : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

+subContainer

+subContainer

RamTstAlgorithm : EcucEnumerationParamDef

+parameter

76 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-75-2"></span>each container RamTst\_AlgParams.

RamTst :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> RamTstAlgParamsId : EcucIntegerParamDef

+container

RamTstBlockParams : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

RAMTST\_MARCH\_TEST : EcucEnumerationLiteralDef

RAMTST\_TRANSP\_GALPAT\_TEST : EcucEnumerationLiteralDef

RAMTST\_WALK\_PATH\_TEST : EcucEnumerationLiteralDef

<span id="page-75-1"></span>Figure 19: RamTstAlgParams

<span id="page-75-0"></span>**10.2.8 RamTstBlockParams**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* 

RAMTST\_GALPAT\_TEST : EcucEnumerationLiteralDef +literal

+literal

+literal

+parameter

+subContainer

+literal

+literal

+literal

*SWS Item* **ECUC\_RamTst\_00091 :**  *Container Name* RamTstBlockParams

*SWS Item* **ECUC\_RamTst\_00143 :** 

*Type* EcucIntegerParamDef

*Name* RamTstBlockId *Parent Container* RamTstBlockParams *Description* ID of the RAM block

*Range* 1 .. 65535

RAMTST\_ABRAHAM\_TEST : EcucEnumerationLiteralDef

RAMTST\_CHECKERBOARD\_TEST : EcucEnumerationLiteralDef

min = 1 max = 255

RamTstCommon : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

77 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Range* RAMTEST\_DESTRUCTIVE RAM test does not restore memory

RAMTEST\_NON\_DESTRUCTIVE RAM test restores memory

content.

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Policy regarding destruction or non-destruction of memory content.

Constraint: It must be larger than the RamTstStartAddress.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

Constraint: It must be smaller than the RamTstEndAddress.

*Link time* X VARIANT-LINK-TIME

*Description* Pattern to be filled into each memory cell after destructive test of this block.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* RamTstTestPolicy *Parent Container* RamTstBlockParams

*Multiplicity* 1

*SWS Item* **ECUC\_RamTst\_00177 :** 

*Type* EcucEnumerationParamDef

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_RamTst\_00144 :**  *Name* RamTstEndAddress *Parent Container* RamTstBlockParams

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_RamTst\_00176 :** 

*Name* RamTstFillPattern *Parent Container* RamTstBlockParams

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_RamTst\_00145 :**  *Name* RamTstStartAddress *Parent Container* RamTstBlockParams

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Start Address of the RAM block.

*Description* End Address of the RAM block.

> RamTstStartAddress : EcucIntegerParamDef

> max = 4294967295 RamTstEndAddress : EcucIntegerParamDef

> > max = 4294967295

RamTstFillPattern : EcucIntegerParamDef max = 4294967295

RamTstBlockId : EcucIntegerParamDef

min = 0

+parameter

+parameter

+parameter

+parameter

min = 1

min = 1 max = 65535

content.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Post-build time* --

*Post-Build Variant Value* false

*No Included Containers* 

RamTst :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

RAMTEST\_DESTRUCTIVE : EcucEnumerationLiteralDef

RamTstConfigParams : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

RamTstCommon : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

+subContainer

RamTstTestPolicy : EcucEnumerationParamDef +parameter

+subContainer

+literal

+literal

RAMTEST\_NON\_DESTRUCTIVE :EcucEnumerationLiteralDef

<span id="page-77-2"></span>Figure 20: RamTstBlockParams

<span id="page-77-0"></span>**10.3Published Parameters**

<span id="page-77-1"></span>**10.3.1 RamTstPublishedInformation**

*SWS Item* **ECUC\_RamTst\_00186 :**  *Container Name* RamTstPublishedInformation

scope: local

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

78 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Description* Container holding all RamTst specific published information parameter.

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

RamTstBlockParams : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+subContainer

RamTstAlgParams : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

RamTstPublishedInformation : EcucParamConfContainerDef

RamTstCellSize :EcucIntegerParamDef

Interrupt lock time Internal used RAM

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

min = 1 max = 64

> Average Runtime

79 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Range* 1 .. 64 *Default value* -- *Post-Build Variant Value* false

RamTst :EcucModuleDef

upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-78-1"></span>Figure 21: RamTstPublishedInformation

Microcontroller Frequency RamCellSize

⌋ (SRS\_BSW\_00402)

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_RamTst\_00187 :** 

*Type* EcucIntegerParamDef

*Parent Container* RamTstPublishedInformation

implementation.

*Value Configuration Class Published Information* X All Variants

*Description* Size of RAM cells (in bits) which can be tested individually by the given

+container

<span id="page-78-0"></span>**10.4Implementation Specific Information and Parameters**

specifying whether the parameters are measured or calculated.

[bit]:

runtime information in the documentation of the module for each algorithm

**[SWS\_RamTst\_00081]** ⌈ The implementer shall provide measured or calculated

implementation. The information is to be presented as shown in the following table,

No of cells/cycle

<span id="page-78-2"></span>**[SWS\_RamTst\_00205]** ⌈ If an implementation of the RAM Test module supports vendor specific test algorithms or other additional configuration parameters, the implementer shall provide a formal vendor-specific definition of these parameters

-- -- -- -- -- -- --

including their documentation (as part of the BSW Module Description). ⌋ ()

*Name* RamTstCellSize

80 of 80 Document ID 076: AUTOSAR\_SWS\_RAMTest - AUTOSAR confidential -

<span id="page-79-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12092, SRS\_SPAL\_12265)

**[SWS\_RamTst\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00336, SRS\_BSW\_00375, SRS\_BSW\_00383, SRS\_BSW\_00386, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00172, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00321, SRS\_BSW\_00328, SRS\_BSW\_00333, SRS\_BSW\_00341, SRS\_BSW\_00347, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00374, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00413, SRS\_BSW\_00438, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00449, SRS\_SPAL\_12063, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12075, SRS\_SPAL\_12125, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12078,