**Document Title** Specification of OCU Driver

**Document Change History**

• Editorial changes

• Editorial changes

• Editorial changes

values

structure specification

• Updated return value for Ocu\_StartChannel

Runtime Error

changed

published

5

1 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

• Added reference to

• Minor changes in Error Tables

• Error OCU\_E\_BUSY classifed as

OcuHWSpecificSettings in OcuChannel. Multiplicity of OcuHWSpecificSettings

• Introduced MCAL Multicore Distribution

• Changed Document Status from Final to

• Removed the Ocu\_ConfigType data

• Added missing specification for enum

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

**Document Identification No** 615

ECUC\_Ocu\_00162, ECUC\_Ocu\_00163)

(ECUC\_Ocu\_00161, ECUC\_Ocu\_00162

• Updated Header File Structure

• OcuGroup set to obsolete

and ECUC\_Ocu\_00163)

SWS\_Ocu\_00135

"SRS\_BSW\_00386"

SRS\_BSW\_00434

"SRS\_SPAL\_12448"

• SWS\_Ocu\_00041 and

removed

5

2 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

• DET has been renamed

• Multicore feature (SWS\_Ocu\_00170, SWS\_Ocu\_CONSTR\_00001, SWS\_Ocu\_CONSTR\_00002)

• Renamed "default error detection" to "development error detection"

• Removed SWS\_Ocu\_00134 and

• Renamed "SRS\_BSW\_000386" to

SRS\_BSW\_00326, SRS\_BSW\_00329, SRS\_BSW\_00338, SRS\_BSW\_00355, SRS\_BSW\_00370, SRS\_BSW\_00376,

• Removed SRS\_BSW\_00157,

• Removed SRS\_BSW\_00431

• Changed "SRS\_SPAL12448" to

SWS\_Ocu\_00042 requirements are

• OCU\_E\_PARAM\_CONFIG is removed.

Added OCU\_E\_INIT\_FAILED

• Invalid requirement IDs: Updated SWS\_Ocu\_156, SWS\_Ocu\_169

4

