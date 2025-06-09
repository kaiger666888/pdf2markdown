1 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

**Document Change History**

Running Timer

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Document

extended

according to

Legal disclaimer revised

Legal disclaimer revised

Document meta information

Small layout adaptations made

Link Requirement with BSW Feature

Updating format of requirements

TPS\_StandardizationTemplate

Changed Document Status from

**Date Release Changed by Change Description**

**Document Title** Requirements on Free

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 211

2018-10-31 4.4.0 AUTOSAR

2016-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

 "Advice for users" revised "Revision Information" added

Initial release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

3 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-4-0"></span>**1 Scope of Document**

incompatible requirements)

Pre Scaler not available or not sufficient

CPU to have enormous calculation load.

**Constraints**

This is especially true if

5 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

This document defines requirements on the Software Free Running Timer (SWFRT)

The hardware of a particular microcontroller might not be able to support free-running

 Hardware timer is available, but is not independent. Dependency does not fit. Hardware timer does not meet the range/resolution/interval requirements

I.e. it is not much use to emulate a free-running timer by software causing the

Hardware timer is not available (or used for different feature, which has

Hardware timer is available, but use would cause too high interrupt load.

The configurability and its dependencies to other modules is the most crucial part in this module since many times the timer, which is used for the free running timer, shall be shared between modules. The module realizing the SW-FRT shall rather import the settings of any other tools concerning the timer/clock than to define the settings.

functionality. The OS SWS Specification shall satisfy these requirements.

timer features – then this functionality SHOULD be LEFT OUT.

<span id="page-5-0"></span>**2 Conventions to be Used**

Internet Engineering Task Force IETF).

this document are to be interpreted as:

prohibition of the specification.

the specification due to legal issues.

before choosing a different course.

any behavior described with this label.

the specification.

specified in [5].

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

SHALL: This word means that the definition is an absolute requirement of

MUST: This word means that the definition is an absolute requirement of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation,

interoperate with another implementation, which does include the option,

implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the

which does not include a particular option, MUST be prepared to

though perhaps with reduced functionality. In the same vein an

option (except, of course, for the feature the option provides.)

6 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

API Application Programming Interface

GPT General Purpose Timer (SWS Module)

Hardware timer is meant.

pointed out explicitly.

OS AUTOSAR Operating System

predefined value.

SLA Software Layered Architecture

SWC Software Component

Tick One increment of the HW timer =HW Timer Tick; If not explicitly noted

Reset Timer Timers which start on exceeding of a predefined margin with an also

Distance in time between two measure points

Minimal time interval which may be measured

SI International System of Units (abbreviated SI from the French language name Système International d'Unités)

Test Value Value against which the present read out is tested (e.g. compared).

The action taken when a timer reaches the defined maximum value.

SWFRT Software extending features of HW Free running timers

Each requirement has its unique identifier starting with a prefix SWFRT.

Maximum interval the timer may cover

TickType consists of many HW-Timer Ticks; If this is meant it will be

*Abbreviation Description*

HW Hardware

Interval of Timer

Range of Timer

Resolution of Timer

Wrap Around

BSW Basic Software COM Communications

ECU Electronic Control Unit

7 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

<span id="page-7-0"></span>**4 Functional Overview**

*ID: 02-06*).

OS).

**Use Cases in Scope:**

seconds).

**Functionality in scope:**

8 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

**UC D:** When the above delays exceed tolerable times (e.g. very long response time of extern HW), an OS reschedule while waiting a bit longer than "small" time-interval might be applied. The timeout will be registered by checking whether the expected

This chapter describes the requirements on functionality of the module Free Running

