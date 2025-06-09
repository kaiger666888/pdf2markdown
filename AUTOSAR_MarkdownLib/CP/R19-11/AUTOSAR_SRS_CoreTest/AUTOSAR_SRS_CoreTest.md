1 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

**Document Change History**

Document Title Requirements on Core Test

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

"RS\_Features"

foreground test

Initial release

section

Renamed

template

Changed Document Status from

Added Requirements Tracing

"RS\_BSWAndRTEFeatures" into

Formal update of the document

Clarification of one requirement

Added a new requirement for

Clarification of some requirements

Add traceability to features

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 258

2017-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

3 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

5 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

This document defines general rules and requirements for Core Test specification in

Care has been taken to insure consistency between the Core test, RAM test and

AUTOSAR. It shall be used as a basis for each requirements document.

<span id="page-4-0"></span>**1 Scope of Document**

Flash test SRS documents.

6 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Conventions to be Used**

specified in [TPS\_STDT\_00078].

of the specification.

provides.)

prohibition of the specification.

Internet Engineering Task Force IETF).

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL: This word means that the definition is an absolute requirement

SHALL NOT: This phrase means that the definition is an absolute

MUST: This word means that the definition is an absolute requirement

MUST NOT: This phrase means that the definition is an absolute

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

prohibition of the specification due to legal constraints.

carefully weighed before choosing a different course.

before implementing any behavior described with this label.

7 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

CPU Central Processing Unit MPU Memory Protection Unit

MCU Microcontroller Unit BIST Built in Self Test IRQ Interrupt Request

PCB Printed Circuit Board

*Term: Description:*

st level memory

nd level memory

Core A CPU plus closely located functional resources

Partial test A partial test is defined as the test of one or more 'hardware

Resource A core internal unit which executes a unique functionality (e.g.

Caller/calling entity The caller/calling entity is located on a higher AUTOSAR or ISO

Reference value used for comparison (e.g.

As this is a document from professionals for professionals, all other terms are

External device A physical external entity; e.g. a second microcontroller

atomic sequence of a test execution.

Background test Background test is called periodically by a SW-scheduler.

layer. It is the user of the API call.

interrupted at any time

in background mode).

IRQ-controller)

Foreground test Foreground test is called via users call.

Checksum/Signature)

Good Case The execution finished without reporting an error

Sequence of software code execution which must not be

resources'. (A partial test is interruptible because it is executed

A numerical representation of the result of a test execution or

*Acronym: Description:*

L1 1

L2 2

Atomic sequence/

atomic part

Checksum/ signature

Golden (Ref.)

expected to be known.

Value

8 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

The Core is defined as the central processing unit (CPU), all dedicated memory and bus interfaces (TCM, L1, L2 cache, system bus, etc.) and all dedicated supporting functionality (e.g. interrupt controller, debug, etc.). Throughout this document the expression 'Core' is used for referencing to this definition. A very generic block

This module describes the requirements for an API specifying test cases in accordance with the automotive norm. It covers periodic as well as start-up tests. This is meant to be integrated in the overall safety concept and will not give the

 In background mode, the test is called periodically by a scheduler, and is interruptible on completion of the current atomic sequence which is a part of the core test. One complete test may consist of many atomic sequences which test functionality of the core entities. This complete test is split up over many atomic test parts to take care of real time operating system requirements in

In foreground mode, the tests can be used to test the whole core functionality

1. Run dedicated instruction sequences to stimulate gates and flops and

2. Provides compared checksum/signature - or - Compare computed checksum with reference value ("Golden reference value") and decides whether the test is passed or failed – or – stores computed checksum and provide it on

The test computes both steps and returns pass/fail status, or just computes the checksum and provide a notification of completion to the calling entity. This is to allow a higher degree of flexibility in the implementation of test and supervision concepts.

The caller can also be a software component running on a different CPU or an