• OcuGroup removed (ECUC\_Ocu\_00161,

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

• Set the postBuildVariantValue and

• Set the valueConfigClass and the

• Removal of automatically supported BSW requirement. Reference to SWS\_BSW\_00380 is removed.

• Removed chapter(s) on change

• Minor update of the document structure

postBuildVariantMultiplicity to false and

multiplicityConfigClass for all variants to

4

3 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

also

preCompile.

• Editorial changes

documentation

• Initial release

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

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

[7 Functional specification](#page-18-0) 19

[8 API specification](#page-24-0) 25

5 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

[8.1 Imported types](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.1 General behavior](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Version check](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Background & Rationale](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Time Unit Ticks](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 Background & Rationale](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [7.3.2 Requirements](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4 Error Classification](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.1 Development Errors](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.2 Runtime Errors](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.3 Production Errors](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4.4 Extended Production Errors](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [7.5 Error Detection](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6 Error Notification](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.7 Debug Support](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[5.1 Module DET](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Module DEM](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 Module MCU Driver](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 Module PORT](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 File structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5.1 Code file structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5.2 Header file structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Assumptions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Clock](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.2 Resources](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.3 Counting and comparing](#page-10-4) . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Limitations](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Applicability to car domains](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.2 Type definitions](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.1 Ocu\\_ChannelType](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.2 Ocu\\_ValueType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.3 Ocu\\_PinStateType](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.4 Ocu\\_PinActionType](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.5 Ocu\\_ConfigType](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.6 Ocu\\_ReturnType](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3 Function definitions](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.1 Ocu\\_Init](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.2 Ocu\\_DeInit](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.3 Ocu\\_StartChannel](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.4 Ocu\\_StopChannel](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.5 Ocu\\_SetPinState](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.6 Ocu\\_SetPinAction](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.7 Ocu\\_GetCounter](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.8 Ocu\\_SetAbsoluteThreshold](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [8.3.9 Ocu\\_SetRelativeThreshold](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [8.3.10 Ocu\\_DisableNotification](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.11 Ocu\\_EnableNotification](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.12 Ocu\\_GetVersionInfo](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.4 Callback notifications](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.5 Scheduled functions](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6 Expected interfaces](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6.1 Mandatory interfaces](#page-49-3) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6.2 Optional interfaces](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.6.3 Configurable interfaces](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . 51

[9 Sequence diagrams](#page-52-0) 53

[10 Configuration specification](#page-56-0) 57

6 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

[10.1 How to read this chapter](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.1.1 Configuration and configuration parameters](#page-56-2) . . . . . . . . . . . 57 [10.1.2 Containers](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.1.3 Specification template for configuration parameters](#page-57-0) . . . . . . 58 [10.2 Containers and configuration parameters](#page-58-0) . . . . . . . . . . . . . . . . . . 59 [10.2.1 Ocu](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2.2 OcuGeneral](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.3 OcuConfigurationOfOptionalApis](#page-61-0) . . . . . . . . . . . . . . . . . 62 [10.2.4 OcuConfigSet](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.2.5 OcuChannel](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2.6 OcuHWSpecificSettings](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74

[9.1 Initialization](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.2 De-initialization](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.3 Using the Ocu Notifications](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [9.4 Ocu\\_SetPinState](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [9.5 Ocu\\_SetPinAction](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.6 Setting a new compare threshold](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56

[10.3 Published Information](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76

[A Not applicable requirements](#page-76-0) 77

[B Change history of AUTOSAR traceable items](#page-77-0) 78

[lease R24-11](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [B.1.1 Added Specification Items in R24-11](#page-77-2) . . . . . . . . . . . . . . . 78 [B.1.2 Changed Specification Items in R24-11](#page-77-3) . . . . . . . . . . . . . 78 [B.1.3 Deleted Specification Items in R24-11](#page-77-4) . . . . . . . . . . . . . . 78 [B.1.4 Added Constraints in R24-11](#page-77-5) . . . . . . . . . . . . . . . . . . . 78 [B.1.5 Changed Constraints in R24-11](#page-77-6) . . . . . . . . . . . . . . . . . 78 [B.1.6 Deleted Constraints in R24-11](#page-77-7) . . . . . . . . . . . . . . . . . . 78

[lease R23-11](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [B.2.1 Added Specification Items in R23-11](#page-78-1) . . . . . . . . . . . . . . . 79 [B.2.2 Changed Specification Items in R23-11](#page-78-2) . . . . . . . . . . . . . 79 [B.2.3 Deleted Specification Items in R23-11](#page-78-3) . . . . . . . . . . . . . . 79 [B.2.4 Added Constraints in R23-11](#page-78-4) . . . . . . . . . . . . . . . . . . . 79 [B.2.5 Changed Constraints in R23-11](#page-78-5) . . . . . . . . . . . . . . . . . 79 [B.2.6 Deleted Constraints in R23-11](#page-78-6) . . . . . . . . . . . . . . . . . . 79

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-77-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-78-0)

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

8 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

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

9 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

value.

information.

The glossary below includes acronyms and abbreviations relevant to the OCU Driver

Acronyms and abbreviations that have a local scope appear in the glossary below.

Those that have a global scope are contained in the AUTOSAR glossary.

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-5"></span>[3] Specification of ECU Configuration

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-9-6"></span>[4] Layered Software Architecture

<span id="page-9-2"></span>**3.2 Related specification**

also valid for OCU Driver.

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-9-4), which is

Thus, General Specification on Basic Software modules [\[2\]](#page-9-4) shall be considered as

10 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

<span id="page-9-7"></span>[5] General Requirements on Basic Software Modules

additional and required specification for OCU Driver.

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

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

11 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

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

12 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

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

13 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

Hence the PORT driver has to be initialized prior to the use of OCU functions.

driver only configures local (OCU peripheral specific) resources.

<span id="page-12-1"></span>**5.1 Module DET**

<span id="page-12-2"></span>**5.2 Module DEM**

<span id="page-12-3"></span>**5.3 Module MCU Driver**

the clock settings of the OCU hardware.

by this module.

ripherals.

<span id="page-12-4"></span>**5.4 Module PORT**

<span id="page-13-0"></span>**5.5 File structure**

<span id="page-13-3"></span>**[SWS\_Ocu\_00001]**

<span id="page-13-1"></span>**5.5.1 Code file structure**

<span id="page-13-2"></span>**5.5.2 Header file structure**

dOcu.c shall include Ocu.h and Det.h.c

<span id="page-13-4"></span>**[SWS\_Ocu\_00006]**

*Upstream requirements:* [SRS\\_BSW\\_00419,](#page-16-0) [SRS\\_BSW\\_00346,](#page-15-0) [SRS\\_BSW\\_00314](#page-14-1)

*Upstream requirements:* [SRS\\_BSW\\_00415,](#page-16-1) [SRS\\_BSW\\_00456,](#page-16-2) [SRS\\_BSW\\_00447](#page-16-3)

- Ocu\_Lcfg.c - for link time configurable parameters and

- Ocu\_PBcfg.c - for post build time configurable parameters.

dThe code file structure shall not be defined completely within this specification. At this point it shall be pointed out that the code-file structure shall include the following files

These files shall contain all link time and post-build time configurable parameters.c

<span id="page-14-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-14-14"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-14-2"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-14-9"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-12"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-14-1"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-14-15"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-14-5"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-7"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-14-11"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

information

<span id="page-14-8"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-14-3"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

<span id="page-14-10"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

unit

pre-compile-time

**Requirement Description Satisfied by**

version and identification information

pre-processor check of the versions of all imported include files

component that is not required in the ECU shall be configurable at

separate the interrupt frame definition

Module file shall provide version numbers in the header file

Modules shall check passed API

<span id="page-14-6"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Ocu\\_00016\]](#page-20-5)

strictly separate error and status

configuration of Basic SW modules shall be preferably in physical time

<span id="page-14-4"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Ocu\\_00015\]](#page-20-6) [\[SWS\\_Ocu\\_00016\]](#page-20-5)

5

15 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

from the service routine

parameters for validity

<span id="page-14-13"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Ocu\\_00053\]](#page-32-1) [\[SWS\\_Ocu\\_00061\]](#page-33-0)

able to initialize variables and hardware in a separate initialization

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[SWS\\_Ocu\\_00169\]](#page-75-1)

[\[SWS\\_Ocu\\_00012\]](#page-19-2)

[\[SWS\\_Ocu\\_00117\]](#page-47-2)

[\[SWS\\_Ocu\\_00001\]](#page-13-3)

[\[SWS\\_Ocu\\_00169\]](#page-75-1)

[\[SWS\\_Ocu\\_00016\]](#page-20-5)

[\[SWS\\_Ocu\\_00046\]](#page-30-0)

[\[SWS\\_Ocu\\_91001\]](#page-21-2)

[\[SWS\\_Ocu\\_00013\]](#page-20-7)

[\[SWS\\_Ocu\\_00035\]](#page-27-3) [\[SWS\\_Ocu\\_00036\]](#page-28-0)

[\[SWS\\_Ocu\\_00049\]](#page-31-1) [\[SWS\\_Ocu\\_00070\]](#page-35-0) [\[SWS\\_Ocu\\_00079\]](#page-36-1) [\[SWS\\_Ocu\\_00088\]](#page-38-1) [\[SWS\\_Ocu\\_00094\]](#page-40-0) [\[SWS\\_Ocu\\_00103\]](#page-44-0) [\[SWS\\_Ocu\\_00111\]](#page-46-0) [\[SWS\\_Ocu\\_00118\]](#page-47-1)

[\[SWS\\_Ocu\\_00068\]](#page-34-1) [\[SWS\\_Ocu\\_00078\]](#page-36-2) [\[SWS\\_Ocu\\_00087\]](#page-38-2) [\[SWS\\_Ocu\\_00093\]](#page-39-1) [\[SWS\\_Ocu\\_00102\]](#page-44-1) [\[SWS\\_Ocu\\_00110\]](#page-46-1)

[\[SWS\\_Ocu\\_00016\]](#page-20-5) [\[SWS\\_Ocu\\_00056\]](#page-32-2) [\[SWS\\_Ocu\\_00064\]](#page-33-1) [\[SWS\\_Ocu\\_00071\]](#page-35-1) [\[SWS\\_Ocu\\_00072\]](#page-35-2) [\[SWS\\_Ocu\\_00073\]](#page-35-3) [\[SWS\\_Ocu\\_00075\]](#page-35-4) [\[SWS\\_Ocu\\_00080\]](#page-37-0) [\[SWS\\_Ocu\\_00081\]](#page-37-1) [\[SWS\\_Ocu\\_00082\]](#page-37-2) [\[SWS\\_Ocu\\_00089\]](#page-38-3) [\[SWS\\_Ocu\\_00096\]](#page-40-1) [\[SWS\\_Ocu\\_00105\]](#page-45-1) [\[SWS\\_Ocu\\_00113\]](#page-46-2) [\[SWS\\_Ocu\\_00114\]](#page-46-3) [\[SWS\\_Ocu\\_00120\]](#page-48-1) [\[SWS\\_Ocu\\_00121\]](#page-48-2) [\[SWS\\_Ocu\\_00126\]](#page-49-4)

[\[SWS\\_Ocu\\_00017\]](#page-21-1) [\[SWS\\_Ocu\\_00127\]](#page-50-2)

[\[SWS\\_Ocu\\_00017\]](#page-21-1) [\[SWS\\_Ocu\\_00019\]](#page-22-4) [\[SWS\\_Ocu\\_00020\]](#page-22-5) [\[SWS\\_Ocu\\_00021\]](#page-22-6)

[\[SWS\\_Ocu\\_00035\]](#page-27-3) [\[SWS\\_Ocu\\_00036\]](#page-28-0)

4

[\[SWS\\_Ocu\\_00035\]](#page-27-3)

[\[SWS\\_Ocu\\_00001\]](#page-13-3)

[\[SWS\\_Ocu\\_00027\]](#page-24-4)

[\[SWS\\_Ocu\\_00128\]](#page-50-3)

[\[SWS\\_Ocu\\_00128\]](#page-50-3)

[\[SWS\\_Ocu\\_00127\]](#page-50-2)

[\[SWS\\_Ocu\\_00138\]](#page-27-4)

[\[SWS\\_Ocu\\_00169\]](#page-75-1)

[\[SWS\\_Ocu\\_00036\]](#page-28-0)

[\[SWS\\_Ocu\\_00124\]](#page-49-5)

[\[SWS\\_Ocu\\_00124\]](#page-49-5)

[\[SWS\\_Ocu\\_00033\]](#page-26-2) [\[SWS\\_Ocu\\_00035\]](#page-27-3)

[\[SWS\\_Ocu\\_00055\]](#page-32-4) [\[SWS\\_Ocu\\_00057\]](#page-32-3) [\[SWS\\_Ocu\\_00065\]](#page-34-2) [\[SWS\\_Ocu\\_00074\]](#page-35-5) [\[SWS\\_Ocu\\_00083\]](#page-37-3) [\[SWS\\_Ocu\\_00090\]](#page-39-2) [\[SWS\\_Ocu\\_00095\]](#page-40-2) [\[SWS\\_Ocu\\_00104\]](#page-45-2) [\[SWS\\_Ocu\\_00112\]](#page-46-4) [\[SWS\\_Ocu\\_00119\]](#page-47-3)

[\[SWS\\_Ocu\\_00122\]](#page-48-3) [\[SWS\\_Ocu\\_00123\]](#page-48-4)

[\[SWS\\_Ocu\\_00018\]](#page-22-7) [\[SWS\\_Ocu\\_00019\]](#page-22-4)

[\[SWS\\_Ocu\\_91001\]](#page-21-2) [\[SWS\\_Ocu\\_91002\]](#page-21-3)

[\[SWS\\_Ocu\\_00016\]](#page-20-5) [\[SWS\\_Ocu\\_00017\]](#page-21-1) [\[SWS\\_Ocu\\_00018\]](#page-22-7) [\[SWS\\_Ocu\\_00019\]](#page-22-4) [\[SWS\\_Ocu\\_00043\]](#page-29-1) [\[SWS\\_Ocu\\_00050\]](#page-31-2) [\[SWS\\_Ocu\\_00056\]](#page-32-2) [\[SWS\\_Ocu\\_00057\]](#page-32-3) [\[SWS\\_Ocu\\_00064\]](#page-33-1) [\[SWS\\_Ocu\\_00065\]](#page-34-2) [\[SWS\\_Ocu\\_00071\]](#page-35-1) [\[SWS\\_Ocu\\_00072\]](#page-35-2) [\[SWS\\_Ocu\\_00073\]](#page-35-3) [\[SWS\\_Ocu\\_00074\]](#page-35-5) [\[SWS\\_Ocu\\_00075\]](#page-35-4) [\[SWS\\_Ocu\\_00080\]](#page-37-0) [\[SWS\\_Ocu\\_00081\]](#page-37-1) [\[SWS\\_Ocu\\_00082\]](#page-37-2) [\[SWS\\_Ocu\\_00083\]](#page-37-3) [\[SWS\\_Ocu\\_00089\]](#page-38-3) [\[SWS\\_Ocu\\_00090\]](#page-39-2) [\[SWS\\_Ocu\\_00095\]](#page-40-2) [\[SWS\\_Ocu\\_00096\]](#page-40-1) [\[SWS\\_Ocu\\_00104\]](#page-45-2) [\[SWS\\_Ocu\\_00105\]](#page-45-1) [\[SWS\\_Ocu\\_00112\]](#page-46-4) [\[SWS\\_Ocu\\_00113\]](#page-46-2) [\[SWS\\_Ocu\\_00114\]](#page-46-3) [\[SWS\\_Ocu\\_00119\]](#page-47-3) [\[SWS\\_Ocu\\_00120\]](#page-48-1) [\[SWS\\_Ocu\\_00121\]](#page-48-2) [\[SWS\\_Ocu\\_00126\]](#page-49-4)

**Requirement Description Satisfied by**

pre-compile configuration

set of module files

have parameters

Modules shall provide at least a basic

standard return type shall be defined

callback functions are allowed to

Modules shall not return specific development error codes via the API

configuration and conditions for

<span id="page-15-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Ocu\\_00016\]](#page-20-5) [\[SWS\\_Ocu\\_00017\]](#page-21-1)

<span id="page-15-9"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Ocu\\_00043\]](#page-29-1) [\[SWS\\_Ocu\\_00050\]](#page-31-2)

5

16 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

a module specific types

detecting an error

<span id="page-15-7"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-15-0"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-15-4"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-15-12"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-15-13"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-15-6"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-15-14"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-15-5"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-10"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-11"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

implementation

post-build configuration

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

<span id="page-15-8"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-15-3"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-15-2"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

[\[SWS\\_Ocu\\_00006\]](#page-13-4) [\[SWS\\_Ocu\\_00024\]](#page-23-1)

[\[SWS\\_Ocu\\_00027\]](#page-24-4) [\[SWS\\_Ocu\\_00122\]](#page-48-3)

[\[SWS\\_Ocu\\_00028\]](#page-24-5) [\[SWS\\_Ocu\\_00033\]](#page-26-2)

[\[SWS\\_Ocu\\_00044\]](#page-29-2) [\[SWS\\_Ocu\\_00045\]](#page-29-3)

[\[SWS\\_Ocu\\_00108\]](#page-45-3) [\[SWS\\_Ocu\\_00109\]](#page-45-4) [\[SWS\\_Ocu\\_00115\]](#page-47-4) [\[SWS\\_Ocu\\_00116\]](#page-47-5)

[\[SWS\\_Ocu\\_00051\]](#page-31-3) [\[SWS\\_Ocu\\_00052\]](#page-31-4) [\[SWS\\_Ocu\\_00058\]](#page-32-5) [\[SWS\\_Ocu\\_00059\]](#page-33-2)

[\[SWS\\_Ocu\\_00085\]](#page-38-4) [\[SWS\\_Ocu\\_00086\]](#page-38-5)

[\[SWS\\_Ocu\\_00091\]](#page-39-3) [\[SWS\\_Ocu\\_00092\]](#page-39-4) [\[SWS\\_Ocu\\_00100\]](#page-42-1) [\[SWS\\_Ocu\\_00101\]](#page-44-2)

[\[SWS\\_Ocu\\_00031\]](#page-25-2) [\[SWS\\_Ocu\\_00066\]](#page-34-3)

[\[SWS\\_Ocu\\_00032\]](#page-26-3) [\[SWS\\_Ocu\\_00076\]](#page-36-3)

[\[SWS\\_Ocu\\_00128\]](#page-50-3) [\[SWS\\_Ocu\\_00129\]](#page-51-1)

[\[SWS\\_Ocu\\_00036\]](#page-28-0) [\[SWS\\_Ocu\\_00037\]](#page-28-1) [\[SWS\\_Ocu\\_00039\]](#page-29-4) [\[SWS\\_Ocu\\_00040\]](#page-29-5)

[\[SWS\\_Ocu\\_00001\]](#page-13-3)

[\[SWS\\_Ocu\\_00033\]](#page-26-2)

[\[SWS\\_Ocu\\_00006\]](#page-13-4)

[\[SWS\\_Ocu\\_00006\]](#page-13-4)

[\[SWS\\_Ocu\\_91001\]](#page-21-2)

[\[SWS\\_Ocu\\_00133\]](#page-51-0)

[\[SWS\\_Ocu\\_00048\]](#page-30-1)

[\[SWS\\_Ocu\\_00133\]](#page-51-0)

[\[SWS\\_Ocu\\_00133\]](#page-51-0)

[\[SWS\\_Ocu\\_00060\]](#page-33-3)

[\[SWS\\_Ocu\\_00067\]](#page-34-4)

[\[SWS\\_Ocu\\_00077\]](#page-36-4)

[\[SWS\\_Ocu\\_00132\]](#page-51-2)

4

**Requirement Description Satisfied by**

exclusively for one module shall be separated into a dedicated header file

parameter is implemented as const it should be placed into a separate

BSW Modules Implementing Autosar

following basic static configurations

functionality to de-initialize OCU

notification for an OCU channel when the current value of the counter matches the threshold

/disabling notifications for an OCU

services for starting and stopping a

synchronous service for reading the

services to modify the value of the

synchronous service to set the state of the output pin attached to a

service to set the action that will be performed by the pin attached to a channel upon comparison match

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

5

17 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

drivers and handlers

interface for initialization

channel during runtime

value of the counter

threshold of a channel

to harmonize BSW Modules

follow a naming rule

follow a naming rule

<span id="page-16-1"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-16-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-16-9"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-16-3"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of

Service

<span id="page-16-2"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in order

<span id="page-16-5"></span>**[SRS\_BSW\_00482]** Get version information function shall

<span id="page-16-4"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-16-6"></span>**[SRS\_Ocu\_00002]** The OCU driver shall support the

<span id="page-16-11"></span>**[SRS\_Ocu\_00005]** The OCU Driver shall provide the

driver

<span id="page-16-15"></span>**[SRS\_Ocu\_00007]** The OCU driver shall allow enabling

channel

<span id="page-16-18"></span>**[SRS\_Ocu\_00006]** The OCU driver shall provide a

<span id="page-16-12"></span>**[SRS\_Ocu\_00008]** The OCU driver shall provide

<span id="page-16-13"></span>**[SRS\_Ocu\_00009]** The OCU driver shall provide a

<span id="page-16-14"></span>**[SRS\_Ocu\_00010]** The OCU driver shall provide

<span id="page-16-7"></span>**[SRS\_Ocu\_00011]** The OCU driver shall provide a

<span id="page-16-8"></span>**[SRS\_Ocu\_00012]** The OCU driver shall provide a

<span id="page-16-16"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-16-17"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

mechanism

<span id="page-16-10"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

channel

per channel

4

[\[SWS\\_Ocu\\_00029\]](#page-25-3)

[\[SWS\\_Ocu\\_00130\]](#page-51-3)

[\[SWS\\_Ocu\\_00033\]](#page-26-2)

[\[SWS\\_Ocu\\_00126\]](#page-49-4)

[\[SWS\\_Ocu\\_00038\]](#page-28-4)

[\[SWS\\_Ocu\\_00010\]](#page-28-2) [\[SWS\\_Ocu\\_00011\]](#page-28-3) [\[SWS\\_Ocu\\_00037\]](#page-28-1) [\[SWS\\_Ocu\\_00136\]](#page-30-2)

[\[SWS\\_Ocu\\_00046\]](#page-30-0) [\[SWS\\_Ocu\\_00047\]](#page-30-3)

[\[SWS\\_Ocu\\_00043\]](#page-29-1) [\[SWS\\_Ocu\\_00050\]](#page-31-2) [\[SWS\\_Ocu\\_00055\]](#page-32-4) [\[SWS\\_Ocu\\_00056\]](#page-32-2) [\[SWS\\_Ocu\\_00057\]](#page-32-3) [\[SWS\\_Ocu\\_00064\]](#page-33-1) [\[SWS\\_Ocu\\_00065\]](#page-34-2) [\[SWS\\_Ocu\\_00071\]](#page-35-1) [\[SWS\\_Ocu\\_00072\]](#page-35-2) [\[SWS\\_Ocu\\_00073\]](#page-35-3) [\[SWS\\_Ocu\\_00074\]](#page-35-5) [\[SWS\\_Ocu\\_00075\]](#page-35-4) [\[SWS\\_Ocu\\_00080\]](#page-37-0) [\[SWS\\_Ocu\\_00081\]](#page-37-1) [\[SWS\\_Ocu\\_00082\]](#page-37-2) [\[SWS\\_Ocu\\_00083\]](#page-37-3) [\[SWS\\_Ocu\\_00089\]](#page-38-3) [\[SWS\\_Ocu\\_00090\]](#page-39-2) [\[SWS\\_Ocu\\_00095\]](#page-40-2) [\[SWS\\_Ocu\\_00096\]](#page-40-1) [\[SWS\\_Ocu\\_00104\]](#page-45-2) [\[SWS\\_Ocu\\_00105\]](#page-45-1) [\[SWS\\_Ocu\\_00112\]](#page-46-4) [\[SWS\\_Ocu\\_00113\]](#page-46-2) [\[SWS\\_Ocu\\_00114\]](#page-46-3) [\[SWS\\_Ocu\\_00119\]](#page-47-3) [\[SWS\\_Ocu\\_00120\]](#page-48-1) [\[SWS\\_Ocu\\_00121\]](#page-48-2)

**Requirement Description Satisfied by**

the configured resources

resetting the interrupt flags and calling the according notification

interface for de-initialization

modules shall allow the configuration of specific module parameter types at

specific behavior after a development

of controller registers shall apply to all

**Table 6.1: Requirements Tracing**

18 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

driver implementations

<span id="page-17-0"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-17-2"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

function

<span id="page-17-5"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

link time

<span id="page-17-3"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

error detection

<span id="page-17-1"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-17-4"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

<span id="page-17-6"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

<span id="page-18-0"></span>**7 Functional specification**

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

19 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

<span id="page-18-1"></span>**7.1 General behavior**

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

dThe OCU driver shall perform Inter Module Checks to avoid integration of incompatible

Where <MODULENAME> is the module short name of the other (external) modules,

20 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

If the values are not identical to the expected values, an error shall be reported.c

files.The imported included files shall be checked by preprocessing directives.

managed by the OCU cell or any other timer module in the microcontroller.

inialize individually each channel.

<span id="page-19-1"></span>**7.2.1 Background & Rationale**

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-14-2)

The following version numbers shall be verified:

- <MODULENAME>\_AR\_RELEASE\_MAJOR\_VERSION

- <MODULENAME>\_AR\_RELEASE\_MINOR\_VERSION

which provide header files included by the OCU driver.

<span id="page-19-0"></span>**7.2 Version check**

be identical).

<span id="page-19-2"></span>**[SWS\_Ocu\_00012]**

<span id="page-20-0"></span>**7.3 Time Unit Ticks**

<span id="page-20-2"></span>**7.3.2 Requirements**

<span id="page-20-7"></span>**[SWS\_Ocu\_00013]**

modules.

<span id="page-20-5"></span>**[SWS\_Ocu\_00016]**

<span id="page-20-1"></span>**7.3.1 Background & Rationale**

*Upstream requirements:* [SRS\\_BSW\\_00343](#page-14-3)

<span id="page-20-3"></span>**7.4 Error Classification**

the respective subsections below.

<span id="page-20-4"></span>**7.4.1 Development Errors**

<span id="page-20-6"></span>**[SWS\_Ocu\_00015]**

version (development / production mode).c

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-14-4)

dDevelopment error values are of type uint8.c

To get times out of register values it is necessary to know the oscillator frequency, prescalers and some other settings of the whole system clock. Since these settings are made in MCU and/or in other modules it is not possible to calculate such times.

dAll time units used within the API services of the OCU driver shall be of the unit ticks.c

Section "Error Handling" of the document General Specification of Basic Software Modules [\[2\]](#page-9-4) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in BSW

Based on this foundation, the following section specifies particular errors arranged in

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-14-4) [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00327,](#page-14-6) [SRS\\_BSW\\_-](#page-14-7) [00331,](#page-14-7) [SRS\\_BSW\\_00385,](#page-15-1) [SRS\\_BSW\\_00386](#page-15-2) dThe following errors shall be detectable by the OCU driver depending on its build

21 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

Hence the conversions between time and ticks shall be part of an upper layer.

<span id="page-21-2"></span>**[SWS\_Ocu\_91001] Definiton of development errors in module Ocu** *Upstream requirements:* [SRS\\_BSW\\_00337,](#page-14-4) [SRS\\_BSW\\_00385,](#page-15-1) [SRS\\_BSW\\_00487](#page-16-4)

*Type of error Related error code Error value*

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-14-4) [SRS\\_BSW\\_00339,](#page-14-8) [SRS\\_BSW\\_00385,](#page-15-1) [SRS\\_BSW\\_-](#page-15-2)

dAdditional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the OCU device specific implementation specification. The classification and enumeration shall be compatible to the errors listed

*Type of error Related error code Error value*

22 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

API service used with an invalid channel Identifier. OCU\_E\_PARAM\_INVALID\_CHANNEL 0x03

OCU\_E\_UNINIT 0x02

OCU\_E\_PARAM\_INVALID\_STATE 0x04

OCU\_E\_PARAM\_INVALID\_ACTION 0x05

OCU\_E\_NO\_VALID\_NOTIF 0x06

OCU\_E\_ALREADY\_INITIALIZED 0x07

OCU\_E\_PARAM\_POINTER 0x08

OCU\_E\_PARAM\_NO\_PIN 0x0A

OCU\_E\_INIT\_FAILED 0x0B

OCU\_E\_BUSY 0x09

d

state.

action.

parameter.

output pin.

above.c

d

c

c

already been initialized

configuration set doesn't exist.

<span id="page-21-1"></span>**[SWS\_Ocu\_00017]**

<span id="page-21-0"></span>**7.4.2 Runtime Errors**

is in state RUNNING

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-15-1)

API Ocu\_StartChannel() called on a channel that

API services other than Ocu\_GetVersionInfo() and Ocu\_init() used without module initialization

API Ocu\_SetPinState() called with an invalid pin state or when the channel is in the RUNNING

API Ocu\_SetPinAction() called with an invalid pin

Usage of Ocu\_DisableNotification() or Ocu\_ EnableNotification() on a channel where a NULL pointer is configured as the notification function.

API Ocu\_Init() called while the OCU driver has

API Ocu\_GetVersionInfo() is called with a NULL

Ocu\_SetPinState() or Ocu\_SetPinAction() called for a channel that doesn't have an associated

OCU initialization has been failed, e.g. selected

[00386](#page-15-2)

<span id="page-21-3"></span>**[SWS\_Ocu\_91002] Definiton of runtime errors in module Ocu**

<span id="page-22-0"></span>**7.4.3 Production Errors**

<span id="page-22-2"></span>**7.5 Error Detection**

<span id="page-22-7"></span>**[SWS\_Ocu\_00018]**

velopment errors.c

<span id="page-22-4"></span>**[SWS\_Ocu\_00019]**

<span id="page-22-5"></span>**[SWS\_Ocu\_00020]**

<span id="page-22-6"></span>**[SWS\_Ocu\_00021]**

set.c

<span id="page-22-3"></span>**7.6 Error Notification**

There are no production errors.

<span id="page-22-1"></span>**7.4.4 Extended Production Errors**

There are no extended production errors.

classification and chapter API specification.c

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-14-8)

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-14-8)

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-15-3) [SRS\\_BSW\\_00386](#page-15-2)

dThe detection of production errors cannot be switched off.c

dThe detection of development errors is configurable (ON / OFF) at pre-compile time. The switch OcuDevErrorDetectApi shall activate or deactivate the detection of all de-

dIf the switch OcuDevErrorDetectApi is enabled, then API parameter checking is enabled. The detailed description of the detected errors can be found in chapter Error

dDetected development errors shall be reported with the service Det\_ReportError of the Default Error Tracer (DET) if the pre-processor switch OcuDevErrorDetectApi is

23 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_BSW\\_00369,](#page-15-3) [SRS\\_BSW\\_00339](#page-14-8)

<span id="page-23-0"></span>**7.7 Debug Support**

<span id="page-23-1"></span>**[SWS\_Ocu\_00024]**

header file Ocu.h.c

shall be defined as global variable.c

spective OCU driver Description.c

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-16-1)

**[SWS\_Ocu\_00023]** dEach variable that shall be accessible by AUTOSAR Debugging,

dAll type definitions of variables which shall be debugged shall be accessible by the

**[SWS\_Ocu\_00025]** dThe declaration of variables in the header file shall be such that

**[SWS\_Ocu\_00026]** dVariables available for debugging shall be described in the re-

24 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

it is possible to calculate the size of the variables by C-"sizeof".c

> not all values may be valid within the type. This type shall be chosen in order to have the most efficient implementation on a specific microcontroller platform.

<span id="page-24-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

<span id="page-24-5"></span>**[SWS\_Ocu\_00028] Definition of datatype Ocu\_ChannelType**

*Range* 8 / 16 / 32 bits – This is implementation specific but

25 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_BSW\\_00357,](#page-15-4) [SRS\\_BSW\\_00482](#page-16-5)

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-24-4"></span>**[SWS\_Ocu\_00027] Definition of imported datatypes of module Ocu**

Std\_Types.h Std\_VersionInfoType

<span id="page-24-1"></span>**8.1 Imported types**

<span id="page-24-2"></span>**8.2 Type definitions**

<span id="page-24-3"></span>**8.2.1 Ocu\_ChannelType**

*Upstream requirements:* [SRS\\_Ocu\\_00002](#page-16-6)

*Description* Numeric identifier of an OCU channel.

<span id="page-24-6"></span>*Name* Ocu\_ChannelType

*Kind* Type *Derived from* uint

*Available via* Ocu.h

d

c

d

> not all values may be valid within the type. This type shall be chosen in order to have the most efficient implementation on a specific microcontroller platform.

<span id="page-25-0"></span>**8.2.2 Ocu\_ValueType**

d

c

d

c

*Range*

*Upstream requirements:* [SRS\\_SPAL\\_12063](#page-17-0)

<span id="page-25-5"></span>*Name* Ocu\_ValueType

*Kind* Type *Derived from* uint

*Available via* Ocu.h

<span id="page-25-1"></span>**8.2.3 Ocu\_PinStateType**

*Upstream requirements:* [SRS\\_Ocu\\_00011](#page-16-7)

*Name* Ocu\_PinStateType *Kind* Enumeration

*Available via* Ocu.h

<span id="page-25-3"></span>**[SWS\_Ocu\_00029] Definition of datatype Ocu\_ValueType**

*Range* 8 / 16 / 32 bits – This is implementation specific but

<span id="page-25-4"></span>OCU\_HIGH 0x00 The pin associated to an OCU channel is in

OCU\_LOW 0x01 The pin associated to an OCU channel is in

26 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

high state.

low state.

*Description* Type for reading the counter and writing the threshold values (in number of ticks).

<span id="page-25-2"></span>**[SWS\_Ocu\_00031] Definition of datatype Ocu\_PinStateType**

*Description* Output state of the pin linked to an OCU channel.

<span id="page-26-0"></span>**8.2.4 Ocu\_PinActionType**

d

c

d

c

*Elements*

*Range*

*Upstream requirements:* [SRS\\_Ocu\\_00012](#page-16-8)

*Name* Ocu\_PinActionType *Kind* Enumeration

*Available via* Ocu.h

<span id="page-26-1"></span>**8.2.5 Ocu\_ConfigType**

*Name* Ocu\_ConfigType *Kind* Structure

*Available via* Ocu.h

<span id="page-26-3"></span>**[SWS\_Ocu\_00032] Definition of datatype Ocu\_PinActionType**

*Description* Automatic action (by hardware) to be performed on a pin attached to an OCU channel.

*Upstream requirements:* [SRS\\_Ocu\\_00002,](#page-16-6) [SRS\\_SPAL\\_12263,](#page-17-1) [SRS\\_BSW\\_00405,](#page-15-5) [SRS\\_BSW\\_-](#page-16-9)

*Description* This is the type of the data structure containing the initialization data for the OCU driver.

27 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

<span id="page-26-2"></span>**[SWS\_Ocu\_00033] Definition of datatype Ocu\_ConfigType**

<span id="page-26-4"></span>[00438](#page-16-9)

Hardware dependent *Type* –

<span id="page-26-5"></span>OCU\_SET\_HIGH 0x00 The channel pin will be set HIGH upon

OCU\_SET\_LOW 0x01 The channel pin will be set LOW upon

OCU\_TOGGLE 0x02 The channel pin will be set to the opposite of

OCU\_DISABLE 0x03 The channel pin will remain at its current level

*Comment* The contents of the initialization data structure are hardware specific.

compare match.

compare match.

upon compare match.

its current level HIGH upon compare match.

<span id="page-27-5"></span>0x00 The compare match will occur inside the current Reference Interval.

0x01 The compare match will not occur inside the current Reference Interval.

<span id="page-27-0"></span>**8.2.6 Ocu\_ReturnType**

d

c

d

c

*Range*

*Upstream requirements:* [SRS\\_BSW\\_00377](#page-15-6)

OCU\_CM\_IN\_REF\_ INTERVAL

OCU\_CM\_OUT\_REF\_

*Description* Return information after setting a new threshold value.

<span id="page-27-3"></span>**[SWS\_Ocu\_00035] Definition of API function Ocu\_Init**

[00345](#page-15-7)

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-14-9) [SRS\\_BSW\\_00344,](#page-14-10) [SRS\\_BSW\\_00405,](#page-15-5) [SRS\\_BSW\\_-](#page-15-7)

28 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

[const Ocu\\_ConfigType\\*](#page-26-4) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration set

INTERVAL

*Name* Ocu\_ReturnType *Kind* Enumeration

<span id="page-27-1"></span>**8.3 Function definitions**

*Service Name* Ocu\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Ocu\_Init (

)

*Description* Service for OCU initialization.

*Available via* Ocu.h

<span id="page-27-2"></span>**8.3.1 Ocu\_Init**

<span id="page-27-4"></span>**[SWS\_Ocu\_00138] Definition of datatype Ocu\_ReturnType**

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-14-10) [SRS\\_BSW\\_00404,](#page-15-8) [SRS\\_BSW\\_00101,](#page-14-9) [SRS\\_SPAL\\_-](#page-16-10)

dThe function Ocu\_Init shall initialize all internals variables and the used Ocu structure

Note: All the channels are initialized at once by the API Ocu\_Init. There's no API to

dIf a free-running counter of the OCU cell can be used by another timer module then

dThe API Ocu\_Init shall start all free-running counters, which are exclusively used by

dthe function Ocu\_Init shall only initialize the configured resources and shall not touch

The following rules regarding initialization of controller registers shall apply to this driver

dIf the hardware allows for only one usage of the register (register dedicated only to the OCU resource), then the OCU driver is responsible for initializing the

• Note1: If the register can affect several hardware modules and if it is not an I/O

• Note2: One-time writable registers that require initialization directly after reset

• Note3: All other registers shall be initialized by the startup code. (SRS\_

29 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

register it shall be initialized by the MCU driver. (SRS\_SPAL\_12461)

shall be initialized by the start-up code. (SRS\_SPAL\_12461)

the Ocu driver must not start nor stop the free-running counter.c

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-16-10) [SRS\\_SPAL\\_12125](#page-17-2)

resources that are not configured in the configuration file.c

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-17-3)

of the microcontroller according to a configuration set referenced by ConfigPtr.c

<span id="page-28-0"></span>**[SWS\_Ocu\_00036]**

<span id="page-28-2"></span>**[SWS\_Ocu\_00010]**

<span id="page-28-3"></span>**[SWS\_Ocu\_00011]**

<span id="page-28-1"></span>**[SWS\_Ocu\_00037]**

implementation:

register.c

SPAL\_12461).

<span id="page-28-4"></span>• **[SWS\_Ocu\_00038]**

this driver.c

individually initialize each channel.

*Upstream requirements:* [SRS\\_SPAL\\_12125](#page-17-2)

*Upstream requirements:* [SRS\\_SPAL\\_12125](#page-17-2)

[12057](#page-16-10)

• Note4: If a register can affect several hardware modules and if it is an I/O register

The reason is that the users of these notifications may not be ready. They can call

dIf development error detection is enabled for the OCU driver and the function Ocu\_Init is called when the OCU driver and hardware are already initialized, the function Ocu\_ Init shall raise development error OCU\_E\_ALREADY\_INITIALIZED and return without

dA re-initialization of the OCU driver by executing the function Ocu\_Init requires a de-

5

30 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

it shall be initialized by the PORT driver. (SRS\_SPAL\_12461)

<span id="page-29-4"></span>**[SWS\_Ocu\_00039]**

<span id="page-29-5"></span>**[SWS\_Ocu\_00040]**

<span id="page-29-1"></span>**[SWS\_Ocu\_00043]**

<span id="page-29-2"></span>**[SWS\_Ocu\_00044]**

<span id="page-29-0"></span>**8.3.2 Ocu\_DeInit**

d

any action.c

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-16-10)

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-16-10)

*Upstream requirements:* [SRS\\_Ocu\\_00005](#page-16-11)

*Upstream requirements:* [SRS\\_Ocu\\_00005](#page-16-11)

*Syntax* void Ocu\_DeInit (

void )

*Service Name* Ocu\_DeInit

*Sync/Async* Synchronous

*Service ID [hex]* 0x01

dThe function Ocu\_Init shall stop all channels.c

dThe function Ocu\_Init shall disable all notifications.c

Ocu\_EnableNotification() to start getting notifications.

initialization before by executing the function Ocu\_DeInit.c

<span id="page-29-3"></span>**[SWS\_Ocu\_00045] Definition of API function Ocu\_DeInit**

4

dThe function Ocu\_DeInit shall deinitialize the OCU variables and registers that were initialized by Ocu\_Init to a state comparable to their power on reset state. Values of

Note: It's the responsibility of the hardware design that the state does not lead to

dThe function Ocu\_DeInit shall influence only the peripherals which are allocated by static configuration and/or the runtime configuration set passed by the previous call of

dThe API Ocu\_DeInit shall stop all free-running counters, which are exclusively used

Note: To prevent undefined behaviour during de-initialization, the user must stop all RUNNING channels (by calling the function Ocu\_StopChannel) before calling the API

**[SWS\_Ocu\_00137]** dIf development error detection is enabled for the OCU driver: if a channel is still in the RUNNING state when the function Ocu\_DeInit is called, then

31 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

dThe function Ocu\_DeInit shall disable all used interrupts and notifications.c

*Reentrancy* Non Reentrant

*Description* This function de-initializes the OCU module.

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-14-11) [SRS\\_SPAL\\_12163](#page-17-5)

registers which are not writeable are excluded.c

*Upstream requirements:* [SRS\\_SPAL\\_12163](#page-17-5)

*Upstream requirements:* [SRS\\_Ocu\\_00005](#page-16-11)

*Upstream requirements:* [SRS\\_SPAL\\_12125](#page-17-2)

Ocu\_DeInit. Hence the requirement below.

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

undefined activities in the µC.

<span id="page-30-0"></span>**[SWS\_Ocu\_00046]**

<span id="page-30-3"></span>**[SWS\_Ocu\_00047]**

<span id="page-30-1"></span>**[SWS\_Ocu\_00048]**

<span id="page-30-2"></span>**[SWS\_Ocu\_00136]**

Ocu\_Init().c

by this driver.c

the function shall raise the development error 'OCU\_E\_PARAM\_INVALID\_STATE' and

dThe function Ocu\_DeInit shall be pre compile time configurable On/Off by the config-

dIf development error detection is enabled for the OCU driver: If the driver is not initial-

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

ized, the function Ocu\_DeInit shall raise the error OCU\_E\_UNINIT.c

<span id="page-31-3"></span>**[SWS\_Ocu\_00051] Definition of API function Ocu\_StartChannel**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber

E\_NOT\_OK Channel was not started

dThe function Ocu\_StartChannel shall start an OCU channel by allowing all compare

32 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

return without any action.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-12)

uration parameter: OcuDeInitApi {OCU\_DE\_INIT\_API}.c

<span id="page-31-1"></span>**[SWS\_Ocu\_00049]**

<span id="page-31-2"></span>**[SWS\_Ocu\_00050]**

<span id="page-31-0"></span>**8.3.3 Ocu\_StartChannel**

d

c

*Upstream requirements:* [SRS\\_Ocu\\_00008](#page-16-12)

)

*Syntax* Std\_ReturnType Ocu\_StartChannel (

*Reentrancy* Reentrant for different channel numbers

*Description* Service to start an OCU channel.

*Upstream requirements:* [SRS\\_Ocu\\_00008](#page-16-12)

match configured actions to be performed.c

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

*Return value* Std\_ReturnType E\_OK Channel was started

*Service Name* Ocu\_StartChannel

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ocu.h

<span id="page-31-4"></span>**[SWS\_Ocu\_00052]**

*Sync/Async* Synchronous

<span id="page-32-1"></span>**[SWS\_Ocu\_00053]**

<span id="page-32-4"></span>**[SWS\_Ocu\_00055]**

<span id="page-32-2"></span>**[SWS\_Ocu\_00056]**

turn without any action.c

<span id="page-32-3"></span>**[SWS\_Ocu\_00057]**

without any action.c

d

<span id="page-32-0"></span>**8.3.4 Ocu\_StopChannel**

*Upstream requirements:* [SRS\\_Ocu\\_00008](#page-16-12)

*Syntax* void Ocu\_StopChannel (

)

*Reentrancy* Reentrant for different channel numbers

*Service Name* Ocu\_StopChannel

*Service ID [hex]* 0x03

*Sync/Async* Synchronous

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

dThe function Ocu\_StartChannel shall be reentrant if it is called for different channels.c

**[SWS\_Ocu\_00054]** dThe state of the selected channel shall be set to "RUNNING" If

dIf the function Ocu\_StartChannel is called on a channel in the state "RUNNING", then

dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_StartChannel shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and re-

dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_StartChannel shall raise the error OCU\_E\_UNINIT and return

the function shall raise the error OCU\_E\_BUSY and return without any action.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

<span id="page-32-5"></span>**[SWS\_Ocu\_00058] Definition of API function Ocu\_StopChannel**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber

5

33 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

the function Ocu\_StartChannel has been successfully performed.c

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_SPAL\\_12448](#page-17-4)

4

dThe function Ocu\_StopChannel shall stop an OCU channel by halting compare match

dThe function Ocu\_StopChannel shall not stop the free-running counter associated

Note: This is due to the fact that a free-running counter can be associated with more than one Ocu channel. Therefore, stopping that counter will harm the operation of the

dThe function Ocu\_StopChannel shall be reentrant if it is called for different channels.c

**[SWS\_Ocu\_00062]** dThe state of the selected channel shall be set to "STOPPED"if

**[SWS\_Ocu\_00063]** dIf the function Ocu\_StopChannel is called on a channel in the state "STOPPED", then the function shall leave without any action (no change of the

dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_StopChannel shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and re-

34 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

<span id="page-33-2"></span>**[SWS\_Ocu\_00059]**

<span id="page-33-3"></span>**[SWS\_Ocu\_00060]**

with a channel.c

other channel(s).

<span id="page-33-0"></span>**[SWS\_Ocu\_00061]**

<span id="page-33-1"></span>**[SWS\_Ocu\_00064]**

turn without any action.c

c

*Description* Service to stop an OCU channel.

*Upstream requirements:* [SRS\\_Ocu\\_00008](#page-16-12)

*Upstream requirements:* [SRS\\_Ocu\\_00008](#page-16-12)

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

the function Ocu\_StopChannel is successfully performed.c

channel state), and shall not raise a development error.c

configured actions for this channel.c

<span id="page-34-2"></span>**[SWS\_Ocu\_00065]**

without any action.c

d

c

<span id="page-34-0"></span>**8.3.5 Ocu\_SetPinState**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

level indicated by "PinState".c

is not in the RUNNING state.c

*Upstream requirements:* [SRS\\_Ocu\\_00011](#page-16-7)

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

<span id="page-34-4"></span>**[SWS\_Ocu\_00067]**

<span id="page-34-1"></span>**[SWS\_Ocu\_00068]**

*Sync/Async* Synchronous

*Upstream requirements:* [SRS\\_Ocu\\_00011](#page-16-7)

*Syntax* void Ocu\_SetPinState (

)

*Reentrancy* Reentrant for different channel numbers

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

*Service Name* Ocu\_SetPinState

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

<span id="page-34-3"></span>**[SWS\_Ocu\_00066] Definition of API function Ocu\_SetPinState**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber, [Ocu\\_PinStateType](#page-25-4) PinState

PinState OCU\_LOW, OCU\_HIGH

dThe function Ocu\_SetPinState shall set the pin associated with the channel to the

dThe fuction Ocu\_SetPinState shall be reentrant if it is called for different channels.c

**[SWS\_Ocu\_00069]** dThe function Ocu\_SetPinState shall be used only if the channel

35 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Description* Service to set immediately the level of the pin associated to an OCU channel.

dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_StopChannel shall raise the error OCU\_E\_UNINIT and return

Note: The previous requirerment also means that it shall be possible to alter the state

dThe function Ocu\_SetPinState shall be pre compile time configurable On/Off by the

dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_SetPinState shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and re-

dIf development error detection is enabled for the OCU driver: If a pin is not associated with the channel (not defined in the configuration of the channel), the function Ocu\_Set PinState shall raise the error OCU\_E\_PARAM\_NO\_PIN and return without any action.c

dIf development error detection is enabled for the OCU driver: If the parameter Pin State is invalid (not within the range specified by the configuration), the function Ocu\_ SetPinState shall raise the error OCU\_E\_PARAM\_INVALID\_STATE and return without

dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetPinState shall raise the error OCU\_E\_UNINIT and return

dIf development error detection is enabled for the OCU driver: If the channel is in the RUNNING state, the function Ocu\_SetPinState shall raise the error OCU\_E\_PARAM\_

36 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

configuration parameter: OcuSetPinStateApi {OCU\_SET\_PIN\_STATE\_API}.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

INVALID\_STATE and return without any action.c

of a STOPPED channel by this API.

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-12)

<span id="page-35-0"></span>**[SWS\_Ocu\_00070]**

<span id="page-35-1"></span>**[SWS\_Ocu\_00071]**

turn without any action.c

<span id="page-35-2"></span>**[SWS\_Ocu\_00072]**

<span id="page-35-3"></span>**[SWS\_Ocu\_00073]**

<span id="page-35-5"></span>**[SWS\_Ocu\_00074]**

without any action.c

<span id="page-35-4"></span>**[SWS\_Ocu\_00075]**

any action.c

<span id="page-36-0"></span>**8.3.6 Ocu\_SetPinAction**

d

c

nels.c

*Upstream requirements:* [SRS\\_Ocu\\_00012](#page-16-8)

*Syntax* void Ocu\_SetPinAction (

)

*Reentrancy* Reentrant for different channel numbers

compare match.

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

*Service Name* Ocu\_SetPinAction

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

*Upstream requirements:* [SRS\\_Ocu\\_00012](#page-16-8)

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-12)

<span id="page-36-4"></span>**[SWS\_Ocu\_00077]**

<span id="page-36-2"></span>**[SWS\_Ocu\_00078]**

<span id="page-36-1"></span>**[SWS\_Ocu\_00079]**

*Sync/Async* Synchronous

<span id="page-36-3"></span>**[SWS\_Ocu\_00076] Definition of API function Ocu\_SetPinAction**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber, [Ocu\\_PinActionType](#page-26-5) PinAction

PinAction OCU\_SET\_LOW, OCU\_SET\_HIGH, OCU\_TOGGLE, OCU\_

DISABLE

*Description* Service to indicate the driver what shall be done automatically by hardware (if supported) upon

dThe function Ocu\_SetPinAction shall set the action to be performed by hardware au-

dThe fuction OCU Ocu\_SetPinAction shall be reentrant if it is called for different chan-

dThe function Ocu\_SetPinAction shall be pre compile time configurable by the config-

37 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

uration parameter: OcuSetPinActionApi {OCU\_SET\_PIN\_ACTION\_API}.c

tomatically, at the next compare match in the corresponding OCU channel.c

<span id="page-37-0"></span>**[SWS\_Ocu\_00080]**

turn without any action.c

<span id="page-37-1"></span>**[SWS\_Ocu\_00081]**

<span id="page-37-2"></span>**[SWS\_Ocu\_00082]**

<span id="page-37-3"></span>**[SWS\_Ocu\_00083]**

without any action.c

pin shall be performed upon compare match.c

action.c

action.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_SetPinAction shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and re-

dIf development error detection is enabled for the OCU driver: If a pin is not associated with the channel (not defined in the configuration of the channel), the function Ocu\_ SetPinAction shall raise the error OCU\_E\_PARAM\_NO\_PIN and return without any

dIf development error detection is enabled for the OCU driver: If the parameter Pin Action is invalid (not within the range specified by the type), the function Ocu\_SetPin Action shall raise the error OCU\_E\_PARAM\_INVALID\_ACTION and return without any

dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetPinAction shall raise the error OCU\_E\_UNINIT and return

**[SWS\_Ocu\_00084]** dIf a pin is associated with a channel; the relevant action with this

<span id="page-38-0"></span>**8.3.7 Ocu\_GetCounter**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ocu.h

<span id="page-38-5"></span>**[SWS\_Ocu\_00086]**

<span id="page-38-2"></span>**[SWS\_Ocu\_00087]**

<span id="page-38-1"></span>**[SWS\_Ocu\_00088]**

<span id="page-38-3"></span>**[SWS\_Ocu\_00089]**

return the value "0".c

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

*Upstream requirements:* [SRS\\_Ocu\\_00009](#page-16-13)

*Syntax* [Ocu\\_ValueType](#page-25-5) Ocu\_GetCounter (

)

*Upstream requirements:* [SRS\\_Ocu\\_00009](#page-16-13)

channel indicated by ChannelNumber.c

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-12)

dThe function Ocu\_GetCounter shall be re-entrant.c

*Service Name* Ocu\_GetCounter

<span id="page-38-4"></span>**[SWS\_Ocu\_00085] Definition of API function Ocu\_GetCounter**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

dThe function Ocu\_GetCounter shall read and return the value of the counter of the

dThe function Ocu\_GetCounter shall be pre compile time configurable by the configu-

dIf development error detection is enabled for the OCU driver: If the parameter Channel Number is invalid (not within the range specified by the configuration), the function Ocu\_GetCounter shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and shall

39 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

ration parameter: OcuGetCounterApi {OCU\_GET\_COUNTER\_API}.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Return value* [Ocu\\_ValueType](#page-25-5) Content of the counter in ticks

*Description* Service to read the current value of the counter.

<span id="page-39-2"></span>**[SWS\_Ocu\_00090]**

d

c

and shall return the value "0".c

<span id="page-39-0"></span>**8.3.8 Ocu\_SetAbsoluteThreshold**

*Upstream requirements:* [SRS\\_Ocu\\_00010](#page-16-14)

*Service Name* Ocu\_SetAbsoluteThreshold

)

*Reentrancy* Reentrant for different channel numbers

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ocu.h

*Upstream requirements:* [SRS\\_Ocu\\_00010](#page-16-14)

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

value) to the value given by AbsoluteValue.c

<span id="page-39-4"></span>**[SWS\_Ocu\_00092]**

<span id="page-39-1"></span>**[SWS\_Ocu\_00093]**

channels.c

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* [Ocu\\_ReturnType](#page-27-5) Ocu\_SetAbsoluteThreshold (

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

<span id="page-39-3"></span>**[SWS\_Ocu\_00091] Definition of API function Ocu\_SetAbsoluteThreshold**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber, [Ocu\\_ValueType](#page-25-5) ReferenceValue, [Ocu\\_ValueType](#page-25-5) AbsoluteValue

ChannelNumber Numeric identifier of the OCU channel

ticks.

*Return value* [Ocu\\_ReturnType](#page-27-5) Tells the caller whether the compare match will occur (or has

dThe function Ocu\_SetAbsoluteThreshold shall set the channel threshold (the compare

dThe fuction Ocu\_SetAbsoluteThreshold shall be reentrant if it is called for different

40 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Description* Service to set the value of the channel threshold using an absolute input data.

ReferenceValue Value given by the upper layer and used as a base to determine

AbsoluteValue Value to compare with the content of the counter. This value is in

of setting the new threshold value.

whether to call the notification before the function exits or not.

already occured) during the current Refence Interval, as a result

dIf development error detection is enabled for the OCU driver: if the driver is not initialized, then the function Ocu\_GetCounterValue shall raise the error OCU\_E\_UNINIT

<span id="page-40-0"></span>**[SWS\_Ocu\_00094]**

<span id="page-40-2"></span>**[SWS\_Ocu\_00095]**

<span id="page-40-1"></span>**[SWS\_Ocu\_00096]**

cycle (case1)

(case2)

tures below.

LUTE\_THRESHOLD\_API}.c

and return without any action.c

NEL and return without any action.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-12)

dThe function Ocu\_SetAbsoluteThreshold shall be pre compile time configurable On/ Off by the configuration parameter: OcuSetAbsoluteThresholdApi {OCU\_SET\_ABSO-

dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetAbsoluteThreshold shall raise the error OCU\_E\_UNINIT

dIf development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_SetAbsoluteThreshold shall raise the error OCU\_E\_PARAM\_INVALID\_CHAN-

Note: ReferenceValue is information from the upper layer. With the combination of the ReferenceValue and the AbsoluteValue an interval (defined as 'Reference Interval', green area in the pictures below) is provided to take into account the fact that the counter is running continuously and there might be a delay between the request from a caller to update the compare threshold and the actual modification of this threshold.

To simplify the description here, we postulate that due to internal MCU and peripheral

• Before the actual compare is made, this might even be within the same clock

• After the actual compare is made, this might even be within the same clock cycle

• **Case 1** The threshold is actually written before the target compare match occurs.

As shown with the following example Ocu\_SetAbsoluteThreshold(1,30,35); in the pic-

41 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

timings the write action to a HW compare register is always done:

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

**Figure 8.1: Threshold actually written before the target compare match occurs**

**Figure 8.2: Threshold actually written after the target compare match occurs**

The Reference Interval takes into account the possible rollover of the counter as shown

**Figure 8.3: Definition of a Reference Interval**

As a result of the cases explained above, the expected behaviour of the driver is as

42 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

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

<span id="page-42-1"></span>**[SWS\_Ocu\_00100] Definition of API function Ocu\_SetRelativeThreshold**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber, [Ocu\\_ValueType](#page-25-5) RelativeValue

5

43 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

ready happened before the API returns)(Case 1)

This status will help the caller (application) decide on how to proceed.

Threshold, the expected behaviour of the driver is as follows:

The previously written threshold value is erased by the current call.

**–** The writing was done inside the current Reference Interval (before actual compare match, it is even possible that the Compare Match might have al-

during each Reference Interval.

setting the new threshold value.c

<span id="page-42-0"></span>**8.3.9 Ocu\_SetRelativeThreshold**

*Upstream requirements:* [SRS\\_Ocu\\_00010](#page-16-14)

*Service Name* Ocu\_SetRelativeThreshold

)

*Service ID [hex]* 0x08

*Syntax* [Ocu\\_ReturnType](#page-27-5) Ocu\_SetRelativeThreshold (

actually changed.

match.c

d

whether:

already occured) during the current Refence Interval, as a result

4

*Return value* [Ocu\\_ReturnType](#page-27-5) Tells the caller whether the compare match will occur (or has

*Description* Service to set the value of the channel threshold relative to the current value of the counter.

• On entry, the API reads the counter value (ReadValue). Then the new threshold

The rest of the behaviour is then the same as for the API Ocu\_SetAbsoluteThreshold where the reference value is now ReadValue, and the Reference Interval is between Readvalue and the new programmed threshold (NewThresholdValue) as shown in the

**Figure 8.4: Example with OcuSetRelativeThreshold(1,5)**

Note: As for the API Ocu\_SetAbsoluteThreshold, the possible rollover of the counter is also included in the Reference Interval as shown in the figure below. Example with Ocu\_SetRelativeThreshold(1,20), with ReadValue equals to 253. As a result, this API

44 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

behaves like Ocu\_SetAbsoluteThreshold, hence the requirements below.

value is computed and written according to the following formula:

RelativeValue Value to use for computing the new threshold.

of setting the new threshold value.

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ocu.h

The behaviour of this API is as follows.

NewThresholdValue = ReadValue + RelativeValue.

Example with Ocu\_SetRelativeThreshold(1,5);

c

picture below.

*Reentrancy* Reentrant for different channel numbers

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

**Figure 8.5: Taking into account the roll over of the counter**

dThe function Ocu\_SetRelativeThreshold shall add RelativeValue to the value of the counter on entering the function to compute the new threshold relative to the counter.c

**[SWS\_Ocu\_00106]** dAfter setting a new threshold value, the API Ocu\_SetRelative Threshold shall return a status to inform the caller whether the compare match will occur (or has already occured) during the current Reference Interval, as a result of

**[SWS\_Ocu\_00107]** dUpon actual setting of a new threshold value (absolute or rela-

dThe fuction OCU Ocu\_SetAbsoluteThreshold shall be reentrant if it is called for differ-

dThe function Ocu\_SetRelativeThreshold shall be pre compile time configurable On/Off by the configuration parameter: OcuSetRelativeThresholdApi {OCU\_SET\_RELATIVE\_

45 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

tive), the previous threshold value shall no longer produce a compare match.c

<span id="page-44-2"></span>**[SWS\_Ocu\_00101]**

<span id="page-44-1"></span>**[SWS\_Ocu\_00102]**

<span id="page-44-0"></span>**[SWS\_Ocu\_00103]**

THRESHOLD\_API}.c

ent channels.c

*Upstream requirements:* [SRS\\_Ocu\\_00010](#page-16-14)

setting the new threshold value.c

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-12)

<span id="page-45-2"></span>**[SWS\_Ocu\_00104]**

<span id="page-45-1"></span>**[SWS\_Ocu\_00105]**

d

c

tion.c

return without any action.c

and return without any action.c

<span id="page-45-0"></span>**8.3.10 Ocu\_DisableNotification**

*Upstream requirements:* [SRS\\_Ocu\\_00007](#page-16-15)

*Service Name* Ocu\_DisableNotification

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

<span id="page-45-4"></span>**[SWS\_Ocu\_00109]**

*Sync/Async* Synchronous

)

*Upstream requirements:* [SRS\\_Ocu\\_00007](#page-16-15)

*Syntax* void Ocu\_DisableNotification (

*Reentrancy* Reentrant for different channel numbers

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

<span id="page-45-3"></span>**[SWS\_Ocu\_00108] Definition of API function Ocu\_DisableNotification**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

*Description* This service is used to disable notifications from an OCU channel.

dThe function Ocu\_DisableNotification shall disable the OCU compare match notifica-

46 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetRelativeThreshold shall raise the error OCU\_E\_UNINIT and

dIf development error detection is enabled for the OCU driver: if the parameter Channel Number is invalid (not within the range specified by the configuration), the function Ocu\_SetRelativeThreshold shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL

<span id="page-46-1"></span>**[SWS\_Ocu\_00110]**

<span id="page-46-0"></span>**[SWS\_Ocu\_00111]**

<span id="page-46-4"></span>**[SWS\_Ocu\_00112]**

<span id="page-46-2"></span>**[SWS\_Ocu\_00113]**

<span id="page-46-3"></span>**[SWS\_Ocu\_00114]**

any action.c

return without any action.c

channels.c

PORTED}.c

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-12)

dThe fuction OCU Ocu\_DisableNotification shall be reentrant if it is called for different

dThe function Ocu\_DisableNotification shall be pre compile time configurable On/Off by the configuration parameter: OcuNotificationSupported {OCU\_NOTIFICATION\_SUP-

dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_DisableNotification shall raise the error OCU\_E\_UNINIT and

dIf development error detection is enabled for the OCU driver: If the parameter Channel is invalid (not within the range specified by configuration), the function Ocu\_DisableNotification shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and return without

dIf development error detection is enabled for the OCU driver: If the notification function is the NULL pointer, the function Ocu\_DisableNotification shall raise the error OCU\_E\_

47 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

NO\_VALID\_NOTIF and return without any action.c

<span id="page-47-0"></span>**8.3.11 Ocu\_EnableNotification**

d

c

nels.c

*Upstream requirements:* [SRS\\_Ocu\\_00007](#page-16-15)

*Service Name* Ocu\_EnableNotification

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ocu.h

tion of the indexed channel.c

<span id="page-47-5"></span>**[SWS\_Ocu\_00116]**

<span id="page-47-2"></span>**[SWS\_Ocu\_00117]**

<span id="page-47-1"></span>**[SWS\_Ocu\_00118]**

<span id="page-47-3"></span>**[SWS\_Ocu\_00119]**

return without any action.c

PORTED}.c

*Sync/Async* Synchronous

*Syntax* void Ocu\_EnableNotification (

*Reentrancy* Reentrant for different channel numbers

)

*Upstream requirements:* [SRS\\_Ocu\\_00007](#page-16-15)

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-12)

<span id="page-47-4"></span>**[SWS\_Ocu\_00115] Definition of API function Ocu\_EnableNotification**

[Ocu\\_ChannelType](#page-24-6) ChannelNumber

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

*Description* This service is used to enable notifications from an OCU channel.

dThe function Ocu\_EnableNotification shall enable the OCU compare match notifica-

dThe function Ocu\_EnableNotification shall be reentrant if it is called for different chan-

dThe function Ocu\_EnableNotification shall be pre compile time configurable On/Off by the configuration parameter: OcuNotificationSupported {OCU\_NOTIFICATION\_SUP-

dIf development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_EnableNotification shall raise the error OCU\_E\_UNINIT and

48 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-15-9) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

<span id="page-48-1"></span>**[SWS\_Ocu\_00120]**

without any action.c

<span id="page-48-2"></span>**[SWS\_Ocu\_00121]**

d

c

<span id="page-48-0"></span>**8.3.12 Ocu\_GetVersionInfo**

*Service Name* Ocu\_GetVersionInfo

*Service ID [hex]* 0x09

*Return value* None

*Available via* Ocu.h

<span id="page-48-4"></span>**[SWS\_Ocu\_00123]**

• Module Id

• Vendor Id

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Ocu\_GetVersionInfo (

)

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-15-10)

The version information includes:

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

<span id="page-48-3"></span>**[SWS\_Ocu\_00122] Definition of API function Ocu\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module

dThe function Ocu\_GetVersionInfo shall return the version information of this module.

49 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_BSW\\_00482,](#page-16-5) [SRS\\_BSW\\_00407](#page-15-10)

*Description* This service returns the version information of this module.

NO\_VALID\_NOTIF and return without any action.c

dIf development error detection is enabled for the OCU driver: If the parameter Channel is invalid (not within the range specified by configuration), then the function Ocu\_EnableNotification shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and return

dIf development error detection is enabled for the OCU driver: If the notification function is the NULL pointer, the function Ocu\_EnableNotification shall raise the error OCU\_E\_

• Vendor specific version numbers.

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-15-10) [SRS\\_BSW\\_00411](#page-15-11)

sioninfo is a null pointer, and return without any action.c

dThe function Ocu\_GetVersionInfo shall be pre compile time configurable On/Off by

**[SWS\_Ocu\_00125]** dIf source code for caller and callee of Ocu\_GetVersionInfo is available; the OCU driver should realize Ocu\_GetVersionInfo as a macro, defined in

dIf development error detection is enabled for the OCU driver, the function Ocu\_Get VersionInfo shall raise development error OCU\_E\_PARAM\_POINTER if parameter ver-

Since the OCU Driver is a module on the lowest architectural layer it doesn't provide

The OCU driver offers only synchronous services and therefore doesn't need any

50 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

In this chapter all interfaces required from other modules are listed.

This module does not require any mandatory interfaces.

the configuration parameter: OcuVersionInfoApi {OCU\_VERSION\_INFO\_API}.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00386,](#page-15-2) [SRS\\_SPAL\\_12448](#page-17-4)

c

<span id="page-49-5"></span>**[SWS\_Ocu\_00124]**

the module's header file.c

<span id="page-49-0"></span>**8.4 Callback notifications**

<span id="page-49-1"></span>**8.5 Scheduled functions**

<span id="page-49-2"></span>**8.6 Expected interfaces**

<span id="page-49-3"></span>**8.6.1 Mandatory interfaces**

scheduled functions.

any call-back functions for lower layer modules.

<span id="page-49-4"></span>**[SWS\_Ocu\_00126]**

<span id="page-50-0"></span>**8.6.2 Optional interfaces**

<span id="page-50-1"></span>**8.6.3 Configurable interfaces**

**tion\_<Channel>**

are not fixed because they are configurable.

*Service Name* Ocu\_Notification\_<Channel>

*Sync/Async* Synchronous

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Syntax* void Ocu\_Notification\_<Channel> ( void )

*Reentrancy* Reentrancy of this API call depends on the user code

of the module.

d

c

d

c

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-50-2"></span>**[SWS\_Ocu\_00127] Definition of optional interfaces requested by module Ocu**

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-50-3"></span>**[SWS\_Ocu\_00128] Definition of configurable interface Ocu\_Notifica-**

*Description* This notification function is called when a compare match occurs on the associated channel.

The notification prototype Ocu\_Notification\_<channel#> is for the notification callback

51 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

function provided by the upper layer and shall be implemented by the user.

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-15-12) [SRS\\_BSW\\_00360,](#page-15-13) [SRS\\_SPAL\\_00157](#page-16-16)

Det\_ReportError Det.h Service to report development errors.

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-14-4) [SRS\\_BSW\\_00369](#page-15-3)

*API Function Header File Description*

<span id="page-51-1"></span>**[SWS\_Ocu\_00129]**

<span id="page-51-3"></span>**[SWS\_Ocu\_00130]**

tion\_<Channel#>c

<span id="page-51-2"></span>**[SWS\_Ocu\_00132]**

<span id="page-51-0"></span>**[SWS\_Ocu\_00133]**

executed.c

tion.c

*Upstream requirements:* [SRS\\_SPAL\\_00157](#page-16-16)

there's a compare match on that channel.c

*Upstream requirements:* [SRS\\_SPAL\\_12129](#page-17-6)

*Upstream requirements:* [SRS\\_SPAL\\_12056](#page-16-17)

dThe OCU driver shall reset the interrupt flag

dThe OCU driver shall call the function Ocu\_Notification\_<Channel#> according to the last call of Ocu\_EnableNotification/Ocu\_DisableNotification for channel <Channel#>, if

(if needed by hardware) associated with the notification Ocu\_Notifica-

dIf the NULL pointer is configured for a notification call-back, then no call-back shall be

dWhen the notification mechanism is disabled, the OCU driver shall send no notifica-

52 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_Ocu\\_00002,](#page-16-6) [SRS\\_Ocu\\_00006,](#page-16-18) [SRS\\_Ocu\\_00007](#page-16-15)

<span id="page-52-0"></span>**9 Sequence diagrams**

**Figure 9.1: Ocu Initialization**

53 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

<span id="page-52-1"></span>**9.1 Initialization**

<span id="page-53-0"></span>**9.2 De-initialization**

**Figure 9.2: Ocu De-initialization**

<span id="page-54-0"></span>**9.3 Using the Ocu Notifications**

<span id="page-54-1"></span>**9.4 Ocu\_SetPinState**

**Figure 9.3: Enable and disable notifications**

**Figure 9.4: Ocu driver sets the pin state**

<span id="page-55-0"></span>**9.5 Ocu\_SetPinAction**

(Ocu\_SetRelativeThreshold).

<span id="page-55-1"></span>**9.6 Setting a new compare threshold**

**Figure 9.5: Change the pin state upon compare match**

Refer to the chapters [8.3.8](#page-39-0) (Ocu\_SetAbsoliteThreshold) and [8.3.9](#page-42-0)

<span id="page-56-0"></span>**10 Configuration specification**

<span id="page-56-1"></span>**10.1 How to read this chapter**

• AUTOSAR Layered Software Architecture [\[4\]](#page-9-6)

• AUTOSAR ECU Configuration Specification[\[3\]](#page-9-5)

TOSAR configuration metamodel in detail.

<span id="page-56-2"></span>**10.1.1 Configuration and configuration parameters**

SWS\_BSWGeneral.

ECU configuration.

configuration point in time.

<span id="page-56-3"></span>**10.1.2 Containers**

uration Specification document.

OCU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-56-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-58-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

this document describes the AUTOSAR configuration methodology and the AU-

The following is only a short survey of the topic and it will not replace the ECU Config-

Configuration parameters define the variability of the generic part(s) of an implementation of a module. This means that only generic or configurable module implementation can be adapted to the environment (software/hardware) in use during system and/or

The configuration of parameters can be achieved at different times during the software process: before compile time, before link time or after build time. In the following, the term "configuration class" (of a parameter) shall be used in order to refer to a specific

57 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

Containers structure the set of configuration parameters. This means:

• all configuration parameters are kept in containers.

In addition to this section, it is highly recommended to read the documents:

intend to leave Chapter [10.1](#page-56-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-75-0) specifies published information of the module OCU.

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

58 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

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

<span id="page-57-0"></span>**10.1.3 Specification template for configuration parameters**

<span id="page-58-0"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-18-0) and Chapter [8.](#page-24-0)

pings which are not supported by the implementation.c

**[ECUC\_Ocu\_00136] Definition of EcucModuleDef Ocu** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of Ocu (Output Compare Unit) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[OcuConfigurationOfOptionalApis](#page-62-0) 1 Configuration of optional APIs.

<span id="page-58-1"></span>**10.2.1 Ocu**

**Included Containers**

c

**Module Name** Ocu

**Post-Build Variant Support** true

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Ocu\_00170]** dThe OCU module shall reject configurations with partition map-

[OcuConfigSet](#page-66-1) 1 This container is the base of a Configuration Set, which contains

59 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

[OcuGeneral](#page-59-1) 1 This container contains the module-wide configuration

<span id="page-58-2"></span>the configured OCU channels. This way, different configuration

sets can be defined for post-build process.

parameters of the OCU Driver.

**Figure 10.1: Ocu configuration**

**[SWS\_Ocu\_CONSTR\_00001]** dThe ECUC partitions referenced by OcuKernelEcuc PartitionRef shall be a subset of the ECUC partitions referenced by OcuEcucPartition

**[ECUC\_Ocu\_00137] Definition of EcucParamConfContainerDef OcuGeneral** d

**Description** This container contains the module-wide configuration parameters of the OCU Driver.

60 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

**Parameter Name Multiplicity ECUC ID**

[OcuDevErrorDetect](#page-60-0) 1 [\[ECUC\\_Ocu\\_00138\]](#page-60-1) [OcuEcucPartitionRef](#page-60-2) 0..\* [\[ECUC\\_Ocu\\_00167\]](#page-60-3) [OcuKernelEcucPartitionRef](#page-61-1) 0..1 [\[ECUC\\_Ocu\\_00168\]](#page-61-2)

<span id="page-59-0"></span>**10.2.2 OcuGeneral**

**Configuration Parameters**

**Included Parameters**

<span id="page-59-1"></span>**Container Name** OcuGeneral **Parent Container** [Ocu](#page-58-2)

Ref.c

**No Included Containers**

**Parameter Name** OcuDevErrorDetect **Parent Container** [OcuGeneral](#page-59-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OcuEcucPartitionRef **Parent Container** [OcuGeneral](#page-59-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-60-1"></span>**[ECUC\_Ocu\_00138] Definition of EcucBooleanParamDef OcuDevErrorDetect** d

<span id="page-60-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-60-2"></span>**Post-build time** –

<span id="page-60-3"></span>**[ECUC\_Ocu\_00167] Definition of EcucReferenceDef OcuEcucPartitionRef** d

**Description** Maps the OCU driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

61 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

c

c

<span id="page-61-2"></span>**[ECUC\_Ocu\_00168] Definition of EcucReferenceDef OcuKernelEcucPartitionRef**

**Description** Maps the OCU kernel to zero or one ECUC partitions to assign the driver kernel to a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Ocu\_CONSTR\_00004]** dIf OcuEcucPartitionRef references one or more ECUC partitions, OcuKernelEcucPartitionRef shall have a multiplicity of one and reference

**Figure 10.2: Ocu General Configuration**

**[ECUC\_Ocu\_00139] Definition of EcucParamConfContainerDef OcuConfigura-**

62 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the OCU driver is mapped to.

<span id="page-61-1"></span>certain core. The ECUC partition referenced is a subset of the ECUC partitions where

**Parameter Name** OcuKernelEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [OcuGeneral](#page-59-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

one of these ECUC partitions as wellc

<span id="page-61-0"></span>**10.2.3 OcuConfigurationOfOptionalApis**

**tionOfOptionalApis** d

**Multiplicity Configuration Class**

**Value Configuration Class**

d

<span id="page-62-0"></span>**Container Name** OcuConfigurationOfOptionalApis

**Description** Configuration of optional APIs.

**Parameter Name Multiplicity ECUC ID**

[OcuDeInitApi](#page-62-1) 1 [\[ECUC\\_Ocu\\_00140\]](#page-62-2) [OcuGetCounterApi](#page-62-3) 1 [\[ECUC\\_Ocu\\_00141\]](#page-62-4) [OcuNotificationSupported](#page-63-0) 1 [\[ECUC\\_Ocu\\_00142\]](#page-63-1) [OcuSetAbsoluteThresholdApi](#page-63-2) 1 [\[ECUC\\_Ocu\\_00143\]](#page-63-3) [OcuSetPinActionApi](#page-64-0) 1 [\[ECUC\\_Ocu\\_00144\]](#page-64-1) [OcuSetPinStateApi](#page-64-2) 1 [\[ECUC\\_Ocu\\_00145\]](#page-64-3) [OcuSetRelativeThresholdApi](#page-64-4) 1 [\[ECUC\\_Ocu\\_00146\]](#page-64-5) [OcuVersionInfoApi](#page-65-0) 1 [\[ECUC\\_Ocu\\_00147\]](#page-65-1)

<span id="page-62-2"></span>**[ECUC\_Ocu\_00140] Definition of EcucBooleanParamDef OcuDeInitApi** d

**Link time** –

**Post-build time** –

<span id="page-62-4"></span>**[ECUC\_Ocu\_00141] Definition of EcucBooleanParamDef OcuGetCounterApi** d

<span id="page-62-3"></span>5

63 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

**Description** Adds / removes the service Ocu\_GetCounter() from the code.

<span id="page-62-1"></span>**Pre-compile time** X All Variants

**Description** Adds / removes the service Ocu\_DeInit() from the code.

**Parent Container** [Ocu](#page-58-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** OcuDeInitApi

**Scope / Dependency** scope: local

**Parameter Name** OcuGetCounterApi

**Type** EcucBooleanParamDef

**Parent Container** [OcuConfigurationOfOptionalApis](#page-62-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [OcuConfigurationOfOptionalApis](#page-62-0)

**Type** EcucBooleanParamDef

c

4

<span id="page-63-1"></span>**[ECUC\_Ocu\_00142] Definition of EcucBooleanParamDef OcuNotificationSup-**

**Description** Adds / removes the services Ocu\_EnableNotification() and Ocu\_DisableNotification()

**Link time** –

**Post-build time** –

**Description** Adds / removes the service Ocu\_SetAbsoluteThreshold() from the code.

**Link time** –

**Post-build time** –

64 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

<span id="page-63-3"></span>**[ECUC\_Ocu\_00143] Definition of EcucBooleanParamDef OcuSetAbsolute**

<span id="page-63-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

c

**ported** d

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**ThresholdApi** d

**Parameter Name** OcuNotificationSupported **Parent Container** [OcuConfigurationOfOptionalApis](#page-62-0)

**Type** EcucBooleanParamDef

**Parameter Name** OcuSetAbsoluteThresholdApi **Parent Container** [OcuConfigurationOfOptionalApis](#page-62-0)

**Type** EcucBooleanParamDef

<span id="page-63-0"></span>from the code.

**Pre-compile time** X All Variants

<span id="page-64-1"></span>**[ECUC\_Ocu\_00144] Definition of EcucBooleanParamDef OcuSetPinActionApi** d

<span id="page-64-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Adds / removes the service Ocu\_SetRelativeThreshold() from the code.

**Link time** –

**Post-build time** –

65 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

<span id="page-64-5"></span>**[ECUC\_Ocu\_00146] Definition of EcucBooleanParamDef OcuSetRelativeThresh-**

<span id="page-64-4"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-64-2"></span>**Post-build time** –

<span id="page-64-3"></span>**[ECUC\_Ocu\_00145] Definition of EcucBooleanParamDef OcuSetPinStateApi** d

**Description** Adds / removes the service Ocu\_SetPinAction() from the code.

**Description** Adds / removes the service Ocu\_SetPinState() from the code.

**Parameter Name** OcuSetPinActionApi

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** OcuSetPinStateApi

**Type** EcucBooleanParamDef

**Parameter Name** OcuSetRelativeThresholdApi **Parent Container** [OcuConfigurationOfOptionalApis](#page-62-0)

**Type** EcucBooleanParamDef

**Parent Container** [OcuConfigurationOfOptionalApis](#page-62-0)

**Value Configuration Class**

c

c

c

**oldApi** d

**Parent Container** [OcuConfigurationOfOptionalApis](#page-62-0)

<span id="page-65-1"></span>**[ECUC\_Ocu\_00147] Definition of EcucBooleanParamDef OcuVersionInfoApi** d

<span id="page-65-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Figure 10.3: Ocu Configuration Of Optional Apis**

66 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

**Description** Switch to indicate that the Ocu\_GetVersionInfo() is supported.

**Parameter Name** OcuVersionInfoApi

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OcuConfigurationOfOptionalApis](#page-62-0)

<span id="page-66-0"></span>**10.2.4 OcuConfigSet**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

**Range**

c

**Container Name** OcuConfigSet

**Parameter Name** OcuCountdirection **Parent Container** [OcuConfigSet](#page-66-1)

**Type** EcucEnumerationParamDef

**Default value** [OCU\\_UPCOUNTING](#page-66-4)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [Ocu](#page-58-2)

**[ECUC\_Ocu\_00148] Definition of EcucParamConfContainerDef OcuConfigSet** d

**Description** This container is the base of a Configuration Set, which contains the configured OCU

[OcuHWSpecificSettings](#page-74-0) 0..\* This container contains Ocu-specific parameters for selecting

hardware.

<span id="page-66-3"></span>**[ECUC\_Ocu\_00149] Definition of EcucEnumerationParamDef OcuCountdirection**

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[OcuCountdirection](#page-66-2) 0..1 [\[ECUC\\_Ocu\\_00149\]](#page-66-3)

[OcuChannel](#page-67-1) 1..\* Configuration of an individual OCU channel.

**Description** This parameter indicates the count direction for the whole OCU driver.

**Link time** –

**Link time** –

67 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

<span id="page-66-1"></span>channels. This way, different configuration sets can be defined for post-build process.

Implementation is defined vendor specific.

<span id="page-66-2"></span>OCU\_DOWNCOUNTING The OCU counter will reckon from the maximum

OCU\_UPCOUNTING The OCU counter will reckon from the minimum

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-66-4"></span>to the minimum value.

to the maximum value.

the clock source and setting optional prescalers if supported by

<span id="page-67-0"></span>**10.2.5 OcuChannel**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Channel** d

<span id="page-67-1"></span>**Container Name** OcuChannel **Parent Container** [OcuConfigSet](#page-66-1)

**Description** Configuration of an individual OCU channel.

**Parameter Name** OcuAssignedHardwareChannel

**Parent Container** [OcuChannel](#page-67-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name Multiplicity ECUC ID**

[OcuAssignedHardwareChannel](#page-67-2) 1 [\[ECUC\\_Ocu\\_00151\]](#page-67-3) [OcuChannelId](#page-68-0) 1 [\[ECUC\\_Ocu\\_00152\]](#page-68-1) [OcuChannelTickDuration](#page-68-2) 1 [\[ECUC\\_Ocu\\_00153\]](#page-68-3) [OcuDefaultThreshold](#page-68-4) 1 [\[ECUC\\_Ocu\\_00154\]](#page-68-5) [OcuHardwareTriggeredAdc](#page-69-0) 0..1 [\[ECUC\\_Ocu\\_00155\]](#page-69-1) [OcuHardwareTriggeredDMA](#page-69-2) 0..1 [\[ECUC\\_Ocu\\_00156\]](#page-69-3) [OcuMaxCounterValue](#page-70-0) 1 [\[ECUC\\_Ocu\\_00157\]](#page-70-1) [OcuNotification](#page-70-2) 0..1 [\[ECUC\\_Ocu\\_00158\]](#page-70-3) [OcuOutputPinDefaultState](#page-71-0) 0..1 [\[ECUC\\_Ocu\\_00160\]](#page-71-1) [OcuOutputPinUsed](#page-71-2) 1 [\[ECUC\\_Ocu\\_00159\]](#page-71-3) [OcuChannelEcucPartitionRef](#page-72-0) 0..\* [\[ECUC\\_Ocu\\_00169\]](#page-72-1) [OcuHWSpecificSettingsRef](#page-72-2) 0..1 [\[ECUC\\_Ocu\\_00170\]](#page-72-3)

**[ECUC\_Ocu\_00150] Definition of EcucParamConfContainerDef OcuChannel** d

<span id="page-67-3"></span>**[ECUC\_Ocu\_00151] Definition of EcucIntegerParamDef OcuAssignedHardware**

<span id="page-67-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** The physical hardware channel that is assigned to this logical channel.

**Link time** –

<span id="page-68-1"></span>**[ECUC\_Ocu\_00152] Definition of EcucIntegerParamDef OcuChannelId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-68-3"></span>**[ECUC\_Ocu\_00153] Definition of EcucIntegerParamDef OcuChannelTickDura-**

**Description** Specifies the number of input clock edges (rising or falling edges) required to increase

used HW, not all values may be relevant

**Link time** –

<span id="page-68-5"></span>**[ECUC\_Ocu\_00154] Definition of EcucIntegerParamDef OcuDefaultThreshold** d

<span id="page-68-4"></span>5

69 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

**Description** Channel Id of the OCU channel. This value will be assigned to the symbolic name

channel to the physical OCU hardware channel.

**Pre-compile time** X All Variants

<span id="page-68-0"></span>derived from the OcuChannel container short name. It defines the assignment of the

<span id="page-68-2"></span>the channel counter by one (i.e. one counter tick). The value range depends on the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** OcuChannelId **Parent Container** [OcuChannel](#page-67-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**tion** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [OcuChannel](#page-67-1)

**Range** 1 .. 32768

**Scope / Dependency** scope: local

**Parameter Name** OcuDefaultThreshold **Parent Container** [OcuChannel](#page-67-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Value of comparison threshold used for Initialization.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** –

**Value Configuration Class**

**Parameter Name** OcuChannelTickDuration

**Type** EcucIntegerParamDef

4

<span id="page-69-1"></span>**[ECUC\_Ocu\_00155] Definition of EcucIntegerParamDef OcuHardwareTriggered**

**Description** This parameter is used to allow the OCU channel to trigger an ADC channel upon

**Link time** –

**Link time** –

<span id="page-69-3"></span>**[ECUC\_Ocu\_00156] Definition of EcucIntegerParamDef OcuHardwareTriggered**

**Description** This parameter is used to allow the OCU channel to trigger a DMA channel upon

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

represents the DMA physical channel to trigger.

5

70 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

represents the ADC physical channel to trigger.

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-69-0"></span>compare match, if this is supported by hardware. The value of the parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-69-2"></span>compare match, if this is supported by hardware. The value of the parameter

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [OcuChannel](#page-67-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [OcuChannel](#page-67-1)

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** OcuHardwareTriggeredDMA

**Type** EcucIntegerParamDef

**Parameter Name** OcuHardwareTriggeredAdc

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

**DMA** d

**Adc** d

4

<span id="page-70-1"></span>**[ECUC\_Ocu\_00157] Definition of EcucIntegerParamDef OcuMaxCounterValue** d

**Description** Maximum value in ticks, the counter of the OCU channel is able to count.

**Link time** –

<span id="page-70-3"></span>**[ECUC\_Ocu\_00158] Definition of EcucFunctionNameDef OcuNotification** d

**Link time** –

**Link time** –

71 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

**Description** Definition of a function pointer to a Callback function.

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-70-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-70-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Link time** –

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

**Parameter Name** OcuMaxCounterValue

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parent Container** [OcuChannel](#page-67-1)

**Scope / Dependency** scope: local

**Parameter Name** OcuNotification **Parent Container** [OcuChannel](#page-67-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-71-1"></span>**[ECUC\_Ocu\_00160] Definition of EcucEnumerationParamDef OcuOutputPinDe-**

**Description** The parameter OcuOutputPinDefaultState represents the state that a pin associated with a channel shall be set to after initialisation.

**Link time** –

**Link time** –

<span id="page-71-3"></span>**[ECUC\_Ocu\_00159] Definition of EcucBooleanParamDef OcuOutputPinUsed** d

False: the channel does not use an output pin.

**Pre-compile time** X All Variants

**Description** Information about the usage of an output pin on this channel.

<span id="page-71-2"></span>True: the channel uses an output pin.

**Link time** –

**Post-build time** –

72 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

OCU\_HIGH The OCU channel output pin will be set to high (3

OCU\_LOW The OCU channel output pin will be set to low

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-71-0"></span>or 5 V) when requested.

(0V) when requested.

**faultState** d

**Range**

c

c

**Parameter Name** OcuOutputPinDefaultState

**Type** EcucEnumerationParamDef

**Parent Container** [OcuChannel](#page-67-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** OcuOutputPinUsed **Parent Container** [OcuChannel](#page-67-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-72-1"></span>**[ECUC\_Ocu\_00169] Definition of EcucReferenceDef OcuChannelEcucPartition**

**Description** Maps an OCU channel to zero or multiple ECUC partitions to limit the access to this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the OcuHWSpecificSettings used by the OcuChannel.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Ocu\_CONSTR\_00002]** dThe ECUC partitions referenced by OcuChannelEcuc PartitionRef shall be a subset of the ECUC partitions referenced by OcuEcucPartition

**[SWS\_Ocu\_CONSTR\_00005]** dIf OcuEcucPartitionRef references one or more ECUC

73 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

partitions, OcuKernelEcucPartitionRef shall have a multiplicity of one and reference

<span id="page-72-3"></span>**[ECUC\_Ocu\_00170] Definition of EcucReferenceDef OcuHWSpecificSettingsRef**

<span id="page-72-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the OCU driver is mapped to.

<span id="page-72-0"></span>channel. The ECUC partitions referenced are a subset of the ECUC partitions where

**Parameter Name** OcuChannelEcucPartitionRef

**Type** Reference to EcucPartition

**Parameter Name** OcuHWSpecificSettingsRef

**Type** Reference to [OcuHWSpecificSettings](#page-74-0)

**Parent Container** [OcuChannel](#page-67-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [OcuChannel](#page-67-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Ref** d

c

d

c

Ref.c

one of these ECUC partitions as wellc

<span id="page-73-0"></span>**10.2.6 OcuHWSpecificSettings**

**Settings** d

**Figure 10.4: Ocu Channel Configuration**

**[ECUC\_Ocu\_00164] Definition of EcucParamConfContainerDef OcuHWSpecific**

**Container Name** OcuHWSpecificSettings

**Description** This container contains Ocu-specific parameters for selecting the clock source and setting optional prescalers if supported by hardware.

<span id="page-74-0"></span>Implementation is defined vendor specific.

<span id="page-74-2"></span>**[ECUC\_Ocu\_00165] Definition of EcucEnumerationParamDef OcuClockSource** d

**Description** The OCU driver specific clock input for the unit can statically be configured to select

**Link time** –

**Link time** –

<span id="page-74-4"></span>**[ECUC\_Ocu\_00166] Definition of EcucEnumerationParamDef OcuPrescale** d

**Description** Optional OCU driver specific clock prescale factor, if supported by hardware. Implementation is defined vendor specific.

<span id="page-74-3"></span>5

75 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

<span id="page-74-1"></span>different clock sources if provided by hardware. Enumeration literals are defined vendor

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

specific.

[OcuClockSource](#page-74-1) 0..1 [\[ECUC\\_Ocu\\_00165\]](#page-74-2) [OcuPrescale](#page-74-3) 0..1 [\[ECUC\\_Ocu\\_00166\]](#page-74-4)

**Parent Container** [OcuConfigSet](#page-66-1)

**Parameter Name** OcuClockSource **Parent Container** [OcuHWSpecificSettings](#page-74-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Range** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** OcuPrescale

**Multiplicity** 0..1

**Parent Container** [OcuHWSpecificSettings](#page-74-0)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

4

**Link time** –

**Link time** –

**Figure 10.5: Ocu Configuration Of HW Specific Settings**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

dThe standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[5\]](#page-9-7) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Software Modules

Additional module-specific published parameters are listed in the appendix Chapter [A](#page-76-0)

76 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-15-14) [SRS\\_BSW\\_00003,](#page-14-14) [SRS\\_BSW\\_00318](#page-14-15)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Range** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-75-0"></span>**10.3 Published Information**

<span id="page-75-1"></span>**[SWS\_Ocu\_00169]**

[\[2\]](#page-9-4).c

if applicable.

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-76-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_-

SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265

77 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

dThese requirements are not applicable to this specification.c

00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_- 00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_- 00161, SRS\_BSW\_00162, SRS\_BSW\_00005, [SRS\\_BSW\\_00415,](#page-16-1) SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_- 00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_- 00310, SRS\_BSW\_00373, [SRS\\_BSW\\_00327,](#page-14-6) SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00408, SRS\_BSW\_00410, SRS\_BSW\_- 00348, SRS\_BSW\_00353, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, [SRS\\_BSW\\_00312,](#page-14-13) SRS\_BSW\_00006, [SRS\\_BSW\\_-](#page-15-4) [00357,](#page-15-4) [SRS\\_BSW\\_00377,](#page-15-6) SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_- 00358, SRS\_BSW\_00414, [SRS\\_BSW\\_00359,](#page-15-12) [SRS\\_BSW\\_00360,](#page-15-13) SRS\_BSW\_00330, [SRS\\_BSW\\_00331,](#page-14-7) SRS\_BSW\_00009, SRS\_BSW\_- 00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, [SRS\\_BSW\\_00003,](#page-14-14) SRS\_BSW\_00341, SRS\_SPAL\_12267, [SRS\\_-](#page-17-3) [SPAL\\_12461,](#page-17-3) SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_- 12068, SRS\_SPAL\_12069, SRS\_SPAL\_12169, SRS\_SPAL\_12075, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_-

**[SWS\_Ocu\_NA\_00156]**

<span id="page-77-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

none

none

none

none

none

<span id="page-77-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-77-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-77-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-77-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-77-6"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-77-7"></span>**B.1.6 Deleted Constraints in R24-11**

**Number Heading**

[\[SWS\\_Ocu\\_00169\]](#page-75-1)

<span id="page-77-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Changed Specification Items in R24-11**

<span id="page-78-0"></span>**B.2 Traceable item history of this document according to AU-**

79 of 79 Document ID 615: AUTOSAR\_CP\_SWS\_OCUDriver

**TOSAR Release R23-11**

none

none

none

none

none

none

<span id="page-78-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-78-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-78-3"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-78-4"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-78-5"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-78-6"></span>**B.2.6 Deleted Constraints in R23-11**