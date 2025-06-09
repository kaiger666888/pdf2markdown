Cleaned up unresolved references in

Cleaned up unresolved references in

SWS\_Mcu\_00054, SWS\_Mcu\_00035,

Cleaned up unresolved references in

Enum and Error related modifications

Changed Document Status from Final

Introduced new configuration parameter

 Debugging support was removed Introduced support for Multicore

– McuRamSectionWriteSize Changed reentrancy of API Mcu\_SetMode to Reentrant

 Removed DRAFT status of items introduced for Multicore support

 Removed duplicated chapters McuGeneralConfiguration and

McuClockSettingConfig

Removed SWS\_Mcu\_00131,

SWS\_Mcu\_00030 and SWS\_Mcu\_00031

1 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Document Change History**

**Document Title** Specification of MCU Driver

traceability.

traceability.

traceability

Editorial Changes

to published

distribution

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2023-11-23 R23-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 31

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

Removed chapter "Variants"

and extension Incorporation

Removed requirements for NULL

pointer checking as redundant with

Specified pass/fail criteria for extended

Requirement Traceability Table revised

Mcu\_GetResetRawValue return the same value if called multiple times

Correction of requirement tag

Mcu\_GetResetReason and

 RAM sector multiplicity corrected McuClockSettingId and McuMode

Removed chapter(s) on change

Scope Fields in all configuration

ECU impact several modules

 Split Production Errors in "Pure" Production Errors and Extended

Mcu\_SetMode assumes that all

interrupts are disabled prior the call

SWS General Release

split for each BSW

Production Errors

 Changed signature of Api Mcu\_DistributePllClock

Adaptation of the Document due to the

parameters (chapter 10) changed as Local -> impact only this module or

Autosar Memory mapping abstraction

traceability

parameters

BSW General.

(Mcu\_00146)

range corrected Editorial changes

documentation

production errors

Cleaned up unresolved references in

Minor change regarding DET renaming

 Clarifications regarding configuration class of symbolicNameValue

2 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

 Corrected SWS\_Mcu\_00210 Removed SWS\_Mcu\_00225.

Debugging Concept inserted.

to enable/disable PLL Apis. Introduction of a new container to

Controller support. Legal disclaimer revised

Legal disclaimer revised

Table formatting corrected

 Wakeup concept clarified (resulted in removal of wakeup functionality and sequence diagrams in the MCU SWS). As per the concept agreed within the

Dem\_ReportErrorEvent() removed.

Document meta information extended

Startup / Wakeup Taskforce.

Technical Office Improvements:

Re-wording of requirements for

Small layout adaptations made

wording improvements.

Obsolete function

clarification

SWS\_Mcu\_00011 Added Chapter 12

them atomic.

SRS R4.0)

Rephrased SWS\_Mcu\_00125 and