Timer. Chapter 4.1 introduces SWFRT by an overview, 4.2 and 4.3 contain the requirements. The functionality will be accessed by Low Level SW as well as by application. Therefore the location in the SLA needs to be in the services area (SLA

A) The Software Free Running Timer (SWFRT) module provides a piece of code accessing one or more hardware timers. This hardware timer must not be modified by any other SW module during runtime (free running hardware timer or reset timer,

functionality with different purposes as well. SWFRT code maps the possibly varying

The increment exceeding the maximum re-starts the SWFRT with zero (which

Functionality A) abstracts the GPT read-out function (SRS\_Gpt\_12117) or direct hardware access (timer units may be managed directly by OS, see chapter 5 SWS

B) The SWFRT further on should extend a possible restricted range of the HW. Especially when the amount of bits of the HW-timer is restricted the range needs to be extended. For this extension the SWFRT increases a cycle counter. The interval

The HW-timer being used for functionality A) and functionality B) is not necessarily the identical timer; two different HW-timers which are started at different times and range could fulfil this functionality as well. Therefore an offset between the HW-timer

**UC A:** SWFRT (Functionality B) **should** enable the implementation of software timers with different resolutions, different ranges and intervals to be measured.

**UC C:** SWFRT (Functionality A) **shall** enable "small" defined time delays in the normal program flow. A loop may use the SWFRT to supervise the time interval of a (faulty) hardware when fast reaction time is asked for. "Small" should be understood as a delay which can not be met by OSEK functionality (i.e. a few hundred nano-

Application may use SWFRT to measure times (few ms up to days range)

SRS\_Gpt\_12404: configure as continuous mode). The timer may perform

SWFRT starts with zero as long as no time has passed yet.

The maximum may differ from the byte/word/… maximum

hardware functionality always to the same SW functionality: i.e.

might be wrap around as one special case)

this counter counts is the maximum range of the HW timer.

of functionality A) and the timer of functionality B) may occur.

**UC B:** -removed; (number B: left intentionally for references)

event had happened within a defined time.

**Restriction on overhead:**

SWFRT increments up to maximum.

Which of the two possible functionalities is applied is up to the imported configuration requirements of SWFRT(minimum and maximum interval to be measured, range and

resolution of timer) as well as reasonable resource consumption.

ranges based on OS Tasks calling SWFRT main functions.

predefined timeout mark the action as success.

1. Read the HW-FRT or counter.

4. Read out above FRT again AND

calculations to the wrap around value.

("Hardware Clock Tree")

Absence of

Microcontroller's PLL

Microcontroller's external clock (quartz)

3. Test cyclically the success of this action

2. Perform some action.

High frequent notification functions shall be avoided. Which is: Do NOT use SRS\_Gpt\_12120: GPT Notifications to provide long ranges. Instead build long

A typically used scenario will be following sequence from a user perspective:

5. If the difference to a subsequent read out of this FRT does not exceed a

SWFRT SW functionality uses sometimes more than one incremental counter. An

microcontroller hardware (HW) could provide incrementing and/or decrementing timers (only). The ticks will represent significantly different values (ns, ms, s). An

automatically the timer with a zero (/maximum). This action is called wrap around. Within the defined range of the SWFRT timer any calculations of times need to adjust

Hardware features shall to be abstracted. Following features shall be considered:

Clock hardware dependencies in between the microcontroller's timer channels

These hardware features are to be defined locally in conjunction with the MCU, GPT and OS module as configuration parameters (Their set of parameters may be non portable to a different microcontroller). The set of them leads to the conversion rules of one timer with defined resolution and range (may be not portable to different configuration); the resulting code needs to be generated from scratch for each new configuration. Applying these conversion rules will lead then to functions (macros)

maximum/minimum interval which could be measured. The "user" is interested in one

increment of the HW-counter by one shall be called "tick". Further on the

overflow or an exceeding of the set maximum (/minimum) value re-starts

 Microcontroller's (fractional) pre-scaler(s) for the used clock Microcontrollers register width of the used timer (-combination)

Operation Modes of Microcontroller (Sleep/Stop/Freeze etc.)

external not time based clock supply e.g. angle driven clock (!)

reading the free running timer(s) with a defined resolution as well as

All above will map into the configuration chapter of the involved modules.

Reset value after wrap around/wrap around margin

Microcontrollers access to these registers (!)

frequency modulation of system clock (!),

set which consists of timer, rules, resolution and range.

9 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

SRS\_Frt\_00033, SRS\_Frt\_00034, SRS\_Frt\_00047

SRS\_Frt\_00020, SRS\_Frt\_00029, SRS\_Frt\_00041,

SRS\_Frt\_00023, SRS\_Frt\_00024, SRS\_Frt\_00025,

SRS\_Frt\_00019, SRS\_Frt\_00020, SRS\_Frt\_00021, SRS\_Frt\_00022, SRS\_Frt\_00023, SRS\_Frt\_00024, SRS\_Frt\_00025, SRS\_Frt\_00026, SRS\_Frt\_00028, SRS\_Frt\_00029, SRS\_Frt\_00030, SRS\_Frt\_00031, SRS\_Frt\_00032, SRS\_Frt\_00033, SRS\_Frt\_00034, SRS\_Frt\_00041, SRS\_Frt\_00044, SRS\_Frt\_00047,

<span id="page-9-0"></span>**5 Requirements Tracing**

RS\_BRF\_01048 AUTOSAR module

RS\_BRF\_01056 AUTOSAR BSW

RS\_BRF\_01096 AUTOSAR shall support

ECUs

RS\_BRF\_01104 AUTOSAR shall support

RS\_BRF\_01472 AUTOSAR shall support modes

microcontroller

configuration

microcontroller

timers

RS\_BRF\_01856 AUTOSAR

RS\_BRF\_01904 AUTOSAR

design shall support modules to cooperate in

modules shall provide standardized interfaces

start-up and shutdown of

sleep and wake-up of ECUs and buses

abstraction shall provide access to internal MCU

abstraction shall provide access to hardware

a multitasking environment

**Requirement Description Satisfied by**

SRS\_Frt\_00044

SRS\_Frt\_00048

SRS\_Frt\_00048

SRS\_Frt\_00022

SRS\_Frt\_00026

SRS\_Frt\_00048

10 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

<span id="page-10-0"></span>**6 Requirements Specification**

headlines:

- …

- ...

⌈

- Usability

- Initialization

- Normal Operation - Shutdown Operation - Fault Operation

Functional Requirements:

Non-Functional Requirements:

<span id="page-10-1"></span>**6.1 Functional Requirements**

- Timing Requirements - Resource Usage

<span id="page-10-2"></span>**6.1.1 Configuration**

*Type:* New

*Use Case:* Define

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01904)

Requirements of the same kind within each chapter are grouped under the following

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

This chapter states the requirements on configurability of the module.

*Description:* This defines depending on range, resolution and max/min interval to be

*Rationale:* Restrict the possibilities and the resulting variants / overhead of which timer

type may be used for implementation

the necessary program will differ),

- whether pre-scalers may be used,

- if / which timers could be cascaded,

- time between wrap around, e.g.Pick the System Timer of Tricore

measured the hw-timer(s) which shall be used for which functionality of the SWFRT module.Pick one type of timer that fulfils the resolution range etc. requirements. This could be either a counter of OS TickTypeor a HW timer of

- allowed ranges for Quartz, PLL and if resulting timer provides a constant

- whether timer shall count up or down (no hindering reason for use, but

- if this timer requires a wrap around margin different to register width.

- which values (range) for which pre-scalers may be set,

<span id="page-10-3"></span>**6.1.1.1 [SRS\_Frt\_00019] HW Timer Type shall be configured**

the microcontroller

frequency,

- preferred register width,

- wrap around value,

11 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

**6.1.1.2 [SRS\_Frt\_00020] The configuration and initialization shall be** 

*Description:* If the GPT Timer is not used the configuration and initialization shall be

**6.1.1.3 [SRS\_Frt\_00021] The elements necessary to calculate the duration of** 

*Description:* The configuration of a new hw-timer is set up if appropriate hw-timer

mask operations need to be applied.

*Use Case:* HW Timer is able to provide big range as well as resolution. It may be used

**6.1.1.4 [SRS\_Frt\_00022] It shall be possible to state which HW Timer is used** 

*Rationale:* The code will vary significant depending on the used timer

**6.1.1.5 [SRS\_Frt\_00023] The Duration of one Tick shall be set up**

*Use Case:,* Define which timers will be supported.

*Use Case:* There are usually timers such as "System Timer", "Periodic Interrupt Timer",

**GPT Timer is not used .**

*Rationale:* Use HW most efficiently

*Dependencies:* SRS\_Frt\_00021

⌋(RS\_BRF\_01904, RS\_BRF\_01096)

*Rationale:* Use HW most efficiently

*Dependencies:* SRS\_Frt\_00020

nor be forgotten

**ticks shall be the imported configuration items**

*Type:* New

*Supporting Material:* --

*Type:* New

*Supporting Material:* --

*Type:* Valid *Description:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01472,RS\_BRF\_01904)

⌋( RS\_BRF\_01904)

⌈

⌈

⌈

⌈

**performed by the module providing the SWFRT functionality (OS) if the** 

performed by the module providing the SWFRT functionality (OS).

"GPT Timer", etc. which might be used for SWFRT and other modules. Which type is to be used is selected by Requirement [6.1.1.1.](#page-10-3) They have still features which need to be elaborated and selected per microcontroller – but not per implementation. The setting should not be overridden by each other

configuration is not available. This is a requirement on the dependencies in Ch 10 of the SWS. This shall ensure whether the set up is done by OS or

for OS TickTypeas well as for timing functions of SW FRT. Just different

whether OS will reuse a timer from a different module (e.g. GPT)

12 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

*Description:* Depending on the access to the timer register this results in different resolutions – this resolution must be known. *Rationale:* The combination of SRS\_Frt\_00021 and SRS\_Frt\_00020 define the settings

for which timer to be used and its rules. These rules are to be defined per microcontroller and HW timer respectively OS GlobalTimeTickType.

speed of 80MHz. In use case -C- (from Introduction chapter) a loop shall read cyclically the timer value and test a possibly faulty hardware. The maximum test interval is 500ns so the difference in between first and its consecutive readings is predefined (Pre-compile/Link/Post-build) as 40

Either Basic SW module as well as Application is provided in this way with

of different tick lengths in a way that ranges and resolutions are covered. These are supported with ticks representing different time quantaSee range definition in Table in chapter 2.1. The range shall be assumed to start with 0

speed of 40MHz and using a pre-scaler of 256. An access to the 16 bits of the register set register will provide ticks in the range 0 ... 420ms. Since intervals bigger than 420 ms cannot be covered an additional main-function counter shall be implemented for ranges from 0 … 2.6E3 s (1.8 days)

*Use Case:* The register TIM0 will provide one tick as 12,5 ns for a TC1766 running at a

**6.1.1.6 [SRS\_Frt\_00024] The SWFRT shall support different resolutions and** 

*Description:* The SWFRT shall support different resolutions and ranges. I.e. set up a set

*Use Case:* A PIT Register-set will provide one tick as 6.4 µs for a Star12 running at a

**6.1.1.7 [SRS\_Frt\_00025] Access methods to time information shall be provided** 

*Description:* Different timers, masks to timers might be needed. If so each access method

*Use Case:* There are accesses possible to a basic tick as well as an access to every nth

comparison; use instead unique approach with predefined test values

tick. Whereas n is dependent on the microcontroller (e.g. reading bits 8 … 24 of the respective counter only). If the access crosses the bit boundary of 16/32 or exceeds one clock cycle special care has to be put into consistency

*Rationale:* Avoid multiple conversions between tick –counting and SI unit based

*Dependencies:* SRS\_Frt\_00019, SRS\_Frt\_00020, SRS\_Frt\_00021, SRS\_Frt\_00022,

SRS\_Frt\_00023; SRS\_Frt\_00034

an abstracted time.

up to a maximum.

must be defined.

*Dependencies:* [SRS\_Frt\_00021], [SRS\_Frt\_00020]

*Supporting Material:* --

**ranges**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01904, RS\_BRF\_01856)

**for different users.**

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01904, RS\_BRF\_01856)

⌈

⌈

⌋( RS\_BRF\_01904, RS\_BRF\_01856)

13 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

**6.1.1.8 [SRS\_Frt\_00026] Set up Target Count Values: Time differences in SI** 

*Description:* Target Count Values are those against which the read timer value is

equivalent in ticks is stored in the ECU's memory. *Rationale:* Runtime shall be kept low: the margins against which timer differences are

*Use Case:* The offline calculated target count values may be of the any configuration

**6.1.1.9 [SRS\_Frt\_00028] Continuous Running Mode shall be ensured**

*Description:* The used HW timer may perform functionality with different purposes as well.

SRS\_Gpt\_12404: configure as continuous mode.

**6.1.2.1 [SRS\_Frt\_00029] An init function independent of whether any registers** 

*Description:* If MCU driver performs the initialization, SWFRT init function must be called

**need to be set or modified shall be available**

*Rationale:* Ensure timer and PLL is initialized.

This hardware shall be a free running hardware timer or reset timer,

after MCU driver init had been called. If GPT driver performs the initialization

SWFRT init function must be called after GPT driver had been called.

compared. The Target Count Values shall be configured in SI Units. The

tested shall be calculated at configuration time (instead of multiplying at

class. The Target Count Values are those constants which will be compared at runtime against the present value of the timer. This implies that range, resolution and valid timer interval must be respected for the compare instruction. Doing so the code reduces to compare instructions.

Values required by user modules are expressed in their XML. The automatic configuration editor for the SWFRT checks other modules for times and, when it finds then, uses knowledge of the timer's range and resolution to calculate the times in counter ticks. These values are then placed back in the user's XML so that the user's code generation has access to those values.

**units shall be calculated offline at configuration time.**

runtime).

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* SRS\_Frt\_00025

⌋( RS\_BRF\_01904, RS\_BRF\_01856)

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01904)

<span id="page-13-0"></span>**6.1.2 Initialisation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01904, RS\_BRF\_01096)

14 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

<span id="page-14-0"></span>**6.1.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**exceeded**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid *Description:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

**the of the timer's value.**

⌋(RS\_BRF\_01904)

⌋(RS\_BRF\_01904)

⌋( RS\_BRF\_01904)

⌈

⌈

⌈

⌈

**6.1.3.1 [SRS\_Frt\_00030] The read - out value shall start with Zero**

maximum to zero

within SWFRT

*Rationale:* Enable to define a standard interface

*Rationale:* Enable to define a standard interface

*Description:* The read - out value starts with Zero; even if HW counts down from

*Use Case:* e.g. hardware starts with 0xE000 and runs down to 0x100, due to some

**6.1.3.2 [SRS\_Frt\_00031] The SWFRT shall increment i.e. Consecutive read out values will increase – unless the defined range of the SWFRT was** 

*Description:* This means: invert the counter when the HW timer counts down; this means

**6.1.3.3 [SRS\_Frt\_00032] Wrap around shall work without software interaction.**

*Rationale:* Save runtime. Don't make time 'walk' i.e. Interrupt consumes time and thus adds time which is not tracked by the timer. *Use Case:* Hardware timer shall be configured to run continuously. There shall be no

0xFFFF without software interaction.

scaling factors needed, all adaptations to the read out value shall be done

further on: adjust any offsets which may be present when HW timer counts

action necessary to restart the timer. Wrap around shall load the restart value with support of HW:e.g. No additional free running timer is available. A CapCom Timer shall be shared. Its configuration is as follows: CapCom Timer starts at 0xFFFF, reload margin value is 0x3ff, reload value is 0xFFFF, counter is configured as down counter. After counting down to 0x3FF reload

from an margin down to zero or from an margin up to overflow

15 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

**6.1.3.4 [SRS\_Frt\_00033] There shall be a function to achieve an atomic read** 

*Description:* This function reads timer ticks. The conversion of timer ticks to time in SI

*Use Case:* The Timer value must be read consistent (even across byte boundaries or

32 bits if registers are read in the HW-defined order

**6.1.3.5 [SRS\_Frt\_00047] The SWFRT shall provide a "user" dependent API** 

*Description:* This function has a number of ticks as a parameter and converts its

*Use Case:* A) Peripheral devices need a start-up time before they may be

of this timer

/32bit-/64bit-registers:

**(function / macro) to convert ticks to time.**

nanoseconds). *Rationale:* Allow conversion to SI based time units.

**parameter) and the current timer value.**

time.

*Description:* The caller needs to provide the last read out value.

calculate the difference

*Rationale:* Avoid inconsistent access.

2

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01904, RS\_BRF\_01056)

⌋( RS\_BRF\_01904, RS\_BRF\_01056)

⌈

⌈

⌋( RS\_BRF\_01904,RS\_BRF\_01056)

units (seconds, milliseconds, microseconds, nanoseconds) is not included.

more than one clock cycle). This may involve protected access to 8bit-/16bit-

20th TIM6: 232th The registers will provide consistency even over more than

For example Tricore TC1766 offers a timer width of 56 bit. These 56 bits may be accessed by TIM0 ... TIM6 Registers. Whereas TIM0 reads ticks. TIM1 reads each 16th tick TIM2: 265th , TIM3: 4096th , TIM4: 65536th TIM5:

parameter to time in SI units(seconds, milliseconds, microseconds,

accessed. This start-up time is specified in the HW description. A timeout [in SI Units] needs to be implemented to avoid reading to non valid data. This timeout needs to be mapped a) to a hw timer which could cope with the interval b) to a value which gives the ticks

(STMIN). They need to be set as a measure interval which may be 100µs up to 900µ (9 values) and a second measure interval of 1 ... 127 ms (126 values). These 135 values are to be calculated offline

B) Diagnostics communication requires variable inter-frame times

based on the available timers and cyclic main functions.

16 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

**6.1.3.6 [SRS\_Frt\_00034] The module shall provide functionality to calculate the ticks elapsed between a previously stored value (passed as a** 

*Rationale:* Support different levels of functionality respectively code size and execution

*Use Case:* Read the present timer value and use time from function in parameter to

<span id="page-16-0"></span>**6.1.4 Shutdown Operation**

*Type:* Valid *Description:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-16-1"></span>**6.1.5 Fault Operation**

There are no specific requirements.

<span id="page-16-3"></span>**6.2.1 Timing Requirements**

<span id="page-16-4"></span>**6.2.2 Resource Usage**

*Type:* valid

*Dependencies:* --

⌈

<span id="page-16-2"></span>**6.2 Non-Functional Requirements**

There are no specific timing requirements

⌋( RS\_BRF\_01904, RS\_BRF\_01096)

**II' and 'Power Off' of the ECU.**

*Rationale:* PLL might be not available/ reduced etc

settings.

⌋( RS\_BRF\_01904, RS\_BRF\_01104,RS\_BRF\_01096)

enabled.

*Rationale:* Enable the sharing of timers

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌈

⌈

**6.1.4.1 [SRS\_Frt\_00041] There shall be no shutdown of SWFRT.**

*Rationale:* There is nothing to shut down; not all timers can be stopped.

**6.1.4.2 [SRS\_Frt\_00048] SW FRT functionality shall be guaranteed after its Init** 

*Description:* The functionality will return undefined results in the above states of ECU, therefore it shall not be used in these states.

*Use Case:* Do NOT use this functionality when there is the risk of unknown timer

**function and is not available in 'SLEEP', 'Wakeup I', 'StartUP I', 'Go OFF** 

17 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

*Description:* Allow more than one module to use the same timer. If the other modules

*Use Case:* If a PWM works with a frequency which is in the range of the SWFRT requirements this timer shall be offered for use.

requirements are in similar range the reuse of their configuration shall be

**6.2.2.1 [SRS\_Frt\_00044] The SWFRT shall not block timers for usage.**

*Supporting Material:* --

⌋( RS\_BRF\_01904, RS\_BRF\_01048)

18 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -

<span id="page-18-0"></span>**7 Referenced AUTOSAR documents**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[1] Layered Software Architecture

AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_SWS\_GPTDriver.pdf

[4] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

[5] Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf

[3] Specification of GPT Driver

[2] Glossary

19 of 19 Document ID 211: AUTOSAR\_SRS\_FreeRunningTimer - AUTOSAR confidential -