This module covers Requirements on AUTOSAR features **[\[RS\\_Features\]](#page-24-3)** as developed from WP Architecture "Functional Safety". Chapter "References" gives a

compute a checksum/signature as the result representation.

It shall be allowed to cancel the background mode and start a foreground mode. It shall not be possible to have both modes being executed at the same time. If a background task is running and a foreground task is requested, the background task should be cancelled (e.g. at the end of an atomic sequence) before calling the

<span id="page-7-0"></span>**4 Functional Overview**

required diagnostic coverage on its own.

case of scheduling of tasks.

The complete test consists of 2 steps:

demand to an external caller.

list of identified features by "MCAL".

<span id="page-7-1"></span>**4.1.1 Definition of Core**

foreground task.

external device.

The test may be run in background or foreground mode.

or selected blocks, e.g. prior to running a critical task.

Tighty Coupled Memory Interface(s)

CORE

9 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

**Note:** The Core test implementation shall be focused to test the core itself with no interference to the application implementation itself. Anyhow some performance and

diagram is shown below. Cores which implement more than one generic CPU should

CPU

controller Debug interface

Interrupt

MPU Instruction Cache Data Cache

System Bus Interface(s)

generation and interrupts plus exception handling.

have to be addressed by MCAL complex drivers.

Dem\_SetEventStatus() ).

scan test which will not be in the scope of this document

and cannot be detected by dedicated test-software support.

The requirements are derived from the automotive standards. Busses have to be tested including arbitration, MMU/MPU, caches, tightly coupled memories, general purpose and dedicated registers, numerical execution units, including address

The corresponding tests are listed in the automotive standard. APIs are foreseen for techniques defined as test by the automotive standard, with exception of boundary

Not covered are permanent monitoring techniques nor redundant hardware techniques (e.g. lock-step CPU). If present and requiring software support, they may

**Note:** The Core test initiates diagnostic events only. It shall be used to detect static hardware errors at runtime. Transient faults and intermittent faults are not covered

**Note:** A Core test reports errors in all dedicated memory and bus interfaces (TCM, L1, L2 cache, system bus, etc.) and all dedicated supporting functionality (e.g. interrupt controller, debug, etc.) to the diagnostic event manager (DEM). For the CPU (e.g. ALU, Prefetch queue) inside a core – only a successful execution of a test or an atomic part of the test ("Good case") can be reported. The errors cases for the CPU inside the core cannot be reliably reported to DEM. Events at DEM have to be defined accordingly. Results/errors are reported though the DEM API (BSW,

have more than one core test entity.

10 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

Microcontroller/ECU

As a summary, the core test is a local MCAL driver and as such it has no horizontal view to the system architecture design as well as to other microcontrollers or upper

Peripheral & I/O Interfaces etc.

timing effort shall be considered due to core test computation needs. Anyhow, this needs to be handled by upper entities/layers as seen relative to the Core test driver executing on lower layers or any caller of MCAL core test driver and therefore is out

It shall be possible to execute a Core test on every equal instance of a core inside a silicon device. The Core test itself and the API do not have to be aware of the system architecture itself due to its fact of being a driver located on lower AUTOSAR layers.

Additionally a Core test have not to be aware of the number of cores which co-exist in the overall system architecture and is only focused on one single core entity (i.e. if there are multi-cores, then the user-application has to schedule multiple entities of

Therefore there has to be a clear distinction between the expressions 'Multimicrocontroller' and 'multi-core'. Multi-Microcontroller system designs are out of scope of a core test and its driver API due to the nature of being a driver and a driver

CPU

controller Debug interface

System Bus Interface (s)

Data Cache

Tighty Coupled Memory Interface(s)

CORE

MPU Instruction Cache

Interrupt

of scope of a driver implementation.

<span id="page-9-0"></span>**4.1.2 Multicore Support**

the same test for each core).

Interrupt

MPU Instruction Cache

layer services.

CPU

controller Debug interface

System Bus Interface (s)

Data Cache

Tighty Coupled Memory Interface(s)

CORE

API.

11 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

There is no resource managing entity available in AUTOSAR upper layers (e.g. ISO 7-layer model - session management). It is necessary to temporarily free a local core resource (e.g. IRQ controller) from application usage to avoid unwanted behavior and interference between test and application during runtime. There is no managing entity available within AUTOSAR architecture to actively handle this requirement prior starting to execute a core test (Feb/2008, R3.0). An MCAL driver cannot handle resource management due to its state of being a driver located in lower AUTOSAR layers. The ECU state manager might be extended to handle this as an additional

Today AUTOSAR does not support runtime testing; therefore no test managing entity is available in AUTOSAR upper layers. Due to the intentionally missing ability of an MCAL driver to directly access test results being executed on other cores (e.g. Multimicrocontroller systems), a test managing entity is needed in upper AUTOSAR layers architecture to handle test result processing (local, external) and related reactions of

Due to [4.1.3.1](#page-10-1) and [4.1.3.2,](#page-10-2) a Core test implementation might be limited to be executed during power-up/start-up time where core resources are not shared among different active application tasks or entities (e.g. IRQ-controller, DMA) -OR- might be

limited to test resources with are not shared during runtime (e.g. CPU itself).

<span id="page-10-0"></span>**4.1.3 Architectural Prerequisites**

<span id="page-10-1"></span>**4.1.3.1 Resource Allocation** 

state or mode.

<span id="page-10-2"></span>**4.1.3.2 Test Concept**

the overall system architecture.

**4.1.3.3 Limitations**

SRS\_CoreTst\_14115, SRS\_CoreTst\_14116

SRS\_CoreTst\_14111, SRS\_CoreTst\_14130

SRS\_CoreTst\_14112, SRS\_CoreTst\_14113,

SRS\_CoreTst\_14101, SRS\_CoreTst\_14102

SRS\_CoreTst\_14123, SRS\_CoreTst\_14126, SRS\_CoreTst\_14133, SRS\_CoreTst\_14134

SRS\_CoreTst\_14131

SRS\_CoreTst\_14119

SRS\_CoreTst\_14134

SRS\_CoreTst\_14123

SRS\_CoreTst\_14133

SRS\_CoreTst\_14114

SRS\_CoreTst\_14114

SRS\_CoreTst\_14117

SRS\_CoreTst\_14130

SRS\_CoreTst\_14117

12 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

RS\_BRF\_02224 AUTOSAR shall support run- SRS\_CoreTst\_14104, SRS\_CoreTst\_14105,

<span id="page-11-0"></span>**5 Requirements Tracing**

RS\_BRF\_00129 AUTOSAR shall support

protection

RS\_BRF\_01048 AUTOSAR module design

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

modules

RS\_BRF\_01096 AUTOSAR shall support

ECUs

RS\_BRF\_01136 AUTOSAR shall support

start-up

BSW

RS\_BRF\_01296 AUTOSAR RTE shall

RS\_BRF\_01320 AUTOSAR RTE shall

modules

RS\_BRF\_01400 AUTOSAR RTE shall offer

RS\_BRF\_01472 AUTOSAR shall support modes

RS\_BRF\_02024 AUTOSAR shall provide

RS\_BRF\_02160 AUTOSAR diagnostic shall

the ECU

RS\_BRF\_02168 AUTOSAR diagnostics shall provide a central

conditions

use

RS\_BRF\_01232 AUTOSAR OS shall support

RS\_BRF\_01064 AUTOSAR BSW shall

environment

**Requirement Description Satisfied by**

data corruption detection and

shall support modules to cooperate in a multitasking

shall provide standardized

provide callback functions in order to access upper layer

start-up and shutdown of

variants of configured BSW data resolved after system

isolation and protection of application software and

support and handle single and multiple instantiation of Software Components

schedule SWC and BSW

configurable test hooks

mechanisms to protect the system from unauthorized

allow external testers to control active functionality of

classification and handling of

abnormal operative

time hardware tests SRS\_CoreTst\_14106, SRS\_CoreTst\_14107,

SRS\_CoreTst\_14134

SRS\_CoreTst\_14108, SRS\_CoreTst\_14109, SRS\_CoreTst\_14110, SRS\_CoreTst\_14131,

13 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

14 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

*Rationale:* The automotive standard requires testing of all critical Core components.

**6.1.2.1 [SRS\_CoreTst\_14104] Core Register Test Shall Be Available** 

*Description:* Shall support test according the automotive standard.

*Use Case:* Part of Core test strategy to detect failures of the Core.

<span id="page-13-0"></span>**6 Requirements Specification**

configurable.

configuration.

configuration.

**6.1.1.1 [SRS\_CoreTst\_14101] The Core Test Shall Be Configurable** 

*Use Case:* Reuse same test software with different versions of core and select

**6.1.1.2 [SRS\_CoreTst\_14102] Link Time Configuration Shall Be** 

software variants and use cases. *Use Case:* Reuse same test software with different versions of core and select

*Description:* The Core functionality to be tested and the atomic tests to be run shall be configured at link time by object libraries *Rationale:* The core test shall be available as object library. No runtime (post build)

*Description:* The Core functionality to be tested and the atomic tests to be run shall be

*Rationale:* The new Cores are highly configurable at synthesis. Caches, MPU, Tightly

Coupled Memories/Internal Memories and other functionality is

the configuration of the Core on which they will be finally executed

implementation specific and optional/configurable. The tests need to reflect

configuration is required as core functionality is fixed and not dependent on

<span id="page-13-1"></span>**6.1 Functional Requirements**

<span id="page-13-2"></span>**6.1.1 Configuration**

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

**Supported** 

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-13-3"></span>**6.1.2 Normal Operation**

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02224)

⌋(RS\_BRF\_01136)

⌋(RS\_BRF\_01136)

⌈

⌈

15 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

*Rationale:* The automotive standard requires testing of all critical Core components

**6.1.2.2 [SRS\_CoreTst\_14105] Core Interrupt and Exception Detection** 

*Rationale:* The automotive standard requires testing of all critical Core components

*Description:* Shall support test according to the automotive standard.

**6.1.2.3 [SRS\_CoreTst\_14106] Core ALU Test Shall Be Available** 

*Description:* Shall support test of 'coding and execution including flag registers' as suggested by the automotive standard. *Rationale:* The automotive standard requires testing of all critical Core components.

**6.1.2.4 [SRS\_CoreTst\_14107] Core Address Generator Test Shall Be** 

*Description:* Shall support test of 'address generation' as suggested by the automotive

*Rationale:* The automotive standard requires testing of all critical Core components

**6.1.2.5 [SRS\_CoreTst\_14108] Core Memory Interfaces Test Shall Be** 

*Description:* Shall support Bus test as suggested by the automotive standard

**Tests Shall Be Available** 

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**Available** 

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**Available** 

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02224)