Lots requirements rephrased to make

 Insertion of a new service (Api) to read the Status after the reset. (Affected also

Insertion new configuration parameters

publish all the different resets that Micro

3 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

\_Ref158095428 \r \h : Inclusion of new

 Sections REF \_Ref158095455 \r \h , REF \_Ref158095460 \r \h , REF \_Ref158095466 \r \h : Removal of

'const' from API type definition. Section REF \_Ref158095487 \r \h , REF \_Ref158095489 \r \h ,10.2.5:

Description detail amended

Default value (0x0) for

McuPerformResetApi.

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Section10.2.2: Introduction of pre-

 Section 10.2.3: Multiplicity of subcontainer Mcu Clock Setting Configuration changed to 1.

Document structure adapted to

Major changes in chapter 10

Other changes see chapter 11

Initial Release

common Release 2.0 SWS Template.

Structure of document changed partly

Section REF \_Ref158095487 \r \h :

MCU\_POWER\_ON\_RESET removed. Section REF \_Ref158095530 \r \h : Description updated to include

reference to new pre-processor switch

processor switch McuPerformResetApi

4 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Document Change History**

Update to section REF

file structure

**Date Release Changed by Change Description**

Administration

2007-11-28 2.1.14 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

5 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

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

8 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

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

9 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

DEM Diagnostic Event Manager DET Default Error Tracer

SFR Special Function Register (MCU register)

**Table 1: Acronyms and Abbreviations**

*Abbreviation / Acronym:*

uC Microcontroller MCU Micro Controller Unit

10 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_CP\_TR\_BSWModuleList.pdf

AUTOSAR\_CP\_SRS\_BSWGeneral.pdf

[4] Specification of Default Error Tracer,

[5] Specification of ECU Configuration,

[7] Specification of ECU State Manager,

[8] General Requirements on SPAL,

[9] Requirements on MCU driver,

<span id="page-9-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

AUTOSAR\_CP\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_CP\_TPS\_ECUConfiguration.pdf

AUTOSAR\_CP\_SWS\_ECUStateManager.pdf

AUTOSAR\_CP\_SWS\_ DiagnosticEventManager.pdf

[6] Specification of Diagnostic Event Manager,

AUTOSAR\_CP\_SRS\_SPALGeneral.pdf

AUTOSAR\_CP\_SRS\_MCUDriver.pdf

AUTOSAR\_CP\_SWS\_StandardTypes.pdf

AUTOSAR\_CP\_SWS\_BSWGeneral.pdf

[11] Basic Software Module Description Template,

<span id="page-9-3"></span>[12] General Specification of Basic Software Modules

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate.pdf

[10] Specification of Standard Types,

<span id="page-9-1"></span>**3.1 Input documents** 

11 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for MCU Driver.

required specification for MCU Driver.

12 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-11-0"></span>**4 Constraints and assumptions**

mandatory within AUTOSAR standardization.

<span id="page-11-2"></span>This is to be handled by the upper layer.

**4.2 Applicability to car domains**

In general the activation and configuration of MCU reduced power mode is not

Enabling/disabling of the ECU or uC power supply is not the task of the MCU driver.

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions

13 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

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

14 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

The settings of the different memories shall be provided to the start-up code as

In the start-up code a default initialization of the MCU clock system shall be

The start-up code shall enable protection mechanisms for special function registers

The start-up code shall initialize all necessary write once registers or registers common to several drivers where one write, rather than repeated writes, to the

The start-up code shall initialize a minimum amount of RAM in order to allow proper

Note: The start-up code is ECU and MCU dependant. Details of the specification

execution of the MCU driver services and the caller of these services.

**Note:** The code file structure shall not be defined within this specification.

<span id="page-13-0"></span>shall be described in the design specification of the MCU.

configuration parameters.

<span id="page-13-1"></span>**5.2 File structure**

.

**5.2.1 Code file structure**

(SFR's) if supported by the MCU.

register is required or highly desirable.

performed including global clock prescalers.

SWS\_Mcu\_00026

SWS\_Mcu\_00026

15 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-14-0"></span>**6 Requirements traceability**

module is called

**Requirement Description Satisfied by** BSW13701 - SWS\_Mcu\_00207

SRS\_BSW\_00327 Error values naming convention SWS\_Mcu\_00012 SRS\_BSW\_00337 Classification of development errors SWS\_Mcu\_00012

shall be initialized with value 0 before any APIs of the BSW

SRS\_BSW\_00101 The Basic Software Module shall be able to initialize variables and hardware in a separate initialization function

SRS\_BSW\_00406 A static status variable denoting if a BSW module is initialized

16 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**[SWS\_Mcu\_00164]:** ⌈The MCU module shall provide a service to activate MCU

The MCU driver provides MCU services for Clock and RAM initialization. In the MCU configuration set, the MCU specific settings for the Clock (i.e. PLL setting) and RAM

**[SWS\_Mcu\_00055]:** ⌈The MCU module shall provide a service to provide software

**[SWS\_Mcu\_00052]:** ⌈The MCU module shall provide services to get the reset

Note: In an ECU, there are several sources which can cause a reset. Depending on the reset reason, several application scenarios might be necessary after re-

**[SWS\_Mcu\_00248]:** ⌈Mcu shall provide a service to enable and set the MCU clock.

(i.e. Cpu clock, Peripheral Clock, Prescalers, Multipliers have to be configured

Note: All the available peripheral clocks have to be made available to the other

BSW modules via the McuClockReferencePoint container.

Note: Only an authorized user shall be able to call this reset service function.

reason of the last reset if the hardware supports such a feature.⌋()

<span id="page-15-0"></span>**7 Functional specification**

**7.1.1 Background and Rationale**

triggering of a hardware reset.⌋()

initialization of the MCU.

**7.1.2.3 MCU Mode service**

reduced power modes.⌋()

**7.1.2.2 Clock**

in the MCU)⌋()

<span id="page-15-3"></span>(i.e. section base address and size) shall be configured.

<span id="page-15-2"></span><span id="page-15-1"></span>**7.1 General Behavior**

**7.1.2 Requirements** 

**7.1.2.1 Reset**

17 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Type of error Related error code Error value*

API service called with wrong parameter MCU\_E\_PARAM\_CONFIG 0x0A

The service, which activates the reduced power mode, shall allow access to power

**[SWS\_Mcu\_00165]:** ⌈ The number of modes and the configuration is MCU

Note: The activation of MCU reduced power modes might influence the PLL, the internal oscillator, the CPU clock, uC peripheral clock and the power supply for core

In typical operation, MCU reduced power mode will be entered and exited frequently during ECU runtime. In this case, wake-up is performed when it is activated in one of

The upper layer is responsible for activating MCU normal operation (condition before

For some MCU mode configuration, the MCU is able to wake up only via hardware

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-16-2"></span>**[SWS\_Mcu\_00051]:** ⌈The MCU driver follows the standardized AUTOSAR concept to report production errors. The provided callback routines are specified in the

**[SWS\_Mcu\_00226]:** ⌈Production Errors shall not be used as the return value of the

execution of MCU power mode) or to switch off uC power supply.

Diagnostic Event Manager (DEM) specification (see 6).⌋()

dependent and shall be configured in the configuration set of the MCU module.⌋()

modes available in the uC hardware.

and peripherals.

the MCAL modules.

<span id="page-16-0"></span>**7.2 Error classification**

may occur in BSW modules.

<span id="page-16-1"></span>called function.⌋()

**[SWS\_Mcu\_00012]**⌈

**7.2.1 Development Errors**

the respective subsections below.

reset.

18 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

source failure error occurs, the error code MCU\_E\_CLOCK\_FAILURE

*Long Description:* If clock failure notification is enabled in the configuration set and a clock

**[SWS\_Mcu\_00053]:** ⌈If clock failure notification is enabled in the configuration set and a clock source failure error occurs, the error code MCU\_E\_CLOCK\_FAILURE shall

If the clock failure is detected with other HW mechanisms e.g., the generation of a trap, this notification shall be disabled and the failure reporting shall be done outside

DEM

API service called with wrong parameter MCU\_E\_PARAM\_CLOCK 0x0B

API service called with wrong parameter MCU\_E\_PARAM\_MODE 0x0C

API service called with wrong parameter MCU\_E\_PARAM\_RAMSECTION 0x0D

API service called with wrong parameter MCU\_E\_PLL\_NOT\_LOCKED 0x0E

API service called with wrong parameter MCU\_E\_UNINIT 0x0F

API service called with wrong parameter MCU\_E\_PARAM\_POINTER 0x10

API service called with wrong parameter MCU\_E\_INIT\_FAILED 0x11

<span id="page-17-0"></span>⌋(SRS\_BSW\_00327, SRS\_BSW\_00337)

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-17-1"></span>There are no runtime errors.

<span id="page-17-2"></span>There are no transient faults.

**7.2.4 Production Errors**

the MCU driver.

<span id="page-17-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

be reported. (See also [SWS\\_Mcu\\_00051\)](#page-16-2).⌋()

**7.2.5.1 MCU\_E\_CLOCK\_FAILURE**

*Short Description:* Clock source failure.

*Error Name:* MCU\_E\_CLOCK\_FAILURE

**Type or error Related error code Value**

Clock source failure MCU\_E\_CLOCK\_FAILURE Assigned by

19 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

shall be reported.

Pass See SWS\_Mcu\_00258. *Secondary Parameters:* The condition under which the FAIL or PASS detection is active:

[SWS\_Mcu\_00257]⌈Fail criteria for MCU\_E\_CLOCK\_FAILURE: a clock source

[SWS\_Mcu\_00258]⌈Pass criteria for MCU\_E\_CLOCK\_FAILURE: no clock source

Clock failure notification is enabled in the configuration set.

*Detection Criteria:* Fail See SWS\_Mcu\_00257.

*Time Required:* Not applicable. *Monitor Frequency* continous

failure occurs⌋()

failure occurs⌋()

20 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Comment* A structure to hold the MCU driver configuration.

*Description* A pointer to such a structure is provided to the MCU initialization routines for

<span id="page-19-0"></span>**8 API specification**

<span id="page-19-1"></span>**8.1 Imported types** 

**8.2 Type definitions**

<span id="page-19-3"></span>**8.2.1 Mcu\_ConfigType**

*Name* Mcu\_ConfigType

Hardware dependent structure

*Type* --

configuration.

**[SWS\_Mcu\_00249]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*via* Mcu.h

**[SWS\_Mcu\_00152]**⌈

Dem

Std

<span id="page-19-2"></span>⌋()

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

21 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**[SWS\_Mcu\_00232]:** ⌈The type Mcu\_ClockType defines the identification (ID) for

*Description* Specifies the identification (ID) for a clock setting, which is configured in the

The range is dependent on the number of different clock settings provided in the configuration structure. The type shall be chosen depending on MCU platform for best performance.

MCU\_PLL\_LOCKED 0x00 PLL is locked

*Description* This is a status value returned by the function Mcu\_GetPllStatus of the MCU module.

**[SWS\_Mcu\_00230]:** ⌈The type Mcu\_PllStatusType is the type of the return value

**[SWS\_Mcu\_00231]**: ⌈The type of Mcu\_PllStatusType is an enumeration with the

MCU\_PLL\_UNLOCKED 0x01 PLL is unlocked

MCU\_PLL\_STATUS\_UNDEFINED 0x02 PLL Status is unknown

<span id="page-20-0"></span>**8.2.2 Mcu\_PllStatusType**

*Kind* Enumeration

*Name* Mcu\_PllStatusType

of the function Mcu\_GetPllStatus.⌋()

<span id="page-20-1"></span>MCU\_PLL\_STATUS\_UNDEFINED.⌋()

**8.2.3 Mcu\_ClockType**

*Name* Mcu\_ClockType

*Range* 0..<number of

clock settings>- 1

configuration structure

**[SWS\_Mcu\_00251]**⌈

*Kind* Type

*from* uint

*Derived* 

*Available* 

⌋()

*via* Mcu.h

following values: MCU\_PLL\_LOCKED, MCU\_PLL\_UNLOCKED,

--

clock setting configured via the configuration structure.⌋()

**[SWS\_Mcu\_00250]**⌈

*Available via* Mcu.h

*Range*

⌋()

22 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Description* This type specifies the reset reason in raw register format read from a reset status

for best performance.

The type shall be chosen depending on MCU platform

**[SWS\_Mcu\_00233]**: ⌈The type shall be uint8, uint16 or uint32, depending on uC

MCU\_POWER\_ON\_RESET 0x00 Power On Reset (default)

MCU\_SW\_RESET 0x02 Software Reset

required that all reset types are supported by hardware.

MCU\_RESET\_UNDEFINED 0x03 Reset is undefined

*Description* This is the type of the reset enumerator containing the subset of reset types. It is not

**[SWS\_Mcu\_00234]**: ⌈The type Mcu\_ResetType, represents the different reset that

**[SWS\_Mcu\_00134]:** ⌈ The MCU module shall provide at least the values MCU\_POWER\_ON\_RESET and MCU\_RESET\_UNDEFINED for the enumeration

<span id="page-21-1"></span>Note: Additional reset types of Mcu\_ResetType may be added depending on MCU.

MCU\_WATCHDOG\_RESET 0x01 Internal Watchdog Timer Reset

<span id="page-21-0"></span>platform.⌋()

*Range*

*Available* 

⌋()

*via* Mcu.h

Mcu\_ResetType.⌋()

**[SWS\_Mcu\_00253]**⌈

*Kind* Type

*from* uint

*Derived* 

a specified MCU can have.⌋()

**8.2.5 Mcu\_RawResetType**

*Name* Mcu\_RawResetType

*Range* MCU dependent

register.

register value --

**8.2.4 Mcu\_ResetType**

*Name* Mcu\_ResetType

*Kind* Enumeration

**[SWS\_Mcu\_00252]**⌈

23 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**[SWS\_Mcu\_00235]:** ⌈The type Mcu\_RawResetType specifies the reset reason in

*Description* This type specifies the identification (ID) for a MCU mode, which is configured in the

**[SWS\_Mcu\_00237]**: ⌈The Mcu\_ModeType specifies the identification (ID) for a MCU

The range is dependent on the number of MCU modes provided in the configuration structure. The type shall be chosen depending on MCU platform for best performance.

The range is dependent on the number of RAM sections provided in the configuration structure. The type shall be

**[SWS\_Mcu\_00236]:** ⌈The type shall be uint8, uint16 or uint32 based on best

raw register format, read from a reset status register.⌋()

*Available* 

⌋()

*via* Mcu.h

<span id="page-22-0"></span>performance.⌋()

**8.2.6 Mcu\_ModeType**

*Name* Mcu\_ModeType

*Range* 0..<number of

**8.2.7 Mcu\_RamSectionType**

*Name* Mcu\_RamSectionType

RAM sections>-1

**[SWS\_Mcu\_00255]**⌈

*Kind* Type

*from* uint

*Range* 0..< number of

*Derived* 

MCU modes>-1

configuration structure.

mode, configured via configuration structure.⌋()

--

<span id="page-22-1"></span>**[SWS\_Mcu\_00238]:** ⌈The type shall be uint8, uint16 or uint32.⌋()

--

**[SWS\_Mcu\_00254]**⌈

*Kind* Type

*from* uint

*Derived* 

*Available* 

⌋()

*via* Mcu.h

chosen depending on MCU platform for best performance.

*Description* This type specifies the identification (ID) for a RAM section, which is configured in the

**[SWS\_Mcu\_00239]:** ⌈The Mcu\_RamSectionType specifies the identification (ID)

MCU\_RAMSTATE\_INVALID 0x00 Ram content is not valid or unknown

This is the Ram State data type returned by the function Mcu\_GetRamState of the Mcu module. It is not required that all RAM state types are supported by the

MCU\_RAMSTATE\_VALID 0x01 Ram content is valid:

(default).

**[SWS\_Mcu\_00240]:** ⌈The type shall be uint8, uint16 or uint32, based on best

for a RAM section, configured via the configuration structure.⌋()

configuration structure.

*Available* 

⌋()

*via* Mcu.h

performance.⌋()

<span id="page-23-0"></span>**8.2.8 Mcu\_RamStateType**

*Name* Mcu\_RamStateType

hardware.

**8.3 Function definitions**

*Service Name* Mcu\_Init

<span id="page-23-2"></span>This is a list of functions provided for upper layer modules.

)

void Mcu\_Init (

**[SWS\_Mcu\_00256]**⌈

*Range*

*Description*

*Available* 

<span id="page-23-1"></span>⌋()

*via* Mcu.h

**8.3.1 Mcu\_Init**

*Syntax*

**[SWS\_Mcu\_00153]**⌈

*Kind* Enumeration

24 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

const Mcu\_ConfigType\* ConfigPtr

25 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Note: The term 'Hardware Module' refers to internal modules of the MCU and not to

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Mcu.h

Mcu\_InitRamSection.

a BSW module.

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* ConfigPtr Pointer to MCU driver configuration set.

**[SWS\_Mcu\_00026]:** ⌈The function Mcu\_Init shall initialize the MCU module, i.e. make the configuration settings for power down, clock and RAM sections visible

Note: After the execution of the function Mcu\_Init, the configuration data are accessible and can be used by the MCU module functions as, e.g.,

The MCU module's implementer shall apply the following rules regarding initialization

1. **[SWS\_Mcu\_00116]:** ⌈ If the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for

2. **[SWS\_Mcu\_00244]**: ⌈If the register can affect several hardware modules and

3. **[SWS\_Mcu\_00245]**: ⌈If the register can affect several hardware modules and

4. **[SWS\_Mcu\_00246]:** ⌈ One-time writable registers that require initialisation

5. **[SWS\_Mcu\_00247]**: ⌈ All other registers not mentioned before shall be

if it is an I/O register, it shall be initialised by the PORT driver.⌋()

if it is not an I/O register, it shall be initialised by this MCU driver.⌋()

directly after reset shall be initialised by the startup code.⌋()

*Description* This service initializes the MCU driver.

within the MCU module.⌋( SRS\_BSW\_00101, SRS\_BSW\_00406)

of controller registers within the function Mcu\_Init:

initializing the register.⌋()

initialised by the start-up code.⌋()

26 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Mcu\_ClockType ClockSetting

<span id="page-25-0"></span>**8.3.2 Mcu\_InitRamSection**

*Service Name* Mcu\_InitRamSection

)

Std\_ReturnType Mcu\_InitRamSection ( Mcu\_RamSectionType RamSection

*Parameters (in)* RamSection Selects RAM memory section provided in configuration set

parameter error

**[SWS\_Mcu\_00011]:** ⌈The function Mcu\_InitRamSection shall fill the memory

McuRamSectionBaseAddress + McuRamSectionSize-1 with the byte-value contained in McuRamDefaultValue and by writing at once a number of bytes defined by McuRamSectionWriteSize, where McuRamSectionBaseAddress, McuRamSectionSize, McuRamDefaultValue and McuRamSectionWriteSize

E\_OK: command has been accepted

E\_NOT\_OK: command has not been accepted e.g. due to

**[SWS\_Mcu\_00154]**⌈

*Service ID [hex]* 0x01

*(inout)* None

*Parameters (out)* None

*Available via* Mcu.h

<span id="page-25-1"></span>function Mcu\_Init.⌋()

**8.3.3 Mcu\_InitClock**

**[SWS\_Mcu\_00155]**⌈

*Service Name* Mcu\_InitClock

*Syntax* Std\_ReturnType Mcu\_InitClock (

*Return value* Std\_Return-

Type

*Description* This service initializes the RAM section wise.

from address McuRamSectionBaseAddress up to address

are the values of the configuration parameters for each RamSection.⌋

**[SWS\_Mcu\_00136]:** ⌈The MCU module's environment shall call the function

Mcu\_InitRamSection only after the MCU module has been initialized using the

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋()

()

E\_NOT\_OK: Command has not been accepted

27 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

)

*Parameters (in)* ClockSetting Clock setting

*Return value* Std\_ReturnType E\_OK: Command has been accepted

*Description* This service initializes the PLL and other MCU specific clock options.

**[SWS\_Mcu\_00137]:** ⌈The function Mcu\_InitClock shall initialize the PLL and other MCU specific clock options. The clock configuration parameters are provided

**[SWS\_Mcu\_00138]:** ⌈The function Mcu\_InitClock shall start the PLL lock

procedure (if PLL shall be initialized) and shall return without waiting until the PLL is

**[SWS\_Mcu\_00139]:** ⌈The MCU module's environment shall only call the function Mcu\_InitClock after the MCU module has been initialized using the function

**[SWS\_Mcu\_00210]:** ⌈The function Mcu\_InitClock shall be disabled if the

former parameter is set to TRUE (see also [\[ECUC\\_Mcu\\_00118\]](#page-40-1)).⌋()

*Syntax* Std\_ReturnType Mcu\_DistributePllClock (

parameter McuInitClock is set to FALSE. Instead this function is available if the

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mcu.h

via the configuration structure.⌋()

<span id="page-26-0"></span>**8.3.4 Mcu\_DistributePllClock**

*Service Name* Mcu\_DistributePllClock

void

**[SWS\_Mcu\_00156]**⌈

⌋()

locked.⌋()

Mcu\_Init.⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

E\_NOT\_OK: Command has not been accepted

28 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

)

*Return value* Std\_ReturnType E\_OK: Command has been accepted

*Description* This service activates the PLL clock to the MCU clock distribution.

**[SWS\_Mcu\_00140]:** ⌈The function Mcu\_DistributePllClock shall activate the

**[SWS\_Mcu\_00141]:** ⌈The function Mcu\_DistributePllClock shall remove the

current clock source (for example internal oscillator clock) from MCU clock

Mcu\_DistributePllClock after the status of the PLL has been detected as

**[SWS\_Mcu\_00056]:** ⌈The function Mcu\_DistributePllClock shall return

without affecting the MCU hardware if the PLL clock has been automatically activated

**[SWS\_Mcu\_00142]:** ⌈If the function Mcu\_DistributePllClock is called before

PLL has locked, this function shall return E\_NOT\_OK immediately, without any

**[SWS\_Mcu\_00205]:** ⌈The function Mcu\_DistributePllClock shall be available if the pre-compile parameter McuNoPll is set to FALSE.

Otherwise, this Api has to be disabled (see also [\[ECUC\\_Mcu\\_00180\]](#page-42-0)).⌋()

The MCU module's environment shall only call the function

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mcu.h

PLL clock to the MCU clock distribution.⌋()

locked by the function Mcu\_GetPllStatus.

⌋()

distribution.⌋()

by the MCU hardware.⌋()

further action.⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

29 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Mcu\_PllStatusType Mcu\_GetPllStatus (

<span id="page-28-0"></span>**8.3.5 Mcu\_GetPllStatus**

*Service ID [hex]* 0x04

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mcu.h

<span id="page-28-1"></span>TRUE (see also [\[ECUC\\_Mcu\\_00180\]](#page-42-0)).⌋()

*Service Name* Mcu\_GetResetReason

**8.3.6 Mcu\_GetResetReason**

**[SWS\_Mcu\_00158]**⌈

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Mcu\_GetPllStatus

void

*Return value* Mcu\_PllStatusType PLL Status

**[SWS\_Mcu\_00008]:** ⌈The function Mcu\_GetPllStatus shall return the lock status

MCU\_PLL\_STATUS\_UNDEFINED if this function is called prior to calling of the function

**[SWS\_Mcu\_00206]:** ⌈The function Mcu\_GetPllStatus shall also return MCU\_PLL\_STATUS\_UNDEFINED if the pre-compile parameter McuNoPll is set to

**[SWS\_Mcu\_00132]:** ⌈The function Mcu\_GetPllStatus shall return

*Description* This service provides the lock status of the PLL.

)

**[SWS\_Mcu\_00157]**⌈

*Syntax*

⌋()

of the PLL.⌋()

Mcu\_Init.⌋()

30 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

Mcu\_RawResetType Mcu\_GetResetRawValue (

Mcu\_ResetType Mcu\_GetResetReason (

*Return value* Mcu\_ResetType --

*Description* The service reads the reset type from the hardware, if supported.

**[SWS\_Mcu\_00005]:** ⌈The function Mcu\_GetResetReason shall read the reset

**[SWS\_Mcu\_00133]:** ⌈The function Mcu\_GetResetReason shall return MCU\_RESET\_UNDEFINED if this function is called prior to calling of the function

The User should ensure that the reset reason is cleared once it has been read out to

Note: In case of multiple calls to this function the return value should always be the

value from the function Mcu\_GetResetReason shall always be

Mcu\_Init, and if supported by the hardware.⌋()

reason from the hardware and return this reason if supported by the hardware. If the hardware does not support the hardware detection of the reset reason, the return

void

)

*Service ID [hex]* 0x05

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mcu.h

MCU\_POWER\_ON\_RESET.⌋()

avoid multiple reset reasons.

**8.3.7 Mcu\_GetResetRawValue**

*Service Name* Mcu\_GetResetRawValue

)

void

**[SWS\_Mcu\_00159]**⌈

*Service ID [hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

⌋()

<span id="page-29-0"></span>same.

*Syntax*

31 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Mcu.h

avoid multiple reset reasons.

**8.3.8 Mcu\_PerformReset**

*Service ID [hex]* 0x07

*Parameters (in)* None

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* Mcu\_PerformReset

**[SWS\_Mcu\_00160]**⌈

⌋()

()

<span id="page-30-0"></span>same.

*Syntax*

*Return value* Mcu\_RawResetType Reset raw value

function Mcu\_Init, and if supported by the hardware.⌋()

*Description* The service reads the reset type from the hardware register, if supported.

**[SWS\_Mcu\_00135]:** ⌈The function Mcu\_GetResetRawValue shall return an implementation specific value which does not correspond to a valid value of the reset status register and is not equal to 0 if this function is called prior to calling of the

**[SWS\_Mcu\_00006]:** ⌈The function Mcu\_GetResetRawValue shall read the reset raw value from the hardware register if the hardware supports this. If the hardware does not have a reset status register, the return value shall be 0x0.⌋

The User should ensure that the reset reason is cleared once it has been read out to

Note: In case of multiple calls to this function the return value should always be the

void Mcu\_PerformReset (

void

)

32 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Parameters (in)* McuMode Set different MCU power modes configured in the configuration set

*Parameters (out)* None

*Return value* None

*Available via* Mcu.h

which is configured in the configuration set.⌋()

⌋()

()

Mcu\_Init.⌋()

**8.3.9 Mcu\_SetMode**

**[SWS\_Mcu\_00161]**⌈

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Syntax*

*Service Name* Mcu\_SetMode

*Sync/Async* Synchronous

*Reentrancy* Reentrant

)

*Description* The service performs a microcontroller reset.

**[SWS\_Mcu\_00143]:** ⌈The function Mcu\_PerformReset shall perform a

microcontroller reset by using the hardware feature of the microcontroller.⌋

**[SWS\_Mcu\_00144]:** ⌈The function Mcu\_PerformReset shall perform the reset type

**[SWS\_Mcu\_00145]:** ⌈The MCU module's environment shall only call the function Mcu\_PerformReset after the MCU module has been initialized by the function

**[SWS\_Mcu\_00146]:** ⌈The function Mcu\_PerformReset is only available if the pre-

compile parameter McuPerformResetApi is set to TRUE. If set to FALSE, the

<span id="page-31-0"></span>function Mcu\_PerformReset is not applicable. (see Section 10.2.2).⌋()

void Mcu\_SetMode (

*Description* This service activates the MCU power modes.

Mcu\_ModeType McuMode

33 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Mcu\_00147]:** ⌈The function Mcu\_SetMode shall set the MCU power mode. In

case of CPU power down mode, the function Mcu\_SetMode returns after it has

**[SWS\_Mcu\_00148]:** ⌈The MCU module's environment shall only call the function

Note: The environment of the function Mcu\_SetMode has to ensure that the ECU is

Note: The API Mcu\_SetMode assumes that all interrupts are disabled prior the call of the API by the calling instance. The implementation has to take care that no wakeup interrupt event is lost. This could be achieved by a check whether pending wakeup interrupts already have occurred even if Mcu\_SetMode has not set the controller to

Mcu\_SetMode after the MCU module has been initialized by the function

void Mcu\_GetVersionInfo (

*Description* This service returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Available via* Mcu.h

performed a wake-up.⌋()

power down mode yet.

**[SWS\_Mcu\_00162]**⌈

*Service ID [hex]* 0x09

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Mcu.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

⌋()

<span id="page-32-0"></span>**8.3.10 Mcu\_GetVersionInfo**

*Service Name* Mcu\_GetVersionInfo

)

ready for reduced power mode activation.

Mcu\_Init.⌋()

⌋()

34 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

There are no callback notifications for the MCU driver. The callback notifications are

<span id="page-33-0"></span>**8.3.11 Mcu\_GetRamState**

*Service Name* Mcu\_GetRamState

)

void

supported)

Mcu\_RamStateType Mcu\_GetRamState (

*Return value* Mcu\_RamStateType Status of the Ram Content

*Description* This service provides the actual status of the microcontroller Ram. (if

after a reset. The function Mcu\_GetRamState can be used for this reason.

the MCU module has been already initialized using the function MCU\_Init.⌋

the former parameter is set to FALSE, this function shall be disabled

<span id="page-33-2"></span>implemented in another module (ICU driver and/or complex drivers).

<span id="page-33-1"></span>(e.g. the hardware does not support this functionality).⌋()

There are no scheduled functions within the MCU driver.

**8.4 Call-back Notifications**

**8.5 Scheduled Functions**

Note: Some microcontrollers offer the functionality to check if the Ram Status is valid

**[SWS\_Mcu\_00208]:** ⌈The MCU module's environment shall call this function only if

**[SWS\_Mcu\_00209]:** ⌈The function Mcu\_GetRamState shall be available to the user if the pre-compile parameter McuGetRamStateApi is set to TRUE. Instead, if

**[SWS\_Mcu\_00207]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Available via* Mcu.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

⌋(BSW13701)

()

35 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-34-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*Header* 

*File Description*

*API Function Header File Description*

**[SWS\_Mcu\_00166]**⌈

EventStatus Dem.h

of the module.

**[SWS\_Mcu\_00163]**⌈

**8.6.2 Optional Interfaces**

**8.7 API parameter checking**

function has a standard return type.⌋()

*API Function*

<span id="page-34-2"></span>⌋()

<span id="page-34-3"></span>⌋()

Dem\_Set-

<span id="page-34-1"></span>In this chapter all interfaces required from other modules are listed.

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/Dem EventParameter/DemEventReportingType} == STANDARD\_REPORTING)

This chapter defines all interfaces, which are required to fulfil an optional functionality

**[SWS\_Mcu\_00017]:** ⌈If the development error detection is enabled for the MCU module, the MCU functions shall check the following API parameters, report detected errors to the Default Error Tracer and reject with return value E\_NOT\_OK in case the

**[SWS\_Mcu\_00019]:** ⌈ClockSetting shall be within the settings defined in the

**[SWS\_Mcu\_00020]:** ⌈ McuMode shall be within the modes defined in the

configuration data structure. Related error value: MCU\_E\_PARAM\_CLOCK⌋()

configuration data structure. Related error value: MCU\_E\_PARAM\_MODE⌋()

**[SWS\_Mcu\_00021]:** ⌈RamSection shall be within the sections defined in the

configuration data structure. Related error value: MCU\_E\_PARAM\_RAMSECTION⌋()

Det\_ReportError Det.h Service to report development errors.

36 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**[SWS\_Mcu\_00122]:** ⌈A error shall be reported if the status of the PLL is detected as

not locked with the function Mcu\_DistributePllClock(). The DET error reporting shall be used. Related error value: MCU\_E\_PLL\_NOT\_LOCKED.⌋()

**[SWS\_Mcu\_00125]:** ⌈If development error detection is enabled and if any other

Mcu\_GetVersionInfo) of the MCU module is called before Mcu\_Init function,

the error code MCU\_E\_UNINIT shall be reported to the DET.⌋()

function (except

.

Mcu

37 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-36-0"></span>**9 Sequence diagrams**

<span id="page-36-1"></span>**9.1 Example Sequence for MCU initialization services**

Mcu\_Init(const Mcu\_ConfigType\*)

Mcu\_InitClock(Std\_ReturnType,

()

User «module»

Mcu\_Init ()

Mcu\_GetPllStatus(Mcu\_PllStatusType)

Mcu\_InitRamSection

Mcu\_InitClock

Mcu\_GetPllStatus

Mcu\_InitRamSection

**Figure 3: Sequence Diagram – MCU Initialisation**

The order of services is just an example and might differ depending on the user. Mcu\_Init shall be executed first after power-up. The user takes care that the PLL is

Mcu\_DistributePllClock

()

()

Mcu\_InitRamSection(Std\_ReturnType,

Mcu\_ClockType)

Mcu\_RamSectionType)

Mcu\_DistributePllClock (Std\_ReturnType)

()

Mcu\_InitRamSection(Std\_ReturnType,

()

Mcu\_RamSectionType)

locked by executing Mcu\_GetPllStatus.

Mcu

38 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

User «module»

Mcu\_GetResetReason(Mcu\_ResetType)

Mcu\_GetResetReason

**Figure 7: Sequence Diagram – MCU\_GetResetReason**

User «module»

The function is performed synchronously

Mcu\_GetResetRawValue

**Figure 8: Sequence Diagram – Mcu\_GetResetRawValue**

()

Mcu\_RawResetType

Mcu\_GetResetRawValue(Mcu\_RawResetType):

()

performed synchronously

The function is Mcu

<span id="page-37-0"></span>**9.2 Mcu\_GetResetReason**

<span id="page-37-1"></span>**9.3 Mcu\_GetResetRawValue**

Hardware reset

()

Mcu

39 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-38-0"></span>**9.4 Mcu\_PerformReset**

User «module»

Mcu\_PerformReset()

**Figure 9: Sequence Diagram – Mcu\_PerformReset**

The function is performed synchronously

40 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Description** Configuration of the Mcu (Microcontroller Unit) module.

<span id="page-39-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

*SWS\_BSWGeneral.*

function.⌋()

<span id="page-39-3"></span>is called in.⌋()

**10.2.1 Mcu**

MCU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1d](#page-39-1)escribes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-39-1) in the specification to guarantee comprehension.

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Mcu\_00126]:** ⌈The initialization function of this module shall always have a pointer as a parameter, even though for VARIANT-PRE-COMPILE no configuration set shall be given. Instead a NULL pointer shall be passed to the initialization

**[SWS\_Mcu\_00259]:** ⌈ The MCU Driver module shall reject configurations with

**[SWS\_Mcu\_CONSTR\_00001]:** ⌈ The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it

<span id="page-39-1"></span>Chapter 10.3 specifies published information of the module MCU.

<span id="page-39-2"></span>**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-15-0) and Chapter [8.](#page-19-0)

partition mappings which are not supported by the implementation. ⌋()

**SWS Item** [ECUC\_Mcu\_00189]

**Module Name** Mcu

**Post-Build Variant Support** true

This container contains the configuration (parameters) of the

This container contains the configuration (parameters) of the

Container holding all MCU specific published information

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

**Pre-compile time** X All Variants

41 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Link time** --

**Post-build time** --

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

MCU driver.

MCU driver

parameters

**Description** This container contains the configuration (parameters) of the MCU driver.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

Configuration <sup>1</sup>

Configuration <sup>1</sup>

Information <sup>1</sup>

**Parent Container** Mcu

**Configuration Parameters**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description**

<span id="page-40-0"></span>**10.2.2 McuGeneralConfiguration**

<span id="page-40-1"></span>**SWS Item** [ECUC\_Mcu\_00118]

**Container Name** McuGeneralConfiguration

**SWS Item** [ECUC\_Mcu\_00166]

**Parameter Name** McuDevErrorDetect

**Parent Container** McuGeneralConfiguration

**Type** EcucBooleanParamDef

McuGeneral-

McuModule-

McuPublished-

Pre-processor switch to enable/disable the API Mcu\_GetRamState. (e.g. If the H/W does not support the functionality, this parameter can be used to disable

**Pre-compile time** X All Variants

If this parameter is set to FALSE, the clock initialization has to be disabled from the MCU driver. This concept applies when there are some write once clock registers and a bootloader is present. If this parameter is set to TRUE, the MCU

**Link time** --

**Post-build time** --

driver is responsible of the clock initialization.

**Link time** --

**Post-build time** --

42 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_Mcu\_00181]

**Parameter Name** McuGetRamStateApi

**Description**

**Multiplicity** 1

**Default value** --

**Dependency** scope: local

**Name** McuInitClock

**SWS Item** [ECUC\_Mcu\_00182]

**Container** McuGeneralConfiguration

**Type** EcucBooleanParamDef

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Parameter** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** true

**Variant Value** false

**Dependency** scope: local

**Parent** 

**Configuration** 

**Parent Container** McuGeneralConfiguration

**Type** EcucBooleanParamDef

the Api).

This parameter shall be set True, if the H/W does not have a PLL or the PLL circuitry is enabled after the power on without S/W intervention. In this case MCU\_DistributePllClock has to be disabled and MCU\_GetPllStatus has to return MCU\_PLL\_STATUS\_UNDEFINED. Otherwise this parameters has to be set

**Pre-compile time** X All Variants

**Description** Pre-processor switch to enable / disable the use of the function Mcu\_

**Link time** --

**Post-build time** --

43 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

<span id="page-42-0"></span>**SWS Item** [ECUC\_Mcu\_00180]

**Container** McuGeneralConfiguration

False

**Type** EcucBooleanParamDef

**Name** McuNoPll

**Parameter** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** true

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_Mcu\_00167]

**Parameter Name** McuPerformResetApi

**Parent Container** McuGeneralConfiguration

**Type** EcucBooleanParamDef

PerformReset()

**Parent** 

44 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**SWS Item** [ECUC\_Mcu\_00168]

**Parameter Name** McuVersionInfoApi

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Multiplicity** true

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_Mcu\_00191]

**Parameter Name** McuEcucPartitionRef

**Parent Container** McuGeneralConfiguration

**Type** Reference to EcucPartition

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parent Container** McuGeneralConfiguration

**Type** EcucBooleanParamDef

version information.

**Description** Pre-processor switch to enable / disable the API to read out the modules

**Link time** --

**Post-build time** --

**Description** Maps the MCU driver to zero or multiple ECUC partition to make the driver API available in this partition.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

45 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Description** This container contains the configuration (parameters) for the Clock settings of the

**Description** The Id of this McuClockSettingConfig to be used as argument for the API

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

This container defines a reference point in the Mcu Clock tree. It defines the frequency which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only

one frequency is used), there is one frequency to be defined.

MCU. Please see MCU031 for more information on the MCU clock settings.

<span id="page-44-0"></span>**10.2.3 McuClockSettingConfig**

**SWS Item** [ECUC\_Mcu\_00124]

**Name** McuClockSettingConfig

**Container** McuModuleConfiguration

**SWS Item** [ECUC\_Mcu\_00183]

**Parameter Name** McuClockSettingId

**Parent Container** McuClockSettingConfig

call "Mcu\_InitClock".

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

1..\*

**Name Multiplicity Scope / Dependency**

**Post-Build Variant** 

**Value Configuration** 

**Included Containers**

**Container** 

McuClock-Reference-Point

**Class**

**Range** 0 .. 255

**Container** 

**Parent** 

46 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Description** This parameter shall represent the number of Modes available for the MCU.

<span id="page-45-0"></span>**10.2.4 McuModuleConfiguration**

**Parent Container** Mcu

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant** 

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Post-Build Variant** true

**Range** 1 .. 255

**Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mcu\_00171]

**Parameter Name** McuNumberOfMcuModes

**Parent Container** McuModuleConfiguration

**Type** EcucIntegerParamDef

**Range**

**Class**

**SWS Item** [ECUC\_Mcu\_00119]

**Container Name** McuModuleConfiguration

**SWS Item** [ECUC\_Mcu\_00170]

**Parameter Name** McuClockSrcFailureNotification

**Parent Container** McuModuleConfiguration

**Type** EcucEnumerationParamDef

**Description** This container contains the configuration (parameters) of the MCU driver

**Description** Enables/Disables clock failure notification. In case this feature is not supported by HW the setting should be disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

calculationFormula = Number of configured McuModeSettingConf

DISABLED --

ENABLED --

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This parameter shall represent the number of RAM sectors available for the

MCU. calculationFormula = Number of configured McuRamSectorSettingConf

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

This parameter relates to the MCU specific reset configuration. This applies to the function Mcu\_PerformReset, which performs a microcontroller reset using

**Link time** --

**Link time** --

47 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

the hardware feature of the microcontroller.

**Value**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_Mcu\_00172]

