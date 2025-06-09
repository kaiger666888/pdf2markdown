1 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**Document Change History**

**Document Title Requirements on ICU** 

**Driver**

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

tracing

extended

Updated according to

Legal disclaimer revised

Legal disclaimer revised

Document meta information

Small layout adaptations made

TPS\_standardization template Formal rework of requirement

Changed Document Status from

**Date Release Changed by Change Description**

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

**Document Identification No** 112

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

for Release 2.0.

functionality: - Timestamping

- Edge-Counting

functionality:

SPAL V1.0.0

- Wakeup

Removed functionalities:

 - Notification on signal level Approved requirements for

 - Get elapsed Signal Times - Get Duty Cycle input values

- Reset the value of counted edges

Initial release as a part of the SRS

Added requirements for

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

- Hardware gated edge counting

2 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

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

5 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of document**

**Constraints**

medium priority.

This document specifies requirements on the module ICU Driver.

First scopes for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

<span id="page-5-1"></span>**2.1 Conventions used**

specified in [5].

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

any behavior described with this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

7 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-6-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

8 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

As this is a document from professionals for professionals, all other terms are

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Acronym Description*

DIO Digital Input Output

ECU Electric Control Unit

ICU Input Capture Unit

MCU Microcontroller Unit

Measurement mode,

Measurement mode, Signal Edge Detection

Measurement mode, Signal Measurement

Measurement mode,

Edge counter

Timestamp

AUTOSAR glossary. These must appear in a local glossary.

Duty Cycle Percentage of High Time to Period Time

used.

Low Time See Figure "ICU time definitions"

MCAL Microcontroller Abstraction Layer

Acronyms and abbreviations that have a local scope are not contained in the

Circular buffer An area of memory used to store a continuous stream of data by starting

High Time See Figure "ICU time definitions". The standard type STD\_HIGH shall be

ICU channel Represents a logical ICU entity bound to one input signal and the hardware resources for the configured measurement mode.

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because

Measurement mode The measurement mode defines the capability for signal acquisition and

Signal Edge Detection / Notification

Functionality of an Edge Counter, counting of external edges

Measurement of elapsed High Time, elapsed Low Time, elapsed Period

Generation of timestamps for signal edges, see Figure "ICU time stamp"

beginning of the buffer and stopping at the latest on reaching the end.

Linear buffer An area of memory used to store a stream of data by starting at the

'MAL' is a French term meaning 'male')

evaluation. Possible modes:

Notification on signal edges.

Time and Duty Cycle of an input signal.

Timestamp

Edge Counter

Period Time See Figure "ICU time definitions" PWD Pulse width demodulation

UNINIT Uninitialized (= not initialized)

*Abbreviation Description* STD Standard

expected to be known.

SPAL Standard Peripheral Abstraction Layer

Signal Measurement

(High Time / Period Time) \* 100%

again at the beginning of the buffer after reaching the end.

9 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

10 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

The ICU Driver controls the input capture unit of the microcontroller. It provides the

The picture below shows the typical key resources of a Capture Compare Unit:

Capture Timer Control

capture mode & edge detection control

Capture Timer 0

Notification Interrupts

Notification Interrupts

Notification Interrupts

Notification Interrupts

Notification Interrupts

Notification Interrupts

Notification Interrupts

Capture Timer 1

Capture Timer y

Capture Register 0

Timer values

Capture Register 1

Capture Register 2

Capture Register n

<span id="page-9-0"></span>**4 Functional Overview**

Period-, Low-, High time measurement

Edge detection and notification

<span id="page-9-1"></span>**4.1 ICU Driver**

following features:

Edge counting

<sup>f</sup>in x

<sup>f</sup>in z

Signal 1

Signal 2

Signal n

f

f

in extern y

in extern x

 Edge time stamping Wake-up interrupts

Notification Interrupts

Notification Interrupts

11 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

For signal edge detection the edge detector of a capture compare unit or the interrupt

For signal measuring a capture timer and at least one capture register is needed. Simple signal edge detection without time measurement can also be implemented

However Non Maskable Interrupts (NMI) are not in the scope of this module,

High Time Low Time

Period Time

**Figure ICU time definitions**

level / edge detection & interrupt control

because there is nothing which can be controlled.

controller for external events is used.

with external interrupt control units:

Signal m

Signal z

12 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**Figure 1: ICU time stamp**

Input Signal

Input Signal Level

> <span id="page-11-0"></span>High Low High Low High Low High Low High

Timstamp Timer

> Low High

Timestamp Timer

0

0xFFFF

AUTOSAR CP R19-11

t

13 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Requirements Tracing**

RS\_BRF\_01056 AUTOSAR BSW modules shall

RS\_BRF\_01096 AUTOSAR shall support start-up

RS\_BRF\_01104 AUTOSAR shall support sleep and

RS\_BRF\_01432 AUTOSAR services shall support system time services

RS\_BRF\_01448 AUTOSAR services shall support

RS\_BRF\_01488 AUTOSAR RTE and BSW shall

sleep

RS\_BRF\_01904 AUTOSAR microcontroller

RS\_BRF\_01968 AUTOSAR IO Hardware

hardware timers

triggered I/O signals

RS\_BRF\_02200 AUTOSAR diagnostic shall provide

and shutdown of ECUs

provide standardized interfaces

wake-up of ECUs and buses

mode and state management

support standardized modes for ECU start up, ECU shut down with restart, and for putting an ECU to

abstraction shall provide access to

Abstraction shall support edge

external access to internal configuration and calibration data

**Requirement Description Satisfied by**

SRS\_Icu\_12429

SRS\_Icu\_12407

SRS\_Icu\_12408

SRS\_Icu\_13100

SRS\_Icu\_12371

SRS\_Icu\_12370

SRS\_Icu\_12438

SRS\_Icu\_12425

SRS\_Icu\_12430, SRS\_Icu\_12431, SRS\_Icu\_12434, SRS\_Icu\_12435, SRS\_Icu\_12436, SRS\_Icu\_12437, SRS\_Icu\_12442, SRS\_Icu\_12443, SRS\_Icu\_12444, SRS\_Icu\_12453,

SRS\_Icu\_12369, SRS\_Icu\_12432, SRS\_Icu\_12433, SRS\_Icu\_12435, SRS\_Icu\_12436, SRS\_Icu\_12439, SRS\_Icu\_12442, SRS\_Icu\_12443

SRS\_Icu\_12327, SRS\_Icu\_12368,

14 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

- Circular buffer handling - Linear buffer handling

Signal Measurement

shall be configurable. The values shall be:

 Timestamp Edge Counter

**6.1.1.1.1 [SRS\_Icu\_12327] The ICU driver shall allow the configuration of global**

*Description:* The ICU driver shall allow the configuration of the following parameters:

Clock source with optional prescaler (module wide)

MCU Hardware dependent settings (only ICU-peripheral specific

**6.1.1.1.2 [SRS\_Icu\_12368] The ICU driver shall support basic static** 

settings) *Rationale:* Configuration of microcontroller specific ICU features

*Description:* The ICU driver shall support the following basic static configurations per

 Signal Source (Configured Port Pin or Input from a Signal Matrix) if provided by hardware (if multiple sources are selectable) Measurement Mode: (if multiple modes are selectable) Signal Edge Detection / Notification

If measurement mode is "timestamp measurement", buffer handling

Assigned capture register(s) (can also be none for channels which

provide only edge detection like an external interrupt) Assigned capture timer (can also be none for channels which

 Symbolic name for channel Notification function(s) Wake-up capability

**configurations per channel**

channel:

Mandatory parameters

Optional parameters

<span id="page-13-0"></span>**6 Requirement Specification**

<span id="page-13-1"></span>**6.1 Functional Requirements**

<span id="page-13-2"></span>**6.1.1 ICU Driver**

⌋(RS\_BRF\_02200)

*Type:* Valid

⌈

⌈

<span id="page-13-3"></span>**6.1.1.1 Configuration**

**parameters**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

provide only edge detection like an external interrupt) Additional hardware dependent settings (e.g. glitch filters,

prescalers)

**6.1.1.1.3 [SRS\_Icu\_12425] For each ICU Channel the 'property' that could be** 

*Description:* For each ICU Channel the 'property' that could be measured shall be

*Rationale:* Definition of the measurement purpose to allocate the required HW

**6.1.1.2.1 [SRS\_Icu\_12407] After initialization of the ICU driver all notifications** 

*Description:* After initialization of the ICU driver all notifications shall be disabled.

All ICU channel status shall be set to INACTIVE.

*Rationale:* The user of an ICU channel shall be responsible to enable / disable the

notification.

The wakeup-capability of a channel shall be disabled after the initialization.

All used registers shall be initialized (including pending flags for interrupts) .

resources during configuration.

 High Level Low Level Period Time

configurable and the values available (at least) shall be :

*Rationale:* To allow different usage for each channel

**measured shall be configurable**

*Use Case:*

⌈

⌈

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_02200)

<span id="page-14-0"></span>**6.1.1.2 Initialization**

**shall be disabled**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02200)

15 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

16 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**6.1.1.3.2 [SRS\_Icu\_12369] The ICU driver shall provide notification for an ICU** 

**Channel at the configured signal edge**

**6.1.1.2.2 [SRS\_Icu\_12429] The ICU Driver shall provide the functionality to deinitialize ICU channels to their power on reset state**

*Description:* The ICU Driver shall provide the functionality to deinitialize ICU channels to

*Rationale:* It is necessary to reset all hardware registers to the same state before a

*Use Case:* After changing internal clock frequency for power save modes it might be

**6.1.1.3.1 [SRS\_Icu\_12305] The ICU driver shall allow to enable/disable the** 

*Description:* The ICU driver shall allow to enable/disable the notification for an ICU

**notification for an ICU channel at runtime**

channel at runtime.

*Use Case:* Edge detection of a hall sensor.

 disable notification enable notification on

*Rationale:* Adaptable notification according to the next expected edge(s).

interrupts coming to ICU.

their power on reset state (not including registers which are not writeable).

valid initialization can be done. Otherwise the code for the initialization is different for initialization after power on reset or after a mode change.

necessary to initialize the timer module with valid prescaler values.

The following options shall be available for each selected channel:

o rising edge (if supported by hardware) o falling edge (if supported by hardware) o both edges (if supported by hardware)

The disable Notification can be used to implement an anti saturation mechanism to avoid to jeopardize the entire system in case of too many

⌋(RS\_BRF\_01096)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-15-0"></span>**6.1.1.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01056)

⌈

⌈

⌋()

⌈

17 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**6.1.1.3.3 [SRS\_Icu\_12370] The ICU driver shall provide a service for selecting** 

*Description:* The ICU driver shall provide notification for an ICU Channel at the configured

and only if notifications are enabled

signal edge (rising / falling / both edges) in the following configuration:

Notification function configured as no null pointer

*Description:* The ICU driver shall provide a service for selecting the sleep mode: Normal mode (mandatory)

> In Normal mode all notifications are available as configured. In sleep mode only those interrupts which cause wake-up capable

*Rationale:* Allow enabling / disabling of all interrupts which are not required for the ECU

*Use Case:* During entry in the reduced power mode of an ECU all interrupts of the MCU

**6.1.1.3.4 [SRS\_Icu\_12371] The ICU driver shall provide a synchronous service** 

*Description:* The ICU driver shall provide a synchronous service that returns the status of

Otherwise wake-up events can be lost.

power mode state (e.g. idle, halt) of the MCU if the event occurs.

shall be disabled without disabling the wake-up sources in between.

If an activation edge has been detected this service will return

will be set to IDLE until the next edge is detected

ACTIVE. Once the service has returned the status ACTIVE the status

If no activation edge has been detected this service will return IDLE

All other interrupts are disabled and must not lead to an exit of the reduced

sleep mode

notifications are available.

wake-up.

**that returns the status of the ICU input**

the ICU input.

*Rationale:* Polled access to input when notification is disabled

⌋(RS\_BRF\_01968)

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

**the sleep mode**

*Rationale:* Notification on signal edge *Use Case:* Signal edge detection

*Type:* Valid

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01448)

⌋(RS\_BRF\_01488)

18 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**6.1.1.3.5 [SRS\_Icu\_12438] The ICU driver shall provide the functionality to** 

*Description:* The ICU driver shall provide the functionality to capture timer values on

**6.1.1.3.6 [SRS\_Icu\_12455] If circular buffer handling is configured, the driver** 

*Description:* If circular buffer handling is configured, when the capture functionality

**6.1.1.3.7 [SRS\_Icu\_12456] If linear buffer handling is configured, the driver** 

**shall stop capturing timer values, when the end of the buffer is** 

**shall restart at the beginning of the external buffer, when the end of** 

⌈

⌈

⌋()

⌈

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* **See**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* **See**

**reached**

⌋(RS\_BRF\_01904)

buffer.

**the buffer is reached**

Mode "Timestamp".

*Use Case:* Acquisition of high frequent and non-periodic sensor signals

[Figure 1: ICU time stamp](#page-11-0)

external buffer.

*Use Case:* High frequency continuous data acquisition

Mode "Timestamp".

[Figure 1: ICU time stamp](#page-11-0)

**capture timer values on configurable edges to an external buffer**

configurable edges (rising edge / falling edge / both edges) to an external

This functionality shall be available for each ICU channel in Measurement

reaches the end of the buffer, the driver restarts at the beginning of the

This functionality shall be available for each ICU channel in Measurement

19 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

*Description:* If linear buffer handling is configured, when the capture functionality reaches

Mode "Timestamp".

*Use Case:* High frequency non continuous data acquisition

[Figure 1: ICU time stamp](#page-11-0)

ICU channel

Mode "Timestamp". *Rationale:* Configure and enable timestamp capture

Size of data buffer

**6.1.1.3.8 [SRS\_Icu\_12430] The ICU driver shall provide an asynchronous** 

*Description:* The ICU driver shall provide an asynchronous service for starting the

Notification interval (events)

**6.1.1.3.9 [SRS\_Icu\_12431] The ICU driver shall provide a synchronous service for canceling the timestamp measurement on an ICU channel**

*Description:* The ICU driver shall provide a synchronous service for canceling the

ICU channel

Mode "Timestamp".

**service for starting the timestamp measurement on an ICU channel**

the end of the buffer, the driver stops capturing timer values.

This functionality shall be available for each ICU channel in Measurement

timestamp measurement on an ICU channel. The passed parameters shall

This functionality shall be available for each ICU channel in Measurement

timestamp measurement on an ICU channel. The passed parameters shall

This functionality shall be available for each ICU channel in Measurement

Pointer to data buffer (destination for timestamps and signal levels)

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* **See**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01432)

⌋(RS\_BRF\_01432)

be

be

*Rationale:* Disable timestamp capture

⌋()

⌈

⌈

20 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**6.1.1.3.10 [SRS\_Icu\_12444] The ICU driver shall provide a notification if the** 

*Description:* The ICU driver shall provide a notification if the number of requested timestamps (Notification interval) are acquired.

**6.1.1.3.11 [SRS\_Icu\_12453] The Timestamp index service shall be provided** 

*Description:* The ICU driver shall provide a synchronous service for reading the current

**6.1.1.3.12 [SRS\_Icu\_12439] Edges of a signal shall be counted by the ICU**

*Description:* The ICU driver shall provide the functionality to count edges of a signal.

Mode "Edge Counter"

edges)

*Use Case:* Counting of high frequency events.

timestamp index of the driver. The passed parameters shall be

This functionality shall be available for each ICU channel in Measurement

Only the configured edges are counted (rising edge / falling edge / both

This functionality shall be available for each ICU channel in Measurement

This functionality shall be available for each ICU channel in Measurement

**number of requested timestamps are acquired**

mode "Timestamp".

*Rationale:* Enable summarizing of notification during timestamping

ICU channel

Mode "Timestamp". *Rationale:* Read the current timestamp index within the buffer

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**by ICU**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01968)

⌋(RS\_BRF\_01432)

⌋(RS\_BRF\_01432)

21 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**6.1.1.3.13 [SRS\_Icu\_12432] Edge counting service shall be available on an** 

*Description:* The ICU driver shall provide a synchronous service for enabling the edge

**6.1.1.3.14 [SRS\_Icu\_13100] Reseting the value of counted edges of an ICU** 

*Description:* The ICU driver shall provide a synchronous service for resetting the counted

*Rationale:* Separate the start of the counting from the reset of the counted edges. *Use Case:* Pulse counting for electrical seat positioning (if the seat stops and then

**6.1.1.3.15 [SRS\_Icu\_12433] Edge counting service on a ICU channel shall be** 

*Description:* The ICU driver shall provide a synchronous service for disabling the edge

counting on an ICU channel. The passed parameter shall be

This functionality shall be available for each ICU channel in Measurement

edges of an ICU channel. The passed parameters shall be

This functionality shall be available for each ICU channel in Measurement

moves again, the position (equivalent to the counted edges) shall be kept.

ICU channel

Mode "Edge Counter".

ICU channel

Mode "Edge Counter".

ICU channel

Mode "Edge Counter".

*Use Case:* Counting of edges over a defined time span.

*Use Case:* Counting of edges over a defined time span.

counting on an ICU channel. The passed parameters shall be

This functionality shall be available for each ICU channel in Measurement

**ICU channel**

*Rationale:* Basic functionality.

**channel shall be available** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**disabled**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01968)

*Rationale:* Basic functionality.

⌋( RS\_BRF\_01432)

⌋(RS\_BRF\_01968)

⌈

⌈

⌈

22 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

**6.1.1.3.19 [SRS\_Icu\_12443] The elapsed Period Time for an ICU Channel**

**6.1.1.3.16 [SRS\_Icu\_12434] Edge counting read service shall be available** 

The passed parameter shall be ICU channel

**6.1.1.3.17 [SRS\_Icu\_12442] The elapsed Signal Low Time for each ICU** 

**6.1.1.3.18 [SRS\_Icu\_12435] The elapsed Signal High Time for each ICU** 

*Description:* The ICU driver shall provide a service to get the Signal High Time for each

*Description:* The ICU driver shall provide a service to get the elapsed Signal Low Time for

rising edge of the channel.

"Signal Measurement, Signal Low Time".

Mode "Edge Counter". *Rationale:* Reading the number of counted edges after the last call

**Channel shall be provided**

*Rationale:* get the elapsed Signal Low Time

**Channel shall be provided**

Signal High Time".

falling edge of the channel.

*Description:* The ICU driver shall provide a synchronous service reading the number of

counted edges after the last call of the "Enable ICU edge counting service".

This functionality shall be available for each ICU channel in Measurement

each ICU Channel that is configured in Measurement Mode

The elapsed time is measured between a falling edge and the consecutive

ICU Channel that is configured in Measurement Mode "Signal Measurement,

The elapsed time is measured between a rising edge and the consecutive

⌈

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* PWD *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* PWD *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01432,RS\_BRF\_01968)

⌋( RS\_BRF\_01432,RS\_BRF\_01968)

**shall be provided**

⌋( RS\_BRF\_01432)

23 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

*Rationale:* Controlling the wake-up conditions of a MCU needs to enable or disable the

*Description:* The ICU driver shall provide a service for enabling / disabling the wake-up

**6.1.1.4.1 [SRS\_Icu\_12408] The ICU driver shall provide a service for enabling /** 

**disabling the wake-up capability of single ICU channels**

capability of single ICU channels.

*Description:* The ICU driver shall provide a service to get the elapsed Period time for

Measurement, Period Time".

**6.1.1.3.20 [SRS\_Icu\_12436] The High time and Period Time of an ICU** 

"Signal Measurement, Duty Cycle.

*Description:* The ICU driver shall provide a service to get the coherent High Time and

*Rationale:* Basic functionality, Service delivers the values for Duty cycle calculation.

**6.1.1.3.21 [SRS\_Icu\_12437] All time units used within the API services of the** 

*Description:* All time units used within the API services of the ICU driver shall be of the

*Rationale:* Conversions between microseconds and ticks shall be part of the ECU

edges of the channel.

each ICU Channel that is configured in Measurement Mode "Signal

The elapsed time is measured between two consecutive rising (or falling)

Period Time for each ICU Channel that is configured in Measurement Mode

The correct calculation and scaling is done by the user of ICU module.

*Type:* Valid

*Rationale:* -- *Use Case:* PWD *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

<span id="page-22-0"></span>**6.1.1.4 Shutdown Operation**

*Type:* Valid

⌋(RS\_BRF\_01432)

⌈

⌈

⌈

⌋( RS\_BRF\_01432,RS\_BRF\_01968)

⌋( RS\_BRF\_01432,RS\_BRF\_01968)

**ICU driver shall be of the unit ticks**

unit ticks.

Abstraction Layer.

**Channel shall be provided**

HW interrupts, not only some notification conditions.

After a wake-up condition, the ECU state manager shall take care about the wake-up

information before it calls the initialization service of the ICU driver.

*Use Case:* Limitation of the wake-up occurrences in the case of error condition.

*Dependencies:* -- *Supporting Material:* --

**Constrains to other functions**

**Constrains to Mode Management:**

⌋(RS\_BRF\_01104)

24 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

25 of 25 Document ID 112: AUTOSAR\_SRS\_ICUDriver - AUTOSAR confidential -

<span id="page-24-0"></span>**7 References**

AUTOSAR\_TR\_Glossary.pdf

**[3]** General Requirements on Basic Software AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-24-1"></span>**7.1 Related standards and norms**

**[5]** Software Standardization Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[2]** Layered Software Architecture

**[4]** General Requirements on SPAL

**[1]** Glossary