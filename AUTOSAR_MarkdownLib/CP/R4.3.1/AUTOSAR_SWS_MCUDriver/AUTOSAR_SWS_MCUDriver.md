Introduced new configuration

McuRamSectionWriteSize Changed reentrancy of API Mcu\_SetMode to Reentrant

Removed chapter "Variants"

 Minor change regarding DET renaming and extension

Cleaned up unresolved references

 Clarifications regarding configuration class of symbolicNameValue

Removed requirements for NULL

 Specified pass/fail criteria for extended production errors

Requirement Traceability Table

Correction of requirement tag

pointer checking as redundant with

parameter –

in traceability

Incorporation

parameters

BSW General.

(Mcu\_00146)

revised

1 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of MCU Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 031

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

Mcu\_GetResetReason and

range corrected Editorial changes

documentation

 RAM sector multiplicity corrected McuClockSettingId and McuMode

Removed chapter(s) on change

the SWS General Release Scope Fields in all configuration

ECU impact several modules

abstraction split for each BSW Split Production Errors in "Pure" Production Errors and Extended

Autosar Memory mapping

Production Errors

SWS\_Mcu\_00011 Added Chapter 12

 Changed signature of Api Mcu\_DistributePllClock

Mcu\_SetMode assumes that all

 Corrected SWS\_Mcu\_00210 Removed SWS\_Mcu\_00225.

interrupts are disabled prior the call

Rephrased SWS\_Mcu\_00125 and

Adaptation of the Document due to

parameters (chapter 10) changed as Local -> impact only this module or

Mcu\_GetResetRawValue return the same value if called multiple times

2 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

Lots requirements rephrased to

Debugging Concept inserted.

(Affected also SRS R4.0) Insertion new configuration

 Insertion of a new service (Api) to read the Status after the reset.

parameters to enable/disable PLL

 Introduction of a new container to publish all the different resets that

 Wakeup concept clarified (resulted in removal of wakeup functionality and sequence diagrams in the MCU SWS). As per the concept agreed

within the Startup / Wakeup

Technical Office Improvements:

Re-wording of requirements for

wording improvements.

Document meta information

Small layout adaptations made

Dem\_ReportErrorEvent() removed.

Taskforce. Obsolete function

clarification

extended

Micro Controller support.

Legal disclaimer revised

Legal disclaimer revised

Table formatting corrected

make them atomic.

Apis.

3 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Update to section REF

new file structure

\_Ref158095428 \r \h : Inclusion of

 Sections REF \_Ref158095455 \r \h , REF \_Ref158095460 \r \h , REF \_Ref158095466 \r \h : Removal of

'const' from API type definition. Section REF \_Ref158095487 \r \h , REF \_Ref158095489 \r \h

: Default value (0x0) for

removed.

processor switch McuPerformResetApi

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Template.

Initial Release

partly

MCU\_POWER\_ON\_RESET

 Section REF \_Ref158095530 \r \h : Description updated to include reference to new pre-processor switch McuPerformResetApi. Section10.2.2: Introduction of pre-

 Section 10.2.3: Multiplicity of subcontainer Mcu Clock Setting Configuration changed to 1.

 Document structure adapted to common Release 2.0 SWS

 Major changes in chapter 10 Structure of document changed

Other changes see chapter 11

,10.2.5: Description detail amended Section REF \_Ref158095487 \r \h

4 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

2007-11-28 2.1.14 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

5 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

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

8 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**Figure 1: Scope of the MCU Driver Specification**

The MCU driver accesses the microcontroller hardware directly and is located in the

Initialization of MCU clock, PLL, clock prescalers and MCU clock distribution

<span id="page-7-0"></span>**1 Introduction and functional overview**

before standardized MCU initialization is able to start.

BOOTLOADER

Microcontroller Abstraction Layer (MCAL).

Initialization of RAM sections

Activation of a µC reset

Activation of µC reduced power modes

Provides a service to get the reset reason from hardware

**MCU driver Features:**

Bootloader Needed

Not in scope of AUTOSAR

STARTUP Code

Reset

This specification describes the functionality and API for a MCU [**M**icro**c**ontroller **U**nit] driver. The MCU driver provides services for basic microcontroller initialization, power down functionality, reset and microcontroller specific functions required by other MCAL software modules. The initialization services allow a flexible and application related MCU initialization in addition to the start-up code (see figure below). The start-up code is very MCU specific. The provided start-up code description in this document is for guidance and implies functionality which has to be taken into account

MCU driver

additional initialization services power down service reset service

Bootloader Not Needed

> Standardized in AUTOSAR

9 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

DEM Diagnostic Event Manager DET Default Error Tracer

SFR Special Function Register (MCU register)

**Table 1: Acronyms and Abbreviations**

*Abbreviation / Acronym:*

uC Microcontroller MCU Micro Controller Unit

10 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of Default Error Tracer,

[5] Specification of ECU Configuration,

[7] Specification of ECU State Manager,

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_MCUDriver.pdf

[10] Specification of Standard Types, AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-9-2"></span>**3.2 Related specification**

[8] General Requirements on SPAL,

[9] Requirements on MCU driver,

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[6] Specification of Diagnostic Event Manager,

AUTOSAR\_SWS\_ECUStateManager.pdf

[11] Basic Software Module Description Template,

<span id="page-9-3"></span>[12] General Specification of Basic Software Modules

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_SWS\_ DiagnosticEventManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

11 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for MCU Driver.

required specification for MCU Driver.

12 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**4 Constraints and assumptions**

mandatory within AUTOSAR standardization.

<span id="page-11-2"></span>This is to be handled by the upper layer.

**4.2 Applicability to car domains**

In general the activation and configuration of MCU reduced power mode is not

Enabling/disabling of the ECU or uC power supply is not the task of the MCU driver.

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions

13 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other modules**

Before the MCU driver can be initialized, a basic initialization of the MCU has to be

The start-up code of the MCU shall be executed after power up and any kind of microcontroller reset. It shall perform very basic and microcontroller specific start-up initialization and shall be kept short because the MCU clock and PLL are not yet initialized. The start-up code shall cover MCU specific initialization which is not part of other MCU services or other MCAL drivers. The following description summarizes the basic functionality to be included in the start-up code. It is listed for guidance

The start-up code shall initialize the base addresses for interrupt and trap vector tables. These base addresses are provided as configuration parameters or

The start-up code shall initialize the interrupt stack pointer if an interrupt stack is supported by the MCU. The interrupt stack pointer base address and the stack size

The start-up code shall initialize the user stack pointer. The user stack pointer base address and the stack size are provided as configuration parameter or linker/locator

