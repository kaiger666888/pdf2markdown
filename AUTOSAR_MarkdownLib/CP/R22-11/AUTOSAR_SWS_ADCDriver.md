**Document Title** Specification of ADC Driver

**Document Change History**

• SWS\_ADC\_00460 editorially

• SWS\_ADC\_00338 modified • Chapter 9 picture includes from

Adc\_SetupResultBuffer,

Final to published

parameter passing • Editorial changes

updated

1 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

• Error classification tables updated

• API changed to asynchronous API:

Adc\_EnableHardwareTrigger, Adc\_DisableHardwareTrigger, Adc\_EnableGroupNotification, Adc\_DisableGroupNotification • Changed Document Status from

• Header file structure removed • Sequence chart and state diagram

• Minor modification in API for input

adapted according to TPS\_STDT\_00042

model

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 010

• Runtime error introduced; part of development errors changed into

• Exclude delta sigma ADC hardware

from scope of ADC driver • Minor modifications in API Adc\_SetupResultBuffer and

• Header file structure update

• Variant-Post-Build requirements

• Variant specific requirements for initialization API removed • Error classification table update

• DET changed from 'Development

• "Common" Published Information

• Removed chapter(s) on change

• API and configuration parameter added to support ECU degradation

• Common Published Information

• Requirement of ADC group status to be available for debugging removed

• AdcGroupId is changed to

Error Tracer' to 'Default Error Tracer'.

precompile time value in all variants.

runtime errors

Adc\_ReadGroup

• Editorial changes

• Editorial changes

removed

corrected

concept

removed

• ARXML adaptations

• Editorial changes

documentation

• BSW General rework

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.2

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

Administration

Administration

• ADC444 add

check correction

and AdcChannelId • InstanceId removed • ADC324 removed,

for Adc\_GetVersionInfo

config parameters added AdcEnableLimitCheck, AdcChannelLimitCheck, AdcChannelLowLimit, AdcChannelHighLimit and

• ADC debug support added.

alignment added.

• Legal disclaimer revised

Administration • Legal disclaimer revised

3 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Administration • Correction of: Table of Content

Adc\_ResultAlignmentType

• SWS\_Adc\_00124 version number

• SWS\_Adc\_00458 introduced , DET

• Limit checking support included; new

AdcChannelRangeSelect introduced.

• ADC configurable ADC data buffer

• Min/max values for AdcGroupId, AdcStreamingNumSamples, AdcMaxChannelResolution and AdcChannelResolution added.

• SWS\_Adc\_00337 reformulation • Limitation of ranges for AdcPrescale

• New API Adc\_ReadGroup introduced • Removed API Adc\_ValueReadGroup

• New configuration parameter added

• Configuration parameter removed

• \*ADC\_STREAMING\_BUFFER

• Priority mechanism improved • Type definitions modified and

• New state transitions defined

ADC\_STREAM\_COMPLETED

• State based requirements added • Sequence charts modified and

• ADC buffer access mode example

ADC\_E\_ALREADY\_INITIALIZED

ADC\_E\_PARAM\_CONFIG

ADC\_E\_BUFFER\_UNINIT • Part of existing requirments

• Added new requirement ID's

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Small layout adaptations made

SWS\_Adc\_00321-SWS\_Adc\_00432

• State diagrams added

\*ADC\_GRP\_PRIORITY\_IMP\_LEVEL

Adc\_GetStreamLastPointer

• \*AdcGroupReplacement • \*AdcPriorityImplementation • \*AdcResultBufferPointer • \*AdcEnableQueuing • \*AdcReadGroupApi

• Modified API

\_POINTER

extended

• New state

added

extended

• New DET's defined

added

• \*new DET

• \*new DET

• \*new DET

reformulated

extended

•

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Administration

Administration

4 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

• Removed the "On Demand"

available anymore.

trigger.

anymore).

Template.

Administration • Initial Release.

5 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

not available anymore.

functionality. Related services not

• Removed the "Gated Continuous" conversion mode. Related services

• Removed the distinction between internal and external hardware

• Introduced a priority mechanism for channel groups for allowing channel groups with higher priority to interrupt ongoing conversions (can cover also

the "On demand" functionality). • Reworked the "Streaming Access Mode". A dedicated data structure

conversion is now clearly defined. • Conversion values access now

allowed only through channel groups (no single channel value available.

for the returned values of a

Related service not available

• Document structure adapted to common Release 2.0 SWS

2006-11-28 2.1.14 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-11-0) 12

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-21-0) 22