**Parent Container** McuModuleConfiguration

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Dependency** scope: local

**SWS Item** [ECUC\_Mcu\_00173]

**Parent Container** McuModuleConfiguration

**Type** EcucIntegerParamDef

**Parameter Name** McuResetSetting

**Parameter Name** McuRamSectors

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** --

**Post-Build Variant** false

**Configuration** 

48 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Description** Container for the references to DemEventParameter elements which shall be invoked

using the API Dem\_SetEventStatus in case the corresponding error occurs. The

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This container contains the configuration (parameters) for the Clock settings of the MCU. Please see MCU031 for more information on the

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

This container contains the configuration (parameters) for the Mode setting of the MCU. Please see MCU035 for more information on the

This container contains the configuration (parameters) for the RAM Sector setting. Please see MCU030 for more information on RAM sec-

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

MCU clock settings.

specific error references.

MCU mode settings.

tor settings.

**Multiplicity**

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Container** 

McuClock-

McuDem-Event-Parameter-Refs

McuMode-

McuRam-SectorSetting-

**Container** 

**Parent** 

Conf

SettingConf 1..\*

**Configuration** 

**Included Containers**

SettingConfig 1..\*

**Dependency** scope: local

0..1

0..\*

**SWS Item** [ECUC\_Mcu\_00187]