standard

⌋( RS\_BRF\_02224)

⌋( RS\_BRF\_02224)

⌈

⌈

⌈

16 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

**6.1.2.9 [SRS\_CoreTst\_14112] There Shall Be a Single API for the Core** 

**6.1.2.6 [SRS\_CoreTst\_14109] Memory Management/Protection Unit** 

*Description:* Shall support MMU/MPU test as suggested by the automotive standard. *Rationale:* the automotive standard requires testing of all critical Core components.

**6.1.2.7 [SRS\_CoreTst\_14110] Cache Controller Test Shall Be Available** 

*Rationale:* The automotive standard requires testing of all critical Core components.

**6.1.2.8 [SRS\_CoreTst\_14111] The Core Test Shall Be Divided into Atomic** 

*Description:* The Core test module shall be divided into a sequence of atomic tests. The

*Rationale:* In order not to corrupt the state a Core test, it cannot be interrupted and

Cache controller, although not explicitly covered by the automotive standard

execution time as well as the code length of an atomic test shall be as short as practically feasible. The implementer shall provide the runtime in number

resumed and will have to run to completion of at least a single atomic sequence. To avoid increasing the interrupt latency beyond acceptable levels, the different building blocks of a Core shall be tested separately in

*Description:* Shall support Bus test as suggested by the automotive standard.

is a standard component of the Core.

**(MMU/MPU) Test Shall Be Available** 

⌋( RS\_BRF\_02224)

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**Sequences** 

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**Test Service** 

⌋( RS\_BRF\_01048)

of cycles.

individual atomic tests.

⌋( RS\_BRF\_02224)

⌋( RS\_BRF\_02224)

⌈

⌈

⌈

17 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

**6.1.2.12 [SRS\_CoreTst\_14115] Test Metrics Shall Be Available to Caller** 

*Description:* There shall be a single API calling the atomic Core tests in sequence. The

