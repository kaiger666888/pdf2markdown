1 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

**Document Title** Requirements on GPT Driver

**Document Change History**

No content changes.

No content changes.

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

functionality added

 New RS feature linked to GPT Predef Timer requirements

Requirements for GPT Predef Timer

Requirements tracing reworked

Changed Document Status from

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

**Document Identification No** 187

 BSW12460 removed Legal disclaimer revised

extended

Legal disclaimer revised

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

for Release 2.0 Requirements added:

functionality

selection service

Wakeup

SPAL V1.0.0

Document meta information

Small layout adaptations made

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

[SRS\_Gpt\_13601] Wakeup

[SRS\_Gpt\_13602] Enable/Disable

[SRS\_Gpt\_13603] Wake-up mode

Initial release as a part of the SRS

2 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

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

5 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

<span id="page-4-0"></span>**1 Scope of document**

**Constraints**

medium priority.

This document specifies requirements on the module GPT Driver.

First scope for specification of requirements on basic software modules is systems, which are not safety relevant. For this reason safety requirements are assigned to

6 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

<span id="page-5-0"></span>**2 How to read this document**

specified in [TPS\_STDT\_00078].

choosing a different course.

feature the option provides.)

under the following headlines (where applicable):

<span id="page-5-2"></span>**2.2 Requirements structure**

any behavior described with this label.

**2.1 Conventions used**

<span id="page-5-1"></span>unique ID rather than chapter or page numbers!

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

for Comment RFC 2119 from the Internet Engineering Task Force IETF)

level of the document in which they are used modifies the force of these words.

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

In requirements, the following specific semantics are used (taken from Request

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

7 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling...)

8 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

The GPT driver is part of the microcontroller abstraction layer (MCAL). It initializes

The GPT driver is able to provide exact and short-term timings. The one-shot or continuous interrupt notifications of the GPT driver can be used where the OS Alarm

Some free running up counters – so-called GPT Predef Timers – are defined. These timers have predefined tick durations and predefined number of bits (physical time units and ranges). The GPT Predef Timers are used by the Time Service module.

and controls the internal General Purpose Timer(s) (GPT) of the microcontroller.

The GPT driver provides services and configuration parameters for

<span id="page-7-0"></span>**3 Functional Overview**

Getting timer values

service has too much overhead.

Starting and stopping hardware timers

 Controlling time triggered interrupt notifications Controlling time triggered wakeup interrupts

An example of a typical period time range is 50µs ... 5 ms.

9 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

As this is a document from professionals for professionals, all other terms are

<span id="page-8-0"></span>**4 Acronyms and abbreviations**

*Acronym: Description:* CS Chip select

EOL End Of Line

DIO Digital Input Output ECU Electric Control Unit

ICU Input Capture Unit

MCU Microcontroller Unit MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

SFR Special Function Register RTE Runtime environment WP Work Package

UNINIT Uninitialized (= not initialized)

*Abbreviation: Description:* STD Standard REQ Requirement

expected to be known.

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

MCAL Microconroller Abstraction Layer

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration'

