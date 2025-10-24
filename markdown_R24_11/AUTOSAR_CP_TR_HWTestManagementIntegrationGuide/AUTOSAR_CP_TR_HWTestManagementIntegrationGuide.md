Specification and Integration of

Hardware Test Management at

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Minor corrections

• Editorial changes

5

1 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

published

• Changed Document Status from Final to

start up and shutdown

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

**Document Identification No** 804

Management at start up and shutdown

4

2 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

• Inital Release

AUTOSAR Release Management

2016-11-30 4.3.0

Management at start up and shutdown

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management at start up and shutdown

[1 Scope of this document](#page-4-0) 5

[2 Definition of terms and acronyms](#page-5-0) 6

[3 Related Documentation](#page-6-0) 7

[4 Objective](#page-7-0) 8

[5 Goal](#page-8-0) 9

[6 Motivation](#page-9-0) 10

[7 Use Case](#page-10-0) 11

[8 Constraints and assumptions](#page-11-0) 12

[9 HTMSS AUTOSAR integration approach](#page-12-0) 13

[10 HTMSS Feature Description](#page-13-0) 14

[11 AUTOSAR Architecture solution](#page-14-0) 15

[12 Integration requirements in AUTOSAR SW architecture](#page-15-0) 16

[13 Impact on performance and software behaviour in AUTOSAR](#page-19-0) 20

4 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

[12.1 ECU state manager](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [12.1.1 General requirements](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16 [12.1.2 During EcuM START UP PHASE:](#page-16-0) . . . . . . . . . . . . . . . . 17 [12.1.3 During EcuM SHUTDOWN PHASE:](#page-16-1) . . . . . . . . . . . . . . . 17 [12.1.4 Example sequence diagrams for HTMSS integration in ECUM:](#page-17-0) 18 [12.2 BSW mode manager](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [12.3 MCU driver](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[1.1 Limitations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

Management at start up and shutdown

<span id="page-4-0"></span>**1 Scope of this document**

the AUTOSAR methods and process.

documents.

based ECU's

<span id="page-4-1"></span>**1.1 Limitations**

None

integration in standard AUTOSAR software platform.

This document gives a brief description about the Hardware test management concept

It shall serve as a user guide for those who wants to implement the hardware test management start up and shutdown module as an AUTOSAR BSW module following

The requirements of HTMSS module itself are described in HTMSS RS and SWS

• Description of main feature in integrating hardware specific tests in AUTOSAR

• Definition of requirements of the impacted modules in AUTOSAR in order to integrate the HTMSS within the std. AUTOSAR software sequence and its corre-

5 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

The contents of this document mainly describes the below aspects:

• The impact in AUTOSAR architecture and solution

sponding behaviour in the ECU software

Management at start up and shutdown

<span id="page-5-0"></span>**2 Definition of terms and acronyms**

MSTP Microcontroller Specific Test Package

HTMSS Hardware Tests Management Start up and Shutdown

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

6 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

**Abbreviation / Acronym: Description:**

DEM Diagnostic Event Manager ECU Electronic Control Unit BIST Built-In Self Tests CDD Complex Device Driver

Management at start up and shutdown

<span id="page-6-1"></span>[1] ISO 26262-5:2018 – Road vehicles – Functional Safety – Part 5: Product devel-

Additional AUTOSAR general specifications shall be considered while implementing HTMSS and associated extension requirements in impacted modules for its compati-

7 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

<span id="page-6-0"></span>**3 Related Documentation**

opment at the hardware level

<span id="page-6-2"></span>[2] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_MCUDriver

bilities in AUTOSAR software platform.

AUTOSAR\_CP\_SWS\_HWTestManager

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-6-3"></span>[3] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-6-5"></span>[5] Specification of Hardware Test Manager on start up and shutdown

<https://www.iso.org>

<span id="page-6-4"></span>[4] Specification of MCU Driver

Management at start up and shutdown

Each ECU is designed to provide predefined functionality in the context of a given system architecture. Then it's of great importance that this ECU operates without failures, which in turn can be avoided or detected before they appear, by simple monitoring of expected faults. One strategy to monitor operability of ECU is to execute tests that

The HTMSS concept depicts the need to address results from such tests on the ECU,

That set of testing and monitoring activities shall provide the required diagnostic coverage, on potential faults, in order to satisfy the ISO26262 part 5 [\[1\]](#page-6-1) chapter 8 require-

<span id="page-7-1"></span>**Figure 4.1: Maintenance of safe state**

The goal of tests and monitoring facility is to guarantee the fault detection is performed within the predefined time interval (Figure [4.1\)](#page-7-1). After the fault is detected, the responsible software component is informed. This software component shall take the necessary actions; apply a counter-fault reaction in order to maintain the safe state - Figure [4.1.](#page-7-1)

This document provides the general use cases and requirements to integrate start up

8 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

and shut down tests in a standard AUTOSAR environment.

check given logic and conditions, and keep the results for further analysis.

<span id="page-7-0"></span>**4 Objective**

and to provide their status on request.

ments for hardware architecture metrics.

Management at start up and shutdown

During the development for AUTOSAR based systems, a technical approach for integrating the semiconductor-manufacturer specific tests in standard AUTOSAR shall be

The goal is to standardize the accessible interfaces with a microcontroller specific test package (which could be a non-AUTOSAR software module) and to integrate within the AUTOSAR system, which configures the tests, trigger tests execution and collect the test results. In consequence, this concept introduces a BSW module called HTMSS to

9 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

<span id="page-8-0"></span>**5 Goal**

considered.

achieve its functionalities.

Management at start up and shutdown

The motivation of HTMSS concept is to support awareness of the system that given functionality is trusted. E.g. resources are available, under operational conditions and no faults were detected. Even if certain faults are detected, still the system may be capable to perform certain activities with trust of their results. The determinism of how the system shall react on these faults has to be implemented based on system analysis and recommendations. The HTMSS concept shall provide support to achieve this awareness. Collecting results from a number of tests can provide facts on conditions

• It shall be possible to run tests at Autosar start up and shutdown, and to propa-

10 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

<span id="page-9-0"></span>**6 Motivation**

and aspects of the resources in the system.

gate their results.

The concept shall meet the following requirements:

• It shall be possible to run tests before Autosar.

• Test results shall be propagated for later analysis

Management at start up and shutdown

Diagnostic of potential faults, in the context of a safety critical system, is essential for functional safety goal achievement. It requires integration of tests, their execution and results propagation in parallel to the intended functionality. This implies the necessity to introduce a new component in system service layer, a basic software module called Hardware Test Manager (HTMSS). It implements the tests and monitoring orchestra-

<span id="page-10-1"></span>**Figure 7.1: Hardware Test Manager - use case concept**

The hardware tests shall be executed in harmony with the overall system behaviour. They shall not influence the intended functionality negatively. This is the reason a precise selection of the points they need to be executed should be done. Usually the

• **Non destructive test** - after execution of such test, the item can be transferred back to its previous state (before execution of the test) without a necessity of

• **Destructive test** - after execution of such test, the item cannot go back to a known operational state without applying severe initialization procedures for the

The impact of detected faults in the system needs to be considered. Some faults (general core fault, RAM test fault), called here critical fault (Figure [7.1\)](#page-10-1), make the system start meaningless. Instead, the MCU can be kept in continuous reset, or another silent mode, where its starting is prohibited. All other detected faults are cognizable by respective application software component, responsible for maintenance of the safe

11 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

tests are separate in two basic groups:

complete item or system reinitialization.

item or for the complete system.

state.

tion, and propagates results to stakeholder software components - Figure [7.1.](#page-10-1)

<span id="page-10-0"></span>**7 Use Case**

Management at start up and shutdown

<span id="page-11-0"></span>**8 Constraints and assumptions**

orchestrated and evaluated by HTMSS itself.

HTMSS goal is to provide necessary environment and infrastructure for collecting and reporting operational status of particular hardware module or periphery. Operational status is result of tests evaluation on these hardware modules and periphery. Basically, there are two types of tests executed in these phases, in respect to their impact on the system/microcontroller - destructive and non-destructive. The concept requires that the used microcontroller has the capability to maintain tests results integrity in a dedicated memory address/register, during the execution of destructive tests. The tests results are accessible for HTMSS. In case of severe failure (core or RAM/ROM failure) of hardware module, detected with, MSTP may take a decision not to continue with further software execution. In that case, the system must go in a safe state. Continuous reset is considered as a safe state. MSTP is responsible for maintaining the safe state. MSTP design specification and implementation are provided by the microcontroller supplier. Tests planned to be executed in AUTOSAR Initialization can be provided either by microcontroller supplier (microcontroller specific tests) or designed and implemented by the system integrator (ECU functional specific tests). They are

12 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

Management at start up and shutdown

<span id="page-12-0"></span>**9 HTMSS AUTOSAR integration approach**

• Interface for starting the MSTP tests execution

basic functionalities of HTMSS are:

gration.

The hardware test management start up & shutdown proposes the integration of Microcontroller Specific Test Package (MSTP) in the AUTOSAR software environment as follows. The interaction between the standard AUTOSAR modules and MSTP shall be managed by introducing a new module called HTMSS in the BSW service layer.The

• Initialization of HTMSS module (including the MSTP module, if needed)

tion SWC's for evaluating the results and take relevant decisions.

tended especially with ECU State manager UP phase and DOWN phase.

• Interface to configure MSTP tests based on HTMSS module configuration

• Collect and provide the MSTP tests results to the required modules and applica-

To fulfill the functional integration certain AUTOSAR std. modules needs to be ex-

Below sections will describe the requirements that need to be considered in the AU-TOSAR development process to achieve the functionalities proposed for HTMSS inte-

13 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

Management at start up and shutdown

<span id="page-13-0"></span>**10 HTMSS Feature Description**

nism to integrate microcontroller specific hardware test

MCU.

shutdown, integration in AUTOSAR

This section describes the main feature of hardware test management start up and

**[FS\_HTMSS\_00001]** [DRAFT] AUTOSAR shall provide a standardized safety mecha-

**Use Case:** e.g. Critical hardware resource test determines the health of the

14 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

microcontroller specific tests executed during start up and shutdown phases, evaluate the test status and provide it to the

**Description:** AUTOSAR shall provide a mechanism for collecting the

**Rationale:** A failure in the hardware test can lead to a safe state.

stakeholder SW-C.

Management at start up and shutdown

<span id="page-14-0"></span>**11 AUTOSAR Architecture solution**

"HTMSS" within the BSW layer.

application SWCs.

The integration of hardware test management for startup and shutdown requires functional extension of several BSW modules, as well as introduction of a new module

The new module HTMSS shall fulfill the following the functional requirements: it shall interact with the Microcontroller Specific Test Package (here in forth called as MSTP), collect MSTP test results and provide the results to the relevant BSW modules and

The interfaces between HTMSS and MSTP shall be vendor-specific and can be handled via MSTP wrapper implemented within the AUTOSAR development process.

**Figure 11.1: HTMSS Overview in AUTOSAR architecture**

15 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

Management at start up and shutdown

<span id="page-15-0"></span>**12 Integration requirements in AUTOSAR SW**

• ECU State Manager [\[2\]](#page-6-2) - Extension of EcuM UP and DOWN phase

The following AUTOSAR modules are affected in this context:

• BSW Mode Manager [\[3\]](#page-6-3) - Extension of shutdown target

shutdown target sequence flow triggered from BswM.

The detailed requirements for EcuM are described in the below sections.

• MCU driver [\[4\]](#page-6-4) - Extension of reset reason

perform the start up test execution.

This section describes the fundamental requirements that need to be implemented in the affected standard AUTOSAR modules, in order to integrate the HTMSS module and the corresponding Microcontroller Specific Test Package in the AUTOSAR architecture.

The EcuM modules needs to be extended as follows to incorporate HTMSS in the

• The EcuM START UP phase shall prepare the HTMSS & MSTP module and

• The ECUM DOWN phase shall integrate the HTMSS shutdown tests within the

The EcuM\_ShutdownTargetType shall be extended with [ECUM\\_SHUTDOWN\\_-](#page-15-3) [HWTEST\\_RESET](#page-15-3) and [ECUM\\_SHUTDOWN\\_HWTEST\\_OFF](#page-15-4) to handle the reset caused by

<span id="page-15-4"></span><span id="page-15-3"></span>5

16 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

ECUM\_SHUTDOWN\_TARGET\_SLEEP 0x0 – ECUM\_SHUTDOWN\_TARGET\_RESET 0x1 – ECUM\_SHUTDOWN\_TARGET\_OFF 0x2 – **ECUM\_SHUTDOWN\_HWTEST\_RESET 0x3** –

**ECUM\_SHUTDOWN\_HWTEST\_OFF 0x4 –**

The extension is needed to fulfill below proposed functional integration approach

**architecture**

<span id="page-15-1"></span>**12.1 ECU state manager**

AUTOSAR software environment:

<span id="page-15-2"></span>**12.1.1 General requirements**

shutdown test execution.

*Kind* Type *Derived from* uint8

*Range*

**[SWS\_EcuM\_04136\_EXTENSION]**

*Name* EcuM\_ShutdownTargetType

Management at start up and shutdown

4

In the Init block 1, EcuM shall call HTMSS\_Init to initialize the HTMSS module.

The ECU manager module shall call HTMSS\_StartTest to trigger the MSTP start up test execution based on return value of Mcu\_GetResetReason API. (Please refer to

The ECU manager module shall call HTMSS\_GetTestStatus to collect the MSTP start up test results or shutdown test results based on return value of Mcu\_GetRese-

The ECU manager module shall call HTMSS\_StartupTestErrorHook in case the function HTMSS\_GetTestStatus returns HTMSS\_STATUS\_NOK. (Please refer to [\[5\]](#page-6-5)

The ECU manager module shall call the HTMSS\_StartTest service function to trigger the MSTP shutdown test execution based on EcuM\_ShutdownTarget. (Please refer to

The ECU manager module shall call HTMSS\_GetTestStatus based on the [Mcu\\_-](#page-18-1)

**Hint:** Normally shutdown test execution causes a hardware reset. After this reset and in the EcuM\_Init the Mcu\_GetResetReason will be called by EcuM. If the reset reason is MCU\_HWTEST\_RESET then EcuM shall call HTMSS\_GetTestStatus to collect

The ECU manager module shall call HTMSS\_ShutdownTestErrorHook in case the function HTMSS\_GetTestStatus returns HTMSS\_STATUS\_NOK. (Please refer to [\[5\]](#page-6-5)

17 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

*Description* – *Variation* –

*Available via* Rte\_EcuM\_Type.h

**[SWS\_EcuM\_HTMSS\_00001]**

**[SWS\_EcuM\_HTMSS\_00002]**

**[SWS\_EcuM\_HTMSS\_00003]**

**[SWS\_EcuM\_HTMSS\_00004]**

**[SWS\_EcuM\_HTMSS\_00005]**

**[SWS\_EcuM\_HTMSS\_00006]**

the shutdown test results.

Section 9.1.5)

**[SWS\_EcuM\_HTMSS\_00007]**

[\[5\]](#page-6-5) Section 9.1.2)

Section 9.1.2)

[\[5\]](#page-6-5) Section 9.1.3)

(Please refer to [\[5\]](#page-6-5) Section 9.1.1)

<span id="page-16-0"></span>**12.1.2 During EcuM START UP PHASE:**

tReason API. (Please refer to [\[5\]](#page-6-5) Section 9.1.2 and 9.1.5)

[ResetType](#page-18-1). (Please refer to [\[5\]](#page-6-5) Section 9.1.4 and 9.1.5)

<span id="page-16-1"></span>**12.1.3 During EcuM SHUTDOWN PHASE:**

Management at start up and shutdown

<span id="page-17-0"></span>**12.1.4 Example sequence diagrams for HTMSS integration in ECUM:**

Please refer to [\[5\]](#page-6-5) Chapter 9.1.1 for HTMSS init function integration in EcuM.

Please refer to [\[5\]](#page-6-5) Chapter 9.1.2 for HTMSS start up test integration in EcuM.

DOWN phase.

EcuM.

**[SWS\_EcuM\_HTMSS\_00008]**

**[SWS\_EcuM\_HTMSS\_00009]**

**[SWS\_EcuM\_HTMSS\_00010]**

**[SWS\_EcuM\_HTMSS\_00011]**

**[SWS\_EcuM\_HTMSS\_00012]**

<span id="page-17-1"></span>**12.2 BSW mode manager**

**BswMEcuMShutdownTarget**

**Multiplicity** 1

**Parameter Name** BswMEcuMShutdownTarget **Parent Container** BswMEcuMSelectShutdownTarget

**Type** EcucEnumerationParamDef

**Range** BSWM\_ECUM\_SHUTDOWN\_TARGET\_OFF –

application usage.

shutdown phase.

The below sequence diagrams shall be referred to integrate HTMSS in EcuM UP and

Please refer to [\[5\]](#page-6-5) Chapter 9.1.3 for HTMSS shutdown test execution integration in

Please refer to [\[5\]](#page-6-5) Chapter 9.1.4 and 9.1.5 to collect the last shutdown test results for

Please refer to [\[5\]](#page-6-5) Chapter 9.1.6 to integrate the shutdown tests execution in the EcuM

The BswMEcuMSelectShutdownTarget shall be extended with HWTEST\_OFF and

**[ECUC\_BswM\_00993\_EXTENSION] Definition of EcucEnumerationParamDef**

5

18 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

BSWM\_ECUM\_SHUTDOWN\_TARGET\_RESET In case the configuration parameter

BswMEcuMShutdownTarget is set to

BswMEcuMResetModeRef shall exist and contain a valid reference to a EcuM reset

the configuration parameter

mode.

BSWM\_ECUM\_SHUTDOWN\_TARGET\_RESET

HWTES\_RESET to handle the reset caused by shutdown test execution.

**Description** This parameter contains the shutdown target that the BswM selects at the EcuM.

Management at start up and shutdown

4

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

*Name* Mcu\_ResetType *Kind* Enumeration

*Available via* Mcu.h

<span id="page-18-0"></span>**12.3 MCU driver**

false

**Value**

**Class**

*Range*

BSWM\_ECUM\_SHUTDOWN\_TARGET\_SLEEP In case the configuration parameter

**HWTEST\_OFF In case the configuration parameter**

**HWTEST\_RESET In case the configuration parameter**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**[SWS\_Mcu\_00252\_EXTENSION]** The [Mcu\\_ResetType](#page-18-1) shall be extended with

<span id="page-18-1"></span>MCU\_POWER\_ON\_RESET 0x00 Power On Reset (default) MCU\_WATCHDOG\_RESET 0x01 Internal Watchdog Timer Reset

**MCU\_HWTEST\_RESET Reset caused by shutdown tests**

MCU\_SW\_RESET 0x02 Software Reset

all reset types are supported by hardware.

MCU\_RESET\_UNDEFINED 0x03 Reset is undefined *Description* This is the type of the reset enumerator containing the subset of reset types. It is not required that

19 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

MCU\_HWTEST\_RESET to handle the reset caused by shutdown test execution.

Management at start up and shutdown

BswMEcuMShutdownTarget is set to

BswMEcuMSleepModeRef shall exist and contain a valid reference to a EcuM sleep

**BswMEcuMShutdownTarget is set to HWTEST\_OFF the configuration parameter BswMEcuMResetModeRef shall exist and contain a valid reference to a EcuM shutdown hardware test OFF mode.**

**BswMEcuMShutdownTarget is set to HWTEST\_RESET the configuration parameter BswMEcuMResetModeRef shall exist and contain a valid reference to a EcuM shutdown hardware test RESET**

VARIANT-POST-BUILD

the configuration parameter

mode.

**mode.**

BSWM\_ECUM\_SHUTDOWN\_TARGET\_SLEEP

<span id="page-19-0"></span>**13 Impact on performance and software behaviour in**

The integration of HTMSS in AUTOSAR has an impact on the ECUM Start-up and

• Additional time required to complete the HTMSS functionalities during the respective EcuM phases (e.g. longer EcuM initialization phase, longer EcuM shutdown

• The ECU startup sequence may be aborted in case critical faults (i.e. when

Thus, the integrator is free to decide on the HTMSS integration needs in AUTOSAR, which is proposed as an optional feature that complies with the AUTOSAR software

20 of 20 Document ID 804: AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide

Shutdown behaviour in ECUs. The consequence of this would be

MSTP test status is judged as a critical fault) are detected.

**AUTOSAR**

phase)

environment.

Management at start up and shutdown