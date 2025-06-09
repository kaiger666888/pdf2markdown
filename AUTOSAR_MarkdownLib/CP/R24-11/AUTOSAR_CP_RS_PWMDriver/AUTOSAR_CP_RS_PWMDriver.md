**Document Title** Requirements on PWM Driver

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

published

• Changed Document Status from Final to

• Added requirements tracing section

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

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

5

1 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

**Document Identification No** 113

4

• Editorial changes

• Editorial changes

• Editorial changes

degradation concept

• Legal disclaimer revised

• Legal disclaimer revised

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

SW

module

V1.0.0

2 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

• Added requirements to support ECU

• Added links to new features document

• Document meta information extended

Frequency of PWM channel groups" to support independent PWM frequencies

• Synchronized duty cycle description with

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents for Release 2.0.

• Modification of configuration of the

• Initial release as a part of the SRS SPAL

• Small layout adaptations made

• Modified "[\[SRS\\_Pwm\\_12379\]](#page-11-0)

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[5 Requirements Tracing](#page-19-0) 20

[6 References](#page-20-0) 21

4 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 General](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Configuration](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.3 Initialization](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.4 Normal Operation](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 Non-Functional Requirements \(Qualities\)](#page-18-0) . . . . . . . . . . . . . . . . . . 19

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

**Constraints**

priority.

This document specifies requirements on the module PWM Driver.

First scope for specification of requirements on basic software module is systems which are not safety relevant. For this reason safety requirements are assigned to medium

5 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

6 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[1\]](#page-20-1)).

Traceability ([\[1\]](#page-20-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

provides.)

<span id="page-6-0"></span>**2.2 Requirements structure**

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

• Initialisation

the following headlines (where applicable):

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-20-2).

MCAL Microcontroller Abstraction Layer

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

UNINIT Uninitialized (= not initialized)

As this is a document from professionals for professionals, all other terms are expected

8 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

MCU Microcontroller Unit MISO Master Input Slave Output MMU Memory Management Unit MOSI Master Output Slave Input

NMI Non Maskable Interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

SPAL The name of this working group SFR Special Function Register RTE RunTime Environment

*Abbreviation: Description:* STD Standard REQ Requirement

to be known.

**Acronym: Description:** CS Chip Select DIO Digital Input Output ECU Electric Control Unit DMA Direct Memory Access ICU Input Capture Unit

The glossary below includes acronyms and abbreviations relevant to SRS PWM Driver

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is a french term meaning 'bad')

<span id="page-8-0"></span>**4 Requirements Specification**

within this specification and is left up to the implementation.

<span id="page-8-1"></span>**4.1 Functional Overview**

Basic Software module Pwm driver.

<span id="page-8-2"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01992](#page-19-1)

–

• 0 = 0%

• 0x8000 = 100%

implemented efficiently.

Source code example:

*Dependencies:* [\[SRS\\_Pwm\\_12383\]](#page-9-1) Resolution of duty cycle

represented with a 16 bit value.

RelativeDutyCycle) >> 15;

<span id="page-8-3"></span>**4.2.1 General**

*Description:*

*Use Case:*

*Supporting Material:*

c

d

This chapter describes all requirements driving the work to define the PWM Driver.

This specification specifies the functionality, API and the configuration of the AUTOSAR

Each PWM channel is linked to a hardware PWM which belongs to the microcontroller. The type of the PWM signal ( for example center Align, left Align, Etc.. ) is not defined

The driver provides services for initialization and control of the microcontroller internal PWM stage (pulse width modulation). The PWM module generates pulses with variable

<span id="page-8-4"></span>**[SRS\_Pwm\_12459] The PWM Driver shall provide a scaling scheme for duty cycle**

*Rationale:* The value 0x8000 (32768) is chosen because the following calculation can be

9 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

The PWM Driver shall provide the following scaling scheme for duty cycle:

0x8000 gives the highest resolution while allowing 100% duty cycle to be

AbsoluteDutyCycle = ((uint32)AbsolutePeriodTime \*

pulse width. It allows the selection of the duty cycle and the signal period time.

<span id="page-9-1"></span>**[SRS\_Pwm\_12383] The PWM driver shall provide a 16 bit interface to set the duty**

*Dependencies:* The duty cycle is always the active level of the signal (High or low, depends on

<span id="page-9-2"></span>**[SRS\_Pwm\_12375] The PWM Driver shall allow the module wide configuration of**

10 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

The PWM Driver shall allow the module wide configuration of the following

*Description:* The PWM driver shall provide a 16 bit interface to set the duty cycle.

idle level configuration, see [\[SRS\\_Pwm\\_12293\]](#page-10-0))

**cycle**

*Rationale:* – *Use Case:* –

<span id="page-9-0"></span>**4.2.2 Configuration**

**the numbers of PWM channels**

*Upstream requirements:* [RS\\_BRF\\_01856](#page-19-2)

*Rationale:* Basic configuration

–

parameters:

• Number of PWM channels

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01992](#page-19-1)

–

<span id="page-10-0"></span>**[SRS\_Pwm\_12293] The PWM driver shall allow the static configuration of PWM**

The PWM driver shall allow the static configuration of the following options for

**channel properties**

*Description:*

*Supporting Material:*

c

d

d

*Upstream requirements:* [RS\\_BRF\\_01856](#page-19-2)

each PWM channel. Mandatory parameters: • assigned HW channel • default value for period • default value for duty cycle

• Polarity (high or low)

• Type of Channel: **–** Fixed Period

**–** Variable Period

• channel phase shift

*Use Case:* Channel phase shift: to avoid EMC problems *Dependencies:* [\[SRS\\_Pwm\\_12383\]](#page-9-1) [\[SRS\\_Pwm\\_12459\]](#page-8-4)

*Rationale:* Basic channel configuration.

–

*Upstream requirements:* [RS\\_BRF\\_02200](#page-19-3)

**edges of the PWM-signal**

*Rationale:* –

*Use Case:*

• idle state (duty cycle = 0%) high or low

**–** Fixed Period, shifted (if supported by hardware)

Optional parameters (if supported by hardware):

• microcontroller specific channel properties

<span id="page-10-1"></span>**[SRS\_Pwm\_12378] The PWM driver shall be able to assign notification to each**

PWM-signal. This notification shall be statically configurable.

5

11 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

*Description:* The PWM driver shall be able to assign notification to each edges of the

• PWM edge triggered ADC conversions

• PWM signal diagnosis

*Dependencies:* [\[SRS\\_Pwm\\_12299\]](#page-16-0) [\[SRS\\_Pwm\\_12293\]](#page-10-0)

• Reference channel for phase shift

4

<span id="page-11-0"></span>**[SRS\_Pwm\_12379] All PWM Channels which work with the same MCU Timer**

*Description:* All PWM Channels which work with the same MCU Timer shall have either the

<span id="page-11-1"></span>**[SRS\_Pwm\_12389] The PWM driver shall allow only static configuration of the**

*Description:* The PWM driver shall allow only static configuration of the frequency for some

*Use Case:* The frequency of some PWM channels shall not be changeable during runtime

12 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

*Dependencies:* [\[SRS\\_Pwm\\_12293\]](#page-10-0) configuration of the Type of channel.

Depending on the microcontroller hardware it can be possible that not every PWM channel has it's own timer. In this case the PWM channels have to share one timer. The frequencies of the PWM channels have to be either the same or independent from the HW timer frequency. The configuration has to take this

**shall have either the same frequency or independent frequencies**

same frequency or independent frequencies.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Rationale:* –

*Supporting Material:*

c

d

c

d

c

–

*Upstream requirements:* [RS\\_BRF\\_01008](#page-19-4)

into account.

–

**frequency for some PWM channels** *Upstream requirements:* [RS\\_BRF\\_01856](#page-19-2)

–

PWM channels.

<span id="page-12-1"></span>**[SRS\_Pwm\_12380] By initializing the PWM driver, all PWM-channels shall be**

<span id="page-12-2"></span>**[SRS\_Pwm\_12381] By de-initializing the PWM driver, all PWM-channels shall be**

*Description:* By de-initializing the PWM driver, all PWM-channels shall be stopped.The state

13 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

of the PWM outputs shall be configurable.

*Dependencies:* [\[SRS\\_Pwm\\_12293\]](#page-10-0) Configuration of PWM channel properties

*Upstream requirements:* [RS\\_BRF\\_01136,](#page-19-5) [RS\\_BRF\\_01096](#page-19-6)

*Description:* By initializing the PWM driver, all PWM-channels are started.

<span id="page-12-0"></span>**4.2.3 Initialization**

*Rationale:* – *Use Case:* – *Dependencies:* –

*Rationale:* – *Use Case:* –

*Supporting Material:*

–

*Upstream requirements:* [RS\\_BRF\\_01096](#page-19-6)

–

*Supporting Material:*

**started**

d

c

**stop**

d

c

<span id="page-13-0"></span>**4.2.4 Normal Operation**

**cycle of a selected channel**

d

c

d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

*Use Case:* –

*Upstream requirements:* [RS\\_BRF\\_01136](#page-19-5)

*Rationale:* Basic functionality.

–

**update the duty cycle of a PWM signal** *Upstream requirements:* [RS\\_BRF\\_01136](#page-19-5)

–

<span id="page-13-1"></span>**[SRS\_Pwm\_12295] The PWM driver shall provide a service for setting the duty**

<span id="page-13-2"></span>**[SRS\_Pwm\_12382] The PWM Driver shall wait to the end of the signal period to**

*Description:* The PWM Driver shall wait to the end of the signal period to update the duty cycle of a PWM signal. This feature shall be configurable.

14 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

Duty cycle changes during a period can lead to undesired artefacts on the output signal (insertion of one pulse that is too short/too long). I know this as "buffered/unbuffered PWM output operation" (Freescale HC08). Buffered operation (which avoids those dirt effects) requires 2 registers instead of one.

Duty cycle not validduring a period.

channel. The parameters shall be

Polarity level, no spikes allowed)

• PWM channel

*Dependencies:* [\[SRS\\_Pwm\\_12459\]](#page-8-4) [\[SRS\\_Pwm\\_12383\]](#page-9-1)

The PWM driver shall provide a service for setting the duty cycle of a selected

• PWM duty cycle (range: 0..100%; 0% = Inverted polarity level, 100% =

<span id="page-14-0"></span>**[SRS\_Pwm\_12358] The PWM driver shall be capable to set the output of selected**

*Description:* The PWM driver shall be capable to set the output of selected channel to a

<span id="page-14-1"></span>**[SRS\_Pwm\_12385] The PWM driver shall provide a service to get the state of a**

*Description:* The PWM driver shall provide a service to get the state of a PWM channel

15 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

(high or low) if supported by hardware. *Rationale:* Allow to read back the state of the PWM for diagnosis.

Explanation of Hella on 17.02.2005:

Diagnostic of low frequency PWM outputs. Edge detection using polling when modulating

The duty cycle is reduced step wise within a slope. After having reached the target brake duty cycle value (e.g. 35 %), the MOSFET is switched off by

A power stage is connected to a PWM output pin. The diagnosis output of the power stage is connected to an ADC input pin. The evaluation of the diagnosis output shall be started after the requested level appears on the PWM output

Brake slope of an MOSFET controlled DC motor:

setting the duty cycle immediately to 0%.

This shall be a separate interface

**channel to a given state immediately** *Upstream requirements:* [RS\\_BRF\\_01448](#page-19-7)

*Rationale:* Allow disabling a PWM output.

given state immediately.

d

c

d

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

**PWM channel output**

*Upstream requirements:* [RS\\_BRF\\_01448](#page-19-7)

pin.

–

**Figure 4.1: Image of the PWM channel for diagnosis**

<span id="page-15-0"></span>**[SRS\_Pwm\_12297] The PWM driver shall provide a service for setting the period**

channel. The parameters shall be

channels "Variable Period".

the valid duty cycle by itself.

*Dependencies:* [\[SRS\\_Pwm\\_12459\]](#page-8-4) PWM duty cycle scaling

–

• PWM channel • PWM period • PWM duty cycle

The PWM driver shall provide a service for setting the period of a selected

This functionality is available only for the PWM channel configured as type of

The PWM duty cycle parameter is necessary to maintain the consistency between frequency and duty cycle. Otherwise, the effective duty cycle would change when the period is validor the PWM driver would have to recalculate

• Kojak siren with stable 50% duty cycle square wave

16 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

• LED blinking with different frequencies

**of a selected channel**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

*Upstream requirements:* [RS\\_BRF\\_01992](#page-19-1)

<span id="page-16-0"></span>**[SRS\_Pwm\_12299] The PWM driver shall allow to enable/disable the PWM edges**

*Description:* The PWM driver shall allow to enable/disable the PWM edges notification

• Update of duty cycle using the notification in case of single buffer

<span id="page-16-1"></span>**[SRS\_Pwm\_12460] An API shall be able to read the current power state of the**

The PWM driver shall implement an API which allows to read the current power state of the HW perifpheral from outside of the MCAL module. This API can be

peripheral; this is useful to assert the actual state of the peripheral e.g. in order to know what operations are supported by the peripheral in a given moment or

It must be possible to gather information on the current power state of a

• PWM edge triggered ADC conversions

*Dependencies:* [\[SRS\\_Pwm\\_12293\]](#page-10-0) Configuration of PWM channel properties

used by IoHwAbs and CDD SW Components.

to decide in which power state it should be set.

17 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

Concept n. 596 ECU Degradation

**notification during runtime**

d

c

d

c

*Use Case:*

*Supporting Material:*

**PWM HW module**

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01968](#page-19-8)

–

during runtime.

*Rationale:* Allow synchronization with other modules

*Upstream requirements:* [RS\\_BRF\\_01448,](#page-19-7) [RS\\_BRF\\_01184](#page-19-9)

• PWM signal diagnosis

<span id="page-17-0"></span>**[SRS\_Pwm\_12461] An API shall be able to read the target power state of the**

used by IoHwAbs and CDD SW Components.

Concept n. 596 ECU Degradation

enabling of the valid power state).

transition the target peripheral.

Concept n. 596 ECU Degradation

transitions.

*Upstream requirements:* [RS\\_BRF\\_01448,](#page-19-7) [RS\\_BRF\\_01184](#page-19-9)

The PWM driver shall implement an API which allows to read the target power state of the HW perifpheral from outside of the MCAL module. This API can be

understand if a power state transition is being executed and, in positive case,

The PWM Driver shall separate the power state transition sequence in two parts, a preparation phase (preliminary configuration changes to allow the peripheral to enter the target power state) and a setting phase (effective

Some peripherals may take more time than others to execute all preliminary transitions needed to get into a given power state. Moreover there could be some HW-related dependency between module, requiring to set a different peripheral in a specific power state or HW configuration before being able to

By splitting the process in a preparation and a setting phase, it is possible to synchronize different peripherals which than enter their valid power state all at the same time and it is also possible to coordinate HW state intermediate

18 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

It is necessary to get information on the target power state in order to

<span id="page-17-1"></span>**[SRS\_Pwm\_12462] The PWM Driver shall separate the power state setting pro-**

**<PWM/ADC> HW module**

d

c

d

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

**cedure in to parts**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01448,](#page-19-7) [RS\\_BRF\\_01184](#page-19-9)

which one.

<span id="page-18-1"></span>**[SRS\_Pwm\_12463] It shall be possible to select a synchronous or asynchronous**

MCAL module shall notify the registered SWC upon completion.

**[SRS\_Pwm\_12386] The PWM driver shall not cover a PWM emulation on general**

19 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

The PWM driver shall only work with the PWM pins on the MCU.

The PWM driver shall not cover a PWM emulation on general purpose I/O.

It shall be possible to configure a synchnous or an asynchronous power state transition behavior. In case a synchronous behavior is configured, the power transition preparation shall happen atomically and the SWC executing it must wait on the result. In case an asynchronous behavior is configured, the power transition preparation shall progress in background once requested and the

Some peripheral can be prepared to the valid power state in a negligible or acceptable time, which allows to spare the infrastructure needed to handle notifications, while blocking the caller for the time needed by the preparation. Some other peripheral could require some lengthier time to be prepared for the target power state, in this case the SWCs which expect a notification can instruct different modules to prepare for power state and go on with its execution, until all notifications are issued by the involved MCAL module.

**power state transition process**

d

*Description:*

*Rationale:*

*Supporting Material:*

**purpose I/O** d

*Description:*

*Supporting Material:*

c

*Rationale:* – *Use Case:* – *Dependencies:* –

–

c

*Use Case:* – *Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01448,](#page-19-7) [RS\\_BRF\\_01184](#page-19-9)

Concept n. 596 ECU Degradation

<span id="page-18-0"></span>**4.3 Non-Functional Requirements (Qualities)**

<span id="page-19-0"></span>**5 Requirements Tracing**

<span id="page-19-4"></span>**[RS\_BRF\_01008]** AUTOSAR shall organize the

<span id="page-19-6"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-19-5"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-19-9"></span>**[RS\_BRF\_01184]** AUTOSAR shall support different

<span id="page-19-7"></span>**[RS\_BRF\_01448]** AUTOSAR services shall support

<span id="page-19-8"></span>**[RS\_BRF\_01968]** AUTOSAR IO Hardware Abstraction

signals

<span id="page-19-1"></span>**[RS\_BRF\_01992]** AUTOSAR IO Hardware Abstraction

signals

<span id="page-19-3"></span>**[RS\_BRF\_02200]** AUTOSAR diagnostic shall provide

<span id="page-19-2"></span>**[RS\_BRF\_01856]** AUTOSAR microcontroller

shutdown of ECUs

system start-up

methods of degradation

mode and state management

abstraction shall provide access to internal MCU configuration

shall support edge triggered I/O

shall support frequency domain I/O

**Table 5.1: Requirements Tracing**

20 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver

external access to internal configuration and calibration data

**Requirement Description Satisfied by**

hardware dependent layer in a microcontroller independent and a microcontroller dependent layer

configured BSW data resolved after

of these.

The following table references the features specified in [\[3\]](#page-20-3) and links to the fulfillments

[\[SRS\\_Pwm\\_12379\]](#page-11-0)

[\[SRS\\_Pwm\\_12382\]](#page-13-2)

[\[SRS\\_Pwm\\_12389\]](#page-11-1)

[\[SRS\\_Pwm\\_12299\]](#page-16-0)

[\[SRS\\_Pwm\\_12459\]](#page-8-4)

[\[SRS\\_Pwm\\_12378\]](#page-10-1)

[\[SRS\\_Pwm\\_12380\]](#page-12-1) [\[SRS\\_Pwm\\_12381\]](#page-12-2)

[\[SRS\\_Pwm\\_12295\]](#page-13-1) [\[SRS\\_Pwm\\_12380\]](#page-12-1)

[\[SRS\\_Pwm\\_12460\]](#page-16-1) [\[SRS\\_Pwm\\_12461\]](#page-17-0) [\[SRS\\_Pwm\\_12462\]](#page-17-1) [\[SRS\\_Pwm\\_12463\]](#page-18-1)

[\[SRS\\_Pwm\\_12358\]](#page-14-0) [\[SRS\\_Pwm\\_12385\]](#page-14-1) [\[SRS\\_Pwm\\_12460\]](#page-16-1) [\[SRS\\_Pwm\\_12461\]](#page-17-0) [\[SRS\\_Pwm\\_12462\]](#page-17-1) [\[SRS\\_Pwm\\_12463\]](#page-18-1)

[\[SRS\\_Pwm\\_12293\]](#page-10-0) [\[SRS\\_Pwm\\_12375\]](#page-9-2)

[\[SRS\\_Pwm\\_12297\]](#page-15-0) [\[SRS\\_Pwm\\_12383\]](#page-9-1)

<span id="page-20-0"></span>**6 References**

<span id="page-20-2"></span>[2] Glossary

<span id="page-20-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-20-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

21 of 21 Document ID 113: AUTOSAR\_CP\_RS\_PWMDriver