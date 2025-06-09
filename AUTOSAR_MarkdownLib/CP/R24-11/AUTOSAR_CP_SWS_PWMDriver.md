**Document Title** Specification of PWM Driver

**Document Change History**

• No content changes

• No content changes

sense anymore

Classification

published

5

1 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

• Runtime error added on [\[SWS\\_Pwm\\_00200\]](#page-19-0)

[\[SWS\\_Pwm\\_NA\\_00153\]](#page-65-0)

• [SWS\_Pwm\_00061] removed as

• Minor corrections in section Error

• Introduced MCAL Multicore Distribution

• Changed Document Status from Final to

• Changed ID from [SWS\_Pwm\_00153] to

<Module>\_ConfigTypes are introduced as implementation specific and therefore additional requirements did not make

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

**Document Identification No** 37

• Incporporated concept MCAL Multicore

• Fixed document structure for automated

• Added classification for Runtime error

• Updated [Pwm\\_GetOutputState](#page-32-0) return value requirement [\[SWS\\_Pwm\\_30051\]](#page-33-0)

• Removed [SWS\_Pwm\_20069], [SWS\_Pwm\_10120] and [SWS\_Pwm\_20120]

• Updated Configuration Class for

• Removed definition of Configuration

• Removed Unresolved References of

• Updated Header file structure diagram

• Removed requirements with respect to

• Updated trace reference for code file

• Introduction of McuClockReferencePoint

• Updated requirements related to [Pwm-](#page-54-0)[PowerStateAsynchTransitionMode](#page-54-0)

• Updated Scheduled Functions chapter

• Removed chapter(s) on change

• Removal of obsolete elements

Distribution (Draft)

• Header File Cleanup

document processing

and its references

[PwmChannelId](#page-58-0)

BSW requirements

NULL\_PTR check

• DET has been renamed

structure requirement

• Editorial changes

• Editorial changes

documentation

5

2 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

variants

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

• Added ECU degradation concept

• Split memory map header

Administration • Re-formulated [\[SWS\\_Pwm\\_00045\]](#page-45-0)

is unique.

• New Error symbol:

• Adapted to new SWS BSW General

[PWM\\_E\\_PARAM\\_POINTER](#page-18-0), shall be reported if API [Pwm\\_GetVersionInfo](#page-40-0) service is called with a NULL parameter

• Updated the chapter Version Check

• Added the chapter Debug Support

• Splitted some requirements so each ID

• Tables generated from UML-models and UML-diagrams linked to UML-model

• General improvements of requirements in preparation of CT-development

• Reactivation concept for IDLE PWM

• Development error in case of already

• Document meta information extended

• The behavior of the function

• Legal disclaimer revised

• Legal disclaimer revised

channels adapted

initialized module added

• Small layout adaptations made

• Maintenance in phrasing and explaining

[Pwm\\_SetPeriodAndDuty](#page-29-0) is explained in case of an input value of zero period.

4

Administration

Administration

Administration

Administration

Administration

5

3 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

• Updated file include structure

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template.

• Notifications are configurable

PWM APIs

• Added configuration macros ON/OFF for

PWM\_PERIOD\_UPDATED\_ENDPERIOD to [PwmPeriodUpdatedEndperiod](#page-53-0)

• Updated PWM signal description figure

• Document structure adapted to common

• Modify abstraction level of PWM channel

• Update the configuration of the module

• Renamed configuration parameter

4

Administration • Initial Release

4 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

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

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-20-0) 21

6 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

[8.1 Imported types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 Pwm\\_ChannelType](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 Pwm\\_PeriodType](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.3 Pwm\\_OutputStateType](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.4 Pwm\\_EdgeNotificationType](#page-21-2) . . . . . . . . . . . . . . . . . . . . 22 [8.2.5 Pwm\\_ChannelClassType](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [8.2.6 Pwm\\_ConfigType](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 General behavior](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Time Unit Ticks](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Background & Rationale](#page-14-3) . . . . . . . . . . . . . . . . . . . . . 15 [7.2.2 Requirements](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 Support and management of HW low power states](#page-14-5) . . . . . . . . . . . . 15 [7.3.1 Background](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.2 Requirements](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 Duty Cycle Resolution and scaling](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [7.5 Version check](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.6 Error Classification](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.6.1 Development Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.6.2 Runtime Errors](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.3 Production Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.4 Extended Production Errors](#page-19-3) . . . . . . . . . . . . . . . . . . . . 20 [7.7 Security Events](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header file structure](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.2.7 Pwm\\_PowerStateRequestResultType](#page-23-0) . . . . . . . . . . . . . . 24 [8.2.8 Pwm\\_PowerStateType](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [8.3 Function definitions](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.1 Pwm\\_Init](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.2 Pwm\\_DeInit](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.3 Pwm\\_SetDutyCycle](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.4 Pwm\\_SetPeriodAndDuty](#page-29-1) . . . . . . . . . . . . . . . . . . . . . 30 [8.3.5 Pwm\\_SetOutputToIdle](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.6 Pwm\\_GetOutputState](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.7 Pwm\\_DisableNotification](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.3.8 Pwm\\_EnableNotification](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [8.3.9 Pwm\\_SetPowerState](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.10 Pwm\\_GetCurrentPowerState](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [8.3.11 Pwm\\_GetTargetPowerState](#page-37-1) . . . . . . . . . . . . . . . . . . . . 38 [8.3.12 Pwm\\_PreparePowerState](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [8.3.13 Pwm\\_GetVersionInfo](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . 41 [8.4 Callback notifications](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5 Scheduled functions](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5.1 Pwm\\_Main\\_PowerTransitionManager](#page-41-0) . . . . . . . . . . . . . . 42 [8.6 Expected interfaces](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.1 Mandatory interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.2 Optional interfaces](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.3 Configurable interfaces](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . 43 [8.7 Service Interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.8 API parameter checking](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[9 Sequence diagrams](#page-46-0) 47

[10 Configuration specification](#page-50-0) 51

[A Not applicable requirements](#page-65-1) 66

7 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

[10.1 How to read this chapter](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2 Containers and configuration parameters](#page-50-2) . . . . . . . . . . . . . . . . . . 51 [10.2.1 Pwm](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2.2 PwmGeneral](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.3 PwmPowerStateConfig](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.4 PwmChannel](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.5 PwmChannelConfigSet](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [10.2.6 PwmConfigurationOfOptApiServices](#page-61-1) . . . . . . . . . . . . . . . 62 [10.3 Published Information](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[9.1 Initialization](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.2 De-initialization](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.3 Setting the duty cycle](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.4 Setting the period and the duty](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . 48 [9.5 Setting the PWM output to idle](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . 49 [9.6 Getting the PWM Output state](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.7 Using the PWM notifications](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50

<span id="page-7-0"></span>**1 Introduction and functional overview**

within this specification and is left up to the implementation.

Basic Software module PWM driver.

This specification specifies the functionality, API and the configuration of the AUTOSAR

Each PWM channel is linked to a hardware PWM which belongs to the microcontroller. The type of the PWM signal (for example center Align, left Align, Etc.. ) is not defined

The driver provides functions for initialization and control of the microcontroller internal PWM stage (pulse width modulation). The PWM module generates pulses with variable

**Figure 1.1: PWM Signal Description**

8 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

pulse width. It allows the selection of the duty cycle and the signal period time.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

module that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

PWM Channel Numeric identifier linked to a hardware PWM.

PWM Output State Defines the output state for a PWM signal. It could be: • High. • Low.

PWM Polarity Defines the starting output state of each PWM channel.

period.

PWM period Defines the period of the PWM signal.

PWM Pulse Width Modulation. DEM Diagnostic Event Manager. DET Default Error Tracer. MCU Microcontroller Unit. PLL Phase Locked Loop. ISR Interrupt Service Routine.

The glossary below includes acronyms and abbreviations relevant to the PWM Driver

PWM Idle State The idle state represents the output state of the PWM channel after the call of [Pwm\\_SetOutputToIdle](#page-30-1) or [Pwm\\_DeInit](#page-26-1).

PWM Duty cycle Defines a percentage of the starting level (could be high or low) related to the

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

9 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-5"></span>[3] Specification of Port Driver

<span id="page-9-6"></span>[4] Specification of MCU Driver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PortDriver

AUTOSAR\_CP\_SWS\_MCUDriver

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-9-10"></span>[8] General Requirements on Basic Software Modules

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-9-7"></span>[5] Specification of Default Error Tracer

<span id="page-9-8"></span>[6] Specification of ECU Configuration

AUTOSAR\_CP\_RS\_PWMDriver

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

General], which is also valid for PWM Driver.

<span id="page-9-11"></span>[9] General Requirements on SPAL

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for PWM Driver.

<span id="page-9-9"></span>[7] Requirements on PWM Driver

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-0"></span>**4 Constraints and assumptions**

dThe Pwm SWS does not cover PWM emulation on general purpose I/O.c

• Power State Control APIs are implementable only if the MCAL driver owns the complete underlying HW peripheral i.e. the HW peripheral is not accessed by

11 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

*Upstream requirements:* [SRS\\_Pwm\\_12386](#page-13-0)

<span id="page-10-2"></span>**4.2 Applicability to car domains**

other MCAL modules.

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-10-3"></span>**[SWS\_Pwm\_00001]**

No restrictions.

<span id="page-11-0"></span>**5 Dependencies to other modules**

The PWM Driver depends on the following modules:

on to PLL off) also affect the clock settings of the PWM hardware.

• PORT Driver [\[3\]](#page-9-5): To set the port pin functionality. **PWM141**

mechanism to deliver reference clock signals to peripherals.

*Upstream requirements:* [SRS\\_BSW\\_00346,](#page-12-1) [SRS\\_BSW\\_00314](#page-12-2) dThe Pwm SWS shall not define the code file structure.c

**[SWS\_Pwm\_50075]** dPwm.c shall include Pwm.h, Det.h and .c

**[SWS\_Pwm\_70075]** dPwm\_Irq.c shall include Pwm.h.c

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-4"></span>**[SWS\_Pwm\_00065]**

<span id="page-11-2"></span>**5.1.1 Code file structure**

<span id="page-11-3"></span>**5.1.2 Header file structure**

• MCU Driver [\[4\]](#page-9-6): To set prescaler, system clock and PLL. **PWM142**

• DET [\[5\]](#page-9-7): Default Error Tracer in Development mode. **PWM143**

The PWM depends on the system clock. Thus, changes of the system clock (e.g. PLL

The document [\[6\]](#page-9-8) contains a chapter 4.6 - Clock Tree Configuration, which details the

12 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-12-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[7\]](#page-9-9), [\[8\]](#page-9-10), and [\[9\]](#page-9-11), and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Pwm\\_00007\]](#page-25-0)

[\[SWS\\_Pwm\\_00065\]](#page-11-4)

[\[SWS\\_Pwm\\_00010\]](#page-26-2)

[\[SWS\\_Pwm\\_00070\]](#page-14-6)

[\[SWS\\_Pwm\\_00065\]](#page-11-4)

[\[SWS\\_Pwm\\_00197\]](#page-23-2)

[\[SWS\\_Pwm\\_00013\]](#page-28-1)

[\[SWS\\_Pwm\\_00019\]](#page-29-3)

[\[SWS\\_Pwm\\_00021\]](#page-31-2)

[\[SWS\\_Pwm\\_10080\]](#page-27-1) [\[SWS\\_Pwm\\_10082\]](#page-28-0) [\[SWS\\_Pwm\\_10083\]](#page-30-2) [\[SWS\\_Pwm\\_10084\]](#page-31-0) [\[SWS\\_Pwm\\_10085\]](#page-32-2) [\[SWS\\_Pwm\\_20080\]](#page-27-2) [\[SWS\\_Pwm\\_20082\]](#page-29-2) [\[SWS\\_Pwm\\_20083\]](#page-30-3) [\[SWS\\_Pwm\\_20084\]](#page-31-1) [\[SWS\\_Pwm\\_20085\]](#page-33-2)

[\[SWS\\_Pwm\\_00045\]](#page-45-0) [\[SWS\\_Pwm\\_00047\]](#page-45-1) [\[SWS\\_Pwm\\_00117\]](#page-45-2) [\[SWS\\_Pwm\\_10051\]](#page-44-2) [\[SWS\\_Pwm\\_20051\]](#page-44-3) [\[SWS\\_Pwm\\_30051\]](#page-33-0)

[\[SWS\\_Pwm\\_40002\]](#page-18-3) [\[SWS\\_Pwm\\_50002\]](#page-18-4)

[\[SWS\\_Pwm\\_40002\]](#page-18-3) [\[SWS\\_Pwm\\_50002\]](#page-18-4)

[\[SWS\\_Pwm\\_00045\]](#page-45-0) [\[SWS\\_Pwm\\_00047\]](#page-45-1) [\[SWS\\_Pwm\\_00117\]](#page-45-2) [\[SWS\\_Pwm\\_10051\]](#page-44-2) [\[SWS\\_Pwm\\_20002\]](#page-18-1) [\[SWS\\_Pwm\\_20051\]](#page-44-3) [\[SWS\\_Pwm\\_30002\]](#page-18-2) [\[SWS\\_Pwm\\_30051\]](#page-33-0) [\[SWS\\_Pwm\\_40002\]](#page-18-3) [\[SWS\\_Pwm\\_50002\]](#page-18-4)

[\[SWS\\_Pwm\\_00023\]](#page-33-3) [\[SWS\\_Pwm\\_00024\]](#page-34-1)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

component that is not required in the ECU shall be configurable at

separate the interrupt frame definition

<span id="page-12-4"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Pwm\\_20002\]](#page-18-1) [\[SWS\\_Pwm\\_30002\]](#page-18-2)

<span id="page-12-5"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Pwm\\_20002\]](#page-18-1) [\[SWS\\_Pwm\\_30002\]](#page-18-2)

Modules shall check passed API

configuration of Basic SW modules shall be preferably in physical time

Modules shall provide at least a basic

configuration and conditions for

<span id="page-12-16"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Pwm\\_00117\]](#page-45-2)

service for setting the duty cycle of a

service for setting the period of a

disable the PWM edges notification

set the output of selected channel to

5

13 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

a given state immediately

configuration of PWM channel

<span id="page-12-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-10"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-12-2"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-12-14"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-9"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-12-3"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

set of module files

detecting an error

<span id="page-12-7"></span>**[SRS\_Pwm\_12293]** The PWM driver shall allow the static

properties

selected channel

selected channel

during runtime

<span id="page-12-15"></span>**[SRS\_Pwm\_12299]** The PWM driver shall allow to enable/

<span id="page-12-13"></span>**[SRS\_Pwm\_12358]** The PWM driver shall be capable to

<span id="page-12-11"></span>**[SRS\_Pwm\_12295]** The PWM driver shall provide a

<span id="page-12-12"></span>**[SRS\_Pwm\_12297]** The PWM driver shall provide a

unit

<span id="page-12-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-12-6"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

pre-compile-time

from the service routine

parameters for validity

[\[SWS\\_Pwm\\_00023\]](#page-33-3) [\[SWS\\_Pwm\\_00024\]](#page-34-1)

[\[SWS\\_Pwm\\_00197\]](#page-23-2)

[\[SWS\\_Pwm\\_00010\]](#page-26-2)

[\[SWS\\_Pwm\\_00017\]](#page-28-2)

[\[SWS\\_Pwm\\_00058\]](#page-16-1)

[\[SWS\\_Pwm\\_00022\]](#page-32-3)

[\[SWS\\_Pwm\\_00001\]](#page-10-3)

[\[SWS\\_Pwm\\_00041\]](#page-30-4)

[\[SWS\\_Pwm\\_00059\]](#page-17-3)

[\[SWS\\_Pwm\\_00025\]](#page-43-0)

[\[SWS\\_Pwm\\_00062\]](#page-25-2)

[\[SWS\\_Pwm\\_00026\]](#page-43-1)

[\[SWS\\_Pwm\\_00012\]](#page-27-3)

**Table 6.1: Requirements Tracing**

14 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

[\[SWS\\_Pwm\\_00007\]](#page-25-0) [\[SWS\\_Pwm\\_00052\]](#page-25-1) [\[SWS\\_Pwm\\_00062\]](#page-25-2) [\[SWS\\_Pwm\\_10009\]](#page-25-3) [\[SWS\\_Pwm\\_20009\]](#page-25-4) [\[SWS\\_Pwm\\_30009\]](#page-25-5)

[\[SWS\\_Pwm\\_00010\]](#page-26-2) [\[SWS\\_Pwm\\_00011\]](#page-26-3)

4

**Requirement Description Satisfied by**

PWM-channels shall be stop

interface to set the duty cycle

service to get the state of a PWM

PWM emulation on general purpose

static configuration of the frequency

for some PWM channels

drivers and handlers

interface for initialization

the configured resources

resetting the interrupt flags and calling the according notification

interface for de-initialization

scaling scheme for duty cycle

AUTOSAR Basic Software shall implement notification mechanisms of

cycle of a PWM signal

the PWM-signal

assign notification to each edges of

of the signal period to update the duty

<span id="page-13-3"></span>**[SRS\_Pwm\_12378]** The PWM driver shall be able to

<span id="page-13-7"></span>**[SRS\_Pwm\_12381]** By de-initializing the PWM driver, all

<span id="page-13-8"></span>**[SRS\_Pwm\_12382]** The PWM Driver shall wait to the end

<span id="page-13-1"></span>**[SRS\_Pwm\_12383]** The PWM driver shall provide a 16 bit

channel output

<span id="page-13-10"></span>**[SRS\_Pwm\_12385]** The PWM driver shall provide a

<span id="page-13-0"></span>**[SRS\_Pwm\_12386]** The PWM driver shall not cover a

I/O

<span id="page-13-9"></span>**[SRS\_Pwm\_12389]** The PWM driver shall allow only

<span id="page-13-2"></span>**[SRS\_Pwm\_12459]** The PWM Driver shall provide a

<span id="page-13-11"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-13-4"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-13-5"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

function

<span id="page-13-6"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

<span id="page-13-12"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-7"></span>**[SWS\_Pwm\_00088]** dAll functions from the PWM module except [Pwm\\_Init](#page-24-2), [Pwm\\_-](#page-26-1) [DeInit](#page-26-1) and [Pwm\\_GetVersionInfo](#page-40-0) shall be re-entrant for different PWM channel

In order to keep a simple module implementation, no check of [\[SWS\\_Pwm\\_00088\]](#page-14-7)

**[SWS\_Pwm\_00089]** dThe Pwm module's user shall ensure the integrity if several function calls are made during run time in different tasks or ISRs for the same PWM chan-

To get times out of register values it is necessary to know the oscillator frequency, prescalers and so on. Since these settings are made in MCU and/or in other modules

dAll time units used within the API services of the PWM module shall be of the unit

Some PWM HW Module allow to be set in some operation modes which reduce the power consumption, eventually at the cost of a slower reaction time, a lower performance or eventually complete unavailability. Each PWM module could support one or

15 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-14-5"></span>**7.3 Support and management of HW low power states**

Hence the conversions between time and ticks shall be part of an upper layer.

<span id="page-14-1"></span>**7.1 General behavior**

must be performed by the module.c

<span id="page-14-2"></span>**7.2 Time Unit Ticks**

<span id="page-14-4"></span>**7.2.2 Requirements**

<span id="page-14-6"></span>**[SWS\_Pwm\_00070]**

ticks.c

<span id="page-14-3"></span>**7.2.1 Background & Rationale**

it is not possible to calculate such times.

*Upstream requirements:* [SRS\\_BSW\\_00343](#page-12-3)

numbers.

nel.c

more low power operation modes, considering the Full Power Mode as always present

The PWM Driver offers power state control APIs and a background elaboration mechanism to handle asynchronous power state change processes (i.e. power state changes which are not immediately complete as the they are requested, but need some longer

It is assumed that all constraints deriving from ECU and SW architecture are already satisfied by the upper layers (Application, Mode Management in the service layer, Io-HwAbstraction components dealing with peripheral control), thus the scope of control

A check on the operation sequence is executed by the PWM Driver in order to avoid requesting a different power state before the previous request is still being processed or activating a power state when no preparation for the same has been requested.

The PWM module shall support power control capabilities as an optional function. This module neither mandates to use only power control enabled MCUs nor to configure the same. Rather it proposes a way to handle power states if this is supported by the

**[SWS\_Pwm\_00154]** dThe PwmDriver shall support power state changes and its APIs when the corresponding configuration parameter [PwmLowPowerStatesSupport](#page-52-0) is

**[SWS\_Pwm\_00155]** dIf the parameter [PwmLowPowerStatesSupport](#page-52-0) is enabled then the APIs [Pwm\\_PreparePowerState](#page-38-1), [Pwm\\_SetPowerState](#page-35-1), [Pwm\\_GetCur](#page-37-2)[rentPowerState](#page-37-2), [Pwm\\_GetTargetPowerState](#page-37-3) shall be generated and shall be

**[SWS\_Pwm\_00156]** dThe APIs [Pwm\\_GetTargetPowerState](#page-37-3) and [Pwm\\_GetCur](#page-37-2)[rentPowerState](#page-37-2) shall be respectively used to gather information on the requested

<span id="page-15-2"></span>**[SWS\_Pwm\_00157]** dThe API [Pwm\\_PreparePowerState](#page-38-1) shall be used to start a

16 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

used to manage and get informations on power state transitions.c

and set per default at startup.

is limited to the PWM HW peripheral.

<span id="page-15-0"></span>**7.3.1 Background**

operations).

suppliers.

set to TRUE.c

<span id="page-15-1"></span>**7.3.2 Requirements**

and the target Pwm power states.c

power state transition.c

**[SWS\_Pwm\_00158]** dAfter preparation for a power state is achieved by ([\[SWS\\_Pwm\\_00157\]](#page-15-2)) then the API [Pwm\\_SetPowerState](#page-35-1) shall be used to achieve

In order to avoid incoherent power state conditions, some APIs ([Pwm\\_SetPower-](#page-35-1)[State](#page-35-1), [Pwm\\_PreparePowerState](#page-38-1)) have to be called in a given sequence, otherwise an error (if DET tracing is enabled) is stored and the action is interrupted. The Pwm

**[SWS\_Pwm\_00159]** dThe Pwm Driver shall keep track of the call order of the APIs [Pwm\\_SetPowerState](#page-35-1) and [Pwm\\_PreparePowerState](#page-38-1). In case the first one is called before the second one is called, a DET entry shall be stored and the action shall not

**[SWS\_Pwm\_00160]** dThe Pwm Module shall keep track of the current and of the target

**[SWS\_Pwm\_00161]** dAfter the Initiliazation the power state of the module shall be

**[SWS\_Pwm\_00162]** dThe Pwm Driver shall support synchronuous and asynchronous power state transitions, depending on the value of the configuration parameter [Pwm-](#page-54-0)

**[SWS\_Pwm\_00163]** dIn case the configuration parameter [PwmPowerStateAsynch-](#page-54-0)[TransitionMode](#page-54-0) is set to FALSE, the preparation process and the setting process

**[SWS\_Pwm\_00164]** dIn case the configuration parameter [PwmPowerStateAsynch-](#page-54-0)[TransitionMode](#page-54-0) is set to TRUE, the preparation process shall continue in background after the relative API returns and its completion shall be notified by means

17 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

powerstate if the parameter [PwmLowPowerStatesSupport](#page-52-0) is set to TRUE.c

always FULL POWER if the [PwmLowPowerStatesSupport](#page-52-0) is set to TRUE.c

shall be considered concluded as soon as the respective APIs return.c

the requested power state of the Pwm module.

Driver keeps track of the call sequence.c

[PowerStateAsynchTransitionMode](#page-54-0).c

<span id="page-16-0"></span>**7.4 Duty Cycle Resolution and scaling**

dThe width of the duty cycle parameter is 16 Bits.c

*Upstream requirements:* [SRS\\_Pwm\\_12383](#page-13-1)

of the configured callback.c

<span id="page-16-1"></span>**[SWS\_Pwm\_00058]**

be executed.c

<span id="page-17-3"></span>**[SWS\_Pwm\_00059]**

c

• 0x0000 means 0%.

<span id="page-17-0"></span>**7.5 Version check**

BSW modules.

<span id="page-17-1"></span>**7.6 Error Classification**

the respective subsections below.

Usage of unauthorized PWM service on PWM

API Pwm\_Init service called while the PWM driver

channel configured a fixed period

has already been initialised

<span id="page-17-2"></span>**7.6.1 Development Errors**

*Upstream requirements:* [SRS\\_Pwm\\_12459](#page-13-2)

duty cycle to be represented with a 16 bit value.

For details refer to the chapter 5.1.8 "Version Check" in [\[2\]](#page-9-4).

As an implementation guide, the following source code example is given:

dThe Pwm module shall comply with the following scaling scheme for the duty cycle:

AbsoluteDutyCycle = ((uint32)AbsolutePeriodTime \* RelativeDutyCycle) >> 15;

Section "Error Handling" of the document [\[2\]](#page-9-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_Pwm\_00201] Definiton of development errors in module Pwm** d

*Type of error Related error code Error value* API Pwm\_Init service called with wrong parameter PWM\_E\_INIT\_FAILED 0x10 API service used without module initialization PWM\_E\_UNINIT 0x11 API service used with an invalid channel Identifier PWM\_E\_PARAM\_CHANNEL 0x12

<span id="page-17-7"></span><span id="page-17-6"></span><span id="page-17-5"></span>5

18 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-17-4"></span>PWM\_E\_PERIOD\_UNCHANGEABLE 0x13

PWM\_E\_ALREADY\_INITIALIZED 0x14

• 0x8000 means 100%. 0x8000 gives the highest resolution while allowing 100%

4 *Type of error Related error code Error value*

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-12-4) [SRS\\_BSW\\_00385,](#page-12-5) [SRS\\_BSW\\_00386](#page-12-6)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-12-4) [SRS\\_BSW\\_00385,](#page-12-5) [SRS\\_BSW\\_00386](#page-12-6)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-12-4) [SRS\\_BSW\\_00385,](#page-12-5) [SRS\\_BSW\\_00386](#page-12-6)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-12-4) [SRS\\_BSW\\_00385,](#page-12-5) [SRS\\_BSW\\_00386](#page-12-6)

or the peripheral does not support low power states at all.c

[NEL](#page-17-5), when API service is used with an invalid channel Identifier.c

dThe PWM Driver module shall report the development error [PWM\\_E\\_UNINIT](#page-17-4), when

dThe PWM Driver module shall report the development error [PWM\\_E\\_PARAM\\_CHAN-](#page-17-5)

dThe PWM Driver module shall report the development error [PWM\\_E\\_PERIOD\\_UN-](#page-17-6)[CHANGEABLE](#page-17-6), on usage of unauthorized PWM service on PWM channel configured a

dThe PWM Driver module shall report the development error [PWM\\_E\\_ALREADY\\_INI-](#page-17-7)[TIALIZED](#page-17-7), when API [Pwm\\_Init](#page-24-2) service is called while the PWM driver has already

**[SWS\_Pwm\_00174]** dThe API shall report the development error [PWM\\_E\\_POWER\\_-](#page-18-5) [STATE\\_NOT\\_SUPPORTED](#page-18-5) in case this API is called with an unsupported power state

**[SWS\_Pwm\_00175]** dThe API shall report the development error [PWM\\_E\\_TRANSI-](#page-18-6)[TION\\_NOT\\_POSSIBLE](#page-18-6) in case the requested power state cannot be directly reached

19 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-18-0"></span>PWM\_E\_PARAM\_POINTER 0x15

<span id="page-18-5"></span>PWM\_E\_POWER\_STATE\_NOT\_SUPPORTED 0x17

<span id="page-18-6"></span>PWM\_E\_TRANSITION\_NOT\_POSSIBLE 0x18

<span id="page-18-7"></span>PWM\_E\_PERIPHERAL\_NOT\_PREPARED 0x19

API Pwm\_GetVersionInfo is called with a NULL

The requested power state is not supported by the

The requested power state is not reachable from

API Pwm\_SetPowerState has been called without having called the API Pwm\_PreparePowerState

API service is used without module initialization.c

parameter.

PWM module.

the current one

<span id="page-18-1"></span>**[SWS\_Pwm\_20002]**

<span id="page-18-2"></span>**[SWS\_Pwm\_30002]**

<span id="page-18-3"></span>**[SWS\_Pwm\_40002]**

<span id="page-18-4"></span>**[SWS\_Pwm\_50002]**

been initialized.c

from the current power state.c

fixed period.c

before.

c

**[SWS\_Pwm\_00176]** dThe API shall report the development error [PWM\\_E\\_PERIPH-](#page-18-7)[ERAL\\_NOT\\_PREPARED](#page-18-7) in case the HW unit has not been previously prepared for the

To get more details concerning error detection, refer to [Section](#page-44-1) [8.8](#page-44-1) ["API parameter](#page-44-1)

*Type of error Related error code Error value*

<span id="page-19-0"></span>**[SWS\_Pwm\_00200]** dThe API shall report the runtime error [PWM\\_E\\_NOT\\_DISEN-](#page-19-5)[GAGED](#page-19-5) in case this API is called when one or more HW channels (where applicable) are in a state different than IDLE (or similar non-operational states) and/or there are

20 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-19-5"></span>PWM\_E\_NOT\_DISENGAGED 0x16

target power state by use of the API [Pwm\\_PreparePowerState](#page-38-1).c

**[SWS\_Pwm\_00202] Definiton of runtime errors in module Pwm** d

still notification registered for the HW module channels.c

[checking"](#page-44-1).

<span id="page-19-1"></span>**7.6.2 Runtime Errors**

<span id="page-19-2"></span>**7.6.3 Production Errors**

<span id="page-19-4"></span>**7.7 Security Events**

There are no production errors.

<span id="page-19-3"></span>**7.6.4 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

module is still in use.

c

API Pwm\_SetPowerState is called while the PWM

not all values may be valid within the type. This type shall be chosen in order to have the most efficient implementation on a specific microcontroller platform.

<span id="page-20-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

**[SWS\_Pwm\_00094] Definition of imported datatypes of module Pwm** d

Std\_Types.h Std\_VersionInfoType

**[SWS\_Pwm\_00106] Definition of datatype Pwm\_ChannelType** d

*Range* 8..32 bit – This is implementation specific but

21 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-20-1"></span>**8.1 Imported types**

<span id="page-20-2"></span>**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 Pwm\_ChannelType**

*Kind* Type *Derived from* uint

*Available via* Pwm.h

<span id="page-20-4"></span>*Name* Pwm\_ChannelType

*Description* Numeric identifier of a PWM channel.

c

c

shall be chosen in order to have the most efficient implementation on a specific microcontroller

platform.

<span id="page-21-0"></span>**8.2.2 Pwm\_PeriodType**

*Kind* Type *Derived from* uint

*Available via* Pwm.h

<span id="page-21-1"></span>**8.2.3 Pwm\_OutputStateType**

*Name* Pwm\_OutputStateType

*Description* Output state of a PWM channel.

<span id="page-21-2"></span>**8.2.4 Pwm\_EdgeNotificationType**

*Name* Pwm\_EdgeNotificationType

*Kind* Enumeration

*Kind* Enumeration

*Available via* Pwm.h

c

c

*Range*

<span id="page-21-3"></span>*Name* Pwm\_PeriodType

*Description* Definition of the period of a PWM channel.

**[SWS\_Pwm\_00107] Definition of datatype Pwm\_PeriodType** d

**[SWS\_Pwm\_00108] Definition of datatype Pwm\_OutputStateType** d

*Range* PWM\_HIGH 0x00 The PWM channel is in high state.

**[SWS\_Pwm\_00109] Definition of datatype Pwm\_EdgeNotificationType** d

<span id="page-21-7"></span>5

22 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-21-6"></span><span id="page-21-5"></span><span id="page-21-4"></span>PWM\_LOW 0x01 The PWM channel is in low state.

PWM\_RISING\_EDGE 0x00 Notification will be called when a rising edge

PWM\_FALLING\_EDGE 0x01 Notification will be called when a falling edge

occurs on the PWM output signal.

occurs on the PWM output signal.

*Range* 8..32 bit – Implementation specific. This type

edge or falling edge occur on the PWM

duty cycle and the period can be changed.

Impossible to change it ( only if supported by

the duty cycle can be changed.

<span id="page-22-3"></span>0x02 The PWM channel has a fixed shifted period.

hardware)

4

*Description* Definition of the type of edge notification of a PWM channel.

**[SWS\_Pwm\_00110] Definition of datatype Pwm\_ChannelClassType** d

*Available via* Pwm.h

<span id="page-22-0"></span>**8.2.5 Pwm\_ChannelClassType**

*Name* Pwm\_ChannelClassType

PWM\_FIXED\_PERIOD\_

**[SWS\_Pwm\_00111] Definition of datatype Pwm\_ConfigType** d

*Description* This is the type of data structure containing the initialization data for the PWM driver.

23 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-22-2"></span>Hardware dependent structure. *Type* –

SHIFTED

*Description* Defines the class of a PWM channel

*Kind* Enumeration

*Available via* Pwm.h

<span id="page-22-1"></span>**8.2.6 Pwm\_ConfigType**

*Kind* Structure

*Available via* Pwm.h

*Elements*

c

*Name* Pwm\_ConfigType

c

*Range*

c

PWM\_BOTH\_EDGES 0x02 Notification will be called when either a rising

PWM\_VARIABLE\_PERIOD 0x00 The PWM channel has a variable period. The

PWM\_FIXED\_PERIOD 0x01 The PWM channel has a fixed period. Only

*Comment* The contents of the initialization data structure are hardware specific.

output signal.

<span id="page-23-0"></span>**8.2.7 Pwm\_PowerStateRequestResultType**

*Name* Pwm\_PowerStateRequestResultType

ERROR

NOT\_SUPP

POSSIBLE

PWM\_SERVICE\_ ACCEPTED

PWM\_SEQUENCE\_

PWM\_POWER\_STATE\_

*Description* Result of the requests related to power state transitions.

*Upstream requirements:* [SRS\\_Pwm\\_12293,](#page-12-7) [SRS\\_Pwm\\_12378](#page-13-3)

*Description* Power state currently active or set as target power state.

<span id="page-23-2"></span>**[SWS\_Pwm\_00197] Definition of datatype Pwm\_PowerStateType**

PWM\_TRANS\_NOT\_

*Kind* Enumeration

*Available via* Pwm.h

<span id="page-23-1"></span>**8.2.8 Pwm\_PowerStateType**

*Name* Pwm\_PowerStateType

*Kind* Enumeration

*Available via* Pwm.h

**Mandatory parameters:**

• Assigned HW channel

• Default value for period

d

c

d

c

*Range*

*Range*

**[SWS\_Pwm\_00165] Definition of datatype Pwm\_PowerStateRequestResultType**

PWM\_NOT\_INIT 0x01 PWM Module not initialized.

<span id="page-23-3"></span>0x00 Power state change executed.

power state.

it to enter the required power state.

the current power state to the requested power state or the HW peripheral is still busy.

0x04 PWM Module does not support the requested

0x05 PWM Module cannot transition directly from

0x02 Wrong API call sequence.

PWM\_HW\_FAILURE 0x03 The HW module has a failure which prevents

<span id="page-23-4"></span>1..255 – power modes with decreasing power

PWM\_FULL\_POWER 0x00 Full Power

24 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

consumptions.

• Default value for duty cycle

• Polarity (high or low)

• Idle state high or low

**–** Fixed period

**–** Variable period

• Channel phase shift

<span id="page-24-0"></span>**8.3 Function definitions**

*Service Name* Pwm\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Pwm.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Pwm\_Init (

<span id="page-24-3"></span>)

*Description* Service for PWM initialization.

<span id="page-24-1"></span>**8.3.1 Pwm\_Init**

**–** Fixed period, shifted (if supported by hardware)

**Optional parameters (if supported by hardware):**

• Microcontroller specific channel properties

**[SWS\_Pwm\_00095] Definition of API function Pwm\_Init** d

*Parameters (in)* ConfigPtr Pointer to configuration set

<span id="page-24-2"></span>[const Pwm\\_ConfigType\\*](#page-22-2) ConfigPtr

25 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

• Reference channel for phase shift

• Channel class:

<span id="page-25-0"></span>**[SWS\_Pwm\_00007]**

<span id="page-25-2"></span>**[SWS\_Pwm\_00062]**

<span id="page-25-3"></span>**[SWS\_Pwm\_10009]**

ues.c

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-13-4)

configured polarity parameterc

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-13-4)

[Init](#page-24-2) during a running operation.c

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-13-4)

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-13-4)

dThe function [Pwm\\_Init](#page-24-2) shall disable all notifications.c

[Pwm\\_EnableNotification](#page-34-2) to start notifications.

parameters period, duty cycle and configured polarity.c

If the duty cycle parameter equals:

<span id="page-25-4"></span>• **[SWS\_Pwm\_20009]**

<span id="page-25-5"></span>• **[SWS\_Pwm\_30009]**

<span id="page-25-1"></span>**[SWS\_Pwm\_00052]**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-12-8) [SRS\\_SPAL\\_12057](#page-13-4)

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-13-4) [SRS\\_SPAL\\_12125](#page-13-5)

touch resources that are not configured in the configuration file.c

dThe function [Pwm\\_Init](#page-24-2) shall initialize all internals variables and the used PWM structure of the microcontroller according to the parameters specified in [ConfigPtr](#page-24-3).c

dThe function [Pwm\\_Init](#page-24-2) shall only initialize the configured resources and shall not

dThe function [Pwm\\_Init](#page-24-2) shall start all PWM channels with the configured default val-

d0% or 100% : Then the PWM output signal shall be in the state according to the

d>0% and <100%: Then the PWM output signal shall be modulated according to

The reason is that the users of these notifications may not be ready. They can call

**[SWS\_Pwm\_00093]** dThe users of the Pwm module shall not call the function [Pwm\\_-](#page-24-2)

26 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**[SWS\_Pwm\_00116]** dThe Pwm module's environment shall not call any function of the

**[SWS\_Pwm\_00118]** dIf development error detection is enabled, calling the routine [Pwm\\_Init](#page-24-2) while the PWM driver and hardware are already initialized will cause a development error [PWM\\_E\\_ALREADY\\_INITIALIZED](#page-17-7). The desired functionality shall

**[SWS\_Pwm\_00121]** dA re-initialization of the Pwm driver by executing the [Pwm\\_Init](#page-24-2)

Regarding error detection, the requirement [\[SWS\\_Pwm\\_10051\]](#page-44-2) and

function requires a de-initialization before by executing a [Pwm\\_DeInit](#page-26-1).c

[\[SWS\\_Pwm\\_20051\]](#page-44-3) are applicable to the function [Pwm\\_Init](#page-24-2).

**[SWS\_Pwm\_00096] Definition of API function Pwm\_DeInit** d

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-12-9) [SRS\\_SPAL\\_12163,](#page-13-6) [SRS\\_Pwm\\_12381](#page-13-7)

dThe function [Pwm\\_DeInit](#page-26-1) shall set the state of the PWM output signals to the idle

27 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

dThe function [Pwm\\_DeInit](#page-26-1) shall de-initialize the PWM module.c

Pwm module before having called [Pwm\\_Init](#page-24-2).c

be left without any action.c

<span id="page-26-0"></span>**8.3.2 Pwm\_DeInit**

*Service Name* Pwm\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Pwm.h

<span id="page-26-2"></span>**[SWS\_Pwm\_00010]**

<span id="page-26-3"></span>**[SWS\_Pwm\_00011]**

c

state.c

*Syntax* void Pwm\_DeInit (

<span id="page-26-1"></span>void )

*Description* Service for PWM De-Initialization.

*Upstream requirements:* [SRS\\_SPAL\\_12163](#page-13-6)

<span id="page-27-3"></span>**[SWS\_Pwm\_00012]**

<span id="page-27-1"></span>**[SWS\_Pwm\_10080]**

<span id="page-27-2"></span>**[SWS\_Pwm\_20080]**

[Pwm\\_DeInit](#page-26-1).c

<span id="page-27-0"></span>**8.3.3 Pwm\_SetDutyCycle**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Pwm.h

c

*Sync/Async* Asynchronous

*Service Name* Pwm\_SetDutyCycle

*Syntax* void Pwm\_SetDutyCycle (

)

*Reentrancy* Reentrant for different channel numbers

*Description* Service sets the duty cycle of the PWM channel.

cations.c

*Upstream requirements:* [SRS\\_SPAL\\_12163](#page-13-6)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

figuration parameter: [PwmDeInitApi](#page-62-0).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

ter [PwmDeInitApi](#page-62-0) {PWM\_DE\_INIT\_API}.

dThe function [Pwm\\_DeInit](#page-26-1) shall disable PWM interrupts and PWM signal edge notifi-

dThe function [Pwm\\_DeInit](#page-26-1) shall be pre compile time configurable On/Off by the con-

dThe function [Pwm\\_DeInit](#page-26-1) shall be configurable On/Off by the configuration parame-

Regarding error detection, the requirements [\[SWS\\_Pwm\\_00117\]](#page-45-2), [\[SWS\\_Pwm\\_10051\]](#page-44-2), and [\[SWS\\_Pwm\\_20051\]](#page-44-3) are applicable to the function

**[SWS\_Pwm\_91000] Definition of API function Pwm\_SetDutyCycle** d

<span id="page-27-4"></span>[Pwm\\_ChannelType](#page-20-4) ChannelNumber,

DutyCycle Min=0x0000 Max=0x8000

28 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

uint16 DutyCycle

*Parameters (in)* ChannelNumber Numeric identifier of the PWM

<span id="page-28-1"></span>**[SWS\_Pwm\_00013]**

polarity parameter.c

<span id="page-28-2"></span>**[SWS\_Pwm\_00017]**

[datedEndperiod](#page-52-1).c

<span id="page-28-0"></span>**[SWS\_Pwm\_10082]**

duty cycle > 0 % and < 100%.c

*Upstream requirements:* [SRS\\_Pwm\\_12382](#page-13-8)

ble to the function [Pwm\\_SetDutyCycle](#page-27-4).

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

the configuration parameter: [PwmSetDutyCycle](#page-63-0).c

tion

*Upstream requirements:* [SRS\\_Pwm\\_12295](#page-12-11)

dThe function [Pwm\\_SetDutyCycle](#page-27-4) shall set the duty cycle of the PWM channel.c

**[SWS\_Pwm\_00014]** dWhen the requested duty cycle is either 0% or 100%, the func-

[Pwm\\_SetDutyCycle](#page-27-4) shall set the PWM output state to either PWM\_HIGH or PWM\_LOW, with regard to both the configured polarity parameter and the requested duty cycle.

Thus for 0% requested Duty Cycle the output will be the inverse of the configured polarity parameter, and for 100% Duty Cycle the output will be equal to the configured

**[SWS\_Pwm\_00016]** dThe function [Pwm\\_SetDutyCycle](#page-27-4) shall modulate the PWM output signal according to parameters period, duty cycle and configured polarity, when the

dThe function [Pwm\\_SetDutyCycle](#page-27-4) shall update the duty cycle always at the end of the period if supported by the implementation and configured with [PwmDutycycleUp-](#page-52-1)

Regarding format definition of duty cycle parameter, the requirement

Regarding scaling definition of duty cycle parameter, the requirement

**[SWS\_Pwm\_00018]** dThe driver shall forbid the spike on the PWM output signal.c

Regarding error detection, the requirements [\[SWS\\_Pwm\\_00117\]](#page-45-2), [\[SWS\\_Pwm\\_00047\]](#page-45-1), [\[SWS\\_Pwm\\_10051\]](#page-44-2) and [\[SWS\\_Pwm\\_20051\]](#page-44-3) are applica-

dThe function [Pwm\\_SetDutyCycle](#page-27-4) shall be pre compile time configurable On/Off by

29 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

[\[SWS\\_Pwm\\_00058\]](#page-16-1) is applicable to the function [Pwm\\_SetDutyCycle](#page-27-4).

[\[SWS\\_Pwm\\_00059\]](#page-17-3) is applicable to the function [Pwm\\_SetDutyCycle](#page-27-4).

<span id="page-29-2"></span>**[SWS\_Pwm\_20082]**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

<span id="page-29-1"></span>**8.3.4 Pwm\_SetPeriodAndDuty**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Pwm.h

*Upstream requirements:* [SRS\\_Pwm\\_12297](#page-12-12)

ured with [PwmPeriodUpdatedEndperiod](#page-53-0).c

press any spikes on the PWM output signal.c

<span id="page-29-3"></span>**[SWS\_Pwm\_00019]**

PWM channel.c

*Parameters (in)*

c

*Sync/Async* Asynchronous

*Service Name* Pwm\_SetPeriodAndDuty

*Syntax* void Pwm\_SetPeriodAndDuty (

*Reentrancy* Reentrant for different channel numbers

)

dThe function [Pwm\\_SetDutyCycle](#page-27-4) shall be configurable On/Off by the configuration

**[SWS\_Pwm\_91001] Definition of API function Pwm\_SetPeriodAndDuty** d

<span id="page-29-4"></span>ChannelNumber Numeric identifier of the PWM Period Period of the PWM signal

dThe function [Pwm\\_SetPeriodAndDuty](#page-29-0) shall set the period and the duty cycle of a

**[SWS\_Pwm\_00076]** dThe function [Pwm\\_SetPeriodAndDuty](#page-29-0) shall update the period always at the end of the current period if supported by the implementation and config-

**[SWS\_Pwm\_00020]** dWhen updating the PWM period and duty, the driver shall re-

30 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

DutyCycle Min=0x0000 Max=0x8000

<span id="page-29-0"></span>[Pwm\\_ChannelType](#page-20-4) ChannelNumber,

[Pwm\\_PeriodType](#page-21-3) Period, uint16 DutyCycle

*Description* Service sets the period and the duty cycle of a PWM channel

parameter: [PwmSetDutyCycle](#page-63-0) {PWM\_SET\_DUTY\_CYCLE\_API}.c

The PWM duty cycle parameter is necessary to maintain the consistency between frequency and duty cycle. Refer to [\[SWS\\_Pwm\\_00058\]](#page-16-1) and [\[SWS\\_Pwm\\_00059\]](#page-17-3) to

Regarding error detection, the requirements [\[SWS\\_Pwm\\_00117\]](#page-45-2), [\[SWS\\_Pwm\\_00045\]](#page-45-0), [\[SWS\\_Pwm\\_00047\]](#page-45-1), [\[SWS\\_Pwm\\_10051\]](#page-44-2) and

dThe function [Pwm\\_SetPeriodAndDuty](#page-29-0) shall allow changing the period only for the

dThe function [Pwm\\_SetPeriodAndDuty](#page-29-0) shall be pre compile time configurable

dThe function [Pwm\\_SetPeriodAndDuty](#page-29-0) shall be configurable On/Off by the configuration parameter: [PwmSetPeriodAndDuty](#page-63-1) {PWM\_SET\_PERIOD\_AND\_DUTY\_API}.c

**[SWS\_Pwm\_00150]** dIf the period is set to zero the setting of the duty-cycle is not

5

31 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

relevant. In this case the output shall be zero (zero percent duty-cycle).c

**[SWS\_Pwm\_91002] Definition of API function Pwm\_SetOutputToIdle** d

<span id="page-30-1"></span>[Pwm\\_ChannelType](#page-20-4) ChannelNumber

On/Off by the configuration parameter: [PwmSetPeriodAndDuty](#page-63-1).c

[\[SWS\\_Pwm\\_20051\]](#page-44-3) are applicable to the function [Pwm\\_SetPeriodAndDuty](#page-29-0).

know the scaling and format definition of duty cycle parameter

<span id="page-30-4"></span>**[SWS\_Pwm\_00041]**

<span id="page-30-2"></span>**[SWS\_Pwm\_10083]**

<span id="page-30-3"></span>**[SWS\_Pwm\_20083]**

*Upstream requirements:* [SRS\\_Pwm\\_12389](#page-13-9)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

<span id="page-30-0"></span>**8.3.5 Pwm\_SetOutputToIdle**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

*Service Name* Pwm\_SetOutputToIdle

*Syntax* void Pwm\_SetOutputToIdle (

*Reentrancy* Reentrant for different channel numbers

*Parameters (in)* ChannelNumber Numeric identifier of the PWM

)

PWM channel declared as variable [Period](#page-29-4) type.c

4

dThe function [Pwm\\_SetOutputToIdle](#page-30-1) shall set immediately the PWM output to the

Regarding error detection, the requirements [\[SWS\\_Pwm\\_00117\]](#page-45-2), [\[SWS\\_Pwm\\_00047\]](#page-45-1), [\[SWS\\_Pwm\\_10051\]](#page-44-2) and [\[SWS\\_Pwm\\_20051\]](#page-44-3) are applica-

dThe function [Pwm\\_SetOutputToIdle](#page-30-1) shall be pre compile time configurable On/Off

dThe function [Pwm\\_SetOutputToIdle](#page-30-1) shall be configurable On/Off by the configura-

**[SWS\_Pwm\_10086]** dAfter the call of the function [Pwm\\_SetOutputToIdle](#page-30-1), variable period type channels shall be reactivated using the Api [Pwm\\_SetPeriodAndDuty](#page-29-0) to

**[SWS\_Pwm\_20086]** dAfter the call of the function [Pwm\\_SetOutputToIdle](#page-30-1), channels shall be reactivated using the Api [Pwm\\_SetDutyCycle](#page-27-4) to activate the PWM channel

**[SWS\_Pwm\_00119]** dAfter the call of the function [Pwm\\_SetOutputToIdle](#page-30-1), fixed period type channels shall be reactivated using only the API [Pwm\\_SetDutyCycle](#page-27-4) to

32 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

tion parameter: [PwmSetOutputToIdle](#page-63-2) {PWM\_SET\_OUTPUT\_TO\_IDLE\_API}.c

*Description* Service sets the PWM output to the configured Idle state.

*Return value* None

*Available via* Pwm.h

*Upstream requirements:* [SRS\\_Pwm\\_12358](#page-12-13)

ble to the function [Pwm\\_SetOutputToIdle](#page-30-1).

by the configuration parameter: [PwmSetOutputToIdle](#page-63-2).c

activate the PWM channel with the new passed period.c

activate the PWM channel with the old period.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

<span id="page-31-2"></span>**[SWS\_Pwm\_00021]**

configured Idle state.c

<span id="page-31-0"></span>**[SWS\_Pwm\_10084]**

<span id="page-31-1"></span>**[SWS\_Pwm\_20084]**

with the old period.c

c

<span id="page-32-1"></span>**8.3.6 Pwm\_GetOutputState**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Pwm.h

<span id="page-32-3"></span>**[SWS\_Pwm\_00022]**

<span id="page-32-2"></span>**[SWS\_Pwm\_10085]**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

using the configuration parameter: [PwmGetOutputState](#page-62-1).c

c

*Sync/Async* Synchronous

*Service Name* Pwm\_GetOutputState

)

*Upstream requirements:* [SRS\\_Pwm\\_12385](#page-13-10)

ble to the function [Pwm\\_GetOutputState](#page-32-0).c

signal and return it as defined in the diagram below.

*Reentrancy* Reentrant for different channel numbers

**[SWS\_Pwm\_00100] Definition of API function Pwm\_GetOutputState** d

<span id="page-32-0"></span>[Pwm\\_ChannelType](#page-20-4) ChannelNumber

*Return value* [Pwm\\_OutputStateType](#page-21-4) [PWM\\_HIGH](#page-21-5) The PWM output state is high

dThe function [Pwm\\_GetOutputState](#page-32-0) shall read the internal state of the PWM output

Regarding error detection, the requirements [\[SWS\\_Pwm\\_00117\]](#page-45-2), [\[SWS\\_Pwm\\_00047\]](#page-45-1), [\[SWS\\_Pwm\\_10051\]](#page-44-2) and [\[SWS\\_Pwm\\_20051\]](#page-44-3) are applica-

dThe function [Pwm\\_GetOutputState](#page-32-0) shall be pre compile time configurable On/Off

33 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

[PWM\\_LOW](#page-21-6) The PWM output state is low

*Syntax* [Pwm\\_OutputStateType](#page-21-4) Pwm\_GetOutputState (

*Parameters (in)* ChannelNumber Numeric identifier of the PWM

*Description* Service to read the internal state of the PWM output signal.

<span id="page-33-2"></span>**[SWS\_Pwm\_20085]**

<span id="page-33-0"></span>**[SWS\_Pwm\_30051]**

channel, it shall return [PWM\\_LOW](#page-21-6).c

<span id="page-33-1"></span>**8.3.7 Pwm\_DisableNotification**

*Service Name* Pwm\_DisableNotification

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Pwm.h

<span id="page-33-3"></span>**[SWS\_Pwm\_00023]**

c

fication.c

[Supported](#page-53-1).c

*Sync/Async* Asynchronous

)

*Syntax* void Pwm\_DisableNotification (

*Reentrancy* Reentrant for different channel numbers

*Parameters (in)* ChannelNumber Numeric identifier of the PWM

*Description* Service to disable the PWM signal edge notification.

*Upstream requirements:* [SRS\\_Pwm\\_12378,](#page-13-3) [SRS\\_Pwm\\_12299](#page-12-15)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

dThe function [Pwm\\_GetOutputState](#page-32-0) shall be configurable On/Off by the configura-

Due to real time constraint and setting of the PWM channel (project dependant), the output state can be modified just after the call of the service [Pwm\\_GetOutputState](#page-32-0).c

dIf [Pwm\\_GetOutputState](#page-32-0) is called before module initialization, or with an invalid

**[SWS\_Pwm\_91003] Definition of API function Pwm\_DisableNotification** d

dThe function [Pwm\\_DisableNotification](#page-33-4) shall disable the PWM signal edge noti-

**[SWS\_Pwm\_10112]** dThe function [Pwm\\_DisableNotification](#page-33-4) shall be pre compile time configurable On/Off using the configuration parameter: [PwmNotification-](#page-53-1)

34 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-33-4"></span>[Pwm\\_ChannelType](#page-20-4) ChannelNumber

tion parameter: [PwmGetOutputState](#page-62-1) {PWM\_GET\_OUTPUT\_STATE\_API}.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-14) [SRS\\_BSW\\_00386](#page-12-6)

**[SWS\_Pwm\_20112]** dThe function [Pwm\\_DisableNotification](#page-33-4) shall be configurable On/Off by the configuration parameter: [PwmNotificationSupported](#page-53-1)

Regarding error detection, the requirements [\[SWS\\_Pwm\\_00117\]](#page-45-2), [\[SWS\\_Pwm\\_00047\]](#page-45-1), [\[SWS\\_Pwm\\_10051\]](#page-44-2) and [\[SWS\\_Pwm\\_20051\]](#page-44-3) are applica-

**[SWS\_Pwm\_91004] Definition of API function Pwm\_EnableNotification** d

*Description* Service to enable the PWM signal edge notification according to notification parameter.

dThe function [Pwm\\_EnableNotification](#page-34-2) shall enable the PWM signal edge notifi-

**[SWS\_Pwm\_00081]** dThe function [Pwm\\_EnableNotification](#page-34-2) shall cancel pending

**[SWS\_Pwm\_10113]** dThe function [Pwm\\_EnableNotification](#page-34-2) shall be pre compile time configurable On/Off using the configuration parameter: [PwmNotificationSup-](#page-53-1)

35 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

Notification Type of notification PWM\_RISING\_EDGE or PWM\_FALLING\_ EDGE or PWM\_BOTH\_EDGES

<span id="page-34-2"></span>[Pwm\\_ChannelType](#page-20-4) ChannelNumber, [Pwm\\_EdgeNotificationType](#page-21-7) Notification

{PWM\_NOTIFICATION\_SUPPORTED}.

<span id="page-34-0"></span>**8.3.8 Pwm\_EnableNotification**

*Service Name* Pwm\_EnableNotification

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Pwm.h

<span id="page-34-1"></span>**[SWS\_Pwm\_00024]**

interrupts.c

[ported](#page-53-1).c

c

*Sync/Async* Asynchronous

)

*Syntax* void Pwm\_EnableNotification (

*Reentrancy* Reentrant for different channel numbers

*Parameters (in)* ChannelNumber Numeric identifier of the PWM

*Upstream requirements:* [SRS\\_Pwm\\_12378,](#page-13-3) [SRS\\_Pwm\\_12299](#page-12-15)

cation according to notification parameter.c

ble to the function [Pwm\\_DisableNotification](#page-33-4).c

**[SWS\_Pwm\_20113]** dThe function [Pwm\\_EnableNotification](#page-34-2) shall be configurable On/Off by the configuration parameter: [PwmNotificationSupported](#page-53-1)

Regarding error detection, the requirements [\[SWS\\_Pwm\\_00117\]](#page-45-2), [\[SWS\\_Pwm\\_00047\]](#page-45-1), [\[SWS\\_Pwm\\_10051\]](#page-44-2) and [\[SWS\\_Pwm\\_20051\]](#page-44-3) are applica-

**[SWS\_Pwm\_00166] Definition of API function Pwm\_SetPowerState** d

<span id="page-35-1"></span>[Pwm\\_PowerStateRequestResultType\\*](#page-23-3) Result

*Parameters (out)* Result If the API returns E\_OK: PWM\_SERVICE\_ACCEPTED:Power

*Description* This API configures the Pwm module so that it enters the already prepared power state, chosen

**[SWS\_Pwm\_00167]** dThe API configures the HW in order to enter the given Power State. All preliminary actions to enable this transition (e.g. setting all channels in IDLE status, de-registering of all notifications and so on) must already have been taken by

The API shall not execute preliminary, implicit power state changes (i.e. if a requested power state is not reachable starting from the current one, no intermediate power state

**[SWS\_Pwm\_00168]** dIn case the target power state is the same as the current one,

36 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

no action is executed and the API returns immediately with an E\_OK result.c

state change executed.

E\_NOT\_OK: request rejected

If the API returns E\_NOT\_OK: PWM\_NOT\_INIT: PWM Module not initialized. PWM\_SEQUENCE\_ERROR: wrong API call sequence. PWM\_HW\_FAILURE: the HW module has a failure

which prevents it to enter the required power state.

{PWM\_NOTIFICATION\_SUPPORTED}.

<span id="page-35-0"></span>**8.3.9 Pwm\_SetPowerState**

*Service ID [hex]* 0x09

*Parameters (in)* None *Parameters (inout)* None

*Available via* Pwm.h

the responsible SWCs (e.g. IoHwAbs).

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Pwm\_SetPowerState

)

ble to the function [Pwm\\_EnableNotification](#page-34-2).c

*Syntax* Std\_ReturnType Pwm\_SetPowerState (

*Return value* Std\_ReturnType E\_OK: Power Mode changed

change shall be executed and the request shall be rejected).c

between a predefined set of configured ones.

**[SWS\_Pwm\_00169]** dIn case the normal Power State is requested, the API shall refer to the necessary parameters contained in the same containers used by [Pwm\\_Init](#page-24-2).

No separate container or hard coded data shall be used for the normal (i.e. full) power mode, in order to avoid misalignments between initialization parameters used during

**[SWS\_Pwm\_00170]** dFor the other power states, only power state transition specific reconfigurations shall be executed in the context of this API (i.e. the API cannot be used to apply a completely new configuration to the Pwm module). Any other reconfiguration not strictly related to the power state transition shall not take place.c

**[SWS\_Pwm\_00171]** dThe API shall refer to the configuration container related to the required Power State in order to derive some specific features of the state (e.g support

**[SWS\_Pwm\_00172]** dThe API shall report the development error [PWM\\_E\\_UNINIT](#page-17-4) in

**[SWS\_Pwm\_00173]** dThe API shall report the runtime error [PWM\\_E\\_NOT\\_DISEN-](#page-19-5)[GAGED](#page-19-5) in case this API is called when one or more HW channels (where applicable) are in a state different than IDLE (or similar non-operational states) and/or there are

**[SWS\_Pwm\_00194]** dThe API shall report the development error [PWM\\_E\\_POWER\\_-](#page-18-5) [STATE\\_NOT\\_SUPPORTED](#page-18-5) in case this API is called with an unsupported power state

**[SWS\_Pwm\_00195]** dThe API shall report the development error [PWM\\_E\\_TRANSI-](#page-18-6)[TION\\_NOT\\_POSSIBLE](#page-18-6) in case the requested power state cannot be directly reached

**[SWS\_Pwm\_00196]** dThe API shall report the development error [PWM\\_E\\_PERIPH-](#page-18-7)[ERAL\\_NOT\\_PREPARED](#page-18-7) in case the HW unit has not been previously prepared for the

37 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

the init phase and during a power state change.c

In case development error reporting is activated:

case this API is called before having initialized the HW unit.c

still notification registered for the HW module channels.c

or the peripheral does not support low power states at all.c

target power state by use of the API [Pwm\\_PreparePowerState](#page-38-1).c

of Power States).c

from the current power state.c

<span id="page-37-0"></span>**8.3.10 Pwm\_GetCurrentPowerState**

*Service Name* Pwm\_GetCurrentPowerState

)

*Service ID [hex]* 0x0a

*Parameters (in)* None *Parameters (inout)* None

*Available via* Pwm.h

*Parameters (out)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Pwm\_GetCurrentPowerState (

*Return value* Std\_ReturnType E\_OK: Mode could be read

case this API is called before having initialized the HW unit.c

*Syntax* Std\_ReturnType Pwm\_GetTargetPowerState (

In case development error reporting is activated:

<span id="page-37-1"></span>**8.3.11 Pwm\_GetTargetPowerState**

*Service Name* Pwm\_GetTargetPowerState

)

*Service ID [hex]* 0x0b

*Description* This API returns the current power state of the PWM HW unit.

**[SWS\_Pwm\_00178]** dThe API returns the power state of the HW unit.c

**[SWS\_Pwm\_00177] Definition of API function Pwm\_GetCurrentPowerState** d

<span id="page-37-2"></span>[Pwm\\_PowerStateType\\*](#page-23-4) CurrentPowerState, [Pwm\\_PowerStateRequestResultType\\*](#page-23-3) Result

CurrentPowerState The current power mode of the PWM HW Unit is returned in this

Result If the API returns E\_OK: PWM\_SERVICE\_ACCEPTED: Current power mode was returned.

E\_NOT\_OK: Service is rejected

If the API returns E\_NOT\_OK: PWM\_NOT\_INIT: PWM Module

parameter

not initialized.

**[SWS\_Pwm\_00179]** dThe API shall report the development error [PWM\\_E\\_UNINIT](#page-17-4) in

**[SWS\_Pwm\_00180] Definition of API function Pwm\_GetTargetPowerState** d

[Pwm\\_PowerStateType\\*](#page-23-4) TargetPowerState, [Pwm\\_PowerStateRequestResultType\\*](#page-23-3) Result

<span id="page-37-3"></span>5

38 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

4

parameter

not initialized.

**[SWS\_Pwm\_00181]** dThe API returns the requested power state of the HW unit. This

**[SWS\_Pwm\_00182]** dThe API shall report the development error [PWM\\_E\\_UNINIT](#page-17-4) in

**[SWS\_Pwm\_00183] Definition of API function Pwm\_PreparePowerState** d

[Pwm\\_PowerStateRequestResultType\\*](#page-23-3) Result

5

39 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-38-1"></span>[Pwm\\_PowerStateType](#page-23-4) PowerState,

*Parameters (in)* PowerState The target power state intended to be attained

*Return value* Std\_ReturnType E\_OK: Mode could be read

*Description* This API returns the Target power state of the PWM HW unit.

shall coincide with the current power state if no transition is ongoing.

case this API is called before having initialized the HW unit.c

*Syntax* Std\_ReturnType Pwm\_PreparePowerState (

In case development error reporting is activated:

<span id="page-38-0"></span>**8.3.12 Pwm\_PreparePowerState**

*Service Name* Pwm\_PreparePowerState

*Service ID [hex]* 0x0c

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

The API is considered to always succeed except in case of HW failures.c

TargetPowerState The Target power mode of the PWM HW Unit is returned in this

Result If the API returns E\_OK: PWM\_SERVICE\_ACCEPTED:Target power mode was returned.

E\_NOT\_OK: Service is rejected

If the API returns E\_NOT\_OK: PWM\_NOT\_INIT: PWM Module

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None

*Available via* Pwm.h

*Parameters (out)*

c

4 *Parameters (out)* Result If the API returns E\_OK: PWM\_SERVICE\_ACCEPTED: PWM

busy.

*Description* This API starts the needed process to allow the PWM HW module to enter the requested power

**[SWS\_Pwm\_00184]** dThis API initiates all actions needed to enable a HW module to

The possibility to operate the periphery depends on the power state and the HW features. These properties should be known to the integrator and the decision whether to

**[SWS\_Pwm\_00185]** dIn case the target power state is the same as the current one,

**[SWS\_Pwm\_00186]** dThe API shall report the development error [PWM\\_E\\_UNINIT](#page-17-4) in

**[SWS\_Pwm\_00187]** dThe API shall report the development error [PWM\\_E\\_POWER\\_-](#page-18-5) [STATE\\_NOT\\_SUPPORTED](#page-18-5) in case this API is called with an unsupported power state is

**[SWS\_Pwm\_00188]** dThe API shall report the development error [PWM\\_E\\_TRANSI-](#page-18-6)[TION\\_NOT\\_POSSIBLE](#page-18-6) in case the requested power state cannot be directly reached

All asynchronous operation needed to reach the target power state can be executed in

40 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

no action is executed and the API returns immediately with an E\_OK result.

The responsibility of the preconditions is left to the environment.c

case this API is called before having initialized the HW unit.c

requested or the peripheral does not support low power states at all.c

background in the context of [Pwm\\_Main\\_PowerTransitionManager](#page-41-2).c

*Return value* Std\_ReturnType E\_OK: Preparation process started

state.

use the periphery or not is in his responsibility.c

In case development error reporting is activated:

*Available via* Pwm.h

enter the target power state.

from the current power state.

c

Module power state preparation was started.

E\_NOT\_OK: Service is rejected

If the API returns E\_NOT\_OK: PWM\_NOT\_INIT: PWM Module not initialized. PWM\_SEQUENCE\_ERROR: wrong API call sequence (Current Power State = Target Power State). PWM\_ POWER\_STATE\_NOT\_SUPP: PWM Module does not support the requested power state. PWM\_TRANS\_NOT\_POSSIBLE: PWM Module cannot transition directly from the current power state to the requested power state or the HW peripheral is still

<span id="page-40-1"></span>**8.3.13 Pwm\_GetVersionInfo**

*Service ID [hex]* 0x08

*Return value* None

*Available via* Pwm.h

<span id="page-40-2"></span>**8.4 Callback notifications**

<span id="page-40-3"></span>**8.5 Scheduled functions**

API is generated.

any call-back functions for lower layer modules.

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Pwm\_GetVersionInfo

*Syntax* void Pwm\_GetVersionInfo (

*Description* Service returns the version information of this module.

)

**[SWS\_Pwm\_00103] Definition of API function Pwm\_GetVersionInfo** d

<span id="page-40-0"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

Since the PWM Driver is a module on the lowest architectural layer it doesn't provide

All services offered by the PWM Driver are of synchronous nature, with the exception

In case the synchronous power transition management is configured, no scheduled

41 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

of the asynchronous power transition management, if so configured.

<span id="page-41-0"></span>**8.5.1 Pwm\_Main\_PowerTransitionManager**

*Service Name* Pwm\_Main\_PowerTransitionManager

<span id="page-41-2"></span>void )

*Syntax* void Pwm\_Main\_PowerTransitionManager (

**tionManager** d

c

*Service ID [hex]* 0x0d

has been requested.c

<span id="page-41-1"></span>**8.6 Expected interfaces**

complete).

*Available via* SchM\_Pwm.h

**[SWS\_Pwm\_00189] Definition of scheduled function Pwm\_Main\_PowerTransi-**

*Description* This API is cyclically called and supervises the power state transitions, checking for the

readiness of the module and issuing the callbacks IoHwAb\_Pwm\_NotifyReadyForPower

State<Mode> (see PwmPowerStateReadyCbkRef configuration parameter).

**[SWS\_Pwm\_00190]** dThis API executes any non-immediate action needed to finalize

**[SWS\_Pwm\_00191]** dThe rate of scheduling shall be defined by Pwm MainSchedulePeriod and shall be variable, as the function only needs to be called if a transition

**[SWS\_Pwm\_00192]** dThis API shall also issue callback notifications to the eventually registered users (IoHwAbs) as configured, only in case the asynch mode is chosen.c

**[SWS\_Pwm\_00193]** dIn case the PWM module is not initialized, this function shall simply return without any further elaboration. This is needed to avoid to elaborate uninitialized variables. No development error shall be entered, because this condition can easily be verified during the startup phase (tasks started before the initialization is

Rationale: during the startup phase it can happen that the OS already schedules tasks, which call main functions, while some modules are not initialised yet. This is no real

Although the transition state monitoring functionality is mandatory, the implementation of this API is optional, meaning that if the HW allows for other ways to deliver notification and watch the transition state the implementation of this function can be skipped.c

42 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

error condition, although need handling, i.e. returning without execution.

In this chapter all interfaces required from other modules are listed.

a power state transition requested by [Pwm\\_PreparePowerState](#page-38-1).c

been configured then this callout shall be called.

<span id="page-42-0"></span>**8.6.1 Mandatory interfaces**

<span id="page-42-1"></span>**8.6.2 Optional interfaces**

<span id="page-42-2"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

of the module.

ters and therefore doesn't need any lower interfaces.

*API Function Header File Description*

*API Function Header File Description*

ality of the module.

d

c

c

**Note:** This section defines all interfaces, which are required to fulfill the core function-

As this module is part of the MCAL layer, it access directly to the microcontroller regis-

**[SWS\_Pwm\_91006] Definition of mandatory interfaces required by module Pwm**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_Pwm\_00104] Definition of optional interfaces requested by module Pwm** d

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

43 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

Det\_ReportError Det.h Service to report development errors.

**[SWS\_Pwm\_00105] Definition of configurable interface Pwm\_Notifica-**

*Description* The Pwm module shall call the function Pwm\_Notification\_<#Channel> accordingly to the last call of Pwm\_EnableNotification for channel <#Channel>.

dThe Pwm module shall call the function [Pwm\\_Notification\\_<#Channel>](#page-43-2) accordingly to the last call of [Pwm\\_EnableNotification](#page-34-2) and [Pwm\\_DisableNotifica-](#page-33-4)

dThe Pwm module shall reset the interrupt flag associated to the notification [Pwm\\_-](#page-43-2)

**[SWS\_Pwm\_10115]** dThe Pwm module shall provide the functionality of [Pwm\\_En](#page-34-2)[ableNotification](#page-34-2) only when the configuration parameter [PwmNotification-](#page-53-1)

**[SWS\_Pwm\_20115]** dThe Pwm module shall provide the functionality of [Pwm\\_Dis](#page-33-4)[ableNotification](#page-33-4) only when the configuration parameter [PwmNotification-](#page-53-1)

**[SWS\_Pwm\_30115]** dThe Pwm module shall reset the interrupt flag associated to the notification only when the configuration parameter [PwmNotificationSupported](#page-53-1) is

44 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**tion\_<#Channel>** d

<span id="page-43-2"></span>*Service Name* Pwm\_Notification\_<#Channel>

*Reentrancy* PWM user implementation dependant

*Sync/Async* Synchronous

*Available via* Pwm\_Externals.h

[tion](#page-33-4) for channel <#Channel>.c

[Notification\\_<#Channel>](#page-43-2)c

*Upstream requirements:* [SRS\\_SPAL\\_00157](#page-13-11)

*Upstream requirements:* [SRS\\_SPAL\\_12129](#page-13-12)

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-43-0"></span>**[SWS\_Pwm\_00025]**

<span id="page-43-1"></span>**[SWS\_Pwm\_00026]**

[Supported](#page-53-1) is ON.c

[Supported](#page-53-1) is ON.c

ON.c

c

*Syntax* void Pwm\_Notification\_<#Channel> ( void )

**[SWS\_Pwm\_91005] Definition of configurable interface IoHwAb\_Pwm\_Notify**

*Description* The API shall be invoked by the PWM Driver when the requested power state preparation for

**[SWS\_Pwm\_00199]** dIn case the PWM Driver is configured to support power state management with asynchronous transitions, this API shall be called to signal comple-

dIf development error detection for the Pwm module is enabled, and a development error occurs, then the corresponding PWM function shall report the error to the Default

dIf development error detection for the Pwm module is enabled, and a development error occurs, then the corresponding PWM function shall skip the desired functionality in order to avoid any corruptions of data or hardware registers leaving the function

45 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**ReadyForPowerState<#Mode>** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Pwm.h

<span id="page-44-0"></span>**8.7 Service Interfaces**

<span id="page-44-2"></span>**[SWS\_Pwm\_10051]**

<span id="page-44-3"></span>**[SWS\_Pwm\_20051]**

without any actions.c

Error Tracer.c

<span id="page-44-1"></span>**8.8 API parameter checking**

This module does not provide any service interfaces.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-14) [SRS\\_BSW\\_00386](#page-12-6)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-14) [SRS\\_BSW\\_00386](#page-12-6)

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c

*Service Name* IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode>

void )

*Syntax* void IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode> (

mode <#Mode> is completed.

tion of the power transition preparation phase to the IoHwAbs module.

This is a callback, this API is to be implemented in the IoHwAbs component.c

<span id="page-45-2"></span>**[SWS\_Pwm\_00117]**

<span id="page-45-0"></span>**[SWS\_Pwm\_00045]**

<span id="page-45-1"></span>**[SWS\_Pwm\_00047]**

development error [PWM\\_E\\_UNINIT](#page-17-4).c

[RIOD\\_UNCHANGEABLE](#page-17-6) shall be called.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-14) [SRS\\_BSW\\_00386](#page-12-6)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-14) [SRS\\_BSW\\_00386](#page-12-6)

[PARAM\\_CHANNEL](#page-17-5) if the parameter ChannelNumber is invalid.c

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-12-16) [SRS\\_BSW\\_00323,](#page-12-14) [SRS\\_BSW\\_00386](#page-12-6)

dIf development error detection for the Pwm module is enabled: if any function (except [Pwm\\_Init](#page-24-2)) is called before [Pwm\\_Init](#page-24-2) has been called, the called function shall raise

dIf development error detection for the Pwm module is enabled: The API [Pwm\\_Set-](#page-29-0)[PeriodAndDuty](#page-29-0) shall check if the given PWM channel is of the channel class type [PWM\\_VARIABLE\\_PERIOD](#page-22-3). If this is not the case the development error [PWM\\_E\\_PE-](#page-17-6)

dIf development error detection for the Pwm module is enabled: the PWM functions shall check the parameter ChannelNumber and raise development error [PWM\\_E\\_-](#page-17-5)

46 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-46-0"></span>**9 Sequence diagrams**

<span id="page-46-1"></span>**9.1 Initialization**

-- 

 %# -

) -

<span id="page-46-2"></span>**9.2 De-initialization**

 - - -

%

!" --

%# \$

 -

-- 

& -

 - -

 

Pwm\_Init(const Pwm\_ConfigType\*)

" 

 --

Pwm\_Init()

\$ "#" -- -

**Figure 9.1: PWM initialization**

 

Pwm\_DeInit()

Pwm\_DeInit()

# --

\$

\$% - 

**Figure 9.2: PWM de-initialization**

47 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

# -

 !-

"# --

% &'
(

-%-

 --

«module» Pwm

«module» Pwm

#

 -"

 - -" % -

# -

 

Pwm User

 -%-

Pwm User

 # -

«module» Pwm

 

«module» Pwm

<span id="page-47-0"></span>**9.3 Setting the duty cycle**

Pwm User

-- 

-

  -

 -

<span id="page-47-1"></span>**9.4 Setting the period and the duty**

Pwm User

-- 

-

# -

 - 

 

! 

 - 

> --

!  -

 # - -

 

! - -!  # -! - 

> -

**Figure 9.3: Setting the duty cycle**

 

!  " -! - 

**Figure 9.4: Setting the period and duty cycle**

48 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

Pwm\_SetPeriodAndDuty(Pwm\_ChannelType, Pwm\_PeriodType, uint16)

Pwm\_SetPeriodAndDuty()

 " " 

 

 ! --

Pwm\_SetDutyCycle()

Pwm\_SetDutyCycle(Pwm\_ChannelType, uint16)

!" -

 -! -

 - !" --

 --

 - 

#\$ -

&- '-

--

«module» Pwm

 -

 

«module» Pwm

<span id="page-48-0"></span>**9.5 Setting the PWM output to idle**

 

**Figure 9.5: Setting Pwm output to idle**

 

**Figure 9.6: Getting Pwm output state**

49 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

Pwm\_GetOutputState=PWM\_HIGH or PWM\_LOW()

Pwm\_GetOutputState(Pwm\_OutputStateType,

Pwm\_SetPeriodAndDuty()

Pwm\_SetPeriodAndDuty(Pwm\_ChannelType, Pwm\_PeriodType, uint16)

Pwm\_SetOutputToIdle()

Pwm\_SetOutputToIdle(Pwm\_ChannelType)

-- 

Pwm User

-

 -

 - 

<span id="page-48-1"></span>**9.6 Getting the PWM Output state**

Pwm User

-- 

--

\$ -

 - 

> -! -

" # -

- --

 

Pwm\_ChannelType)

-

AUTOSAR CP R24-11

 --

  - -"

 

"  -

 % -

 

" \$ 

 

" -" \$ -"

 \$ -

<span id="page-49-0"></span>**9.7 Using the PWM notifications**

Pwm User

-- 

Falling Edge notification

Rising Edge notification

No notifications will occur

--

 - 
!"
!

\$% %! -

#  !!
/ # -

 -#- -! -% # -!!

 

 & !-

**Figure 9.7: Using Pwm notifications**

50 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

&) )\*

 - -

# ' 
!\*

  -% !! # '(-

Pwm\_DisableNotification()

Pwm\_DisableNotification(Pwm\_ChannelType)

Pwm\_Notification\_<#Channel>()

Pwm\_Notification\_<#Channel>()

Pwm\_EnableNotification()

Pwm\_EnableNotification(Pwm\_ChannelType, Pwm\_EdgeNotificationType)

Pwm\_Init()

Pwm\_Init(const Pwm\_ConfigType\*)

&) '\*

-#-

+,-%!. -

 -%

-#-

-#-

 - -

> # %!

AUTOSAR CP R24-11

«module» Pwm

<span id="page-50-0"></span>**10 Configuration specification**

<span id="page-50-1"></span>**10.1 How to read this chapter**

PWM Driver.

<span id="page-50-3"></span>**10.2.1 Pwm**

**Included Containers**

[Services](#page-62-2)

c

[PwmConfigurationOfOptApi](#page-62-2)

**Module Name** Pwm

**Post-Build Variant Support** true

[PwmGeneral](#page-51-1) 1 –

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-50-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-50-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2\]](#page-9-4).

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Pwm\_00203]** dThe PWM module shall reject configurations with partition map-

[PwmChannelConfigSet](#page-61-2) 1 This container contains the configuration parameters and sub

51 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-50-4"></span>containers of the AUTOSAR Pwm module.

intend to leave Chapter [10.1](#page-50-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-64-0) specifies published information of the module PWM Driver.

<span id="page-50-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-14-0) and Chapter [8.](#page-20-0)

pings which are not supported by the implementation.c

**[ECUC\_Pwm\_00148] Definition of EcucModuleDef Pwm** d

**Description** Configuration of Pwm (Pulse Width Modulation) module.

1 –

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

<span id="page-51-0"></span>**10.2.2 PwmGeneral**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

<span id="page-51-1"></span>**Container Name** PwmGeneral **Parent Container** [Pwm](#page-50-4) **Description** –

**[ECUC\_Pwm\_00004] Definition of EcucParamConfContainerDef PwmGeneral** d

[PwmPowerStateConfig](#page-55-3) 0..\* Each instance of this parameter defines a power state and the

<span id="page-51-3"></span>**[ECUC\_Pwm\_00131] Definition of EcucBooleanParamDef PwmDevErrorDetect** d

<span id="page-51-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

52 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

callback to be called when this power state is reached.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** PwmDevErrorDetect **Parent Container** [PwmGeneral](#page-51-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[PwmDevErrorDetect](#page-51-2) 1 [\[ECUC\\_Pwm\\_00131\]](#page-51-3) [PwmDutycycleUpdatedEndperiod](#page-52-1) 1 [\[ECUC\\_Pwm\\_00132\]](#page-52-2) [PwmIndex](#page-52-3) 1 [\[ECUC\\_Pwm\\_00139\]](#page-52-4) [PwmLowPowerStatesSupport](#page-52-0) 0..1 [\[ECUC\\_Pwm\\_00142\]](#page-52-5) [PwmNotificationSupported](#page-53-1) 1 [\[ECUC\\_Pwm\\_00133\]](#page-53-2) [PwmPeriodUpdatedEndperiod](#page-53-0) 1 [\[ECUC\\_Pwm\\_00134\]](#page-53-3) [PwmPowerStateAsynchTransitionMode](#page-54-0) 0..1 [\[ECUC\\_Pwm\\_00143\]](#page-54-1) [PwmEcucPartitionRef](#page-54-2) 0..\* [\[ECUC\\_Pwm\\_00149\]](#page-54-3) [PwmKernelEcucPartitionRef](#page-55-1) 0..1 [\[ECUC\\_Pwm\\_00150\]](#page-55-2)

<span id="page-52-2"></span>**[ECUC\_Pwm\_00132] Definition of EcucBooleanParamDef PwmDutycycleUp-**

**Description** Switch for enabling the update of the duty cycle parameter at the end of the current

**Link time** –

**Post-build time** –

<span id="page-52-4"></span>**[ECUC\_Pwm\_00139] Definition of EcucIntegerParamDef PwmIndex** d

<span id="page-52-3"></span>have the Id 0.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Link time** –

**Post-build time** –

<span id="page-52-5"></span>**[ECUC\_Pwm\_00142] Definition of EcucBooleanParamDef PwmLowPowerStates**

**Description** Adds / removes all power state management related APIs (PWM\_SetPowerState,

<span id="page-52-0"></span>5

53 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

PWM\_GetCurrentPowerState, PWM\_GetTargetPowerState, PWM\_PreparePowerState, PWM\_Main\_PowerTransitionManager), indicating if the HW offers low power state

**Pre-compile time** X All Variants

immediately (just after service call, current waveform is cut).

**Pre-compile time** X All Variants

<span id="page-52-1"></span>period. TRUE: update of duty cycle is done at the end of period of currently generated waveform (current waveform is finished). FALSE: update of duty cycle is done

**datedEndperiod** d

**Parameter Name** PwmDutycycleUpdatedEndperiod

**Parent Container** [PwmGeneral](#page-51-1)

**Scope / Dependency** scope: local

**Parameter Name** PwmIndex **Parent Container** [PwmGeneral](#page-51-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [PwmGeneral](#page-51-1)

**Multiplicity** 0..1

**Parameter Name** PwmLowPowerStatesSupport

**Type** EcucBooleanParamDef

management.

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Support** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-53-2"></span>**[ECUC\_Pwm\_00133] Definition of EcucBooleanParamDef PwmNotificationSup-**

<span id="page-53-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-53-3"></span>**[ECUC\_Pwm\_00134] Definition of EcucBooleanParamDef PwmPeriodUpdated**

**Description** Switch for enabling the update of the period parameter at the end of the current period.

immediately (just after service call, current waveform is cut).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

54 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-53-0"></span>TRUE: update of period/duty cycle is done at the end of period of currently generated waveform (current waveform is finished). FALSE: update of period/duty cycle is done

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [PwmGeneral](#page-51-1)

**Scope / Dependency** scope: local

**Parent Container** [PwmGeneral](#page-51-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** PwmNotificationSupported

**Type** EcucBooleanParamDef

**Parameter Name** PwmPeriodUpdatedEndperiod

**Type** EcucBooleanParamDef

**Description** Switch to indicate that the notifications are supported

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Endperiod** d

**ported** d

<span id="page-54-0"></span>4

<span id="page-54-1"></span>**[ECUC\_Pwm\_00143] Definition of EcucBooleanParamDef PwmPowerState**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be configured if the parameter PwmLowPower

**Description** Enables / disables support of the PWM Driver to the asynchronous power state

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-54-3"></span>**[ECUC\_Pwm\_00149] Definition of EcucReferenceDef PwmEcucPartitionRef** d

**Description** Maps the PWM driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

55 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-54-2"></span>StatesSupport is set to true.

**Scope / Dependency** scope: local

**Parent Container** [PwmGeneral](#page-51-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** PwmEcucPartitionRef **Parent Container** [PwmGeneral](#page-51-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** PwmPowerStateAsynchTransitionMode

transition.

**AsynchTransitionMode** d

c

c

c

<span id="page-55-2"></span>**[ECUC\_Pwm\_00150] Definition of EcucReferenceDef PwmKernelEcucPartition**

**Description** Maps the PWM kernel to zero or one ECUC partitions to assign the driver kernel to a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the PWM driver is mapped to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Pwm\_CONSTR\_00001]** dThe ECUC partitions referenced by [PwmKernelE](#page-55-1)[cucPartitionRef](#page-55-1) shall be a subset of the ECUC partitions referenced by [PwmE-](#page-54-2)

**[SWS\_Pwm\_CONSTR\_00002]** dIf [PwmEcucPartitionRef](#page-54-2) references one or more ECUC partitions, [PwmKernelEcucPartitionRef](#page-55-1) shall have a multiplicity of one and

**[ECUC\_Pwm\_00144] Definition of EcucParamConfContainerDef PwmPowerState**

**Description** Each instance of this parameter defines a power state and the callback to be called

56 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-55-3"></span>when this power state is reached.

[PwmPowerState](#page-56-0) 1 [\[ECUC\\_Pwm\\_00146\]](#page-56-1) [PwmPowerStateReadyCbkRef](#page-56-2) 1 [\[ECUC\\_Pwm\\_00145\]](#page-56-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-55-1"></span>certain core. The ECUC partition referenced is a subset of the ECUC partitions where

**Parameter Name** PwmKernelEcucPartitionRef

**Type** Reference to EcucPartition

reference one of these ECUC partitions as well.c

**Parent Container** [PwmGeneral](#page-51-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-55-0"></span>**10.2.3 PwmPowerStateConfig**

**Container Name** PwmPowerStateConfig

**Parent Container** [PwmGeneral](#page-51-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

[cucPartitionRef](#page-54-2).c

**Ref** d

c

**Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** PwmPowerState **Parent Container** [PwmPowerStateConfig](#page-55-3)

**Range** 0 .. 18446744073709551615

**Parameter Name** PwmPowerStateReadyCbkRef **Parent Container** [PwmPowerStateConfig](#page-55-3)

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-56-1"></span>**[ECUC\_Pwm\_00146] Definition of EcucIntegerParamDef PwmPowerState** d

**Description** Each instance of this parameter describes a different power state supported by the

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-56-3"></span>**[ECUC\_Pwm\_00145] Definition of EcucFunctionNameDef PwmPowerStateReady**

**Description** Each instance of this parameter contains a reference to a power mode callback defined

**Pre-compile time** X All Variants

<span id="page-56-2"></span>in a CDD or IoHwAbs component.

**Link time** –

**Post-build time** –

57 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

StatesSupport is set to true.

StatesSupport is set to true.

power state.

<span id="page-56-0"></span>PWM HW. It should be defined by the HW supplier and used by the PWMDriver to reference specific HW configurations which set the PWM HW module in the referenced

At least the power mode corresponding to full power state shall be always configured.

dependency: This parameter shall only be configured if the parameter PwmLowPower

dependency: This parameter shall only be configured if the parameter PwmLowPower

c

c

c

**CbkRef** d

<span id="page-57-0"></span>**10.2.4 PwmChannel**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Class** d

**Range**

<span id="page-57-3"></span>**Container Name** PwmChannel

**Parent Container** [PwmChannelConfigSet](#page-61-2)

**Parameter Name** PwmChannelClass **Parent Container** [PwmChannel](#page-57-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Class of PWM Channel.

**Type** EcucEnumerationParamDef

**Description** Configuration of an individual PWM channel.

**Parameter Name Multiplicity ECUC ID**

[PwmChannelClass](#page-57-1) 0..1 [\[ECUC\\_Pwm\\_00136\]](#page-57-2) [PwmChannelId](#page-58-0) 1 [\[ECUC\\_Pwm\\_00137\]](#page-58-1) [PwmDutycycleDefault](#page-58-2) 1 [\[ECUC\\_Pwm\\_00138\]](#page-58-3) [PwmIdleState](#page-58-4) 1 [\[ECUC\\_Pwm\\_00122\]](#page-58-5) [PwmNotification](#page-59-0) 0..1 [\[ECUC\\_Pwm\\_00123\]](#page-59-1) [PwmPeriodDefault](#page-59-2) 1 [\[ECUC\\_Pwm\\_00124\]](#page-59-3) [PwmPolarity](#page-60-0) 1 [\[ECUC\\_Pwm\\_00125\]](#page-60-1) [PwmChannelEcucPartitionRef](#page-60-2) 0..\* [\[ECUC\\_Pwm\\_00151\]](#page-60-3) [PwmMcuClockReferencePoint](#page-61-3) 1 [\[ECUC\\_Pwm\\_00147\]](#page-61-4)

**[ECUC\_Pwm\_00027] Definition of EcucParamConfContainerDef PwmChannel** d

<span id="page-57-2"></span>**[ECUC\_Pwm\_00136] Definition of EcucEnumerationParamDef PwmChannel**

<span id="page-57-1"></span>ImplementationType: Pwm\_ChannelClassType

**Link time** –

**Link time** –

5

58 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

PWM\_FIXED\_PERIOD\_

SHIFTED

PWM\_FIXED\_PERIOD Only the duty cycle can be changed.

PWM\_VARIABLE\_PERIOD Duty Cycle and period can be changed.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Only the duty cycle can be changed. The period is shifted (only if supported by hardware)

<span id="page-58-0"></span>4

<span id="page-58-1"></span>**[ECUC\_Pwm\_00137] Definition of EcucIntegerParamDef PwmChannelId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-58-2"></span>**Post-build time** –

<span id="page-58-3"></span>**[ECUC\_Pwm\_00138] Definition of EcucIntegerParamDef PwmDutycycleDefault** d

**Description** Value of duty cycle used for Initialization 0, represents 0% 0x8000 represents 100%

**Link time** –

<span id="page-58-5"></span>**[ECUC\_Pwm\_00122] Definition of EcucEnumerationParamDef PwmIdleState** d

**Description** The parameter PWM\_IDLE\_STATE represents the output state of the PWM after the signal is stopped (e.g. call of Pwm\_SetOutputToIdle).

<span id="page-58-4"></span>5

59 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Channel Id of the PWM channel. This value will be assigned to the symbolic name derived of the PwmChannel container short name.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** PwmChannelId **Parent Container** [PwmChannel](#page-57-3)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Parameter Name** PwmDutycycleDefault

**Type** EcucIntegerParamDef

**Parent Container** [PwmChannel](#page-57-3)

**Range** 0 .. 32768

**Scope / Dependency** scope: local

**Parameter Name** PwmIdleState **Parent Container** [PwmChannel](#page-57-3)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

4

**Link time** –

<span id="page-59-1"></span>**[ECUC\_Pwm\_00123] Definition of EcucFunctionNameDef PwmNotification** d

**Link time** –

**Link time** –

<span id="page-59-3"></span>**[ECUC\_Pwm\_00124] Definition of EcucFloatParamDef PwmPeriodDefault** d

**Link time** –

5

60 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

PWM\_HIGH The PWM channel output will be set to high ( 3 or 5 V ) in idle state.

PWM\_LOW The PWM channel output will be set to low ( 0 V ) in idle state.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-59-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-59-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucEnumerationParamDef

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** PwmNotification **Parent Container** [PwmChannel](#page-57-3)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** "NULL" **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** PwmPeriodDefault **Parent Container** [PwmChannel](#page-57-3)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Description** Value of period used for Initialization.(in seconds).

**Description** Definition of the Callback function.

**Value Configuration Class**

**Range**

c

c

4

<span id="page-60-1"></span>**[ECUC\_Pwm\_00125] Definition of EcucEnumerationParamDef PwmPolarity** d

**Link time** –

<span id="page-60-3"></span>**[ECUC\_Pwm\_00151] Definition of EcucReferenceDef PwmChannelEcucPartition**

**Description** Maps a PWM channel to zero or multiple ECUC partitions to limit the access to this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

61 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the PWM driver is mapped to.

<span id="page-60-0"></span>PWM\_HIGH The PWM channel output is high at the beginning

PWM\_LOW The PWM channel output is low at the beginning

<span id="page-60-2"></span>channe. The ECUC partitions referenced are a subset of the ECUC partitions where

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

count is reached.

count is reached.

of the cycle and then goes low when the duty

of the cycle and then goes high when the duty

**Description** Defines the starting polarity of each PWM channel.

**Scope / Dependency** scope: local

**Parameter Name** PwmPolarity **Parent Container** [PwmChannel](#page-57-3)

**Type** EcucEnumerationParamDef

**Parameter Name** PwmChannelEcucPartitionRef

**Type** Reference to EcucPartition

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [PwmChannel](#page-57-3)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

**Range**

c

c

**Ref** d

<span id="page-61-4"></span>**[ECUC\_Pwm\_00147] Definition of EcucReferenceDef PwmMcuClockReference**

<span id="page-61-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This parameter contains reference to the McuClockReferencePoint

**Link time** –

than zero and reference one or several of these ECUC partitions as well.c

**[SWS\_Pwm\_CONSTR\_00003]** dIf [PwmEcucPartitionRef](#page-54-2) references one or more ECUC partitions, [PwmChannelEcucPartitionRef](#page-60-2) shall have a multiplicity of greater

**[ECUC\_Pwm\_00140] Definition of EcucParamConfContainerDef PwmChannel**

**[ECUC\_Pwm\_00126] Definition of EcucParamConfContainerDef PwmConfigura-**

62 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-61-2"></span>AUTOSAR Pwm module.

[PwmChannel](#page-57-3) 1..\* Configuration of an individual PWM channel.

**Container Name Multiplicity Scope / Dependency**

<span id="page-61-1"></span>**10.2.6 PwmConfigurationOfOptApiServices**

**Parameter Name** PwmMcuClockReferencePoint

**Type** Reference to McuClockReferencePoint

**Parent Container** [PwmChannel](#page-57-3)

**Scope / Dependency** scope: ECU

<span id="page-61-0"></span>**10.2.5 PwmChannelConfigSet**

**Parent Container** [Pwm](#page-50-4)

**Configuration Parameters**

**No Included Parameters**

**tionOfOptApiServices** d

**Included Containers**

c

**Container Name** PwmChannelConfigSet

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Point** d

c

**ConfigSet** d

<span id="page-62-2"></span>**Container Name** PwmConfigurationOfOptApiServices

**Parameter Name Multiplicity ECUC ID**

[PwmDeInitApi](#page-62-0) 1 [\[ECUC\\_Pwm\\_00141\]](#page-62-3) [PwmGetOutputState](#page-62-1) 1 [\[ECUC\\_Pwm\\_00127\]](#page-62-4) [PwmSetDutyCycle](#page-63-0) 1 [\[ECUC\\_Pwm\\_00128\]](#page-63-3) [PwmSetOutputToIdle](#page-63-2) 1 [\[ECUC\\_Pwm\\_00129\]](#page-63-4) [PwmSetPeriodAndDuty](#page-63-1) 1 [\[ECUC\\_Pwm\\_00130\]](#page-63-5) [PwmVersionInfoApi](#page-64-1) 1 [\[ECUC\\_Pwm\\_00135\]](#page-64-2)

<span id="page-62-3"></span>**[ECUC\_Pwm\_00141] Definition of EcucBooleanParamDef PwmDeInitApi** d

**Link time** –

<span id="page-62-1"></span>**Post-build time** –

<span id="page-62-4"></span>**[ECUC\_Pwm\_00127] Definition of EcucBooleanParamDef PwmGetOutputState** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

63 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

<span id="page-62-0"></span>**Pre-compile time** X All Variants

**Parent Container** [Pwm](#page-50-4) **Description** –

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** PwmDeInitApi

**Scope / Dependency** scope: local

**Parameter Name** PwmGetOutputState

**Type** EcucBooleanParamDef

**Parent Container** [PwmConfigurationOfOptApiServices](#page-62-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Description** – **Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Parent Container** [PwmConfigurationOfOptApiServices](#page-62-2)

**Description** Adds / removes the service Pwm\_DeInit() from the code.

c

c

<span id="page-63-0"></span>4

<span id="page-63-3"></span>**[ECUC\_Pwm\_00128] Definition of EcucBooleanParamDef PwmSetDutyCycle** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-63-4"></span>**[ECUC\_Pwm\_00129] Definition of EcucBooleanParamDef PwmSetOutputToIdle**

<span id="page-63-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-63-5"></span>**[ECUC\_Pwm\_00130] Definition of EcucBooleanParamDef PwmSetPeriodAnd**

<span id="page-63-1"></span>5

64 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**Scope / Dependency** scope: local

**Parameter Name** PwmSetDutyCycle

**Type** EcucBooleanParamDef

**Description** – **Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Description** – **Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Description** – **Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** PwmSetOutputToIdle

**Type** EcucBooleanParamDef

**Parameter Name** PwmSetPeriodAndDuty

**Type** EcucBooleanParamDef

**Parent Container** [PwmConfigurationOfOptApiServices](#page-62-2)

**Parent Container** [PwmConfigurationOfOptApiServices](#page-62-2)

**Value Configuration Class**

**Parent Container** [PwmConfigurationOfOptApiServices](#page-62-2)

c

c

d

c

**Duty** d

4

**Link time** –

<span id="page-64-1"></span>**Post-build time** –

<span id="page-64-2"></span>**[ECUC\_Pwm\_00135] Definition of EcucBooleanParamDef PwmVersionInfoApi** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

65 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-64-0"></span>**10.3 Published Information**

**Scope / Dependency** scope: local

**Parameter Name** PwmVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** [PwmConfigurationOfOptApiServices](#page-62-2)

**Description** Switch to indicate that the Pwm\_ GetVersionInfo is supported

For details refer to the chapter 10.3 "Published Information" in [\[2\]](#page-9-4).

**Value Configuration Class**

c

c

<span id="page-65-1"></span>**A Not applicable requirements**

SRS\_Pwm\_12379 dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_-

66 of 66 Document ID 37: AUTOSAR\_CP\_SWS\_PWMDriver

00419, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_- 00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_- 00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_- 00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_- 00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00408, SRS\_BSW\_- 00410, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_- 00006, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_- 00309, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_- 00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00003, SRS\_BSW\_00341, SRS\_SPAL\_- 12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12169, SRS\_- SPAL\_12075, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_- 12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265,

<span id="page-65-0"></span>**[SWS\_Pwm\_NA\_00153]**