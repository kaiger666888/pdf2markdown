**Document Title** Requirements on I/O Hardware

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

1 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

**Document Identification No** 75

Abstraction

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

• Removed related standards and norms

• Requirement Tracing section added

• Formal rework of requirement tracing

• Added three power state transitions.

• Incorporated requirements for ECU

TPS\_standardization templates

• Uniqueness restriction of the module

• New feature: 'Functional Diagnostics'

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

4

• Editorial changes

• Editorial changes

degradation

interface

• Updated according to

has been removed

• Legal disclaimer revised

• Legal disclaimer revised

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration • Initial release

2 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-9-0) 10

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[3.1 Expressions - general](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Expressions - signal attributes](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 IO Hardware Abstraction](#page-9-2) . . . . . . . . . . . . . . . . . . . . . 10 [4.1.2 Overview of Attributes to qualify Signals](#page-10-0) . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 IO Hardware Abstraction](#page-11-1) . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.1 General](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.2 Configuration](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2.1.3 Normal Operation](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [4.2.1.4 Diagnostic Functions](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [4.2.1.5 Fault operation](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [4.2.1.6 Power state transitions](#page-28-0) . . . . . . . . . . . . . . . . . . 29

[4.3 Non-Functional Requirements \(Qualities\)](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [4.3.1 \[SRS\\_IoHwAb\\_12339\] The IO Hardware Abstraction shall](#page-29-1)

[5 Requirements Tracing](#page-30-0) 31

[6 References](#page-32-0) 33

[A Change history of AUTOSAR traceable items](#page-33-0) 34

[lease R24-11](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [A.1.1 Added Requirements in R24-11](#page-33-2) . . . . . . . . . . . . . . . . . 34 [A.1.2 Changed Requirements in R24-11](#page-33-3) . . . . . . . . . . . . . . . . 34 [A.1.3 Deleted Requirements in R24-11](#page-33-4) . . . . . . . . . . . . . . . . . 34

[lease R23-11](#page-33-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [A.2.1 Added Requirements in R23-11](#page-33-6) . . . . . . . . . . . . . . . . . 34 [A.2.2 Changed Requirements in R23-11](#page-33-7) . . . . . . . . . . . . . . . . 34 [A.2.3 Deleted Requirements in R23-11](#page-33-8) . . . . . . . . . . . . . . . . . 34

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-33-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-33-5)

4 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

[guarantee a given worst case delay time for each signal](#page-29-1) . . . . 30

**Contents**

This document defines general rules and formats for requirements specification within

• General requirements which apply to all modules of the Microcontroller and ECU

First scope for specification of requirements on basic software module are systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

AUTOSAR. It shall be used as a basis for each requirements document.

• General requirements on Basic Software Modules (other document)

The requirements are structured in the following way:

• Module specific requirements (this document)

Abstraction Layers (this document)

<span id="page-4-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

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

6 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[1\]](#page-32-1)).

Traceability ([\[1\]](#page-32-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

provides.)

<span id="page-6-0"></span>**2.2 Requirements structure**

Functional Requirements:

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialization

the following headlines (where applicable):

Analogue Class, Discrete Class...

Input ...

Outputs

Range,

...

Lifetime / delay,

Type, BoolType)

bits or 32 bits

Input voltage,Discrete Output, PWM

Only for discrete Inputs and discrete

(VoltageType, CurrentType, Resistance

Each DataType has a given size: 16

[-12Volts...+12Volts] (voltage)

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

<span id="page-7-1"></span>**3.1 Expressions - general**

straction that are not included in the AUTOSAR Glossary [\[2\]](#page-32-2).

Expression Description Example

with the rest of the electronic system

electrical signals from the same Class

the ECU. It could be for example an analogue, a

signal. A signal has attributes and a symbolic name

Hardware (HW) for each kind of Signals existing in a

Hardware Abstraction module to make a link

Expression Description Example

Discrete: either bool or AUTOSAR defined type

For analogue signals [lowerLimit...upperLimit] (Voltage, current), [0...upperLimit] (resistance)

For timing signals [0..upperLimit] (period),

5

8 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

Electrical Signal It is the electrical signal on the pin of the ECU Physical input voltage at an ECU-Pin

**Table 3.1: Expressions - general**

Class A class represents a kind of electrical connection to

ECU pin It is an hardware electrical connection of the ECU

ECU Signals It is the **software representation** of an electrical

ECU Signal group It is the **software representation** of a group of

Attributes Characteristics that can be Software (SW) and

Symbolic name The symbolic name of a signal is used by the IO

(function, pin)

ECU

<span id="page-7-2"></span>**3.2 Expressions - signal attributes**

Data Type Analogue: Datatype of the signal

(BoolType)

Range This is a functional range and not an electrical range.)

For discrete signals [0,1]

[-100..100%] (Duty Cycle)

discrete,...

The glossary below includes acronyms and abbreviations relevant to SRS IOHWAb-

Voltagemin = -12 Volts Voltagemax = 12 Volts Data Type : 16 bits Resolution => 24 / 65535

16 bits resolution

of +-3LSB

bits converter

static check)

an analogue signal

maximum 1ms older

until 100µs elapse

Debounce 3 Samples,

Enable or Disable

Available or non available

Raw,

Wait 10ms,

(burst)

ADC converter could have a 8/10/12/

ADC converter could have an accuracy

ADC converter could be a a 8/10/12/16

If a discrete signal is "TRUE", acquire

Physical HighState (Signal=False) Physical LowState (Signal=True)

Lifetime = 1000µs the value read is at

Lifetime = 0 is a direct access

Delay = 0 is a direct access Delay = 100µs the command is set

No valid information available Short to Power Supply Short to Ground Open Load Over Temperature Diagnosis OK

4

Expression Description Example

For the others is known and defined.

acquisition and/or generation.

Synchronization A signal could be synchronize with another signal or with an event like a trigger

> value. This attribute is not visible and not configurable by users of IO Hardware Abstraction.

It is the maximum allowed age of the data (time is in

If Lifetime is 0, then the signal is directly get from the

It is the maximum allowed time until an output is

If Delay is 0, then the signal is set immediately

defines the capability (or not) of reporting level

If this attribute is not set, diagnosis will be done

a filtering/debouncing method is included in the IO Hardware Abstraction module for this Signal.

Sampling Rate Time period required to get a Signal value. Sampling rate for a sampling windows

**Table 3.2: Expressions - signal attributes**

9 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

actually set (time is in microseconds)

Filtering / Debouncing It defines if the Signal is provided as a raw value or if

Report Changes This attribute is only applicable to Discrete Inputs. It

Pulse Test This attribute means that the output shall be tested thanks a dedicated pulse.

while using the output.

changes.

Access Defines if the Signal is attached to a Get(Read) / Set(Write) feature. Inversion Inversion between the physical value and the logical

microseconds).

register.

Lifetime Only for **Inputs**:

Delay Only for **Outputs**:

Example: (upperLimit - lowerLimit) / (2datatypelength

hardware peripheral used for acquisition and/or

Diagnosis Diagnosis capability of the functionality Diagnosis Not Supported (could be a

Resolution This attribute for many Classes is dependent on the range and the Data Type.

Hardware Resolution This is the maximum possible resolution of the hardware (ADC)

Hardware Accuracy This is the accuracy of Hardware. It depends on

generation

Accuracy It depends of hardware peripheral used for

-1)

<span id="page-9-0"></span>**4 Requirements Specification**

on I/O Hardware Abstraction.

<span id="page-9-1"></span>**4.1 Functional Overview**

<span id="page-9-2"></span>**4.1.1 IO Hardware Abstraction**

inversion).

This chapter describes all requirements driving the work to define the Requirements

The IO Hardware Abstraction module abstracts from the signal path of the ECU hardware (Layout, Microcontroller Pins, Microcontroller external devices like IO ASIC). It provides a signal based interface to the upper software layer. It performs static abstraction and inversion (if needed) of values according to their physical representation at the inputs/outputs of the ECU hardware (compensation of static influences caused within the path between ECU IO and Microcontroller pin, e.g. voltage divider, hardware

**Figure 4.1**

10 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

The IO Hardware Abstraction module allows configuring each signal according to an

BSW-Resolution

Analoguein X X X X X - Xl X X O - - Analogueout X X X X X O Xd - - - O - Discretein X X F - - - Xl X X O - O DiscreteStatus X - F - - - Xl X - - - O Discretepow X X F - - O Xd - - - O - PWx Periodin X X X X X - Xl - - - - O PWx Periodout X X X X X O Xd - - - O - PWx Duty Cyclein X X F F X - Xl - - - - O PWx Duty Cycleout X X F F X O Xd - - - O -

• X means the Attribute is applicable to this Class of ECU Signal and shall be

• F means the Attribute is applicable to this Class of ECU Signal but it is a fixed

• O means the Attribute is optional to this Class of ECU Signal and depends on a

• - means the Attribute is not applicable or has no meaning to this Class of ECU

11 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

**–** Xl means the Age Attribute applicable is the Lifetime.

**–** Xd means the Age Attribute applicable is the Delay.

Failure Monitoring

Age Filtering / Debouncing

Sampling

Report Feature

Pulse Test Wakeup

 Rate

(Lifetime/Delay)

attributes list. Interfaces are AUTOSAR Standard.

<span id="page-10-0"></span>**4.1.2 Overview of Attributes to qualify Signals**

BSW-Range

Unit

Access

Signal Data Type

Signal \Attributes

Table legend

configured.

standard value.

Signal.

static configuration (disable/enable).

<span id="page-11-3"></span>**[SRS\_IoHwAb\_12409] The IO Hardware Abstraction module shall provide values**

12 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

Analogue Signals => [lowerLimit...upperLimit]

with (lowerLimit = - UpperLimit

or with (lowerLimit = 0) *Rationale:* Support of a wide range with a high resolution

The IO Hardware Abstraction module shall provide values within one static range for each Signal. This range is independent of the basic software driver

<span id="page-11-0"></span>**4.2 Functional Requirements**

**within one static range for each Signal** *Upstream requirements:* [RS\\_BRF\\_01384](#page-30-1)

> scaling factor. Examples:

<span id="page-11-1"></span>**4.2.1 IO Hardware Abstraction**

<span id="page-11-2"></span>**4.2.1.1 General**

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

–

d

<span id="page-12-0"></span>**[SRS\_IoHwAb\_12410] The IO Hardware Abstraction module shall provide a ser-**

• Resolution: VoltageType / (upperLimit - lowerLimit)

• Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

<span id="page-12-1"></span>**[SRS\_IoHwAb\_12411] The IO Hardware Abstraction module shall provide a ser-**

• Range: [lowerLimit...upperLimit], lowerLimit can be negative

• Diagnosis: The IO Hardware Abstraction module is able to detect the

5

• Resolution: VoltageType / (upperLimit - lowerLimit)

**–** Diagnosis Not Supported (could be a static check)

5

13 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

The IO Hardware Abstraction module shall provide a service to control a output

• Lifetime: x = delayed of x microseconds

• Sampling Rate: x: sample every x µs

*Use Case:* To control a component / sensor responding with voltage.

The IO Hardware Abstraction module shall provide a service to read an input

• Range: [lowerLimit...upperLimit], lowerLimit and upperLimit can be negative (

**vice to read an input voltage with specific attributes**

voltage with these attributes: • DataType: VoltageType,

[-5Volts, -3Volts]

• Accuracy: HW delivers • Synchronization: Yes / No

*Rationale:* Basic functionality of IO Hardware Abstraction

**vice to read an output voltage with specific attributes**

voltage with these attributes: • DataType: VoltageType

• Accuracy: HW delivers

**–** No valid information available

**–** Short to Power Supply

following failures:

**–** Short to Ground

*Upstream requirements:* [RS\\_BRF\\_01352](#page-30-2)

d

*Description:*

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01352](#page-30-2)

*Supporting Material:*

*Description:*

c

d

4

Abstract the generation of an analogue signal by usage of PWM

<span id="page-13-0"></span>**[SRS\_IoHwAb\_12413] The IO Hardware Abstraction module shall provide a ser-**

• Range: [lowerLimit..upperLimit], lowerLimit can be negative

• Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

14 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

• Resolution: CurrentType / (upperLimit - lowerLimit)

• Lifetime: x = delayed of x microseconds

• Sampling Rate: x: sample every x µs

The IO Hardware Abstraction module shall provide a service to read an input

**–** Open Load

ECU supply

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01352](#page-30-2)

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

–

*Supporting Material:*

c

c

d

*Dependencies:* –

**–** Over Temperature **–** Diagnosis OK

**vice to read an input current with specific attributes**

current with these attributes: • DataType: CurrentType

• Accuracy: HW delivers • Synchronization: Yes / No

*Rationale:* Basic functionality of IO Hardware Abstraction *Use Case:* To control a component / sensor driven by current.

• Synchronization: Yes / No

• Delay: x = delayed of x microseconds

4

<span id="page-14-1"></span>**[SRS\_IoHwAb\_12415] The IO Hardware Abstraction module shall provide a ser-**

• Range: [lowerLimit..upperLimit], lowerLimit is null or positive

• Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

<span id="page-14-0"></span>**[SRS\_IoHwAb\_12412] The IO Hardware Abstraction module shall provide a ser-**

The IO Hardware Abstraction module shall provide a service to get/read a

• Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

5

15 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

• Resolution: ResistanceType / (upperLimit - lowerLimit)

The IO Hardware Abstraction module shall provide a service to measure a

**vice to measure a connected resistance using specific attributes**

connected resistance using these attributes:

• Lifetime: x = delayed of x microseconds

• Sampling Rate: x: sample every x µs

• DataType: ResistanceType

• Accuracy: HW delivers • Synchronization: Yes / No

*Rationale:* Basic functionality of IO Hardware Abstraction

**vice to get/read a discrete input with specific attributes**

• DataType: boolean

• Resolution: Logical State

• Synchronization: Yes / No

• Lifetime: x = delayed of x microseconds

• Sampling Rate: x: sample every x µs • Change Reporting: Enable or Disable

• Range: 0 or 1

• Accuracy: 1 bit

discrete input with these attributes:

*Use Case:* Measurement of temperature sensor

–

*Upstream requirements:* [RS\\_BRF\\_01352](#page-30-2)

*Upstream requirements:* [RS\\_BRF\\_01352](#page-30-2)

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

c

d

4

<span id="page-15-0"></span>**[SRS\_IoHwAb\_12324] The IO Hardware Abstraction module shall offer a service**

*Rationale:* All inputs belong to the same functionality or the same enhanced onboard chip.

<span id="page-15-1"></span>**[SRS\_IoHwAb\_12450] The IO Hardware Abstraction module shall provide a**

**mechanism to report to the Signal Client, when a discrete input changes**

*Use Case:* To detect a sensor activity and react in time for example about wiping and

16 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

configurable. This is limited to a physical portt.

The AUTOSAR IO Hardware Abstraction module shall offer a service to Get / Read simultaneously several discrete inputs. The number of inputs shall be

The IO Hardware Abstraction module shall provide a mechanism to report to the Signal Client, when a discrete input changes. This functionality is only available in case of Change Reporting attribute is enabled for this Signal.

*Rationale:* Basic functionality of IO Hardware Abstraction *Use Case:* Get/Read a logical value (0 / 1) from a ECU pin

**to Get / Read simultaneously several discrete inputs**

*Use Case:* For motor control but also for runtime optimization

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01352](#page-30-2)

–

*Upstream requirements:* [RS\\_BRF\\_02272](#page-31-0)

*Rationale:* To ensure a real time behavior

brake pedal.

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c

d

c

d

c

<span id="page-16-0"></span>**[SRS\_IoHwAb\_12419] The IO Hardware Abstraction module shall provide a ser-**

The IO Hardware Abstraction module shall provide a service to monitor

• Filtering/Debouncing: raw, filtered (bandwith, corner frequency)

<span id="page-16-1"></span>**[SRS\_IoHwAb\_12418] The IO Hardware Abstraction module shall provide a ser-**

The IO Hardware Abstraction module shall provide a service to control a

• Diagnosis: The IO Hardware Abstraction module is able to detect the

5

**–** Diagnosis Not Supported (could be a static check)

5

17 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

**vice to monitor hardware failure and to set a status**

• DataType: StatusType

**–** Short to Power Supply

• Synchronization: Yes / No

• Lifetime: x = delayed of x microseconds

**vice to control a discrete powered output with specific attributes**

discrete powered output with these attributes:

**–** Short to Ground **–** Open Load

**–** Over Temperature **–** Diagnosis OK

*Use Case:* Know the actual relay/lamp output state

• DataType: boolean

• Resolution: Logical State

**–** No valid information available

• Range: 0 or 1

• Accuracy: 1 bit

following failures:

hardware failure and to set a status:

**–** No valid information available

*Upstream requirements:* [RS\\_BRF\\_02000](#page-30-3)

• Range:

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_02160](#page-30-4)

*Dependencies:* –

*Supporting Material:*

*Description:*

c

d

d

*Description:*

4

**–** Short to Power Supply

• Synchronization: Yes / No

• Delay: x = delayed of x microseconds

**–** Short to Ground **–** Open Load

**–** Over Temperature **–** Diagnosis OK

check)"

*Use Case:* Relay control, lamp control

**to update simultaneously several discrete outputs**

*Use Case:* For synchronization and for runtime optimization

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01632](#page-30-5)

chip.

–

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

4

A simple Output (without powered) is a subset of Powered Outputs with Diagnosis attribute always as "Diagnosis Not Supported (could be a static

<span id="page-17-0"></span>**[SRS\_IoHwAb\_12323] The IO Hardware Abstraction module shall offer a service**

configurable. This is limited to a physical port.

*Rationale:* All outputs belong to the same functionality or the same enhanced onboard

18 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

The AUTOSAR IO Hardware Abstraction module shall offer a service to update simultaneously several discrete outputs. The number of outputs shall be

<span id="page-18-1"></span>**[SRS\_IoHwAb\_12417] The IO Hardware Abstraction module shall provide a service to measure the period time between two falling or rising edges on a Signal**

• Range: [lowerLimit..upperLimit], lowerLimit is null or positive

<span id="page-18-0"></span>**[SRS\_IoHwAb\_12416] The IO Hardware Abstraction module shall provide a service to control the period time between two falling or rising edges on a Signal**

> The IO Hardware Abstraction module shall provide a service to control the period time between two falling or rising edges on a Signal using these

> > 5

• Range: [lowerLimit..upperLimit], lowerLimit is null or positive

• Resolution: PeriodType / (upperLimit - lowerLimit)

**–** Diagnosis Not Supported (could be a static check)

5

19 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

• Resolution: PeriodType / (upperLimit - lowerLimit)

• Lifetime: x = delayed of x microseconds

The IO Hardware Abstraction module shall provide a service to measure the period time between two falling or rising edges on a Signal using these

*Upstream requirements:* [RS\\_BRF\\_01968](#page-30-6)

attributes:

• DataType: PeriodType

• Accuracy: HW delivers

*Rationale:* Basic functionality of IO Hardware Abstraction

*Use Case:* Measure the period of a PWM sensor

–

*Upstream requirements:* [RS\\_BRF\\_01968](#page-30-6)

attributes:

• Diagnosis:

• DataType: PeriodType

• Accuracy: HW delivers

**–** No valid information available

**–** Short to Power Supply

**–** Short to Ground **–** Open Load

**–** Over Temperature

d

*Description:*

*Dependencies:* –

*Supporting Material:*

c

d

**using**

*Description:*

4

<span id="page-19-0"></span>**[SRS\_IoHwAb\_12414] The IO Hardware Abstraction module shall provide a service to control the ratio between the active level and the inactive level of a peri-**

**–** Diagnosis OK

*Dependencies:* –

**odic output signal**

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01968](#page-30-6)

these attributes:

• DataType: DutyCycleType • Range: [-100%..+100%] • Resolution: to be defined • Accuracy: HW delivers • Synchronization: Yes / No

*Rationale:* Basic functionality of IO Hardware Abstraction

to the right)

–

• Delay: x = delayed of x microseconds

*Supporting Material:*

c

d

• Synchronization: Yes / No

*Rationale:* Basic functionality of IO Hardware Abstraction *Use Case:* Control the period of a PWM output signal

• Delay: x = delayed of x microseconds

4

The IO Hardware Abstraction module shall provide a service to control the ratio between the active level and the inactive level of a periodic output Signal using

A negative range is justified to allow for instance a motor direction control on the level of the hardware (negative duty cycle = to the left, positive duty cycle =

20 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

<span id="page-20-1"></span>**[SRS\_IoHwAb\_12445] The IO Hardware Abstraction module shall provide a service to measure the ratio between the active level and the inactive level of a**

> The IO Hardware Abstraction module shall provide a service to measure the ratio between the active level and the inactive level of a periodic input Signal

**periodic input signal**

*Description:*

d

*Upstream requirements:* [RS\\_BRF\\_01968](#page-30-6)

*Use Case:* ICU requirement

–

*Dependencies:* –

**signal access functions**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c

d

c

using these attributes:

• Resolution: 100 / M • Accuracy: HW delivers

*Rationale:* Basic functionality of IO Hardware Abstraction

*Upstream requirements:* [RS\\_BRF\\_01352,](#page-30-2) [RS\\_BRF\\_01856](#page-30-7)

*Rationale:* Abstraction of different mechanisms.

–

*Use Case:* Access to the buffer of a cyclic ADC conversion.

• DataType: DutyCycleType • Range: [-100%..+100%]

• Lifetime: x = delayed of x microseconds

<span id="page-20-0"></span>**[SRS\_IoHwAb\_12338] The IO Hardware Abstraction shall provide synchronous**

functions (signal access) even if the sampling is asynchronous.

21 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

*Description:* The IO Hardware Abstraction shall provide synchronous signal access

<span id="page-21-2"></span>**[SRS\_IoHwAb\_00002] The I/O Hardware Abstraction shall provide an interface to**

• control the signals by setting the following states: • IOHWAB\_CONTROLTOECU: Unlock the signal

• IOHWAB\_FREEZE: Lock the signal to the current value

The I/O Hardware Abstraction shall provide an interface to the DCM that allows to control and read the configured signals. The interface shall implement the

• IOHWAB\_RESETTODEFAULT: Lock the signal and set it to a configured

• IOHWAB\_ADJUSTMENT: Lock the signal and adjust it to a value given by

Locking a signal means, that the certain signal is software-locked towards the SW-C, i.e. the SW-C's requests have no effect on the hardware in the locked

Nevertheless, the DCM shall have full access to the hardware. In case C/ S-communication is used for input signals, it might be necessary to have a Io

HwAb-internal buffer, whose value can be adjusted by the DCM.

<span id="page-21-1"></span>**[SRS\_IoHwAb\_12232] A Symbolic Name for each Signal shall be unique**

*Description:* The IO Hardware Abstraction shall allow to configure statically an unique

*Rationale:* No change in the upper layers when changing the hardware allocation.

5

22 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

Symbolic Name for each Signal.

• read the signals (in any signal state set by the 'control-functionality')

**the DCM that allows to control and read the configured signals**

*Upstream requirements:* [RS\\_BRF\\_01352,](#page-30-2) [RS\\_BRF\\_02144](#page-30-8)

following functionalities:

default value

the DCM module

state.

*Use Case:* System Diagnosis

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-30-9)

*Use Case:* Flexible ECU-Design

*Dependencies:* –

<span id="page-21-0"></span>**4.2.1.2 Configuration**

*Supporting Material:*

c

d

*Rationale:* Diagnosis of I/O signals via DCM

d

*Description:*

4

<span id="page-22-0"></span>**[SRS\_IoHwAb\_12319] The IO Hardware Abstraction module shall be independent**

provide only logical level to the upper layer for digital IO.

<span id="page-22-1"></span>**[SRS\_IoHwAb\_12449] The IO Hardware Abstraction shall be able to handle more**

step. Signals belonging to a group have always the same type.

23 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

The IO Hardware Abstraction shall be able to handle more than one electrical signal simultaneously. The definition of a group is done during the configuration

*Use Case:* For instance, doors could be OPEN / CLOSE and theses states are independent of real hardware input status (0v, 5v, 12v)

*Rationale:* Independency between users and hardware design

The AUTOSAR IO Hardware Abstraction module shall be independent of physical level ( i.e. : output command active at low state or high state ) and

*Dependencies:* –

**of physical level**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01000](#page-30-10)

–

**than one electrical signal simultaneously**

*Rationale:* Control without time delay a group of signal

*Upstream requirements:* [RS\\_BRF\\_01048](#page-30-11)

–

*Supporting Material:*

c

d

c

d

c

<span id="page-23-2"></span>**[SRS\_IoHwAb\_12242] The IO Hardware Abstraction shall hide any communica-**

*Rationale:* It shall be no difference for the upper layers, if a port is connected directly to the

The following schematics show output driver stages and their diagnostic capability.

**Figure 4.2: Concept scheme for diagnostic of digital output by analogue monitor line**

24 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

The IO Hardware Abstraction shall hide any communication over ECU internal onboard peripherals to access Signals. The Signal routing on the ECU is

**tion over ECU internal onboard peripherals to access Signals**

abstracted by this interface.

They shall help to understand the following requirements.

Microcontroller or an onboard ASIC.

<span id="page-23-0"></span>**4.2.1.3 Normal Operation**

d

c

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01080](#page-30-12)

–

<span id="page-23-1"></span>**4.2.1.4 Diagnostic Functions**

**Figure 4.3: Concept scheme for diagnostic of digital output by digital monitor line of a**

**Figure 4.4: Concept scheme for diagnostic of digital output by digital monitor line of a**

<span id="page-24-0"></span>**[SRS\_IoHwAb\_13900] The IO Hardware Abstraction shall detect a failure short**

*Description:* The IO Hardware Abstraction shall detect a failure short circuit to the ground,

*Use Case:* Analog monitoring of a discrete load signal, Fault detection for diagnosis and/or

Specific Hardware Design : existing diagnostic monitoring.

25 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

**circuit to the ground, according to the hardware capabilities**

according to the hardware capabilities

software driven driver stage protection

*Upstream requirements:* [RS\\_BRF\\_02000,](#page-30-3) [RS\\_BRF\\_02168](#page-31-1)

**single driver stage**

**n-channel driver stage.**

*Dependencies:* –

*Supporting Material:*

*Rationale:* Basic functionality

d

c

<span id="page-25-0"></span>**[SRS\_IoHwAb\_13901] The IO Hardware Abstraction shall detect a failure short**

*Description:* The IO Hardware Abstraction shall detect a failure short circuit to +UBat,

*Use Case:* Analog monitoring of a discrete load signal, Fault detection for diagnosis and /

Specific Hardware Design : existing diagnostic monitoring.

<span id="page-25-1"></span>**[SRS\_IoHwAb\_13902] The IO Hardware Abstraction shall detect an open circuit,**

*Description:* The IO Hardware Abstraction shall detect an open circuit, according to the

*Use Case:* Analog monitoring of a discrete load signal, Fault detection for diagnosis and /

Specific Hardware Design : existing diagnostic monitoring.

<span id="page-25-2"></span>**[SRS\_IoHwAb\_13903] The IO Hardware Abstraction shall detect a failure over**

*Description:* The IO Hardware Abstraction shall detect a failure over load. This detection is

*Use Case:* Analog monitoring of a discrete load signal, Fault detection for diagnosis and /

5

26 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

done if controlled Output Signal is activated.

according to the hardware capabilities

**circuit to +UBat, according to the hardware capabilities**

*Upstream requirements:* [RS\\_BRF\\_02000,](#page-30-3) [RS\\_BRF\\_02168](#page-31-1)

or error reaction

**according to the hardware capabilities**

*Rationale:* Basic functionality

*Upstream requirements:* [RS\\_BRF\\_02176](#page-31-2)

*Rationale:* Basic functionality

*Dependencies:* –

or error reaction

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_02000,](#page-30-3) [RS\\_BRF\\_02168](#page-31-1)

hardware capabilities

or error reaction

*Rationale:* Basic functionality

*Dependencies:* –

*Supporting Material:*

d

c

d

c

**load**

d

4

<span id="page-26-2"></span>**[SRS\_IoHwAb\_13904] The IO Hardware Abstraction shall detect an over temper-**

*Description:* The IO Hardware Abstraction shall detect an over temperature. This detection

<span id="page-26-1"></span>**[SRS\_IoHwAb\_12248] The IO Hardware Abstraction module shall keep the ECU**

*Use Case:* Short circuit to the ground, short circuit to the supply, over temperature, overload. Deactivation of the output after three orders.

27 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

The IO Hardware Abstraction module shall keep the ECU hardware safe. The IO Hardware Abstraction shall be able to cut off an output signal when a failure is detected on this output. This will be done in order to protect the hardware.

is done if controlled Output Signal is activated.

Specific Hardware Design : Diagnostic monitoring.

Specific Hardware Design : Diagnostic monitoring.

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_02168](#page-31-1)

*Rationale:* Basic functionality

*Use Case:* – *Dependencies:* –

<span id="page-26-0"></span>**4.2.1.5 Fault operation**

*Upstream requirements:* [RS\\_BRF\\_02024](#page-30-13)

–

*Rationale:* Protection against ECU deterioration.

*Supporting Material:*

**hardware safe**

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

d

c

**ature**

<span id="page-27-1"></span>**[SRS\_IoHwAb\_12451] The IO Hardware Abstraction module shall not decide on its own to switch an output on again that has been switched off for hardware**

<span id="page-27-0"></span>**[SRS\_IoHwAb\_12452] The IO Hardware Abstraction module shall offer an inter-**

*Description:* The IO Hardware Abstraction module shall offer an interface to trigger an

28 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

output after an output has been cut off.

The IO Hardware Abstraction module shall not decide on its own to switch an output on again that has been switched off for hardware protection reasons. Such a strategy to recover a failure shall be defined in a Software Component.

**protection reasons**

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

d

c

d

c

*Upstream requirements:* [RS\\_BRF\\_02016](#page-30-14)

–

*Rationale:* Detect electrical defaults

–

*Rationale:* Strategies are included in SW-C

**face to trigger an output after an output has been cut off**

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-30-15) [RS\\_BRF\\_02224](#page-31-3)

<span id="page-28-1"></span>**[SRS\_IoHwAb\_12453] Encapsulation of power state preparation shall be avail-**

transition to the validpower state synchronously.

<span id="page-28-2"></span>**[SRS\_IoHwAb\_12454] Encapsulation of power state setting shall be available**

for a given power mode can be atomically executed.

29 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

Concept Proposal 596: ECU Degradation

Concept Proposal 596: ECU Degradation

prepared (power state preparation).

In case power control on the peripherals is implemented, IoHwAbstraction shall define an API for each application Power Mode, in which all perpheral power state transitions relevant to the given application power mode are made

It is necessary to create an encapsulation which allows to map an application power mode, eventually valid for different ECUs on the vehicle system, to the power state of each peripheral on each ECU. In this way the setting phase for a given power mode can be atomically executed, so that all HW peripheral

In case power control on the peripherals is implemented, IoHwAbstraction shall define an API for each application Power Mode, in which all peripheral power state transitions relevant to the given application power mode are to be

It is necessary to create an encapsulation which allows to map an application power mode, eventually valid for different ECUs on the vehicle system, to the power state of each peripheral on each ECU. In this way the preparation phase

<span id="page-28-0"></span>**4.2.1.6 Power state transitions**

*Upstream requirements:* [RS\\_BRF\\_01952,](#page-30-16) [RS\\_BRF\\_01184](#page-30-17)

*Upstream requirements:* [RS\\_BRF\\_01952,](#page-30-16) [RS\\_BRF\\_01184](#page-30-17)

effective.

**able**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

d

*Use Case:* – *Dependencies:* –

d

<span id="page-29-2"></span>**[SRS\_IoHwAb\_12455] Callback notification for each power state preparation**

peripherals to check when the power state can be set.

<span id="page-29-1"></span>**4.3.1 [SRS\_IoHwAb\_12339] The IO Hardware Abstraction shall guarantee a**

<span id="page-29-3"></span>**[SRS\_IoHwAb\_12339] The IO Hardware Abstraction shall guarantee a given worst**

*Description:* The IO Hardware Abstraction shall guarantee a given worst case delay time for

30 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

each signal. The time can be used for the evaluation of the time constraints.

In case power control on the peripherals is implemented, IoHwAbstraction shall define a callback for each power state of each peripheral needed to implement

It is necessary to decouple the preparation and the setting phase of a power transition. In this way the IoHwAbs or CDD can avoid polling the state of all

**completion shall be provided**

**case delay time for each signal**

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_02168](#page-31-1)

–

*Rationale:* Fulfill the request reaction times.

d

c

d

c

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01952,](#page-30-16) [RS\\_BRF\\_01184](#page-30-17)

a given Application Power Mode.

<span id="page-29-0"></span>**4.3 Non-Functional Requirements (Qualities)**

**given worst case delay time for each signal**

*Use Case:* A lot of time constraints e.g. reaction after a pushed button

Concept Proposal 596: ECU Degradation

[\[SRS\\_IoHwAb\\_12319\]](#page-22-0)

[\[SRS\\_IoHwAb\\_12232\]](#page-21-1)

[\[SRS\\_IoHwAb\\_12449\]](#page-22-1)

[\[SRS\\_IoHwAb\\_12452\]](#page-27-0)

[\[SRS\\_IoHwAb\\_12242\]](#page-23-2)

[\[SRS\\_IoHwAb\\_12455\]](#page-29-2)

[\[SRS\\_IoHwAb\\_12409\]](#page-11-3)

[\[SRS\\_IoHwAb\\_12323\]](#page-17-0)

[\[SRS\\_IoHwAb\\_12338\]](#page-20-0)

[\[SRS\\_IoHwAb\\_12455\]](#page-29-2)

[\[SRS\\_IoHwAb\\_12451\]](#page-27-1)

[\[SRS\\_IoHwAb\\_12248\]](#page-26-1)

[\[SRS\\_IoHwAb\\_00002\]](#page-21-2)

[\[SRS\\_IoHwAb\\_12418\]](#page-16-1)

[\[SRS\\_IoHwAb\\_12453\]](#page-28-1) [\[SRS\\_IoHwAb\\_12454\]](#page-28-2)

[\[SRS\\_IoHwAb\\_00002\]](#page-21-2) [\[SRS\\_IoHwAb\\_12324\]](#page-15-0) [\[SRS\\_IoHwAb\\_12338\]](#page-20-0) [\[SRS\\_IoHwAb\\_12410\]](#page-12-0) [\[SRS\\_IoHwAb\\_12411\]](#page-12-1) [\[SRS\\_IoHwAb\\_12412\]](#page-14-0) [\[SRS\\_IoHwAb\\_12413\]](#page-13-0) [\[SRS\\_IoHwAb\\_12415\]](#page-14-1)

[\[SRS\\_IoHwAb\\_12453\]](#page-28-1) [\[SRS\\_IoHwAb\\_12454\]](#page-28-2)

[\[SRS\\_IoHwAb\\_12414\]](#page-19-0) [\[SRS\\_IoHwAb\\_12416\]](#page-18-0) [\[SRS\\_IoHwAb\\_12417\]](#page-18-1) [\[SRS\\_IoHwAb\\_12445\]](#page-20-1)

[\[SRS\\_IoHwAb\\_12419\]](#page-16-0) [\[SRS\\_IoHwAb\\_13900\]](#page-24-0) [\[SRS\\_IoHwAb\\_13901\]](#page-25-0) [\[SRS\\_IoHwAb\\_13902\]](#page-25-1)

The following table references the features specified in [\[3\]](#page-32-3) and links to the fulfillments

<span id="page-30-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

the BSW in a hardware independent and a hardware dependent layer

support modules to cooperate in a multitasking environment

provide standardized interfaces

internal and external peripheral

methods of degradation

read/write data access, and alternatively pre-read data before a runnable is called and post-write data

after the runnable returns

automatic range checks of data

support data consistency of groups of

abstraction shall provide access to internal MCU configuration

shall support standardized modes for

shall protect hardware against illegal

standardized diagnostic services for

5

31 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

external testers to control active functionality of the ECU

shall support edge triggered I/O

to protect the system from unauthorized modification

to protect the system from unauthorized use

connected I/O devices

<span id="page-30-10"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall organize

<span id="page-30-9"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

<span id="page-30-11"></span>**[RS\_BRF\_01048]** AUTOSAR module design shall

<span id="page-30-15"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-30-12"></span>**[RS\_BRF\_01080]** AUTOSAR shall allow access to

devices

<span id="page-30-17"></span>**[RS\_BRF\_01184]** AUTOSAR shall support different

<span id="page-30-2"></span>**[RS\_BRF\_01352]** AUTOSAR RTE shall offer direct

<span id="page-30-1"></span>**[RS\_BRF\_01384]** AUTOSAR RTE shall support

<span id="page-30-5"></span>**[RS\_BRF\_01632]** AUTOSAR communication shall

<span id="page-30-7"></span>**[RS\_BRF\_01856]** AUTOSAR microcontroller

signals

<span id="page-30-16"></span>**[RS\_BRF\_01952]** AUTOSAR IO Hardware Abstraction

<span id="page-30-6"></span>**[RS\_BRF\_01968]** AUTOSAR IO Hardware Abstraction

signals

<span id="page-30-3"></span>**[RS\_BRF\_02000]** AUTOSAR IO Hardware Abstraction

operation

<span id="page-30-14"></span>**[RS\_BRF\_02016]** AUTOSAR shall provide mechanisms

<span id="page-30-13"></span>**[RS\_BRF\_02024]** AUTOSAR shall provide mechanisms

<span id="page-30-8"></span>**[RS\_BRF\_02144]** AUTOSAR diagnostic shall provide

<span id="page-30-4"></span>**[RS\_BRF\_02160]** AUTOSAR diagnostic shall allow

external testers

of these.

[\[SRS\\_IoHwAb\\_12339\]](#page-29-3) [\[SRS\\_IoHwAb\\_13900\]](#page-24-0) [\[SRS\\_IoHwAb\\_13901\]](#page-25-0) [\[SRS\\_IoHwAb\\_13902\]](#page-25-1)

[\[SRS\\_IoHwAb\\_13904\]](#page-26-2)

[\[SRS\\_IoHwAb\\_13903\]](#page-25-2)

[\[SRS\\_IoHwAb\\_12452\]](#page-27-0)

[\[SRS\\_IoHwAb\\_12450\]](#page-15-1)

4

**Table 5.1: Requirements Tracing**

32 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

**Requirement Description Satisfied by**

distinguish between defined abnormal operative conditions and unexpected exceptions from intended

application software behavior

central classification and handling of abnormal operative conditions

<span id="page-31-1"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

behavior

hardware tests

<span id="page-31-3"></span>**[RS\_BRF\_02224]** AUTOSAR shall support run-time

<span id="page-31-0"></span>**[RS\_BRF\_02272]** AUTOSAR shall offer tracing of

<span id="page-31-2"></span>**[RS\_BRF\_02176]** AUTOSAR error handling shall

<span id="page-32-0"></span>**6 References**

<span id="page-32-2"></span>[2] Glossary

<span id="page-32-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-32-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

33 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction

<span id="page-33-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-33-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-33-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-33-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-33-8"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-33-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-33-2"></span>**A.1.1 Added Requirements in R24-11**

none

none

none

none

none

none

<span id="page-33-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-33-5"></span>**A.2 Traceable item history of this document according to AU-**

34 of 34 Document ID 75: AUTOSAR\_CP\_RS\_IOHWAbstraction