<span id="page-47-0"></span>**10.2.5 McuDemEventParameterRefs**

**Name** McuDemEventParameterRefs

**Container** McuModuleConfiguration

**Name Multiplicity Scope / Dependency**

**Post-Build Variant Value** false

EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

vendor-specific error references.

**Parameter Name** MCU\_E\_CLOCK\_FAILURE

**Parent Container** McuDemEventParameterRefs

failure".

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

**Description** Reference to configured DEM event to report "Clock source

**SWS Item** [ECUC\_Mcu\_00188]

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration** 

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

<span id="page-48-0"></span>**10.2.6 McuModeSettingConf**

**SWS Item** [ECUC\_Mcu\_00123]

**Name** McuModeSettingConf

**Configuration Parameters**

**Container** McuModuleConfiguration

**Class**

49 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Description** This container contains the configuration (parameters) for the Mode setting of the

MCU. Please see MCU035 for more information on the MCU mode settings.

50 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Description** This parameter shall represent the Data pre-setting to be initialized

**Description** This container contains the configuration (parameters) for the RAM Sector setting. Please see MCU030 for more information on RAM sec-tor settings.

**SWS Item** [ECUC\_Mcu\_00176]

**Parent Container** McuModeSettingConf

**Description** The parameter represents the MCU Mode settings.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parameter Name** McuMode

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-49-0"></span>**10.2.7 McuRamSectorSettingConf**