*Rationale:* Ease of implementation: single entry point for multiple tests (expected to be

**6.1.2.10 [SRS\_CoreTst\_14113] The API Shall Have a Parameter to Select** 

*Description:* There shall be a parameter to select which component of the core to test.

interrupt controller individually

*Use Case:* OS can test components individually prior to re-initialisation or mode change

**6.1.2.11 [SRS\_CoreTst\_14114] A Main Function for the Core Test Shall Be** 

*Description:* There shall be a main-processing function for the Core Test (which has a

*Rationale:* The Core test may be called by the BSW scheduler in background mode.

CPU a as whole

be selected as a minimum.

The following components shall be testable separately e.g.:

External and annex modules to the CPU like e.g. cache, MPU,

or all available Core component tests in a one go sequence during start up

different meaning compared to the main() function call in a C-language representation). Though the main function the test sequence can be

executed without any handling overhead of the Core test execution internals

Any kind of combination of tests can be selected, but a least one test have to

to most common use)

**Which Component Shall Be Tested** 

phase/time.

by the application.

*Use Case:* Cyclic background core test.

*Dependencies:* SRS\_CoreTst\_14112

implementer shall state the sequence and dependencies if required.

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

**Available** 

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01400,RS\_BRF\_01320)

⌋(RS\_BRF\_01056)

⌋( RS\_BRF\_01056)

⌈

⌈

18 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

**6.1.2.15 [SRS\_CoreTst\_14117] Faults Shall Be Treated as Production** 

*Description:* The checksum result of each partial test shall be stored in an internal

*Rationale:* The caller will compare with 'a golden value' and decide whether the test is

a separate on chip CPU or an external device. *Use Case:* Having the detailed results for each part of the core will allow a higher

**6.1.2.13 [SRS\_CoreTst\_14116] A Service shall be provided which returns** 

*Description:* The test first computes a checksum/signature as test result representation.

*Rationale:* This service is needed because the check of a pass or fail criteria shall be

**6.1.2.14 [SRS\_CoreTst\_14131] A Service shall be provided which returns** 

*Description:* The test first computes an algorithm to test the core module and then

*Rationale:* Provide a different reporting method for smaller ECU systems.

done from a different entity.

**a Pass/Fail Status Representation as a test result** 

the calling entity.

passed or failed is left over to an external/higher entity.

buffer is foreseen.

functionality, etc.

**a checksum/signature as test result** 

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**Errors** 

*Type:* Valid

⌋(RS\_BRF\_02224,RS\_BRF\_01056)

⌋( RS\_BRF\_00129)

⌋(RS\_BRF\_00129)

⌈

⌈

⌈

variable. This variable hold the last result for the call to read out, no history

passed or failed, The caller could be a SW component running on the tested,

flexibility in the implementation of recovery mechanisms. E.g. if the MPU is detected to be faulted, the OS could run in an unprotected mode, if the cache is faulty, the system could run with reduced performance and

The comparison with the golden reference value to decide whether it is

compares the test result with the golden reference value to decide whether it is passed or failed. The representation value for 'pass' or 'fail' is returned to

19 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

*Description:* The Core test module shall report detected faults inside the core to the DEM

**6.1.2.16 [SRS\_CoreTst\_14118] The results of the Core test module shall** 

*Description:* The results of the Core test module shall be provided to the user. User shall

compile time. This function shall be optional.

**6.1.2.17 [SRS\_CoreTst\_14119] A Notification of Completion Shall Be** 

*Description:* The system or caller shall be notified the test has run to completion.

**6.1.2.18 [SRS\_CoreTst\_14126] It Shall Be Possible to Cancel a Running** 

*Description:* It shall be possible to stop the test after completion of current atomic

*Rationale:* Requirement for stopping the service from running due to change running

*Use Case:* It shall be allowed to cancel the background mode and start a foreground

mode. If you change the ECU mode it should be possible to stop the running

mode. It shall not be possible to have both modes being executed at the same time. If a background task is running and a foreground task is requested, the background task should be cancelled (e.g. at the end of an

*Rationale:* See description of core test usage in section 5.1

sequence.

coretest by software.

which cannot be reliably reported. *Rationale:* React and reconfigure system according to resource availability.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**Provided** 

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01064)

**Test** 

*Type:* valid

⌈

⌋()

⌈

⌈

⌋(RS\_BRF\_02024,RS\_BRF\_02168)

**be provided to the user** 

*Rationale:* Consistency with RAM test

except faults detected inside the CPU itself (e.g. ALU, MAC, Registers etc.)