If the MCU supports context save operation, the start-up code shall initialize the memory which is used for context save operation. The maximum amount of consecutive context save operations is provided as configuration parameter or

The start-up code shall ensure that the MCU internal watchdog shall not be serviced until the watchdog is initialized from the MCAL watchdog driver. This can be done for

If the MCU supports cache memory for data and/or code, it shall be initialized and

The start-up code shall initialize MCU specific features with respect to internal

If external memory is used, the memory shall be initialized in the start-up code. The start-up code shall be prepared to support different memory configurations depending on code location. Different configuration options shall be taken into

executed. This MCU specific initialization is typically executed in a start-up code.

because some functionality might not be supported in all MCU's.

are provided as configuration parameter or linker/locator setting

example by increasing the watchdog service time.

memory as, for example, memory protection.

account for code execution from external/internal memory.

<span id="page-12-1"></span>**5.1 Start-up code**

linker/locator setting.

linker/locator setting.

enabled in the start-up code.

setting.

14 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

The settings of the different memories shall be provided to the start-up code as

In the start-up code a default initialization of the MCU clock system shall be

The start-up code shall enable protection mechanisms for special function registers

The start-up code shall initialize all necessary write once registers or registers common to several drivers where one write, rather than repeated writes, to the

The start-up code shall initialize a minimum amount of RAM in order to allow proper

Note: The start-up code is ECU and MCU dependant. Details of the specification

execution of the MCU driver services and the caller of these services.

<span id="page-13-2"></span>**Note:** The code file structure shall not be defined within this specification.

<span id="page-13-0"></span>shall be described in the design specification of the MCU.

configuration parameters.

<span id="page-13-1"></span>**5.2 File structure**

**5.2.1 Code file structure**

**5.2.2 Header file structure**

The include file structure shall be as follows:

(SFR's) if supported by the MCU.

register is required or highly desirable.

performed including global clock prescalers.

> «source» Platform\_Types.h

«include»

«source» Std\_Types.h

«source» EcuM.h

«source» SchM\_Mcu.h

«source» Compiler.h

«include»

«source» Mcu\_Irq.c

optional «include»

> «source» Dem.h

«include»

15 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**Figure 2: Header File Structure**

optional «include»

«include»

**[SWS\_Mcu\_00215]:** ⌈ The type definitions for Mcu\_Lcfg.c and Mcu\_PBcfg.c are

Rather the implicit include of Mcu\_Cfg.h via Mcu.h in the files Mcu\_Lcfg.c and

Mcu\_PBcfg.c is necessary to solve the following construct:

#ifdef xxx\_VERSION\_INFO\_API xxx\_GetVersionInfo(...)

#define xxx\_VERSION\_INFO\_API

**[SWS\_Mcu\_00211]:** ⌈ Mcu.h shall include Mcu\_Cfg.h for the API pre-compiler

Mcu.c has access to the Mcu\_Cfg.h via the implicitly included Mcu.h file.

«source» Det.h

«include»

optional «include»

«include»

«source» Mcu.h

«include» «include»

«include»

«source» Spal\_xxx.c

«source» Mcu.c

«source» Mcu\_PBcfg.c

«include»

«include» «include»

optional «include»

«include»

«include»

«source» Mcu\_Cbk.h

optinal «include»

switches.⌋ ()

**dd MCU File include structure**

«source» Mcu\_Cfg.h

«source» Mcu\_MemMap.h

«source» Mcu\_Lcfg.c

Mcu.h

#endif

Mcu\_Cfg.h

---------------

---------- #include "Mcu.h"

located in the file Mcu.h.⌋ ()

.

16 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**[SWS\_Mcu\_00216]**: ⌈ Mcu\_Lcfg.c shall include Mcu\_Cbk.h for a link time configuration if the call back function is linked to the module via the ROM structure.⌋

**[SWS\_Mcu\_00218]**: ⌈ Mcu\_PBcfg.c shall include Mcu\_Cbk.h for post build time configuration if the call back function is linked to the module via the ROM structure.⌋

()

()

SWS\_Mcu\_00026

SWS\_Mcu\_00026

17 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-16-0"></span>**6 Requirements traceability**

module is called

**Requirement Description Satisfied by** BSW13701 - SWS\_Mcu\_00207

SRS\_BSW\_00327 Error values naming convention SWS\_Mcu\_00012 SRS\_BSW\_00337 Classification of development errors SWS\_Mcu\_00012

shall be initialized with value 0 before any APIs of the BSW

SRS\_BSW\_00101 The Basic Software Module shall be able to initialize variables and hardware in a separate initialization function

SRS\_BSW\_00406 A static status variable denoting if a BSW module is initialized

18 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

The service, which activates the reduced power mode, shall allow access to power

**[SWS\_Mcu\_00164]:** ⌈ The MCU module shall provide a service to activate MCU

The MCU driver provides MCU services for Clock and RAM initialization. In the MCU configuration set, the MCU specific settings for the Clock (i.e. PLL setting) and RAM

**[SWS\_Mcu\_00055]:** ⌈ The MCU module shall provide a service to provide software

**[SWS\_Mcu\_00052]:** ⌈ The MCU module shall provide services to get the reset

Note: In an ECU, there are several sources which can cause a reset. Depending on the reset reason, several application scenarios might be necessary after re-

**[SWS\_Mcu\_00248]:** ⌈ Mcu shall provide a service to enable and set the MCU clock.

(i.e. Cpu clock, Peripheral Clock, Prescalers, Multipliers have to be configured

Note: All the available peripheral clocks have to be made available to the other

BSW modules via the McuClockReferencePoint container.

Note: Only an authorized user shall be able to call this reset service function.

reason of the last reset if the hardware supports such a feature.⌋ ()

<span id="page-17-0"></span>**7 Functional specification**

**7.1.1 Background and Rationale**

triggering of a hardware reset.⌋ ()

initialization of the MCU.

**7.1.2.3 MCU Mode service**

modes available in the uC hardware.

reduced power modes.⌋ ()

**7.1.2.2 Clock**

in the MCU)⌋ ()

<span id="page-17-3"></span>(i.e. section base address and size) shall be configured.

<span id="page-17-2"></span><span id="page-17-1"></span>**7.1 General Behavior**

**7.1.2 Requirements** 

**7.1.2.1 Reset**

19 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**Table 2: Error Classification**

**[SWS\_Mcu\_00165]:** ⌈ The number of modes and the configuration is MCU dependent and shall be configured in the configuration set of the MCU module.⌋ ()

Note: The activation of MCU reduced power modes might influence the PLL, the internal oscillator, the CPU clock, uC peripheral clock and the power supply for core

In typical operation, MCU reduced power mode will be entered and exited frequently during ECU runtime. In this case, wake-up is performed when it is activated in one of

The upper layer is responsible for activating MCU normal operation (condition before

For some MCU mode configuration, the MCU is able to wake up only via hardware

**[SWS\_Mcu\_00012]:** ⌈ The following errors and exceptions shall be detectable by

Development MCU\_E\_PARAM\_CONFIG

MCU\_E\_PARAM\_CLOCK MCU\_E\_PARAM\_MODE

MCU\_E\_UNINIT

MCU\_E\_PARAM\_RAMSECTION MCU\_E\_PLL\_NOT\_LOCKED

0x0A 0x0B 0x0C 0x0D 0x0E 0x0F 0x10 0x11

MCU\_E\_PARAM\_POINTER MCU\_E\_INIT\_FAILED

the MCU module depending on its build version (development/production mode):

**Type or error Relevance Related error code Value**

execution of MCU power mode) or to switch off uC power supply.

and peripherals.

the MCAL modules.

<span id="page-18-0"></span>**7.2 Error classification**

<span id="page-18-1"></span>**7.2.1 Development Errors**

API service called with wrong

**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-18-2"></span>⌋ (SRS\_BSW\_00327, SRS\_BSW\_00337)

parameter

reset.

DEM

20 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-19-0"></span>**7.2.3 Transient Faults**

<span id="page-19-1"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-19-2"></span>This module does not specify any production errors.

be reported. (See also [SWS\\_Mcu\\_00051\)](#page-20-1).⌋ ()

*Error Name:* MCU\_E\_CLOCK\_FAILURE

**7.2.5.1 MCU\_E\_CLOCK\_FAILURE**

*Short Description:* Clock source failure.

*Time Required:* Not applicable. *Monitor Frequency* continous

failure occurs⌋ ()

failure occurs⌋ ()

<span id="page-19-3"></span>**7.3 Error detection**

**7.4 Error notification**

<span id="page-19-4"></span>*SWS\_BSWGeneral.*

**7.2.5 Extended Production Errors (for Release 4.1.1)**

**Type or error Related error code Value**

shall be reported.

*Detection Criteria:* Fail See SWS\_Mcu\_00257.

Clock source failure MCU\_E\_CLOCK\_FAILURE Assigned by

**[SWS\_Mcu\_00053]:** ⌈ If clock failure notification is enabled in the configuration set and a clock source failure error occurs, the error code MCU\_E\_CLOCK\_FAILURE shall

*Long Description:* If clock failure notification is enabled in the configuration set and a clock

Pass See SWS\_Mcu\_00258. *Secondary Parameters:* The condition under which the FAIL or PASS detection is active:

[SWS\_Mcu\_00257]⌈ Fail criteria for MCU\_E\_CLOCK\_FAILURE: a clock source

[SWS\_Mcu\_00258]⌈ Pass criteria for MCU\_E\_CLOCK\_FAILURE: no clock source

For details refer to the chapters 7.2 "Error classification" & 7.3 "Error Detection" in

source failure error occurs, the error code MCU\_E\_CLOCK\_FAILURE

Clock failure notification is enabled in the configuration set.

21 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-20-1"></span>**[SWS\_Mcu\_00051]:** ⌈ The MCU driver follows the standardized AUTOSAR concept to report production errors. The provided callback routines are specified in the

**[SWS\_Mcu\_00226]:** ⌈ Production Errors shall not be used as the return value of the

For details refer to the chapter 7.1.17 "Debugging support" in *SWS\_BSWGeneral.*

Diagnostic Event Manager (DEM) specification (see 6).⌋ ()

called function.⌋ ()

<span id="page-20-0"></span>**7.5 Debugging Support**

22 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description:* A pointer to such a structure is provided to the MCU initialization routines for

structure (i.e. implementation specific) and shall contain the initialization data for the

**[SWS\_Mcu\_00054]:** ⌈ The structure Mcu\_ConfigType shall provide a configurable (enable/disable) clock failure notification if the MCU provides an interrupt for such

If the clock failure is detected with other HW mechanisms e.g., the generation of a trap, this notification shall be disabled and the failure reporting shall be done outside

**[SWS\_Mcu\_00131]:** ⌈ The structure Mcu\_ConfigType is an external data

A structure to hold the MCU driver configuration.

<span id="page-21-0"></span>**8 API specification**

<span id="page-21-1"></span>**8.1 Imported types** 

**[SWS\_Mcu\_00152]** ⌈

<span id="page-21-2"></span>⌋ ()

⌋ ()

⌋ ()

detection.⌋ ()

the MCU driver.

*Module Imported Type* Dem Dem\_EventIdType

Std\_Types Std\_ReturnType

<span id="page-21-3"></span>**8.2 Type definitions**

**8.2.1 Mcu\_ConfigType**

*Name:* Mcu\_ConfigType *Type:* Structure *Range:* Hardware

MCU module. It shall contain:

Reset Configuration

MCU dependent properties

 Definition of MCU modes Definition of Clock settings Definition of RAM sections

dependent structure

configuration.

**[SWS\_Mcu\_00249]** ⌈

In this chapter all types included from the following files are listed:

Dem\_EventStatusType

Std\_VersionInfoType

23 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Range:* 0..<number of -- The range is dependent on the number of different clock

**[SWS\_Mcu\_00035]:** ⌈ The definitions for each MCU mode within the structure

**[SWS\_Mcu\_00031]:** ⌈ The definitions for each Clock setting within the structure

MCU specific properties as, e.g., clock safety features and special clock

<span id="page-22-2"></span>**[SWS\_Mcu\_00030]:** ⌈ The definitions for each RAM section within the structure

Mcu\_ConfigType shall contain: (depending on MCU)

 MCU specific properties Change of CPU clock

Mcu\_ConfigType shall contain:

distribution settings

Mcu\_ConfigType shall contain: RAM section base address

Section size

RAM write size⌋ ()

**8.2.2 Mcu\_PllStatusType**

*Type:* Enumeration

*Name:* Mcu\_PllStatusType

module.

<span id="page-22-1"></span>MCU\_PLL\_STATUS\_UNDEFINED.⌋ ()

*Name:* Mcu\_ClockType

**8.2.3 Mcu\_ClockType**

*Type:* uint

**[SWS\_Mcu\_00251]** ⌈

value of the function Mcu\_GetPllStatus.⌋ ()

**[SWS\_Mcu\_00250]** ⌈

⌋ ()

 PLL settings /start lock options Internal oscillator setting⌋ ()

Data pre-setting to be initialized

<span id="page-22-0"></span>Usage of linker symbols instead of scalar values is allowed.

*Range:* MCU\_PLL\_LOCKED --PLL is locked

the following values: MCU\_PLL\_LOCKED, MCU\_PLL\_UNLOCKED,

MCU\_PLL\_UNLOCKED --PLL is unlocked

MCU\_PLL\_STATUS\_UNDEFINED --PLL Status is unknown *Description:* This is a status value returned by the function Mcu\_GetPllStatus of the MCU

**[SWS\_Mcu\_00230]:** ⌈ The type Mcu\_PllStatusType is the type of the return

**[SWS\_Mcu\_00231]**: ⌈ The type of Mcu\_PllStatusType is an enumeration with

 Change of Peripheral clock Change of PLL settings

Change of MCU power supply⌋ ()

settings provided in the configuration structure.

best performance.

*Description:* Specifies the identification (ID) for a clock setting, which is configured in the

**[SWS\_Mcu\_00232]:** ⌈ The type Mcu\_ClockType defines the identification (ID) for

**[SWS\_Mcu\_00233]**: ⌈ The type shall be uint8, uint16 or uint32, depending on uC

MCU\_WATCHDOG\_RESET -- Internal Watchdog Timer Reset

required that all reset types are supported by hardware.

**[SWS\_Mcu\_00234]**: ⌈ The type Mcu\_ResetType, represents the different reset

**[SWS\_Mcu\_00134]:** ⌈ The MCU module shall provide at least the values MCU\_POWER\_ON\_RESET and MCU\_RESET\_UNDEFINED for the enumeration

<span id="page-23-1"></span>Note: Additional reset types of Mcu\_ResetType may be added depending on MCU.

*Description:* This is the type of the reset enumerator containing the subset of reset types. It is not

The type shall be chosen depending on MCU platform for

-- The type shall be chosen depending on MCU platform for

24 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**[SWS\_Mcu\_00235]:** ⌈ The type Mcu\_RawResetType specifies the reset reason in

**[SWS\_Mcu\_00236]:** ⌈ The type shall be uint8, uint16 or uint32 based on best

best performance. *Description:* This type specifies the reset reason in raw register format read from a reset status

clock

⌋ ()

⌋ ()

⌋ ()

<span id="page-23-0"></span>platform.⌋ ()

**8.2.4 Mcu\_ResetType**

*Name:* Mcu\_ResetType *Type:* Enumeration

that a specified MCU can have.⌋ ()

**[SWS\_Mcu\_00252]** ⌈

Mcu\_ResetType.⌋ ()

**[SWS\_Mcu\_00253]** ⌈

performance.⌋ ()

*Type:* uint

**8.2.5 Mcu\_RawResetType**

*Name:* Mcu\_RawResetType

register.

register value

raw register format, read from a reset status register.⌋ ()

*Range:* MCU dependent

settings>- 1

configuration structure

clock setting configured via the configuration structure.⌋ ()

*Range:* MCU\_POWER\_ON\_RESET -- Power On Reset (default)

MCU\_SW\_RESET -- Software Reset MCU\_RESET\_UNDEFINED -- Reset is undefined

-- The range is dependent on the number of MCU modes

-- The range is dependent on the number of RAM sections

The type shall be chosen depending on MCU platform for

provided in the configuration structure.

The type shall be chosen depending on MCU platform for

provided in the configuration structure.

best performance. *Description:* This type specifies the identification (ID) for a MCU mode, which is configured in

best performance. *Description:* This type specifies the identification (ID) for a RAM section, which is configured in

**[SWS\_Mcu\_00239]:** ⌈ The Mcu\_RamSectionType specifies the identification (ID)

**[SWS\_Mcu\_00240]:** ⌈ The type shall be uint8, uint16 or uint32, based on best

*Range:* MCU\_RAMSTATE\_INVALID -- Ram content is not valid or unknown (default). MCU\_RAMSTATE\_VALID -- Ram content is valid:

**[SWS\_Mcu\_00237]**: ⌈ The Mcu\_ModeType specifies the identification (ID) for a

25 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description:* This is the Ram State data type returned by the function Mcu\_GetRamState of the

Mcu module. It is not required that all RAM state types are supported by the

<span id="page-24-0"></span>**8.2.6 Mcu\_ModeType**

*Type:* uint

*Name:* Mcu\_ModeType

**8.2.7 Mcu\_RamSectionType**

*Name:* Mcu\_RamSectionType

*Range:* 0..< number of

**[SWS\_Mcu\_00255]** ⌈

performance.⌋ ()

<span id="page-24-2"></span>**8.2.8 Mcu\_RamStateType**

*Name:* Mcu\_RamStateType *Type:* Enumeration

hardware.

**[SWS\_Mcu\_00256]** ⌈

*Type:* uint

*Range:* 0..<number of

MCU modes>-1

the configuration structure.

<span id="page-24-1"></span>**[SWS\_Mcu\_00238]:** ⌈ The type shall be uint8, uint16 or uint32.⌋ ()

MCU mode, configured via configuration structure.⌋ ()

RAM sections>-1

the configuration structure.

for a RAM section, configured via the configuration structure.⌋ ()

**[SWS\_Mcu\_00254]** ⌈

⌋ ()

⌋ ()

⌋ ()

26 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

Note: The term 'Hardware Module' refers to internal modules of the MCU and not to

<span id="page-25-0"></span>**8.3 Function definitions**

*Syntax:* void Mcu\_Init(

)

None

*Description:* This service initializes the MCU driver.

of controller registers within the function Mcu\_Init:

initialised by the start-up code.⌋ ()

initializing the register.⌋ ()

**8.3.1 Mcu\_Init**

*Parameters (inout):*

⌋ ()

**[SWS\_Mcu\_00153]** ⌈ *Service name:* Mcu\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

Mcu\_InitRamSection.

a BSW module.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-25-1"></span>This is a list of functions provided for upper layer modules.

*Parameters (in):* ConfigPtr Pointer to MCU driver configuration set.

within the MCU module.⌋ ( SRS\_BSW\_00101, SRS\_BSW\_00406)

const Mcu\_ConfigType\* ConfigPtr

**[SWS\_Mcu\_00026]:** ⌈ The function Mcu\_Init shall initialize the MCU module, i.e. make the configuration settings for power down, clock and RAM sections visible

Note: After the execution of the function Mcu\_Init, the configuration data are accessible and can be used by the MCU module functions as, e.g.,

The MCU module's implementer shall apply the following rules regarding initialization

1. **[SWS\_Mcu\_00116]:** ⌈ If the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for

2. **[SWS\_Mcu\_00244]**: ⌈ If the register can affect several hardware modules

3. **[SWS\_Mcu\_00245]**: ⌈ If the register can affect several hardware modules and if it is not an I/O register, it shall be initialised by this MCU driver.⌋ () 4. **[SWS\_Mcu\_00246]:** ⌈ One-time writable registers that require initialisation

5. **[SWS\_Mcu\_00247]**: ⌈ All other registers not mentioned before shall be

and if it is an I/O register, it shall be initialised by the PORT driver.⌋ ()

directly after reset shall be initialised by the startup code.⌋ ()

27 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

E\_NOT\_OK: Command has not been accepted

<span id="page-26-0"></span>**8.3.2 Mcu\_InitRamSection**

*Service name:* Mcu\_InitRamSection

)

None

*Syntax:* Std\_ReturnType Mcu\_InitRamSection(

*Description:* This service initializes the RAM section wise.

from address McuRamSectionBaseAddress up to address

Mcu\_RamSectionType RamSection

*Parameters (in):* RamSection Selects RAM memory section provided in configuration set

Std\_ReturnType E\_OK: command has been accepted

**[SWS\_Mcu\_00011]:** ⌈ The function Mcu\_InitRamSection shall fill the memory

McuRamSectionBaseAddress + McuRamSectionSize-1 with the byte-value contained in McuRamDefaultValue and by writing at once a number of bytes defined by McuRamSectionWriteSize, where McuRamSectionBaseAddress, McuRamSectionSize, McuRamDefaultValue and McuRamSectionWriteSize

are the values of the configuration parameters for each RamSection (see

**[SWS\_Mcu\_00136]:** ⌈ The MCU module's environment shall call the function Mcu\_InitRamSection only after the MCU module has been initialized using the

Mcu\_ClockType ClockSetting

*Return value:* Std\_ReturnType E\_OK: Command has been accepted

*Description:* This service initializes the PLL and other MCU specific clock options.

parameter error

E\_NOT\_OK: command has not been accepted e.g. due to

**[SWS\_Mcu\_00154]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

[SWS\\_Mcu\\_00030\)](#page-22-2).⌋

<span id="page-26-1"></span>function Mcu\_Init.⌋ ()

**8.3.3 Mcu\_InitClock**

**[SWS\_Mcu\_00155]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Service name:* Mcu\_InitClock

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

*Syntax:* Std\_ReturnType Mcu\_InitClock(

*Parameters (in):* ClockSetting Clock setting

None

*Parameters (inout):*

*Return value:*

⌋ ()

()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

28 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**[SWS\_Mcu\_00140]:** ⌈ The function Mcu\_DistributePllClock shall activate the

**[SWS\_Mcu\_00141]:** ⌈ The function Mcu\_DistributePllClock shall remove the

E\_NOT\_OK: Command has not been accepted

**[SWS\_Mcu\_00137]:** ⌈ The function Mcu\_InitClock shall initialize the PLL and other MCU specific clock options. The clock configuration parameters are provided

**[SWS\_Mcu\_00138]:** ⌈ The function Mcu\_InitClock shall start the PLL lock procedure (if PLL shall be initialized) and shall return without waiting until the PLL is

**[SWS\_Mcu\_00139]:** ⌈ The MCU module's environment shall only call the function Mcu\_InitClock after the MCU module has been initialized using the function

**[SWS\_Mcu\_00210]:** ⌈ The function Mcu\_InitClock shall be disabled if the parameter McuInitClock is set to FALSE. Instead this function is available if the

former parameter is set to TRUE (see also **[ECUC\\_Mcu\\_00182 :](#page-39-1)** ).⌋ ()

*Syntax:* Std\_ReturnType Mcu\_DistributePllClock(

*Return value:* Std\_ReturnType E\_OK: Command has been accepted

*Description:* This service activates the PLL clock to the MCU clock distribution.

current clock source (for example internal oscillator clock) from MCU clock

Mcu\_DistributePllClock after the status of the PLL has been detected as

The MCU module's environment shall only call the function

void

via the configuration structure.⌋ ()

<span id="page-27-0"></span>**8.3.4 Mcu\_DistributePllClock**

*Service name:* Mcu\_DistributePllClock

)

None

PLL clock to the MCU clock distribution.⌋ ()

locked by the function Mcu\_GetPllStatus.

**[SWS\_Mcu\_00156]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

distribution.⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

locked.⌋ ()

Mcu\_Init.⌋ ()

29 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**[SWS\_Mcu\_00008]:** ⌈ The function Mcu\_GetPllStatus shall return the lock status

MCU\_PLL\_STATUS\_UNDEFINED if this function is called prior to calling of the function

**[SWS\_Mcu\_00206]:** ⌈ The function Mcu\_GetPllStatus shall also return MCU\_PLL\_STATUS\_UNDEFINED if the pre-compile parameter McuNoPll is set to

**[SWS\_Mcu\_00132]:** ⌈ The function Mcu\_GetPllStatus shall return

**[SWS\_Mcu\_00056]:** ⌈ The function Mcu\_DistributePllClock shall return

by the MCU hardware.⌋ ()

<span id="page-28-0"></span>**8.3.5 Mcu\_GetPllStatus**

*Service name:* Mcu\_GetPllStatus

)

None

TRUE (see also **[ECUC\\_Mcu\\_00180 :](#page-39-2)** ).⌋ ()

*Syntax:* Mcu\_PllStatusType Mcu\_GetPllStatus(

*Description:* This service provides the lock status of the PLL.

*Return value:* Mcu\_PllStatusType PLL Status

void

**[SWS\_Mcu\_00157]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Parameters (inout):*

of the PLL.⌋ ()

Mcu\_Init.⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

further action.⌋ ()

without affecting the MCU hardware if the PLL clock has been automatically activated

**[SWS\_Mcu\_00142]:** ⌈ If the function Mcu\_DistributePllClock is called before PLL has locked, this function shall return E\_NOT\_OK immediately, without any

**[SWS\_Mcu\_00205]:** ⌈ The function Mcu\_DistributePllClock shall be available if the pre-compile parameter McuNoPll is set to FALSE. Otherwise, this Api has to be disabled (see also **[ECUC\\_Mcu\\_00180 :](#page-39-2)** ).⌋ ()

30 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description:* The service reads the reset type from the hardware register, if supported.

*Return value:* Mcu\_RawResetType Reset raw value

<span id="page-29-0"></span>**8.3.6 Mcu\_GetResetReason**

*Service name:* Mcu\_GetResetReason

)

None

*Syntax:* Mcu\_ResetType Mcu\_GetResetReason(

*Return value:* Mcu\_ResetType --

**[SWS\_Mcu\_00005]:** ⌈ The function Mcu\_GetResetReason shall read the reset reason from the hardware and return this reason if supported by the hardware. If the hardware does not support the hardware detection of the reset reason, the return

**[SWS\_Mcu\_00133]:** ⌈ The function Mcu\_GetResetReason shall return MCU\_RESET\_UNDEFINED if this function is called prior to calling of the function

The User should ensure that the reset reason is cleared once it has been read out to

Note: In case of multiple calls to this function the return value should always be the

*Description:* The service reads the reset type from the hardware, if supported.

value from the function Mcu\_GetResetReason shall always be

*Syntax:* Mcu\_RawResetType Mcu\_GetResetRawValue(

Mcu\_Init, and if supported by the hardware.⌋ ()

void

**[SWS\_Mcu\_00158]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

<span id="page-29-1"></span>same.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

MCU\_POWER\_ON\_RESET.⌋ ()

avoid multiple reset reasons.

**8.3.7 Mcu\_GetResetRawValue**

*Service name:* Mcu\_GetResetRawValue

None

)

void

**[SWS\_Mcu\_00159]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

31 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

**[SWS\_Mcu\_00135]:** ⌈ The function Mcu\_GetResetRawValue shall return an implementation specific value which does not correspond to a valid value of the reset status register and is not equal to 0 if this function is called prior to calling of the

**[SWS\_Mcu\_00006]:** ⌈ The function Mcu\_GetResetRawValue shall read the reset raw value from the hardware register if the hardware supports this. If the hardware does not have a reset status register, the return value shall be 0x0.⌋

The User should ensure that the reset reason is cleared once it has been read out to

Note: In case of multiple calls to this function the return value should always be the

function Mcu\_Init, and if supported by the hardware.⌋ ()

()

<span id="page-30-0"></span>same.

avoid multiple reset reasons.

**8.3.8 Mcu\_PerformReset**

*Service name:* Mcu\_PerformReset

)

None

*Description:* The service performs a microcontroller reset.

type which is configured in the configuration set.⌋ ()

**[SWS\_Mcu\_00143]:** ⌈ The function Mcu\_PerformReset shall perform a microcontroller reset by using the hardware feature of the microcontroller.⌋

**[SWS\_Mcu\_00144]:** ⌈ The function Mcu\_PerformReset shall perform the reset

**[SWS\_Mcu\_00145]:** ⌈ The MCU module's environment shall only call the function Mcu\_PerformReset after the MCU module has been initialized by the function

**[SWS\_Mcu\_00146]:** ⌈ The function Mcu\_PerformReset is only available if the pre-

compile parameter McuPerformResetApi is set to TRUE. If set to FALSE, the

function Mcu\_PerformReset is not applicable. (see Section 10.2.2).⌋ ()

*Syntax:* void Mcu\_PerformReset( void

**[SWS\_Mcu\_00160]** ⌈

*Service ID[hex]:* 0x07

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

Mcu\_Init.⌋ ()

⌋ ()

()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

32 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

Std\_VersionInfoType\* versioninfo

<span id="page-31-0"></span>**8.3.9 Mcu\_SetMode**

**[SWS\_Mcu\_00161]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None *Return value:* None

performed a wake-up.⌋ ()

<span id="page-31-1"></span>power down mode yet.

**[SWS\_Mcu\_00162]** ⌈

*Service ID[hex]:* 0x09

*Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.10 Mcu\_GetVersionInfo**

*Service name:* Mcu\_GetVersionInfo

)

None

*Syntax:* void Mcu\_GetVersionInfo(

Mcu\_Init.⌋ ()

*Parameters (inout):*

⌋ ()

*Service name:* Mcu\_SetMode

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void Mcu\_SetMode(

)

None

ready for reduced power mode activation.

Mcu\_ModeType McuMode

*Description:* This service activates the MCU power modes.

*Parameters (in):* McuMode Set different MCU power modes configured in the configuration set

**[SWS\_Mcu\_00147]:** ⌈ The function Mcu\_SetMode shall set the MCU power mode. In case of CPU power down mode, the function Mcu\_SetMode returns after it has

**[SWS\_Mcu\_00148]:** ⌈ The MCU module's environment shall only call the function

Note: The environment of the function Mcu\_SetMode has to ensure that the ECU is

Note: The API Mcu\_SetMode assumes that all interrupts are disabled prior the call of the API by the calling instance. The implementation has to take care that no wakeup interrupt event is lost. This could be achieved by a check whether pending wakeup interrupts already have occurred even if Mcu\_SetMode has not set the controller to

Mcu\_SetMode after the MCU module has been initialized by the function

33 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description:* This service returns the version information of this module.

*Return value:* Mcu\_RamStateType Status of the Ram Content

*Description:* This service provides the actual status of the microcontroller Ram. (if supported)

Note: Some microcontrollers offer the functionality to check if the Ram Status is valid

**[SWS\_Mcu\_00208]:** ⌈ The MCU module's environment shall call this function only if

**[SWS\_Mcu\_00209]:** ⌈ The function Mcu\_GetRamState shall be available to the user if the pre-compile parameter McuGetRamStateApi is set to TRUE. Instead, if

There are no callback notifications for the MCU driver. The callback notifications are

after a reset. The function Mcu\_GetRamState can be used for this reason.

the MCU module has been already initialized using the function MCU\_Init.⌋

the former parameter is set to FALSE, this function shall be disabled

<span id="page-32-2"></span>implemented in another module (ICU driver and/or complex drivers).

In this chapter all interfaces required from other modules are listed.

<span id="page-32-1"></span>(e.g. the hardware does not support this functionality).⌋ ()

<span id="page-32-3"></span>There are no scheduled functions within the MCU driver.

*Syntax:* Mcu\_RamStateType Mcu\_GetRamState(

void

<span id="page-32-0"></span>⌋ ()

**8.3.11 Mcu\_GetRamState**

*Service name:* Mcu\_GetRamState

)

None

**8.4 Call-back Notifications**

**8.5 Scheduled Functions**

**8.6 Expected Interfaces**

**[SWS\_Mcu\_00207]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None

*Parameters (inout):*

⌋ (BSW13701)

()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

34 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status information

This chapter defines all interfaces, which are required to fulfil an optional functionality

**[SWS\_Mcu\_00017]:** ⌈ If the development error detection is enabled for the MCU module, the MCU functions shall check the following API parameters, report detected errors to the Default Error Tracer and reject with return value E\_NOT\_OK in case the

**[SWS\_Mcu\_00019]:** ⌈ ClockSetting shall be within the settings defined in the

**[SWS\_Mcu\_00020]:** ⌈ McuMode shall be within the modes defined in the

configuration data structure. Related error value: MCU\_E\_PARAM\_CLOCK⌋ ()

configuration data structure. Related error value: MCU\_E\_PARAM\_MODE⌋ ()

**[SWS\_Mcu\_00021]:** ⌈ RamSection shall be within the sections defined in the configuration data structure. Related error value: MCU\_E\_PARAM\_RAMSECTION⌋ ()

**[SWS\_Mcu\_00122]:** ⌈ A error shall be reported if the status of the PLL is detected as not locked with the function Mcu\_DistributePllClock(). The DET error reporting shall be used. Related error value: MCU\_E\_PLL\_NOT\_LOCKED.⌋ ()

**[SWS\_Mcu\_00125]:** ⌈ If development error detection is enabled and if any other

Mcu\_GetVersionInfo) of the MCU module is called before Mcu\_Init function,

the error code MCU\_E\_UNINIT shall be reported to the DET.⌋ ()

ignore the return value.

to the Dem. BSW modules calling Dem\_SetEventStatus can safely

<span id="page-33-0"></span>**8.6.1 Mandatory Interfaces**

**8.6.2 Optional Interfaces**

of the module.

function (except

.

**[SWS\_Mcu\_00163]** ⌈

*API function Description*

*API function Description*

<span id="page-33-2"></span>**8.7 API parameter checking**

function has a standard return type.⌋ ()

Det\_ReportError Service to report development errors.

**[SWS\_Mcu\_00166]** ⌈

<span id="page-33-1"></span>⌋ ()

⌋ ()

35 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

Mcu

36 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-35-0"></span>**9 Sequence diagrams**

<span id="page-35-1"></span>**9.1 Example Sequence for MCU initialization services**

Mcu\_Init(const Mcu\_ConfigType\*)

Mcu\_InitClock(Std\_ReturnType,

Mcu\_ClockType)

Mcu\_RamSectionType)

Mcu\_InitRamSection(Std\_ReturnType,

Mcu\_InitRamSection(Std\_ReturnType,

Mcu\_RamSectionType)

locked by executing Mcu\_GetPllStatus.

User «module»

Mcu\_Init()

Mcu\_InitClock()

Mcu\_InitRamSection()

Mcu\_GetPllStatus(Mcu\_PllStatusType)

Mcu\_GetPllStatus()

Mcu\_DistributePllClock(Std\_ReturnType)

Mcu\_DistributePllClock()

Mcu\_InitRamSection()

**Figure 3: Sequence Diagram – MCU Initialisation**

The order of services is just an example and might differ depending on the user. Mcu\_Init shall be executed first after power-up. The user takes care that the PLL is

Mcu

37 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

User «module»

Mcu\_GetResetReason(Mcu\_ResetType)

Mcu\_GetResetReason()

**Figure 7: Sequence Diagram – MCU\_GetResetReason**

User «module»

The function is performed synchronously

Mcu\_GetResetRawValue()

**Figure 8: Sequence Diagram – Mcu\_GetResetRawValue**

Mcu\_GetResetRawValue(Mcu\_RawResetType) :

Mcu\_RawResetType

performed synchronously

The function is Mcu

<span id="page-36-0"></span>**9.2 Mcu\_GetResetReason**

<span id="page-36-1"></span>**9.3 Mcu\_GetResetRawValue**

Mcu

Hardware reset()

38 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-37-0"></span>**9.4 Mcu\_PerformReset**

User «module»

Mcu\_PerformReset()

**Figure 9: Sequence Diagram – Mcu\_PerformReset**

The function is performed synchronously

39 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

McuGeneralConfiguration 1 This container contains the configuration (parameters) of the MCU driver.

McuModuleConfiguration 1 This container contains the configuration (parameters) of the MCU driver McuPublishedInformation 1 Container holding all MCU specific published information parameters

<span id="page-38-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

*SWS Item* **ECUC\_Mcu\_00189 :** 

*Module Name Mcu*

*Post-Build Variant Support* true

*Included Containers* 

*SWS\_BSWGeneral.*

function.⌋ ()

<span id="page-38-3"></span>**10.2.1 Mcu**

MCU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1d](#page-38-1)escribes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-38-1) in the specification to guarantee comprehension.

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Mcu\_00126]:** ⌈ The initialization function of this module shall always have a pointer as a parameter, even though for VARIANT-PRE-COMPILE no configuration set shall be given. Instead a NULL pointer shall be passed to the initialization

<span id="page-38-1"></span>Chapter 10.3 specifies published information of the module MCU.

<span id="page-38-2"></span>**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-17-0) and Chapter [8.](#page-21-0)

*Module Description* Configuration of the Mcu (Microcontroller Unit) module.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

40 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description* If this parameter is set to FALSE, the clock initialization has to be disabled

<span id="page-39-0"></span>**10.2.2 McuGeneralConfiguration**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* McuInitClock

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Mcu\_00118 :**  *Container Name* McuGeneralConfiguration

*SWS Item* **ECUC\_Mcu\_00166 :**  *Name* McuDevErrorDetect *Parent Container* McuGeneralConfiguration

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Mcu\_00181 :**  *Name* McuGetRamStateApi *Parent Container* McuGeneralConfiguration

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Mcu\_00182 :** 

*Parent Container* McuGeneralConfiguration

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Mcu\_00180 :** 

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container contains the configuration (parameters) of the MCU driver.

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable/disable the API Mcu\_GetRamState.

<span id="page-39-1"></span>*Link time* -- *Post-build time* --

used to disable the Api).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-39-2"></span>*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

(e.g. If the H/W does not support the functionality, this parameter can be

from the MCU driver. This concept applies when there are some write once clock registers and a bootloader is present. If this parameter is set to TRUE, the MCU driver is responsible of the clock initialization.

41 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description* This container contains the configuration (parameters) of the MCU driver

*Name* McuNoPll

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-40-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

**10.2.3 McuModuleConfiguration**

*SWS Item* **ECUC\_Mcu\_00170 :** 

*SWS Item* **ECUC\_Mcu\_00119 :**  *Container Name* McuModuleConfiguration

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* McuGeneralConfiguration

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Mcu\_00167 :**  *Name* McuPerformResetApi *Parent Container* McuGeneralConfiguration

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Mcu\_00168 :**  *Name* McuVersionInfoApi *Parent Container* McuGeneralConfiguration

*Type* EcucBooleanParamDef

*Description* This parameter shall be set True, if the H/W does not have a PLL or the

parameters has to be set False

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the use of the function

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the API to read out the modules

Mcu\_PerformReset()

*Value Configuration Class Pre-compile time* X All Variants

version information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

PLL circuitry is enabled after the power on without S/W intervention. In this case MCU\_DistributePllClock has to be disabled and MCU\_GetPllStatus

has to return MCU\_PLL\_STATUS\_UNDEFINED. Otherwise this

42 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description* This parameter relates to the MCU specific reset configuration. This

*Name* McuClockSrcFailureNotification *Parent Container* McuModuleConfiguration

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Mcu\_00171 :**  *Name* McuNumberOfMcuModes *Parent Container* McuModuleConfiguration

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Mcu\_00172 :**  *Name* McuRamSectors

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Mcu\_00173 :**  *Name* McuResetSetting

*Type* EcucIntegerParamDef

*Parent Container* McuModuleConfiguration

*Parent Container* McuModuleConfiguration

the MCU.

*Range* DISABLED --

MCU.

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* Enables/Disables clock failure notification. In case this feature is not supported by

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

calculationFormula = Number of configured McuModeSettingConf

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

applies to the function Mcu\_PerformReset, which performs a

microcontroller reset using the hardware feature of the microcontroller.

calculationFormula = Number of configured McuRamSectorSettingConf

*Description* This parameter shall represent the number of Modes available for the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter shall represent the number of RAM sectors available for

HW the setting should be disabled.

ENABLED --

*Link time* --

This container contains the configuration (parameters) for the Clock settings of the MCU. Please see MCU031 for more

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

This container contains the configuration (parameters) for the Mode setting of the MCU. Please see MCU035 for more

This container contains the configuration (parameters) for the RAM Sector setting. Please see MCU030 for more information

information on the MCU clock settings.

information on the MCU mode settings.

This container contains the configuration (parameters) for the Clock settings of the MCU. Please see MCU031 for more information on the

on RAM sec-tor settings.

43 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description* The Id of this McuClockSettingConfig to be used as argument for the API

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

references.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

0..1

MCU clock settings.

call "Mcu\_InitClock".

*Value Configuration Class Pre-compile time* X All Variants

*Range* 1 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

McuClockSettingConfig 1..\*

McuModeSettingConf 1..\*

McuRamSectorSettingConf 0..\*

<span id="page-42-0"></span>**10.2.4 McuClockSettingConfig**

*SWS Item* **ECUC\_Mcu\_00124 :**  *Container Name* McuClockSettingConfig

*SWS Item* **ECUC\_Mcu\_00183 :**  *Name* McuClockSettingId *Parent Container* McuClockSettingConfig

McuDemEventParameterRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

s

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

This container defines a reference point in the Mcu Clock tree. It defines the frequency which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only one frequency is used), there is one

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

This container contains the configuration (parameters) for the Mode setting of the MCU. Please see MCU035 for more information on the MCU mode

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

frequency to be defined.

error occurs. The EventId is taken from the referenced

44 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

**10.2.6 McuModeSettingConf**

*SWS Item* **ECUC\_Mcu\_00123 :**  *Container Name* McuModeSettingConf

*SWS Item* **ECUC\_Mcu\_00176 :** 

*Parent Container* McuModeSettingConf

*Name* McuMode

settings.

*Multiplicity Configuration* 

<span id="page-43-1"></span>*No Included Containers* 

*Configuration Parameters* 

*Description* 

*Post-Build Variant* 

*Class* 

McuClockReferencePoint 1..\*

<span id="page-43-0"></span>**10.2.5 McuDemEventParameterRefs**

*SWS Item* **ECUC\_Mcu\_00187 :** 

*SWS Item* **ECUC\_Mcu\_00188 :**  *Name* MCU\_E\_CLOCK\_FAILURE *Parent Container* McuDemEventParameterRefs

*Container Name* McuDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

dependency: Dem

*Description* Reference to configured DEM event to report "Clock source failure".

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

45 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

*Description* The parameter represents the MCU Mode settings.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This container contains the configuration (parameters) for the RAM Sector

*Description* This parameter shall represent the Data pre-setting to be initialized

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter shall represent the MCU RAM section base address

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter represents the MCU RAM Section size in bytes.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

setting. Please see MCU030 for more information on RAM sec-tor settings.

*Link time* -- *Post-build time* --

*Multiplicity* 1

<span id="page-44-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

**10.2.7 McuRamSectorSettingConf**

*SWS Item* **ECUC\_Mcu\_00120 :**  *Container Name* McuRamSectorSettingConf

*SWS Item* **ECUC\_Mcu\_00177 :**  *Name* McuRamDefaultValue *Parent Container* McuRamSectorSettingConf

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Mcu\_00178 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Mcu\_00179 :**  *Name* McuRamSectionSize *Parent Container* McuRamSectorSettingConf

*Name* McuRamSectionBaseAddress *Parent Container* McuRamSectorSettingConf

46 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

used), there is one frequency to be defined.

McuClockReferencePoint container. It shall be given in Hz.

*Post-build time* X VARIANT-POST-BUILD

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* 8 *Post-Build Variant Value* true

<span id="page-45-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Description* 

*Scope / Dependency* scope: local

**10.2.8 McuClockReferencePoint**

*SWS Item* **ECUC\_Mcu\_00174 :**  *Container Name* McuClockReferencePoint

*SWS Item* **ECUC\_Mcu\_00175 :** 

*Type* EcucFloatParamDef

*Parent Container* McuClockReferencePoint

*Name* McuClockReferencePointFrequency

*Description* This is the frequency for the specific instance of the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Mcu\_00190 :**  *Name* McuRamSectionWriteSize *Parent Container* McuRamSectorSettingConf

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

into RAM at once.

*Description* This parameter shall define the size in bytes of data which can be written

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

This container defines a reference point in the Mcu Clock tree. It defines the frequency which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only one frequency is

This container contains the configuration for the different type

of reset reason that can be retrieved from

reason that can be retrieved from Mcu\_GetResetReason Api.

This parameter is referenced by the parameter EcuMResetReason in the

Mcu\_GetResetReason Api.

47 of 47 Document ID 031: AUTOSAR\_SWS\_MCUDriver - AUTOSAR confidential -

<span id="page-46-0"></span>**10.2.9 McuPublishedInformation**

McuResetReasonConf 1..\*

<span id="page-46-1"></span>**10.2.10 McuResetReasonConf**

*SWS Item* **ECUC\_Mcu\_00185 :**  *Container Name* McuResetReasonConf

*SWS Item* **ECUC\_Mcu\_00186 :**  *Name* McuResetReason *Parent Container* McuResetReasonConf

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

<span id="page-46-2"></span>*No Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

**10.3 Published Information**

*Included Containers*

*SWS Item* **ECUC\_Mcu\_00184 :**  *Container Name* McuPublishedInformation

*Container Name Multiplicity Scope / Dependency* 

*Description* Container holding all MCU specific published information parameters

*Description* This container contains the configuration for the different type of reset

*Description* The parameter represents the different type of reset that a Micro supports.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

ECU State manager module.

*Value Configuration Class Published Information* X All Variants