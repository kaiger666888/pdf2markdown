**Document Title** Specification of ICU Driver

**Document Change History**

• Editorial Changes

• No content changes

structure.

definitions"

published

5

1 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

• Header File Cleanup

9.4

• Changed [SWS\_Icu\_00380] to

• Removed "7.y Error Detection"

• Moved [SWS\_Icu\_00022] to new requirement number in "8.3 Function

• Incorporation of validation results

• MCAL Multicore Distribution (Draft)

• Changed Document Status from Final to

• Clean up of [Icu\\_ConfigType](#page-22-0) related requirements regarding the data

• Correct sequence diagrams in chapter

• Error table cleanup in Error classification

[SWS\_Icu\_NA\_00380]

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-11-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 23

• Removed [SWS\_Icu\_00116] and

non applicable requirements

• Renamed "default error" to "development error"

• Added [SRS\_BSW\_00450] to the list of

• [\[SWS\\_Icu\\_00201\]](#page-41-0): Icu\_StartTimestamp:

BufferPtr changed to Parameters (OUT)

• Changed [ICU\\_E\\_NOT\\_STARTED](#page-19-0) from development error to runtime error

• Removed chapter "10.2.1 Variants"

• Removed config parameter IcuIndex ([ECUC\_Icu\_00221]) from IcuGeneral section 10.2.3 and in figure of section

• Requirement ID [SWS\_Icu\_00383] given

"EcuM\_WakeupSourceType shal be imported from EcuM\_Types.h"

• DET renamed from "Development Error

[SWS\_Icu\_00048] removed from the

Tracer" to "Default Error Tracer"

• All references to obsolete

• Changed upper multiplicity of the ICU\_EcuModuleDef to 1 in fugure of

Parameter (IN): Icu\_ValueType\*

[SWS\_Icu\_00190]

type

• Editorial Changes

section 10.2.2

to additional test

• Removed requirement [SWS\_Icu\_00346]

• Editorial changes

• Editorial changes

document

5

2 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

10.2.3

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

• IcuChannelId: postBuildVariantValue set

ICU\_E\_PARAM\_BUFFER\_PTR removed

• ICU00354 - Check for a valid notification

• ICU078 - Removed the sentence "This is done by the hardware." from the note

• ICU295 - Removed ICU\_ACTIVE\_TIME from the range of enumeration [Icu\\_-](#page-26-0) [SignalMeasurementPropertyType](#page-26-0)

• Removed chapter(s) on change

• Reworked according to the new

from ECU/Module to local

SWS\_BSWGeneral

• Corrected Type errors

• Configuration parameters 'IcuEdgeDetectApi' and

• Legal disclaimer revised

added.

added

corrected

• Modified the scope of the parameters

• Changed MemMap.h to Icu\_MemMap.h

• Updated description of [Icu\\_IndexType](#page-24-0)

'IcuWakeupFunctionalityApi' has been

• Definition of 'duty cycle' has been

• Corrected values of the parameter

'Icu\_SignalMeasurementPropertyType'

• Services 'Icu\_DisableEdgeDetection' and 'Icu\_EnableEdgeDetection' were

• SWS IDs with respect to NULL\_PTR check for [Icu\\_Init](#page-27-0) removed

• [ICU\\_E\\_PARAM\\_POINTER](#page-19-1) and

from Error classification

interval rephrased

• Editorial changes

documentation

4

to false

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

5

3 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

• The code file structure of the module

• The flow charts related to the ECU

• SWS document of the ECU State

• Small layout adaptations made

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Added the following services

**–** [Icu\\_StartTimestamp](#page-41-1) **–** [Icu\\_StopTimestamp](#page-43-0)

**–** [Icu\\_ResetEdgeCount](#page-45-0) **–** [Icu\\_EnableEdgeCount](#page-47-0) **–** [Icu\\_DisableEdgeCount](#page-50-0) **–** [Icu\\_GetEdgeNumbers](#page-52-0) **–** [Icu\\_GetTimeElapsed](#page-55-0)

**–** [Icu\\_GetTimestampIndex](#page-44-0)

**–** [Icu\\_GetDutyCycleValues](#page-57-0)

**–** [Icu\\_GetVersionInfo](#page-59-0)

• Release notes added

• Document meta information extended

• Default start edge is now used for edge

• Enable and Disable Notification can now be used for Timestamp functionality

• Edge detection functionality is now pre complie time configurable On/Off

**–** [Icu\\_SetActivationCondition](#page-36-0)

• The following requirements were added: [\[SWS\\_Icu\\_00088\]](#page-18-0), [\[SWS\\_Icu\\_00220\]](#page-29-0), [\[SWS\\_Icu\\_00221\]](#page-30-0), [\[SWS\\_Icu\\_00228\]](#page-62-0),

was completely reworked

[\[SWS\\_Icu\\_00229\]](#page-62-1)

Manager

configuration

Wake-Up moved to the

4

Administration

Administration

Administration

5

4 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

4

Administration • Initial Release

5 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-17-0) 18

[7.1 General behavior](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Background & Rationale](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 Requirements](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 Time Unit Ticks](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3.1 Background & Rationale](#page-18-2) . . . . . . . . . . . . . . . . 19 [7.1.3.2 Requirements](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . 19

[7.2 Error Classification](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Development Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Runtime Errors](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.3 Production Errors](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.4 Extended Production Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . 21

[8 API specification](#page-21-0) 22

7 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

[8.1 Imported types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2 Type definitions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.1 Icu\\_ModeType](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.2 Icu\\_ChannelType](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.3 Icu\\_InputStateType](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.4 Icu\\_ConfigType](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.5 Icu\\_ActivationType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.6 Icu\\_ValueType](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.7 Icu\\_DutyCycleType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.8 Icu\\_IndexType](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Module DET \(Default Error Tracer\)](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [5.2 Module MCU](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.3 OS \(Operating System\)](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.4 Module PORT](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5 Module EcuM](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[8.2.9 Icu\\_EdgeNumberType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.10 Icu\\_MeasurementModeType](#page-25-1) . . . . . . . . . . . . . . . . . . 26 [8.2.11 Icu\\_SignalMeasurementPropertyType](#page-26-1) . . . . . . . . . . . . . 27 [8.2.12 Icu\\_TimestampBufferType](#page-26-2) . . . . . . . . . . . . . . . . . . . 27 [8.3 Function definitions](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1 Icu\\_Init](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.2 Icu\\_DeInit](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.3 Icu\\_SetMode](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.4 Icu\\_DisableWakeup](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.5 Icu\\_EnableWakeup](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.6 Icu\\_CheckWakeup](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.7 Icu\\_SetActivationCondition](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [8.3.8 Icu\\_DisableNotification](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [8.3.9 Icu\\_EnableNotification](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.10 Icu\\_GetInputState](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.11 Icu\\_StartTimestamp](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.12 Icu\\_StopTimestamp](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.13 Icu\\_GetTimestampIndex](#page-44-1) . . . . . . . . . . . . . . . . . . . . 45 [8.3.14 Icu\\_ResetEdgeCount](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.15 Icu\\_EnableEdgeCount](#page-47-1) . . . . . . . . . . . . . . . . . . . . . 48 [8.3.16 Icu\\_EnableEdgeDetection](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [8.3.17 Icu\\_DisableEdgeDetection](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [8.3.18 Icu\\_DisableEdgeCount](#page-50-1) . . . . . . . . . . . . . . . . . . . . . 51 [8.3.19 Icu\\_GetEdgeNumbers](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.20 Icu\\_StartSignalMeasurement](#page-53-0) . . . . . . . . . . . . . . . . . . 54 [8.3.21 Icu\\_StopSignalMeasurement](#page-54-0) . . . . . . . . . . . . . . . . . . 55 [8.3.22 Icu\\_GetTimeElapsed](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.23 Icu\\_GetDutyCycleValues](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58 [8.3.24 Icu\\_GetVersionInfo](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . 60 8.3.25 [Icu\\_DisableNotificationAsync](#page-60-0) . . . . . . . . . . . . . 61 8.3.26 [Icu\\_EnableNotificationAsync](#page-60-1) . . . . . . . . . . . . . 61

[8.4 Callback notifications](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.5 Scheduled functions](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.6 Expected interfaces](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.6.1 Mandatory Interfaces](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . 62 [8.6.2 Optional Interfaces](#page-61-3) . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.6.3 Configurable interfaces](#page-62-2) . . . . . . . . . . . . . . . . . . . . . 63

[9 Sequence diagrams](#page-65-0) 66

8 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

[9.1 Icu\\_Init](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.2 Icu\\_DeInit](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.3 Check Wakeup Events](#page-65-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.4 Icu\\_SetMode](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [9.5 Icu\\_DisableWakeup](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [9.6 Icu\\_EnableWakeup](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.7 Icu\\_SetActivationCondition](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . 73

[9.8 Icu\\_DisableNotification](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [9.9 Icu\\_EnableNotification](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [9.10 Icu\\_GetInputState](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [9.11 Icu Timestamping](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [9.12 Icu Edge Counting](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [9.13 Icu\\_GetTimeElapsed](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [9.14 Icu\\_GetDutyCycleValues](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [9.15 Icu\\_DisableNotificationAsync](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . 85 [9.16 Icu\\_SignalNotification and Icu\\_GetInputState](#page-85-0) . . . . . . . . . . . . . . 86 [9.17 Icu\\_EnableNotificationAsync](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . 87

[10 Configuration specification](#page-87-0) 88

[A Not applicable requirements](#page-108-0) 109

9 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

[10.1 How to read this chapter](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2 Containers and configuration parameters](#page-87-2) . . . . . . . . . . . . . . . . . 88 [10.2.1 Icu](#page-87-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.2 IcuGeneral](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2.3 IcuOptionalApis](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.4 IcuChannel](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [10.2.5 IcuSignalEdgeDetection](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 [10.3 Published Information](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 108

<span id="page-9-0"></span>**1 Introduction and functional overview**

Basic Software module ICU driver.

The ICU driver provides services for

• Controlling wakeup interrupts

• Periodic signal time measurement

• Signal edge notification

• Edge counting

simple interrupts and also wakeup interrupts.

This specification specifies the functionality, API and configuration of the AUTOSAR

The ICU driver is a module using the input capture unit (ICU) for demodulation of a PWM signal, counting pulses, measuring of frequency and duty cycle, generating

• Edge time stamping, usable for the acquisition of non-periodic signals

10 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

DEM Diagnostic Event Manager [\[2\]](#page-11-4) DET Default Error Tracer [\[3\]](#page-11-5) EcuM ECU State Manager [\[4\]](#page-11-6)

ICU Input Capture Unit (not Intensive Care Unit)

ICU State Logical input state of an ICU Channel.

module that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

Active Time This depends on the starting edge of the signal to be captured.

Enumeration This can be in "C" programming language an enum or a #define.

the configured measurement mode.

It can be ICU\_ACTIVE or ICU\_IDLE. ICU\_ACTIVE Input state of an ICU Channel, an activation edge has been detected.

This shall be done by an upper layer.

Icu\_GetInputState() or Icu\_Init(). Symbolic name for a channel A symbolic name is a substitution of a handle with a name.

configuration structure.

The glossary below includes acronyms and abbreviations relevant to the ICU driver

• Start edge = falling edge => Active Time = Low Time • Start edge = rising edge => Active Time = High Time

ICU Channel Represents a logical ICU entity bound to one input signal and the hardware resources for

ICU\_IDLE Input state of an ICU Channel, no activation edge has been detected since the last call of

Wakeup event A wakeup event is understood as a pattern of edges, which will lead to the wake up of this

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

11 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

• Start edge = both edges => Active Time = High Time (if rising edge occurs initially) • Start edge = both edges => Active Time = Low Time (if falling edge occurs initially)

With this handle each channel and its related properties can be found within the

In "C" programming language this can be realized e.g. by #defines and enums.

driver. Nevertheless the decision whether a pattern is valid or not isn't done by this driver.

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-5"></span>[3] Specification of Default Error Tracer

<span id="page-11-6"></span>[4] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-11-8"></span>[6] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

AUTOSAR\_CP\_SWS\_PortDriver

AUTOSAR\_CP\_RS\_ICUDriver

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

General], which is also valid for ICU driver.

<span id="page-11-9"></span>[7] Specification of Port Driver

<span id="page-11-10"></span>[8] Requirements on ICU Driver

<span id="page-11-12"></span>[10] General Requirements on SPAL

<span id="page-11-2"></span>**3.2 Related specification**

quired specification for ICU driver.

<span id="page-11-4"></span>[2] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-11-7"></span>[5] General Specification of Basic Software Modules

<span id="page-11-11"></span>[9] General Requirements on Basic Software Modules

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-11-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-12-0"></span>**4 Constraints and assumptions**

<span id="page-12-2"></span>**4.2 Applicability to car domains**

13 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-12-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-13-0"></span>**5 Dependencies to other modules**

The detailed description of the detected errors can be found in chapter [7.2](#page-18-4) and chap-

The ICU driver depends on the system clock, prescaler(s) and PLL. Hence the length

The ICU driver will not take care of setting the registers which configure the global clock, global prescaler(s) and PLL in its Init function. This has to be done by the MCU module. The ICU driver only configures local (ICU peripheral specific) clocks,

The ICU driver uses interrupts and therefore there is a dependency on the OS [\[6\]](#page-11-8) which

The ICU driver will not take care of setting the registers for interrupt association in its Init function. The overall assignment and activation of the interrupt system is done by

The configuration of port pins used for the ICU as inputs is done by the PORT driver [\[7\]](#page-11-9). Hence the PORT driver has to be initialized prior to the use of ICU functions. Otherwise

**[SWS\_Icu\_00244]** dThe ICU driver will do the reporting of wakeup interrupts to the

14 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

configures the interrupt sources. It will provide the call-back functions only.

of an ICU timer tick depends on the clock settings made in the module MCU.

<span id="page-13-1"></span>**5.1 Module DET (Default Error Tracer)**

ter [8.](#page-21-0)

<span id="page-13-2"></span>**5.2 Module MCU**

prescalers and so on.

the Operating System.

<span id="page-13-4"></span>**5.4 Module PORT**

<span id="page-13-5"></span>**5.5 Module EcuM**

EcuM.c

<span id="page-13-3"></span>**5.3 OS (Operating System)**

ICU functions will exhibit undefined behaviour.

<span id="page-14-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[8\]](#page-11-10), [\[9\]](#page-11-11), [\[10\]](#page-11-12) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Icu\\_00006\]](#page-27-2)

[\[SWS\\_Icu\\_00404\]](#page-59-2)

[\[SWS\\_Icu\\_00037\]](#page-30-4)

[\[SWS\\_Icu\\_00006\]](#page-27-2)

[\[SWS\\_Icu\\_00187\]](#page-63-0)

[\[SWS\\_Icu\\_00049\]](#page-40-2)

[\[SWS\\_Icu\\_00131\]](#page-107-1)

[\[SWS\\_Icu\\_00006\]](#page-27-2)

[\[SWS\\_Icu\\_00006\]](#page-27-2)

[\[SWS\\_Icu\\_00387\]](#page-33-3) [\[SWS\\_Icu\\_00388\]](#page-34-1) [\[SWS\\_Icu\\_00389\]](#page-37-2) [\[SWS\\_Icu\\_00390\]](#page-38-1) [\[SWS\\_Icu\\_00391\]](#page-40-1) [\[SWS\\_Icu\\_00392\]](#page-43-3) [\[SWS\\_Icu\\_00393\]](#page-44-2) [\[SWS\\_Icu\\_00394\]](#page-45-3) [\[SWS\\_Icu\\_00395\]](#page-46-1) [\[SWS\\_Icu\\_00396\]](#page-48-2) [\[SWS\\_Icu\\_00397\]](#page-49-1) [\[SWS\\_Icu\\_00398\]](#page-50-2) [\[SWS\\_Icu\\_00399\]](#page-51-1) [\[SWS\\_Icu\\_00400\]](#page-53-1) [\[SWS\\_Icu\\_00401\]](#page-54-1) [\[SWS\\_Icu\\_00402\]](#page-55-2) [\[SWS\\_Icu\\_00403\]](#page-57-2) [\[SWS\\_Icu\\_00404\]](#page-59-2)

[\[SWS\\_Icu\\_00092\]](#page-30-2) [\[SWS\\_Icu\\_00095\]](#page-31-0) [\[SWS\\_Icu\\_00096\]](#page-33-1) [\[SWS\\_Icu\\_00097\]](#page-34-0) [\[SWS\\_Icu\\_00098\]](#page-42-0) [\[SWS\\_Icu\\_00099\]](#page-43-2) [\[SWS\\_Icu\\_00100\]](#page-45-2) [\[SWS\\_Icu\\_00101\]](#page-46-0) [\[SWS\\_Icu\\_00102\]](#page-48-1) [\[SWS\\_Icu\\_00103\]](#page-51-0) [\[SWS\\_Icu\\_00104\]](#page-52-2) [\[SWS\\_Icu\\_00105\]](#page-56-0) [\[SWS\\_Icu\\_00106\]](#page-58-0) [\[SWS\\_Icu\\_00122\]](#page-40-0)

[\[SWS\\_Icu\\_00024\]](#page-33-2) [\[SWS\\_Icu\\_00043\]](#page-37-1) [\[SWS\\_Icu\\_00125\]](#page-31-1) [\[SWS\\_Icu\\_00385\]](#page-30-3) [\[SWS\\_Icu\\_00386\]](#page-32-1) [\[SWS\\_Icu\\_00387\]](#page-33-3) [\[SWS\\_Icu\\_00388\]](#page-34-1) [\[SWS\\_Icu\\_00389\]](#page-37-2) [\[SWS\\_Icu\\_00390\]](#page-38-1) [\[SWS\\_Icu\\_00391\]](#page-40-1) [\[SWS\\_Icu\\_00392\]](#page-43-3) [\[SWS\\_Icu\\_00393\]](#page-44-2) [\[SWS\\_Icu\\_00394\]](#page-45-3) [\[SWS\\_Icu\\_00395\]](#page-46-1) [\[SWS\\_Icu\\_00396\]](#page-48-2) [\[SWS\\_Icu\\_00397\]](#page-49-1) [\[SWS\\_Icu\\_00398\]](#page-50-2) [\[SWS\\_Icu\\_00399\]](#page-51-1) [\[SWS\\_Icu\\_00400\]](#page-53-1) [\[SWS\\_Icu\\_00401\]](#page-54-1) [\[SWS\\_Icu\\_00402\]](#page-55-2) [\[SWS\\_Icu\\_00403\]](#page-57-2)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

component that is not required in the ECU shall be configurable at

Modules shall check passed API

Modules shall not return specific development error codes via the API

specifications shall specify at least in the description which other modules

<span id="page-14-8"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Icu\\_00385\]](#page-30-3) [\[SWS\\_Icu\\_00386\]](#page-32-1)

5

15 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

parameters for validity

<span id="page-14-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-6"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-14-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-5"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-14-1"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-14-10"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

they require

<span id="page-14-3"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

post-build configuration

<span id="page-14-9"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-14-11"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-14-2"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

pre-compile-time

[\[SWS\\_Icu\\_00055\]](#page-62-3) [\[SWS\\_Icu\\_00063\]](#page-41-3) [\[SWS\\_Icu\\_00090\]](#page-36-2) [\[SWS\\_Icu\\_00092\]](#page-30-2) [\[SWS\\_Icu\\_00095\]](#page-31-0) [\[SWS\\_Icu\\_00096\]](#page-33-1) [\[SWS\\_Icu\\_00097\]](#page-34-0) [\[SWS\\_Icu\\_00099\]](#page-43-2) [\[SWS\\_Icu\\_00100\]](#page-45-2) [\[SWS\\_Icu\\_00101\]](#page-46-0) [\[SWS\\_Icu\\_00102\]](#page-48-1) [\[SWS\\_Icu\\_00103\]](#page-51-0) [\[SWS\\_Icu\\_00104\]](#page-52-2) [\[SWS\\_Icu\\_00105\]](#page-56-0) [\[SWS\\_Icu\\_00106\]](#page-58-0) [\[SWS\\_Icu\\_00122\]](#page-40-0)

[\[SWS\\_Icu\\_00009\]](#page-37-3) [\[SWS\\_Icu\\_00010\]](#page-38-2) [\[SWS\\_Icu\\_00042\]](#page-63-1) [\[SWS\\_Icu\\_00044\]](#page-63-2)

[\[SWS\\_Icu\\_00030\]](#page-39-1) [\[SWS\\_Icu\\_00031\]](#page-39-2)

[\[SWS\\_Icu\\_00040\]](#page-28-0) [\[SWS\\_Icu\\_00061\]](#page-28-1)

[\[SWS\\_Icu\\_00013\]](#page-32-2) [\[SWS\\_Icu\\_00014\]](#page-34-2)

[\[SWS\\_Icu\\_00063\]](#page-41-3) [\[SWS\\_Icu\\_00066\]](#page-42-1)

[\[SWS\\_Icu\\_00021\]](#page-63-3)

[\[SWS\\_Icu\\_00008\]](#page-31-2)

[\[SWS\\_Icu\\_00032\]](#page-40-3)

[\[SWS\\_Icu\\_00088\]](#page-18-0)

[\[SWS\\_Icu\\_00036\]](#page-29-2)

[\[SWS\\_Icu\\_00067\]](#page-43-4)

[\[SWS\\_Icu\\_00078\]](#page-47-2)

[\[SWS\\_Icu\\_00079\]](#page-51-2)

[\[SWS\\_Icu\\_00080\]](#page-52-3)

[\[SWS\\_Icu\\_00082\]](#page-56-1)

[\[SWS\\_Icu\\_00084\]](#page-58-1)

[\[SWS\\_Icu\\_00063\]](#page-41-3)

[\[SWS\\_Icu\\_00074\]](#page-47-4)

[\[SWS\\_Icu\\_00081\]](#page-56-2)

[\[SWS\\_Icu\\_00072\]](#page-46-2) [\[SWS\\_Icu\\_00073\]](#page-47-3)

4

**Requirement Description Satisfied by**

disable the notification for an ICU

notification for an ICU Channel at the

synchronous service that returns the

for enabling / disabling the wake-up capability of single ICU channels

that could be measured shall be

functionality to deinitialize ICU channels to their power on reset state

asynchronous service for starting the timestamp measurement on an ICU

synchronous service for canceling the timestamp measurement on an

each ICU Channel shall be provided

functionality to capture timer values on configurable edges to an external

each ICU Channel shall be provided

5

16 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

ICU Channel shall be provided

available on an ICU channel

channel shall be disabled

<span id="page-15-3"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values

<span id="page-15-6"></span>**[SRS\_Icu\_12305]** The ICU driver shall allow to enable/

<span id="page-15-4"></span>**[SRS\_Icu\_12370]** The ICU driver shall provide a service

<span id="page-15-1"></span>**[SRS\_Icu\_12407]** After initialization of the ICU driver all

<span id="page-15-5"></span>**[SRS\_Icu\_12408]** The ICU driver shall provide a service

<span id="page-15-0"></span>**[SRS\_Icu\_12425]** For each ICU Channel the 'property'

<span id="page-15-2"></span>**[SRS\_Icu\_12429]** The ICU Driver shall provide the

<span id="page-15-8"></span>**[SRS\_Icu\_12430]** The ICU driver shall provide an

<span id="page-15-10"></span>**[SRS\_Icu\_12431]** The ICU driver shall provide a

<span id="page-15-12"></span>**[SRS\_Icu\_12432]** Edge counting service shall be

<span id="page-15-13"></span>**[SRS\_Icu\_12433]** Edge counting service on a ICU

<span id="page-15-14"></span>**[SRS\_Icu\_12434]** Edge counting read service shall be available

<span id="page-15-16"></span>**[SRS\_Icu\_12435]** The elapsed Signal High Time for

<span id="page-15-9"></span>**[SRS\_Icu\_12438]** The ICU driver shall provide the

buffer

<span id="page-15-15"></span>**[SRS\_Icu\_12442]** The elapsed Signal Low Time for

<span id="page-15-11"></span>**[SRS\_Icu\_12439]** Edges of a signal shall be counted by the ICU

<span id="page-15-17"></span>**[SRS\_Icu\_12436]** The High time and Period Time of an

channel

ICU channel

configurable

<span id="page-15-18"></span>**[SRS\_Icu\_12369]** The ICU driver shall provide

<span id="page-15-7"></span>**[SRS\_Icu\_12371]** The ICU driver shall provide a

channel at runtime

configured signal edge

status of the ICU input

for selecting the sleep mode

notifications shall be disabled

4

[\[SWS\\_Icu\\_00083\]](#page-56-3)

[\[SWS\\_Icu\\_00215\]](#page-64-0)

[\[SWS\\_Icu\\_00071\]](#page-44-3)

[\[SWS\\_Icu\\_00065\]](#page-41-4)

[\[SWS\\_Icu\\_00072\]](#page-46-2)

[\[SWS\\_Icu\\_00018\]](#page-62-4)

[\[SWS\\_Icu\\_00133\]](#page-31-3)

[\[SWS\\_Icu\\_00012\]](#page-18-5)

[\[SWS\\_Icu\\_00057\]](#page-62-6)

[\[SWS\\_Icu\\_00063\]](#page-41-3)

[\[SWS\\_Icu\\_00054\]](#page-28-3)

[\[SWS\\_Icu\\_00119\]](#page-62-7)

[\[SWS\\_Icu\\_00008\]](#page-31-2)

[\[SWS\\_Icu\\_00108\]](#page-42-2)

[\[SWS\\_Icu\\_00021\]](#page-63-3) [\[SWS\\_Icu\\_00030\]](#page-39-1)

[\[SWS\\_Icu\\_00006\]](#page-27-2) [\[SWS\\_Icu\\_00040\]](#page-28-0) [\[SWS\\_Icu\\_00060\]](#page-28-2) [\[SWS\\_Icu\\_00061\]](#page-28-1)

[\[SWS\\_Icu\\_00063\]](#page-41-3) [\[SWS\\_Icu\\_00081\]](#page-56-2) [\[SWS\\_Icu\\_00082\]](#page-56-1) [\[SWS\\_Icu\\_00083\]](#page-56-3)

[\[SWS\\_Icu\\_00008\]](#page-31-2) [\[SWS\\_Icu\\_00011\]](#page-17-4)

[\[SWS\\_Icu\\_00055\]](#page-62-3) [\[SWS\\_Icu\\_00056\]](#page-62-5)

[\[SWS\\_Icu\\_00036\]](#page-29-2) [\[SWS\\_Icu\\_00037\]](#page-30-4)

[\[SWS\\_Icu\\_00049\]](#page-40-2) [\[SWS\\_Icu\\_00107\]](#page-45-4)

[\[SWS\\_Icu\\_00006\]](#page-27-2) [\[SWS\\_Icu\\_00051\]](#page-27-3) [\[SWS\\_Icu\\_00052\]](#page-27-4) [\[SWS\\_Icu\\_00053\]](#page-28-4) [\[SWS\\_Icu\\_00128\]](#page-28-5) [\[SWS\\_Icu\\_00129\]](#page-28-6)

**Requirement Description Satisfied by**

Channel shall be provided

timestamps are acquired

be provided by ICU

drivers and handlers

interface for initialization

selected operation mode

the configured resources

the wake-up reason

notification if the number of requested

the driver shall stop capturing timer values, when the end of the buffer is

of an ICU channel shall be available

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

if the change of the operation mode leads to degradation of running

wake-up conditions depending on the

from a wake-up interrupt shall report

capabilities shall use application

resetting the interrupt flags and calling the according notification

interface for de-initialization

different operation modes shall provide a service for mode selection

specific behavior after a development

of controller registers shall apply to all

**Table 6.1: Requirements Tracing**

17 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-16-14"></span>**[SRS\_Icu\_12443]** The elapsed Period Time for an ICU

<span id="page-16-12"></span>**[SRS\_Icu\_12453]** The Timestamp index service shall

<span id="page-16-11"></span>**[SRS\_Icu\_12456]** If linear buffer handling is configured,

reached

<span id="page-16-13"></span>**[SRS\_Icu\_13100]** Reseting the value of counted edges

<span id="page-16-7"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-16-17"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

mechanism

<span id="page-16-1"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-16-9"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-16-6"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

<span id="page-16-0"></span>**[SRS\_SPAL\_12067]** All driver modules shall set their

<span id="page-16-15"></span>**[SRS\_SPAL\_12069]** All drivers of the SPAL that wake up

<span id="page-16-10"></span>**[SRS\_SPAL\_12075]** All drivers with random streaming

buffers

<span id="page-16-3"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

function

<span id="page-16-4"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

error detection

driver implementations

<span id="page-16-2"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-16-5"></span>**[SRS\_SPAL\_12169]** All driver modules that provide

<span id="page-16-8"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

<span id="page-16-16"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

<span id="page-16-18"></span>**[SRS\_Icu\_12444]** The ICU driver shall provide a

<span id="page-17-0"></span>**7 Functional specification**

To ensure data consistency re-entrant code shall be provided.

**[SWS\_Icu\_00050]** dThe Icu module functions for different channel numbers shall be

**[SWS\_Icu\_00149]** dThe Icu module's environment shall check the integrity if several calls for the same ICU channel are used during runtime in different tasks or ISRs.c

**[SWS\_Icu\_00150]** dThe Icu module shall not check the integrity if several calls for the

dIn ICU\_MODE\_NORMAL mode all notifications are available as configured by service

**[SWS\_Icu\_00259]** dIn ICU\_MODE\_NORMAL mode all notifications are available as selected by the [Icu\\_DisableNotification](#page-37-4) and [Icu\\_EnableNotification](#page-38-3) ser-

18 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

same ICU channel are used during runtime in different tasks or ISRs.c

**[SWS\_Icu\_00258]** dThe Icu module has 2 modes:

[Icu\\_SetActivationCondition](#page-36-0) or IcuDefaultStartEdge.c

<span id="page-17-1"></span>**7.1 General behavior**

<span id="page-17-3"></span>**7.1.2 Requirements**

re-entrant, except for:

• [Icu\\_DeInit](#page-29-3)

• [Icu\\_SetMode](#page-30-5)

• [Icu\\_GetVersionInfo](#page-59-0)

• ICU\_MODE\_NORMAL

• ICU\_MODE\_SLEEP

*Upstream requirements:* [SRS\\_SPAL\\_12067](#page-16-0)

vices before or after the call of [Icu\\_SetMode](#page-30-5).c

<span id="page-17-4"></span>**[SWS\_Icu\_00011]**

• [Icu\\_Init](#page-27-0)

c

c

<span id="page-17-2"></span>**7.1.1 Background & Rationale**

<span id="page-18-5"></span>**[SWS\_Icu\_00012]**

<span id="page-18-0"></span>**[SWS\_Icu\_00088]**

edge the period starts.c

<span id="page-18-1"></span>**7.1.3 Time Unit Ticks**

<span id="page-18-3"></span>**7.1.3.2 Requirements**

<span id="page-18-4"></span>**7.2 Error Classification**

c

*Upstream requirements:* [SRS\\_SPAL\\_12067](#page-16-0)

are not disabled via service [Icu\\_DisableWakeup](#page-32-3)c

(e.g. idle, halt) of the MCU if the event occurs.c

*Upstream requirements:* [SRS\\_Icu\\_12425](#page-15-0)

<span id="page-18-2"></span>**7.1.3.1 Background & Rationale**

other modules it is not possible to calculate such times.

dIn ICU\_MODE\_SLEEP mode only those wakeup events are available which are configured as wakeup capable, enabled via [Icu\\_EnableWakeup](#page-33-4) after [Icu\\_Init](#page-27-0) and which

**[SWS\_Icu\_00260]** dIn ICU\_MODE\_SLEEP mode all other interrupts handled by this module are disabled and must not lead to an exit from the reduced power mode state

dThe module Icu shall allow the configuration per channel of the definition on which

To get times out of register values it is necessary to know the oscillator frequency, prescalers and so on. Since these settings are made in the MCU module and/or in

Section "Error Handling" of the document [\[5\]](#page-11-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it

19 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Hence the conversions between time and ticks shall be part of an upper layer.

All time units used within the API services of the ICU driver are unit ticks.

**[SWS\_Icu\_00261]** dAll channels are stopped except those channels

• which were explicitly enabled by the call of [Icu\\_EnableWakeup](#page-33-4).

• which have been configured as wakeup capable and

constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* API IS called with invalid pointer. ICU\_E\_PARAM\_POINTER 0x0A

Init function failed. ICU\_E\_INIT\_FAILED 0x0D API service used with an invalid buffer size. ICU\_E\_PARAM\_BUFFER\_SIZE 0x0E

API service used without module initialization. ICU\_E\_UNINIT 0x14

**[SWS\_Icu\_91004] Definiton of runtime errors in module Icu** d

*Type of error Related error code Error value*

20 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-19-7"></span><span id="page-19-1"></span>ICU\_E\_PARAM\_CHANNEL 0x0B

<span id="page-19-8"></span>ICU\_E\_PARAM\_ACTIVATION 0x0C

<span id="page-19-10"></span><span id="page-19-6"></span><span id="page-19-5"></span>ICU\_E\_PARAM\_MODE 0x0F

ICU\_E\_BUSY\_OPERATION 0x16

<span id="page-19-4"></span>ICU\_E\_ALREADY\_INITIALIZED 0x17

<span id="page-19-9"></span>ICU\_E\_PARAM\_NOTIFY\_INTERVAL 0x18

<span id="page-19-11"></span>ICU\_E\_PARAM\_VINFO 0x19

<span id="page-19-0"></span>ICU\_E\_NOT\_STARTED 0x15

**[SWS\_Icu\_00382] Definiton of development errors in module Icu** d

BSW modules.

of the calling API.

activation.

mode.

operation.

Interval < 1)

c

c

the respective subsections below.

API service used with an invalid channel identifier or channel was not configured for the functionality

API service used with an invalid or not feasible

API service Icu\_SetMode used with an invalid

API service Icu\_SetMode is called while a running

API Icu\_Init service is called and when the ICU driver and the Hardware are already initialized.

API Icu\_StartTimeStamp is called and the parameter NotifyInterval is invalid (e.g."0", Notify

API Icu\_GetVersionInfo is called and the parameter versioninfo is is invalid ( e.g. NULL )

<span id="page-19-3"></span>**7.2.2 Runtime Errors**

API service Icu\_StopTimestamp called on a channel which was not started or already stopped

<span id="page-19-2"></span>**7.2.1 Development Errors**

<span id="page-20-0"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-20-1"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

21 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-21-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

**[SWS\_Icu\_00276] Definition of imported datatypes of module Icu** d

Std\_Types.h Std\_VersionInfoType

*Description* Allow enabling / disabling of all interrupts which are not required for the ECU wakeup.

22 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-21-5"></span><span id="page-21-4"></span>ICU\_MODE\_NORMAL 0x00 Normal operation, all used interrupts are

ICU\_MODE\_SLEEP 0x01 Reduced power operation. In sleep mode

requests.

enabled according to the notification

only those notifications are available which are configured as wakeup capable.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

EcuM EcuM.h EcuM\_WakeupSourceType

**[SWS\_Icu\_00277] Definition of datatype Icu\_ModeType** d

<span id="page-21-1"></span>**8.1 Imported types**

<span id="page-21-2"></span>**8.2 Type definitions**

*Name* Icu\_ModeType *Kind* Enumeration

<span id="page-21-3"></span>**8.2.1 Icu\_ModeType**

*Available via* Icu.h

c

*Range*

c

not all values may be valid within the type. This type shall be chosen in order to have the most efficient implementation on a specific microcontroller platform.

the last call of Icu\_GetInputState() or Icu\_

<span id="page-22-1"></span>**8.2.2 Icu\_ChannelType**

*Kind* Type *Derived from* uint

*Available via* Icu.h

<span id="page-22-2"></span>**8.2.3 Icu\_InputStateType**

*Name* Icu\_InputStateType *Kind* Enumeration

*Available via* Icu.h

<span id="page-22-3"></span>**8.2.4 Icu\_ConfigType**

*Name* Icu\_ConfigType *Kind* Structure *Elements* --

*Description* Input state of an ICU channel

c

c

<span id="page-22-5"></span>*Name* Icu\_ChannelType

*Description* Numeric identifier of an ICU channel

**[SWS\_Icu\_00278] Definition of datatype Icu\_ChannelType** d

**[SWS\_Icu\_00279] Definition of datatype Icu\_InputStateType** d

**[SWS\_Icu\_00280] Definition of datatype Icu\_ConfigType** d

<span id="page-22-0"></span>*Type* –

*Range* ICU\_ACTIVE 0x00 An activation edge has been detected

5

23 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-22-7"></span><span id="page-22-6"></span><span id="page-22-4"></span>ICU\_IDLE 0x01 No activation edge has been detected since

Init().

*Range* -- – This is implementation specific but

a rising edge occurs on the ICU input signal.

a falling edge occurs on the ICU input signal.

either a rising or falling edge occur on the

4

**[SWS\_Icu\_00287]** dIf in the definition for each Channel within the [Icu\\_ConfigType](#page-22-0) the channel is configured as wakeup capable then the function called for validation of

*Description* This type contains initialization data.

wakeup reason shall be EcuM\_CheckWakeup.c

**[SWS\_Icu\_00289] Definition of datatype Icu\_ActivationType** d

*Description* Definition of the type of activation of an ICU channel.

**[SWS\_Icu\_00290] Definition of datatype Icu\_ValueType** d

*Description* Width of the buffer for timestamp ticks and measured elapsed timeticks.

5

24 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

*Available via* Icu.h

<span id="page-23-0"></span>**8.2.5 Icu\_ActivationType**

*Name* Icu\_ActivationType *Kind* Enumeration

*Available via* Icu.h

<span id="page-23-1"></span>**8.2.6 Icu\_ValueType**

*Kind* Type *Derived from* uint

*Name* Icu\_ValueType

*Range* 0 ... <width of the timer

<span id="page-23-2"></span>register>

c

*Range*

c

*Comment* Hardware and implementation dependent structure. The contents of

<span id="page-23-3"></span>ICU\_RISING\_EDGE 0x00 An appropriate action shall be executed when

ICU\_FALLING\_EDGE 0x01 An appropriate action shall be executed when

ICU\_BOTH\_EDGES 0x02 An appropriate action shall be executed when

ICU input signal.

– Implementation specific. This type

platform.

shall be chosen in order to have the most efficient implementation on a specific microcontroller

the initialization data structure are microcontroller specific.

shall be chosen in order to have the most efficient implementation on a specific microcontroller

platform.

4

*Comment* This shall be the coherent active-time measured on a channel

*Comment* This shall be the coherent period-time measured on a channel

*Range* -- – Implementation specific. This type

*Description* Type, to abstract the return value of the service Icu\_GetTimestampIndex().Since circular buffer

25 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-24-0"></span>handling is supported and Icu\_GetTimestampIndex can return '0' as a legally true value ( not as an error according to ICU107 and ICU135), Icu\_IndexType may be implemented to have values 1..xyz.

**[SWS\_Icu\_00291] Definition of datatype Icu\_DutyCycleType** d

*Type* [Icu\\_ValueType](#page-23-2)

*Type* [Icu\\_ValueType](#page-23-2)

*Description* Type which shall contain the values, needed for calculating duty cycles.

**[SWS\_Icu\_00292] Definition of datatype Icu\_IndexType** d

*Available via* Icu.h

<span id="page-24-1"></span>**8.2.7 Icu\_DutyCycleType**

*Kind* Structure

*Available via* Icu.h

<span id="page-24-2"></span>**8.2.8 Icu\_IndexType**

*Kind* Type *Derived from* uint

*Available via* Icu.h

*Name* Icu\_IndexType

*Elements*

c

c

*Name* Icu\_DutyCycleType

<span id="page-24-3"></span>ActiveTime

PeriodTime

c

<span id="page-25-6"></span>shall be chosen in order to have the most efficient implementation on a specific microcontroller

platform.

<span id="page-25-3"></span><span id="page-25-2"></span>0x00 Mode for detecting edges

edges

ICU\_MODE\_TIMESTAMP 0x02 Mode for capturing timer values on

26 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-25-4"></span>0x01 Mode for measuring different times between various configurable edges

configurable edges

0x03 Mode for counting edges on configurable

<span id="page-25-0"></span>**8.2.9 Icu\_EdgeNumberType**

*Name* Icu\_EdgeNumberType

<span id="page-25-1"></span>**8.2.10 Icu\_MeasurementModeType**

*Name* Icu\_MeasurementModeType

ICU\_MODE\_SIGNAL\_ EDGE\_DETECT

ICU\_MODE\_SIGNAL\_ MEASUREMENT

<span id="page-25-5"></span>ICU\_MODE\_EDGE\_ COUNTER

*Description* Definition of the measurement mode type

*Kind* Enumeration

*Available via* Icu.h

*Kind* Type *Derived from* uint

*Available via* Icu.h

c

*Range*

c

**[SWS\_Icu\_00293] Definition of datatype Icu\_EdgeNumberType** d

*Description* Type, to abstract the return value of the service Icu\_GetEdgeNumbers().

**[SWS\_Icu\_00294] Definition of datatype Icu\_MeasurementModeType** d

*Range* -- – Implementation specific. This type

<span id="page-26-1"></span>**8.2.11 Icu\_SignalMeasurementPropertyType**

*Name* Icu\_SignalMeasurementPropertyType

*Description* Definition of the measurement property type

**[SWS\_Icu\_00296] Definition of datatype Icu\_TimestampBufferType** d

*Range* ICU\_LINEAR\_BUFFER 0x00 The buffer will just be filled once

27 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

*Description* Definition of the timestamp measurement property type

This is a list of functions provided for upper layer modules.

*Kind* Enumeration

*Available via* Icu.h

<span id="page-26-2"></span>**8.2.12 Icu\_TimestampBufferType**

*Name* Icu\_TimestampBufferType

*Kind* Enumeration

<span id="page-26-3"></span>**8.3 Function definitions**

*Available via* Icu.h

*Range*

c

c

**[SWS\_Icu\_00295] Definition of datatype Icu\_SignalMeasurementPropertyType** d

ICU\_LOW\_TIME 0x00 The channel is configured for reading the

ICU\_HIGH\_TIME 0x01 The channel is configured for reading the

ICU\_PERIOD\_TIME 0x02 The channel is configured for reading the

ICU\_DUTY\_CYCLE 0x03 The channel is configured to read values

ICU\_CIRCULAR\_BUFFER 0x01 After reaching the end of the buffer, the driver

<span id="page-26-0"></span>elapsed Signal Low Time

elapsed Signal High Time

elapsed Signal Period Time

which are needed for calculating the duty cycle (coherent Active and Period Time).

restarts at the beginning of the buffer

<span id="page-27-1"></span>**8.3.1 Icu\_Init**

*Service Name* Icu\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

<span id="page-27-2"></span>**[SWS\_Icu\_00006]**

implementation:

<span id="page-27-3"></span>• **[SWS\_Icu\_00051]**

<span id="page-27-4"></span>• **[SWS\_Icu\_00052]**

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-2)

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-2)

shall be initialized by the PORT driver.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Icu\_Init (

<span id="page-27-5"></span>)

*Description* This function initializes the driver.

**[SWS\_Icu\_00191] Definition of API function Icu\_Init** d

<span id="page-27-0"></span>[const Icu\\_ConfigType\\*](#page-22-0) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to a selected configuration structure

**[SWS\_Icu\_00297]** dThe function [Icu\\_Init](#page-27-0) shall be non re-entrant.c

with the values of the structure referenced by the parameter [ConfigPtr](#page-27-5).c

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-14-1) [SRS\\_BSW\\_00404,](#page-14-2) [SRS\\_BSW\\_00405,](#page-14-3) [SRS\\_BSW\\_-](#page-14-4) [00101,](#page-14-4) [SRS\\_SPAL\\_12057,](#page-16-1) [SRS\\_SPAL\\_12461](#page-16-2) dThe function [Icu\\_Init](#page-27-0) shall initialize all relevant registers of the configured hardware

The following rules regarding initialization of controller registers shall apply to this driver

dIf the hardware allows for only one usage of the register, the driver module

dIf the register can affect several hardware modules and if it is an I/O register it

28 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

implementing that functionality is responsible for initializing the register.c

**[SWS\_Icu\_00298]** dThe function [Icu\\_Init](#page-27-0) initializes the driver.c

<span id="page-28-4"></span>• **[SWS\_Icu\_00053]**

<span id="page-28-5"></span>• **[SWS\_Icu\_00128]**

<span id="page-28-6"></span>• **[SWS\_Icu\_00129]**

<span id="page-28-1"></span>**[SWS\_Icu\_00061]**

<span id="page-28-0"></span>**[SWS\_Icu\_00040]**

<span id="page-28-2"></span>**[SWS\_Icu\_00060]**

<span id="page-28-3"></span>**[SWS\_Icu\_00054]**

channels.c

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-2)

it shall be initialized by the MCU driver.c

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-2)

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-2)

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-16-1) [SRS\\_Icu\\_12407](#page-15-1) dThe function [Icu\\_Init](#page-27-0) shall disable all notifications.c

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-16-1) [SRS\\_Icu\\_12407](#page-15-1)

uration file (including clearing of pending interrupt flags).

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-16-1)

*Upstream requirements:* [SRS\\_SPAL\\_12125](#page-16-3)

timestamp measurement or edge counting).c

dAll other registers shall be initialized by the startup code.c

initialized by the start-up code.c

dIf the register can affect several hardware modules and if it is not an I/O register

dOne-time writable registers that require initialization directly after reset shall be

**[SWS\_Icu\_00121]** dThe function [Icu\\_Init](#page-27-0) shall disable the wakeup-capability of all

dThe function [Icu\\_Init](#page-27-0) shall set all used ICU channels to status [ICU\\_IDLE](#page-22-4).c

dThe function [Icu\\_Init](#page-27-0) shall set the module mode to [ICU\\_MODE\\_NORMAL](#page-21-4).c

dThe function [Icu\\_Init](#page-27-0) shall only set the resources that are configured in the config-

The Icu module's environment shall not call [Icu\\_Init](#page-27-0) during a running operation (e.g.

29 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-29-0"></span>**[SWS\_Icu\_00220]** dIf development error detection for the ICU module is enabled and the function [Icu\\_Init](#page-27-0) is called when the ICU driver and hardware are already initialized, the function [Icu\\_Init](#page-27-0) shall raise development error [ICU\\_E\\_ALREADY\\_INI-](#page-19-4)

**[SWS\_Icu\_00138]** dThe initialization function of this module shall always have a pointer as a parameter, even though for Variant PC no configuration set shall be given.

**Note**: Parameter checking for the initialization function is specified within BSW Gen-

dThe function [Icu\\_DeInit](#page-29-3) shall set the state of the peripherals used by configuration

**[SWS\_Icu\_00300]** dValues of registers which are not writeable are excluded from set-

**[SWS\_Icu\_00091]** dThe function [Icu\\_DeInit](#page-29-3) shall influence only the peripherals which are allocated by static configuration and/or the runtime configuration set passed

30 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Instead a NULL pointer shall be passed to the initialization function.c

**[SWS\_Icu\_00193] Definition of API function Icu\_DeInit** d

[TIALIZED](#page-19-4) and return without any action.c

eral [\[5\]](#page-11-7).

<span id="page-29-1"></span>**8.3.2 Icu\_DeInit**

*Service Name* Icu\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

as the same after power on reset.c

by the previous call of [Icu\\_Init](#page-27-0).c

ting the state by the function [Icu\\_DeInit](#page-29-3).c

<span id="page-29-2"></span>**[SWS\_Icu\_00036]**

c

*Syntax* void Icu\_DeInit (

<span id="page-29-3"></span>void )

*Description* This function de-initializes the ICU module.

*Upstream requirements:* [SRS\\_SPAL\\_12163,](#page-16-4) [SRS\\_Icu\\_12429](#page-15-2)

<span id="page-30-4"></span>**[SWS\_Icu\_00037]**

<span id="page-30-2"></span>**[SWS\_Icu\_00092]**

<span id="page-30-3"></span>**[SWS\_Icu\_00385]**

<span id="page-30-1"></span>**8.3.3 Icu\_SetMode**

*Service Name* Icu\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Syntax* void Icu\_SetMode (

)

parameter IcuDeInitApi.c

figuration parameter IcuDeInitApi.c

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-14-5) [SRS\\_SPAL\\_12163](#page-16-4)

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

**[SWS\_Icu\_00299]** d[Icu\\_DeInit](#page-29-3) operation is non re-entrant.c

**[SWS\_Icu\_00194] Definition of API function Icu\_SetMode** d

<span id="page-30-5"></span>[Icu\\_ModeType](#page-21-5) Mode

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

dThe function [Icu\\_DeInit](#page-29-3) shall disable all used interrupts and notifications.c

a running operation (e.g. timestamp measurement or edge counting)c

**[SWS\_Icu\_00152]** dThe Icu module's environment shall not call [Icu\\_DeInit](#page-29-3) during

dThe function [Icu\\_DeInit](#page-29-3) shall be pre compile time configurable by configuration

**[SWS\_Icu\_00301]** dThe function [Icu\\_DeInit](#page-29-3) shall be configurable ON/OFF by con-

<span id="page-30-0"></span>**[SWS\_Icu\_00221]** dA re-initialization of the ICU module by executing the [Icu\\_Init](#page-27-0) function requires a de-initialization before by executing the [Icu\\_DeInit](#page-29-3) function.c

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

5

31 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

enabled according to the notification requests. ICU\_MODE\_ SLEEP: Reduced power mode. In sleep mode only those notifications are available which are configured as wakeup

4 *Parameters (in)* Mode ICU\_MODE\_NORMAL: Normal operation, all used interrupts are

capable.

dThe function [Icu\\_SetMode](#page-30-5) shall set the operation mode to the given mode parameter. The function [Icu\\_SetMode](#page-30-5) shall set the operation mode to the given mode parameter. This function influences the functionality of the ICU channels. Therefore the mode switching of the module shall be compatible to the overall state of the ECU.c

This function influences the functionality of the ICU channels. Therefore the mode

dThe function [Icu\\_SetMode](#page-30-5) shall be pre-compile time configurable by the configura-

**[SWS\_Icu\_00303]** dThe function [Icu\\_SetMode](#page-30-5) shall be configurable ON/OFF by the

dIf development error detection is enabled for the module Icu the function [Icu\\_Set-](#page-30-5)[Mode](#page-30-5) shall check the parameter Mode and shall raise the error [ICU\\_E\\_PARAM\\_MODE](#page-19-6)

dThis service can be called during running operations. If so, an ongoing operation that generates interrupts on a wakeup capable channel like e.g. time stamping or edge

32 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

if the parameter Mode is not within the allowed range set in the configuration.c

*Upstream requirements:* [SRS\\_SPAL\\_12067,](#page-16-0) [SRS\\_SPAL\\_12169,](#page-16-5) [SRS\\_Icu\\_12370](#page-15-4)

**[SWS\_Icu\_00302]** dThe function [Icu\\_SetMode](#page-30-5) shall be non re-entrant.

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

switching of the module shall be compatible to the overall state of the ECU.c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

<span id="page-31-2"></span>**[SWS\_Icu\_00008]**

<span id="page-31-0"></span>**[SWS\_Icu\_00095]**

<span id="page-31-1"></span>**[SWS\_Icu\_00125]**

<span id="page-31-3"></span>**[SWS\_Icu\_00133]**

tion parameter IcuSetModeApi.c

configuration parameter IcuSetModeApi.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-14-7)

*Upstream requirements:* [SRS\\_SPAL\\_12064](#page-16-6)

c

*Description* This function sets the ICU mode.

counting might lead to the ICU module not being able to properly enter sleep mode. This is then a system or ECU configuration issue not a problem of this specification.c

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

**[SWS\_Icu\_00195] Definition of API function Icu\_DisableWakeup** d

<span id="page-32-3"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function disables the wakeup capability of a single ICU channel.

dThe function [Icu\\_DisableWakeup](#page-32-3) shall disable the wakeup capability of a single

**[SWS\_Icu\_00305]** dThe function [Icu\\_DisableWakeup](#page-32-3) shall disable the wakeup capability of a single ICU channel only for ICU channels configured statically as wakeup

33 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00304]** dThe function [Icu\\_DisableWakeup](#page-32-3) shall be re-entrant.c

<span id="page-32-1"></span>**[SWS\_Icu\_00386]**

<span id="page-32-0"></span>**8.3.4 Icu\_DisableWakeup**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

*Upstream requirements:* [SRS\\_Icu\\_12408](#page-15-5)

<span id="page-32-2"></span>**[SWS\_Icu\_00013]**

ICU channel.c

capable true.c

c

*Sync/Async* Synchronous

*Service Name* Icu\_DisableWakeup

*Syntax* void Icu\_DisableWakeup (

)

*Reentrancy* Reentrant (limited according to ICU050)

<span id="page-33-1"></span>**[SWS\_Icu\_00096]**

<span id="page-33-2"></span>**[SWS\_Icu\_00024]**

<span id="page-33-3"></span>**[SWS\_Icu\_00387]**

<span id="page-33-0"></span>**8.3.5 Icu\_EnableWakeup**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Sync/Async* Synchronous

*Service Name* Icu\_EnableWakeup

*Syntax* void Icu\_EnableWakeup (

)

*Reentrancy* Reentrant (limited according to ICU050)

set.c

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

ON/OFF by the configuration parameter IcuDisableWakeupApi.

configuration parameter IcuDisableWakeupApi.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-14-7)

channel statically not configured as wakeup capable.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

**[SWS\_Icu\_00196] Definition of API function Icu\_EnableWakeup** d

<span id="page-33-4"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

dThe function [Icu\\_DisableWakeup](#page-32-3) shall be pre compile time configurable by the

**[SWS\_Icu\_00306]** dThe function [Icu\\_DisableWakeup](#page-32-3) shall be configurable

The settings done by this function are only relevant after the ICU\_MODE\_SLEEP is

dIf development error detection is enabled: The function [Icu\\_DisableWakeup](#page-32-3) shall check the parameter Channel and shall raise development error [ICU\\_E\\_PARAM\\_-](#page-19-7)

**[SWS\_Icu\_00059]** dIf development error detection is enabled: The function [Icu\\_Dis](#page-32-3)[ableWakeup](#page-32-3) shall check the parameter Channel. The function [Icu\\_DisableWakeup](#page-32-3) shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7) if Channel is indexing an ICU

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

5

34 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

[CHANNEL](#page-19-7) if Channel is not within the allowed range set in the configuration.c

4

dThe function [Icu\\_EnableWakeup](#page-33-4) shall re-enable the wakeup capability of a single ICU channel for the following ICU mode selection(s). This service is only feasible for

To make the selection effective a call of the function [Icu\\_SetMode](#page-30-5), requesting the

dThe function [Icu\\_EnableWakeup](#page-33-4) shall be pre compile time configurable by configu-

**[SWS\_Icu\_00308]** dThe function [Icu\\_EnableWakeup](#page-33-4) shall be configurable ON/OFF

**[SWS\_Icu\_00155]** dIf development error detection is enabled: The function [Icu\\_-](#page-33-4) [EnableWakeup](#page-33-4) shall check the parameter Channel and shall raise the error [ICU\\_E\\_-](#page-19-7)

**[SWS\_Icu\_00156]** dIf development error detection is enabled: The function [Icu\\_En](#page-33-4)[ableWakeup](#page-33-4) shall check the parameter Channel. The function [Icu\\_EnableWakeup](#page-33-4) shall raise the error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7) if Channel is indexing an ICU channel

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

35 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

*Description* This function (re-)enables the wakeup capability of the given ICU channel.

**[SWS\_Icu\_00307]** dThe function [Icu\\_EnableWakeup](#page-33-4) shall be re-entrant.c

*Parameters (out)* None *Return value* None

*Available via* Icu.h

<span id="page-34-2"></span>**[SWS\_Icu\_00014]**

<span id="page-34-0"></span>**[SWS\_Icu\_00097]**

<span id="page-34-1"></span>**[SWS\_Icu\_00388]**

*Upstream requirements:* [SRS\\_Icu\\_12408](#page-15-5)

mode ICU\_MODE\_SLEEP is required.c

ration parameter IcuEnableWakeupApi.c

[PARAM\\_CHANNEL](#page-19-7) if Channel is invalid.c

statically not configured as wakeup capable.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

ICU channels configured as wakeup capable true.

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

by configuration parameter IcuEnableWakeupApi.c

c

<span id="page-35-0"></span>**8.3.6 Icu\_CheckWakeup**

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

c

*Sync/Async* Synchronous

*Service Name* Icu\_CheckWakeup

*Syntax* void Icu\_CheckWakeup (

)

*Reentrancy* Reentrant (limited according to ICU050)

**[SWS\_Icu\_00358] Definition of API function Icu\_CheckWakeup** d

<span id="page-35-1"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Informatin on wakeup source to be checked. The associated ICU

*Description* Checks if a wakeup capable ICU channel is the source for a wakeup event and calls the ECU

**[SWS\_Icu\_00359]** dThe function [Icu\\_CheckWakeup](#page-35-1) shall check if a wakeup capable ICU channel is the source for a wakeup event and call EcuM\_SetWakeupEvent to

**[SWS\_Icu\_00360]** dThe function [Icu\\_CheckWakeup](#page-35-1) is only feasible, if IcuReport-

**[SWS\_Icu\_00361]** dThe ICU module's environment shall only use the re-entrant capability of the function [Icu\\_CheckWakeup](#page-35-1) if the ICU module's environment takes care

**[SWS\_Icu\_00362]** dThe function [Icu\\_CheckWakeup](#page-35-1) shall be pre compile time con-

**[SWS\_Icu\_00363]** dIf development error detection for the ICU module is enabled: if the function [Icu\\_CheckWakeup](#page-35-1) is called before the ICU module was initialized, the function [Icu\\_CheckWakeup](#page-35-1) shall raise the development error [ICU\\_E\\_UNINIT](#page-19-5).c

36 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

figurable On/Off by the configuration parameter: IcuWakeupFunctionalityApic

indicate a valid timer wakeup event to the ECU State Manager.c

that there is no simultaneous usage of the same channel.c

WakeupSource is statically configured available.c

channel can be determined from configuration data.

state manager service EcuM\_SetWakeupEvent in case of a valid ICU channel wakeup event.

<span id="page-36-1"></span>**8.3.7 Icu\_SetActivationCondition**

*Service Name* Icu\_SetActivationCondition

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

*Upstream requirements:* [SRS\\_BSW\\_00410](#page-15-3)

• [ICU\\_MODE\\_SIGNAL\\_EDGE\\_DETECT](#page-25-3)

• [ICU\\_MODE\\_TIMESTAMP](#page-25-4)

• [ICU\\_MODE\\_EDGE\\_COUNTER](#page-25-5)

state for the given channel to [ICU\\_IDLE](#page-22-4).c

<span id="page-36-2"></span>**[SWS\_Icu\_00090]**

c

c

entrant.c

*Sync/Async* Synchronous

*Syntax* void Icu\_SetActivationCondition (

*Reentrancy* Reentrant (limited according to ICU050)

**[SWS\_Icu\_00197] Definition of API function Icu\_SetActivationCondition** d

Activation Type of activation (if supported by hardware)

dThe function [Icu\\_SetActivationCondition](#page-36-0) shall set the activation-edge according to Activation parameter for the given channel. This service shall support channels

**[SWS\_Icu\_00139]** dThe function [Icu\\_SetActivationCondition](#page-36-0) shall reset the

**[SWS\_Icu\_00309]** dThe function [Icu\\_SetActivationCondition](#page-36-0) shall be re-

**[SWS\_Icu\_00159]** dIf development error detection is enabled the function [Icu\\_Se](#page-36-0)[tActivationCondition](#page-36-0) shall check the parameter Channel and shall raise the error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7) if Channel is not within the range set in the configuration.c

37 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

which are configured for the following [Icu\\_MeasurementModeType](#page-25-2):

• ICU\_RISING\_EDGE • ICU\_FALLING\_EDGE • ICU\_BOTH\_EDGES

<span id="page-36-0"></span>[Icu\\_ChannelType](#page-22-5) Channel, [Icu\\_ActivationType](#page-23-3) Activation

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function sets the activation-edge for the given channel.

<span id="page-37-1"></span>**[SWS\_Icu\_00043]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-14-7)

only for the requested ICU channel.c

*Service Name* Icu\_DisableNotification

*Upstream requirements:* [SRS\\_Icu\\_12305](#page-15-6)

*Syntax* void Icu\_DisableNotification (

*Reentrancy* Reentrant (limited according to ICU050)

*Description* This function disables the notification of a channel.

<span id="page-37-5"></span>)

<span id="page-37-0"></span>**8.3.8 Icu\_DisableNotification**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

<span id="page-37-3"></span>**[SWS\_Icu\_00009]**

<span id="page-37-2"></span>**[SWS\_Icu\_00389]**

channel.c

c

*Sync/Async* Synchronous

dIf development error detection is enabled the function [Icu\\_SetActivationCondi](#page-36-0)[tion](#page-36-0) shall check the parameter Activation. The function [Icu\\_SetActivationCon](#page-36-0)[dition](#page-36-0) shall raise the error [ICU\\_E\\_PARAM\\_ACTIVATION](#page-19-8) if Activation is invalid but

**[SWS\_Icu\_00198] Definition of API function Icu\_DisableNotification** d

<span id="page-37-4"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

[ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7) if [Channel](#page-37-5) is invalid (invalid identifier).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

dThe function [Icu\\_DisableNotification](#page-37-4) shall disable the notification on the given

**[SWS\_Icu\_00310]** dThe function [Icu\\_DisableNotification](#page-37-4) shall be re-entrant.c

**[SWS\_Icu\_00160]** dIf development error detection is enabled the function [Icu\\_Dis](#page-37-4)[ableNotification](#page-37-4) shall check the parameter [Channel](#page-37-5) and shall raise the error

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

38 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-38-0"></span>**8.3.9 Icu\_EnableNotification**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

*Upstream requirements:* [SRS\\_Icu\\_12305](#page-15-6)

<span id="page-38-2"></span>**[SWS\_Icu\_00010]**

<span id="page-38-1"></span>**[SWS\_Icu\_00390]**

channel.c

c

*Sync/Async* Synchronous

*Service Name* Icu\_EnableNotification

*Syntax* void Icu\_EnableNotification (

*Reentrancy* Reentrant (limited according to ICU050)

<span id="page-38-4"></span>)

**[SWS\_Icu\_00199] Definition of API function Icu\_EnableNotification** d

<span id="page-38-3"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

[ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7) if [Channel](#page-38-4) is invalid (invalid identifier).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

dThe function [Icu\\_EnableNotification](#page-38-3) shall enable the notification on the given

**[SWS\_Icu\_00311]** dThe function [Icu\\_EnableNotification](#page-38-3) shall be re-entrant.c

**[SWS\_Icu\_00161]** dIf development error detection is enabled the function [Icu\\_En](#page-38-3)[ableNotification](#page-38-3) shall check the parameter [Channel](#page-38-4) and shall raise the error

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

39 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

*Description* This function enables the notification on the given channel.

[ICU\\_IDLE](#page-22-4): No activation edge has been detected since the last

call of Icu\_GetInputState() or Icu\_Init().

<span id="page-39-0"></span>**8.3.10 Icu\_GetInputState**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Icu.h

<span id="page-39-1"></span>**[SWS\_Icu\_00030]**

<span id="page-39-2"></span>**[SWS\_Icu\_00031]**

ported:

c

c

*Sync/Async* Synchronous

*Service Name* Icu\_GetInputState

)

*Reentrancy* Reentrant (limited according to ICU050)

*Description* This function returns the status of the ICU input.

the last call of [Icu\\_GetInputState](#page-39-3) or [Icu\\_Init](#page-27-0).c

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-16-7) [SRS\\_Icu\\_12371](#page-15-7)

• ICU\_MODE\_SIGNAL\_EDGE\_DETECT

• ICU\_MODE\_SIGNAL\_MEASUREMENT

turn [ICU\\_ACTIVE](#page-22-7) for Edge Detection channels.c

*Upstream requirements:* [SRS\\_Icu\\_12371](#page-15-7)

**[SWS\_Icu\_00200] Definition of API function Icu\_GetInputState** d

<span id="page-39-3"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Return value* [Icu\\_InputStateType](#page-22-6) [ICU\\_ACTIVE](#page-22-7): An activation edge has been detected

**[SWS\_Icu\_00313]** d[Icu\\_GetInputState](#page-39-3) shall return [Icu\\_InputStateType](#page-22-6) which will have value [ICU\\_IDLE](#page-22-4) when no activation edge has been detected since

dThe function [Icu\\_GetInputState](#page-39-3) shall return the status of the ICU input. Only channels which are configured for the following IcuMeasurementMode shall be sup-

**[SWS\_Icu\_00312]** dThe function [Icu\\_GetInputState](#page-39-3) shall be re-entrant.c

dIf an activation edge has been detected the function [Icu\\_GetInputState](#page-39-3) shall re-

40 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

*Syntax* [Icu\\_InputStateType](#page-22-6) Icu\_GetInputState (

**[SWS\_Icu\_00314]** dFor Signal Measurement a channel should be set to [ICU\\_ACTIVE](#page-22-7) not until this measurement has completed and the driver is able to provide useful infor-

dOnce the function [Icu\\_GetInputState](#page-39-3) has returned the status [ICU\\_ACTIVE](#page-22-7), the function [Icu\\_GetInputState](#page-39-3) shall set the stored status to [ICU\\_IDLE](#page-22-4) until the next

dThe function [Icu\\_GetInputState](#page-39-3) shall be pre compile time configurable by the

**[SWS\_Icu\_00315]** dThe function [Icu\\_GetInputState](#page-39-3) shall be configurable

**[SWS\_Icu\_00162]** dIf development error detection is enabled the function [Icu\\_GetInputState](#page-39-3) shall check the parameter Channel and shall raise the error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7) if Channel is invalid (invalid identifier or channel not configured for modes ICU\_MODE\_SIGNAL\_EDGE\_DETECT or

dIf development error detection is enabled the function [Icu\\_GetInputState](#page-39-3) shall

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

41 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

mation on the input signal.c

*Upstream requirements:* [SRS\\_Icu\\_12371](#page-15-7)

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

ON/OFF by the configuration parameter IcuGetInputStateApi.c

*Upstream requirements:* [SRS\\_SPAL\\_12448,](#page-16-8) [SRS\\_BSW\\_00369](#page-14-9)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

configuration parameter IcuGetInputStateApi.c

ICU\_MODE\_SIGNAL\_MEASUREMENT)c

return [ICU\\_IDLE](#page-22-4) if an error is detected.c

<span id="page-40-3"></span>**[SWS\_Icu\_00032]**

edge is detected.c

<span id="page-40-0"></span>**[SWS\_Icu\_00122]**

<span id="page-40-2"></span>**[SWS\_Icu\_00049]**

<span id="page-40-1"></span>**[SWS\_Icu\_00391]**

<span id="page-41-2"></span>**8.3.11 Icu\_StartTimestamp**

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Return value* None

*Available via* Icu.h

<span id="page-41-3"></span>**[SWS\_Icu\_00063]**

at the beginning of the buffer.c

*Upstream requirements:* [SRS\\_Icu\\_12456](#page-16-11)

<span id="page-41-4"></span>**[SWS\_Icu\_00065]**

edges)c

*Parameters (in)*

c

*Sync/Async* Asynchronous

*Service Name* Icu\_StartTimestamp

*Syntax* void Icu\_StartTimestamp (

)

*Reentrancy* Reentrant (limited according to ICU050)

<span id="page-41-0"></span>**[SWS\_Icu\_00201] Definition of API function Icu\_StartTimestamp** d

<span id="page-41-1"></span>[Icu\\_ChannelType](#page-22-5) Channel, [Icu\\_ValueType\\*](#page-23-2) BufferPtr, uint16 BufferSize, uint16 NotifyInterval

*Description* This function starts the capturing of timer values on the edges.

[12430,](#page-15-8) [SRS\\_Icu\\_12438](#page-15-9)

of the buffer, the Icu module shall stop capturing timer values.c

Channel Numeric identifier of the ICU channel BufferSize Size of the external buffer (number of entries)

*Parameters (out)* BufferPtr Pointer to the buffer-array where the timestamp values shall be placed.

**[SWS\_Icu\_00317]** dThe function [Icu\\_StartTimestamp](#page-41-1) shall start the capturing of

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_SPAL\\_12063,](#page-16-9) [SRS\\_SPAL\\_12075,](#page-16-10) [SRS\\_Icu\\_-](#page-15-8)

dThe function [Icu\\_StartTimestamp](#page-41-1) shall start the capturing of timer values on the edges activated by the service [Icu\\_SetActivationCondition](#page-36-0) (rising / falling / both

**[SWS\_Icu\_00064]** dIf circular buffer handling is configured (for the given channel), when the capture functionality reaches the end of the buffer, the Icu module shall start

dIf linear buffer handling is configured, when the capture functionality reaches the end

42 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

timer values on the edges to an external buffer, at the beginning of the buffer.c

**[SWS\_Icu\_00316]** dThe function [Icu\\_StartTimestamp](#page-41-1) shall be re-entrant.c

NotifyInterval Notification interval (number of events). This parameter can not be checked in a reasonable way.

**[SWS\_Icu\_00134]** dThe Icu module shall only call a notification function if a notification

**[SWS\_Icu\_00318]** dThe Icu module shall only call a notification function if the notifica-

**[SWS\_Icu\_00319]** dThe Icu module shall only call a notification function if NotifyInter-

**[SWS\_Icu\_00320]** dThe Icu module shall only call a notification function if the number

dThe function [Icu\\_StartTimestamp](#page-41-1) shall only be available in Measurement Mode

dThe function [Icu\\_StartTimestamp](#page-41-1) shall be pre-compile time configurable by the

**[SWS\_Icu\_00321]** dThe function [Icu\\_StartTimestamp](#page-41-1) shall be configurable

**[SWS\_Icu\_00163]** dIf development error detection is enabled the function [Icu\\_-](#page-41-1) [StartTimestamp](#page-41-1) shall check the parameter Channel and shall raise the error [ICU\\_-](#page-19-7) [E\\_PARAM\\_CHANNEL](#page-19-7) if Channel is invalid (invalid identifier or channel not configured for

**[SWS\_Icu\_00354]** dIf development error detection is enabled and a notification function has been configured for the addressed channel, the function [Icu\\_StartTimes](#page-41-1)[tamp](#page-41-1) shall check the parameter NotifyInterval for validity and raise the error [ICU\\_E\\_-](#page-19-9)

dIf development error detection is enabled the function [Icu\\_StartTimestamp](#page-41-1) shall check the parameter BufferSize (check that size > 0). The function [Icu\\_StartTimes](#page-41-1)[tamp](#page-41-1) shall raise the error [ICU\\_E\\_PARAM\\_BUFFER\\_SIZE](#page-19-10) if BufferSize is invalid (e.g.

43 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

tion has been enabled by the call of [Icu\\_EnableNotification](#page-38-3).c

of events specified by NotifyInterval has been captured.c

function is configured.c

val is greater than "0".c

<span id="page-42-1"></span>**[SWS\_Icu\_00066]**

<span id="page-42-0"></span>**[SWS\_Icu\_00098]**

<span id="page-42-2"></span>**[SWS\_Icu\_00108]**

"0").c

*Upstream requirements:* [SRS\\_Icu\\_12430](#page-15-8)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-6)

mode ICU\_MODE\_TIMESTAMP).c

*Upstream requirements:* [SRS\\_SPAL\\_12448](#page-16-8)

configuration parameter: ICU\_TIMESTAMP\_API.c

ON/OFF by the configuration parameter: ICU\_TIMESTAMP\_API.c

[PARAM\\_NOTIFY\\_INTERVAL](#page-19-9) if the parameter NotifyInterval is "0".c

"ICU\_MODE\_TIMESTAMP".c

<span id="page-43-3"></span>**[SWS\_Icu\_00392]**

<span id="page-43-1"></span>**8.3.12 Icu\_StopTimestamp**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

*Upstream requirements:* [SRS\\_Icu\\_12431](#page-15-10)

Measurement Mode: ICU\_MODE\_TIMESTAMP.c

configuration parameter: IcuTimestampApi.c

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

<span id="page-43-4"></span>**[SWS\_Icu\_00067]**

given channel.c

<span id="page-43-2"></span>**[SWS\_Icu\_00099]**

c

*Sync/Async* Synchronous

*Service Name* Icu\_StopTimestamp

*Syntax* void Icu\_StopTimestamp (

<span id="page-43-5"></span>)

*Reentrancy* Reentrant (limited according to ICU050)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

**[SWS\_Icu\_00202] Definition of API function Icu\_StopTimestamp** d

<span id="page-43-0"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function stops the timestamp measurement of the given channel.

**[SWS\_Icu\_00322]** d[Icu\\_StopTimestamp](#page-43-0) operation is Re-entrant.

the [Channel](#page-43-5) is not active (has not started or has already stopped).c

dThe function [Icu\\_StopTimestamp](#page-43-0) shall stop the timestamp measurement of the

In production mode the function [Icu\\_StopTimestamp](#page-43-0) shall not return an error when

**[SWS\_Icu\_00165]** dThe function [Icu\\_StopTimestamp](#page-43-0) shall only be available in

dThe function [Icu\\_StopTimestamp](#page-43-0) shall be pre-compile time configurable by the

44 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

**[SWS\_Icu\_00164]** dIf development error detection is enabled the function [Icu\\_Stop-](#page-43-0)[Timestamp](#page-43-0) shall check the parameter [Channel](#page-43-5) and shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7) if [Channel](#page-43-5) is invalid (invalid identifier or channel not config-

**[SWS\_Icu\_00323]** dThe function [Icu\\_StopTimestamp](#page-43-0) shall be configurable

**[SWS\_Icu\_00166]** dThe function [Icu\\_StopTimestamp](#page-43-0) shall raise runtime error [ICU\\_E\\_NOT\\_STARTED](#page-19-0) if Channel is not active (has not started or is already stopped).c

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

**[SWS\_Icu\_00203] Definition of API function Icu\_GetTimestampIndex** d

ured for mode ICU\_MODE\_TIMESTAMP).c

<span id="page-44-2"></span>**[SWS\_Icu\_00393]**

<span id="page-44-1"></span>**8.3.13 Icu\_GetTimestampIndex**

*Service Name* Icu\_GetTimestampIndex

*Upstream requirements:* [SRS\\_Icu\\_12453](#page-16-12)

channel, which is the next to be written.c

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* Icu.h

<span id="page-44-3"></span>**[SWS\_Icu\_00071]**

c

*Sync/Async* Synchronous

)

*Reentrancy* Reentrant (limited according to ICU050)

ON/OFF by the configuration parameter: IcuTimestampApi.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

*Syntax* [Icu\\_IndexType](#page-24-0) Icu\_GetTimestampIndex (

<span id="page-44-0"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function reads the timestamp index of the given channel.

*Return value* [Icu\\_IndexType](#page-24-0) Abstract return type to cover different microcontrollers.

dThe function [Icu\\_GetTimestampIndex](#page-44-0) shall read the timestamp index of the given

**[SWS\_Icu\_00324]** dThe function [Icu\\_GetTimestampIndex](#page-44-0) shall be re-entrant.c

45 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00135]** dThe function [Icu\\_GetTimestampIndex](#page-44-0) shall return "0" in case the service is called before [Icu\\_StartTimestamp](#page-41-1) (no buffer is defined in this case).c

**[SWS\_Icu\_00170]** dThe function [Icu\\_GetTimestampIndex](#page-44-0) shall only be available

dThe function [Icu\\_GetTimestampIndex](#page-44-0) shall be pre compile time configurable by

**[SWS\_Icu\_00325]** dThe function [Icu\\_GetTimestampIndex](#page-44-0) shall be configurable

**[SWS\_Icu\_00169]** dIf development error detection is enabled the function [Icu\\_Get-](#page-44-0)[TimestampIndex](#page-44-0) shall check the parameter Channel. If Channel is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_TIMESTAMP), the function [Icu\\_GetTimestampIndex](#page-44-0) shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7).c

dIf development error detection is enabled the function [Icu\\_GetTimestampIndex](#page-44-0)

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

<span id="page-45-0"></span>5

46 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00204] Definition of API function Icu\_ResetEdgeCount** d

[Icu\\_ChannelType](#page-22-5) Channel

in Measurement Mode ICU\_MODE\_TIMESTAMP.c

the configuration parameter: IcuTimestampApi.c

*Upstream requirements:* [SRS\\_SPAL\\_12448](#page-16-8)

shall return "0" if an error is detected.c

<span id="page-45-1"></span>**8.3.14 Icu\_ResetEdgeCount**

*Service ID [hex]* 0x0c

*Service Name* Icu\_ResetEdgeCount

*Syntax* void Icu\_ResetEdgeCount (

)

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

ON/OFF by the configuration parameter: IcuTimestampApi.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

<span id="page-45-2"></span>**[SWS\_Icu\_00100]**

<span id="page-45-4"></span>**[SWS\_Icu\_00107]**

<span id="page-45-3"></span>**[SWS\_Icu\_00394]**

<span id="page-46-3"></span>4

dThe function [Icu\\_ResetEdgeCount](#page-45-0) shall reset the value of the counted edges to

dThe function [Icu\\_ResetEdgeCount](#page-45-0) shall be pre-compile time configurable by the

**[SWS\_Icu\_00327]** dThe function [Icu\\_ResetEdgeCount](#page-45-0) shall be configurable

**[SWS\_Icu\_00171]** dIf development error detection is enabled the function [Icu\\_Re](#page-45-0)[setEdgeCount](#page-45-0) shall check the parameter [Channel](#page-46-3). If [Channel](#page-46-3) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_EDGE\_COUNTER), then [Icu\\_ResetEdgeCount](#page-45-0) shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7).c

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

47 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00326]** dThe function [Icu\\_ResetEdgeCount](#page-45-0) shall be re-entrant.c

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

<span id="page-46-2"></span>**[SWS\_Icu\_00072]**

<span id="page-46-0"></span>**[SWS\_Icu\_00101]**

<span id="page-46-1"></span>**[SWS\_Icu\_00395]**

c

zero.c

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function resets the value of the counted edges to zero.

*Upstream requirements:* [SRS\\_Icu\\_12439,](#page-15-11) [SRS\\_Icu\\_13100](#page-16-13)

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

ON/OFF by the configuration parameter: ICU\_EDGE\_COUNT\_API.c

configuration parameter Icu\_EDGE\_COUNT\_API.c

<span id="page-47-1"></span>**8.3.15 Icu\_EnableEdgeCount**

*Service Name* Icu\_EnableEdgeCount

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

*Upstream requirements:* [SRS\\_Icu\\_12432](#page-15-12)

*Upstream requirements:* [SRS\\_Icu\\_12439](#page-15-11)

*Upstream requirements:* [SRS\\_Icu\\_12439](#page-15-11)

Measurement Mode "Edge Counter".c

edge / falling edge / both edges).c

**Note**: This service does not do the real counting itself.

<span id="page-47-2"></span>**[SWS\_Icu\_00078]**

<span id="page-47-3"></span>**[SWS\_Icu\_00073]**

<span id="page-47-4"></span>**[SWS\_Icu\_00074]**

channel.c

c

*Sync/Async* Synchronous

*Syntax* void Icu\_EnableEdgeCount (

*Reentrancy* Reentrant (limited according to ICU050)

)

**[SWS\_Icu\_00205] Definition of API function Icu\_EnableEdgeCount** d

<span id="page-47-0"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function enables the counting of edges of the given channel.

dThe function [Icu\\_EnableEdgeCount](#page-47-0) shall enable the counting of edges of the given

dThe function [Icu\\_EnableEdgeCount](#page-47-0) shall only count the configured[1](#page-47-5) edges (rising

dThe function [Icu\\_EnableEdgeCount](#page-47-0) shall be available for each ICU channel in

<span id="page-47-5"></span><sup>1</sup>Configured edge after the call of [Icu\\_Init](#page-27-0) (default-edge) or [Icu\\_SetActivationCondition](#page-36-0).

48 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00328]** dThe function [Icu\\_EnableEdgeCount](#page-47-0) shall be re-entrant.c

<span id="page-48-1"></span>**[SWS\_Icu\_00102]**

[CHANNEL](#page-19-7).c

<span id="page-48-2"></span>**[SWS\_Icu\_00396]**

<span id="page-48-0"></span>**8.3.16 Icu\_EnableEdgeDetection**

*Service Name* Icu\_EnableEdgeDetection

tection of edges for the given channel.c

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

c

*Sync/Async* Synchronous

<span id="page-48-4"></span>)

*Syntax* void Icu\_EnableEdgeDetection (

*Reentrancy* Reentrant (limited according to ICU050)

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

On/Off by the configuration parameter: ICU\_EDGE\_COUNT\_API.c

configuration parameter Icu\_EDGE\_COUNT\_API.c

dThe function [Icu\\_EnableEdgeCount](#page-47-0) shall be pre-compile time configurable by the

**[SWS\_Icu\_00329]** dThe function [Icu\\_EnableEdgeCount](#page-47-0) shall be configurable

**[SWS\_Icu\_00172]** dIf development error detection is enabled, the function [Icu\\_En](#page-47-0)[ableEdgeCount](#page-47-0) shall check the parameter Channel. If Channel is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_EDGE\_COUNTER), then the function [Icu\\_EnableEdgeCount](#page-47-0) shall raise development error [ICU\\_E\\_PARAM\\_-](#page-19-7)

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

**[SWS\_Icu\_00364] Definition of API function Icu\_EnableEdgeDetection** d

<span id="page-48-3"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function enables / re-enables the detection of edges of the given channel.

**[SWS\_Icu\_00365]** dThe function [Icu\\_EnableEdgeDetection](#page-48-3) shall enable the de-

49 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00366]** dThe function [Icu\\_EnableEdgeDetection](#page-48-3) shall only detect the

**[SWS\_Icu\_00367]** dThe function [Icu\\_EnableEdgeDetection](#page-48-3) shall be available for

**[SWS\_Icu\_00368]** dThe function [Icu\\_EnableEdgeDetection](#page-48-3) shall be re-entrant.c

**[SWS\_Icu\_00369]** dThe function [Icu\\_EnableEdgeDetection](#page-48-3) shall be pre-compile

**[SWS\_Icu\_00370]** dThe function [Icu\\_EnableEdgeDetection](#page-48-3) shall be configurable

**[SWS\_Icu\_00371]** dIf development error detection is enabled; the function [Icu\\_EnableEdgeDetection](#page-48-3) shall check the parameter [Channel](#page-48-4). If [Channel](#page-48-4) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_SIGNAL\_EDGE\_DETECT), then the function [Icu\\_EnableEdgeDetec-](#page-48-3)

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

**[SWS\_Icu\_00377] Definition of API function Icu\_DisableEdgeDetection** d

5

50 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-49-2"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

configured edges (rising edge / falling edge / both edges).c

each ICU Channel in Measurement Mode "Edge Detection".c

ON/OFF by the configuration parameter: IcuEdgeDetectApi.c

[tion](#page-48-3) shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

<span id="page-49-1"></span>**[SWS\_Icu\_00397]**

<span id="page-49-0"></span>**8.3.17 Icu\_DisableEdgeDetection**

*Service Name* Icu\_DisableEdgeDetection

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

<span id="page-49-3"></span>)

*Syntax* void Icu\_DisableEdgeDetection (

*Reentrancy* Reentrant (limited according to ICU050)

time configurable by the configuration parameter IcuEdgeDetectApi.c

4

**[SWS\_Icu\_00372]** dThe function [Icu\\_DisableEdgeDetection](#page-49-2) shall disable the

**[SWS\_Icu\_00373]** dThe function [Icu\\_DisableEdgeDetection](#page-49-2) shall be re-

**[SWS\_Icu\_00374]** dThe function [Icu\\_DisableEdgeDetection](#page-49-2) shall be pre-

**[SWS\_Icu\_00375]** dThe function [Icu\\_DisableEdgeDetection](#page-49-2) shall be config-

**[SWS\_Icu\_00376]** dIf development error detection is enabled the function [Icu\\_DisableEdgeDetection](#page-49-2) shall check the parameter [Channel](#page-49-3). If [Channel](#page-49-3) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_SIGNAL\_EDGE\_DETECT), the function [Icu\\_DisableEdgeDetec-](#page-49-2)

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

5

51 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00206] Definition of API function Icu\_DisableEdgeCount** d

<span id="page-50-0"></span>[Icu\\_ChannelType](#page-22-5) Channel

compile time configurable by the configuration parameter IcuEdgeDetectApi.c

urable ON/OFF by the configuration parameter IcuEdgeDetectApi.c

[tion](#page-49-2) shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

*Description* This function disables the detection of edges of the given channel.

*Available via* Icu.h

detection of edges of the given channelc

c

entrant.c

<span id="page-50-2"></span>**[SWS\_Icu\_00398]**

<span id="page-50-1"></span>**8.3.18 Icu\_DisableEdgeCount**

*Service Name* Icu\_DisableEdgeCount

*Service ID [hex]* 0x0e

*Sync/Async* Synchronous

*Syntax* void Icu\_DisableEdgeCount (

*Reentrancy* Reentrant (limited according to ICU050)

)

<span id="page-51-3"></span>4

dThe function [Icu\\_DisableEdgeCount](#page-50-0) shall disable the counting of edges of the

dThe function [Icu\\_DisableEdgeCount](#page-50-0) shall be pre-compile time configurable by the

**[SWS\_Icu\_00331]** dThe function [Icu\\_DisableEdgeCount](#page-50-0) shall be configurable

**[SWS\_Icu\_00173]** dIf development error detection is enabled the function [Icu\\_Dis](#page-50-0)[ableEdgeCount](#page-50-0) shall check the parameter [Channel](#page-51-3). If [Channel](#page-51-3) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_EDGE\_COUNTER), the function [Icu\\_DisableEdgeCount](#page-50-0) shall raise development error [ICU\\_E\\_PARAM\\_-](#page-19-7)

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

52 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00330]** dThe function [Icu\\_DisableEdgeCount](#page-50-0) shall be re-entrant.

To reset the edge counter, the service [Icu\\_ResetEdgeCount](#page-45-0) is available.c

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

ON/OFF by the configuration parameter IcuEdgeCountApi.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

configuration parameter IcuEdgeCountApi.c

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function disables the counting of edges of the given channel.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

*Upstream requirements:* [SRS\\_Icu\\_12433](#page-15-13)

<span id="page-51-2"></span>**[SWS\_Icu\_00079]**

given channel.c

<span id="page-51-0"></span>**[SWS\_Icu\_00103]**

[CHANNEL](#page-19-7).c

<span id="page-51-1"></span>**[SWS\_Icu\_00399]**

c

<span id="page-52-1"></span>**8.3.19 Icu\_GetEdgeNumbers**

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Icu.h

*Upstream requirements:* [SRS\\_Icu\\_12434](#page-15-14)

the last call of [Icu\\_ResetEdgeCount](#page-45-0).c

<span id="page-52-3"></span>**[SWS\_Icu\_00080]**

<span id="page-52-2"></span>**[SWS\_Icu\_00104]**

c

*Sync/Async* Synchronous

*Service Name* Icu\_GetEdgeNumbers

<span id="page-52-4"></span>)

*Reentrancy* Reentrant (limited according to ICU050)

*Description* This function reads the number of counted edges.

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

ON/OFF by the configuration parameter: ICU\_EDGE\_COUNT\_API.c

configuration parameter: Icu\_EDGE\_COUNT\_API.c

[EdgeNumbers](#page-52-0) shall return "0" if an error is detected.c

**[SWS\_Icu\_00207] Definition of API function Icu\_GetEdgeNumbers** d

<span id="page-52-0"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Return value* [Icu\\_EdgeNumberType](#page-25-6) Abstract return type to cover different microcontrollers.

dThe function [Icu\\_GetEdgeNumbers](#page-52-0) shall read the number of counted edges after

dThe function [Icu\\_GetEdgeNumbers](#page-52-0) shall be pre compile time configurable by the

**[SWS\_Icu\_00333]** dThe function [Icu\\_GetEdgeNumbers](#page-52-0) shall be configurable

**[SWS\_Icu\_00174]** dIf development error detection is enabled, the function [Icu\\_Get-](#page-52-0)[EdgeNumbers](#page-52-0) shall check the parameter [Channel](#page-52-4). If [Channel](#page-52-4) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_EDGE\_COUNTER), the function [Icu\\_GetEdgeNumbers](#page-52-0) shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7).c

**[SWS\_Icu\_00175]** dIf development error detection is enabled the function [Icu\\_Get-](#page-52-0)

53 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00332]** dThe function [Icu\\_GetEdgeNumbers](#page-52-0) shall be re-entrant.c

*Syntax* [Icu\\_EdgeNumberType](#page-25-6) Icu\_GetEdgeNumbers (

<span id="page-53-1"></span>**[SWS\_Icu\_00400]**

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

<span id="page-53-0"></span>**8.3.20 Icu\_StartSignalMeasurement**

*Service Name* Icu\_StartSignalMeasurement

<span id="page-53-3"></span>)

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

first after the call of this service.c

state for the given channel to [ICU\\_IDLE](#page-22-4).c

c

entrant.c

*Sync/Async* Asynchronous

*Syntax* void Icu\_StartSignalMeasurement (

*Reentrancy* Reentrant (limited according to ICU050)

*Description* This function starts the measurement of signals.

<span id="page-53-2"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

**[SWS\_Icu\_00208] Definition of API function Icu\_StartSignalMeasurement** d

**[SWS\_Icu\_00334]** dThe function [Icu\\_StartSignalMeasurement](#page-53-2) shall be re-

**[SWS\_Icu\_00140]** dThe function [Icu\\_StartSignalMeasurement](#page-53-2) shall start the measurement of signals beginning with the configured default start edge which occurs

**[SWS\_Icu\_00141]** dThe function [Icu\\_StartSignalMeasurement](#page-53-2) shall only be

**[SWS\_Icu\_00146]** dThe function [Icu\\_StartSignalMeasurement](#page-53-2) shall reset the

**[SWS\_Icu\_00142]** dThe function [Icu\\_StartSignalMeasurement](#page-53-2) shall be precompile time configurable by the configuration parameter IcuSignalMeasurementApi.c

54 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

available in Measurement Mode "ICU\_MODE\_SIGNAL\_MEASUREMENT".c

**[SWS\_Icu\_00335]** dThe function [Icu\\_StartSignalMeasurement](#page-53-2) shall be config-

**[SWS\_Icu\_00176]** dIf development error detection is enabled, the function [Icu\\_StartSignalMeasurement](#page-53-2) shall check the parameter [Channel](#page-53-3). If [Channel](#page-53-3) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_SIGNAL\_MEASUREMENT), the function [Icu\\_StartSignalMeasure-](#page-53-2)

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

**[SWS\_Icu\_00209] Definition of API function Icu\_StopSignalMeasurement** d

urable ON/OFF by the configuration parameter IcuSignalMeasurementApi.c

[ment](#page-53-2) shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

<span id="page-54-0"></span>**8.3.21 Icu\_StopSignalMeasurement**

*Service Name* Icu\_StopSignalMeasurement

<span id="page-54-3"></span>)

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

c

entrant.c

*Sync/Async* Synchronous

*Syntax* void Icu\_StopSignalMeasurement (

*Reentrancy* Reentrant (limited according to ICU050)

measurement of signals of the given channel.c

<span id="page-54-2"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function stops the measurement of signals of the given channel.

**[SWS\_Icu\_00336]** dThe function [Icu\\_StopSignalMeasurement](#page-54-2) shall be re-

**[SWS\_Icu\_00143]** dThe function [Icu\\_StopSignalMeasurement](#page-54-2) shall stop the

**[SWS\_Icu\_00144]** dThe function [Icu\\_StopSignalMeasurement](#page-54-2) shall only be avail-

55 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

able in Measurement Mode: "ICU\_MODE\_SIGNAL\_MEASUREMENT".c

<span id="page-54-1"></span>**[SWS\_Icu\_00401]**

**[SWS\_Icu\_00145]** dThe function [Icu\\_StopSignalMeasurement](#page-54-2) shall be pre compile time configurable by the configuration parameter IcuSignalMeasurementApi.c

**[SWS\_Icu\_00337]** dThe function [Icu\\_StopSignalMeasurement](#page-54-2) shall be config-

**[SWS\_Icu\_00177]** dIf development error detection is enabled the function [Icu\\_StopSignalMeasurement](#page-54-2) shall check the parameter [Channel](#page-54-3). If [Channel](#page-54-3) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_SIGNAL\_MEASUREMENT), the function [Icu\\_StopSignalMeasure-](#page-54-2)

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

urable ON/OFF by the configuration parameter IcuSignalMeasurementApi.c

[ment](#page-54-2) shall raise development error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7).c

**[SWS\_Icu\_00210] Definition of API function Icu\_GetTimeElapsed** d

<span id="page-55-0"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function reads the elapsed Signal Low Time for the given channel.

**[SWS\_Icu\_00338]** dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall be re-entrant.c

56 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

*Syntax* [Icu\\_ValueType](#page-23-2) Icu\_GetTimeElapsed (

*Reentrancy* Reentrant (limited according to ICU050)

*Return value* [Icu\\_ValueType](#page-23-2) see Description

<span id="page-55-2"></span>**[SWS\_Icu\_00402]**

<span id="page-55-1"></span>**8.3.22 Icu\_GetTimeElapsed**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Icu.h

c

*Sync/Async* Synchronous

*Service Name* Icu\_GetTimeElapsed

<span id="page-55-3"></span>)

<span id="page-56-2"></span>**[SWS\_Icu\_00081]**

<span id="page-56-1"></span>**[SWS\_Icu\_00082]**

<span id="page-56-3"></span>**[SWS\_Icu\_00083]**

again.c

<span id="page-56-0"></span>**[SWS\_Icu\_00105]**

rising edge of the channel.c

falling edge of the channel.c

requested time has been captured.c

**Hint**: See Figure [9.19,](#page-82-0) Letter "A" for more details.

**Hint**: See Figure [9.19,](#page-82-0) Letter "B" for more details.

**Hint**: See Figure [9.19,](#page-82-0) Letter "D" for more details.

configuration parameter IcuGetTimeElapsedApi.c

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

*Upstream requirements:* [SRS\\_SPAL\\_12063,](#page-16-9) [SRS\\_Icu\\_12442](#page-15-15)

*Upstream requirements:* [SRS\\_SPAL\\_12063,](#page-16-9) [SRS\\_Icu\\_12435](#page-15-16)

*Upstream requirements:* [SRS\\_SPAL\\_12063,](#page-16-9) [SRS\\_Icu\\_12443](#page-16-14)

edges of the channel. The period start edge is configurable.c

capturing of a requested time is ongoing and not finished.c

dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall read the elapsed Signal Low Time for the given channel that is configured in Measurement Mode "Signal Measurement, Signal Low Time". The elapsed time is measured between a falling edge and the consecutive

dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall read the elapsed Signal High Time for the given channel that is configured in Measurement Mode "Signal Measurement, Signal High Time". The elapsed time is measured between a rising edge and the consecutive

dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall read the elapsed Signal Period Time for the given channel that is configured in Measurement Mode "Signal Measurement, Signal Period Time". The elapsed time is measured between consecutive rising (or falling)

**[SWS\_Icu\_00136]** dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall return "0" in case no

**[SWS\_Icu\_00339]** dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall return "0" in case the

**[SWS\_Icu\_00340]** dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall return "0" in case a captured time was already returned once by this service and this service is called

dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall be pre compile time configurable by the

57 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**[SWS\_Icu\_00341]** dThe function [Icu\\_GetTimeElapsed](#page-55-0) shall be configurable

**[SWS\_Icu\_00178]** dIf development error detection is enabled, the parameter [Channel](#page-55-3) shall be checked by this service. If [Channel](#page-55-3) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_SIGNAL\_MEASUREMENT), then the error [ICU\\_-](#page-19-7)

**[SWS\_Icu\_00179]** dIf development error detection is enabled and an error is detected

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

**[SWS\_Icu\_00211] Definition of API function Icu\_GetDutyCycleValues** d

[Icu\\_DutyCycleType\\*](#page-24-3) DutyCycleValues

*Parameters (out)* DutyCycleValues Pointer to a buffer where the results (high time and period time)

**[SWS\_Icu\_00342]** dThe function [Icu\\_GetDutyCycleValues](#page-57-0) shall be re-entrant.c

58 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

*Description* This function reads the coherent active time and period time for the given ICU Channel.

<span id="page-57-4"></span>shall be placed.

<span id="page-57-0"></span>[Icu\\_ChannelType](#page-22-5) Channel,

*Parameters (in)* Channel Numeric identifier of the ICU channel

ON/OFF by the configuration parameter IcuGetTimeElapsedApi.c

[E\\_PARAM\\_CHANNEL](#page-19-7) shall be reported to the Default Error Tracer.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

this service shall return "0".c

<span id="page-57-1"></span>**8.3.23 Icu\_GetDutyCycleValues**

*Service Name* Icu\_GetDutyCycleValues

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Return value* None

*Available via* Icu.h

c

*Sync/Async* Synchronous

<span id="page-57-3"></span>)

*Syntax* void Icu\_GetDutyCycleValues (

*Reentrancy* Reentrant (limited according to ICU050)

<span id="page-57-2"></span>**[SWS\_Icu\_00403]**

<span id="page-58-1"></span>**[SWS\_Icu\_00084]**

is called again.c

<span id="page-58-0"></span>**[SWS\_Icu\_00106]**

error [ICU\\_E\\_PARAM\\_CHANNEL](#page-19-7).c

*Upstream requirements:* [SRS\\_Icu\\_12436](#page-15-17)

Measurement, Duty Cycle Values".c

no coherent active- and period time has been captured.c

tured value shall be stored until a new value is captured).c

**Hint**: See Figure [9.19,](#page-82-0) Letter "A" for more details.

**Hint**: See Figure [9.19,](#page-82-0) Letter "B" for more details.

**Hint**: See Figure [9.19,](#page-82-0) Letter "D" for more details.

*Upstream requirements:* [SRS\\_BSW\\_00410,](#page-15-3) [SRS\\_BSW\\_00171](#page-14-6)

the configuration parameter IcuGetDutyCycleValuesApi.c

ON/OFF by the configuration parameter IcuGetDutyCycleValuesApi.c

dThe function [Icu\\_GetDutyCycleValues](#page-57-0) shall read the coherent active time and period time for the given ICU Channel, if it is configured in Measurement Mode "Signal

**[SWS\_Icu\_00137]** dThe function [Icu\\_GetDutyCycleValues](#page-57-0) shall return "0" in case

**[SWS\_Icu\_00343]** dThe function [Icu\\_GetDutyCycleValues](#page-57-0) shall return "0" in case the capturing of a requested high- and period time is ongoing and not finished (meant: the function shall return "0" until the first valid value has been captured and the cap-

**[SWS\_Icu\_00344]** dThe function [Icu\\_GetDutyCycleValues](#page-57-0) shall return "0" in case captured duty cycle values were already returned once by this service and this service

dThe function [Icu\\_GetDutyCycleValues](#page-57-0) shall be pre compile time configurable by

**[SWS\_Icu\_00345]** dThe function [Icu\\_GetDutyCycleValues](#page-57-0) shall be configurable

**[SWS\_Icu\_00180]** dIf development error detection is enabled: the function [Icu\\_Get-](#page-57-0)[DutyCycleValues](#page-57-0) shall check the parameter [Channel](#page-57-3). If [Channel](#page-57-3) is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_SIGNAL\_MEASUREMENT, Duty Cycle Values), the function [Icu\\_GetDutyCycleValues](#page-57-0) shall raise development

**[SWS\_Icu\_00181]** dIf development error detection is enabled, the function [Icu\\_Get-](#page-57-0)[DutyCycleValues](#page-57-0) shall check the parameter [DutyCycleValues](#page-57-4). If [DutyCycle-](#page-57-4)

59 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

[Values](#page-57-4) is invalid, the function [Icu\\_GetDutyCycleValues](#page-57-0) shall raise development

dIf development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](#page-19-5) when the function [Icu\\_Init](#page-27-0) has not been called.c

error [ICU\\_E\\_PARAM\\_POINTER](#page-19-1).c

<span id="page-59-1"></span>**8.3.24 Icu\_GetVersionInfo**

*Service ID [hex]* 0x12

*Return value* None

*Available via* Icu.h

c

fails.c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Icu\_GetVersionInfo

*Syntax* void Icu\_GetVersionInfo (

)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-7) [SRS\\_BSW\\_00406](#page-14-8)

**[SWS\_Icu\_00212] Definition of API function Icu\_GetVersionInfo** d

*Description* This function returns the version information of this module.

<span id="page-59-0"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Icu\_00356]** dIf development error detection for the Icu module is enabled: The function [Icu\\_GetVersionInfo](#page-59-0) shall check the parameter versioninfo for not being NULL and shall raise the development error code [ICU\\_E\\_PARAM\\_VINFO](#page-19-11) if the check

60 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-59-2"></span>**[SWS\_Icu\_00404]**

<span id="page-60-0"></span>**8.3.25 [Icu\\_DisableNotificationAsync](#page-60-3)**

*Service Name* Icu\_DisableNotificationAsync

)

*Reentrancy* Reentrant (limited according to ICU050)

<span id="page-60-1"></span>**8.3.26 [Icu\\_EnableNotificationAsync](#page-60-4)**

*Service Name* Icu\_EnableNotificationAsync

)

*Syntax* void Icu\_EnableNotificationAsync (

*Reentrancy* Non Reentrant Reentrant (limited according to ICU050)

*Description* This function enables the notification on the given channel.

<span id="page-60-4"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel.

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Icu.h

layer modules.

<span id="page-60-2"></span>**8.4 Callback notifications**

*Sync/Async* Asynchronous

c

c

*Sync/Async* Asynchronous

*Syntax* void Icu\_DisableNotificationAsync (

*Description* This function disables the notification of a channel.

<span id="page-60-3"></span>[Icu\\_ChannelType](#page-22-5) Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel.

**[SWS\_Icu\_91002] Definition of API function Icu\_DisableNotificationAsync** d

**[SWS\_Icu\_91003] Definition of API function Icu\_EnableNotificationAsync** d

Since the ICU is a driver module, it doesn't provide any callback functions for lower

61 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

been configured then this callout shall be called.

wakeup sources. It will pass the argument to the integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same interrupt.

<span id="page-61-0"></span>**8.5 Scheduled functions**

<span id="page-61-1"></span>**8.6 Expected interfaces**

<span id="page-61-2"></span>**8.6.1 Mandatory Interfaces**

tionality of the module.

<span id="page-61-3"></span>**8.6.2 Optional Interfaces**

of the module.

In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

This chapter defines all interfaces, which are required, in order to fulfill the core func-

**[SWS\_Icu\_91001] Definition of mandatory interfaces required by module Icu** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces which are required to fulfil an optional functionality

**[SWS\_Icu\_00213] Definition of optional interfaces requested by module Icu** d

EcuM\_CheckWakeup EcuM.h This function can be called to check the given

Det\_ReportError Det.h Service to report development errors.

The service EcuM\_CheckWakeup will be called if all of the following are true:

62 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

None.

c

c

<span id="page-62-3"></span>• **[SWS\_Icu\_00055]**

<span id="page-62-5"></span>• **[SWS\_Icu\_00056]**

<span id="page-62-6"></span>• **[SWS\_Icu\_00057]**

<span id="page-62-2"></span>**8.6.3 Configurable interfaces**

<span id="page-62-7"></span>**[SWS\_Icu\_00119]**

<span id="page-62-4"></span>**[SWS\_Icu\_00018]**

*Upstream requirements:* [SRS\\_SPAL\\_12069,](#page-16-15) [SRS\\_BSW\\_00410](#page-15-3)

dA wakeup event occurs on a wakeup capable ICU channel.c

<span id="page-62-0"></span>**[SWS\_Icu\_00228]** dEcuM\_CheckWakeup shall be called within the Interrupt Service

<span id="page-62-1"></span>**[SWS\_Icu\_00229]** dThe ISR's, providing the wakeup events, shall be responsible for

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kinds of inter-

dThe ISRs shall reset the interrupt flags (if needed by hardware) and call the corre-

dThe Icu notification functions shall be configurable as function pointers within the ini-

63 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Routine servicing the ICU channel wakeup event on wakeup-capable channel.c

*Upstream requirements:* [SRS\\_SPAL\\_12069](#page-16-15)

*Upstream requirements:* [SRS\\_SPAL\\_12069](#page-16-15)

resetting the interrupt flags if required by hardware.c

faces are not fixed because they are configurable.

*Upstream requirements:* [SRS\\_SPAL\\_12129](#page-16-16)

*Upstream requirements:* [SRS\\_SPAL\\_12056](#page-16-17)

tialization data structure ([Icu\\_ConfigType](#page-22-0)).c

sponding notification functions.c

dThe module is in mode ICU\_MODE\_SLEEPc

dThe static configuration parameter IcuReportWakeupSource is set to "ON"c

<span id="page-63-0"></span>**[SWS\_Icu\_00187]**

**tion\_<Channel>** d

*Upstream requirements:* [SRS\\_BSW\\_00359](#page-14-10)

*Service Name* Icu\_SignalNotification\_<Channel>

*Sync/Async* Synchronous

*Available via* Icu\_Externals.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-63-3"></span>**[SWS\_Icu\_00021]**

<span id="page-63-2"></span>**[SWS\_Icu\_00044]**

<span id="page-63-1"></span>**[SWS\_Icu\_00042]**

c

void )

*Syntax* void Icu\_SignalNotification\_<Channel> (

dThe Icu module's notification functions shall have no parameters and no return value.c

**[SWS\_Icu\_00214] Definition of configurable interface Icu\_SignalNotifica-**

*Reentrancy* Reentrancy of interface not relevant for this module. (in general it is in this case not reentrant).

*Description* According to the last call of Icu\_EnableNotification, this notification function to be called if the

**[SWS\_Icu\_00348]** dRe-entrancy of operation Icu\_SignalNotification\_<Channel> is not

dAccording to the last call of [Icu\\_EnableNotification](#page-38-3), the Icu module shall call the notification function Icu\_SignalNotification\_<Channel> if the requested signal edge

dOnly those edge notifications shall be provided, which are supported by hardware.c

dAfter a call of [Icu\\_DisableNotification](#page-37-4), the Icu module shall not call the notifi-

64 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

relevant for this module (In general it is in this case not re-entrant).c

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-16-7) [SRS\\_Icu\\_12369](#page-15-18)

(rising / falling / both edges) occurs (once per edge).c

cation function Icu\_SignalNotification\_<Channel>.c

*Upstream requirements:* [SRS\\_Icu\\_12305](#page-15-6)

*Upstream requirements:* [SRS\\_Icu\\_12305](#page-15-6)

requested signal edge (rising / falling / both edges) occurs (once per edge).

<span id="page-64-0"></span>**[SWS\_Icu\_00215] Definition of configurable interface Icu\_TimestampNotifica-**

*Reentrancy* Reentrancy of interface not relevant for this module. (in general it is in this case not reentrant).

*Description* This notification to be called if the number of requested timestamps (Notification interval > 0)

**[SWS\_Icu\_00349]** dRe-entrancy of the Icu\_TimestampNotification\_<Channel> is not

**[SWS\_Icu\_00216]** dThe Icu module shall call the notification Icu\_TimestampNotification\_<Channel> if the number of requested timestamps (Notification interval > 0) are acquired and if the notification has been enabled by the

**[SWS\_Icu\_00217]** dAfter a call of [Icu\\_DisableNotification](#page-37-4) the Icu module shall

**[SWS\_Icu\_00218]** dThe Icu module's notification Icu\_TimestampNotification\_<Channel>

65 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

relevant for this module (in general it is in this case not re-entrant).c

NOT call the notification Icu\_TimestampNotification\_<Channel>.c

depends on pre-processor switch IcuTimestampApi.c

are acquired and if the notification has been enabled by the call of Icu\_EnableNotification().

**tion\_<Channel>**

d

c

*Upstream requirements:* [SRS\\_Icu\\_12444](#page-16-18)

*Sync/Async* Synchronous

*Available via* Icu\_Externals.h

call of [Icu\\_EnableNotification](#page-38-3).c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Service Name* Icu\_TimestampNotification\_<Channel>

void )

*Syntax* void Icu\_TimestampNotification\_<Channel> (

ICU Driver

ICU Driver

<span id="page-65-0"></span>**9 Sequence diagrams**

-

EcuM

- -

 - - !

EcuM

<span id="page-65-3"></span>**9.3 Check Wakeup Events**

specification [\[4\]](#page-11-6).

 - 

-

 

-

 - 

> --

-

 

-

**Figure 9.2: De-Initialization of the ICU driver**

**Note**: The Sequence charts for the ICU can be found in the ECU State Manager

66 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Icu\_DeInit()

return()

 -   

  -

!  

 

Icu\_Int(ConfigPtr)

return()

 -

**Figure 9.1: Initialization of the ICU driver**

 

 -

> !

 

<span id="page-65-1"></span>**9.1 Icu\_Init**

<span id="page-65-2"></span>**9.2 Icu\_DeInit**

EcuM Icu User (e.g. SW-C) Icu Driver

Icu\_Init(ConfigPtr)

return()

-

-

 

 -

 

 -

 

 

Icu\_SetActivationCondition(Channel #1, ICU\_FALLING\_EDGE)

Icu\_EnableWakeup(Channel #2)

Icu\_SetActivationCondition(Channel #2, ICU\_RISING\_EDGE)

Icu\_EnableNotification(Channel #1)

Icu\_EnableNotification(Channel #2)

Icu\_SignalNotification\_Channel2(void)

Icu\_SignalNotification\_Channel1(void)

Icu\_SetMode(ICU\_MODE\_SLEEP)

Icu\_SetMode()

**Figure 9.3: Enabled notifications in SLEEP mode**

67 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Icu\_SetMode(Mode:= ICU\_MODE\_NORMAL)

EcuM\_SetWakeupEvent(Channel #2)

Icu\_CheckWakeup(Channel #2)

EcuM\_CheckWakeup(Channel #2)

EcuM\_SetWakeupEvent(Channel #2)

Icu\_CheckWakeup(Channel #2) EcuM\_CheckWakeup(Channel #2)

<span id="page-66-0"></span>**9.4 Icu\_SetMode**

  !

" -

Falling edge notification

Rising edge notification

Wakeup event detected

-

"  #\$%&#\$'()

 

 " #'&,\$'-#.(/&,#\$'& <sup>0</sup> \$

 

"  
\* + -

"  
\* + -

 

Icu\_EnableWakeup(Channel #2)

EcuM ICU User (e.g. SW-C) Icu Driver

Icu\_Init(ConfigPtr)

-

ICU\_FALLING\_EDGE)

ICU\_RISING\_EDGE)

  !

Falling edge notification

Rising edge notification

Rising edge notification

" -

-

"  #\$%&#\$'()

 

 

 

" #'&,\$'-#.(/&,#\$'& <sup>0</sup> \$11

"  \* + -

"  \* + -

 

Icu\_SetActivationCondition(Channel #1,

Icu\_SetActivationCondition(Channel #2,

 

Icu\_SignalNotification\_Channel2

Icu\_SignalNotification\_Channel1

Icu\_EnableNotification(Channel

Icu\_EnableNotification(Channel

 -

 -

 -

Icu\_SignalNotification\_Channel2

 

 -

 -

+.+ -

(void)

Icu\_SetMode(ICU\_MODE\_SLEEP)

(void)

(void)

#2)

#1)

#'&,\$'-#.(/&,#\$'& <sup>00</sup> \$11

-

&-#-

**Figure 9.4: Disabled reporting of wakeup sources in SLEEP mode**

68 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

EcuM ICU User (e.g. SW-C) Icu Driver

Icu\_Init(ConfigPtr)

return()

 

Icu\_SetActivationCondition(Channel #2, ICU\_RISING\_EDGE)

Icu\_EnableNotification(Channel #1)

Icu\_SetActivationCondition(Channel #1, ICU\_FALLING\_EDGE)

Icu\_EnableWakeup(Channel #2)

Icu\_EnableNotification(Channel #2)

 

Icu\_DisableNotification(Channel #2)

Icu\_SignalNotification\_Channel2(void)

Icu\_SignalNotification\_Channel1(void)

 -

 -

 -

 

 

 -

-

Icu\_SetMode(ICU\_MODE\_SLEEP)

 -

**Figure 9.5: Disabled edge notification in SLEEP mode**

69 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

EcuM\_CheckWakeup(Channel#2)

Icu\_CheckWakeup(Channel#2)

EcuM\_CheckWakeup(Channel#2)

Icu\_CheckWakeup(Channel#2)

EcuM\_SetWakeupEvent(Channel#2) EcuM\_SetWakeupEvent(Channel#2)

 1 1- 

  !

" -

Falling edge notification

Rising edge notification

Valid wakeup event detected

-

"  #\$%&#\$'()

 

 " #'&,\$'-#.(/&, #\$'& <sup>0</sup> \$

 

"  \* + -

"  \* + -

EcuM ICU User Icu Driver

Icu\_Init(&configPtr)

return()

-

  !

" -

Falling edge notification

Valid wakeup event detected

-

"  #\$%&#\$'()

 

 " #'&,\$'-#.(/&,#\$'& <sup>0</sup> \$

 

"  \* + -

"  \* + -

 

 

Icu\_SetActivationCondition(Channel #1, ICU\_FALLING\_EDGE)

Icu\_EnableWakeup(Channel #2)

Icu\_SetActivationCondition(Channel #2, ICU\_RISING\_EDGE)

Icu\_EnableNotification(Channel #1)

 

Icu\_SignalNotification\_Channel1(void)

Icu\_EnableWakeup(Channel #2)

 -

 \$- 

 

 -

-

 -

**Figure 9.6: Un-Enabled reporting of notifications in SLEEP mode** 70 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

 -

EcuM\_CheckWakeup(Channel#2)

Icu\_CheckWakeup(Channel#2)

EcuM\_SetWakeupEvent(Channel#2)

EcuM\_SetWakeupEvent(Channel#2)

Icu\_CheckWakeup(Channel#2)

EcuM\_CheckWakeup(Channel#2)

Icu\_SetMode(ICU\_MODE\_SLEEP)

 -

 1 1-

ICU User ICU Driver

Icu\_Init(ConfigPtr)

return()

Icu\_EnableWakeup(Channel #1)

'
 ! 
 + # 3

Icu\_EnableNotification(Channel

Icu\_EnableNotification(Channel

% 

#1)

#2)

Icu\_DisableWakeup(Channel #1)

Icu\_SetMode(ICU\_MODE\_SLEEP)

 %

 &

<sup>4</sup>

EcuM\_CheckWakeup(WakeupSource)

(void)

**Figure 9.7: Disabling of wakeup-capabilities**

71 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<sup>4</sup> #
\$ ,&%


' ' &%
 %

 

Icu\_SignalNotification\_Channel2

 #
\$ & -

) 5 3

 !

 %
 

<span id="page-70-0"></span>**9.5 Icu\_DisableWakeup**

 -

 ! &%
 #
\$ , (

 + &%
 #
\$ , (

Request for disableing the wake-up capability of ICU

Wakeup capability of ICU channel #1 will be disabled.

-./012) (

 !" #
\$ %

 " &


 +" #
\$ %

 " &



 ' ( -


 ' ( -

 

 

-

-

% -

-

 -

& -

channel #1 is stored

Wake-up notification is called.

Rising edge notification

Ecu State Manager

)\*\*

)\*\*

ICU User ICU Driver

'
 ! <sup>+</sup> # 3

Icu\_EnableNotification(Channel #2)

Icu\_EnableNotification(Channel #1)

% 

Icu\_EnableWakeup(Channel #2)

Icu\_SetMode(ICU\_MODE\_SLEEP)

return()

Icu\_Init(ConfigPtr)

 %

&  

Icu\_EnableWakeup(Channel #1)

Icu\_SetMode(ICU\_MODE\_SLEEP)

EcuM\_CheckWakeup(WakeupSource)

(void)

**Figure 9.8: Enabling of wakeup-capabilities**

72 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

 #\$

<sup>4</sup>

<sup>4</sup> 

(void)

EcuM\_CheckWakeup(WakeupSource)

 &

#
\$ ,&%


#
\$ "

%  5 5 -

Icu\_SignalNotification\_Channel1

' ' &%
 %

 

Icu\_SignalNotification\_Channel2

 #
\$ & -

) 5 3

 !

 %
 

<span id="page-71-0"></span>**9.6 Icu\_EnableWakeup**

 -

 ! &%
 #
\$ , (

 + &%
 #
\$ , (

-./012) (

 !" #
\$ %

 " &


 +" #
\$ %

 " &


Request for enabling the wake-up capability of ICU

Wakeup capability of ICU channel #1 will be disabled.


 ' ( -


 ' ( -

 

 

)\*\*

)\*\*

-

-

% -

-

 -

& -

channel #2 is stored

Wake-up notification is called.

Wakeup notification is called.

Rising edge notification

Re-enable the wake-up capability of Channel #1.

Rising edge notification

Ecu State Manager

EcuM ICU User Icu Driver

return()

Icu\_Init(ConfigPtr)

#1)

(void)

(void)

(void)

Icu\_EnableNotification(Channel

Icu\_SignalNotification\_Channel1

Icu\_SignalNotification\_Channel1

Icu\_SignalNotification\_Channel1

Icu\_SignalNotification\_Channel1

()

**Figure 9.9: Setting up the activation condition for a channel**

73 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Icu\_SetActivationCondition(Channel #1,

Icu\_SetActivationCondition(Channel #1,

ICU\_FALLING\_EDGE)

ICU\_RISING\_EDGE)

<span id="page-72-0"></span>**9.7 Icu\_SetActivationCondition**

!"#\$%#&

-

-

 

Rising edge notification

Falling edge notification

Falling edge notification

Rising edge notification


 -

 

EcuM ICU User ICU Driver -

Icu\_Init(ConfigPtr)

return()

-

 

'( '(
(

**Figure 9.10: Disabling of the notification for a channel**

74 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

 )

Icu\_SignalNotification\_Channel1()

Icu\_DisableNotification(Channel #1)

Icu\_SignalNotification\_Channel1()

Icu\_EnableNotification(Channel #1)


 -

!"#\$%#&

 

<span id="page-73-0"></span>**9.8 Icu\_DisableNotification**

Falling Edge Notification

Rising Edge Notification

Disables all notifications for

this channel

EcuM ICU User ICU Driver

return()

Icu\_SetActivationCondition(Channel,

(Channel)

Icu\_EnableNotification

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

Icu\_Init(ConfigPtr)

 

Icu\_SetActivationCondition(Channel,

ICU\_RISING\_EDGE)

(void)

ICU\_FALLING\_EDGE)

Icu\_SetActivationCondition(Channel,

(void)

**Figure 9.11: Enabling of the edge-notification for a channel**

75 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

(void)

(void)

 - 

 

 -

 - 

-

 -

ICU\_BOTH\_EDGES)

<span id="page-74-0"></span>**9.9 Icu\_EnableNotification**

Falling Edge Notification

Rising Edge Notification

Rising Edge Notification

Falling Edge notification

EcuM ICU User ICU Driver

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

Icu\_DisableNotification

(Channel)

Icu\_EnableNotification

(Channel)

Icu\_SetActivationCondition(Channel,

Icu\_Init(ConfigPtr)

return()

ICU\_BOTH\_EDGES)

(void)

(void)

 ! " # \$#!% # & #'' ! ()\* #\$'# '! # % + (

" #\$'# !,)

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

Icu\_EnableNotification

(Channel)

(void)

**Figure 9.12: Re-enabling of the notification for a channel** 76 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

(void)

-

 - 

 -

 

Falling Edge Notification

Rising Edge Notification

Re-enabling of the edgenotification....

Falling Edge notification

Rising Edge Notification

 

 -

-

 

No notification is called because of NULL-pointer

<span id="page-76-0"></span>**9.10 Icu\_GetInputState**

<span id="page-76-1"></span>**9.11 Icu Timestamping**

services.

EcuM ICU User ICU Driver

return()

Icu\_Init(ConfigPtr)

 !

Icu\_SetActivationCondition(Channel,

Icu\_EnableNotification (Channel)

ICU\_FALLING\_EDGE)

 -

return(ICU\_IDLE)

**Figure 9.13: Polling of the channel status**

The following figure shall show the interactions between the different timestamp API-

77 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Icu\_GetInputState(Channel)

return(ICU\_ACTIVE)

Icu\_GetInputState(Channel)

! 

%!% 

"# \$

configuration.

 

-

EcuM ICU User Application Buffer ICU Driver :Hardware

return(3)

The Timestamping in general is shown in the following figure:

**Figure 9.14: Overview of the timestamping functionality of the ICU driver**

78 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Icu\_GetTimestampIndex(Channel #1)

Icu\_StopTimestamp(Channel #1)

Icu\_Init(ConfigPtr)

return()

Icu\_SetActivationCondition(Channel #1, ICU\_FALLING\_EDGE)

Icu\_StartTimestamp(Channel #1, \*BufferPtr, BufferSize,

NotifyInterval)

 

 -

-

capture value()

capture value()

capture value()

 

 

Interrupt()

Interrupt()

Interrupt()

 

**Figure 9.15: Timestamping overview**

79 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

EcuM ICU User Global buffer ICU Driver :Hardware

Icu\_Init(ConfigPtr)

return()

Icu\_SetActivationCondition(Channel #1, ICU\_RISING\_EDGE)

-

count edge()

count edge()

count edge()

Icu\_GetEdgeNumbers(Channel #1)

return(0)

**Figure 9.16: Inquire the number of counted edges**

80 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Icu\_ResetEdgeCount(Channel #1)

return (3)

Icu\_GetEdgeNumbers(Channel #1)

return(3)

Icu\_GetEdgeNumbers(Channel #1)

Icu\_DisableEdgeCount(Channel #1)

Icu\_EnableEdgeCount(Channel #1)

 

 

Interrupt()

Interrupt()

Interrupt()

 

<span id="page-79-0"></span>**9.12 Icu Edge Counting**

 

 

 -

Counter hasn't been reseted.

EcuM ICU User ICU Driver

Icu\_Init(ConfigPtr)

return()

 

-

 

return(0)

Icu\_GetTimeElapsed(Channel #1)

return(150)

Icu\_GetTimeElapsed(Channel #1)

 

  !" # \$% 

-

-

 

**Figure 9.17: Inquire the elapsed level-time of a channel**

81 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

 

 

<span id="page-80-0"></span>**9.13 Icu\_GetTimeElapsed**

Read the elapsed low time

Read again the elapsed low time

a) the signal is still low-level and b) there was no following rising

Returns "0" because

edge detected

EcuM ICU User ICU Driver

Icu\_Init(ConfigPtr)

return()

-

-

Read the period time, started with a falling edge

Read the period time, started with a falling edge

ing the "high" time of a signal.

 

**Figure 9.18: Inquire the elapsed period time of a channel**

The following example shows the exemplary behaviour before, while and after captur-

The shown behaviour is also appropriate for the service [Icu\\_GetDutyCycleValues](#page-57-0).

82 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

 

 

% 
 ! 
 -

 

  !" # ! \$ 

return(210)

Icu\_GetTimeElapsed(Channel #1)

return(100)

Icu\_GetTimeElapsed(Channel #1)

&'()) \*+&,%+,

EcuM ICU User ICU Driver

Icu\_Init(ConfigPtr)

return()

& '  '

return(0)

Icu\_GetTimeElapsed(Channel

& '  '

return(0) Icu\_GetTimeElapsed(Channel

Icu\_GetTimeElapsed(Channel

return(200)

#1)

#1)

<span id="page-82-0"></span>**Figure 9.19: Inquire the elapsed high time of a channel**

83 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

#1)

#1)

()\*+( ,-., /-0\* ,12 3\*\*) 415/67\*8

return(0)

Icu\_GetTimeElapsed(Channel

 " 

 " 

-

-

 

 

 

 

  !" # \$% 

EcuM DCValueBuffer ICU User ICU Driver

Icu\_Init(ConfigPtr)

-

-

 

**Figure 9.20: Measure the values needed for calculation of duty cycles**

84 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

 

 

\$ 
 ! 
 -

 

  !" # \$#-

# 

Icu\_Init(ConfigPtr)

%&'(%)\$()

Icu\_GetDutyCycleValues(Channel #1,

DCValueBuffer\_p)

write to buffer(ActiveTime = 50, PeriodTime = 110)

write to buffer(ActiveTime = 40, PeriodTime = 110)

DCValueBuffer\_p)

Icu\_GetDutyCycleValues(Channel #1,

<span id="page-83-0"></span>**9.14 Icu\_GetDutyCycleValues**

Read the values needed for duty cycle calculation to an application buffer.

Read the values needed for duty cycle calculation to an application buffer.

EcuM ICU User ICU Driver -

Icu\_Init(ConfigPtr)

return()

-

 

'( '(
(

**Figure 9.21: Async Disabling of the notification for a channel**

85 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

 )

Icu\_DisableNotificationAsync(Channel #1)

Icu\_SignalNotification\_Channel1()


 -

Icu\_SignalNotification\_Channel1()

Icu\_EnableNotification(Channel #1)

!"#\$%#&

 

<span id="page-84-0"></span>**9.15 Icu\_DisableNotificationAsync**

Falling Edge Notification

Rising Edge Notification

Disables all notifications for this channel

Hardware

<span id="page-85-0"></span>**9.16 Icu\_SignalNotification and Icu\_GetInputState**

-

 -

Icu\_Init()

Icu\_Init(ConfigPtr)

 -

--

-

User: Icu User Icu: Icu Hardware: ICU

-

11

00

00

Check and (reset) Flag

**Figure 9.22: Cooperative usage of notification and polling mechanism**

86 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

check and reset Flag()

Set Flag()

Icu\_GetInputState=ICU\_IDLE()

Icu\_GetInputState(return, Channel)

Icu\_GetInputState=ICU\_ACTIVE()

Icu\_GetInputState(return, Channel)

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_Channel1

Icu\_SignalNotification\_<Channel>

Icu\_EnableNotification

Icu\_SetActivationCondition(Channel,

(Channel)

Icu\_EnableNotification()

()

()

()

Activation)

 

 

 

- -

return from ISR()

Interrupt()

 

 

EcuM ICU User ICU Driver

return()

Icu\_Init(ConfigPtr)

 

 - 

 

 -

Icu\_SignalNotification\_<Channel>(void)

Icu\_SignalNotification\_<Channel>(void)

Icu\_SetActivationCondition(Channel, ICU\_RISING\_EDGE)

Icu\_SignalNotification\_<Channel>(void)

**Figure 9.23: Enabling of the edge-notification for a channel via asynchronous API**

87 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Icu\_SignalNotification\_<Channel>(void)

Icu\_SetActivationCondition(Channel, ICU\_FALLING\_EDGE)

Icu\_EnableNotificationAsync(Channel)

Icu\_SetActivationCondition(Channel, ICU\_BOTH\_EDGES)

 - 

-

 -

<span id="page-86-0"></span>**9.17 Icu\_EnableNotificationAsync**

Falling Edge Notification

Rising Edge Notification

Rising Edge Notification

Falling Edge notification

<span id="page-87-0"></span>**10 Configuration specification**

<span id="page-87-1"></span>**10.1 How to read this chapter**

ICU.

<span id="page-87-3"></span>**10.2.1 Icu**

**Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-87-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-87-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[5\]](#page-11-7).

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Icu\_00384]** dThe Icu module shall reject configurations with partition mappings

[IcuConfigSet](#page-102-1) 1 This container contains the configuration parameters and sub

[IcuOptionalApis](#page-91-1) 1 This container contains all configuration switches for configuring

88 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-87-4"></span>containers of the AUTOSAR Icu module.

optional API services of the ICU driver.

intend to leave Chapter [10.1](#page-87-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-107-0) specifies published information of the module ICU.

<span id="page-87-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-21-0)

**[ECUC\_Icu\_00357] Definition of EcucModuleDef Icu** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Icu (Input Capture Unit) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[IcuGeneral](#page-88-1) 1 Configuration of general ICU parameters.

which are not supported by the implementation.c

**Module Name** Icu

**Post-Build Variant Support** true

IcuGeneral: EcucParamConfContainerDef

IcuOptionalApis: EcucParamConfContainerDef

+container

+container

+container

<span id="page-88-1"></span>**Figure 10.1: Icu**

**[ECUC\_Icu\_00026] Definition of EcucParamConfContainerDef IcuGeneral** d

IcuConfigSet: EcucParamConfContainerDef

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-88-0"></span>**10.2.2 IcuGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** IcuGeneral **Parent Container** [Icu](#page-87-4)

**Parameter Name** IcuDevErrorDetect **Parent Container** [IcuGeneral](#page-88-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Description** Configuration of general ICU parameters.

**Parameter Name Multiplicity ECUC ID**

[IcuDevErrorDetect](#page-88-2) 1 [\[ECUC\\_Icu\\_00232\]](#page-88-3) [IcuReportWakeupSource](#page-89-0) 1 [\[ECUC\\_Icu\\_00233\]](#page-89-1) [IcuEcucPartitionRef](#page-89-2) 0..\* [\[ECUC\\_Icu\\_00358\]](#page-89-3) [IcuKernelEcucPartitionRef](#page-90-0) 0..1 [\[ECUC\\_Icu\\_00359\]](#page-90-1)

<span id="page-88-3"></span>**[ECUC\_Icu\_00232] Definition of EcucBooleanParamDef IcuDevErrorDetect** d

<span id="page-88-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

89 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**Description** Switches the development error detection and notification on or off.

4

<span id="page-89-1"></span>**[ECUC\_Icu\_00233] Definition of EcucBooleanParamDef IcuReportWakeup**

**Description** Switch for enabling Wakeup source reporting. true: Report Wakeup source. false: Do

**Link time** –

<span id="page-89-2"></span>**Post-build time** –

<span id="page-89-3"></span>**[ECUC\_Icu\_00358] Definition of EcucReferenceDef IcuEcucPartitionRef** d

**Description** Maps the ICU driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

90 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-89-0"></span>not report Wakeup source.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [IcuGeneral](#page-88-1)

**Scope / Dependency** scope: local

**Parameter Name** IcuEcucPartitionRef **Parent Container** [IcuGeneral](#page-88-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** IcuReportWakeupSource

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

c

**Source** d

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-90-1"></span>**[ECUC\_Icu\_00359] Definition of EcucReferenceDef IcuKernelEcucPartitionRef** d

**Description** Maps the ICU kernel to zero or one ECUC partitions to assign the driver kernel to a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

+parameter

+parameter

**Figure 10.2: IcuGeneral**

**[SWS\_Icu\_CONSTR\_00001]** dThe ECUC partitions referenced by IcuKernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by IcuEcucPartitionRef.c

**[SWS\_Icu\_CONSTR\_00003]** dIf IcuEcucPartitionRef references one or more ECUC partitions, IcuKernelEcucPartitionRef shall have a multiplicity of one and reference one

91 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

IcuGeneral: EcucParamConfContainerDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IcuReportWakeupSource: EcucBooleanParamDef

IcuEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

IcuKernelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

IcuDevErrorDetect: EcucBooleanParamDef defaultValue = false

the ICU driver is mapped to.

<span id="page-90-0"></span>certain core. The ECUC partition referenced is a subset of the ECUC partitions where

**Parameter Name** IcuKernelEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [IcuGeneral](#page-88-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

+container

of these ECUC partitions as well.c

**Multiplicity Configuration Class**

**Value Configuration Class**

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

c

<span id="page-91-0"></span>**10.2.3 IcuOptionalApis**

**Container Name** IcuOptionalApis

**Parent Container** [Icu](#page-87-4)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** IcuDeInitApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**[ECUC\_Icu\_00114] Definition of EcucParamConfContainerDef IcuOptionalApis** d

**Description** This container contains all configuration switches for configuring optional API services

<span id="page-91-1"></span>of the ICU driver.

**Parameter Name Multiplicity ECUC ID**

[IcuDeInitApi](#page-91-2) 1 [\[ECUC\\_Icu\\_00234\]](#page-91-3) [IcuDisableWakeupApi](#page-92-0) 1 [\[ECUC\\_Icu\\_00235\]](#page-92-1) [IcuEdgeCountApi](#page-92-2) 1 [\[ECUC\\_Icu\\_00124\]](#page-92-3) [IcuEdgeDetectApi](#page-92-4) 1 [\[ECUC\\_Icu\\_00356\]](#page-92-5) [IcuEnableWakeupApi](#page-93-0) 1 [\[ECUC\\_Icu\\_00236\]](#page-93-1) [IcuGetDutyCycleValuesApi](#page-93-2) 1 [\[ECUC\\_Icu\\_00237\]](#page-93-3) [IcuGetInputStateApi](#page-94-0) 1 [\[ECUC\\_Icu\\_00238\]](#page-94-1) [IcuGetTimeElapsedApi](#page-94-2) 1 [\[ECUC\\_Icu\\_00239\]](#page-94-3) [IcuGetVersionInfoApi](#page-94-4) 1 [\[ECUC\\_Icu\\_00240\]](#page-94-5) [IcuSetModeApi](#page-95-0) 1 [\[ECUC\\_Icu\\_00241\]](#page-95-1) [IcuSignalMeasurementApi](#page-95-2) 1 [\[ECUC\\_Icu\\_00242\]](#page-95-3) [IcuTimestampApi](#page-96-0) 1 [\[ECUC\\_Icu\\_00123\]](#page-96-1) [IcuWakeupFunctionalityApi](#page-96-2) 1 [\[ECUC\\_Icu\\_00355\]](#page-96-3)

<span id="page-91-3"></span>**[ECUC\_Icu\_00234] Definition of EcucBooleanParamDef IcuDeInitApi** d

<span id="page-91-2"></span>false: Icu\_DeInit() can not be used.

**Link time** –

**Post-build time** –

92 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**Description** Adds / removes the service Icu\_DeInit() from the code. true: Icu\_DeInit() can be used.

**Pre-compile time** X All Variants

<span id="page-92-1"></span>**[ECUC\_Icu\_00235] Definition of EcucBooleanParamDef IcuDisableWakeupApi** d

**Description** Adds / removes the service Icu\_DisableWakeup() from the code. true: Icu\_Disable

**Link time** –

**Post-build time** –

<span id="page-92-3"></span>**[ECUC\_Icu\_00124] Definition of EcucBooleanParamDef IcuEdgeCountApi** d

**Description** Adds / removes all services related to the edge counting functionality as listed below,

**Pre-compile time** X All Variants

The services listed above can not be used.

**Link time** –

**Post-build time** –

<span id="page-92-5"></span>**[ECUC\_Icu\_00356] Definition of EcucBooleanParamDef IcuEdgeDetectApi** d

**Description** Adds / removes the services related to the edge detection functionality, from the code:

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

93 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-92-4"></span>Icu\_EnableEdgeDetection() and Icu\_DisableEdgeDetection().

true: These services can be used. false: These services can not be used.

<span id="page-92-2"></span>from the code: Icu\_ResetEdgeCount(), Icu\_EnableEdgeCount(), Icu\_DisableEdge Count(), Icu\_GetEdgeNumbers(). true: The services listed above can be used. false:

<span id="page-92-0"></span>Wakeup() can be used. false: Icu\_DisableWakeup() can not be used.

**Pre-compile time** X All Variants

**Parameter Name** IcuDisableWakeupApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IcuEdgeCountApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IcuEdgeDetectApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

c

c

4

<span id="page-93-1"></span>**[ECUC\_Icu\_00236] Definition of EcucBooleanParamDef IcuEnableWakeupApi** d

**Description** Adds / removes the service Icu\_EnableWakeup() from the code. true: Icu\_Enable

**Link time** –

**Post-build time** –

<span id="page-93-3"></span>**[ECUC\_Icu\_00237] Definition of EcucBooleanParamDef IcuGetDutyCycleValues**

**Description** Adds / removes the service Icu\_GetDutyCycleValues() from the code. true: Icu\_Get

**Link time** –

**Post-build time** –

94 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**Pre-compile time** X All Variants

<span id="page-93-2"></span>DutyCycleValues() can be used. false: Icu\_GetDutyCycleValues() can not be used.

dependency: If IcuSignalMeasurementApi==false this switch shall also be set to false.

<span id="page-93-0"></span>Wakeup() can be used. false: Icu\_EnableWakeup() can not be used.

**Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** IcuEnableWakeupApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Parameter Name** IcuGetDutyCycleValuesApi

**Type** EcucBooleanParamDef

**Parent Container** [IcuOptionalApis](#page-91-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**Api** d

<span id="page-94-1"></span>**[ECUC\_Icu\_00238] Definition of EcucBooleanParamDef IcuGetInputStateApi** d

**Description** Adds / removes the service Icu\_GetInputState() from the code. true: Icu\_GetInput

**Link time** –

**Post-build time** –

<span id="page-94-3"></span>**[ECUC\_Icu\_00239] Definition of EcucBooleanParamDef IcuGetTimeElapsedApi** d

**Description** Adds / removes the service Icu\_GetTimeElapsed() from the code. true: Icu\_GetTime

**Link time** –

**Post-build time** –

<span id="page-94-5"></span>**[ECUC\_Icu\_00240] Definition of EcucBooleanParamDef IcuGetVersionInfoApi** d

**Description** Adds / removes the service Icu\_GetVersionInfo() from the code. true: Icu\_GetVersion

**Link time** –

**Post-build time** –

5

95 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-94-4"></span>Info() can be used. false: Icu\_GetVersionInfo() can not be used.

**Pre-compile time** X All Variants

<span id="page-94-2"></span>Elapsed() can be used. false: Icu\_GetTimeElapsed() can not be used.

dependency: If IcuSignalMeasurementApi==false this switch shall also be set to false.

**Pre-compile time** X All Variants

<span id="page-94-0"></span>State() can be used. false: Icu\_GetInputState() can not be used.

**Pre-compile time** X All Variants

**Parameter Name** IcuGetInputStateApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Parameter Name** IcuGetTimeElapsedApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IcuGetVersionInfoApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

<span id="page-95-0"></span>4

**Description** Adds / removes the service Icu\_SetMode() from the code. true: Icu\_SetMode() can be used. false: Icu\_SetMode() can not be used.

**Pre-compile time** X All Variants

<span id="page-95-1"></span>**[ECUC\_Icu\_00241] Definition of EcucBooleanParamDef IcuSetModeApi** d

**Link time** –

**Post-build time** –

<span id="page-95-3"></span>**[ECUC\_Icu\_00242] Definition of EcucBooleanParamDef IcuSignalMeasurement**

**Description** Adds / removes the services Icu\_StartSignalMeasurement() and Icu\_StopSignal

SignalMeasurement() can not be used.

**Link time** –

**Post-build time** –

96 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**Pre-compile time** X All Variants

<span id="page-95-2"></span>Measurement() from the code. true: Icu\_StartSignalMeasurement() and Icu\_Stop SignalMeasurement() can be used. false: Icu\_StartSignalMeasurement() and Icu\_Stop

**Scope / Dependency** scope: local

**Parameter Name** IcuSetModeApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Parameter Name** IcuSignalMeasurementApi

**Type** EcucBooleanParamDef

**Parent Container** [IcuOptionalApis](#page-91-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**Api** d

<span id="page-96-1"></span>**[ECUC\_Icu\_00123] Definition of EcucBooleanParamDef IcuTimestampApi** d

**Description** Adds / removes all services related to the timestamping functionality as listed below

**Link time** –

**Post-build time** –

<span id="page-96-3"></span>**[ECUC\_Icu\_00355] Definition of EcucBooleanParamDef IcuWakeupFunctionality**

**Description** Adds / removes the service Icu\_CheckWakeup() from the code. true: Icu\_Check

**Link time** –

**Post-build time** –

97 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-96-2"></span>Wakeup() can be used. false: Icu\_CheckWakeup() cannot be used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

can not be used.

<span id="page-96-0"></span>from the code: Icu\_StartTimestamp(), Icu\_StopTimestamp(), Icu\_GetTimestamp Index(). true: The services listed above can be used. false: The services listed above

**Parameter Name** IcuTimestampApi **Parent Container** [IcuOptionalApis](#page-91-1)

**Type** EcucBooleanParamDef

**Parameter Name** IcuWakeupFunctionalityApi

**Type** EcucBooleanParamDef

**Parent Container** [IcuOptionalApis](#page-91-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Api** d

> IcuDeInitApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

IcuSetModeApi: EcucBooleanParamDef

IcuDisableWakeupApi: EcucBooleanParamDef

IcuEnableWakeupApi: EcucBooleanParamDef

IcuTimestampApi: EcucBooleanParamDef

IcuWakeupFunctionalityApi: EcucBooleanParamDef

IcuEdgeDetectApi: EcucBooleanParamDef

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuOptionalApis: EcucParamConfContainerDef

<span id="page-97-1"></span>**Figure 10.3: IcuOptionalApis**

**[ECUC\_Icu\_00027] Definition of EcucParamConfContainerDef IcuChannel** d

+container

IcuGetInputStateApi: EcucBooleanParamDef

IcuGetTimeElapsedApi: EcucBooleanParamDef

IcuSignalMeasurementApi: EcucBooleanParamDef

IcuGetDutyCycleValuesApi: EcucBooleanParamDef

IcuGetVersionInfoApi: EcucBooleanParamDef defaultValue = false

IcuEdgeCountApi: EcucBooleanParamDef

**Container Name** IcuChannel **Parent Container** [IcuConfigSet](#page-102-1)

<span id="page-97-0"></span>**10.2.4 IcuChannel**

**Configuration Parameters**

**Included Parameters**

+parameter

**Description** Configuration of an individual ICU channel.

**Parameter Name Multiplicity ECUC ID**

[IcuChannelId](#page-98-0) 1 [\[ECUC\\_Icu\\_00354\]](#page-98-1) [IcuDefaultStartEdge](#page-98-2) 1 [\[ECUC\\_Icu\\_00222\]](#page-98-3) [IcuMeasurementMode](#page-99-0) 1 [\[ECUC\\_Icu\\_00223\]](#page-99-1) [IcuWakeupCapability](#page-100-0) 1 [\[ECUC\\_Icu\\_00224\]](#page-100-1) [IcuChannelEcucPartitionRef](#page-100-2) 0..\* [\[ECUC\\_Icu\\_00360\]](#page-100-3)

98 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

+parameter

+parameter

+parameter

+parameter

+parameter

the measurement mode is "IcuSignalEdgeDetection"

the measurement mode is "IcuSignalMeasurement"

the measurement mode is "IcuTimestamp"

<span id="page-98-0"></span>configure a wakeup capable channel

**Included Containers**

**Parameter Name** IcuChannelId **Parent Container** [IcuChannel](#page-97-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** IcuDefaultStartEdge

**Type** EcucEnumerationParamDef

Edge.

**Parent Container** [IcuChannel](#page-97-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

d

**Range**

**Container Name Multiplicity Scope / Dependency**

[IcuSignalEdgeDetection](#page-106-0) 0..1 This container contains the configuration (parameters) in case

[IcuSignalMeasurement](#page-105-0) 0..1 This container contains the configuration (parameters) in case

[IcuTimestampMeasurement](#page-104-0) 0..1 This container contains the configuration (parameters) in case

<span id="page-98-1"></span>**[ECUC\_Icu\_00354] Definition of EcucIntegerParamDef IcuChannelId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-98-3"></span>**[ECUC\_Icu\_00222] Definition of EcucEnumerationParamDef IcuDefaultStartEdge**

**Description** Configures the default-activation-edge which shall be used for this channel if there was

5

99 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Implementation Type: Icu\_ActivationType

<span id="page-98-2"></span>no activation-edge configured by the call of service Icu\_SetActivationCondition(). In case the Measurement Mode is "IcuSignalMeasurement" and the properties "Duty Cycle" or "Period" are set, the edge configured here is used as Default Period Start

ICU\_BOTH\_EDGES As default, both edges are used. ICU\_FALLING\_EDGE As default, falling edge is the used.

ICU\_RISING\_EDGE As default, rising edge is the used.

**Description** Channel Id of the ICU channel. This value will be assigned to the symbolic name derived of the IcuChannel container short name.

**Pre-compile time** X All Variants

[IcuWakeup](#page-103-0) 0..1 This container contains the configuration (parameters) needed to

4

<span id="page-99-1"></span>**[ECUC\_Icu\_00223] Definition of EcucEnumerationParamDef IcuMeasurement**

<span id="page-99-0"></span>Implementation Type: Icu\_MeasurementModeType

**Link time** –

**Value Configuration Class**

c

**Mode** d

**Range**

**Scope / Dependency** scope: local

**Parameter Name** IcuMeasurementMode

**Type** EcucEnumerationParamDef

**Description** Configures the measurement mode of this channel.

ICU\_MODE\_SIGNAL\_EDGE\_

ICU\_MODE\_SIGNAL\_ MEASUREMENT

5

100 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

DETECT

**Parent Container** [IcuChannel](#page-97-1)

**Multiplicity** 1

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

ICU\_MODE\_EDGE\_COUNTER The channnel is used to count the edges which

mode:

support this mode:

• Icu\_EnableEdgeCount() • Icu\_DisableEdgeCount() • Icu\_GetEdgeNumbers() • Icu\_ResetEdgeCount()

VountApi is switched on.

services support this mode: • Icu\_EnableNotification() • Icu\_DisableNotification() • Icu\_GetInputState()

• Icu\_GetTimeElapsed() • Icu\_GetDutyCycleValues() • Icu\_GetInputState()

• IcuGetDutyCycleValuesApi • IcuGetTimeElapsedApi

are configured by the call of the service Icu\_Set ActivationCondition(). The following API services

This mode can only be configured if IcuEdge

The channel is used for detecting the edges which are configured by the call of the service Icu\_SetActivationCondition(). The following API

The channel is used to measure different times between various configurable edges. The configuration of the period-start edges are done by configuration and cannot be changed during runtime. The following API services support this

This mode can only be configured if at least one of the following switches are set to "true":

the edges which are configured by the call of the service Icu\_SetActivationCondition(). The following API services support this mode:

This mode can only be configured if IcuTime

4

**Link time** –

<span id="page-100-0"></span>switches, which enable/disable optional API services.

<span id="page-100-1"></span>**[ECUC\_Icu\_00224] Definition of EcucBooleanParamDef IcuWakeupCapability** d

**Description** Information about the wakeup-capability of this channel. true: Channel is wakeup capable. false: Channel is not wakeup capable.

**Link time** –

<span id="page-100-3"></span>**[ECUC\_Icu\_00360] Definition of EcucReferenceDef IcuChannelEcucPartitionRef**

**Description** Maps an ICU channel to zero or multiple ECUC partitions to limit the access to this

5

101 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

the ICU driver is mapped to.

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IcuWakeupCapability

**Type** EcucBooleanParamDef

**Parameter Name** IcuChannelEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [IcuChannel](#page-97-1)

**Scope / Dependency** scope: local

**Parent Container** [IcuChannel](#page-97-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

c

c

d

ICU\_MODE\_TIMESTAMP The channel is used to capture timer values on

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-100-2"></span>channel. The ECUC partitions referenced are a subset of the ECUC partitions where

dependency: The possible measurement modes are depending on the pre-processor

• Icu\_StartTimestamp() • Icu\_StopTimestamp() • Icu\_GetTimestampIndex()

StampApi is switched on.

> ICU\_RISING\_EDGE: EcucEnumerationLiteralDef

> ICU\_FALLING\_EDGE: EcucEnumerationLiteralDef

> ICU\_BOTH\_EDGES: EcucEnumerationLiteralDef

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

IcuConfigSet: EcucParamConfContainerDef

IcuMeasurementMode:

+parameter

EcucEnumerationParamDef ICU\_MODE\_SIGNAL\_EDGE\_DETECT:

+literal

+literal

**Figure 10.4: IcuChannel**

102 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

+literal

+literal

+subContainer

+parameter

+parameter

+parameter

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

+subContainer

+subContainer

+container

+subContainer

+reference

**Value Configuration Class**

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuSignalEdgeDetection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuSignalMeasurement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuTimestampMeasurement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IcuWakeupCapability: EcucBooleanParamDef

IcuChannelId: EcucIntegerParamDef

min = 0 max = 65535

IcuMaxChannel: EcucIntegerParamDef

+literal

+literal

+literal

min = 0 max = 65535 symbolicNameValue = true

+parameter

IcuDefaultStartEdge: EcucEnumerationParamDef

EcucEnumerationLiteralDef

IcuWakeup: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ICU\_MODE\_SIGNAL\_MEASUREMENT: EcucEnumerationLiteralDef

> ICU\_MODE\_TIMESTAMP: EcucEnumerationLiteralDef

ICU\_MODE\_EDGE\_COUNTER: EcucEnumerationLiteralDef

**[SWS\_Icu\_CONSTR\_00002]** dThe ECUC partitions referenced by IcuChannelEcuc-PartitionRef shall be a subset of the ECUC partitions referenced by IcuEcucPartition-

**[SWS\_Icu\_CONSTR\_00004]** dIf IcuEcucPartitionRef references one or more ECUC partitions, IcuChannelEcucPartitionRef shall have a multiplicity of greater than one and

**[ECUC\_Icu\_00219] Definition of EcucParamConfContainerDef IcuConfigSet** d

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-102-1"></span>AUTOSAR Icu module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

Channels

[IcuMaxChannel](#page-102-2) 1 [\[ECUC\\_Icu\\_00220\]](#page-102-3)

[IcuChannel](#page-97-1) 1..\* Configuration of an individual ICU channel.

<span id="page-102-3"></span>**[ECUC\_Icu\_00220] Definition of EcucIntegerParamDef IcuMaxChannel** d

**Description** This parameter contains the number of Channels configured. It will be gathered by

Implementation Type: Icu\_ChannelType

**Link time** –

5

103 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

<span id="page-102-2"></span>tools during the configuration stage. calculationFormula = Number of configured Icu

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

reference one or several of these ECUC partitions as well.c

<span id="page-102-0"></span>**10.2.5 IcuSignalEdgeDetection**

**Container Name** IcuConfigSet

**Parameter Name** IcuMaxChannel **Parent Container** [IcuConfigSet](#page-102-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Parent Container** [Icu](#page-87-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

Ref.c

4

**[ECUC\_Icu\_00126] Definition of EcucParamConfContainerDef IcuWakeup** d

<span id="page-103-0"></span>capable channel

**Parameter Name Multiplicity ECUC ID**

[IcuChannelWakeupInfo](#page-103-1) 0..1 [\[ECUC\\_Icu\\_00231\]](#page-103-2)

<span id="page-103-1"></span>State Manager (EcuM) .

**Type** Symbolic name reference to EcuMWakeupSource

**Description** This container contains the configuration (parameters) needed to configure a wakeup

<span id="page-103-2"></span>**[ECUC\_Icu\_00231] Definition of EcucReferenceDef IcuChannelWakeupInfo** d

**Description** If the wakeup-capability is true the wakeup source referenced is transmitted to the ECU

**Link time** –

**Link time** –

**[ECUC\_Icu\_00228] Definition of EcucParamConfContainerDef IcuTimestamp**

104 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Implementation Type: reference to EcuM\_WakeupSourceType

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: IcuWakeupCapability and IcuReportWakeupSource

**Scope / Dependency** scope: local

**Container Name** IcuWakeup **Parent Container** [IcuChannel](#page-97-1)

**Parameter Name** IcuChannelWakeupInfo

**Parent Container** [IcuWakeup](#page-103-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Measurement** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**Container Name** IcuTimestampMeasurement

**Parameter Name** IcuTimestampMeasurementProperty

**Parent Container** [IcuTimestampMeasurement](#page-104-0)

**Type** EcucEnumerationParamDef

**Description** This container contains the configuration (parameters) in case the measurement mode

<span id="page-104-2"></span>**[ECUC\_Icu\_00229] Definition of EcucEnumerationParamDef IcuTimestampMea-**

Implementation Type: Icu\_TimestampBufferType

ICU\_CIRCULAR\_BUFFER After reaching the end of the buffer, the driver

ICU\_LINEAR\_BUFFER The buffer will just be filled once

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-104-1"></span>restarts at the beginning of the buffer

<span id="page-104-0"></span>is "IcuTimestamp"

**Parameter Name Multiplicity ECUC ID**

[IcuTimestampMeasurementProperty](#page-104-1) 1 [\[ECUC\\_Icu\\_00229\]](#page-104-2) [IcuTimestampNotification](#page-104-3) 0..1 [\[ECUC\\_Icu\\_00230\]](#page-104-4)

**Description** Configures the handling of the buffer in case the mode is "Timestamp"

**Link time** –

dependency: IcuMeasurementMode

<span id="page-104-4"></span>**[ECUC\_Icu\_00230] Definition of EcucFunctionNameDef IcuTimestampNotifica-**

**Description** Notification function if the number of requested timestamps (Notification interval > 0)

<span id="page-104-3"></span>5

105 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**Parent Container** [IcuChannel](#page-97-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**surementProperty** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** –

**Scope / Dependency** scope: local

**Parameter Name** IcuTimestampNotification **Parent Container** [IcuTimestampMeasurement](#page-104-0)

**Type** EcucFunctionNameDef

are acquired.

**Value Configuration Class**

c

**Range**

c

**tion** d

4

**Link time** –

**Link time** –

**[ECUC\_Icu\_00226] Definition of EcucParamConfContainerDef IcuSignalMea-**

**Description** This container contains the configuration (parameters) in case the measurement mode

<span id="page-105-2"></span>**[ECUC\_Icu\_00227] Definition of EcucEnumerationParamDef IcuSignalMeasure-**

5

106 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

Measurement". This property can not be changed during runtime. Implementation Type: Icu\_SignalMeasurementPropertyType

ICU\_DUTY\_CYCLE The channel is configured to read values which

ICU\_HIGH\_TIME The channel is configured for reading the

<span id="page-105-1"></span>are needed for calculating the duty cycle (coherent Active and Period Time).

elapsed Signal High Time

**Description** Configures the property that could be measured in case the mode is "IcuSignal

dependency: IcuTimestampApi

<span id="page-105-0"></span>is "IcuSignalMeasurement"

[IcuSignalMeasurementProperty](#page-105-1) 1 [\[ECUC\\_Icu\\_00227\]](#page-105-2)

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** IcuSignalMeasurement

**Parameter Name** IcuSignalMeasurementProperty

**Parent Container** [IcuSignalMeasurement](#page-105-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Parent Container** [IcuChannel](#page-97-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**surement** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**mentProperty** d

**Range**

4

**Link time** –

**[ECUC\_Icu\_00021] Definition of EcucParamConfContainerDef IcuSignalEdgeDe-**

**Description** This container contains the configuration (parameters) in case the measurement mode

<span id="page-106-2"></span>**[ECUC\_Icu\_00225] Definition of EcucFunctionNameDef IcuSignalNotification** d

**Link time** –

5

107 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-106-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-106-0"></span>is "IcuSignalEdgeDetection"

[IcuSignalNotification](#page-106-1) 0..1 [\[ECUC\\_Icu\\_00225\]](#page-106-2)

**Parameter Name Multiplicity ECUC ID**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** IcuSignalEdgeDetection

**Parameter Name** IcuSignalNotification **Parent Container** [IcuSignalEdgeDetection](#page-106-0)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Description** Notification function for signal notification.

**Parent Container** [IcuChannel](#page-97-1)

Api

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**tection** d

ICU\_LOW\_TIME The channel is configured for reading the

ICU\_PERIOD\_TIME The channel is configured for reading the

dependency: IcuMeasurementMode, IcuGetDutyCycleValuesApi, IcuGetTimeElapsed

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

elapsed Signal Low Time

elapsed Signal Period Time

4

dThe ICU driver shall describe which other modules (in which versions) are required.

108 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

dependency: IcuMeasurementMode

**Scope / Dependency** scope: local

<span id="page-107-0"></span>**10.3 Published Information**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-14-11)

This description shall be done by the implementer.c

<span id="page-107-1"></span>**[SWS\_Icu\_00131]**

c

<span id="page-108-0"></span>**A Not applicable requirements**

BSW\_00450

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_-

109 of 109 Document ID 23: AUTOSAR\_CP\_SWS\_ICUDriver

00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_- 00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_- 00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00347, SRS\_BSW\_- 00348, SRS\_BSW\_00350, SRS\_BSW\_00353, SRS\_BSW\_00357, SRS\_BSW\_00358, SRS\_BSW\_00360, SRS\_BSW\_00373, SRS\_BSW\_- 00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00383, SRS\_BSW\_00395, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_- 00399, SRS\_BSW\_00400, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00005, SRS\_BSW\_- 00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_- 00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, [SRS\\_BSW\\_00171,](#page-14-6) SRS\_BSW\_00172, SRS\_BSW\_00415, SRS\_BSW\_- 00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_- 00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00439, SRS\_BSW\_- 00440, SRS\_BSW\_00441, SRS\_SPAL\_12068, SRS\_SPAL\_12077, SRS\_SPAL\_12092, SRS\_SPAL\_12265, SRS\_SPAL\_12463, SRS\_-

**[SWS\_Icu\_NA\_00999]**