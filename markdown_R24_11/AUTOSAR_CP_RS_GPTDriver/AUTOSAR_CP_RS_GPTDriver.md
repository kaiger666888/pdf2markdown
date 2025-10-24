**Document Title** Requirements on GPT Driver

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

published

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 187

4

• Editorial changes

• Editorial changes

• Editorial changes

functionality added

• BSW12460 removed

• Legal disclaimer revised

• Legal disclaimer revised

• Legal disclaimer revised

• Advice for users revised

• Requirements added:

[\[SRS\\_Gpt\\_13603\]](#page-18-1)

V1.0.0

2 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

• Revision information revised

Timer requirementss

• New RS feature linked to GPT Predef

• Requirements for GPT Predef Timer

• Document meta information extended

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents for Release 2.0

[\[SRS\\_Gpt\\_13601\]](#page-17-0), [\[SRS\\_Gpt\\_13602\]](#page-18-0),

• Initial release as a part of the SRS SPAL

• Small layout adaptations made

• Requirements tracing reworked

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

2011-12-22 4.0.3

2010-09-30 3.1.5

2008-08-13 3.1.1

2007-12-21 3.0.1

2007-01-24 2.1.15

2006-05-16 2.0

2005-05-31 1.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 How to read this document](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[5 Requirements Tracing](#page-21-0) 22

[6 References](#page-22-0) 23

[A Change history of AUTOSAR traceable items](#page-23-0) 24

4 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

[lease R24-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.1.1 Added Requirements in R24-11](#page-23-2) . . . . . . . . . . . . . . . . . 24 [A.1.2 Changed Requirements in R24-11](#page-23-3) . . . . . . . . . . . . . . . . 24

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-23-1)

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Functional Requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 General](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1.1 \[SRS\\_Gpt\\_12328\]](#page-10-2) . . . . . . . . . . . . . . . . . . . . 11 [4.2.1.2 \[SRS\\_Gpt\\_13604\]](#page-10-3) . . . . . . . . . . . . . . . . . . . . 11 [4.2.1.3 \[SRS\\_Gpt\\_13605\]](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [4.2.2 Configuration](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.2.1 \[SRS\\_Gpt\\_12404\]](#page-12-1) . . . . . . . . . . . . . . . . . . . . 13 [4.2.2.2 \[SRS\\_Gpt\\_12114\]](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [4.2.2.3 \[SRS\\_Gpt\\_13606\]](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [4.2.3 Initialization](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.3.1 \[SRS\\_Gpt\\_12116\]](#page-14-1) . . . . . . . . . . . . . . . . . . . . 15 [4.2.4 Normal Operation](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.4.1 \[SRS\\_Gpt\\_12117\]](#page-14-3) . . . . . . . . . . . . . . . . . . . . 15 [4.2.4.2 \[SRS\\_Gpt\\_12128\]](#page-15-0) . . . . . . . . . . . . . . . . . . . . 16 [4.2.4.3 \[SRS\\_Gpt\\_12119\]](#page-15-1) . . . . . . . . . . . . . . . . . . . . 16 [4.2.4.4 \[SRS\\_Gpt\\_12120\]](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [4.2.4.5 \[SRS\\_Gpt\\_12121\]](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [4.2.4.6 \[SRS\\_Gpt\\_12122\]](#page-17-1) . . . . . . . . . . . . . . . . . . . . 18 [4.2.4.7 \[SRS\\_Gpt\\_13601\]](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [4.2.4.8 \[SRS\\_Gpt\\_13602\]](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [4.2.4.9 \[SRS\\_Gpt\\_13603\]](#page-18-3) . . . . . . . . . . . . . . . . . . . . 19 [4.2.4.10 \[SRS\\_Gpt\\_13607\]](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [4.2.4.11 \[SRS\\_Gpt\\_13608\]](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20 [4.2.5 Fault Operation](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.3 Non-Functional Requirements \(Qualities\)](#page-20-1) . . . . . . . . . . . . . . . . . . 21

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[A.1.3 Deleted Requirements in R24-11](#page-23-4) . . . . . . . . . . . . . . . . . 24

[lease R23-11](#page-23-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.2.1 Added Requirements in R23-11](#page-23-6) . . . . . . . . . . . . . . . . . 24 [A.2.2 Changed Requirements in R23-11](#page-23-7) . . . . . . . . . . . . . . . . 24 [A.2.3 Deleted Requirements in R23-11](#page-23-8) . . . . . . . . . . . . . . . . . 24

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-23-5)

5 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

<span id="page-5-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

This document specifies requirements on the module GPT Driver.

First scope for specification of requirements on basic software modules is systems, which are not safety relevant. For this reason safety requirements are assigned to

6 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

<span id="page-6-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

<span id="page-6-1"></span>**2.1 Document Conventions**

document are to be interpreted as follows.

([\[1\]](#page-22-1)).

Traceability ([\[1\]](#page-22-1)).

force of these words.

the specification.

different course.

this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular market-

7 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling...)

8 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

another vendor may omit the same item.

<span id="page-7-0"></span>**2.2 Requirements structure**

**Functional Requirements:**

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

**Non-Functional Requirements:**

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialization

the following headlines (where applicable):

provides.)

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-22-2).

**Acronym: Description:** CS Chip select

DIO Digital Input Output ECU Electric Control Unit EOL End Of Line

ICU Input Capture Unit

MCU Microcontroller Unit MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

SFR Special Function Register RTE Runtime environment WP Work Package

UNINIT Uninitialized (= not initialized)

**Abbreviation: Description:** STD Standard REQ Requirement

to be known.

MCAL Microconroller Abstraction Layer

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

SPAL The name of this working group (Standard Peripheral Abstraction Layer)

**Table 3.1: Acronyms used in the scope of this Document**

**Table 3.2: Abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

9 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

The glossary below includes acronyms and abbreviations relevant to GPT driver that

MAL Old name of Microconroller Abstraction Layer (replaced by MCAL because 'MAL' is a french term meaning 'bad')

Often used in the term 'EOL Programming' or 'EOL Configuration'

<span id="page-9-0"></span>**4 Requirements Specification**

• Starting and stopping hardware timers

• Controlling time triggered interrupt notifications

An example of a typical period time range is 50µs ... 5 ms.

• Controlling time triggered wakeup interrupts

<span id="page-9-1"></span>**4.1 Functional Overview**

• Getting timer values

has too much overhead.

ification.

This chapter describes all requirements driving the work to define the GPT driver spec-

The GPT driver is part of the microcontroller abstraction layer (MCAL). It initializes and

The GPT driver is able to provide exact and short-term timings. The one-shot or continuous interrupt notifications of the GPT driver can be used where the OS Alarm service

Some free running up counters - so-called GPT Predef Timers - are defined. These timers have predefined tick durations and predefined number of bits (physical time units

10 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

and ranges). The GPT Predef Timers are used by the Time Service module.

controls the internal General Purpose Timer(s) (GPT) of the microcontroller.

The GPT driver provides services and configuration parameters for

<span id="page-10-0"></span>**4.2 Functional Requirements**

**which are related to GPT timer channels**

software.

–

<span id="page-10-3"></span>**4.2.1.2 [SRS\_Gpt\_13604]**

**so-called GPT Predef Timers**

module.

waiting

–

*Upstream requirements:* [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

related to GPT timer channels.

*Dependencies:* [SRS\_BSW\_00343] Specification and configuration of time

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

*Dependencies:* [SRS\_BSW\_00343] Specification and configuration of time

<span id="page-10-5"></span>**[SRS\_Gpt\_12328] The GPT driver shall use the time unit ticks for all API services**

*Description:* The GPT driver shall use the time unit ticks for all API services which are

*Rationale:* Conversions between physical time unit and ticks shall be part of the user

<span id="page-10-4"></span>**[SRS\_Gpt\_13604] The GPT driver shall support special free running up counters,**

*Rationale:* The GPT driver shall provide the hardware time bases for the Time Service

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

11 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

The GPT driver shall support free running up counters (GPT Predef Timers) with predefined tick durations and predefined number of bits (physical time units and ranges). The functionality of the GPT Predef Timers shall be separated from the functionality relating to GPT timer channels.

<span id="page-10-1"></span>**4.2.1 General**

*Use Case:* –

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

<span id="page-10-2"></span>**4.2.1.1 [SRS\_Gpt\_12328]**

<span id="page-11-0"></span>**4.2.1.3 [SRS\_Gpt\_13605]**

driver:

waiting

–

• Timer 1µs 16bit • Timer 1µs 24bit • Timer 1µs 32bit • Timer 100µs 32bit

1µs: high resolution timer.

**the GPT driver**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

d

<span id="page-11-1"></span>**[SRS\_Gpt\_13605] Different types of GPT Predef Timers shall be supported by**

The following types of GPT Predef Timers shall be supported by the GPT

100µs32bit timer: covers automotive use cases (time span 4.9 days)

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

16bit timer: To support 16bit hardware timers. 24bit timer: To support 24bit hardware timers. 32bit timer: To support 32bit hardware timers.

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

12 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

<span id="page-12-0"></span>**4.2.2 Configuration**

<span id="page-12-1"></span>**4.2.2.1 [SRS\_Gpt\_12404]**

**channel shall be available**

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

restarted automatically

*Rationale:* Provision of guaranteed minimum delay time or guaranteed frequency.

without the need of restarting the timer.

BMW Specification MCAL V1.0a, REQ MAL30.1.5

channel:

stopped

One-shot mode:

Continuous mode:

early.

<span id="page-12-2"></span>**[SRS\_Gpt\_12404] Configuration of one-shot/continuous mode for each timer**

The GPT Driver shall allow the following static configuration for each timer

• One-Shot mode: After the timer has reached its end value, the timer is

• Continuous mode: After the timer has reached it's end value, the timer is

Stepper motor control, where coil driver pulses must have a defined minimum duration. The timer is restarted after the output signal is set. Even if one output pulse is delayed (e.g. by interrupt disabling), the next pulse does not occur too

ADC conversion triggering. The ADC is triggered continuously at a fixed rate

Input signal sampling. An input signal is sampled at a fixed rate.

13 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

<span id="page-13-0"></span>**4.2.2.2 [SRS\_Gpt\_12114]**

*Dependencies:* –

<span id="page-13-1"></span>**4.2.2.3 [SRS\_Gpt\_13606]**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

d

c

d

c

**can use different clock sources**

–

**which GPT Predef Timers are enabled**

reasons.

–

Timers are enabled.

*Use Case:* Hardware does not support a GPT Predef Timer

<span id="page-13-2"></span>**[SRS\_Gpt\_12114] Each timer channel shall be configured in a way that the timer**

*Description:* The GPT driver shall make it possible to configure statically each timer channel

<span id="page-13-3"></span>**[SRS\_Gpt\_13606] The GPT driver shall make it possible to configure statically**

*Description:* The GPT driver shall make it possible to configure statically which GPT Predef

14 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

*Rationale:* To disable GPT Predef Timers if timers can not be supported by hardware

in a way that the timer can use different clock sources if provided by hardware.

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

*Use Case:* The clock source is different in normal and power save mode.

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

*Rationale:* To provide general purpose functionality

<span id="page-14-0"></span>**4.2.3 Initialization**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-14-2"></span>**4.2.4 Normal Operation**

<span id="page-14-3"></span>**4.2.4.1 [SRS\_Gpt\_12117]**

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

–

<span id="page-14-1"></span>**4.2.3.1 [SRS\_Gpt\_12116]**

**timer channels to their power on reset state**

<span id="page-14-4"></span>**[SRS\_Gpt\_12116] The GPT Driver shall provide the functionality to deinitialize**

*Description:* The GPT Driver shall provide the functionality to deinitialize timer channels to

initialization after power on reset or after a mode change.

<span id="page-14-5"></span>**[SRS\_Gpt\_12117] The GPT Driver shall provide a synchronous service for read-**

*Description:* The GPT Driver shall provide a synchronous service for reading the current

15 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

necessary to initialize the timer module with valid prescaler values.

*Use Case:* After changing internal clock frequency for power save modes it might be

It is necessary to reset all hardware registers to the same state before a valid initialization can be done. Otherwise the code for the initialization is different for

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

their power on reset state.

**ing the current timer value of each timer channel**

*Use Case:* Some signals need a time stamp.

–

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

timer value of each timer channel.

<span id="page-15-0"></span>**4.2.4.2 [SRS\_Gpt\_12128]**

**specific parameters**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

d

c

d

c

<span id="page-15-3"></span>**[SRS\_Gpt\_12128] The GPT driver shall provide a service for starting a timer with**

• time period (number of ticks after the notification shall occur)

<span id="page-15-2"></span>**[SRS\_Gpt\_12119] The GPT driver shall provide the service for stopping each**

*Description:* The GPT driver shall provide the service for stopping each channel of the timer.

*Use Case:* The timer has to be stopped before validinitialization or change of its value to

16 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

avoid unwanted activities bound to timer values.

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

*Rationale:* Without control the timer runs as long as power is supplied.

The GPT driver shall provide a service for starting a timer with the following

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

parameters: • timer channel

*Rationale:* Basic functionality.

–

<span id="page-15-1"></span>**4.2.4.3 [SRS\_Gpt\_12119]**

**channel of the timer**

*Dependencies:* –

–

*Supporting Material:*

<span id="page-16-0"></span>**4.2.4.4 [SRS\_Gpt\_12120]**

d

c

d

c

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting Material:*

**called when the time period has elapsed**

channel. *Rationale:* A timer is normally connected

passed.

*Dependencies:* [SRS\_Gpt\_12128] Start timer

–

<span id="page-16-1"></span>**4.2.4.5 [SRS\_Gpt\_12121]**

<span id="page-16-3"></span>**[SRS\_Gpt\_12120] The GPT Driver shall provide a notification per channel that is**

2. To synchronize another action from a user function

<span id="page-16-2"></span>**[SRS\_Gpt\_12121] The GPT Driver shall provide the functionality to enable the**

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00400,](#page-21-4) [RS\\_Main\\_00435](#page-21-2)

*Description:* The GPT Driver shall provide the functionality to enable the call of a notification

17 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

When the timer rolls over. Roll over means that the timer reaches its maximum value and starts from zero or that it reaches a predefined value and starts from

**call of a notification function per channel during the runtime**

function per channel during the runtime.

*Rationale:* A notification function has to be declared explicitly.

zero.

–

The GPT Driver shall provide a notification per channel that is called when the time period has elapsed. This callback shall be statically configurable per

1. A functionality needs the information that a certain amount of time has

*Upstream requirements:* [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00400,](#page-21-4) [RS\\_Main\\_00435](#page-21-2)

<span id="page-17-1"></span>**4.2.4.6 [SRS\_Gpt\_12122]**

*Dependencies:* –

<span id="page-17-2"></span>**4.2.4.7 [SRS\_Gpt\_13601]**

–

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-17-3"></span>**[SRS\_Gpt\_12122] The GPT Driver shall provide the functionality to disable the**

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00400,](#page-21-4) [RS\\_Main\\_00435](#page-21-2)

*Description:* The GPT Driver shall provide the functionality to disable the call of a notification

*Rationale:* Without disabling the notification would be active as long as the timer is active.

<span id="page-17-0"></span>**[SRS\_Gpt\_13601] The GPT Driver shall be capable of performing wakeup events,**

This feature shall only be available, if supported by hardware

*Use Case:* Flashing LED. The ECU is put in sleep mode in the time between the flashes and woken up, when the LED should be turned on again.

18 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

The GPT Driver shall be capable of performing wakeup events, whenever a

**call of a notification function per channel during the runtime**

function per channel during the runtime.

*Use Case:* When the timer rolls over. (see enable notification)

**whenever a predefined wakeup period has expired**

*Rationale:* Reducing power consumption

–

*Upstream requirements:* [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435,](#page-21-2) [RS\\_Main\\_00460](#page-21-5)

predefined wakeup period has expired.

<span id="page-18-2"></span>**4.2.4.8 [SRS\_Gpt\_13602]**

d

c

*Description:*

*Supporting Material:*

**up mode**

*Description:*

*Use Case:*

d

*Use Case:* –

**the wake-up capability of single timer channels**

notifications.

–

<span id="page-18-3"></span>**4.2.4.9 [SRS\_Gpt\_13603]**

*Dependencies:* [SRS\_Gpt\_13601] Wakeup functionality

[RS\\_Main\\_00460](#page-21-5)

• Normal mode (mandatory)

notifications, are available.

wake-up events can be lost.

• Wake-up mode

wake-up.

capability of single timer channels.

<span id="page-18-0"></span>**[SRS\_Gpt\_13602] The GPT driver shall provide a service for enabling / disabling**

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00400,](#page-21-4) [RS\\_Main\\_00435](#page-21-2)

The GPT driver shall provide a service for enabling / disabling the wake-up

Related notifications for this channel shall be enabled / disabled.

*Rationale:* Controlling the wake-up conditions of a MCU needs to enable or disable the

<span id="page-18-1"></span>**[SRS\_Gpt\_13603] The GPT driver shall provide a service for selecting the Wake-**

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00400,](#page-21-4) [RS\\_Main\\_00435,](#page-21-2)

In normal mode all notifications are available as configured.

power mode state (e.g. idle, halt) of the MCU if the event occurs.

*Rationale:* Allow enabling / disabling of all notifications which are not required for the ECU

5

19 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

The GPT driver shall provide a service for selecting the Wake-up mode:

In Wake-up mode only those notifications, which cause wake-up capable

All other notifications are disabled and must not lead to an exit of the reduced

During entry in the reduced power mode of an ECU all notifications of the MCU shall be disabled without disabling the wake-up sources in between. Otherwise

4

<span id="page-19-2"></span>**[SRS\_Gpt\_13607] The GPT Predef Timers shall be started/stopped automatically**

*Description:* The GPT Predef Timers shall be started/stopped automatically by the GPT

*Rationale:* To ensure that all enabled GPT Predef Timers run whenever possible (after initialization/deinitialization, after entering normal/sleep mode).

<span id="page-19-3"></span>**[SRS\_Gpt\_13608] The GPT driver shall provide a synchronous service for read-**

*Description:* The GPT driver shall provide a synchronous service for reading the current

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

5

20 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

*Use Case:* Avoiding start of GPT Predef Timers by upper layer module

**ing the current timer value of each GPT Predef Timer**

*Upstream requirements:* [RS\\_Main\\_00100,](#page-21-3) [RS\\_Main\\_00130,](#page-21-1) [RS\\_Main\\_00435](#page-21-2)

timer value of each GPT Predef Timer.

*Dependencies:* [SRS\_Gpt\_13601] Wakeup functionality

–

driver.

–

*Rationale:* To get the timer values.

*Dependencies:* –

waiting

<span id="page-19-1"></span>**4.2.4.11 [SRS\_Gpt\_13608]**

<span id="page-19-0"></span>**4.2.4.10 [SRS\_Gpt\_13607]**

**by the GPT driver**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c

d

c

d

4

21 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

*Supporting Material:*

<span id="page-20-0"></span>**4.2.5 Fault Operation**

c

None

No content.

–

<span id="page-20-1"></span>**4.3 Non-Functional Requirements (Qualities)**

[\[SRS\\_Gpt\\_12114\]](#page-13-2) [\[SRS\\_Gpt\\_12116\]](#page-14-4) [\[SRS\\_Gpt\\_12117\]](#page-14-5) [\[SRS\\_Gpt\\_12119\]](#page-15-2) [\[SRS\\_Gpt\\_12121\]](#page-16-2) [\[SRS\\_Gpt\\_12122\]](#page-17-3) [\[SRS\\_Gpt\\_12128\]](#page-15-3) [\[SRS\\_Gpt\\_13602\]](#page-18-0) [\[SRS\\_Gpt\\_13603\]](#page-18-1) [\[SRS\\_Gpt\\_13604\]](#page-10-4) [\[SRS\\_Gpt\\_13605\]](#page-11-1) [\[SRS\\_Gpt\\_13606\]](#page-13-3) [\[SRS\\_Gpt\\_13607\]](#page-19-2) [\[SRS\\_Gpt\\_13608\]](#page-19-3)

[\[SRS\\_Gpt\\_12117\]](#page-14-5) [\[SRS\\_Gpt\\_12119\]](#page-15-2) [\[SRS\\_Gpt\\_12120\]](#page-16-3) [\[SRS\\_Gpt\\_12121\]](#page-16-2) [\[SRS\\_Gpt\\_12122\]](#page-17-3) [\[SRS\\_Gpt\\_12128\]](#page-15-3) [\[SRS\\_Gpt\\_12328\]](#page-10-5) [\[SRS\\_Gpt\\_12404\]](#page-12-2) [\[SRS\\_Gpt\\_13601\]](#page-17-0) [\[SRS\\_Gpt\\_13602\]](#page-18-0) [\[SRS\\_Gpt\\_13603\]](#page-18-1) [\[SRS\\_Gpt\\_13604\]](#page-10-4) [\[SRS\\_Gpt\\_13605\]](#page-11-1) [\[SRS\\_Gpt\\_13606\]](#page-13-3) [\[SRS\\_Gpt\\_13607\]](#page-19-2) [\[SRS\\_Gpt\\_13608\]](#page-19-3)

[\[SRS\\_Gpt\\_12120\]](#page-16-3) [\[SRS\\_Gpt\\_12121\]](#page-16-2) [\[SRS\\_Gpt\\_12122\]](#page-17-3) [\[SRS\\_Gpt\\_13602\]](#page-18-0)

[\[SRS\\_Gpt\\_12114\]](#page-13-2) [\[SRS\\_Gpt\\_12116\]](#page-14-4) [\[SRS\\_Gpt\\_12117\]](#page-14-5) [\[SRS\\_Gpt\\_12119\]](#page-15-2) [\[SRS\\_Gpt\\_12120\]](#page-16-3) [\[SRS\\_Gpt\\_12121\]](#page-16-2) [\[SRS\\_Gpt\\_12122\]](#page-17-3) [\[SRS\\_Gpt\\_12128\]](#page-15-3) [\[SRS\\_Gpt\\_12328\]](#page-10-5) [\[SRS\\_Gpt\\_12404\]](#page-12-2) [\[SRS\\_Gpt\\_13601\]](#page-17-0) [\[SRS\\_Gpt\\_13602\]](#page-18-0) [\[SRS\\_Gpt\\_13603\]](#page-18-1) [\[SRS\\_Gpt\\_13604\]](#page-10-4) [\[SRS\\_Gpt\\_13605\]](#page-11-1) [\[SRS\\_Gpt\\_13606\]](#page-13-3) [\[SRS\\_Gpt\\_13607\]](#page-19-2) [\[SRS\\_Gpt\\_13608\]](#page-19-3)

[\[SRS\\_Gpt\\_13601\]](#page-17-0) [\[SRS\\_Gpt\\_13603\]](#page-18-1)

[\[SRS\\_Gpt\\_13603\]](#page-18-1)

<span id="page-21-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-21-3"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

<span id="page-21-4"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered

<span id="page-21-2"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

<span id="page-21-5"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

to organize mode management on Application, ECU and System level

**Table 5.1: Requirements Tracing**

22 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

software architecture

of these.

The following table references the features specified in [\[3\]](#page-22-3) and links to the fulfillments

<span id="page-21-1"></span>**[RS\_Main\_00130]** Hardware Abstraction Layer [\[SRS\\_Gpt\\_12114\]](#page-13-2) [\[SRS\\_Gpt\\_12116\]](#page-14-4)

<span id="page-22-0"></span>**6 References**

<span id="page-22-2"></span>[2] Glossary

<span id="page-22-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-22-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

23 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver

<span id="page-23-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**TOSAR Release R24-11**

<span id="page-23-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-23-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-23-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-23-8"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-23-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-23-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-23-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-23-5"></span>**A.2 Traceable item history of this document according to AU-**

24 of 24 Document ID 187: AUTOSAR\_CP\_RS\_GPTDriver