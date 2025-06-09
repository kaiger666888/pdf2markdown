Specification of Hardware Test

Manager on start up and

• No content changes

• No content changes

• No content changes

• No content changes

model

model

published

• Headerfile cleanup

• Initial Release

1 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

• Chapter 7.3.1 generated from BSW UML

• Chapter 8 generated from BSW UML

• Changed Document Status from Final to

• Chapter 7.1 structure updated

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

2016-11-30 4.3.0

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

**Document Identification No** 703

up and shutdown

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

up and shutdown

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-18-0) 19

3 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

[8.1 Imported types](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2 Type definitions](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.1 HTMSS\\_TestCfgType](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.2 HTMSS\\_TestStatusType](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20 [8.2.3 HTMSS\\_TestGroupType](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20 [8.2.4 HTMSS\\_TestResultType](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [8.3 Function definitions](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[7.1 General behavior](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Hardware Test Management](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Background & Rationale](#page-14-3) . . . . . . . . . . . . . . . . . . . . . 15 [7.2.2 Requirements](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.3 States of HTMSS module](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [7.3 Error Classification](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.1 Development Errors](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.2 Runtime Errors](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3.3 Production Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3.4 Extended Production Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [7.4 Security Events](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 EcuM](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 Application SWC](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 RTE](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.4 Dependencies with MSTP](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.5 MCU](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.6 Default Error Tracer \(Det\)](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.7 File structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.7.1 Code file structure](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

up and shutdown

[8.3.1 HTMSS\\_Init](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.2 HTMSS\\_StartTest](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.3 HTMSS\\_GetTestStatus](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.4 HTMSS\\_GetVersionInfo](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [8.4 Callback notifications](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.5 Scheduled functions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.6 Expected interfaces](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.6.1 Mandatory Interfaces](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.6.2 Optional Interfaces](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.6.3 Configurable interfaces](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28 [8.7 Service Interfaces](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.7.1 Client server interface - GetTestStatus](#page-27-3) . . . . . . . . . . . . . . 28 [8.8 Callout Definitions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.8.1 HTMSS\\_StartupTestErrorHook](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [8.8.2 HTMSS\\_ShutdownTestErrorHook](#page-29-1) . . . . . . . . . . . . . . . . 30

[9 Sequence diagrams](#page-31-0) 32

[9.4 Sequence diagram example handling the last shutdown test results im-](#page-34-0)

[9.6 Sequence diagram example of ECU shutdown when HTMSS is inte-](#page-36-0)

[9.1 Sequence diagram example of HTMSS Initialization](#page-31-1) . . . . . . . . . . . . 32 [9.2 Sequence diagram example of startup test execution](#page-32-0) . . . . . . . . . . . 33 [9.3 Sequence diagram example of shutdown test execution](#page-33-0) . . . . . . . . . 34

[9.5 Sequence diagram example of collecting the shutdown test results](#page-35-0) . . . 36

[9.7 Sequence diagram example of application SWC collecting the test results3](#page-37-0)8

[10.1 Containers and configuration parameters](#page-38-1) . . . . . . . . . . . . . . . . . . 39 [10.1.1 HTMSS](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.1.2 HTMSSGeneral](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.1.3 HTMSSConfigSet](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2 Published Information](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[10 Configuration specification](#page-38-0) 39

4 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

[mediately after the ECU reset raised by MSTP module](#page-34-0) . . . . . . . . . . 35

[grated in the system](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

up and shutdown

<span id="page-4-0"></span>**1 Introduction and functional overview**

Hardware Test Management start up and shutdown (HTMSS).

results/status within the AUTOSAR standard software platform.

ized basic software architecture of AUTOSAR.

usages.

software platform.

This specification describes the concept, interfaces and the configuration of the module

The module HTMSS [\[1\]](#page-8-3) is a basic software module at the service layer of the standard-

The HTMSS [\[1\]](#page-8-3) module shall provide the test status/results for the application SWC

The purpose of this module is to provide an infrastructure for integrating/transforming the microcontroller manufacturer specific start up and shutdown tests (e.g. BIST) test

The basic functionalities of this module includes collecting the test results/status from the MSTP, configure MSTP tests, start tests execution, provide the MSTP test status to EcuM module and application SWC to evaluate the test results for the system behavior.

The HTMSS [\[1\]](#page-8-3) module integrates on the level of the AUTOSAR BSW service layer. Below figure shows the functional integration of the HTMSS [\[1\]](#page-8-3) module in AUTOSAR

**Figure 1.1: HTMSS interaction overview**

**Note**: MSTP wrapper is an intermediate module for accessing the MSTP module from an AR standardized module HTMSS. The MSTP wrapper can be implemented manu-

5 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

ally or can be generated/configured using AUTOSAR methodology/process.

The HTMSS module pre-integration requirements are:

up and shutdown

• It shall be possible to run Microcontroller Specific Test Package (MSTP) startup

• It shall be possible to configure the MSTP start up and shutdown tests via HTMSS

The role of HTMSS module in different phases of the standard AUTOSAR software

**Note**: The HTMSS concept may be considered for integration in AUTOSAR architecture to achieve safety goals for a safety relevant ECU, but it is NOT mandatory always.

**Figure 1.2: HTMSS phases overview**

**Note**: The HTMSS phases described below are for explaining the functionalities of HTMSS module in a typical AUTOSAR ECU software execution environment. These

**HTMSS Phase 1** Before AUTOSAR OS [\[3\]](#page-8-5) - This phase is delimited by the MCU reset

to the call to StartOS() function. During this state there a wide range of possibilities for execution of various types of tests. The MCU periphery and AUTOSAR is not initialized at first, this provides potential opportunity for executing destructive tests, MCU built-in tests, fault injection tests etc. That phase is also used to evaluate the results obtained by tests during shutdown phase, through the reset

During AUTOSAR HW/SW Initialization by EcuM\_Init(), it is possible to execute further diagnostic tests within the AUTOSAR context. Rather non-destructive

The HTMSS will be fully available at the end of Phase 2, since it requires integral

6 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

phases shall NOT be referred to the phases defined in EcuM [\[2\]](#page-8-4).

parts of AUTOSAR to be executed as a System Service.

tests can be executed within EcuM [\[2\]](#page-8-4).

and shutdown tests on the device under development

module

logic.

execution platform is depicted below.

• The test results/status are available to the HTMSS module access

up and shutdown

**HTMSS Phase 2** AUTOSAR OS and SW-C initialization - the phase is delimited by

**HTMSS Phase 3** AUTOSAR executing safety function - During this phase, the system

**HTMSS Phase 4** AUTOSAR shutdown. This phase offers a possibility to execute

7 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

tests, which are not preferable to be executed at any other phase (for example the execution time is too long) and which are able to communicate their results over an MCU reset. The results can be evaluated during a subsequent MCU startup.

AUTOSAR is initialized including application software components.

consumed by Safety SW-C for further decisions.

and Shutdown tests during Phase 3.

the start of AUTOSAR OS [\[3\]](#page-8-5) using the function call StartOS() until the complete

During this phase, the diagnostic test results can be provided by HTMSS and

has started the intended functionality and safety function is part of it. The phase is suitable for monitoring mechanisms accommodation as well as some built-in diagnostic mechanisms, which could be single or latent fault contributors - ECC fault detection mechanisms, ADC operational capabilities etc. The HTMSS concept does not support Runtime Tests yet (which is a different set of tests), therefore HTMSS can only provide test results from the previously executed Startup

up and shutdown

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

ADC Analog to Digital converter

ECUM Electronic Control Unit Manager

MSTP Microcontroller Specific Test Package

HTMSS Hardware Test Management startup shutdown

**Abbreviation / Acronym: Description:**

BIST Built In Self Test BSW Basic Software DET Default error tracer ECU Electronic Control Unit

MCU Micro Controller Unit

RTE Run Time Environment

ager module that are not included in the [\[4,](#page-8-6) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the HWTestMan-

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

up and shutdown

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_CP\_SWS\_HWTestManager

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-8-7"></span>[5] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-8-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

<span id="page-8-4"></span>[2] Specification of ECU State Manager

<span id="page-8-5"></span>[3] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-8"></span>[6] Layered Software Architecture

<span id="page-8-9"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-8-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

General], which is also valid for HWTestManager.

quired specification for HWTestManager.

<span id="page-8-6"></span>[4] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-3"></span>[1] Specification of Hardware Test Manager on start up and shutdown

up and shutdown

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-1"></span>**4.1 Limitations**

software platform

application SWC level, if needed.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

required.

cess.

This document is applicable for AUTOSAR release 4.3.0

on the MSTP test configuration capabilities and features.

The use of this module is optional and only in case where the provided functionality is

To integrate needed range of testing capabilities for specific solution, it has required

Example: The MSTP (microcontroller specific test package) module from the semi manufacturer is a mandatory module for integrating the HTMSS module in AUTOSAR

The start up/shutdown test configurations are up to the system integrator and based

The module HTMSS shall interact with the assumed test module (MSTP) via a wrapper implementation (in this spec named as MSTP wrapper) using AR methodology/pro-

The test results storage in NV memory and DEM error reporting requirements are out of scope from HTMSS module. Integrator shall manage these requirements at respective

Each ECU is designed to provide predefined functionality in the context of given system architecture. Then it is of great importance that this ECU operates without failures, which in turn can be avoided or detected before they appear, by simple monitoring of expected faults. One strategy to check the operability of ECU is to execute destructive tests (during start up and shutdown of ECU) that check the given logic and conditions, and keep the results for further analysis. The HTMSS module depicts the need to

10 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

address results from such tests on ECU, and to provide their status on request.

that all affected modules need to implement interfaces with HTMSS.

up and shutdown

<span id="page-10-0"></span>**5 Dependencies to other modules**

actions with MSTP are implementation specific.

collect test results/status from the device under test.

HTMSS module and the application software layer.

<span id="page-10-4"></span>**5.4 Dependencies with MSTP**

within the AUTOSAR software platform.

TOSAR methodology and process.

alities of HTMSS module in AUTOSAR software platform.

test results shall be stored in the non-volatile memory for later use.

<span id="page-10-1"></span>**5.1 EcuM**

<span id="page-10-3"></span>**5.3 RTE**

<span id="page-10-2"></span>**5.2 Application SWC**

The HTMSS has interfaces to some BSW Modules [\[5\]](#page-8-7) and application SWC in the AUTOSAR architecture [\[6\]](#page-8-8). Additionally HTMSS has interfaces with Microcontroller Specific Test Package (MSTP) outside the AUTOSAR architecture. However, the inter-

The ECU State Manager [\[2\]](#page-8-4) shall access the HTMSS services to start the tests, and

The ECUM STARTUP phase and SHUTDOWN phase incorporates the main function-

The application software component shall collect the HTMSS test results (via RTE [\[7\]](#page-8-9)) for evaluations and then to determine the software behavior. Additionally, if needed the

Through the RTE [\[7\]](#page-8-9) data exchange the test result/status are shared between the

The HTMSS [\[1\]](#page-8-3) may access the MSTP module (could be a non-AR software module, being synchronous and/or asynchronous) to manage the below functionalities/ features

• To configure the start up and shutdown tests configured in the HTMSS module

• To trigger the MSTP tests during the ECUM start up and shutdown phases

• To collect the test results and provide to application software for its usage

**Note**: HTMSS module shall interact with MSTP module through wrapper module/ source code (named in this spec MSTP wrapper) configurated/generated using AU-

11 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

up and shutdown

The HTMSS receives the reset reason from the MCU driver (e.g. reset caused by

If the DET is enabled, the HTMSS module informs the Default error tracer about the

dThe code file structure shall contain one or more source files HTMSS\_<xxx>.c, which

12 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

<span id="page-11-0"></span>**5.5 MCU**

shutdown tests execution)

detected development errors.

<span id="page-11-2"></span>**5.7 File structure**

<span id="page-11-4"></span>**[SWS\_HTMSS\_00001]**

<span id="page-11-3"></span>**5.7.1 Code file structure**

<span id="page-11-1"></span>**5.6 Default Error Tracer (Det)**

*Upstream requirements:* [SRS\\_BSW\\_00346](#page-12-1)

contains the entire parts of the HTMSS code.c

up and shutdown

[\[SWS\\_HTMSS\\_00016\]](#page-21-0)

[\[SWS\\_HTMSS\\_00012\]](#page-18-4)

[\[SWS\\_HTMSS\\_00038\]](#page-25-0)

[\[SWS\\_HTMSS\\_00001\]](#page-11-4)

[\[SWS\\_HTMSS\\_00040\]](#page-27-4)

[\[SWS\\_HTMSS\\_00015\]](#page-21-1)

[\[SWS\\_HTMSS\\_00039\]](#page-26-5)

[\[SWS\\_HTMSS\\_00024\]](#page-22-1)

[\[SWS\\_HTMSS\\_00036\]](#page-25-3)

[\[SWS\\_HTMSS\\_00042\]](#page-27-5)

[\[SWS\\_HTMSS\\_00006\]](#page-15-0) [\[SWS\\_HTMSS\\_00016\]](#page-21-0)

[\[SWS\\_HTMSS\\_00029\]](#page-23-0) [\[SWS\\_HTMSS\\_00037\]](#page-25-1)

[\[SWS\\_HTMSS\\_00014\]](#page-20-3) [\[SWS\\_HTMSS\\_00017\]](#page-21-2) [\[SWS\\_HTMSS\\_00018\]](#page-21-3) [\[SWS\\_HTMSS\\_00023\]](#page-22-2) [\[SWS\\_HTMSS\\_91006\]](#page-18-5) [\[SWS\\_HTMSS\\_91007\]](#page-19-2) [\[SWS\\_HTMSS\\_91008\]](#page-20-4) [\[SWS\\_HTMSS\\_91009\]](#page-19-3)

[\[SWS\\_HTMSS\\_00008\]](#page-15-1) [\[SWS\\_HTMSS\\_00009\]](#page-15-2) [\[SWS\\_HTMSS\\_00014\]](#page-20-3) [\[SWS\\_HTMSS\\_00017\]](#page-21-2) [\[SWS\\_HTMSS\\_00018\]](#page-21-3) [\[SWS\\_HTMSS\\_00022\]](#page-22-3) [\[SWS\\_HTMSS\\_91006\]](#page-18-5) [\[SWS\\_HTMSS\\_91007\]](#page-19-2) [\[SWS\\_HTMSS\\_91008\]](#page-20-4) [\[SWS\\_HTMSS\\_91009\]](#page-19-3)

[\[SWS\\_HTMSS\\_00005\]](#page-14-5) [\[SWS\\_HTMSS\\_00010\]](#page-16-4) [\[SWS\\_HTMSS\\_00032\]](#page-24-1) [\[SWS\\_HTMSS\\_00033\]](#page-24-2) [\[SWS\\_HTMSS\\_00034\]](#page-24-3) [\[SWS\\_HTMSS\\_00035\]](#page-25-2)

[\[SWS\\_HTMSS\\_00031\]](#page-24-4) [\[SWS\\_HTMSS\\_00032\]](#page-24-1)

[\[SWS\\_HTMSS\\_00019\]](#page-21-4) [\[SWS\\_HTMSS\\_00020\]](#page-21-5) [\[SWS\\_HTMSS\\_00021\]](#page-22-4) [\[SWS\\_HTMSS\\_00030\]](#page-23-1)

The following tables reference the requirements specified in [\[5\]](#page-8-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Software shall support a tool based

Modules shall only import the necessary information

Modules shall check passed API

<span id="page-12-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_HTMSS\\_00011\]](#page-16-3)

Modules shall provide at least a basic

specifications shall specify at least in the description which other modules

configuration and conditions for

function to read out the version information of a dedicated module

of start up and shutdown tests

configuration of tests at individual hardware resource level

to collect the MSTP tests results

mechanism to share the test results with the application layer software

to configure/Initialise the MSTP tests during ECUM start up phase

5

13 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

parameters for validity

pre-compile configuration

set of module files

detecting an error

implementation

post-build configuration

they require

<span id="page-12-9"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-12-6"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-12-14"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-3"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-12-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-12-16"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-12-12"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-12-8"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-12-15"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-11"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-12-4"></span>**[SRS\_HTMSS\_00002]** The HTMSS shall allow the

<span id="page-12-13"></span>**[SRS\_HTMSS\_00004]** The HTMSS shall provide a

<span id="page-12-7"></span>**[SRS\_HTMSS\_00001]** The HTMSS shall allow configuration

<span id="page-12-2"></span>**[SRS\_HTMSS\_00003]** The HTMSS shall provide a service

<span id="page-12-10"></span>**[SRS\_HTMSS\_00005]** The HTMSS shall provide a service

configuration

<span id="page-12-0"></span>**6 Requirements Tracing**

up and shutdown

[\[SWS\\_HTMSS\\_00025\]](#page-22-5) [\[SWS\\_HTMSS\\_00026\]](#page-23-2) [\[SWS\\_HTMSS\\_00027\]](#page-23-3) [\[SWS\\_HTMSS\\_00028\]](#page-23-4)

[\[SWS\\_HTMSS\\_00043\]](#page-29-2) [\[SWS\\_HTMSS\\_00044\]](#page-29-3)

[\[SWS\\_HTMSS\\_00030\]](#page-23-1)

4

**Table 6.1: Requirements Tracing**

14 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

**Requirement Description Satisfied by**

to trigger the tests execution

to handle the test failure conditions

<span id="page-13-0"></span>**[SRS\_HTMSS\_00006]** The HTMSS shall provide a service

<span id="page-13-1"></span>**[SRS\_HTMSS\_00007]** HTMSS shall provide callout options

up and shutdown

<span id="page-14-0"></span>**7 Functional specification**

• Initialization of HTMSS module

<span id="page-14-2"></span>**7.2 Hardware Test Management**

<span id="page-14-3"></span>**7.2.1 Background & Rationale**

TOSAR platform.

TOSAR environment.

<span id="page-14-4"></span>**7.2.2 Requirements**

<span id="page-14-5"></span>**[SWS\_HTMSS\_00005]**

*Upstream requirements:* [SRS\\_HTMSS\\_00003](#page-12-2)

test results/status, on the requested hardware.c

context.

The basic functionalities of HTMSS can be divided into the following main groups:

• Interface for starting the MSTP tests (startup and shutdown)

The tests implementation and execution is out of HTMSS scope.

• Configure the MSTP tests based on HTMSS configuration (start up/shutdown)

• Provide the MSTP tests status to the other autosar modules (incl. appln SWC)

**Note**: The HTMSS shall not add any test functionality corresponding to MSTP tests.

The overall objective is to provide a fault status of the microcontroller operation by means of hardware test execution in safety-related systems, built on standard AU-

The concept shall provide a facility to execute and log a predefined set of tests. Additionally shall support HW monitoring activities in the context of microcontroller in use, obtain tests results and propagate them to stakeholder software components in AU-

The goal of HTMSS module is to standardize the accessible interfaces that can perform the microcontroller specific start up/shutdown tests outside the AUTOSAR environment and then to collect & evaluate the test results within AUTOSAR software execution

dThe HTMSS shall be able to read the microcontroller specific start up and shutdown

15 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

<span id="page-14-1"></span>**7.1 General behavior**

up and shutdown

**Note**: It is the responsibility of user/integrator to evaluate the HTMSS provided start up and shutdown test results (i.e. in case of failure) and then to define the software

**HINT**: Integrator may have prioritised the tests handling the test results based on the criticality/relevance in the system/safety goals etc. In case of a critical error integrator

dThe pre-compile time configuration parameters shall be checked statically (at least

dIn one configuration, there shall be more than one test per module for testing. These

**Note**: The configuration parameter to handle above requirement shall be adapted in

dIt shall be possible to test the individual hardware resources (e.g. selected via module

**HINT**: A microcontroller may contain two hardware unit for the ADC peripheral. There

**Note**: There can be no guarantee that errors in unused hardware resources do not propagate or have influence on the rest of the microcontroller. Therefore, a complete hardware tests may need to be executed and the test results shall be considered ap-

Refer [Section](#page-40-0) [10.1.3](#page-40-0) HTMSSConfigSet for configuration parameter implementations.

16 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

shall be a support to test / obtain test results for each ADC unit individually.

propriately based on the safety requirements of the ECU.c

reactions. The error hooks (start up & shutdown) shall evaluate the test results.

shall decide to go back to reset state or shutdown sate.

<span id="page-15-0"></span>**[SWS\_HTMSS\_00006]**

<span id="page-15-1"></span>**[SWS\_HTMSS\_00008]**

<span id="page-15-2"></span>**[SWS\_HTMSS\_00009]**

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-12-3)

*Upstream requirements:* [SRS\\_HTMSS\\_00002](#page-12-4)

*Upstream requirements:* [SRS\\_HTMSS\\_00002](#page-12-4)

/ channel ID) on the given hardware.

during compile time) for correctness.c

tests could be executed in parallel.c

HTMSSConfigSet [Section](#page-40-0) [10.1.3](#page-40-0)

up and shutdown

<span id="page-16-0"></span>**7.2.3 States of HTMSS module**

**State Description**

<span id="page-16-1"></span>**7.3 Error Classification**

the respective subsections below.

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-12-5)

<span id="page-16-2"></span>**7.3.1 Development Errors**

BSW modules.

*Upstream requirements:* [SRS\\_HTMSS\\_00003](#page-12-2)

HTMSS\_INIT HTMSS module initialized

HTMSS\_UINIT HTMSS module uninitialized(default value before module initialization)

HTMSS\_BUSY The HTMSS requested tests are not completed/progressing/initiated HTMSS\_IDLE HTMSS requested tests are completed/ NO pending tests are running

Section "Error Handling" of the document [\[5\]](#page-8-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-16-3"></span>**[SWS\_HTMSS\_00011] Definiton of development errors in module HTMSS**

<span id="page-16-8"></span><span id="page-16-7"></span><span id="page-16-6"></span><span id="page-16-5"></span>*Type of error Related error code Error value* A service was called prior to initialization HTMSS\_E\_NOT\_INIT 0x01 A null pointer was passed as an argument HTMSS\_E\_NULL\_POINTER 0x02 A parameter was invalid (unspecific) HTMSS\_E\_PARAM\_INVALID 0x03 Function called when test request is running HTMSS\_E\_BUSY 0x04

17 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

<span id="page-16-4"></span>**[SWS\_HTMSS\_00010]**

d

c

d

c

up and shutdown

<span id="page-17-0"></span>**7.3.2 Runtime Errors**

There are no runtime errors.

<span id="page-17-1"></span>**7.3.3 Production Errors**

<span id="page-17-3"></span>**7.4 Security Events**

There are no production errors.

<span id="page-17-2"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

18 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

up and shutdown

<span id="page-18-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-12-6)

*Module Header File Imported Type* Mcu Mcu.h Mcu\_ResetType Std Std\_Types.h Std\_ReturnType

In this chapter, all types included from the following files are listed:

The HTMSS shall use only the following imported types of other modules:

<span id="page-18-4"></span>**[SWS\_HTMSS\_00012] Definition of imported datatypes of module HTMSS**

Std\_Types.h Std\_VersionInfoType

The following Data Types shall be used for the functions defined in this specification

*Comment* The content of the configuration data structure is implementation

<span id="page-18-5"></span>**[SWS\_HTMSS\_91006] Definition of datatype HTMSS\_TestCfgType**

<span id="page-18-6"></span>specific.

19 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

*Upstream requirements:* [SRS\\_HTMSS\\_00001,](#page-12-7) [SRS\\_HTMSS\\_00002](#page-12-4)

Implementation specific *Type* –

*Description* Configuration data structure of HTMSS module

<span id="page-18-1"></span>**8.1 Imported types**

<span id="page-18-2"></span>**8.2 Type definitions**

<span id="page-18-3"></span>**8.2.1 HTMSS\_TestCfgType**

*Name* HTMSS\_TestCfgType

*Kind* Structure

*Available via* HTMSS.h

d

c

d

c

*Elements*

up and shutdown

<span id="page-19-0"></span>**8.2.2 HTMSS\_TestStatusType**

*Name* HTMSS\_TestStatusType

*Kind* Enumeration

*Available via* HTMSS.h

<span id="page-19-1"></span>**8.2.3 HTMSS\_TestGroupType**

*Name* HTMSS\_TestGroupType

*Kind* Enumeration

*Variation* – *Available via* HTMSS.h

d

c

**Type**

*Range*

d

c

*Range*

<span id="page-19-3"></span>**[SWS\_HTMSS\_91009] Definition of datatype HTMSS\_TestStatusType**

<span id="page-19-5"></span>HTMSS\_STATUS\_OK – Test status PASS HTMSS\_STATUS\_NOK – Test status FAIL HTMSS\_STATUS\_INVALID – Test status is Invalid

<span id="page-19-2"></span>**[SWS\_HTMSS\_91007] Definition of ImplementationDataType HTMSS\_TestGroup**

20 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

HTMSS\_STARTUP – Test to be executed at startup only HTMSS\_SHUTDOWN – Test to be executed at shutdown only

<span id="page-19-4"></span>– Test to be executed at start up and shutdown

<span id="page-19-7"></span><span id="page-19-6"></span>HTMSS\_STATUS\_UNINIT – Test status is not initialized

*Upstream requirements:* [SRS\\_HTMSS\\_00001,](#page-12-7) [SRS\\_HTMSS\\_00002](#page-12-4)

*Description* HTMSS\_TestStatusType describes status of test.

*Upstream requirements:* [SRS\\_HTMSS\\_00001,](#page-12-7) [SRS\\_HTMSS\\_00002](#page-12-4)

HTMSS\_STARTUP\_ SHUTDOWN

*Description* HTMSS\_ TestGroupType describes the test group type

up and shutdown

<span id="page-20-4"></span>**[SWS\_HTMSS\_91008] Definition of ImplementationDataType HTMSS\_TestResult**

*Comment* The test result (e.g. pass, fail, invalid)

*Comment* The identifier of the tested resource

The following sections specify the provided API functions of the HTMSS module.

<span id="page-20-5"></span>[const HTMSS\\_TestCfgType\\*](#page-18-6) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration set in Variant PB (Variant PC requires a NULL\_PTR).

5

21 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

<span id="page-20-3"></span>**[SWS\_HTMSS\_00014] Definition of API function HTMSS\_Init** *Upstream requirements:* [SRS\\_HTMSS\\_00001,](#page-12-7) [SRS\\_HTMSS\\_00002](#page-12-4)

*Upstream requirements:* [SRS\\_HTMSS\\_00001,](#page-12-7) [SRS\\_HTMSS\\_00002](#page-12-4)

*Type* uint8

*Type* uint8

<span id="page-20-0"></span>**8.2.4 HTMSS\_TestResultType**

*Name* HTMSS\_TestResultType

<span id="page-20-7"></span>TestResult

TestSignature

*Description* It describes the current test result

*Kind* Structure

*Variation* – *Available via* HTMSS.h

<span id="page-20-2"></span>**8.3.1 HTMSS\_Init**

<span id="page-20-1"></span>**8.3 Function definitions**

*Service Name* HTMSS\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Syntax* void HTMSS\_Init (

<span id="page-20-6"></span>)

**Type**

*Elements*

d

c

d

up and shutdown

4

dIn case of Variant PB: The function [HTMSS\\_Init](#page-20-5) shall initialize the HTMSS module

dIn case of Variant PC: The function [HTMSS\\_Init](#page-20-5) shall initialize the HTMSS according

dThe service [HTMSS\\_Init](#page-20-5) shall initialize the global variables and data structures of

dThe function [HTMSS\\_Init](#page-20-5) shall initialize MSTP module and configure the MSTP

dThe function [HTMSS\\_Init](#page-20-5) shall determine the last reset reason by calling the

22 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

and according to the configuration set referenced by [ConfigPtr](#page-20-6).c

*Upstream requirements:* [SRS\\_BSW\\_00345,](#page-12-3) [SRS\\_BSW\\_00159](#page-12-9)

*Upstream requirements:* [SRS\\_HTMSS\\_00001,](#page-12-7) [SRS\\_HTMSS\\_00002](#page-12-4)

*Upstream requirements:* [SRS\\_HTMSS\\_00001,](#page-12-7) [SRS\\_HTMSS\\_00002](#page-12-4)

dThe HTMSS is not functional until this function has been called.c

*Parameters (out)* None *Return value* None

*Available via* HTMSS.h

<span id="page-21-1"></span>**[SWS\_HTMSS\_00015]**

<span id="page-21-0"></span>**[SWS\_HTMSS\_00016]**

<span id="page-21-2"></span>**[SWS\_HTMSS\_00017]**

<span id="page-21-3"></span>**[SWS\_HTMSS\_00018]**

<span id="page-21-4"></span>**[SWS\_HTMSS\_00019]**

<span id="page-21-5"></span>**[SWS\_HTMSS\_00020]**

tests.c

c

*Description* Initializes the HTMSS module

*Upstream requirements:* [SRS\\_BSW\\_00404](#page-12-8)

to the pre-compile configuration set.c

the HTMSS including flags and buffers.c

*Upstream requirements:* [SRS\\_HTMSS\\_00005](#page-12-10)

*Upstream requirements:* [SRS\\_HTMSS\\_00005](#page-12-10)

Mcu\_GetResetReason of the MCU driver.c

up and shutdown

<span id="page-22-4"></span>**[SWS\_HTMSS\_00021]**

<span id="page-22-3"></span>**[SWS\_HTMSS\_00022]**

<span id="page-22-2"></span>**[SWS\_HTMSS\_00023]**

<span id="page-22-1"></span>**[SWS\_HTMSS\_00024]**

[E\\_NULL\\_POINTER](#page-16-5).c

d

<span id="page-22-0"></span>**8.3.2 HTMSS\_StartTest**

*Service ID [hex]* 0x03

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

context.c

*Upstream requirements:* [SRS\\_HTMSS\\_00005](#page-12-10)

*Upstream requirements:* [SRS\\_HTMSS\\_00002](#page-12-4)

*Upstream requirements:* [SRS\\_HTMSS\\_00001](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00480](#page-12-11)

*Upstream requirements:* [SRS\\_HTMSS\\_00006](#page-13-0)

)

*Syntax* Std\_ReturnType HTMSS\_StartTest (

*Service Name* HTMSS\_StartTest

figuration of MSTP tests fails for any reason.c

down), if the last reset reason is not MCU\_HWTEST\_RESET.c

dThe function [HTMSS\\_Init](#page-20-5) shall configure the MSTP tests (both start up and shut-

dThe function [HTMSS\\_Init](#page-20-5) shall configure the start up and shutdown tests individually.

**Hint**: The interfaces and test configurations with MSTP module are implementation specific. There may be some cases to configure the same type of tests for execution in both start up and shutdown slots. [HTMSS\\_TestGroupType](#page-19-4) can be used in this

dThe function [HTMSS\\_Init](#page-20-5) shall set the HTMSS state to HTMSS\_UNINIT, if the con-

dIf DET for the HTMSS is enabled: the function [HTMSS\\_Init](#page-20-5) shall check for valid pointer. In case of an error, [HTMSS\\_Init](#page-20-5) shall raise the development error [HTMSS\\_-](#page-16-5)

<span id="page-22-5"></span>**[SWS\_HTMSS\_00025] Definition of API function HTMSS\_StartTest**

<span id="page-22-6"></span>[HTMSS\\_TestGroupType](#page-19-4) GrpId

*Parameters (in)* GrpId The test group type (e.g. start up or shut down)

5

23 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

up and shutdown

4

dThe function [HTMSS\\_StartTest](#page-22-6) shall trigger the MSTP test operation on the re-

dThe function [HTMSS\\_StartTest](#page-22-6) shall set the HTMSS state to HTMSS\_BUSY, if the

dThe function [HTMSS\\_StartTest](#page-22-6) shall handle the start up and shutdown test re-

**Hint**: The interface between HTMSS and the MSTP module is implementation specific. Because the semi manufacturer may define the method of interacting with MSTP

dIf DET for the HTMSS is enabled: the function [HTMSS\\_StartTest](#page-22-6) shall check for valid initialization. In case of failure [HTMSS\\_StartTest](#page-22-6) shall raise the development

dIf DET for the HTMSS is enabled: the function [HTMSS\\_StartTest](#page-22-6) shall check for the valid input parameter. In case of an error, [HTMSS\\_StartTest](#page-22-6) shall raise the

24 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

*Return value* Std\_ReturnType Standard return from function execution

quested hardware. If this is successful, E\_OK shall be returned.c

*Parameters (inout)* None *Parameters (out)* None

*Available via* HTMSS.h

<span id="page-23-2"></span>**[SWS\_HTMSS\_00026]**

<span id="page-23-3"></span>**[SWS\_HTMSS\_00027]**

<span id="page-23-4"></span>**[SWS\_HTMSS\_00028]**

module for the device.c

<span id="page-23-0"></span>**[SWS\_HTMSS\_00029]**

<span id="page-23-1"></span>**[SWS\_HTMSS\_00030]**

quests for the device under test.

c

*Description* Starts the MSTP configured tests

*Upstream requirements:* [SRS\\_HTMSS\\_00006](#page-13-0)

*Upstream requirements:* [SRS\\_HTMSS\\_00006](#page-13-0)

*Upstream requirements:* [SRS\\_HTMSS\\_00006](#page-13-0)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-12-12)

error [HTMSS\\_E\\_NOT\\_INIT](#page-16-6) and return E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_HTMSS\\_00005,](#page-12-10) [SRS\\_HTMSS\\_00006](#page-13-0)

development error [HTMSS\\_E\\_PARAM\\_INVALID](#page-16-7) and return E\_NOT\_OK.c

MSTP status confirm that, test trigger is successful.c

up and shutdown

<span id="page-24-4"></span>**[SWS\_HTMSS\_00031]**

<span id="page-24-0"></span>**8.3.3 HTMSS\_GetTestStatus**

*Service Name* HTMSS\_GetTestStatus

*Service ID [hex]* 0x4

*Parameters (inout)* None

*Available via* HTMSS.h

<span id="page-24-2"></span>**[SWS\_HTMSS\_00033]**

<span id="page-24-3"></span>**[SWS\_HTMSS\_00034]**

status result.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-24-6"></span>)

*Return value* [HTMSS\\_TestStatusType](#page-19-5) –

*Upstream requirements:* [SRS\\_HTMSS\\_00003](#page-12-2)

*Upstream requirements:* [SRS\\_HTMSS\\_00003](#page-12-2)

*Description* Returns current test status on requested test

d

c

*Upstream requirements:* [SRS\\_HTMSS\\_00004](#page-12-13)

development error [HTMSS\\_E\\_BUSY](#page-16-8) and return E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_HTMSS\\_00003,](#page-12-2) [SRS\\_HTMSS\\_00004](#page-12-13)

*Syntax* [HTMSS\\_TestStatusType](#page-19-5) HTMSS\_GetTestStatus (

<span id="page-24-5"></span>[HTMSS\\_TestGroupType](#page-19-4) GrpId,

*Parameters (in)* GrpId The test group type (e.g. start up or shutdown)

*Parameters (out)* RequestTestResultPtr Pointer to store the request result

dIf DET for the HTMSS is enabled: when called while a start request is already in place, is not in the state HTMSS\_IDLE, the function [HTMSS\\_StartTest](#page-22-6) shall raise the

<span id="page-24-1"></span>**[SWS\_HTMSS\_00032] Definition of API function HTMSS\_GetTestStatus**

[HTMSS\\_TestResultType\\*](#page-20-7) RequestTestResultPtr

dThe function [HTMSS\\_GetTestStatus](#page-24-5) shall collect the test status from the MSTP and store the read data in the out parameter RequestTestResultPtr, if OUT parameter is not a NULL\_PTR and return [HTMSS\\_TestStatusType](#page-19-5) with test status result.c

dIf the OUT parameter is NULL\_PTR, the function [HTMSS\\_GetTestStatus](#page-24-5) shall NOT update the OUT parameter but shall return [HTMSS\\_TestStatusType](#page-19-5) with the test

25 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

up and shutdown

<span id="page-25-2"></span>**[SWS\_HTMSS\_00035]**

<span id="page-25-3"></span>**[SWS\_HTMSS\_00036]**

invoking this API function.

facturer specific guidelines.c

<span id="page-25-1"></span>**[SWS\_HTMSS\_00037]**

<span id="page-25-0"></span>**[SWS\_HTMSS\_00038]**

[VALID](#page-19-7).c

*Upstream requirements:* [SRS\\_HTMSS\\_00003](#page-12-2)

*Upstream requirements:* [SRS\\_HTMSS\\_00003](#page-12-2)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-12-12)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-14)

status depend on the input parameter [GrpId](#page-24-6).

the MSTP provided status confirm the test completion.c

dThe function [HTMSS\\_GetTestStatus](#page-24-5) shall set the HTMSS state to HTMSS\_IDLE, if

dThe function [HTMSS\\_GetTestStatus](#page-24-5) shall provide the start up and shutdown test

**Hint**: The integrator/user shall ensure that a valid test status is readily available before

**Note**: The methods/mechanisms to read/collect the requested test status are implementation specific and depending on the MSTP interfaces and microcontroller manu-

dIf DET for the HTMSS is enabled the function [HTMSS\\_GetTestStatus](#page-24-5) shall check for valid initialization. In case of failure [HTMSS\\_GetTestStatus](#page-24-5) shall raise the devel-

dIf DET for the HTMSS is enabled: the function [HTMSS\\_GetTestStatus](#page-24-5) shall check for the valid input parameter. In case of an error, [HTMSS\\_GetTestStatus](#page-24-5) shall raise the development error [HTMSS\\_E\\_PARAM\\_INVALID](#page-16-7) and return [HTMSS\\_STATUS\\_IN-](#page-19-7)

26 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

opment error [HTMSS\\_E\\_NOT\\_INIT](#page-16-6) and return [HTMSS\\_STATUS\\_UNINIT](#page-19-6).c

up and shutdown

<span id="page-26-0"></span>**8.3.4 HTMSS\_GetVersionInfo**

d

c

None

None

the module.

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-12-15)

*Service Name* HTMSS\_GetVersionInfo

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None

*Return value* None *Description* –

*Available via* HTMSS.h

<span id="page-26-1"></span>**8.4 Callback notifications**

<span id="page-26-2"></span>**8.5 Scheduled functions**

<span id="page-26-3"></span>**8.6 Expected interfaces**

<span id="page-26-4"></span>**8.6.1 Mandatory Interfaces**

In this chapter, all interfaces required from other modules are listed.

This chapter defines all interfaces, which are required to fulfill the core functionality of

27 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void HTMSS\_GetVersionInfo (

)

<span id="page-26-5"></span>**[SWS\_HTMSS\_00039] Definition of API function HTMSS\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

up and shutdown

<span id="page-27-4"></span>**[SWS\_HTMSS\_00040] Definition of mandatory interfaces required by module**

Mcu\_GetResetReason Mcu.h The service reads the reset type from the hardware,

This chapter defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_HTMSS\_00041] Definition of optional interfaces requested by module**

This chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interface described here is used to generate the RTE between

28 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

<span id="page-27-5"></span>**[SWS\_HTMSS\_00042] Definition of ClientServerInterface GetTestStatus**

Det\_ReportError Det.h Service to report development errors.

if supported.

**HTMSS**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-12-16)

<span id="page-27-0"></span>**8.6.2 Optional Interfaces**

<span id="page-27-1"></span>**8.6.3 Configurable interfaces**

<span id="page-27-2"></span>**8.7 Service Interfaces**

There are no configurable interfaces.

application software and the HTMSS module.

<span id="page-27-3"></span>**8.7.1 Client server interface - GetTestStatus**

*Upstream requirements:* [SRS\\_HTMSS\\_00004](#page-12-13)

of the module.

**HTMSS** d

c

d

*API Function Header File Description*

*API Function Header File Description*

up and shutdown

<span id="page-28-4"></span><span id="page-28-2"></span><span id="page-28-1"></span>Test status is Invalid

<span id="page-28-5"></span>0 HTMSS\_STATUS\_OK Test status PASS 0 HTMSS\_STATUS\_NOK Test status FAIL

<span id="page-28-3"></span>0 HTMSS\_STATUS\_ INVALID

*Type* [HTMSS\\_TestGroupType](#page-19-4)

*Type* [HTMSS\\_TestResultType](#page-20-7)

*Comment* Returns current test status on requested test

*Direction* IN

*Variation* – RequestTestResultPtr

*Direction* OUT

[HTMSS\\_STATUS\\_NOK](#page-28-2) [HTMSS\\_STATUS\\_INVALID](#page-28-3) [HTMSS\\_STATUS\\_UNINIT](#page-28-4)

*Kind* RequiredPort *Interface* [GetTestStatus](#page-28-5)

*Variation* –

GrpId

0 HTMSS\_STATUS\_UNINIT Test status is not initialized

*Comment* The test group type (e.g. start up or shutdown)

*Comment* Pointer to provide Test results along with Test

**[SWS\_HTMSS\_91011] Definition of Port GetTestStatus required by module**

Callouts are code fragments that must be added to the HTMSS module during ECU integration. The content of most callouts is hand-written code. The HTMSS module configuration tool generates a default implementation for some callouts which is edited

29 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

*Name* GetTestStatus

*Operation* GetTestStatus

*Variation* –

*Mapped to API* [HTMSS\\_GetTestStatus](#page-24-5)

*Possible Errors* [HTMSS\\_STATUS\\_OK](#page-28-1)

*Name* GetTestStatus

<span id="page-28-0"></span>**8.8 Callout Definitions**

*Description* – *Variation* –

*Comment* – *IsService* true *Variation* –

*Possible Errors*

*Parameters*

c

c

**HTMSS** d

up and shutdown

manually by the integrator. Conceptually, these callouts belong to the ECU integration

**Note**: The error hook is an integration code to control the ECU processing in case of any tests failure.It may be a critical error for the system under development, so the

<span id="page-29-2"></span>**[SWS\_HTMSS\_00043] Definition of API function HTMSS\_StartupTestErrorHook**

*Description* The ECU State Manager will call the error hook if the HTMSS provided startup test results have

<span id="page-29-3"></span>**[SWS\_HTMSS\_00044] Definition of callout function HTMSS\_ShutdownTestError**

5

30 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

requirements, i.e. reset, safe state etc...

a failure. In this situation, the integrator has to control the CPU processing based on the system

integrator can react to the test failure (e.g. reset, halt, safe state)

<span id="page-29-0"></span>**8.8.1 HTMSS\_StartupTestErrorHook**

*Upstream requirements:* [SRS\\_HTMSS\\_00007](#page-13-1)

*Service Name* HTMSS\_StartupTestErrorHook

<span id="page-29-1"></span>**8.8.2 HTMSS\_ShutdownTestErrorHook**

*Upstream requirements:* [SRS\\_HTMSS\\_00007](#page-13-1)

*Service Name* HTMSS\_ShutdownTestErrorHook

*Syntax* void HTMSS\_ShutdownTestErrorHook ( void )

*Service ID [hex]* 0x7

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via*

c

**Hook**

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void HTMSS\_StartupTestErrorHook ( void )

code.

d

up and shutdown

4

*Description* The ECU State Manager will call the error hook if the HTMSS provided shutdown test results

31 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

system requirements, i.e. reset, safe state etc...

have a failure. In this situation, the integrator has to control the CPU processing based on the

*Service ID [hex]* 0x8

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* HTMSS.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant up and shutdown

<span id="page-31-0"></span>**9 Sequence diagrams**

<span id="page-31-1"></span>**9.1 Sequence diagram example of HTMSS Initialization**

**Figure 9.1: HTMSS Initialization**

32 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

up and shutdown

<span id="page-32-0"></span>**9.2 Sequence diagram example of startup test execution**

**Figure 9.2: Startup test execution**

33 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

up and shutdown

<span id="page-33-0"></span>**9.3 Sequence diagram example of shutdown test execution**

**Figure 9.3: Shutdown test execution**

34 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

up and shutdown

<span id="page-34-0"></span>**9.4 Sequence diagram example handling the last shutdown test**

**Figure 9.4: Handling the last shutdown test results**

35 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

**ule**

**results immediately after the ECU reset raised by MSTP mod-**

up and shutdown

<span id="page-35-0"></span>**9.5 Sequence diagram example of collecting the shutdown test**

**Figure 9.5: Collecting the shutdown test results**

36 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

**results**

up and shutdown

<span id="page-36-0"></span>**9.6 Sequence diagram example of ECU shutdown when HTMSS is**

**Figure 9.6: ECU shutdown with HTMSS integrated**

37 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

**integrated in the system**

up and shutdown

<span id="page-37-0"></span>**9.7 Sequence diagram example of application SWC collecting the**

**Figure 9.7: Application SWC collecting the test results**

38 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

**test results**

up and shutdown

<span id="page-38-0"></span>**10 Configuration specification**

of the parameters are described in the Chapters below.

<span id="page-38-1"></span>**10.1 Containers and configuration parameters**

The actual implementation is up to the specification user.

**[ECUC\_HTMSS\_00001] Definition of EcucModuleDef HTMSS** d

<span id="page-38-2"></span>**10.1.1 HTMSS**

**Included Containers**

c

**Module Name** HTMSS

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

The following chapters summarize all configuration parameters. The detailed meanings

The following chapters summarize all configuration parameters. However, the content

of this chapter is, intended to provide as an example for reference purposes.

**Description** Configuration of the Hardware Test Management start up and shutdown (HTMSS) module.

[HTMSSConfigSet](#page-40-1) 1..\* This is the base container that contains the configuration

[HTMSSGeneral](#page-39-1) 1 This container holds the general parameters of the HTMSS module.

39 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

<span id="page-38-3"></span>parameters & sub containers of HTMSS module.

up and shutdown

+parameter

+parameter

HTMSSGeneral: EcucParamConfContainerDef

+container

+container

HTMSSConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-39-1"></span>**Figure 10.1: HTMSS ECUC Parameters**

**[ECUC\_HTMSS\_00619] Definition of EcucParamConfContainerDef HTMSSGen-**

**Description** This container holds the general parameters of the HTMSS module.

[HTMSSDevErrorDetect](#page-40-2) 1 [\[ECUC\\_HTMSS\\_00002\]](#page-40-3) [HTMSSVersionInfoApi](#page-40-4) 1 [\[ECUC\\_HTMSS\\_00003\]](#page-40-5)

40 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

**Parameter Name Multiplicity ECUC ID**

HTMSS: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+module

<span id="page-39-0"></span>**10.1.2 HTMSSGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** HTMSSGeneral **Parent Container** [HTMSS](#page-38-3)

**eral** d

c

AUTOSARParameterDefinition: EcucDefinitionCollection

(from ECUCParameterDefinitions)

up and shutdown

AUTOSAR CP R24-11

HTMSSDevErrorDetect: EcucBooleanParamDef defaultValue = false

HTMSSVersionInfoApi: EcucBooleanParamDef defaultValue = false

<span id="page-40-3"></span>**[ECUC\_HTMSS\_00002] Definition of EcucBooleanParamDef HTMSSDevErrorDe-**

<span id="page-40-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-40-5"></span>**[ECUC\_HTMSS\_00003] Definition of EcucBooleanParamDef HTMSSVersionInfo**

<span id="page-40-4"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_HTMSS\_00012] Definition of EcucParamConfContainerDef HTMSSConfig**

**Description** This is the base container that contains the configuration parameters & sub containers

41 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

<span id="page-40-1"></span>of HTMSS module.

**tect** d

c

c

**Set** d

**Api** d

**Parameter Name** HTMSSDevErrorDetect **Parent Container** [HTMSSGeneral](#page-39-1)

**Type** EcucBooleanParamDef

**Parameter Name** HTMSSVersionInfoApi **Parent Container** [HTMSSGeneral](#page-39-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

<span id="page-40-0"></span>**10.1.3 HTMSSConfigSet**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** HTMSSConfigSet

**Parent Container** [HTMSS](#page-38-3)

**Configuration Parameters**

**No Included Parameters**

**Description** Activate/Deactivate the version information API.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Switch for enabling the DET.

up and shutdown

**Figure 10.2: HTMSS Configuration**

42 of 42 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager

For details refer to the chapter 10.3 "Published Information" in [\[5\]](#page-8-7).

**No Included Containers**

<span id="page-41-0"></span>**10.2 Published Information**

c

up and shutdown