have the possibility to get the status of the Core test at any time. This shall be implemented as a get-status-interface and shall be configurable during

atomic sequence) before calling the foreground task.

**6.1.2.19 [SRS\_CoreTst\_14130] Destructive Test Shall Restore Original** 

*Description:* A core test shall restore the state of the tested entity as it was before the test

*Rationale:* In case of destructive tests, values will be modified during core test and this will cause interference with the application.

execution was started.

*Use Case:* E.g. test of core register set or interrupt controller configuration

**6.1.2.20 [SRS\_CoreTst\_14133] Each Core Test interval shall have an** 

identifier shall be configurable.

flow from upper software layers.

*Description:* Each Core Test interval shall have an identifier which shall be incremented

*Rationale:* Assign test result or test signature to a test interval on order to monitor test

**6.1.2.21 [SRS\_CoreTst\_14134] A Foreground Core Test Shall be Available** 

Test core entity before critical operations or core-mode changes

*Description:* A service shall be available to test a core entity in foreground mode.

*Rationale:* Test core entity during start-up phase.

⌋(RS\_BRF\_02224, RS\_BRF\_01472,RS\_BRF\_01096)

by each start of a new test interval in background mode. This value of the Core Test interval shall be provided to upper layers. The end value of the

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

**identifier**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**(open)**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01472,RS\_BRF\_01296)

⌋(RS\_BRF\_01048,RS\_BRF\_02160)

**State of tested Entity** 

⌋(RS\_BRF\_01472)

⌈

⌈

⌈

20 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

21 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

**6.1.2.22 [SRS\_CoreTst\_14128] Core Test shall Not Interfere With the** 

*Description:* A core test shall be independently implemented from the application running

*Rationale:* The core test shall be transparent to the application. A core test has to be

*Use Case:* Testing of the core functionality during run time operation in foreground or

**6.1.2.23 [SRS\_CoreTst\_14129] Multimicrocontroller Support (rejected)**

*Description:* Both ECUs supervise each other either themselves or by a third external

*Rationale:* Applications which require enhanced safety and/or high data throughput.

**6.1.2.24 [SRS\_CoreTst\_14127] The Test Shall Have the Ability to Request** 

*Description:* The checksum result of an atomic test executed on an external entity shall

*Rationale:* The core will compare a received checksum with its own final core test result

watchdog until dual core MCU architectures are covered.

*Use Case:* WPII-1.3 "Multi-Microcontroller Support" document proposes a flexible

*Supporting Material:* WPII-1.3, "Multi-Microcontroller Support" document, V1.0, sept/26/2007

on the core. The Core test implementation shall be focused to test the Core itself with no modification to the application task. Timing influences to the application shall be considered due to core test computation effort and

provided by the core designer due to very specific test algorithms and

If there is more than one Core implemented on an ECU, the calling application or the calling OS shall be able to assign core test to a certain core within the ECU. Core test explicitly does no core assignment.

be requested. This received checksum shall be compared to the internally processed checksum. There is no history buffer foreseen for received

and therefore will be able to decide whether its own test is passed or failed. The external checksum providing entity could be a SW component running on a separate CPU, a monitoring MCU or just an external storage device.

architecture approach where all scales of external monitoring from a simple

**Application (rejected)**

scheduling.

complex core structures.

background mode. *Dependencies:* SRS\_CoreTst\_14121, SRS\_CoreTst\_14123

decision-making unit.

**a Checksum From An External Entity (rejected)**

*Use Case:* Testing of ECUs during run time operation.

checksums.

*Type:* new

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌈

⌋()

⌈

⌋()

⌈

⌋()

22 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

conflicting with the rest of the application.

**6.1.3.1 [SRS\_CoreTst\_14103] An init Function for the Core Test Shall Be** 

*Description:* Shall support test according to the automotive standard.

- Select a dedicated test coverage level

*Rationale:* For high coverage levels a hardware support is likely to be needed to

the dedicated diagnostic hardware (if available)

**6.1.4.1 [SRS\_CoreTst\_14120] A DeInit Function for the Core Test Shall** 

*Rationale:* For the automotive standard additional hardware support is likely to be

**6.2.1 [SRS\_CoreTst\_14123] Shared Resources to Be Tested Shall Be Made** 

