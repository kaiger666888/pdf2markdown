Requirements on Hardware Test

Manager on start up and

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

published

• Changed Document Status from Final to

• Made FS\_HTMSS\_00001 as dependency instead of uptrace

shutdown

**Document Change History**

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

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

**Document Identification No** 760

up and shutdown

4

2 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

• Initial Release

AUTOSAR Release Management

2016-11-30 4.3.0

up and shutdown

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

up and shutdown

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-12-0) 13

[6 References](#page-13-0) 14

4 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

[6.1 Deliverables of AUTOSAR](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.2 Related standards and norms](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Configuration requirements of HTMSS and MSTP tests](#page-8-1) . . . . 9 [4.2.2 Main functionalities of HTMSS](#page-9-0) . . . . . . . . . . . . . . . . . . 10 [4.2.3 ECUM integration functionalities of HTMSS](#page-9-1) . . . . . . . . . . . 10 [4.2.4 Fault Operation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

up and shutdown

This document lists the requirements applicable to the design of the HTMSS module

5 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

<span id="page-4-0"></span>**1 Scope of Document**

of AUTOSAR.

up and shutdown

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

6 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

([\[1\]](#page-13-3)).

Traceability ([\[1\]](#page-13-3)).

force of these words.

the specification.

different course.

this label.

provides.)

up and shutdown

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

ADC Analog to Digital converter

ECUM Electronic Control Unit Manager

MSTP Microcontroller Specific Test Package

Abbreviation / Acronym: Description:

BIST Built In Self Test BSW Basic Software ECU Electronic Control Unit

MCU Micro Controller Unit

Manager that are not included in the AUTOSAR Glossary [\[2\]](#page-13-4).

HTMSS Hardware Test Management startup shutdown

The glossary below includes acronyms and abbreviations relevant to CP RS HWTest-

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

7 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

up and shutdown

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

Manager.

platform.

module

This chapter describes all requirements driving the work to define the CP RS HWTest-

The purpose of this module is to provide an infrastructure for integrating/transforming the microcontroller manufacturer specific start up and shutdown tests (e.g. BIST) test

The basic functionalities of this module includes collecting the test results/status from the MSTP, configure MSTP tests, start tests execution, provide the MSTP test status to EcuM module and application SWC to evaluate the test results for the system behavior.

The HTMSS module integrates on the level of the AUTOSAR BSW service layer. Below figure shows the functional integration of the HTMSS module in AUTOSAR software

**Figure 4.1: HTMSS interaction overview**

• It shall be possible to run Microcontroller Specific Test Package (MSTP) startup

• It shall be possible to configure the MSTP start up and shutdown tests via HTMSS

8 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

The HTMSS module pre-integration requirements are:

and shutdown tests on the device under development

• The test results/status are available to the HTMSS module access

results/status within the AUTOSAR standard software platform.

up and shutdown

<span id="page-8-0"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00010](#page-12-1)

*Dependencies:* [\[SRS\\_HTMSS\\_00002\]](#page-8-2)

**vidual hardware resource level**

shutdown tests

integrator requirements

*Upstream requirements:* [RS\\_Main\\_00010,](#page-12-1) [RS\\_Main\\_00011](#page-12-2)

the module configuration set

**down tests**

d

c

d

c

*Rationale:*

*Use Case:*

*Dependencies:*

<span id="page-8-1"></span>**4.2.1 Configuration requirements of HTMSS and MSTP tests**

<span id="page-8-3"></span>**[SRS\_HTMSS\_00001] The HTMSS shall allow configuration of start up and shut-**

*Description:* It shall be possible to configure the microcontroller specific start up and

*Rationale:* It is necessary to be able to select and configure the tests based on HTMSS

*Use Case:* The HTMSS configuration developer maps the microcontroller specific tests in

<span id="page-8-2"></span>**[SRS\_HTMSS\_00002] The HTMSS shall allow the configuration of tests at indi-**

*Description:* It shall be possible to test the individual hardware resources (e.g. selected via

possible to test/obtain result for each ADC unit individually.

9 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

The given hardware may contain two hardware unit for the resource considered under test (e.g. 2 separate ADC hardware units). In this example, it may be

The user may need to test all the hardware resources under test (used and unused), since certain microcontroller manufacturer may state that there is no guarantee that errors in unused hardware resource do not propagate or have

module / channel ID) on the given hardware

influence on the rest of the microcontroller.

up and shutdown

<span id="page-9-2"></span>**[SRS\_HTMSS\_00003] The HTMSS shall provide a service to collect the MSTP**

*Description:* The HTMSS shall collect and provide the test results of all executed tests

<span id="page-9-3"></span>**[SRS\_HTMSS\_00004] The HTMSS shall provide a mechanism to share the test**

*Description:* The current MSTP test results shall be provided to the application layer

Below HTMSS module functions shall be integrated in the ECUM module.

10 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

*Rationale:* The applicative software evaluates and react on critical errors to ensure the

safe state (e.g. change from normal run time to a degradation mode)

The application software shall maintain the safe state based on the test results. E.g. a critical error judged according to the safety goals of the system may

*Use Case:* Having the tests results details, shall convey the fault status of the

<span id="page-9-0"></span>**4.2.2 Main functionalities of HTMSS**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-12-1) [RS\\_Main\\_00011](#page-12-2)

*Rationale:* The MSTP test results shall be accessible

*Upstream requirements:* [RS\\_Main\\_00010,](#page-12-1) [RS\\_Main\\_00011](#page-12-2)

software during RUN time

result in going to a safe state *Dependencies:* [\[SRS\\_HTMSS\\_00001\]](#page-8-3), [\[SRS\\_HTMSS\\_00002\]](#page-8-2)

<span id="page-9-1"></span>**4.2.3 ECUM integration functionalities of HTMSS**

*Dependencies:* [\[SRS\\_HTMSS\\_00001\]](#page-8-3), [\[SRS\\_HTMSS\\_00002\]](#page-8-2)

microcontroller.

**results with the application layer software**

**tests results**

d

c

d

c

*Use Case:*

up and shutdown

<span id="page-10-1"></span>**[SRS\_HTMSS\_00005] The HTMSS shall provide a service to configure/Initialise**

*Description:* It shall be possible to configure the start up and shutdown tests during the

*Use Case:* During MCU start up the hardware is initialised to execute MSTP tests

*Rationale:* Initialization is required to pre-initialize the variables of HTMSS and the MSTP

<span id="page-10-2"></span>**[SRS\_HTMSS\_00006] The HTMSS shall provide a service to trigger the tests ex-**

*Rationale:* The start up tests shall be performed during ECUM start up phase and the shut down tests shall be performed during the ECUM shutdown phase

<span id="page-10-3"></span>**[SRS\_HTMSS\_00007] HTMSS shall provide callout options to handle the test**

*Description:* On test failure (critical error conditions) it shall be possible to initiate error

5

11 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

*Use Case:* During ECU start up and shutdown phase the configured MSTP tests are

It shall be possible to trigger the start up tests during the ECUM start up phase and shutdown tests during ECUM shut down phase via HTMSS provided

ECUM start up phase via HTMSS interface

**the MSTP tests during ECUM start up phase**

tests

d

c

d

c

d

**ecution**

*Description:*

*Dependencies:*

<span id="page-10-0"></span>**4.2.4 Fault Operation**

**failure conditions**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-12-1) [RS\\_Main\\_00011](#page-12-2)

*Dependencies:* [\[SRS\\_HTMSS\\_00001\]](#page-8-3), [\[SRS\\_HTMSS\\_00002\]](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00010,](#page-12-1) [RS\\_Main\\_00011](#page-12-2)

service function

triggered for its execution

*Upstream requirements:* [RS\\_Main\\_00010,](#page-12-1) [RS\\_Main\\_00011](#page-12-2)

hooks as callout functions.

*Rationale:* e.g. React to test failure to initiate ECU reset, safe state etc.

up and shutdown

4

12 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

*Use Case:* The ECU software need to react to the test failures by preparing the system

state (e.g. reset, halt, safe state)

*Dependencies:*

c

up and shutdown

[\[SRS\\_HTMSS\\_00003\]](#page-9-2) [\[SRS\\_HTMSS\\_00004\]](#page-9-3) [\[SRS\\_HTMSS\\_00005\]](#page-10-1) [\[SRS\\_HTMSS\\_00006\]](#page-10-2)

[\[SRS\\_HTMSS\\_00004\]](#page-9-3) [\[SRS\\_HTMSS\\_00005\]](#page-10-1) [\[SRS\\_HTMSS\\_00006\]](#page-10-2) [\[SRS\\_HTMSS\\_00007\]](#page-10-3)

[\[SRS\\_HTMSS\\_00007\]](#page-10-3)

The following table references the features specified in [\[3\]](#page-13-5) and links to the fulfillments

<span id="page-12-1"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[SRS\\_HTMSS\\_00001\]](#page-8-3) [\[SRS\\_HTMSS\\_00002\]](#page-8-2)

<span id="page-12-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[SRS\\_HTMSS\\_00002\]](#page-8-2) [\[SRS\\_HTMSS\\_00003\]](#page-9-2)

**Table 5.1: Requirements Tracing**

13 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

<span id="page-12-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

of these.

up and shutdown

<span id="page-13-0"></span>**6 References**

<span id="page-13-4"></span>[2] Glossary

<span id="page-13-1"></span>**6.1 Deliverables of AUTOSAR**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-13-5"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-13-2"></span>**6.2 Related standards and norms**

AUTOSAR\_FO\_TPS\_StandardizationTemplate

The ISO26262 part 5 chapter 8 requirements for hardware architecture metrics.

14 of 14 Document ID 760: AUTOSAR\_CP\_RS\_HWTestManager

<span id="page-13-3"></span>[1] Standardization Template

up and shutdown