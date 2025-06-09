1 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on RAM Test

No content changes

Final to published

Editorial changes

corrections Editorial changes

Editorial changes

Editorial changes

Changed Document Status from

Removed obsolete references

Add section 5 Requirements Tracing

Update of the document for Diverse

Formal update of the document

Modified SRS\_RamTst\_13801

Adjustment to ISO 26262

Legal disclaimer revised

Legal disclaimer revised

extended

Document meta information

Small layout adaptations made

template and requirements tracing

**Date Release Changed by Change Description**

Release Management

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

**Document Identification No** 114

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Initial release

 [BSW13814] rejected "modified Hamming code" test removed

2 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

4 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

1 [Scope of this document..........................................................................................](#page-4-0) 5

2 [How to read this document.....................................................................................](#page-5-0) 6

2.1 [Conventions used.........................................................................................](#page-5-1) 6

2.2 [Requirement structure..................................................................................](#page-5-2) 6

3 Acronyms and abbreviations [..................................................................................](#page-7-0) 8

4 [Functional Overview...............................................................................................](#page-8-0) 9

5 Requirements Tracing [..........................................................................................](#page-9-0) 10

6 [Requirements Specification..................................................................................](#page-10-0) 11

6.1 [Functional Requirements............................................................................](#page-10-1) 11

6.2 [Non-Functional Requirements....................................................................](#page-14-0) 15

[taken into account.................................................................................](#page-14-1) 15

[comply with requirements of the different ASIL levels of ISO 26262.....](#page-14-2) 15

6.2.1 [\[SRS\\_RamTst\\_13816\] Effects of Instruction / Data queue shall be](#page-14-1) 

6.2.2 [\[SRS\\_RamTst\\_13825\] The RAM Test Module shall be usable to](#page-14-2) 

7 [References...........................................................................................................](#page-15-0) 16

7.1 Deliverables of AUTOSAR [.........................................................................](#page-15-1) 16

7.2 Related standards and norms [....................................................................](#page-15-2) 16

6.1.1 [Configuration.........................................................................................](#page-10-2) 11 6.1.2 [Normal Operation..................................................................................](#page-11-0) 12

**Table of Contents**

5 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of this document**

This document specifies requirements on the module RAM Test.

This document covers requirements only for software algorithms to check the RAM.

A hardware RAM check (like ECC check) is not in the scope of this document.

6 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

<span id="page-5-0"></span>**2 How to read this document**

**2.1 Conventions used**

specified in [5].

<span id="page-5-1"></span>unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

any behaviour described with this label.

choosing a different course.

feature the option provides.)

under the following headlines (where applicable):

<span id="page-5-2"></span>**2.2 Requirement structure**

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behaviour is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

7 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

8 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Acronym: Description:* ECU Electric Control Unit

MCU Microcontroller Unit NMI Non maskable interrupt OS Operating System

*Abbreviation: Description:* STD Standard REQ Requirement

expected to be known.

EOL End Of Line

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

MCAL Microcontroller Abstraction Layer

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package

UNINIT Uninitialized (= not initialized)

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration' MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is

As this is a document from professionals for professionals, all other terms are

9 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Functional Overview**

This module has the task to test the RAM memory area by software.

10 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Requirements Tracing**

RS\_BRF\_00057 AUTOSAR shall define a

RS\_BRF\_00129 AUTOSAR shall support

RS\_BRF\_01048 AUTOSAR module design

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

modules

RS\_BRF\_01472 AUTOSAR shall support modes

RS\_BRF\_01504 AUTOSAR shall handle

RS\_BRF\_02040 AUTOSAR BSW and RTE

RS\_BRF\_02048 AUTOSAR shall support

RS\_BRF\_02064 AUTOSAR shall use

RS\_BRF\_02224 AUTOSAR shall support

from ECU sleep

shall ensure data consistency

RS\_BRF\_01064 AUTOSAR BSW shall

environment

memory mapping mechanism

and protection

data corruption detection

shall support modules to cooperate in a multitasking

shall provide standardized

provide callback functions in order to access upper layer

memory corruption resulting

usage of hardware memory protection features to enhance safety

hardware communication data integrity mechanisms

run-time hardware tests

**Requirement Description Satisfied by**

SRS\_RamTst\_13802

SRS\_RamTst\_13824

SRS\_RamTst\_13809

SRS\_RamTst\_13810

SRS\_RamTst\_13820

SRS\_RamTst\_13824

SRS\_RamTst\_13804

SRS\_RamTst\_13816

SRS\_RamTst\_13825

SRS\_RamTst\_13825

SRS\_RamTst\_13824

SRS\_RamTst\_13803, SRS\_RamTst\_13804, SRS\_RamTst\_13809, SRS\_RamTst\_13811, SRS\_RamTst\_13822, SRS\_RamTst\_13823,

SRS\_RamTst\_13822, SRS\_RamTst\_13823,

SRS\_RamTst\_13800, SRS\_RamTst\_13801, SRS\_RamTst\_13804, SRS\_RamTst\_13809, SRS\_RamTst\_13811, SRS\_RamTst\_13812, SRS\_RamTst\_13822, SRS\_RamTst\_13823,

11 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

**6.1.1.1 [SRS\_RamTst\_13800] The number of tested cells shall be changeable at** 

*Description:* To react on different requirements (sleep, driving cycle) the user shall have

*Use Case:* When car is driven the system interrupt locking time must be much shorter

**6.1.1.2 [SRS\_RamTst\_13801] Test cell size shall be a published parameter**

*Use Case:* Runtime optimization by implementer due to controller properties.

**6.1.1.3 [SRS\_RamTst\_13802] Multiple RAM areas shall be configurable at post** 

*Description:* It shall be possible to configure multiple RAM areas (by configuring their start

guarantee to update the status of the other block.

*Use Case:* User shall have the possibility to configure the memory mapping.

*Description:* The implementer shall chose the test cell size (bit, byte, word, long word) for

than in case of sleep mode.

the possibility to change the number of tested cells per cycle "online".

a specific test implementation according to the controller properties. This parameter shall be published to the integrator along with a specific

and end address). If two RAM areas overlap and an error is detected in the overlapping region while testing one of the blocks, the driver does not

<span id="page-10-0"></span>**6 Requirements Specification**

*Rationale:* Influences the interrupt disable times.

implementation..

<span id="page-10-1"></span>**6.1 Functional Requirements**

<span id="page-10-2"></span>**6.1.1 Configuration**

**runtime**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**build/ link time**

*Type:* valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_00057)

⌋(RS\_BRF\_02224)

⌋(RS\_BRF\_02224)

*Type:* Valid

⌈

⌈

⌈

12 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

**6.1.1.4 [SRS\_RamTst\_13803] A subset of available RAM Test algorithms shall** 

*Description:* The user shall select at pre-compile time the available algorithms which matches to the project safety requirements.

*Use Case:* Depending on ECU safety analysis different RAM test algorithms should be

**6.1.1.5 [SRS\_RamTst\_13804] A subset of the pre-compile time selected RAM** 

*Description:* The user shall select the test algorithms from those available at runtime to conform to the project safety requirements.

*Use Case:* During normal operation a simple test is executed and before going to sleep

**6.1.2.1 [SRS\_RamTst\_13822] A safety mechanism with low coverage shall be** 

*Description:* A safety measure which fulfils a diagnostic coverage of 60% shall be

*Use Case:* Support of EOL, quick start-up tests and where low diagnostic coverage

*Supporting Material:* ISO 26262-5:2011, Tables 4, 5, D.1 and D.6, sections D.2.5.1, D.2.5.2 and

**Check test algorithms shall be selectable at runtime**

interrupt latency requirements.

selectable. To save ROM space the algorithms should be selectable at

mode a more complex RAM test algorithm will be executed. The complex RAM test can not be executed during normal operation because of stronger

available. It may be provided by hardware means, by an appropriate test

tests are required, e.g. if system has safety goals with low ISO 26262 ASIL

**be selectable at pre-compile time**

compile time

*Rationale:* Different levels of testing are available.

⌋(RS\_BRF\_00129,RS\_BRF\_02224,RS\_BRF\_01504)

algorithm, or both.

*Rationale:* Detect permanent faults in RAM.

rating only.

D.2.5.3 ⌋(RS\_BRF\_00129, RS\_BRF\_02224,RS\_BRF\_01472)

*Dependencies:* [SRS\_RamTst\_13803]

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Supporting Material:* --

<span id="page-11-0"></span>**6.1.2 Normal Operation**

**available**

*Type:* New

*Dependencies:* --

⌋(RS\_BRF\_00129)

*Rationale:* Avoid unused code.

⌈

⌈

⌈

13 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

**6.1.2.5 [SRS\_RamTst\_13810] Current status of RAM test execution per block** 

**6.1.2.2 [SRS\_RamTst\_13823] A Test algorithm with medium coverage shall be** 

*Description:* A safety measure which fulfils a diagnostic coverage of 90 % shall be

*Use Case:* Support of EOL, start-up tests and where medium diagnostic coverage tests

*Supporting Material:* ISO 26262-5:2011, Tables 4, 5, D.1 and D.6, sections D.2.5.1, D.2.5.2 and

**6.1.2.3 [SRS\_RamTst\_13824] A Test algorithm with high coverage shall be** 

*Description:* A safety measure which fulfils a diagnostic coverage of 99 % shall be

*Use Case:* Support of EOL, diligent start-up, shut-down or runtime tests and where high

*Supporting Material:* ISO 26262-5:2011, Tables 4, 5, D.1 and D.6, sections D.2.5.1, D.2.5.2 and

*Description:* It shall be possible to divide the RAM test execution into smaller pieces. With

**6.1.2.4 [SRS\_RamTst\_13809] It shall be possible to divide the RAM test** 

algorithm, or both.

algorithm, or both.

high ISO 26262 ASIL rating.

*Rationale:* Detect permanent faults in RAM.

D.2.5.3 ⌋( RS\_BRF\_00129, RS\_BRF\_02224,RS\_BRF\_01472)

whole RAM test.

*Use Case:* Drivers who need short interrupt latency times

**shall be available through a get status interface**

**execution into smaller pieces**

*Rationale:* Avoid long interrupt disable times

⌋( RS\_BRF\_00129, RS\_BRF\_02224,RS\_BRF\_01048)

*Rationale:* Detect permanent faults in RAM.

D.2.5.3 ⌋( RS\_BRF\_00129, RS\_BRF\_02224,RS\_BRF\_01472)

available. It may be provided by hardware means, by an appropriate test

are required, e.g. if the latent fault metric of ISO 26262 for the ASIL level of the safety goals of a system can be achieved with medium coverage.

available. It may be provided by hardware means, by an appropriate test

diagnostic coverage tests are required, e.g. if system has a safety goal with

one call of the RAM test it shall be possible to execute only a part of the

**available**

*Type:* New

*Dependencies:* --

**available**

*Type:* New

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌈

⌈

⌈

⌈

14 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

*Description:* RAM test execution status per block (RESULT\_NOT\_TESTED,

*Use Case:* Diagnostics may need to know if there has been errors occurred or not.

**6.1.2.6 [SRS\_RamTst\_13820] RAM test execution status shall be provided by a** 

*Description:* Information when error has been detected or test has been finished shall be

*Use Case:* Diagnostics may need to know immediately if an error has been detected or

**6.1.2.7 [SRS\_RamTst\_13811] The RAM test module shall be able to perform its** 

*Description:* The RAM test module shall be able to perform its tests in a non-destructive

*Use Case:* Destroying of all RAM data may lead to longer reaction times (e.g. wake up), higher resource consumption (e.g.: EEPROM)

**6.1.2.8 [SRS\_RamTst\_13812] The RAM test module shall be able to perform its** 

*Description:* The RAM test module shall be able to perform its tests in a destructive

manner. The state of the RAM after testing shall be defined.

optional.

optional.

not.

**tests in a non-destructive manner**

manner. *Rationale:* Original data shall be preserved

**notification mechanism**

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_02224,RS\_BRF\_00129)

**tests in a destructive manner**

*Rationale:* Original data does not need to be preserved

⌋( RS\_BRF\_01064)

⌋(RS\_BRF\_01056)

⌈

⌈

⌈

RESULT\_OK, RESULT\_NOT\_OK, and RESULT\_UNDEFINED) shall be provided to the user. User shall have the possibility to get the status of the RAM test at any time. This shall be implemented as a get status interface and shall be configurable during compile time. This function shall be

provided to the user by a notification mechanism. This function shall be

15 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

*Supporting Material:* --

**into account**

*Type:* valid

⌋(RS\_BRF\_02040)

*Dependencies:* -- *Supporting Material:* --

*Type:* New

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_02048,RS\_BRF\_02064)

levels.

D.2.5.3

⌈

⌈

<span id="page-14-0"></span>**6.2 Non-Functional Requirements**

such an effect. *Rationale:* Read back the value from a tested cell

<span id="page-14-1"></span>**6.2.1 [SRS\_RamTst\_13816] Effects of Instruction / Data queue shall be taken** 

*Description:* When writing to a cell and after reading back this may lead to the problem

that the read-back value comes from the data queue and not from the RAM cell to be tested. In that case instruction(s) have to be injected to eliminate

coverage) diagnostic capability for permanent faults in RAMs to enable fulfillment of the latent fault metric targets of ISO 26262 for the different ASIL

**6.2.2 [SRS\_RamTst\_13825] The RAM Test Module shall be usable to comply** 

*Description:* The RAM Test Module shall provide and document (fault models and fault

*Rationale:* Usability of AUTOSAR for sytems which need to comply with ISO 26262.

*Supporting Material:* ISO 26262-5:2011, Tables 4, 5, D.1 and D.6, sections D.2.5.1, D.2.5.2 and

<span id="page-14-2"></span>**with requirements of the different ASIL levels of ISO 26262.**

*Use Case:* Controller with instruction or data queue may have such effects

⌋( RS\_BRF\_02224)

16 of 16 Document ID 114: AUTOSAR\_SRS\_RAMTest - AUTOSAR confidential -

**[6]** CEI/IEC 61508-2:2000: Requirements for electrical/electronic/programmable

<span id="page-15-0"></span>**7 References**

**[1]** Glossary

<span id="page-15-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[3]** General Requirements on Basic Software Modules

AUTOSAR\_TPS\_StandardizationTemplate.pdf

**[2]** Layered Software Architecture

**[4]** General Requirements on SPAL

**[5]** Software Standardization Template

<span id="page-15-2"></span>**7.2 Related standards and norms**

electronic safety-related systems