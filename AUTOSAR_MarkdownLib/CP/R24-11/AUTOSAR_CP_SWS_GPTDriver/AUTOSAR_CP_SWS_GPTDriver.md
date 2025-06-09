**Document Title** Specification of GPT Driver

**Document Change History**

• Gpt notification defined in

into header Gpt\_Externals.h.

• Remove multicore constraint [SWS\_Gpt\_CONSTR\_00005].

• Remove reference of

• No content changes

EcuM.

chapter [8.](#page-24-0)

5

1 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

[\[SWS\\_Gpt\\_00292\]](#page-49-0) shall be available

[SRS\_BSW\_00334] from list of Non applicable requirements (Appendix A).

• Naming of BSW module component is defined into CP SWS BSWGeneral instead of CP TR BSWModuleList.

• Rename [SWS\_Gpt\_00381] into

• Update optional interfaces relative to

• Delete requirement [SWS\_Gpt\_00270].

• Replace requirements defined for each error by global requirement for each

[\[SWS\\_Gpt\\_NA\\_00381\]](#page-74-0).

error table defined in §7.4.

• Move chapter Error detection in

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-25 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 30

4

• editorial changes

• Header File Cleanup.

and GPT\_E\_BUSY.

[SWS\_Gpt\_00342].

incorporation.

traceability.

• Variant chapter reworked.

• Incorporation of concept MCAL Multicore Distribution (Draft).

• Ensure consistency between default error tracer and development errors.

• Add support of runtime errors and change type of errors GPT\_E\_MODE

• Remove redundant requirement

• Remove any reference to Dem.

• Debugging support marked as obsolete.

• Remove duplicated requirements in

• Init pointer check harmonized with

[SWS\_GPT\_00340] items removed.

• GPT Predef Timer functionality added

• MemMap.h renamed to Gpt\_MemMap.h

Gpt\_GetTimeRemaining are fully

BSW\_General, redundant [SWS\_GPT\_00294],

• Added new error code GPT\_E\_INIT\_FAILED.

• Gpt\_GetTimeElapsed and

• editorial changes

reentrant now

5

2 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

• Det renaming and extension

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

• Range added to [\[ECUC\\_Gpt\\_00331\]](#page-65-0).

abbreviation.

removed.

updated).

renamed.

• module short name replaced by module

• Chapter 6 revised and chapter 13 added due to new traceability mechanism.

[\[ECUC\\_Gpt\\_00312\]](#page-66-0) (chapter 10.2.6

• [SWS\_Gpt\_00256] changed according to changed [SRS\_BSW\_00004].

• Revised completely, a lot of SWS items deleted, replaced, changed and added.

• Gpt\_Cbk\_CheckWakeup renamed to

• Parameter names of API services

• Configuration parameters renamed,

• Debugging Concept incorporated.

• ClockReferencePoint mechanism

• Traceability tables updated.

• Legal disclaimer revised.

• Chapter 10.3 revised.

• legal disclaimer revised.

• GPT208, GPT376 and GPT378

• [SWS\_Gpt\_00256] rephrased.

• Multiplicity changed in

Gpt\_CheckWakeup.

deleted and added.

incorporated.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

3 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

2011-12-22 4.0.3

2011-04-15 4.0.2

2009-12-18 4.0.1

2008-08-13 3.1.1

• Introduction of consistent description of wakeup concept (as evaluated in Startup/ Wakeup Taskforce). This

includes modifications and extensions of

textual descriptions as well as the modification of sequence charts related

• SWS Improvement: improvement of wording, alignment of API description.

• Introduction of additional development error in case of already initialized

• Document meta information extended.

• Return values and development errors for Gpt\_GetTimeRemaining() and Gpt\_GetTimeElapsed() changed.

• Development error checking of ConfigPtr

• Configuration container structure and

• Interface Dem\_ReportErrorEvent()

• Small layout adaptations made.

• Header file structure changed

in Gpt\_Init() changed.

configuration parameters.

• Legal disclaimer revised.

• Advice for users revised.

• Revision Information added.

Release 2.0 SWS Template.

• Added wake-up functionality.

• For more details see chapter 11.

• Document structure adapted to common

• Release Notes added.

to wakeup.

module.

significantly.

removed.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

4 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

2007-12-21 3.0.1

2007-01-24 2.1.15

2006-05-16 2.0

4

5 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

• Initial release.

AUTOSAR Release Management

2005-05-31 1.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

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

[8 API specification](#page-24-0) 25

7 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

[8.1 Imported types](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2 Type definitions](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.1 Gpt\\_ConfigType](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.2 Gpt\\_ChannelType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.3 Gpt\\_ValueType](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.4 Gpt\\_ModeType](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.5 Gpt\\_PredefTimerType](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3 Function definitions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1 Gpt\\_GetVersionInfo](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.2 Gpt\\_Init](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.3 Gpt\\_DeInit](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.4 Gpt\\_GetTimeElapsed](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.5 Gpt\\_GetTimeRemaining](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [8.3.6 Gpt\\_StartTimer](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.7 Gpt\\_StopTimer](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.8 Gpt\\_EnableNotification](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.9 Gpt\\_DisableNotification](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.10 Gpt\\_SetMode](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[7.1 GPT Predef Timers](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2 Version checking](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3 Error Classification](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.1 Development Errors](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.2 Runtime Errors](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.3 Production Errors](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.4 Extended Production Errors](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Assumptions](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Limitations](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3 Applicability to car domains](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.3.11 Gpt\\_DisableWakeup](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 8.3.12 [Gpt\\_EnableWakeup](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.13 Gpt\\_CheckWakeup](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.14 Gpt\\_GetPredefTimerValue](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47 [8.4 Callback notifications](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.5 Scheduled functions](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.6 Expected interfaces](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.6.1 Mandatory interfaces](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . . 49 [8.6.2 Optional interfaces](#page-48-4) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.6.3 Configurable interfaces](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . 50 [8.6.3.1 GPT Notification](#page-49-2) . . . . . . . . . . . . . . . . . . . . . 50

[8.7 Error detection](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

[9.1 Gpt\\_Init](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.2 GPT continuous mode](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.3 GPT one-shot mode](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.4 Disable/Enable Notifications](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [9.5 Wakeup](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[9 Sequence diagrams](#page-52-0) 53

[10 Configuration specification](#page-56-0) 57

[A Not applicable requirements](#page-74-1) 75

[B Change history of AUTOSAR traceable items](#page-75-0) 76

[R24-11](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [B.1.1 Added Specification Items in R24-11](#page-75-2) . . . . . . . . . . . . . . . 76 [B.1.2 Changed Specification Items in R24-11](#page-75-3) . . . . . . . . . . . . . 76 [B.1.3 Deleted Specification Items in R24-11](#page-75-4) . . . . . . . . . . . . . . 76 [B.1.4 Added Constraints in R24-11](#page-75-5) . . . . . . . . . . . . . . . . . . . 76 [B.1.5 Changed Constraints in R24-11](#page-75-6) . . . . . . . . . . . . . . . . . 76 [B.1.6 Deleted Constraints in R24-11](#page-75-7) . . . . . . . . . . . . . . . . . . 76

[R23-11](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [B.2.1 Added Constraints in R23-11](#page-76-1) . . . . . . . . . . . . . . . . . . . 77 [B.2.2 Changed Constraints in R23-11](#page-76-2) . . . . . . . . . . . . . . . . . 77

[B.1 Change History of this document according to AUTOSAR Release](#page-75-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-76-0)

8 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

[10.1 How to read this chapter](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2 Containers and configuration parameters](#page-56-2) . . . . . . . . . . . . . . . . . . 57 [10.2.1 Gpt](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.2 GptDriverConfiguration](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.3 GptClockReferencePoint](#page-62-0) . . . . . . . . . . . . . . . . . . . . . 63 [10.2.4 GptChannelConfigSet](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [10.2.5 GptChannelConfiguration](#page-64-0) . . . . . . . . . . . . . . . . . . . . . 65 [10.2.6 GptWakeupConfiguration](#page-69-0) . . . . . . . . . . . . . . . . . . . . . 70 [10.2.7 GptConfigurationOfOptApiServices](#page-69-1) . . . . . . . . . . . . . . . 70 [10.3 Published Information](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

[B.2.3 Deleted Constraints in R23-11](#page-76-3) . . . . . . . . . . . . . . . . . . 77

9 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-9-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module GTP driver.

• Starting and stopping hardware timers

level is covered by other MCAL modules like:

• ICU Driver (driver for input capture unit)

• OCU Driver (driver for output compare unit)

• PWM Driver (driver for pulse width modulation)

• Getting timer values

and system configuration.

This specification describes the functionality, API and the configuration for the AU-

The GPT driver is part of the microcontroller abstraction layer (MCAL). It initializes and

• Controlling time triggered interrupt notifications, if supported by hardware

The tick duration of a timer channel depends on channel specific settings (part of GPT driver) as well as on system clock and settings of the clock tree controlled by the MCU

Not all hardware timers must be controlled by the GPT module. Some timers may be controlled by AUTOSAR Operating System or Complex Drivers directly. The number of timer channels controlled by the GPT driver depends on hardware, implementation

Beside the possibility to configure individual timer channels with individual properties, some free running up counters - so-called GPT Predef Timers - are defined. These timers have predefined tick durations and predefined number of bits (physical time units and ranges). The GPT Predef Timers are used by the Time Service module.

The GPT driver only generates time bases. Further time based functionality on driver

10 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

• Controlling time triggered wakeup interrupts, if supported by hardware

controls the internal General Purpose Timer(s) (GPT) of the microcontroller.

The GPT driver provides services and configuration parameters for

module. The tick duration is not limited by this specification.

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:** BSW Basic Software DET Default Error Tracer ECU Electronic Control Unit GPT General Purpose Timer ICU Input Capture Unit MCU Micro Controller Unit NOP, nop Null Operation OS Operating System

**Term: Description:**

module that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the GPT driver

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Target time Time, something shall occur, when the value is reached. The behavior depends

GPT Predef Timer A GPT Predef Timer is a free running up counter provided by the GPT driver.

**Table 2.2: Terms used in the scope of this Document**

11 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

on the configuration and the enabled functionality.

Timer has predefined physical time unit and range.

Which GPT Predef Timer(s) are available depends on hardware (clock, hardware timers, prescaler, width of timer register, ...) and configuration. A GPT Predef

Timer channel Represents a logical timer entity assigned to a timer hardware

Tick Defines the timer resolution, the duration of a timer increment

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-11-5"></span>[3] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-11-7"></span>[5] Specification of ECU State Manager

AUTOSAR\_CP\_RS\_GPTDriver

<span id="page-11-6"></span>[4] Specification of MCU Driver

<span id="page-11-8"></span>[6] Requirements on GPT Driver

<span id="page-11-2"></span>**3.2 Related specification**

quired specification for GPT driver.

also valid for GPT driver.

<span id="page-11-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-11-4), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-12-0"></span>**4 Constraints and assumptions**

<span id="page-12-3"></span>**4.3 Applicability to car domains**

13 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-12-1"></span>**4.1 Assumptions**

No assumptions.

No limitations.

No restrictions.

<span id="page-12-2"></span>**4.2 Limitations**

<span id="page-13-0"></span>**5 Dependencies to other modules**

In development mode the Error hook-function of module DET [\[3\]](#page-11-5) will be called.

Hence the conversions between time and ticks shall be part of an upper layer.

PLL in its init function. This has to be done by the MCU module [\[4\]](#page-11-6).

The GPT depends on the system clock, prescaler(s) and PLL. Thus, changes of the system clock (e.g. PLL on PLL off) also affect the clock settings of the GPT hardware. Module GPT will not take care of settings which configure the clock, prescaler(s) and

The GPT driver reports the wakeup interrupts to the ECU State Manager [\[5\]](#page-11-7) for further

The file structure is not defined within this specification completely. It depends on the implementation. The GPT driver shall provide at least the following files, if the

dGpt\_Irq.c shall include Gpt.h for the prototype declaration of the notification func-

**[SWS\_Gpt\_00375]** dGpt.c shall include Det.h in any case to be able to raise runtime

14 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Module DET**

**Module MCU**

**Module EcuM**

processing.

**File structure**

<span id="page-13-1"></span>**[SWS\_Gpt\_00261]**

tions.c

error.c

conditions described are fulfilled:

*Upstream requirements:* [SRS\\_BSW\\_00164](#page-14-1)

[\[SWS\\_Gpt\\_00006\]](#page-28-0) [\[SWS\\_Gpt\\_00280\]](#page-27-2)

[\[SWS\\_Gpt\\_00194\]](#page-31-1) [\[SWS\\_Gpt\\_00195\]](#page-32-0) [\[SWS\\_Gpt\\_00196\]](#page-34-0) [\[SWS\\_Gpt\\_00199\]](#page-38-0) [\[SWS\\_Gpt\\_00200\]](#page-39-1) [\[SWS\\_Gpt\\_00201\]](#page-42-1) [\[SWS\\_Gpt\\_00202\]](#page-43-0) [\[SWS\\_Gpt\\_00203\]](#page-44-1)

[\[SWS\\_Gpt\\_00359\]](#page-25-3) [\[SWS\\_Gpt\\_00360\]](#page-26-3)

[\[SWS\\_Gpt\\_00218\]](#page-36-1) [\[SWS\\_Gpt\\_00338\]](#page-27-3) [\[SWS\\_Gpt\\_00399\]](#page-47-0) [\[SWS\\_Gpt\\_00403\]](#page-48-5)

[\[SWS\\_Gpt\\_00008\]](#page-30-1) [\[SWS\\_Gpt\\_00281\]](#page-30-2)

[\[SWS\\_Gpt\\_00209\]](#page-50-0) [\[SWS\\_Gpt\\_00292\]](#page-49-0)

[\[SWS\\_Gpt\\_00280\]](#page-27-2) [\[SWS\\_Gpt\\_00357\]](#page-24-4)

[\[SWS\\_Gpt\\_00280\]](#page-27-2) [\[SWS\\_Gpt\\_00357\]](#page-24-4)

[\[SWS\\_Gpt\\_00223\]](#page-34-1) [\[SWS\\_Gpt\\_00224\]](#page-36-2) [\[SWS\\_Gpt\\_00225\]](#page-37-1) [\[SWS\\_Gpt\\_00226\]](#page-38-1) [\[SWS\\_Gpt\\_00227\]](#page-39-2) [\[SWS\\_Gpt\\_00228\]](#page-41-0) [\[SWS\\_Gpt\\_00229\]](#page-43-1) [\[SWS\\_Gpt\\_00230\]](#page-45-1) [\[SWS\\_Gpt\\_00325\]](#page-46-1) [\[SWS\\_Gpt\\_00398\]](#page-47-1)

[\[SWS\\_Gpt\\_00280\]](#page-27-2) [\[SWS\\_Gpt\\_00357\]](#page-24-4)

[\[SWS\\_Gpt\\_00280\]](#page-27-2) [\[SWS\\_Gpt\\_00357\]](#page-24-4)

[\[SWS\\_Gpt\\_00261\]](#page-13-1)

[\[SWS\\_Gpt\\_00278\]](#page-24-5)

[\[SWS\\_Gpt\\_00280\]](#page-27-2)

[\[SWS\\_Gpt\\_00403\]](#page-48-5)

[\[SWS\\_Gpt\\_00402\]](#page-47-2)

[\[SWS\\_Gpt\\_00279\]](#page-27-4)

<span id="page-14-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

service routines shall be done by the Operating System, complex drivers or

component that is not required in the ECU shall be configurable at

Modules shall check passed API

constants shall be placed and organized in a standard type header

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

post-build configuration

function to read out the version information of a dedicated module

configuration structure as single

parameters for validity

<span id="page-14-6"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Gpt\\_00357\]](#page-24-4) [\[SWS\\_Gpt\\_00358\]](#page-25-2)

<span id="page-14-14"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Gpt\\_00220\]](#page-31-2) [\[SWS\\_Gpt\\_00222\]](#page-32-1)

5

15 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-14-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

modules

<span id="page-14-13"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-14-9"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-12"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-14-2"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-14-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-14-15"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-14-3"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-14-16"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-14-4"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-14-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-14-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-14-5"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

implementation

pre-compile-time

<span id="page-14-1"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

The following tables reference the requirements specified in [\[6,](#page-11-8) SRS documents] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

4

[\[SWS\\_Gpt\\_00360\]](#page-26-3)

[\[SWS\\_Gpt\\_00233\]](#page-50-1)

[\[SWS\\_Gpt\\_00284\]](#page-35-3)

[\[SWS\\_Gpt\\_00359\]](#page-25-3)

[\[SWS\\_Gpt\\_00127\]](#page-19-0)

[\[SWS\\_Gpt\\_00382\]](#page-20-1)

[\[SWS\\_Gpt\\_00385\]](#page-21-0)

[\[SWS\\_Gpt\\_00397\]](#page-47-3)

[\[SWS\\_Gpt\\_00008\]](#page-30-1) [\[SWS\\_Gpt\\_00162\]](#page-30-3) [\[SWS\\_Gpt\\_00281\]](#page-30-2) [\[SWS\\_Gpt\\_00308\]](#page-30-4)

[\[SWS\\_Gpt\\_00010\]](#page-32-2) [\[SWS\\_Gpt\\_00083\]](#page-33-1) [\[SWS\\_Gpt\\_00282\]](#page-31-3) [\[SWS\\_Gpt\\_00283\]](#page-33-2)

[\[SWS\\_Gpt\\_00013\]](#page-36-3) [\[SWS\\_Gpt\\_00285\]](#page-36-4)

[\[SWS\\_Gpt\\_00014\]](#page-38-2) [\[SWS\\_Gpt\\_00286\]](#page-37-2)

[\[SWS\\_Gpt\\_00015\]](#page-39-3) [\[SWS\\_Gpt\\_00287\]](#page-39-4)

[\[SWS\\_Gpt\\_00274\]](#page-35-1) [\[SWS\\_Gpt\\_00275\]](#page-35-2)

[\[SWS\\_Gpt\\_00159\]](#page-43-2) [\[SWS\\_Gpt\\_00160\]](#page-44-2) [\[SWS\\_Gpt\\_00289\]](#page-42-2) [\[SWS\\_Gpt\\_00290\]](#page-44-3)

[\[SWS\\_Gpt\\_00151\]](#page-40-1) [\[SWS\\_Gpt\\_00152\]](#page-41-1) [\[SWS\\_Gpt\\_00153\]](#page-41-2) [\[SWS\\_Gpt\\_00288\]](#page-40-2)

[\[SWS\\_Gpt\\_00383\]](#page-20-2) [\[SWS\\_Gpt\\_00389\]](#page-26-4)

[\[SWS\\_Gpt\\_00390\]](#page-29-0) [\[SWS\\_Gpt\\_00391\]](#page-31-4) [\[SWS\\_Gpt\\_00392\]](#page-42-3) [\[SWS\\_Gpt\\_00393\]](#page-42-4)

[\[SWS\\_Gpt\\_00394\]](#page-46-2) [\[SWS\\_Gpt\\_00395\]](#page-46-3)

**Requirement Description Satisfied by**

functionality to deinitialize timer channels to their power on reset state

synchronous service for reading the current timer value of each timer

service for stopping each channel of

notification per channel that is called when the time period has elapsed

functionality to enable the call of a notification function per channel

functionality to disable the call of a notification function per channel

service for starting a timer with

unit ticks for all API services which are related to GPT timer channels

performing wakeup events, whenever a predefined wakeup period has

service for enabling / disabling the wake-up capability of single timer

service for selecting the Wake-up

free running up counters, so-called

shall be supported by the GPT driver

started/stopped automatically by the

synchronous service for reading the current timer value of each GPT

5

16 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

to configure statically which GPT Predef Timers are enabled

<span id="page-15-5"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-15-7"></span>**[SRS\_Gpt\_12116]** The GPT Driver shall provide the

<span id="page-15-8"></span>**[SRS\_Gpt\_12117]** The GPT Driver shall provide a

channel

the timer

<span id="page-15-10"></span>**[SRS\_Gpt\_12119]** The GPT driver shall provide the

<span id="page-15-16"></span>**[SRS\_Gpt\_12120]** The GPT Driver shall provide a

<span id="page-15-11"></span>**[SRS\_Gpt\_12121]** The GPT Driver shall provide the

<span id="page-15-12"></span>**[SRS\_Gpt\_12122]** The GPT Driver shall provide the

<span id="page-15-9"></span>**[SRS\_Gpt\_12128]** The GPT driver shall provide a

<span id="page-15-4"></span>**[SRS\_Gpt\_12328]** The GPT driver shall use the time

<span id="page-15-0"></span>**[SRS\_Gpt\_13601]** The GPT Driver shall be capable of

expired

channels

<span id="page-15-14"></span>**[SRS\_Gpt\_13602]** The GPT driver shall provide a

<span id="page-15-13"></span>**[SRS\_Gpt\_13603]** The GPT driver shall provide a

mode

<span id="page-15-1"></span>**[SRS\_Gpt\_13604]** The GPT driver shall support special

<span id="page-15-2"></span>**[SRS\_Gpt\_13605]** Different types of GPT Predef Timers

<span id="page-15-3"></span>**[SRS\_Gpt\_13606]** The GPT driver shall make it possible

GPT driver

Predef Timer

<span id="page-15-6"></span>**[SRS\_Gpt\_13607]** The GPT Predef Timers shall be

<span id="page-15-15"></span>**[SRS\_Gpt\_13608]** The GPT driver shall provide a

GPT Predef Timers

during the runtime

during the runtime

specific parameters

[\[SWS\\_Gpt\\_00014\]](#page-38-2) [\[SWS\\_Gpt\\_00015\]](#page-39-3)

[\[SWS\\_Gpt\\_00006\]](#page-28-0) [\[SWS\\_Gpt\\_00280\]](#page-27-2)

[\[SWS\\_Gpt\\_00014\]](#page-38-2) [\[SWS\\_Gpt\\_00015\]](#page-39-3)

[\[SWS\\_Gpt\\_00209\]](#page-50-0) [\[SWS\\_Gpt\\_00292\]](#page-49-0)

[\[SWS\\_Gpt\\_00206\]](#page-50-2) [\[SWS\\_Gpt\\_00327\]](#page-49-4)

[\[SWS\\_Gpt\\_00008\]](#page-30-1) [\[SWS\\_Gpt\\_00281\]](#page-30-2)

[\[SWS\\_Gpt\\_00151\]](#page-40-1) [\[SWS\\_Gpt\\_00288\]](#page-40-2)

[\[SWS\\_Gpt\\_00352\]](#page-28-2) [\[SWS\\_Gpt\\_00353\]](#page-28-3) [\[SWS\\_Gpt\\_00354\]](#page-29-1) [\[SWS\\_Gpt\\_00355\]](#page-29-2)

[\[SWS\\_Gpt\\_00406\]](#page-49-3)

[\[SWS\\_Gpt\\_00359\]](#page-25-3)

[\[SWS\\_Gpt\\_00233\]](#page-50-1)

[\[SWS\\_Gpt\\_00068\]](#page-28-1)

[\[SWS\\_Gpt\\_00357\]](#page-24-4)

[\[SWS\\_Gpt\\_00332\]](#page-51-1)

[\[SWS\\_Gpt\\_00356\]](#page-29-3)

4

**Requirement Description Satisfied by**

drivers and handlers

interface for initialization

selected operation mode

the configured resources

resetting the interrupt flags and calling the according notification

interface for de-initialization

different operation modes shall provide a service for mode selection

modules shall allow the configuration of specific module parameter types at

specific behavior after a development

of controller registers shall apply to all

**Table 6.1: Requirements Tracing**

17 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

the wake-up reason

AUTOSAR Basic Software shall implement notification mechanisms of

wake-up conditions depending on the

from a wake-up interrupt shall report

<span id="page-16-6"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-16-2"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-16-1"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-16-10"></span>**[SRS\_SPAL\_12069]** All drivers of the SPAL that wake up

<span id="page-16-3"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

function

<span id="page-16-5"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

<span id="page-16-8"></span>**[SRS\_SPAL\_12169]** All driver modules that provide

<span id="page-16-0"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-16-11"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

link time

<span id="page-16-4"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

error detection

driver implementations

<span id="page-16-9"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

<span id="page-16-7"></span>**[SRS\_SPAL\_12067]** All driver modules shall set their

<span id="page-17-0"></span>**7 Functional specification**

transitions of a timer channel are shown in [7.1](#page-17-1)

• [Gpt\\_StartTimer](#page-35-4)

• [Gpt\\_StopTimer](#page-36-5)

from "running" to "expired".c

The GPT driver provides services for starting and stopping timer channels (logical timer instances assigned to a timer hardware), individual for each channel by calling of:

The "target time" is passed as a parameter to [Gpt\\_StartTimer](#page-35-4). So, for each start of a timer channel, the target time can be set individually. The states and the state

<span id="page-17-1"></span>**Figure 7.1: Channel states and state transitions**

If the timer has reached the target time (timer value = target time), the timer shall stop automatically and maintain its timer value unchanged. The channel state shall change

18 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

A timer channel can be configured in "one-shot mode" or in "continuous mode".

**[SWS\_Gpt\_00329]** dA timer channel starts counting at value zero.c

**[SWS\_Gpt\_00185]** dIf a timer channel is configured in "one-shot mode":

**Figure 7.2: Timer channel in "one-shot mode"**

If the timer has reached the target time (timer value = target time), the timer shall continue running with the value "0" at next timer tick. So, the time interval of the recurrence is: target time + 1. This interval shall be independently of implementation, e.g. interrupt

If supported by hardware, it shall be possible to realize a free running timer. This means: A timer which rolls over automatically by hardware, if the target time is set to the maximum value the timer is able to count (max value = 2n -1, n=number of bits).c

**Figure 7.3: Timer channel in "continuous mode"**

19 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

Both, the relative time elapsed and the time remaining can be queried by calling:

• [Gpt\\_GetTimeElapsed](#page-31-5)

• [Gpt\\_GetTimeRemaining](#page-33-3)

**[SWS\_Gpt\_00186]** dIf a timer channel is configured in "continuous mode":

**[SWS\_Gpt\_00330]** dIf a timer channel is configured in "continuous mode":

delays.c

**Figure 7.4: of time elapsed / time remaining for a timer channel in "continuous mode"**

**[SWS\_Gpt\_00331]** dIf supported by hardware, a timer channel shall be able to be configured to call a notification function. If enabled, the function is called when the

Interrupt notifications can be enabled and disabled at runtime individually for each

dIf supported by hardware, a timer channel shall be able to be configured as wakeup source of the ECU. If enabled, the wakeup occurs when the target time is reached

Wakeup interrupts can be enabled and disabled at runtime individually for each channel

After initialization the GPT driver is in "normal mode". A wakeup interrupt can only occur when the driver is switched to "sleep mode". The operation mode can be set by

For a detailled description on wakeup handling please refer to the ECU State Manager specification [\[5\]](#page-11-7). The operation modes and the possible mode transitions of the GPT

20 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

target time is reached (timer value = target time).c

• [Gpt\\_EnableNotification](#page-37-3)

• [Gpt\\_DisableNotification](#page-39-5)

*Upstream requirements:* [SRS\\_Gpt\\_13601](#page-15-0)

channel by calling of:

<span id="page-19-0"></span>**[SWS\_Gpt\_00127]**

by calling of:

calling of:

(timer value = target time).c

• [Gpt\\_EnableWakeup](#page-44-4)

• [Gpt\\_DisableWakeup](#page-42-5)

• [Gpt\\_SetMode](#page-40-3)

driver are shown in [7.5.](#page-20-3)

<span id="page-20-3"></span>**Figure 7.5: GPT driver modes**

Beside the possibility to configure individual timer channels with individual properties, some GPT Predef Timers are defined. The API specified for "GPT timer channels" can

dA GPT Predef Timer is a free running up counter (user point of view). If the timer has reached the maximum value (max value = 2n -1, n=number of bits), the timer shall

GPT\_PREDEF\_TIMER\_1US\_16BIT 65535 16 bit 65 ms GPT\_PREDEF\_TIMER\_1US\_24BIT 16777215 24 bit 16 s

GPT\_PREDEF\_TIMER\_100US\_32BIT 100 µs 4294967295 32 bit 4.9 days

21 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

1 µs

*value*

*Number of bits*

4294967295 32 bit 71 minutes

*Maximum time span (circa values)*

<span id="page-20-0"></span>**7.1 GPT Predef Timers**

<span id="page-20-2"></span>**[SWS\_Gpt\_00383]**

GPT\_PREDEF\_TIMER\_1US\_32BIT

d

c

not be used for GPT Predef Timers.

*Upstream requirements:* [SRS\\_Gpt\\_13604](#page-15-1)

*Upstream requirements:* [SRS\\_Gpt\\_13605](#page-15-2)

<span id="page-20-1"></span>**[SWS\_Gpt\_00382] Types of GPT Predef Timers**

continue running with the value "0" at next timer tick.c

*Name of GPT Predef Timer Tick duration Maximum tick*

**[SWS\_Gpt\_00384]** dA GPT Predef Timer shall have a maximum tick tolerance of +/- 1

Which GPT Predef Timer(s) can be enabled depends on clock and available timer hardware (prescaler, width of timer register). It is recommended to enable all GPT Predef Timers to ensure compatibility of time based functionality for all platforms.

It is recommended to use one hardware timer per tick duration and to supply the hardware timer directly with the clock source "fclock = 1 / (tick duration)" by good choice of clock and prescaler(s). By this, the values of the timer counter register can be used directly without any need of adaptation (computation) for performance reasons. A lower bit timer can be derived from a higher bit timer by a simple software mask operation.

For implementation of GPT Predef Timers, special hardware features may be used:

• Timers may be cascaded synchronously to extend the timer range (number of

• Assembler code may be used to perform 64 bit arithmetic, if necessary GPT internal, e.g. if a 48 bit timer with tick duration 250 ns or 1 µs is used for all GPT

**[SWS\_Gpt\_00386]** dIf a GPT Predef Timer is enabled, the timer(s) with the same tick

Implementation specific configuration parameters are allowed if needed, e.g. to select

22 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

• Timers may be cascaded asynchronously to use a timer as a prescaler

• Timers with bit number greater than 32 bit may be used

dIt shall be possible to configure which GPT Predef Timers are enabled.c

the used hardware unit. All enabled GPT Predef Timers run after calling of:

• [Gpt\\_SetMode](#page-40-3)(GPT\_MODE\_NORMAL) ([\[SWS\\_Gpt\\_00392\]](#page-42-3))

• [Gpt\\_SetMode](#page-40-3)(GPT\_MODE\_SLEEP) ([\[SWS\\_Gpt\\_00393\]](#page-42-4))

• [Gpt\\_GetPredefTimerValue](#page-46-4) ([\[SWS\\_Gpt\\_00394\]](#page-46-2))

The current time value of the GPT Predef Timers can be got by calling of:

duration and lower bit number(s) shall be enabled also.c

All enabled GPT Predef Timers are stopped by calling of:

tick to ensure accuracy of time based functionality.c

bits)

Predef Timers

*Upstream requirements:* [SRS\\_Gpt\\_13606](#page-15-3)

• [Gpt\\_Init](#page-27-5) ([\[SWS\\_Gpt\\_00390\]](#page-29-0))

• [Gpt\\_DeInit](#page-30-5) ([\[SWS\\_Gpt\\_00391\]](#page-31-4))

<span id="page-21-0"></span>**[SWS\_Gpt\_00385]**

<span id="page-22-0"></span>**7.2 Version checking**

<span id="page-22-1"></span>**7.3 Error Classification**

the respective subsections below.

API service for initialization called when already

<span id="page-22-3"></span>**7.3.2 Runtime Errors**

API service called when timer channel is still busy

<span id="page-22-2"></span>**7.3.1 Development Errors**

BSW modules.

initialized

c

(running)

c

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

Section "Error Handling" of the document [\[2\]](#page-11-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_Gpt\_91000] Definiton of development errors in module Gpt** d

**[SWS\_Gpt\_91001] Definiton of runtime errors in module Gpt** d

*Type of error Related error code Error value*

23 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

API service called when driver is in wrong mode GPT\_E\_MODE 0x0C

*Type of error Related error code Error value* API service called without module initialization GPT\_E\_UNINIT 0x0A

API error return code: Init function failed GPT\_E\_INIT\_FAILED 0x0E API parameter checking: invalid channel GPT\_E\_PARAM\_CHANNEL 0x14 API parameter checking: invalid value GPT\_E\_PARAM\_VALUE 0x15 API parameter checking: invalid pointer GPT\_E\_PARAM\_POINTER 0x16 API parameter checking: invalid Predef Timer GPT\_E\_PARAM\_PREDEF\_TIMER 0x17 API parameter checking: invalid mode GPT\_E\_PARAM\_MODE 0x1F

<span id="page-22-11"></span><span id="page-22-10"></span><span id="page-22-9"></span><span id="page-22-8"></span><span id="page-22-7"></span><span id="page-22-5"></span><span id="page-22-4"></span>GPT\_E\_ALREADY\_INITIALIZED 0x0D

<span id="page-22-12"></span><span id="page-22-6"></span>GPT\_E\_BUSY 0x0B

<span id="page-23-0"></span>**7.3.3 Production Errors**

There are no production errors.

<span id="page-23-1"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

24 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-24-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-14-2)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

EcuM EcuM.h EcuM\_WakeupSourceType

<span id="page-24-4"></span>**[SWS\_Gpt\_00357] Definition of datatype Gpt\_ConfigType**

*Type* –

GPT timer unit.

In this chapter all types included from the following files are listed.

<span id="page-24-5"></span>**[SWS\_Gpt\_00278] Definition of imported datatypes of module Gpt**

Std\_Types.h Std\_VersionInfoType

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-14-3) [SRS\\_BSW\\_00405,](#page-14-4) [SRS\\_BSW\\_00438,](#page-14-5) [SRS\\_BSW\\_-](#page-14-6) [00305,](#page-14-6) [SRS\\_BSW\\_00414,](#page-14-7) [SRS\\_SPAL\\_12263](#page-16-0)

*Comment* Implementation specific configuration data structure, see chapter 10

for configurable parameters.

*Description* This is the type of the data structure including the configuration set required for initializing the

25 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-24-1"></span>**8.1 Imported types**

<span id="page-24-2"></span>**8.2 Type definitions**

*Name* Gpt\_ConfigType *Kind* Structure

*Available via* Gpt.h

<span id="page-24-6"></span>--

<span id="page-24-3"></span>**8.2.1 Gpt\_ConfigType**

d

c

d

c

*Elements*

> all values may be valid within this type. This type shall be chosen in order to have the most efficient implementation on a specific micro controller platform.

dependent (width of the timer register) and has to be described

by the supplier.

<span id="page-25-0"></span>**8.2.2 Gpt\_ChannelType**

d

c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-14-6)

*Description* Numeric ID of a GPT channel.

<span id="page-25-5"></span>*Name* Gpt\_ChannelType

*Kind* Type *Derived from* uint

*Available via* Gpt.h

<span id="page-25-1"></span>**8.2.3 Gpt\_ValueType**

<span id="page-25-4"></span>*Name* Gpt\_ValueType

*Kind* Type *Derived from* uint

*Available via* Gpt.h

<span id="page-25-2"></span>**[SWS\_Gpt\_00358] Definition of datatype Gpt\_ChannelType**

<span id="page-25-3"></span>**[SWS\_Gpt\_00359] Definition of datatype Gpt\_ValueType**

*Description* Type for reading and setting the timer values (in number of ticks).

*Upstream requirements:* [SRS\\_BSW\\_00305,](#page-14-6) [SRS\\_SPAL\\_12063,](#page-16-1) [SRS\\_Gpt\\_12328](#page-15-4)

*Range* -- – The range of this type is µC

26 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

*Range* -- – Implementation specific. But not

In sleep mode only wakeup capable channels

<span id="page-26-0"></span>**8.2.4 Gpt\_ModeType**

*Name* Gpt\_ModeType *Kind* Enumeration

*Available via* Gpt.h

<span id="page-26-1"></span>**8.2.5 Gpt\_PredefTimerType**

*Upstream requirements:* [SRS\\_Gpt\\_13605](#page-15-2)

GPT\_PREDEF\_ TIMER\_1US\_16BIT

GPT\_PREDEF\_ TIMER\_1US\_24BIT

GPT\_PREDEF\_ TIMER\_1US\_32BIT

GPT\_PREDEF\_ TIMER\_100US\_32BIT

This is a list of functions provided for upper layer modules.

27 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

*Description* Type for GPT Predef Timers

<span id="page-26-2"></span>**8.3 Function definitions**

*Name* Gpt\_PredefTimerType

*Kind* Enumeration

*Available via* Gpt.h

*Description* Modes of the GPT driver.

d

c

d

c

*Range*

<span id="page-26-3"></span>**[SWS\_Gpt\_00360] Definition of datatype Gpt\_ModeType** *Upstream requirements:* [SRS\\_BSW\\_00441,](#page-15-5) [SRS\\_BSW\\_00305](#page-14-6)

*Range* GPT\_MODE\_NORMAL 0x00 Normal operation mode of the GPT

<span id="page-26-4"></span>**[SWS\_Gpt\_00389] Definition of datatype Gpt\_PredefTimerType**

<span id="page-26-5"></span>GPT\_MODE\_SLEEP 0x01 Operation for reduced power operation mode.

are available.

<span id="page-26-6"></span>0x00 GPT Predef Timer with tick duration 1µs and

0x01 GPT Predef Timer with tick duration 1µs and

0x02 GPT Predef Timer with tick duration 1µs and

0x03 GPT Predef Timer with tick duration 100µs and range 32bit

range 16bit

range 24bit

range 32bit

<span id="page-27-0"></span>**8.3.1 Gpt\_GetVersionInfo**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-14-8)

*Syntax* void Gpt\_GetVersionInfo (

*Description* Returns the version information of this module.

[Info](#page-27-7) shall raise the error [GPT\\_E\\_PARAM\\_POINTER](#page-22-4).c

<span id="page-27-2"></span>**[SWS\_Gpt\_00280] Definition of API function Gpt\_Init**

dIf development error detection is enabled for the GPT module:

<span id="page-27-6"></span>)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-14-9)

*Service Name* Gpt\_GetVersionInfo

*Service ID [hex]* 0x00

*Return value* None

*Available via* Gpt.h

<span id="page-27-3"></span>**[SWS\_Gpt\_00338]**

<span id="page-27-1"></span>**8.3.2 Gpt\_Init**

*Service Name* Gpt\_Init

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Syntax* void Gpt\_Init (

)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-27-4"></span>**[SWS\_Gpt\_00279] Definition of API function Gpt\_GetVersionInfo**

<span id="page-27-7"></span>Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

If the parameter [VersionInfoPtr](#page-27-6) is a null pointer, the function [Gpt\\_GetVersion-](#page-27-7)

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-14-3) [SRS\\_BSW\\_00405,](#page-14-4) [SRS\\_BSW\\_00438,](#page-14-5) [SRS\\_BSW\\_-](#page-14-10)

5

28 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-27-5"></span>[const Gpt\\_ConfigType\\*](#page-24-6) ConfigPtr

[00101,](#page-14-10) [SRS\\_BSW\\_00358,](#page-14-11) [SRS\\_BSW\\_00414,](#page-14-7) [SRS\\_SPAL\\_12057](#page-16-2)

<span id="page-28-4"></span>4

dThe function [Gpt\\_Init](#page-27-5) shall initialize the hardware timer module according to a con-

**[SWS\_Gpt\_00107]** dThe function [Gpt\\_Init](#page-27-5) shall disable all interrupt notifications,

dThe function [Gpt\\_Init](#page-27-5) shall only initialize the configured resources. Resources that

The following rules regarding initialization of controller registers shall apply to this driver

dIf the hardware allows for only one usage of the register, the driver module

dIf the register can affect several hardware modules and if it is an I/O register it

29 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

implementing that functionality is responsible for initializing the register.c

*Parameters (in)* ConfigPtr Pointer to a selected configuration structure

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-14-10) [SRS\\_SPAL\\_12057](#page-16-2)

are not configured in the configuration file shall not be touched.c

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-4)

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-4)

shall be initialized by the PORT driver.c

*Reentrancy* Non Reentrant

*Description* Initializes the GPT driver.

figuration set referenced by [ConfigPtr](#page-28-4).c

*Upstream requirements:* [SRS\\_SPAL\\_12125](#page-16-3)

controlled by the GPT driver.c

<span id="page-28-2"></span>• **[SWS\_Gpt\_00352]**

<span id="page-28-3"></span>• **[SWS\_Gpt\_00353]**

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

<span id="page-28-0"></span>**[SWS\_Gpt\_00006]**

<span id="page-28-1"></span>**[SWS\_Gpt\_00068]**

implementation:

c

<span id="page-29-1"></span>• **[SWS\_Gpt\_00354]**

<span id="page-29-2"></span>• **[SWS\_Gpt\_00355]**

<span id="page-29-3"></span>• **[SWS\_Gpt\_00356]**

trolled by the GPT driver.c

<span id="page-29-0"></span>**[SWS\_Gpt\_00390]**

parameter GPT\_MODE\_NORMAL.c

*Upstream requirements:* [SRS\\_Gpt\\_13607](#page-15-6)

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-4)

it shall be initialized by the MCU driver.c

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-4)

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-16-4)

raise the error [GPT\\_E\\_ALREADY\\_INITIALIZED](#page-22-5).c

dAll other registers shall be initialized by the startup code.c

**[SWS\_Gpt\_00307]** dIf development error detection is enabled for the GPT module:

If the GPT driver is not in operation mode "uninitialized", the function [Gpt\\_Init](#page-27-5) shall

**[SWS\_Gpt\_00258]** dThe function [Gpt\\_Init](#page-27-5) shall disable all wakeup interrupts, con-

**[SWS\_Gpt\_00339]** dThe function [Gpt\\_Init](#page-27-5) shall set the operation mode of the GPT driver to "normal mode". This leads to a behavior like [Gpt\\_SetMode](#page-40-3) is called with

**[SWS\_Gpt\_00309]** dA re-initialization of the GPT driver by executing the [Gpt\\_Init](#page-27-5)

dThe function [Gpt\\_Init](#page-27-5) shall start all enabled GPT Predef Timers at value "0".c

30 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

function requires a de-initialization before by executing a [Gpt\\_DeInit](#page-30-5).c

initialized by the startup code.c

dIf the register can affect several hardware modules and if it is not an I/O register

dOne-time writable registers that require initialization directly after reset shall be

<span id="page-30-0"></span>**8.3.3 Gpt\_DeInit**

*Service Name* Gpt\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

<span id="page-30-1"></span>**[SWS\_Gpt\_00008]**

<span id="page-30-3"></span>**[SWS\_Gpt\_00162]**

<span id="page-30-4"></span>**[SWS\_Gpt\_00308]**

by the static configuration.c

*Syntax* void Gpt\_DeInit (

*Description* Deinitializes the GPT driver.

does not lead to undefined activities in the µC.c

*Upstream requirements:* [SRS\\_Gpt\\_12116](#page-15-7)

*Upstream requirements:* [SRS\\_Gpt\\_12116](#page-15-7)

and wakeup interrupts, controlled by the GPT driver.c

<span id="page-30-5"></span>void )

d

c

<span id="page-30-2"></span>**[SWS\_Gpt\_00281] Definition of API function Gpt\_DeInit**

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-14-12) [SRS\\_SPAL\\_12163,](#page-16-5) [SRS\\_Gpt\\_12116](#page-15-7)

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-14-12) [SRS\\_SPAL\\_12163,](#page-16-5) [SRS\\_Gpt\\_12116](#page-15-7)

dThe function [Gpt\\_DeInit](#page-30-5) shall deinitialize the hardware used by the GPT driver (depending on configuration to the power on reset state. Values of registers which are not writeable are excluded. It's the responsibility of the hardware design that the state

**[SWS\_Gpt\_00105]** dThe function [Gpt\\_DeInit](#page-30-5) shall disable all interrupt notifications

dThe function [Gpt\\_DeInit](#page-30-5) shall influence only the peripherals, which are allocated

dIf a postbuild multiple selectable configuration variant was used, the function [Gpt\\_-](#page-30-5) [DeInit](#page-30-5) shall further influence only the peripherals, which are allocated by the runtime

31 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

configuration set passed by the previous call of the function [Gpt\\_Init](#page-27-5).c

<span id="page-31-1"></span>**[SWS\_Gpt\_00194]**

<span id="page-31-2"></span>**[SWS\_Gpt\_00220]**

<span id="page-31-4"></span>**[SWS\_Gpt\_00391]**

[UNINIT](#page-22-7).c

d

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-13)

figuration parameter: [GptDeinitApi](#page-70-0).c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

*Upstream requirements:* [SRS\\_Gpt\\_13607](#page-15-6)

*Upstream requirements:* [SRS\\_Gpt\\_12117](#page-15-8)

*Service Name* Gpt\_GetTimeElapsed

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-31-6"></span>)

*Description* Returns the time already elapsed.

*Syntax* [Gpt\\_ValueType](#page-25-4) Gpt\_GetTimeElapsed (

<span id="page-31-0"></span>**8.3.4 Gpt\_GetTimeElapsed**

[DeInit](#page-30-5) shall raise the runtime error [GPT\\_E\\_BUSY](#page-22-6).c

dIf development error detection is enabled for the GPT module:

dThe function [Gpt\\_DeInit](#page-30-5) shall stop all enabled GPT Predef Timers.c

<span id="page-31-3"></span>**[SWS\_Gpt\_00282] Definition of API function Gpt\_GetTimeElapsed**

<span id="page-31-5"></span>[Gpt\\_ChannelType](#page-25-5) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Return value* [Gpt\\_ValueType](#page-25-4) Elapsed timer value (in number of ticks)

5

32 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

GPT driver to "uninitialized".c

dThe function [Gpt\\_DeInit](#page-30-5) shall be pre compile time configurable On/Off by the con-

**[SWS\_Gpt\_00363]** dThe function [Gpt\\_DeInit](#page-30-5) shall set the operation mode of the

**[SWS\_Gpt\_00234]** dIf any timer channel is in state "running", the function [Gpt\\_-](#page-30-5)

If the driver is not initialized, the function [Gpt\\_DeInit](#page-30-5) shall raise the error [GPT\\_E\\_-](#page-22-7)

4

dThe function [Gpt\\_GetTimeElapsed](#page-31-5) shall return the time already elapsed. When the [Channel](#page-31-6) is in mode "one-shot mode", this is the value relative to the point in time,

**[SWS\_Gpt\_00361]** dWhen the [Channel](#page-31-6) is in mode "continuous mode", the return value of [Gpt\\_GetTimeElapsed](#page-31-5) is the value relative to the last recurrence (target

**[SWS\_Gpt\_00295]** dIf the function [Gpt\\_GetTimeElapsed](#page-31-5) is called on a timer [Chan](#page-31-6)[nel](#page-31-6) in state "initialized" ([Channel](#page-31-6) started never before), the function shall return the

**[SWS\_Gpt\_00297]** dIf the function [Gpt\\_GetTimeElapsed](#page-31-5) is called on a timer [Chan](#page-31-6)[nel](#page-31-6) in state "stopped", the function shall return the time value at the moment of stop-

**[SWS\_Gpt\_00299]** dIf the function [Gpt\\_GetTimeElapsed](#page-31-5) is called on a [Channel](#page-31-6) configured for "one-shot mode" in state "expired" (timer has reached the target time),

**[SWS\_Gpt\_00113]** dThe function [Gpt\\_GetTimeElapsed](#page-31-5) shall be fully reentrant, this

dThe function [Gpt\\_GetTimeElapsed](#page-31-5) shall be pre compile time configurable On/Off

If the driver is not initialized, the function [Gpt\\_GetTimeElapsed](#page-31-5) shall raise the error

33 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

time reached) or to the start of the [Channel](#page-31-6) before the first recurrence occurs.c

*Available via* Gpt.h

*Upstream requirements:* [SRS\\_Gpt\\_12117](#page-15-8)

the function shall return the target time.c

means even for the same timer channel.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

by the configuration parameter: [GptTimeElapsedApi](#page-71-0).c

dIf development error detection is enabled for GPT module:

the [Channel](#page-31-6) has been started.c

<span id="page-32-2"></span>**[SWS\_Gpt\_00010]**

value "0".c

ping.c

<span id="page-32-0"></span>**[SWS\_Gpt\_00195]**

<span id="page-32-1"></span>**[SWS\_Gpt\_00222]**

[GPT\\_E\\_UNINIT](#page-22-7).c

c

enabled)

-

**[SWS\_Gpt\_00210]** dIf development error detection is enabled for GPT module:

State / Circumstance Timer channel state Return value Development error (if

Driver uninitialized - 0 [GPT\\_E\\_UNINIT](#page-22-7)

expired (only one-shot

mode)

<span id="page-33-0"></span>**8.3.5 Gpt\_GetTimeRemaining**

*Upstream requirements:* [SRS\\_Gpt\\_12117](#page-15-8)

*Service Name* Gpt\_GetTimeRemaining

*Upstream requirements:* [SRS\\_Gpt\\_12117](#page-15-8)

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Gpt.h

the time already elapsed.c

<span id="page-33-1"></span>**[SWS\_Gpt\_00083]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-33-4"></span>)

*Syntax* [Gpt\\_ValueType](#page-25-4) Gpt\_GetTimeRemaining (

<span id="page-33-3"></span>[Gpt\\_ChannelType](#page-25-5) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Return value* [Gpt\\_ValueType](#page-25-4) Remaining timer value (in number of ticks)

dThe function [Gpt\\_GetTimeRemaining](#page-33-3) shall return the timer value remaining until the target time will be reached next time. The remaining time is the "target time" minus

34 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

*Description* Returns the time remaining until the target time is reached.

Driver initialized

d

c

If the parameter [Channel](#page-31-6) is invalid (not within the range specified by configuration), the function [Gpt\\_GetTimeElapsed](#page-31-5) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

> initialized 0 running elapsed time stopped elapsed time at moment of

Invalid parameter "Channel" all 0 [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8) **Table 8.1: Return values and DET errors of Gpt\_GetTimeElapsed**

<span id="page-33-2"></span>**[SWS\_Gpt\_00283] Definition of API function Gpt\_GetTimeRemaining**

stopping

target time -

enabled)

-

**[SWS\_Gpt\_00301]** dIf the function [Gpt\\_GetTimeRemaining](#page-33-3) is called on a timer [Channel](#page-33-4) in state "initialized" ([Channel](#page-33-4) started never before), the function shall return

**[SWS\_Gpt\_00303]** dIf the function [Gpt\\_GetTimeRemaining](#page-33-3) is called on a timer [Channel](#page-33-4) in state "stopped", the function shall return the remaining time value at the

**[SWS\_Gpt\_00305]** dIf the function [Gpt\\_GetTimeRemaining](#page-33-3) is called on a [Channel](#page-33-4) configured for "one-shot mode" in state "expired" (timer has reached the target time),

**[SWS\_Gpt\_00114]** dThe function [Gpt\\_GetTimeRemaining](#page-33-3) shall be fully reentrant,

dThe function [Gpt\\_GetTimeRemaining](#page-33-3) shall be pre compile time configurable

If the driver is not initialized, the function [Gpt\\_GetTimeRemaining](#page-33-3) shall raise the

If the parameter [Channel](#page-33-4) is invalid (not within the range specified by configuration), the function [Gpt\\_GetTimeRemaining](#page-33-3) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

> initialized 0 running remaining time stopped remaining time at moment of

Invalid parameter "Channel" all 0 [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8) **Table 8.2: Return values and DET errors of Gpt\_GetTimeRemaining**

35 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

stopping

0 -

**[SWS\_Gpt\_00211]** dIf development error detection is enabled for GPT module:

State / Circumstance Timer channel state Return value Development error (if

Driver uninitialized - 0 [GPT\\_E\\_UNINIT](#page-22-7)

On/Off by the configuration parameter: [GptTimeRemainingApi](#page-71-1).c

dIf development error detection is enabled for GPT module:

expired (only one-shot

mode)

the value "0".c

moment of stopping.c

<span id="page-34-0"></span>**[SWS\_Gpt\_00196]**

<span id="page-34-1"></span>**[SWS\_Gpt\_00223]**

error [GPT\\_E\\_UNINIT](#page-22-7).c

Driver initialized

the function shall return the value "0".c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

this means even for the same timer [Channel](#page-33-4).c

<span id="page-35-0"></span>**8.3.6 Gpt\_StartTimer**

d

c

*Upstream requirements:* [SRS\\_Gpt\\_12128](#page-15-9)

*Syntax* void Gpt\_StartTimer (

)

*Reentrancy* Reentrant (but not for the same timer channel)

*Service Name* Gpt\_StartTimer

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

<span id="page-35-1"></span>**[SWS\_Gpt\_00274]**

<span id="page-35-2"></span>**[SWS\_Gpt\_00275]**

the target time is reached.c

target time.c

*Sync/Async* Synchronous

*Description* Starts a timer channel.

*Upstream requirements:* [SRS\\_Gpt\\_12128](#page-15-9)

*Upstream requirements:* [SRS\\_Gpt\\_12128](#page-15-9)

"running" if [Gpt\\_StartTimer](#page-35-4) is called.c

[Channel](#page-35-5)s used in concurrent calls are different.c

<span id="page-35-3"></span>**[SWS\_Gpt\_00284] Definition of API function Gpt\_StartTimer**

<span id="page-35-4"></span>[Gpt\\_ChannelType](#page-25-5) Channel, [Gpt\\_ValueType](#page-25-4) Value

*Parameters (in)* Channel Numeric identifier of the GPT channel.

<span id="page-35-5"></span>Value Target time in number of ticks.

dThe function [Gpt\\_StartTimer](#page-35-4) shall start the selected timer [Channel](#page-35-5) with a defined

dIf configured and enabled, an interrupt notification or a wakeup interrupt occurs, when

**[SWS\_Gpt\_00115]** dThe function [Gpt\\_StartTimer](#page-35-4) shall be reentrant, if the timer

**[SWS\_Gpt\_00364]** dThe state of the selected timer [Channel](#page-35-5) shall be changed to

If the parameter [Channel](#page-35-5) is invalid (not within the range specified by configuration),

36 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00212]** dIf development error detection is enabled for GPT module:

the function [Gpt\\_StartTimer](#page-35-4) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

<span id="page-36-1"></span>**[SWS\_Gpt\_00218]**

<span id="page-36-2"></span>**[SWS\_Gpt\_00224]**

<span id="page-36-0"></span>**8.3.7 Gpt\_StopTimer**

resolution).c

[E\\_UNINIT](#page-22-7).c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-14-9)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

*Upstream requirements:* [SRS\\_Gpt\\_12119](#page-15-10)

*Syntax* void Gpt\_StopTimer (

<span id="page-36-6"></span>)

*Reentrancy* Reentrant (but not for the same timer channel)

*Service Name* Gpt\_StopTimer

*Sync/Async* Synchronous

*Description* Stops a timer channel.

*Upstream requirements:* [SRS\\_Gpt\\_12119](#page-15-10)

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

<span id="page-36-3"></span>**[SWS\_Gpt\_00013]**

dIf development error detection is enabled for GPT module:

dIf development error detection is enabled for GPT module:

"running", the function shall raise the runtime error [GPT\\_E\\_BUSY](#page-22-6).c

<span id="page-36-4"></span>**[SWS\_Gpt\_00285] Definition of API function Gpt\_StopTimer**

<span id="page-36-5"></span>[Gpt\\_ChannelType](#page-25-5) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

dThe function [Gpt\\_StopTimer](#page-36-5) shall stop the selected timer [Channel](#page-36-6).c

37 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

The function [Gpt\\_StartTimer](#page-35-4) shall raise the error [GPT\\_E\\_PARAM\\_VALUE](#page-22-9) if the parameter Value is "0" or not within the allowed range (exceeding the maximum timer

If the driver is not initialized, the function [Gpt\\_StartTimer](#page-35-4) shall raise the error [GPT\\_-](#page-22-7)

**[SWS\_Gpt\_00084]** dIf the function [Gpt\\_StartTimer](#page-35-4) is called on a [Channel](#page-35-5) in state

**[SWS\_Gpt\_00343]** dThe state of the selected timer [Channel](#page-36-6) shall be changed to

If the function [Gpt\\_StopTimer](#page-36-5) is called on a [Channel](#page-36-6) in state "initialized", "stopped"

**[SWS\_Gpt\_00344]** dIf the function [Gpt\\_StopTimer](#page-36-5) is called on a [Channel](#page-36-6) in state "initialized", "stopped" or "expired", the function shall leave without any action (no

**[SWS\_Gpt\_00116]** dThe function [Gpt\\_StopTimer](#page-36-5) shall be reentrant, if the timer

If the parameter [Channel](#page-36-6) is invalid (not within the range specified by configuration),

If the driver is not initialized, the function [Gpt\\_StopTimer](#page-36-5) shall raise the error [GPT\\_-](#page-22-7)

**[SWS\_Gpt\_00213]** dIf development error detection is enabled for GPT module:

the function [Gpt\\_StopTimer](#page-36-5) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

<span id="page-37-2"></span>**[SWS\_Gpt\_00286] Definition of API function Gpt\_EnableNotification**

<span id="page-37-3"></span>[Gpt\\_ChannelType](#page-25-5) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

5

38 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00099]** dIf development error detection is enabled for GPT module:

or "expired", the function shall not raise a development error.c

[Channel](#page-36-6)s used in concurrent calls are different.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

<span id="page-37-0"></span>**8.3.8 Gpt\_EnableNotification**

*Upstream requirements:* [SRS\\_Gpt\\_12121](#page-15-11)

*Service Name* Gpt\_EnableNotification

*Service ID [hex]* 0x07

*Sync/Async* Synchronous

*Syntax* void Gpt\_EnableNotification (

*Reentrancy* Reentrant (but not for the same timer channel)

<span id="page-37-4"></span>)

dIf development error detection is enabled for GPT module:

"stopped" if [Gpt\\_StopTimer](#page-36-5) is called.c

change of the [Channel](#page-36-6) state).c

<span id="page-37-1"></span>**[SWS\_Gpt\_00225]**

[E\\_UNINIT](#page-22-7).c

d

4

dThe function [Gpt\\_EnableNotification](#page-37-3) shall enable the interrupt notification of the referenced [Channel](#page-37-4) configured for notification (see also [\[SWS\\_Gpt\\_00233\]](#page-50-1)). The

Comment: This attribute affects the interrupt notification always when the driver is in

**[SWS\_Gpt\_00117]** dThe function [Gpt\\_EnableNotification](#page-37-3) shall be reentrant, if

dThe function [Gpt\\_EnableNotification](#page-37-3) shall be pre compile time configurable On/Off by the configuration parameter: [GptEnableDisableNotificationApi](#page-70-1).c

If the driver is not initialized, the function [Gpt\\_EnableNotification](#page-37-3) shall raise the

If the parameter [Channel](#page-37-4) is invalid (not within the range specified by configuration), the function [Gpt\\_EnableNotification](#page-37-3) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

If no valid notification function is configured (GptNotification), the function [Gpt\\_En-](#page-37-3)

39 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00214]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00377]** dIf development error detection is enabled for GPT module:

[ableNotification](#page-37-3) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

*Description* Enables the interrupt notification for a channel (relevant in normal mode).

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-16-6) [SRS\\_SPAL\\_12067,](#page-16-7) [SRS\\_Gpt\\_12121](#page-15-11)

function shall save an attribute like "notification enabled" of the [Channel](#page-37-4).c

"normal mode". In "sleep mode" the attribute has no influence.

the timer [Channel](#page-37-4)s used in concurrent calls are different.c

dIf development error detection is enabled for GPT module:

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

<span id="page-38-2"></span>**[SWS\_Gpt\_00014]**

<span id="page-38-0"></span>**[SWS\_Gpt\_00199]**

<span id="page-38-1"></span>**[SWS\_Gpt\_00226]**

error [GPT\\_E\\_UNINIT](#page-22-7).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

c

<span id="page-39-0"></span>**8.3.9 Gpt\_DisableNotification**

d

c

*Upstream requirements:* [SRS\\_Gpt\\_12122](#page-15-12)

*Service Name* Gpt\_DisableNotification

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

<span id="page-39-3"></span>**[SWS\_Gpt\_00015]**

<span id="page-39-1"></span>**[SWS\_Gpt\_00200]**

<span id="page-39-2"></span>**[SWS\_Gpt\_00227]**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

*Sync/Async* Synchronous

<span id="page-39-6"></span>)

*Syntax* void Gpt\_DisableNotification (

*Reentrancy* Reentrant (but not for the same timer channel)

<span id="page-39-4"></span>**[SWS\_Gpt\_00287] Definition of API function Gpt\_DisableNotification**

<span id="page-39-5"></span>[Gpt\\_ChannelType](#page-25-5) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Description* Disables the interrupt notification for a channel (relevant in normal mode).

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-16-6) [SRS\\_Gpt\\_12122,](#page-15-12) [SRS\\_SPAL\\_12067](#page-16-7)

function shall save an attribute like "notification disabled" of the [Channel](#page-39-6).c

"normal mode". In "sleep mode" the attribute has no influence.

the timer [Channel](#page-39-6)s used in concurrent calls are different.c

dIf development error detection is enabled for GPT module:

dThe function [Gpt\\_DisableNotification](#page-39-5) shall disable the interrupt notification of the referenced [Channel](#page-39-6) configured for notification (see also [\[SWS\\_Gpt\\_00233\]](#page-50-1)). The

Comment: This attribute affects the interrupt notification always when the driver is in

**[SWS\_Gpt\_00118]** dThe function [Gpt\\_DisableNotification](#page-39-5) shall be reentrant, if

dThe function [Gpt\\_DisableNotification](#page-39-5) shall be pre compile time configurable

40 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

On/Off by the configuration parameter: GptEnableDisableNotificationApi.c

If the driver is not initialized, the function [Gpt\\_DisableNotification](#page-39-5) shall raise the

If the parameter [Channel](#page-39-6) is invalid (not within the range specified by configuration), the function [Gpt\\_DisableNotification](#page-39-5) shall raise the error [GPT\\_E\\_PARAM\\_CHAN-](#page-22-8)

If no valid notification function is configured (GptNotification), the function [Gpt\\_Dis-](#page-39-5)

*Parameters (in)* Mode GPT\_MODE\_NORMAL: Normal operation mode of the GPT driver.

capable).

dThe function [Gpt\\_SetMode](#page-40-3) shall set the operation mode of the GPT driver to the

41 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

See also Gpt\_ModeType.

GPT\_MODE\_SLEEP: Sleep mode of the GPT driver (wakeup

**[SWS\_Gpt\_00217]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00379]** dIf development error detection is enabled for GPT module:

[ableNotification](#page-39-5) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

<span id="page-40-2"></span>**[SWS\_Gpt\_00288] Definition of API function Gpt\_SetMode**

<span id="page-40-3"></span>[Gpt\\_ModeType](#page-26-5) Mode

*Upstream requirements:* [SRS\\_SPAL\\_12169,](#page-16-8) [SRS\\_Gpt\\_13603](#page-15-13)

error [GPT\\_E\\_UNINIT](#page-22-7).c

<span id="page-40-0"></span>**8.3.10 Gpt\_SetMode**

*Service Name* Gpt\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

<span id="page-40-1"></span>**[SWS\_Gpt\_00151]**

given [Mode](#page-40-4) parameter.c

*Syntax* void Gpt\_SetMode (

<span id="page-40-4"></span>)

*Description* Sets the operation mode of the GPT.

*Upstream requirements:* [SRS\\_SPAL\\_12169,](#page-16-8) [SRS\\_Gpt\\_13603](#page-15-13)

[NEL](#page-22-8).c

d

c

**[SWS\_Gpt\_00255]** dThe function [Gpt\\_SetMode](#page-40-3) is only available if the configuration

The function [Gpt\\_SetMode](#page-40-3) shall enable the interrupt notification for all channels which are configured for notification and the notification is enabled (stored attribute) via the function [Gpt\\_EnableNotification](#page-37-3) prior. All other interrupt notifications shall be

The function [Gpt\\_SetMode](#page-40-3) shall enable the wakeup interrupts for all channels which are configured for wakeup and the wakeup is enabled (stored attribute) via the function

**[SWS\_Gpt\_00164]** dIf the function [Gpt\\_SetMode](#page-40-3) is called with parameter [Mode](#page-40-4) has the value GPT\_MODE\_SLEEP: All timer channels in state "running" which are not configured for wakeup or not enabled for wakeup interruption (stored attribute) via [Gpt\\_EnableWakeup](#page-44-4) shall be stopped and their state shall be changed to "stopped".c

**[SWS\_Gpt\_00165]** dIf the parameter [Mode](#page-40-4) has the value GPT\_MODE\_NORMAL, the function [Gpt\\_SetMode](#page-40-3) shall not restart automatically the timer channels which have

**[SWS\_Gpt\_00341]** dIf the parameter has the value GPT\_MODE\_SLEEP the function [Gpt\\_SetMode](#page-40-3) shall not start a wakeup timer automatically. First, the user shall call [Gpt\\_StartTimer](#page-35-4) to start a wakeup timer, after this the user shall call [Gpt\\_SetMode](#page-40-3)

If the driver is not initialized, the function [Gpt\\_SetMode](#page-40-3) shall raise the error [GPT\\_E\\_-](#page-22-7)

42 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00231]** dIf development error detection is enabled for GPT module:

[Gpt\\_EnableWakeup](#page-44-4) prior. All other wakeup interrupts shall be disabled.c

parameter [GptReportWakeupSource](#page-59-0) is enabled.c

dIf the parameter [Mode](#page-40-4) has the value GPT\_MODE\_NORMAL:

dIf the parameter [Mode](#page-40-4) has the value GPT\_MODE\_SLEEP:

*Upstream requirements:* [SRS\\_Gpt\\_13603](#page-15-13)

*Upstream requirements:* [SRS\\_Gpt\\_13603](#page-15-13)

been stopped by entering the sleep [Mode](#page-40-4).c

with parameter GPT\_MODE\_SLEEP.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

dIf development error detection is enabled for GPT module:

<span id="page-41-0"></span>**[SWS\_Gpt\_00228]**

[UNINIT](#page-22-7).c

<span id="page-41-1"></span>**[SWS\_Gpt\_00152]**

<span id="page-41-2"></span>**[SWS\_Gpt\_00153]**

disabled.c

The function [Gpt\\_SetMode](#page-40-3) shall raise the error [GPT\\_E\\_PARAM\\_MODE](#page-22-10) if the parameter

dThe function [Gpt\\_SetMode](#page-40-3) shall be pre compile time configurable On/Off by the

If the driver is in "sleep mode", the function [Gpt\\_SetMode](#page-40-3) shall restart all enabled

[Mode](#page-40-4) is invalid.c

<span id="page-42-1"></span>**[SWS\_Gpt\_00201]**

<span id="page-42-3"></span>**[SWS\_Gpt\_00392]**

<span id="page-42-4"></span>**[SWS\_Gpt\_00393]**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-13)

*Upstream requirements:* [SRS\\_Gpt\\_13607](#page-15-6)

*Upstream requirements:* [SRS\\_Gpt\\_13607](#page-15-6)

*Upstream requirements:* [SRS\\_Gpt\\_13602](#page-15-14)

*Service Name* Gpt\_DisableWakeup

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

*Sync/Async* Synchronous

*Syntax* void Gpt\_DisableWakeup (

<span id="page-42-6"></span>)

*Reentrancy* Reentrant (but not for the same timer channel)

GPT Predef Timers at value "0".c

<span id="page-42-0"></span>**8.3.11 Gpt\_DisableWakeup**

configuration parameter: [GptWakeupFunctionalityApi](#page-72-0).c

dIf the parameter [Mode](#page-40-4) has the value GPT\_MODE\_NORMAL:

dIf the parameter [Mode](#page-40-4) has the value GPT\_MODE\_SLEEP:

The function [Gpt\\_SetMode](#page-40-3) shall stop all enabled GPT Predef Timers.c

<span id="page-42-2"></span>**[SWS\_Gpt\_00289] Definition of API function Gpt\_DisableWakeup**

<span id="page-42-5"></span>[Gpt\\_ChannelType](#page-25-5) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Description* Disables the wakeup interrupt of a channel (relevant in sleep mode).

43 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-43-2"></span>**[SWS\_Gpt\_00159]**

<span id="page-43-0"></span>**[SWS\_Gpt\_00202]**

<span id="page-43-1"></span>**[SWS\_Gpt\_00229]**

[GPT\\_E\\_UNINIT](#page-22-7).c

*Upstream requirements:* [SRS\\_Gpt\\_13602](#page-15-14)

"wakeup disabled" of the [Channel](#page-42-6).c

mode". In "normal mode" the attribute has no influence.

portWakeupSource is statically configured available.c

timer channels used in concurrent calls are different.c

the configuration parameter: [GptWakeupFunctionalityApi](#page-72-0).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-13)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

dThe function [Gpt\\_DisableWakeup](#page-42-5) shall disable the wakeup interrupt of the referenced [Channel](#page-42-6) configured for wakeup. The function shall save an attribute like

Comment: This attribute affects the wakeup interrupt always when the driver is in "sleep

**[SWS\_Gpt\_00157]** dThe function [Gpt\\_DisableWakeup](#page-42-5) is only feasible, if GptRe-

**[SWS\_Gpt\_00155]** dThe function [Gpt\\_DisableWakeup](#page-42-5) shall be reentrant, if the

dThe function [Gpt\\_DisableWakeup](#page-42-5) shall be pre compile time configurable On/Off by

If the parameter [Channel](#page-42-6) is invalid (not within the range specified by configuration) or channel wakeup is not enabled by configuration (GptEnableWakeup), the function

If the driver is not initialized, the function [Gpt\\_DisableWakeup](#page-42-5) shall raise the error

44 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00215]** dIf development error detection is enabled for GPT module:

[Gpt\\_DisableWakeup](#page-42-5) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

dIf development error detection is enabled for GPT module:

<span id="page-44-0"></span>**8.3.12 [Gpt\\_EnableWakeup](#page-44-4)**

d

c

*Upstream requirements:* [SRS\\_Gpt\\_13602](#page-15-14)

*Syntax* void Gpt\_EnableWakeup (

<span id="page-44-5"></span>)

*Upstream requirements:* [SRS\\_Gpt\\_13602](#page-15-14)

"wakeup enabled" of the channel.c

*Reentrancy* Reentrant (but not for the same timer channel)

mode". In "normal mode" the attribute has no influence.

WakeupSource is statically configured available.c

[Channel](#page-44-5)s used in concurrent calls are different.c

the configuration parameter: [GptWakeupFunctionalityApi](#page-72-0).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-14-13)

*Service Name* Gpt\_EnableWakeup

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

<span id="page-44-2"></span>**[SWS\_Gpt\_00160]**

<span id="page-44-1"></span>**[SWS\_Gpt\_00203]**

*Sync/Async* Synchronous

<span id="page-44-3"></span>**[SWS\_Gpt\_00290] Definition of API function Gpt\_EnableWakeup**

<span id="page-44-4"></span>[Gpt\\_ChannelType](#page-25-5) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Description* Enables the wakeup interrupt of a channel (relevant in sleep mode).

dThe function [Gpt\\_EnableWakeup](#page-44-4) shall enable the wakeup interrupt of the referenced [Channel](#page-44-5) configured for wakeup. The function shall save an attribute like

Comment: This attribute affects the wakeup interrupt always when the driver is in "sleep

**[SWS\_Gpt\_00158]** dThe function [Gpt\\_EnableWakeup](#page-44-4) is only feasible, if GptReport-

**[SWS\_Gpt\_00156]** dThe function [Gpt\\_EnableWakeup](#page-44-4) shall be reentrant, if the timer

dThe function [Gpt\\_EnableWakeup](#page-44-4) shall be pre compile time configurable On/Off by

45 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-45-1"></span>**[SWS\_Gpt\_00230]**

[GPT\\_E\\_UNINIT](#page-22-7).c

<span id="page-45-0"></span>**8.3.13 Gpt\_CheckWakeup**

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Gpt\_CheckWakeup

*Syntax* void Gpt\_CheckWakeup (

)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

dIf development error detection is enabled for GPT module:

If the driver is not initialized, the function [Gpt\\_EnableWakeup](#page-44-4) shall raise the error

If the parameter [Channel](#page-44-5) is invalid (not within the range specified by configuration) or channel wakeup is not enabled by configuration (GptEnableWakeup), the function

**[SWS\_Gpt\_00216]** dIf development error detection is enabled for GPT module:

[Gpt\\_EnableWakeup](#page-44-4) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-22-8).c

**[SWS\_Gpt\_00328] Definition of API function Gpt\_CheckWakeup** d

<span id="page-45-2"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Information on wakeup source to be checked. The associated

*Description* Checks if a wakeup capable GPT channel is the source for a wakeup event and calls the ECU

**[SWS\_Gpt\_00321]** dThe function [Gpt\\_CheckWakeup](#page-45-2) shall check if a wakeup capable GPT channel is the source for a wakeup event and call EcuM\_SetWakeupEvent to

**[SWS\_Gpt\_00322]** dThe function [Gpt\\_CheckWakeup](#page-45-2) is only feasible, if GptReport-

**[SWS\_Gpt\_00323]** dThe function [Gpt\\_CheckWakeup](#page-45-2) shall be reentrant, by reason of

46 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

indicate a valid timer wakeup event to the ECU State Manager [\[5\]](#page-11-7).c

WakeupSource is statically configured available.c

possible usage in concurrent interrupt service routines.c

GPT channel can be determined from configuration data.

state manager service EcuM\_SetWakeupEvent in case of a valid GPT channel wakeup event.

**[SWS\_Gpt\_00324]** dThe function [Gpt\\_CheckWakeup](#page-45-2) shall be pre compile time configurable On/Off by the configuration parameter: [GptWakeupFunctionalityApi](#page-72-0).c

If the driver is not initialized, the function [Gpt\\_CheckWakeup](#page-45-2) shall raise the error

<span id="page-46-2"></span>**[SWS\_Gpt\_00394] Definition of API function Gpt\_GetPredefTimerValue**

<span id="page-46-4"></span>[Gpt\\_PredefTimerType](#page-26-6) PredefTimer,

*Parameters (out)* TimeValuePtr Pointer to time value destination data in RAM

Note: It is strongly recommended to check the return value of the function [Gpt\\_-](#page-46-4) [GetPredefTimerValue](#page-46-4) on user software level. When E\_NOT\_OK is returned the

dThe function [Gpt\\_GetPredefTimerValue](#page-46-4) shall return the current value of the GPT

47 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

time value - pointed by [TimeValuePtr](#page-46-5) - may be invalid and must not be used.

<span id="page-46-5"></span>E\_NOT\_OK: aborted due to errors

*Return value* Std\_ReturnType E\_OK: no error has been detected

*Description* Delivers the current value of the desired GPT Predef Timer.

<span id="page-46-1"></span>**[SWS\_Gpt\_00325]**

[GPT\\_E\\_UNINIT](#page-22-7).c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

<span id="page-46-0"></span>**8.3.14 Gpt\_GetPredefTimerValue**

*Upstream requirements:* [SRS\\_Gpt\\_13608](#page-15-15)

*Service Name* Gpt\_GetPredefTimerValue

<span id="page-46-6"></span>)

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* Gpt.h

<span id="page-46-3"></span>**[SWS\_Gpt\_00395]**

*Upstream requirements:* [SRS\\_Gpt\\_13608](#page-15-15)

Predef Timer passed by [PredefTimer](#page-46-6).c

*Sync/Async* Synchronous *Reentrancy* Reentrant

dIf development error detection is enabled for GPT module:

*Syntax* Std\_ReturnType Gpt\_GetPredefTimerValue (

*Parameters (in)* PredefTimer GPT Predef Timer

uint32\* TimeValuePtr

**[SWS\_Gpt\_00396]** dIf the timer value of the function [Gpt\\_GetPredefTimerValue](#page-46-4)

dThe function [Gpt\\_GetPredefTimerValue](#page-46-4) shall be fully reentrant, this means even

dIf the GPT driver is not initialized, in "sleep mode" or the GPT Predef Timer is not

Note: This is to inform user software if the hardware timer is not running, independent of development error detection is enabled for GPT module enabled/disabled for the GPT module. The function [Gpt\\_GetPredefTimerValue](#page-46-4) is used by the Time Service module which is part of the Services Layer. The user of the Time Service module shall

If the driver is not initialized, the function [Gpt\\_GetPredefTimerValue](#page-46-4) shall raise the

If the parameter [PredefTimer](#page-46-6) is invalid, the function [Gpt\\_GetPredefTimerValue](#page-46-4)

If the GPT Predef Timer passed by the parameter [PredefTimer](#page-46-6) is not enabled, the function [Gpt\\_GetPredefTimerValue](#page-46-4) shall raise the development error [GPT\\_E\\_-](#page-22-11)

**[SWS\_Gpt\_00401]** dIf the driver is in "sleep mode", the function [Gpt\\_GetPredef-](#page-46-4)

48 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00400]** dIf development error detection is enabled for GPT module:

enabled, the function [Gpt\\_GetPredefTimerValue](#page-46-4) shall return E\_NOT\_OK.c

is less than 32 bit (16bit or 24bit timer), the upper bits shall be filled with zero.c

<span id="page-47-3"></span>**[SWS\_Gpt\_00397]**

<span id="page-47-2"></span>**[SWS\_Gpt\_00402]**

<span id="page-47-1"></span>**[SWS\_Gpt\_00398]**

error [GPT\\_E\\_UNINIT](#page-22-7).c

[PARAM\\_PREDEF\\_TIMER](#page-22-11).c

<span id="page-47-0"></span>**[SWS\_Gpt\_00399]**

*Upstream requirements:* [SRS\\_Gpt\\_13608](#page-15-15)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

have a chance to cope with missed timer support.

dIf development error detection is enabled for GPT module:

dIf development error detection is enabled for GPT module:

[TimerValue](#page-46-4) shall raise the runtime error [GPT\\_E\\_MODE](#page-22-12).c

shall raise the development error [GPT\\_E\\_PARAM\\_PREDEF\\_TIMER](#page-22-11).c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-14-14)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-14-9)

for the same GPT Predef Timer.c

<span id="page-48-5"></span>**[SWS\_Gpt\_00403]**

layer modules.

None.

c

<span id="page-48-0"></span>**8.4 Callback notifications**

<span id="page-48-1"></span>**8.5 Scheduled functions**

<span id="page-48-2"></span>**8.6 Expected interfaces**

<span id="page-48-3"></span>**8.6.1 Mandatory interfaces**

<span id="page-48-4"></span>**8.6.2 Optional interfaces**

of the module.

ality of the module.

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-14-15) [SRS\\_BSW\\_00323](#page-14-9)

dIf development error detection is enabled for GPT module:

[TimerValue](#page-46-4) shall raise the error [GPT\\_E\\_PARAM\\_POINTER](#page-22-4).c

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

If the parameter [TimeValuePtr](#page-46-5) is a null pointer, the function [Gpt\\_GetPredef-](#page-46-4)

Since the GPT is a driver module it doesn't provide any callback functions for lower

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-48-6"></span>**[SWS\_Gpt\_91002] Definition of mandatory interfaces required by module Gpt** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This section defines all interfaces, which are required to fulfill an optional functionality

49 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

been configured then this callout shall be called.

wakeup sources. It will pass the argument to the integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same interrupt.

<span id="page-49-3"></span>**[SWS\_Gpt\_00406] Definition of optional interfaces requested by module Gpt**

Det\_ReportError Det.h Service to report development errors.

EcuM\_CheckWakeup EcuM.h This function can be called to check the given

**[SWS\_Gpt\_00326]** dEcuM\_CheckWakeup shall be called within the Interrupt Service Routine, servicing the GPT channel wakeup event on wakeup-capable channels.c

dThe ISR's, providing the wakeup events, shall be responsible for resetting the interrupt

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-49-0"></span>**[SWS\_Gpt\_00292] Definition of configurable interface Gpt\_Notifica-**

<span id="page-49-5"></span>5

50 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

*Upstream requirements:* [SRS\\_SPAL\\_00157](#page-16-6)

*Upstream requirements:* [SRS\\_SPAL\\_12129](#page-16-9)

are not fixed because they are configurable.

*Service Name* Gpt\_Notification\_<channel>

*Upstream requirements:* [SRS\\_BSW\\_00375,](#page-14-16) [SRS\\_SPAL\\_12069](#page-16-10)

*Syntax* void Gpt\_Notification\_<channel> ( void )

flags (if needed by hardware).c

<span id="page-49-1"></span>**8.6.3 Configurable interfaces**

<span id="page-49-2"></span>**8.6.3.1 GPT Notification**

**tion\_<channel>**

d

*API Function Header File Description*

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

d

c

<span id="page-49-4"></span>**[SWS\_Gpt\_00327]**

4

*Description* Callback routine provided by the user to notify the caller when defined target time of the

The GPT module's environment shall declare a separate notification for each channel

**[SWS\_Gpt\_00086]** dThe callback notifications [Gpt\\_Notification\\_<channel>](#page-49-5) shall be configurable as pointers to user defined functions within the configuration

to avoid parameters in notification services and to improve run time efficiency.

**[SWS\_Gpt\_00093]** dWhen disabled, the GPT Driver will send no notification.c

dThe GPT Driver shall invoke a notification whenever the defined target time of the

dThe ISR's, providing the timer events, shall be responsible for resetting the interrupt

**[SWS\_Gpt\_00362]** dFor all available channels, callback functions have to be declared

51 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

flags (if needed by hardware) and calling the according notification function.c

*Sync/Async* Synchronous

*Available via* Gpt\_Externals.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c

structure.c

<span id="page-50-0"></span>**[SWS\_Gpt\_00209]**

<span id="page-50-1"></span>**[SWS\_Gpt\_00233]**

channel is reached.c

<span id="page-50-2"></span>**[SWS\_Gpt\_00206]**

by the configuration tool.c

*Reentrancy* GPT user implementation dependant.

channel is reached.

*Upstream requirements:* [SRS\\_BSW\\_00375,](#page-14-16) [SRS\\_SPAL\\_12069](#page-16-10)

*Upstream requirements:* [SRS\\_SPAL\\_12067,](#page-16-7) [SRS\\_Gpt\\_12120](#page-15-16)

*Upstream requirements:* [SRS\\_SPAL\\_12129](#page-16-9)

dEach channel shall provide its own notification if configured.c

<span id="page-51-0"></span>**8.7 Error detection**

*Upstream requirements:* [SRS\\_SPAL\\_12448](#page-16-11)

dIf the GptDevErrorDetect switch is enabled:

sired functionality (leave service without any action).c

When a development error occurs the corresponding GPT function shall skip the de-

52 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-51-1"></span>**[SWS\_Gpt\_00332]**

<span id="page-52-0"></span>**9 Sequence diagrams**

<span id="page-52-2"></span>**9.2 GPT continuous mode**

Channel 2 is configured as "Continuous Mode"

synchronous and re-entrant.

<span id="page-52-1"></span>**9.1 Gpt\_Init**

All functions except Gpt\_Init, Gpt\_DeInit, Gpt\_GetVersionInfo and Gpt\_SetMode are

«module» Gpt

The ECU State Manager (EcuM) is responsible for calling the init function.

Gpt\_Init(const Gpt\_ConfigType\*)

Gpt\_Init()

**Figure 9.1: Sequence Diagram - Gpt\_Init**

53 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

«module» EcuM

> «Peripheral» GPT Hardware

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

- 

**Figure 9.2: Sequence Diagram - GPT continuous mode**

54 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver


-

- - --

- - --

Gpt\_Notification\_Channel2()

Gpt\_Notification\_Channel2()

Gpt\_StopTimer(Gpt\_ChannelType)

Gpt\_StopTimer()

<span id="page-53-0"></span>**9.3 GPT one-shot mode**

Channel 1 is configured for "One-shot Mode"

Gpt\_Notification\_Channel2()

Gpt\_Notification\_Channel2()

Gpt\_GetTimeElapsed(Gpt\_ValueType, Gpt\_ChannelType): Gpt\_ValueType

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_EnableNotification()

Gpt\_StartTimer()

Gpt\_Notification\_Channel2() Gpt\_Notification\_Channel2()

Gpt\_GetTimeElapsed()

Gpt\_ValueType)

-

- - --

-

 -

-

 -

-

 -

 -

> - -

«module» Gpt

Gpt User

> «Peripheral» GPT Hardware

Timer has reached target time(set by Gpt\_StartTimer)

«module» Gpt

> -

- -


-

 -

-

- --

 -

 -

 -

 -

 - - --

 - -

Gpt User

 - 

 - - -

Gpt\_ValueType)

<span id="page-54-0"></span>**9.4 Disable/Enable Notifications**

time the 2nd time (period 2).

enabled.

 -

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_DeInit()

**Figure 9.3: Sequence Diagram - GPT one-shot mode**

The sequence diagram shown in this chapter explains the behavior of the driver, when the notification is disabled, while the timer is still running in continuous mode. If the notification is disabled, the user will not be informed, when the timer reaches the target

This notification is discarded and not made up again, when the notification is re-

55 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

Gpt\_DeInit()

Gpt\_StopTimer()

Gpt\_GetTimeRemaining()

Gpt\_StopTimer(Gpt\_ChannelType)

Gpt\_StartTimer()

Gpt\_GetTimeRemaining(Gpt\_ValueType, Gpt\_ChannelType): Gpt\_ValueType

Gpt\_Notification\_Channel1()

Gpt\_Notification\_Channel1()

Gpt\_EnableNotification()

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_StartTimer()

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_ValueType)

> «Peripheral» GPT Hardware

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

«module» Gpt

> -

- - --

- - --

- - --

 - - 

 - - 

-

 - 

Gpt User

- 

- 

<span id="page-55-0"></span>**9.5 Wakeup**

specification [\[5\]](#page-11-7).

 - 

 - -

 -

 -

- 

- -

 -- -

Gpt\_Notification\_<channel>()

Gpt\_Notification\_<channel>()

Gpt\_EnableNotification()

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_Notification\_<channel>()

Gpt\_DisableNotification()

Gpt\_DisableNotification(Gpt\_ChannelType)

Gpt\_Notification\_<channel>()

Gpt\_StartTimer() Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_EnableNotification() Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_ValueType)

 -

 -

**Figure 9.4: Sequence Diagram - Disable/Enable Notifications**

Note: Sequence charts on timer wakeup can be found in the ECU state manager

56 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-56-0"></span>**10 Configuration specification**

<span id="page-56-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral.

<span id="page-56-3"></span>**10.2.1 Gpt**

**Included Containers**

GPT.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-56-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-56-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Gpt\_00407]** dThe GPT module shall reject configurations with partition map-

[GptChannelConfigSet](#page-63-1) 1 This container is the base of a Configuration Set which contains

5

57 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-56-4"></span>the configured GPT channels. This way, different configuration

sets can be defined for post-build process.

intend to leave Chapter [10.1](#page-56-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-73-0) specifies published information of the module GPT.

<span id="page-56-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-24-0)

pings which are not supported by the implementation.c

**[ECUC\_Gpt\_00336] Definition of EcucModuleDef Gpt** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Gpt (General Purpose Timer) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Module Name** Gpt

**Post-Build Variant Support** true

4

[GptConfigurationOfOptApiServices](#page-70-2) 1 This container contains all configuration switches for configuring

**[ECUC\_Gpt\_00183] Definition of EcucParamConfContainerDef GptDriverConfig-**

**Description** This container contains the module-wide configuration (parameters) of the GPT Driver

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[GptDevErrorDetect](#page-58-0) 1 [\[ECUC\\_Gpt\\_00321\]](#page-58-1) [GptPredefTimer100us32bitEnable](#page-58-2) 1 [\[ECUC\\_Gpt\\_00335\]](#page-58-3) [GptPredefTimer1usEnablingGrade](#page-58-4) 1 [\[ECUC\\_Gpt\\_00334\]](#page-58-5) [GptReportWakeupSource](#page-59-0) 1 [\[ECUC\\_Gpt\\_00322\]](#page-59-1) [GptEcucPartitionRef](#page-59-2) 0..\* [\[ECUC\\_Gpt\\_00337\]](#page-59-3) [GptKernelEcucPartitionRef](#page-60-0) 0..1 [\[ECUC\\_Gpt\\_00338\]](#page-60-1)

[GptClockReferencePoint](#page-62-1) 1..\* This container contains a parameter, which represents a

58 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

(defined in module MCU).

reference to a container of the type McuClockReferencePoint

[GptDriverConfiguration](#page-57-1) 1 This container contains the module-wide configuration

optional API services of the GPT driver.

<span id="page-57-1"></span>(parameters) of the GPT Driver

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

<span id="page-57-0"></span>**10.2.2 GptDriverConfiguration**

**Parent Container** [Gpt](#page-56-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** GptDriverConfiguration

c

**uration** d

<span id="page-58-1"></span>**[ECUC\_Gpt\_00321] Definition of EcucBooleanParamDef GptDevErrorDetect** d

<span id="page-58-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-58-3"></span>**[ECUC\_Gpt\_00335] Definition of EcucBooleanParamDef GptPredef**

<span id="page-58-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Specifies the grade of enabling the GPT Predef Timers with 1µs tick duration.

TIMER\_1US\_16BIT\_ENABLED

<span id="page-58-5"></span>**[ECUC\_Gpt\_00334] Definition of EcucEnumerationParamDef GptPredefTimer1us**

5

59 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-58-4"></span>16bit timer enabled

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Parameter Name** GptDevErrorDetect **Parent Container** [GptDriverConfiguration](#page-57-1)

**Type** EcucBooleanParamDef

**Parameter Name** GptPredefTimer100us32bitEnable

**Parameter Name** GptPredefTimer1usEnablingGrade

**Parent Container** [GptDriverConfiguration](#page-57-1)

**Range** GPT\_PREDEF\_

**Type** EcucEnumerationParamDef

**Description** Enables/disables the GPT Predef Timer 100µs32bit.

**Parent Container** [GptDriverConfiguration](#page-57-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Timer100us32bitEnable** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**EnablingGrade** d

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

16 and 24bit timers enabled

disabled

16, 24 and 32bit timers enabled

4

**Pre-compile time** X All Variants

GPT\_PREDEF\_ TIMER\_1US\_16\_24BIT\_

GPT\_PREDEF\_

TIMER\_1US\_16\_24\_32BIT\_

GPT\_PREDEF\_TIMER\_1US\_

**Link time** –

**Post-build time** –

<span id="page-59-1"></span>**[ECUC\_Gpt\_00322] Definition of EcucBooleanParamDef GptReportWakeup**

<span id="page-59-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-59-3"></span>**[ECUC\_Gpt\_00337] Definition of EcucReferenceDef GptEcucPartitionRef** d

**Description** Maps the GPT driver to zero or multiple ECUC partitions to make the driver API

independent instance in the according ECUC partition.

5

60 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

interfaces operate as follows:

kernel.

**Type** Reference to EcucPartition

<span id="page-59-2"></span>available in the according partition. Depending on the addressed timer resource the

a) In case of partition local timer resources (n:1 mapping) the API operates as an

b) In case of global timer resources (1:m mapping) the API operates on the global timer resource either by protected access to the resource or by implementing an according

ENABLED

ENABLED

DISABLED

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** GptEcucPartitionRef **Parent Container** [GptDriverConfiguration](#page-57-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** GptReportWakeupSource **Parent Container** [GptDriverConfiguration](#page-57-1)

**Type** EcucBooleanParamDef

**Description** Enables/Disables wakeup source reporting.

**Value Configuration Class**

c

c

**Source** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-60-1"></span>**[ECUC\_Gpt\_00338] Definition of EcucReferenceDef GptKernelEcucPartitionRef**

**Description** Maps the GPT kernel to zero or one ECUC partitions to assign the driver kernel to a

without a kernel (refer to definition of GptEcucPartitionRef).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

61 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

the GPT driver is mapped to.

<span id="page-60-0"></span>certain core. The ECUC partition referenced is a subset of the ECUC partitions where

Note: The kernel reference shall not be set in case the GPT driver is implemented

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** GptKernelEcucPartitionRef **Parent Container** [GptDriverConfiguration](#page-57-1)

**Type** Reference to EcucPartition

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

> GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

GPT\_PREDEF\_TIMER\_1US\_DISABLED: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+subContainer

GPT\_PREDEF\_TIMER\_1US\_16BIT\_ENABLED: EcucEnumerationLiteralDef

GPT\_PREDEF\_TIMER\_1US\_16\_24BIT\_ENABLED: EcucEnumerationLiteralDef

GPT\_PREDEF\_TIMER\_1US\_16\_24\_32BIT\_ENABLED: EcucEnumerationLiteralDef

Gpt: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

GptDriverConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

GptDevErrorDetect: EcucBooleanParamDef defaultValue = false GptReportWakeupSource: EcucBooleanParamDef

GptPredefTimer100us32bitEnable: EcucBooleanParamDef

GptPredefTimer1usEnablingGrade: EcucEnumerationParamDef

GptEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

GptKernelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

GptClockReferencePoint: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.1: Scope of the GPT Driver configuration**

62 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

+parameter

+subContainer

+parameter

+parameter

+reference

+reference

+parameter

GptConfigurationOfOptApiServices: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

GptChannelConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

GptChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

+literal

+literal

**Figure 10.2: Scope of the GPT Clock Configuration**

<span id="page-62-2"></span>**[SWS\_Gpt\_CONSTR\_00001]** dThe ECUC partitions referenced by GptKernelEcuc-PartitionRef shall be a subset of the ECUC partitions referenced by GptEcucPartition-

<span id="page-62-3"></span>**[SWS\_Gpt\_CONSTR\_00003]** dIf GptEcucPartitionRef references one or more ECUC partitions, GptKernelEcucPartitionRef shall have a multiplicity of one and reference one

**[ECUC\_Gpt\_00329] Definition of EcucParamConfContainerDef GptClockRefer-**

**Description** This container contains a parameter, which represents a reference to a container of the

63 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

support multiple clock references (hardware dependent).

<span id="page-62-1"></span>type McuClockReferencePoint (defined in module MCU). A container is needed to

Ref.c

**encePoint** d

**Configuration Parameters**

of these ECUC partitions as well.c

<span id="page-62-0"></span>**10.2.3 GptClockReferencePoint**

**Container Name** GptClockReferencePoint **Parent Container** [GptDriverConfiguration](#page-57-1)

**Included Parameters**

**No Included Containers**

**Parameter Name** GptClockReference **Parent Container** [GptClockReferencePoint](#page-62-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

GptClockReferencePoint: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-63-0"></span>**10.2.4 GptChannelConfigSet**

**Parent Container** [Gpt](#page-56-4)

**Configuration Parameters**

**No Included Parameters**

**Container Name** GptChannelConfigSet

c

c

**figSet** d

**Parameter Name Multiplicity ECUC ID**

automatically.

**Type** Reference to McuClockReferencePoint

[GptClockReference](#page-63-2) 1 [\[ECUC\\_Gpt\\_00330\]](#page-63-3)

<span id="page-63-3"></span>**[ECUC\_Gpt\_00330] Definition of EcucReferenceDef GptClockReference** d

**Link time** –

**Post-build time** –

GptClockReference: EcucReferenceDef +reference +destination

**Figure 10.3: GptClockreferencePoint**

**[ECUC\_Gpt\_00269] Definition of EcucParamConfContainerDef GptChannelCon-**

**Description** This container is the base of a Configuration Set which contains the configured GPT

64 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-63-1"></span>channels. This way, different configuration sets can be defined for post-build process.

**Description** Reference to a container of the type McuClockReferencePoint, to select an input clock.

**Pre-compile time** X All Variants

<span id="page-63-2"></span>The configuration editor for the GPT module can support the integrator by only allowing a selection of those clock reference points that can be connected physically to the GPT hardware peripheral. The desired frequency (desired by GPT) has to be the same as the selected and provided frequency of the MCU configuration. This has to be checked

> McuClockReferencePoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Included Containers**

**figuration** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-64-0"></span>**10.2.5 GptChannelConfiguration**

<span id="page-64-1"></span>**Container Name** GptChannelConfiguration **Parent Container** [GptChannelConfigSet](#page-63-1)

**Description** Configuration of an individual GPT channel.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** GptChannelId

**Multiplicity** 1

**Parent Container** [GptChannelConfiguration](#page-64-1)

**Parameter Name Multiplicity ECUC ID**

[GptChannelId](#page-64-2) 1 [\[ECUC\\_Gpt\\_00308\]](#page-64-3) [GptChannelMode](#page-65-1) 1 [\[ECUC\\_Gpt\\_00309\]](#page-65-2) [GptChannelTickFrequency](#page-65-3) 1 [\[ECUC\\_Gpt\\_00331\]](#page-65-0) [GptChannelTickValueMax](#page-66-1) 1 [\[ECUC\\_Gpt\\_00332\]](#page-66-2) [GptEnableWakeup](#page-66-3) 1 [\[ECUC\\_Gpt\\_00311\]](#page-66-4) [GptNotification](#page-66-5) 0..1 [\[ECUC\\_Gpt\\_00312\]](#page-66-0) [GptChannelClkSrcRef](#page-67-0) 1 [\[ECUC\\_Gpt\\_00333\]](#page-67-1) [GptChannelEcucPartitionRef](#page-67-2) 0..\* [\[ECUC\\_Gpt\\_00339\]](#page-67-3)

[GptWakeupConfiguration](#page-69-2) 0..1 Function pointer to callback function (for non-wakeup

<span id="page-64-3"></span>**[ECUC\_Gpt\_00308] Definition of EcucIntegerParamDef GptChannelId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Channel Id of the GPT channel. This value will be assigned to the symbolic name

5

65 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-64-2"></span>derived of the GptChannelConfiguration container short name.

notification).

c

**Container Name Multiplicity Scope / Dependency**

[GptChannelConfiguration](#page-64-1) 1..\* This container contains the channel specific configuration of the GPT Driver.

**[ECUC\_Gpt\_00184] Definition of EcucParamConfContainerDef GptChannelCon-**

4

<span id="page-65-2"></span>**[ECUC\_Gpt\_00309] Definition of EcucEnumerationParamDef GptChannelMode** d

<span id="page-65-1"></span>GPT\_CH\_MODE\_CONTINUOUS After reaching the target time, the timer

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-65-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

GPT\_CH\_MODE\_ONESHOT After reaching the target time, the timer stops

continues running with the value "zero" again.

automatically (timer expired).

**Link time** –

**Post-build time** –

**Description** Specifies the behavior of the timer channel after the target time is reached.

**Link time** –

**Link time** –

66 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-65-0"></span>**[ECUC\_Gpt\_00331] Definition of EcucFloatParamDef GptChannelTickFrequency**

**Pre-compile time** X All Variants

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Parameter Name** GptChannelMode **Parent Container** [GptChannelConfiguration](#page-64-1)

**Type** EcucEnumerationParamDef

**Parameter Name** GptChannelTickFrequency **Parent Container** [GptChannelConfiguration](#page-64-1)

**Type** EcucFloatParamDef

**Description** Specifies the tick frequency of the timer channel in Hz.

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

**Range**

c

d

c

<span id="page-66-2"></span>**[ECUC\_Gpt\_00332] Definition of EcucIntegerParamDef GptChannelTickValue**

**Description** Maximum value in ticks, the timer channel is able to count. With the next tick, the timer

**Link time** –

<span id="page-66-4"></span>**[ECUC\_Gpt\_00311] Definition of EcucBooleanParamDef GptEnableWakeup** d

**Link time** –

<span id="page-66-0"></span>**[ECUC\_Gpt\_00312] Definition of EcucFunctionNameDef GptNotification** d

**Description** Function pointer to callback function (for non-wakeup notification)

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

67 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-66-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-66-5"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-66-1"></span>rolls over to zero.

**Description** Enables wakeup capability of MCU for a channel.

**Max** d

c

c

**Parameter Name** GptChannelTickValueMax **Parent Container** [GptChannelConfiguration](#page-64-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** GptNotification

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parent Container** [GptChannelConfiguration](#page-64-1)

**Type** EcucFunctionNameDef

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** GptEnableWakeup **Parent Container** [GptChannelConfiguration](#page-64-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

4

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-67-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-67-2"></span>channel group. The ECUC partitions referenced are a subset of the ECUC partitions

**Link time** –

**Link time** –

<span id="page-67-1"></span>**[ECUC\_Gpt\_00333] Definition of EcucReferenceDef GptChannelClkSrcRef** d

**Description** Reference to the GptClockReferencePoint from which the channel clock is derived.

**Link time** –

<span id="page-67-3"></span>**[ECUC\_Gpt\_00339] Definition of EcucReferenceDef GptChannelEcucPartition**

**Description** Maps a GPT channel to zero or multiple ECUC partitions to limit the access to this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

where the GPT driver is mapped to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

68 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Value Configuration Class**

c

c

c

**Ref** d

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** GptChannelEcucPartitionRef **Parent Container** [GptChannelConfiguration](#page-64-1)

**Type** Reference to EcucPartition

**Value Configuration Class**

**Parameter Name** GptChannelClkSrcRef **Parent Container** [GptChannelConfiguration](#page-64-1)

**Type** Reference to [GptClockReferencePoint](#page-62-1)

Gpt: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

GptChannelConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+subContainer

Ref.c

GptChannelClkSrcRef: EcucReferenceDef

GptClockReferencePoint: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

GptDriverConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+reference

GptChannelId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

+destination

+subContainer

GptChannelMode: EcucEnumerationParamDef

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

+reference

GptWakeupConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

GptChannelTickFrequency: EcucFloatParamDef

> GptChannelTickValueMax: EcucIntegerParamDef

max = 18446744073709551615

GptChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: GptChannelConfiguration**

<span id="page-68-0"></span>**[SWS\_Gpt\_CONSTR\_00002]** dThe ECUC partitions referenced by GptGroupEcuc-PartitionRef shall be a subset of the ECUC partitions referenced by GptEcucPartition-

69 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

min = 0 max = INF

min = 0

GptEnableWakeup: EcucBooleanParamDef

GptNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

> GPT\_CH\_MODE\_ONESHOT: EcucEnumerationLiteralDef

> > +destination

+destination

+literal

+reference

+literal

GptWakeupSourceRef: EcucReferenceDef requiresSymbolicNameValue = true

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

GPT\_CH\_MODE\_CONTINUOUS: EcucEnumerationLiteralDef

<span id="page-69-5"></span>**[SWS\_Gpt\_CONSTR\_00004]** dIf GptEcucPartitionRef references one or more ECUC partitions, GptKernelEcucPartitionRef shall have a multiplicity of greater than zero and

**[ECUC\_Gpt\_00235] Definition of EcucParamConfContainerDef GptWakeupCon-**

reference one or several of these ECUC partitions as well.c

**Description** Function pointer to callback function (for wakeup notification).

**Parameter Name Multiplicity ECUC ID**

**Type** Symbolic name reference to EcuMWakeupSource

[GptWakeupSourceRef](#page-69-3) 1 [\[ECUC\\_Gpt\\_00313\]](#page-69-4)

<span id="page-69-4"></span>**[ECUC\_Gpt\_00313] Definition of EcucReferenceDef GptWakeupSourceRef** d

**Link time** –

**Description** In case the wakeup-capability is true this value is transmitted to the Ecu State Manager.

**[ECUC\_Gpt\_00193] Definition of EcucParamConfContainerDef GptConfiguration**

70 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-69-3"></span>Implementation Type: reference to EcuM\_WakeupSourceType

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-69-0"></span>**10.2.6 GptWakeupConfiguration**

<span id="page-69-2"></span>**Container Name** GptWakeupConfiguration **Parent Container** [GptChannelConfiguration](#page-64-1)

**Parameter Name** GptWakeupSourceRef **Parent Container** [GptWakeupConfiguration](#page-69-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-69-1"></span>**10.2.7 GptConfigurationOfOptApiServices**

**Value Configuration Class**

**OfOptApiServices** d

**figuration** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** GptConfigurationOfOptApiServices

<span id="page-70-2"></span>of the GPT driver.

**Parameter Name Multiplicity ECUC ID**

[GptDeinitApi](#page-70-0) 1 [\[ECUC\\_Gpt\\_00314\]](#page-70-3) [GptEnableDisableNotificationApi](#page-70-1) 1 [\[ECUC\\_Gpt\\_00315\]](#page-70-4) [GptTimeElapsedApi](#page-71-0) 1 [\[ECUC\\_Gpt\\_00317\]](#page-71-2) [GptTimeRemainingApi](#page-71-1) 1 [\[ECUC\\_Gpt\\_00318\]](#page-71-3) [GptVersionInfoApi](#page-71-4) 1 [\[ECUC\\_Gpt\\_00319\]](#page-71-5) [GptWakeupFunctionalityApi](#page-72-0) 1 [\[ECUC\\_Gpt\\_00320\]](#page-72-1)

<span id="page-70-3"></span>**[ECUC\_Gpt\_00314] Definition of EcucBooleanParamDef GptDeinitApi** d

**Link time** –

**Post-build time** –

<span id="page-70-4"></span>**[ECUC\_Gpt\_00315] Definition of EcucBooleanParamDef GptEnableDisableNoti-**

**Description** Adds / removes the services Gpt\_EnableNotification() and Gpt\_DisableNotification

<span id="page-70-1"></span>5

71 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-70-0"></span>**Pre-compile time** X All Variants

**Description** This container contains all configuration switches for configuring optional API services

**Parent Container** [Gpt](#page-56-4)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** GptDeinitApi

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [GptConfigurationOfOptApiServices](#page-70-2)

**Parameter Name** GptEnableDisableNotificationApi **Parent Container** [GptConfigurationOfOptApiServices](#page-70-2)

**Type** EcucBooleanParamDef

from the code.

**Type** EcucBooleanParamDef

**Description** Adds / removes the service Gpt\_DeInit() from the code.

c

c

**ficationApi** d

4

**Link time** –

<span id="page-71-0"></span>**Post-build time** –

<span id="page-71-2"></span>**[ECUC\_Gpt\_00317] Definition of EcucBooleanParamDef GptTimeElapsedApi** d

**Description** Adds / removes the service Gpt\_GetTimeElapsed() from the code

**Link time** –

**Post-build time** –

**Description** Adds / removes the service Gpt\_GetTimeRemaining() from the code.

**Link time** –

**Post-build time** –

<span id="page-71-5"></span>**[ECUC\_Gpt\_00319] Definition of EcucBooleanParamDef GptVersionInfoApi** d

<span id="page-71-4"></span>5

72 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Description** Adds / removes the service Gpt\_GetVersionInfo() from the code.

<span id="page-71-3"></span>**[ECUC\_Gpt\_00318] Definition of EcucBooleanParamDef GptTimeRemainingApi**

<span id="page-71-1"></span>**Pre-compile time** X All Variants

**Value Configuration Class**

c

c

d

c

**Scope / Dependency** scope: local

**Parameter Name** GptTimeElapsedApi

**Type** EcucBooleanParamDef

**Parameter Name** GptTimeRemainingApi

**Type** EcucBooleanParamDef

**Parent Container** [GptConfigurationOfOptApiServices](#page-70-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** GptVersionInfoApi

**Parent Container** [GptConfigurationOfOptApiServices](#page-70-2)

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [GptConfigurationOfOptApiServices](#page-70-2)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

<span id="page-72-1"></span>**[ECUC\_Gpt\_00320] Definition of EcucBooleanParamDef GptWakeupFunctional-**

**Description** Adds / removes the services Gpt\_SetMode(), Gpt\_EnableWakeup() Gpt\_Disable Wakeup() and Gpt\_CheckWakeup() from the code.

**Link time** –

**Post-build time** –

+container

GptEnableDisableNotificationApi: EcucBooleanParamDef

GptWakeupFunctionalityApi: EcucBooleanParamDef

GptVersionInfoApi: EcucBooleanParamDef defaultValue = false

+parameter

**Figure 10.5: GptConfigurationOfOptApiServices**

73 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

+parameter

<span id="page-72-0"></span>**Pre-compile time** X All Variants

GptConfigurationOfOptApiServices: EcucParamConfContainerDef

> GptTimeElapsedApi: EcucBooleanParamDef

GptTimeRemainingApi: EcucBooleanParamDef

GptDeinitApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

upperMultiplicity = 1 lowerMultiplicity = 1

+parameter

**Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

> Gpt: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

c

c

**ityApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** GptWakeupFunctionalityApi **Parent Container** [GptConfigurationOfOptApiServices](#page-70-2)

**Type** EcucBooleanParamDef

<span id="page-73-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

Additional module-specific published parameters are listed below if applicable.

defined into General Specification of Basic Software Modules [\[2\]](#page-11-4).c

<span id="page-73-1"></span>**[SWS\_Gpt\_00380]** dThe standardized common published parameters as required by [SRS\_BSW\_00402] shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation is

74 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-74-1"></span>**A Not applicable requirements**

12265

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00344, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_-

75 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

00170, SRS\_BSW\_00398, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_- 00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_- 00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_- 00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_- 00335, [SRS\\_BSW\\_00348,](#page-14-2) SRS\_BSW\_00353, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_BSW\_00439, SRS\_BSW\_00357, SRS\_BSW\_- 00377, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_- 00440, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_- 00321, SRS\_BSW\_00341, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12075, SRS\_SPAL\_12064, SRS\_- SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_-

<span id="page-74-0"></span>**[SWS\_Gpt\_NA\_00381]**

<span id="page-75-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

[\[SWS\\_Gpt\\_91002\]](#page-48-6)

[SWS\_Gpt\_00405]

none

none

**lease R24-11**

<span id="page-75-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-75-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-75-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-75-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-75-6"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-75-7"></span>**B.1.6 Deleted Constraints in R24-11**

[SWS\_Gpt\_CONSTR\_00005]

[\[SWS\\_Gpt\\_00194\]](#page-31-1) [\[SWS\\_Gpt\\_00292\]](#page-49-0) [\[SWS\\_Gpt\\_00380\]](#page-73-1)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-75-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

76 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-76-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_Gpt\\_CONSTR\\_00001\]](#page-62-2) [\[SWS\\_Gpt\\_CONSTR\\_00002\]](#page-68-0) [\[SWS\\_Gpt\\_CONSTR\\_-](#page-62-3)

77 of 77 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

[00003\]](#page-62-3) [\[SWS\\_Gpt\\_CONSTR\\_00004\]](#page-69-5) [SWS\_Gpt\_CONSTR\_00005]

**lease R23-11**

none

none

<span id="page-76-1"></span>**B.2.1 Added Constraints in R23-11**

<span id="page-76-2"></span>**B.2.2 Changed Constraints in R23-11**

<span id="page-76-3"></span>**B.2.3 Deleted Constraints in R23-11**