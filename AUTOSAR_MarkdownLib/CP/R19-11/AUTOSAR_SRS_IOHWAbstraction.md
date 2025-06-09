No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

norms

Hardware Abstraction

Changed Document Status from

Removed related standards and

Requirement Tracing section added

1 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

**Document Title** Requirements on I/O

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 75

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

Formal rework of requirement

 Added three power state transitions. Incorporated requirements for ECU

TPS\_standardization templates

 Uniqueness restriction of the module has been removed

 New feature: 'Functional Diagnostics' interface Legal disclaimer revised

Legal disclaimer revised

extended

Initial release

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Small layout adaptations made

tracing

degradation

Updated according to

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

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

3 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

This document defines general rules and formats for requirements specification

General requirements which apply to all modules of the Microcontroller and

First scope for specification of requirements on basic software module are systems which are not safety relevant. For this reason safety requirements are assigned to

within AUTOSAR. It shall be used as a basis for each requirements document.

General requirements on Basic Software Modules (other document)

<span id="page-4-0"></span>**1 Scope of this document**

**Constraints**

medium priority.

The requirements are structured in the following way:

ECU Abstraction Layers (this document) Module specific requirements (this document)

5 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

<span id="page-5-1"></span>**2.1 Conventions used**

specified in [2].

this unique ID rather than chapter or page numbers!

Internet Engineering Task Force IETF).

specification due to legal issues.

choosing a different course.

feature the option provides.)

the specification due to legal constraints.

any behavior described with this label.

document are to be interpreted as:

of the specification.

specification.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks and/or questions, please refer to

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

MUST NOT: This phrase means that the definition is an absolute prohibition of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

6 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-6-0"></span>**2.2 Requirement structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

7 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

Analogue Class, Discrete Class…

PWM Input …

discrete Outputs

Lifetime / delay,

Range,

…

Pin

Physical input voltage at an ECU-

Input voltage,Discrete Output,

Only for discrete Inputs and

(VoltageType, CurrentType, ResistanceType, BoolType) Each DataType has a given size:

[-12Volts...+12Volts] (voltage)

16 bits or 32 bits

Voltagemin = -12 Volts Voltagemax = 12 Volts Data Type : 16 bits Resolution => 24 / 65535

accuracy of +-3LSB

8/10/12/16 bits converter

ADC converter could have a 8/10/12/16 bits resolution

ADC converter could have an

ADC converter could be a a

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Expression Description Example*

A class represents a kind of electrical connection to the ECU. It could be for example an analogue, a discrete,…

It is the electrical signal on the pin of the

ECU with the rest of the electronic system

It is the **software representation** of a group of electrical signals from the same Class

Characteristics that can be Software (SW) and Hardware (HW) for each kind of Signals

The symbolic name of a signal is used by the IO Hardware Abstraction module to make a

*Expression Description Example*

Analogue: Datatype of the signal

This is a functional range and not an

Discrete: either bool or AUTOSAR defined

[lowerLimit...upperLimit] (Voltage, current),

For timing signals [0…upperLimit] (period), [-

This attribute for many Classes is dependent

This is the maximum possible resolution of

This is the accuracy of Hardware. It depends on hardware peripheral used for acquisition

It is the **software representation** of an electrical signal. A signal has attributes and a

**ECU pin** It is an hardware electrical connection of the

<span id="page-7-1"></span>**3.1 Expressions - general**

ECU

symbolic name

existing in a ECU

link (function, pin)

<span id="page-7-2"></span>**3.2 Expressions - signal attributes**

type (BoolType)

electrical range.) For analogue signals

(2datatypelength

[0...upperLimit] (resistance) For discrete signals [0,1]

100…100%] (Duty Cycle)

-1)

**Accuracy** It depends of hardware peripheral used for acquisition and/or generation.

the hardware (ADC)

and/or generation

on the range and the Data Type. Example: (upperLimit - lowerLimit) /

For the others is known and defined.

**Class**

**Electrical Signal**

**ECU Signals**

**ECU Signal group**

**Attributes**

**Symbolic name**

**Data Type** 

**Range**

**Resolution**

**Hardware Resolution**

**Hardware Accuracy**

8 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

a static check)

No valid information available Short to Power Supply Short to Ground Open Load Over Temperature Diagnosis OK

If a discrete signal is "TRUE", acquire an analogue signal

Physical LowState (Signal=True)

Delay = 100µs the command is set

Lifetime = 0 is a direct access Lifetime = 1000µs the value read is

Delay = 0 is a direct access

Physical HighState (Signal=False)

at maximum 1ms older

until 100µs elapse

Debounce 3 Samples,

Raw,

Wait 10ms,

windows (burst)

Enable or Disable

Available or non available

*Expression Description Example*

**Synchronization** A signal could be synchronize with another

**Access** Defines if the Signal is attached to a

Hardware Abstraction.

(time is in microseconds).

Only for **Inputs**:

from the register.

Only for **Outputs**:

module for this Signal.

reporting level changes.

tested thanks a dedicated pulse.

done while using the output.

microseconds)

immediately

signal or with an event like a trigger

and not configurable by users of IO

Inversion between the physical value and the logical value. This attribute is not visible

It is the maximum allowed age of the data

If Lifetime is 0, then the signal is directly get

It is the maximum allowed time until an

It defines if the Signal is provided as a raw value or if a filtering/debouncing method is included in the IO Hardware Abstraction

This attribute is only applicable to Discrete Inputs. It defines the capability (or not) of

This attribute means that the output shall be

If this attribute is not set, diagnosis will be

**Sampling Rate** Time period required to get a Signal value. Sampling rate for a sampling

output is actually set (time is in

If Delay is 0, then the signal is set

Get(Read) / Set(Write) feature.

Diagnosis capability of the functionality Diagnosis Not Supported (could be

**Diagnosis**

**Inversion**

**Lifetime**

**Delay**

**Filtering / Debouncing**

**Report Changes**

**Pulse Test**

9 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

Error & Failure detection

p

v

Sensor Hardware

<span id="page-9-0"></span>**4 Functional Overview**

<span id="page-9-1"></span>**4.1 IO Hardware Abstraction**

voltage divider, hardware inversion).

p

characteristic Overall tolerances of sensor

U(v)

Software

ECU Hardware

v

10 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

The IO Hardware Abstraction module abstracts from the signal path of the ECU hardware (Layout, Microcontroller Pins, Microcontroller external devices like IO ASIC). It provides a signal based interface to the upper software layer. It performs static abstraction and inversion (if needed) of values according to their physical representation at the inputs/outputs of the ECU hardware (compensation of static influences caused within the path between ECU IO and Microcontroller pin, e.g.

> **Pressure Sensor Software Component**

**AUTOSAR ECU Signal Interface**

RTE

**AUTOSAR interface**

**Firmware and Out of Scope**

ADC Driver

*gain, voltage division, signal inversion...*

ADC Hardware

v

/p

*Pressure sensor*

U(v)

AUTOSAR CP R19-11

• List of Attributes • Range • Resolution • Lifetime / Delay • …

The IO Hardware Abstraction module allows configuring each signal according to an

**Analoguein X X X X X - Xl X X O - - Analogueout X X X X X O Xd - - - O - Discretein X X F - - - Xl X X O - O DiscreteStatus X - F - - - Xl X - - - O Discretepow X X F - - O Xd - - - O - PWx Periodin X X X X X - Xl - - - - O PWx Periodout X X X X X O Xd - - - O - PWx Duty Cyclein X X F F X - Xl - - - - O PWx Duty Cycleout X X F F X O Xd - - - O -**

**X** means the Attribute is applicable to this Class of ECU Signal and shall be

**F** means the Attribute is applicable to this Class of ECU Signal but it is a fixed

**O** means the Attribute is optional to this Class of ECU Signal and depends on

**-** means the Attribute is not applicable or has no meaning to this Class of ECU

o **Xl** means the Age Attribute applicable is the Lifetime. o **Xd** means the Age Attribute applicable is the Delay.

**Failure Monitoring**

**Age (Lifetime/Delay)**

**Filtering /** 

**Debouncing**

**Sampling Rate**

**Report Feature**

**Pulse Test**

**Wakeup**

attributes list. Interfaces are AUTOSAR Standard.

**Signal Data Type Access BSW-Range**

**Attributes**

**Signal**

**Table legend**

configured.

standard value.

Signal.

a static configuration (disable/enable).

<span id="page-10-0"></span>**4.2 Overview of Attributes to qualify Signals**

**Unit BSW-Resolution**

11 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

SRS\_IoHwAb\_12319

SRS\_IoHwAb\_12232

SRS\_IoHwAb\_12449

SRS\_IoHwAb\_12452

SRS\_IoHwAb\_12242

SRS\_IoHwAb\_12455

SRS\_IoHwAb\_12409

SRS\_IoHwAb\_12323

SRS\_IoHwAb\_12338

SRS\_IoHwAb\_12455

SRS\_IoHwAb\_12451

SRS\_IoHwAb\_12248

SRS\_IoHwAb\_00002

SRS\_IoHwAb\_12453, SRS\_IoHwAb\_12454,

SRS\_IoHwAb\_00002, SRS\_IoHwAb\_12324, SRS\_IoHwAb\_12338, SRS\_IoHwAb\_12410, SRS\_IoHwAb\_12411, SRS\_IoHwAb\_12412, SRS\_IoHwAb\_12413, SRS\_IoHwAb\_12415

SRS\_IoHwAb\_12453, SRS\_IoHwAb\_12454,

SRS\_IoHwAb\_12414, SRS\_IoHwAb\_12416, SRS\_IoHwAb\_12417, SRS\_IoHwAb\_12445

SRS\_IoHwAb\_12419, SRS\_IoHwAb\_13900, SRS\_IoHwAb\_13901, SRS\_IoHwAb\_13902

<span id="page-11-0"></span>**5 Requirements Tracing**

RS\_BRF\_01000 AUTOSAR architecture shall

RS\_BRF\_01024 AUTOSAR shall provide naming rules for public symbols

RS\_BRF\_01048 AUTOSAR module design shall

RS\_BRF\_01056 AUTOSAR BSW modules shall

RS\_BRF\_01080 AUTOSAR shall allow access to

RS\_BRF\_01184 AUTOSAR shall support different methods of degradation

RS\_BRF\_01352 AUTOSAR RTE shall offer direct

RS\_BRF\_01384 AUTOSAR RTE shall support

RS\_BRF\_01632 AUTOSAR communication shall

RS\_BRF\_01856 AUTOSAR microcontroller

RS\_BRF\_01952 AUTOSAR IO Hardware Abstraction

RS\_BRF\_01968 AUTOSAR IO Hardware Abstraction

RS\_BRF\_02000 AUTOSAR IO Hardware Abstraction

RS\_BRF\_02016 AUTOSAR shall provide

RS\_BRF\_02024 AUTOSAR shall provide

RS\_BRF\_02144 AUTOSAR diagnostic shall provide

external testers

from unauthorized use

connected I/O devices

internal MCU configuration

of signals

signals

operation

devices

multitasking environment

provide standardized interfaces

dependent layer

**Requirement Description Satisfied by**

organize the BSW in a hardware independent and a hardware

support modules to cooperate in a

internal and external peripheral

read/write data access, and alternatively pre-read data before a runnable is called and post-write

support data consistency of groups

abstraction shall provide access to

shall support standardized modes for

shall support edge triggered I/O

shall protect hardware against illegal

mechanisms to protect the system from unauthorized modification

mechanisms to protect the system

standardized diagnostic services for

data after the runnable returns

automatic range checks of data

12 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

SRS\_IoHwAb\_12339, SRS\_IoHwAb\_13900, SRS\_IoHwAb\_13901, SRS\_IoHwAb\_13902,

SRS\_IoHwAb\_12418

SRS\_IoHwAb\_13904

SRS\_IoHwAb\_13903

SRS\_IoHwAb\_12452

SRS\_IoHwAb\_12450

RS\_BRF\_02160 AUTOSAR diagnostic shall allow

RS\_BRF\_02168 AUTOSAR diagnostics shall provide

RS\_BRF\_02176 AUTOSAR error handling shall

intended behavior

RS\_BRF\_02224 AUTOSAR shall support run-time hardware tests

RS\_BRF\_02272 AUTOSAR shall offer tracing of

application software behavior

functionality of the ECU

external testers to control active

a central classification and handling of abnormal operative conditions

distinguish between defined abnormal operative conditions and unexpected exceptions from

13 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

<span id="page-13-0"></span>**6 Requirement Specification**

<span id="page-13-1"></span>**6.1 Functional Requirements**

**6.1.1 IO Hardware Abstraction**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01352)

⌋(RS\_BRF\_01384)

**6.1.1.1 General**

⌈

⌈

⌈

14 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**6.1.1.1.3 [SRS\_IoHwAb\_12411] The IO Hardware Abstraction module shall provide a service to read an output voltage with specific attributes**

**6.1.1.1.1 [SRS\_IoHwAb\_12409] The IO Hardware Abstraction module shall** 

*Description:* The IO Hardware Abstraction module shall provide values within one static

Analogue Signals => [lowerLimit...upperLimit]

**6.1.1.1.2 [SRS\_IoHwAb\_12410] The IO Hardware Abstraction module shall provide a service to read an input voltage with specific attributes**

*Description:* The IO Hardware Abstraction module shall provide a service to read an input

Resolution: VoltageType / (upperLimit - lowerLimit)

Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

range for each Signal. This range is independent of the basic software driver

Range: [lowerLimit...upperLimit], lowerLimit and upperLimit can be

**provide values within one static range for each Signal**

with (lowerLimit = - UpperLimit

voltage with these attributes: DataType: VoltageType,

 Accuracy: HW delivers Synchronization: Yes / No

*Use Case:* To control a component / sensor responding with voltage.

*Rationale:* Basic functionality of IO Hardware Abstraction

negative ( [-5Volts, -3Volts]

Lifetime: x = delayed of x microseconds

Sampling Rate: x: sample every x µs

or with (lowerLimit = 0) *Rationale:* Support of a wide range with a high resolution

scaling factor. Examples:

*Description:* The IO Hardware Abstraction module shall provide a service to control a

o No valid information available o Short to Power Supply o Short to Ground o Open Load o Over Temperature o Diagnosis OK Synchronization: Yes / No

Delay: x = delayed of x microseconds

**6.1.1.1.4 [SRS\_IoHwAb\_12413] The IO Hardware Abstraction module shall provide a service to read an input current with specific attributes**

*Description:* The IO Hardware Abstraction module shall provide a service to read an input

Lifetime: x = delayed of x microseconds

Sampling Rate: x: sample every x µs

current with these attributes: DataType: CurrentType

 Accuracy: HW delivers Synchronization: Yes / No

*Rationale:* Basic functionality of IO Hardware Abstraction *Use Case:* To control a component / sensor driven by current.

Resolution: VoltageType / (upperLimit - lowerLimit)

Range: [lowerLimit...upperLimit], lowerLimit can be negative

Abstract the generation of an analogue signal by usage of PWM

Range: [lowerLimit…upperLimit], lowerLimit can be negative

Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

Resolution: CurrentType / (upperLimit - lowerLimit)

Diagnosis: The IO Hardware Abstraction module is able to detect the

o Diagnosis Not Supported (could be a static check)

output voltage with these attributes: DataType: VoltageType

Accuracy: HW delivers

following failures:

*Type:* Valid

*Rationale:* Basic functionality *Use Case:* ECU supply

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**attributes**

⌋( RS\_BRF\_01352)

⌋( RS\_BRF\_01352)

⌈

⌈

15 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**6.1.1.1.5 [SRS\_IoHwAb\_12415] The IO Hardware Abstraction module shall** 

**provide a service to measure a connected resistance using specific** 

*Description:* The IO Hardware Abstraction module shall provide a service to measure a connected resistance using these attributes:

Lifetime: x = delayed of x microseconds

**6.1.1.1.6 [SRS\_IoHwAb\_12412] The IO Hardware Abstraction module shall** 

*Description:* The IO Hardware Abstraction module shall provide a service to get/read a

Lifetime: x = delayed of x microseconds

**6.1.1.1.7 [SRS\_IoHwAb\_12324] The IO Hardware Abstraction module shall offer a service to Get / Read simultaneously several discrete inputs**

*Description:* The AUTOSAR IO Hardware Abstraction module shall offer a service to Get

configurable. This is limited to a physical portt. *Rationale:* All inputs belong to the same functionality or the same enhanced onboard

/ Read simultaneously several discrete inputs. The number of inputs shall be

 Sampling Rate: x: sample every x µs Change Reporting: Enable or Disable

Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

discrete input with these attributes:

 DataType: boolean Range: 0 or 1

Accuracy: 1 bit

*Rationale:* Basic functionality of IO Hardware Abstraction *Use Case:* Get/Read a logical value (0 / 1) from a ECU pin

chip.

*Use Case:* For motor control but also for runtime optimization

Resolution: Logical State

Synchronization: Yes / No

**provide a service to get/read a discrete input with specific attributes**

Sampling Rate: x: sample every x µs

 Range: [lowerLimit…upperLimit], lowerLimit is null or positive Resolution: ResistanceType / (upperLimit - lowerLimit)

Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

DataType: ResistanceType

 Accuracy: HW delivers Synchronization: Yes / No

*Rationale:* Basic functionality of IO Hardware Abstraction

*Use Case:* Measurement of temperature sensor

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01352)

⌋( RS\_BRF\_01352)

⌈

⌈

16 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

*Supporting Material:* --

**input changes**

*Rationale:* To ensure a real time behavior

brake pedal.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* Basic functionality

*Dependencies:* -- *Supporting Material:* --

**attributes**

*Type:* Valid

⌋( RS\_BRF\_02000)

⌈

⌋( RS\_BRF\_02272)

⌋( RS\_BRF\_01352)

⌈

⌈

17 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**6.1.1.1.10 [SRS\_IoHwAb\_12418] The IO Hardware Abstraction module shall** 

**provide a service to control a discrete powered output with specific**

**6.1.1.1.8 [SRS\_IoHwAb\_12450] The IO Hardware Abstraction module shall** 

*Description:* The IO Hardware Abstraction module shall provide a mechanism to report to

*Use Case:* To detect a sensor activity and react in time for example about wiping and

**6.1.1.1.9 [SRS\_IoHwAb\_12419] The IO Hardware Abstraction module shall provide a service to monitor hardware failure and to set a status**

*Description:* The IO Hardware Abstraction module shall provide a service to monitor

o No valid information available o Short to Power Supply o Short to Ground o Open Load o Over Temperature o Diagnosis OK Synchronization: Yes / No

Lifetime: x = delayed of x microseconds

Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

hardware failure and to set a status:

DataType: StatusType

Range:

*Use Case:* Know the actual relay/lamp output state

**provide a mechanism to report to the Signal Client, when a discrete** 

the Signal Client, when a discrete input changes. This functionality is only available in case of Change Reporting attribute is enabled for this Signal.

Diagnosis: The IO Hardware Abstraction module is able to detect the

A simple Output (without powered) is a subset of Powered Outputs with Diagnosis attribute always as "Diagnosis Not Supported (could be a static

update simultaneously several discrete outputs. The number of outputs shall

period time between two falling or rising edges on a Signal using these

o Diagnosis Not Supported (could be a static check)

*Description:* The IO Hardware Abstraction module shall provide a service to control a discrete powered output with these attributes:

> o No valid information available o Short to Power Supply o Short to Ground o Open Load o Over Temperature o Diagnosis OK Synchronization: Yes / No

> Delay: x = delayed of x microseconds

**6.1.1.1.11 [SRS\_IoHwAb\_12323] The IO Hardware Abstraction module shall offer a service to update simultaneously several discrete outputs**

*Description:* The AUTOSAR IO Hardware Abstraction module shall offer a service to

be configurable. This is limited to a physical port. *Rationale:* All outputs belong to the same functionality or the same enhanced onboard

**6.1.1.1.12 [SRS\_IoHwAb\_12417] The IO Hardware Abstraction module shall** 

**provide a service to measure the period time between two falling or** 

 DataType: boolean Range: 0 or 1

Accuracy: 1 bit

check)"

chip.

**rising edges on a Signal**

attributes:

DataType: PeriodType

*Use Case:* For synchronization and for runtime optimization

*Rationale:* Basic functionality

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01632)

⌋( RS\_BRF\_02160)

⌈

⌈

*Use Case:* Relay control, lamp control

Resolution: Logical State

following failures:

18 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

*Description:* The IO Hardware Abstraction module shall provide a service to measure the

Range: [lowerLimit…upperLimit], lowerLimit is null or positive

Resolution: PeriodType / (upperLimit - lowerLimit)

Lifetime: x = delayed of x microseconds

**6.1.1.1.13 [SRS\_IoHwAb\_12416] The IO Hardware Abstraction module shall** 

*Description:* The IO Hardware Abstraction module shall provide a service to control the

Resolution: PeriodType / (upperLimit - lowerLimit)

o No valid information available o Short to Power Supply o Short to Ground o Open Load o Over Temperature o Diagnosis OK Synchronization: Yes / No

Delay: x = delayed of x microseconds

**6.1.1.1.14 [SRS\_IoHwAb\_12414] The IO Hardware Abstraction module shall** 

*Description:* The IO Hardware Abstraction module shall provide a service to control the

**provide a service to control the ratio between the active level and the** 

ratio between the active level and the inactive level of a periodic output

**provide a service to control the period time between two falling or** 

period time between two falling or rising edges on a Signal using these

Range: [lowerLimit…upperLimit], lowerLimit is null or positive

o Diagnosis Not Supported (could be a static check)

Accuracy: HW delivers

*Rationale:* Basic functionality of IO Hardware Abstraction

*Use Case:* Measure the period of a PWM sensor

**rising edges on a Signal using**

attributes:

Diagnosis:

*Rationale:* Basic functionality of IO Hardware Abstraction *Use Case:* Control the period of a PWM output signal

**inactive level of a periodic output signal**

Signal using these attributes: DataType: DutyCycleType Range: [-100%…+100%] Resolution: to be defined Accuracy: HW delivers

DataType: PeriodType

Accuracy: HW delivers

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01968)

⌈

⌋( RS\_BRF\_01968)

⌈

19 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

the level of the hardware (negative duty cycle = to the left, positive duty cycle

ratio between the active level and the inactive level of a periodic input Signal

Synchronization: Yes / No

*Rationale:* Basic functionality of IO Hardware Abstraction

= to the right)

**inactive level of a periodic input signal**

using these attributes:

*Rationale:* Basic functionality of IO Hardware Abstraction

**synchronous signal access functions**

*Rationale:* Abstraction of different mechanisms.

*Use Case:* Access to the buffer of a cyclic ADC conversion.

 DataType: DutyCycleType Range: [-100%…+100%] Resolution: 100 / M Accuracy: HW delivers

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**signals**

⌋( RS\_BRF\_01352, RS\_BRF\_01856)

⌋( RS\_BRF\_01968)

*Use Case:* ICU requirement

⌋( RS\_BRF\_01968)

⌈

⌈

⌈

Delay: x = delayed of x microseconds

*Use Case:* A negative range is justified to allow for instance a motor direction control on

**6.1.1.1.15 [SRS\_IoHwAb\_12445] The IO Hardware Abstraction module shall** 

*Description:* The IO Hardware Abstraction module shall provide a service to measure the

Lifetime: x = delayed of x microseconds

**6.1.1.1.16 [SRS\_IoHwAb\_12338] The IO Hardware Abstraction shall provide** 

*Description:* The IO Hardware Abstraction shall provide synchronous signal access

functions (signal access) even if the sampling is asynchronous.

**provide a service to measure the ratio between the active level and the** 

20 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**6.1.1.1.17 [SRS\_IoHwAb\_00002] The I/O Hardware Abstraction shall provide** 

**an interface to the DCM that allows to control and read the configured** 

allows to control and read the configured signals. The interface shall

o IOHWAB\_RESETTODEFAULT: Lock the signal and set it to a

o IOHWAB\_ADJUSTMENT: Lock the signal and adjust it to a value

o IOHWAB\_FREEZE: Lock the signal to the current value

IoHwAb-internal buffer, whose value can be adjusted by the DCM.

read the signals (in any signal state set by the 'control-functionality')

Locking a signal means, that the certain signal is software-locked towards the SW-C, i.e. the SW-C's requests have no effect on the hardware in the

Nevertheless, the DCM shall have full access to the hardware. In case C/Scommunication is used for input signals, it might be necessary to have a

*Description:* The I/O Hardware Abstraction shall provide an interface to the DCM that

 control the signals by setting the following states: o IOHWAB\_CONTROLTOECU: Unlock the signal

implement the following functionalities:

configured default value

given by the DCM module

**6.1.1.2.1 [SRS\_IoHwAb\_12232] A Symbolic Name for each Signal shall be** 

*Description:* The IO Hardware Abstraction shall allow to configure statically an unique

*Rationale:* No change in the upper layers when changing the hardware allocation.

Symbolic Name for each Signal.

locked state.

*Rationale:* Diagnosis of I/O signals via DCM

*Use Case:* System Diagnosis

⌋( RS\_BRF\_01352,RS\_BRF\_02144)

*Dependencies:* -- *Supporting Material:* --

**6.1.1.2 Configuration**

**unique**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01024)

*Use Case:* Flexible ECU-Design

**independent of physical level**

⌈

⌈

*Type:* Valid

21 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

*Description:* The AUTOSAR IO Hardware Abstraction module shall be independent of

provide only logical level to the upper layer for digital IO.

physical level ( i.e. : output command active at low state or high state ) and

**6.1.1.2.2 [SRS\_IoHwAb\_12319] The IO Hardware Abstraction module shall be** 

*Rationale:* Independency between users and hardware design

*Rationale:* Control without time delay a group of signal

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**6.1.1.3 Normal Operation**

**Signals**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**6.1.1.4 Diagnostic Functions**

They shall help to understand the following requirements.

⌋(RS\_BRF\_01080)

⌋(RS\_BRF\_01048)

⌋(RS\_BRF\_01000)

⌈

⌈

*Use Case:* For instance, doors could be OPEN / CLOSE and theses states are independent of real hardware input status (0v, 5v, 12v)

**6.1.1.2.3 [SRS\_IoHwAb\_12449] The IO Hardware Abstraction shall be able to** 

*Description:* The IO Hardware Abstraction shall be able to handle more than one

**6.1.1.3.1 [SRS\_IoHwAb\_12242] The IO Hardware Abstraction shall hide any** 

*Description:* The IO Hardware Abstraction shall hide any communication over ECU

*Rationale:* It shall be no difference for the upper layers, if a port is connected directly to

ECU is abstracted by this interface.

the Microcontroller or an onboard ASIC.

**communication over ECU internal onboard peripherals to access** 

electrical signal simultaneously. The definition of a group is done during the configuration step. Signals belonging to a group have always the same type.

internal onboard peripherals to access Signals. The Signal routing on the

**handle more than one electrical signal simultaneously**

22 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

The following schematics show output driver stages and their diagnostic capability.

Load

Load

+Ubat

23 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**Concept scheme for diagnostic of digital output by digital monitor line of a single driver stage**

supervisor &

protection

**Concept scheme for diagnostic of digital output by analogue monitor line**

+Ubat

Control

analog Monitor

Control

digital Status

Load 1

Load 2

24 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**Concept scheme for diagnostic of digital output by digital monitor line of a n-channel driver stage.**

supervisor &

Control 1

Control 2

digital Status 1/2 protection

**6.1.1.4.1 [SRS\_IoHwAb\_13900] The IO Hardware Abstraction shall detect a** 

*Description:* The IO Hardware Abstraction shall detect a failure short circuit to the ground,

*Use Case:* Analog monitoring of a discrete load signal, Fault detection for diagnosis and/or software driven driver stage protection

**6.1.1.4.2 [SRS\_IoHwAb\_13901] The IO Hardware Abstraction shall detect a** 

*Description:* The IO Hardware Abstraction shall detect a failure short circuit to +UBat,

*Use Case:* Analog monitoring of a discrete load signal, Fault detection for diagnosis and

according to the hardware capabilities

*Supporting Material:* Specific Hardware Design : existing diagnostic monitoring.

/ or error reaction

**failure short circuit to +UBat, according to the hardware capabilities**

according to the hardware capabilities

*Supporting Material:* Specific Hardware Design : existing diagnostic monitoring.

**capabilities**

*Rationale:* Basic functionality

⌋(RS\_BRF\_02000,RS\_BRF\_02168)

*Rationale:* Basic functionality

⌋( RS\_BRF\_02000,RS\_BRF\_02168)

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌈

⌈

**failure short circuit to the ground, according to the hardware** 

+Ubat

**6.1.1.4.3 [SRS\_IoHwAb\_13902] The IO Hardware Abstraction shall detect an** 

*Description:* The IO Hardware Abstraction shall detect an open circuit, according to the

*Use Case:* Analog monitoring of a discrete load signal, Fault detection for diagnosis and

**6.1.1.4.4 [SRS\_IoHwAb\_13903] The IO Hardware Abstraction shall detect a** 

*Description:* The IO Hardware Abstraction shall detect a failure over load. This detection is done if controlled Output Signal is activated.

*Use Case:* Analog monitoring of a discrete load signal, Fault detection for diagnosis and

**6.1.1.4.5 [SRS\_IoHwAb\_13904] The IO Hardware Abstraction shall detect an**

*Description:* The IO Hardware Abstraction shall detect an over temperature. This detection is done if controlled Output Signal is activated.

**open circuit, according to the hardware capabilities**

*Supporting Material:* Specific Hardware Design : existing diagnostic monitoring.

hardware capabilities

/ or error reaction

/ or error reaction

*Supporting Material:* Specific Hardware Design : Diagnostic monitoring.

*Supporting Material:* Specific Hardware Design : Diagnostic monitoring.

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**6.1.1.5 Fault operation**

⌋(RS\_BRF\_02168)

⌋(RS\_BRF\_02176)

*Rationale:* Basic functionality

⌋( RS\_BRF\_02000,RS\_BRF\_02168)

**failure over load**

*Rationale:* Basic functionality

**over temperature**

*Rationale:* Basic functionality

**the ECU hardware safe**

25 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**6.1.1.5.1 [SRS\_IoHwAb\_12248] The IO Hardware Abstraction module shall keep** 

The IO Hardware Abstraction shall be able to cut off an output signal when a failure is detected on this output. This will be done in order to protect the

an output on again that has been switched off for hardware protection

Such a strategy to recover a failure shall be defined in a Software

*Description:* The IO Hardware Abstraction module shall keep the ECU hardware safe.

*Use Case:* Short circuit to the ground, short circuit to the supply, over temperature, overload. Deactivation of the output after three orders.

**6.1.1.5.2 [SRS\_IoHwAb\_12451] The IO Hardware Abstraction module shall not** 

*Description:* The IO Hardware Abstraction module shall not decide on its own to switch

**6.1.1.5.3 [SRS\_IoHwAb\_12452] The IO Hardware Abstraction module shall offer an interface to trigger an output after an output has been cut off**

*Description:* The IO Hardware Abstraction module shall offer an interface to trigger an

output after an output has been cut off.

**decide on its own to switch an output on again that has been switched** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Rationale:* Detect electrical defaults

⌋(RS\_BRF\_01056,RS\_BRF\_02224)

⌋(RS\_BRF\_02016)

⌋(RS\_BRF\_02024)

⌈

⌈

hardware. *Rationale:* Protection against ECU deterioration.

**off for hardware protection reasons**

reasons.

*Rationale:* Strategies are included in SW-C

Component.

26 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

**6.1.1.6.1 [SRS\_IoHwAb\_12453] Encapsulation of power state preparation shall** 

*Description:* In case power control on the peripherals is implemented, IoHwAbstraction

*Rationale:* It is necessary to create an encapsulation which allows to map an

made effective.

*Supporting Material:* Concept Proposal 596: ECU Degradation

shall define an API for each application Power Mode, in which all perpheral power state transitions relevant to the given application power mode are

application power mode, eventually valid for different ECUs on the vehicle system, to the power state of each peripheral on each ECU. In this way the setting phase for a given power mode can be atomically executed, so that all

shall define an API for each application Power Mode, in which all peripheral power state transitions relevant to the given application power mode are to

application power mode, eventually valid for different ECUs on the vehicle system, to the power state of each peripheral on each ECU. In this way the preparation phase for a given power mode can be atomically executed.

shall define a callback for each power state of each peripheral needed to

HW peripheral transition to the validpower state synchronously.

**6.1.1.6.2 [SRS\_IoHwAb\_12454] Encapsulation of power state setting shall be** 

*Description:* In case power control on the peripherals is implemented, IoHwAbstraction

*Rationale:* It is necessary to create an encapsulation which allows to map an

be prepared (power state preparation).

**6.1.1.6 Power state transitions**

**be available**

*Type:* Valid

⌋ (RS\_BRF\_01952, RS\_BRF\_01184)

⌋( RS\_BRF\_01952, RS\_BRF\_01184)

**available**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌈

⌈

⌈

27 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

implement a given Application Power Mode.

*Description:* In case power control on the peripherals is implemented, IoHwAbstraction

**6.1.1.6.3 [SRS\_IoHwAb\_12455] Callback notification for each power state**

**preparation completion shall be provided**

*Supporting Material:* Concept Proposal 596: ECU Degradation

28 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -

⌋( RS\_BRF\_01952, RS\_BRF\_01184)

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02168)

⌈

<span id="page-27-0"></span>**6.2 Non-Functional Requirements (Qualities)**

*Supporting Material:* Concept Proposal 596: ECU Degradation

constraints.

*Use Case:* A lot of time constraints e.g. reaction after a pushed button

*Rationale:* Fulfill the request reaction times.

**given worst case delay time for each signal**

**6.2.1 [SRS\_IoHwAb\_12339] The IO Hardware Abstraction shall guarantee a** 

*Rationale:* It is necessary to decouple the preparation and the setting phase of a power

peripherals to check when the power state can be set.

*Description:* The IO Hardware Abstraction shall guarantee a given worst case delay time

for each signal. The time can be used for the evaluation of the time

transition. In this way the IoHwAbs or CDD can avoid polling the state of all

<span id="page-28-0"></span>**7 References**

<span id="page-28-1"></span>**7.1 Deliverables of AUTOSAR**

[2] Software Standardization Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

[1] Layered Software Architecture

29 of 29 Document ID 75: AUTOSAR\_SRS\_IOHWAbstraction - AUTOSAR confidential -