MAL Old name of Microconroller Abstraction Layer (replaced by MCAL because 'MAL' is

SPAL The name of this working group (Standard Peripheral Abstraction Layer)

10 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

*Description:* The following types of GPT Predef Timers shall be supported by the GPT

**5.1.1.3 [SRS\_Gpt\_13605] Different types of GPT Predef Timers shall be** 

**5.1.1.1 [SRS\_Gpt\_12328] The GPT driver shall use the time unit ticks for all** 

*Description:* The GPT driver shall use the time unit ticks for all API services which are

*Rationale:* Conversions between physical time unit and ticks shall be part of the user

**5.1.1.2 [SRS\_Gpt\_13604] The GPT driver shall support special free running up** 

*Description:* The GPT driver shall support free running up counters (GPT Predef Timers)

*Rationale:* The GPT driver shall provide the hardware time bases for the Time Service

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

*Dependencies:* [SRS\_BSW\_00343] Specification and configuration of time

with predefined tick durations and predefined number of bits (physical time units and ranges). The functionality of the GPT Predef Timers shall be

separated from the functionality relating to GPT timer channels.

**API services which are related to GPT timer channels**

related to GPT timer channels.

*Dependencies:* [SRS\_BSW\_00343] Specification and configuration of time

software.

**counters, so-called GPT Predef Timers**

module.

waiting

**supported by the GPT driver**

driver:

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

<span id="page-9-0"></span>**5 Requirement Specification**

<span id="page-9-2"></span><span id="page-9-1"></span>**5.1 Functional Requirements**

**5.1.1 General**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋ (RS\_Main\_00130, RS\_Main\_00435)

⌈

⌈

⌈

11 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

**5.1.2.2 [SRS\_Gpt\_12114] Each timer channel shall be configured in a way that** 

 Timer 1µs 16bit Timer 1µs 24bit Timer 1µs 32bit Timer 100µs 32bit

16bit timer: To support 16bit hardware timers. 24bit timer: To support 24bit hardware timers. 32bit timer: To support 32bit hardware timers.

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

**5.1.2.1 [SRS\_Gpt\_12404] Configuration of one-shot/continuous mode for** 

*Description:* The GPT Driver shall allow the following static configuration for each timer

*Rationale:* Provision of guaranteed minimum delay time or guaranteed frequency.

without the need of restarting the timer.

One-Shot mode: After the timer has reached its end value, the timer is

Stepper motor control, where coil driver pulses must have a defined

Input signal sampling. An input signal is sampled at a fixed rate.

Continuous mode: After the timer has reached it's end value, the timer is

minimum duration. The timer is restarted after the output signal is set. Even if one output pulse is delayed (e.g. by interrupt disabling), the next pulse

ADC conversion triggering. The ADC is triggered continuously at a fixed rate

100µs32bit timer: covers automotive use cases (time span 4.9 days)

*Rationale:* 1µs: high resolution timer.

*Dependencies:* -- *Supporting Material:* --

<span id="page-10-0"></span>**5.1.2 Configuration**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Use Case:* One-shot mode:

⌋ (RS\_Main\_00130, RS\_Main\_00435)

⌈

⌈

waiting

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

**each timer channel shall be available**

channel:

stopped

restarted automatically

does not occur too early.

Continuous mode:

*Supporting Material:* BMW Specification MCAL V1.0a, REQ MAL30.1.5

**the timer can use different clock sources**

12 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

*Description:* The GPT driver shall make it possible to configure statically each timer

**5.1.2.3 [SRS\_Gpt\_13606] The GPT driver shall make it possible to configure** 

*Description:* The GPT driver shall make it possible to configure statically which GPT

*Rationale:* To disable GPT Predef Timers if timers can not be supported by hardware

**5.1.3.1 [SRS\_Gpt\_12116] The GPT Driver shall provide the functionality to** 

*Description:* The GPT Driver shall provide the functionality to deinitialize timer channels

valid initialization can be done. Otherwise the code for the initialization is different for initialization after power on reset or after a mode change.

necessary to initialize the timer module with valid prescaler values.

*Rationale:* It is necessary to reset all hardware registers to the same state before a

*Use Case:* After changing internal clock frequency for power save modes it might be

**deinitialize timer channels to their power on reset state**

to their power on reset state.

*Use Case:* The clock source is different in normal and power save mode.

**statically which GPT Predef Timers are enabled**

Predef Timers are enabled.

*Use Case:* Hardware does not support a GPT Predef Timer

hardware. *Rationale:* To provide general purpose functionality

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

reasons.

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-11-0"></span>**5.1.3 Initialization**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

channel in a way that the timer can use different clock sources if provided by

13 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

**5.1.4.1 [SRS\_Gpt\_12117] The GPT Driver shall provide a synchronous service** 

*Description:* The GPT Driver shall provide a synchronous service for reading the current

**5.1.4.2 [SRS\_Gpt\_12128] The GPT driver shall provide a service for starting a** 

*Description:* The GPT driver shall provide a service for starting a timer with the following

**5.1.4.3 [SRS\_Gpt\_12119] The GPT driver shall provide the service for** 

*Description:* The GPT driver shall provide the service for stopping each channel of the

*Use Case:* The timer has to be stopped before validinitialization or change of its value to avoid unwanted activities bound to timer values.

*Rationale:* Without control the timer runs as long as power is supplied.

time period (number of ticks after the notification shall occur)

**for reading the current timer value of each timer channel**

timer value of each timer channel.

*Use Case:* Some signals need a time stamp.

**timer with specific parameters**

parameters:

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

**stopping each channel of the timer**

timer.

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

timer channel

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

<span id="page-12-0"></span>**5.1.4 Normal Operation**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Rationale:* Basic functionality.

⌈

⌈

⌈

14 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

**5.1.4.4 [SRS\_Gpt\_12120] The GPT Driver shall provide a notification per** 

*Description:* The GPT Driver shall provide a notification per channel that is called when

*Use Case:* 1. A functionality needs the information that a certain amount of time has

**5.1.4.5 [SRS\_Gpt\_12121] The GPT Driver shall provide the functionality to** 

*Description:* The GPT Driver shall provide the functionality to enable the call of a

*Use Case:* When the timer rolls over. Roll over means that the timer reaches its

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00400, RS\_Main\_00435)