*Description:* A mechanism for requesting and releasing shared resources in multi master

by the test itself, but rather a task of the caller. *Rationale:* In Cores some resources such as tightly coupled memory interfaces are

*Description:* -Stop dedicated diagnostic hardware (if available)

- Activate dedicated diagnostic hardware (if available)

- Activate Core internal test and diagnostic modes (if available)

- Disable Core internal test and diagnostic modes (if available)

needed. An API is needed to reset the dedicated diagnostic hardware.

systems shall be available. The caller has to handle the state of the shared resource. Saving/restoring the state prior to the call to API in NOT handled

shared with external masters, e.g. DMA. These shared resources need to be made exclusively available for testing purposes. The test can then freely manipulate them, e.g. change to test mode if supported, etc. without

achieve related test coverage requirements. An API is needed to initialise

<span id="page-21-0"></span>**6.1.3 Initialisation**

⌈

*Use Case:*

⌋()

⌈

⌋()

⌈

**Available (rejected)**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-21-1"></span>**6.1.4 Shutdown Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**Be Available (rejected)**

<span id="page-21-2"></span>**6.2 Non-Functional Requirements**

<span id="page-21-3"></span>**Exclusively Available to Test** 

23 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

[SRS\_CoreTst\_14124] The implementation of the Core test shall have to comply with

*Description:* The implementation of the Core test will have to comply with the IEC61508

development process and the programming techniques.

Software Requirements to achieve certification. This affects both the

⌋(RS\_BRF\_01472,RS\_BRF\_01232)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

the IEC61508 (rejected)

*Use Case:* -- *Dependencies:* --

*Type:* valid

*Rationale:* Mandated by IEC61508

*Supporting Material:* BRF 00001 - 00100 ( ID )

⌈

⌋()

⌈

⌋()

⌈

⌋()

⌈

[SRS\_CoreTst\_14121] Timing Requirements (rejected)

*Description:* Test duration of a Core test software

[SRS\_CoreTst\_14125] Diagnostic Coverage (rejected)

have to be detected.

90% and 99%. *Rationale:* Mandated by the automotive standard

*Rationale:* Run time execution of a Core test is identified a vital requirement and

[SRS\_CoreTst\_14122] An Interface to the DET shall be Available (rejected)

parameters during development.

be monitored during development.

*Description:* The Core test shall provide an interface to the DET for monitoring critical

*Rationale:* Critical parameter such as timing budget overrun, or test in progress, should

*Description:* Diagnostic coverage of 60%, 90% and 99% shall be proven; the diagnostic

therefore will be a debug event during development phase.

Maximum execution time shall not be exceeded to avoid conflicts with OS and/or application software as well as Core performance requirements.

coverage refers to the Core. In addition, transient and intermittent errors will

It is questionable whether coverage levels higher than 60% can be achieved in SW only, without support of dedicated additional Core test hardware; a software test would not catch the faults as required by the fault model for

24 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

**Note:** Questionable whether sufficient test coverage levels can be achieved in SW only, without support of dedicated additional Core test hardware; a software test would not catch the all faults as required by common fault models (e.g. transient

⌋()

faults).

25 of 25 Document ID 258: AUTOSAR\_SRS\_CoreTest - AUTOSAR confidential -

<span id="page-24-0"></span>**7 References**

<span id="page-24-1"></span>**7.1 Deliverables of AUTOSAR**

**[AUTOSAR\_GLOSSARY]** Glossary,

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TR\_Glossary.pdf

**[DOC\_LAYERED\_ARCH]** Layered Software Architecture,

**[SRS\_BSW\_GENERAL]** General Requirements on Basic Software Modules,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[SRS\_BSW\_SPAL]** General Requirements on SPAL,

**[SWS\_BSW\_ECU]** Specification of ECU state manager,

<span id="page-24-3"></span>**[RS\_Features]** Requirements on AUTOSAR Features,

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

<span id="page-24-2"></span>**[TPS\_STDT\_0078]** Standardization Template AUTOSAR\_TPS\_StandardizationTemplate.pdf **7.2 Related standards and norms**

AUTOSAR\_RS\_Features.pdf

ISO DIS 26262

**[SWS\_BSW\_DEM]** Specification of Diagnostic Event Manager,