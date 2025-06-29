Manager on start up and

Initial Release

**Document Title** Specification of Hardware Test

shutdown

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

**Document Identification No** 703 **Document Classification** Auxiliary

**Document Status** Final

**Part of Standard Release** 4.3.0

2016-11-30 4.3.0 AUTOSAR

1 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

This specification and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed

The material contained in this specification is protected by copyright and other types of Intellectual Property Rights. The commercial exploitation of the material contained

This specification may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the specification may be utilized or reproduced, in any form or by any means, without

The AUTOSAR specifications have been developed for automotive applications only.

They have neither been developed, nor tested for non-automotive applications.

AUTOSAR specifications may contain exemplary items (exemplary reference models, "use cases", and/or references to exemplary technical solutions, devices,

Any such exemplary items are contained in the specifications for illustration purposes

only, and they themselves are not part of the AUTOSAR Standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR

conformance of products actually implementing such exemplary items, imply that intellectual property rights covering such exemplary items are licensed under the

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

in this specification requires a license to such Intellectual Property Rights.

to it shall not be liable for any use of the specification.

same rules as applicable to the AUTOSAR Standard.

permission in writing from the publisher.

**Disclaimer**

**Advice for users**

processes or software).

2 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

8.4 [Call-back notifications.................................................................................](#page-23-0) 24 8.5 Scheduled functions [...................................................................................](#page-23-1) 24 8.6 [Expected Interfaces....................................................................................](#page-23-2) 24 8.6.1 Mandatory Interfaces [............................................................................](#page-23-3) 24 8.6.2 [Optional Interfaces................................................................................](#page-23-4) 24 8.6.3 [Configurable interfaces.........................................................................](#page-23-5) 24 8.7 [Service Interfaces.......................................................................................](#page-24-0) 25 8.7.1 Client server interface – [HTMSS\\_GetTestStatus..................................](#page-24-1) 25 8.8 [Callout Definitions.......................................................................................](#page-24-2) 25 8.8.1 HTMSS\_StartupTestErrorHook [............................................................](#page-25-0) 26 8.8.2 HTMSS\_ShutdownTestErrorHook [........................................................](#page-25-1) 26

9 Sequence diagrams [.......................................................................................](#page-26-0) 27

9.1.1 [Sequence diagram example of HTMSS Initialization](#page-26-1) ............................ 27 9.1.2 [Sequence diagram example of startup test execution](#page-27-0) .......................... 28 9.1.3 [Sequence diagram example of shutdown test execution......................](#page-28-0) 29 9.1.4 [Sequence diagram example handling the last shutdown test results](#page-29-0) 

9.1.5 [Sequence diagram example of collecting the shutdown test results.....](#page-30-0) 31

9.1.6 [Sequence diagram example of ECU shutdown when HTMSS is](#page-31-0) 

9.1.7 [Sequence diagram example of application SWC collecting the test](#page-32-0) 

10 [Configuration specification.............................................................................](#page-33-0) 34

10.1 [Containers and configuration parameters...................................................](#page-34-0) 35 10.1.1 [HTMSS.................................................................................................](#page-34-1) 35 10.1.2 HTMSSGeneral [....................................................................................](#page-34-2) 35 10.1.3 HTMSSConfigSet [.................................................................................](#page-35-0) 36 10.2 [Published Information.................................................................................](#page-35-1) 36

[immediately after the ECU reset raised by MSTP module....................](#page-29-0) 30

[integrated in the system........................................................................](#page-31-0) 32

results [...................................................................................................](#page-32-0) 33

4 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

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

5 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

startup and shutdown tests on the device under development The test results/status are available to the HTMSS module access

It shall be possible to run Microcontroller Specific Test Package (MSTP)

The HTMSS module pre-integration requirements are:

**Figure 1 HTMSS interaction overview** Note: MSTP wrapper is an intermediate module for accessing the MSTP module from an AR standardized module HTMSS. The MSTP wrapper can be implemented manually or can be generated/configured using AUTOSAR methodology/process.

up and shutdown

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

6 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

non-destructive tests can be executed within EcuM.

up and shutdown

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

7 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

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

8 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_BasicSoftwareModules.pdf

[2] AUTOSAR Layered Software Architecture

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_ECUStateManagerFixed.pdf

AUTOSAR\_TR\_HWTestManagementIntegrationGuide.pdf

[7] Specification of ECU state manager Fixed

[4] Specification of Memory Mapping

AUTOSAR\_SWS\_RTE.pdf

[8] Requirements on HTMSS

[9] Technical Report on HTMSS

**3.3 Related specification**

AUTOSAR\_SRS\_HTMSS.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

[3], which are also valid for HTMSS module

required specification for AUTOSAR HTMSS module.

<span id="page-8-3"></span>[5] IEC 7498-1 The Basic Model, IEC Norm, 1994

[6] Specification of ECU state manager

[5] Specification of RTE

AUTOSAR\_LayeredSoftwareArchitecture.pdf

[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules

9 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [3] shall be considered as additional and

up and shutdown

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

10 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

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

11 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

If the DET is enabled, the HTMSS module informs the Default error tracer about the

The code file structure shall contain one or more source files HTMSS\_<xxx>.c, which

The HTMSS shall comprise a header file "HTMSS.h" declaring the API of the module.

The HTMSS shall comprise a header file "HTMSS\_Types.h" providing type

pre-compile configuration definitions.⌋ (SRS\_BSW\_00348)

declarations and common type declarations for the module. ⌋ (SRS\_BSW\_00348)

The HTMSS shall comprise a configuration header file "HTMSS\_Cfg.h" providing its

<span id="page-11-0"></span>**5.6 Default Error Tracer (Det)**

<span id="page-11-1"></span>detected development errors.

<span id="page-11-2"></span>**5.7.1 Code file structure**

**5.7.2 Header file structure**

<span id="page-11-3"></span>contains the entire parts of the HTMSS code. ⌋

**5.7 File structure**

[SWS\_HTMSS\_00001]⌈

[SWS\_HTMSS\_00002]⌈

⌋( SRS\_BSW\_00348)

[SWS\_HTMSS\_00003]⌈

[SWS\_HTMSS\_00004]⌈

12 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

13 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

**Figure 3 File includes structure overview**

up and shutdown

SWS\_HTMSS\_00039

SWS\_HTMSS\_00014

SWS\_HTMSS\_00012

SWS\_HTMSS\_00002, SWS\_HTMSS\_00003, SWS\_HTMSS\_00004

SWS\_HTMSS\_00006, SWS\_HTMSS\_00016

SWS\_HTMSS\_00016

SWS\_HTMSS\_00015

SWS\_HTMSS\_00024, SWS\_HTMSS\_00029, SWS\_HTMSS\_00030, SWS\_HTMSS\_00031

SWS\_HTMSS\_00014

SWS\_HTMSS\_00014

SWS\_HTMSS\_00040

SWS\_HTMSS\_00039

SWS\_HTMSS\_00014

SWS\_HTMSS\_00002, SWS\_HTMSS\_00003, SWS\_HTMSS\_00004

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

SRS\_BSW\_00345 BSW Modules shall support pre-compile

information

SRS\_BSW\_00348 All AUTOSAR standard types and

configuration

configuration

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00384 The Basic Software Module

require

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

parameter

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

error codes via the API

fulfilments of these.

The following table references relevant features specified in [\[3\]](#page-8-1) and links to the

**Requirement Description Satisfied by**

version and identification information

shall only import the necessary

in a standard type header file

able to initialize variables and hardware in a separate initialization function

constants shall be placed and organized

Software shall support a tool based

shall apply a specific naming rule for enabling/disabling the detection and reporting of development errors

implemented by AUTOSAR Basic Software Modules shall be void

shall not return specific development

function to read out the version information of a dedicated module

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

SRS\_BSW\_00381 Separate configuration header file for SWS\_HTMSS\_00004

specifications shall specify at least in the description which other modules they

SRS\_BSW\_00337 Classification of development errors SWS\_HTMSS\_00011

14 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

SWS\_HTMSS\_00004

SWS\_HTMSS\_00013

SWS\_HTMSS\_00032

Deviation: To optimize the API

customised for this release

implementation the return type has been

pre-compile time parameters

SRS\_BSW\_00415 User dependent include files SWS\_HTMSS\_00012

Application Software shall return a

SRS\_BSW\_00412 Separate H-File for configuration parameters

convention

SRS\_BSW\_00449 BSW Service APIs used by Autosar

Std\_ReturnType

SRS\_BSW\_00441 Enumeration literals and #define naming

15 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-15-1"></span><span id="page-15-0"></span>**7 Functional specification**

Initialization of HTMSS module

**7.2 Hardware Test Management**

<span id="page-15-3"></span>**7.2.1 Background & Rationale**

AUTOSAR platform.

<span id="page-15-4"></span>execution context.

AUTOSAR environment.

**7.2.2 Requirements**

[SWS\_HTMSS\_00005]⌈

⌋( SRS\_HTMSS\_00003)

[SWS\_HTMSS\_00006]⌈

Note:

test results/status, on the requested hardware.

shall decide to go back to reset state or shutdown sate.

during compile time) for correctness. ⌋(SRS\_BSW\_00345)

The basic functionalities of HTMSS can be divided into the following main groups:

Interface for starting the MSTP tests (startup and shutdown)

<span id="page-15-2"></span>The tests implementation and execution is out of HTMSS scope.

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

16 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

The pre-compile time configuration parameters shall be checked statically (at least

up and shutdown

The HTMSS module header file shall include HTMSS\_MemMap.h and apply the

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

[SWS\_HTMSS\_00007]⌈

[SWS\_HTMSS\_00008]⌈

⌋(SRS\_HTMSS\_00002)

[SWS\_HTMSS\_00009]⌈

⌋(SRS\_HTMSS\_00002)

[SWS\_HTMSS\_00010]⌈

*State Description*

⌋()

<span id="page-16-0"></span>**7.2.3 States of HTMSS module**

HTMSS\_INIT HTMSS module initialized

tests could be executed in parallel.

HTMSSConfigSet (Chapter 10.2.3)

memory mapping abstraction mechanisms. ⌋

module / channel ID) on the given hardware.

17 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-17-0"></span>**7.3 Error classification**

<span id="page-17-1"></span>**7.3.1 Development Errors**

*Type or error Relevance Related error code Value [hex]*

Development HTMSS\_E\_NOT\_INIT 0x01

Development HTMSS\_E\_NULL\_POINTER 0x02

Development HTMSS\_E\_PARAM\_INVALID 0x03

Development HTMSS\_E\_BUSY 0x04

[SWS\_HTMSS\_00011]⌈

A service was called prior to

A null pointer was passed as

<span id="page-17-2"></span>⌋( SRS\_BSW\_00337)

request is running

A parameter was invalid

Function called when test

None

initialization

an argument

(unspecific)

**7.3.2 Production Errors**

18 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-18-1"></span><span id="page-18-0"></span>**8 API specification**

*Header file Imported Type* Std\_Types Std\_ReturnType

In this chapter, all types included from the following files are listed:

Std\_VersionInfoType

<span id="page-18-4"></span>*Description:* Configuration data structure of HTMSS module

*Range:* HTMSS\_STATUS\_OK Test status PASS

<span id="page-18-5"></span>*Description:* HTMSS\_TestStatusType describes status of test.

*Description:* HTMSS\_ TestGroupType describes the test group type

HTMSS\_STATUS\_NOK Test status FAIL HTMSS\_STATUS\_INVALID Test status is Invalid HTMSS\_STATUS\_UNINIT Test status is not initialized

The HTMSS shall use only the following imported types of other modules:

<span id="page-18-3"></span>The following Data Types shall be used for the functions defined in this specification

*Range:* Implementation specific The content of the configuration data structure is

implementation specific.

**8.1 Imported types** 

[SWS\_HTMSS\_00012]⌈

<span id="page-18-2"></span>⌋(SRS\_BSW\_00301)

**8.2 Type definitions**

[SWS\_HTMSS\_00013]⌈

*Type:* Structure

*Type:* enumeration

*Type:* Enumeration

**8.2.1 HTMSS\_TestCfgType**

*Name:* HTMSS\_TestCfgType

**8.2.2 HTMSS\_TestStatusType**

*Name:* HTMSS\_TestStatusType

**8.2.3 HTMSS\_TestGroupType**

*Name:* HTMSS\_TestGroupType

19 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

HTMSS\_STARTUP Test to be executed at startup only HTMSS\_SHUTDOWN Test to be executed at shutdown only

HTMSS\_STARTUP\_SHUTDOWN Test to be executed at start up and shutdown

up and shutdown

unit8 TestResult The test result (e.g. pass, fail, invalid) uint8 TestSignature The identifier of the tested resource

<span id="page-19-2"></span>The following sections specify the provided API functions of the HTMSS module.

const HTMSS\_TestCfgType \* ConfigPtr

*Parameters (in):* ConfigPtr Pointer to configuration set in Variant PB (Variant PC

In case of Variant PB: The function HTMSS\_Init shall initialize the HTMSS module and according to the configuration set referenced by ConfigPtr. ⌋ (SRS\_BSW\_00404)

In case of Variant PC: The function HTMSS\_Init shall initialize the HTMSS according

The service HTMSS\_Init() shall initialize the global variables and data structures of

The function HTMSS\_Init() shall initialize MSTP module and configure the MSTP

to the pre-compile configuration set. ⌋ (SRS\_BSW\_00345, SRS\_BSW\_00159)

requires a NULL\_PTR).

<span id="page-19-0"></span>**8.2.4 HTMSS\_TestResultType**

*Name:* HTMSS\_TestResultType

<span id="page-19-1"></span>**8.3 Function definitions**

)

None

*Description:* Initializes the HTMSS module

⌋ (SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

**8.3.1 HTMSS\_Init**

[SWS\_HTMSS\_00014]⌈ *Service name:* HTMSS\_Init *Syntax:* void HTMSS\_Init (

*Service ID [hex]:* 0x01

*Parameters (out):* None *Return value:* None

[SWS\_HTMSS\_00015]⌈

[SWS\_HTMSS\_00016]⌈

[SWS\_HTMSS\_00017]⌈

[SWS\_HTMSS\_00018]⌈

tests.

the HTMSS including flags and buffers.

⌋ (SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

⌋SRS\_HTMSS\_00001, SRS\_HTMSS\_00002)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Description:* It describes the current test result ⌋( SRS\_HTMSS\_00001),(SRS\_HTMSS\_00002)

*Type:* Struct

20 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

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

[SWS\_HTMSS\_00025]⌈

*Service ID [hex]:* 0x03

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-20-0"></span>HTMSS\_E\_NULL\_POINTER. ⌋()

*Service name:* HTMSS\_StartTest

)

**8.3.2 HTMSS\_StartTest**

individually.

Mcu\_GetResetReason() of the MCU driver.

configuration of MSTP tests fails for any reason.

*Syntax:* Std\_ReturnType HTMSS\_StartTest (

HTMSS\_TestGroupType GrpId

The HTMSS is not functional until this function has been called.

The function HTMSS\_Init() shall determine the last reset reason by calling the

The function HTMSS\_Init() shall configure the MSTP tests (both start up and

The function HTMSS\_Init() shall configure the start up and shutdown tests

Hint: The interfaces and test configurations with MSTP module are implementation specific. There may be some cases to configure the same type of tests for execution in both start up and shutdown slots). HTMSS\_TestGroupType (Refer section 8.2.3)

The function HTMSS\_Init() shall set the HTMSS state to HTMSS\_UNINIT, if the

If DET for the HTMSS is enabled: the function HTMSS\_Init shall check for valid pointer. In case of an error, HTMSS\_ Init shall raise the development error

shutdown), if the last reset reason is not MCU\_HWTEST\_RESET.

21 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

*Parameters (in):* GrpId The test group type (e.g. start up or shut down)

up and shutdown

*Return value:* Std\_ReturnType Standard return from function execution

The function HTMSS\_StartTest shall trigger the MSTP test operation on the

MSTP status confirm that, test trigger is successful. ⌋ (SRS\_HTMSS\_00006)

Hint: The interface between HTMSS and the MSTP module is implementation specific. Because the semi manufacturer may define the method of interacting with

If DET for the HTMSS is enabled: the function HTMSS\_StartTest shall check for valid initialization. In case of failure HTMSS\_StartTest shall raise the development

If DET for the HTMSS is enabled: the function HTMSS\_StartTest shall check for the

valid input parameter. In case of an error, HTMSS\_StartTest shall raise the development error HTMSS\_E\_PARAM\_INVALID and return E\_NOT\_OK. ⌋()

If DET for the HTMSS is enabled: when called while a start request is already in place, is not in the state HTMSS\_IDLE, the function HTMSS\_StartTest shall raise

the development error HTMSS\_E\_BUSY and return E\_NOT\_OK. ⌋()

The function HTMSS\_StartTest shall set the HTMSS state to HTMSS\_BUSY, if the

The function HTMSS\_StartTest shall handle the start up and shutdown test requests

requested hardware. If this is successful, E\_OK shall be returned.

MSTP module for the device.⌋ (SRS\_HTMSS\_00006)

error HTMSS\_E\_NOT\_INIT and return E\_NOT\_OK. ⌋()

*Description:* Starts the MSTP configured tests

⌋ (SRS\_HTMSS\_00006)

[SWS\_HTMSS\_00026]⌈

⌋ (SRS\_HTMSS\_00006)

[SWS\_HTMSS\_00027]⌈

[SWS\_HTMSS\_00028]⌈

for the device under test.

[SWS\_HTMSS\_00029]⌈

[SWS\_HTMSS\_00030]⌈

[SWS\_HTMSS\_00031]⌈

[SWS\_HTMSS\_00032]⌈

*Service ID [hex]:* 0x04

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-21-0"></span>**8.3.3 HTMSS\_GetTestStatus**

*Service name:* HTMSS\_GetTestStatus

)

None

22 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

*Syntax:* HTMSS\_TestStatusType HTMSS\_GetTestStatus(HTMSS\_TestGroupType GrpId,

HTMSS\_TestResultType \* RequestTestResultPtr

*Parameters (in):* GrpId The test group type (e.g. start up or shutdown)

up and shutdown

*Parameters (out):* RequestTestResultPtr Pointer to store the request result

The function HTMSS\_GetTestStatus shall collect the test status from the MSTP and store the read data in the out parameter RequestTestResultPtr, if OUT parameter is

If the OUT parameter is NULL\_PTR, the function HTMSS\_GetTestStatus shall NOT update the OUT parameter but shall return HTMSS\_TestStatusType with the test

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

not a NULL PTR and return HTMSS\_TestStatusType with test status result.

*Description:* Returns current test status on requested test

⌋ (SRS\_HTMSS\_00003), (SRS\_HTMSS\_00004)

*Return value:* HTMSS\_TestStatusType

[SWS\_HTMSS\_00033]⌈

⌋ (SRS\_HTMSS\_00003)

[SWS\_HTMSS\_00034]⌈

⌋ (SRS\_HTMSS\_00003)

SWS\_HTMSS\_00035]⌈

[SWS\_HTMSS\_00036]⌈

[SWS\_HTMSS\_00037]⌈

[SWS\_HTMSS\_00038]⌈

[SWS\_HTMSS\_00039]⌈

<span id="page-22-0"></span>HTMSS\_STATUS\_INVALID.⌋()

**8.3.4 HTMSS\_GetVersionInfo**

)

*Service name:* HTMSS\_ GetVersionInfo *Syntax:* void HTMSS\_GetVersionInfo (

before invoking this API function.

manufacturer specific guidelines.

status depend on the input parameter GrpId.

⌋(SRS\_HTMSS\_00003), (SRS\_HTMSS\_000010)

status result.

23 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

Std\_VersionInfoType \*versioninfo

up and shutdown

*Service ID [hex]:* 0x06

*Parameters (in):* None

*Return value:* None

<span id="page-23-0"></span>⌋ (SRS\_BSW\_00407)

**8.4 Call-back notifications**

**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API function Description*

*API function Description*

<span id="page-23-5"></span>**8.6.3 Configurable interfaces**

There are no configurable interfaces.

**8.6.2 Optional Interfaces**

functionality of the module. [SWS\_HTMSS\_00041]⌈

*Parameters (inout):*

<span id="page-23-1"></span>None

<span id="page-23-2"></span>None

the module.

⌋()

[SWS\_HTMSS\_00040]⌈

<span id="page-23-4"></span>⌋ (SRS\_BSW\_00384)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

*Description:* Returns the version information of this module.

<span id="page-23-3"></span>In this chapter, all interfaces required from other modules are listed.

This chapter defines all interfaces, which are required to fulfill the core functionality of

Mcu\_GetResetReason Service to read the reset type from the hardware, if supported.

This chapter defines all interfaces, which are required to fulfill an optional

Det\_ReportError Service to report development errors.

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

24 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

This chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interface described here is used to generate the RTE between

<span id="page-24-0"></span>**8.7 Service Interfaces**

[SWS\_HTMSS\_00042]⌈

Comment -- IsService: True

Variation

GetTestStatus

Variation

Comments --

Parameters GrpId

<span id="page-24-2"></span>⌋ (SRS\_HTMSS\_00004)

code.

**8.8 Callout Definitions** 

<span id="page-24-1"></span>application software and the HTMSS module.

Name: HTMSS\_GetTestStatus

**8.7.1 Client server interface – HTMSS\_GetTestStatus**

Possible Errors HTMSS\_STATUS\_OK Test status PASS

Variation -- Direction IN

Variation -- Direction OUT

Possible Errors HTMSS\_STATUS\_OK Test status PASS

can react to the test failure (e.g. reset, halt, safe state)

TestResultPtr

HTMSS\_STATUS\_NOK Test status FAIL HTMSS\_STATUS\_INVALID Test status is Invalid

HTMSS\_STATUS\_UNINIT Test status is not initialized

Type HTMSS\_TestGroupType

Type HTMSS\_TestResultType

HTMSS\_STATUS\_UNINIT Test status is not initialized

Callouts are code fragments that must be added to the HTMSS module during ECU integration. The content of most callouts is hand-written code. The HTMSS module configuration tool generates a default implementation for some callouts which is edited manually by the integrator. Conceptually, these callouts belong to the ECU integration

HTMSS\_STATUS\_NOK Test status FAIL HTMSS\_STATUS\_INVALID Test status is Invalid

Comment The test group type (e.g. start up or shut down)

Comment Pointer to provide Test results along with Test

25 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

Note:The error hook is an integration code to control the ECU processing in case of any tests failure.It may be a critical error for the system under development, so the integrator

up and shutdown

<span id="page-25-0"></span>**8.8.1 HTMSS\_StartupTestErrorHook**

)

*Service name:* HTMSS\_ StartupTestErrorHook *Syntax:* void HTMSS\_ StartupTestErrorHook( void

safe state etc...

**8.8.2 HTMSS\_ShutdownTestErrorHook**

)

*Service name:* HTMSS\_ ShutdownTestErrorHook *Syntax:* void HTMSS\_ ShutdownTestErrorHook( void

safe state etc...

[SWS\_HTMSS\_00043]⌈

*Service ID [hex]:* 0x07

*Parameters (in):* none *Parameters (inout):* none *Parameters (out):* none *Return value:* none

<span id="page-25-1"></span>⌋ (SRS\_HTMSS\_00007)

[SWS\_HTMSS\_00044]⌈

*Service ID [hex]:* 0x08

*Parameters (in):* none *Parameters (inout):* none *Parameters (out):* none *Return value:* none

⌋ (SRS\_HTMSS\_00007)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

26 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

*Description:* The ECU State Manager will call the error hook if the HTMSS provided

*Description:* The ECU State Manager will call the error hook if the HTMSS provided

startup test results have a failure. In this situation, the integrator has to control the CPU processing based on the system requirements, i.e. reset,

shutdown test results have a failure. In this situation, the integrator has to control the CPU processing based on the system requirements, i.e. reset,

up and shutdown

<span id="page-26-0"></span>**9 Sequence diagrams**

<span id="page-26-1"></span>**9.1.1 Sequence diagram example of HTMSS Initialization**

27 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-27-0"></span>**9.1.2 Sequence diagram example of startup test execution**

28 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-28-0"></span>**9.1.3 Sequence diagram example of shutdown test execution**

29 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-29-0"></span>**9.1.4 Sequence diagram example handling the last shutdown test results immediately after the ECU reset raised by MSTP module**

30 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-30-0"></span>**9.1.5 Sequence diagram example of collecting the shutdown test results**

31 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-31-0"></span>**9.1.6 Sequence diagram example of ECU shutdown when HTMSS is** 

**integrated in the system**

32 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-32-0"></span>**9.1.7 Sequence diagram example of application SWC collecting the test** 

**results**

33 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

<span id="page-33-0"></span>**10 Configuration specification**

The following chapters summarize all configuration parameters. The detailed

meanings of the parameters are described in the Chapters below.

34 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown

General configuration (parameters) of the HTMSS

parameters & sub containers of HTMSS module

<span id="page-34-0"></span>**10.1Containers and configuration parameters**

<span id="page-34-1"></span>The actual implementation is up to the specification user.

*(HTMSS) module*

*Container Name Multiplicity Scope / Dependency* 

*Container Name HTMSSGeneral{HTMSS\_GENERAL}*

**10.1.1 HTMSS**

*Included Containers* 

*Module Name HTMSS*

HTMSSGeneral <sup>1</sup>

*SWS Item* **[ECUC\_HTMSS\_ 00002]**

*SWS Item ECUC\_HTMSS\_00619:*

*Type* EcucBooleanParamDef

*SWS Item* [**ECUC\_HTMSS\_ 00003**]

*Type* EcucBooleanParamDef

*Description* Switch for enabling the DET

<span id="page-34-2"></span>**10.1.2 HTMSSGeneral**

*Multiplicity* 1

*Multiplicity* 1

*Default value* FALSE

*Scope / Dependency* scope: Module

*Default value* FALSE

*Scope / Dependency* scope: Module

The following chapters summarize all configuration parameters. However, the

content of this chapter is, intended to provide as an example for reference purposes.

*Description Configuration of the Hardware Test Management start up and shutdown*

module HTMSSConfigSet 1..\* This is the base container that contains the configuration

*Name* HTMSSDevErrorDetect {HTMSS\_DEV\_ERROR\_DETECT }

*Description This container holds the general parameters of the HTMSS module*

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* HTMSSVersionInfoApi {HTMSS\_VERSION\_INFO\_API}

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

35 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

*Description* Activate/Deactivate the version information API (HTMSS\_GetVersionInfo)

up and shutdown

This is the base container that contains configuration parameters of HTMSS module. This configset is implementation specific and can be

defined of post build process. An example is shown above

For details, refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-35-0"></span>**10.1.3 HTMSSConfigSet**

*SWS Item* [**ECUC\_HTMSS\_ 00012**]

*Description* 

*Configuration Parameters* 

<span id="page-35-1"></span>**10.2Published Information**

*Container Name* HTMSSConfigSet [Multi Config Container]

36 of 36 Document ID 703: AUTOSAR\_SWS\_HWTestManager - AUTOSAR confidential -

up and shutdown