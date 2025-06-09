Hardware Test Management at

start up and shutdown

No content changes

Final to published

Minor corrections

Editorial changes

Initial Release

Changed Document Status from

1 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

**Document Change History**

**Document Title** Specification and Integration of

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

**Document Identification No** 804

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Management at start up and shutdown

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

2 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Management at start up and shutdown

1 [Scope of this document......................................................................................](#page-3-0) 4

 Objective [............................................................................................................](#page-3-2) 4 Goal [...................................................................................................................](#page-4-0) 5 [Motivation...........................................................................................................](#page-5-0) 6 Use Case [...........................................................................................................](#page-5-1) 6 [Constraints and assumptions.............................................................................](#page-6-0) 7 [Acronyms and abbreviations..............................................................................](#page-6-1) 7 [Related Documents............................................................................................](#page-7-0) 8 [HTMSS AUTOSAR integration approach...........................................................](#page-7-1) 8 HTMSS Feature Description [..............................................................................](#page-8-0) 9 AUTOSAR Architecture solution [........................................................................](#page-8-1) 9 [Integration requirements in AUTOSAR SW architecture..................................](#page-10-0) 11

1.1 Limitations [....................................................................................................](#page-3-1) 4

12.1 [ECU state manager....................................................................................](#page-10-1) 11 12.1.1 General requirements [.........................................................................](#page-10-2) 11 12.1.2 [During EcuM START UP PHASE:.......................................................](#page-11-0) 12 12.1.3 [During EcuM SHUTDOWN PHASE:](#page-11-1) ................................................... 12 12.1.4 [Example sequence diagrams for HTMSS integration in ECUM:](#page-11-2) ......... 12 12.2 BSW mode manager [..................................................................................](#page-12-0) 13 12.3 MCU driver [.................................................................................................](#page-13-0) 14

13 [Impact on performance and software behaviour in AUTOSAR](#page-14-0) ........................ 15

**Table of Contents**

3 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Management at start up and shutdown

<span id="page-3-0"></span>**1 Scope of this document**

the AUTOSAR methods and process.

based ECU's

<span id="page-3-1"></span>**1.1 Limitations**

**2 Objective**

<span id="page-3-2"></span>None

analysis.

documents.

This document gives a brief description about the Hardware test management

It shall serve as a user guide for those who wants to implement the hardware test management start up and shutdown module as an AUTOSAR BSW module following

The requirements of HTMSS module itself are described in HTMSS SRS and SWS

Description of main feature in integrating hardware specific tests in AUTOSAR

 Definition of requirements of the impacted modules in AUTOSAR in order to integrate the HTMSS within the std. AUTOSAR software sequence and its

Each ECU is designed to provide predefined functionality in the context of a given system architecture. Then it's of great importance that this ECU operates without failures, which in turn can be avoided or detected before they appear, by simple monitoring of expected faults. One strategy to monitor operability of ECU is to execute tests that check given logic and conditions, and keep the results for further

The HTMSS concept depicts the need to address results from such tests on the

That set of testing and monitoring activities shall provide the required diagnostic coverage, on potential faults, in order to satisfy the ISO26262 part 5 chapter 8

concept integration in standard AUTOSAR software platform.

The contents of this document mainly describes the below aspects:

The impact in AUTOSAR architecture and solution

corresponding behaviour in the ECU software

ECU, and to provide their status on request.

requirements for hardware architecture metrics.

4 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Management at start up and shutdown

5 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Figure 1: Maintenance of safe state

<span id="page-4-1"></span>The goal of tests and monitoring facility is to guarantee the fault detection is performed within the predefined time interval [\(Figure 1\)](#page-4-1). After the fault is detected, the responsible software component is informed. This software component shall take the necessary actions; apply a counter-fault reaction in order to maintain the safe

This document provides the general use cases and requirements to integrate start up

During the development for AUTOSAR based systems, a technical approach for integrating the semiconductor-manufacturer specific tests in standard AUTOSAR

The goal is to standardize the accessible interfaces with a microcontroller specific test package (which could be a non-AUTOSAR software module) and to integrate within the AUTOSAR system, which configures the tests, trigger tests execution and collect the test results. In consequence, this concept introduces a BSW module

<span id="page-4-0"></span>and shut down tests in a standard AUTOSAR environment.

state - [Figure 1.](#page-4-1)

**3 Goal**

shall be considered.

called HTMSS to achieve its functionalities.

Management at start up and shutdown

The motivation of HTMSS concept is to support awareness of the system that given functionality is trusted. E.g. resources are available, under operational conditions and no faults were detected. Even if certain faults are detected, still the system may be capable to perform certain activities with trust of their results. The determinism of how the system shall react on these faults has to be implemented based on system analysis and recommendations. The HTMSS concept shall provide support to achieve this awareness. Collecting results from a number of tests can provide facts

• It shall be possible to run tests at Autosar start up and shutdown, and to

Diagnostic of potential faults, in the context of a safety critical system, is essential for functional safety goal achievement. It requires integration of tests, their execution and results propagation in parallel to the intended functionality. This implies the necessity to introduce a new component in system service layer, a basic software module called Hardware Test Manager (HTMSS). It implements the tests and monitoring orchestration, and propagates results to stakeholder software

on conditions and aspects of the resources in the system.

<span id="page-5-1"></span>• Test results shall be propagated for later analysis

The concept shall meet the following requirements: • It shall be possible to run tests before Autosar.

<span id="page-5-0"></span>**4 Motivation**

propagate their results.

components - [Figure 2.](#page-5-2)

**uc 5\_HTM Integration of Diagnostics with AUTOSAR**

**MCAL Driv er**

**µC Safety Library (non AUTOSAR) or MSTP**

> **Execution of Diagnostics**

Diagnostic Execution

**Custom Integrator Code**

«invokes»

**Complex Dev ice Driv er**

**µC Hardware BIST**

**5 Use Case**

6 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Figure 2: Hardware Test Manager – use case concept

**Test Result Collection**

**Critical Fault Detected**

**HTM**

Diagnostic Test Execution should not be performed within MCAL´s Init() functions, they should be performed before the Init() function´s execution. Via an MCAL Diagnostic Interface or µC Safety Library support.

**Implicit Fault Reporting**

is initialized

 MCU in Reset / AUTOSAR is not started AUTOSAR is halted due to Critical Faults, before HTM

«invokes»

**Representation of MCU State w.r.t diagnostics**

HTM is a System Service, therefore the RTE-Level interface is available after the AUTOSAR OS is started.

<span id="page-5-2"></span>The hardware tests shall be executed in harmony with the overall system behaviour. They shall not influence the intended functionality negatively. This is the reason a

Management at start up and shutdown

AUTOSAR CP R19-11

Fault Reaction

**Fail-Safe State (Non-Operational State)**

**Safety SW-C**

**Functional Degradation/Limp Home**

precise selection of the points they need to be executed should be done. Usually the

 Non destructive test – after execution of such test, the item can be transferred back to its previous state (before execution of the test) without a necessity of complete item

 Destructive test – after execution of such test, the item cannot go back to a known operational state without applying severe initialization procedures for the item or for

The impact of detected faults in the system needs to be considered. Some faults (general core fault, RAM test fault), called here critical fault [\(Figure 2\)](#page-5-2), make the system start meaningless. Instead, the MCU can be kept in continuous reset, or another silent mode, where its starting is prohibited. All other detected faults are cognizable by respective application software component, responsible for

HTMSS goal is to provide necessary environment and infrastructure for collecting and reporting operational status of particular hardware module or periphery. Operational status is result of tests evaluation on these hardware modules and periphery. Basically, there are two types of tests executed in these phases, in respect to their impact on the system/microcontroller – destructive and non-destructive. The concept requires that the used microcontroller has the capability to maintain tests results integrity in a dedicated memory address/register, during the execution of destructive tests. The tests results are accessible for HTMSS. In case of severe failure (core or RAM/ROM failure) of hardware module, detected with, MSTP may take a decision not to continue with further software execution. In that case, the system must go in a safe state. Continuous reset is considered as a safe state. MSTP is responsible for maintaining the safe state. MSTP design specification and implementation are provided by the microcontroller supplier. Tests planned to be executed in AUTOSAR Initialization can be provided either by microcontroller supplier (microcontroller specific tests) or designed and implemented by the system integrator (ECU functional specific tests). They are orchestrated and evaluated by

tests are separate in two basic groups:

or system reinitialization.

the complete system.

<span id="page-6-0"></span>maintenance of the safe state.

<span id="page-6-1"></span>HTMSS itself.

**Abbreviation / Acronym:**

**6 Constraints and assumptions**

**7 Acronyms and abbreviations**

**Description**

MSTP Microcontroller Specific Test Package

DEM Diagnostic Event Manager ECU Electronic Control Unit BIST Built-In Self Tests

CDD Complex Device Driver

7 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

HTMSS Hardware Tests Management Start up and Shutdown

Management at start up and shutdown

<span id="page-7-0"></span>**8 Related Documents** 

[2] Specification of MCU Driver

[1] Specification of ECU State Manager

[3] Specification of BSW Mode Manager

[AUTOSAR\\_SWS\\_ECUStateManager.pdf](https://svn.autosar.org/repos/work/24_Sources/branches/R4.0/SWS_ECUStateManager_078/AUTOSAR_SWS_ECUStateManager.pdf)

AUTOSAR\_SWS\_BSWModeManager.pdf

[4] Specification of Hardware test management start up and shutdown

Additional AUTOSAR general specifications shall be considered while implementing

HTMSS and associated extension requirements in impacted modules for its

AUTOSAR\_SWS\_MCUDriver.pdf

AUTOSAR\_SWS\_HTMSS.pdf

compatibilities in AUTOSAR software platform.

8 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

The hardware test management start up & shutdown proposes the integration of

Microcontroller Specific Test Package (MSTP) in the AUTOSAR software

<span id="page-7-1"></span>**9 HTMSS AUTOSAR integration approach**

Management at start up and shutdown

environment as follows. The interaction between the standard AUTOSAR modules and MSTP shall be managed by introducing a new module called HTMSS in the

 Initialization of HTMSS module (including the MSTP module, if needed) Interface to configure MSTP tests based on HTMSS module configuration

 Collect and provide the MSTP tests results to the required modules and application SWC's for evaluating the results and take relevant decisions.

This section describes the main feature of hardware test management start up and

**[FS\_HTMSS\_00001]** AUTOSAR shall provide a standardized safety mechanism to

microcontroller specific tests executed during start up &

shutdown phases, evaluate the test status and provide it to the

*Description:* AUTOSAR shall provide a mechanism for collecting the

*Rationale:* A failure in the hardware test can lead to a safe state

The integration of hardware test management for startup and shutdown requires functional extension of several BSW modules, as well as introduction of a new

interact with the Microcontroller Specific Test Package (here in forth called as MSTP), collect MSTP test results and provide the results to the relevant BSW

The interfaces between HTMSS and MSTP shall be vendor-specific and can be handled via MSTP wrapper implemented within the AUTOSAR development process.

The new module HTMSS shall fulfill the following the functional requirements: it shall

*Use Case:* e.g. Critical hardware resource test determines the health of the

stakeholder SW-C

To fulfill the functional integration certain AUTOSAR std. modules needs to be extended especially with ECU State manager UP phase and DOWN phase. Below sections will describe the requirements that need to be considered in the AUTOSAR development process to achieve the functionalities proposed for HTMSS

BSW service layer.The basic functionalities of HTMSS are:

Interface for starting the MSTP tests execution

**10 HTMSS Feature Description**

integrate microcontroller specific hardware test

MCU

<span id="page-8-1"></span>**11 AUTOSAR Architecture solution**

module "HTMSS" within the BSW layer.

modules and application SWCs.

shutdown, integration in AUTOSAR

*Type:* Draft

*Dependencies:* None *Supporting Material:* None

<span id="page-8-0"></span>integration.

9 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Management at start up and shutdown

10 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Figure 4: HTMSS Overview in AUTOSAR architecture

Management at start up and shutdown

<span id="page-10-0"></span>**12 Integration requirements in AUTOSAR SW architecture**

The EcuM modules needs to be extended as follows to incorporate HTMSS in the

The extension is needed to fulfill below proposed functional integration approach

The EcuM START UP phase shall prepare the HTMSS & MSTP module and perform

The ECUM DOWN phase shall integrate the HTMSS shutdown tests within the

The EcuM\_ShutdownTargetType shall be extended with ECUM\_SHUTDOWN\_REST and ECUM\_HWTEST\_OFF to handle the reset caused by shutdown test execution.

*Range:* ECUM\_SHUTDOWN\_TARGET\_SLEEP 0x0 --

ECUM\_SHUTDOWN\_TARGET\_RESET 0x1 -- ECUM\_SHUTDOWN\_TARGET\_OFF 0x2 --

**ECUM\_SHUTDOWN\_HWTEST\_RESET 0x3 --**

**ECUM\_SHUTDOWN\_HWTEST\_OFF 0x4 --**

The following AUTOSAR modules are affected in this context:

shutdown target sequence flow triggered from BswM.

<span id="page-10-2"></span>The detailed requirements for EcuM are described in the below sections.

BSW Mode Manager – Extension of shutdown target

MCU driver – Extension of reset reason

<span id="page-10-1"></span>**12.1 ECU state manager**

AUTOSAR software environment:

the start up test execution.

**[SWS\_EcuM\_04136\_EXTENSION]**

*Type:* uint8

*Description:* --

**12.1.1 General requirements**

*Name:* EcuM\_ShutdownTargetType

ECU State Manager – Extension of EcuM UP and DOWN phase

architecture.

This section describes the fundamental requirements that need to be implemented in the affected standard AUTOSAR modules, in order to integrate the HTMSS module and the corresponding Microcontroller Specific Test Package in the AUTOSAR

11 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Management at start up and shutdown

**12.1.2 During EcuM START UP PHASE:**

In the Init block 1, EcuM shall call HTMSS\_Init() to initialise the HTMSS module.

The ECU manager module shall call HTMSS\_StartTest() to trigger the MSTP start up test execution based on Return value of Mcu\_GetResetReason API (Please refer

The ECU manager module shall call HTMSS\_GetTestStatus() to collect the MSTP

Mcu\_GetResetReason API (Please refer to:HTMSS SWS Section 9.1.2 and 9.1.5)

The ECU manager module shall call HTMSS\_StartupTestErrorHook() in case the function HTMSS\_GetTestStatus() returns HTMSS\_STATUS\_NOK (Please refer

The ECU manager module shall call the HTMSS\_StartTest service function to trigger the MSTP shutdown test execution based on EcuM\_ShutdownTarget (Please refer

The ECU manager module shall call HTMSS\_GetTestStatus() based on the

HINT: Normally shutdown test execution causes a hardware reset. After this reset and in the EcuM\_Init the Mcu\_GetReason() will be called by EcuM. If the reset reason is MCU\_HWTEST\_RESET then EcuM shall call HTMS\_GetTestStatus() to

The ECU manager module shall call HTMSS\_ShutdownTestErrorHook() in case the function HTMSS\_GetTestStatus() returns HTMSS\_STATUS\_NOK (Please refer

**12.1.4 Example sequence diagrams for HTMSS integration in ECUM:**

The below sequence diagrams shall be referred to integrate HTMSS in EcuM UP and

Mcu\_ResetType (Please refer to:HTMSS SWS Section 9.1.4.,9.1.5)

start up test results or shutdown test results based on return value of

**12.1.3 During EcuM SHUTDOWN PHASE:**

<span id="page-11-0"></span>**[SWS\_EcuM\_HTMSS\_00001]**

**[SWS\_EcuM\_HTMSS\_00002]**

to:HTMSS SWS Section 9.1.2)

**[SWS\_EcuM\_HTMSS\_00003]**

**[SWS\_EcuM\_HTMSS\_00004]**

<span id="page-11-1"></span>to:HTMSS SWS Section 9.1.2)

**[SWS\_EcuM\_HTMSS\_00005]**

to:HTMSS SWS section 9.1.3)

**[SWS\_EcuM\_HTMSS\_00006]**

collect the shutdown test results.

**[SWS\_EcuM\_HTMSS\_00007]**

<span id="page-11-2"></span>to:HTMSS SWS Section 9.1.5)

**[SWS\_EcuM\_HTMSS\_00008]**

function integration in EcuM.

DOWN phase.

(Please refer to:HTMSS SWS Section 9.1.1)

12 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Please refer to:AUTOSAR\_SWS\_HWTestManager, Chapter 9.1.1 for HTMSS init

Management at start up and shutdown

Please refer to:AUTOSAR\_SWS\_HWTestManager,Chapter 9.1.2 for HTMSS start up

Please refer to:AUTOSAR\_SWS\_HWTestManager,Chapter 9.1.3 for HTMSS

Please refer to:AUTOSAR\_SWS\_HWTestManager, Chapter 9.1.4, and 9.1.5 to

Please refer to:AUTOSAR\_SWS\_HWTestManager, Chapter 9.1.6, to integrate the

The BswMEcuMSelectShutdownTarget shall be extended with HWTEST\_OFF and

*Description* This parameter contains the shutdown target that the BswM selects at

RESET In case the configuration parameter

reset mode. SLEEP In case the configuration parameter

sleep mode. **HWTEST\_OFF** In case the configuration parameter

BswMEcuMShutdownTarget is set to RESET the configuration parameter BswMEcuMResetModeRef shall exist and contain a valid reference to a EcuM

BswMEcuMShutdownTarget is set to SLEEP the configuration parameter BswMEcuMSleepModeRef shall exist and contain a valid reference to a EcuM

BswMEcuMShutdownTarget is set to

BswMEcuMShutdownTarget is set to

HWTEST\_OFF the configuration parameter

BswMEcuMSleepModeRef shall exist and contain a valid reference to an EcuM shutdown hardware test

HWTEST\_RESET to handle the reset caused by shutdown test execution

**[SWS\_EcuM\_HTMSS\_00009]**

**[SWS\_EcuM\_HTMSS\_00010]**

**[SWS\_EcuM\_HTMSS\_00011]**

**[SWS\_EcuM\_HTMSS\_00012]**

<span id="page-12-0"></span>**12.2 BSW mode manager**

*Multiplicity* 1

shutdown test execution integration in EcuM

collect the last shutdown test results for application usage

shutdown tests execution in the EcuM shutdown phase

*SWS Item* **ECUC\_BswM\_00993\_EXTENSION :** 

*Name* BswMEcuMShutdownTarget

the EcuM.

*Type* EcucEnumerationParamDef

*Range* OFF --

test integration in EcuM

13 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

**HWTEST\_RESET** In case the configuration parameter

OFF mode.

Management at start up and shutdown

HWTEST\_RESET the configuration parameter BswMEcuMSleepModeRef shall exist and contain a valid reference to an EcuM shutdown hardware test

POST-BUILD

RESET mode.

The Mcu\_ResetType shall be extended with MCU\_HWTEST\_RESET to handle the

MCU\_WATCHDOG\_RESET Internal Watchdog Timer Reset

**MCU\_HWTEST\_RESET Reset caused by shutdown tests**

*Description:* This is the type of the reset enumerator containing the subset of reset

types. It is not required that all reset types are supported by hardware.

*Post-build time* --

*Range:* MCU\_POWER\_ON\_RESET Power On Reset (default)

MCU\_SW\_RESET Software Reset

MCU\_RESET\_UNDEFINEDReset is undefined

scope: local

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

<span id="page-13-0"></span>**12.3 MCU driver**

**SWS\_Mcu\_00252\_EXTENSION:**

*Name:* Mcu\_ResetType *Type:* Enumeration

reset caused by shutdown test execution.

14 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Management at start up and shutdown

<span id="page-14-0"></span>**13 Impact on performance and software behaviour in** 

Shutdown behaviour in ECUs. The consequence of this would be

test status is judged as a critical fault) are detected.

The integration of HTMSS in AUTOSAR has an impact on the ECUM Start-up and

 Additional time required to complete the HTMSS functionalities during the respective EcuM phases (e.g. longer EcuM initialization phase, longer EcuM shutdown phase) The ECU startup sequence may be aborted in case critical faults (i.e. when MSTP

Thus, the integrator is free to decide on the HTMSS integration needs in AUTOSAR, which is proposed as an optional feature that complies with the AUTOSAR software

**AUTOSAR**

environment.

15 of 15 Document ID 804: AUTOSAR\_TR\_HWTestManagementIntegrationGuide - AUTOSAR Confidential -

Management at start up and shutdown