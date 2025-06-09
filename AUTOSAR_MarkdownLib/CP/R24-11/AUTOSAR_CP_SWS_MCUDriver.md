• Cleaned up unresolved references in

• Cleaned up unresolved references in

• Cleaned up unresolved references in

• Cleaned up unresolved references in

• Enum and Error related modifications

• Changed Document Status from Final to

• Removed DRAFT status of items introduced for Multicore support

• Removed duplicated chapters McuGeneralConfiguration and

McuClockSettingConfig

[SWS\_Mcu\_00054], [SWS\_Mcu\_00035],

• Removed [SWS\_Mcu\_00131],

[SWS\_Mcu\_00030] and [SWS\_Mcu\_00031]

• Removed [SWS\_Mcu\_CONSTR\_00001]

**Document Title** Specification of MCU Driver

**Document Change History**

traceability.

traceability.

traceability.

traceability

published

5

1 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

• Editorial Changes

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 31

• Debugging support was removed

• Introduced support for Multicore

- McuRamSectionWriteSize

• Changed reentrancy of API [Mcu\\_SetMode](#page-30-0) to Reentrant

• Removed chapter "Variants"

and extension Incorporation

• Introduced new configuration parameter

• Cleaned up unresolved references in

• Minor change regarding DET renaming

• Clarifications regarding configuration class of symbolicNameValue parameters

• Removed requirements for NULL pointer checking as redundant with BSW

• Specified pass/fail criteria for extended

• Requirement Traceability Table revised

[Mcu\\_GetResetRawValue](#page-29-0) return the same value if called multiple times

• McuClockSettingId and McuMode range

• Correction of requirement tag

• [Mcu\\_GetResetReason](#page-28-0) and

• RAM sector multiplicity corrected

• Removed chapter(s) on change

([\[SWS\\_Mcu\\_00146\]](#page-30-1))

distribution

traceability

General.

corrected

5

2 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

• Editorial changes

documentation

production errors

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Adaptation of the Document due to the

parameters (chapter 10) changed as Local -> impact only this module or ECU

• Autosar Memory mapping abstraction

SWS General Release

impact several modules

split for each BSW

Production Errors

• Changed signature of Api [Mcu\\_DistributePllClock](#page-26-0)

• Scope Fields in all configuration

• Split Production Errors in "Pure" Production Errors and Extended

• [Mcu\\_SetMode](#page-30-0) assumes that all interrupts are disabled prior the call

• Corrected [\[SWS\\_Mcu\\_00210\]](#page-26-1)

• Removed [SWS\_Mcu\_00225].

• Debugging Concept inserted.

to enable/disable PLL Apis.

Controller support.

• Legal disclaimer revised

• Legal disclaimer revised

• Introduction of a new container to

[\[SWS\\_Mcu\\_00011\]](#page-25-0)

• Added Chapter 12

them atomic.

SRS R4.0)

Administration • Table formatting corrected

5

3 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

• Rephrased [\[SWS\\_Mcu\\_00125\]](#page-34-0) and

• Lots requirements rephrased to make

• Insertion of a new service (Api) to read the Status after the reset. (Affected also

• Insertion new configuration parameters

publish all the different resets that Micro

4

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

• Wakeup concept clarified (resulted in removal of wakeup functionality and sequence diagrams in the MCU SWS). As per the concept agreed within the

Dem\_ReportErrorEvent() removed.

• Technical Office Improvements: wording

• Document meta information extended

• Update to section 5.2.2: Inclusion of new

• Sections 8.3.2, 8.3.3, 8.3.9 : Removal of

• Section 8.2.4, 8.2.5,10.2.5: Description

• Section 8.2.4: Default value (0x0) for [MCU\\_POWER\\_ON\\_RESET](#page-21-0) removed.

• Section 8.3.8 : Description updated to include reference to new pre-processor

switch McuPerformResetApi.

• Section 10.2.2: Introduction of

• Section 10.2.3: Multiplicity of sub-container Mcu Clock Setting Configuration changed to 1.

pre-processor switch McuPerformResetApi

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

5

4 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Startup / Wakeup Taskforce.

• Re-wording of requirements for

• Small layout adaptations made

'const' from API type definition.

• Obsolete function

improvements.

clarification

file structure

detail amended

4

2007-01-24 2.1.15 AUTOSAR

2007-11-28 2.1.14 AUTOSAR

Administration

Administration

• Document structure adapted to common

• Structure of document changed partly

Release 2.0 SWS Template.

• Major changes in chapter 10

• Other changes see chapter 11

4

Administration • Initial Release

5 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-15-0) 16

[7.1 General Behavior](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Background and Rationale](#page-15-2) . . . . . . . . . . . . . . . . . . . . 16 [7.1.2 Requirements](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2.1 Reset](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2.2 Clock](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2.3 MCU Mode service](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17

[7.2 Error Classification](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Development Errors](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Runtime Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Production Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.4 Extended Production Errors](#page-17-3) . . . . . . . . . . . . . . . . . . . . 18 [7.2.4.1 MCU\\_E\\_CLOCK\\_FAILURE](#page-18-0) . . . . . . . . . . . . . . . 19

[7.3 Security Events](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.1 Mcu\\_ConfigType](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.2 Mcu\\_PllStatusType](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.3 Mcu\\_ClockType](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.4 Mcu\\_ResetType](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.5 Mcu\\_RawResetType](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.6 Mcu\\_ModeType](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.7 Mcu\\_RamSectionType](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.8 Mcu\\_RamStateType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24

[8 API specification](#page-19-0) 20

7 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Start-up code](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 File structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2.1 Code file structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[8.3 Function definitions](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.1 Mcu\\_Init](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.2 Mcu\\_InitRamSection](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.3 Mcu\\_InitClock](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.4 Mcu\\_DistributePllClock](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.5 Mcu\\_GetPllStatus](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.6 Mcu\\_GetResetReason](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.7 Mcu\\_GetResetRawValue](#page-29-1) . . . . . . . . . . . . . . . . . . . . . 30 [8.3.8 Mcu\\_PerformReset](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.9 Mcu\\_SetMode](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.10 Mcu\\_GetVersionInfo](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.11 Mcu\\_GetRamState](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4 Callback notifications](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.5 Scheduled functions](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6 Expected interfaces](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.1 Mandatory interfaces](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.2 Optional interfaces](#page-33-4) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.7 Service Interfaces](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.8 API parameter checking](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[9 Sequence diagrams](#page-35-0) 36

[10 Configuration specification](#page-37-0) 38

8 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

[10.1 How to read this chapter](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2 Containers and configuration parameters](#page-37-2) . . . . . . . . . . . . . . . . . . 38 [10.2.1 Mcu](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2.2 McuGeneralConfiguration](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [10.2.3 McuClockSettingConfig](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.4 McuModuleConfiguration](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [10.2.5 McuDemEventParameterRefs](#page-45-0) . . . . . . . . . . . . . . . . . . 46 [10.2.6 McuModeSettingConf](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2.7 McuRamSectorSettingConf](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47 [10.2.8 McuClockReferencePoint](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [10.2.9 McuPublishedInformation](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [10.2.10 McuResetReasonConf](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51 [10.3 Published Information](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

[9.1 Example Sequence for Mcu initialization services](#page-35-1) . . . . . . . . . . . . . 36 [9.2 Mcu\\_GetResetReason](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3 Mcu\\_GetResetRawValue](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.4 Mcu\\_PerformReset](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

<span id="page-8-0"></span>**1 Introduction and functional overview**

able to start.

This specification describes the functionality, API and the configuration for the AU-TOSAR Basic Software module MCU [**M**icro**c**ontroller **U**nit]. The MCU driver provides services for basic microcontroller initialization, power down functionality, reset and microcontroller specific functions required by other MCAL software modules. The initialization services allow a flexible and application related MCU initialization in addition to the start-up code (see figure below). The start-up code is very MCU specific. The provided start-up code description in this document is for guidance and implies functionality which has to be taken into account before standardized MCU initialization is

**Figure 1.1: Scope of the MCU Driver Specification**

The MCU driver accesses the microcontroller hardware directly and is located in the

• Initialization of MCU clock, PLL, clock prescalers and MCU clock distribution

9 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Microcontroller Abstraction Layer (MCAL).

• Initialization of RAM sections

• Activation of a µC reset

• Activation of µC reduced power modes

• Provides a service to get the reset reason from hardware

**MCU driver Features:**

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

DEM Diagnostic Event Manager DET Default Error Tracer

SFR Special Function Register (MCU register)

**Abbreviation / Acronym: Description:** µC Microcontroller MCU Micro Controller Unit

The glossary below includes acronyms and abbreviations relevant to the MCU Driver

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

10 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-5"></span>[3] Requirements on MCU Driver

<span id="page-10-2"></span>**3.2 Related specification**

quired specification for MCU Driver.

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-6"></span>[4] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_RS\_MCUDriver

General], which is also valid for MCU Driver.

<span id="page-10-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

tory within AUTOSAR standardization.

This is to be handled by the upper layer.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

In general the activation and configuration of MCU reduced power mode is not manda-

Enabling/disabling of the ECU or µC power supply is not the task of the MCU driver.

12 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions

<span id="page-12-0"></span>**5 Dependencies to other modules**

functionality might not be supported in all MCU's.

example by increasing the watchdog service time.

enabled in the start-up code.

uration parameters.

as, for example, memory protection.

execution from external/internal memory.

provided as configuration parameter or linker/locator setting.

Before the MCU driver can be initialized, a basic initialization of the MCU has to be

The start-up code of the MCU shall be executed after power up and any kind of microcontroller reset. It shall perform very basic and microcontroller specific start-up initialization and shall be kept short because the MCU clock and PLL are not yet initialized. The start-up code shall cover MCU specific initialization which is not part of other MCU services or other MCAL drivers. The following description summarizes the basic functionality to be included in the start-up code. It is listed for guidance because some

The start-up code shall initialize the base addresses for interrupt and trap vector tables. These base addresses are provided as configuration parameters or linker/locator

The start-up code shall initialize the interrupt stack pointer if an interrupt stack is supported by the MCU. The interrupt stack pointer base address and the stack size are

The start-up code shall initialize the user stack pointer. The user stack pointer base address and the stack size are provided as configuration parameter or linker/locator

If the MCU supports context save operation, the start-up code shall initialize the memory which is used for context save operation. The maximum amount of consecutive context save operations is provided as configuration parameter or linker/locator set-

The start-up code shall ensure that the MCU internal watchdog shall not be serviced until the watchdog is initialized from the MCAL watchdog driver. This can be done for

If the MCU supports cache memory for data and/or code, it shall be initialized and

The start-up code shall initialize MCU specific features with respect to internal memory

If external memory is used, the memory shall be initialized in the start-up code. The start-up code shall be prepared to support different memory configurations depending on code location. Different configuration options shall be taken into account for code

The settings of the different memories shall be provided to the start-up code as config-

13 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

executed. This MCU specific initialization is typically executed in a start-up code.

<span id="page-12-1"></span>**5.1 Start-up code**

setting.

setting.

ting.

In the start-up code a default initialization of the MCU clock system shall be performed

The start-up code shall enable protection mechanisms for special function registers

The start-up code shall initialize all necessary write once registers or registers common to several drivers where one write, rather than repeated writes, to the register is

The start-up code shall initialize a minimum amount of RAM in order to allow proper

**Note:** The start-up code is ECU and MCU dependant. Details of the specification shall

14 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

execution of the MCU driver services and the caller of these services.

**Note:** The code file structure shall not be defined within this specification.

be described in the design specification of the MCU.

including global clock prescalers.

(SFR's) if supported by the MCU.

required or highly desirable.

<span id="page-13-0"></span>**5.2 File structure**

<span id="page-13-1"></span>**5.2.1 Code file structure**

<span id="page-14-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[2\]](#page-10-4), [\[3\]](#page-10-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

**Table 6.1: Requirements Tracing**

15 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

[\[SWS\\_Mcu\\_00026\]](#page-24-0)

[\[SWS\\_Mcu\\_00207\]](#page-32-1)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

component that is not required in the ECU shall be configurable at

<span id="page-14-4"></span><span id="page-14-2"></span><span id="page-14-1"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Mcu\\_00012\]](#page-17-4) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Mcu\\_00012\]](#page-17-4) **[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Mcu\\_00026\]](#page-24-0)

<span id="page-14-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-5"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

pre-compile-time

<span id="page-15-0"></span>**7 Functional specification**

(i.e. section base address and size) shall be configured.

of the last reset if the hardware supports such a feature.c

modules via the [McuClockReferencePoint](#page-49-1) container.

The MCU driver provides MCU services for Clock and RAM initialization. In the MCU configuration set, the MCU specific settings for the Clock (i.e. PLL setting) and RAM

**[SWS\_Mcu\_00055]** dThe MCU module shall provide a service to provide software

**[SWS\_Mcu\_00052]** dThe MCU module shall provide services to get the reset reason

**Note:** In an ECU, there are several sources which can cause a reset. Depending on the reset reason, several application scenarios might be necessary after re-initialization

**[SWS\_Mcu\_00248]** dMcu shall provide a service to enable and set the MCU clock (i.e. Cpu clock, Peripheral Clock, Prescalers, Multipliers have to be configured in the

**Note:** All the available peripheral clocks have to be made available to the other BSW

16 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Note:** Only an authorized user shall be able to call this reset service function.

<span id="page-15-1"></span>**7.1 General Behavior**

<span id="page-15-3"></span>**7.1.2 Requirements**

triggering of a hardware reset.c

<span id="page-15-4"></span>**7.1.2.1 Reset**

of the MCU.

<span id="page-15-5"></span>**7.1.2.2 Clock**

MCU).c

<span id="page-15-2"></span>**7.1.1 Background and Rationale**

<span id="page-16-0"></span>**7.1.2.3 MCU Mode service**

modes available in the µC hardware.

duced power modes.c

peripherals.

reset.

BSW modules.

called function.c

the MCAL modules.

<span id="page-16-1"></span>**7.2 Error Classification**

the respective subsections below.

Event Manager (DEM) specification (see [\[4\]](#page-10-6)).c

**[SWS\_Mcu\_00164]** dThe MCU module shall provide a service to activate MCU re-

The service, which activates the reduced power mode, shall allow access to power

**[SWS\_Mcu\_00165]** dThe number of modes and the configuration is MCU dependent

**Note:** The activation of MCU reduced power modes might influence the PLL, the internal oscillator, the CPU clock, µC peripheral clock and the power supply for core and

In typical operation, MCU reduced power mode will be entered and exited frequently during ECU runtime. In this case, wake-up is performed when it is activated in one of

The upper layer is responsible for activating MCU normal operation (condition before

For some MCU mode configuration, the MCU is able to wake up only via hardware

Section "Error Handling" of the document [\[2\]](#page-10-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-16-2"></span>**[SWS\_Mcu\_00051]** dThe MCU driver follows the standardized AUTOSAR concept to report production errors. The provided callback routines are specified in the Diagnostic

**[SWS\_Mcu\_00226]** dProduction Errors shall not be used as the return value of the

17 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

and shall be configured in the configuration set of the MCU module.c

execution of MCU power mode) or to switch off µC power supply.

<span id="page-17-0"></span>**7.2.1 Development Errors**

d

c

<span id="page-17-1"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-17-2"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-17-3"></span>**7.2.4 Extended Production Errors**

reported (see also [\[SWS\\_Mcu\\_00051\]](#page-16-2)).c

MCU driver.

**Type or error Related error code Value**

Clock source failure [MCU\\_E\\_CLOCK\\_FAILURE](#page-18-2) Assigned by DEM

**[SWS\_Mcu\_00053]** dIf clock failure notification is enabled in the configuration set and a clock source failure error occurs, the error code [MCU\\_E\\_CLOCK\\_FAILURE](#page-18-2) shall be

If the clock failure is detected with other HW mechanisms e.g. the generation of a trap, this notification shall be disabled and the failure reporting shall be done outside the

18 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-17-4"></span>**[SWS\_Mcu\_00012] Definiton of development errors in module Mcu**

<span id="page-17-9"></span><span id="page-17-8"></span><span id="page-17-7"></span><span id="page-17-6"></span><span id="page-17-5"></span>*Type of error Related error code Error value* API service called with wrong parameter MCU\_E\_PARAM\_CONFIG 0x0A API service called with wrong parameter MCU\_E\_PARAM\_CLOCK 0x0B API service called with wrong parameter MCU\_E\_PARAM\_MODE 0x0C API service called with wrong parameter MCU\_E\_PARAM\_RAMSECTION 0x0D API service called with wrong parameter MCU\_E\_PLL\_NOT\_LOCKED 0x0E API service called with wrong parameter MCU\_E\_UNINIT 0x0F API service called with wrong parameter MCU\_E\_PARAM\_POINTER 0x10 API service called with wrong parameter MCU\_E\_INIT\_FAILED 0x11

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00337](#page-14-2)

<span id="page-18-0"></span>**7.2.4.1 MCU\_E\_CLOCK\_FAILURE**

*Secondary Parameters:*

occursc

ure occursc

<span id="page-18-1"></span>**7.3 Security Events**

The module does not report security events.

*Error Name:* MCU\_E\_CLOCK\_FAILURE

*Detection Criteria:* Fail See [\[SWS\\_Mcu\\_00257\]](#page-18-3).

*Long Description:* If clock failure notification is enabled in the configuration set and

Pass See [\[SWS\\_Mcu\\_00258\]](#page-18-4).

<span id="page-18-3"></span>**[SWS\_Mcu\_00257]** dFail criteria for [MCU\\_E\\_CLOCK\\_FAILURE](#page-18-2): a clock source failure

<span id="page-18-4"></span>**[SWS\_Mcu\_00258]** dPass criteria for [MCU\\_E\\_CLOCK\\_FAILURE](#page-18-2): no clock source fail-

19 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-18-2"></span>a clock source failure error occurs, the error code [MCU\\_E\\_CLOCK\\_FAILURE](#page-18-2) shall be reported.

The condition under which the FAIL or PASS detection is active:

Clock failure notification is enabled in the configuration set.

*Short Description:* Clock source failure.

*Time Required:* Not applicable. *Monitor Frequency:* continuous

<span id="page-19-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

**[SWS\_Mcu\_00249] Definition of datatype Mcu\_ConfigType** d

**[SWS\_Mcu\_00250] Definition of datatype Mcu\_PllStatusType** d

*Range* MCU\_PLL\_LOCKED 0x00 PLL is locked

*Comment* A structure to hold the MCU driver configuration.

<span id="page-19-6"></span><span id="page-19-5"></span>5

20 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Description* A pointer to such a structure is provided to the MCU initialization routines for configuration.

<span id="page-19-7"></span>Hardware dependent structure *Type* –

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

**[SWS\_Mcu\_00152] Definition of imported datatypes of module Mcu** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-19-1"></span>**8.1 Imported types**

<span id="page-19-2"></span>**8.2 Type definitions**

<span id="page-19-3"></span>**8.2.1 Mcu\_ConfigType**

*Available via* Mcu.h

<span id="page-19-4"></span>**8.2.2 Mcu\_PllStatusType**

*Name* Mcu\_PllStatusType *Kind* Enumeration

*Name* Mcu\_ConfigType *Kind* Structure

c

*Elements*

c

4 MCU\_PLL\_UNLOCKED 0x01 PLL is unlocked

**[SWS\_Mcu\_00230]** dThe type [Mcu\\_PllStatusType](#page-19-5) is the type of the return value of

**[SWS\_Mcu\_00231]** dThe type of [Mcu\\_PllStatusType](#page-19-5) is an enumeration with the following values: [MCU\\_PLL\\_LOCKED](#page-19-6), [MCU\\_PLL\\_UNLOCKED](#page-20-1), [MCU\\_PLL\\_STATUS\\_UN-](#page-20-2)

*Description* Specifies the identification (ID) for a clock setting, which is configured in the configuration structure

**[SWS\_Mcu\_00232]** dThe type [Mcu\\_ClockType](#page-20-3) defines the identification (ID) for clock

**[SWS\_Mcu\_00233]** dThe type shall be uint8, uint16 or uint32, depending on µC

21 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Description* This is a status value returned by the function Mcu\_GetPllStatus of the MCU module.

<span id="page-20-1"></span>0x02 PLL Status is unknown

<span id="page-20-3"></span>– The range is dependent on the

number of different clock settings provided in the configuration structure. The type shall be chosen depending on MCU platform for best performance.

<span id="page-20-2"></span>MCU\_PLL\_STATUS\_ UNDEFINED

**[SWS\_Mcu\_00251] Definition of datatype Mcu\_ClockType** d

*Available via* Mcu.h

<span id="page-20-0"></span>**8.2.3 Mcu\_ClockType**

*Kind* Type *Derived from* uint

*Available via* Mcu.h

c

platform.c

*Name* Mcu\_ClockType

*Range* 0..<number of clock

settings>- 1

setting configured via the configuration structure.c

the function [Mcu\\_GetPllStatus](#page-27-1).c

c

[DEFINED](#page-20-2).c

<span id="page-21-1"></span>**8.2.4 Mcu\_ResetType**

*Available via* Mcu.h

specified MCU can have.c

<span id="page-21-2"></span>**8.2.5 Mcu\_RawResetType**

*Name* Mcu\_RawResetType

*Range* MCU dependent register value

register format, read from a reset status register.c

*Kind* Type *Derived from* uint

*Available via* Mcu.h

performance.c

c

*Range*

c

*Name* Mcu\_ResetType *Kind* Enumeration

**[SWS\_Mcu\_00252] Definition of datatype Mcu\_ResetType** d

all reset types are supported by hardware.

**[SWS\_Mcu\_00253] Definition of datatype Mcu\_RawResetType** d

<span id="page-21-3"></span><span id="page-21-0"></span>MCU\_POWER\_ON\_RESET 0x00 Power On Reset (default) MCU\_WATCHDOG\_RESET 0x01 Internal Watchdog Timer Reset

<span id="page-21-4"></span>MCU\_SW\_RESET 0x02 Software Reset

MCU\_RESET\_UNDEFINED 0x03 Reset is undefined *Description* This is the type of the reset enumerator containing the subset of reset types. It is not required that

**[SWS\_Mcu\_00234]** dThe type [Mcu\\_ResetType](#page-21-3), represents the different reset that a

**[SWS\_Mcu\_00134]** dThe MCU module shall provide at least the values [MCU\\_POWER\\_-](#page-21-0) [ON\\_RESET](#page-21-0) and [MCU\\_RESET\\_UNDEFINED](#page-21-4) for the enumeration [Mcu\\_ResetType](#page-21-3).c

**Note:** Additional reset types of [Mcu\\_ResetType](#page-21-3) may be added depending on MCU.

*Description* This type specifies the reset reason in raw register format read from a reset status register.

**[SWS\_Mcu\_00235]** dThe type [Mcu\\_RawResetType](#page-21-5) specifies the reset reason in raw

**[SWS\_Mcu\_00236]** dThe type shall be uint8, uint16 or uint32 based on best

22 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-21-5"></span>– The type shall be chosen

depending on MCU platform for

best performance.

> number of MCU modes provided in the configuration structure. The type shall be chosen depending on MCU platform for best

<span id="page-22-2"></span>– The range is dependent on the

<span id="page-22-3"></span>– The range is dependent on the

performance.

number of RAM sections provided in the configuration structure. The type shall be chosen depending on MCU platform for best

performance.

<span id="page-22-0"></span>**8.2.6 Mcu\_ModeType**

*Kind* Type *Derived from* uint

*Available via* Mcu.h

<span id="page-22-1"></span>**8.2.7 Mcu\_RamSectionType**

*Name* Mcu\_RamSectionType

*Range* 0..< number of RAM

sections>-1

structure.

a RAM section, configured via the configuration structure.c

*Kind* Type *Derived from* uint

*Available via* Mcu.h

c

c

*Name* Mcu\_ModeType

*Range* 0..<number of MCU

modes>-1

structure.

mode, configured via configuration structure.c

**[SWS\_Mcu\_00254] Definition of datatype Mcu\_ModeType** d

*Description* This type specifies the identification (ID) for a MCU mode, which is configured in the configuration

**[SWS\_Mcu\_00237]** dThe [Mcu\\_ModeType](#page-22-2) specifies the identification (ID) for a MCU

*Description* This type specifies the identification (ID) for a RAM section, which is configured in the configuration

**[SWS\_Mcu\_00239]** dThe [Mcu\\_RamSectionType](#page-22-3) specifies the identification (ID) for

23 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**[SWS\_Mcu\_00238]** dThe type shall be uint8, uint16 or uint32.c

**[SWS\_Mcu\_00255] Definition of datatype Mcu\_RamSectionType** d

**[SWS\_Mcu\_00240]** dThe type shall be uint8, uint16 or uint32, based on best

*Range* MCU\_RAMSTATE\_INVALID 0x00 Ram content is not valid or unknown (default). MCU\_RAMSTATE\_VALID 0x01 Ram content is valid: *Description* This is the Ram State data type returned by the function Mcu\_GetRamState of the Mcu module. It is not required that all RAM state types are supported by the hardware.

**[SWS\_Mcu\_00256] Definition of datatype Mcu\_RamStateType** d

This is a list of functions provided for upper layer modules.

**[SWS\_Mcu\_00153] Definition of API function Mcu\_Init** d

<span id="page-23-3"></span>[const Mcu\\_ConfigType\\*](#page-19-7) ConfigPtr

24 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Parameters (in)* ConfigPtr Pointer to MCU driver configuration set.

performance.c

<span id="page-23-0"></span>**8.2.8 Mcu\_RamStateType**

*Available via* Mcu.h

<span id="page-23-2"></span>**8.3.1 Mcu\_Init**

c

<span id="page-23-4"></span>*Name* Mcu\_RamStateType *Kind* Enumeration

<span id="page-23-1"></span>**8.3 Function definitions**

*Service Name* Mcu\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mcu.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Mcu\_Init (

)

*Description* This service initializes the MCU driver.

<span id="page-24-0"></span>**[SWS\_Mcu\_00026]**

register.c

by the start-up code.c

BSW module.

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-14-3) [SRS\\_BSW\\_00406](#page-14-4)

of controller registers within the function [Mcu\\_Init](#page-23-3):

dThe function [Mcu\\_Init](#page-23-3) shall initialize the MCU module, i.e. make the configuration settings for power down, clock and RAM sections visible within the MCU module.c

**Note:** After the execution of the function [Mcu\\_Init](#page-23-3), the configuration data are accessible and can be used by the MCU module functions as, e.g., [Mcu\\_InitRamSection](#page-25-3).

The MCU module's implementer shall apply the following rules regarding initialization

1. **[SWS\_Mcu\_00116]** dIf the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for initializing the

2. **[SWS\_Mcu\_00244]** dIf the register can affect several hardware modules and if it

3. **[SWS\_Mcu\_00245]** dIf the register can affect several hardware modules and if it

4. **[SWS\_Mcu\_00246]** dOne-time writable registers that require initialisation directly

5. **[SWS\_Mcu\_00247]** dAll other registers not mentioned before shall be initialised

**Note:** The term 'Hardware Module' refers to internal modules of the MCU and not to a

25 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

is an I/O register, it shall be initialised by the PORT driver.c

is not an I/O register, it shall be initialised by this MCU driver.c

after reset shall be initialised by the startup code.c

<span id="page-25-1"></span>**8.3.2 Mcu\_InitRamSection**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mcu.h

parameters for each [RamSection](#page-25-4).c

c

[Mcu\\_Init](#page-23-3).c

<span id="page-25-2"></span>**8.3.3 Mcu\_InitClock**

*Service Name* Mcu\_InitClock

*Service ID [hex]* 0x02

*Syntax* Std\_ReturnType Mcu\_InitClock (

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Mcu\_InitRamSection

<span id="page-25-4"></span>)

*Syntax* Std\_ReturnType Mcu\_InitRamSection (

*Description* This service initializes the RAM section wise.

**[SWS\_Mcu\_00154] Definition of API function Mcu\_InitRamSection** d

<span id="page-25-3"></span>[Mcu\\_RamSectionType](#page-22-3) RamSection

*Return value* Std\_ReturnType E\_OK: command has been accepted

**[SWS\_Mcu\_00155] Definition of API function Mcu\_InitClock** d

<span id="page-25-5"></span>[Mcu\\_ClockType](#page-20-3) ClockSetting

*Parameters (in)* RamSection Selects RAM memory section provided in configuration set

parameter error

<span id="page-25-0"></span>**[SWS\_Mcu\_00011]** dThe function [Mcu\\_InitRamSection](#page-25-3) shall fill the memory from address [McuRamSectionBaseAddress](#page-47-0) up to address [McuRamSectionBaseAd](#page-47-0)[dress](#page-47-0) + [McuRamSectionSize](#page-48-1)-1 with the byte-value contained in [McuRamDefault-](#page-47-1)[Value](#page-47-1) and by writing at once a number of bytes defined by [McuRamSectionWrite-](#page-48-2)[Size](#page-48-2), where [McuRamSectionBaseAddress](#page-47-0), [McuRamSectionSize](#page-48-1), [McuRamDe](#page-47-1)[faultValue](#page-47-1) and [McuRamSectionWriteSize](#page-48-2) are the values of the configuration

**[SWS\_Mcu\_00136]** dThe MCU module's environment shall call the function [Mcu\\_-](#page-25-3) [InitRamSection](#page-25-3) only after the MCU module has been initialized using the function

5

26 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

E\_NOT\_OK: command has not been accepted e.g. due to

4

**[SWS\_Mcu\_00137]** dThe function [Mcu\\_InitClock](#page-25-5) shall initialize the PLL and other MCU specific clock options. The clock configuration parameters are provided via the

**[SWS\_Mcu\_00138]** dThe function [Mcu\\_InitClock](#page-25-5) shall start the PLL lock procedure (if PLL shall be initialized) and shall return without waiting until the PLL is locked.c

**[SWS\_Mcu\_00139]** dThe MCU module's environment shall only call the function [Mcu\\_InitClock](#page-25-5) after the MCU module has been initialized using the function [Mcu\\_-](#page-23-3)

<span id="page-26-1"></span>**[SWS\_Mcu\_00210]** dThe function [Mcu\\_InitClock](#page-25-5) shall be disabled if the parameter [McuInitClock](#page-39-0) is set to FALSE. Instead this function is available if the former

5

27 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**[SWS\_Mcu\_00156] Definition of API function Mcu\_DistributePllClock** d

parameter is set to TRUE (see also [\[ECUC\\_Mcu\\_00118\]](#page-38-1)).c

*Syntax* Std\_ReturnType Mcu\_DistributePllClock (

<span id="page-26-0"></span>void )

E\_NOT\_OK: Command has not been accepted

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mcu.h

configuration structure.c

<span id="page-26-2"></span>**8.3.4 Mcu\_DistributePllClock**

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Mcu\_DistributePllClock

c

[Init](#page-23-3).c

*Parameters (in)* ClockSetting Clock setting

*Return value* Std\_ReturnType E\_OK: Command has been accepted

*Description* This service initializes the PLL and other MCU specific clock options.

4

**[SWS\_Mcu\_00140]** dThe function [Mcu\\_DistributePllClock](#page-26-0) shall activate the PLL

**[SWS\_Mcu\_00141]** dThe function [Mcu\\_DistributePllClock](#page-26-0) shall remove the current clock source (for example internal oscillator clock) from MCU clock distribution.c

The MCU module's environment shall only call the function [Mcu\\_DistributePll-](#page-26-0)[Clock](#page-26-0) after the status of the PLL has been detected as locked by the function [Mcu\\_-](#page-27-1)

**[SWS\_Mcu\_00056]** dThe function [Mcu\\_DistributePllClock](#page-26-0) shall return without affecting the MCU hardware if the PLL clock has been automatically activated by the

**[SWS\_Mcu\_00142]** dIf the function [Mcu\\_DistributePllClock](#page-26-0) is called before PLL has locked, this function shall return E\_NOT\_OK immediately, without any further ac-

**[SWS\_Mcu\_00205]** dThe function [Mcu\\_DistributePllClock](#page-26-0) shall be available if the pre-compile parameter [McuNoPll](#page-40-0) is set to FALSE. Otherwise, this Api has to be

<span id="page-27-1"></span>5

28 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**[SWS\_Mcu\_00157] Definition of API function Mcu\_GetPllStatus** d

*Syntax* [Mcu\\_PllStatusType](#page-19-5) Mcu\_GetPllStatus ( void )

E\_NOT\_OK: Command has not been accepted

*Return value* Std\_ReturnType E\_OK: Command has been accepted

*Description* This service activates the PLL clock to the MCU clock distribution.

*Available via* Mcu.h

[GetPllStatus](#page-27-1).

MCU hardware.c

tion.c

clock to the MCU clock distribution.c

disabled (see also [\[ECUC\\_Mcu\\_00180\]](#page-40-1)).c

<span id="page-27-0"></span>**8.3.5 Mcu\_GetPllStatus**

*Service ID [hex]* 0x04

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Mcu\_GetPllStatus

c

4

**[SWS\_Mcu\_00008]** dThe function [Mcu\\_GetPllStatus](#page-27-1) shall return the lock status of

**[SWS\_Mcu\_00132]** dThe function [Mcu\\_GetPllStatus](#page-27-1) shall return [MCU\\_PLL\\_STA-](#page-20-2)[TUS\\_UNDEFINED](#page-20-2) if this function is called prior to calling of the function [Mcu\\_Init](#page-23-3).c

**[SWS\_Mcu\_00206]** dThe function [Mcu\\_GetPllStatus](#page-27-1) shall also return [MCU\\_PLL\\_-](#page-20-2) [STATUS\\_UNDEFINED](#page-20-2) if the pre-compile parameter [McuNoPll](#page-40-0) is set to TRUE (see also

**[SWS\_Mcu\_00158] Definition of API function Mcu\_GetResetReason** d

*Description* The service reads the reset type from the hardware, if supported.

**[SWS\_Mcu\_00005] :** dThe function [Mcu\\_GetResetReason](#page-28-0) shall read the reset reason from the hardware and return this reason if supported by the hardware. If the hardware does not support the hardware detection of the reset reason, the return value from the function [Mcu\\_GetResetReason](#page-28-0) shall always be [MCU\\_POWER\\_ON\\_RESET](#page-21-0).c

29 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Mcu.h

[\[ECUC\\_Mcu\\_00180\]](#page-40-1)).c

<span id="page-28-1"></span>**8.3.6 Mcu\_GetResetReason**

*Service ID [hex]* 0x05

*Available via* Mcu.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-28-0"></span>*Service Name* Mcu\_GetResetReason

*Return value* [Mcu\\_ResetType](#page-21-3) –

*Syntax* [Mcu\\_ResetType](#page-21-3) Mcu\_GetResetReason ( void )

c

the PLL.c

*Return value* [Mcu\\_PllStatusType](#page-19-5) PLL Status *Description* This service provides the lock status of the PLL.

**[SWS\_Mcu\_00133]** dThe function [Mcu\\_GetResetReason](#page-28-0) shall return [MCU\\_RESET\\_-](#page-21-4) [UNDEFINED](#page-21-4) if this function is called prior to calling of the function [Mcu\\_Init](#page-23-3), and if

The User should ensure that the reset reason is cleared once it has been read out to

**Note:** In case of multiple calls to this function the return value should always be the

**[SWS\_Mcu\_00159] Definition of API function Mcu\_GetResetRawValue** d

*Description* The service reads the reset type from the hardware register, if supported.

**[SWS\_Mcu\_00135]** dThe function [Mcu\\_GetResetRawValue](#page-29-0) shall return an implementation specific value which does not correspond to a valid value of the reset status register and is not equal to 0 if this function is called prior to calling of the function

**[SWS\_Mcu\_00006]** dThe function [Mcu\\_GetResetRawValue](#page-29-0) shall read the reset raw value from the hardware register if the hardware supports this. If the hardware does

The User should ensure that the reset reason is cleared once it has been read out to

**Note:** In case of multiple calls to this function the return value should always be the

30 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

supported by the hardware.c

avoid multiple reset reasons.

<span id="page-29-1"></span>**8.3.7 Mcu\_GetResetRawValue**

*Service ID [hex]* 0x06

*Available via* Mcu.h

avoid multiple reset reasons.

c

same.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service Name* Mcu\_GetResetRawValue

*Syntax* [Mcu\\_RawResetType](#page-21-5) Mcu\_GetResetRawValue (

<span id="page-29-0"></span>void )

*Return value* [Mcu\\_RawResetType](#page-21-5) Reset raw value

[Mcu\\_Init](#page-23-3), and if supported by the hardware.c

not have a reset status register, the return value shall be 0x0.c

same.

<span id="page-30-2"></span>**8.3.8 Mcu\_PerformReset**

*Service ID [hex]* 0x07

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mcu.h

c

[Init](#page-23-3).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-30-4"></span>*Service Name* Mcu\_PerformReset

*Syntax* void Mcu\_PerformReset ( void )

*Description* The service performs a microcontroller reset.

which is configured in the configuration set.c

[Mcu\\_PerformReset](#page-30-4) is not applicable.).c

<span id="page-30-3"></span>**8.3.9 Mcu\_SetMode**

*Service Name* Mcu\_SetMode

*Syntax* void Mcu\_SetMode (

)

troller reset by using the hardware feature of the microcontroller.c

**[SWS\_Mcu\_00161] Definition of API function Mcu\_SetMode** d

<span id="page-30-0"></span>[Mcu\\_ModeType](#page-22-2) McuMode

**[SWS\_Mcu\_00160] Definition of API function Mcu\_PerformReset** d

**[SWS\_Mcu\_00143]** dThe function [Mcu\\_PerformReset](#page-30-4) shall perform a microcon-

**[SWS\_Mcu\_00144]** dThe function [Mcu\\_PerformReset](#page-30-4) shall perform the reset type

**[SWS\_Mcu\_00145]** dThe MCU module's environment shall only call the function [Mcu\\_PerformReset](#page-30-4) after the MCU module has been initialized by the function [Mcu\\_-](#page-23-3)

<span id="page-30-1"></span>**[SWS\_Mcu\_00146]** dThe function [Mcu\\_PerformReset](#page-30-4) is only available if the precompile parameter McuPerformResetApi is set to TRUE. If set to FALSE, the function

5

31 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

4

*Parameters (in)* McuMode Set different MCU power modes configured in the configuration set

**[SWS\_Mcu\_00147]** dThe function [Mcu\\_SetMode](#page-30-0) shall set the MCU power mode. In case of CPU power down mode, the function [Mcu\\_SetMode](#page-30-0) returns after it has per-

**[SWS\_Mcu\_00148]** dThe MCU module's environment shall only call the function [Mcu\\_SetMode](#page-30-0) after the MCU module has been initialized by the function [Mcu\\_Init](#page-23-3).c

**Note:** The environment of the function [Mcu\\_SetMode](#page-30-0) has to ensure that the ECU is

**Note:** The API [Mcu\\_SetMode](#page-30-0) assumes that all interrupts are disabled prior the call of the API by the calling instance. The implementation has to take care that no wakeup interrupt event is lost. This could be achieved by a check whether pending wakeup interrupts already have occurred even if [Mcu\\_SetMode](#page-30-0) has not set the controller to

**[SWS\_Mcu\_00162] Definition of API function Mcu\_GetVersionInfo** d

<span id="page-31-1"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module. 5

32 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mcu.h

formed a wake-up.c

power down mode yet.

<span id="page-31-0"></span>**8.3.10 Mcu\_GetVersionInfo**

*Service ID [hex]* 0x09

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Mcu\_GetVersionInfo

*Syntax* void Mcu\_GetVersionInfo (

)

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Description* This service activates the MCU power modes.

ready for reduced power mode activation.

4

*Description* This service returns the version information of this module.

<span id="page-32-1"></span>**[SWS\_Mcu\_00207] Definition of API function Mcu\_GetRamState**

*Return value* None

*Available via* Mcu.h

<span id="page-32-0"></span>**8.3.11 Mcu\_GetRamState**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-5)

*Syntax* [Mcu\\_RamStateType](#page-23-4) Mcu\_GetRamState ( void )

*Return value* [Mcu\\_RamStateType](#page-23-4) Status of the Ram Content

*Description* This service provides the actual status of the microcontroller Ram. (if supported)

after a reset. The function [Mcu\\_GetRamState](#page-32-2) can be used for this reason.

MCU module has been already initialized using the function [Mcu\\_Init](#page-23-3).c

**Note:** Some microcontrollers offer the functionality to check if the Ram Status is valid

**[SWS\_Mcu\_00208]** dThe MCU module's environment shall call this function only if the

**[SWS\_Mcu\_00209]** dThe function [Mcu\\_GetRamState](#page-32-2) shall be available to the user if the pre-compile parameter [McuGetRamStateApi](#page-39-1) is set to TRUE. Instead, if the former parameter is set to FALSE, this function shall be disabled (e.g. the hardware does not

33 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-32-2"></span>*Service Name* Mcu\_GetRamState

*Service ID [hex]* 0x0a

*Available via* Mcu.h

support this functionality).c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

c

d

c

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

<span id="page-33-0"></span>**8.4 Callback notifications**

<span id="page-33-1"></span>**8.5 Scheduled functions**

<span id="page-33-2"></span>**8.6 Expected interfaces**

<span id="page-33-3"></span>**8.6.1 Mandatory interfaces**

<span id="page-33-4"></span>**8.6.2 Optional interfaces**

of the module.

ality of the module.

c

c

There are no callback notifications for the MCU driver. The callback notifications are

**Note:** This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_Mcu\_00166] Definition of mandatory interfaces required by module Mcu** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_Mcu\_00163] Definition of optional interfaces requested by module Mcu** d

34 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Det\_ReportError Det.h Service to report development errors.

implemented in another module (ICU driver and/or complex drivers).

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

There are no scheduled functions within the MCU driver.

<span id="page-34-1"></span>**8.7 Service Interfaces**

has a standard return type.c

<span id="page-34-2"></span>**8.8 API parameter checking**

There are no service interfaces within the MCU driver.

**[SWS\_Mcu\_00017]** dIf the development error detection is enabled for the MCU module, the MCU functions shall check the following API parameters, report detected errors to the Default Error Tracer and reject with return value E\_NOT\_OK in case the function

**[SWS\_Mcu\_00019]** dClockSetting shall be within the settings defined in the configura-

**[SWS\_Mcu\_00020]** dMcuMode shall be within the modes defined in the configuration

**[SWS\_Mcu\_00021]** dRamSection shall be within the sections defined in the configu-

**[SWS\_Mcu\_00122]** dA error shall be reported if the status of the PLL is detected as not locked with the function [Mcu\\_DistributePllClock](#page-26-0). The DET error reporting

<span id="page-34-0"></span>**[SWS\_Mcu\_00125]** dIf development error detection is enabled and if any other function (except [Mcu\\_GetVersionInfo](#page-31-1)) of the MCU module is called before [Mcu\\_Init](#page-23-3)

35 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

ration data structure. Related error value: [MCU\\_E\\_PARAM\\_RAMSECTION](#page-17-7)c

tion data structure. Related error value: [MCU\\_E\\_PARAM\\_CLOCK](#page-17-5)c

shall be used. Related error value: [MCU\\_E\\_PLL\\_NOT\\_LOCKED](#page-17-8).c

function, the error code [MCU\\_E\\_UNINIT](#page-17-9) shall be reported to the DET.c

data structure. Related error value: [MCU\\_E\\_PARAM\\_MODE](#page-17-6)c

Mcu

<span id="page-35-0"></span>**9 Sequence diagrams**

<span id="page-35-1"></span>**9.1 Example Sequence for Mcu initialization services**

Mcu\_Init(const Mcu\_ConfigType\*)

User «module»

Mcu\_GetPllStatus

Mcu\_DistributePllClock

Mcu\_InitRamSection

**Figure 9.1: Sequence Diagram - Mcu Initialization**

The order of services is just an example and might differ depending on the user. [Mcu\\_Init](#page-23-3) shall be executed first after power-up. The user takes care that the PLL is

36 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Mcu\_GetPllStatus(Mcu\_PllStatusType)

Mcu\_InitRamSection

Mcu\_InitClock

Mcu\_Init ()

()

Mcu\_DistributePllClock (Std\_ReturnType)

Mcu\_InitRamSection(Std\_ReturnType,

()

Mcu\_ClockType)

()

Mcu\_InitClock(Std\_ReturnType,

Mcu\_RamSectionType)

()

Mcu\_InitRamSection(Std\_ReturnType,

Mcu\_RamSectionType)

locked by executing [Mcu\\_GetPllStatus](#page-27-1).

()

Mcu

Mcu

Hardware reset

()

<span id="page-36-0"></span>**9.2 Mcu\_GetResetReason**

<span id="page-36-1"></span>**9.3 Mcu\_GetResetRawValue**

<span id="page-36-2"></span>**9.4 Mcu\_PerformReset**

User «module»

Mcu\_GetResetReason

**Figure 9.2: Sequence Diagram - Mcu\_GetResetReason**

User «module»

Mcu\_GetResetRawValue

**Figure 9.3: Sequence Diagram - Mcu\_GetResetRawValue**

User «module»

 

Mcu\_PerformReset()

**Figure 9.4: Sequence Diagram - Mcu\_PerformReset**

37 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

 

 

 

- 

Mcu\_GetResetRawValue(Mcu\_RawResetType):

()

- 

-

Mcu\_RawResetType

-

Mcu\_GetResetReason(Mcu\_ResetType)

 

 Mcu

- 

()

-

<span id="page-37-0"></span>**10 Configuration specification**

<span id="page-37-1"></span>**10.1 How to read this chapter**

MCU Driver.

<span id="page-37-3"></span>**10.2.1 Mcu**

<span id="page-37-4"></span>**Module Name** Mcu

**Post-Build Variant Support** true

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-37-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-37-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2\]](#page-10-4).

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Mcu\_00126]** dThe initialization function of this module shall always have a pointer as a parameter, even though for VARIANT-PRE-COMPILE no configuration set shall be given. Instead a NULL pointer shall be passed to the initialization function.c

**[SWS\_Mcu\_00259]** dThe MCU Driver module shall reject configurations with partition

38 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

intend to leave Chapter [10.1](#page-37-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-51-0) specifies published information of the module MCU Driver.

<span id="page-37-2"></span>**10.2 Containers and configuration parameters**

mappings which are not supported by the implementation.c

**[ECUC\_Mcu\_00189] Definition of EcucModuleDef Mcu** d

**Description** Configuration of the Mcu (Microcontroller Unit) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

of the parameters describe Chapter [7](#page-15-0) and Chapter [8.](#page-19-0)

**Included Containers**

<span id="page-38-0"></span>**10.2.2 McuGeneralConfiguration**

**Parent Container** [Mcu](#page-37-4)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** McuGeneralConfiguration

**Parameter Name** McuDevErrorDetect **Parent Container** [McuGeneralConfiguration](#page-38-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

c

**figuration** d

**Container Name Multiplicity Scope / Dependency**

[McuGeneralConfiguration](#page-38-2) 1 This container contains the configuration (parameters) of the

[McuModuleConfiguration](#page-42-1) 1 This container contains the configuration (parameters) of the

[McuPublishedInformation](#page-49-2) 1 Container holding all MCU specific published information

MCU driver.

MCU driver

<span id="page-38-2"></span>parameters

<span id="page-38-1"></span>**[ECUC\_Mcu\_00118] Definition of EcucParamConfContainerDef McuGeneralCon-**

**Description** This container contains the configuration (parameters) of the MCU driver.

[McuDevErrorDetect](#page-38-3) 1 [\[ECUC\\_Mcu\\_00166\]](#page-38-4) [McuGetRamStateApi](#page-39-1) 1 [\[ECUC\\_Mcu\\_00181\]](#page-39-2) [McuInitClock](#page-39-0) 1 [\[ECUC\\_Mcu\\_00182\]](#page-39-3) [McuNoPll](#page-40-0) 1 [\[ECUC\\_Mcu\\_00180\]](#page-40-1) [McuPerformResetApi](#page-40-2) 1 [\[ECUC\\_Mcu\\_00167\]](#page-40-3) [McuVersionInfoApi](#page-40-4) 1 [\[ECUC\\_Mcu\\_00168\]](#page-40-5) [McuEcucPartitionRef](#page-41-1) 0..\* [\[ECUC\\_Mcu\\_00191\]](#page-41-2)

<span id="page-38-4"></span>**[ECUC\_Mcu\_00166] Definition of EcucBooleanParamDef McuDevErrorDetect** d

<span id="page-38-3"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

39 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Description** Switches the development error detection and notification on or off.

**Parameter Name Multiplicity ECUC ID**

4

<span id="page-39-2"></span>**[ECUC\_Mcu\_00181] Definition of EcucBooleanParamDef McuGetRamStateApi** d

**Description** Pre-processor switch to enable/disable the API Mcu\_GetRamState. (e.g. If the H/W

**Link time** –

**Post-build time** –

<span id="page-39-3"></span>**[ECUC\_Mcu\_00182] Definition of EcucBooleanParamDef McuInitClock** d

of the clock initialization.

**Description** If this parameter is set to FALSE, the clock initialization has to be disabled from the

**Link time** –

**Post-build time** –

40 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-39-1"></span>does not support the functionality, this parameter can be used to disable the Api).

<span id="page-39-0"></span>MCU driver. This concept applies when there are some write once clock registers and a bootloader is present. If this parameter is set to TRUE, the MCU driver is responsible

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** McuGetRamStateApi **Parent Container** [McuGeneralConfiguration](#page-38-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** McuInitClock

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [McuGeneralConfiguration](#page-38-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-40-1"></span>**[ECUC\_Mcu\_00180] Definition of EcucBooleanParamDef McuNoPll** d

**Description** This parameter shall be set True, if the H/W does not have a PLL or the PLL circuitry is

UNDEFINED. Otherwise this parameters has to be set False

**Pre-compile time** X All Variants

**Link time** –

<span id="page-40-2"></span>**Post-build time** –

<span id="page-40-3"></span>**[ECUC\_Mcu\_00167] Definition of EcucBooleanParamDef McuPerformResetApi** d

**Description** Pre-processor switch to enable / disable the use of the function Mcu\_PerformReset()

**Link time** –

**Post-build time** –

<span id="page-40-5"></span>**[ECUC\_Mcu\_00168] Definition of EcucBooleanParamDef McuVersionInfoApi** d

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

5

41 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Pre-compile time** X All Variants

<span id="page-40-4"></span>information.

**Pre-compile time** X All Variants

<span id="page-40-0"></span>enabled after the power on without S/W intervention. In this case MCU\_DistributePll Clock has to be disabled and MCU\_GetPllStatus has to return MCU\_PLL\_STATUS\_

**Parameter Name** McuNoPll

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** McuVersionInfoApi **Parent Container** [McuGeneralConfiguration](#page-38-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** McuPerformResetApi **Parent Container** [McuGeneralConfiguration](#page-38-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

**Parent Container** [McuGeneralConfiguration](#page-38-2)

**Type** EcucBooleanParamDef

4

<span id="page-41-2"></span>**[ECUC\_Mcu\_00191] Definition of EcucReferenceDef McuEcucPartitionRef** d

**Description** Maps the MCU driver to zero or multiple ECUC partition to make the driver API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Mcu\_00124] Definition of EcucParamConfContainerDef McuClockSetting**

**Description** This container contains the configuration (parameters) for the Clock settings of the

[McuClockReferencePoint](#page-49-1) 1..\* This container defines a reference point in the Mcu Clock tree. It

defined.

42 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[McuClockSettingId](#page-42-2) 1 [\[ECUC\\_Mcu\\_00183\]](#page-42-3)

<span id="page-41-3"></span>MCU. Please see MCU031 for more information on the MCU clock settings.

defines the frequency which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only one frequency is used), there is one frequency to be

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-41-1"></span>available in this partition.

**Scope / Dependency** scope: local

**Parameter Name** McuEcucPartitionRef **Parent Container** [McuGeneralConfiguration](#page-38-2)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-41-0"></span>**10.2.3 McuClockSettingConfig**

**Container Name** McuClockSettingConfig **Parent Container** [McuModuleConfiguration](#page-42-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Config** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

<span id="page-42-3"></span>**[ECUC\_Mcu\_00183] Definition of EcucIntegerParamDef McuClockSettingId** d

**Description** The Id of this McuClockSettingConfig to be used as argument for the API call "Mcu\_Init

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-42-1"></span>**Post-build time** –

**[ECUC\_Mcu\_00119] Definition of EcucParamConfContainerDef McuModuleCon-**

**Description** This container contains the configuration (parameters) of the MCU driver

[McuClockSrcFailureNotification](#page-43-0) 1 [\[ECUC\\_Mcu\\_00170\]](#page-43-1) [McuNumberOfMcuModes](#page-43-2) 1 [\[ECUC\\_Mcu\\_00171\]](#page-43-3) [McuRamSectors](#page-44-0) 1 [\[ECUC\\_Mcu\\_00172\]](#page-44-1) [McuResetSetting](#page-44-2) 0..1 [\[ECUC\\_Mcu\\_00173\]](#page-44-3)

[McuClockSettingConfig](#page-41-3) 1..\* This container contains the configuration (parameters) for the

5

43 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Clock settings of the MCU. Please see MCU031 for more

information on the MCU clock settings.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** McuClockSettingId **Parent Container** [McuClockSettingConfig](#page-41-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-42-0"></span>**10.2.4 McuModuleConfiguration**

**Parent Container** [Mcu](#page-37-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** McuModuleConfiguration

<span id="page-42-2"></span>Clock".

c

c

**figuration** d

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

information on the MCU mode settings.

<span id="page-43-0"></span>on RAM sec-tor settings.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Mode setting of the MCU. Please see MCU035 for more

RAM Sector setting. Please see MCU030 for more information

4

[McuDemEventParameterRefs](#page-45-2) 0..1 Container for the references to DemEventParameter elements

[McuModeSettingConf](#page-46-1) 1..\* This container contains the configuration (parameters) for the

[McuRamSectorSettingConf](#page-46-2) 0..\* This container contains the configuration (parameters) for the

<span id="page-43-1"></span>**[ECUC\_Mcu\_00170] Definition of EcucEnumerationParamDef McuClockSrcFail-**

**Description** Enables/Disables clock failure notification. In case this feature is not supported by HW

the setting should be disabled.

ENABLED –

**Link time** –

<span id="page-43-3"></span>**[ECUC\_Mcu\_00171] Definition of EcucIntegerParamDef McuNumberOfMcu**

**Description** This parameter shall represent the number of Modes available for the MCU. calculation Formula = Number of configured McuModeSettingConf

<span id="page-43-2"></span>5

44 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** McuClockSrcFailureNotification **Parent Container** [McuModuleConfiguration](#page-42-1)

**Type** EcucEnumerationParamDef

**Parameter Name** McuNumberOfMcuModes **Parent Container** [McuModuleConfiguration](#page-42-1)

**Type** EcucIntegerParamDef

**Range** DISABLED –

**Included Containers**

**ureNotification** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Modes** d

4

**Link time** –

<span id="page-44-1"></span>**[ECUC\_Mcu\_00172] Definition of EcucIntegerParamDef McuRamSectors** d

**Description** This parameter shall represent the number of RAM sectors available for the MCU.

**Link time** –

<span id="page-44-3"></span>**[ECUC\_Mcu\_00173] Definition of EcucIntegerParamDef McuResetSetting** d

**Description** This parameter relates to the MCU specific reset configuration. This applies to the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

hardware feature of the microcontroller.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

45 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

**Parameter Name** McuRamSectors **Parent Container** [McuModuleConfiguration](#page-42-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** McuResetSetting **Parent Container** [McuModuleConfiguration](#page-42-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-44-0"></span>calculationFormula = Number of configured McuRamSectorSettingConf

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-44-2"></span>function Mcu\_PerformReset, which performs a microcontroller reset using the

<span id="page-45-0"></span>**10.2.5 McuDemEventParameterRefs**

**Container Name** McuDemEventParameterRefs **Parent Container** [McuModuleConfiguration](#page-42-1)

**Parameter Name** MCU\_E\_CLOCK\_FAILURE **Parent Container** [McuDemEventParameterRefs](#page-45-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-45-1"></span>**10.2.6 McuModeSettingConf**

**Multiplicity Configuration Class**

**Value Configuration Class**

**ParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Conf** d

**[ECUC\_Mcu\_00187] Definition of EcucParamConfContainerDef McuDemEvent**

**Description** Container for the references to DemEventParameter elements which shall be invoked

<span id="page-45-4"></span>**[ECUC\_Mcu\_00188] Definition of EcucReferenceDef MCU\_E\_CLOCK\_FAILURE** d

<span id="page-45-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

vendor-specific error references.

[MCU\\_E\\_CLOCK\\_FAILURE](#page-45-3) 0..1 [\[ECUC\\_Mcu\\_00188\]](#page-45-4)

**Description** Reference to configured DEM event to report "Clock source failure".

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Mcu\_00123] Definition of EcucParamConfContainerDef McuModeSetting**

46 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

**Parameter Name Multiplicity ECUC ID**

<span id="page-45-2"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Container Name** McuModeSettingConf **Parent Container** [McuModuleConfiguration](#page-42-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** McuMode

**Multiplicity** 1

**Value Configuration Class**

**SettingConf** d

**Configuration Parameters**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-46-0"></span>**10.2.7 McuRamSectorSettingConf**

**Container Name** McuRamSectorSettingConf **Parent Container** [McuModuleConfiguration](#page-42-1)

**Parent Container** [McuModeSettingConf](#page-46-1)

c

c

**Description** This container contains the configuration (parameters) for the Mode setting of the MCU.

**Parameter Name Multiplicity ECUC ID**

[McuMode](#page-46-3) 1 [\[ECUC\\_Mcu\\_00176\]](#page-46-4)

<span id="page-46-4"></span>**[ECUC\_Mcu\_00176] Definition of EcucIntegerParamDef McuMode** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**[ECUC\_Mcu\_00120] Definition of EcucParamConfContainerDef McuRamSector**

**Description** This container contains the configuration (parameters) for the RAM Sector setting.

47 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-46-2"></span>Please see MCU030 for more information on RAM sec-tor settings.

<span id="page-46-3"></span>**Pre-compile time** X All Variants

**Description** The parameter represents the MCU Mode settings.

<span id="page-46-1"></span>Please see MCU035 for more information on the MCU mode settings.

**Included Parameters**

**No Included Containers**

**Parameter Name** McuRamDefaultValue **Parent Container** [McuRamSectorSettingConf](#page-46-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** McuRamSectionBaseAddress **Parent Container** [McuRamSectorSettingConf](#page-46-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

c

c

c

**dress** d

**Parameter Name Multiplicity ECUC ID**

[McuRamDefaultValue](#page-47-1) 1 [\[ECUC\\_Mcu\\_00177\]](#page-47-2) [McuRamSectionBaseAddress](#page-47-0) 1 [\[ECUC\\_Mcu\\_00178\]](#page-47-3) [McuRamSectionSize](#page-48-1) 1 [\[ECUC\\_Mcu\\_00179\]](#page-48-3) [McuRamSectionWriteSize](#page-48-2) 1 [\[ECUC\\_Mcu\\_00190\]](#page-48-4)

**Description** This parameter shall represent the Data pre-setting to be initialized

**Link time** –

**Description** This parameter shall represent the MCU RAM section base address

**Link time** –

48 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-47-3"></span>**[ECUC\_Mcu\_00178] Definition of EcucIntegerParamDef McuRamSectionBaseAd-**

<span id="page-47-2"></span>**[ECUC\_Mcu\_00177] Definition of EcucIntegerParamDef McuRamDefaultValue** d

<span id="page-47-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-47-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-48-3"></span>**[ECUC\_Mcu\_00179] Definition of EcucIntegerParamDef McuRamSectionSize** d

**Link time** –

<span id="page-48-4"></span>**[ECUC\_Mcu\_00190] Definition of EcucIntegerParamDef McuRamSectionWrite**

**Description** This parameter shall define the size in bytes of data which can be written into RAM at

**Link time** –

**[ECUC\_Mcu\_00174] Definition of EcucParamConfContainerDef McuClockRefer-**

49 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-48-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This parameter represents the MCU RAM Section size in bytes.

**Parameter Name** McuRamSectionSize **Parent Container** [McuRamSectorSettingConf](#page-46-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** 8 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-48-0"></span>**10.2.8 McuClockReferencePoint**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** McuRamSectionWriteSize **Parent Container** [McuRamSectorSettingConf](#page-46-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-48-2"></span>once.

**Value Configuration Class**

c

c

**encePoint** d

**Size** d

**Container Name** McuClockReferencePoint **Parent Container** [McuClockSettingConfig](#page-41-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Frequency** d

c

c

**formation** d

defined.

**Parameter Name** McuClockReferencePointFrequency

**Parent Container** [McuClockReferencePoint](#page-49-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-49-0"></span>**10.2.9 McuPublishedInformation**

**Parent Container** [Mcu](#page-37-4)

**Configuration Parameters**

**No Included Parameters**

**Container Name** McuPublishedInformation

**Parameter Name Multiplicity ECUC ID**

[McuClockReferencePointFrequency](#page-49-3) 1 [\[ECUC\\_Mcu\\_00175\]](#page-49-4)

**Description** This container defines a reference point in the Mcu Clock tree. It defines the frequency

<span id="page-49-4"></span>**[ECUC\_Mcu\_00175] Definition of EcucFloatParamDef McuClockReferencePoint**

<span id="page-49-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-49-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Description** This is the frequency for the specific instance of the McuClockReferencePoint container. It shall be given in Hz.

**Link time** –

**[ECUC\_Mcu\_00184] Definition of EcucParamConfContainerDef McuPublishedIn-**

50 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Description** Container holding all MCU specific published information parameters

<span id="page-49-1"></span>which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only one frequency is used), there is one frequency to be

reset reason that can be retrieved from Mcu\_GetResetReason

**Included Containers**

<span id="page-50-0"></span>**10.2.10 McuResetReasonConf**

**Container Name** McuResetReasonConf **Parent Container** [McuPublishedInformation](#page-49-2)

**Parameter Name** McuResetReason **Parent Container** [McuResetReasonConf](#page-50-1)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

**sonConf** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

[McuResetReasonConf](#page-50-1) 1..\* This container contains the configuration for the different type of

<span id="page-50-1"></span>Api.

**[ECUC\_Mcu\_00185] Definition of EcucParamConfContainerDef McuResetRea-**

**Description** This container contains the configuration for the different type of reset reason that can be retrieved from Mcu\_GetResetReason Api.

**Parameter Name Multiplicity ECUC ID**

manager module.

**Value Configuration Class Published Information** X All Variants

[McuResetReason](#page-50-2) 1 [\[ECUC\\_Mcu\\_00186\]](#page-50-3)

<span id="page-50-3"></span>**[ECUC\_Mcu\_00186] Definition of EcucIntegerParamDef McuResetReason** d

**Description** The parameter represents the different type of reset that a Micro supports. This

51 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-50-2"></span>parameter is referenced by the parameter EcuMResetReason in the ECU State

<span id="page-51-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[2\]](#page-10-4).

52 of 52 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver