**Document Title** Requirements on ADC Driver

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

tracing table

5

1 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

• Scope of ADC driver clarified

published

removed

• Changed Document Status from Final to

• References to not applicable documents

• Chapter 5 added with requirements

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

**Document Identification No** 111

4

• Editorial changes

• Editorial changes

• Editorial changes

template

removed.

• ECU degradation concept added

• Formal updates to TPS standardization

• Traceability of BSWAndRTE\_Features

• SRS\_Adc\_12824 : Result alignment changed from right-alignment to

• SRS\_Adc\_12821 : SRS\_Adc\_12821 now valid for all channel groups independent of the mode selected.

sequential requests for the same group

• SRS\_Adc\_12280 : Single value results access mode removed; ADC result buffer access possible for all ADC channel groups; access to last group

• SRS\_Adc\_12822 : Tailoring on largest

• SRS\_Adc\_12291 : add state 'Stream

• Document meta information extended

• Small layout adaptations made

• SRS\_Adc\_12820 : Queuing for

conversion results added

channel in any group.

Completed'

5

2 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

configurable alignment

• Legal disclaimer revised

• Legal disclaimer revised

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

• "Advice for users" revised

functionality.

• "Revision Information" added

• Removed requirement for "Gated Continuous" conversion mode.

• Removed the distinction between

• Legal disclaimer revised

rqmts added.

• Other minor changes.

added.

V1.0.0.

3 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

• Removed requirement for "On Demand"

internal and external hardware trigger.

• Introduced a requirement for a priority mechanism for channel groups for allowing channel groups with higher priority to interrupt ongoing conversions.

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents for Release 2.0:

• Gated continuous conversion mode

• On Demand conversion mode rqmts

• Initial release as a part of the SRS SPAL

4

Administration

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 How to Read this Document](#page-6-0) 7

[3 Acronyms and Abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-10-0) 11

[5 Requirements Tracing](#page-20-0) 21

[6 References](#page-21-0) 22

[A Change history of AUTOSAR traceable items](#page-22-0) 23

[lease R23-11](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.1.1 Added Requirements in R23-11](#page-22-2) . . . . . . . . . . . . . . . . . 23 [A.1.2 Changed Requirements in R23-11](#page-22-3) . . . . . . . . . . . . . . . . 23 [A.1.3 Deleted Requirements in R23-11](#page-22-4) . . . . . . . . . . . . . . . . . 23

[lease R22-11](#page-22-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.2.1 Added Requirements in R22-11](#page-22-6) . . . . . . . . . . . . . . . . . 23 [A.2.2 Changed Requirements in R22-11](#page-23-0) . . . . . . . . . . . . . . . . 24 [A.2.3 Deleted Requirements in R22-11](#page-24-0) . . . . . . . . . . . . . . . . . 25 [A.2.4 Added Constraints in R22-11](#page-24-1) . . . . . . . . . . . . . . . . . . . 25 [A.2.5 Changed Constraints in R22-11](#page-24-2) . . . . . . . . . . . . . . . . . 25 [A.2.6 Deleted Constraints in R22-11](#page-24-3) . . . . . . . . . . . . . . . . . . 25 [A.2.7 Added Advisories in R22-11](#page-24-4) . . . . . . . . . . . . . . . . . . . 25 [A.2.8 Changed Advisories in R22-11](#page-24-5) . . . . . . . . . . . . . . . . . . 25 [A.2.9 Deleted Advisories in R22-11](#page-24-6) . . . . . . . . . . . . . . . . . . . 25

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-22-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-22-5)

5 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

[4.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 Configuration](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.2 Normal Operation](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements Structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

<span id="page-5-0"></span>**1 Scope of Document**

Constraints

medium priority.

requirements are out of scope of this document.

This document specifies requirements on the module ADC Driver. The ADC driver is targeting Successive Approximation ADC Hardware. Delta Sigma ADC conversion

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

<span id="page-6-0"></span>**2 How to Read this Document**

unique ID rather than chapter or page numbers!

<span id="page-6-1"></span>**2.1 Document Conventions**

document are to be interpreted as follows.

([\[1\]](#page-21-1)).

Traceability ([\[1\]](#page-21-1)).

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

7 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable).

• Output for other WPs (e.g. Description Templates, Tooling,...).

8 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

another vendor may omit the same item.

<span id="page-7-0"></span>**2.2 Requirements Structure**

Functional Requirements:

• Normal Operation.

• Fault Operation.

• ...

• ...

• Shutdown Operation.

Non-Functional Requirements:

• Timing Requirements.

• Resource Usage.

• Usability.

• Initialization.

the following headlines (where applicable):

provides.)

<span id="page-8-0"></span>**3 Acronyms and Abbreviations**

glossary. These must appear in a local glossary.

meaning 'bad') MCAL Microcontroller Abstraction Layer

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

The following expressions are used within the ADC driver:

the same port pin.

an "analogue to digital conversion".

HW Unit Represents a microcontroller input electronic device that includes all parts necessary to perform

ADC channel Represents a logical ADC entity bound to one port pin. Multiple ADC entities can be mapped to

5

9 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

**Acronym: Description:** CS Chip select

DIO Digital Input Output ECU Electric Control Unit EOL End Of Line

ICU Input Capture Unit

MCU Microcontroller Unit MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package

ADC Analogue Digital Converter FFT Fast Fourier Transformer

UNINIT Uninitialized (= not initialized)

**Abbreviation: Description:** STD Standard REQ Requirement

**Expression Explanation**

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

Often used in the term 'EOL Programming' or 'EOL Configuration'

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is a French term

4

ADC channel group A group of ADC channels linked to the same ADC hardware unit (e.g. one Sample&Hold and one

The conversion of the whole group is triggered by one trigger source. ADC result buffer The user of the ADC Driver has to provide a buffer for every group. This buffer can hold multiple

is selected one sample of each group channel is held in the buffer.

The Continuous conversions can be stopped by a software API call (stop).

As this is a document from professionals for professionals, all other terms are expected

10 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

Trigger Source Source event that starts a single conversion or a continuous series of conversions.

A trigger can be a software API call or a hardware event.

Sampling Time Time during which the analogue value is sampled (e.g. loading the capacitor, ...) Conversion Time Time during which the sampled analogue value is converted into digital representation.

samples of the same channel group if streaming access mode is selected. If single access mode

The conversion of an ADC channel group is performed once after a trigger and the result is

The conversions of an ADC channel group are performed continuously after a software API call (start). The conversions themselves are running automatically (hardware/interrupt controlled).

**Expression Explanation**

Conversion Mode One-Shot:

to be known.

A/D converter).

Continuous:

Acquisition Time Sample Time + Conversion Time.

written to the assigned buffer.

<span id="page-10-0"></span>**4 Requirements Specification**

All used terms are specified in the following chapter.

channel (if supported by HW): • Symbolic name for channel.

• Reference voltage source.

*Rationale:* To allow different usage for each channel.

• Clock source with optional prescaler settings.

11 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

• Other MCU dependent parameters.

• Sampling time. • Conversion time. • Resolution in bits.

The ADC driver initializes and controls the internal Analogue Digital Converter unit(s) of the microcontroller. It provides services to start and stop a conversion respectively to enable and disable the trigger source of a conversion. Furthermore, it provides services to enable and disable a notification mechanism and routines to query the

The ADC Driver shall work on so called ADC Channels. An ADC channel combines an analogue input pin, the needed ADC circuitry itself and a conversion result register into

<span id="page-10-4"></span>**[SRS\_Adc\_12307] The ADC Driver shall support a specific basic static configu-**

The ADC Driver shall support the following basic static configurations per

Note: If one or more of these configuration parameters can only be assigned to the whole module, it's on the configuration tool to optimize data representation.

an entity that can be individually controlled and accessed via the ADC Driver.

<span id="page-10-1"></span>**4.1 Functional Overview**

status and result of a conversion.

<span id="page-10-2"></span>**4.2 Functional Requirements**

<span id="page-10-3"></span>**4.2.1 Configuration**

**rations per channel** d

*Description:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

–

*Supporting Material:*

<span id="page-11-0"></span>**[SRS\_Adc\_12447] The ADC Driver shall allow to group ADC channels that belong**

All channels of a group share the same group configuration.

channel group (if supported by HW):

• Symbolic name for group. • Group notification on/off.

• Group trigger source. • Group conversion mode.

*Dependencies:* [\[SRS\\_Adc\\_12307\]](#page-10-4) ADC Channel Configuration.

**static configuration of exactly one trigger source** d

• SW API call.

–

interrupt on an IO pin.

of exactly one trigger source. Possible trigger sources are:

internal), if supported by HW.

*Dependencies:* [\[SRS\\_Adc\\_12447\]](#page-11-0) ADC channel group configuration.

*Rationale:* To make sure that one group is only controlled from one source (avoid inconsistencies, concurrency issues and so forth).

*Use Case:* A group of ADC channels configured to be converted as reaction to an external

12 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

–

• Callback notification function.

• List of channels configured for use.

*Rationale:* Allow sampling of multiple channels using only one control thread.

*Use Case:* Grouping of several channels where the conversion results shall be consistent.

<span id="page-11-1"></span>**[SRS\_Adc\_12817] The ADC Driver shall allow for each ADC channel group the**

The ADC Driver shall allow for each ADC channel group the static configuration

• Hardware event (e.g. on an IO pin or a timer interrupt generated MCU

The ADC Driver shall allow to group ADC channels that belong to the same ADC HW unit into so called ADC channel groups (or groups for short). An ADC Channel Group shall consist of at least one ADC Channel.

The ADC Driver shall support the following basic static configurations per

**to the same ADC HW unit** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

<span id="page-12-0"></span>**[SRS\_Adc\_12818] The ADC Driver shall allow assigning one ADC channel to**

*Description:* The ADC Driver shall allow assigning one ADC channel to more than one ADC

*Rationale:* This allows for different trigger sources for an ADC Channel if it is configured

there are no such concurrent operations of the affected groups.

<span id="page-12-2"></span>**[SRS\_Adc\_12821] For all channel groups, the ADC driver shall provide at config-**

parameters shall be added to the ADC channel group parameters:

• Pointer to data buffer (destination for conversion results).

<span id="page-12-1"></span>**[SRS\_Adc\_12820] The ADC driver shall allow the configuration of a priority level**

available supported by the HW), which offers following features:

• Higher priority groups can abort/suspend lower priority groups.

*Rationale:* Conversion results for all ADC channel groups are stored in external buffers.

**uration time the possibility to define a buffer for storing samples** d

*Use Case:* Cyclic AD conversions as input for electric motor controller.

• Queuing of requests for different groups.

interrupting an already ongoing conversion.

• Priorities 0..255, lowest priority 0.

• Number of ADC values.

–

Note: The ADC Driver shall not handle any problems arising from concurrent operation of the affected groups. The user of the ADC Driver has to ensure that

For all channel groups, the ADC driver shall provide at configuration time the possibility to define a buffer for storing samples. As the result, the following

The ADC driver shall allow the configuration of a priority level for each channel group. This implies a prioritization mechanism, implemented in SW (or where

• Priority handling (aborting/suspending and restarting/resuming conversions).

Give the opportunity to a group to be immediately converted (on demand) by

Due to the possibility of nested request for conversion it is necessary to define

a priority to solve the sequence in which the driver will manage them.

5

13 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

*Use Case:* Same ADC channel usually converted cyclically (per HW event, in the background) can be converted once per SW API call.

**more than one ADC Channel Group** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

**for each channel group** d

Channel Group.

for different groups.

4

<span id="page-13-1"></span>**[SRS\_Adc\_12280] The ADC Driver shall allow a specific result access modes for**

conversions ongoing in background).

results of the last group conversion.

*Dependencies:* [\[SRS\\_Adc\\_12447\]](#page-11-0), [\[SRS\\_Adc\\_12818\]](#page-12-0)

Channel Group:

group is completed.

**version result not belonging to the ADC value** d

belonging to the ADC value. *Rationale:* Information bits are microcontroller specific.

–

*Dependencies:* [\[SRS\\_Adc\\_12447\]](#page-11-0) ADC channel group configuration.

–

Triggered conversions are more and more used in Powertrain controllers (one example is the measurement of injector bank currents/voltages which need to be done synchronously with the fuel pulses - while there are auto-scan

The ADC Driver shall allow the following result access modes for each ADC

• Result access to the ADC result buffer. The ADC result buffer contains in streaming access mode the streaming results and in single access mode the

conversion shall be supported, also in streaming access mode. The group channel results are stored in the buffer in ascending order, in contrast to the

• If statically configured, a result access to the results of the last group

buffer layout of the ADC result buffer in streaming access mode.

*Rationale:* Every channel value shall be accessible until the next scan of the channel

<span id="page-13-2"></span>**[SRS\_Adc\_12283] The ADC driver shall mask out information bits from the con-**

*Description:* The ADC driver shall mask out information bits from the conversion result not

*Use Case:* Some <sup>µ</sup>Cs are saving information bits in the result register (e.g. the channel

14 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

number). These bits shall be masked out.

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

–

*Supporting Material:*

<span id="page-13-0"></span>**4.2.2 Normal Operation**

*Supporting Material:*

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

**each ADC Channel Group** d

<span id="page-14-2"></span>**[SRS\_Adc\_12824] The result alignment shall be configurable between right-**

*Description:* The result alignment shall be configurable between right-alignment and

Code and runtime optimization in driver and upper layer.

<span id="page-14-0"></span>**[SRS\_Adc\_12819] The ADC Driver shall provide a synchronous service for read-**

*Description:* The ADC Driver shall provide a synchronous service for reading the last valid

<span id="page-14-1"></span>**[SRS\_Adc\_12822] The structure containing the results of a channel group con-**

largest (in number of bits) channel belonging to any group. *Rationale:* Channels within one group may have different sized result values (e.g. 8 bit, 10

15 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

*Rationale:* Provide access to the most recent converted values of a channel group.

conversion results of the selected channel group (passed as parameter).

The structure containing the results of a channel group conversion shall be generated by the configuration tool with a uniform dimension, tailored on the

Information bits are microcontroller specific.

**ing the last valid conversion results of the selected channel group** d

*Use Case:* This is the standard functionality for reading ADC values.

**version shall be generated with a uniform dimension** d

*Dependencies:* [\[SRS\\_Adc\\_12447\]](#page-11-0) ADC channel group configuration.

bit, 12 bit, ...).

–

**alignment and left-alignment** d

–

–

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

left-alignment.

<span id="page-15-1"></span>**[SRS\_Adc\_12317] The ADC Driver shall provide notification functions to inform**

*Description:* The ADC Driver shall provide notification functions to inform the caller about

<span id="page-15-0"></span>**[SRS\_Adc\_12291] The ADC Driver shall provide a service for querying the status**

The ADC Driver shall provide a service for querying the status of an ADC

The ADC channel group status shall be one out of following four:

*Rationale:* Before reading a value it might be necessary to query the status of the ADC.

<span id="page-15-2"></span>**[SRS\_Adc\_12318] The ADC driver shall provide a service to enable and disable**

*Description:* The ADC driver shall provide a service to enable and disable each notification

16 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

Prevents from invoking unwanted notifications (interrupts) and allows to select the exact point in the execution flow of the software when the first or next

the end of a conversion for a Channel Group.

**the caller about the end of a conversion for a Channel Group** d

*Rationale:* Allow for non blocking access to the ADC.

Channel Group.

• Completed.

• Stream Completed.

• Busy (conversion ongoing).

*Use Case:* The status can be used for access synchronization.

• Idle.

–

**each notification function separately** d

–

function separately.

notification may arise.

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

**of an ADC Channel Group** d

–

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

<span id="page-16-2"></span>**[SRS\_Adc\_12364] The ADC driver shall provide services to start and stop the**

*Description:* The ADC driver shall provide services to start and stop the conversion of an

*Rationale:* Allow for software control of the start time of conversion of a group of channels.

<span id="page-16-1"></span>**[SRS\_Adc\_12292] If the ADC provides signed values, the ADC driver shall put**

*Description:* If the ADC provides signed values, the ADC driver shall put the sign bit into the

*Rationale:* Allow mapping of ADC return values to standard AUTOSAR integer data types.

<span id="page-16-0"></span>**[SRS\_Adc\_12288] Based on the channel group configuration the ADC driver**

handle the buffers of stream jobs in two different way:

stream buffer is full (number of samples reached).

17 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

*Rationale:* Allow cyclic streams of ADC conversion that run automatically.

*Dependencies:* [\[SRS\\_Adc\\_12280\]](#page-13-1) ADC channel group results access mode.

Based on the channel group configuration the ADC driver shall be able to

• As "linear buffers", i.e. the ADC driver stops the conversion as soon as the

• As "circular buffers", i.e. the ADC driver continue the conversion even if the stream buffer is full (number of samples reached) by wrapping around the

Example: ADC register with 12 bit, sign bit in bit 11 (in a microcontroller with a

Some microcontrollers provide signed ADC values.

ADC Channel Group for all conversion modes.

**conversion of an ADC Channel Group for all conversion modes** d

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

–

–

**the sign bit into the MSB of the return value** d

MSB of the return value.

"Big Endian" byte ordering).

**shall be able to handle the buffers of stream jobs** d

buffer itself.

*Use Case:* Electric motor control.

–

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

<span id="page-17-0"></span>**[SRS\_Adc\_12802] The ADC driver shall provide (for streaming access mode) a service to identify most recent sample and number of available samples of a**

<span id="page-17-1"></span>**[SRS\_Adc\_12823] The ADC driver shall provide services to enable and disable**

<span id="page-17-2"></span>**[SRS\_Adc\_12825] The results of the conversion of a channel group configured in streaming access mode shall be returned into a buffer with a fixed number of**

5

18 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

The results of the conversion of a channel group configured in streaming access mode shall be returned into a buffer of n\*m elements (integers), where n is the number of channels belonging to the group, m the number of samples acquired per channel. In this way the first m elements belong to the first

channel in the group, the second m elements to the second channel and so on.

*Description:* The ADC driver shall provide services to enable and disable HW triggers for

*Rationale:* Give the possibility to ignore upcoming hardware triggers at run-time.

Passed parameters shall be: • ADC channel group.

Returned objects shall be:

• Number of samples. • Pointer to last sample.

*Rationale:* To identify which samples can be used.

each channel group.

*Dependencies:* [\[SRS\\_Adc\\_12447\]](#page-11-0), [\[SRS\\_Adc\\_12817\]](#page-11-1)

*Rationale:* Support channel group streaming conversion mode.

*Dependencies:* [\[SRS\\_Adc\\_12280\]](#page-13-1) ADC channel group results access mode.

*Use Case:* Digital knock sensor acquisition.

–

**HW triggers for each channel group** d

–

The ADC driver shall provide (for streaming access mode) a service to identify most recent sample and number of available samples of a channel group.

**channel group** d

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

*Use Case:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

*Supporting Material:*

**elements** d

*Description:*

*Use Case:* –

*Supporting Material:*

4

<span id="page-18-0"></span>**[SRS\_Adc\_12826] The ADC driver shall implement an API which allows to read**

<span id="page-18-1"></span>**[SRS\_Adc\_12827] The ADC driver shall implement an API which allows to read**

<span id="page-18-2"></span>**[SRS\_Adc\_12828] The ADC Driver shall separate the power state transition se-**

5

19 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

used by IoHwAbs and CDD SW Components.

to decide in which power state it should be set.

used by IoHwAbs and CDD SW Components.

Concept "ECU Degradation", V1.8

Concept "ECU Degradation", V1.8

enabling of the validpower state).

The ADC driver shall implement an API which allows to read the current power state of the HW perifpheral from outside of the MCAL module. This API can be

peripheral; this is useful to assert the actual state of the peripheral e.g. in order to know what operations are supported by the peripheral in a given moment or

The ADC driver shall implement an API which allows to read the target power state of the HW perifpheral from outside of the MCAL module. This API can be

understand if a power state transition is being executed and, in positive case,

The ADC Driver shall separate the power state transition sequence in two parts, a preparation phase (preliminary configuration changes to allow the peripheral to enter the target power state) and a setting phase (effective

It is necessary to get information on the target power state in order to

It must be possible to gather information on the current power state of a

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

**quence in two parts** d

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01872\)](#page-20-1)*

–

c*[\(RS\\_BRF\\_01448,](#page-20-2) [RS\\_BRF\\_01184\)](#page-20-3)*

**the target power state of the ADC HW module** d

which one.

c*[\(RS\\_BRF\\_01448,](#page-20-2) [RS\\_BRF\\_01184\)](#page-20-3)*

**the current power state of the ADC HW module** d

4

<span id="page-19-0"></span>**[SRS\_Adc\_12829] It shall be possible to configure a synchnous or an asyn-**

MCAL module shall notify the registered SWC upon completion.

20 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

transition the target peripheral.

Concept "ECU Degradation", V1.8

Concept "ECU Degradation", V1.8

transitions.

**chronous power state transition behavior** d

c*[\(RS\\_BRF\\_01448,](#page-20-2) [RS\\_BRF\\_01184\)](#page-20-3)*

Some peripherals may take more time than others to execute all preliminary transitions needed to get into a given power state. Moreover there could be some HW-related dependency between module, requiring to set a different peripheral in a specific power state or HW configuration before being able to

By splitting the process in a preparation and a setting phase, it is possible to synchronize different peripherals which than enter their validpower state all at the same time and it is also possible to coordinate HW state intermediate

It shall be possible to configure a synchnous or an asynchronous power state transition behavior. In case a synchronous behavior is configured, the power transition preparation shall happen atomically and the SWC executing it must wait on the result. In case an asynchronous behavior is configured, the power transition preparation shall progress in background once requested and the

Some peripheral can be prepared to the validpower state in a negligible or acceptable time, which allows to spare the infrastructure needed to handle notifications, while blocking the caller for the time needed by the preparation. Some other peripheral could require some lengthier time to be prepared for the target power state, in this case the SWCs which expect a notification can instruct different modules to prepare for power state and go on with its execution, until all notifications are issued by the involved MCAL module.

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01184,](#page-20-3) [RS\\_BRF\\_01952\)](#page-20-4)*

*Use Case:* – *Dependencies:* –

[\[SRS\\_Adc\\_12826\]](#page-18-0) [\[SRS\\_Adc\\_12827\]](#page-18-1) [\[SRS\\_Adc\\_12828\]](#page-18-2) [\[SRS\\_Adc\\_12829\]](#page-19-0)

[\[SRS\\_Adc\\_12826\]](#page-18-0) [\[SRS\\_Adc\\_12827\]](#page-18-1)

[\[SRS\\_Adc\\_12280\]](#page-13-1) [\[SRS\\_Adc\\_12283\]](#page-13-2) [\[SRS\\_Adc\\_12288\]](#page-16-0) [\[SRS\\_Adc\\_12291\]](#page-15-0) [\[SRS\\_Adc\\_12292\]](#page-16-1) [\[SRS\\_Adc\\_12307\]](#page-10-4) [\[SRS\\_Adc\\_12317\]](#page-15-1) [\[SRS\\_Adc\\_12318\]](#page-15-2) [\[SRS\\_Adc\\_12364\]](#page-16-2) [\[SRS\\_Adc\\_12447\]](#page-11-0) [\[SRS\\_Adc\\_12802\]](#page-17-0) [\[SRS\\_Adc\\_12817\]](#page-11-1) [\[SRS\\_Adc\\_12818\]](#page-12-0) [\[SRS\\_Adc\\_12819\]](#page-14-0) [\[SRS\\_Adc\\_12820\]](#page-12-1) [\[SRS\\_Adc\\_12821\]](#page-12-2) [\[SRS\\_Adc\\_12822\]](#page-14-1) [\[SRS\\_Adc\\_12823\]](#page-17-1) [\[SRS\\_Adc\\_12824\]](#page-14-2) [\[SRS\\_Adc\\_12825\]](#page-17-2)

[\[SRS\\_Adc\\_12828\]](#page-18-2)

[\[SRS\\_Adc\\_12829\]](#page-19-0)

<span id="page-20-0"></span>**5 Requirements Tracing**

<span id="page-20-3"></span>**[RS\_BRF\_01184]** AUTOSAR shall support different

<span id="page-20-2"></span>**[RS\_BRF\_01448]** AUTOSAR services shall support

<span id="page-20-1"></span>**[RS\_BRF\_01872]** AUTOSAR microcontroller abstraction

<span id="page-20-4"></span>**[RS\_BRF\_01952]** AUTOSAR IO Hardware Abstraction

**Requirement Description Satisfied by**

methods of degradation

mode and state management

shall provide mapping of I/O signals to analog/digital converter ports

shall support standardized modes for

connected I/O devices

of these.

The following table references the features specified in [\[2\]](#page-21-2) and links to the fulfillments

**Table 5.1: RequirementsTracing**

21 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

<span id="page-21-0"></span>**6 References**

<span id="page-21-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

22 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

<span id="page-21-2"></span>[2] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-22-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R23-11**

<span id="page-22-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-22-4"></span>**A.1.3 Deleted Requirements in R23-11**

**TOSAR Release R22-11**

Channel Group

Channel Group

not belonging to the ADC value

handle the buffers of stream jobs

the MSB of the return value

<span id="page-22-6"></span>**A.2.1 Added Requirements in R22-11**

**Number Heading**

[\[SRS\\_Adc\\_12280\]](#page-13-1)

[\[SRS\\_Adc\\_12283\]](#page-13-2)

[\[SRS\\_Adc\\_12288\]](#page-16-0)

[\[SRS\\_Adc\\_12291\]](#page-15-0)

[\[SRS\\_Adc\\_12292\]](#page-16-1)

<span id="page-22-2"></span>**A.1.1 Added Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-22-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-22-5"></span>**A.2 Traceable item history of this document according to AU-**

5

23 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

The ADC Driver shall allow a specific result access modes for each ADC

The ADC driver shall mask out information bits from the conversion result

Based on the channel group configuration the ADC driver shall be able to

The ADC Driver shall provide a service for querying the status of an ADC

If the ADC provides signed values, the ADC driver shall put the sign bit into

4

the end of a conversion for a Channel Group

ADC Channel Group for all conversion modes

configuration of exactly one trigger source

valid conversion results of the selected channel group

possibility to define a buffer for storing samples

generated with a uniform dimension

power state of the ADC HW module

power state of the ADC HW module

**Table A.1: Added Requirements in R22-11**

24 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

state transition behavior

notification function separately

The ADC Driver shall support a specific basic static configurations per

The ADC driver shall provide a service to enable and disable each

The ADC Driver shall provide notification functions to inform the caller about

The ADC driver shall provide services to start and stop the conversion of an

The ADC Driver shall allow to group ADC channels that belong to the same

The ADC driver shall provide (for streaming access mode) a service to identify most recent sample and number of available samples of a channel

The ADC Driver shall allow assigning one ADC channel to more than one

The ADC Driver shall provide a synchronous service for reading the last

The ADC driver shall allow the configuration of a priority level for each

For all channel groups, the ADC driver shall provide at configuration time the

The structure containing the results of a channel group conversion shall be

The ADC driver shall provide services to enable and disable HW triggers for

The result alignment shall be configurable between right-alignment and

The results of the conversion of a channel group configured in streaming access mode shall be returned into a buffer with a fixed number of elements

The ADC driver shall implement an API which allows to read the current

The ADC driver shall implement an API which allows to read the target

The ADC Driver shall separate the power state transition sequence in two

It shall be possible to configure a synchnous or an asynchronous power

The ADC Driver shall allow for each ADC channel group the static

**Number Heading**

channel

ADC HW unit

ADC Channel Group

channel group

each channel group

left-alignment

parts

<span id="page-23-0"></span>**A.2.2 Changed Requirements in R22-11**

group

[\[SRS\\_Adc\\_12307\]](#page-10-4)

[\[SRS\\_Adc\\_12317\]](#page-15-1)

[\[SRS\\_Adc\\_12318\]](#page-15-2)

[\[SRS\\_Adc\\_12364\]](#page-16-2)

[\[SRS\\_Adc\\_12447\]](#page-11-0)

[\[SRS\\_Adc\\_12802\]](#page-17-0)

[\[SRS\\_Adc\\_12817\]](#page-11-1)

[\[SRS\\_Adc\\_12818\]](#page-12-0)

[\[SRS\\_Adc\\_12819\]](#page-14-0)

[\[SRS\\_Adc\\_12820\]](#page-12-1)

[\[SRS\\_Adc\\_12821\]](#page-12-2)

[\[SRS\\_Adc\\_12822\]](#page-14-1)

[\[SRS\\_Adc\\_12823\]](#page-17-1)

[\[SRS\\_Adc\\_12824\]](#page-14-2)

[\[SRS\\_Adc\\_12825\]](#page-17-2)

[\[SRS\\_Adc\\_12826\]](#page-18-0)

[\[SRS\\_Adc\\_12827\]](#page-18-1)

[\[SRS\\_Adc\\_12828\]](#page-18-2)

[\[SRS\\_Adc\\_12829\]](#page-19-0)

none

<span id="page-24-0"></span>**A.2.3 Deleted Requirements in R22-11**

<span id="page-24-1"></span>**A.2.4 Added Constraints in R22-11**

<span id="page-24-2"></span>**A.2.5 Changed Constraints in R22-11**

<span id="page-24-3"></span>**A.2.6 Deleted Constraints in R22-11**

<span id="page-24-4"></span>**A.2.7 Added Advisories in R22-11**

<span id="page-24-5"></span>**A.2.8 Changed Advisories in R22-11**

<span id="page-24-6"></span>**A.2.9 Deleted Advisories in R22-11**

25 of 25 Document ID 111: AUTOSAR\_CP\_SRS\_ADCDriver

none

none

none

none

none

none

none