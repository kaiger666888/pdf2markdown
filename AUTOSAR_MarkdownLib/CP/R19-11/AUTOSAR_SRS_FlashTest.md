1 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on Flash Test

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Document

Initial release

according to

Changed Document Status from

 Removed references to HIS Renamed "default error" to "development error"

minor corrections / clarifications /

editorial changes; for details please refer to the ChangeDocumentation

Link Requirement with BSW Feature

Updating format of requirements

TPS\_StandardizationTemplate

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 260

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

4 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

<span id="page-3-0"></span>**1 Scope of Document**

This document specifies requirements on the module Flash Test.

5 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

<span id="page-4-0"></span>**2 Conventions to be used**

specified in [TPS\_STDT\_00078].

Internet Engineering Task Force IETF).

of the specification.

provides.)

prohibition of the specification.

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL: This word means that the definition is an absolute requirement

MUST: This word means that the definition is an absolute requirement

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

before implementing any behavior described with this label.

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

carefully weighed before choosing a different course.

6 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

*Acronym: Description:* ECU Electric Control Unit

CRC Cyclic Redundancy Check MCAL Microcontroller Abstraction Layer

DEM Diagnostic Event Manager SFR Special Function Register RTE Runtime environment WP Work Package

ECC Error Correction Code

UNINIT Uninitialized (= not initialized)

typical ECC.

Foreground test Foreground test is called via users call.

*Abbreviation: Description:* STD Standard REQ Requirement

*Term: Description:*

expected to be known.

Memory scrubbing

Invariable memory

MCU Microcontroller Unit NMI Non maskable interrupt OS Operating System

EOL End Of Line

AUTOSAR glossary. These must appear in a local glossary.

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration'

signature Unique calculation result of the content of a specific memory block

split up over many scheduled tasks.

Test interval Interval of a complete Flash test in background mode

Automatic sequential data reading to trigger detection/verification mechanisms

Background test Background test is called periodically by a scheduler, and is interruptible. The test is

As this is a document from professionals for professionals, all other terms are

Invariable memory can be program flash, program SRAM, locked cache and ROM

7 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

This SW module provides algorithm to test invariable memory. Invariable memory can be data/program flash, program SRAM, locked cache and is either embedded in the microcontroller or memory mapped connected to the microcontroller. For

The test service can be executed at any time after MCU initialization and it is up to the user of the Flash Test Driver to choose the suitable test algorithm and the right execution place to fulfill the safety requirements of the system. The test service itself is dependant on the storage concept of the system. Therefore the availability of

The Flash Test driver is intended to be integrated in the overall safety concept and

<span id="page-6-0"></span>**4 Functional Overview**

different test algorithms is configurable.

simplification the SW module is called Flash Test Driver.

will not provide the required diagnostic coverage on its own.

8 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

<span id="page-7-0"></span>**5 Requirements Tracing**

RS\_BRF\_00129 AUTOSAR shall

RS\_BRF\_01024 AUTOSAR shall

RS\_BRF\_02224 AUTOSAR shall

RS\_BRF\_02168 AUTOSAR diagnostics

**Requirement Description Satisfied by**

SRS\_FlsTst\_14200, SRS\_FlsTst\_14201, SRS\_FlsTst\_14202, SRS\_FlsTst\_14203, SRS\_FlsTst\_14204, SRS\_FlsTst\_14205, SRS\_FlsTst\_14206, SRS\_FlsTst\_14207, SRS\_FlsTst\_14208, SRS\_FlsTst\_14209, SRS\_FlsTst\_14211, SRS\_FlsTst\_14212, SRS\_FlsTst\_14213, SRS\_FlsTst\_14214, SRS\_FlsTst\_14215, SRS\_FlsTst\_14216, SRS\_FlsTst\_14217, SRS\_FlsTst\_14219, SRS\_FlsTst\_14221, SRS\_FlsTst\_14222, SRS\_FlsTst\_14223, SRS\_FlsTst\_14224,

SRS\_FlsTst\_14200, SRS\_FlsTst\_14201, SRS\_FlsTst\_14208, SRS\_FlsTst\_14209, SRS\_FlsTst\_14211, SRS\_FlsTst\_14212, SRS\_FlsTst\_14213, SRS\_FlsTst\_14214, SRS\_FlsTst\_14215, SRS\_FlsTst\_14216, SRS\_FlsTst\_14217, SRS\_FlsTst\_14219, SRS\_FlsTst\_14221, SRS\_FlsTst\_14222, SRS\_FlsTst\_14223, SRS\_FlsTst\_14224,

