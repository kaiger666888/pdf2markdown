**Document Title** Specification of OCU Driver

**Document Change History**

• Editorial changes

enum values

Runtime Error • Added reference to

Distribution

1 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

Final to published

structure specification

• Updated return value for Ocu\_StartChannel

• Removed the Ocu\_ConfigType data

• Added missing specification for

• Minor changes in Error Tables

OcuHWSpecificSettings in OcuChannel. Multiplicity of

• Introduced MCAL Multicore

• Error OCU\_E\_BUSY classifed as

OcuHWSpecificSettings changed

• Changed Document Status from

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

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

**Document Identification No** 615

• OcuGroup removed (ECUC\_Ocu\_00161, ECUC\_Ocu\_00162, ECUC\_Ocu\_00163)

• Updated Header File Structure

SWS\_Ocu\_CONSTR\_00001, SWS\_Ocu\_CONSTR\_00002)

• OcuGroup set to obsolete (ECUC\_Ocu\_00161, ECUC\_Ocu\_00162 and ECUC\_Ocu\_00163)

• Multicore feature (SWS\_Ocu\_00170,

• Renamed "default error detection" to "development error detection"

• Removed SWS\_Ocu\_00134 and

• Renamed "SRS\_BSW\_000386" to

• Removed SRS\_BSW\_00157,

• Removed SRS\_BSW\_00431 • Changed "SRS\_SPAL12448" to

• OCU\_E\_PARAM\_CONFIG is

• Invalid requirement IDs: Updated SWS\_Ocu\_156, SWS\_Ocu\_169

SWS\_Ocu\_00042 requirements are

"SRS\_SPAL\_12448"

• DET has been renamed • SWS\_Ocu\_00041 and

removed

2 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

removed. Added

OCU\_E\_INIT\_FAILED

SWS\_Ocu\_00135

"SRS\_BSW\_00386"

SRS\_BSW\_00326, SRS\_BSW\_00329, SRS\_BSW\_00338, SRS\_BSW\_00355, SRS\_BSW\_00370, SRS\_BSW\_00376, SRS\_BSW\_00434

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Set the postBuildVariantValue and postBuildVariantMultiplicity to false

• Set the valueConfigClass and the

• Removal of automatically supported BSW requirement. Reference to SWS\_BSW\_00380 is removed.

• Minor update of the document

• Removed chapter(s) on change

multiplicityConfigClass for all variants

and also

structure

• Editorial changes

documentation

• Initial release

3 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

to preCompile.

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-21-0) 22

