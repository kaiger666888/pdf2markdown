Manager on start up and

No content changes

No content changes

No content changes

UML model

to published

Initial Release

Headerfile cleanup

model

Chapter 7.3.1 generated from BSW

Chapter 8 generated from BSW UML

Changed Document Status from Final

Chapter 7.1 structure updated

**Document Title** Specification of Hardware Test

shutdown

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11 AUTOSAR

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 703

1 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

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

2 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

8.3.4 [HTMSS\\_GetVersionInfo............................................................................24](#page-23-0) 8.4 Call-back notifications [.....................................................................................25](#page-24-0) 8.5 [Scheduled functions........................................................................................25](#page-24-1) 8.6 [Expected Interfaces.........................................................................................25](#page-24-2) 8.6.1 [Mandatory Interfaces.................................................................................25](#page-24-3) 8.6.2 Optional Interfaces [....................................................................................25](#page-24-4) 8.6.3 Configurable interfaces [.............................................................................25](#page-24-5) 8.7 [Service Interfaces............................................................................................26](#page-25-0) 8.7.1 [Client server interface –GetTestStatus.....................................................26](#page-25-1) 8.8 Callout Definitions [...........................................................................................27](#page-26-0) 8.8.1 HTMSS\_StartupTestErrorHook [................................................................27](#page-26-1) 8.8.2 HTMSS\_ShutdownTestErrorHook [............................................................28](#page-27-0)

9 [Sequence diagrams..........................................................................................29](#page-28-0)

9.4 [Sequence diagram example handling the last shutdown test results](#page-31-0) 

9.6 [Sequence diagram example of ECU shutdown when HTMSS is](#page-33-0) 

9.7 [Sequence diagram example of application SWC collecting the test](#page-34-0) 

9.1 [Sequence diagram example of HTMSS Initialization](#page-28-1) .....................................29 9.2 [Sequence diagram example of startup test execution....................................30](#page-29-0) 9.3 [Sequence diagram example of shutdown test execution](#page-30-0) ...............................31

[immediately after the ECU reset raised by MSTP module](#page-31-0) .............................32 9.5 [Sequence diagram example of collecting the shutdown test results..............33](#page-32-0)

integrated in the system [..................................................................................34](#page-33-0)

results [..............................................................................................................35](#page-34-0)

10 Configuration specification [...............................................................................36](#page-35-0)

10.1 [Containers and configuration parameters.................................................36](#page-35-1) 10.1.1 HTTMS [......................................................................................................36](#page-35-2) 10.1.2 [HTTMSSGeneral.......................................................................................37](#page-36-0) 10.1.3 [HTTMSSConfigSet....................................................................................38](#page-37-0) 10.2 Published Information [...............................................................................39](#page-38-0)

4 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-4-0"></span>**1 Introduction and functional overview**

standardized basic software architecture of AUTOSAR.

results/status within the AUTOSAR standard software platform.

usages.

behavior.

software platform.

This specification describes the concept, interfaces and the configuration of the

The HTMSS module shall provide the test status/results for the application SWC

The purpose of this module is to provide an infrastructure for integrating/transforming the microcontroller manufacturer specific start up and shutdown tests (e.g. BIST) test

The basic functionalities of this module includes collecting the test results/status from the MSTP, configure MSTP tests, start tests execution, provide the MSTP test status to EcuM module and application SWC to evaluate the test results for the system

The HTMSS module integrates on the level of the AUTOSAR BSW service layer. Below figure shows the functional integration of the HTMSS module in AUTOSAR

module Hardware Test Management start up and shutdown (HTMSS).

The module HTMSS is a basic software module at the service layer of the

5 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

startup and shutdown tests on the device under development The test results/status are available to the HTMSS module access

It shall be possible to run Microcontroller Specific Test Package (MSTP)

The HTMSS module pre-integration requirements are:

**Figure 1 HTMSS interaction overview** Note: MSTP wrapper is an intermediate module for accessing the MSTP module from an AR standardized module HTMSS. The MSTP wrapper can be implemented manually or can be generated/configured using AUTOSAR methodology/process.

It shall be possible to configure the MSTP start up and shutdown tests via

The role of HTMSS module in different phases of the standard AUTOSAR software

**Figure 2 HTMSS phases overview**

Before AUTOSAR OS – This phase is delimited by the MCU reset to the call to StartOS() function. During this state there a wide range of possibilities for execution of various types of tests. The MCU periphery

During AUTOSAR HW/SW Initialization by EcuM\_Init(), it is possible to execute further diagnostic tests within the AUTOSAR context. Rather

AUTOSAR OS and SW-C initialization – the phase is delimited by the

The HTMSS will be fully available at the end of Phase 2, since it requires integral parts of AUTOSAR to be executed as a System

start of AUTOSAR OS using the function call StartOS() until the

and AUTOSAR is not initialized at first, this provides potential opportunity for executing destructive tests, MCU built-in tests, fault injection tests etc. That phase is also used to evaluate the results obtained by tests during shutdown phase, through the reset logic.

*Note: The HTMSS phases described below are for explaining the functionalities of HTMSS module in a typical AUTOSAR ECU software execution environment. These* 

*phases shall NOT be referred to the phases defined in EcuM.*

Note: The HTMSS concept may be considered for integration in AUTOSAR architecture to achieve safety goals for a safety relevant ECU, but it is NOT

HTMSS module

mandatory always.

HTMSS Phase 1:

Service.

HTMSS Phase 2:

execution platform is depicted below.

6 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

non-destructive tests can be executed within EcuM.

complete AUTOSAR is initialized including application software

During this phase, the diagnostic test results can be provided by HTMSS and consumed by Safety SW-C for further decisions.

latent fault contributors – ECC fault detection mechanisms, ADC operational capabilities etc. The HTMSS concept does not support Runtime Tests yet (which is a different set of tests), therefore HTMSS can only provide test results from the previously executed Startup and

AUTOSAR executing safety function – During this phase, the system has started the intended functionality and safety function is part of it. The phase is suitable for monitoring mechanisms accommodation as well as some built-in diagnostic mechanisms, which could be single or

AUTOSAR shutdown. This phase offers a possibility to execute tests,

which are not preferable to be executed at any other phase (for example the execution time is too long) and which are able to communicate their results over an MCU reset. The results can be

components.

Shutdown tests during Phase 3.

evaluated during a subsequent MCU startup.

HTMSS Phase 3:

HTMSS Phase 4:

7 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

ECUM Electronic Control Unit Manager

MSTP Microcontroller Specific Test Package

HTMSS Hardware Test Management startup shutdown

ADC Analog to Digital converter

BIST Built In Self Test BSW Basic Software DET Default error tracer ECU Electronic Control Unit

MCU Micro Controller Unit

RTE Run Time Environment

*Abbreviation / Acronym:*

8 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_BasicSoftwareModules.pdf

[2] AUTOSAR Layered Software Architecture

AUTOSAR\_CP\_SWS\_BSWGeneral.pdf

AUTOSAR\_CP\_SWS\_MemoryMapping.pdf

AUTOSAR\_CP\_SWS\_ECUStateManager.pdf

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture.pdf

[3] AUTOSAR General Specification for Basic Software Modules

AUTOSAR\_CP\_TR\_HWTestManagementIntegrationGuide.pdf

<span id="page-8-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules

[4] Specification of Memory Mapping

AUTOSAR\_CP\_SWS\_RTE.pdf

[6] Specification of ECU state manager

AUTOSAR\_CP\_SRS\_HTMSS.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

[3], which are also valid for HTMSS module

required specification for AUTOSAR HTMSS module.

<span id="page-8-3"></span>[5] IEC 7498-1 The Basic Model, IEC Norm, 1994

[5] Specification of RTE

[7] Requirements on HTMSS

[8] Technical Report on HTMSS

**3.3 Related specification**

9 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [3] shall be considered as additional and

<span id="page-9-0"></span>**4 Constraints and assumptions**

**4.1 Limitations**

AUTOSAR software platform

methodology/process.

status on request.

required.

<span id="page-9-1"></span>This document is applicable for AUTOSAR release 4.3.0

on the MSTP test configuration capabilities and features.

<span id="page-9-2"></span>respective application SWC level, if needed.

**4.2 Applicability to car domains**

The use of this module is optional and only in case where the provided functionality is

To integrate needed range of testing capabilities for specific solution, it has required

Example: The MSTP (microcontroller specific test package) module from the semi

The start up/shutdown test configurations are up to the system integrator and based

The test results storage in NV memory and DEM error reporting requirements are out

Each ECU is designed to provide predefined functionality in the context of given system architecture. Then it is of great importance that this ECU operates without failures, which in turn can be avoided or detected before they appear, by simple monitoring of expected faults. One strategy to check the operability of ECU is to execute destructive tests (during start up and shutdown of ECU) that check the given logic and conditions, and keep the results for further analysis. The HTMSS module depicts the need to address results from such tests on ECU, and to provide their

The module HTMSS shall interact with the assumed test module (MSTP) via a wrapper implementation (in this spec named as MSTP wrapper) using AR

of scope from HTMSS module. Integrator shall manage these requirements at

that all affected modules need to implement interfaces with HTMSS.

manufacturer is a mandatory module for integrating the HTMSS module in

10 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>interactions with MSTP are implementation specific.

collect test results/status from the device under test.

<span id="page-10-4"></span>HTMSS module and the application software layer.

features within the AUTOSAR software platform.

**5.4 Dependencies with MSTP**

<span id="page-10-5"></span>methodology and process.

shutdown tests execution)

**5.1 EcuM**

**5.3 RTE**

Note:

**5.5 MCU**

**5.2 Application SWC**

The HTMSS has interfaces to some BSW Modules and application SWC in the AUTOSAR architecture. Additionally HTMSS has interfaces with Microcontroller Specific Test Package (MSTP) outside the AUTOSAR architecture. However, the

The ECU State Manager shall access the HTMSS services to start the tests, and

The application software component shall collect the HTMSS test results (via RTE) for evaluations and then to determine the software behavior. Additionally, if needed

Through the RTE data exchange the test result/status are shared between the

The HTMSS may access the MSTP module (could be a non-AR software module, being synchronous and/or asynchronous) to manage the below functionalities/

HTMSS module shall interact with MSTP module through wrapper module/source code (named in this spec MSTP wrapper) configurated/generated using AUTOSAR

The HTMSS receives the reset reason from the MCU driver (e.g. reset caused by

 To configure the start up and shutdown tests configured in the HTMSS module To trigger the MSTP tests during the ECUM start up and shutdown phases To collect the test results and provide to application software for its usage

The ECUM STARTUP phase and SHUTDOWN phase incorporates the main

<span id="page-10-2"></span>functionalities of HTMSS module in AUTOSAR software platform.

<span id="page-10-3"></span>the test results shall be stored in the non-volatile memory for later use.

11 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

If the DET is enabled, the HTMSS module informs the Default error tracer about the

The code file structure shall contain one or more source files HTMSS\_<xxx>.c, which

<span id="page-11-0"></span>**5.6 Default Error Tracer (Det)**

<span id="page-11-1"></span>detected development errors.

<span id="page-11-2"></span>**5.7.1 Code file structure**

contains the entire parts of the HTMSS code. ⌋

**5.7 File structure**

[SWS\_HTMSS\_00001]⌈

12 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

SWS\_HTMSS\_00016

SWS\_HTMSS\_00012

SWS\_HTMSS\_00011

SWS\_HTMSS\_00040

SWS\_HTMSS\_00015

SWS\_HTMSS\_00039

SWS\_HTMSS\_91009

SWS\_HTMSS\_91009

SWS\_HTMSS\_00021

SWS\_HTMSS\_00006, SWS\_HTMSS\_00016

SWS\_HTMSS\_00014, SWS\_HTMSS\_00017, SWS\_HTMSS\_00023, SWS\_HTMSS\_91006, SWS\_HTMSS\_91007, SWS\_HTMSS\_91008,

SWS\_HTMSS\_00008, SWS\_HTMSS\_00009, SWS\_HTMSS\_00014, SWS\_HTMSS\_00017, SWS\_HTMSS\_00022, SWS\_HTMSS\_91006, SWS\_HTMSS\_91007, SWS\_HTMSS\_91008,

SWS\_HTMSS\_00005, SWS\_HTMSS\_00032, SWS\_HTMSS\_00033, SWS\_HTMSS\_00034, SWS\_HTMSS\_00035, SWS\_HTMSS\_00036

SWS\_HTMSS\_00032, SWS\_HTMSS\_00042

SWS\_HTMSS\_00019, SWS\_HTMSS\_00020,

SWS\_HTMSS\_00025, SWS\_HTMSS\_00026, SWS\_HTMSS\_00027, SWS\_HTMSS\_00028

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00345 BSW Modules shall support

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00407 Each BSW module shall

SRS\_HTMSS\_00001 The HTMSS shall allow

SRS\_HTMSS\_00002 The HTMSS shall allow the

level

SRS\_HTMSS\_00003 The HTMSS shall provide a

SRS\_HTMSS\_00004 The HTMSS shall provide a

SRS\_HTMSS\_00005 The HTMSS shall provide a

SRS\_HTMSS\_00006 The HTMSS shall provide a

execution

tests results

layer software

start up phase

of these.

The following table references relevant features specified in [\[3\]](#page-8-1) and links to the fulfilments

**Requirement Description Satisfied by**

Basic Software shall support a tool based configuration

Modules shall only import the

necessary information

pre-compile configuration

post-build configuration

dedicated module implementation

shutdown tests

specifications shall specify at least in the description which other modules they require

provide a function to read out the version information of a

configuration of start up and

configuration of tests at individual hardware resource

service to collect the MSTP

mechanism to share the test results with the application

service to configure/Initialise the MSTP tests during ECUM

service to trigger the tests

13 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

SRS\_HTMSS\_00007 HTMSS shall provide callout SWS\_HTMSS\_00043, SWS\_HTMSS\_00044

options to handle the test

failure conditions

14 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-14-1"></span><span id="page-14-0"></span>**7 Functional specification**

Initialization of HTMSS module

**7.2 Hardware Test Management**

<span id="page-14-3"></span>**7.2.1 Background & Rationale**

AUTOSAR platform.

<span id="page-14-4"></span>execution context.

AUTOSAR environment.

**7.2.2 Requirements**

test results/status, on the requested hardware.

shall decide to go back to reset state or shutdown sate.

during compile time) for correctness. ⌋(SRS\_BSW\_00345)

[SWS\_HTMSS\_00005]⌈

⌋( SRS\_HTMSS\_00003)

[SWS\_HTMSS\_00006]⌈

Note:

The basic functionalities of HTMSS can be divided into the following main groups:

Interface for starting the MSTP tests (startup and shutdown)

<span id="page-14-2"></span>The tests implementation and execution is out of HTMSS scope.

Configure the MSTP tests based on HTMSS configuration (start up/shutdown)

Provide the MSTP tests status to the other autosar modules (incl. appln SWC)

Note: The HTMSS shall not add any test functionality corresponding to MSTP tests.

The overall objective is to provide a fault status of the microcontroller operation by means of hardware test execution in safety-related systems, built on standard

The goal of HTMSS module is to standardize the accessible interfaces that can perform the microcontroller specific start up/shutdown tests outside the AUTOSAR environment and then to collect & evaluate the test results within AUTOSAR software

The HTMSS shall be able to read the microcontroller specific start up and shutdown

It is the responsibility of user/integrator to evaluate the HTMSS provided start up and

HINT: Integrator may have prioritised the tests handling the test results based on the criticality/relevance in the system/safety goals etc. In case of a critical error integrator

shutdown test results (i.e. in case of failure) and then to define the software reactions. The error hooks (start up & shutdown) shall evaluate the test results.

The concept shall provide a facility to execute and log a predefined set of tests. Additionally shall support HW monitoring activities in the context of microcontroller in use, obtain tests results and propagate them to stakeholder software components in

**7.1 General behavior**

15 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

The pre-compile time configuration parameters shall be checked statically (at least

In one configuration, there shall be more than one test per module for testing. These

Note: The configuration parameter to handle above requirement shall be adapted in

Refer Chapter 10.2.3 HTMSSConfigSet for configuration parameter implementations.

HINT: A microcontroller may contain two hardware unit for the ADC peripheral. There

Note: There can be no guarantee that errors in unused hardware resources do not propagate or have influence on the rest of the microcontroller. Therefore, a complete hardware tests may need to be executed and the test results shall be considered

It shall be possible to test the individual hardware resources (e.g. selected via

shall be a support to test / obtain test results for each ADC unit individually.

HTMSS\_UINIT HTMSS module uninitialized(default value before module initialization)

HTMSS\_BUSY The HTMSS requested tests are not completed/progressing/initiated

HTMSS\_IDLE HTMSS requested tests are completed/ NO pending tests are running

appropriately based on the safety requirements of the ECU.

[SWS\_HTMSS\_00008]⌈

⌋(SRS\_HTMSS\_00002)

[SWS\_HTMSS\_00009]⌈

⌋(SRS\_HTMSS\_00002)

[SWS\_HTMSS\_00010]⌈

*State Description*

⌋()

tests could be executed in parallel.

HTMSSConfigSet (Chapter 10.2.3)

module / channel ID) on the given hardware.

<span id="page-15-0"></span>**7.2.3 States of HTMSS module**

HTMSS\_INIT HTMSS module initialized

16 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-16-0"></span>**7.3 Error classification**

**[SWS\_HTMSS\_00011]**⌈

⌋(SRS\_BSW\_00337)

<span id="page-16-2"></span>**7.3.2 Runtime Errors**

**7.3.3 Transient Faults**

**7.3.4 Production Error**

<span id="page-16-5"></span>There are no production errors

**7.3.5 Extended Production Errors**

There are no extended production errors

<span id="page-16-4"></span>There are no transient faults.

<span id="page-16-3"></span>There are no runtime errors

<span id="page-16-1"></span>**7.3.1 Development Errors**

17 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

*Type of error Related error code Error value*

A service was called prior to initialization HTMSS\_E\_NOT\_INIT 0x01

A null pointer was passed as an argument HTMSS\_E\_NULL\_POINTER 0x02

A parameter was invalid (unspecific) HTMSS\_E\_PARAM\_INVALID 0x03

Function called when test request is running HTMSS\_E\_BUSY 0x04

<span id="page-17-1"></span><span id="page-17-0"></span>**8 API specification**

In this chapter, all types included from the following files are listed:

*Module Header File Imported Type*

Mcu Mcu.h Mcu\_ResetType

The HTMSS shall use only the following imported types of other modules:

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

<span id="page-17-3"></span>The following Data Types shall be used for the functions defined in this specification

*Comment* The content of the configuration data structure is implementation

**8.1 Imported types** 

**[SWS\_HTMSS\_00012]**⌈

<span id="page-17-2"></span>⌋(SRS\_BSW\_00301)

**8.2 Type definitions**

**[SWS\_HTMSS\_91006]**⌈

*Kind* Structure

*via* HTMSS.h

**[SWS\_HTMSS\_91009]**⌈

*Elements*

*Available* 

**8.2.1 HTMSS\_TestCfgType**

Implementation specific

⌋(SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

<span id="page-17-4"></span>**8.2.2 HTMSS\_TestStatusType**

specific.

*Description* Configuration data structure of HTMSS module

*Type* --

*Name* HTMSS\_TestCfgType

Std

18 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

Test to be executed at start up and

HTMSS\_STATUS\_OK -- Test status PASS

HTMSS\_STATUS\_NOK -- Test status FAIL

HTMSS\_STATUS\_INVALID -- Test status is Invalid

HTMSS\_STARTUP -- Test to be executed at startup only

HTMSS\_SHUTDOWN -- Test to be executed at shutdown only

shutdown

HTMSS\_STATUS\_UNINIT -- Test status is not initialized

*Name* HTMSS\_TestStatusType

*Description* HTMSS\_TestStatusType describes status of test.

⌋(SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

HTMSS\_STARTUP\_

⌋(SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

<span id="page-18-1"></span>**8.2.4 HTMSS\_TestResultType**

*Name* HTMSS\_TestResultType

TestResult

*Type* uint8

SHUTDOWN --

*Description* HTMSS\_ TestGroupType describes the test group type

<span id="page-18-0"></span>**8.2.3 HTMSS\_TestGroupType**

*Name* HTMSS\_TestGroupType

*Kind* Enumeration

*Available via* HTMSS.h

**[SWS\_HTMSS\_91007]**⌈

*Kind* Enumeration

*Range*

*Range*

*Variation* --

*Available via* HTMSS.h

**[SWS\_HTMSS\_91008]**⌈

*Elements*

*Kind* Structure

19 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

*Comment* The test result (e.g. pass, fail, invalid)

TestSignature

*Description* It describes the current test result

⌋(SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

void HTMSS\_Init (

NULL\_PTR).

*Variation* --

*Available via* HTMSS.h

<span id="page-19-0"></span>**8.3 Function definitions**

**8.3.1 HTMSS\_Init**

**[SWS\_HTMSS\_00014]**⌈

*Service ID [hex]* 0x01

*Parameters (in)* Config

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* HTMSS.h

[SWS\_HTMSS\_00015]⌈

*Syntax*

*Parameters* 

*Service Name* HTMSS\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

Ptr

*Description* Initializes the HTMSS module

⌋(SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

*Type* uint8

*Comment* The identifier of the tested resource

<span id="page-19-1"></span>The following sections specify the provided API functions of the HTMSS module.

const HTMSS\_TestCfgType\* ConfigPtr

Pointer to configuration set in Variant PB (Variant PC requires a

20 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

In case of Variant PB: The function HTMSS\_Init shall initialize the HTMSS module and according to the configuration set referenced by ConfigPtr. ⌋ (SRS\_BSW\_00404)

In case of Variant PC: The function HTMSS\_Init shall initialize the HTMSS according

The service HTMSS\_Init() shall initialize the global variables and data structures of

The function HTMSS\_Init() shall initialize MSTP module and configure the MSTP

The function HTMSS\_Init() shall determine the last reset reason by calling the

The function HTMSS\_Init() shall configure the MSTP tests (both start up and

The function HTMSS\_Init() shall configure the start up and shutdown tests

Hint: The interfaces and test configurations with MSTP module are implementation specific. There may be some cases to configure the same type of tests for execution in both start up and shutdown slots). HTMSS\_TestGroupType (Refer section 8.2.3)

The function HTMSS\_Init() shall set the HTMSS state to HTMSS\_UNINIT, if the

If DET for the HTMSS is enabled: the function HTMSS\_Init shall check for valid pointer. In case of an error, HTMSS\_ Init shall raise the development error

shutdown), if the last reset reason is not MCU\_HWTEST\_RESET.

to the pre-compile configuration set. ⌋ (SRS\_BSW\_00345, SRS\_BSW\_00159)

[SWS\_HTMSS\_00016]⌈

[SWS\_HTMSS\_00017]⌈

[SWS\_HTMSS\_00018]⌈

[SWS\_HTMSS\_00019]⌈

⌋ (SRS\_HTMSS\_00005)

[SWS\_HTMSS\_00020]⌈

⌋(SRS\_HTMSS\_00005)

[SWS\_HTMSS\_00021]⌈

⌋ (SRS\_HTMSS\_00005)

[SWS\_HTMSS\_00022]⌈

can be used in this context. ⌋ (SRS\_HTMSS\_00002)

[SWS\_HTMSS\_00023]⌈

⌋ (SRS\_HTMSS\_00001)

[SWS\_HTMSS\_00024]⌈

HTMSS\_E\_NULL\_POINTER. ⌋()

individually.

tests.

the HTMSS including flags and buffers.

⌋ (SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

⌋SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

Mcu\_GetResetReason() of the MCU driver.

configuration of MSTP tests fails for any reason.

The HTMSS is not functional until this function has been called.

21 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-21-0"></span>**8.3.2 HTMSS\_StartTest**

*Service Name* HTMSS\_StartTest

)

*Description* Starts the MSTP configured tests

MSTP module for the device.⌋ (SRS\_HTMSS\_00006)

error HTMSS\_E\_NOT\_INIT and return E\_NOT\_OK. ⌋()

Std\_ReturnType HTMSS\_StartTest ( HTMSS\_TestGroupType GrpId

*Parameters (in)* GrpId The test group type (e.g. start up or shut down)

*Return value* Std\_ReturnType Standard return from function execution

The function HTMSS\_StartTest shall trigger the MSTP test operation on the

MSTP status confirm that, test trigger is successful. ⌋ (SRS\_HTMSS\_00006)

Hint: The interface between HTMSS and the MSTP module is implementation specific. Because the semi manufacturer may define the method of interacting with

If DET for the HTMSS is enabled: the function HTMSS\_StartTest shall check for valid initialization. In case of failure HTMSS\_StartTest shall raise the development

The function HTMSS\_StartTest shall set the HTMSS state to HTMSS\_BUSY, if the

The function HTMSS\_StartTest shall handle the start up and shutdown test requests

requested hardware. If this is successful, E\_OK shall be returned.

**[SWS\_HTMSS\_00025]**⌈

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Parameters (out)* None

*Available via* HTMSS.h

⌋(SRS\_HTMSS\_00006)

[SWS\_HTMSS\_00026]⌈

⌋ (SRS\_HTMSS\_00006)

[SWS\_HTMSS\_00027]⌈

[SWS\_HTMSS\_00028]⌈

for the device under test.

[SWS\_HTMSS\_00029]⌈

[SWS\_HTMSS\_00030]⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

22 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

If DET for the HTMSS is enabled: the function HTMSS\_StartTest shall check for the

HTMSS\_TestStatusType HTMSS\_GetTestStatus (

*Parameters (in)* GrpId The test group type (e.g. start up or shutdown)

HTMSS\_TestResultType\* RequestTestResultPtr

HTMSS\_TestGroupType GrpId,

*Parameters (out)* RequestTestResultPtr Pointer to store the request result

valid input parameter. In case of an error, HTMSS\_StartTest shall raise the development error HTMSS\_E\_PARAM\_INVALID and return E\_NOT\_OK. ⌋()

If DET for the HTMSS is enabled: when called while a start request is already in place, is not in the state HTMSS\_IDLE, the function HTMSS\_StartTest shall raise

the development error HTMSS\_E\_BUSY and return E\_NOT\_OK. ⌋()

[SWS\_HTMSS\_00031]⌈

**[SWS\_HTMSS\_00032]**⌈

*Service ID [hex]* 0x4

*Parameters (inout)* None

*Available via* HTMSS.h

[SWS\_HTMSS\_00033]⌈

⌋ (SRS\_HTMSS\_00003)

[SWS\_HTMSS\_00034]⌈

⌋ (SRS\_HTMSS\_00003)

[SWS\_HTMSS\_00035]⌈

status result.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-22-0"></span>**8.3.3 HTMSS\_GetTestStatus**

*Service Name* HTMSS\_GetTestStatus

)

*Return value* HTMSS\_TestStatusType --

⌋(SRS\_HTMSS\_00003, SRS\_HTMSS\_00004)

*Description* Returns current test status on requested test

23 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

The function HTMSS\_GetTestStatus shall collect the test status from the MSTP and store the read data in the out parameter RequestTestResultPtr, if OUT parameter is

If the OUT parameter is NULL\_PTR, the function HTMSS\_GetTestStatus shall NOT update the OUT parameter but shall return HTMSS\_TestStatusType with the test

not a NULL PTR and return HTMSS\_TestStatusType with test status result.

The function HTMSS\_GetTestStatus shall set the HTMSS state to HTMSS\_IDLE, if

the MSTP provided status confirm the test completion. ⌋(SRS\_HTMSS\_00003)

The function HTMSS\_GetTestStatus shall provide the start up and shutdown test

Hint: The integrator/user shall ensure that a valid test status is readily available

implementation specific and depending on the MSTP interfaces and microcontroller

If DET for the HTMSS is enabled the function HTMSS\_GetTestStatus shall check for

development error HTMSS\_E\_NOT\_INIT and return HTMSS\_STATUS\_UNINIT.⌋()

If DET for the HTMSS is enabled: the function HTMSS\_ GetTestStatus shall check for the valid input parameter. In case of an error, HTMSS\_ GetTestStatus shall raise

Note: The methods/mechanisms to read/collect the requested test status are

valid initialization. In case of failure HTMSS\_ GetTestStatus shall raise the

the development error HTMSS\_E\_PARAM\_INVALID and return

void HTMSS\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

[SWS\_HTMSS\_00036]⌈

[SWS\_HTMSS\_00037]⌈

[SWS\_HTMSS\_00038]⌈

**[SWS\_HTMSS\_00039]**⌈

*Service ID [hex]* 0x06

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* HTMSS.h

*Description* --

⌋(SRS\_BSW\_00407)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-23-0"></span>HTMSS\_STATUS\_INVALID.⌋()

**8.3.4 HTMSS\_GetVersionInfo**

*Service Name* HTMSS\_GetVersionInfo

)

before invoking this API function.

manufacturer specific guidelines.

status depend on the input parameter GrpId.

⌋(SRS\_HTMSS\_00003), (SRS\_HTMSS\_000010)

24 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-24-0"></span>**8.4 Call-back notifications**

**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

<span id="page-24-3"></span>In this chapter, all interfaces required from other modules are listed.

*File Description*

This chapter defines all interfaces, which are required to fulfill the core functionality of

Reason Mcu.h The service reads the reset type from the hardware, if supported.

This chapter defines all interfaces, which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

<span id="page-24-1"></span>None

<span id="page-24-2"></span>None

the module.

Mcu\_GetReset-

⌋(SRS\_BSW\_00384)

**[SWS\_HTMSS\_00040]**⌈

*API Function Header* 

<span id="page-24-4"></span>**8.6.2 Optional Interfaces**

*API Function Header File Description*

<span id="page-24-5"></span>**8.6.3 Configurable interfaces**

There are no configurable interfaces.

functionality of the module.

**[SWS\_HTMSS\_00041]**⌈

⌋()

25 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

This chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interface described here is used to generate the RTE between

0 HTMSS\_STATUS\_OK Test status PASS

0 HTMSS\_STATUS\_NOK Test status FAIL

0 HTMSS\_STATUS\_INVALID Test status is Invalid

*Comment* The test group type (e.g. start up or shutdown)

*Comment* Pointer to provide Test results along with Test

0 HTMSS\_STATUS\_UNINIT Test status is not initialized

<span id="page-25-0"></span>**8.7 Service Interfaces**

**[SWS\_HTMSS\_00042]**⌈

*Comment* --

*Variation* --

*Variation* --

*Parameters*

*Possible Errors*

*Possible Errors*

*IsService* true

*Name* GetTestStatus

*Operation* GetTestStatus

*Mapped to API* HTMSS\_GetTestStatus

GrpId

<span id="page-25-1"></span>application software and the HTMSS module.

**8.7.1 Client server interface –GetTestStatus**

*Comment* Returns current test status on requested test

*Direction* IN

*Variation* --

RequestTestResultPtr

*Direction* OUT

*Variation* --

HTMSS\_STATUS\_OK HTMSS\_STATUS\_NOK HTMSS\_STATUS\_INVALID HTMSS\_STATUS\_UNINIT

*Type* HTMSS\_TestGroupType

*Type* HTMSS\_TestResultType

26 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

⌋(SRS\_HTMSS\_00004)

**[SWS\_HTMSS\_91011]**⌈

*Description* --

*Variation* --

<span id="page-26-0"></span>**8.8 Callout Definitions** 

**[SWS\_HTMSS\_00043]**⌈

<span id="page-26-1"></span>can react to the test failure (e.g. reset, halt, safe state)

void HTMSS\_ StartupTestErrorHook (

**8.8.1 HTMSS\_StartupTestErrorHook**

*Name* HTMSS\_ StartupTestErrorHook

void

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

⌋()

code.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*[hex]* 0x7

*(in)* None

*(inout)* None

*(out)* None

*Name* GetTestStatus

*Kind* RequiredPort *Interface* GetTestStatus

Callouts are code fragments that must be added to the HTMSS module during ECU integration. The content of most callouts is hand-written code. The HTMSS module configuration tool generates a default implementation for some callouts which is edited manually by the integrator. Conceptually, these callouts belong to the ECU integration

Note:The error hook is an integration code to control the ECU processing in case of any tests failure.It may be a critical error for the system under development, so the integrator

27 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

The ECU State Manager will call the error hook if the HTMSS provided startup test results have a failure. In this situation, the integrator has to control the CPU processing based on the system requirements, i.e. reset, safe state etc...

*Return value* None

⌋(SRS\_HTMSS\_00007)

**[SWS\_HTMSS\_00044]**⌈

<span id="page-27-0"></span>**8.8.2 HTMSS\_ShutdownTestErrorHook**

void HTMSS\_ ShutdownTestErrorHook (

*Name* HTMSS\_ ShutdownTestErrorHook

void

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description*

*Available via*

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x8

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* HTMSS.h

⌋(SRS\_HTMSS\_00007)

28 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

The ECU State Manager will call the error hook if the HTMSS provided shutdown test results have a failure. In this situation, the integrator has to control the CPU processing based on the system requirements, i.e. reset, safe state etc...

<span id="page-28-0"></span>**9 Sequence diagrams**

<span id="page-28-1"></span>**9.1 Sequence diagram example of HTMSS Initialization**

29 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-29-0"></span>**9.2 Sequence diagram example of startup test execution**

30 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-30-0"></span>**9.3 Sequence diagram example of shutdown test execution**

31 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-31-0"></span>**9.4 Sequence diagram example handling the last shutdown test** 

**results immediately after the ECU reset raised by MSTP module**

32 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-32-0"></span>**9.5 Sequence diagram example of collecting the shutdown test**

**results**

33 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-33-0"></span>**9.6 Sequence diagram example of ECU shutdown when HTMSS is** 

**integrated in the system**

34 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-34-0"></span>**9.7 Sequence diagram example of application SWC collecting the** 

**test results**

35 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

<span id="page-35-0"></span>**10 Configuration specification**

The following chapters summarize all configuration parameters. The detailed

The following chapters summarize all configuration parameters. However, the

content of this chapter is, intended to provide as an example for reference purposes.

**Description** Configuration of the Hardware Test Management start up and shutdown

ConfigSet 1..\* This is the base container that contains the configuration parameters & sub containers of HTMSS module.

General <sup>1</sup> This container holds the general parameters of the HTMSS module.

meanings of the parameters are described in the Chapters below.

<span id="page-35-1"></span>**10.1Containers and configuration parameters**

<span id="page-35-2"></span>The actual implementation is up to the specification user.

(HTMSS) module.

**SWS Item** [ECUC\_HTTMS\_00001]

**Variants** VARIANT-PRE-COMPILE

**Name Multiplicity Scope / Dependency**

**10.1.1 HTTMS**

**Post-Build Variant** 

**Supported Config** 

**Included Containers**

**Container** 

HTTMSS-

HTTMSS-

**Module Name** HTTMS

**Support** false

36 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

+parameter

+parameter

37 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

HTTMSSGeneral: EcucParamConfContainerDef

HTTMSSConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Description** This container holds the general parameters of the HTMSS module.

**SWS Item** [ECUC\_HTTMS\_00002]

**Parameter Name** HTMSSDevErrorDetect

**Type** EcucBooleanParamDef

**Description** Switch for enabling the DET.

**Parent Container** HTTMSSGeneral

+container

+container

HTTMS: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-36-0"></span>**10.1.2 HTTMSSGeneral**

**Container Name** HTTMSSGeneral

**Parent Container** HTTMS

**Configuration Parameters**

**Value Configuration Class**

**SWS Item** [ECUC\_HTTMS\_00619]

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

+module

AUTOSARParameterDefinition: EcucDefinitionCollection

*(from ECUCParameterDefinitions)*

up and shutdown AUTOSAR CP R23-11

> HTMSSDevErrorDetect: EcucBooleanParamDef defaultValue = false

HTMSSVersionInfoApi: EcucBooleanParamDef defaultValue = false

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_HTTMS\_00003]

**Parameter Name** HTMSSVersionInfoApi

**Type** EcucBooleanParamDef

**Description** Activate/Deactivate the version information API.

**Parent Container** HTTMSSGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-37-0"></span>**10.1.3 HTTMSSConfigSet**

**SWS Item** [ECUC\_HTTMS\_00012]

**Name** HTTMSSConfigSet

**Container** HTTMS

**Configuration Parameters**

**No Included Containers**

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

38 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

**Description** This is the base container that contains the configuration parameters & sub

containers of HTMSS module.

39 of 39 Document ID 703: AUTOSAR\_CP\_SWS\_HWTestManager 

For details, refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-38-0"></span>**10.2Published Information**