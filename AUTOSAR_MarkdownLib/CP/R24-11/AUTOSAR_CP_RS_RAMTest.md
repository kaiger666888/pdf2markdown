**Document Title** Requirements on RAM Test

**Document Change History**

• Editorial changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Removed obsolete references

• Add section 5 Requirements Tracing

published

• No content changes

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

5

1 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

**Document Identification No** 114

• Update of the document for Diverse

• Formal update of the document template

4

corrections

• Editorial changes

• Editorial changes

• Editorial changes

and requirements tracing

• Adjustment to ISO 26262

• Legal disclaimer revised

• Legal disclaimer revised

• Modified [\[SRS\\_RamTst\\_13801\]](#page-8-0)

• Small layout adaptations made

• "Revision Information" added

• [BSW13814] rejected "modified Hamming code" test removed

• "Advice for users" revised

• Legal disclaimer revised

• Document meta information extended

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration • Initial release

2 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-1) 9

[5 Requirements Tracing](#page-15-0) 16

[6 References](#page-16-0) 17

4 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

[4.1 Functional Overview](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Configuration](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Normal Operation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Non-Functional Requirements \(Qualities\)](#page-14-0) . . . . . . . . . . . . . . . . . . 15

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirement Structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

This document specifies requirements on the module RAM Test.

This document covers requirements only for software algorithms to check the RAM. A

5 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

hardware RAM check (like ECC check) is not in the scope of this document.

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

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

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

6 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[1\]](#page-16-1)).

Traceability ([\[1\]](#page-16-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling, ...)

7 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

provides.)

<span id="page-6-0"></span>**2.2 Requirement Structure**

**Functional Requirements:**

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

**Non-Functional Requirements:**

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialization

the following headlines (where applicable):

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-16-2).

MCAL Microcontroller Abstraction Layer

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package STD Standard REQ Requirement

UNINIT Uninitialized (= not initialized)

MCU Microcontroller Unit NMI Non maskable interrupt OS Operating System

**Abbreviation / Acronym: Description:** ECU Electric Control Unit EOL End Of Line

The glossary below includes acronyms and abbreviations relevant to RAM Test that

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is a french term meaning 'bad')

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

8 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

Often used in the term 'EOL Programming' or 'EOL Configuration'

<span id="page-8-1"></span>**4 Requirements Specification**

<span id="page-8-2"></span>**4.1 Functional Overview**

<span id="page-8-4"></span>**4.2.1 Configuration**

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

d

c

d

<span id="page-8-3"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_02224](#page-15-1)

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-15-1)

implementation.

*Rationale:* Influences the interrupt disable times.

in case of sleep mode.

This chapter describes all requirements driving the work to define the RAM Test.

<span id="page-8-5"></span>**[SRS\_RamTst\_13800] The number of tested cells shall be changeable at runtime**

*Description:* To react on different requirements (sleep, driving cycle) the user shall have the possibility to change the number of tested cells per cycle "online".

*Use Case:* When car is driven the system interrupt locking time must be much shorter than

The implementer shall chose the test cell size (bit, byte, word, long word) for a specific test implementation according to the controller properties. This parameter shall be published to the integrator along with a specific

<span id="page-8-0"></span>**[SRS\_RamTst\_13801] Test cell size shall be a published parameter**

*Use Case:* Runtime optimization by implementer due to controller properties.

5

9 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

This module has the task to test the RAM memory area by software.

4

<span id="page-9-1"></span>**[SRS\_RamTst\_13802] Multiple RAM areas shall be configurable at post build/**

<span id="page-9-0"></span>**[SRS\_RamTst\_13803] A subset of available RAM Test algorithms shall be se-**

10 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

Depending on ECU safety analysis different RAM test algorithms should be selectable. To save ROM space the algorithms should be selectable at compile

*Description:* The user shall select at pre-compile time the available algorithms which matches to the project safety requirements.

guarantee to update the status of the other block.

*Use Case:* User shall have the possibility to configure the memory mapping.

It shall be possible to configure multiple RAM areas (by configuring their start and end address). If two RAM areas overlap and an error is detected in the overlapping region while testing one of the blocks, the driver does not

*Supporting Material:*

**link time**

*Description:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

c

d

c

d

c

–

*Upstream requirements:* [RS\\_BRF\\_00057](#page-15-2)

–

*Upstream requirements:* [RS\\_BRF\\_00129](#page-15-3)

*Rationale:* Avoid unused code.

time.

–

**lectable at pre-compile time**

<span id="page-10-1"></span>**[SRS\_RamTst\_13804] A subset of the pre-compile time selected RAM Check test**

*Description:* The user shall select the test algorithms from those available at runtime to

<span id="page-10-2"></span>**[SRS\_RamTst\_13822] A safety mechanism with low coverage shall be available**

A safety measure which fulfils a diagnostic coverage of 60% shall be available. It may be provided by hardware means, by an appropriate test algorithm, or

Support of EOL, quick start-up tests and where low diagnostic coverage tests are required, e.g. if system has safety goals with low ISO 26262 ASIL rating

• [\[5\]](#page-16-4) Table 33, clause 5.1.13.5 (RAM Pattern test), 5.1.13.6 (Parity bit),

11 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

*Upstream requirements:* [RS\\_BRF\\_00129,](#page-15-3) [RS\\_BRF\\_02224,](#page-15-1) [RS\\_BRF\\_01472](#page-15-5)

During normal operation a simple test is executed and before going to sleep mode a more complex RAM test algorithm will be executed. The complex RAM test can not be executed during normal operation because of stronger interrupt

*Upstream requirements:* [RS\\_BRF\\_00129,](#page-15-3) [RS\\_BRF\\_02224,](#page-15-1) [RS\\_BRF\\_01504](#page-15-4)

conform to the project safety requirements.

**algorithms shall be selectable at runtime**

*Rationale:* Different levels of testing are available.

latency requirements.

*Dependencies:* [\[SRS\\_RamTst\\_13803\]](#page-9-0)

–

both.

only.

*Rationale:* Detect permanent faults in RAM.

• [\[4\]](#page-16-3) Tables 4, 5 and D.1

5.1.13.7 (RAM March test)

<span id="page-10-0"></span>**4.2.2 Normal Operation**

d

c

d

c

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-11-1"></span>**[SRS\_RamTst\_13823] A Test algorithm with medium coverage shall be available**

A safety measure which fulfils a diagnostic coverage of 90 % shall be available. It may be provided by hardware means, by an appropriate test algorithm, or

Support of EOL, start-up tests and where medium diagnostic coverage tests are required, e.g. if the latent fault metric of ISO 26262 for the ASIL level of the

• [\[5\]](#page-16-4) Table 33, clause 5.1.13.5 (RAM Pattern test), 5.1.13.6 (Parity bit),

A safety measure which fulfils a diagnostic coverage of 99 % shall be available. It may be provided by hardware means, by an appropriate test algorithm, or

Support of EOL, diligent start-up, shut-down or runtime tests and where high diagnostic coverage tests are required, e.g. if system has a safety goal with

• [\[5\]](#page-16-4) Table 33, clause 5.1.13.5 (RAM Pattern test), 5.1.13.6 (Parity bit),

It shall be possible to divide the RAM test execution into smaller pieces. With one call of the RAM test it shall be possible to execute only a part of the whole

<span id="page-11-0"></span>**[SRS\_RamTst\_13809] It shall be possible to divide the RAM test execution into**

5

12 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

safety goals of a system can be achieved with medium coverage.

<span id="page-11-2"></span>**[SRS\_RamTst\_13824] A Test algorithm with high coverage shall be available**

*Upstream requirements:* [RS\\_BRF\\_00129,](#page-15-3) [RS\\_BRF\\_02224,](#page-15-1) [RS\\_BRF\\_01472](#page-15-5)

d

c

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

**smaller pieces**

*Description:*

*Dependencies:* –

*Dependencies:* –

both.

both.

*Rationale:* Detect permanent faults in RAM.

RAM test.

high ISO 26262 ASIL rating.

• [\[4\]](#page-16-3) Tables 4, 5 and D.1

5.1.13.7 (RAM March test)

*Upstream requirements:* [RS\\_BRF\\_00129,](#page-15-3) [RS\\_BRF\\_02224,](#page-15-1) [RS\\_BRF\\_01048](#page-15-6)

*Rationale:* Detect permanent faults in RAM.

• [\[4\]](#page-16-3) Tables 4, 5 and D.1

5.1.13.7 (RAM March test)

*Upstream requirements:* [RS\\_BRF\\_00129,](#page-15-3) [RS\\_BRF\\_02224,](#page-15-1) [RS\\_BRF\\_01472](#page-15-5)

4

<span id="page-12-0"></span>**[SRS\_RamTst\_13810] Current status of RAM test execution per block shall be**

during compile time. This function shall be optional.

*Use Case:* Diagnostics may need to know if there has been errors occurred or not.

<span id="page-12-1"></span>**[SRS\_RamTst\_13820] RAM test execution status shall be provided by a notifica-**

*Use Case:* Diagnostics may need to know immediately if an error has been detected or not.

13 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

Information when error has been detected or test has been finished shall be provided to the user by a notification mechanism. This function shall be

RAM test execution status per block (RESULT\_NOT\_TESTED, RESULT\_OK, RESULT\_NOT\_OK, and RESULT\_UNDEFINED) shall be provided to the user. User shall have the possibility to get the status of the RAM test at any time. This shall be implemented as a get status interface and shall be configurable

*Rationale:* Avoid long interrupt disable times

–

**available through a get status interface** *Upstream requirements:* [RS\\_BRF\\_01056](#page-15-7)

–

*Upstream requirements:* [RS\\_BRF\\_01064](#page-15-8)

optional.

–

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

**tion mechanism**

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c

d

c

d

c

*Use Case:* Drivers who need short interrupt latency times

<span id="page-13-0"></span>**[SRS\_RamTst\_13811] The RAM test module shall be able to perform its tests in**

*Description:* The RAM test module shall be able to perform its tests in a non-destructive

*Use Case:* Destroying of all RAM data may lead to longer reaction times (e.g. wake up),

<span id="page-13-1"></span>**[SRS\_RamTst\_13812] The RAM test module shall be able to perform its tests in**

*Description:* The RAM test module shall be able to perform its tests in a destructive manner. The state of the RAM after testing shall be defined.

14 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

higher resource consumption (e.g.: EEPROM).

**a non-destructive manner**

*Dependencies:* –

**a destructive manner**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

d

c

d

c

*Upstream requirements:* [RS\\_BRF\\_02224,](#page-15-1) [RS\\_BRF\\_00129](#page-15-3)

manner. *Rationale:* Original data shall be preserved.

–

*Upstream requirements:* [RS\\_BRF\\_02224](#page-15-1)

–

*Rationale:* Original data does not need to be preserved.

<span id="page-14-0"></span>**4.3 Non-Functional Requirements (Qualities)**

*Upstream requirements:* [RS\\_BRF\\_02040](#page-15-9)

effect.

–

levels.

*Rationale:* Read back the value from a tested cell.

**quirements of the different ASIL levels of ISO 26262.** *Upstream requirements:* [RS\\_BRF\\_02048,](#page-15-10) [RS\\_BRF\\_02064](#page-15-11)

• [\[4\]](#page-16-3) Tables 4, 5 and D.1

5.1.13.7 (RAM March test)

*Use Case:* Controller with instruction or data queue may have such effects.

**count**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

d

c

d

c

<span id="page-14-1"></span>**[SRS\_RamTst\_13816] Effects of Instruction / Data queue shall be taken into ac-**

<span id="page-14-2"></span>**[SRS\_RamTst\_13825] The RAM Test Module shall be usable to comply with re-**

*Rationale:* Usability of AUTOSAR for sytems which need to comply with ISO 26262.

The RAM Test Module shall provide and document (fault models and fault coverage) diagnostic capability for permanent faults in RAMs to enable fulfillment of the latent fault metric targets of ISO 26262 for the different ASIL

• [\[5\]](#page-16-4) Table 33, clause 5.1.13.5 (RAM Pattern test), 5.1.13.6 (Parity bit),

15 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

When writing to a cell and after reading back this may lead to the problem that the read-back value comes from the data queue and not from the RAM cell to be tested. In that case instruction(s) have to be injected to eliminate such an

<span id="page-15-0"></span>**5 Requirements Tracing**

<span id="page-15-2"></span>**[RS\_BRF\_00057]** AUTOSAR shall define a memory

<span id="page-15-3"></span>**[RS\_BRF\_00129]** AUTOSAR shall support data

<span id="page-15-6"></span>**[RS\_BRF\_01048]** AUTOSAR module design shall

<span id="page-15-7"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-15-8"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-15-4"></span>**[RS\_BRF\_01504]** AUTOSAR shall handle memory

<span id="page-15-9"></span>**[RS\_BRF\_02040]** AUTOSAR BSW and RTE shall

<span id="page-15-10"></span>**[RS\_BRF\_02048]** AUTOSAR shall support usage of

<span id="page-15-11"></span>**[RS\_BRF\_02064]** AUTOSAR shall use hardware

<span id="page-15-1"></span>**[RS\_BRF\_02224]** AUTOSAR shall support run-time

**Requirement Description Satisfied by**

corruption detection and protection

support modules to cooperate in a multitasking environment

provide standardized interfaces

upper layer modules

ensure data consistency

communication data integrity

to enhance safety

mechanisms

hardware tests

callback functions in order to access

corruption resulting from ECU sleep

hardware memory protection features

<span id="page-15-5"></span>**[RS\_BRF\_01472]** AUTOSAR shall support modes [\[SRS\\_RamTst\\_13822\]](#page-10-2) [\[SRS\\_RamTst\\_13823\]](#page-11-1)

**Table 5.1: Requirements Tracing**

16 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest

mapping mechanism

of these.

The following table references the features specified in [\[6\]](#page-16-5) and links to the fulfillments

[\[SRS\\_RamTst\\_13802\]](#page-9-1)

[\[SRS\\_RamTst\\_13824\]](#page-11-2)

[\[SRS\\_RamTst\\_13809\]](#page-11-0)

[\[SRS\\_RamTst\\_13810\]](#page-12-0)

[\[SRS\\_RamTst\\_13820\]](#page-12-1)

[\[SRS\\_RamTst\\_13824\]](#page-11-2)

[\[SRS\\_RamTst\\_13804\]](#page-10-1)

[\[SRS\\_RamTst\\_13816\]](#page-14-1)

[\[SRS\\_RamTst\\_13825\]](#page-14-2)

[\[SRS\\_RamTst\\_13825\]](#page-14-2)

[\[SRS\\_RamTst\\_13824\]](#page-11-2)

[\[SRS\\_RamTst\\_13800\]](#page-8-5) [\[SRS\\_RamTst\\_13801\]](#page-8-0) [\[SRS\\_RamTst\\_13804\]](#page-10-1) [\[SRS\\_RamTst\\_13809\]](#page-11-0) [\[SRS\\_RamTst\\_13811\]](#page-13-0) [\[SRS\\_RamTst\\_13812\]](#page-13-1) [\[SRS\\_RamTst\\_13822\]](#page-10-2) [\[SRS\\_RamTst\\_13823\]](#page-11-1)

[\[SRS\\_RamTst\\_13803\]](#page-9-0) [\[SRS\\_RamTst\\_13804\]](#page-10-1) [\[SRS\\_RamTst\\_13809\]](#page-11-0) [\[SRS\\_RamTst\\_13811\]](#page-13-0) [\[SRS\\_RamTst\\_13822\]](#page-10-2) [\[SRS\\_RamTst\\_13823\]](#page-11-1)

<span id="page-16-0"></span>**6 References**

<span id="page-16-2"></span>[2] Glossary

<span id="page-16-1"></span>[1] Standardization Template

<https://www.iso.org>

<https://www.iso.org>

<https://www.iso.org>

AUTOSAR\_FO\_TR\_Glossary

opment at the hardware level

AUTOSAR\_FO\_TPS\_StandardizationTemplate

application of ISO 26262 to semiconductors

<span id="page-16-5"></span>[6] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

[3] ISO 26262 (all parts) – Road vehicles – Functional Safety

<span id="page-16-3"></span>[4] ISO 26262-5:2018 – Road vehicles – Functional Safety – Part 5: Product devel-

<span id="page-16-4"></span>[5] ISO 26262-11:2018 – Road vehicles – Functional Safety – Part 11: Guideline on

17 of 17 Document ID 114: AUTOSAR\_CP\_RS\_RAMTest