SRS\_FlsTst\_14225

SRS\_FlsTst\_14225

SRS\_FlsTst\_14223

SRS\_FlsTst\_14225

support data corruption

provide naming rules for public symbols

shall provide a central classification and handling of abnormal operative conditions

support run-time hardware tests

detection and protection

9 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

<span id="page-8-0"></span>**6 Requirements Specification**

The Flash Test module is using the Diagnostic Event Manager (DEM) for error reporting. Errors are reported though the DEM API (BSW, Dem\_SetEventStatus()).

<span id="page-8-2"></span>Development errors are reported to the Default Error Tracer (DET).

In this chapter requirements on configurability of the module are listed.

if applicable. *Rationale:* Define memory blocks to be tested.

block.

*Description:* Post build configuration shall be supported

*Use Case:* load configuration for different ECU variants

*Rationale:* 1. For object code deliveries.

versions

**6.1.1.1 [SRS\_FlsTst\_14222] Memory block test shall be configured**

**6.1.1.2 [SRS\_FlsTst\_14200] Flash test service shall be configured**

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

**6.1.1.3 [SRS\_FlsTst\_14201] Post build configuration shall be supported**

*Description:* Configure memory blocks to be tested. Block sizes shall be configurable. It

*Description:* It shall be configurable which test algorithms can be used on each memory

*Rationale:* Adapt flash test service to system storage concept and optimize driver code

shall be possible to configure multiple Flash block areas (for example by configuring their start and end address). Additionally the link to the stored signature or checksum locations shall be configured for each memory block,

2. Flash test configuration is dependent on addresses and can vary with SW

<span id="page-8-1"></span>**6.1 Functional Requirements**

**6.1.1 Configuration**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_02224,RS\_BRF\_00129)

⌋(RS\_BRF\_02224,RS\_BRF\_00129)

⌋(RS\_BRF\_02224,RS\_BRF\_00129)

⌈

⌈

⌈

10 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

*Rationale:* Detect bit failures within a word as well as 99.6% of all possible bit failures

*Description:* An algorithm shall be provided to re-calculate a signature of a memory block

<span id="page-9-0"></span>**6.1.2 Initialization**

⌈

⌈

⌈

**6.1.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Supporting Material:* ⌋(RS\_BRF\_00129)

*Rationale:* Detect bit failures

*Dependencies:* SRS\_FlsTst\_14222

**signature (8-bit length)**

mismatch.

⌋(RS\_BRF\_00129)

<span id="page-9-1"></span>No special initialization requirements collected.

*Description:* Actively test data integrity using ECC.

*Description:* Check data integrity using checksum

the invariable memory.

In this chapter requirements on the "normal" functionality of the module are listed.

An algorithm shall be provided to check the correctness of data and redundant bits extended to a word of memory when reading the word. This algorithm is applicable if invariable memory supports this mechanism.

An algorithm shall be provided to re-calculate a checksum of a memory block and compare it with stored checksum located on a defined address in

This algorithm is applicable if flash memory contains a checksum. The link to the location of the stored checksum shall be configurable. The test shall

using CRC algorithm and compare it with a stored signature located on a defined address in the invariable memory. The CRC checksum shall have the length of a 8 bit word. This test is applicable if flash memory contains a block signature. The link to the location of the stored signature shall be configurable. The test shall report a DEM error in case of signature

The test shall report a DEM error in case of any failure.

*Rationale:* Detect single bit failures, two-bit failures, three-bit failures in a 16-bit word

**6.1.3.2 [SRS\_FlsTst\_14203] Data integrity shall be checked using checksum**

report a DEM error in case of checksum mismatch.

**6.1.3.3 [SRS\_FlsTst\_14204] Data integrity shall be checked using CRC** 

**6.1.3.1 [SRS\_FlsTst\_14202] Data integrity shall be checked using ECC**

*Use Case:* SW ECC or HW ECC. It can be used for "memory scrubbing".

11 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

*Description:* A test shall be provided to compare two identical memory blocks. The test case is applicable when memory is duplicated.

The test shall report a DEM error in case of a mismatch.

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_00129)

⌋(RS\_BRF\_00129)

