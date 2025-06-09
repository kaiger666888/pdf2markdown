Test Manager on start up and

No content changes

Final to published

Editorial changes

Editorial changes

Initial Release

Changed Document Status from

1 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on Hardware

shutdown

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 760

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

up and shutdown

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

2 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

up and shutdown

 Scope of Document [.......................................................................................](#page-3-0) 4 Conventions to be used [.................................................................................](#page-4-0) 5 [Acronyms and abbreviations..........................................................................](#page-5-0) 6 Functional Overview [......................................................................................](#page-6-0) 7

4.1 [Functional Requirements...............................................................................](#page-7-0) 8

6.1 [Deliverables of AUTOSAR...........................................................................](#page-11-1) 12 6.2 [Related standards and norms......................................................................](#page-11-2) 12

5 Requirements Tracing [.................................................................................](#page-10-0) 11 6 References [..................................................................................................](#page-11-0) 12

**Table of Contents**

3 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

up and shutdown

This document lists the requirements applicable to the design of the HTMSS module

<span id="page-3-0"></span>**1 Scope of Document**

of AUTOSAR.

4 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

up and shutdown

The representation of requirements in AUTOSAR documents follows the table

The representation of requirements in AUTOSAR documents follows the table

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

In requirements, the following specific semantics are used

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

<span id="page-4-0"></span>**2 Conventions to be used**

specified in [TPS\_STDT\_00078].

of the specification.

provides.)

prohibition of the specification.

specified in [5].

5 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

*Description:*

ECUM Electronic Control Unit Manager

MSTP Microcontroller Specific Test Package

HTMSS Hardware Test Management startup shutdown

ADC Analog to Digital converter

ECU Electronic Control Unit

MCU Micro Controller Unit

BIST Built In Self Test BSW Basic Software

*Abbreviation / Acronym:*

6 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

up and shutdown

The purpose of this module is to provide an infrastructure for integrating/transforming the microcontroller manufacturer specific start up and shutdown tests (e.g. BIST) test

The basic functionalities of this module includes collecting the test results/status from the MSTP, configure MSTP tests, start tests execution, provide the MSTP test status to EcuM module and application SWC to evaluate the test results for the system

The HTMSS module integrates on the level of the AUTOSAR BSW service layer. Below figure shows the functional integration of the HTMSS module in AUTOSAR

results/status within the AUTOSAR standard software platform.

<span id="page-6-0"></span>**4 Functional Overview**

behavior.

software platform.

7 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

**Figure 1 HTMSS interaction overview**

startup and shutdown tests on the device under development The test results/status are available to the HTMSS module access

It shall be possible to run Microcontroller Specific Test Package (MSTP)

It shall be possible to configure the MSTP start up and shutdown tests via

The HTMSS module pre-integration requirements are:

HTMSS module

up and shutdown

<span id="page-7-0"></span>**4.1 Functional Requirements**

*Type:* Valid

*Type:* Valid

*Supporting Material:* ⌋( FS\_HTMSS\_00001)

*Dependencies: Supporting Material:* ⌋( FS\_HTMSS\_00001)

⌈

⌈

⌈

**4.1.1 Configuration requirements of HTMSS and MSTP tests**

**up and shutdown tests**

*Dependencies:* [SRS\_HTMSS\_00002]

**4.1.2 Main functionalities of HTMSS** 

*Type:* Valid

*Supporting Material:* ⌋( FS\_HTMSS\_00001)

**the MSTP tests results**

*Rationale:* The MSTP test results shall be accessible

microcontroller. *Dependencies:* [SRS\_HTMSS\_00001], [SRS\_HTMSS\_00002]

shutdown tests

integrator requirements

in the module configuration set

**tests at individual hardware resource level**

**4.1.1.1 [SRS\_HTMSS\_00001] The HTMSS shall allow configuration of start** 

*Description:* It shall be possible to configure the microcontroller specific start up and

*Rationale:* It is necessary to be able to select and configure the tests based on HTMSS

*Use Case:* The HTMSS configuration developer maps the microcontroller specific tests

**4.1.1.2 [SRS\_HTMSS\_00002] The HTMSS shall allow the configuration of**

*Description:* It shall be possible to test the individual hardware resources (e.g. selected via module / channel ID) on the given hardware

*Use Case:* The user may need to test all the hardware resources under test (used and

have influence on the rest of the microcontroller.

**4.1.2.1 [SRS\_HTMSS\_00003] The HTMSS shall provide a service to collect** 

considered under test (e.g. 2 separate ADC hardware units). In this example,

unused), since certain microcontroller manufacturer may state that there is no guarantee that errors in unused hardware resource do not propagate or

it may be possible to test/obtain result for each ADC unit individually.

*Rationale:* The given hardware may contain two hardware unit for the resource

8 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

*Description:* The HTMSS shall collect and provide the test results of all executed tests

*Use Case:* Having the tests results details, shall convey the fault status of the

up and shutdown

**4.1.2.2 [SRS\_HTMSS\_00004] The HTMSS shall provide a mechanism to share the test results with the application layer software**

*Description:* The current MSTP test results shall be provided to the application layer

*Use Case:* The application software shall maintain the safe state based on the test

system may result in going to a safe state *Dependencies:* [SRS\_HTMSS\_00001], [SRS\_HTMSS\_00002], [SRS\_HTMSS\_00004]

Below HTMSS module functions shall be integrated in the ECUM module.

**4.1.3.1 [SRS\_HTMSS\_00005] The HTMSS shall provide a service to** 

*Description:* It shall be possible to configure the start up and shutdown tests during the ECUM start up phase via HTMSS interface *Rationale:* Initialization is required to pre-initialize the variables of HTMSS and the

**4.1.3.2 [SRS\_HTMSS\_00006] The HTMSS shall provide a service to trigger** 

phase and shutdown tests during ECUM shut down phase via HTMSS

shut down tests shall be performed during the ECUM shutdown phase

*Use Case:* During MCU start up the hardware is initialised to execute MSTP tests

*Description:* It shall be possible to trigger the start up tests during the ECUM start up

*Rationale:* The start up tests shall be performed during ECUM start up phase and the

*Use Case:* During ECU start up and shutdown phase the configured MSTP tests are

provided service function

triggered for its execution

**configure/Initialise the MSTP tests during ECUM start up phase**

*Rationale:* The applicative software evaluates and react on critical errors to ensure the

safe state (e.g. change from normal run time to a degradation mode)

results. E.g. a critical error judged according to the safety goals of the

software during RUN time

**4.1.3 ECUM integration functionalities of HTMSS**

MSTP tests

**the tests execution**

*Dependencies:* [SRS\_HTMSS\_00001], [SRS\_HTMSS\_00002]

⌈

⌈

⌈

*Type:* Valid

*Type:* Valid

*Type:* Valid

*Supporting Material:* ⌋( FS\_HTMSS\_00001)

*Dependencies: Supporting Material:* ⌋( FS\_HTMSS\_00001)

*Supporting Material:* ⌋( FS\_HTMSS\_00001)

9 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

up and shutdown

**4.1.4 Fault Operation**

*Type:* Valid

⌈

*Dependencies: Supporting Material:* ⌋( FS\_HTMSS\_00001)

10 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

**4.1.4.1 [SRS\_HTMSS\_00007] HTMSS shall provide callout options to** 

*Description:* On test failure (critical error conditions) it shall be possible to initiate error

*Use Case:* The ECU software need to react to the test failures by preparing the system

**handle the test failure conditions**

hooks as callout functions. *Rationale:* e.g. React to test failure to initiate ECU reset, safe state etc…

state (e.g. reset, halt, safe state)

up and shutdown

SRS\_HTMSS\_00004, SRS\_HTMSS\_00005, SRS\_HTMSS\_00006,

<span id="page-10-0"></span>**5 Requirements Tracing**

TR\_HWTestManagementIntegrationGuide).

**Requirement Description Satisfied by**

other documents in AUTOSAR (i.e. FS\_HTMSS\_00001 is specified in

FS\_HTMSS\_00001 - SRS\_HTMSS\_00001, SRS\_HTMSS\_00002, SRS\_HTMSS\_00003,

SRS\_HTMSS\_00007

Note: Currently HTMSS concept results are self contained hence, it does not refer

11 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-11-0"></span>**6 References**

<span id="page-11-1"></span>**6.1 Deliverables of AUTOSAR**

[AUTOSAR\\_EXP\\_LayeredSoftwareArchitecture.pdf](https://svn.autosar.org/repos/work/24_Sources/branches/R4.0/SWS_ECUStateManager_078/AUTOSAR_SWS_ECUStateManager.pdf) 

The ISO26262 part 5 chapter 8 requirements for hardware architecture metrics.

TR\_HWTestManagementIntegrationGuide.pdf

AUTOSAR\_SWS\_HTMSS.pdf

<span id="page-11-2"></span>**6.2 Related standards and norms**

[1] Layered Software Architecture

[2] Technical report HTMSS

[3] Specification of HTMSS

12 of 12 Document ID 760: AUTOSAR\_SRS\_HWTestManager - AUTOSAR confidential -

up and shutdown