1 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on PWM Driver

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

document

degradation concept

Legal disclaimer revised

Legal disclaimer revised

Added links to new features

Changed Document Status from

Added requirements tracing section

Added requirements to support ECU

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 113

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Document meta information

Small layout adaptations made

to support independent PWM

Synchronized duty cycle description

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

Modification of configuration of the

Initial release as a part of the SRS

Frequency of PWM channel groups"

Modified "SRS\_Pwm\_12379

extended

frequencies

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

for Release 2.0.

SPAL V1.0.0

module

with SW

2 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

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

5 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

This document specifies requirements on the module PWM Driver.

First scope for specification of requirements on basic software module is systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

<span id="page-5-1"></span>**2.1 Conventions used**

specified in [5].

unique ID rather than chapter or page numbers!

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

In requirements, the following specific semantics are used

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

any behavior described with this label.

7 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-6-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialisation

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

8 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

This specification specifies the functionality, API and the configuration of the

Each PWM channel is linked to a hardware PWM which belongs to the microcontroller. The type of the PWM signal ( for example center Align, left Align,

The driver provides services for initialization and control of the microcontroller internal PWM stage (pulse width modulation). The PWM module generates pulses with variable pulse width. It allows the selection of the duty cycle and the signal

Etc.. ) is not defined within this specification and is left up to the implementation.

<span id="page-7-0"></span>**3 Functional Overview**

period time.

AUTOSAR Basic Software module Pwm driver.

9 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

As this is a document from professionals for professionals, all other terms are

<span id="page-8-0"></span>**4 Acronyms and abbreviations**

*Acronym: Description:* CS Chip Select

DIO Digital Input Output ECU Electric Control Unit DMA Direct Memory Access ICU Input Capture Unit

MCU Microcontroller Unit MISO Master Input Slave Output MMU Memory Management Unit MOSI Master Output Slave Input

NMI Non Maskable Interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

*Abbreviation: Description:* STD Standard REQ Requirement

expected to be known.

SPAL The name of this working group SFR Special Function Register RTE RunTime Environment

UNINIT Uninitialized (= not initialized)

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

MCAL Microcontroller Abstraction Layer

Acronyms and abbreviations that have a local scope are not contained in the

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is

SRS\_Pwm\_12380, SRS\_Pwm\_12381

SRS\_Pwm\_12295, SRS\_Pwm\_12380,

SRS\_Pwm\_12460, SRS\_Pwm\_12461, SRS\_Pwm\_12462, SRS\_Pwm\_12463

SRS\_Pwm\_12358, SRS\_Pwm\_12385, SRS\_Pwm\_12460, SRS\_Pwm\_12461, SRS\_Pwm\_12462, SRS\_Pwm\_12463

SRS\_Pwm\_12293, SRS\_Pwm\_12375,

SRS\_Pwm\_12297, SRS\_Pwm\_12383,

SRS\_Pwm\_12379

SRS\_Pwm\_12382

SRS\_Pwm\_12389

SRS\_Pwm\_12299

SRS\_Pwm\_12459

SRS\_Pwm\_12378

10 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Requirements Tracing**

RS\_BRF\_01008 AUTOSAR shall organize the hardware

dependent layer

RS\_BRF\_01096 AUTOSAR shall support start-up and shutdown of ECUs

RS\_BRF\_01136 AUTOSAR shall support variants of

system start-up

RS\_BRF\_01184 AUTOSAR shall support different

methods of degradation

RS\_BRF\_01448 AUTOSAR services shall support mode and state management

RS\_BRF\_01856 AUTOSAR microcontroller abstraction

RS\_BRF\_01968 AUTOSAR IO Hardware Abstraction

RS\_BRF\_01992 AUTOSAR IO Hardware Abstraction

RS\_BRF\_02200 AUTOSAR diagnostic shall provide

and calibration data

configuration

signals

dependent layer in a microcontroller independent and a microcontroller

configured BSW data resolved after

shall provide access to internal MCU

shall support edge triggered I/O signals

external access to internal configuration

shall support frequency domain I/O

**Requirement Description Satisfied by**

11 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

*Description:* The PWM Driver shall allow the module wide configuration of the following

**6.1.1.1 [SRS\_Pwm\_12459] The PWM Driver shall provide a scaling scheme for** 

*Description:* The PWM Driver shall provide the following scaling scheme for duty cycle:

*Rationale:* The value 0x8000 (32768) is chosen because the following calculation can

**6.1.1.2 [SRS\_Pwm\_12383] The PWM driver shall provide a 16 bit interface to** 

*Description:* The PWM driver shall provide a 16 bit interface to set the duty cycle.

**6.1.2.1 [SRS\_Pwm\_12375] The PWM Driver shall allow the module wide** 

Number of PWM channels

**configuration of the numbers of PWM channels**

parameters:

*Dependencies:* The duty cycle is always the active level of the signal (High or low, depends on idle level configuration, see [SRS\_Pwm\_12293])

((uint32)AbsolutePeriodTime \* RelativeDutyCycle) >> 15;

0x8000 gives the highest resolution while allowing 100% duty cycle to be

0 = 0%

0x8000 = 100%

be implemented efficiently.

AbsoluteDutyCycle =

*Dependencies:* [SRS\_Pwm\_12383] Resolution of duty cycle

represented with a 16 bit value.

<span id="page-10-0"></span>**6 Requirement Specification**

*Use Case:* Source code example:

**set the duty cycle**

<span id="page-10-1"></span>**6.1 Functional Requirements**

**duty cycle**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01992)

<span id="page-10-3"></span>**6.1.2 Configuration**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Rationale:* Basic configuration

⌋(RS\_BRF\_01992)

<span id="page-10-2"></span>**6.1.1 General**

⌈

⌈

⌈

12 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

*Description:* All PWM Channels which work with the same MCU Timer shall have either the same frequency or independent frequencies. *Rationale:* Depending on the microcontroller hardware it can be possible that not every

**6.1.2.2 [SRS\_Pwm\_12293] The PWM driver shall allow the static configuration**

*Description:* The PWM driver shall allow the static configuration of the following options

idle state (duty cycle = 0%) high or low

- Fixed Period, shifted (if supported by hardware)

- Fixed Period

- Variable Period

Optional parameters (if supported by hardware):

Reference channel for phase shift

**6.1.2.3 [SRS\_Pwm\_12378] The PWM driver shall be able to assign notification** 

*Description:* The PWM driver shall be able to assign notification to each edges of the

**6.1.2.4 [SRS\_Pwm\_12379] All PWM Channels which work with the same MCU** 

**Timer shall have either the same frequency or independent frequencies**

PWM channel has it's own timer. In this case the PWM channels have to

PWM-signal. This notification shall be statically configurable.

microcontroller specific channel properties

for each PWM channel. Mandatory parameters:

> assigned HW channel default value for period default value for duty cycle Polarity ( high or low )

Type of Channel:

channel phase shift

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_02200)

⌋(RS\_BRF\_01856)

⌈

⌈

**of PWM channel properties**

*Rationale:* Basic channel configuration.

**to each edges of the PWM-signal**

*Use Case:* PWM edge triggered ADC conversions

*Dependencies:* [SRS\_Pwm\_12299], [SRS\_Pwm\_12293]

PWM signal diagnosis

*Use Case:* Channel phase shift: to avoid EMC problems *Dependencies:* [SRS\_Pwm\_12383], [SRS\_Pwm\_12459]

⌋(RS\_BRF\_01856)

⌈

share one timer. The frequencies of the PWM channels have to be either the same or independent from the HW timer frequency. The configuration has to

take this into account.

**of the frequency for some PWM channels**

some PWM channels.

*Dependencies:* [SRS\_Pwm\_12293] configuration of the Type of channel.

runtime

**6.1.2.5 [SRS\_Pwm\_12389] The PWM driver shall allow only static configuration** 

*Description:* The PWM driver shall allow only static configuration of the frequency for

*Use Case:* The frequency of some PWM channels shall not be changeable during

**6.1.3.1 [SRS\_Pwm\_12380] By initializing the PWM driver, all PWM-channels** 

*Description:* By initializing the PWM driver, all PWM-channels are started.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

**shall be started**

⌋(RS\_BRF\_01136,RS\_BRF\_01096)

**shall be stop**

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01096)

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01856)

<span id="page-12-0"></span>**6.1.3 Initialization**

⌋(RS\_BRF\_01008)

⌈

⌈

⌈

13 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

**6.1.3.2 [SRS\_Pwm\_12381] By de-initializing the PWM driver, all PWM-channels** 

*Description:* By de-initializing the PWM driver, all PWM-channels shall be stopped.The state of the PWM outputs shall be configurable.

*Dependencies:* [SRS\_Pwm\_12293] Configuration of PWM channel properties

14 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

**6.1.4.1 [SRS\_Pwm\_12295] The PWM driver shall provide a service for setting** 

*Description:* The PWM driver shall provide a service for setting the duty cycle of a selected channel. The parameters shall be

**6.1.4.2 [SRS\_Pwm\_12382] The PWM Driver shall wait to the end of the signal** 

*Description:* The PWM Driver shall wait to the end of the signal period to update the duty

**6.1.4.3 [SRS\_Pwm\_12358] The PWM driver shall be capable to set the output of** 

*Description:* The PWM driver shall be capable to set the output of selected channel to a

setting the duty cycle immediately to 0%.

cycle of a PWM signal. This feature shall be configurable.

Duty cycle changes during a period can lead to undesired artefacts on the output signal (insertion of one pulse that is too short/too long). I know this as "buffered/unbuffered PWM output operation" (Freescale HC08). Buffered operation (which avoids those dirt effects) requires 2 registers instead of

The duty cycle is reduced step wise within a slope. After having reached the target brake duty cycle value (e.g. 35 %), the MOSFET is switched off by

= Polarity level, no spikes allowed)

PWM duty cycle (range: 0..100%; 0% = Inverted polarity level, 100%

PWM channel

**period to update the duty cycle of a PWM signal**

**selected channel to a given state immediately**

given state immediately.

*Use Case:* Brake slope of an MOSFET controlled DC motor:

**the duty cycle of a selected channel**

*Dependencies:* [SRS\_Pwm\_12459], [SRS\_Pwm\_12383]

*Rationale:* Duty cycle not validduring a period.

one.

*Rationale:* Allow disabling a PWM output.

*Supporting Material:* This shall be a separate interface

<span id="page-13-0"></span>**6.1.4 Normal Operation**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01448)

⌋(RS\_BRF\_01136)

⌋(RS\_BRF\_01136)

*Rationale:* Basic functionality.

⌈

⌈

⌈

15 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

LED blinking with different frequencies

**6.1.4.4 [SRS\_Pwm\_12385] The PWM driver shall provide a service to get the** 

*Description:* The PWM driver shall provide a service to get the state of a PWM channel

Edge detection using polling when modulating

**6.1.4.5 [SRS\_Pwm\_12297] The PWM driver shall provide a service for setting** 

*Description:* The PWM driver shall provide a service for setting the period of a selected

*Rationale:* The PWM duty cycle parameter is necessary to maintain the consistency

channel. The parameters shall be

 PWM channel PWM period PWM duty cycle

channels "Variable Period".

the valid duty cycle by itself. *Use Case:* Kojak siren with stable 50% duty cycle square wave

*Dependencies:* [SRS\_Pwm\_12459] PWM duty cycle scaling

Explanation of Hella on 17.02.2005:

Microcontroller

A power stage is connected to a PWM output pin. The diagnosis output of the power stage is connected to an ADC input pin. The evaluation of the diagnosis output shall be started after the requested level appears on the

This functionality is available only for the PWM channel configured as type of

between frequency and duty cycle. Otherwise, the effective duty cycle would change when the period is validor the PWM driver would have to recalculate

PWM Unit Port Logic

Value to read PWM Port pin

(high or low) if supported by hardware.

*Rationale:* Allow to read back the state of the PWM for diagnosis.

*Use Case:* Diagnostic of low frequency PWM outputs.

PWM output pin.

**the period of a selected channel**

**state of a PWM channel output**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_01992)

⌋(RS\_BRF\_01448)

⌈

⌈

16 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

**6.1.4.6 [SRS\_Pwm\_12299] The PWM driver shall allow to enable/disable the** 

*Description:* The PWM driver shall allow to enable/disable the PWM edges notification

**6.1.4.7 [SRS\_Pwm\_12460] An API shall be able to read the current power state** 

*Description:* The PWM driver shall implement an API which allows to read the current

*Rationale:* It must be possible to gather information on the current power state of a

**6.1.4.8 [SRS\_Pwm\_12461] An API shall be able to read the target power state** 

*Description:* The PWM driver shall implement an API which allows to read the target

*Rationale:* It is necessary to get information on the target power state in order to

**6.1.4.9 [SRS\_Pwm\_12462] The PWM Driver shall separate the power state** 

API can be used by IoHwAbs and CDD SW Components.

moment or to decide in which power state it should be set.

API can be used by IoHwAbs and CDD SW Components.

Update of duty cycle using the notification in case of single buffer

power state of the HW perifpheral from outside of the MCAL module. This

peripheral; this is useful to assert the actual state of the peripheral e.g. in order to know what operations are supported by the peripheral in a given

power state of the HW perifpheral from outside of the MCAL module. This

understand if a power state transition is being executed and, in positive

**PWM edges notification during runtime**

during runtime. *Rationale:* Allow synchronization with other modules *Use Case:* PWM edge triggered ADC conversions

PWM signal diagnosis

*Dependencies:* [SRS\_Pwm\_12293] Configuration of PWM channel properties

⌈

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01448,RS\_BRF\_01184)

**of the PWM HW module**

*Supporting Material:* Concept n. 596 ECU Degradation

**of the <PWM/ADC> HW module**

*Supporting Material:* Concept n. 596 ECU Degradation

**setting procedure in to parts**

⌋( RS\_BRF\_01448,RS\_BRF\_01184))

case, which one.

⌋(RS\_BRF\_01968)

17 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

*Description:* The PWM driver shall only work with the PWM pins on the MCU.

<span id="page-16-1"></span>**6.2.1 [SRS\_Pwm\_12386] The PWM driver shall not cover a PWM emulation on** 

*Description:* The PWM Driver shall separate the power state transition sequence in two

*Rationale:* Some peripherals may take more time than others to execute all preliminary

enabling of the valid power state).

transition the target peripheral.

**6.1.4.10 [SRS\_Pwm\_12463] It shall be possible to select a synchronous or** 

*Description:* It shall be possible to configure a synchnous or an asynchronous power

*Rationale:* Some peripheral can be prepared to the valid power state in a negligible or

**asynchronous power state transition process**

transitions.

completion.

*Supporting Material:* Concept n. 596 ECU Degradation

⌋( RS\_BRF\_01448,RS\_BRF\_01184))

**general purpose I/O**

*Type:* Valid

<span id="page-16-0"></span>**6.2 Non-Functional Requirements**

*Supporting Material:* Concept n. 596 ECU Degradation

⌋( RS\_BRF\_01448,RS\_BRF\_01184))

parts, a preparation phase (preliminary configuration changes to allow the peripheral to enter the target power state) and a setting phase (effective

transitions needed to get into a given power state. Moreover there could be some HW-related dependency between module, requiring to set a different peripheral in a specific power state or HW configuration before being able to

By splitting the process in a preparation and a setting phase, it is possible to synchronize different peripherals which than enter their valid power state all at the same time and it is also possible to coordinate HW state intermediate

state transition behavior. In case a synchronous behavior is configured, the power transition preparation shall happen atomically and the SWC executing it must wait on the result. In case an asynchronous behavior is configured, the power transition preparation shall progress in background once requested and the MCAL module shall notify the registered SWC upon

acceptable time, which allows to spare the infrastructure needed to handle notifications, while blocking the caller for the time needed by the preparation. Some other peripheral could require some lengthier time to be prepared for the target power state, in this case the SWCs which expect a notification can instruct different modules to prepare for power state and go on with its execution, until all notifications are issued by the involved MCAL module.

The PWM driver shall not cover a PWM emulation on general purpose I/O.

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌈

⌈

18 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋()

19 of 19 Document ID 113: AUTOSAR\_SRS\_PWMDriver - AUTOSAR confidential -

<span id="page-18-0"></span>**7 Related Documentation**

<span id="page-18-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

[5] Software Standardization Template

[4] General Requirements on SPAL

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_StandardizationTemplate.pdf

[1] List of Basic Software Modules

[2] Layered Software Architecture