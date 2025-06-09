**Document Title** Requirements on Core Test

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

published

• Changed Document Status from Final to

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

2016-11-30 4.3.0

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

AUTOSAR Release Management

**Document Identification No** 258

4

• Editorial changes

• Editorial changes

test

Administration • Initial Release

2 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

into "RS\_Features"

• Add traceability to features

• Clarification of one requirement

• Clarification of some requirements

• Renamed "RS\_BSWAndRTEFeatures"

• Formal update of the document template

• Added a new requirement for foreground

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1 Definition of Core](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.2 Multicore Support](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.3 Architectural Prerequisites](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [4.1.3.1 Resource Allocation](#page-10-1) . . . . . . . . . . . . . . . . . . . 11 [4.1.3.2 Test Concept](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.3.3 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.2 Functional Requirements](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 Configuration](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.2 Normal Operation](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.3 Initialisation](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2.4 Shutdown Operation](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.3 Non-Functional Requirements \(Qualities\)](#page-22-1) . . . . . . . . . . . . . . . . . . 23

[5 Requirements Tracing](#page-25-0) 26

[6 References](#page-26-0) 27

4 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

test SRS documents.

This document defines general rules and requirements for Core Test specification in

Care has been taken to insure consistency between the Core test, RAM test and Flash

5 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

AUTOSAR. It shall be used as a basis for each requirements document.

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

([\[1\]](#page-26-1)).

Traceability ([\[1\]](#page-26-1)).

force of these words.

the specification.

different course.

this label.

provides.)

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

6 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

not included in the AUTOSAR Glossary [\[2\]](#page-26-2).

*Abbreviation / Acronym: Description:*

L1 1

L2 2

Checksum/ signature

to be known.

CPU Central Processing Unit MPU Memory Protection Unit

MCU Microcontroller Unit BIST Built in Self Test IRQ Interrupt Request

PCB Printed Circuit Board

*Term: Description:*

The glossary below includes acronyms and abbreviations relevant to CoreTest that are

Atomic sequence/ atomic part Sequence of software code execution which must not be interrupted at any time Partial test A partial test is defined as the test of one or more 'hardware resources'. (A

Resource A core internal unit which executes a unique functionality (e.g. IRQ-controller)

Caller/calling entity The caller/calling entity is located on a higher AUTOSAR or ISO layer. It is the

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

**Table 3.2: Terms used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

7 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

partial test is interruptible because it is executed in background mode).

A numerical representation of the result of a test execution or atomic sequence of

st level memory

nd level memory

Core A CPU plus closely located functional resources

External device A physical external entity; e.g. a second microcontroller

a test execution.

Background test Background test is called periodically by a SW-scheduler.

Golden (Ref.) Value Reference value used for comparison (e.g. Checksum/Signature)

Foreground test Foreground test is called via users call.

Good Case The execution finished without reporting an error

user of the API call.

<span id="page-7-0"></span>**4 Requirements Specification**

The test may be run in background or foreground mode.

lected blocks, e.g. prior to running a critical task.

checksum/signature as the result representation.

<span id="page-7-1"></span>**4.1 Functional Overview**

The complete test consists of 2 steps:

an external caller.

identified features by "MCAL".

device.

coverage on its own.

This chapter describes all requirements driving the work to define the CoreTest.

This module describes the requirements for an API specifying test cases in accordance with the automotive norm. It covers periodic as well as start-up tests. This is meant to be integrated in the overall safety concept and will not give the required diagnostic

**In background mode** the test is called periodically by a scheduler, and is interruptible

**In foreground mode** the tests can be used to test the whole core functionality or se-

It shall be allowed to cancel the background mode and start a foreground mode. It shall not be possible to have both modes being executed at the same time. If a background task is running and a foreground task is requested, the background task should be cancelled (e.g. at the end of an atomic sequence) before calling the foreground task.

1. Run dedicated instruction sequences to stimulate gates and flops and compute a

2. Provides compared checksum/signature - or - Compare computed checksum with reference value ("Golden reference value") and decides whether the test is passed or failed - or - stores computed checksum and provide it on demand to

The test computes both steps and returns pass/fail status, or just computes the checksum and provide a notification of completion to the calling entity. This is to allow a higher degree of flexibility in the implementation of test and supervision concepts.

The caller can also be a software component running on a different CPU or an external

This module covers Requirements on AUTOSAR features [\[3,](#page-26-3) **RS Features**] as developed from WP Architecture "Functional Safety". Chapter "References" gives a list of

8 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

on completion of the current atomic sequence which is a part of the core test. One complete test may consist of many atomic sequences which test functionality of the core entities. This complete test is split up over many atomic test parts to take care of real time operating system requirements in case of scheduling of tasks.

<span id="page-8-0"></span>**4.1.1 Definition of Core**

than one core test entity.

interrupts plus exception handling.

The Core is defined as the central processing unit (CPU), all dedicated memory and bus interfaces (TCM, L1, L2 cache, system bus, etc.) and all dedicated supporting functionality (e.g. interrupt controller, debug, etc.). Throughout this document the expression 'Core' is used for referencing to this definition. A very generic block diagram is shown below. Cores which implement more than one generic CPU should have more

**Figure 4.1**

The requirements are derived from the automotive standards. Busses have to be tested including arbitration, MMU/MPU, caches, tightly coupled memories, general purpose and dedicated registers, numerical execution units, including address generation and

9 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

The corresponding tests are listed in the automotive standard. APIs are foreseen for techniques defined as test by the automotive standard, with exception of boundary

Not covered are permanent monitoring techniques nor redundant hardware techniques (e.g. lock-step CPU). If present and requiring software support, they may have to be

**Note:** The Core test initiates diagnostic events only. It shall be used to detect static hardware errors at runtime. Transient faults and intermittent faults are not covered and

**Note:** A Core test reports errors in all dedicated memory and bus interfaces (TCM, L1, L2 cache, system bus, etc.) and all dedicated supporting functionality (e.g. interrupt controller, debug, etc.) to the diagnostic event manager (DEM) [\[4\]](#page-26-4). For the CPU (e.g. ALU, Prefetch queue) inside a core - only a successful execution of a test or an atomic part of the test ("Good case") can be reported. The errors cases for the CPU inside the core cannot be reliably reported to DEM. Events at DEM have to be defined accordingly. Results/errors are reported though the DEM API (BSW, Dem\_SetEventStatus()

**Note:** The Core test implementation shall be focused to test the core itself with no interference to the application implementation itself. Anyhow some performance and timing effort shall be considered due to core test computation needs. Anyhow, this needs to be handled by upper entities/layers as seen relative to the Core test driver executing on lower layers or any caller of MCAL core test driver and therefore is out of

It shall be possible to execute a Core test on every equal instance of a core inside a silicon device. The Core test itself and the API do not have to be aware of the system architecture itself due to its fact of being a driver located on lower AUTOSAR layers [\[5\]](#page-26-5).

Additionally a Core test have not to be aware of the number of cores which co-exist in the overall system architecture and is only focused on one single core entity (i.e. if there are multi-cores, then the user-application has to schedule multiple entities of the

Therefore there has to be a clear distinction between the expressions 'Multimicrocontroller' and 'multi-core'. Multi-Microcontroller system designs are out of scope of a core test and its driver API due to the nature of being a driver and a driver API.

10 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

scan test which will not be in the scope of this document.

cannot be detected by dedicated test-software support.

addressed by MCAL complex drivers.

scope of a driver implementation.

<span id="page-9-0"></span>**4.1.2 Multicore Support**

same test for each core).

).

**Figure 4.2**

As a summary, the core test is a local MCAL driver and as such it has no horizontal view to the system architecture design as well as to other microcontrollers or upper

There is no resource managing entity available in AUTOSAR upper layers (e.g. ISO 7-layer model - session management). It is necessary to temporarily free a local core resource (e.g. IRQ controller) from application usage to avoid unwanted behavior and interference between test and application during runtime. There is no managing entity available within AUTOSAR architecture to actively handle this requirement prior starting to execute a core test (Feb/2008, R3.0). An MCAL driver cannot handle resource management due to its state of being a driver located in lower AUTOSAR layers. The ECU state manager [\[6\]](#page-26-6) might be extended to handle this as an additional state or mode.

11 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

layer services.

<span id="page-10-0"></span>**4.1.3 Architectural Prerequisites**

<span id="page-10-1"></span>**4.1.3.1 Resource Allocation**

Today AUTOSAR does not support runtime testing; therefore no test managing entity is available in AUTOSAR upper layers. Due to the intentionally missing ability of an MCAL driver to directly access test results being executed on other cores (e.g. Multimicrocontroller systems), a test managing entity is needed in upper AUTOSAR layers architecture [\[5\]](#page-26-5) to handle test result processing (local, external) and related reactions

Due to [4.1.3.1](#page-10-1) and [4.1.3.2,](#page-11-0) a Core test implementation might be limited to be executed during power-up/start-up time where core resources are not shared among different active application tasks or entities (e.g. IRQ-controller, DMA) -OR- might be limited to

test resources with are not shared during runtime (e.g. CPU itself).

<span id="page-11-4"></span>**[SRS\_CoreTst\_14101] The Core Test Shall Be Configurable**

*Description:* The Core functionality to be tested and the atomic tests to be run shall be

12 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

the Core on which they will be finally executed *Use Case:* Reuse same test software with different versions of core and select

The new Cores are highly configurable at synthesis. Caches, MPU, Tightly Coupled Memories/Internal Memories and other functionality is implementation specific and optional/configurable. The tests need to reflect the configuration of

<span id="page-11-0"></span>**4.1.3.2 Test Concept**

<span id="page-11-1"></span>**4.1.3.3 Limitations**

<span id="page-11-3"></span>**4.2.1 Configuration**

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

of the overall system architecture.

<span id="page-11-2"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01136](#page-25-1)

configurable.

configuration.

–

<span id="page-12-1"></span>**[SRS\_CoreTst\_14102] Link Time Configuration Shall Be Supported**

configured at link time by object libraries

*Use Case:* Reuse same test software with different versions of core and select

software variants and use cases.

<span id="page-12-2"></span>**[SRS\_CoreTst\_14104] Core Register Test Shall Be Available**

*Description:* Shall support test according the automotive standard.

*Use Case:* Part of Core test strategy to detect failures of the Core.

*Description:* Shall support test according to the automotive standard.

*Rationale:* The automotive standard requires testing of all critical Core components.

<span id="page-12-3"></span>**[SRS\_CoreTst\_14105] Core Interrupt and Exception Detection Tests Shall Be**

*Rationale:* The automotive standard requires testing of all critical Core components

5

13 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

configuration.

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-25-2)

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-25-2)

*Description:* The Core functionality to be tested and the atomic tests to be run shall be

The core test shall be available as object library. No runtime (post build) configuration is required as core functionality is fixed and not dependent on

*Upstream requirements:* [RS\\_BRF\\_01136](#page-25-1)

d

c

d

c

d

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-12-0"></span>**4.2.2 Normal Operation**

*Dependencies:* –

*Use Case:* –

*Supporting Material:*

**Available**

4

*Description:* Shall support test of 'coding and execution including flag registers' as

<span id="page-13-1"></span>**[SRS\_CoreTst\_14107] Core Address Generator Test Shall Be Available**

*Description:* Shall support test of 'address generation' as suggested by the automotive

*Rationale:* The automotive standard requires testing of all critical Core components

<span id="page-13-2"></span>**[SRS\_CoreTst\_14108] Core Memory Interfaces Test Shall Be Available**

*Description:* Shall support Bus test as suggested by the automotive standard

*Rationale:* The automotive standard requires testing of all critical Core components

5

14 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

*Rationale:* The automotive standard requires testing of all critical Core components.

suggested by the automotive standard.

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-25-2)

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-25-2)

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-25-2)

standard

<span id="page-13-0"></span>**[SRS\_CoreTst\_14106] Core ALU Test Shall Be Available**

*Supporting Material:*

c

d

c

d

c

d

4

<span id="page-14-1"></span>**[SRS\_CoreTst\_14109] Memory Management/Protection Unit (MMU/MPU) Test**

*Description:* Shall support MMU/MPU test as suggested by the automotive standard. *Rationale:* the automotive standard requires testing of all critical Core components.

<span id="page-14-2"></span>**[SRS\_CoreTst\_14110] Cache Controller Test Shall Be Available**

a standard component of the Core.

*Description:* Shall support Bus test as suggested by the automotive standard.

<span id="page-14-0"></span>**[SRS\_CoreTst\_14111] The Core Test Shall Be Divided into Atomic Sequences**

5

15 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

The automotive standard requires testing of all critical Core components. Cache controller, although not explicitly covered by the automotive standard is

The Core test module shall be divided into a sequence of atomic tests. The execution time as well as the code length of an atomic test shall be as short as practically feasible. The implementer shall provide the runtime in number of

*Supporting Material:*

**Shall Be Available**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

c

d

c

d

c

d

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-25-2)

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-25-2)

–

*Upstream requirements:* [RS\\_BRF\\_01048](#page-25-3)

cycles.

4

<span id="page-15-0"></span>**[SRS\_CoreTst\_14112] There Shall Be a Single API for the Core Test Service**

*Description:* There shall be a single API calling the atomic Core tests in sequence. The

*Rationale:* Ease of implementation: single entry point for multiple tests (expected to be to

<span id="page-15-1"></span>**[SRS\_CoreTst\_14113] The API Shall Have a Parameter to Select Which Compo-**

The following components shall be testable separately e.g.:

5

16 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

There shall be a parameter to select which component of the core to test.

• External and annex modules to the CPU like e.g. cache, MPU, interrupt

Any kind of combination of tests can be selected, but a least one test have to

implementer shall state the sequence and dependencies if required.

In order not to corrupt the state a Core test, it cannot be interrupted and resumed and will have to run to completion of at least a single atomic

sequence. To avoid increasing the interrupt latency beyond acceptable levels, the different building blocks of a Core shall be tested separately in individual

*Rationale:*

*Supporting Material:*

c

d

c

d

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

**nent Shall Be Tested**

*Supporting Material:*

*Description:*

*Rationale:* –

atomic tests.

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-25-4)

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-25-4)

most common use)

• CPU a as whole

controller individually

be selected as a minimum.

4

<span id="page-16-1"></span>**[SRS\_CoreTst\_14114] A Main Function for the Core Test Shall Be Available**

*Rationale:* The Core test may be called by the BSW scheduler in background mode.

<span id="page-16-0"></span>**[SRS\_CoreTst\_14115] Test Metrics Shall Be Available to Caller**

separate on chip CPU or an external device.

OS can test components individually prior to re-initialisation or mode change or all available Core component tests in a one go sequence during start up

There shall be a main-processing function for the Core Test (which has a different meaning compared to the main() function call in a C-language representation). Though the main function the test sequence can be executed without any handling overhead of the Core test execution internals by the

The checksum result of each partial test shall be stored in an internal variable. This variable hold the last result for the call to read out, no history buffer is

The caller will compare with 'a golden value' and decide whether the test is passed or failed, The caller could be a SW component running on the tested, a

system could run with reduced performance and functionality, etc.

17 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

Having the detailed results for each part of the core will allow a higher flexibility in the implementation of recovery mechanisms. E.g. if the MPU is detected to be faulted, the OS could run in an unprotected mode, if the cache is faulty, the

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

c

d

c

d

phase/time.

*Upstream requirements:* [RS\\_BRF\\_01400,](#page-25-5) [RS\\_BRF\\_01320](#page-25-6)

application.

*Use Case:* Cyclic background core test.

–

*Upstream requirements:* [RS\\_BRF\\_00129](#page-25-7)

–

foreseen.

*Dependencies:* [\[SRS\\_CoreTst\\_14112\]](#page-15-0)

–

<span id="page-17-0"></span>**[SRS\_CoreTst\_14116] A Service shall be provided which returns a checksum/sig-**

*Rationale:* This service is needed because the check of a pass or fail criteria shall be done

<span id="page-17-1"></span>**[SRS\_CoreTst\_14131] A Service shall be provided which returns a Pass/Fail Sta-**

failed is left over to an external/higher entity.

*Rationale:* Provide a different reporting method for smaller ECU systems.

<span id="page-17-2"></span>**[SRS\_CoreTst\_14117] Faults Shall Be Treated as Production Errors**

*Rationale:* React and reconfigure system according to resource availability.

5

18 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

which cannot be reliably reported.

from a different entity.

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-25-2) [RS\\_BRF\\_01056](#page-25-4)

*Upstream requirements:* [RS\\_BRF\\_02024,](#page-25-8) [RS\\_BRF\\_02168](#page-25-9)

The test first computes a checksum/signature as test result representation. The comparison with the golden reference value to decide whether it is passed or

The test first computes an algorithm to test the core module and then compares the test result with the golden reference value to decide whether it is passed or failed. The representation value for 'pass' or 'fail' is returned to the calling entity.

The Core test module shall report detected faults inside the core to the DEM except faults detected inside the CPU itself (e.g. ALU, MAC, Registers etc.)

**nature as test result**

*Use Case:* – *Dependencies:* –

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

d

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_00129](#page-25-7)

–

**tus Representation as a test result**

–

4

**[SRS\_CoreTst\_14118] The results of the Core test module shall be provided to**

time. This function shall be optional.

<span id="page-18-0"></span>**[SRS\_CoreTst\_14119] A Notification of Completion Shall Be Provided**

*Description:* The system or caller shall be notified the test has run to completion.

<span id="page-18-1"></span>**[SRS\_CoreTst\_14126] It Shall Be Possible to Cancel a Running Test**

*Description:* It shall be possible to stop the test after completion of current atomic sequence.

5

19 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

Requirement for stopping the service from running due to change running mode. If you change the ECU mode it should be possible to stop the running

*Rationale:* See description of core test usage in section 5.1

The results of the Core test module shall be provided to the user. User shall have the possibility to get the status of the Core test at any time. This shall be implemented as a get-status-interface and shall be configurable during compile

*Supporting Material:*

**the user** d

*Description:*

*Supporting Material:*

c

d

c

d

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Rationale:*

c

–

*Rationale:* Consistency with RAM test

–

*Upstream requirements:* [RS\\_BRF\\_01064](#page-25-10)

–

*Upstream requirements:* [RS\\_BRF\\_01472](#page-25-11)

coretest by software.

4

<span id="page-19-0"></span>**[SRS\_CoreTst\_14130] Destructive Test Shall Restore Original State of tested En-**

*Description:* A core test shall restore the state of the tested entity as it was before the test

*Rationale:* In case of destructive tests, values will be modified during core test and this will

*Rationale:* Assign test result or test signature to a test interval on order to monitor test flow

20 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

Each Core Test interval shall have an identifier which shall be incremented by each start of a new test interval in background mode. This value of the Core Test interval shall be provided to upper layers. The end value of the identifier

before calling the foreground task.

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-25-3) [RS\\_BRF\\_02160](#page-25-12)

execution was started.

*Upstream requirements:* [RS\\_BRF\\_01472,](#page-25-11) [RS\\_BRF\\_01296](#page-25-13)

shall be configurable.

from upper software layers.

cause interference with the application. *Use Case:* E.g. test of core register set or interrupt controller configuration

<span id="page-19-1"></span>**[SRS\_CoreTst\_14133] Each Core Test interval shall have an identifier**

It shall be allowed to cancel the background mode and start a foreground mode. It shall not be possible to have both modes being executed at the same time. If a background task is running and a foreground task is requested, the background task should be cancelled (e.g. at the end of an atomic sequence)

*Use Case:*

*Supporting Material:*

c

**tity**

d

c

d

c

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

–

–

–

<span id="page-20-0"></span>**[SRS\_CoreTst\_14134] A Foreground Core Test Shall be Available (open)**

*Description:* A service shall be available to test a core entity in foreground mode.

Test core entity before critical operations or core-mode changes

**[SRS\_CoreTst\_14128] Core Test shall Not Interfere With the Application (re-**

*Use Case:* Testing of the core functionality during run time operation in foreground or

ECU. Core test explicitly does no core assignment. *Rationale:* Applications which require enhanced safety and/or high data throughput.

21 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

A core test shall be independently implemented from the application running on the core. The Core test implementation shall be focused to test the Core itself with no modification to the application task. Timing influences to the application

shall be considered due to core test computation effort and scheduling.

The core test shall be transparent to the application. A core test has to be provided by the core designer due to very specific test algorithms and complex

Both ECUs supervise each other either themselves or by a third external

If there is more than one Core implemented on an ECU, the calling application or the calling OS shall be able to assign core test to a certain core within the

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-25-2) [RS\\_BRF\\_01472,](#page-25-11) [RS\\_BRF\\_01096](#page-25-14)

Test core entity during start-up phase.

d

c

*Rationale:*

*Supporting Material:*

**jected)** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

c

*Use Case:* – *Dependencies:* –

–

core structures.

–

–

background mode.

decision-making unit.

*Use Case:* Testing of ECUs during run time operation.

*Dependencies:* [\[SRS\\_CoreTst\\_14121\]](#page-23-0), [\[SRS\\_CoreTst\\_14123\]](#page-22-2)

**[SRS\_CoreTst\_14129] Multimicrocontroller Support (rejected)** d

**[SRS\_CoreTst\_14127] The Test Shall Have the Ability to Request a Checksum**

The checksum result of an atomic test executed on an external entity shall be requested. This received checksum shall be compared to the internally processed checksum. There is no history buffer foreseen for received

The core will compare a received checksum with its own final core test result and therefore will be able to decide whether its own test is passed or failed. The external checksum providing entity could be a SW component running on a

separate CPU, a monitoring MCU or just an external storage device.

watchdog until dual core MCU architectures are covered.

**[SRS\_CoreTst\_14103] An init Function for the Core Test Shall Be Available (re-**

Shall support test according to the automotive standard.

• Activate dedicated diagnostic hardware (if available)

• Activate Core internal test and diagnostic modes (if available)

22 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

For high coverage levels a hardware support is likely to be needed to achieve related test coverage requirements. An API is needed to initialise the dedicated

• Select a dedicated test coverage level

diagnostic hardware (if available)

WPII-1.3 "Multi-Microcontroller Support" document proposes a flexible architecture approach where all scales of external monitoring from a simple

WPII-1.3, "Multi-Microcontroller Support" document, V1.0, sept/26/2007

**From An External Entity (rejected)** d

checksums.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**jected)** d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

–

c

*Dependencies:* –

<span id="page-21-0"></span>**4.2.3 Initialisation**

<span id="page-22-0"></span>**4.2.4 Shutdown Operation**

**jected)** d

*Description:*

*Supporting Material:*

c

d

*Use Case:* – *Dependencies:* –

**Available to Test**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

–

–

<span id="page-22-1"></span>**4.3 Non-Functional Requirements (Qualities)**

*Upstream requirements:* [RS\\_BRF\\_01472,](#page-25-11) [RS\\_BRF\\_01232](#page-25-15)

rest of the application.

**[SRS\_CoreTst\_14120] A DeInit Function for the Core Test Shall Be Available (re-**

• Disable Core internal test and diagnostic modes (if available)

*Rationale:* For the automotive standard additional hardware support is likely to be needed. An API is needed to reset the dedicated diagnostic hardware.

<span id="page-22-2"></span>**[SRS\_CoreTst\_14123] Shared Resources to Be Tested Shall Be Made Exclusively**

23 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

the test itself, but rather a task of the caller.

A mechanism for requesting and releasing shared resources in multi master systems shall be available. The caller has to handle the state of the shared resource. Saving/restoring the state prior to the call to API in NOT handled by

In Cores some resources such as tightly coupled memory interfaces are shared with external masters, e.g. DMA. These shared resources need to be made exclusively available for testing purposes. The test can then freely manipulate them, e.g. change to test mode if supported, etc. without conflicting with the

• Stop dedicated diagnostic hardware (if available)

<span id="page-23-0"></span>**[SRS\_CoreTst\_14121] Timing Requirements (rejected)** d

will be a debug event during development phase.

**[SRS\_CoreTst\_14122] An Interface to the DET shall be Available (rejected)** d

*Description:* The Core test shall provide an interface to the DET for monitoring critical

*Rationale:* Critical parameter such as timing budget overrun, or test in progress, should be

24 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

Diagnostic coverage of 60%, 90% and 99% shall be proven; the diagnostic coverage refers to the Core. In addition, transient and intermittent errors will

It is questionable whether coverage levels higher than 60% can be achieved in SW only, without support of dedicated additional Core test hardware; a software test would not catch the faults as required by the fault model for 90% and 99%.

parameters during development.

monitored during development.

**[SRS\_CoreTst\_14125] Diagnostic Coverage (rejected)** d

have to be detected.

*Rationale:* Mandated by the automotive standard

–

Run time execution of a Core test is identified a vital requirement and therefore

Maximum execution time shall not be exceeded to avoid conflicts with OS and/or application software as well as Core performance requirements.

*Description:* Test duration of a Core test software

*Rationale:*

*Supporting Material:*

c

c

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

–

–

**[SRS\_CoreTst\_14124] The implementation of the Core test shall have to comply**

development process and the programming techniques.

**Note:** Questionable whether sufficient test coverage levels can be achieved in SW only, without support of dedicated additional Core test hardware; a software test would not catch the all faults as required by common fault models (e.g. transient faults).

25 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

The implementation of the Core test will have to comply with the IEC61508 Software Requirements to achieve certification. This affects both the

**with the IEC61508 (rejected)** d

*Rationale:* Mandated by IEC61508

BRF 00001 - 00100 ( ID )

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

[\[SRS\\_CoreTst\\_14115\]](#page-16-0) [\[SRS\\_CoreTst\\_14116\]](#page-17-0)

[\[SRS\\_CoreTst\\_14111\]](#page-14-0) [\[SRS\\_CoreTst\\_14130\]](#page-19-0)

[\[SRS\\_CoreTst\\_14112\]](#page-15-0) [\[SRS\\_CoreTst\\_14113\]](#page-15-1)

[\[SRS\\_CoreTst\\_14101\]](#page-11-4) [\[SRS\\_CoreTst\\_14102\]](#page-12-1)

[\[SRS\\_CoreTst\\_14133\]](#page-19-1) [\[SRS\\_CoreTst\\_14134\]](#page-20-0)

[\[SRS\\_CoreTst\\_14104\]](#page-12-2) [\[SRS\\_CoreTst\\_14105\]](#page-12-3) [\[SRS\\_CoreTst\\_14106\]](#page-13-0) [\[SRS\\_CoreTst\\_14107\]](#page-13-1) [\[SRS\\_CoreTst\\_14108\]](#page-13-2) [\[SRS\\_CoreTst\\_14109\]](#page-14-1) [\[SRS\\_CoreTst\\_14110\]](#page-14-2) [\[SRS\\_CoreTst\\_14131\]](#page-17-1)

[\[SRS\\_CoreTst\\_14131\]](#page-17-1)

[\[SRS\\_CoreTst\\_14119\]](#page-18-0)

[\[SRS\\_CoreTst\\_14134\]](#page-20-0)

[\[SRS\\_CoreTst\\_14123\]](#page-22-2)

[\[SRS\\_CoreTst\\_14133\]](#page-19-1)

[\[SRS\\_CoreTst\\_14114\]](#page-16-1)

[\[SRS\\_CoreTst\\_14114\]](#page-16-1)

[\[SRS\\_CoreTst\\_14117\]](#page-17-2)

[\[SRS\\_CoreTst\\_14130\]](#page-19-0)

[\[SRS\\_CoreTst\\_14117\]](#page-17-2)

[\[SRS\\_CoreTst\\_14134\]](#page-20-0)

<span id="page-25-0"></span>**5 Requirements Tracing**

<span id="page-25-7"></span>**[RS\_BRF\_00129]** AUTOSAR shall support data

<span id="page-25-3"></span>**[RS\_BRF\_01048]** AUTOSAR module design shall

<span id="page-25-4"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-25-10"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-25-14"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-25-1"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-25-15"></span>**[RS\_BRF\_01232]** AUTOSAR OS shall support isolation

and BSW

<span id="page-25-6"></span>**[RS\_BRF\_01320]** AUTOSAR RTE shall schedule SWC

<span id="page-25-8"></span>**[RS\_BRF\_02024]** AUTOSAR shall provide mechanisms

<span id="page-25-9"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

hardware tests

<span id="page-25-12"></span>**[RS\_BRF\_02160]** AUTOSAR diagnostic shall allow

<span id="page-25-2"></span>**[RS\_BRF\_02224]** AUTOSAR shall support run-time

<span id="page-25-5"></span>**[RS\_BRF\_01400]** AUTOSAR RTE shall offer

<span id="page-25-13"></span>**[RS\_BRF\_01296]** AUTOSAR RTE shall support and

**Requirement Description Satisfied by**

corruption detection and protection

support modules to cooperate in a multitasking environment

provide standardized interfaces

upper layer modules

shutdown of ECUs

system start-up

callback functions in order to access

configured BSW data resolved after

and protection of application software

instantiation of Software Components

<span id="page-25-11"></span>**[RS\_BRF\_01472]** AUTOSAR shall support modes [\[SRS\\_CoreTst\\_14123\]](#page-22-2) [\[SRS\\_CoreTst\\_14126\]](#page-18-1)

**Table 5.1: Requirements Tracing**

26 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest

handle single and multiple

and BSW modules

configurable test hooks

to protect the system from unauthorized use

external testers to control active functionality of the ECU

central classification and handling of abnormal operative conditions

of these.

The following table references the features specified in [\[3\]](#page-26-3) and links to the fulfillments

<span id="page-26-0"></span>**6 References**

<span id="page-26-2"></span>[2] Glossary

<span id="page-26-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-26-5"></span>[5] Layered Software Architecture

<span id="page-26-6"></span>[6] Specification of ECU State Manager

<span id="page-26-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-26-4"></span>[4] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

27 of 27 Document ID 258: AUTOSAR\_CP\_RS\_CoreTest