*Rationale:* A notification function has to be declared explicitly.

and starts from zero.

active.

*Use Case:* When the timer rolls over. (see enable notification)

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00400, RS\_Main\_00435)

notification function per channel during the runtime.

**5.1.4.6 [SRS\_Gpt\_12122] The GPT Driver shall provide the functionality to** 

*Description:* The GPT Driver shall provide the functionality to disable the call of a

*Rationale:* Without disabling the notification would be active as long as the timer is

notification function per channel during the runtime.

**disable the call of a notification function per channel during the** 

**enable the call of a notification function per channel during the** 

maximum value and starts from zero or that it reaches a predefined value

2. To synchronize another action from a user function

the time period has elapsed. This callback shall be statically configurable per

**channel that is called when the time period has elapsed**

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

**runtime**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**runtime**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

channel. *Rationale:* A timer is normally connected

passed.

⌋ (RS\_Main\_00130, RS\_Main\_00400, RS\_Main\_00435)

*Dependencies:* [SRS\_Gpt\_12128] Start timer

15 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

*Rationale:* Allow enabling / disabling of all notifications which are not required for the

*Use Case:* During entry in the reduced power mode of an ECU all notifications of the

**5.1.4.7 [SRS\_Gpt\_13601] The GPT Driver shall be capable of performing wakeup events, whenever a predefined wakeup period has expired**

*Description:* The GPT Driver shall be capable of performing wakeup events, whenever a

*Use Case:* Flashing LED. The ECU is put in sleep mode in the time between the flashes

This feature shall only be available, if supported by hardware

and woken up, when the LED should be turned on again.

predefined wakeup period has expired.