⌋(RS\_BRF\_00129)

**signature (16-bit length)**

**signature (32-bit length)**

mismatch.

mismatch.

failures.

**duplicated memory blocks**

**6.1.3.4 [SRS\_FlsTst\_14205] Data integrity shall be checked using CRC** 

**6.1.3.5 [SRS\_FlsTst\_14206] Data integrity shall be checked using CRC** 

*Description:* An algorithm shall be provided to re-calculate a signature of a memory block

*Rationale:* Detect bit failures within a word as well as 99.998% of all possible bit failures

*Description:* An algorithm shall be provided to re-calculate a signature of a memory block

*Rationale:* Detect bit failures within a word as well as 99.99999995% of all possible bit

**6.1.3.6 [SRS\_FlsTst\_14207] Data integrity shall be checked by comparing** 

*Rationale:* Detect all bit failures according to block replication technique

using CRC algorithm and compare it with a stored signature located on a defined address in the invariable memory. The CRC checksum shall have the length of a 16 bit word. This algorithm is applicable if flash memory contains a block signature. The link to the location of the stored signature shall be configurable. The test shall report a DEM error in case of signature

using CRC algorithm and compare it with a stored signature located on a defined address in the invariable memory. The CRC checksum shall have the length of a 32bit word. This algorithm is applicable if flash memory contains a block signature. The link to the location of the stored signature shall be configurable. The test shall report a DEM error in case of signature

⌋(RS\_BRF\_00129)

⌈

⌈

⌈

12 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

**6.1.3.7 [SRS\_FlsTst\_14208] Background Flash test shall be interruptible**

should not block other operations.

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

**6.1.3.9 [SRS\_FlsTst\_14211] Flash test execution status shall be available**

interface. This function shall be optional.

**6.1.3.10 [SRS\_FlsTst\_14212] Flash test execution completion shall be** 

*Description:* Information about test has been finished shall be provided to the user by a

*Rationale:* Ability to indicate the completion of the current running test for test flow

notification mechanism. This function shall be optional.

*Rationale:* Ability to monitor the current running test for test flow control.

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

**provided by a notification mechanism**

control.

*Description:* Current status of Flash test execution shall be available through a get status

**6.1.3.8 [SRS\_FlsTst\_14209] The memory to be tested shall be split into** 

*Description:* The memory to be tested shall be split into individual smaller pieces, which

can be scheduled according to the needs of the system.

*Rationale:* Test is intended to be used in a scheduled background task. Therefore it

⌈

⌈

⌈

⌈

*Type:* Changed

⌋(RS\_BRF\_02224,RS\_BRF\_00129)

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

**individual smaller pieces**

*Rationale:* Share CPU resources with concurrent tasks

*Description:* --

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

13 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

**6.1.3.11 [SRS\_FlsTst\_14213] Calculation signature/checksum of a finalized** 

*Description:* Calculation signature/checksum of a finalized test shall be provided to the

*Rationale:* Pass/fail decision of a finalized test can be made outside of this SW module.

**6.1.3.12 [SRS\_FlsTst\_14214] Service for Flash test execution result shall** 

*Description:* Information about the test that has been finished shall be provided upon SW

*Rationale:* Ability to monitor the completion of the finalized test for diagnostic purpose.

request. This function shall be optional.

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

**6.1.3.13 [SRS\_FlsTst\_14215] Suspend Flash test execution shall be** 

*Description:* A service shall be provided to suspend a running Flash test. Suspend will

**6.1.3.14 [SRS\_FlsTst\_14216] Flash test execution shall be resumed when** 

*Description:* A service shall be provided to resume a Flash test which was suspended.

*Rationale:* Suspend background flash test task in case of higher priority tasks.

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

This function shall be optional.

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

*Rationale:* Complete a suspended flash test.

intermediate state. This function shall be optional.

stop the test execution at the next atomic boundary and store the

user. This function shall be optional.

*Use Case:* Pass or fail decision could be done from an external safety unit

*Supporting Material:* AUTOSAR\_SWS\_RAM\_Test.pdf (AUTOSAR Release 2.1)

**test shall be provided**

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

**be provided.**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**possible**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**suspended**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌈

⌈

⌈

⌈

14 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

*Description:* A service shall be provided to test the ECC circuitry and report the test

**6.1.3.15 [SRS\_FlsTst\_14217] Flash test execution shall be stopped when** 

*Description:* A service shall be provided to stop a Flash test. The test shall be cancelled

*Use Case:* In case of DEM error the user can cancel a running flash test execution

**6.1.3.16 [SRS\_FlsTst\_14219] Foreground Flash test shall be available**

**6.1.3.17 [SRS\_FlsTst\_14223] Flash Test Error details shall be reported**

caller requires these data

*Rationale:* These detailed error data are used for diagnostic purpose.

**6.1.3.18 [SRS\_FlsTst\_14224] ECC Circuitry shall be tested**

*Description:* A service shall be provided to report specific error data detected from ECC

*Use Case:* During ECU start-up invariable memory shall be tested for ECC failure. In

data like the fault address of an ECC failure

The service shall be optional and is applicable in case of:

 hardware is equipped with ECC for invariable memories hardware is able to report hardware specific error details

It is the responsibility of the caller to interpret the data provided from this

case of failure, this function shall be used to collect hardware specific fault

function shall be optional.

*Use Case:* test complete program flash during startup phase

*Description:* A service shall be provided to test memory blocks in foreground mode. This

test special memory block before critical operations

and a re-start of the test shall start from the beginning.

**wanted**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

tests.

service.

⌋( RS\_BRF\_02224,RS\_BRF\_00129,RS\_BRF\_02168)

result.

⌈

⌈

⌈

⌈

The service shall be optional and is applicable in case of:

caller requires this test

**6.1.3.19 [SRS\_FlsTst\_14225] Each Flash test Interval shall have an** 

Identifier shall be configurable.

There are no dedicated requirements for shutdown operation collected.

There are no dedicated non-functional requirements collected.

There are no dedicated timing requirements collected.

test flow by upper layer.

<span id="page-14-0"></span>⌋( RS\_BRF\_02224,RS\_BRF\_00129,RS\_BRF\_01024)

<span id="page-14-2"></span>**6.2 Non-Functional Requirements** 

*Description:* Each Flash test Interval shall have an Identifier, which shall be incremented

*Rationale:* Assign test result or test signature to a test interval in order to monitor ECU

There are no dedicated requirements for fault/recovery operation operations collected

errors.

*Dependencies:* -- *Supporting Material:* --

**Identifier**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**6.1.4 Shutdown Operation**

<span id="page-14-3"></span>**6.2.1 Timing Requirements**

<span id="page-14-1"></span>**6.1.5 Fault Operation**

for this SW module.

⌈

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

*Use Case:* Verify ECC hardware logic during ECU start-up.

*Rationale:* In a safety related application, it may be necessary to establish that

 hardware is equipped with ECC for invariable memories mechanism is provided from the hardware to test ECC circuitry

hardware memory test mechanism is functioning properly. This can be achieved by verifying that the available circuitry (ECC) is functioning without

by each start of a validtest interval in background mode. The value of the Flash test interval shall be provided to upper layer. The end value of the

15 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

16 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

**6.2.2.1 [SRS\_FlsTst\_14221] Memory Content to Be Tested Should Not be Valid**

*Description:* The tests are content based and require no change of the content during the test period. This has to be ensured by the caller. *Rationale:* Content of memory blocks under test shall not be valid during the test period

<span id="page-15-0"></span>**6.2.2 Resource Usage**

⌈

**During the Test**

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

*Use Case:* Test of data flash during run time

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

17 of 17 Document ID 260: AUTOSAR\_SRS\_FlashTest - AUTOSAR confidential -

<span id="page-16-0"></span>**7 References**

<span id="page-16-1"></span>**Deliverables of AUTOSAR**

**[AUTOSAR\_GLOSSARY]** Glossary,

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TR\_Glossary.pdf

**[DOC\_LAYERED\_ARCH]** Layered Software Architecture,

**[SRS\_BSW\_GENERAL]** General Requirements on Basic Software Modules,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[SRS\_BSW\_SPAL]** General Requirements on SPAL,

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_RAMTest.pdf

**[SWS\_BSW]** Specification of Default Error Tracer,

**[SWS\_BSW\_MCAL]** Specification of RAM Test,

**[SWS\_BSW]** Specification of ECU state manager,

AUTOSAR\_TPS\_StandardizationTemplate.pdf

**[TPS\_STDT\_0078]** Software Standardization Template

**[SWS\_BSW]** Specification of Diagnostic Event Manager,