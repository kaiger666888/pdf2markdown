**Document Title** Requirements on Flash Test

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Removed references to HIS

• Renamed "default error" to "development error"

• minor corrections / clarifications /

to the ChangeDocumentation

editorial changes; for details please refer

published

• References to "AUTOSAR SWS RAM Test.pdf" removed from the document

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

1 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

**Document Identification No** 260

4

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

according to TPS

Document

• Initial release

2 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

• Link Requirement with BSW Feature

• Updating format of requirements

StandardizationTemplate

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

2010-02-02 3.1.4

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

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

[5 Requirements Tracing](#page-18-0) 19

[6 References](#page-19-0) 20

[A Change history of AUTOSAR traceable items](#page-20-0) 21

[lease R24-11](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.1.1 Added Requirements in R24-11](#page-20-2) . . . . . . . . . . . . . . . . . 21 [A.1.2 Changed Requirements in R24-11](#page-20-3) . . . . . . . . . . . . . . . . 21 [A.1.3 Deleted Requirements in R24-11](#page-20-4) . . . . . . . . . . . . . . . . . 21

[lease R23-11](#page-20-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.2.1 Added Requirements in R23-11](#page-20-6) . . . . . . . . . . . . . . . . . 21 [A.2.2 Changed Requirements in R23-11](#page-20-7) . . . . . . . . . . . . . . . . 21 [A.2.3 Deleted Requirements in R23-11](#page-20-8) . . . . . . . . . . . . . . . . . 21

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-20-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-20-5)

4 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Configuration](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.2 Initialization](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.3 Normal Operation](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.4 Shutdown Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.5 Fault Operation](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.3 Non-Functional Requirements \(Qualities\)](#page-17-1) . . . . . . . . . . . . . . . . . . 18 [4.3.1 Timing Requirements](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . 18 [4.3.2 Resource Usage](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

This document specifies requirements on the module Flash Test.

5 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

([\[1\]](#page-19-1)).

Traceability ([\[1\]](#page-19-1)).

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

6 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-19-2).

ECC Error Correction Code

NMI Non maskable interrupt SFR Special Function Register

UNINIT Uninitialized (= not initialized)

Foreground test Foreground test is called via users call.

ROM

typical ECC. Test interval Interval of a complete Flash test in background mode

signature Unique calculation result of the content of a specific memory block

**Acronym: Description:**

EOL End Of Line

WP Work Package

**Abbreviation: Description:** REQ Requirement STD Standard

**Term: Description:**

to be known.

The glossary below includes acronyms and abbreviations relevant to Flash Test that

**Table 3.1: Acronyms used in the scope of this Document**

**Table 3.2: Abbreviations used in the scope of this Document**

Background test Background test is called periodically by a scheduler, and is interruptible. The test is split up over many scheduled tasks.

Invariable memory Invariable memory can be program flash, program SRAM, locked cache and

Memory scrubbing Automatic sequential data reading to trigger detection/verification mechanisms

**Table 3.3: Terms used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

7 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

Often used in the term 'EOL Programming' or 'EOL Configuration'

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

test algorithms is configurable.

<span id="page-7-3"></span>**4.2.1 Configuration**

d

*Description:*

<span id="page-7-2"></span>**4.2 Functional Requirements**

the SW module is called Flash Test Driver.

not provide the required diagnostic coverage on its own.

This chapter describes all requirements driving the work to define the Flash Test.

This SW module provides algorithm to test invariable memory. Invariable memory can be data/program flash, program SRAM, locked cache and is either embedded in the microcontroller or memory mapped connected to the microcontroller. For simplification

The test service can be executed at any time after MCU initialization and it is up to the user of the Flash Test Driver to choose the suitable test algorithm and the right execution place to fulfill the safety requirements of the system. The test service itself is dependant on the storage concept of the system. Therefore the availability of different

The Flash Test driver is intended to be integrated in the overall safety concept and will

The Flash Test module is using the Diagnostic Event Manager (DEM) for error report-

Configure memory blocks to be tested. Block sizes shall be configurable. It shall be possible to configure multiple Flash block areas (for example by configuring their start and end address). Additionally the link to the stored signature or checksum locations shall be configured for each memory block, if

5

8 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

ing. Errors are reported though the DEM API (BSW, Dem\_SetEventStatus()).

Development errors are reported to the Default Error Tracer (DET).

In this chapter requirements on configurability of the module are listed.

<span id="page-7-4"></span>**[SRS\_FlsTst\_14222] Memory block test shall be configured**

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

applicable. *Rationale:* Define memory blocks to be tested.

4

*Description:* It shall be configurable which test algorithms can be used on each memory

*Rationale:* Adapt flash test service to system storage concept and optimize driver code

2. Flash test configuration is dependent on addresses and can vary with SW

9 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-8-0"></span>**4.2.2 Initialization**

–

block.

–

<span id="page-8-1"></span>**[SRS\_FlsTst\_14200] Flash test service shall be configured**

<span id="page-8-2"></span>**[SRS\_FlsTst\_14201] Post build configuration shall be supported**

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

*Description:* Post build configuration shall be supported

*Use Case:* load configuration for different ECU variants

versions

No special initialization requirements collected.

–

1. For object code deliveries.

*Supporting Material:*

c

d

c

d

c

<span id="page-9-0"></span>**4.2.3 Normal Operation**

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* –

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_00129](#page-18-2)

–

*Upstream requirements:* [RS\\_BRF\\_00129](#page-18-2)

*Rationale:* Detect bit failures

*Dependencies:* SRS\_FlsTst\_14222

In this chapter requirements on the "normal" functionality of the module are listed.

bits extended to a word of memory when reading the word.

test shall report a DEM error in case of any failure. *Rationale:* Detect single bit failures, two-bit failures, three-bit failures in a 16-bit word

*Use Case:* SW ECC or HW ECC. It can be used for "memory scrubbing".

<span id="page-9-2"></span>**[SRS\_FlsTst\_14203] Data integrity shall be checked using checksum**

a DEM error in case of checksum mismatch.

10 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

Check data integrity using checksum

invariable memory.

An algorithm shall be provided to check the correctness of data and redundant

This algorithm is applicable if invariable memory supports this mechanism. The

An algorithm shall be provided to re-calculate a checksum of a memory block and compare it with stored checksum located on a defined address in the

This algorithm is applicable if flash memory contains a checksum. The link to the location of the stored checksum shall be configurable. The test shall report

<span id="page-9-1"></span>**[SRS\_FlsTst\_14202] Data integrity shall be checked using ECC**

Actively test data integrity using ECC.

<span id="page-10-0"></span>**[SRS\_FlsTst\_14204] Data integrity shall be checked using CRC signature (8-bit**

The test shall report a DEM error in case of signature mismatch.

*Rationale:* Detect bit failures within a word as well as 99.6% of all possible bit failures

<span id="page-10-1"></span>**[SRS\_FlsTst\_14205] Data integrity shall be checked using CRC signature (16-bit**

*Rationale:* Detect bit failures within a word as well as 99.998% of all possible bit failures

11 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

An algorithm shall be provided to re-calculate a signature of a memory block using CRC algorithm and compare it with a stored signature located on a defined address in the invariable memory. The CRC checksum shall have the length of a 16 bit word. This algorithm is applicable if flash memory contains a block signature. The link to the location of the stored signature shall be configurable. The test shall report a DEM error in case of signature mismatch.

An algorithm shall be provided to re-calculate a signature of a memory block using CRC algorithm and compare it with a stored signature located on a defined address in the invariable memory. The CRC checksum shall have the length of a 8 bit word. This test is applicable if flash memory contains a block signature. The link to the location of the stored signature shall be configurable.

**length)**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

d

c

d

c

**length)**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_00129](#page-18-2)

–

*Upstream requirements:* [RS\\_BRF\\_00129](#page-18-2)

–

<span id="page-11-0"></span>**[SRS\_FlsTst\_14206] Data integrity shall be checked using CRC signature (32-bit**

*Rationale:* Detect bit failures within a word as well as 99.99999995% of all possible bit

<span id="page-11-1"></span>**[SRS\_FlsTst\_14207] Data integrity shall be checked by comparing duplicated**

The test shall report a DEM error in case of a mismatch.

*Rationale:* Test is intended to be used in a scheduled background task. Therefore it should

5

12 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

is applicable when memory is duplicated.

*Rationale:* Detect all bit failures according to block replication technique

<span id="page-11-2"></span>**[SRS\_FlsTst\_14208] Background Flash test shall be interruptible**

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

not block other operations.

A test shall be provided to compare two identical memory blocks. The test case

An algorithm shall be provided to re-calculate a signature of a memory block using CRC algorithm and compare it with a stored signature located on a defined address in the invariable memory. The CRC checksum shall have the length of a 32bit word. This algorithm is applicable if flash memory contains a block signature. The link to the location of the stored signature shall be configurable. The test shall report a DEM error in case of signature mismatch.

**length)**

*Description:*

*Supporting Material:*

**memory blocks**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Description:* –

c

d

c

d

*Use Case:* – *Dependencies:* –

d

*Upstream requirements:* [RS\\_BRF\\_00129](#page-18-2)

failures.

–

*Upstream requirements:* [RS\\_BRF\\_00129](#page-18-2)

–

4

<span id="page-12-0"></span>**[SRS\_FlsTst\_14209] The memory to be tested shall be split into individual**

*Description:* The memory to be tested shall be split into individual smaller pieces, which can be scheduled according to the needs of the system.

*Use Case:* – *Dependencies:* –

–

–

–

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

*Rationale:* Share CPU resources with concurrent tasks

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

<span id="page-12-1"></span>**[SRS\_FlsTst\_14211] Flash test execution status shall be available**

interface. This function shall be optional. *Rationale:* Ability to monitor the current running test for test flow control.

*Description:* Current status of Flash test execution shall be available through a get status

13 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

*Supporting Material:*

**smaller pieces**

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c

d

c

d

c

<span id="page-13-0"></span>**[SRS\_FlsTst\_14212] Flash test execution completion shall be provided by a no-**

*Description:* Information about test has been finished shall be provided to the user by a notification mechanism. This function shall be optional. *Rationale:* Ability to indicate the completion of the current running test for test flow control.

<span id="page-13-1"></span>**[SRS\_FlsTst\_14213] Calculation signature/checksum of a finalized test shall be**

*Description:* Calculation signature/checksum of a finalized test shall be provided to the user.

*Rationale:* Pass/fail decision of a finalized test can be made outside of this SW module.

<span id="page-13-2"></span>**[SRS\_FlsTst\_14214] Service for Flash test execution result shall be provided.**

*Description:* Information about the test that has been finished shall be provided upon SW

*Rationale:* Ability to monitor the completion of the finalized test for diagnostic purpose.

14 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

request. This function shall be optional.

*Use Case:* Pass or fail decision could be done from an external safety unit

**tification mechanism**

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

–

–

*Supporting Material:*

**provided**

d

c

d

c

d

c

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

This function shall be optional.

<span id="page-14-0"></span>**[SRS\_FlsTst\_14215] Suspend Flash test execution shall be possible**

*Rationale:* Suspend background flash test task in case of higher priority tasks.

<span id="page-14-1"></span>**[SRS\_FlsTst\_14216] Flash test execution shall be resumed when suspended**

*Description:* A service shall be provided to resume a Flash test which was suspended. This

<span id="page-14-2"></span>**[SRS\_FlsTst\_14217] Flash test execution shall be stopped when wanted**

a re-start of the test shall start from the beginning.

*Use Case:* In case of DEM error the user can cancel a running flash test execution

*Description:* A service shall be provided to stop a Flash test. The test shall be cancelled and

15 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

A service shall be provided to suspend a running Flash test. Suspend will stop the test execution at the next atomic boundary and store the intermediate state.

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

function shall be optional.

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

*Rationale:* Complete a suspended flash test.

–

–

This function shall be optional.

d

c

d

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

<span id="page-15-0"></span>**[SRS\_FlsTst\_14219] Foreground Flash test shall be available**

<span id="page-15-1"></span>**[SRS\_FlsTst\_14223] Flash Test Error details shall be reported** *Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129,](#page-18-2) [RS\\_BRF\\_02168](#page-18-3)

• caller requires these data

*Rationale:* These detailed error data are used for diagnostic purpose.

the fault address of an ECC failure

*Description:* A service shall be provided to test memory blocks in foreground mode. This

• test complete program flash during startup phase • test special memory block before critical operations

A service shall be provided to report specific error data detected from ECC

It is the responsibility of the caller to interpret the data provided from this

During ECU start-up invariable memory shall be tested for ECC failure. In case of failure, this function shall be used to collect hardware specific fault data like

The service shall be optional and is applicable in case of: • hardware is equipped with ECC for invariable memories • hardware is able to report hardware specific error details

16 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

function shall be optional.

d

c

d

*Rationale:* –

*Dependencies:* –

–

tests.

service.

–

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

A service shall be provided to test the ECC circuitry and report the test result.

In a safety related application, it may be necessary to establish that hardware memory test mechanism is functioning properly. This can be achieved by verifying that the available circuitry (ECC) is functioning without errors.

Each Flash test Interval shall have an Identifier, which shall be incremented by each start of a validtest interval in background mode. The value of the Flash test interval shall be provided to upper layer. The end value of the Identifier

*Rationale:* Assign test result or test signature to a test interval in order to monitor ECU test

17 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

The service shall be optional and is applicable in case of: • hardware is equipped with ECC for invariable memories

• mechanism is provided from the hardware to test ECC circuitry

<span id="page-16-1"></span>**[SRS\_FlsTst\_14224] ECC Circuitry shall be tested** *Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

• caller requires this test

*Use Case:* Verify ECC hardware logic during ECU start-up.

shall be configurable.

flow by upper layer.

<span id="page-16-2"></span>**[SRS\_FlsTst\_14225] Each Flash test Interval shall have an Identifier**

There are no dedicated requirements for shutdown operation collected.

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129,](#page-18-2) [RS\\_BRF\\_01024](#page-18-4)

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c

d

c

*Dependencies:* –

–

–

<span id="page-16-0"></span>**4.2.4 Shutdown Operation**

There are no dedicated requirements for fault/recovery operation operations collected

<span id="page-17-4"></span>**[SRS\_FlsTst\_14221] Memory Content to Be Tested Should Not be Valid During**

*Description:* The tests are content based and require no change of the content during the test period. This has to be ensured by the caller.

*Rationale:* Content of memory blocks under test shall not be valid during the test period

18 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

<span id="page-17-1"></span>**4.3 Non-Functional Requirements (Qualities)**

There are no dedicated timing requirements collected.

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-18-1) [RS\\_BRF\\_00129](#page-18-2)

*Use Case:* Test of data flash during run time

–

There are no dedicated non-functional requirements collected.

<span id="page-17-0"></span>**4.2.5 Fault Operation**

<span id="page-17-2"></span>**4.3.1 Timing Requirements**

<span id="page-17-3"></span>**4.3.2 Resource Usage**

*Dependencies:* –

*Supporting Material:*

**the Test**

d

c

for this SW module.

[\[SRS\\_FlsTst\\_14200\]](#page-8-1) [\[SRS\\_FlsTst\\_14201\]](#page-8-2) [\[SRS\\_FlsTst\\_14202\]](#page-9-1) [\[SRS\\_FlsTst\\_14203\]](#page-9-2) [\[SRS\\_FlsTst\\_14204\]](#page-10-0) [\[SRS\\_FlsTst\\_14205\]](#page-10-1) [\[SRS\\_FlsTst\\_14206\]](#page-11-0) [\[SRS\\_FlsTst\\_14207\]](#page-11-1) [\[SRS\\_FlsTst\\_14208\]](#page-11-2) [\[SRS\\_FlsTst\\_14209\]](#page-12-0) [\[SRS\\_FlsTst\\_14211\]](#page-12-1) [\[SRS\\_FlsTst\\_14212\]](#page-13-0) [\[SRS\\_FlsTst\\_14213\]](#page-13-1) [\[SRS\\_FlsTst\\_14214\]](#page-13-2) [\[SRS\\_FlsTst\\_14215\]](#page-14-0) [\[SRS\\_FlsTst\\_14216\]](#page-14-1) [\[SRS\\_FlsTst\\_14217\]](#page-14-2) [\[SRS\\_FlsTst\\_14219\]](#page-15-0) [\[SRS\\_FlsTst\\_14221\]](#page-17-4) [\[SRS\\_FlsTst\\_14222\]](#page-7-4) [\[SRS\\_FlsTst\\_14223\]](#page-15-1) [\[SRS\\_FlsTst\\_14224\]](#page-16-1)

[\[SRS\\_FlsTst\\_14200\]](#page-8-1) [\[SRS\\_FlsTst\\_14201\]](#page-8-2) [\[SRS\\_FlsTst\\_14208\]](#page-11-2) [\[SRS\\_FlsTst\\_14209\]](#page-12-0) [\[SRS\\_FlsTst\\_14211\]](#page-12-1) [\[SRS\\_FlsTst\\_14212\]](#page-13-0) [\[SRS\\_FlsTst\\_14213\]](#page-13-1) [\[SRS\\_FlsTst\\_14214\]](#page-13-2) [\[SRS\\_FlsTst\\_14215\]](#page-14-0) [\[SRS\\_FlsTst\\_14216\]](#page-14-1) [\[SRS\\_FlsTst\\_14217\]](#page-14-2) [\[SRS\\_FlsTst\\_14219\]](#page-15-0) [\[SRS\\_FlsTst\\_14221\]](#page-17-4) [\[SRS\\_FlsTst\\_14222\]](#page-7-4) [\[SRS\\_FlsTst\\_14223\]](#page-15-1) [\[SRS\\_FlsTst\\_14224\]](#page-16-1)

[\[SRS\\_FlsTst\\_14225\]](#page-16-2)

[\[SRS\\_FlsTst\\_14225\]](#page-16-2)

[\[SRS\\_FlsTst\\_14223\]](#page-15-1)

[\[SRS\\_FlsTst\\_14225\]](#page-16-2)

<span id="page-18-0"></span>**5 Requirements Tracing**

<span id="page-18-2"></span>**[RS\_BRF\_00129]** AUTOSAR shall support data

<span id="page-18-4"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

<span id="page-18-3"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

hardware tests

<span id="page-18-1"></span>**[RS\_BRF\_02224]** AUTOSAR shall support run-time

**Requirement Description Satisfied by**

corruption detection and protection

central classification and handling of abnormal operative conditions

of these.

The following table references the features specified in [\[3\]](#page-19-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

19 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

<span id="page-19-0"></span>**6 References**

<span id="page-19-2"></span>[2] Glossary

<span id="page-19-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-19-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

20 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest

<span id="page-20-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**TOSAR Release R24-11**

<span id="page-20-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-20-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-20-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-20-8"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-20-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-20-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-20-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-20-5"></span>**A.2 Traceable item history of this document according to AU-**

21 of 21 Document ID 260: AUTOSAR\_CP\_RS\_FlashTest