[7.1 General behavior](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.1 Background & Rationale](#page-21-2) . . . . . . . . . . . . . . . . . . . . 22 [7.1.2 Requirements](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3 ADC Buffer Access Mode Example](#page-27-0) . . . . . . . . . . . . . . 28 [7.1.3.1 Example: Configuration](#page-28-0) . . . . . . . . . . . . . . . . 29 [7.1.3.2 Example: Initialization](#page-28-1) . . . . . . . . . . . . . . . . . 29 [7.1.3.3 Example: Adc\\_GetStreamLastPointer Usage](#page-29-0) . . . . 30 [7.1.3.4 Example: Adc\\_ReadGroup Usage](#page-29-1) . . . . . . . . . . 30

[7.2 Conversion processing and interaction](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [7.2.1 Background & Rationale](#page-30-1) . . . . . . . . . . . . . . . . . . . . 31 [7.2.2 Requirements](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3 State Diagrams](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3.1 ADC State Diagram for One-Shot/Continuous Group Conver-](#page-32-0)

[7.3.2 ADC State Diagram for HW/SW Trigger in One-Shot Group](#page-33-0)

[7.3.3 ADC State Diagram for SW Trigger in Continuous Conversion](#page-34-0)

[7.3.4 ADC State Diagram for One-Shot Conversion Mode, Soft-](#page-35-0)

[7.3.5 ADC State Diagram for One-Shot Conversion, Hardware](#page-36-0)

[7.3.6 ADC State Diagram for One-Shot Conversion Mode, Hard-](#page-37-0)

[7.3.7 ADC State Diagram for Continuous Conversion Mode, Soft-](#page-38-0)

7 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

[sion Mode](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[Conversion Mode](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34

[Mode](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[ware Trigger Source, Single Access Mode](#page-35-0) . . . . . . . . . . 36

[Trigger Source, Single Access Mode](#page-36-0) . . . . . . . . . . . . . . 37

[Mode](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[ware Trigger Source, Single Access Mode](#page-38-0) . . . . . . . . . . 39

[ware Trigger Source, Linear and Circular Streaming Access](#page-37-0)

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.3.8 ADC State Diagram for Continuous Conversion Mode, Soft-](#page-39-0)

[7.4 Support and management of HW low power states](#page-39-1) . . . . . . . . . . . 40 [7.4.1 Background](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.4.2 Requirements](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.5 Error Classification](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5.1 Development Errors](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5.2 Runtime Errors](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.3 Transient Faults](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.4 Production Errors](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.5 Extended Production Errors](#page-42-3) . . . . . . . . . . . . . . . . . . . 43

[8 API specification](#page-43-0) 44

8 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

[8.1 Imported types](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2 Type definitions](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.1 Adc\\_ConfigType](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.2 Adc\\_ChannelType](#page-43-4) . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.3 Adc\\_GroupType](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.4 Adc\\_ValueGroupType](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.5 Adc\\_PrescaleType](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2.6 Adc\\_ConversionTimeType](#page-45-1) . . . . . . . . . . . . . . . . . . . 46 [8.2.7 Adc\\_SamplingTimeType](#page-45-2) . . . . . . . . . . . . . . . . . . . . 46 [8.2.8 Adc\\_ResolutionType](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.9 Adc\\_StatusType](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.10 Adc\\_TriggerSourceType](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [8.2.11 Adc\\_GroupConvModeType](#page-47-1) . . . . . . . . . . . . . . . . . . . 48 [8.2.12 Adc\\_GroupPriorityType](#page-47-2) . . . . . . . . . . . . . . . . . . . . . 48 [8.2.13 Adc\\_GroupDefType](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . 49 [8.2.14 Adc\\_StreamNumSampleType](#page-48-1) . . . . . . . . . . . . . . . . . 49 [8.2.15 Adc\\_StreamBufferModeType](#page-48-2) . . . . . . . . . . . . . . . . . . 49 [8.2.16 Adc\\_GroupAccessModeType](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [8.2.17 Adc\\_HwTriggerSignalType](#page-49-1) . . . . . . . . . . . . . . . . . . . 50 [8.2.18 Adc\\_HwTriggerTimerType](#page-49-2) . . . . . . . . . . . . . . . . . . . . 50 [8.2.19 Adc\\_PriorityImplementationType](#page-50-0) . . . . . . . . . . . . . . . . 51 [8.2.20 Adc\\_GroupReplacementType](#page-50-1) . . . . . . . . . . . . . . . . . . 51 [8.2.21 Adc\\_ChannelRangeSelectType](#page-51-0) . . . . . . . . . . . . . . . . . 52 [8.2.22 Adc\\_ResultAlignmentType](#page-51-1) . . . . . . . . . . . . . . . . . . . 52 [8.2.23 Adc\\_PowerStateType](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.24 Adc\\_PowerStateRequestResultType](#page-52-0) . . . . . . . . . . . . . . 53 [8.3 Function definitions](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.1 Adc\\_Init](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.2 Adc\\_SetupResultBuffer](#page-54-0) . . . . . . . . . . . . . . . . . . . . . 55 [8.3.3 Adc\\_DeInit](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.4 Adc\\_StartGroupConversion](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [8.3.5 Adc\\_StopGroupConversion](#page-58-0) . . . . . . . . . . . . . . . . . . . 59

[ware Trigger Source, Linear and Circular Streaming Access](#page-39-0)

[Mode](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[8.3.6 Adc\\_ReadGroup](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.7 Adc\\_EnableHardwareTrigger](#page-61-0) . . . . . . . . . . . . . . . . . . 62 [8.3.8 Adc\\_DisableHardwareTrigger](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [8.3.9 Adc\\_EnableGroupNotification](#page-64-0) . . . . . . . . . . . . . . . . . 65 [8.3.10 Adc\\_DisableGroupNotification](#page-65-0) . . . . . . . . . . . . . . . . . 66 [8.3.11 Adc\\_GetGroupStatus](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.12 Adc\\_GetStreamLastPointer](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [8.3.13 Adc\\_GetVersionInfo](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . 72 [8.3.14 Adc\\_SetPowerState](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . 72 [8.3.15 Adc\\_GetCurrentPowerState](#page-73-0) . . . . . . . . . . . . . . . . . . 74 [8.3.16 Adc\\_GetTargetPowerState](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [8.3.17 Adc\\_PreparePowerState](#page-74-1) . . . . . . . . . . . . . . . . . . . . 75 [8.4 Callback notifications](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.5 Scheduled functions](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.5.1 Adc\\_Main\\_PowerTransitionManager](#page-76-1) . . . . . . . . . . . . . . 77 [8.6 Expected interfaces](#page-76-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.6.1 Mandatory Interfaces](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . 78 [8.6.2 Optional Interfaces](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.6.3 Configurable interfaces](#page-77-2) . . . . . . . . . . . . . . . . . . . . . 78 [8.6.3.1 IoHwAb\\_Adc\\_Notification<#groupID>](#page-78-0) . . . . . . . . 79 [8.6.3.2 IoHwAb\\_Adc\\_NotifyReadyForPowerState<#Mode>](#page-79-0) . 80

[9 Sequence diagrams](#page-80-0) 81

[10 Configuration specification](#page-90-0) 91

9 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

[10.1 How to read this chapter](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.2 Containers and configuration parameters](#page-90-2) . . . . . . . . . . . . . . . . . 91 [10.2.1 Adc](#page-90-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.2.2 AdcGeneral](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.3 AdcPowerStateConfig](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . 97 [10.2.4 AdcConfigSet](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [10.2.5 AdcChannel](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [10.2.6 AdcHwUnit](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.3 Published Information](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.3.1 AdcPublishedInformation](#page-110-1) . . . . . . . . . . . . . . . . . . . . 111 [10.4 Configuration of symbolic names](#page-112-0) . . . . . . . . . . . . . . . . . . . . . 113

[9.1 Initialization of the ADC Driver](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . 81 [9.2 De-Initialization of the ADC Driver](#page-80-2) . . . . . . . . . . . . . . . . . . . . . 81 [9.3 Software triggered One-Shot conversion without notification](#page-81-0) . . . . . . 82 [9.4 Software triggered continuous conversion with notification](#page-82-0) . . . . . . . 83 [9.5 Hardware triggered One-Shot conversion with notification](#page-83-0) . . . . . . . 84 [9.6 HW Trigger- One-Shot conversion - Linear Streaming](#page-84-0) . . . . . . . . . . 85 [9.7 No Priority Mechanism - No Queuing](#page-85-0) . . . . . . . . . . . . . . . . . . . 86 [9.8 No Priority Mechanism - SW Queuing](#page-86-0) . . . . . . . . . . . . . . . . . . 87 [9.9 HW\\_SW Priority Mechanism - SW Queuing](#page-87-0) . . . . . . . . . . . . . . . 88 [9.10 HW Priority Mechanism - HW Queuing](#page-88-0) . . . . . . . . . . . . . . . . . . 89 [9.11 HW\\_SW Priority Mechanism - HW/SW Queuing](#page-89-0) . . . . . . . . . . . . . 90

[A Not applicable requirements](#page-113-0) 114

10 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-10-0"></span>**1 Introduction and functional overview**

scope of this specification.

status and result of a conversion.

This specification describes the functionality, API and the configuration of the AU-TOSAR Basic Software module ADC Driver. The ADC driver is targeting Successive Approximation ADC Hardware. Delta Sigma ADC conversion use cases are out of

The ADC module initializes and controls the internal Analogue Digital Converter Unit(s) of the microcontroller. It provides services to start and stop a conversion respectively to enable and disable the trigger source for a conversion. Furthermore it provides services to enable and disable a notification mechanism and routines to query the

The ADC module works on so called ADC Channel Groups, which are build from so called ADC Channels.An ADC Channel Group combines an analogue input pin (ADC Channel), the needed ADC circuitry itself and conversion result register into an entity

11 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

that can be individually controlled and accessed via the ADC module.

<span id="page-11-0"></span>**2 Acronyms and Abbreviations**

**Description:**

DEM Diagnostic Event Manager DET Default Error Tracer ADC Analogue Digital Converter MCU Microcontroller Unit

HW Hardware SW Software

Conversion Mode One-Shot:

API Application Programming Interface

the same port pin.

A/D converter).

detected.

Continuous:

Acquisition Time Sample Time + Conversion Time.

ADC HW Unit Represents a microcontroller input electronic device that includes all parts necessary to perform

ADC Channel Represents a logical ADC entity bound to one port pin. Multiple ADC entities can be mapped to

ADC Channel Group A group of ADC channels linked to the same ADC hardware unit (e.g. one Sample&Hold and one

The conversion of the whole group is triggered by one trigger source.

is selected one sample of each group channel is held in the buffer. Software Trigger Software API call that starts the conversion of one ADC channel group or a continuous series of

Hardware Trigger ADC internal trigger signal that starts one conversion of an ADC channel group. ADC hardware

function a software triggered ADC channel group conversion can be started.

Time during which the analogue value is sampled (e.g. loading the capacitor, ...)

The user of the ADC Driver has to provide a buffer for every group. This buffer can hold multiple samples of the same group channel if streaming access mode is selected. If single access mode

trigger are generated internally in the ADC hardware, e.g. based on an ADC timer or a trigger edge signal. The trigger hardware is tightly coupled or integrated in the ADC hardware. No software is required to start the ADC channel group conversion after the hardware trigger is

Note: If the ADC hardware does not support hardware trigger, a similar behavior can be realized with software trigger in combination with the GPT/ICU driver. E.g. in a GPT timer notification

The conversion of an ADC channel group is performed once after a trigger and the results are

The conversions of an ADC channel group are performed continuously after a software API call (start) and the results are written to the assigned result buffer. The conversions themselves are running automatically (hardware/interrupt controlled). The Continuous conversions can be

an "analogue to digital conversion".

ADC channel group conversions.

written to the assigned result buffer.

stopped by a software API call (stop).

A trigger can be a software API call or a hardware event.

Conversion Time Time during which the sampled analogue value is converted into digital representation.

**Table 2.1: Acronyms and abbreviations used in this document**

12 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

ADC Module ADC Basic Software module ADC Driver, abbreviated also with ADC Driver

**Abbreviation / Acronym:**

ADC Result Buffer (ADC Streaming Buffer, ADC Stream Buffer)

Sampling Time, Sample Time

<span id="page-12-0"></span>**3 Related documentation**

AUTOSAR\_SWS\_BSWGeneral

<span id="page-12-2"></span>**3.2 Related specification**

quired specification for ADC Driver.

also valid for ADC Driver.

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[1\]](#page-12-3), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-12-3"></span>[1] General Specification of Basic Software Modules

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

Power State Control APIs are implementable only if the MCAL driver owns the

complete underlying HW peripheral i.e. the HW peripheral is not accessed by

14 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-13-1"></span>**4.1 Limitations**

other MCAL modules

No restrictions.

<span id="page-14-0"></span>**5 Dependencies to other modules**

The Microcontroller Unit Driver (MCU Driver) is primarily responsible for initializing and controlling the chip's internal clock sources and clock prescalers. The clock frequency

The PORT module shall configure the port pins used by the ADC module. Both ana-

15 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

logue input pins and external trigger pins have to be considered.

**Module MCU Driver**

• Trigger frequency

• Conversion time

• Sampling time

**Module PORT driver**

may affect:

[\[SWS\\_Adc\\_00140\]](#page-23-0) [\[SWS\\_Adc\\_00382\]](#page-22-0)

[\[SWS\\_Adc\\_00219\]](#page-70-0) [\[SWS\\_Adc\\_00220\]](#page-66-1) [\[SWS\\_Adc\\_00221\]](#page-67-0) [\[SWS\\_Adc\\_00222\]](#page-67-1) [\[SWS\\_Adc\\_00224\]](#page-68-0) [\[SWS\\_Adc\\_00226\]](#page-68-1) [\[SWS\\_Adc\\_00325\]](#page-68-2) [\[SWS\\_Adc\\_00326\]](#page-70-1) [\[SWS\\_Adc\\_00327\]](#page-70-2) [\[SWS\\_Adc\\_00328\]](#page-70-3) [\[SWS\\_Adc\\_00329\]](#page-60-2) [\[SWS\\_Adc\\_00330\]](#page-60-3)

[\[SWS\\_Adc\\_00113\]](#page-60-4) [\[SWS\\_Adc\\_00214\]](#page-69-1)

[\[SWS\\_Adc\\_00104\]](#page-78-1) [\[SWS\\_Adc\\_00155\]](#page-58-1) [\[SWS\\_Adc\\_00156\]](#page-56-1) [\[SWS\\_Adc\\_00157\]](#page-63-1)

[\[SWS\\_Adc\\_00057\]](#page-65-1) [\[SWS\\_Adc\\_00058\]](#page-66-2) [\[SWS\\_Adc\\_00077\]](#page-53-0) [\[SWS\\_Adc\\_00156\]](#page-56-1)

[\[SWS\\_Adc\\_00060\]](#page-25-0) [\[SWS\\_Adc\\_00061\]](#page-56-2) [\[SWS\\_Adc\\_00145\]](#page-63-2) [\[SWS\\_Adc\\_00146\]](#page-56-3) [\[SWS\\_Adc\\_00157\]](#page-63-1) [\[SWS\\_Adc\\_00356\]](#page-22-2) [\[SWS\\_Adc\\_00357\]](#page-22-3) [\[SWS\\_Adc\\_00385\]](#page-58-2)

[\[SWS\\_Adc\\_00090\]](#page-21-4) [\[SWS\\_Adc\\_00091\]](#page-21-5) [\[SWS\\_Adc\\_00098\]](#page-109-1) [\[SWS\\_Adc\\_00099\]](#page-112-1) [\[SWS\\_Adc\\_00100\]](#page-65-2) [\[SWS\\_Adc\\_00101\]](#page-66-3) [\[SWS\\_Adc\\_00104\]](#page-78-1) [\[SWS\\_Adc\\_00277\]](#page-21-6)

[\[SWS\\_Adc\\_00214\]](#page-69-1) [\[SWS\\_Adc\\_00216\]](#page-70-4)

[\[SWS\\_Adc\\_00146\]](#page-56-3) [\[SWS\\_Adc\\_00279\]](#page-22-4) [\[SWS\\_Adc\\_00283\]](#page-59-0) [\[SWS\\_Adc\\_00356\]](#page-22-2)

[\[SWS\\_Adc\\_00113\]](#page-60-4) [\[SWS\\_Adc\\_00122\]](#page-60-1)

[\[SWS\\_Adc\\_00288\]](#page-23-1) [\[SWS\\_Adc\\_00289\]](#page-24-0) [\[SWS\\_Adc\\_00310\]](#page-23-2) [\[SWS\\_Adc\\_00340\]](#page-24-1)

[\[SWS\\_Adc\\_00383\]](#page-22-1)

[\[SWS\\_Adc\\_00122\]](#page-60-1)

[\[SWS\\_Adc\\_00331\]](#page-61-1)

[\[SWS\\_Adc\\_00099\]](#page-112-1)

[\[SWS\\_Adc\\_00157\]](#page-63-1)

[\[SWS\\_Adc\\_00386\]](#page-58-3)

[\[SWS\\_Adc\\_00280\]](#page-31-2)

[\[SWS\\_Adc\\_00219\]](#page-70-0)

[\[SWS\\_Adc\\_00357\]](#page-22-3)

[\[SWS\\_Adc\\_00092\]](#page-21-7)

[\[SWS\\_Adc\\_00318\]](#page-44-2)

[\[SWS\\_Adc\\_00341\]](#page-24-2)

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-5"></span>**[SRS\_Adc\_12280]** The ADC Driver shall allow a specific

<span id="page-15-11"></span>**[SRS\_Adc\_12283]** The ADC driver shall mask out

<span id="page-15-12"></span>**[SRS\_Adc\_12291]** The ADC Driver shall provide a

<span id="page-15-10"></span>**[SRS\_Adc\_12292]** If the ADC provides signed values,

<span id="page-15-14"></span>**[SRS\_Adc\_12307]** The ADC Driver shall support a

<span id="page-15-9"></span>**[SRS\_Adc\_12317]** The ADC Driver shall provide

<span id="page-15-8"></span>**[SRS\_Adc\_12318]** The ADC driver shall provide a

<span id="page-15-4"></span>**[SRS\_Adc\_12364]** The ADC driver shall provide services

<span id="page-15-1"></span>**[SRS\_Adc\_12447]** The ADC Driver shall allow to group

<span id="page-15-13"></span>**[SRS\_Adc\_12802]** The ADC driver shall provide (for

per channel

for a Channel Group

Channel Group

ADC Channel Group

**Requirement Description Satisfied by**

result access modes for each ADC

information bits from the conversion result not belonging to the ADC value

service for querying the status of an

the ADC driver shall put the sign bit into the MSB of the return value

specific basic static configurations

notification functions to inform the caller about the end of a conversion

service to enable and disable each notification function separately

to start and stop the conversion of an

ADC Channel Group for all conversion modes

same ADC HW unit

channel group

<span id="page-15-3"></span>**[SRS\_Adc\_12817]** The ADC Driver shall allow for each

source

<span id="page-15-7"></span>**[SRS\_Adc\_12819]** The ADC Driver shall provide a

<span id="page-15-6"></span>**[SRS\_Adc\_12820]** The ADC driver shall allow the

<span id="page-15-2"></span>**[SRS\_Adc\_12818]** The ADC Driver shall allow assigning

ADC Channel Group

selected channel group

each channel group

ADC channels that belong to the

streaming access mode) a service to identify most recent sample and number of available samples of a

ADC channel group the static configuration of exactly one trigger

one ADC channel to more than one

synchronous service for reading the last valid conversion results of the

configuration of a priority level for

5

16 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

4

[\[SWS\\_Adc\\_00320\]](#page-44-3)

[\[SWS\\_Adc\\_00113\]](#page-60-4)

[\[SWS\\_Adc\\_00319\]](#page-44-4)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00054\]](#page-53-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00114\]](#page-61-2) [\[SWS\\_Adc\\_00116\]](#page-63-3) [\[SWS\\_Adc\\_00144\]](#page-61-3) [\[SWS\\_Adc\\_00273\]](#page-62-0) [\[SWS\\_Adc\\_00281\]](#page-62-1) [\[SWS\\_Adc\\_00282\]](#page-64-1)

**Requirement Description Satisfied by**

a channel group conversion shall be generated with a uniform dimension

to enable and disable HW triggers for

configurable between right-alignment

<span id="page-16-1"></span>**[SRS\_Adc\_12822]** The structure containing the results of

<span id="page-16-4"></span>**[SRS\_Adc\_12823]** The ADC driver shall provide services

<span id="page-16-3"></span>**[SRS\_Adc\_12824]** The result alignment shall be

<span id="page-16-0"></span>**[SRS\_Adc\_12825]** The results of the conversion of a

<span id="page-16-9"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-16-13"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-16-12"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-16-14"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

standard.

<span id="page-16-15"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-16-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-7"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-16-8"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

modules

<span id="page-16-6"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

the Basis-SW

plausibility checks

<span id="page-16-10"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-16-5"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

for human beings

<span id="page-16-11"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

each channel group

and left-alignment

number of elements

horizontal interfaces

compiler dependent.

C 2012 Standard.

channel group configured in streaming access mode shall be returned into a buffer with a fixed

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA

documented according to a common

SW Modules shall be documented for a defined configuration for all supported platforms.

able to initialize variables and hardware in a separate initialization

Basic SW module shall be readable

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

function defined in a common API in

5

17 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

4

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00266\]](#page-64-2)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00224\]](#page-68-0)

[\[SWS\\_Adc\\_00111\]](#page-55-2)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00125\]](#page-56-5) [\[SWS\\_Adc\\_00126\]](#page-59-2) [\[SWS\\_Adc\\_00128\]](#page-62-4) [\[SWS\\_Adc\\_00129\]](#page-64-3) [\[SWS\\_Adc\\_00131\]](#page-66-4) [\[SWS\\_Adc\\_00152\]](#page-61-4) [\[SWS\\_Adc\\_00225\]](#page-69-2) [\[SWS\\_Adc\\_00241\]](#page-59-3)

[\[SWS\\_Adc\\_00120\]](#page-62-2) [\[SWS\\_Adc\\_00121\]](#page-63-4) [\[SWS\\_Adc\\_00228\]](#page-55-1) [\[SWS\\_Adc\\_00259\]](#page-56-4) [\[SWS\\_Adc\\_00260\]](#page-59-1) [\[SWS\\_Adc\\_00265\]](#page-62-3)

**Requirement Description Satisfied by**

shall provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at

Modules shall only export information

<span id="page-17-9"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

shall not define global data in their header files, but in the C file

<span id="page-17-13"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

Modules shall check passed API

routines and functions that are running in interrupt context shall be

Modules shall avoid the duplication of

instead of functions where source code is used and runtime is critical

provide an XML file that contains the

<span id="page-17-3"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_Adc\\_00221\]](#page-67-0) [\[SWS\\_Adc\\_00222\]](#page-67-1)

5

18 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

parameters for validity

Modules shall only import the necessary information

needed by other modules

shall be compiler and platform

<span id="page-17-5"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-17-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-17-10"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-17-11"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

<span id="page-17-14"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

<span id="page-17-15"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-17-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-17-6"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-17-12"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-17-16"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

<span id="page-17-18"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-17-0"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-17-7"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-17-17"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

even mixed

<span id="page-17-8"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

<span id="page-17-4"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

unit

all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be preferably in physical time

meta data

kept short

independent

pre-compile-time

4

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00082\]](#page-78-2)

[\[SWS\\_Adc\\_00082\]](#page-78-2)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00241\]](#page-59-3)

[\[SWS\\_Adc\\_00054\]](#page-53-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00054\]](#page-53-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00107\]](#page-53-2) [\[SWS\\_Adc\\_00125\]](#page-56-5) [\[SWS\\_Adc\\_00126\]](#page-59-2) [\[SWS\\_Adc\\_00128\]](#page-62-4) [\[SWS\\_Adc\\_00129\]](#page-64-3) [\[SWS\\_Adc\\_00131\]](#page-66-4) [\[SWS\\_Adc\\_00133\]](#page-56-6) [\[SWS\\_Adc\\_00136\]](#page-62-5) [\[SWS\\_Adc\\_00137\]](#page-64-4) [\[SWS\\_Adc\\_00152\]](#page-61-4) [\[SWS\\_Adc\\_00154\]](#page-55-3) [\[SWS\\_Adc\\_00164\]](#page-59-4) [\[SWS\\_Adc\\_00165\]](#page-65-3) [\[SWS\\_Adc\\_00166\]](#page-66-5) [\[SWS\\_Adc\\_00218\]](#page-70-5) [\[SWS\\_Adc\\_00225\]](#page-69-2)

[\[SWS\\_Adc\\_00107\]](#page-53-2) [\[SWS\\_Adc\\_00154\]](#page-55-3) [\[SWS\\_Adc\\_00294\]](#page-58-4) [\[SWS\\_Adc\\_00295\]](#page-59-5) [\[SWS\\_Adc\\_00297\]](#page-62-6) [\[SWS\\_Adc\\_00298\]](#page-64-5) [\[SWS\\_Adc\\_00299\]](#page-65-4) [\[SWS\\_Adc\\_00300\]](#page-66-6) [\[SWS\\_Adc\\_00301\]](#page-69-3) [\[SWS\\_Adc\\_00302\]](#page-70-6)

**Requirement Description Satisfied by**

instances of BSW drivers shall be in

standard return type shall be defined

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

configuration and conditions for

achieved on object code basis in the stage after compiling and before

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

instances of BSW modules shall be

configuration structure as single

initialized shall be configurable

SW-C shall report error events only after the Dem is fully operational.

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to enter

5

19 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-18-13"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-18-15"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

possible

<span id="page-18-5"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-18-14"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-18-7"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-18-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-18-6"></span>**[SRS\_BSW\_00398]** The link-time configuration is

linking

<span id="page-18-0"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-18-2"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-18-12"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-18-8"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-18-11"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-18-9"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

<span id="page-18-10"></span>**[SRS\_BSW\_00424]** BSW module main processing

a wait state

<span id="page-18-1"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

have parameters

detecting an error

<span id="page-18-4"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

4

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00104\]](#page-78-1)

[\[SWS\\_Adc\\_00085\]](#page-78-6)

[\[SWS\\_Adc\\_00054\]](#page-53-1)

[\[SWS\\_Adc\\_00113\]](#page-60-4)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00056\]](#page-53-3)

5

20 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

[\[SWS\\_Adc\\_00057\]](#page-65-1) [\[SWS\\_Adc\\_00058\]](#page-66-2) [\[SWS\\_Adc\\_00082\]](#page-78-2) [\[SWS\\_Adc\\_00083\]](#page-78-3)

[\[SWS\\_Adc\\_00080\]](#page-78-4) [\[SWS\\_Adc\\_00084\]](#page-78-5)

**Requirement Description Satisfied by**

of schedulable objects

between BSW modules

description template

template shall provide means to model the defined trigger conditions

consistency of data which is shared

documented in the BSW module

processing function(s) has to be executed in a specific order or

<span id="page-19-9"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

processing functions for read/receive and write/transmit data path

allowed to be called from task bodies provided by the BSW Scheduler

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

if the change of the operation mode leads to degradation of running

wake-up conditions depending on the

initialized in a defined sequence

from a wake-up interrupt shall report

drivers and handlers

interface for initialization

selected operation mode

the wake-up reason

blocking implementation

its handler or manager

the configured resources

that is most efficient in terms of memory and runtime resources

<span id="page-19-5"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-19-6"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-19-7"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-19-8"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-19-10"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-19-11"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-19-3"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-19-4"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

mechanism

<span id="page-19-0"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-19-2"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-19-14"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

<span id="page-19-15"></span>**[SRS\_SPAL\_12067]** All driver modules shall set their

<span id="page-19-12"></span>**[SRS\_SPAL\_12068]** The modules of the MCAL shall be

<span id="page-19-13"></span>**[SRS\_SPAL\_12069]** All drivers of the SPAL that wake up

<span id="page-19-17"></span>**[SRS\_SPAL\_12078]** The drivers shall be coded in a way

<span id="page-19-18"></span>**[SRS\_SPAL\_12092]** The driver's API shall be accessed by

<span id="page-19-1"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

<span id="page-19-16"></span>**[SRS\_SPAL\_12077]** All drivers shall provide a non

4

[\[SWS\\_Adc\\_00078\]](#page-77-3)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_NA\\_00460\]](#page-113-1)

[\[SWS\\_Adc\\_00110\]](#page-55-4) [\[SWS\\_Adc\\_00111\]](#page-55-2)

[\[SWS\\_Adc\\_00107\]](#page-53-2) [\[SWS\\_Adc\\_00125\]](#page-56-5) [\[SWS\\_Adc\\_00126\]](#page-59-2) [\[SWS\\_Adc\\_00128\]](#page-62-4) [\[SWS\\_Adc\\_00129\]](#page-64-3) [\[SWS\\_Adc\\_00131\]](#page-66-4) [\[SWS\\_Adc\\_00133\]](#page-56-6) [\[SWS\\_Adc\\_00136\]](#page-62-5) [\[SWS\\_Adc\\_00137\]](#page-64-4) [\[SWS\\_Adc\\_00152\]](#page-61-4) [\[SWS\\_Adc\\_00154\]](#page-55-3) [\[SWS\\_Adc\\_00164\]](#page-59-4) [\[SWS\\_Adc\\_00165\]](#page-65-3) [\[SWS\\_Adc\\_00166\]](#page-66-5) [\[SWS\\_Adc\\_00225\]](#page-69-2) [\[SWS\\_Adc\\_00241\]](#page-59-3)

[\[SWS\\_Adc\\_00054\]](#page-53-1) [\[SWS\\_Adc\\_00246\]](#page-53-4) [\[SWS\\_Adc\\_00247\]](#page-53-5) [\[SWS\\_Adc\\_00248\]](#page-53-6) [\[SWS\\_Adc\\_00249\]](#page-53-7) [\[SWS\\_Adc\\_00250\]](#page-53-8)

**Requirement Description Satisfied by**

resetting the interrupt flags and calling the according notification

interface for de-initialization

different operation modes shall provide a service for mode selection

MCAL drivers and/or the MCU driver

specific behavior after a development

of controller registers shall apply to all

**Table 6.1: RequirementsTracing**

21 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

shall be combined and forwarded

driver implementations

<span id="page-20-3"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

function

<span id="page-20-2"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

<span id="page-20-6"></span>**[SRS\_SPAL\_12169]** All driver modules that provide

<span id="page-20-7"></span>**[SRS\_SPAL\_12265]** Configuration data shall be kept constant

<span id="page-20-1"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

<span id="page-20-4"></span>**[SRS\_SPAL\_12267]** Wakeup sources shall be initialized by

<span id="page-20-0"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-20-5"></span>**[SRS\_SPAL\_12463]** The register initialization settings

error detection

**Wording**

Fixed channel, single conversion,

Fixed channel, single conversion,

software trigger.

hardware trigger.

software trigger.

hardware trigger.

conversion.

Auto scan, continuous

conversion.

Fixed channel,continuous

Auto scan, single conversion,

Auto scan, single conversion,

<span id="page-21-0"></span>**7 Functional specification**

The table below shows a list of possible desired functionalities of an ADC user and in which way they are provided by the ADC module. Furthermore the table also depicts a possible realization and the mapping of these functionalities to the capabilities of a

**Desired Functionality ADC Driver Function Example: C16x Derivate**

Software triggered one-shot conversion where the converted group consists of exactly one channel.

Hardware triggered one-shot conversion where the converted group consists of exactly one channel.

Continuous conversion where the converted group

Software triggered one-shot conversion where the converted group consists of more than one

Hardware triggered one-shot conversion where the converted group consists of more than one

Continuous conversion where the converted group

**Table 7.1: Different possibilities of One-shot and Continuous conversions**

<span id="page-21-4"></span>**[SWS\_Adc\_00090]** dThe ADC module shall allow grouping of one or more ADC chan-

<span id="page-21-5"></span>**[SWS\_Adc\_00091]** dThe ADC module's configuration shall be such that an ADC Chan-

**[SWS\_Adc\_00451]** dThe ADC module's configuration shall be such that an ADC Channel group contains exactly one ADC Channel if the global limit checking feature is en-

<span id="page-21-7"></span>**[SWS\_Adc\_00092]** dThe ADC module shall allow the assignment of an ADC channel

<span id="page-21-6"></span>**[SWS\_Adc\_00277]** dThe ADC module's configuration shall be such that all channels contained in one ADC Channel group shall belong to the same ADC HW Unit.c*[\(SRS\\_-](#page-15-1)*

22 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

abled and the channel specific limit checking is enabled for the ADC Channel.c*()*

consists of exactly one channel.

consists of more than one channel.

channel.

channel.

nels into so called ADC Channel groups.c*[\(SRS\\_Adc\\_12447\)](#page-15-1)*

The ADC module supports the following conversion modes:

to more than one group.c*[\(SRS\\_Adc\\_12818\)](#page-15-2)*

nel group contains at least one ADC Channel.c*[\(SRS\\_Adc\\_12447\)](#page-15-1)*

<span id="page-21-1"></span>**7.1 General behavior**

<span id="page-21-2"></span>**7.1.1 Background & Rationale**

commercial microcontroller (C16x).

Just one conversion result of a

Cyclic conversion of a single

Just one conversion result of each channel within a group.

Cyclic conversion of each channel within a group.

Repeated conversion of each channel within a group.

<span id="page-21-3"></span>**7.1.2 Requirements**

*[Adc\\_12447\)](#page-15-1)*

Repeated conversion of a single

single channel.

channel.

channel.

• **[SWS\_Adc\_00380]** dThe ADC module shall support the conversion mode "Oneshot Conversion" for all ADC Channel groups. One-shot conversion means that exactly one conversion is executed for each channel configured for the group

• **[SWS\_Adc\_00381]** dThe ADC module shall support the conversion mode "Continuous Conversion[1]" for all ADC Channel groups with trigger source software."Continuous Conversion" means that after the conversion has been completed, the conversion of the whole group is repeated. The conversions of the individual ADC channels within the group as well as the repetition of the whole group don't need any additional trigger events to be executed. Converting the individual channels within the group can be done sequentially or in parallel de-

<span id="page-22-2"></span>• **[SWS\_Adc\_00356]** dThe ADC module shall support the start condition "Software API Call" for all conversion modes. The trigger source "Software API Call" means that the conversion of an ADC Channel group is started/stopped with a service

<span id="page-22-3"></span>• **[SWS\_Adc\_00357]** dThe ADC module shall support the start condition "Hardware Event" for groups configured in One-Shot conversion mode. The trigger source "Hardware Event" means that the conversion of an ADC Channel group can be started by a hardware event, e.g. an expired timer or an edge detected

<span id="page-22-4"></span>**[SWS\_Adc\_00279]** dThe ADC module shall allow configuring exactly one trigger

<span id="page-22-0"></span>• **[SWS\_Adc\_00382]** dThe ADC module shall support result access using the API function Adc\_GetStreamLastPointer. Calling Adc\_GetStreamLastPointer informs the user about the position of the group conversion results of the latest conversion round in the result buffer and about the number of valid conversion results in the result buffer. The result buffer is an external buffer provided from the application.c

Note: The function is used for both types of groups, configured in Streaming Access Mode and in Single Access Mode (Single Access Mode is handled equal to Streaming

<span id="page-22-1"></span>• **[SWS\_Adc\_00383]** dThe ADC module shall support result access using the API function Adc\_ReadGroup, if the generation of this API function is statically configured. Calling Adc\_ReadGroup copies the group conversion results of the latest conversion round to an application buffer which start address is specified as API

Note: The function is used for both types of groups, configured in Streaming Access

23 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

pending on hardware and/or software capabilities.c*()*

on an input line.c*[\(SRS\\_Adc\\_12817,](#page-15-3) [SRS\\_Adc\\_12364\)](#page-15-4)*

source for each ADC Channel group.c*[\(SRS\\_Adc\\_12817\)](#page-15-3)*

Access Mode with Streaming Counter equal to 1).

The ADC module supports the following result access modes:

parameter of Adc\_ReadGroup.c*[\(SRS\\_Adc\\_12280\)](#page-15-5)*

The ADC module supports the following start conditions or trigger sources:

provided by the ADC module.c*[\(SRS\\_Adc\\_12817,](#page-15-3) [SRS\\_Adc\\_12364\)](#page-15-4)*

being converted.c*()*

*[\(SRS\\_Adc\\_12280\)](#page-15-5)*

Mode and in Single Access Mode.

<span id="page-23-0"></span>**[SWS\_Adc\_00140]** dThe ADC module shall guarantee the consistency of the returned

The consistency of the group channel results can be obtained with the following meth-

In any case, new result data must be read out from the result buffer (e.g. via Adc\_Read Group) before they are overwritten. If the function Adc\_GetGroupStatus reports state ADC\_STREAM\_COMPLETED and conversions for the same group are still ongoing (continuous conversion or hardware triggered conversion), the user is responsible to access the results in the result buffer, before the ADC driver overwrites the group result

**[SWS\_Adc\_00384]** dThe ADC module's environment shall ensure that a conversion has been completed for the requested group before requesting the conversion result.c

Note: If no conversion has been completed for the requested channel group (e.g. because the conversion of the ADC Channel group has been stopped by the user) the value returned by the ADC module will be arbitrary (Adc\_GetStreamLastPointer will

<span id="page-23-1"></span>**[SWS\_Adc\_00288]** dThe ADC module shall allow the configuration of a priority level

Note: This implies a prioritization mechanism, implemented in SW, or where available, supported by the HW. Groups with trigger source HW are prioritized always with the

<span id="page-23-2"></span>**[SWS\_Adc\_00310]** dThe ADC module's priority mechanism shall allow aborting and

**[SWS\_Adc\_00345]** dThe ADC module's priority mechanism shall allow suspending

**[SWS\_Adc\_00430]** dThe ADC module shall allow a group specific configuration whether the abort/restart or suspend/resume mechanism is used for interrupted chan-

Note: In contrast to the software controlled abort/restart or suspend/resume mechanism on channel group level, the ADC hardware can support abort/restart and suspend/resume mechanism on ADC channel level. It is up to the implementation which

**[SWS\_Adc\_00311]** dThe ADC module's priority mechanism shall allow the queuing of

24 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

return 0 and read NULL\_PTR; Adc\_ReadGroup will return E\_NOT\_OK).

restarting of channel group conversions.c*[\(SRS\\_Adc\\_12820\)](#page-15-6)*

result value for each completed conversion.c*[\(SRS\\_Adc\\_12280\)](#page-15-5)*

Note:

buffer.

*()*

ods on the application side:

• Using group notification mechanism

for each channel group.c*[\(SRS\\_Adc\\_12820\)](#page-15-6)*

and resuming of channel group conversions.c*()*

of both mechanisms is implemented on channel level.

HW prioritization mechanism.

requests for different groups.c*()*

nel groups.c*()*

• Polling via API function Adc\_GetGroupStatus

Note: Higher priority groups can abort or suspend lower priority groups. In this case the priority handler should put the interrupted channel group conversion in the queue and this channel group conversion will be restarted or resumed later, transparently to

**[SWS\_Adc\_00312]** dIn the ADC module's priority mechanism the lowest priority is 0.c

<span id="page-24-0"></span>**[SWS\_Adc\_00289]** dThe ADC module's priority mechanism shall allow the configura-

**[SWS\_Adc\_00315]** dThe ADC module shall support the static configuration option to

<span id="page-24-1"></span>**[SWS\_Adc\_00340]** dThe ADC module shall support the static configuration option to enable the priority mechanism ADC\_PRIORITY\_HW\_SW, using both hardware and software prioritization mechanism. If the hardware does not provide the hardware prioritization mechanism a pure software prioritization mechanism shall be implemented.c

<span id="page-24-2"></span>**[SWS\_Adc\_00341]** dIf the priority mechanism is supported by the hardware: The ADC module shall support the static configuration option ADC\_PRIORITY\_HW to enable the priority mechanism using only the hardware priority mechanism.c*[\(SRS\\_Adc\\_12820\)](#page-15-6)*

Note: If hardware priority mechanism is selected, also groups with software trigger

**[SWS\_Adc\_00339]** dIf hardware priority mechanism is supported and selected: The ADC module shall allow the mapping of the configured priority levels (0-255) to the

Note: The specific implementation of the ADC module describes restrictions concerning the available hardware priority levels and the possible mapping of the available

**[SWS\_Adc\_00332]** dIf the priority mechanism is active, the ADC module shall support a queuing of conversion requests. The conversion requsts shall be queued when, if channel group with higher priority is requested for conversion while lower priority channel group conversion is ongoing (here lower priority group shall be queued) OR channel group conversion requests can not immediately be handled, because a higher

**[SWS\_Adc\_00417]** dIf the priority mechanism is active, the ADC module shall handle channel group conversion requests for groups with the same priority level, in a 'first

**[SWS\_Adc\_00333]** dIf the priority mechanism is not active and if the static configuration parameter AdcEnableQueuing is set to ON, the ADC module shall support a queuing of conversion requests and shall service the software groups in a 'first come

25 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

source are prioritized from the hardware prioritization mechanism.

hardware priorities to the priorities of the ADC channel groups.

priority channel group conversion is ongoing.c*()*

tion of 256 priority levels (0...255).c*[\(SRS\\_Adc\\_12820\)](#page-15-6)*

disable the priority mechanism.c*()*

available hardware priority levels.c*()*

come first served' order.c*()*

first served' order.c*()*

*[\(SRS\\_Adc\\_12820\)](#page-15-6)*

the user.

*()*

Note: Software conversion requests storage shall be supported in a software imple-

**[SWS\_Adc\_00335]** dIf the queuing mechanism is active (priority mechanism active or queuing explicitly activated), the ADC module shall store each software conversion

Note: The ADC module shall only store one conversion request per channel group, not multiple requests, which may occur if a high priority long-term conversion blocks the

**[SWS\_Adc\_00336]** d'Enable hardware trigger requests', generated with API function

**[SWS\_Adc\_00337]** dThe hardware prioritization mechanism shall be used in case of

**[SWS\_Adc\_00338]** dWhen the group status is equal to ADC\_IDLE or group status is equal to ADC\_STREAM\_COMPLETED and if an ADC group can be implicitly stopped, then ADC module shall allow storing an additional software conversion request for the

<span id="page-25-0"></span>**[SWS\_Adc\_00060]** dThe ADC module shall call the group notification function, whenever a conversion of all channels of the requested group is completed and if the notifi-

**[SWS\_Adc\_00413]** dThe ADC module functions shall be reentrant, if the functions are called for different channel groups. This requirement shall be applicable for all API functions, except Adc\_Init, Adc\_DeInit,Adc\_GetVersionInfo, Adc\_SetPowerState, Adc\_ GetTargetPowerState, Adc\_GetCurrentPowerState and Adc\_PreparePowerState.c*()*

Note: The reentrancy of the API functions applies only if the caller takes care that there

**[SWS\_Adc\_00503]** dSimple read calls,as implemented in Adc\_ReadGroup and Adc\_ GetGroupStatus,shall always be reentrant even if the functions are called for same channel groups. It is up to the implementation to use adequate protection mechanisms

**[SWS\_Adc\_00414]** dThe ADC module's environment shall check the integrity (see Note SWS\_Adc\_00413) if several calls for the same ADC group are used during run-

**[SWS\_Adc\_00415]** dThe ADC module shall not check the integrity (see Note SWS\_ Adc\_00413) if several calls for the same ADC group are used during runtime in different

**[SWS\_Adc\_00445]** dThe ADC module shall allow configuring limit checking for ADC

26 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Note: Calling Adc\_ReadGroup can implicitely change the group status.

request per channel group at most one time in the software queue.c*()*

Adc\_EnableHardwareTrigger, shall not be stored in any queue.c*()*

mented queue or by the hardware.

hardware triggered conversion requests.c*()*

cation is configured and enabled.c*[\(SRS\\_Adc\\_12364\)](#page-15-4)*

is no simultaneous usage of the same group.

(e.g. disabling/enabling interrupts.c*()*

time in different tasks or ISR's.c*()*

tasks or ISRs.c*()*

Channels.c*()*

hardware.

same group.c*()*

**[SWS\_Adc\_00446]** dIf limit checking is active for an ADC Channel, only ADC conversion results, which are in the configured range, are taken into account for updating the

**[SWS\_Adc\_00447]** dIf limit checking is active for an ADC Channel, only ADC conversion results, which are in the configured range, are taken into account for triggering

**[SWS\_Adc\_00448]** dIf continuous conversion mode with SW trigger source is selected: if limit checking is active for an ADC Channel, ADC conversion results, which are not in the configured range, are neglected from the ADC driver, and the conversion is

**[SWS\_Adc\_00449]** dIf one-shot conversion mode with SW trigger source is selected: if limit checking is active for an ADC Channel, an ADC conversion result, which is not in the configured range, is neglected from the ADC driver, and the ADC group, containing

Note: Before a new SW triggered one-shot conversion can be reissued, it is required to set the ADC group status to ADC\_IDLE, using the API Adc\_StopGroupConversion().

**[SWS\_Adc\_00450]** dIf one-shot conversion mode with HW trigger source is selected: if limit checking is active for an ADC Channel, ADC conversion results, which are not in the configured range, are neglected from the ADC driver, and the conversion is

27 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

user specified ADC result buffer.c*()*

reiterated.c*()*

state transitions of the ADC group status.c*()*

the ADC channel, will stay in state ADC\_BUSY.c*()*

reissued, triggered by the next HW trigger.c*()*

<span id="page-27-0"></span>**7.1.3 ADC Buffer Access Mode Example**

**Figure 7.1: Example for Group and Result Buffer configuration - Result pointer initialization and calling Adc\_GetStreamLastPointer for accessing results of latest conversion**

28 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**round in the Result Buffer**

**Figure 7.2: Example for calling Adc\_ReadGroup which copies results from Result Buffer**

The example configuration consists of three ADC groups. Group 1 consists of 2 channels, group 2 and group 3 consist of one channel each. For group 1 and 2 the group access mode ADC\_ACCESS\_MODE\_STREAMING is configured. The group access mode of group 3 is ADC\_ACCESS\_MODE\_SINGLE. The ADC driver will store the conversion results of group 1-3 in three application buffers, accessed with three configured

The user has to provide application result buffers for the ADC group results. One buffer is required for each group. The buffer size depends on the number of group channels, the group access mode and from the number of streaming samples, if streaming access mode is selected. Before starting a group conversion, the user has to initialize the group result pointer using API function Adc\_SetupResultBuffer which initializes the

29 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

group result pointer to point to the specified application result buffer.

**to optional Read Buffer**

<span id="page-28-0"></span>**7.1.3.1 Example: Configuration**

ADC\_RESULT\_POINTER :

<span id="page-28-1"></span>**7.1.3.2 Example: Initialization**

G1\_ResultPtr, G2\_ResultPtr and G3\_ResultPtr.

<span id="page-29-0"></span>**7.1.3.3 Example: Adc\_GetStreamLastPointer Usage**

in single access mode, G3\_SamplePtr points always to G3\_CH3.

to pass a pointer to the result pointer instead the result pointer itself.

<span id="page-29-1"></span>**7.1.3.4 Example: Adc\_ReadGroup Usage**

buffer (G2\_G3\_ReadBuffer) is used for group G2 and G3.

from the ADC driver.

NULL).

The ADC driver stores the conversion results of group G1, G2 and G3 in the according result buffer G1\_ResultBuffer[], G2\_ResultBuffer[] and G3\_ResultBuffer[]. A direct access from the ADC API functions to the ADC hardware result register is not supported

The user provides three pointers G1\_SamplePtr, G2\_SamplePtr and G3\_SamplePtr

which will point to the ADC application result buffer after calling Adc\_GetStream LastPointer.Precisely pointer G1\_SamplePtr points, after calling Adc\_GetStreamLast Pointer, to the latest G1\_CH0 result of the latest completed conversion round (G1\_CH0 is the first channel in G1 group definition).The application result buffer layout is shown in Figure 2. The application result buffer of group 1 holds three times the streaming results of G1\_CH0 and then three times the streaming results of G1\_CH1. Knowing the application result buffer layout, the user is able to access all group channel results of the latest conversion round. G2\_SamplePtr and G3\_SamplePtr are also aligned, after calling Adc\_GetStreamLastPointer, to point to the latest result of the first group channel of the according group. Both groups have only one channel. G2\_SamplePtr points to one of the G2\_CH2 results (the latest result). Because group 3 is configured

Adc\_GetStreamLastPointer returns the number of valid samples per channel, stored in the application result buffer (number of complete group conversion rounds). If the return value is equal to the configured parameter 'number of streaming samples', all conversion results in the streaming buffer are valid. If the return value is 0, no conversion results are available in the streaming buffer (the sample pointer will be aligned to

To enable Adc\_GetStreamLastPointer to align the sample pointer (G1\_SamplePtr, G2\_ SamplePtr and G3\_SamplePtr) to point to the latest channel result, the API is defined

If the optional API function Adc\_ReadGroup is enabled, the user has to provide additional buffers for the selected groups, which can hold the results of one group conversion round. Calling Adc\_ReadGroup copies the latest results from the application result buffer to the application read group buffer. In the example, one application read

30 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-30-0"></span>**7.2 Conversion processing and interaction**

The following examples specify the order of channel conversion depending on group

fication (if enabled) is called. Then a new scan is started automatically.

• Example 1: Channel group containing channels [CH0, CH1, CH2, CH3, and CH4] is configured in Continuous conversion mode. After finishing each scan, the noti-

• Example 2: Channel group containing channels [CH0, CH1, CH2, CH3, and CH4] is configured in One-Shot conversion mode. After finishing the scan the notifica-

• Example 3: Channel group containing channel [CH3] is configured in Continuous conversion mode. After finishing each scan the notification (if enabled) is called.

• Example 4: Channel group containing channel [CH4] is configured in One-Shot conversion mode. After finishing the scan the notification (if enabled) is called.

**Figure 7.3: Conversion Mode behavior examples**

31 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-30-1"></span>**7.2.1 Background & Rationale**

tion (if enabled) is called.

Then a new scan is started automatically.

and conversion type:

<span id="page-31-2"></span>**[SWS\_Adc\_00280]** dThe ADC module shall convert only one ADC Channel group per ADC HW Unit at a time. The ADC module shall not support the concurrent conversion of different (even exclusive) ADC Channel groups on the same ADC HW Unit.c*[\(SRS\\_-](#page-15-1)*

Note: Concurrent conversion of ADC Channel groups on different ADC HW Units may be possible, depending on the capabilities of the hardware. Also concurrent conversion of individual channels within one channel group may be possible if supported by the

Note: If a channel shall be used in different conversion modes (e.g. continuous conversion mode during normal operation and one-shot conversion mode for a special conversion at a dedicated point in time), this channel shall be assigned to different

Note: In order to request the conversion of a channel shared between two groups, the ADC user has to stop the conversion of the first group containing the specified channel and then start the conversion of the second group containing the specified channel.

The ADC module has a state machine that is shown in the following figures. The states are group specific and not module specific. The diagrams show all possible configuration options for ADC groups. The state transitions depend on the ADC group

32 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

groups configured with the respective conversion modes.

<span id="page-31-0"></span>**7.2.2 Requirements**

<span id="page-31-1"></span>**7.3 State Diagrams**

configuration.

*[Adc\\_12447\)](#page-15-1)*

hardware.

<span id="page-32-0"></span>**7.3.1 ADC State Diagram for One-Shot/Continuous Group Conversion Mode**

[ONE\_SHOT]

[CONTINUOUS]

Adc\_Init Adc\_DeInit

> -

 

**Figure 7.4: ADC State Diagram for One-Shot/Continuous Group Conversion Mode**

33 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

ADC\_INIT

ONE-SHOT

CONTINUOUS

 

" 


 

 ! -

ADC\_UNINIT

Reset

<span id="page-33-0"></span>**7.3.2 ADC State Diagram for HW/SW Trigger in One-Shot Group Conversion**

ONE-SHOT

SW-TRIGGER SINGLE-ACCESS

HW-TRIGGER

SINGLE-ACCESS

STREAMING-ACCESS

 

 

 

**Mode**

[SW-TRIGGER]

[HW-TRIGGER]

- 

- 

 

 

[SINGLE-ACCESS]

[STREAMING-ACCESS]

Initial

 !" -

 !" -


 \$% &\$

 

# 


# 


**Figure 7.5: State Diagram HW/SW Trigger in One-Shot Group Conversion Mode**

34 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-34-0"></span>**7.3.3 ADC State Diagram for SW Trigger in Continuous Conversion Mode**

[SINGLE-ACCESS]

[STREAMING-ACCESS]

 ! "# -

- 

 

CONTINUOUS

SW-TRIGGER

SINGLE-ACCESS

STREAMING-ACCESS

 

**Figure 7.6: State Diagram SW Trigger in Continuous Conversion Mode**

35 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

\$ 


 

ADC\_STREAM\_COMPLETED

conversion of all group channels completed

<span id="page-35-0"></span>**7.3.4 ADC State Diagram for One-Shot Conversion Mode, Software Trigger**

Adc\_ReadGroup, Adc\_GetStreamLastPointer

**Figure 7.7: State Diagram On-Shot, SW Trigger, Single Access**

36 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Adc\_StopGroupConversion

Adc\_GetStreamLastPointer Adc\_StopGroupConversion

Adc\_StartGroupConversion

**Source, Single Access Mode**

-

Adc\_StartGroupConversion

 

 

ADC\_IDLE

Adc\_ReadGroup,

ADC\_BUSY

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_STREAM\_COMPLETED

conversion of all group channels completed

<span id="page-36-0"></span>**7.3.5 ADC State Diagram for One-Shot Conversion, Hardware Trigger Source,**

Adc\_DisableHardwareTrigger

**Figure 7.8: State Diagram One-Shot, HW Trigger, Single Access**

37 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Adc\_DisableHardwareTrigger Adc\_GetStreamLastPointer,

Adc\_ReadGroup

**Single Access Mode**

 

Adc\_EnableHardwareTrigger

-

ADC\_IDLE

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_BUSY

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_STREAM\_COMPLETED

streaming buffer filled completely

Adc\_DisableHardwareTrigger

<span id="page-37-0"></span>**7.3.6 ADC State Diagram for One-Shot Conversion Mode, Hardware Trigger**

Adc\_ReadGroup, Adc\_GetStreamLastPointer [linear streaming buffer]

Adc\_DisableHardwareTrigger

Adc\_ReadGroup, Adc\_GetStreamLastPointer [circular streaming buffer]

ADC\_BUSY ADC\_COMPLETED

Adc\_ReadGroup, Adc\_GetStreamLastPointer

streaming buffer filled completely

**Figure 7.9: State Diagram One-Shot, HW Trigger, Streaming Access**

38 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Adc\_EnableHardwareTrigger [linear streaming buffer]

conversion of all group channels completed [remaining nr of streaming samples >= 1]

**Source, Linear and Circular Streaming Access Mode**

ADC\_IDLE

Adc\_DisableHardwareTrigger

Adr\_ReadGroup, Adc\_GetStreamLastPointer

-

 

Adc\_EnableHardwareTrigger

Adc\_ReadGroup, Adc\_GetStreamLastPointer

 

ADC\_STREAM\_COMPLETED

conversion of all group channels

completed

<span id="page-38-0"></span>**7.3.7 ADC State Diagram for Continuous Conversion Mode, Software Trigger**

Adc\_StopGroupConversion

**Figure 7.10: State Diagram Continuous, SW Trigger, Single Access**

39 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Adc\_GetStreamLastPointer, Adc\_ReadGroup

**Source, Single Access Mode**

-

 

 

 

ADC\_IDLE

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_BUSY

Adc\_ReadGroup, Adc\_GetStreamLastPointer

Adc\_StartGroupConversion Adc\_StopGroupConversion

ADC\_STREAM\_COMPLETED

ADC\_COMPLETED

streaming buffer filled completely

Adc\_StopGroupConversion

<span id="page-39-0"></span>**7.3.8 ADC State Diagram for Continuous Conversion Mode, Software Trigger**

Adc\_StopGroupConversion

Adc\_ReadGroup, Adc\_GetStreamLastPointer [circular streaming buffer]

Adc\_ReadGroup, Adc\_GetStreamLastPointer [linear streaming buffer]

> Adc\_ReadGroup, Adc\_GetStreamLastPointer

conversion of all group channels completed [remaining nr of streaming samples >= 1]

streaming buffer filled completely

**Figure 7.11: State Diagram Conversion, SW Trigger, Streaming Access**

Some ADC HW Module allow to be set in some operation modes which reduce the power consumption, eventually at the cost of a slower reaction time, a lower performance or eventually complete unavailability. Each ADC module could support one or more low power operation modes, considering the Full Power Mode as always present

40 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-39-1"></span>**7.4 Support and management of HW low power states**

Adc\_StartGroupConversion [linear streaming buffer]

**Source, Linear and Circular Streaming Access Mode**

ADC\_IDLE

Adc\_StartGroupConversion Adc\_StopGroupConversion

-

 

 

 

 

> Adc\_ReadGroup, Adc\_GetStreamLastPointer

> > ADC\_BUSY

Adc\_ReadGroup, Adc\_GetStreamLastPointer

and set per default at startup.

The ADC Driver offers power state control APIs and a background elaboration mechanism to handle asynchronous power state change processes (i.e. power state changes which are not immediately complete as the they are requested, but need some longer

It is assumed that all constraints deriving from ECU and SW architecture are already satisfied by the upper layers (Application, Mode Management in the service layer, Io HwAbstraction components dealing with peripheral control), thus the scope of control

A check on the operation sequence is executed by the ADC Driver in order to avoid requesting a different power state before the previous request is still being processed or activating a power state when no preparation for the same has been requested.

The ADC module shall support power control capabilities as an optional function. This module neither mandates to use only power control enabled MCUs nor to configure the same. Rather it proposes a way to handle power states if this is supported by the

**[SWS\_Adc\_00462]** dThe ADCDriver shall support power state changes and its APIs when the corresponding configuration parameter AdcLowPowerStatesSupport is set to

**[SWS\_Adc\_00463]** dIf the parameter AdcLowPowerStatesSupport is enabled then the APIs Adc\_PreparePowerState, Adc\_SetPowerState, Adc\_GetCurrentPowerState, Adc\_GetTargetPowerState shall be generated and shall be used to manage and get

**[SWS\_Adc\_00464]** dThe APIs Adc\_GetTargetPowerState and Adc\_GetCurrentPower State shall be respectively used to gather information on the requested and the target

**[SWS\_Adc\_00465]** dThe API Adc\_PreparePowerState shall be used to start a power

**[SWS\_Adc\_00466]** dAfter preparation for a power state is achieved by API Adc\_PreparePowertState then the API Adc\_SetPowerState shall be used to achieve

In order to avoid incoherent power state conditions, some APIs (Adc\_SetPowerState, Adc\_PreparePowerState) have to be called in a given sequence, otherwise an error (if DET tracing is enabled) is stored and the action is interrupted. The ADC Driver keeps

41 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-40-0"></span>**7.4.1 Background**

is limited to the ADC HW peripheral.

informations on power state transitions.c*()*

the requested power state of the ADC module.

operations).

suppliers.

TRUE.c*()*

<span id="page-40-1"></span>**7.4.2 Requirements**

ADC power states.c*()*

track of the call sequence.c*()*

state transition.c*()*

**[SWS\_Adc\_00467]** dADC Driver shall keep track of the call order of the APIs Adc\_Set PowerState and Adc\_PreparePowerState. In case the first one is called before the second one is called, a DET entry shall be stored and the action shall not be executed.c

**[SWS\_Adc\_00469]** dThe Adc Module shall keep track of the current and of the target

**[SWS\_Adc\_00470]** dAfter the Initiliazation the power state of the module shall be al-

**[SWS\_Adc\_00471]** dThe ADC Driver shall support synchronuous and asynchronous power state transitions, depending on the value of the configuration parameter Adc

**[SWS\_Adc\_00472]** dIn case the configuration parameter AdcPowerStateAsynchTransitionMode is set to FALSE, the preparation process and the setting process shall be

**[SWS\_Adc\_00473]** dIn case the configuration parameter AdcPowerStateAsynchTransitionMode is set to TRUE, the preparation process shall continue in background after the relative API returns and its completion shall be notified by means of the configured

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* API is called prior to initialization. ADC\_E\_UNINIT 0x0A API called while ADC is already initialized. ADC\_E\_ALREADY\_INITIALIZED 0x0D API called with incorrect buffer pointer. ADC\_E\_PARAM\_POINTER 0x14 API called with non existing group. ADC\_E\_PARAM\_GROUP 0x15

5

42 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

ADC\_E\_WRONG\_CONV\_MODE 0x16

powerstate if the parameter AdcLowPowerStatesSupport is set to TRUE.c*()*

ways FULL POWER if the AdcLowPowerStatesSupport is set to TRUE.c*()*

considered concluded as soon as the respective APIs return.c*()*

PowerStateAsynchTransitionMode.c*()*

<span id="page-41-0"></span>**7.5 Error Classification**

the respective subsections below.:

API called for a group configured for continuous

<span id="page-41-1"></span>**7.5.1 Development Errors**

**[SWS\_Adc\_91005]** d

conversion mode.

*()*

callback.c*()*

BSW modules.

4 *Type of error Related error code Error value* API call not allowed according group configuration. ADC\_E\_WRONG\_TRIGG\_SRC 0x17

API call with unsupported power state request. ADE\_E\_POWER\_STATE\_NOT\_SUPPORTED 0x1B

*Type of error Related error code Error value*

Requested power state can not be reached. ADC\_E\_TRANSITION\_NOT\_POSSIBLE 0x1C

43 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

ADC\_E\_NOTIF\_CAPABILITY 0x18

ADE\_E\_BUFFER\_UNINIT 0x19

ADC\_E\_PERIPHERAL\_NOT\_PREPARED 0x1D

ADC\_E\_BUSY 0x0B

ADC\_E\_IDLE 0x0C

ADC\_E\_NOT\_DISENGAGED 0x1A

API called and notification function pointer is

API called while result buffer pointer is not

ADC not prepared for requested target power

API is called while another conversion is already running, a HW trigger is already enabled, a request is already stored in the queue.

API is called while group is in state ADC\_IDLE or

API called while one or more ADC groups are not

<span id="page-42-0"></span>**7.5.2 Runtime Errors**

<span id="page-42-1"></span>**7.5.3 Transient Faults**

There are no transient faults.

<span id="page-42-2"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-42-3"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_Adc\_91006]** d

non enabled group.

in IDLE state.

c*()*

NULL.

state.

c*()*

initialized.

specific and has to be described

by the supplier.

<span id="page-43-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Std\_Types.h Std\_VersionInfoType

*Comment* Implementation specific configuration data structure.

*Description* Data structure containing the set of configuration parameters required for initializing the ADC

*Range* – – The range of this type is µC

44 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-43-1"></span>**8.1 Imported types**

<span id="page-43-2"></span>**8.2 Type definitions**

<span id="page-43-3"></span>**8.2.1 Adc\_ConfigType**

*Available via* Adc.h

<span id="page-43-4"></span>**8.2.2 Adc\_ChannelType**

*Name* Adc\_ChannelType

*Description* Numeric ID of an ADC channel.

**[SWS\_Adc\_00506]** d

*Kind* Type *Derived from* uint

*Available via* Adc.h

*Name* Adc\_ConfigType *Kind* Structure

<span id="page-43-5"></span>–

*Type* –

Driver and ADC HW Unit(s).

**[SWS\_Adc\_00505]** d

*Elements*

c*()*

c*()*

**[SWS\_Adc\_00364]** d

specific and has to be described

by the supplier.

<span id="page-44-0"></span>**8.2.3 Adc\_GroupType**

<span id="page-44-5"></span>*Name* Adc\_GroupType

*Description* Numeric ID of an ADC channel group.

*Range* – – The range of this type is µC

*Range* – – Implementation specific. *Description* Type for reading the converted values of a channel group (raw, without further scaling, alignment

<span id="page-44-6"></span>according precompile switch ADC\_RESULT\_ALIGNMENT).

The following rules shall apply to the driver implementation:

belonging to any group.c*[\(SRS\\_Adc\\_12822\)](#page-16-1)*

Adc\_ValueGroupType can be configured as 8 bit data type.

Note: Only if all ADC channels of all ADC groups have 8 bit resolution,

c*()* The result values shall be stored in an integer buffer, i.e. an array of integers.

<span id="page-44-2"></span>• **[SWS\_Adc\_00318]** dIn single value access mode the result buffer shall have as many elements as channels belonging to the group. In this way each buffer element corresponds to a channel, in the order the channels are defined in the

<span id="page-44-4"></span>• **[SWS\_Adc\_00319]** dIn streaming access mode the result buffer shall have m\*n elements, where n is the number of channels belonging to the group, m the number of samples acquired per channel. In this way the first m elements belong to the first channel in the group, the second m elements to the second channel and

<span id="page-44-3"></span>• **[SWS\_Adc\_00320]** dThe dimension (in number of bits) of each buffer element (of type integer) shall be uniform, tailored on the largest (in number of bits) channel

45 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**[SWS\_Adc\_00507]** d

*Kind* Type *Derived from* uint

*Available via* Adc.h

**[SWS\_Adc\_00508]** d

*Kind* Type *Derived from* int

*Available via* Adc.h

<span id="page-44-1"></span>**8.2.4 Adc\_ValueGroupType**

*Name* Adc\_ValueGroupType

group.c*[\(SRS\\_Adc\\_12819\)](#page-15-7)*

so on.c*[\(SRS\\_Adc\\_12825\)](#page-16-0)*

specific and has to be described

specific and has to be described

specific and has to be described

by the supplier.

by the supplier.

by the supplier.

Note: The information about number of channels belonging to the group and number of samples acquired per channel can be derived from the group configuration data.

*Range* – – The range of this type is µC

*Range* – – The range of this type is µC

*Range* – – The range of this type is µC

5

46 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

digital representation. (This is not an API type).

*Description* Type of conversion time, i.e. the time during which the sampled analogue value is converted into

*Description* Type of clock prescaler factor. (This is not an API type).

<span id="page-45-0"></span>**8.2.5 Adc\_PrescaleType**

*Name* Adc\_PrescaleType

<span id="page-45-1"></span>**8.2.6 Adc\_ConversionTimeType**

*Name* Adc\_ConversionTimeType

**[SWS\_Adc\_00509]** d

*Kind* Type *Derived from* uint

*Available via* Adc.h

**[SWS\_Adc\_00510]** d

*Kind* Type *Derived from* uint

*Available via* Adc.h

**[SWS\_Adc\_00511]** d

*Kind* Type *Derived from* uint

<span id="page-45-2"></span>**8.2.7 Adc\_SamplingTimeType**

*Name* Adc\_SamplingTimeType

c*()*

specific and has to be described

by the supplier.

group has not been started.

• So far no result is available.

has been started and is still going on.

final one) of the specified group has

• A result is available for all channels

• For each channel of the selected group the number of samples to be

acquired is available

• No result is available.

been finished.

of the group.

0x03 • The result buffer is completely filled

4 *Description* Type of sampling time, i.e. the time during which the value is sampled, (in clock-cycles). (This is

*Range* – – The range of this type is µC

<span id="page-46-2"></span>ADC\_IDLE 0x00 • The conversion of the specified

ADC\_BUSY 0x01 • The conversion of the specified group

ADC\_COMPLETED 0x02 • A conversion round (which is not the

*Description* Type of channel resolution in number of bits. (This is not an API type).

not an API type).

*Available via* Adc.h

**[SWS\_Adc\_00512]** d

*Kind* Type *Derived from* uint8

*Available via* Adc.h

<span id="page-46-1"></span>**8.2.9 Adc\_StatusType**

*Name* Adc\_StatusType *Kind* Enumeration

> ADC\_STREAM\_ COMPLETED

*Description* Current status of the conversion of the requested ADC Channel group.

47 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**[SWS\_Adc\_00513]** d

*Available via* Adc.h

<span id="page-46-0"></span>**8.2.8 Adc\_ResolutionType**

*Name* Adc\_ResolutionType

c*()*

c*()*

*Range*

<span id="page-47-0"></span>**8.2.10 Adc\_TriggerSourceType**

*Name* Adc\_TriggerSourceType

<span id="page-47-1"></span>**8.2.11 Adc\_GroupConvModeType**

*Name* Adc\_GroupConvModeType

ADC\_CONV\_MODE\_

ADC\_CONV\_MODE\_ CONTINUOUS

*Description* Type for configuring the conversion mode of an ADC Channel group.

*Range* 0..255 – –

48 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

*Description* Priority level of the channel. Lowest priority is 0.

ONESHOT

*Range* ADC\_TRIGG\_SRC\_SW 0x00 Group is triggered by a software API call.

*Description* Type for configuring the trigger source for an ADC Channel group.

ADC\_TRIGG\_SRC\_HW 0x01 Group is triggered by a hardware event.

0x00 Exactly one conversion of each channel in an

(if supported by hardware).

stopped by a software API call.

0x01 Repeated conversions of each ADC channel

ADC channel group is performed after the configured trigger event. In case of 'group trigger source software', a started One-Shot conversion can be stopped by a software API call. In case of 'group trigger source hardware', a started One-Shot conversion can be stopped by disabling the trigger event

in an ADC channel group are performed. 'Continuous conversion mode' is only available for 'group trigger source software'. A started 'Continuous conversion' can be

*Kind* Enumeration

*Available via* Adc.h

**[SWS\_Adc\_00515]** d

*Kind* Enumeration

*Available via* Adc.h

**[SWS\_Adc\_00516]** d

*Kind* Type *Derived from* uint8

*Available via* Adc.h

<span id="page-47-2"></span>**8.2.12 Adc\_GroupPriorityType**

*Name* Adc\_GroupPriorityType

c*()*

*Range*

c*()*

c*()*

**[SWS\_Adc\_00514]** d

<span id="page-48-3"></span>specific and has to be described

by the supplier.

0x00 The ADC Driver stops the conversion as soon

samples reached).

0x01 The ADC Driver continues the conversion

stream buffer itself.

as the stream buffer is full (number of

even if the stream buffer is full (number of samples reached) by wrapping around the

<span id="page-48-0"></span>**8.2.13 Adc\_GroupDefType**

*Name* Adc\_GroupDefType

*Derived from* implementation\_specific

<span id="page-48-1"></span>**8.2.14 Adc\_StreamNumSampleType**

*Name* Adc\_StreamNumSampleType

<span id="page-48-2"></span>**8.2.15 Adc\_StreamBufferModeType**

*Name* Adc\_StreamBufferModeType

LINEAR

CIRCULAR

mode, parameter is 1).

ADC\_STREAM\_BUFFER\_

ADC\_STREAM\_BUFFER\_

*Description* Type for configuring the streaming access mode buffer type.

*Description* Type for assignment of channels to a channel group (this is not an API type).

*Range* – – The range of this type is µC

*Description* Type for configuring the number of group conversions in streaming access mode (in single access

49 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**[SWS\_Adc\_00517]** d

*Kind* Type

*Available via* Adc.h

**[SWS\_Adc\_00518]** d

*Kind* Type *Derived from* uint

*Available via* Adc.h

**[SWS\_Adc\_00519]** d

*Kind* Enumeration

*Available via* Adc.h

c*()*

c*()*

*Range*

<span id="page-49-0"></span>**8.2.16 Adc\_GroupAccessModeType**

*Name* Adc\_GroupAccessModeType

<span id="page-49-1"></span>**8.2.17 Adc\_HwTriggerSignalType**

*Name* Adc\_HwTriggerSignalType

EDGE

EDGE

EDGES

<span id="page-49-2"></span>**8.2.18 Adc\_HwTriggerTimerType**

*Name* Adc\_HwTriggerTimerType

*Kind* Enumeration

*Available via* Adc.h

**[SWS\_Adc\_00521]** d

*Kind* Type *Derived from* uint

SINGLE

STREAMING

ADC\_ACCESS\_MODE\_

ADC\_ACCESS\_MODE\_

ADC\_HW\_TRIG\_RISING\_

ADC\_HW\_TRIG\_FALLING\_

ADC\_HW\_TRIG\_BOTH\_

*Description* Type for configuring the access mode to group conversion results.

*Range* 0x00 Single value access mode.

0x01 Streaming access mode.

0x00 React on the rising edge of the hardware

0x01 React on the falling edge of the hardware

0x02 React on both edges of the hardware trigger

hardware).

hardware).

hardware).

*Description* Type for configuring on which edge of the hardware trigger signal the driver should react, i.e. start

*Range* – – The range of this type is µC

5

50 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

the conversion (only if supported by the ADC hardware).

trigger signal (only if supported by the ADC

trigger signal (only if supported by the ADC

specific and has to be described

by the supplier.

signal (only if supported by the ADC

**[SWS\_Adc\_00528]** d

*Kind* Enumeration

*Available via* Adc.h

**[SWS\_Adc\_00520]** d

c*()*

*Range*

4

ADC\_PRIORITY\_NONE 0x00 priority mechanism is not available

ADC\_PRIORITY\_HW 0x01 Hardware priority mechanism is available only

ADC\_PRIORITY\_HW\_SW 0x02 Hardware and software priority mechanism is

available

0x00 Abort/Restart mechanism is used on group

0x01 Suspend/Resume mechanism is used on

affected.

*Description* Replacement mechanism, which is used on ADC group level, if a group conversion is interrupted

51 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

level, if a group is interrupted by a higher priority group. The complete conversion round of the interrupted group (all group channels)is restarted after the higher priority group conversion is finished. If the group is configured in streaming access mode, only the results of the interrupted conversion round are discarded. Results of previous conversion rounds which are already written to the result buffer are not affected.

group level, if a group is interrupted by a higher priority group. The conversion round of the interrupted group is completed after the higher priority group conversion is finished. Results of previous conversion rounds which are already written to the result buffer are not

*Description* Type for the reload value of the ADC module embedded timer (only if supported by the ADC

hardware).

<span id="page-50-0"></span>**8.2.19 Adc\_PriorityImplementationType**

*Name* Adc\_PriorityImplementationType

<span id="page-50-1"></span>**8.2.20 Adc\_GroupReplacementType**

*Name* Adc\_GroupReplacementType

*Description* Type for configuring the prioritization mechanism.

ADC\_GROUP\_REPL\_ ABORT\_RESTART

ADC\_GROUP\_REPL\_ SUSPEND\_RESUME

by a group which has a higher priority.

*Available via* Adc.h

**[SWS\_Adc\_00522]** d

*Kind* Enumeration

*Available via* Adc.h

**[SWS\_Adc\_00523]** d

*Kind* Enumeration

*Available via* Adc.h

c*()*

*Range*

c*()*

*Range*

0x00 Range below low limit - low limit value included

limit value included

0x05 Range above high limit or below low limit low limit value included

0x06 Range below high limit - high limit value

included

limit settings

ADC\_RANGE\_BETWEEN 0x01 Range between low limit and high limit - high

ADC\_RANGE\_ALWAYS 0x03 Complete range - independent from channel

0x04 Range above low limit

ADC\_RANGE\_OVER\_HIGH 0x02 Range above high limit

*Description* In case of active limit checking: defines which conversion values are taken into account related to the boardes defineed with AdcChannelLowLimit and AdcChannelHighLimit.

ADC\_ALIGN\_RIGHT 0x01 right alignment

ADC\_FULL\_POWER 0 Full Power 5

52 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-51-3"></span>1..255 – power modes with decreasing power

consumptions.

*Description* Type for alignment of ADC raw results in ADC result buffer (left/right alignment).

<span id="page-51-0"></span>**8.2.21 Adc\_ChannelRangeSelectType**

*Name* Adc\_ChannelRangeSelectType

LOW

ADC\_RANGE\_UNDER\_

ADC\_RANGE\_NOT\_ UNDER\_LOW

ADC\_RANGE\_NOT\_

ADC\_RANGE\_NOT\_ OVER\_HIGH

*Range* ADC\_ALIGN\_LEFT 0x00 left alignment

BETWEEN

<span id="page-51-1"></span>**8.2.22 Adc\_ResultAlignmentType**

*Name* Adc\_ResultAlignmentType

*Kind* Enumeration

<span id="page-51-2"></span>**8.2.23 Adc\_PowerStateType**

*Name* Adc\_PowerStateType

*Kind* Enumeration

*Available via* Adc.h

**[SWS\_Adc\_00526]** d

**[SWS\_Adc\_00524]** d

*Range*

c*()*

c*()*

*Range*

*Kind* Enumeration

*Available via* Adc.h

**[SWS\_Adc\_00525]** d

4

ADC\_NOT\_INIT 1 ADC Module not initialized. ADC\_SEQUENCE\_ERROR 2 Wrong API call sequence.

ADC\_HW\_FAILURE 3 The HW module has a failure which prevents

<span id="page-52-3"></span>0 Power state change executed.

power state.

it to enter the required power state.

the current power state to the requested power state or the HW peripheral is still busy.

4 ADC Module does not support the requested

5 ADC Module cannot transition directly from

*Description* Power state currently active or set as target power state.

<span id="page-52-0"></span>**8.2.24 Adc\_PowerStateRequestResultType**

*Name* Adc\_PowerStateRequestResultType

ADC\_SERVICE\_ ACCEPTED

ADC\_POWER\_STATE\_

*Description* Result of the requests related to power state transitions.

[const Adc\\_ConfigType\\*](#page-43-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration set in Variant PB (Variant PC requires a NULL\_PTR).

5

53 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

ADC\_TRANS\_NOT\_ POSSIBLE

NOT\_SUPP

*Available via* Adc.h

**[SWS\_Adc\_00527]** d

*Kind* Enumeration

*Available via* Adc.h

<span id="page-52-2"></span>**8.3.1 Adc\_Init**

**[SWS\_Adc\_00365]** d

*Service Name* Adc\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Adc\_Init (

)

<span id="page-52-1"></span>**8.3 Function definitions**

c*()*

*Range*

4

<span id="page-53-1"></span>**[SWS\_Adc\_00054]** dIn case of Variant PB: The function Adc\_Init shall initialize the ADC hardware units and driver according to the configuration set referenced by Config Ptr.c*[\(SRS\\_BSW\\_00405,](#page-18-0) [SRS\\_BSW\\_00101,](#page-16-2) [SRS\\_BSW\\_00414,](#page-18-1) [SRS\\_SPAL\\_12057,](#page-19-0)*

<span id="page-53-3"></span>**[SWS\_Adc\_00056]** dThe function Adc\_Init shall only initialize the configured resources. Resources that are not contained in the configuration file shall not be

The following rules regarding initialization of controller registers apply to this driver

<span id="page-53-4"></span>• **[SWS\_Adc\_00246]** dIf the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for initializing the

<span id="page-53-5"></span>• **[SWS\_Adc\_00247]** dIf the register can affect several hardware modules and if it is an I/O register, it shall be initialized by the PORT driver.c*[\(SRS\\_SPAL\\_12461\)](#page-20-0)*

<span id="page-53-6"></span>• **[SWS\_Adc\_00248]** dIf the register can affect several hardware modules and if it is not an I/O register, it shall be initialized by the MCU driver.c*[\(SRS\\_SPAL\\_12461\)](#page-20-0)*

<span id="page-53-7"></span>• **[SWS\_Adc\_00249]** dOne-time writable registers that require initialization directly

<span id="page-53-8"></span>• **[SWS\_Adc\_00250]** dAll other registers shall be initialized by the startup code.c

<span id="page-53-0"></span>**[SWS\_Adc\_00077]** dThe function Adc\_Init shall disable the notifications and hardware

**[SWS\_Adc\_00307]** dThe function Adc\_Init shall set all groups to ADC\_IDLE state.c*()*

<span id="page-53-2"></span>**[SWS\_Adc\_00107]** dIf development error detection for the ADC module is enabled:if called when the ADC driver and hardware are already initialized, the function Adc\_Init shall raise development error ADC\_E\_ALREADY\_INITIALIZED and return without any

54 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

trigger capability (if statically configured as active).c*[\(SRS\\_Adc\\_12318\)](#page-15-8)*

action.c*[\(SRS\\_BSW\\_00406,](#page-18-2) [SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

after reset shall be initialized by the startup code.c*[\(SRS\\_SPAL\\_12461\)](#page-20-0)*

*Description* Initializes the ADC hardware units and driver.

*Available via* Adc.h

*[SRS\\_SPAL\\_12461\)](#page-20-0)*

implementation:

touched.c*[\(SRS\\_SPAL\\_12125\)](#page-19-1)*

*[\(SRS\\_SPAL\\_12461\)](#page-20-0)*

register.c*[\(SRS\\_SPAL\\_12461\)](#page-20-0)*

E\_NOT\_OK: operation failed or development error occured

<span id="page-54-0"></span>**8.3.2 Adc\_SetupResultBuffer**

*Service Name* Adc\_SetupResultBuffer

)

*Syntax* Std\_ReturnType Adc\_SetupResultBuffer (

[Adc\\_GroupType](#page-44-5) Group,

[Adc\\_ValueGroupType\\*](#page-44-6) DataBufferPtr

*Parameters (in)* Group Numeric ID of requested ADC channel group.

*Return value* Std\_ReturnType E\_OK: result buffer pointer initialized correctly

DataBufferPtr pointer to result data buffer

*Description* Initializes ADC driver with the group specific result buffer start address where the conversion

**[SWS\_Adc\_00420]** dThe function Adc\_SetupResultBuffer shall initialize the result buffer pointer of the selected group with the address value passed as parameter.c

**[SWS\_Adc\_00421]** dThe ADC module's environment shall ensure that no group conversions are started without prior initialization of the according result buffer pointer to

**[SWS\_Adc\_00422]** dThe ADC module's environment shall ensure that the application buffer, which address is passed as parameter in Adc\_SetupResultBuffer, has the according size to hold all group channel conversion results and if streaming access is selected, hold these results multiple times as specified with streaming sample param-

**[SWS\_Adc\_00423]** dIf development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_SetupResultBuffer shall raise

**[SWS\_Adc\_00433]** dIf called while group is not in state ADC\_IDLE, function Adc\_

**[SWS\_Adc\_00434]** dIf development error detection for the ADC module is enabled: when called prior to initializing the driver, the function Adc\_SetupResultBuffer shall

55 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

development error ADC\_E\_PARAM\_GROUP and return without any action.c*()*

SetupResultBuffer shall report a runtime error ADC\_E\_BUSY.c*()*

raise development error ADC\_E\_UNINIT.c*()*

results will be stored. The application has to ensure that the application buffer, where Data BufferPtr points to, can hold all the conversion results of the specified group. The initialization with Adc\_SetupResultBuffer is required after reset, before a group conversion can be started.

**[SWS\_Adc\_91000]** d

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* Adc.h

point to a valid result buffer.c*()*

eter (see ADC292).c*()*

c*()*

*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

**[SWS\_Adc\_00457]** dIf development error detection for the ADC module is enabled: when called with a NULL\_PTR as DataBufferPtr, the function Adc\_SetupResultBuffer

shall raise development error ADC\_E\_PARAM\_POINTER.c*()*

*Description* Returns all ADC HW Units to a state comparable to their power on reset state.

<span id="page-55-4"></span>**[SWS\_Adc\_00110]** dThe function Adc\_DeInit shall return all ADC HW Units to a state comparable to their power on reset state. Values of registers which are not writeable are excluded. It's the responsibility of the hardware design that this state does not lead

<span id="page-55-2"></span>**[SWS\_Adc\_00111]** dThe function Adc\_DeInit shall disable all used interrupts and no-

**[SWS\_Adc\_00358]** dThe ADC module's environment shall not call the function Adc\_

<span id="page-55-1"></span>**[SWS\_Adc\_00228]** dThe function Adc\_DeInit shall be pre compile time configurable

**[SWS\_Adc\_00112]** dIf calledwhile not all groups are either in state ADC\_IDLE or state ADC\_STREAM\_COMPLETED, while no conversion is ongoing (ADC groups which are

<span id="page-55-3"></span>**[SWS\_Adc\_00154]** dIf development error detection for the ADC module is enabled: if called before the module has been initialized, the function Adc\_DeInit shall raise development error ADC\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406,](#page-18-2)*

56 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

On/Off by the configuration parameter: AdcDeInitApi.c*[\(SRS\\_BSW\\_00171\)](#page-17-1)*

implicitly stopped), the function Adc\_DeInit shall report a runtime error.c*()*

<span id="page-55-0"></span>**8.3.3 Adc\_DeInit**

**[SWS\_Adc\_00366]** d

*Service Name* Adc\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Adc.h

c*()*

*Syntax* void Adc\_DeInit (

void )

to undefined activities in the µC.c*[\(SRS\\_SPAL\\_12163\)](#page-20-2)*

tifications.c*[\(SRS\\_BSW\\_00336,](#page-17-0) [SRS\\_SPAL\\_12163\)](#page-20-2)*

DeInit while any group is not in state ADC\_IDLE.c*()*

*[SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

<span id="page-56-0"></span>**8.3.4 Adc\_StartGroupConversion**

*Service Name* Adc\_StartGroupConversion

)

*Syntax* void Adc\_StartGroupConversion (

[Adc\\_GroupType](#page-44-5) Group

*Parameters (in)* Group Numeric ID of requested ADC Channel group.

*Description* Starts the conversion of all channels of the requested ADC Channel group.

<span id="page-56-2"></span>**[SWS\_Adc\_00061]** dThe function Adc\_StartGroupConversion shall start the conversion of all channels of the requested ADC Channel group. Depending on the group

**[SWS\_Adc\_00431]** dThe function Adc\_StartGroupConversion shall reset the internal result buffer pointer, that conversion result storage always starts, after calling Adc\_ StartGroupConversion, at the result buffer base address which was configured with

<span id="page-56-1"></span>**[SWS\_Adc\_00156]** dThe function Adc\_StartGroupConversion shall NOT automatically enable the notification mechanism for that group (this has to be done by a separate API

<span id="page-56-3"></span>**[SWS\_Adc\_00146]** dThe ADC module's environment shall only call Adc\_StartGroup Conversion for groups configured with software trigger source.c*[\(SRS\\_Adc\\_12817,](#page-15-3)*

<span id="page-56-4"></span>**[SWS\_Adc\_00259]** dThe function Adc\_StartGroupConversion shall be pre-compile time configurable On/Off by the configuration parameter AdcEnableStartStopGroup

<span id="page-56-5"></span>**[SWS\_Adc\_00125]** dIf development error detection for the ADC module is enabled:when called with a non-existing channel group ID, function Adc\_StartGroupConversion shall raise development error ADC\_E\_PARAM\_GROUP and return without any

<span id="page-56-6"></span>**[SWS\_Adc\_00133]** dIf development error detection for the ADC module is enabled: when called on a group with trigger source configured as hardware, function Adc\_Start GroupConversion shall raise development error ADC\_E\_WRONG\_TRIGG\_SRC and

57 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

action.c*[\(SRS\\_BSW\\_00323,](#page-17-2) [SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

return without any action.c*[\(SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

configuration, one-shot or continuous conversion is started.c*[\(SRS\\_Adc\\_12364\)](#page-15-4)*

**[SWS\_Adc\_00367]** d

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Adc.h

Adc\_SetupResultBuffer.c*()*

*[SRS\\_Adc\\_12364\)](#page-15-4)*

Api.c*[\(SRS\\_BSW\\_00171\)](#page-17-1)*

call).c*[\(SRS\\_Adc\\_12317,](#page-15-9) [SRS\\_Adc\\_12318\)](#page-15-8)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

**[SWS\_Adc\_00346]** dIf the priority mechanism is disabled and the queuing is disabled : when called while any of the groups, which can not be implicitly stopped, is not in state ADC\_IDLE, the function Adc\_StartGroupConversion shall report a runtime error

Note: The condition that any group is not in state ADC\_IDLE means in this context:

**[SWS\_Adc\_00426]** dIf the priority mechanism is disabled and the queuing is disabled: when called while any of the groups, which can be implicitly stopped, is not in state ADC\_IDLE and not in state ADC\_STREAM\_COMPLETED, the function Adc\_

• Software triggered groups configured in continuous, linear streaming access

• Hardware triggered groups configured in one-shot, linear streaming access mode

• A conversion request for the same group is already stored one time in the queue

**[SWS\_Adc\_00427]** dIf the priority mechanism is enabled: when called while a group, which can be implicitly stopped, is not in state ADC\_IDLE and not in state ADC\_ STREAM\_COMPLETED, the function Adc\_StartGroupConversion shall report a run-

**[SWS\_Adc\_00351]** dIf the priority mechanism is disabled and the queuing is enabled: when called while a group, which can not be implicitly stopped, is not in state ADC\_ IDLE, the function Adc\_StartGroupConversion shall report a runtime error ADC\_E\_

**[SWS\_Adc\_00428]** dIf the priority mechanism is disabled and the queuing is enabled: when called while a group, which can be implicitly stopped, is not in state ADC\_IDLE and not in state ADC\_STREAM\_COMPLETED, the function Adc\_StartGroupConver-

58 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**[SWS\_Adc\_00348]** dIf the priority mechanism is enabled: when called while agroup, which can not be implicitly stopped, is not in state ADC\_IDLE, the function Adc\_Start

Note: The condition that the group is not in state ADC\_IDLE means in this context:

• Software triggered groups configured in one-shot, single-access mode

StartGroupConversion shall report a runtime error ADC\_E\_BUSY.c*()*

GroupConversion shall report a runtime error ADC\_E\_BUSY.c*()*

• The conversion of the same group is currently ongoing

sion shall report a runtime error ADC\_E\_BUSY.c*()*

Note: Groups which can be implicitly stopped are:

ADC\_E\_BUSY.c*()*

mode

time error ADC\_E\_BUSY.c*()*

or

or

BUSY.c*()*

• Any conversion is ongoing

• Any HW trigger is enabled

<span id="page-58-4"></span>**[SWS\_Adc\_00294]** dIf development error detection for the ADC module is enabled:when called prior to initializing the driver, the function Adc\_StartGroupConver-

**[SWS\_Adc\_00424]** dIf development error detection for the ADC module is enabled: when called prior to initializing the result buffer pointer with function Adc\_SetupResult Buffer, the function Adc\_StartGroupConversion shall raise development error ADC\_E\_

sion shall raise development error ADC\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-18-2)*

BUFFER\_UNINIT.c*()*

**[SWS\_Adc\_00368]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Adc.h

group.c*[\(SRS\\_Adc\\_12364\)](#page-15-4)*

the queue.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-58-0"></span>**8.3.5 Adc\_StopGroupConversion**

*Service Name* Adc\_StopGroupConversion

)

conversion of the group.c*[\(SRS\\_Adc\\_12364\)](#page-15-4)*

request is stored in the queue.c*()*

*Syntax* void Adc\_StopGroupConversion (

[Adc\\_GroupType](#page-44-5) Group

*Description* Stops the conversion of the requested ADC Channel group.

*Parameters (in)* Group Numeric ID of requested ADC Channel group.

<span id="page-58-2"></span>**[SWS\_Adc\_00385]** dWhen the ADC Channel Group is in one-shot and software-trigger mode, the function Adc\_StopGroupConversion shall stop an ongoing conversion of the

**[SWS\_Adc\_00437]** dWhen the ADC Channel Group is in one-shot and software-trigger mode, the function Adc\_StopGroupConversion shall remove a start/restart request of the group from the queue, if queuing is enabled and a start/restart request is stored in

<span id="page-58-3"></span>**[SWS\_Adc\_00386]** dWhen the ADC Channel Group is in continuous-conversion and software-trigger mode, the function Adc\_StopGroupConversion shall stop an ongoing

**[SWS\_Adc\_00438]** dWhen the ADC Channel Group is in continuous-conversion and software-trigger mode, the function Adc\_StopGroupConversion shall remove a start/ restart request of the group from the queue, if queuing is enabled and a start/restart

<span id="page-58-1"></span>**[SWS\_Adc\_00155]** dThe function Adc\_StopGroupConversion shall automatically dis-

59 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

able group notification for the requested group.c*[\(SRS\\_Adc\\_12317\)](#page-15-9)*

Groups which are implicitly stopped shall not disable the group notification until Adc\_

**[SWS\_Adc\_00360]** dThe function Adc\_StopGroupConversion shall set the group sta-

<span id="page-59-0"></span>**[SWS\_Adc\_00283]** dThe ADC module's environment shall only call the function Adc\_ StopGroupConversion for groups configured with trigger source software.c*[\(SRS\\_Adc\\_-](#page-15-3)*

<span id="page-59-1"></span>**[SWS\_Adc\_00260]** dThe function Adc\_StopGroupConversion shall be pre compile time configurable On/Off by the configuration parameter AdcEnableStartStopGroup

<span id="page-59-2"></span>**[SWS\_Adc\_00126]** dIf development error detection for the ADC module is enabled:if the group ID is non-existing, the function Adc\_StopGroupConversion shall raise development error ADC\_E\_PARAM\_GROUP and return without any action.c*[\(SRS\\_BSW\\_-](#page-17-2)*

<span id="page-59-4"></span>**[SWS\_Adc\_00164]** dIf development error detection for the ADC module is enabled:if the group has a trigger source configured as hardware, function Adc\_StopGroupConversion shall raise development error ADC\_E\_WRONG\_TRIGG\_SRC and return with-

<span id="page-59-3"></span>**[SWS\_Adc\_00241]** dWhen called while the group is in state ADC\_IDLE, the function Adc\_StopGroupConversion shall report a runtime error ADC\_E\_IDLE.c*[\(SRS\\_BSW\\_-](#page-17-2)*

Note: For groups which are implicitly stopped (groups with conversion mode one-shot or groups with linear streaming buffer mode), state is ADC\_STREAM\_COMPLETED until results are accessed with Adc\_ReadGroup or Adc\_GetStreamLastPointer API

<span id="page-59-5"></span>**[SWS\_Adc\_00295]** dIf development error detection for the ADC module is enabled: if called prior to initializing the module, function Adc\_StopGroupConversion shall raise development error ADC\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406\)](#page-18-2)*

All groups which are started with Adc\_StartGroupConversion should also be stopped with Adc\_StopGroupConversion, before they are started again to reset the group status to ADC\_IDLE. Exceptions to this rule are groups which are implicitly stopped because of the selected conversion mode (linear buffer with streaming access mode or oneshot conversion mode with single access).These groups can also be restarted while

60 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

functions or until group is explicitly stopped by Adc\_StopGroupConversion API.

Note:

*[12817\)](#page-15-3)*

Note:

StopGroupConversion is called.

tus to state ADC\_IDLE.c*()*

Api.c*[\(SRS\\_BSW\\_00171\)](#page-17-1)*

*[00323,](#page-17-2) [SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

*[00323,](#page-17-2) [SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

the group is in state ADC\_STREAM\_COMPLETED.

out any action.c*[\(SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

<span id="page-60-0"></span>**8.3.6 Adc\_ReadGroup**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* Adc.h

*[\(SRS\\_Adc\\_12291\)](#page-15-12)*

mode.c*[\(SRS\\_Adc\\_12291\)](#page-15-12)*

version results of the requested group.c*()*

*[Adc\\_12819,](#page-15-7) [SRS\\_Adc\\_12292,](#page-15-10) [SRS\\_Adc\\_12824\)](#page-16-3)*

version results themselves.c*[\(SRS\\_Adc\\_12283,](#page-15-11) [SRS\\_Adc\\_12819\)](#page-15-7)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Adc\_ReadGroup

*Syntax* Std\_ReturnType Adc\_ReadGroup (

)

[Adc\\_GroupType](#page-44-5) Group,

[Adc\\_ValueGroupType\\*](#page-44-6) DataBufferPtr

*Parameters (in)* Group Numeric ID of requested ADC channel group.

result buffer if streaming access is configured).

*Parameters (out)* DataBufferPtr ADC results of all channels of the selected group are stored in

occured *Description* Reads the group conversion result of the last completed conversion round of the requested

**[SWS\_Adc\_00075]** dThe function Adc\_ReadGroup shall read the latest available con-

<span id="page-60-4"></span>**[SWS\_Adc\_00113]** dThe function Adc\_ReadGroup shall read the raw converted values without further scaling. The read values shall be aligned according the configuration parameter setting of ADC\_RESULT\_ALIGNMENT.c*[\(SRS\\_SPAL\\_12063,](#page-19-2) [SRS\\_-](#page-15-7)*

<span id="page-60-1"></span>**[SWS\_Adc\_00122]** dIf applicable, the function Adc\_ReadGroup shall mask out all information or diagnostic bits provided by the conversion but not belonging to the con-

<span id="page-60-2"></span>**[SWS\_Adc\_00329]** dCalling function Adc\_ReadGroup while group status is ADC\_ STREAM\_COMPLETED shall trigger a state transition to ADC\_BUSY for continuous conversion modes (single access mode or circular streaming buffer mode) and hardware triggered groups in single access mode or circular streaming access mode.c

<span id="page-60-3"></span>**[SWS\_Adc\_00330]** dCalling function Adc\_ReadGroup while group status is ADC\_ STREAM\_COMPLETED shall trigger a state transition to ADC\_IDLE for software triggered conversion modes which automatically stop the conversion (streaming buffer with linear access mode or one-shot conversion mode with single access) and for the hardware triggered conversion mode in combination with linear streaming access

61 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

*Return value* Std\_ReturnType E\_OK: results are available and written to the data buffer

the data buffer addressed with the pointer.

group and stores the channel values starting at the DataBufferPtr address. The group channel values are stored in ascending channel number order ( in contrast to the storage layout of the

E\_NOT\_OK: no results are available or development error

**[SWS\_Adc\_00369]** d

<span id="page-61-1"></span>**[SWS\_Adc\_00331]** dCalling function Adc\_ReadGroup while group status is ADC\_

**[SWS\_Adc\_00359]** dThe function Adc\_ReadGroup shall be pre-compile configurable

**[SWS\_Adc\_00388]** dWhen called while the group status is ADC\_IDLE and the group conversion was not started (no results are available from previous conversions), the

<span id="page-61-4"></span>**[SWS\_Adc\_00152]** dIf development error detection for the ADC module is enabled: if the group ID is non-existing, the function Adc\_ReadGroup shall raise development error ADC\_E\_PARAM\_GROUP and return E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323,](#page-17-2) [SRS\\_-](#page-18-3)*

**[SWS\_Adc\_00296]** dIf development error detection for the ADC module is enabled: when called prior to initializing the driver, the function Adc\_ReadGroup shall raise de-

COMPLETED shall trigger a state transition to ADC\_BUSY.c*[\(SRS\\_Adc\\_12291\)](#page-15-12)*

On/Off by the configuration parameter AdcReadGroupApi.c*()*

velopment error ADC\_E\_UNINIT and return E\_NOT\_OK.c*()*

*[BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

<span id="page-61-0"></span>**8.3.7 Adc\_EnableHardwareTrigger**

*Service Name* Adc\_EnableHardwareTrigger

)

*Syntax* void Adc\_EnableHardwareTrigger (

[Adc\\_GroupType](#page-44-5) Group

*Parameters (in)* Group Numeric ID of requested ADC Channel group.

<span id="page-61-2"></span>**[SWS\_Adc\_00114]** dThe function Adc\_EnableHardwareTrigger shall enable the hard-

Note: Adc\_EnableHardwareTrigger can only be used for ADC internal trigger sources

<span id="page-61-3"></span>**[SWS\_Adc\_00144]** dA group with trigger source hardware, whose trigger was enabled with Adc\_EnableHardwareTrigger, shall execute the group channel conversions, when-

62 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

*Description* Enables the hardware trigger for the requested ADC Channel group.

ware trigger for the requested ADC Channel group.c*[\(SRS\\_Adc\\_12823\)](#page-16-4)*

**[SWS\_Adc\_91001]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Adc.h

controlled from the ADC hardware.

ever a trigger event occurs.c*[\(SRS\\_Adc\\_12823\)](#page-16-4)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

function Adc\_ReadGroup shall report a runtime error ADC\_E\_IDLE.c*()*

**[SWS\_Adc\_00432]** dThe function Adc\_EnableHardwareTrigger shall reset the internal group result buffer pointer, that conversion result storage always starts, after calling Adc\_EnableHardwareTrigger, at the result buffer base address which was configured

<span id="page-62-0"></span>**[SWS\_Adc\_00273]** dThe ADC module's environment shall guarantee that no concurrent conversions take place on the same HW Unit (happening of different hardware

Note: The reason for SWS\_Adc\_00273 is that the ADC module can only handle one group conversion request per HW Unit at the same time. In case of concurrent HW conversion requests, the HW prioritization mechanism controls the conversion order.

<span id="page-62-2"></span>**[SWS\_Adc\_00120]** dThe ADC module's environment shall only call the function Adc\_ EnableHardwareTrigger for groups configured in hardware trigger mode (see Adc

<span id="page-62-3"></span>**[SWS\_Adc\_00265]** dThe function Adc\_EnableHardwareTrigger shall be pre-compile time configurable On/Off by the configuration parameter AdcHwTriggerApi.c*[\(SRS\\_-](#page-17-1)*

**[SWS\_Adc\_00321]** dIf the priority mechanism is disabled and queuing disabled: when called while any group with trigger source SW is not in state ADC\_IDLE, the function

**[SWS\_Adc\_00349]** dIf the HW trigger for the group is already enabled, the function

**[SWS\_Adc\_00353]** dIf the maximum number of available hardware triggers is already enabled (device and implementation specific), the function Adc\_EnableHardwareTrig-

<span id="page-62-4"></span>**[SWS\_Adc\_00128]** dIf development error detection for the ADC module is enabled: if the channel group ID is invalid, the function Adc\_EnableHardwareTrigger shall raise development error ADC\_E\_PARAM\_GROUP and return without any action.c*[\(SRS\\_-](#page-17-2)*

<span id="page-62-5"></span>**[SWS\_Adc\_00136]** dIf development error detection for the ADC module is enabled: if the group is configured for software API trigger mode, the function Adc\_EnableHardwareTrigger shall raise development error ADC\_E\_WRONG\_TRIGG\_SRC and return

<span id="page-62-1"></span>**[SWS\_Adc\_00281]** dIf development error detection for the ADC module is enabled: if a HW group is erroneously configured for continuous conversion mode, the function Adc\_EnableHardwareTrigger shall raise development error ADC\_E\_WRONG\_CONV\_

Note: SW groups configured in continuous conversion mode shall raise development

<span id="page-62-6"></span>**[SWS\_Adc\_00297]** dIf development error detection for the ADC module is enabled: if called prior to initializing the driver, the function Adc\_EnableHardwareTrigger shall

63 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Adc\_EnableHardwareTrigger shall report a runtime error ADC\_E\_BUSY.c*()*

Adc\_EnableHardwareTrigger shall report a runtime error ADC\_E\_BUSY.c*()*

with Adc\_SetupResultBuffer.c*()*

triggers at the same time).c*[\(SRS\\_Adc\\_12823\)](#page-16-4)*

ger shall report a runtime error ADC\_E\_BUSY.c*()*

*[BSW\\_00323,](#page-17-2) [SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

without any action.c*[\(SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

MODE and return without any action.c*[\(SRS\\_Adc\\_12823\)](#page-16-4)*

error ADC\_E\_WRONG\_TRIGG\_SRC instead.

GroupTriggSrc).c*[\(SRS\\_BSW\\_00171\)](#page-17-1)*

*[BSW\\_00171\)](#page-17-1)*

raise development error ADC\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_-](#page-18-2)*

**[SWS\_Adc\_00425]** dIf development error detection for the ADC module is enabled: when called prior to initializing the result buffer pointer with function Adc\_SetupResult Buffer, the function Adc\_EnableHardwareTrigger shall raise development error ADC\_

*[00406\)](#page-18-2)*

E\_BUFFER\_UNINIT.c*()*

**[SWS\_Adc\_91002]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Adc.h

*[Adc\\_12318,](#page-15-8) [SRS\\_Adc\\_12364\)](#page-15-4)*

status to state ADC\_IDLE.c*()*

GroupTriggSrc).c*[\(SRS\\_BSW\\_00171\)](#page-17-1)*

c*()*

abled.c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-63-0"></span>**8.3.8 Adc\_DisableHardwareTrigger**

*Service Name* Adc\_DisableHardwareTrigger

)

*Syntax* void Adc\_DisableHardwareTrigger (

[Adc\\_GroupType](#page-44-5) Group

*Parameters (in)* Group Numeric ID of requested ADC Channel group.

<span id="page-63-3"></span>**[SWS\_Adc\_00116]** dThe function Adc\_DisableHardwareTrigger shall disable the hard-

**[SWS\_Adc\_00429]** dThe function Adc\_DisableHardwareTrigger shall remove any queued start/restart request for the requested ADC Channel group if queuing is en-

<span id="page-63-2"></span>**[SWS\_Adc\_00145]** dThe function Adc\_DisableHardwareTrigger shall abort an ongoing

<span id="page-63-1"></span>**[SWS\_Adc\_00157]** dIf enabled, the function Adc\_DisableHardwareTrigger shall disable the notification mechanism for the requested group.c*[\(SRS\\_Adc\\_12317,](#page-15-9) [SRS\\_-](#page-15-8)*

**[SWS\_Adc\_00361]** dThe function Adc\_DisableHardwareTrigger shall set the group

<span id="page-63-4"></span>**[SWS\_Adc\_00121]** dThe ADC module's environment shall only call the function Adc\_ DisableHardwareTrigger for groups configured in hardware trigger mode (see Adc

64 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

*Description* Disables the hardware trigger for the requested ADC Channel group.

ware trigger for the requested ADC Channel group.c*[\(SRS\\_Adc\\_12823\)](#page-16-4)*

conversion, if applicable (supported by the hardware).c*[\(SRS\\_Adc\\_12364\)](#page-15-4)*

<span id="page-64-2"></span>**[SWS\_Adc\_00266]** dThe function Adc\_DisableHardwareTrigger shall be pre-compile time configurable On/Off by the configuration parameter AdcHwTriggerApi.c*[\(SRS\\_-](#page-17-1)*

<span id="page-64-3"></span>**[SWS\_Adc\_00129]** dIf development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_DisableHardwareTrigger shall raise development error ADC\_E\_PARAM\_GROUP and return without any action.c

<span id="page-64-4"></span>**[SWS\_Adc\_00137]** dIf development error detection for the ADC module is enabled: if the group is configured for software API trigger mode, the function Adc\_DisableHardwareTrigger shall raise development error ADC\_E\_WRONG\_TRIGG\_SRC and return

<span id="page-64-1"></span>**[SWS\_Adc\_00282]** dIf development error detection for the ADC module is enabled:if a HW group is erroneously configured for continuous conversion mode, the function Adc\_DisableHardwareTrigger shall raise development error ADC\_E\_WRONG\_CONV\_

Note: SW groups configured in continuous conversion mode shall raise development

**[SWS\_Adc\_00304]** dIf the group is not enabled (with a previous call of Adc\_Enable HardwareTrigger), the function Adc\_DisableHardwareTrigger shall report a runtime er-

<span id="page-64-5"></span>**[SWS\_Adc\_00298]** dIf development error detection for the ADC module is enabled: if called prior to initializing the ADC module, Adc\_DisableHardwareTrigger shall raise development error ADC\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406\)](#page-18-2)*

All groups which are enabled with Adc\_EnableHardwareTrigger should also be disabled with Adc\_DisableHardwareTrigger, before they are enabled again, even if they are implicitly stopped because of the selected conversion mode (streaming buffer with

5

65 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

*[\(SRS\\_BSW\\_00323,](#page-17-2) [SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

without any action.c*[\(SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

MODE and return without any action.c*[\(SRS\\_Adc\\_12823\)](#page-16-4)*

error ADC\_E\_WRONG\_TRIGG\_SRC instead.

*[BSW\\_00171\)](#page-17-1)*

ror ADC\_E\_IDLE.c*()*

linear access mode).

**[SWS\_Adc\_91003]** d

*Service ID [hex]* 0x07

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-64-0"></span>**8.3.9 Adc\_EnableGroupNotification**

*Service Name* Adc\_EnableGroupNotification

)

*Syntax* void Adc\_EnableGroupNotification (

[Adc\\_GroupType](#page-44-5) Group

Note:

4

<span id="page-65-1"></span>**[SWS\_Adc\_00057]** dThe function Adc\_EnableGroupNotification shall enable the notification mechanism for the requested ADC Channel group.c*[\(SRS\\_SPAL\\_00157,](#page-19-3) [SRS\\_-](#page-15-8)*

<span id="page-65-2"></span>**[SWS\_Adc\_00100]** dThe function Adc\_EnableGroupNotification shall be pre-compile time configurable On/Off by the configuration parameter AdcGrpNotifCapability.c

**[SWS\_Adc\_00130]** dIf development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_EnableGroupNotification shall raise development error ADC\_E\_PARAM\_GROUP and return without any action.c*()*

<span id="page-65-3"></span>**[SWS\_Adc\_00165]** dIf development error detection for the ADC module is enabled: if the group notification function pointer is NULL, the function Adc\_EnableGroupNotification shall raise development error ADC\_E\_NOTIF\_CAPABILITY and return without any

<span id="page-65-4"></span>**[SWS\_Adc\_00299]** dIf development error detection for the ADC module is enabled: if called prior to initializing the ADC module, Adc\_EnableGroupNotification shall raise development error ADC\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406\)](#page-18-2)*

*Parameters (in)* Group Numeric ID of requested ADC Channel group.

*Description* Enables the notification mechanism for the requested ADC Channel group.

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448, )

action.c*[\(SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

<span id="page-65-0"></span>**8.3.10 Adc\_DisableGroupNotification**

*Service Name* Adc\_DisableGroupNotification

)

*Syntax* void Adc\_DisableGroupNotification (

[Adc\\_GroupType](#page-44-5) Group

*Parameters (in)* Group Numeric ID of requested ADC Channel group.

5

66 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**[SWS\_Adc\_91004]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Adc.h

c*()*

*[Adc\\_12318\)](#page-15-8)*

*[\(SRS\\_Adc\\_12447\)](#page-15-1)*

4

<span id="page-66-2"></span>**[SWS\_Adc\_00058]** dThe function Adc\_DisableGroupNotification shall disable the notification mechanism for the requested ADC Channel group.c*[\(SRS\\_SPAL\\_00157,](#page-19-3)*

<span id="page-66-3"></span>**[SWS\_Adc\_00101]** dThe function Adc\_DisableGroupNotification shall be pre-compile time configurable On/Off by the configuration parameter AdcGrpNotifCapabilityc

<span id="page-66-4"></span>**[SWS\_Adc\_00131]** dIf development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_DisableGroupNotification shall raise development error ADC\_E\_PARAM\_GROUP and return without any ac-

<span id="page-66-5"></span>**[SWS\_Adc\_00166]** dIf development error detection for the ADC module is enabled: if the group notification function pointer is NULL, the function Adc\_DisableGroupNotification shall raise development error ADC\_E\_NOTIF\_CAPABILITY and return without

<span id="page-66-6"></span>**[SWS\_Adc\_00300]** dIf development error detection for the ADC module is enabled: if called prior to initializing the ADC module, Adc\_DisableGroupNotification shall raise development error ADC\_E\_UNINIT and return without any action.c*[\(SRS\\_BSW\\_00406\)](#page-18-2)*

*Description* Disables the notification mechanism for the requested ADC Channel group.

tion.c*[\(SRS\\_BSW\\_00323,](#page-17-2) [SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

any action.c*[\(SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

*Syntax* [Adc\\_StatusType](#page-46-2) Adc\_GetGroupStatus (

[Adc\\_GroupType](#page-44-5) Group

*Parameters (in)* Group Numeric ID of requested ADC Channel group.

*Return value* [Adc\\_StatusType](#page-46-2) Conversion status for the requested group. *Description* Returns the conversion status of the requested ADC Channel group.

status of the requested ADC Channel group.c*[\(SRS\\_Adc\\_12291\)](#page-15-12)*

<span id="page-66-1"></span>**[SWS\_Adc\_00220]** dThe function Adc\_GetGroupStatus shall return the conversion

67 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-66-0"></span>**8.3.11 Adc\_GetGroupStatus**

*Service Name* Adc\_GetGroupStatus

)

**[SWS\_Adc\_00374]** d

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Adc.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Adc.h

*[SRS\\_Adc\\_12318\)](#page-15-8)*

*[\(SRS\\_Adc\\_12447\)](#page-15-1)*

<span id="page-67-0"></span>**[SWS\_Adc\_00221]** dThe function Adc\_GetGroupStatus shall return ADC\_IDLE:

the conversion was stopped with Adc\_StopGroupConversion

STREAM\_COMPLETED while calling Adc\_ReadGroup).

has been started

Adc\_GetStreamLastPointer.

c*[\(SRS\\_BSW\\_00335,](#page-17-3) [SRS\\_Adc\\_12291\)](#page-15-12)*

(continuous conversion mode).

calling Adc\_DisableHardwareTrigger

Adc\_ReadGroup.

Pointer).

• If Adc\_GetGroupStatus is called before the conversion of the requested group

• For groups with trigger source software: If Adc\_GetGroupStatus is called after

• In continuous group conversion mode with linear streaming access mode: If Adc\_ GetGroupStatus is called after calling Adc\_GetStreamLastPointer (group was in state ADC\_STREAM\_COMPLETED while calling Adc\_GetStreamLastPointer).

• In continuous group conversion mode with linear streaming access mode: If Adc\_ GetGroupStatus is called after calling Adc\_ReadGroup (group was in state ADC\_

• In one-shot SW conversion mode: If Adc\_GetGroupStatus is called after calling

• In one-shot SW conversion mode: If Adc\_GetGroupStatus is called after calling

• For groups with trigger source hardware: If Adc\_GetGroupStatus is called after

• For groups with trigger source hardware and linear streaming access mode: If Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer (group was in state ADC\_STREAM\_COMPLETED while calling Adc\_GetStreamLast

• For groups with trigger source hardware and linear streaming access mode: If Adc\_GetGroupStatus is called after calling Adc\_ReadGroup (group was in state

• If it is called while the first conversion round of the requested group is still ongoing

• Once Adc\_StartGroupConversion is called for group with SW trigger source.

• In continuous group conversion mode with single access mode: If Adc\_GetGroup

• In continuous group conversion mode with single access mode: If Adc\_GetGroup

• In continuous group conversion mode with circular streaming access mode: If

Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer

68 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

ADC\_STREAM\_COMPLETED while calling Adc\_ReadGroup).

• Once trigger is enabled for group with HW trigger source.

Status is called after calling Adc\_GetStreamLastPointer

Status is called after calling Adc\_ReadGroup.

<span id="page-67-1"></span>**[SWS\_Adc\_00222]** dThe function Adc\_GetGroupStatus shall return ADC\_BUSY:

• In continuous group conversion mode with circular streaming access mode If

• In continuous group conversion mode with linear streaming access mode: If Adc\_ GetGroupStatus is called after calling Adc\_GetStreamLastPointer (group was in

• In continuous group conversion mode with linear streaming access mode: If Adc\_ GetGroupStatus is called after calling Adc\_ReadGroup (group was in state ADC\_

• In one-shot HW conversion mode and single access mode: If Adc\_GetGroup

• In one-shot HW conversion mode and single access mode: If Adc\_GetGroup

• In one-shot HW conversion mode and circular streaming access mode: If Adc\_

• In one-shot HW conversion mode and linear streaming access mode: If Adc\_ GetGroupStatus is called after calling Adc\_GetStreamLastPointer (group was in

(group was in state ADC\_COMPLETED while calling Adc\_ReadGroup).c*[\(SRS\\_BSW\\_-](#page-17-3)*

<span id="page-68-0"></span>**[SWS\_Adc\_00224]** dThe function Adc\_GetGroupStatus shall return ADC\_COM-

<span id="page-68-2"></span>**[SWS\_Adc\_00325]** dThe function Adc\_GetGroupStatus shall return ADC\_STREAM\_

• If it is called in single access mode after one conversion round is completed.

<span id="page-68-1"></span>**[SWS\_Adc\_00226]** dThe function Adc\_GetGroupStatus shall provide atomic access

69 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

to the status data by the use of atomic instructions.c*[\(SRS\\_Adc\\_12291\)](#page-15-12)*

• If it is called in streaming access mode after the number of conversion rounds of the requested group have been finished, to fill the streaming buffer completely.

• If it is called after a conversion round (not the final one) of the requested group

GetGroupStatus is called after calling Adc\_GetStreamLastPointer.

• In one-shot HW conversion mode and circular streaming access mode:

state ADC\_COMPLETED while calling Adc\_GetStreamLastPointer).

• In one-shot HW conversion mode and linear streaming access mode:

Adc\_GetGroupStatus is called after calling Adc\_ReadGroup.

COMPLETED while calling Adc\_ReadGroup).

Status is called after calling Adc\_ReadGroup.

If Adc\_GetGroupStatus is called after calling Adc\_ReadGroup.

If Adc\_GetGroupStatus is called after calling Adc\_ReadGroup

*[00335,](#page-17-3) [SRS\\_Adc\\_12291\)](#page-15-12)*

has been finished.

c*[\(SRS\\_BSW\\_00335,](#page-17-3) [SRS\\_Adc\\_12291\)](#page-15-12)*

PLETED:

COMPLETED:

c*[\(SRS\\_Adc\\_12291\)](#page-15-12)*

Status is called after calling Adc\_GetStreamLastPointer.

state ADC\_COMPLETED while calling Adc\_GetStreamLastPointer).

**[SWS\_Adc\_00305]** dTo guarantee consistent returned values, it is assumed that ADC group conversion is always started (or enabled in case of HW group) successfully by

<span id="page-69-2"></span>**[SWS\_Adc\_00225]** dIf development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_GetGroupStatus shall raise development error ADC\_E\_PARAM\_GROUP and return ADC\_IDLE without any action.c

<span id="page-69-3"></span>**[SWS\_Adc\_00301]** dIf development error detection for the ADC module is enabled: if called prior to initializing the ADC module, Adc\_GetGroupStatus shall raise development error ADC\_E\_UNINIT and return ADC\_IDLE without any action.c*[\(SRS\\_BSW\\_-](#page-18-2)*

**[SWS\_Adc\_00436]** dIn case of an aborted/suspended group, the state of the queued

group remains the same as it was before the group was aborted/suspended.c*()*

*Syntax* [Adc\\_StreamNumSampleType](#page-48-3) Adc\_GetStreamLastPointer ( [Adc\\_GroupType](#page-44-5) Group,

[Adc\\_ValueGroupType\\*\\*](#page-44-6) PtrToSamplePtr

*Parameters (in)* Group Numeric ID of requested ADC Channel group.

*Description* Returns the number of valid samples per channel, stored in the result buffer. Reads a pointer,

<span id="page-69-1"></span>**[SWS\_Adc\_00214]** dThe function Adc\_GetStreamLastPointer shall set the pointer, passed as parameter (PtrToSamplePtr) to point in the ADC result buffer to the latest result of the first group channel of the last completed conversion round.c*[\(SRS\\_Adc\\_-](#page-15-10)*

70 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Number of valid samples per channel.

pointing to a position in the group result buffer. With the pointer position, the results of all group channels of the last completed conversion round can be accessed. With the pointer and the return value, all valid group conversion results can be accessed (the user has to take the layout

*Parameters (out)* PtrToSamplePtr Pointer to result buffer pointer.

of the result buffer into account).

*[\(SRS\\_BSW\\_00323,](#page-17-2) [SRS\\_BSW\\_00386,](#page-18-3) [SRS\\_SPAL\\_12448\)](#page-20-1)*

SW before status polling begins.c*()*

<span id="page-69-0"></span>**8.3.12 Adc\_GetStreamLastPointer**

*Service Name* Adc\_GetStreamLastPointer

)

*Return value* [Adc\\_StreamNumSample](#page-48-3) [Type](#page-48-3)

**[SWS\_Adc\_00375]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* Adc.h

*[12292,](#page-15-10) [SRS\\_Adc\\_12802\)](#page-15-13)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

.

*[00406\)](#page-18-2)*

**[SWS\_Adc\_00418]** dAll values which the ADC driver stores in the ADC result buffer, are left without further scaling and shall be aligned according the configuration param-

**[SWS\_Adc\_00387]** dThe function Adc\_GetStreamLastPointer shall return the number

Note: Valid samples are in the ADC result buffer when the group is in state ADC\_ COMPLETED or ADC\_STREAM\_COMPLETED. In state ADC\_BUSY or ADC\_IDLE

Note: The return value is 1 for groups with single access mode configuration, if valid

<span id="page-70-4"></span>**[SWS\_Adc\_00216]** dWhen called while the group status is ADC\_BUSY (a conversion of the group is in progress), the function Adc\_GetStreamLastPointer shall set the pointer, passed as parameter (PtrToSamplePtr), to NULL and return 0.c*[\(SRS\\_Adc\\_-](#page-15-13)*

<span id="page-70-0"></span>**[SWS\_Adc\_00219]** dThe ADC module's environment shall guarantee the consistency of the data that has been read by checking the return value of Adc\_GetGroupStatus.c

<span id="page-70-1"></span>**[SWS\_Adc\_00326]** dCalling function Adc\_GetStreamLastPointer while group status is ADC\_STREAM\_COMPLETED shall trigger a state transition to ADC\_BUSY for continuous conversion modes (single access mode or circular streaming buffer mode) and hardware triggered groups in single access mode or circular streaming access mode.c

<span id="page-70-2"></span>**[SWS\_Adc\_00327]** dCalling function Adc\_GetStreamLastPointer while group status is ADC\_STREAM\_COMPLETED shall trigger a state transition to ADC\_IDLE for software conversion modes which automatically stop the conversion (streaming buffer with linear access mode or one-shot conversion mode with single access) and for the hardware triggered conversion mode in combination with linear streaming access mode.c*[\(SRS\\_-](#page-15-12)*

<span id="page-70-3"></span>**[SWS\_Adc\_00328]** dCalling function Adc\_GetStreamLastPointer while group status is ADC\_COMPLETED shall trigger a state transition to ADC\_BUSY.c*[\(SRS\\_Adc\\_12291\)](#page-15-12)*

**[SWS\_Adc\_00215]** dWhen called while the group status is ADC\_IDLE and the group conversion was not started (no results are available from previous conversions) , the function Adc\_GetStreamLastPointer shall report a runtime error ADC\_E\_IDLE.c*()*

<span id="page-70-5"></span>**[SWS\_Adc\_00218]** dIf development error detection for the ADC moduleis enabled: if the group ID is non-existent, the function Adc\_GetStreamLastPointer shall raise development error ADC\_E\_PARAM\_GROUP, set the pointer, passed as parameter (PtrTo SamplePtr), to NULL and return 0 without any further action.c*[\(SRS\\_BSW\\_00386\)](#page-18-3)*

<span id="page-70-6"></span>**[SWS\_Adc\_00302]** dIf development error detection for the ADC moduleis enabled:if called prior to initializing the driver, the function Adc\_GetStreamLastPointer shall raise

71 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

eter setting of ADC\_RESULT\_ALIGNMENT.c*()*

samples are stored in the ADC result buffer.

*[\(SRS\\_Adc\\_12291,](#page-15-12) [SRS\\_Adc\\_12802\)](#page-15-13)*

Note: See also SWS\_Adc\_00140.

*[\(SRS\\_Adc\\_12291\)](#page-15-12)*

*[Adc\\_12291\)](#page-15-12)*

the value 0 is returned.

*[12802\)](#page-15-13)*

of valid samples per channel, stored in the ADC result buffer.c*()*

development error ADC\_E\_UNINIT, set the pointer, passed as parameter (PtrToSam-

plePtr), to NULL and return 0 without any further action.c*[\(SRS\\_BSW\\_00406\)](#page-18-2)*

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Adc\_00458]** dIf development error detection for the ADC module is enabled: The function Adc\_GetVersionInfo shall check the parameter versioninfo for not being

NULL and shall raise the development error ADC\_E\_PARAM\_POINTER if the check

[Adc\\_PowerStateRequestResultType\\*](#page-52-3) Result

5

72 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-71-0"></span>**8.3.13 Adc\_GetVersionInfo**

*Service Name* Adc\_GetVersionInfo

*Syntax* void Adc\_GetVersionInfo (

*Description* Returns the version information of this module.

*Syntax* Std\_ReturnType Adc\_SetPowerState (

)

**[SWS\_Adc\_00376]** d

*Service ID [hex]* 0x0a

*Return value* None

*Available via* Adc.h

<span id="page-71-1"></span>**8.3.14 Adc\_SetPowerState**

*Service Name* Adc\_SetPowerState

)

**[SWS\_Adc\_00475]** d

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

fails.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

If the API returns E\_NOT\_OK: ADC\_NOT\_INIT: ADC Module not initialized. ADC\_SEQUENCE\_ERROR: wrong API call sequence. ADC\_HW\_FAILURE: the HW module has a failure which

prevents it to enter the required power state.

4 *Parameters (out)* Result If the API returns E\_OK: ADC\_SERVICE\_ACCEPTED: Power

*Description* This API configures the Adc module so that it enters the already prepared power state, chosen

**[SWS\_Adc\_00481]** dThe API configures the HW in order to enter the previously prepared Power State. All preliminary actions to enable this transition (e.g. setting all channels in IDLE status, de-registering of all notifications and so on) must already

The API shall not execute preliminary, implicit power state changes (i.e. if a requested power state is not reachable starting from the current one, no intermediate power state

**[SWS\_Adc\_00482]** dIn case the target power state is the same as the current one, no

**[SWS\_Adc\_00483]** dIn case the normal Power State is requested, the API shall refer to the necessary parameters contained in the same containers used by Adc\_Init.c*()*

No separate container or hard coded data shall be used for the normal (i.e. full) power mode, in order to avoid misalignments between initialization parameters used during

**[SWS\_Adc\_00484]** dFor the other power states, only power state transition specific reconfigurations shall be executed in the context of this API (i.e. the API cannot be used to apply a completely new configuration to the Adc module). Any other re-configuration

**[SWS\_Adc\_00485]** dThe API shall refer to the configuration container related to the required Power State in order to derive some specific features of the state (e.g support

The API shall report the DET error ADC\_E\_UNINIT in case this API is called before

**[SWS\_Adc\_00487]** dThe API shall report a runtime error ADC\_E\_NOT\_DISEN-GAGED in case this API is called when one or more HW channels (where applicable) are in a state different then IDLE (or similar non-operational states) and/or there are

73 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

action is executed and the API returns immediately with an E\_OK result.c*()*

not strictly related to the power state transition shall not take place.c*()*

**[SWS\_Adc\_00486]** dIn case development error reporting is activated:

**[SWS\_Adc\_00488]** dIn case development error reporting is activated:

still notification registered for the HW module channels.c*()*

*Return value* Std\_ReturnType E\_OK: Power Mode changed

have been taken by the responsible SWCs (e.g. IoHwAbs).

change shall be executed and the request shall be rejected)c*()*

the init phase and during a power state change.

*Available via* Adc.h

of Power States).c*()*

having initialized the HW unit.c*()*

c*()*

between a predefined set of configured ones.

state change executed.

E\_NOT\_OK: request rejected

The API shall report the DET error ADC\_E\_POWER\_STATE\_NOT\_SUPPORTED in case this API is called with an unsupported power state or the peripheral does not

**[SWS\_Adc\_00489]** dThe API shall report a runtime error ADC\_E\_TRANSITION\_ NOT\_POSSIBLE in case the requested power state cannot be directly reached from

The API shall report the DET error ADC\_E\_PERIPHERAL\_NOT\_PREPARED in case the HW unit has not been previously prepared for the target power state by use of the

> [Adc\\_PowerStateType\\*](#page-51-3) CurrentPowerState, [Adc\\_PowerStateRequestResultType\\*](#page-52-3) Result

CurrentPowerState The current power mode of the ADC HW Unit is returned in this

Result If the API returns E\_OK: ADC\_SERVICE\_ACCEPTED: Current power mode was returned.

E\_NOT\_OK: Service is rejected

If the API returns E\_NOT\_OK: ADC\_NOT\_INIT: ADC Module not

parameter

initialized.

The API shall report the DET error ADC\_E\_UNINIT in case this API is called before

74 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**[SWS\_Adc\_00490]** dIn case development error reporting is activated:

support low power states at all.c*()*

API Adc\_PreparePowerState().c*()*

<span id="page-73-0"></span>**8.3.15 Adc\_GetCurrentPowerState**

*Service Name* Adc\_GetCurrentPowerState

)

*Syntax* Std\_ReturnType Adc\_GetCurrentPowerState (

*Return value* Std\_ReturnType E\_OK: Mode could be read

*Description* This API returns the current power state of the ADC HW unit.

**[SWS\_Adc\_00491]** dIn case development error reporting is activated:

the current power state.c*()*

**[SWS\_Adc\_00476]** d

*Service ID [hex]* 0x11

*Parameters (in)* None *Parameters (inout)* None

*Available via* Adc.h

having initialized the HW unit.c*()*

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-74-0"></span>**8.3.16 Adc\_GetTargetPowerState**

*Service Name* Adc\_GetTargetPowerState

)

*Syntax* Std\_ReturnType Adc\_GetTargetPowerState (

*Return value* Std\_ReturnType E\_OK: Mode could be read

*Description* This API returns the Target power state of the ADC HW unit.

shall coincide with the current power state if no transition is ongoing.

**[SWS\_Adc\_00493]** dIn case development error reporting is activated:

The API is considered to always succeed except in case of HW failures.c*()*

[Adc\\_PowerStateType](#page-51-3) PowerState,

*Parameters (in)* PowerState The target power state intended to be attained

[Adc\\_PowerStateRequestResultType\\*](#page-52-3) Result

5

75 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

[Adc\\_PowerStateType\\*](#page-51-3) TargetPowerState, [Adc\\_PowerStateRequestResultType\\*](#page-52-3) Result

TargetPowerState The Target power mode of the ADC HW Unit is returned in this

Result If the API returns E\_OK: ADC\_SERVICE\_ACCEPTED:Target power mode was returned.

E\_NOT\_OK: Service is rejected

If the API returns E\_NOT\_OK: ADC\_NOT\_INIT: ADC Module not

parameter

initialized.

**[SWS\_Adc\_00492]** dThe API returns the requested power state of the HW unit. This

The API shall report the DET error ADC\_E\_UNINIT in case this API is called before

**[SWS\_Adc\_00477]** d

*Service ID [hex]* 0x12

*Parameters (in)* None *Parameters (inout)* None

*Available via* Adc.h

having initialized the HW unit.c*()*

<span id="page-74-1"></span>**8.3.17 Adc\_PreparePowerState**

*Service Name* Adc\_PreparePowerState

)

*Syntax* Std\_ReturnType Adc\_PreparePowerState (

**[SWS\_Adc\_00478]** d

*Service ID [hex]* 0x13

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

*Description* This API starts the needed process to allow the ADC HW module to enter the requested power

**[SWS\_Adc\_00494]** dThis API initiates all actions needed to enable a HW module to

The possibility to operate the periphery depends on the power state and the HW features. These properties should be known to the integrator and the decision whether to

**[SWS\_Adc\_00495]** dIn case the target power state is the same as the current one, no

The API shall report the DET error ADC\_E\_UNINIT in case this API is called before

The API shall report the DET error ADC\_E\_POWER\_STATE\_NOT\_SUPPORTED in case this API is called with an unsupported power state is requested or the peripheral

**[SWS\_Adc\_00498]** dThe API shall report a runtime error ADC\_E\_TRANSITION\_ NOT\_POSSIBLE in case the requested power state cannot be directly reached from

All asynchronous operation, needed to reach the target power state, can be executed

Since the ADC Driver is a module on the lowest architectural layer it doesn't provide

76 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

action is executed and the API returns immediately with an E\_OK result.

The responsibility of the preconditions is left to the environment.c*()*

**[SWS\_Adc\_00496]** dIn case development error reporting is activated:

**[SWS\_Adc\_00497]** dIn case development error reporting is activated:

in background in the context of Adc\_Main\_PowerTransitionManager.c*()*

Module power state preparation was started.

E\_NOT\_OK: Service is rejected

If the API returns E\_NOT\_OK: ADC\_NOT\_INIT: ADC Module not initialized. ADC\_SEQUENCE\_ERROR: wrong API call sequence (Current Power State = Target Power State). ADC\_POWER\_ STATE\_NOT\_SUPP: ADC Module does not support the requested power state. ADC\_TRANS\_NOT\_POSSIBLE: ADC Module cannot transition directly from the current power state to the requested power state or the HW peripheral is still busy.

*Parameters (out)* Result If the API returns E\_OK: ADC\_SERVICE\_ACCEPTED: ADC

*Return value* Std\_ReturnType E\_OK: Preparation process started

state.

use the periphery or not is in his responsibility.c*()*

*Parameters (inout)* None

*Available via* Adc.h

enter the target power state.

having initialized the HW unit.c*()*

the current power state.

<span id="page-75-0"></span>**8.4 Callback notifications**

any call-back functions for lower layer modules.

does not support low power states at all.c*()*

<span id="page-76-0"></span>**8.5 Scheduled functions**

**[SWS\_Adc\_00479]** d

*Service ID [hex]* 0x14

been requestedc*()*

c*()*

*()*

*Available via* SchM\_Adc.h

<span id="page-76-2"></span>**8.6 Expected interfaces**

<span id="page-76-1"></span>**8.5.1 Adc\_Main\_PowerTransitionManager**

*Service Name* Adc\_Main\_PowerTransitionManager

void )

*Syntax* void Adc\_Main\_PowerTransitionManager (

power state transition requested by Adc\_PreparePowerState().c*()*

*Description* This API is cyclically called and supervises the power state transitions, checking for the

readiness of the module and issuing the callbacks IoHwAb\_Adc\_NotifyReadyForPower

State<Mode> (see AdcPowerStateReadyCbkRef configuration parameter).

**[SWS\_Adc\_00499]** dThis API executes any non-immediate action needed to finalize a

**[SWS\_Adc\_00500]** dThe rate of scheduling shall be defined by Adc MainSchedule Period and shall be variable, as the function only needs to be called if a transition has

**[SWS\_Adc\_00501]** dThis API shall also issue callback notifications to the eventually registered users (IoHwAbs) as configured, only in case the asynch mode is chosen.c*()*

**[SWS\_Adc\_00502]** dIn case the ADC module is not initialized, this function shall simply return without any further elaboration. This is needed to avoid to elaborate uninitialized variables. No DET error shall be entered, because this condition can easily be verified

Rationale: during the startup phase it can happen that the OS already schedules tasks, which call main functions, while some modules are not initialised yet. This is no real

Although the transition state monitoring functionality is mandatory, the implementation of this API is optional, meaning that if the HW allows for other ways to deliver notification and watch the transition state the implementation of this function can be skipped.c

77 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

during the startup phase (tasks started before the initialization is complete).

error condition, although need handling, i.e. returning without execution.

In this chapter all interfaces required from other modules are listed.

been configured then this callout shall be called.

<span id="page-77-0"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_Adc\_00530]** d

<span id="page-77-1"></span>**8.6.2 Optional Interfaces**

<span id="page-77-2"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

of the module.

**[SWS\_Adc\_00377]** d

module.

c*()*

c*()*

This chapter defines all interfaces which are required to fulfill a core functionality of the

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of this kind of interfaces

<span id="page-77-3"></span>**[SWS\_Adc\_00078]** dThe ADC module's ISR's, providing the "conversion completed events", shall be responsible for resetting the interrupt flags (if needed by hardware)

Note: The notification functions IoHwAb\_Adc\_Notification\_<GroupID>run in interrupt context. It's the responsibility of the user to keep the code of these functions reasonably short. The names of the group notification functions are configurable (see ADC402).

78 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

and calling the associated notification function.c*[\(SRS\\_SPAL\\_12129\)](#page-20-3)*

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

<span id="page-78-0"></span>**8.6.3.1 IoHwAb\_Adc\_Notification<#groupID>**

*Service Name* IoHwAb\_AdcNotification<#groupID>

shall send no notification.c*[\(SRS\\_SPAL\\_00157\)](#page-19-3)*

call-back shall be executed.c*[\(SRS\\_SPAL\\_12056\)](#page-19-4)*

module.c*[\(SRS\\_SPAL\\_12056\)](#page-19-4)*

void )

*Syntax* void IoHwAb\_AdcNotification<#groupID> (

c*[\(SRS\\_BSW\\_00359,](#page-18-4) [SRS\\_BSW\\_00360,](#page-18-5) [SRS\\_SPAL\\_00157\)](#page-19-3)*

*Description* Will be called by the ADC Driver when a group conversion is completed for group <#groupID>.

<span id="page-78-1"></span>**[SWS\_Adc\_00104]** dThe ADC Driver shall support an individual notification per ADC Channel group (if capability is configured) that is called whenever the conversion for all channels of that group is completed.c*[\(SRS\\_SPAL\\_00157,](#page-19-3) [SRS\\_Adc\\_12447,](#page-15-1) [SRS\\_-](#page-15-9)*

<span id="page-78-3"></span>**[SWS\_Adc\_00083]** dWhen the notification mechanism is disabled, the ADC module

**[SWS\_Adc\_00416]** dWhen the notifications are re-enabled, the ADC module shall not send notifications for events that occurred while notifications have been disabled.c*()*

<span id="page-78-5"></span>**[SWS\_Adc\_00084]** dFor every group, a particular notification call-back has to be con-

<span id="page-78-4"></span>**[SWS\_Adc\_00080]** dIf for a notification call-back the NULL pointer is configured, no

<span id="page-78-6"></span>**[SWS\_Adc\_00085]** dThe call-back notifications shall be configurable as pointers to user defined functions within the configuration structure.For all available channel groups, call-back functions have to be declared during the configuration phase of the

79 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

figured. This can be a function pointer or a NULL pointer.c*[\(SRS\\_SPAL\\_12056\)](#page-19-4)*

<span id="page-78-2"></span>**[SWS\_Adc\_00082]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Adc.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*[Adc\\_12317\)](#page-15-9)*

<span id="page-79-0"></span>**8.6.3.2 IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode>**

*Syntax* void IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode> (

mode <#Mode> is completed.

modes, but only one power state for a given power mode.

*Description* The API shall be invoked by the ADC Driver when the requested power state preparation for

c*()* This interface provided by CDD or IoHwAbs controlling the peripheral is needed if

There shall be one such a callback for each power mode in which the ADC has to change power state. It is possible to have the same power state for different power

80 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

at least one MCAL driver is configured for providing power mode control APIs.

*Service Name* IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode>

void )

**[SWS\_Adc\_00480]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IoHwAb\_Adc.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-80-0"></span>**9 Sequence diagrams**

<span id="page-80-1"></span>**9.1 Initialization of the ADC Driver**

<span id="page-80-2"></span>**9.2 De-Initialization of the ADC Driver**

«module» EcuM

«module» EcuM

«module» Adc

> «module» Adc

Adc\_Init(const Adc\_ConfigType\*) Adc\_Init()

**Figure 9.1: Initialization of the ADC Driver**

Adc\_DeInit() Adc\_DeInit()

**Figure 9.2: De-Initialization of the ADC Driver**

81 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

start conversion(Group1)

conversion completed(Group1)

«Peripheral» ADC Conversion Unit

«module» Adc

<span id="page-81-0"></span>**9.3 Software triggered One-Shot conversion without notification**

Adc User

loop Adc\_GetGroupStatus [Adc\_GetGroupStatus = ADC\_BUSY]

- 

 

 -

 --

 - -

 - - 

 - - -

 - - 

 -

 

**Figure 9.3: Software triggered one-shot conversion without notification**

82 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Adc\_ReadGroup()

Adc\_ReadGroup(Std\_ReturnType , Adc\_GroupType, Adc\_ValueGroupType \*): Std\_ReturnType

Adc\_GetGroupStatus = ADC\_STREAM\_COMPLETED() Adc\_GetGroupStatus(Adc\_StatusType, Adc\_GroupType)

Adc\_GetGroupStatus(Adc\_StatusType, Adc\_GroupType)

Adc\_StartGroupConversion() Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_GetGroupStatus = ADC\_BUSY()

> «Peripheral» ADC Conversion Unit

> > -

conversion completed(Group1) start conversion(Group1)

conversion completed(Group1)

stop conversion(Group1)

conversion completed(Group1)

 

> -

> -

 

 

 

 

 

<span id="page-82-0"></span>**9.4 Software triggered continuous conversion with notification**

Adc

Adc User «module»

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_ReadGroup()

Adc\_Notification\_Group\_1()

Adc\_GroupType,Adc\_ValueGroupType \*): Std\_ReturnType

Adc\_ReadGroup(Adc\_GroupType\*,

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group1)

- 

 -

 --

 

 - 

Adc\_StopGroupConversion(Adc\_GroupType)

Adc\_StopGroupConversion()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_ReadGroup()

Adc\_ReadGroup(Adc\_GroupType, Adc\_ValueGroupType\*): Std\_ReturnType

> 

**Figure 9.4: Software triggered continuous conversion with notification**

83 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

start conversion()

start conversion()

«Peripheral» ADC Conversion Unit

enable hardware trigger(Group1)

disable hardware trigger source(Group1)

«Peripheral» HW Trigger Source

<span id="page-83-0"></span>**9.5 Hardware triggered One-Shot conversion with notification**

Adc User

loop HW Trigger Event - Notification Enabled

loop HW Trigger Event - Notification Disabled

- 

-

 --

 - -   

Adc\_ReadGroup()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_EnableGroupNotification(Adc\_GroupType)

Adc\_EnableGroupNotification()

Adc\_EnableHardwareTrigger(Adc\_GroupType)

Adc\_EnableHardwareTrigger()

Adc\_DisableGroupNotification()

Adc\_DisableGroupNotification(Adc\_GroupType)

Adc\_DisableHardwareTrigger(Adc\_GroupType)

Adc\_DisableHardwareTrigger()

Adc\_GroupType,Adc\_ValueGroupType \*): Std\_ReturnType

Adc\_ReadGroup(Std\_ReturnType,

 - --

**Figure 9.5: Hardware triggered one-shot conversion with notification**

84 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

«module» Adc

conversion completed()

conversion completed()

> «Peripheral» HW Trigger Source

<span id="page-84-0"></span>**9.6 HW Trigger- One-Shot conversion - Linear Streaming**

Adc

«Peripheral» ADC Conversion Unit

enable hardware trigger(Group1)

disable hardware trigger(Group1)

trigger(Group1)

trigger(Group1)

Adc User «module»

-

Adc\_EnableHardwareTrigger(Adc\_GroupType)

Adc\_EnableHardwareTrigger()

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Adc\_GroupType)

-

--

 - -

  !  -

  -

-

 --

 

 -

-

 - --

Adc\_Notification\_Group\_1()

Adc\_GetGroupStatus = ADC\_COMPLETED()

Adc\_GetGroupStatus(Group1)

Adc\_Notification\_Group\_1()

-

Adc\_Notification\_Group\_1()

Adc\_DisableGroupNotification()

Adc\_DisableGroupNotification(Adc\_GroupType)

Adc\_GetGroupStatus(Adc\_GroupType)

Adc\_Notification\_Group\_1()

Adc\_GetGroupStatus=ADC\_STREAM\_COMPLETED()

 

 -

 

**Figure 9.6: Hardware triggered one-shot conversion - linear streaming**

85 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

 -

"

conversion completed()

conversion completed()

 

«Peripheral» ADC Conversion Unit

> -

 

 

 &

«module» Det

HW Trigger Source

<span id="page-85-0"></span>**9.7 No Priority Mechanism - No Queuing**

- -

  -

 ! -

> ! -

 

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_EnableHardwareTrigger(Adc\_GroupType)

Adc\_EnableHardwareTrigger()

Adc\_EnableHardwareTrigger(Adc\_GroupType)

Adc\_EnableHardwareTrigger()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_EnableHardwareTrigger()

Adc\_EnableHardwareTrigger(Adc\_GroupType)

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group\_x)

 --

 ! " - 

> --

! #" - \$%-

- 

 -

 --

**Figure 9.7: No priority mechanism - no queuing**

86 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Det\_ReportRuntimeError(ADC\_E\_BUSY)

Det\_ReportRuntimeError(ADC\_E\_BUSY)

conversion completed(Group1)

start conversion(Group1)

enable hardware trigger(Group3)

Adc User «Peripheral»

 

Det\_ReportRuntimeError(ADC\_E\_BUSY)

Det\_ReportRuntimeError(ADC\_E\_BUSY)

 &'()

«module» Adc

> - \$%-

 

ADC Conversion Unit

 - 

 

> -

 - 

 

 

 

 

 

<span id="page-86-0"></span>**9.8 No Priority Mechanism - SW Queuing**

Adc\_StartGroupConversion(Group2)

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Group1)

Adc\_StartGroupConversion()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion(Group1)

Adc\_StartGroupConversion()

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group\_x)

- 

 

 --

 -

> --

 - 

 --

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

 -

> -

> -

 -

**Figure 9.8: No priority mechanism – software queuing**

87 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Adc User «Peripheral»

«module» Adc

> - !"-

 

 

start conversion (Group1)

conversion completed (Group1)

start conversion(Group2)

start conversion(Group1) conversion completed (Group2)

conversion completed (Group1)

 

store conversion request(Group2)

store conversion request(Group1)

ADC Conversion Unit

 - 

start conversion(Group1)

store conversion request(Group2)

store conversion request(Group2)

start conversion(Group1)

abort/suspend(Group2)

conversion completed(Group1)

restart/resume conversion(Group2)

conversion completed(Group2)

start conversion(Group2)

conversion completed(Group1)

 

 - 

 

> -

 

 - 

 

 

 

<span id="page-87-0"></span>**9.9 HW\_SW Priority Mechanism - SW Queuing**

- 

 

 --

 -

> --

 --

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Group2)

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group1)

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_StartGroupConversion()

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group2)

Adc\_StartGroupConversion(Group1)

 

 !-

 -

> -

 -

 -

 - -  **Figure 9.9: Hardware/software priority mechanism - SW queuing**

88 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Adc User «Peripheral»

«module» Adc

HW Trigger Source

<span id="page-88-0"></span>**9.10 HW Priority Mechanism - HW Queuing**

- 

 

 -

 -

 -

 -

 -

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_2()

Adc\_EnableGroupNotification(Group2)

Adc\_EnableGroupNotification() Adc\_EnableHardwareTrigger(Adc\_GroupType)

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group1)

Adc\_EnableHardwareTrigger()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_StartGroupConversion()

 - 

 - 

 - 

 

 --

 - ! - -

 --

 ! --

-

 - 

**Figure 9.10: Hardware priority mechanism – HW queuing**

89 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

 - 

conversion completed(Group2)

 "--

Adc User «Peripheral»

start conversion(Group2)

«module» Adc

«Peripheral» ADC Conversion Unit

> -

 

conversion completed(Group1) restart/resume conversion (Group2)

enable HW trigger(Group1)

start conversion(Group1)

abort/supend (Group2)

trigger(Group1)

HW Trigger Source

<span id="page-89-0"></span>**9.11 HW\_SW Priority Mechanism - HW/SW Queuing**

Adc\_EnableGroupNotification(Group\_x)

Adc\_EnableGroupNotification()

Adc\_EnableHardwareTrigger(Adc\_GroupType)

Adc\_EnableHardwareTrigger()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_StartGroupConversion()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Adc\_GroupType)

- 

 



  -

Adc\_Notification\_Group\_3()

Adc\_Notification\_Group\_3()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_4()

Adc\_Notification\_Group\_4()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Adc\_GroupType)

 

 

 
 %

 -

 

-

 % &% ' 
( " % ! &% '

**Figure 9.11: Hardware/software priority mechanism – hardware/software queuing**

90 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

conversion completed(Group3)

start conversion((Group4))

start conversion(Group3) conversion completed(Group4)

conversion completed(Group2)

conversion completed(Group1)

store conversion request(Group4)

! " #\$

«module» Adc

Adc User «Peripheral»

 )# "!

store conversion request(Group3)

start conversion(Group2)

«Peripheral» ADC Conversion Unit

 '-

enable HW trigger(Group1)

 

start conversion(Group1)

restart/resume(Group2)

abort/suspend(Group2)

trigger(Group1)

<span id="page-90-0"></span>**10 Configuration specification**

<span id="page-90-1"></span>**10.1 How to read this chapter**

ADC\_Driver.

SWS\_BSWGeneral.

<span id="page-90-3"></span>**10.2.1 Adc**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-90-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-90-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Adc\_00531]** dThe ADC module shall reject configurations with partition map-

**Description** Configuration of the Adc (Analog Digital Conversion) module.

[AdcConfigSet](#page-97-1) 1 This container contains the configuration parameters and sub

[AdcGeneral](#page-91-1) 1 General configuration (parameters) of the ADC Driver software module.

91 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

[AdcPublishedInformation](#page-110-2) 1 Additional published parameters not covered by "Common"

<span id="page-90-4"></span>containers of the AUTOSAR Adc module.

they are published information.

Published Information. Note that these parameters have "PUBLISHED-INFORMATION" configuration class setting, since

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

intend to leave Chapter [10.1](#page-90-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-110-0) specifies published information of the module ADC\_Driver.

<span id="page-90-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-21-0) and Chapter [8.](#page-43-0)

**SWS Item [ECUC\_Adc\_00462]**

**Module Name** Adc

**Post-Build Variant Support** true

pings which are not supported by the implementation.c*()*

<span id="page-91-0"></span>**10.2.2 AdcGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [AdcGeneral](#page-91-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00452] Parameter Name** AdcEnableLimitCheck

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Adc\_00405] Parameter Name** AdcDevErrorDetect **Parent Container** [AdcGeneral](#page-91-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00027]**

**SWS Item [ECUC\_Adc\_00404] Parameter Name** AdcDeInitApi **Parent Container** [AdcGeneral](#page-91-1)

**Type** EcucBooleanParamDef

**Description** General configuration (parameters) of the ADC Driver software module.

**Description** Adds / removes the service Adc\_DeInit() from the code. true: Adc\_DeInit() can be used. false: Adc\_DeInit() can not be used.

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X All Variants

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

92 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**Description** Enables or disables limit checking feature in the ADC driver.

<span id="page-91-1"></span>**Container Name** AdcGeneral **Parent Container** [Adc](#page-90-4)

4

**Description** Determines, if the queuing mechanism is active in case of priority mechanism disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the notifications) is available at runtime. true: Enabled. false: Disabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

implementation ADC\_PRIORITY\_NONE.

**Description** Adds / removes the services Adc\_StartGroupConversion() and Adc\_StopGroup

**Link time** –

**Post-build time** –

**Description** Determines, if the group notification mechanism (the functions to enable and disable

**Link time** –

**Post-build time** –

93 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Conversion() can not be used.

Note: If priority mechanism is enabled, queuing mechanism is always active and the parameter ADC\_ENABLE\_QUEUING is not evaluated. true: Enabled. false: Disabled.

dependency: AdcPriorityImplementation: parameter is only evaluated for priority

Conversion() from the code. true: Adc\_StartGroupConversion() and Adc\_StopGroup Conversion() can be used. false: Adc\_StartGroupConversion() and Adc\_StopGroup

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [AdcGeneral](#page-91-1)

**Scope / Dependency** scope: local

**Parent Container** [AdcGeneral](#page-91-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00105] Parameter Name** AdcGrpNotifCapability

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00406]**

**Type** EcucBooleanParamDef

**Parameter Name** AdcEnableStartStopGroupApi

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00391] Parameter Name** AdcEnableQueuing **Parent Container** [AdcGeneral](#page-91-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Adc\_00408] Parameter Name** AdcHwTriggerApi **Parent Container** [AdcGeneral](#page-91-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [AdcGeneral](#page-91-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [AdcGeneral](#page-91-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Adc\_00458]**

**Type** EcucBooleanParamDef

**Parameter Name** AdcPowerStateAsynchTransitionMode

transition.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00457] Parameter Name** AdcLowPowerStatesSupport

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Description** Adds / removes the services Adc\_EnableHardwareTrigger() and Adc\_DisableHardware

**Pre-compile time** X All Variants

HardwareTrigger() can not be used.

**Link time** –

**Post-build time** –

management.

**Description** Adds / removes all power state management related APIs (ADC\_SetPowerState, ADC\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enables / disables support of the ADCDriver to the asynchronous power state

**Link time** –

**Post-build time** –

5

94 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Trigger() from the code. true: Adc\_EnableHardwareTrigger() and Adc\_Disable HardwareTrigger() can be used. false: Adc\_EnableHardwareTrigger() and Adc\_Disable

GetCurrentPowerState, ADC\_GetTargetPowerState, ADC\_PreparePowerState, ADC\_

Main\_PowerTransitionManager), indicating if the HW offers low power state

4

**Link time** –

**Post-build time** –

**Description** Determines whether a priority mechanism is available for prioritization of the

group priorities for hardware triggered groups.

ImplementationType: Adc\_PriorityImplementationType

**Pre-compile time** X All Variants

Group() can be used. false: Adc\_ReadGroup() can not be used.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Adds / removes the service Adc\_ReadGroup() and from the code. true: Adc\_Read

**Link time** –

**Post-build time** –

95 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

StatesSupport is set to true.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [AdcGeneral](#page-91-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Adc\_00394] Parameter Name** AdcReadGroupApi **Parent Container** [AdcGeneral](#page-91-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Adc\_00393] Parameter Name** AdcPriorityImplementation

**Pre-compile time** X All Variants

dependency: This parameter shall only be configured if the parameter AdcLowPower

conversion requests and if available, the type of prioritization mechanism. The selection applies for groups with trigger source software and trigger source hardware. Two types of prioritization mechanism can be selected. The hardware prioritization mechanism (AdcPriorityHw) uses the ADC hardware features for prioritization of the software conversion requests and hardware trigger signals for groups with trigger source hardware. The mixed hardware and software prioritization mechanism (Adc PriorityHwSw) uses the ADC hardware features for prioritization of ADC hardware trigger for groups with trigger source hardware and a software implemented prioritization mechanism for groups with trigger source software. The group priorities for software triggered groups are typically configured with lower priority levels than the

ADC\_PRIORITY\_HW Hardware priority mechanism is available only ADC\_PRIORITY\_HW\_SW Hardware and software priority mechanism is available

ADC\_PRIORITY\_NONE priority mechanism is not available

**SWS Item [ECUC\_Adc\_00444] Parameter Name** AdcResultAlignment

**Type** EcucEnumerationParamDef

**Description** Alignment of ADC raw results in ADC result buffer (left/right alignment). Implementation

ADC\_ALIGN\_RIGHT right alignment

**Description** Adds / removes the service Adc\_GetVersionInfo() from the code. true: Adc\_GetVersion

Info() can be used. false: Adc\_GetVersionInfor() can not be used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Type: Adc\_ResultAlignmentType

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the ADC driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

96 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**Range** ADC\_ALIGN\_LEFT left alignment

**Parent Container** [AdcGeneral](#page-91-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00463] Parameter Name** AdcEcucPartitionRef **Parent Container** [AdcGeneral](#page-91-1)

**Type** Reference to EcucPartition

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Adc\_00409] Parameter Name** AdcVersionInfoApi **Parent Container** [AdcGeneral](#page-91-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00464] Parameter Name** AdcKernelEcucPartitionRef

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

**Description** Maps the ADC kernel to zero or one ECUC partitions to assign the driver kernel to a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[AdcPowerStateConfig](#page-96-1) 0..\* Each instance of this parameter defines a power state and the

**[SWS\_Adc\_CONSTR\_00001]** dThe ECUC partitions referenced by AdcKernelEcuc PartitionRef shall be a subset of the ECUC partitions referenced by AdcEcucPartition

**[SWS\_Adc\_CONSTR\_00003]** dIf AdcEcucPartitionRef references one or more ECUC partitions, AdcKernelEcucPartitionRef shall have a multiplicity of one and reference

**Description** Each instance of this parameter defines a power state and the callback to be called

5

97 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-96-1"></span>when this power state is reached.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the ADC driver is mapped to.

certain core. The ECUC partition referenced is a subset of the ECUC partitions where

callback to be called when this power state is reached.

**Parent Container** [AdcGeneral](#page-91-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

one of these ECUC partitions as well.c*()*

**SWS Item [ECUC\_Adc\_00459] Container Name** AdcPowerStateConfig

**SWS Item [ECUC\_Adc\_00461] Parameter Name** AdcPowerState **Parent Container** [AdcPowerStateConfig](#page-96-1)

<span id="page-96-0"></span>**10.2.3 AdcPowerStateConfig**

**Parent Container** [AdcGeneral](#page-91-1)

**Configuration Parameters**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

Ref.c*()*

4 **Description** Each instance of this parameter describes a different power state supported by the

**Pre-compile time** X All Variants

power state.

**Range** 0 .. 18446744073709551615

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Each instance of this parameter contains a reference to a power mode callback defined

**Pre-compile time** X All Variants

StatesSupport is set to true.

in a CDD or IoHwAbs component.

**Link time** –

**Post-build time** –

**Description** This container contains the configuration parameters and sub containers of the

98 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

<span id="page-97-1"></span>AUTOSAR Adc module.

StatesSupport is set to true.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Adc\_00390] Container Name** AdcConfigSet

**Value Configuration Class**

**No Included Containers**

<span id="page-97-0"></span>**10.2.4 AdcConfigSet**

**Configuration Parameters**

**Parent Container** [Adc](#page-90-4)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Adc\_00460]**

**Type** EcucFunctionNameDef

**Parameter Name** AdcPowerStateReadyCbkRef **Parent Container** [AdcPowerStateConfig](#page-96-1)

**Value Configuration Class**

ADC HW. It should be defined by the HW supplier and used by the ADCDriver to reference specific HW configurations which set the ADC HW module in the referenced

At least the power mode corresponding to full power state shall be always configured.

dependency: This parameter shall only be configured if the parameter AdcLowPower

dependency: This parameter shall only be configured if the parameter AdcLowPower

depending on grouping of channels This container could contain

HW specific parameters which are not defined in the Standardized Module Definition. They must be added in the

Streaming access mode

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

available for one-shot conversion mode with software trigger source.

dependency: AdcGroupTriggSrc / AdcGroupConvMode: streaming access mode is not

Vendor Specific Module Definition.

**Included Containers**

<span id="page-98-0"></span>**10.2.5 AdcChannel**

**Configuration Parameters**

**SWS Item [ECUC\_Adc\_00028]**

**SWS Item [ECUC\_Adc\_00317] Parameter Name** AdcGroupAccessMode

**Type** EcucEnumerationParamDef

**Container Name** AdcGroup **Parent Container** [AdcHwUnit](#page-109-2)

**Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 1

**SWS Item [ECUC\_Adc\_00397] Parameter Name** AdcGroupConversionMode

**Type** EcucEnumerationParamDef

**Value Configuration Class**

Ref.c*()*

**Container Name Multiplicity Scope / Dependency**

[AdcHwUnit](#page-109-2) 1..\* This container contains the Driver configuration (parameters)

**[SWS\_Adc\_CONSTR\_00002]** dThe ECUC partitions referenced by AdcGroupEcuc PartitionRef shall be a subset of the ECUC partitions referenced by AdcEcucPartition

<span id="page-98-1"></span>ImplementationType: Adc\_GroupAccessModeType

**Description** This container contains the Group configuration (parameters).

**Range** ADC\_ACCESS\_MODE\_SINGLE Single value access mode ADC\_ACCESS\_MODE\_

**Link time** –

ImplementationType: Adc\_GroupConvModeType

5

99 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**Description** Type of access mode to group conversion results.

STREAMING

**Description** Type of conversion mode supported by the driver.

Conversions of an ADC channel group are performed continuously after a software API call (start). The conversions itself are running automatically (no additional software or hardware

trigger needed).

performed once after a trigger.

ADC\_CONV\_MODE\_ONESHOT The conversion of an ADC channel group is

dependency: AdcGroupTriggSrc: Continuous conversion mode only available for

This symbolic name allows accessing Channel Group data. This value will be assigned

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

to the symbolic name derived of the AdcGroup container shortName.

**Pre-compile time** X All Variants

4

**Link time** –

**Description** Numeric ID of the group. This parameter is the symbolic name to be used on the API.

ImplementationType: Adc\_GroupType

**Link time** –

**Post-build time** –

ImplementationType: Adc\_GroupPriorityType

**Link time** –

**Link time** –

5

100 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

software triggered groups.

ADC\_CONV\_MODE\_ CONTINUOUS

**Range**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** AdcGroupId **Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Adc\_00287] Parameter Name** AdcGroupPriority **Parent Container** [AdcGroup](#page-98-1)

**Type** EcucIntegerParamDef

**Description** Priority level of the AdcGroup.

**SWS Item [ECUC\_Adc\_00398]**

**Value Configuration Class**

Abort/Restart mechanism is used on group level, if a group is interrupted by a higher priority group. The complete conversion round of the interrupted group (all group channels) is restarted after the higher priority group conversion is finished. If the group is configured in streaming access mode, only the results of the interrupted conversion round are discarded. Results of previous conversion rounds which are already written to

Suspend/Resume mechanism is used on group level, if a group is interrupted by a higher priority group. The converions round (conversion of all group channels) of the interrupted group is completed after the higher priority group conversion is finished. If the group is configured in streaming access mode, only the results of the interrupted conversion round are discarded. Results of previous conversion rounds which are already written to the result buffer are not

the result buffer are not affected.

affected.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

ADC\_TRIGG\_SRC\_SW Group is triggered by a software API call.

4

dependency: ADC\_PRIORITY\_IMPLEMENTATION

**Description** Replacement mechanism, which is used on ADC group level, if a group conversion is interrupted by a group which has a higher priority. ImplementationType: Adc\_GroupReplacementType

ADC\_GROUP\_REPL\_ABORT\_

ADC\_GROUP\_REPL\_ SUSPEND\_RESUME

**Link time** –

**Link time** –

ImplementationType: Adc\_TriggerSourceType

5

101 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**Range** ADC\_TRIGG\_SRC\_HW Group is triggered by a hardware event.

RESTART

**Scope / Dependency** scope: local

**Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**SWS Item [ECUC\_Adc\_00399] Parameter Name** AdcGroupTriggSrc

**Type** EcucEnumerationParamDef

**Description** Type of source event that starts a group conversion.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Adc\_00435] Parameter Name** AdcGroupReplacement

**Type** EcucEnumerationParamDef

4

**Link time** –

**Description** Configures on which edge of the hardware trigger signal the driver should react, i.e.

ImplementationType: Adc\_HwTriggerSignalType

ADC\_HW\_TRIG\_FALLING\_

**Link time** –

**Link time** –

**Description** Reload value of the ADC module embedded timer (only if supported by ADC hardware). ImplementationType: Adc\_HwTriggerTimerType

**Link time** –

5

102 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

hardware event.

start the conversion (only if supported by the ADC hardware).

conversion mode.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Adc\_00401] Parameter Name** AdcHwTrigTimer **Parent Container** [AdcGroup](#page-98-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Adc\_00400] Parameter Name** AdcHwTrigSignal **Parent Container** [AdcGroup](#page-98-1)

**Type** EcucEnumerationParamDef

EDGE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: AdcGroupConvMode: Trigger source HW is not available for continuous

ADC\_HW\_TRIG\_BOTH\_EDGES React on both edges of the hardware trigger

ADC\_HW\_TRIG\_RISING\_EDGE React on the rising edge of the hardware trigger

dependency: AdcTriggSrcHw: Valid only if the group is configured to be triggered by a

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

signal (only if supported by the ADC hardware).

React on the falling edge of the hardware trigger signal (only if supported by the ADC hardware).

signal (only if supported by the ADC hardware).

4

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is only available, if notification capability is configured

as soon as the stream buffer is full) or as "ring buffer" (wraps around if the end of the

itself.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: AdcGroupAccessMode: Valid only for streaming access mode.

reached).

The ADC Driver continues the conversion even if the stream buffer is full (number of samples reached) by wrapping around the stream buffer

The ADC Driver stops the conversion as soon as sthe stream buffer is full (number of samples

dependency: AdcTriggSrcHw: Valid only if the group is configured to be triggered by a

**Link time** –

**Link time** –

**Link time** –

available by AdcGrpNotifCapability

stream buffer is reached).

ADC\_STREAM\_BUFFER\_

ADC\_STREAM\_BUFFER\_

**Link time** –

103 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

CIRCULAR

LINEAR

**Description** Configure streaming buffer as "linear buffer" (i.e. the ADC Driver stops the conversion

ImplementationType: Adc\_StreamBufferModeType

hardware event.

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Adc\_00316] Parameter Name** AdcStreamingBufferMode

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00402] Parameter Name** AdcNotification **Parent Container** [AdcGroup](#page-98-1)

**Type** EcucFunctionNameDef

**Description** Callback function for each group

**SWS Item [ECUC\_Adc\_00292] Parameter Name** AdcStreamingNumSamples

**Type** EcucIntegerParamDef

**Description** Number of ADC values to be acquired per channel in streaming access mode.

**Link time** –

ImplementationType: Adc\_GroupDefType

**Link time** –

**Link time** –

**Description** Maps an ADC channel group to zero or multiple ECUC partitions to limit the access to

5

104 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

partitions where the ADC driver is mapped to.

**Multiplicity Configuration Class Pre-compile time** X All Variants

ImplementationType: Adc\_StreamNumSampleType

per channel is processed.

processed.

**Description** Assignment of AdcChannels to a AdcGroups.

Note: in single access mode this parameter assumes value 1, since only one sample

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

this channel group. The ECUC partitions referenced are a subset of the ECUC

dependency: AdcGroupAccessMode: Valid only for streaming access mode. In single access mode this parameter assumes value 1, since only one sample per channel is

**Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** 1 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [AdcGroup](#page-98-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Adc\_00465] Parameter Name** AdcGroupEcucPartitionRef

**Type** Reference to EcucPartition

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00014] Parameter Name** AdcGroupDefinition

**Type** Reference to [AdcChannel](#page-104-0)

4

**Pre-compile time** X All Variants

<span id="page-104-0"></span>hardware capability. The organization of this data structure could contain dependencies to the microcontroller so this is left up to the implementer and its location is left up to the configuration. Note: Since a AdcChannel can be part of several AdcGroups, this container is not realized as a subcontainer of AdcGroup but instead as a subcontainer

converted into digital representation, (in clock cycles) for each channel, if supported by

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** This container contains the channel configuration (parameters) depending on the

**Description** Configuration of conversion time, i.e. the time during which the analogue value is

**Link time** –

**Link time** –

5

105 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

ImplementationType: Adc\_ConversionTimeType

of AdcHwUnit.

hardware.

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Scope / Dependency** scope: ECU

**Container Name** AdcChannel **Parent Container** [AdcHwUnit](#page-109-2)

**SWS Item [ECUC\_Adc\_00268]**

**SWS Item [ECUC\_Adc\_00011] Parameter Name** AdcChannelConvTime

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [AdcChannel](#page-104-0)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [AdcChannel](#page-104-0)

**Multiplicity** 0..1

**SWS Item [ECUC\_Adc\_00455] Parameter Name** AdcChannelHighLimit

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** High limit - used for limit checking.

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines the assignment of the channel to the physical ADC hardware channel. ImplementationType: Adc\_ChannelType

**Link time** –

**Description** Enables or disables limit checking for an ADC channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: AdcEnableLimitCheck: not available if limit checking is not globally enabled. AdcChannelLimitCheck: not available if channel specific limit check is not enabled. AdcChannelLowLimit: has to be greater or equal than AdcChannelLowLimit.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

106 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1024 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [AdcChannel](#page-104-0)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00453] Parameter Name** AdcChannelLimitCheck

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Adc\_00392] Parameter Name** AdcChannelId **Parent Container** [AdcChannel](#page-104-0)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: AdcEnableLimitCheck: not available if limit checking is not globally enabled. AdcChannelLimitCheck: not available if channel specific limit check is not enabled. AdcChannelHighLimit: has to be less or equal than AdcChannelHighLimit.

related to the boarders defined with AdcChannelLowLimit and AdcChannelHighLimit.

ADC\_RANGE\_ALWAYS Complete range - independent from channel limit settings. ADC\_RANGE\_BETWEEN Range between low limit and high limit - high limit value included. ADC\_RANGE\_NOT\_BETWEEN Range above high limit or below low limit - low

ADC\_RANGE\_UNDER\_LOW Range below limit - low limit value included.

limit value included.

Range above low limit.

Range below high limit - high limit value included.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** In case of active limit checking: defines which conversion values are taken into account

ADC\_RANGE\_NOT\_OVER\_

ADC\_RANGE\_NOT\_UNDER\_

**Multiplicity Configuration Class Pre-compile time** X All Variants

HIGH

LOW

Implementation Type: Adc\_ChannelRangeSelectType

ADC\_RANGE\_OVER\_HIGH Range above high limit.

5

107 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

dependency: AdcEnableLimitCheck: not available if limit checking is not globaly enabled. AdcGroupDefinition: ADC channels with limit checking feature enabled have to be assigned to ADC groups which consist exactly of one limit checking enabled ADC

**Scope / Dependency** scope: local

**Parent Container** [AdcChannel](#page-104-0)

**Scope / Dependency** scope: local

**Parent Container** [AdcChannel](#page-104-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range**

**SWS Item [ECUC\_Adc\_00456] Parameter Name** AdcChannelRangeSelect

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00454] Parameter Name** AdcChannelLowLimit

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Low limit - used for limit checking.

channel.

4

**Pre-compile time** X All Variants

dependency: AdcEnableLimitCheck: not available if limit checking is not globally enabled. AdcChannelLimitCheck: not available if channel specific limit check is not

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** Upper reference voltage source for each channel. Enumeration literals are defined

**Link time** –

**Link time** –

**Description** Lower reference voltage source for each channel. Enumeration literals are defined

**Link time** –

**Link time** –

108 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

enabled.

vendor specific.

vendor specific.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [AdcChannel](#page-104-0)

**Scope / Dependency** scope: local

**Parent Container** [AdcChannel](#page-104-0)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00023] Parameter Name** AdcChannelRefVoltsrcLow

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Range** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00089] Parameter Name** AdcChannelRefVoltsrcHigh

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Adc\_00019] Parameter Name** AdcChannelResolution

**Description** Channel resolution in bits.

**Type** EcucIntegerParamDef

ImplementationType: Adc\_ResolutionType

**Link time** –

**Link time** –

**Description** Configuration of sampling time, i.e. the time during which the value is sampled, (in

ImplementationType: Adc\_SamplingTimeType

**Link time** –

**Link time** –

reference one or several of these ECUC partitions as well.c*()*

**[SWS\_Adc\_CONSTR\_00004]** dIf AdcEcucPartitionRef references one or more ECUC partitions, AdcGroupEcucPartitionRef shall have a multiplicity of greater than zero and

109 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

clock cycles) for each channel, if supported by hardware.

than the maximum resolution.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: AdcMaxChannelResolution: The actual resolution has to be less or equal

**Parent Container** [AdcChannel](#page-104-0)

**Multiplicity** 0..1

**Range** 1 .. 63 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [AdcChannel](#page-104-0)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Adc\_00290] Parameter Name** AdcChannelSampTime

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-109-1"></span>**[SWS\_Adc\_00098]** d(refers to ADC396): All channels of a group share the same group configuration (channel can have different channel specific configurations).c*[\(SRS\\_-](#page-15-1)*

**Description** This container contains the Driver configuration (parameters) depending on grouping of

**Description** The ADC module specific clock input for the conversion unit can statically be

**Link time** –

**Link time** –

**Description** Description: Numeric ID of the HW Unit. This symbolic name allows accessing Hw Unit data. Enumeration literals are defined vendor specific.

**Link time** –

110 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

literals are defined vendor specific.

Module Definition.

<span id="page-109-2"></span>channels This container could contain HW specific parameters which are not defined in the Standardized Module Definition. They must be added in the Vendor Specific

configured to select different clock sources if provided by hardware. Enumeration

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

*[Adc\\_12447\)](#page-15-1)*

<span id="page-109-0"></span>**10.2.6 AdcHwUnit**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00389] Parameter Name** AdcHwUnitId **Parent Container** [AdcHwUnit](#page-109-2)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Adc\_00242]**

**SWS Item [ECUC\_Adc\_00087] Parameter Name** AdcClockSource **Parent Container** [AdcHwUnit](#page-109-2)

**Type** EcucEnumerationParamDef

**Container Name** AdcHwUnit **Parent Container** [AdcConfigSet](#page-97-1)

**SWS Item [ECUC\_Adc\_00088]**

**Type** EcucIntegerParamDef

**Description** Optional ADC module specific clock prescale factor, if supported by hardware. ImplementationType: Adc\_PrescaleType

**Link time** –

**Link time** –

[AdcChannel](#page-104-0) 1..\* This container contains the channel configuration (parameters)

HwUnit. [AdcGroup](#page-98-1) 1..\* This container contains the Group configuration (parameters).

**[SWS\_Adc\_00138]** d(refers to ADC242): The ADC Driver shall support one or several ADC HW Units of the same type. The selection of ADC HW Unit shall be done by the

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-110-2"></span>5

111 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

depending on the hardware capability. The organization of this data structure could contain dependencies to the microcontroller so this is left up to the implementer and its location is left up to the configuration. Note: Since a AdcChannel can be part of several AdcGroups, this container is not realized as a

subcontainer of AdcGroup but instead as a subcontainer of Adc

**Parameter Name** AdcPrescale **Parent Container** [AdcHwUnit](#page-109-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

configuration container AdcHwUnit.c*()*

<span id="page-110-0"></span>**10.3 Published Information**

<span id="page-110-1"></span>**10.3.1 AdcPublishedInformation**

**Parent Container** [Adc](#page-90-4)

**SWS Item [ECUC\_Adc\_00030] Container Name** AdcPublishedInformation

**Container Name Multiplicity Scope / Dependency**

4 **Description** Additional published parameters not covered by "Common" Published Information.

**Description** Information whether the result value of the ADC driver has sign information (true) or not

**Description** Information whether the first channel of an ADC Channel group can be configured

(false) or is fixed (true) to a value determined by the ADC HW Unit.

setting, since they are published information.

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**No Included Containers**

**Range** 1 .. 63 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Adc\_00410] Parameter Name** AdcChannelValueSigned **Parent Container** [AdcPublishedInformation](#page-110-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Adc\_00411] Parameter Name** AdcGroupFirstChannelFixed **Parent Container** [AdcPublishedInformation](#page-110-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Adc\_00412] Parameter Name** AdcMaxChannelResolution **Parent Container** [AdcPublishedInformation](#page-110-2)

**Type** EcucIntegerParamDef

rules.

**Value Configuration Class Published Information** X All Variants

**Value Configuration Class Published Information** X All Variants

**Description** Maximum Channel resolution in bits (does not specify accuracy).

**Value Configuration Class Published Information** X All Variants

112 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

Note that these parameters have "PUBLISHED-INFORMATION" configuration class

(false). If the result shall be interpreted as signed value it shall apply to C-language

<span id="page-112-0"></span>**10.4 Configuration of symbolic names**

<span id="page-112-1"></span>**[SWS\_Adc\_00099]** dThe symbolic names of ADC channels and ADC channel groups for use by the upper layer shall be defined by the configurator.They are to be defined

113 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver

in the modules configuration header file.c*[\(SRS\\_Adc\\_12307,](#page-15-14) [SRS\\_Adc\\_12447\)](#page-15-1)*

<span id="page-113-0"></span>**A Not applicable requirements**

*[SPAL\\_12092,](#page-19-18) [SRS\\_SPAL\\_12265\)](#page-20-7)*

<span id="page-113-1"></span>**[SWS\_Adc\_NA\_00460]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00344,](#page-17-4) [SRS\\_BSW\\_00167,](#page-16-5) [SRS\\_BSW\\_00170,](#page-17-5) [SRS\\_BSW\\_00398,](#page-18-6) [SRS\\_BSW\\_00375,](#page-18-7) [SRS\\_BSW\\_00416,](#page-18-8) [SRS\\_BSW\\_00168,](#page-16-6) [SRS\\_BSW\\_00423,](#page-18-9) [SRS\\_-](#page-18-10) [BSW\\_00424,](#page-18-10) [SRS\\_BSW\\_00425,](#page-19-5) [SRS\\_BSW\\_00426,](#page-19-6) [SRS\\_BSW\\_00427,](#page-19-7) [SRS\\_-](#page-19-8) [BSW\\_00428,](#page-19-8) [SRS\\_BSW\\_00429,](#page-19-9) [SRS\\_BSW\\_00432,](#page-19-10) [SRS\\_BSW\\_00433,](#page-19-11) [SRS\\_-](#page-18-11) [BSW\\_00417,](#page-18-11) [SRS\\_BSW\\_00161,](#page-16-7) [SRS\\_BSW\\_00162,](#page-16-8) [SRS\\_BSW\\_00005,](#page-16-9) [SRS\\_-](#page-16-10) [BSW\\_00164,](#page-16-10) [SRS\\_BSW\\_00325,](#page-17-6) [SRS\\_BSW\\_00342,](#page-17-7) [SRS\\_BSW\\_00343,](#page-17-8) [SRS\\_-](#page-16-11) [BSW\\_00160,](#page-16-11) [SRS\\_BSW\\_00007,](#page-16-12) [SRS\\_BSW\\_00413,](#page-18-12) [SRS\\_BSW\\_00347,](#page-18-13) [SRS\\_-](#page-17-9) [BSW\\_00307,](#page-17-9) [SRS\\_BSW\\_00373,](#page-18-14) [SRS\\_BSW\\_00301,](#page-17-10) [SRS\\_BSW\\_00302,](#page-17-11) [SRS\\_-](#page-17-12) [BSW\\_00328,](#page-17-12) [SRS\\_BSW\\_00312,](#page-17-13) [SRS\\_BSW\\_00006,](#page-16-13) [SRS\\_BSW\\_00357,](#page-18-15) [SRS\\_-](#page-17-14) [BSW\\_00306,](#page-17-14) [SRS\\_BSW\\_00308,](#page-17-15) [SRS\\_BSW\\_00330,](#page-17-16) [SRS\\_BSW\\_00009,](#page-16-14) [SRS\\_-](#page-16-15) [BSW\\_00010,](#page-16-15) [SRS\\_BSW\\_00341,](#page-17-17) [SRS\\_BSW\\_00334,](#page-17-18) [SRS\\_SPAL\\_12267,](#page-20-4) [SRS\\_-](#page-20-5) [SPAL\\_12463,](#page-20-5) [SRS\\_SPAL\\_12068,](#page-19-12) [SRS\\_SPAL\\_12069,](#page-19-13) [SRS\\_SPAL\\_12169,](#page-20-6) [SRS\\_-](#page-19-14) [SPAL\\_12064,](#page-19-14) [SRS\\_SPAL\\_12067,](#page-19-15) [SRS\\_SPAL\\_12077,](#page-19-16) [SRS\\_SPAL\\_12078,](#page-19-17) [SRS\\_-](#page-19-18)*

114 of 114 Document ID 010: AUTOSAR\_SWS\_ADCDriver