**5.1.4.8 [SRS\_Gpt\_13602] The GPT driver shall provide a service for enabling /** 

*Description:* The GPT driver shall provide a service for enabling / disabling the wake-up

*Rationale:* Controlling the wake-up conditions of a MCU needs to enable or disable the

**5.1.4.9 [SRS\_Gpt\_13603] The GPT driver shall provide a service for selecting** 

*Description:* The GPT driver shall provide a service for selecting the Wake-up mode: Normal mode (mandatory)

In normal mode all notifications are available as configured.

In Wake-up mode only those notifications, which cause wake-up capable

MCU shall be disabled without disabling the wake-up sources in between.

All other notifications are disabled and must not lead to an exit of the reduced power mode state (e.g. idle, halt) of the MCU if the event occurs.

Wake-up mode

notifications, are available.

ECU wake-up.

Related notifications for this channel shall be enabled / disabled.

**disabling the wake-up capability of single timer channels**

capability of single timer channels.

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00400, RS\_Main\_00435)

⌋ (RS\_Main\_00130, RS\_Main\_00435, RS\_Main\_00460)

*Rationale:* Reducing power consumption

notifications.

*Dependencies:* [SRS\_Gpt\_13601] Wakeup functionality

⌈

⌈

⌈

*Type:* Valid

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

**the Wake-up mode**

16 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

Otherwise wake-up events can be lost.

**5.1.4.10 [SRS\_Gpt\_13607] The GPT Predef Timers shall be started/stopped** 

*Description:* The GPT Predef Timers shall be started/stopped automatically by the GPT

*Rationale:* To ensure that all enabled GPT Predef Timers run whenever possible (after

**5.1.4.11 [SRS\_Gpt\_13608] The GPT driver shall provide a synchronous service for reading the current timer value of each GPT Predef Timer**

*Description:* The GPT driver shall provide a synchronous service for reading the current

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

timer value of each GPT Predef Timer.

initialization/deinitialization, after entering normal/sleep mode).

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00400, RS\_Main\_00435,

*Use Case:* Avoiding start of GPT Predef Timers by upper layer module

*Dependencies:* [SRS\_Gpt\_13601] Wakeup functionality

**automatically by the GPT driver**

driver.

⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.1.5 Fault Operation**

*Rationale:* To get the timer values.

waiting

<span id="page-15-0"></span>⌋ (RS\_Main\_00100, RS\_Main\_00130, RS\_Main\_00435)

RS\_Main\_00460)

⌈

⌈

None

SRS\_Gpt\_12114, SRS\_Gpt\_12116, SRS\_Gpt\_12117, SRS\_Gpt\_12119, SRS\_Gpt\_12121, SRS\_Gpt\_12122, SRS\_Gpt\_12128, SRS\_Gpt\_13602, SRS\_Gpt\_13603, SRS\_Gpt\_13604, SRS\_Gpt\_13605, SRS\_Gpt\_13606,

SRS\_Gpt\_12114, SRS\_Gpt\_12116, SRS\_Gpt\_12117, SRS\_Gpt\_12119, SRS\_Gpt\_12120, SRS\_Gpt\_12121, SRS\_Gpt\_12122, SRS\_Gpt\_12128, SRS\_Gpt\_12328, SRS\_Gpt\_12404, SRS\_Gpt\_13601, SRS\_Gpt\_13602, SRS\_Gpt\_13603, SRS\_Gpt\_13604, SRS\_Gpt\_13605, SRS\_Gpt\_13606, SRS\_Gpt\_13607, SRS\_Gpt\_13608

SRS\_Gpt\_12120, SRS\_Gpt\_12121, SRS\_Gpt\_12122,

SRS\_Gpt\_12114, SRS\_Gpt\_12116, SRS\_Gpt\_12117, SRS\_Gpt\_12119, SRS\_Gpt\_12120, SRS\_Gpt\_12121, SRS\_Gpt\_12122, SRS\_Gpt\_12128, SRS\_Gpt\_12328, SRS\_Gpt\_12404, SRS\_Gpt\_13601, SRS\_Gpt\_13602, SRS\_Gpt\_13603, SRS\_Gpt\_13604, SRS\_Gpt\_13605, SRS\_Gpt\_13606, SRS\_Gpt\_13607, SRS\_Gpt\_13608

SRS\_Gpt\_13607, SRS\_Gpt\_13608

SRS\_Gpt\_13602, SRS\_Gpt\_13603

SRS\_Gpt\_13601, SRS\_Gpt\_13603

17 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

<span id="page-16-0"></span>**6 Requirements Tracing**

RS\_Main\_00100 AUTOSAR shall provide

Software

RS\_Main\_00130 AUTOSAR shall provide

hardware

RS\_Main\_00400 AUTOSAR shall provide a

RS\_Main\_00435 AUTOSAR shall support automotive microcontrollers

RS\_Main\_00460 AUTOSAR shall

System level

architecture

standardized Basic

an abstraction from

layered software

standardize methods to organize mode management on Application, ECU and

**Requirement Description Satisfied by**

18 of 18 Document ID 187: AUTOSAR\_SRS\_GPTDriver

<span id="page-17-0"></span>**7 References**

<span id="page-17-1"></span>**7.1 Deliverables of AUTOSAR**

**[AUTOSAR\_GLOSSARY]** Glossary,

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TR\_Glossary.pdf

**[DOC\_LAYERED\_ARCH]** Layered Software Architecture,

**[SRS\_BSW\_GENERAL]** General Requirements on Basic Software Modules,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[SRS\_BSW\_SPAL]** General Requirements on SPAL,

**[TPS\_STDT\_0078]** Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf