**Document Title** Requirements on ICU Driver

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

published

• Changed Document Status from Final to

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

**Document Identification No** 112

4

• Editorial changes

• Editorial changes

• Updated according to

• Legal disclaimer revised

• Legal disclaimer revised

FO\_TPS\_StandardizationTemplate [\[1\]](#page-26-0)

• Formal rework of requirement tracing

• Document meta information extended

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents for Release 2.0.

**–** Hardware gated edge counting

• Approved requirements for functionality:

**–** Notification on signal level

**–** Get elapsed Signal Times **–** Get Duty Cycle input values

• Added requirements for functionality: **–** Reset the value of counted edges

• Initial release as a part of the SRS SPAL

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

• Removed functionalities:

**–** Timestamping

**–** Edge-Counting

**–** Wakeup

V1.0.0

2 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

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

[5 Requirements Tracing](#page-25-0) 26

[6 References](#page-26-1) 27

4 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1 ICU Driver](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 ICU Driver](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.1 Configuration](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.2 Initialization](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.1.3 Normal Operation](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [4.2.1.4 Shutdown Operation](#page-23-0) . . . . . . . . . . . . . . . . . . . 24

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

This document specifies requirements on the module ICU Driver.

First scopes for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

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

6 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[1\]](#page-26-0)).

Traceability ([\[1\]](#page-26-0)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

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

• Initialization

the following headlines (where applicable):

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-26-2).

**Abbreviation / Acronym: Description:**

DIO Digital Input Output

ECU Electric Control Unit

ICU Input Capture Unit

MCU Microcontroller Unit

Measurement mode, Edge counter

Measurement mode, Signal Edge Detection

Measurement mode, Signal Measurement

to be known.

Duty Cycle Percentage of High Time to Period Time

Low Time See Figure "ICU time definitions"

MCAL Microcontroller Abstraction Layer

Period Time See Figure "ICU time definitions" PWD Pulse width demodulation

UNINIT Uninitialized (= not initialized)

STD Standard

SPAL Standard Peripheral Abstraction Layer

The glossary below includes acronyms and abbreviations relevant to ICU Driver that

Circular buffer An area of memory used to store a continuous stream of data by starting again at

(High Time / Period Time) \* 100%

High Time See Figure "ICU time definitions". The standard type STD\_HIGH shall be used.

Linear buffer An area of memory used to store a stream of data by starting at the beginning of

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is a French term meaning 'male')

• Signal Edge Detection / Notification

Measurement mode The measurement mode defines the capability for signal acquisition and evaluation. Possible modes:

• Signal Measurement

Notification on signal edges.

Measurement mode, Timestamp Generation of timestamps for signal edges, see Figure "ICU time stamp"

and Duty Cycle of an input signal.

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

8 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

• Timestamp Edge Counter

ICU channel Represents a logical ICU entity bound to one input signal and the hardware

the beginning of the buffer after reaching the end.

resources for the configured measurement mode.

the buffer and stopping at the latest on reaching the end.

Functionality of an Edge Counter, counting of external edges

Measurement of elapsed High Time, elapsed Low Time, elapsed Period Time

<span id="page-8-0"></span>**4 Requirements Specification**

• Period-, Low-, High time measurement

• Edge detection and notification

<span id="page-8-1"></span>**4.1 Functional Overview**

<span id="page-8-2"></span>**4.1.1 ICU Driver**

following features:

• Edge counting

• Edge time stamping

• Wake-up interrupts

This chapter describes all requirements driving the work to define the ICU Driver.

The ICU Driver controls the input capture unit of the microcontroller. It provides the

The picture below shows the typical key resources of a Capture Compare Unit:

9 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

For signal edge detection the edge detector of a capture compare unit or the interrupt

For signal measuring a capture timer and at least one capture register is needed. Simple signal edge detection without time measurement can also be implemented with

10 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

controller for external events is used.

external interrupt control units:

However Non Maskable Interrupts (NMI) are not in the scope of this module, because

**Figure 4.1: ICU time definitions**

**Figure 4.2: ICU time stamp**

11 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

there is nothing which can be controlled.

<span id="page-11-0"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_02200](#page-25-1)

–

*Upstream requirements:* [RS\\_BRF\\_02200](#page-25-1)

channel:

Mandatory parameters

• Notification function(s) • Wake-up capability

**–** Signal Measurement

**–** Timestamp

Optional parameters

• Symbolic name for channel

<span id="page-11-3"></span>**[SRS\_Icu\_12327] The ICU driver shall allow the configuration of global parame-**

• Clock source with optional prescaler (module wide)

<span id="page-11-4"></span>**[SRS\_Icu\_12368] The ICU driver shall support basic static configurations per**

by hardware (if multiple sources are selectable)

**–** Signal Edge Detection / Notification

• Measurement Mode: (if multiple modes are selectable)

5

12 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

The ICU driver shall support the following basic static configurations per

• Signal Source (Configured Port Pin or Input from a Signal Matrix) if provided

5

*Rationale:* Configuration of microcontroller specific ICU features

The ICU driver shall allow the configuration of the following parameters:

• MCU Hardware dependent settings (only ICU-peripheral specific settings)

<span id="page-11-1"></span>**4.2.1 ICU Driver**

**ters**

*Description:*

*Supporting Material:*

**channel**

*Description:*

*Use Case:* – *Dependencies:* –

d

c

d

<span id="page-11-2"></span>**4.2.1.1 Configuration**

4

**–** Edge Counter

*Rationale:* To allow different usage for each channel

*Dependencies:* –

**shall be configurable**

–

*Upstream requirements:* [RS\\_BRF\\_02200](#page-25-1)

–

• High Level • Low Level • Period Time

during configuration.

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

d

configurable. The values shall be:

only edge detection like an external interrupt)

edge detection like an external interrupt)

**–** Circular buffer handling **–** Linear buffer handling

4

• If measurement mode is "timestamp measurement", buffer handling shall be

• Assigned capture register(s) (can also be none for channels which provide

• Assigned capture timer (can also be none for channels which provide only

• Additional hardware dependent settings (e.g. glitch filters, prescalers)

<span id="page-12-0"></span>**[SRS\_Icu\_12425] For each ICU Channel the 'property' that could be measured**

configurable and the values available (at least) shall be :

*Rationale:* Definition of the measurement purpose to allocate the required HW resources

13 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

For each ICU Channel the 'property' that could be measured shall be

<span id="page-13-2"></span>**[SRS\_Icu\_12407] After initialization of the ICU driver all notifications shall be**

All ICU channel status shall be set to INACTIVE.

*Rationale:* The user of an ICU channel shall be responsible to enable / disable the

<span id="page-13-1"></span>**[SRS\_Icu\_12429] The ICU Driver shall provide the functionality to deinitialize ICU**

*Description:* The ICU Driver shall provide the functionality to deinitialize ICU channels to

initialization after power on reset or after a mode change.

14 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

necessary to initialize the timer module with valid prescaler values.

*Use Case:* After changing internal clock frequency for power save modes it might be

their power on reset state (not including registers which are not writeable).

It is necessary to reset all hardware registers to the same state before a valid initialization can be done. Otherwise the code for the initialization is different for

After initialization of the ICU driver all notifications shall be disabled.

The wakeup-capability of a channel shall be disabled after the initialization. All used registers shall be initialized (including pending flags for interrupts) .

<span id="page-13-0"></span>**4.2.1.2 Initialization**

*Upstream requirements:* [RS\\_BRF\\_01096](#page-25-2)

notification.

–

**channels to their power on reset state** *Upstream requirements:* [RS\\_BRF\\_01056](#page-25-3)

–

**disabled**

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Use Case:* – *Dependencies:* –

d

<span id="page-14-0"></span>**4.2.1.3 Normal Operation**

**an ICU channel at runtime** d

at runtime.

• disable notification • enable notification on

Edge detection of a hall sensor.

interrupts coming to ICU.

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01968](#page-25-4)

*Rationale:* Notification on signal edge *Use Case:* Signal edge detection

–

**the configured signal edge**

**[SRS\_Icu\_12305] The ICU driver shall allow to enable/disable the notification for**

**–** rising edge (if supported by hardware) **–** falling edge (if supported by hardware) **–** both edges (if supported by hardware) *Rationale:* Adaptable notification according to the next expected edge(s).

The following options shall be available for each selected channel:

The disable Notification can be used to implement an anti saturation mechanism to avoid to jeopardize the entire system in case of too many

<span id="page-14-1"></span>**[SRS\_Icu\_12369] The ICU driver shall provide notification for an ICU Channel at**

• Notification function configured as no null pointer

15 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

• and only if notifications are enabled

The ICU driver shall provide notification for an ICU Channel at the configured signal edge (rising / falling / both edges) in the following configuration:

The ICU driver shall allow to enable/disable the notification for an ICU channel

<span id="page-15-1"></span>**[SRS\_Icu\_12370] The ICU driver shall provide a service for selecting the sleep**

In Normal mode all notifications are available as configured.

power mode state (e.g. idle, halt) of the MCU if the event occurs.

*Rationale:* Allow enabling / disabling of all interrupts which are not required for the ECU

<span id="page-15-0"></span>**[SRS\_Icu\_12371] The ICU driver shall provide a synchronous service that returns**

The ICU driver shall provide a service for selecting the sleep mode:

In sleep mode only those interrupts which cause wake-up capable notifications

All other interrupts are disabled and must not lead to an exit of the reduced

During entry in the reduced power mode of an ECU all interrupts of the MCU shall be disabled without disabling the wake-up sources in between. Otherwise

The ICU driver shall provide a synchronous service that returns the status of

• If an activation edge has been detected this service will return ACTIVE. Once the service has returned the status ACTIVE the status will be set to

• If no activation edge has been detected this service will return IDLE

16 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

**mode**

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

d

*Dependencies:* –

**the status of the ICU input**

d

*Upstream requirements:* [RS\\_BRF\\_01488](#page-25-5)

• Normal mode (mandatory)

wake-up events can be lost.

• sleep mode

are available.

wake-up.

–

*Upstream requirements:* [RS\\_BRF\\_01448](#page-25-6)

–

the ICU input.

IDLE until the next edge is detected

*Rationale:* Polled access to input when notification is disabled

<span id="page-16-0"></span>**[SRS\_Icu\_12438] The ICU driver shall provide the functionality to capture timer**

**[SRS\_Icu\_12455] If circular buffer handling is configured, the driver shall restart at the beginning of the external buffer, when the end of the buffer is reached** d

**[SRS\_Icu\_12456] If linear buffer handling is configured, the driver shall stop**

the end of the buffer, the driver stops capturing timer values.

5

17 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

The ICU driver shall provide the functionality to capture timer values on configurable edges (rising edge / falling edge / both edges) to an external

This functionality shall be available for each ICU channel in Measurement

If circular buffer handling is configured, when the capture functionality reaches the end of the buffer, the driver restarts at the beginning of the external buffer.

This functionality shall be available for each ICU channel in Measurement

If linear buffer handling is configured, when the capture functionality reaches

This functionality shall be available for each ICU channel in Measurement

**values on configurable edges to an external buffer**

Mode "Timestamp".

Mode "Timestamp".

Mode "Timestamp".

*Use Case:* High frequency non continuous data acquisition

*Use Case:* High frequency continuous data acquisition

See Figure "ICU time stamp"

**capturing timer values, when the end of the buffer is reached** d

*Use Case:* Acquisition of high frequent and non-periodic sensor signals

See Figure "ICU time stamp"

*Upstream requirements:* [RS\\_BRF\\_01904](#page-25-7)

buffer.

d

c

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

c

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

4

<span id="page-17-0"></span>**[SRS\_Icu\_12430] The ICU driver shall provide an asynchronous service for start-**

The ICU driver shall provide an asynchronous service for starting the

• Pointer to data buffer (destination for timestamps and signal levels)

This functionality shall be available for each ICU channel in Measurement

The ICU driver shall provide a synchronous service for canceling the timestamp

measurement on an ICU channel. The passed parameters shall be

5

18 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

This functionality shall be available for each ICU channel in Measurement

<span id="page-17-1"></span>**[SRS\_Icu\_12431] The ICU driver shall provide a synchronous service for cancel-**

timestamp measurement on an ICU channel. The passed parameters shall be

See Figure "ICU time stamp"

**ing the timestamp measurement on an ICU channel**

• ICU channel

• Size of data buffer

Mode "Timestamp". *Rationale:* Configure and enable timestamp capture

**ing the timestamp measurement on an ICU channel**

• ICU channel

*Rationale:* Disable timestamp capture

Mode "Timestamp".

• Notification interval (events)

*Upstream requirements:* [RS\\_BRF\\_01432](#page-25-8)

–

*Upstream requirements:* [RS\\_BRF\\_01432](#page-25-8)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

c

d

*Use Case:* – *Dependencies:* –

c

d

4

<span id="page-18-0"></span>**[SRS\_Icu\_12444] The ICU driver shall provide a notification if the number of**

timestamps (Notification interval) are acquired.

<span id="page-18-1"></span>**[SRS\_Icu\_12453] The Timestamp index service shall be provided by ICU**

*Rationale:* Enable summarizing of notification during timestamping

The ICU driver shall provide a notification if the number of requested

This functionality shall be available for each ICU channel in Measurement

The ICU driver shall provide a synchronous service for reading the current

This functionality shall be available for each ICU channel in Measurement

timestamp index of the driver. The passed parameters shall be

19 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

c

d

c

d

c

–

**requested timestamps are acquired** *Upstream requirements:* [RS\\_BRF\\_01432](#page-25-8)

–

*Upstream requirements:* [RS\\_BRF\\_01432](#page-25-8)

–

• ICU channel

Mode "Timestamp".

*Rationale:* Read the current timestamp index within the buffer

mode "Timestamp".

<span id="page-19-1"></span>**[SRS\_Icu\_12439] Edges of a signal shall be counted by the ICU**

Mode "Edge Counter"

*Use Case:* Counting of high frequency events.

• ICU channel

Mode "Edge Counter".

*Use Case:* Counting of edges over a defined time span.

The ICU driver shall provide the functionality to count edges of a signal.

This functionality shall be available for each ICU channel in Measurement

The ICU driver shall provide a synchronous service for enabling the edge

This functionality shall be available for each ICU channel in Measurement

counting on an ICU channel. The passed parameters shall be

20 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

<span id="page-19-0"></span>**[SRS\_Icu\_12432] Edge counting service shall be available on an ICU channel**

Only the configured edges are counted (rising edge / falling edge / both edges)

*Upstream requirements:* [RS\\_BRF\\_01968](#page-25-4)

–

*Upstream requirements:* [RS\\_BRF\\_01968](#page-25-4)

*Rationale:* Basic functionality.

–

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

<span id="page-20-0"></span>**[SRS\_Icu\_13100] Reseting the value of counted edges of an ICU channel shall**

edges of an ICU channel. The passed parameters shall be

*Use Case:* Pulse counting for electrical seat positioning (if the seat stops and then moves

<span id="page-20-1"></span>**[SRS\_Icu\_12433] Edge counting service on a ICU channel shall be disabled**

counting on an ICU channel. The passed parameter shall be

21 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

again, the position (equivalent to the counted edges) shall be kept.

*Rationale:* Separate the start of the counting from the reset of the counted edges.

The ICU driver shall provide a synchronous service for resetting the counted

This functionality shall be available for each ICU channel in Measurement

The ICU driver shall provide a synchronous service for disabling the edge

This functionality shall be available for each ICU channel in Measurement

**be available**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

d

*Upstream requirements:* [RS\\_BRF\\_01432](#page-25-8)

–

*Upstream requirements:* [RS\\_BRF\\_01968](#page-25-4)

*Rationale:* Basic functionality.

–

• ICU channel

Mode "Edge Counter".

*Use Case:* Counting of edges over a defined time span.

• ICU channel

Mode "Edge Counter".

<span id="page-21-0"></span>**[SRS\_Icu\_12434] Edge counting read service shall be available**

The passed parameter shall be

*Rationale:* Reading the number of counted edges after the last call

• ICU channel

Mode "Edge Counter".

*Upstream requirements:* [RS\\_BRF\\_01432,](#page-25-8) [RS\\_BRF\\_01968](#page-25-4)

Measurement, Signal Low Time".

rising edge of the channel.

*Rationale:* get the elapsed Signal Low Time

–

The ICU driver shall provide a synchronous service reading the number of counted edges after the last call of the "Enable ICU edge counting service".

This functionality shall be available for each ICU channel in Measurement

The ICU driver shall provide a service to get the elapsed Signal Low Time for

The elapsed time is measured between a falling edge and the consecutive

each ICU Channel that is configured in Measurement Mode "Signal

22 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

<span id="page-21-1"></span>**[SRS\_Icu\_12442] The elapsed Signal Low Time for each ICU Channel shall be**

*Upstream requirements:* [RS\\_BRF\\_01432](#page-25-8)

–

d

*Description:*

*Supporting Material:*

**provided**

*Description:*

*Supporting Material:*

*Use Case:* PWD *Dependencies:* –

c

d

c

*Use Case:* – *Dependencies:* –

<span id="page-22-0"></span>**[SRS\_Icu\_12435] The elapsed Signal High Time for each ICU Channel shall be**

<span id="page-22-2"></span>**[SRS\_Icu\_12443] The elapsed Period Time for an ICU Channel shall be provided**

<span id="page-22-1"></span>**[SRS\_Icu\_12436] The High time and Period Time of an ICU Channel shall be**

5

23 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

The ICU driver shall provide a service to get the Signal High Time for each ICU Channel that is configured in Measurement Mode "Signal Measurement, Signal

The elapsed time is measured between a rising edge and the consecutive

The ICU driver shall provide a service to get the elapsed Period time for each ICU Channel that is configured in Measurement Mode "Signal Measurement,

The ICU driver shall provide a service to get the coherent High Time and Period Time for each ICU Channel that is configured in Measurement Mode "Signal

The elapsed time is measured between two consecutive rising (or falling)

*Upstream requirements:* [RS\\_BRF\\_01432,](#page-25-8) [RS\\_BRF\\_01968](#page-25-4)

falling edge of the channel.

*Upstream requirements:* [RS\\_BRF\\_01432,](#page-25-8) [RS\\_BRF\\_01968](#page-25-4)

edges of the channel.

*Upstream requirements:* [RS\\_BRF\\_01432,](#page-25-8) [RS\\_BRF\\_01968](#page-25-4)

Measurement, Duty Cycle.

Period Time".

–

High Time".

–

**provided**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**provided**

*Description:*

*Rationale:* – *Use Case:* PWD *Dependencies:* –

*Rationale:* – *Use Case:* PWD *Dependencies:* –

d

c

d

c

d

4

<span id="page-23-2"></span>**[SRS\_Icu\_12437] All time units used within the API services of the ICU driver**

*Description:* All time units used within the API services of the ICU driver shall be of the unit

<span id="page-23-1"></span>**[SRS\_Icu\_12408] The ICU driver shall provide a service for enabling / disabling**

*Description:* The ICU driver shall provide a service for enabling / disabling the wake-up

*Rationale:* Controlling the wake-up conditions of a MCU needs to enable or disable the HW interrupts, not only some notification conditions. *Use Case:* Limitation of the wake-up occurrences in the case of error condition.

24 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

capability of single ICU channels.

*Rationale:* Conversions between microseconds and ticks shall be part of the ECU

correct calculation and scaling is done by the user of ICU module.

*Rationale:* Basic functionality, Service delivers the values for Duty cycle calculation. The

*Use Case:* – *Dependencies:* –

**shall be of the unit ticks**

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

*Upstream requirements:* [RS\\_BRF\\_01432](#page-25-8)

ticks.

–

<span id="page-23-0"></span>**4.2.1.4 Shutdown Operation**

Abstraction Layer.

**the wake-up capability of single ICU channels**

*Upstream requirements:* [RS\\_BRF\\_01104](#page-25-9)

–

*Supporting Material:*

c

d

c

d

c

**Constrains to other functions**

**Constrains to Mode Management:**

After a wake-up condition, the ECU state manager shall take care about the wake-up

25 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

information before it calls the initialization service of the ICU driver.

<span id="page-25-0"></span>**5 Requirements Tracing**

<span id="page-25-3"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-25-2"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-25-9"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

<span id="page-25-8"></span>**[RS\_BRF\_01432]** AUTOSAR services shall support

<span id="page-25-6"></span>**[RS\_BRF\_01448]** AUTOSAR services shall support

<span id="page-25-5"></span>**[RS\_BRF\_01488]** AUTOSAR RTE and BSW shall

<span id="page-25-7"></span>**[RS\_BRF\_01904]** AUTOSAR microcontroller

shutdown of ECUs

system time services

**Requirement Description Satisfied by**

provide standardized interfaces

wake-up of ECUs and buses

mode and state management

support standardized modes for ECU start up, ECU shut down with restart, and for putting an ECU to sleep

abstraction shall provide access to

shall support edge triggered I/O

external access to internal configuration and calibration data

hardware timers

<span id="page-25-4"></span>**[RS\_BRF\_01968]** AUTOSAR IO Hardware Abstraction

signals

<span id="page-25-1"></span>**[RS\_BRF\_02200]** AUTOSAR diagnostic shall provide

of these.

The following table references the features specified in [\[3\]](#page-26-3) and links to the fulfillments

[\[SRS\\_Icu\\_12429\]](#page-13-1)

[\[SRS\\_Icu\\_12407\]](#page-13-2)

[\[SRS\\_Icu\\_12408\]](#page-23-1)

[\[SRS\\_Icu\\_13100\]](#page-20-0)

[\[SRS\\_Icu\\_12371\]](#page-15-0)

[\[SRS\\_Icu\\_12370\]](#page-15-1)

[\[SRS\\_Icu\\_12438\]](#page-16-0)

[\[SRS\\_Icu\\_12425\]](#page-12-0)

**Table 5.1: Requirements Tracing**

26 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver

[\[SRS\\_Icu\\_12430\]](#page-17-0) [\[SRS\\_Icu\\_12431\]](#page-17-1) [\[SRS\\_Icu\\_12434\]](#page-21-0) [\[SRS\\_Icu\\_12435\]](#page-22-0) [\[SRS\\_Icu\\_12436\]](#page-22-1) [\[SRS\\_Icu\\_12437\]](#page-23-2) [\[SRS\\_Icu\\_12442\]](#page-21-1) [\[SRS\\_Icu\\_12443\]](#page-22-2) [\[SRS\\_Icu\\_12444\]](#page-18-0) [\[SRS\\_Icu\\_12453\]](#page-18-1)

[\[SRS\\_Icu\\_12369\]](#page-14-1) [\[SRS\\_Icu\\_12432\]](#page-19-0) [\[SRS\\_Icu\\_12433\]](#page-20-1) [\[SRS\\_Icu\\_12435\]](#page-22-0) [\[SRS\\_Icu\\_12436\]](#page-22-1) [\[SRS\\_Icu\\_12439\]](#page-19-1) [\[SRS\\_Icu\\_12442\]](#page-21-1) [\[SRS\\_Icu\\_12443\]](#page-22-2)

[\[SRS\\_Icu\\_12327\]](#page-11-3) [\[SRS\\_Icu\\_12368\]](#page-11-4)

<span id="page-26-1"></span>**6 References**

<span id="page-26-2"></span>[2] Glossary

<span id="page-26-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-26-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

27 of 27 Document ID 112: AUTOSAR\_CP\_RS\_ICUDriver