1 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

**Document Change History**

Document Title Requirements on ADC Driver

No content changes

Final to published

Editorial changes

Editorial changes

tracing table

Editorial changes

Editorial changes

Editorial changes

Traceability of

Changed Document Status from

 Scope of ADC driver clarified References to not applicable

Chapter 5 added with requirements

ECU degradation concept added

 SRS\_Adc\_12824 : Result alignment changed from right-alignment to

 Formal updates to TPS standardization template

BSWAndRTE\_Features

configurable alignment Legal disclaimer revised

documents removed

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

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 111

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Legal disclaimer revised

group removed.

'Stream Completed'

extended

trigger.

Document meta information

 "Advice for users" revised "Revision Information" added

Demand" functionality.

Small layout adaptations made

Removed requirement for "On

 Introduced a requirement for a priority mechanism for channel groups for allowing channel groups

with higher priority to interrupt

ongoing conversions. Legal disclaimer revised

 Removed requirement for "Gated Continuous" conversion mode. Removed the distinction between internal and external hardware

 SRS\_Adc\_12821 : SRS\_Adc\_12821 now valid for all channel groups independent of the mode selected.

sequential requests for the same

results access mode removed; ADC result buffer access possible for all ADC channel groups; access to last

SRS\_Adc\_12820 : Queuing for

SRS\_Adc\_12280 : Single value

group conversion results added SRS\_Adc\_12822 : Tailoring on largest channel in any group. SRS\_Adc\_12291 : add state

2 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

Gated continuous conversion mode

On Demand conversion mode rqmts

Initial release as a part of the SRS

for Release 2.0:

Other minor changes.

rqmts added.

SPAL V1.0.0.

added.

3 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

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

6 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

This document specifies requirements on the module ADC Driver. The ADC driver is targeting Successive Approximation ADC Hardware. Delta Sigma ADC conversion

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

<span id="page-5-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

requirements are out of scope of this document.

7 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**2 How to Read this Document**

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

is an absolute requirement of the specification.

is an absolute prohibition of the specification.

<span id="page-6-1"></span>**2.1 Conventions Used**

specified in [TPS\_STDT\_00078].

specified in [5].

different course.

provides.)

described with this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

8 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**2.2 Requirements Structure**

Functional Requirements:

Non-Functional Requirements: - Timing Requirements. - Resource Usage.

- Normal Operation. - Shutdown Operation. - Fault Operation.

- Initialization.

- …

- ...

- Usability.

under the following headlines (where applicable):

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable).

- Output for other WPs (e.g. Description Templates, Tooling,...).

9 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

HW Unit Represents a microcontroller input electronic device that includes all

ADC channel Represents a logical ADC entity bound to one port pin. Multiple ADC entities can be mapped to the same port pin. ADC channel group A group of ADC channels linked to the same ADC hardware unit (e.g. one Sample&Hold and one A/D converter).

ADC result buffer The user of the ADC Driver has to provide a buffer for every group.

parts necessary to perform an "analogue to digital conversion".

The conversion of the whole group is triggered by one trigger source.

This buffer can hold multiple samples of the same channel group if streaming access mode is selected. If single access mode is selected

one sample of each group channel is held in the buffer.

<span id="page-8-0"></span>**3 Acronyms and Abbreviations**

*Acronym: Description:* CS Chip select

EOL End Of Line

DIO Digital Input Output ECU Electric Control Unit

ICU Input Capture Unit

MCU Microcontroller Unit

MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

AUTOSAR glossary. These must appear in a local glossary.

a French term meaning 'bad')

RX Reception (in the context of bus communication)

The following expressions are used within the ADC driver:

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

MCAL Microcontroller Abstraction Layer

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package

ADC Analogue Digital Converter FFT Fast Fourier Transformer

UNINIT Uninitialized (= not initialized)

*Expression Explanation*

*Abbreviation: Description:* STD Standard REQ Requirement

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration'

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is

10 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

*Expression Explanation*

Conversion Mode One-Shot:

expected to be known.

Trigger Source Source event that starts a single conversion or a continuous series of

Sampling Time Time during which the analogue value is sampled (e.g. loading the

As this is a document from professionals for professionals, all other terms are

Conversion Time Time during which the sampled analogue value is converted into digital

The conversion of an ADC channel group is performed once after a

The conversions of an ADC channel group are performed continuously after a software API call (start). The conversions themselves are running automatically (hardware/interrupt controlled). The Continuous

trigger and the result is written to the assigned buffer. A trigger can be a software API call or a hardware event.

conversions can be stopped by a software API call (stop).

conversions.

Continuous:

capacitor, …)

representation.

Acquisition Time Sample Time + Conversion Time.

11 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

The ADC driver initializes and controls the internal Analogue Digital Converter unit(s) of the microcontroller. It provides services to start and stop a conversion respectively to enable and disable the trigger source of a conversion. Furthermore, it provides services to enable and disable a notification mechanism and routines to query the

The ADC Driver shall work on so called ADC Channels. An ADC channel combines an analogue input pin, the needed ADC circuitry itself and a conversion result register into an entity that can be individually controlled and accessed via the ADC

<span id="page-10-0"></span>**4 Functional Overview**

status and result of a conversion.

All used terms are specified in the following chapter.

Driver.

12 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Requirements Tracing**

RS\_BRF\_01184 AUTOSAR shall support

RS\_BRF\_01448 AUTOSAR services shall

ports

RS\_BRF\_01952 AUTOSAR IO Hardware

RS\_BRF\_01872 AUTOSAR

degradation

management

microcontroller

different methods of

support mode and state

abstraction shall provide mapping of I/O signals to analog/digital converter

Abstraction shall support standardized modes for connected I/O devices

**Requirement Description Satisfied by**

SRS\_ADC\_12826, SRS\_ADC\_12827, SRS\_ADC\_12828, SRS\_ADC\_12829

SRS\_Adc\_12824, SRS\_Adc\_12825

SRS\_ADC\_12829

SRS\_ADC\_12826, SRS\_ADC\_12827, SRS\_ADC\_12828

SRS\_Adc\_12280, SRS\_Adc\_12283, SRS\_Adc\_12288, SRS\_Adc\_12291, SRS\_Adc\_12292, SRS\_Adc\_12307, SRS\_Adc\_12317, SRS\_Adc\_12318, SRS\_Adc\_12364, SRS\_Adc\_12447, SRS\_Adc\_12802, SRS\_Adc\_12817, SRS\_Adc\_12818, SRS\_Adc\_12819, SRS\_Adc\_12820, SRS\_Adc\_12821, SRS\_Adc\_12822, SRS\_Adc\_12823,

13 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Requirement Specification**

**configurations per channel**

**6.1.1.1 [SRS\_Adc\_12307] The ADC Driver shall support a specific basic static** 

*Description:* The ADC Driver shall support the following basic static configurations per

Clock source with optional prescaler settings.

Note: If one or more of these configuration parameters can only be assigned

to the whole module, it's on the configuration tool to optimize data

ADC HW unit into so called ADC channel groups (or groups for short). An ADC Channel Group shall consist of at least one ADC Channel. All channels of a group share the same group configuration.

The ADC Driver shall support the following basic static configurations per

Other MCU dependent parameters.

**6.1.1.2 [SRS\_Adc\_12447] The ADC Driver shall allow to group ADC channels** 

*Description:* The ADC Driver shall allow to group ADC channels that belong to the same

channel group (if supported by HW): Symbolic name for group. Group notification on/off. Callback notification function. List of channels configured for use.

 Group trigger source. Group conversion mode. *Rationale:* Allow sampling of multiple channels using only one control thread. *Use Case:* Grouping of several channels where the conversion results shall be

Symbolic name for channel.

Reference voltage source.

channel (if supported by HW):

 Sampling time. Conversion time. Resolution in bits.

representation. *Rationale:* To allow different usage for each channel.

**that belong to the same ADC HW unit**

consistent.

*Dependencies:* [SRS\_Adc\_12307] ADC Channel Configuration.

<span id="page-12-1"></span>**6.1 Functional Requirements**

<span id="page-12-2"></span>**6.1.1 Configuration**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01872)

⌋( RS\_BRF\_01872)

*Supporting Material:* --

⌈

⌈

14 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

**6.1.1.5 [SRS\_Adc\_12821] For all channel groups, the ADC driver shall provide at configuration time the possibility to define a buffer for storing** 

*Description:* For all channel groups, the ADC driver shall provide at configuration time the

*Rationale:* Conversion results for all ADC channel groups are stored in external buffers.

Number of ADC values.

*Use Case:* Cyclic AD conversions as input for electric motor controller.

possibility to define a buffer for storing samples. As the result, the following

operation of the affected groups. The user of the ADC Driver has to ensure

that there are no such concurrent operations of the affected groups.

Hardware event (e.g. on an IO pin or a timer interrupt generated

parameters shall be added to the ADC channel group parameters: Pointer to data buffer (destination for conversion results).

**6.1.1.3 [SRS\_Adc\_12817] The ADC Driver shall allow for each ADC channel group the static configuration of exactly one trigger source**

*Description:* The ADC Driver shall allow for each ADC channel group the static configuration of exactly one trigger source.

MCU internal), if supported by HW.

*Rationale:* To make sure that one group is only controlled from one source (avoid inconsistencies, concurrency issues and so forth). *Use Case:* A group of ADC channels configured to be converted as reaction to an

Possible trigger sources are:

external interrupt on an IO pin. *Dependencies:* [SRS\_Adc\_12447] ADC channel group configuration.

SW API call.

**6.1.1.4 [SRS\_Adc\_12818] The ADC Driver shall allow assigning one ADC** 

*Description:* The ADC Driver shall allow assigning one ADC channel to more than one

*Use Case:* Same ADC channel usually converted cyclically (per HW event, in the

*Rationale:* This allows for different trigger sources for an ADC Channel if it is configured

*Supporting Material:* Note: The ADC Driver shall not handle any problems arising from concurrent

background) can be converted once per SW API call.

**channel to more than one ADC Channel Group**

ADC Channel Group.

for different groups.

⌈

⌈

⌈

⌋( RS\_BRF\_01872)

*Supporting Material:* --

*Type:* Valid

*Type:* Valid

⌋( RS\_BRF\_01872)

*Dependencies:*

**samples**

*Dependencies:* --

*Supporting Material:* --

⌋( RS\_BRF\_01872)

*Type:* Valid

15 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

*Use Case:* Some µCs are saving information bits in the result register (e.g. the channel number). These bits shall be masked out.

**6.1.1.6 [SRS\_Adc\_12820] The ADC driver shall allow the configuration of a** 

conversions).

*Description:* The ADC driver shall allow the configuration of a priority level for each

 Priorities 0..255, lowest priority 0. *Rationale:* Give the opportunity to a group to be immediately converted (on demand) by interrupting an already ongoing conversion.

*Use Case:* Triggered conversions are more and more used in Powertrain controllers

scan conversions ongoing in background).

**6.1.1.7 [SRS\_Adc\_12280] The ADC Driver shall allow a specific result access** 

*Description:* The ADC Driver shall allow the following result access modes for each ADC

*Rationale:* Every channel value shall be accessible until the next scan of the channel

**6.1.2.1 [SRS\_Adc\_12283] The ADC driver shall mask out information bits from** 

*Description:* The ADC driver shall mask out information bits from the conversion result

Queuing of requests for different groups.

channel group. This implies a prioritization mechanism, implemented in SW (or where available supported by the HW), which offers following features:

Priority handling (aborting/suspending and restarting/resuming

Higher priority groups can abort/suspend lower priority groups.

Due to the possibility of nested request for conversion it is necessary to define a priority to solve the sequence in which the driver will manage them.

(one example is the measurement of injector bank currents/voltages which need to be done synchronously with the fuel pulses – while there are auto-

 Result access to the ADC result buffer. The ADC result buffer contains in streaming access mode the streaming results and in single access mode the results of the last group conversion. If statically configured, a result access to the results of the last group conversion shall be supported, also in streaming access mode. The group channel results are stored in the buffer in ascending order, in contrast to the buffer layout of the ADC result buffer in streaming

**priority level for each channel group**

*Dependencies:* [SRS\_Adc\_12447], [SRS\_Adc\_12818]

**modes for each ADC Channel Group**

Channel Group:

access mode.

**the conversion result not belonging to the ADC value**

not belonging to the ADC value.

*Rationale:* Information bits are microcontroller specific.

group is completed.

*Dependencies:* [SRS\_Adc\_12447] ADC channel group configuration.

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --.

<span id="page-14-0"></span>**6.1.2 Normal Operation**

*Type:* Valid

⌋( RS\_BRF\_01872)

⌋( RS\_BRF\_01872)

16 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

*Description:* The ADC Driver shall provide notification functions to inform the caller about the end of a conversion for a Channel Group.

**6.1.2.5 [SRS\_Adc\_12317] The ADC Driver shall provide notification functions** 

**to inform the caller about the end of a conversion for a Channel Group**

**6.1.2.2 [SRS\_Adc\_12824] The result alignment shall be configurable between** 

*Description:* The result alignment shall be configurable between right-alignment and left-

**6.1.2.3 [SRS\_Adc\_12819] The ADC Driver shall provide a synchronous service for reading the last valid conversion results of the selected channel** 

*Description:* The ADC Driver shall provide a synchronous service for reading the last

*Rationale:* Provide access to the most recent converted values of a channel group.

**6.1.2.4 [SRS\_Adc\_12822] The structure containing the results of a channel group conversion shall be generated with a uniform dimension**

*Description:* The structure containing the results of a channel group conversion shall be

*Rationale:* Channels within one group may have different sized result values (e.g. 8 bit,

largest (in number of bits) channel belonging to any group.

*Use Case:* This is the standard functionality for reading ADC values.

valid conversion results of the selected channel group (passed as

generated by the configuration tool with a uniform dimension, tailored on the

Code and runtime optimization in driver and upper layer.

**right-alignment and left-alignment**

alignment. *Rationale:* Information bits are microcontroller specific.

parameter).

10 bit, 12 bit, …).

*Dependencies:* [SRS\_Adc\_12447] ADC channel group configuration.

*Dependencies:* -- *Supporting Material:* --.

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01872)

**group**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --.

*Type:* Valid

*Use Case:* --

*.Conflicts:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01872)

⌋( RS\_BRF\_01872)

⌋( RS\_BRF\_01872)

⌈

⌈

⌈

⌈

17 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

**6.1.2.6 [SRS\_Adc\_12291] The ADC Driver shall provide a service for querying** 

*Description:* The ADC Driver shall provide a service for querying the status of an ADC

*Rationale:* Before reading a value it might be necessary to query the status of the ADC.

**6.1.2.7 [SRS\_Adc\_12318] The ADC driver shall provide a service to enable and** 

*Description:* The ADC driver shall provide a service to enable and disable each

*Rationale:* Prevents from invoking unwanted notifications (interrupts) and allows to

**6.1.2.8 [SRS\_Adc\_12364] The ADC driver shall provide services to start and stop the conversion of an ADC Channel Group for all conversion** 

*Description:* The ADC driver shall provide services to start and stop the conversion of an ADC Channel Group for all conversion modes. *Rationale:* Allow for software control of the start time of conversion of a group of

notification function separately.

next notification may arise.

channels.

Busy (conversion ongoing).

The ADC channel group status shall be one out of following four:

select the exact point in the execution flow of the software when the first or

**the status of an ADC Channel Group**

*Rationale:* Allow for non blocking access to the ADC.

Channel Group.

Idle.

Completed.

*Use Case:* The status can be used for access synchronization.

**disable each notification function separately**

Stream Completed.

⌋( RS\_BRF\_01872)

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01872)

**modes**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01872)

⌋( RS\_BRF\_01872)

⌈

⌈

⌈

18 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

**6.1.2.9 [SRS\_Adc\_12292] If the ADC provides signed values, the ADC driver** 

*Description:* If the ADC provides signed values, the ADC driver shall put the sign bit into

Example: ADC register with 12 bit, sign bit in bit 11 (in a microcontroller with

As "linear buffers", i.e. the ADC driver stops the conversion as soon

as the stream buffer is full (number of samples reached). As "circular buffers", i.e. the ADC driver continue the conversion even if the stream buffer is full (number of samples reached) by

identify most recent sample and number of available samples of a channel

*Rationale:* Allow mapping of ADC return values to standard AUTOSAR integer data

**6.1.2.10 [SRS\_Adc\_12288] Based on the channel group configuration the ADC** 

*Description:* Based on the channel group configuration the ADC driver shall be able to

handle the buffers of stream jobs in two different way:

wrapping around the buffer itself.

**6.1.2.11 [SRS\_Adc\_12802] The ADC driver shall provide (for streaming access** 

*Description:* The ADC driver shall provide (for streaming access mode) a service to

Passed parameters shall be: ADC channel group. Returned objects shall be: Number of samples. Pointer to last sample.

**mode) a service to identify most recent sample and number of available** 

**driver shall be able to handle the buffers of stream jobs**

*Rationale:* Allow cyclic streams of ADC conversion that run automatically.

*Dependencies:* [SRS\_Adc\_12280] ADC channel group results access mode.

**shall put the sign bit into the MSB of the return value**

the MSB of the return value.

a "Big Endian" byte ordering).

*Use Case:* Some microcontrollers provide signed ADC values.

types.

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01872)

⌋( RS\_BRF\_01872)

*Use Case:* Electric motor control.

**samples of a channel group**

group.

*Rationale:* To identify which samples can be used.

*Use Case:* Digital knock sensor acquisition.

⌋( RS\_BRF\_01872)

19 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

**6.1.2.15 [SRS\_ADC\_12827] The ADC driver shall implement an API which allows to read the target power state of the ADC HW module**

**6.1.2.12 [SRS\_Adc\_12823] The ADC driver shall provide services to enable and** 

*Description:* The ADC driver shall provide services to enable and disable HW triggers for

*Rationale:* Give the possibility to ignore upcoming hardware triggers at run-time.

**6.1.2.13 [SRS\_Adc\_12825] The results of the conversion of a channel group** 

*Description:* The results of the conversion of a channel group configured in streaming

**configured in streaming access mode shall be returned into a buffer**

access mode shall be returned into a buffer of n\*m elements (integers), where n is the number of channels belonging to the group, m the number of samples acquired per channel. In this way the first m elements belong to the first channel in the group, the second m elements to the second channel and

power state of the HW perifpheral from outside of the MCAL module. This

peripheral; this is useful to assert the actual state of the peripheral e.g. in order to know what operations are supported by the peripheral in a given

**disable HW triggers for each channel group**

each channel group.

*Dependencies:* [SRS\_Adc\_12447], [SRS\_Adc\_12817]

**with a fixed number of elements**

so on.

*Supporting Material:* Concept "ECU Degradation", V1.8

*Rationale:* Support channel group streaming conversion mode.

*Dependencies:* [SRS\_Adc\_12280] ADC channel group results access mode.

**6.1.2.14 [SRS\_ADC\_12826] The ADC driver shall implement an API which allows to read the current power state of the ADC HW module**

*Description:* The ADC driver shall implement an API which allows to read the current

*Rationale:* It must be possible to gather information on the current power state of a

API can be used by IoHwAbs and CDD SW Components.

moment or to decide in which power state it should be set.

⌈

⌈

⌈

⌈

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01448,RS\_BRF\_01184)

⌋( RS\_BRF\_01872)

⌋( RS\_BRF\_01872 )

20 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

*Description:* The *ADC* driver shall implement an API which allows to read the target

**6.1.2.16 [SRS\_ADC\_12828] The ADC Driver shall separate the power state** 

enabling of the validpower state).

transition the target peripheral.

**asynchronous power state transition behavior**

*Description:* The *ADC* Driver shall separate the power state transition sequence in two

*Rationale:* Some peripherals may take more time than others to execute all preliminary

**6.1.2.17 [SRS\_ADC\_12829] It shall be possible to configure a synchnous or an** 

case, which one.

*Supporting Material:* Concept "ECU Degradation", V1.8

**transition sequence in two parts**

transitions.

*Supporting Material:* Concept "ECU Degradation", V1.8

API can be used by IoHwAbs and CDD SW Components.

*Rationale:* It is necessary to get information on the target power state in order to

power state of the HW perifpheral from outside of the MCAL module. This

understand if a power state transition is being executed and, in positive

parts, a preparation phase (preliminary configuration changes to allow the peripheral to enter the target power state) and a setting phase (effective

transitions needed to get into a given power state. Moreover there could be some HW-related dependency between module, requiring to set a different peripheral in a specific power state or HW configuration before being able to

By splitting the process in a preparation and a setting phase, it is possible to synchronize different peripherals which than enter their validpower state all at the same time and it is also possible to coordinate HW state intermediate

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01448,RS\_BRF\_01184)

⌈

⌈

⌋( RS\_BRF\_01448,RS\_BRF\_01184)

21 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

*Description:* It shall be possible to configure a synchnous or an asynchronous power

*Rationale:* Some peripheral can be prepared to the validpower state in a negligible or

state transition behavior. In case a synchronous behavior is configured, the power transition preparation shall happen atomically and the SWC executing it must wait on the result. In case an asynchronous behavior is configured, the power transition preparation shall progress in background once requested and the MCAL module shall notify the registered SWC upon

acceptable time, which allows to spare the infrastructure needed to handle notifications, while blocking the caller for the time needed by the preparation. Some other peripheral could require some lengthier time to be prepared for the target power state, in this case the SWCs which expect a notification can instruct different modules to prepare for power state and go on with its execution, until all notifications are issued by the involved MCAL module.

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01184,RS\_BRF\_01952)

completion.

*Supporting Material:* Concept "ECU Degradation", V1.8

22 of 22 Document ID 111: AUTOSAR\_SRS\_ADCDriver - AUTOSAR confidential -

<span id="page-21-0"></span>**7 References**

<span id="page-21-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

[5] Software Standardization Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[1] List of Basic Software Modules

[2] Layered Software Architecture

[4] General Requirements on SPAL