[8 API specification](#page-26-0) 27

5 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

[7.1 General behavior](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 Version check](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 Background & Rationale](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [7.3 Time Unit Ticks](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.1 Background & Rationale](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 [7.3.2 Requirements](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4 Error Classification](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.1 Development Errors](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.2 Runtime Errors](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.3 Transient Faults](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.4 Production Errors](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.5 Extended Production Errors](#page-24-3) . . . . . . . . . . . . . . . . . . . 25 [7.5 Error Detection](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6 Error Notification](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.7 Debug Support](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[5.1 Module DET](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Module DEM](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 Module MCU Driver](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 Module PORT](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 File structure](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5.1 Code file structure](#page-12-6) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5.2 Header file structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Assumptions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Clock](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.2 Resources](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.3 Counting and comparing](#page-10-4) . . . . . . . . . . . . . . . . . . . . 11 [4.2 Limitations](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Applicability to car domains](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.1 Imported types](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2 Type definitions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.1 Ocu\\_ChannelType](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.2 Ocu\\_ValueType](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.3 Ocu\\_PinStateType](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.4 Ocu\\_PinActionType](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.5 Ocu\\_ConfigType](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.6 Ocu\\_ReturnType](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3 Function definitions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1 Ocu\\_Init](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.2 Ocu\\_DeInit](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.3 Ocu\\_StartChannel](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.4 Ocu\\_StopChannel](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.5 Ocu\\_SetPinState](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.6 Ocu\\_SetPinAction](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.7 Ocu\\_GetCounter](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.8 Ocu\\_SetAbsoluteThreshold](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [8.3.9 Ocu\\_SetRelativeThreshold](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [8.3.10 Ocu\\_DisableNotification](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [8.3.11 Ocu\\_EnableNotification](#page-43-0) . . . . . . . . . . . . . . . . . . . . . 44 [8.3.12 Ocu\\_GetVersionInfo](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.4 Callback notifications](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.5 Scheduled functions](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6 Expected interfaces](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.1 Mandatory interfaces](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.2 Optional interfaces](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.3 Configurable interfaces](#page-45-4) . . . . . . . . . . . . . . . . . . . . . 46

[9 Sequence diagrams](#page-47-0) 48

[10 Configuration specification](#page-51-0) 52

6 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

[10.1 How to read this chapter](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.1.1 Configuration and configuration parameters](#page-51-2) . . . . . . . . . . 52 [10.1.2 Containers](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.1.3 Specification template for configuration parameters](#page-52-0) . . . . . 53 [10.2 Containers and configuration parameters](#page-53-0) . . . . . . . . . . . . . . . . . 54 [10.2.1 Ocu](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.2.2 OcuGeneral](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2.3 OcuConfigurationOfOptionalApis](#page-56-0) . . . . . . . . . . . . . . . . 57 [10.2.4 OcuConfigSet](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.5 OcuChannel](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[9.1 Initialization](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.2 De-initialization](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.3 Using the Ocu Notifications](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.4 Ocu\\_SetPinState](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.5 Ocu\\_SetPinAction](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.6 Setting a new compare threshold](#page-50-1) . . . . . . . . . . . . . . . . . . . . . 51

[10.2.6 OcuHWSpecificSettings](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [10.3 Published Information](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[A Not applicable requirements](#page-68-0) 69

<span id="page-7-0"></span>**1 Introduction and functional overview**

driver provides services and configuration parameters for:

• Enabling and disabling notification mechanisms

• Triggering some hardware resources (ADC, DMA) if available.

by the MCU module. The tick duration is not limited by this specification.

The 'output' is the action that is actually done upon compare match.

• Starting and stopping a comparison process

Basic Software module OCU driver.

• Setting comparison threshold

• Getting counter values

of an OCU channel.

• Changing output pin states

This specification specifies the functionality, API and the configuration of the AUTOSAR

Each OCU software channel is linked to a hardware OCU peripheral which belongs to

The driver provides functions for initialization and control of the microcontroller internal OCU functionality (Output Compare Unit). The OCU driver allows comparing and acting automatically when the value of a counter matches a defined threshold.The OCU

The tick duration of a channel counter depends on the channel specific settings (part of OCU driver) as well as on the system clock and settings of the clock tree controlled

Some microcontrollers don't have a dedicated OCU hardware cell, but instead a generic timer module that can be configured to provide the OCU functionality and other timer functionalities as well. This specification does not assume the hardware architecture. Instead; it defines parameters and APIs so that they can be implemented on any suitable hardware architecture. The picture below shows a typical representation

**Figure 1.1: Abstract view of an OCU channel**

8 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

the microcontroller. An output pin can be optionally attached to this channel.

counter a comparison threshold and the action that is done

to a maximum (respectively a minimum) value and restarts automatically from the minimum (respectively a maximum) after reaching the maximum (respectively the minimum)

Threshold API, and used as base to compute the return

as a result of the comparison process.

each time the counter is increased by one unit.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

Acronym/Abbreviation Description

module that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

OCU Output Compare Unit DMA Direct Memory Access

MCU Microcontroller Unit DEM Diagnostic Event Manager. DET Default Error Tracer.

MCU Microcontroller Unit. ISR Interrupt Service Routine.

Term definition: Description:

MCAL Microcontroller Abstraction Layer

SPAL Standard Peripheral Abstraction Layer

OCU channel Represents a logical entity composed of a free running

Compare threshold. Target value that is compared with the content of the counter

Free running counter A counter that runs from a minimum (respectively a maxium)

Reference Interval Interval (in ticks) given by the caller of the Ocu\_SetAbsolut

9 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

value.

information.

The glossary below includes acronyms and abbreviations relevant to the OCU Driver

Acronyms and abbreviations that have a local scope appear in the glossary below.

Those that have a global scope are contained in the AUTOSAR glossary.

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

<span id="page-9-5"></span>[3] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_SRS\_BSWGeneral

<span id="page-9-8"></span>[6] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-9-2"></span>**3.2 Related specification**

also valid for OCU Driver.

<span id="page-9-6"></span>[4] Layered Software Architecture

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-9-7"></span>[5] General Requirements on Basic Software Modules

additional and required specification for OCU Driver.

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-9-4), which is

Thus, General Specification on Basic Software modules [\[2\]](#page-9-4) shall be considered as

<span id="page-10-0"></span>**4 Constraints and assumptions**

the system clock settings will impact this module.

The module does not run in the sleep mode.

The driver does not support dynamic changes of the clock.

counter abstraction model (example for an eight-bit counter).

Since the system clock is fully managed by the MCU module, any dynamic change in

The allocation of resources is made exclusively by SW or HW to avoid shared resource

e.g: usage of the API Ocu\_SetPinState. This API cannot be called to change the state of a pin for a channel that is in the RUNNING state, otherwise there might be a conflict between the state set automatically by the hardware upon compre match and the one

Our assumption is that the hardware that will operate this driver has the following

**Figure 4.1: Abstraction model of the free running counter for this driver**

The counter is reloaded with 0 when it exceeds the maximum value. That means it has

Due to the quantization of counting, two different cases are possible when comparing the content of the counter with the threshold. The comparaison can occur when entering a state of the counter or while exiting from a state, as shown in the picture

11 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

<span id="page-10-1"></span>**4.1 Assumptions**

<span id="page-10-2"></span>**4.1.1 Clock**

<span id="page-10-3"></span>**4.1.2 Resources**

set by the API.

Minimum value is 0

256 count steps.

below

Maximum value is 255

<span id="page-10-4"></span>**4.1.3 Counting and comparing**

issues.

**Figure 4.2: Abstraction model of the comparison process expected in driver**

The expected behavior of this driver is to have the comparison done on entering the

12 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

state represented by the threshold.

<span id="page-11-1"></span>**4.3 Applicability to car domains**

<span id="page-11-0"></span>**4.2 Limitations**

No limitations.

No restrictions.

<span id="page-12-0"></span>**5 Dependencies to other modules**

If development error detection is enabled for the OCU driver, then the driver shall raise errors to the Default Error Tracer (DET) whenever a development error is encountered

The OCU driver shall report production errors to the Diagnostic Event Manager (DEM).

The Microcontroller Unit Driver (MCU Driver) is primarily responsible for initializing and controlling the chip internal clock sources and clock prescalers. The OCU depends on the system clock. Thus, changes of the system clock (e.g. PLL on PLL off) also affect

The MCU driver will set global prescalers, and the OCU clock.The OCU driver will not take care of setting the registers that configure the global clock, global prescalers and PLL in its initialization function. This has to be done by the MCU module. The OCU

Document AUTOSAR\_TPS\_ECUConfiguration [\[3\]](#page-9-5) contains the chapter '4.8 Clock Tree Configuration', which details the mechanism to deliver reference clock signals to pe-

The configuration of port pins used for the OCU as outputs is done by the PORT driver.

<span id="page-12-7"></span>**[SWS\_Ocu\_00001]** dThe code file structure shall not be defined completely within this specification. At this point it shall be pointed out that the code-file structure shall include

13 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

Hence the PORT driver has to be initialized prior to the use of OCU functions.

driver only configures local (OCU peripheral specific) resources.

<span id="page-12-1"></span>**5.1 Module DET**

<span id="page-12-2"></span>**5.2 Module DEM**

<span id="page-12-3"></span>**5.3 Module MCU Driver**

the clock settings of the OCU hardware.

by this module.

ripherals.

<span id="page-12-4"></span>**5.4 Module PORT**

<span id="page-12-5"></span>**5.5 File structure**

the following files

<span id="page-12-6"></span>**5.5.1 Code file structure**

- Ocu\_Lcfg.c - for link time configurable parameters and

- Ocu\_PBcfg.c - for post build time configurable parameters.

*[\(SRS\\_BSW\\_00419,](#page-18-0) [SRS\\_BSW\\_00346,](#page-16-0) [SRS\\_BSW\\_00314\)](#page-15-0)*

**[SWS\_Ocu\_00006]** dOcu.c shall include Ocu.h and Det.h.c*()*

<span id="page-13-0"></span>**5.5.2 Header file structure**

These files shall contain all link time and post-build time configurable parameters.c

<span id="page-14-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-14-15"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-14-1"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-14-8"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-14-12"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-14-11"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-14-13"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

standard.

<span id="page-14-14"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-14-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-3"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-14-10"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-14-6"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-14-7"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

modules

<span id="page-14-5"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

the Basis-SW

plausibility checks

<span id="page-14-9"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-14-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

for human beings

horizontal interfaces

compiler dependent.

C 2012 Standard.

**Requirement Description Satisfied by**

version and identification information

pre-processor check of the versions of all imported include files

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA

documented according to a common

SW Modules shall be documented for a defined configuration for all supported platforms.

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Basic SW module shall be readable

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

function defined in a common API in

5

15 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00036\]](#page-29-0)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00012\]](#page-22-2)

4

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00001\]](#page-12-7)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00016\]](#page-23-5) [\[SWS\\_Ocu\\_00056\]](#page-31-2) [\[SWS\\_Ocu\\_00064\]](#page-32-1) [\[SWS\\_Ocu\\_00071\]](#page-33-2) [\[SWS\\_Ocu\\_00072\]](#page-34-1) [\[SWS\\_Ocu\\_00073\]](#page-34-2) [\[SWS\\_Ocu\\_00075\]](#page-34-3) [\[SWS\\_Ocu\\_00080\]](#page-35-2) [\[SWS\\_Ocu\\_00081\]](#page-35-3) [\[SWS\\_Ocu\\_00082\]](#page-35-4) [\[SWS\\_Ocu\\_00089\]](#page-36-2) [\[SWS\\_Ocu\\_00096\]](#page-37-1) [\[SWS\\_Ocu\\_00105\]](#page-41-1) [\[SWS\\_Ocu\\_00113\]](#page-42-2) [\[SWS\\_Ocu\\_00114\]](#page-42-3) [\[SWS\\_Ocu\\_00120\]](#page-43-2) [\[SWS\\_Ocu\\_00121\]](#page-43-3) [\[SWS\\_Ocu\\_00126\]](#page-44-2)

[\[SWS\\_Ocu\\_00049\]](#page-31-1) [\[SWS\\_Ocu\\_00070\]](#page-33-1) [\[SWS\\_Ocu\\_00079\]](#page-35-1) [\[SWS\\_Ocu\\_00088\]](#page-36-1) [\[SWS\\_Ocu\\_00094\]](#page-37-0) [\[SWS\\_Ocu\\_00103\]](#page-41-0) [\[SWS\\_Ocu\\_00111\]](#page-42-1) [\[SWS\\_Ocu\\_00118\]](#page-43-1)

**Requirement Description Satisfied by**

shall provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at

inside the Basic Software Modules shall be compatible with the strategy

Modules shall be identified by an

Modules shall only import the necessary information

needed by other modules

Modules shall only export information

Modules shall use only AUTOSAR data types instead of native C data

<span id="page-15-7"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

<span id="page-15-8"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

<span id="page-15-12"></span><span id="page-15-9"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

separate the interrupt frame definition

Modules shall check passed API

routines and functions that are running in interrupt context shall be

<span id="page-15-2"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Ocu\\_00016\]](#page-23-5) [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

5

16 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

from the service routine

parameters for validity

shall be compiler and platform

<span id="page-15-4"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-15-3"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-15-17"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-15-6"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software

<span id="page-15-10"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-15-11"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

<span id="page-15-13"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

types

<span id="page-15-14"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

<span id="page-15-15"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-15-16"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-15-0"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-15-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-15-5"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

kept short

independent

pre-compile-time

used in the system

unambiguous name

4

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00046\]](#page-30-1)

[\[SWS\\_Ocu\\_00017\]](#page-24-4)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00013\]](#page-23-7)

[\[SWS\\_Ocu\\_00036\]](#page-29-0)

[\[SWS\\_Ocu\\_00001\]](#page-12-7)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00017\]](#page-24-4) [\[SWS\\_Ocu\\_00019\]](#page-25-3) [\[SWS\\_Ocu\\_00020\]](#page-25-4) [\[SWS\\_Ocu\\_00021\]](#page-25-5)

[\[SWS\\_Ocu\\_00016\]](#page-23-5) [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

**Requirement Description Satisfied by**

Modules shall avoid the duplication of

instead of functions where source code is used and runtime is critical

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

<span id="page-16-9"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

<span id="page-16-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Ocu\\_00015\]](#page-23-6) [\[SWS\\_Ocu\\_00016\]](#page-23-5)

<span id="page-16-13"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-16-15"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

<span id="page-16-3"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-16-18"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-16-6"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-16-4"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-16-17"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

even mixed

<span id="page-16-1"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

<span id="page-16-5"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

set of module files

development errors.

unit

<span id="page-16-0"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-16-8"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-16-11"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-16-12"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-16-14"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-16-10"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-16-7"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be preferably in physical time

Modules shall provide at least a basic

instances of BSW drivers shall be in

constants shall be placed and organized in a standard type header

Modules shall allow the enabling/ disabling of detection and reporting of

and compiler specific scope shall be placed and organized in a single type

standard return type shall be defined

5

17 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

information

context or not

meta data

<span id="page-16-16"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

4

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00036\]](#page-29-0)

[\[SWS\\_Ocu\\_00033\]](#page-28-4)

5

18 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

[\[SWS\\_Ocu\\_00016\]](#page-23-5) [\[SWS\\_Ocu\\_00017\]](#page-24-4) [\[SWS\\_Ocu\\_00018\]](#page-25-6) [\[SWS\\_Ocu\\_00019\]](#page-25-3) [\[SWS\\_Ocu\\_00043\]](#page-30-2) [\[SWS\\_Ocu\\_00050\]](#page-31-3) [\[SWS\\_Ocu\\_00056\]](#page-31-2) [\[SWS\\_Ocu\\_00057\]](#page-32-2) [\[SWS\\_Ocu\\_00064\]](#page-32-1) [\[SWS\\_Ocu\\_00065\]](#page-33-3) [\[SWS\\_Ocu\\_00071\]](#page-33-2) [\[SWS\\_Ocu\\_00072\]](#page-34-1) [\[SWS\\_Ocu\\_00073\]](#page-34-2) [\[SWS\\_Ocu\\_00074\]](#page-34-4) [\[SWS\\_Ocu\\_00075\]](#page-34-3) [\[SWS\\_Ocu\\_00080\]](#page-35-2) [\[SWS\\_Ocu\\_00081\]](#page-35-3) [\[SWS\\_Ocu\\_00082\]](#page-35-4) [\[SWS\\_Ocu\\_00083\]](#page-35-5) [\[SWS\\_Ocu\\_00089\]](#page-36-2) [\[SWS\\_Ocu\\_00090\]](#page-36-3) [\[SWS\\_Ocu\\_00095\]](#page-37-2) [\[SWS\\_Ocu\\_00096\]](#page-37-1) [\[SWS\\_Ocu\\_00104\]](#page-41-2) [\[SWS\\_Ocu\\_00105\]](#page-41-1) [\[SWS\\_Ocu\\_00112\]](#page-42-4) [\[SWS\\_Ocu\\_00113\]](#page-42-2) [\[SWS\\_Ocu\\_00114\]](#page-42-3) [\[SWS\\_Ocu\\_00119\]](#page-43-4) [\[SWS\\_Ocu\\_00120\]](#page-43-2) [\[SWS\\_Ocu\\_00121\]](#page-43-3) [\[SWS\\_Ocu\\_00126\]](#page-44-2)

[\[SWS\\_Ocu\\_00128\]](#page-45-5) [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00128\]](#page-45-5) [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00018\]](#page-25-6) [\[SWS\\_Ocu\\_00019\]](#page-25-3)

**Requirement Description Satisfied by**

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify which other configuration files from other modules they use at least in the

configuration and conditions for

of configuration parameters shall be

post-build configuration

<span id="page-17-0"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Ocu\\_00016\]](#page-23-5) [\[SWS\\_Ocu\\_00017\]](#page-24-4)

<span id="page-17-12"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-17-5"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

<span id="page-17-2"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

possible

<span id="page-17-6"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-17-9"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-17-8"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-17-10"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-17-11"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

description

<span id="page-17-13"></span>**[SRS\_BSW\_00401]** Documentation of multiple instances

available

<span id="page-17-3"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-17-4"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

detecting an error

<span id="page-17-7"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-17-1"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

a module specific types

have parameters

[\[SWS\\_Ocu\\_00043\]](#page-30-2) [\[SWS\\_Ocu\\_00050\]](#page-31-3) [\[SWS\\_Ocu\\_00055\]](#page-31-4) [\[SWS\\_Ocu\\_00057\]](#page-32-2) [\[SWS\\_Ocu\\_00065\]](#page-33-3) [\[SWS\\_Ocu\\_00074\]](#page-34-4) [\[SWS\\_Ocu\\_00083\]](#page-35-5) [\[SWS\\_Ocu\\_00090\]](#page-36-3) [\[SWS\\_Ocu\\_00095\]](#page-37-2) [\[SWS\\_Ocu\\_00104\]](#page-41-2) [\[SWS\\_Ocu\\_00112\]](#page-42-4) [\[SWS\\_Ocu\\_00119\]](#page-43-4)

[\[SWS\\_Ocu\\_00123\]](#page-44-3) [\[SWS\\_Ocu\\_00124\]](#page-44-4)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00001\]](#page-12-7)

[\[SWS\\_Ocu\\_00124\]](#page-44-4)

4

**Requirement Description Satisfied by**

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

Modules configuration parameters shall be named according to a

Modules shall apply a naming rule for enabling/disabling the existence of

instances of BSW modules shall be

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

SW-C shall report error events only after the Dem is fully operational.

parameter is implemented as const it should be placed into a separate

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to enter

template shall provide means to model the defined trigger conditions

consistency of data which is shared

documented in the BSW module

5

19 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

of schedulable objects

between BSW modules

description template

initialized shall be configurable

<span id="page-18-1"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-18-2"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-18-13"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software

<span id="page-18-3"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-18-14"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values

the API

<span id="page-18-12"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-18-11"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-18-4"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-18-10"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-18-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-18-5"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

<span id="page-18-6"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-18-7"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-18-8"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-18-9"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

a wait state

<span id="page-18-15"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

implementation

specific naming rule

4

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00033\]](#page-28-4)

[\[SWS\\_Ocu\\_00033\]](#page-28-4)

[\[SWS\\_Ocu\\_00045\]](#page-30-3)

[\[SWS\\_Ocu\\_00100\]](#page-39-1)

[\[SWS\\_Ocu\\_00132\]](#page-46-1)

[\[SWS\\_Ocu\\_00029\]](#page-26-5)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00108\]](#page-42-5) [\[SWS\\_Ocu\\_00109\]](#page-42-6) [\[SWS\\_Ocu\\_00115\]](#page-43-5) [\[SWS\\_Ocu\\_00116\]](#page-43-6)

[\[SWS\\_Ocu\\_00051\]](#page-31-5) [\[SWS\\_Ocu\\_00052\]](#page-31-6) [\[SWS\\_Ocu\\_00058\]](#page-32-3) [\[SWS\\_Ocu\\_00059\]](#page-32-4)

[\[SWS\\_Ocu\\_00085\]](#page-35-6) [\[SWS\\_Ocu\\_00086\]](#page-36-4)

[\[SWS\\_Ocu\\_00091\]](#page-36-5) [\[SWS\\_Ocu\\_00092\]](#page-37-3)

[\[SWS\\_Ocu\\_00066\]](#page-33-4) [\[SWS\\_Ocu\\_00067\]](#page-33-5)

[\[SWS\\_Ocu\\_00076\]](#page-34-5) [\[SWS\\_Ocu\\_00077\]](#page-35-7)

[\[SWS\\_Ocu\\_00128\]](#page-45-5) [\[SWS\\_Ocu\\_00129\]](#page-46-0)

[\[SWS\\_Ocu\\_00036\]](#page-29-0) [\[SWS\\_Ocu\\_00037\]](#page-29-1) [\[SWS\\_Ocu\\_00039\]](#page-29-2) [\[SWS\\_Ocu\\_00040\]](#page-29-3)

**Requirement Description Satisfied by**

processing function(s) has to be executed in a specific order or

<span id="page-19-14"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

processing functions for read/receive and write/transmit data path

allowed to be called from task bodies provided by the BSW Scheduler

following basic static configurations

functionality to de-initialize OCU

/disabling notifications for an OCU

services for starting and stopping a

synchronous service for reading the

services to modify the value of the

synchronous service to set the state of the output pin attached to a

service to set the action that will be performed by the pin attached to a channel upon comparison match

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

if the change of the operation mode leads to degradation of running

wake-up conditions depending on the

5

20 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

drivers and handlers

interface for initialization

selected operation mode

channel during runtime

value of the counter

threshold of a channel

<span id="page-19-13"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-19-15"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-19-16"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-19-2"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

per channel

<span id="page-19-1"></span>**[SRS\_Ocu\_00002]** The OCU driver shall support the

<span id="page-19-4"></span>**[SRS\_Ocu\_00005]** The OCU Driver shall provide the

driver

<span id="page-19-5"></span>**[SRS\_Ocu\_00008]** The OCU driver shall provide

<span id="page-19-8"></span>**[SRS\_Ocu\_00009]** The OCU driver shall provide a

<span id="page-19-9"></span>**[SRS\_Ocu\_00010]** The OCU driver shall provide

<span id="page-19-6"></span>**[SRS\_Ocu\_00011]** The OCU driver shall provide a

<span id="page-19-7"></span>**[SRS\_Ocu\_00012]** The OCU driver shall provide a

<span id="page-19-11"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-19-12"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

mechanism

<span id="page-19-3"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-19-0"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-19-17"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

<span id="page-19-18"></span>**[SRS\_SPAL\_12067]** All driver modules shall set their

channel

<span id="page-19-10"></span>**[SRS\_Ocu\_00007]** The OCU driver shall allow enabling

channel

4

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00130\]](#page-46-2)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00126\]](#page-44-2)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

[\[SWS\\_Ocu\\_00033\]](#page-28-4)

[\[SWS\\_Ocu\\_00010\]](#page-29-4) [\[SWS\\_Ocu\\_00011\]](#page-29-5) [\[SWS\\_Ocu\\_00037\]](#page-29-1) [\[SWS\\_Ocu\\_00136\]](#page-30-4)

[\[SWS\\_Ocu\\_00046\]](#page-30-1) [\[SWS\\_Ocu\\_00047\]](#page-30-5)

[\[SWS\\_Ocu\\_00043\]](#page-30-2) [\[SWS\\_Ocu\\_00050\]](#page-31-3) [\[SWS\\_Ocu\\_00055\]](#page-31-4) [\[SWS\\_Ocu\\_00056\]](#page-31-2) [\[SWS\\_Ocu\\_00057\]](#page-32-2) [\[SWS\\_Ocu\\_00064\]](#page-32-1) [\[SWS\\_Ocu\\_00065\]](#page-33-3) [\[SWS\\_Ocu\\_00071\]](#page-33-2) [\[SWS\\_Ocu\\_00072\]](#page-34-1) [\[SWS\\_Ocu\\_00073\]](#page-34-2) [\[SWS\\_Ocu\\_00074\]](#page-34-4) [\[SWS\\_Ocu\\_00075\]](#page-34-3) [\[SWS\\_Ocu\\_00080\]](#page-35-2) [\[SWS\\_Ocu\\_00081\]](#page-35-3) [\[SWS\\_Ocu\\_00082\]](#page-35-4) [\[SWS\\_Ocu\\_00083\]](#page-35-5) [\[SWS\\_Ocu\\_00089\]](#page-36-2) [\[SWS\\_Ocu\\_00090\]](#page-36-3) [\[SWS\\_Ocu\\_00095\]](#page-37-2) [\[SWS\\_Ocu\\_00096\]](#page-37-1) [\[SWS\\_Ocu\\_00104\]](#page-41-2) [\[SWS\\_Ocu\\_00105\]](#page-41-1) [\[SWS\\_Ocu\\_00112\]](#page-42-4) [\[SWS\\_Ocu\\_00113\]](#page-42-2) [\[SWS\\_Ocu\\_00114\]](#page-42-3) [\[SWS\\_Ocu\\_00119\]](#page-43-4) [\[SWS\\_Ocu\\_00120\]](#page-43-2) [\[SWS\\_Ocu\\_00121\]](#page-43-3)

[\[SWS\\_Ocu\\_00038\]](#page-29-6) [\[SWS\\_Ocu\\_NA\\_00156\]](#page-68-1)

**Requirement Description Satisfied by**

the wake-up reason

blocking implementation

its handler or manager

the configured resources

resetting the interrupt flags and calling the according notification

interface for de-initialization

different operation modes shall provide a service for mode selection

modules shall allow the configuration of specific module parameter types at

MCAL drivers and/or the MCU driver

specific behavior after a development

of controller registers shall apply to all

shall be combined and forwarded

**Table 6.1: RequirementsTracing**

21 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

driver implementations

shall be published

initialized in a defined sequence

capabilities shall use application

that is most efficient in terms of memory and runtime resources

from a wake-up interrupt shall report

<span id="page-20-9"></span>**[SRS\_SPAL\_12068]** The modules of the MCAL shall be

<span id="page-20-10"></span>**[SRS\_SPAL\_12069]** All drivers of the SPAL that wake up

<span id="page-20-12"></span>**[SRS\_SPAL\_12075]** All drivers with random streaming

buffers

<span id="page-20-14"></span>**[SRS\_SPAL\_12078]** The drivers shall be coded in a way

<span id="page-20-15"></span>**[SRS\_SPAL\_12092]** The driver's API shall be accessed by

<span id="page-20-1"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

function

<span id="page-20-4"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

<span id="page-20-11"></span>**[SRS\_SPAL\_12169]** All driver modules that provide

<span id="page-20-0"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-20-16"></span>**[SRS\_SPAL\_12265]** Configuration data shall be kept constant

<span id="page-20-3"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

link time

<span id="page-20-6"></span>**[SRS\_SPAL\_12267]** Wakeup sources shall be initialized by

<span id="page-20-2"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-20-7"></span>**[SRS\_SPAL\_12462]** The register initialization settings

<span id="page-20-8"></span>**[SRS\_SPAL\_12463]** The register initialization settings

error detection

<span id="page-20-5"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

<span id="page-20-13"></span>**[SRS\_SPAL\_12077]** All drivers shall provide a non

<span id="page-21-0"></span>**7 Functional specification**

counter each time the counter is increased by one unit.

case of equality, two different types of action can be done:

• Setting the comparison threshold value

-report the information to the upper layer through a notification function.

The OCU driver provides the following services for managing a channel:

• Enabling and disabling a notification function for a channel

The OCU channel is composed of two main elements: a free running counter and a compare threshold. These elements act together to generate actions required by the user.The free running counter can be provided by hardaware or software whereas the threshold is a value set by the user. It is then compared with the current content of the

**Figure 7.1: General behavior of the driver**

The driver compares both values each time the counter is increased by one unit. In

The states and the state transitions of an output compare channel are shown in the

22 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

<span id="page-21-1"></span>**7.1 General behavior**

-act on a configured output pin

• Starting a channel

• Stopping a channel

• Getting counter values

figure below.

• Changing output pin states

**Figure 7.2: State diagram of an OCU channel**

An Ocu channel has a simple state diagram with the states shown above. All the channels of the driver are initialized at once with the API Ocu\_Init(). There's no API to

Depending on the hardware architecture, the hardware tied to an Ocu channel may be

The integration of incompatible files is to be avoided. Minimum implementation is the version check of the header file inside the .c file (version numbers of .c and .h files must

<span id="page-22-2"></span>**[SWS\_Ocu\_00012]** dThe OCU driver shall perform Inter Module Checks to avoid integration of incompatible files.The imported included files shall be checked by prepro-

Where <MODULENAME> is the module short name of the other (external) modules,

If the values are not identical to the expected values, an error shall be reported.c*[\(SRS\\_-](#page-14-1)*

23 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

managed by the OCU cell or any other timer module in the microcontroller.

inialize individually each channel.

<span id="page-22-1"></span>**7.2.1 Background & Rationale**

The following version numbers shall be verified:

- <MODULENAME>\_AR\_RELEASE\_MAJOR\_VERSION

- <MODULENAME>\_AR\_RELEASE\_MINOR\_VERSION

which provide header files included by the OCU driver.

<span id="page-22-0"></span>**7.2 Version check**

be identical).

*[BSW\\_00004\)](#page-14-1)*

cessing directives.

<span id="page-23-0"></span>**7.3 Time Unit Ticks**

<span id="page-23-2"></span>**7.3.2 Requirements**

modules.

*[BSW\\_00386\)](#page-17-1)*

state.

<span id="page-23-1"></span>**7.3.1 Background & Rationale**

be of the unit ticks.c*[\(SRS\\_BSW\\_00343\)](#page-16-1)*

<span id="page-23-3"></span>**7.4 Error Classification**

the respective subsections below.

<span id="page-23-4"></span>**7.4.1 Development Errors**

API services other than Ocu\_GetVersionInfo() and Ocu\_init() used without module initialization

API Ocu\_SetPinState() called with an invalid pin state or when the channel is in the RUNNING

**[SWS\_Ocu\_91001]** d

To get times out of register values it is necessary to know the oscillator frequency, prescalers and some other settings of the whole system clock. Since these settings are made in MCU and/or in other modules it is not possible to calculate such times.

<span id="page-23-7"></span>**[SWS\_Ocu\_00013]** dAll time units used within the API services of the OCU driver shall

Section "Error Handling" of the document General Specification of Basic Software Modules [\[2\]](#page-9-4) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in BSW

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-23-5"></span>**[SWS\_Ocu\_00016]** dThe following errors shall be detectable by the OCU driver depending on its build version (development / production mode).c*[\(SRS\\_BSW\\_00337,](#page-16-2) [SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00327,](#page-15-2) [SRS\\_BSW\\_00331,](#page-16-3) [SRS\\_BSW\\_00385,](#page-17-0) [SRS\\_-](#page-17-1)*

<span id="page-23-6"></span>**[SWS\_Ocu\_00015]** dDevelopment error values are of type uint8.c*[\(SRS\\_BSW\\_00337\)](#page-16-2)*

*Type of error Related error code Error value*

5

24 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

API service used with an invalid channel Identifier. OCU\_E\_PARAM\_INVALID\_CHANNEL 0x03

OCU\_E\_UNINIT 0x02

OCU\_E\_PARAM\_INVALID\_STATE 0x04

Hence the conversions between time and ticks shall be part of an upper layer.

4 *Type of error Related error code Error value*

<span id="page-24-4"></span>**[SWS\_Ocu\_00017]** dAdditional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the OCU device specific implementation specification. The classification and enumeration shall be compatible to the errors listed above.c*[\(SRS\\_BSW\\_00337,](#page-16-2) [SRS\\_BSW\\_00339,](#page-16-4) [SRS\\_BSW\\_00385,](#page-17-0)*

*Type of error Related error code Error value*

25 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

OCU\_E\_PARAM\_INVALID\_ACTION 0x05

OCU\_E\_NO\_VALID\_NOTIF 0x06

OCU\_E\_ALREADY\_INITIALIZED 0x07

OCU\_E\_PARAM\_POINTER 0x08

OCU\_E\_PARAM\_NO\_PIN 0x0A

OCU\_E\_INIT\_FAILED 0x0B

OCU\_E\_BUSY 0x09

API Ocu\_SetPinAction() called with an invalid pin

Usage of Ocu\_DisableNotification() or Ocu\_ EnableNotification() on a channel where a NULL pointer is configured as the notification function.

API Ocu\_Init() called while the OCU driver has

API Ocu\_GetVersionInfo() is called with a NULL

Ocu\_SetPinState() or Ocu\_SetPinAction() called for a channel that doesn't have an associated

OCU initialization has been failed, e.g. selected

action.

parameter.

output pin.

c*()*

already been initialized

configuration set doesn't exist.

*[SRS\\_BSW\\_00386\)](#page-17-1)*

<span id="page-24-0"></span>**7.4.2 Runtime Errors**

<span id="page-24-1"></span>**7.4.3 Transient Faults**

There are no transient faults.

<span id="page-24-2"></span>**7.4.4 Production Errors**

There are no production errors.

<span id="page-24-3"></span>**7.4.5 Extended Production Errors**

There are no extended production errors.

API Ocu\_StartChannel() called on a channel that

**[SWS\_Ocu\_91002]** d

is in state RUNNING

<span id="page-25-0"></span>**7.5 Error Detection**

*[BSW\\_00369,](#page-17-2) [SRS\\_BSW\\_00339\)](#page-16-4)*

<span id="page-25-1"></span>**7.6 Error Notification**

<span id="page-25-2"></span>**7.7 Debug Support**

ErrorDetectApi is set.c*[\(SRS\\_BSW\\_00339\)](#page-16-4)*

shall be defined as global variable.c*()*

accessible by the header file Ocu.h.c*()*

spective OCU driver Description.c*()*

*[\(SRS\\_BSW\\_00339\)](#page-16-4)*

<span id="page-25-6"></span>**[SWS\_Ocu\_00018]** dThe detection of development errors is configurable (ON / OFF) at pre-compile time. The switch OcuDevErrorDetectApi shall activate or deactivate the

<span id="page-25-3"></span>**[SWS\_Ocu\_00019]** dIf the switch OcuDevErrorDetectApi is enabled, then API parameter checking is enabled. The detailed description of the detected errors can be found in chapter Error classification and chapter API specification.c*[\(SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_-](#page-17-2)*

<span id="page-25-4"></span>**[SWS\_Ocu\_00020]** dThe detection of production errors cannot be switched off.c

<span id="page-25-5"></span>**[SWS\_Ocu\_00021]** dDetected development errors shall be reported with the service Det\_ReportError of the Default Error Tracer (DET) if the pre-processor switch OcuDev

**[SWS\_Ocu\_00023]** dEach variable that shall be accessible by AUTOSAR Debugging,

**[SWS\_Ocu\_00024]** dAll type definitions of variables which shall be debugged shall be

**[SWS\_Ocu\_00025]** dThe declaration of variables in the header file shall be such that

**[SWS\_Ocu\_00026]** dVariables available for debugging shall be described in the re-

26 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

it is possible to calculate the size of the variables by C-"sizeof".c*()*

detection of all development errors.c*[\(SRS\\_BSW\\_00369,](#page-17-2) [SRS\\_BSW\\_00386\)](#page-17-1)*

> not all values may be valid within the type. This type shall be chosen in order to have the most efficient implementation on a specific microcontroller platform.

<span id="page-26-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

Std\_Types.h Std\_VersionInfoType

*Range* 8 / 16 / 32 bits – This is implementation specific but

<span id="page-26-7"></span>5

27 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-26-1"></span>**8.1 Imported types**

<span id="page-26-2"></span>**8.2 Type definitions**

<span id="page-26-3"></span>**8.2.1 Ocu\_ChannelType**

<span id="page-26-6"></span>*Name* Ocu\_ChannelType

*Description* Numeric identifier of an OCU channel.

**[SWS\_Ocu\_00028]** d

*Kind* Type *Derived from* uint

*Available via* Ocu.h

<span id="page-26-4"></span>**8.2.2 Ocu\_ValueType**

*Name* Ocu\_ValueType

<span id="page-26-5"></span>**[SWS\_Ocu\_00029]** d

*Kind* Type *Derived from* uint

**[SWS\_Ocu\_00027]** d

c*()*

> not all values may be valid within the type. This type shall be chosen in order to have the most efficient implementation on a specific microcontroller platform.

4 *Range* 8 / 16 / 32 bits – This is implementation specific but

<span id="page-27-2"></span>OCU\_HIGH 0x00 The pin associated to an OCU channel is in

OCU\_LOW 0x01 The pin associated to an OCU channel is in

<span id="page-27-3"></span>OCU\_SET\_HIGH 0x00 The channel pin will be set HIGH upon

OCU\_SET\_LOW 0x01 The channel pin will be set LOW upon

*Description* Automatic action (by hardware) to be performed on a pin attached to an OCU channel.

28 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

OCU\_TOGGLE 0x02 The channel pin will be set to the opposite of

OCU\_DISABLE 0x03 The channel pin will remain at its current level

high state.

low state.

compare match.

compare match.

upon compare match.

its current level HIGH upon compare match.

*Description* Type for reading the counter and writing the threshold values (in number of ticks).

*Available via* Ocu.h

<span id="page-27-0"></span>**8.2.3 Ocu\_PinStateType**

*Name* Ocu\_PinStateType *Kind* Enumeration

*Description* Output state of the pin linked to an OCU channel.

c*[\(SRS\\_SPAL\\_12063\)](#page-19-0)*

**[SWS\_Ocu\_00031]** d

*Available via* Ocu.h

<span id="page-27-1"></span>**8.2.4 Ocu\_PinActionType**

*Name* Ocu\_PinActionType *Kind* Enumeration

**[SWS\_Ocu\_00032]** d

*Available via* Ocu.h

*Range*

c*()*

*Range*

<span id="page-28-0"></span>**8.2.5 Ocu\_ConfigType**

*Available via* Ocu.h

<span id="page-28-1"></span>**8.2.6 Ocu\_ReturnType**

*Name* Ocu\_ReturnType *Kind* Enumeration

<span id="page-28-2"></span>**8.3 Function definitions**

**[SWS\_Ocu\_00138]** d

*Available via* Ocu.h

<span id="page-28-3"></span>**8.3.1 Ocu\_Init**

**[SWS\_Ocu\_00035]** d

*Service Name* Ocu\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Ocu\_Init (

)

*Name* Ocu\_ConfigType *Kind* Structure

> <span id="page-28-5"></span>Hardware dependent *Type* –

OCU\_CM\_IN\_REF\_ INTERVAL

OCU\_CM\_OUT\_REF\_

*Description* Return information after setting a new threshold value.

[const Ocu\\_ConfigType\\*](#page-28-5) ConfigPtr

5

29 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

*Parameters (in)* ConfigPtr Pointer to the configuration set

INTERVAL

*Comment* The contents of the initialization data structure are hardware specific.

<span id="page-28-6"></span>0x00 The compare match will occur inside the current Reference Interval.

0x01 The compare match will not occur inside the current Reference Interval.

*Description* This is the type of the data structure containing the initialization data for the OCU driver.

c*[\(SRS\\_Ocu\\_00002,](#page-19-1) [SRS\\_SPAL\\_12263,](#page-20-0) [SRS\\_BSW\\_00405,](#page-17-3) [SRS\\_BSW\\_00438\)](#page-19-2)*

<span id="page-28-4"></span>**[SWS\_Ocu\_00033]** d

*Elements*

*Range*

4

<span id="page-29-0"></span>**[SWS\_Ocu\_00036]** dThe function Ocu\_Init shall initialize all internals variables and the used Ocu structure of the microcontroller according to a configuration set referenced by ConfigPtr.c*[\(SRS\\_BSW\\_00344,](#page-16-5) [SRS\\_BSW\\_00404,](#page-17-4) [SRS\\_BSW\\_00101,](#page-14-2) [SRS\\_SPAL\\_-](#page-19-3)*

Note: All the channels are initialized at once by the API Ocu\_Init. There's no API to

<span id="page-29-4"></span>**[SWS\_Ocu\_00010]** dIf a free-running counter of the OCU cell can be used by another timer module then the Ocu driver must not start nor stop the free-running counter.c

<span id="page-29-5"></span>**[SWS\_Ocu\_00011]** dThe API Ocu\_Init shall start all free-running counters, which are

<span id="page-29-1"></span>**[SWS\_Ocu\_00037]** dthe function Ocu\_Init shall only initialize the configured resources and shall not touch resources that are not configured in the configuration file.c*[\(SRS\\_-](#page-19-3)*

The following rules regarding initialization of controller registers shall apply to this driver

<span id="page-29-6"></span>• **[SWS\_Ocu\_00038]** dIf the hardware allows for only one usage of the register (register dedicated only to the OCU resource), then the OCU driver is responsible

• Note1: If the register can affect several hardware modules and if it is not an I/O

• Note2: One-time writable registers that require initialization directly after reset

• Note3: All other registers shall be initialized by the startup code. (SRS\_

• Note4: If a register can affect several hardware modules and if it is an I/O register

<span id="page-29-2"></span>**[SWS\_Ocu\_00039]** dThe function Ocu\_Init shall stop all channels.c*[\(SRS\\_SPAL\\_-](#page-19-3)*

<span id="page-29-3"></span>**[SWS\_Ocu\_00040]** dThe function Ocu\_Init shall disable all notifications.c*[\(SRS\\_-](#page-19-3)*

The reason is that the users of these notifications may not be ready. They can call

30 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

register it shall be initialized by the MCU driver. (SRS\_SPAL\_12461)

shall be initialized by the start-up code. (SRS\_SPAL\_12461)

it shall be initialized by the PORT driver. (SRS\_SPAL\_12461)

*Return value* None

*Available via* Ocu.h

individually initialize each channel.

*[SPAL\\_12057,](#page-19-3) [SRS\\_SPAL\\_12125\)](#page-20-1)*

exclusively used by this driver.c*[\(SRS\\_SPAL\\_12125\)](#page-20-1)*

for initializing the register.c*[\(SRS\\_SPAL\\_12461\)](#page-20-2)*

Ocu\_EnableNotification() to start getting notifications.

*[\(SRS\\_SPAL\\_12125\)](#page-20-1)*

implementation:

SPAL\_12461).

*[12057\)](#page-19-3)*

*[SPAL\\_12057\)](#page-19-3)*

c*()*

*[12057\)](#page-19-3)*

*Description* Service for OCU initialization.

<span id="page-30-2"></span>**[SWS\_Ocu\_00043]** dIf development error detection is enabled for the OCU driver and the function Ocu\_Init is called when the OCU driver and hardware are already initialized, the function Ocu\_Init shall raise development error OCU\_E\_ALREADY\_INITIAL-IZED and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_-](#page-20-3)*

**[SWS\_Ocu\_00044]** dA re-initialization of the OCU driver by executing the function Ocu\_Init requires a de-initialization before by executing the function Ocu\_DeInit.c*()*

<span id="page-30-1"></span>**[SWS\_Ocu\_00046]** dThe function Ocu\_DeInit shall deinitialize the OCU variables and registers that were initialized by Ocu\_Init to a state comparable to their power on reset state. Values of registers which are not writeable are excluded.c*[\(SRS\\_BSW\\_00336,](#page-16-6)*

Note: It's the responsibility of the hardware design that the state does not lead to

<span id="page-30-5"></span>**[SWS\_Ocu\_00047]** dThe function Ocu\_DeInit shall disable all used interrupts and no-

**[SWS\_Ocu\_00048]** dThe function Ocu\_DeInit shall influence only the peripherals which are allocated by static configuration and/or the runtime configuration set passed

<span id="page-30-4"></span>**[SWS\_Ocu\_00136]** dThe API Ocu\_DeInit shall stop all free-running counters, which

Note: To prevent undefined behaviour during de-initialization, the user must stop all RUNNING channels (by calling the function Ocu\_StopChannel) before calling the API

31 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

*[SPAL\\_12448\)](#page-20-3)*

<span id="page-30-0"></span>**8.3.2 Ocu\_DeInit**

<span id="page-30-3"></span>**[SWS\_Ocu\_00045]** d

*Service Name* Ocu\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

c*[\(SRS\\_Ocu\\_00005\)](#page-19-4)*

*[SRS\\_SPAL\\_12163\)](#page-20-4)*

undefined activities in the µC.

tifications.c*[\(SRS\\_SPAL\\_12163\)](#page-20-4)*

by the previous call of Ocu\_Init().c*()*

Ocu\_DeInit. Hence the requirement below.

are exclusively used by this driver.c*[\(SRS\\_SPAL\\_12125\)](#page-20-1)*

*Syntax* void Ocu\_DeInit (

void )

*Description* This function de-initializes the OCU module.

**[SWS\_Ocu\_00137]** dIf development error detection is enabled for the OCU driver: if a channel is still in the RUNNING state when the function Ocu\_DeInit is called, then the function shall raise the development error 'OCU\_E\_PARAM\_INVALID\_STATE' and

<span id="page-31-1"></span>**[SWS\_Ocu\_00049]** dThe function Ocu\_DeInit shall be pre compile time configurable On/Off by the configuration parameter: OcuDeInitApi {OCU\_DE\_INIT\_API}.c*[\(SRS\\_-](#page-15-3)*

<span id="page-31-3"></span>**[SWS\_Ocu\_00050]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_DeInit shall raise the error OCU\_E\_

<span id="page-31-6"></span>**[SWS\_Ocu\_00052]** dThe function Ocu\_StartChannel shall start an OCU channel by allowing all compare match configured actions to be performed.c*[\(SRS\\_Ocu\\_00008\)](#page-19-5)*

**[SWS\_Ocu\_00053]** dThe function Ocu\_StartChannel shall be reentrant if it is called

**[SWS\_Ocu\_00054]** dThe state of the selected channel shall be set to "RUNNING" If

<span id="page-31-4"></span>**[SWS\_Ocu\_00055]** dIf the function Ocu\_StartChannel is called on a channel in the state "RUNNING", then the function shall raise the error OCU\_E\_BUSY and return

<span id="page-31-2"></span>**[SWS\_Ocu\_00056]** dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_StartChannel shall raise the error OCU\_E\_PARAM\_IN-

32 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

the function Ocu\_StartChannel has been successfully performed.c*()*

without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

E\_NOT\_OK Channel was not started

UNINIT.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

[Ocu\\_ChannelType](#page-26-6) ChannelNumber

return without any action.c*()*

<span id="page-31-0"></span>**8.3.3 Ocu\_StartChannel**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ocu.h

for different channels.c*()*

c*[\(SRS\\_Ocu\\_00008\)](#page-19-5)*

*Sync/Async* Synchronous

*Service Name* Ocu\_StartChannel

*Syntax* Std\_ReturnType Ocu\_StartChannel (

*Reentrancy* Reentrant for different channel numbers

*Description* Service to start an OCU channel.

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

*Return value* Std\_ReturnType E\_OK Channel was started

)

<span id="page-31-5"></span>**[SWS\_Ocu\_00051]** d

*[BSW\\_00171\)](#page-15-3)*

VALID\_CHANNEL and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_-](#page-17-1)*

<span id="page-32-2"></span>**[SWS\_Ocu\_00057]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_StartChannel shall raise the error OCU\_E\_ UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_-](#page-20-3)*

<span id="page-32-4"></span>**[SWS\_Ocu\_00059]** dThe function Ocu\_StopChannel shall stop an OCU channel by

**[SWS\_Ocu\_00060]** dThe function Ocu\_StopChannel shall not stop the free-running

Note: This is due to the fact that a free-running counter can be associated with more than one Ocu channel. Therefore, stopping that counter will harm the operation of the

**[SWS\_Ocu\_00061]** dThe function Ocu\_StopChannel shall be reentrant if it is called for

**[SWS\_Ocu\_00062]** dThe state of the selected channel shall be set to "STOPPED"if

**[SWS\_Ocu\_00063]** dIf the function Ocu\_StopChannel is called on a channel in the state "STOPPED", then the function shall leave without any action (no change of the

<span id="page-32-1"></span>**[SWS\_Ocu\_00064]** dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the con-

33 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

halting compare match configured actions for this channel.c*[\(SRS\\_Ocu\\_00008\)](#page-19-5)*

[Ocu\\_ChannelType](#page-26-6) ChannelNumber

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

<span id="page-32-0"></span>**8.3.4 Ocu\_StopChannel**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

c*[\(SRS\\_Ocu\\_00008\)](#page-19-5)*

other channel(s).

different channels.c*()*

*Sync/Async* Synchronous

*Service Name* Ocu\_StopChannel

*Syntax* void Ocu\_StopChannel (

)

*Description* Service to stop an OCU channel.

counter associated with a channel.c*()*

*Reentrancy* Reentrant for different channel numbers

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

the function Ocu\_StopChannel is successfully performed.c*()*

channel state), and shall not raise a development error.c*()*

<span id="page-32-3"></span>**[SWS\_Ocu\_00058]** d

*[SPAL\\_12448\)](#page-20-3)*

figuration), the function Ocu\_StopChannel shall raise the error OCU\_E\_PARAM\_IN-VALID\_CHANNEL and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_-](#page-17-1)*

<span id="page-33-3"></span>**[SWS\_Ocu\_00065]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_StopChannel shall raise the error OCU\_E\_ UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_-](#page-20-3)*

> [Ocu\\_ChannelType](#page-26-6) ChannelNumber, [Ocu\\_PinStateType](#page-27-2) PinState

PinState OCU\_LOW, OCU\_HIGH

<span id="page-33-5"></span>**[SWS\_Ocu\_00067]** dThe function Ocu\_SetPinState shall set the pin associated with

**[SWS\_Ocu\_00068]** dThe fuction Ocu\_SetPinState shall be reentrant if it is called for

**[SWS\_Ocu\_00069]** dThe function Ocu\_SetPinState shall be used only if the channel

Note: The previous requirerment also means that it shall be possible to alter the state

<span id="page-33-1"></span>**[SWS\_Ocu\_00070]** dThe function Ocu\_SetPinState shall be pre compile time configurable On/Off by the configuration parameter: OcuSetPinStateApi {OCU\_SET\_PIN\_

<span id="page-33-2"></span>**[SWS\_Ocu\_00071]** dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_SetPinState shall raise the error OCU\_E\_PARAM\_INVALID\_

34 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

*Description* Service to set immediately the level of the pin associated to an OCU channel.

the channel to the level indicated by "PinState".c*[\(SRS\\_Ocu\\_00011\)](#page-19-6)*

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

<span id="page-33-0"></span>**8.3.5 Ocu\_SetPinState**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

c*[\(SRS\\_Ocu\\_00011\)](#page-19-6)*

different channels.c*()*

is not in the RUNNING state.c*()*

of a STOPPED channel by this API.

STATE\_API}.c*[\(SRS\\_BSW\\_00171\)](#page-15-3)*

*Sync/Async* Synchronous

*Service Name* Ocu\_SetPinState

*Syntax* void Ocu\_SetPinState (

)

*Reentrancy* Reentrant for different channel numbers

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

<span id="page-33-4"></span>**[SWS\_Ocu\_00066]** d

*[SPAL\\_12448\)](#page-20-3)*

CHANNEL and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1)*

<span id="page-34-1"></span>**[SWS\_Ocu\_00072]** dIf development error detection is enabled for the OCU driver: If a pin is not associated with the channel (not defined in the configuration of the channel), the function Ocu\_SetPinState shall raise the error OCU\_E\_PARAM\_NO\_PIN and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

<span id="page-34-2"></span>**[SWS\_Ocu\_00073]** dIf development error detection is enabled for the OCU driver: If the parameter PinState is invalid (not within the range specified by the configuration), the function Ocu\_SetPinState shall raise the error OCU\_E\_PARAM\_INVALID\_STATE and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_-](#page-20-3)*

<span id="page-34-4"></span>**[SWS\_Ocu\_00074]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetPinState shall raise the error OCU\_E\_ UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_-](#page-20-3)*

<span id="page-34-3"></span>**[SWS\_Ocu\_00075]** dIf development error detection is enabled for the OCU driver: If the channel is in the RUNNING state, the function Ocu\_SetPinState shall raise the error OCU\_E\_PARAM\_INVALID\_STATE and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1)*

PinAction OCU\_SET\_LOW, OCU\_SET\_HIGH, OCU\_TOGGLE, OCU\_

DISABLE

*Description* Service to indicate the driver what shall be done automatically by hardware (if supported) upon

35 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

[Ocu\\_ChannelType](#page-26-6) ChannelNumber, [Ocu\\_PinActionType](#page-27-3) PinAction

*[SRS\\_SPAL\\_12448\)](#page-20-3)*

*[12448\)](#page-20-3)*

*[SPAL\\_12448\)](#page-20-3)*

*[SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

<span id="page-34-0"></span>**8.3.6 Ocu\_SetPinAction**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

c*[\(SRS\\_Ocu\\_00012\)](#page-19-7)*

*Sync/Async* Synchronous

*Service Name* Ocu\_SetPinAction

*Syntax* void Ocu\_SetPinAction (

)

*Reentrancy* Reentrant for different channel numbers

compare match.

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

<span id="page-34-5"></span>**[SWS\_Ocu\_00076]** d

<span id="page-35-7"></span>**[SWS\_Ocu\_00077]** dThe function Ocu\_SetPinAction shall set the action to be performed by hardware automatically, at the next compare match in the corresponding

**[SWS\_Ocu\_00078]** dThe fuction OCU Ocu\_SetPinAction shall be reentrant if it is

<span id="page-35-1"></span>**[SWS\_Ocu\_00079]** dThe function Ocu\_SetPinAction shall be pre compile time configurable by the configuration parameter: OcuSetPinActionApi {OCU\_SET\_PIN\_AC-

<span id="page-35-2"></span>**[SWS\_Ocu\_00080]** dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_SetPinAction shall raise the error OCU\_E\_PARAM\_INVALID\_ CHANNEL and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1)*

<span id="page-35-3"></span>**[SWS\_Ocu\_00081]** dIf development error detection is enabled for the OCU driver: If a pin is not associated with the channel (not defined in the configuration of the channel), the function Ocu\_SetPinAction shall raise the error OCU\_E\_PARAM\_NO\_PIN and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

<span id="page-35-4"></span>**[SWS\_Ocu\_00082]** dIf development error detection is enabled for the OCU driver: If the parameter PinAction is invalid (not within the range specified by the type), the function Ocu\_SetPinAction shall raise the error OCU\_E\_PARAM\_INVALID\_ACTION and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_-](#page-20-3)*

<span id="page-35-5"></span>**[SWS\_Ocu\_00083]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetPinAction shall raise the error OCU\_E\_ UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_-](#page-20-3)*

**[SWS\_Ocu\_00084]** dIf a pin is associated with a channel; the relevant action with this

5

36 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

OCU channel.c*[\(SRS\\_Ocu\\_00012\)](#page-19-7)*

called for different channels.c*()*

TION\_API}.c*[\(SRS\\_BSW\\_00171\)](#page-15-3)*

*[SRS\\_SPAL\\_12448\)](#page-20-3)*

*[12448\)](#page-20-3)*

*[SPAL\\_12448\)](#page-20-3)*

<span id="page-35-0"></span>**8.3.7 Ocu\_GetCounter**

*Service ID [hex]* 0x06

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Ocu\_GetCounter

<span id="page-35-6"></span>**[SWS\_Ocu\_00085]** d

pin shall be performed upon compare match.c*()*

*Syntax* [Ocu\\_ValueType](#page-26-7) Ocu\_GetCounter (

)

[Ocu\\_ChannelType](#page-26-6) ChannelNumber

4

<span id="page-36-4"></span>**[SWS\_Ocu\_00086]** dThe function Ocu\_GetCounter shall read and return the value of

<span id="page-36-1"></span>**[SWS\_Ocu\_00088]** dThe function Ocu\_GetCounter shall be pre compile time configurable by the configuration parameter: OcuGetCounterApi {OCU\_GET\_COUNTER\_

<span id="page-36-2"></span>**[SWS\_Ocu\_00089]** dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_GetCounter shall raise the error OCU\_E\_PARAM\_INVALID\_ CHANNEL and shall return the value "0".c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1)*

<span id="page-36-3"></span>**[SWS\_Ocu\_00090]** dIf development error detection is enabled for the OCU driver: if the driver is not initialized, then the function Ocu\_GetCounterValue shall raise the error OCU\_E\_UNINIT and shall return the value "0".c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_-](#page-17-1)*

ChannelNumber Numeric identifier of the OCU channel

ticks.

5

37 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

ReferenceValue Value given by the upper layer and used as a base to determine

AbsoluteValue Value to compare with the content of the counter. This value is in

whether to call the notification before the function exits or not.

the counter of the channel indicated by ChannelNumber.c*[\(SRS\\_Ocu\\_00009\)](#page-19-8)*

**[SWS\_Ocu\_00087]** dThe function Ocu\_GetCounter shall be re-entrant.c*()*

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

*Return value* [Ocu\\_ValueType](#page-26-7) Content of the counter in ticks

*Description* Service to read the current value of the counter.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ocu.h

API}.c*[\(SRS\\_BSW\\_00171\)](#page-15-3)*

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

<span id="page-36-5"></span>**[SWS\_Ocu\_00091]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-36-0"></span>**8.3.8 Ocu\_SetAbsoluteThreshold**

*Service Name* Ocu\_SetAbsoluteThreshold

)

*Reentrancy* Reentrant for different channel numbers

*Syntax* [Ocu\\_ReturnType](#page-28-6) Ocu\_SetAbsoluteThreshold (

[Ocu\\_ChannelType](#page-26-6) ChannelNumber, [Ocu\\_ValueType](#page-26-7) ReferenceValue, [Ocu\\_ValueType](#page-26-7) AbsoluteValue

*[SRS\\_SPAL\\_12448\)](#page-20-3)*

c*[\(SRS\\_Ocu\\_00009\)](#page-19-8)*

already occured) during the current Refence Interval, as a result

of setting the new threshold value.

4

<span id="page-37-3"></span>**[SWS\_Ocu\_00092]** dThe function Ocu\_SetAbsoluteThreshold shall set the channel threshold (the compare value) to the value given by AbsoluteValue.c*[\(SRS\\_Ocu\\_00010\)](#page-19-9)*

**[SWS\_Ocu\_00093]** dThe fuction Ocu\_SetAbsoluteThreshold shall be reentrant if it is

<span id="page-37-0"></span>**[SWS\_Ocu\_00094]** dThe function Ocu\_SetAbsoluteThreshold shall be pre compile time configurable On/Off by the configuration parameter: OcuSetAbsoluteThreshold

<span id="page-37-2"></span>**[SWS\_Ocu\_00095]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetAbsoluteThreshold shall raise the error OCU\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_-](#page-17-1)*

<span id="page-37-1"></span>**[SWS\_Ocu\_00096]** dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_SetAbsoluteThreshold shall raise the error OCU\_E\_PARAM\_ INVALID\_CHANNEL and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_-](#page-17-1)*

Note: ReferenceValue is information from the upper layer. With the combination of the ReferenceValue and the AbsoluteValue an interval (defined as 'Reference Interval', green area in the pictures below) is provided to take into account the fact that the counter is running continuously and there might be a delay between the request from a caller to update the compare threshold and the actual modification of this threshold.

To simplify the description here, we postulate that due to internal MCU and peripheral

• Before the actual compare is made, this might even be within the same clock

• After the actual compare is made, this might even be within the same clock cycle

• **Case 1** The threshold is actually written before the target compare match occurs.

As shown with the following example Ocu\_SetAbsoluteThreshold(1,30,35); in the pic-

38 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

timings the write action to a HW compare register is always done:

*Return value* [Ocu\\_ReturnType](#page-28-6) Tells the caller whether the compare match will occur (or has

*Description* Service to set the value of the channel threshold using an absolute input data.

Api {OCU\_SET\_ABSOLUTE\_THRESHOLD\_API}.c*[\(SRS\\_BSW\\_00171\)](#page-15-3)*

*Parameters (out)* None

*Available via* Ocu.h

called for different channels.c*()*

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

cycle (case1)

(case2)

tures below.

c*[\(SRS\\_Ocu\\_00010\)](#page-19-9)*

**Figure 8.1: Threshold actually written before the target compare match occurs**

**Figure 8.2: Threshold actually written after the target compare match occurs**

The Reference Interval takes into account the possible rollover of the counter as shown

**Figure 8.3: Definition of a Reference Interval**

As a result of the cases explained above, the expected behaviour of the driver is as

39 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

• Notification to the upper layer is done only upon Compare Match (hardware): therefore there shall be a unique (at most, see further below about how to man-

in the figure below.

follows.

Ocu\_SetAbsoluteThreshold(1,70,20);

Example for a counter that runs from 0 to 255.

• **Case 2** The threshold is written after the targeted compare match has occurred.

age written threshold values) notification for each written value of the threshold

• The API 'Ocu\_SetAbsoluteThreshold' shall return a status to inform the caller

**–** or the writing was done outside the current Reference Interval. (Case2)

**[SWS\_Ocu\_00098]** dAfter setting a new threshold value, the API Ocu\_SetAbsolute Threshold shall return a status to inform the caller whether the compare match will occur (or has already occured) during the current Reference Interval, as a result of

For the threshold value written during the previous call of the API Ocu\_SetAbsolute

Note: due to real time behaviour, the previously written threshold value might still produce a compare match; after the API has been called but the threshold value is not yet

**[SWS\_Ocu\_00097]** dUpon actual setting of a new threshold value, the previous threshold value (written during the last call of this API) shall no longer produce a compare

RelativeValue Value to use for computing the new threshold.

5

40 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

ready happened before the API returns)(Case 1)

This status will help the caller (application) decide on how to proceed.

Threshold, the expected behaviour of the driver is as follows:

*Syntax* [Ocu\\_ReturnType](#page-28-6) Ocu\_SetRelativeThreshold (

[Ocu\\_ChannelType](#page-26-6) ChannelNumber, [Ocu\\_ValueType](#page-26-7) RelativeValue

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

The previously written threshold value is erased by the current call.

**–** The writing was done inside the current Reference Interval (before actual compare match, it is even possible that the Compare Match might have al-

during each Reference Interval.

setting the new threshold value.c*()*

<span id="page-39-0"></span>**8.3.9 Ocu\_SetRelativeThreshold**

*Service Name* Ocu\_SetRelativeThreshold

)

*Reentrancy* Reentrant for different channel numbers

whether:

actually changed.

<span id="page-39-1"></span>**[SWS\_Ocu\_00100]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

match.c*()*

already occured) during the current Refence Interval, as a result

of setting the new threshold value.

4 *Return value* [Ocu\\_ReturnType](#page-28-6) Tells the caller whether the compare match will occur (or has

*Description* Service to set the value of the channel threshold relative to the current value of the counter.

• On entry, the API reads the counter value (ReadValue). Then the new threshold

The rest of the behaviour is then the same as for the API Ocu\_SetAbsoluteThreshold where the reference value is now ReadValue, and the Reference Interval is between Readvalue and the new programmed threshold (NewThresholdValue) as shown in the

**Figure 8.4: Example with OcuSetRelativeThreshold(1,5)**

Note: As for the API Ocu\_SetAbsoluteThreshold, the possible rollover of the counter is also included in the Reference Interval as shown in the figure below. Example with Ocu\_SetRelativeThreshold(1,20), with ReadValue equals to 253. As a result, this API

41 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

behaves like Ocu\_SetAbsoluteThreshold, hence the requirements below.

value is computed and written according to the following formula:

*Available via* Ocu.h

The behaviour of this API is as follows.

NewThresholdValue = ReadValue + RelativeValue.

Example with Ocu\_SetRelativeThreshold(1,5);

c*[\(SRS\\_Ocu\\_00010\)](#page-19-9)*

picture below.

**Figure 8.5: Taking into account the roll over of the counter**

**[SWS\_Ocu\_00101]** dThe function Ocu\_SetRelativeThreshold shall add RelativeValue to the value of the counter on entering the function to compute the new threshold

**[SWS\_Ocu\_00106]** dAfter setting a new threshold value, the API Ocu\_SetRelative Threshold shall return a status to inform the caller whether the compare match will occur (or has already occured) during the current Reference Interval, as a result of

**[SWS\_Ocu\_00107]** dUpon actual setting of a new threshold value (absolute or rela-

**[SWS\_Ocu\_00102]** dThe fuction OCU Ocu\_SetAbsoluteThreshold shall be reentrant

<span id="page-41-0"></span>**[SWS\_Ocu\_00103]** dThe function Ocu\_SetRelativeThreshold shall be pre compile time configurable On/Off by the configuration parameter: OcuSetRelativeThresholdApi

<span id="page-41-2"></span>**[SWS\_Ocu\_00104]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetRelativeThreshold shall raise the error OCU\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_-](#page-17-1)*

<span id="page-41-1"></span>**[SWS\_Ocu\_00105]** dIf development error detection is enabled for the OCU driver: if the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_SetRelativeThreshold shall raise the error OCU\_E\_PARAM\_ INVALID\_CHANNEL and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_-](#page-17-1)*

42 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

tive), the previous threshold value shall no longer produce a compare match.c*()*

{OCU\_SET\_RELATIVE\_THRESHOLD\_API}.c*[\(SRS\\_BSW\\_00171\)](#page-15-3)*

relative to the counter.c*()*

setting the new threshold value.c*()*

if it is called for different channels.c*()*

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

<span id="page-42-0"></span>**8.3.10 Ocu\_DisableNotification**

*Service Name* Ocu\_DisableNotification

)

pare match notification.c*[\(SRS\\_Ocu\\_00007\)](#page-19-10)*

NOTIFICATION\_SUPPORTED}.c*[\(SRS\\_BSW\\_00171\)](#page-15-3)*

*[BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

is called for different channels.c*()*

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

*[SRS\\_SPAL\\_12448\)](#page-20-3)*

*Syntax* void Ocu\_DisableNotification (

*Reentrancy* Reentrant for different channel numbers

[Ocu\\_ChannelType](#page-26-6) ChannelNumber

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

*Description* This service is used to disable notifications from an OCU channel.

<span id="page-42-6"></span>**[SWS\_Ocu\_00109]** dThe function Ocu\_DisableNotification shall disable the OCU com-

**[SWS\_Ocu\_00110]** dThe fuction OCU Ocu\_DisableNotification shall be reentrant if it

<span id="page-42-1"></span>**[SWS\_Ocu\_00111]** dThe function Ocu\_DisableNotification shall be pre compile time configurable On/Off by the configuration parameter: OcuNotificationSupported {OCU\_

<span id="page-42-4"></span>**[SWS\_Ocu\_00112]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_DisableNotification shall raise the error OCU\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_-](#page-17-1)*

<span id="page-42-2"></span>**[SWS\_Ocu\_00113]** dIf development error detection is enabled for the OCU driver: If the parameter Channel is invalid (not within the range specified by configuration), the function Ocu\_DisableNotification shall raise the error OCU\_E\_PARAM\_INVALID\_ CHANNEL and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1)*

<span id="page-42-3"></span>**[SWS\_Ocu\_00114]** dIf development error detection is enabled for the OCU driver: If the notification function is the NULL pointer, the function Ocu\_DisableNotification shall raise the error OCU\_E\_NO\_VALID\_NOTIF and return without any action.c*[\(SRS\\_-](#page-15-1)*

43 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

<span id="page-42-5"></span>**[SWS\_Ocu\_00108]** d

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

c*[\(SRS\\_Ocu\\_00007\)](#page-19-10)*

*Sync/Async* Synchronous

<span id="page-43-0"></span>**8.3.11 Ocu\_EnableNotification**

*Service Name* Ocu\_EnableNotification

*Syntax* void Ocu\_EnableNotification (

*Reentrancy* Reentrant for different channel numbers

)

[Ocu\\_ChannelType](#page-26-6) ChannelNumber

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

*Description* This service is used to enable notifications from an OCU channel.

pare match notification of the indexed channel.c*[\(SRS\\_Ocu\\_00007\)](#page-19-10)*

NOTIFICATION\_SUPPORTED}.c*[\(SRS\\_BSW\\_00171\)](#page-15-3)*

*[BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

<span id="page-43-6"></span>**[SWS\_Ocu\_00116]** dThe function Ocu\_EnableNotification shall enable the OCU com-

**[SWS\_Ocu\_00117]** dThe function Ocu\_EnableNotification shall be reentrant if it is

<span id="page-43-1"></span>**[SWS\_Ocu\_00118]** dThe function Ocu\_EnableNotification shall be pre compile time configurable On/Off by the configuration parameter: OcuNotificationSupported {OCU\_

<span id="page-43-4"></span>**[SWS\_Ocu\_00119]** dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_EnableNotification shall raise the error OCU\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-1) [SRS\\_BSW\\_-](#page-17-1)*

<span id="page-43-2"></span>**[SWS\_Ocu\_00120]** dIf development error detection is enabled for the OCU driver: If the parameter Channel is invalid (not within the range specified by configuration), then the function Ocu\_EnableNotification shall raise the error OCU\_E\_PARAM\_INVALID\_ CHANNEL and return without any action.c*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1)*

<span id="page-43-3"></span>**[SWS\_Ocu\_00121]** dIf development error detection is enabled for the OCU driver: If the notification function is the NULL pointer, the function Ocu\_EnableNotification shall raise the error OCU\_E\_NO\_VALID\_NOTIF and return without any action.c*[\(SRS\\_-](#page-15-1)*

44 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

<span id="page-43-5"></span>**[SWS\_Ocu\_00115]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

called for different channels.c*()*

*[00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

*[SRS\\_SPAL\\_12448\)](#page-20-3)*

c*[\(SRS\\_Ocu\\_00007\)](#page-19-10)*

*Sync/Async* Synchronous

<span id="page-44-0"></span>**8.3.12 Ocu\_GetVersionInfo**

*Service Name* Ocu\_GetVersionInfo

*Syntax* void Ocu\_GetVersionInfo (

)

Std\_VersionInfoType\* versioninfo

*Description* This service returns the version information of this module.

mation of this module. The version information includes:

INFO\_API}.c*[\(SRS\\_BSW\\_00407,](#page-18-2) [SRS\\_BSW\\_00411\)](#page-18-3)*

*[\(SRS\\_BSW\\_00323,](#page-15-1) [SRS\\_BSW\\_00386,](#page-17-1) [SRS\\_SPAL\\_12448\)](#page-20-3)*

• Vendor specific version numbers.

*Parameters (out)* versioninfo Pointer to where to store the version information of this module

<span id="page-44-3"></span>**[SWS\_Ocu\_00123]** dThe function Ocu\_GetVersionInfo shall return the version infor-

<span id="page-44-4"></span>**[SWS\_Ocu\_00124]** dThe function Ocu\_GetVersionInfo shall be pre compile time configurable On/Off by the configuration parameter: OcuVersionInfoApi {OCU\_VERSION\_

**[SWS\_Ocu\_00125]** dIf source code for caller and callee of Ocu\_GetVersionInfo is available; the OCU driver should realize Ocu\_GetVersionInfo as a macro, defined in

<span id="page-44-2"></span>**[SWS\_Ocu\_00126]** dIf development error detection is enabled for the OCU driver, the function Ocu\_GetVersionInfo shall raise development error OCU\_E\_PARAM\_ POINTER if parameter versioninfo is a null pointer, and return without any action.c

Since the OCU Driver is a module on the lowest architectural layer it doesn't provide

45 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**[SWS\_Ocu\_00122]** d

*Service ID [hex]* 0x09

*Return value* None

*Available via* Ocu.h

• Module Id

• Vendor Id

c*[\(SRS\\_BSW\\_00407\)](#page-18-2)*

the module's header file.c*()*

<span id="page-44-1"></span>**8.4 Callback notifications**

any call-back functions for lower layer modules.

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-45-0"></span>**8.5 Scheduled functions**

<span id="page-45-1"></span>**8.6 Expected interfaces**

<span id="page-45-2"></span>**8.6.1 Mandatory interfaces**

<span id="page-45-3"></span>**8.6.2 Optional interfaces**

<span id="page-45-4"></span>**8.6.3 Configurable interfaces**

*Sync/Async* Synchronous

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

are not fixed because they are configurable.

*Service Name* Ocu\_Notification\_<Channel>

*Syntax* void Ocu\_Notification\_<Channel> ( void )

*Reentrancy* Reentrancy of this API call depends on the user code

of the module.

c*()*

**[SWS\_Ocu\_00127]** d

<span id="page-45-5"></span>**[SWS\_Ocu\_00128]** d

scheduled functions.

The OCU driver offers only synchronous services and therefore doesn't need any

This section defines all interfaces, which are required to fulfill an optional functionality

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

5

46 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

Det\_ReportError Det.h Service to report development errors.

In this chapter all interfaces required from other modules are listed.

This module does not require any mandatory interfaces.

*API Function Header File Description*

4

c*[\(SRS\\_BSW\\_00359,](#page-17-5) [SRS\\_BSW\\_00360,](#page-17-6) [SRS\\_SPAL\\_00157\)](#page-19-11)* The notification prototype Ocu\_Notification\_<channel#> is for the notification callback function provided by

<span id="page-46-0"></span>**[SWS\_Ocu\_00129]** dThe OCU driver shall call the function Ocu\_Notification\_<Channel#> according to the last call of Ocu\_EnableNotification/Ocu\_DisableNotification for channel <Channel#>, if there's a compare match on that channel.c*[\(SRS\\_-](#page-19-11)*

(if needed by hardware) associated with the notification Ocu\_Notification\_<Channel#>c

<span id="page-46-1"></span>**[SWS\_Ocu\_00132]** dIf the NULL pointer is configured for a notification call-back, then

**[SWS\_Ocu\_00133]** dWhen the notification mechanism is disabled, the OCU driver

47 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

*Description* This notification function is called when a compare match occurs on the associated channel.

*Return value* None

*Available via* <none>

*[SPAL\\_00157\)](#page-19-11)*

*[\(SRS\\_SPAL\\_12129\)](#page-20-5)*

shall send no notification.c*()*

the upper layer and shall be implemented by the user.

no call-back shall be executed.c*[\(SRS\\_SPAL\\_12056\)](#page-19-12)*

<span id="page-46-2"></span>**[SWS\_Ocu\_00130]** dThe OCU driver shall reset the interrupt flag

<span id="page-47-0"></span>**9 Sequence diagrams**

**Figure 9.1: Ocu Initialization**

48 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

<span id="page-47-1"></span>**9.1 Initialization**

<span id="page-48-0"></span>**9.2 De-initialization**

**Figure 9.2: Ocu De-initialization**

<span id="page-49-0"></span>**9.3 Using the Ocu Notifications**

<span id="page-49-1"></span>**9.4 Ocu\_SetPinState**

**Figure 9.3: Enable and disable notifications**

**Figure 9.4: Ocu driver sets the pin state**

<span id="page-50-0"></span>**9.5 Ocu\_SetPinAction**

(Ocu\_SetRelativeThreshold).

<span id="page-50-1"></span>**9.6 Setting a new compare threshold**

**Figure 9.5: Change the pin state upon compare match**

Refer to the chapters [8.3.8](#page-36-0) (Ocu\_SetAbsoliteThreshold) and [8.3.9](#page-39-0)

<span id="page-51-0"></span>**10 Configuration specification**

<span id="page-51-1"></span>**10.1 How to read this chapter**

• AUTOSAR Layered Software Architecture [\[4\]](#page-9-6)

• AUTOSAR ECU Configuration Specification[\[3\]](#page-9-5)

TOSAR configuration metamodel in detail.

<span id="page-51-2"></span>**10.1.1 Configuration and configuration parameters**

SWS\_BSWGeneral.

ECU configuration.

configuration point in time.

<span id="page-51-3"></span>**10.1.2 Containers**

uration Specification document.

OCU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-51-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-53-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

this document describes the AUTOSAR configuration methodology and the AU-

The following is only a short survey of the topic and it will not replace the ECU Config-

Configuration parameters define the variability of the generic part(s) of an implementation of a module. This means that only generic or configurable module implementation can be adapted to the environment (software/hardware) in use during system and/or

The configuration of parameters can be achieved at different times during the software process: before compile time, before link time or after build time. In the following, the term "configuration class" (of a parameter) shall be used in order to refer to a specific

52 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

Containers structure the set of configuration parameters. This means:

• all configuration parameters are kept in containers.

In addition to this section, it is highly recommended to read the documents:

intend to leave Chapter [10.1](#page-51-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-67-0) specifies published information of the module OCU.

• (sub-) containers can reference (sub-) containers. It is possible to assign a multiplicity to these references. The multiplicity then defines the possible number of

Pre-compile time - specifies whether the configuration parameter shall be of configura-

x The configuration parameter shall be of configuration class

– The configuration parameter shall never be of configuration

Link time - specifies whether the configuration parameter shall be of configuration class

x The configuration parameter shall be of configuration class

– The configuration parameter shall never be of configuration

Post Build - specifies whether the configuration parameter shall be of configuration

x The configuration parameter shall be of configuration class

– The configuration parameter shall never be of configuration

53 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

L Loadable - the configuration parameter shall be of

M Multiple - the configuration parameter shall be of

Link time.

class Link time.

Post Build and no specific implementation is required.

parameter set resides in the ECU.

function of the module.

class Post Build.

configuration class Post Build and only one configuration

configuration class Post Build and is selected out of a set of multiple parameters by passing a dedicated pointer to the init

Pre-compile time.

class Pre-compile time.

instances of the contained parameters.

The following tables consist of three sections:

• the configuration parameter section

• the section of included/referenced containers

Label Description

Label Description

Label Description

• the general section

tion class Pre-compile time or not

Link time or not

class Post Build or not

<span id="page-52-0"></span>**10.1.3 Specification template for configuration parameters**

<span id="page-53-0"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-21-0) and Chapter [8.](#page-26-0)

**SWS Item [ECUC\_Ocu\_00136]**

**Module Name** Ocu

**Post-Build Variant Support** true

<span id="page-53-1"></span>**10.2.1 Ocu**

**Included Containers**

pings which are not supported by the implementation.c*()*

**Description** Configuration of Ocu (Output Compare Unit) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[OcuConfigurationOfOptionalApis](#page-56-1) 1 Configuration of optional APIs.

**Container Name Multiplicity Scope / Dependency**

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Ocu\_00170]** dThe OCU module shall reject configurations with partition map-

[OcuConfigSet](#page-59-1) 1 This container is the base of a Configuration Set, which contains

54 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

[OcuGeneral](#page-54-1) 1 This container contains the module-wide configuration

<span id="page-53-2"></span>the configured OCU channels. This way, different configuration

sets can be defined for post-build process.

parameters of the OCU Driver.

**Figure 10.1: Ocu configuration**

**[SWS\_Ocu\_CONSTR\_00001]** dThe ECUC partitions referenced by OcuKernelEcuc PartitionRef shall be a subset of the ECUC partitions referenced by OcuEcucPartition

**Description** This container contains the module-wide configuration parameters of the OCU Driver.

<span id="page-54-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled. 5

55 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Description** Switches the development error detection and notification on or off.

<span id="page-54-0"></span>**10.2.2 OcuGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_Ocu\_00137]**

**SWS Item [ECUC\_Ocu\_00138] Parameter Name** OcuDevErrorDetect **Parent Container** [OcuGeneral](#page-54-1)

**Container Name** OcuGeneral **Parent Container** [Ocu](#page-53-2)

Ref.c*()*

4

**Link time** –

**Post-build time** –

**Description** Maps the OCU driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the OCU kernel to zero or one ECUC partitions to assign the driver kernel to a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Ocu\_CONSTR\_00004]** dIf OcuEcucPartitionRef references one or more ECUC partitions, OcuKernelEcucPartitionRef shall have a multiplicity of one and reference

56 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

the OCU driver is mapped to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

certain core. The ECUC partition referenced is a subset of the ECUC partitions where

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [OcuGeneral](#page-54-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

one of these ECUC partitions as wellc*()*

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Ocu\_00168] Parameter Name** OcuKernelEcucPartitionRef

**Type** Reference to EcucPartition

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Ocu\_00167] Parameter Name** OcuEcucPartitionRef **Parent Container** [OcuGeneral](#page-54-1)

**Type** Reference to EcucPartition

**Type** EcucBooleanParamDef

<span id="page-56-1"></span>**Figure 10.2: Ocu General Configuration**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

57 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Description** Adds / removes the service Ocu\_GetCounter() from the code.

<span id="page-56-0"></span>**10.2.3 OcuConfigurationOfOptionalApis**

**Container Name** OcuConfigurationOfOptionalApis

**Description** Configuration of optional APIs.

**Parent Container** [OcuConfigurationOfOptionalApis](#page-56-1)

**Description** Adds / removes the service Ocu\_DeInit() from the code.

**SWS Item [ECUC\_Ocu\_00139]**

**SWS Item [ECUC\_Ocu\_00140] Parameter Name** OcuDeInitApi

**Type** EcucBooleanParamDef

**Parent Container** [Ocu](#page-53-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ocu\_00141] Parameter Name** OcuGetCounterApi

**Type** EcucBooleanParamDef

**Parent Container** [OcuConfigurationOfOptionalApis](#page-56-1)

**Value Configuration Class**

**Configuration Parameters**

4

**Description** Adds / removes the services Ocu\_EnableNotification() and Ocu\_DisableNotification()

**Link time** –

**Post-build time** –

**Description** Adds / removes the service Ocu\_SetAbsoluteThreshold() from the code.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

58 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Description** Adds / removes the service Ocu\_SetPinAction() from the code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

from the code.

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ocu\_00144] Parameter Name** OcuSetPinActionApi

**Type** EcucBooleanParamDef

**Parent Container** [OcuConfigurationOfOptionalApis](#page-56-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ocu\_00143]**

**Type** EcucBooleanParamDef

**Parameter Name** OcuSetAbsoluteThresholdApi **Parent Container** [OcuConfigurationOfOptionalApis](#page-56-1)

**Value Configuration Class**

**SWS Item [ECUC\_Ocu\_00142] Parameter Name** OcuNotificationSupported **Parent Container** [OcuConfigurationOfOptionalApis](#page-56-1)

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Ocu\_00145] Parameter Name** OcuSetPinStateApi

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ocu\_00147] Parameter Name** OcuVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** [OcuConfigurationOfOptionalApis](#page-56-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ocu\_00146] Parameter Name** OcuSetRelativeThresholdApi **Parent Container** [OcuConfigurationOfOptionalApis](#page-56-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Parent Container** [OcuConfigurationOfOptionalApis](#page-56-1)

**Description** Adds / removes the service Ocu\_SetPinState() from the code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Adds / removes the service Ocu\_SetRelativeThreshold() from the code.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

59 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Description** Switch to indicate that the Ocu\_GetVersionInfo() is supported.

**Figure 10.3: Ocu Configuration Of Optional Apis**

**Description** This container is the base of a Configuration Set, which contains the configured OCU

5

60 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Description** This parameter indicates the count direction for the whole OCU driver.

<span id="page-59-1"></span>channels. This way, different configuration sets can be defined for post-build process.

<span id="page-59-0"></span>**10.2.4 OcuConfigSet**

**Configuration Parameters**

**Parent Container** [Ocu](#page-53-2)

**Multiplicity** 0..1

**SWS Item [ECUC\_Ocu\_00148] Container Name** OcuConfigSet

**SWS Item [ECUC\_Ocu\_00149] Parameter Name** OcuCountdirection **Parent Container** [OcuConfigSet](#page-59-1)

**Type** EcucEnumerationParamDef

<span id="page-60-1"></span>4

**Link time** –

**Link time** –

[OcuHWSpecificSettings](#page-66-1) 0..\* This container contains Ocu-specific parameters for selecting

hardware.

[OcuChannel](#page-60-2) 1..\* Configuration of an individual OCU channel.

**Description** The physical hardware channel that is assigned to this logical channel.

**Link time** –

61 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Range**

**Default value** [OCU\\_UPCOUNTING](#page-60-1)

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ocu\_00150]**

**SWS Item [ECUC\_Ocu\_00151]**

**Type** EcucIntegerParamDef

**Parameter Name** OcuAssignedHardwareChannel

**Container Name** OcuChannel **Parent Container** [OcuConfigSet](#page-59-1)

**Parent Container** [OcuChannel](#page-60-2)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of an individual OCU channel.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

<span id="page-60-0"></span>**10.2.5 OcuChannel**

**Configuration Parameters**

**Value Configuration Class**

OCU\_DOWNCOUNTING The OCU counter will reckon from the maximum

OCU\_UPCOUNTING The OCU counter will reckon from the minimum

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

to the minimum value.

to the maximum value.

the clock source and setting optional prescalers if supported by

<span id="page-60-2"></span>Implementation is defined vendor specific.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Ocu\_00152] Parameter Name** OcuChannelId **Parent Container** [OcuChannel](#page-60-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [OcuChannel](#page-60-2)

**Range** 1 .. 32768

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ocu\_00154] Parameter Name** OcuDefaultThreshold **Parent Container** [OcuChannel](#page-60-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Ocu\_00153] Parameter Name** OcuChannelTickDuration

**Type** EcucIntegerParamDef

**Description** Channel Id of the OCU channel. This value will be assigned to the symbolic name

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Specifies the number of input clock edges (rising or falling edges) required to increase

used HW, not all values may be relevant

**Link time** –

**Link time** –

62 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Description** Value of comparison threshold used for Initialization.

channel to the physical OCU hardware channel.

**Pre-compile time** X All Variants

derived from the OcuChannel container short name. It defines the assignment of the

the channel counter by one (i.e. one counter tick). The value range depends on the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Ocu\_00155] Parameter Name** OcuHardwareTriggeredAdc

**Type** EcucIntegerParamDef

**Description** This parameter is used to allow the OCU channel to trigger an ADC channel upon

**Link time** –

**Link time** –

**Description** This parameter is used to allow the OCU channel to trigger a DMA channel upon

**Link time** –

**Link time** –

**Description** Maximum value in ticks, the counter of the OCU channel is able to count.

5

63 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

represents the DMA physical channel to trigger.

represents the ADC physical channel to trigger.

compare match, if this is supported by hardware. The value of the parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

compare match, if this is supported by hardware. The value of the parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [OcuChannel](#page-60-2)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [OcuChannel](#page-60-2)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [OcuChannel](#page-60-2)

**Multiplicity** 1

**Default value** –

**SWS Item [ECUC\_Ocu\_00157] Parameter Name** OcuMaxCounterValue

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**SWS Item [ECUC\_Ocu\_00156] Parameter Name** OcuHardwareTriggeredDMA

**Type** EcucIntegerParamDef

4

**Link time** –

**Link time** –

**Link time** –

**Description** The parameter OcuOutputPinDefaultState represents the state that a pin associated with a channel shall be set to after initialisation.

**Link time** –

**Link time** –

64 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Description** Definition of a function pointer to a Callback function.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

OCU\_HIGH The OCU channel output pin will be set to high (3

OCU\_LOW The OCU channel output pin will be set to low

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

or 5 V) when requested.

(0V) when requested.

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [OcuChannel](#page-60-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Ocu\_00160] Parameter Name** OcuOutputPinDefaultState

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ocu\_00158] Parameter Name** OcuNotification **Parent Container** [OcuChannel](#page-60-2)

**Type** EcucFunctionNameDef

**Value Configuration Class**

**SWS Item [ECUC\_Ocu\_00159] Parameter Name** OcuOutputPinUsed **Parent Container** [OcuChannel](#page-60-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OcuChannel](#page-60-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [OcuChannel](#page-60-2)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Ocu\_00170] Parameter Name** OcuHWSpecificSettingsRef

**Type** Reference to [OcuHWSpecificSettings](#page-66-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Ocu\_00169]**

**Parameter Name** OcuChannelEcucPartitionRef

**Type** Reference to EcucPartition

**Value Configuration Class**

**Description** Information about the usage of an output pin on this channel.

True: the channel uses an output pin.

**Link time** –

**Post-build time** –

**Description** Maps an OCU channel to zero or multiple ECUC partitions to limit the access to this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

65 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

**Description** Reference to the OcuHWSpecificSettings used by the OcuChannel.

the OCU driver is mapped to.

False: the channel does not use an output pin.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

channel. The ECUC partitions referenced are a subset of the ECUC partitions where

**[SWS\_Ocu\_CONSTR\_00002]** dThe ECUC partitions referenced by OcuChannelEcuc PartitionRef shall be a subset of the ECUC partitions referenced by OcuEcucPartition

**[SWS\_Ocu\_CONSTR\_00005]** dIf OcuEcucPartitionRef references one or more ECUC

**Figure 10.4: Ocu Channel Configuration**

66 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

partitions, OcuKernelEcucPartitionRef shall have a multiplicity of one and reference

**No Included Containers**

one of these ECUC partitions as wellc*()*

Ref.c*()*

<span id="page-66-0"></span>**10.2.6 OcuHWSpecificSettings**

**SWS Item [ECUC\_Ocu\_00164] Container Name** OcuHWSpecificSettings

**SWS Item [ECUC\_Ocu\_00165] Parameter Name** OcuClockSource **Parent Container** [OcuHWSpecificSettings](#page-66-1)

**Type** EcucEnumerationParamDef

specific.

**Description** This container contains Ocu-specific parameters for selecting the clock source and setting optional prescalers if supported by hardware.

<span id="page-66-1"></span>Implementation is defined vendor specific.

**Description** The OCU driver specific clock input for the unit can statically be configured to select

**Link time** –

**Link time** –

**Description** Optional OCU driver specific clock prescale factor, if supported by hardware. Implementation is defined vendor specific.

**Link time** –

**Link time** –

67 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

different clock sources if provided by hardware. Enumeration literals are defined vendor

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [OcuConfigSet](#page-59-1)

**Configuration Parameters**

**Multiplicity** 0..1

**Range** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Ocu\_00166] Parameter Name** OcuPrescale

**Parent Container** [OcuHWSpecificSettings](#page-66-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Figure 10.5: Ocu Configuration Of HW Specific Settings**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

**[SWS\_Ocu\_00169]** dThe standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[5\]](#page-9-7) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of

Additional module-specific published parameters are listed in the appendix Chapter [A](#page-68-0)

68 of 69 Document ID 615: AUTOSAR\_SWS\_OCUDriver

<span id="page-67-0"></span>**10.3 Published Information**

Basic Software Modules [\[6\]](#page-9-8).c*()*

if applicable.

<span id="page-68-0"></span>**A Not applicable requirements**

<span id="page-68-1"></span>**[SWS\_Ocu\_NA\_00156]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00159,](#page-14-3) [SRS\\_BSW\\_00167,](#page-14-4) [SRS\\_BSW\\_00170,](#page-15-4) [SRS\\_BSW\\_00383,](#page-17-7) [SRS\\_BSW\\_00375,](#page-17-8) [SRS\\_BSW\\_00416,](#page-18-4) [SRS\\_BSW\\_00168,](#page-14-5) [SRS\\_BSW\\_00423,](#page-18-5) [SRS\\_-](#page-18-6) [BSW\\_00424,](#page-18-6) [SRS\\_BSW\\_00425,](#page-18-7) [SRS\\_BSW\\_00426,](#page-18-8) [SRS\\_BSW\\_00427,](#page-18-9) [SRS\\_-](#page-19-13) [BSW\\_00428,](#page-19-13) [SRS\\_BSW\\_00429,](#page-19-14) [SRS\\_BSW\\_00432,](#page-19-15) [SRS\\_BSW\\_00433,](#page-19-16) [SRS\\_-](#page-18-10) [BSW\\_00417,](#page-18-10) [SRS\\_BSW\\_00161,](#page-14-6) [SRS\\_BSW\\_00162,](#page-14-7) [SRS\\_BSW\\_00005,](#page-14-8) [SRS\\_-](#page-18-11) [BSW\\_00415,](#page-18-11) [SRS\\_BSW\\_00164,](#page-14-9) [SRS\\_BSW\\_00325,](#page-15-5) [SRS\\_BSW\\_00342,](#page-16-7) [SRS\\_-](#page-14-10) [BSW\\_00160,](#page-14-10) [SRS\\_BSW\\_00007,](#page-14-11) [SRS\\_BSW\\_00300,](#page-15-6) [SRS\\_BSW\\_00413,](#page-18-12) [SRS\\_-](#page-16-8) [BSW\\_00347,](#page-16-8) [SRS\\_BSW\\_00305,](#page-15-7) [SRS\\_BSW\\_00307,](#page-15-8) [SRS\\_BSW\\_00310,](#page-15-9) [SRS\\_-](#page-17-9) [BSW\\_00373,](#page-17-9) [SRS\\_BSW\\_00327,](#page-15-2) [SRS\\_BSW\\_00335,](#page-16-9) [SRS\\_BSW\\_00350,](#page-16-10) [SRS\\_-](#page-18-13) [BSW\\_00408,](#page-18-13) [SRS\\_BSW\\_00410,](#page-18-14) [SRS\\_BSW\\_00348,](#page-16-11) [SRS\\_BSW\\_00353,](#page-16-12) [SRS\\_-](#page-15-10) [BSW\\_00301,](#page-15-10) [SRS\\_BSW\\_00302,](#page-15-11) [SRS\\_BSW\\_00328,](#page-16-13) [SRS\\_BSW\\_00312,](#page-15-12) [SRS\\_-](#page-14-12) [BSW\\_00006,](#page-14-12) [SRS\\_BSW\\_00357,](#page-16-14) [SRS\\_BSW\\_00377,](#page-17-10) [SRS\\_BSW\\_00304,](#page-15-13) [SRS\\_-](#page-17-11) [BSW\\_00378,](#page-17-11) [SRS\\_BSW\\_00306,](#page-15-14) [SRS\\_BSW\\_00308,](#page-15-15) [SRS\\_BSW\\_00309,](#page-15-16) [SRS\\_-](#page-17-12) [BSW\\_00358,](#page-17-12) [SRS\\_BSW\\_00414,](#page-18-15) [SRS\\_BSW\\_00359,](#page-17-5) [SRS\\_BSW\\_00360,](#page-17-6) [SRS\\_-](#page-16-15) [BSW\\_00330,](#page-16-15) [SRS\\_BSW\\_00331,](#page-16-3) [SRS\\_BSW\\_00009,](#page-14-13) [SRS\\_BSW\\_00401,](#page-17-13) [SRS\\_-](#page-15-17) [BSW\\_00172,](#page-15-17) [SRS\\_BSW\\_00010,](#page-14-14) [SRS\\_BSW\\_00333,](#page-16-16) [SRS\\_BSW\\_00003,](#page-14-15) [SRS\\_-](#page-16-17) [BSW\\_00341,](#page-16-17) [SRS\\_BSW\\_00334,](#page-16-18) [SRS\\_SPAL\\_12267,](#page-20-6) [SRS\\_SPAL\\_12461,](#page-20-2) [SRS\\_-](#page-20-7) [SPAL\\_12462,](#page-20-7) [SRS\\_SPAL\\_12463,](#page-20-8) [SRS\\_SPAL\\_12068,](#page-20-9) [SRS\\_SPAL\\_12069,](#page-20-10) [SRS\\_-](#page-20-11) [SPAL\\_12169,](#page-20-11) [SRS\\_SPAL\\_12075,](#page-20-12) [SRS\\_SPAL\\_12064,](#page-19-17) [SRS\\_SPAL\\_12067,](#page-19-18) [SRS\\_-](#page-20-13)*

*[SPAL\\_12077,](#page-20-13) [SRS\\_SPAL\\_12078,](#page-20-14) [SRS\\_SPAL\\_12092,](#page-20-15) [SRS\\_SPAL\\_12265\)](#page-20-16)*