**Name** McuRamSectorSettingConf

**Container** McuModuleConfiguration

**SWS Item** [ECUC\_Mcu\_00177]

**Parameter Name** McuRamDefaultValue

**Type** EcucIntegerParamDef

**Parent Container** McuRamSectorSettingConf

**Configuration Parameters**

**Multiplicity** 1

**SWS Item** [ECUC\_Mcu\_00120]

**Range** 0 .. 255

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

**Description** This parameter shall represent the MCU RAM section base address

**Link time** --

**Description** This parameter represents the MCU RAM Section size in bytes.

51 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Range** 0 .. 255

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**SWS Item** [ECUC\_Mcu\_00179]

**Parameter Name** McuRamSectionSize

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parent Container** McuRamSectorSettingConf

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mcu\_00178]

**Parameter Name** McuRamSectionBaseAddress

**Parent Container** McuRamSectorSettingConf

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

52 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

This container defines a reference point in the Mcu Clock tree. It defines the frequency which then can be used by other modules as an input value. Lower multiplicity is 1, as even in the simplest case (only one frequency is used), there is

**Link time** --

**Description** This parameter shall define the size in bytes of data which can be written

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mcu\_00190]

**Multiplicity** 1

**Default value** 8

**Value** true

**Scope / Dependency** scope: local

<span id="page-51-0"></span>**10.2.8 McuClockReferencePoint**

**SWS Item** [ECUC\_Mcu\_00174]

**Name** McuClockReferencePoint

**Container** McuClockSettingConfig

one frequency to be defined.

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**Container** 

**Description**

**Configuration Parameters**

**Parent** 

**Parameter Name** McuRamSectionWriteSize

**Parent Container** McuRamSectorSettingConf

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

into RAM at once.

**Link time** --

**Post-build time** X VARIANT-POST-BUILD

53 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

ReasonConf 1..\* This container contains the configuration for the different type of

reset reason that can be retrieved from Mcu\_GetResetReason Api.

**Description** Container holding all MCU specific published information parameters

**SWS Item** [ECUC\_Mcu\_00175]

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** --

**Value** true

**Scope / Dependency** scope: ECU

<span id="page-52-0"></span>**10.2.9 McuPublishedInformation**

**SWS Item** [ECUC\_Mcu\_00184]

**Container Name** McuPublishedInformation

**Name Multiplicity Scope / Dependency**

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Parent Container** Mcu

**Configuration Parameters**

**Included Containers**

**Container** 

McuReset-

**Class**

**Range** [0 .. INF]

**Parent Container** McuClockReferencePoint

**Parameter Name** McuClockReferencePointFrequency

**Description** This is the frequency for the specific instance of the McuClockReference

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Point container. It shall be given in Hz.

**Link time** --

54 of 54 Document ID 31: AUTOSAR\_CP\_SWS\_MCUDriver

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**Description** This container contains the configuration for the different type of reset reason that

The parameter represents the different type of reset that a Micro supports. This parameter is referenced by the parameter EcuMResetReason in the ECU State

**Published Information** X All Variants

can be retrieved from Mcu\_GetResetReason Api.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-53-0"></span>**10.2.10 McuResetReasonConf**

**SWS Item** [ECUC\_Mcu\_00185]

**Name** McuResetReasonConf

**Container** McuPublishedInformation

**SWS Item** [ECUC\_Mcu\_00186]

**Parent Container** McuResetReasonConf

manager module.

**Parameter Name** McuResetReason

**Configuration Parameters**

**Container** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**No Included Containers**

**Dependency** scope: ECU

<span id="page-53-1"></span>**10.3 Published Information**

**Range** 0 .. 255

**Parent**