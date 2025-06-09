**Document Title** Specification of GPT Driver

**Document Change History**

• No content changes

EcuM.

• Rename [SWS\_Gpt\_00381] into

• Update optional interfaces relative to

• Delete requirement [SWS\_Gpt\_00270].

• Replace requirements defined for each error by global requirement for each

• Move chapter Error detection in §8.

error table defined in §7.4.

• Incorporation of concept MCAL Multicore Distribution (Draft).

• Ensure consistency between default error tracer and development errors.

• Add support of runtime errors and change type of errors GPT\_E\_MODE

• editorial changes

• Header File Cleanup.

and GPT\_E\_BUSY.

[\[SWS\\_Gpt\\_NA\\_00381\]](#page-62-0).

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-25 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Document Identification No** 30

4

• Variant chapter reworked.

[SWS\_Gpt\_00342].

incorporation.

traceability.

• Remove redundant requirement

• Remove any reference to Dem.

• Debugging support marked as obsolete.

• Remove duplicated requirements in

• Init pointer check harmonized with

[SWS\_GPT\_00340] items removed.

• GPT Predef Timer functionality added

• MemMap.h renamed to Gpt\_MemMap.h

• module short name replaced by module

• Chapter 6 revised and chapter 13 added due to new traceability mechanism.

[\[ECUC\\_Gpt\\_00312\]](#page-55-0) (chapter 10.2.6

• [SWS\_Gpt\_00256] changed according to changed [SRS\_BSW\_00004].

• GPT208, GPT376 and GPT378

• [SWS\_Gpt\_00256] rephrased.

• Multiplicity changed in

• Range added to [\[ECUC\\_Gpt\\_00331\]](#page-54-0).

Gpt\_GetTimeRemaining are fully

BSW\_General, redundant [SWS\_GPT\_00294],

• Added new error code GPT\_E\_INIT\_FAILED.

• Gpt\_GetTimeElapsed and

• editorial changes

reentrant now

abbreviation.

removed.

updated).

5

2 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

• Det renaming and extension

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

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

• Introduction of consistent description of wakeup concept (as evaluated in Startup/ Wakeup Taskforce). This

includes modifications and extensions of

textual descriptions as well as the modification of sequence charts related

• SWS Improvement: improvement of wording, alignment of API description.

• Introduction of additional development error in case of already initialized

• Document meta information extended.

• Small layout adaptations made.

Gpt\_CheckWakeup.

deleted and added.

incorporated.

to wakeup.

module.

5

3 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

renamed.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2009-12-18 4.0.1

2008-08-13 3.1.1

2007-12-21 3.0.1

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

• Return values and development errors for Gpt\_GetTimeRemaining() and Gpt\_GetTimeElapsed() changed.

• Development error checking of ConfigPtr

• Configuration container structure and

• Interface Dem\_ReportErrorEvent()

significantly.

removed.

• Initial release.

4 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2007-01-24 2.1.15

2006-05-16 2.0

2005-05-31 1.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-15-0) 16

[8 API specification](#page-22-0) 23

6 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

[8.1 Imported types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Type definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.1 Gpt\\_ConfigType](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.2 Gpt\\_ChannelType](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.3 Gpt\\_ValueType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.4 Gpt\\_ModeType](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.5 Gpt\\_PredefTimerType](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3 Function definitions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.1 Gpt\\_GetVersionInfo](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.2 Gpt\\_Init](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.3 Gpt\\_DeInit](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 Gpt\\_GetTimeElapsed](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.5 Gpt\\_GetTimeRemaining](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.6 Gpt\\_StartTimer](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.7 Gpt\\_StopTimer](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.8 Gpt\\_EnableNotification](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.9 Gpt\\_DisableNotification](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34

[7.1 GPT Predef Timers](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Version checking](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Error Classification](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.1 Development Errors](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.2 Runtime Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.3 Transient Faults](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.4 Production Errors](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.5 Extended Production Errors](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Assumptions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Limitations](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Applicability to car domains](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.3.10 Gpt\\_SetMode](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.11 Gpt\\_DisableWakeup](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 8.3.12 [Gpt\\_EnableWakeup](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.13 Gpt\\_CheckWakeup](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.14 Gpt\\_GetPredefTimerValue](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [8.4 Callback notifications](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5 Scheduled functions](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6 Expected interfaces](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.1 Mandatory interfaces](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.2 Optional interfaces](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.3 Configurable interfaces](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.3.1 GPT Notification](#page-41-2) . . . . . . . . . . . . . . . . . . . . . 42

[8.7 Error detection](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[9.1 Gpt\\_Init](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.2 GPT continuous mode](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.3 GPT one-shot mode](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.4 Disable/Enable Notifications](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.5 Wakeup](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[9 Sequence diagrams](#page-43-0) 44

[10 Configuration specification](#page-47-0) 48

[A Not applicable requirements](#page-62-1) 63

7 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

[10.1 How to read this chapter](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2 Containers and configuration parameters](#page-47-2) . . . . . . . . . . . . . . . . . . 48 [10.2.1 Gpt](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.2 GptDriverConfiguration](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.3 GptClockReferencePoint](#page-52-0) . . . . . . . . . . . . . . . . . . . . . 53 [10.2.4 GptChannelConfigSet](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [10.2.5 GptChannelConfiguration](#page-54-1) . . . . . . . . . . . . . . . . . . . . . 55 [10.2.6 GptWakeupConfiguration](#page-58-0) . . . . . . . . . . . . . . . . . . . . . 59 [10.2.7 GptConfigurationOfOptApiServices](#page-58-1) . . . . . . . . . . . . . . . 59 [10.3 Published Information](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

<span id="page-7-0"></span>**1 Introduction and functional overview**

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

8 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

• Controlling time triggered wakeup interrupts, if supported by hardware

controls the internal General Purpose Timer(s) (GPT) of the microcontroller.

The GPT driver provides services and configuration parameters for

module. The tick duration is not limited by this specification.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:** BSW Basic Software DET Default Error Tracer ECU Electronic Control Unit GPT General Purpose Timer ICU Input Capture Unit MCU Micro Controller Unit NOP, nop Null Operation OS Operating System

**Term: Description:**

module that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the GPT driver

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Target time Time, something shall occur, when the value is reached. The behavior depends

GPT Predef Timer A GPT Predef Timer is a free running up counter provided by the GPT driver.

**Table 2.2: Terms used in the scope of this Document**

9 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

on the configuration and the enabled functionality.

Timer has predefined physical time unit and range.

Which GPT Predef Timer(s) are available depends on hardware (clock, hardware timers, prescaler, width of timer register, ...) and configuration. A GPT Predef

Timer channel Represents a logical timer entity assigned to a timer hardware

Tick Defines the timer resolution, the duration of a timer increment

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-9-5"></span>[3] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-9-7"></span>[5] Specification of ECU State Manager

AUTOSAR\_CP\_SRS\_GPTDriver

AUTOSAR\_CP\_TR\_BSWModuleList

General], which is also valid for GPT driver.

<span id="page-9-6"></span>[4] Specification of MCU Driver

<span id="page-9-8"></span>[6] Requirements on GPT Driver

<span id="page-9-9"></span>[7] List of Basic Software Modules

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for GPT driver.

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-3"></span>**4.3 Applicability to car domains**

11 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-10-1"></span>**4.1 Assumptions**

No assumptions.

No limitations.

No restrictions.

<span id="page-10-2"></span>**4.2 Limitations**

<span id="page-11-0"></span>**5 Dependencies to other modules**

In development mode the Error hook-function of module DET [\[3\]](#page-9-5) will be called.

Hence the conversions between time and ticks shall be part of an upper layer.

PLL in its init function. This has to be done by the MCU module [\[4\]](#page-9-6).

The GPT depends on the system clock, prescaler(s) and PLL. Thus, changes of the system clock (e.g. PLL on PLL off) also affect the clock settings of the GPT hardware. Module GPT will not take care of settings which configure the clock, prescaler(s) and

The GPT driver reports the wakeup interrupts to the ECU State Manager [\[5\]](#page-9-7) for further

The file structure is not defined within this specification completely. It depends on the implementation. The GPT driver shall provide at least the following files, if the

<span id="page-11-1"></span>**[SWS\_Gpt\_00261]** dGpt\_Irq.c shall include Gpt.h for the prototype declaration of the

**[SWS\_Gpt\_00375]** dGpt.c shall include Det.h in any case to be able to raise runtime

12 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Module DET**

**Module MCU**

**Module EcuM**

processing.

**File structure**

error.c*()*

conditions described are fulfilled:

notification functions.c*[\(SRS\\_BSW\\_00164\)](#page-12-1)*

[\[SWS\\_Gpt\\_00006\]](#page-25-1) [\[SWS\\_Gpt\\_00280\]](#page-25-2)

[\[SWS\\_Gpt\\_00194\]](#page-27-1) [\[SWS\\_Gpt\\_00195\]](#page-28-1) [\[SWS\\_Gpt\\_00196\]](#page-29-0) [\[SWS\\_Gpt\\_00199\]](#page-32-1) [\[SWS\\_Gpt\\_00200\]](#page-33-1) [\[SWS\\_Gpt\\_00201\]](#page-35-0) [\[SWS\\_Gpt\\_00202\]](#page-36-1) [\[SWS\\_Gpt\\_00203\]](#page-37-1)

[\[SWS\\_Gpt\\_00359\]](#page-23-2) [\[SWS\\_Gpt\\_00360\]](#page-23-3)

[\[SWS\\_Gpt\\_00218\]](#page-30-1) [\[SWS\\_Gpt\\_00338\]](#page-24-3) [\[SWS\\_Gpt\\_00399\]](#page-39-1) [\[SWS\\_Gpt\\_00403\]](#page-40-4)

[\[SWS\\_Gpt\\_00008\]](#page-26-1) [\[SWS\\_Gpt\\_00281\]](#page-26-2)

[\[SWS\\_Gpt\\_00209\]](#page-42-1) [\[SWS\\_Gpt\\_00292\]](#page-41-3)

[\[SWS\\_Gpt\\_00280\]](#page-25-2) [\[SWS\\_Gpt\\_00357\]](#page-22-5)

[\[SWS\\_Gpt\\_00280\]](#page-25-2) [\[SWS\\_Gpt\\_00357\]](#page-22-5)

[\[SWS\\_Gpt\\_00220\]](#page-27-2) [\[SWS\\_Gpt\\_00222\]](#page-28-2) [\[SWS\\_Gpt\\_00223\]](#page-29-1) [\[SWS\\_Gpt\\_00224\]](#page-31-1) [\[SWS\\_Gpt\\_00225\]](#page-32-2) [\[SWS\\_Gpt\\_00226\]](#page-32-3) [\[SWS\\_Gpt\\_00227\]](#page-33-2) [\[SWS\\_Gpt\\_00228\]](#page-35-1) [\[SWS\\_Gpt\\_00229\]](#page-36-2) [\[SWS\\_Gpt\\_00230\]](#page-37-2) [\[SWS\\_Gpt\\_00325\]](#page-38-1) [\[SWS\\_Gpt\\_00398\]](#page-39-2)

[\[SWS\\_Gpt\\_00280\]](#page-25-2) [\[SWS\\_Gpt\\_00357\]](#page-22-5)

[\[SWS\\_Gpt\\_00280\]](#page-25-2) [\[SWS\\_Gpt\\_00357\]](#page-22-5)

[\[SWS\\_Gpt\\_00261\]](#page-11-1)

[\[SWS\\_Gpt\\_00278\]](#page-22-7)

[\[SWS\\_Gpt\\_00280\]](#page-25-2)

[\[SWS\\_Gpt\\_00403\]](#page-40-4)

[\[SWS\\_Gpt\\_00402\]](#page-39-3)

[\[SWS\\_Gpt\\_00279\]](#page-24-4)

<span id="page-12-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

service routines shall be done by the Operating System, complex drivers or

component that is not required in the ECU shall be configurable at

Modules shall check passed API

constants shall be placed and organized in a standard type header

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

5

13 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

post-build configuration

parameters for validity

<span id="page-12-6"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Gpt\\_00357\]](#page-22-5) [\[SWS\\_Gpt\\_00358\]](#page-22-6)

<span id="page-12-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

modules

<span id="page-12-13"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-12-9"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-12"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-12-2"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-12-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-12-15"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-12-3"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-12-16"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-12-4"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-12-14"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-12-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-12-5"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

implementation

pre-compile-time

<span id="page-12-1"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

The following tables reference the requirements specified in [\[6,](#page-9-8) SRS documents] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

4

[\[SWS\\_Gpt\\_00360\]](#page-23-3)

[\[SWS\\_Gpt\\_00233\]](#page-42-2)

[\[SWS\\_Gpt\\_00284\]](#page-30-4)

[\[SWS\\_Gpt\\_00359\]](#page-23-2)

[\[SWS\\_Gpt\\_00127\]](#page-17-0)

[\[SWS\\_Gpt\\_00382\]](#page-18-1)

[\[SWS\\_Gpt\\_00385\]](#page-19-2)

[\[SWS\\_Gpt\\_00397\]](#page-39-6)

[\[SWS\\_Gpt\\_00008\]](#page-26-1) [\[SWS\\_Gpt\\_00162\]](#page-26-3) [\[SWS\\_Gpt\\_00281\]](#page-26-2) [\[SWS\\_Gpt\\_00308\]](#page-26-4)

[\[SWS\\_Gpt\\_00010\]](#page-27-3) [\[SWS\\_Gpt\\_00083\]](#page-29-2) [\[SWS\\_Gpt\\_00282\]](#page-27-4) [\[SWS\\_Gpt\\_00283\]](#page-28-3)

[\[SWS\\_Gpt\\_00013\]](#page-31-2) [\[SWS\\_Gpt\\_00285\]](#page-31-3)

[\[SWS\\_Gpt\\_00014\]](#page-32-4) [\[SWS\\_Gpt\\_00286\]](#page-32-5)

[\[SWS\\_Gpt\\_00015\]](#page-33-3) [\[SWS\\_Gpt\\_00287\]](#page-33-4)

[\[SWS\\_Gpt\\_00274\]](#page-30-2) [\[SWS\\_Gpt\\_00275\]](#page-30-3)

[\[SWS\\_Gpt\\_00159\]](#page-36-3) [\[SWS\\_Gpt\\_00160\]](#page-37-3) [\[SWS\\_Gpt\\_00289\]](#page-36-4) [\[SWS\\_Gpt\\_00290\]](#page-37-4)

[\[SWS\\_Gpt\\_00151\]](#page-34-1) [\[SWS\\_Gpt\\_00152\]](#page-34-2) [\[SWS\\_Gpt\\_00153\]](#page-34-3) [\[SWS\\_Gpt\\_00288\]](#page-34-4)

[\[SWS\\_Gpt\\_00383\]](#page-18-2) [\[SWS\\_Gpt\\_00389\]](#page-24-5)

[\[SWS\\_Gpt\\_00390\]](#page-26-5) [\[SWS\\_Gpt\\_00391\]](#page-27-5) [\[SWS\\_Gpt\\_00392\]](#page-35-2) [\[SWS\\_Gpt\\_00393\]](#page-35-3)

[\[SWS\\_Gpt\\_00394\]](#page-39-4) [\[SWS\\_Gpt\\_00395\]](#page-39-5)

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

14 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

to configure statically which GPT Predef Timers are enabled

<span id="page-13-5"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-13-7"></span>**[SRS\_Gpt\_12116]** The GPT Driver shall provide the

<span id="page-13-8"></span>**[SRS\_Gpt\_12117]** The GPT Driver shall provide a

channel

the timer

<span id="page-13-10"></span>**[SRS\_Gpt\_12119]** The GPT driver shall provide the

<span id="page-13-16"></span>**[SRS\_Gpt\_12120]** The GPT Driver shall provide a

<span id="page-13-11"></span>**[SRS\_Gpt\_12121]** The GPT Driver shall provide the

<span id="page-13-12"></span>**[SRS\_Gpt\_12122]** The GPT Driver shall provide the

<span id="page-13-9"></span>**[SRS\_Gpt\_12128]** The GPT driver shall provide a

<span id="page-13-4"></span>**[SRS\_Gpt\_12328]** The GPT driver shall use the time

<span id="page-13-0"></span>**[SRS\_Gpt\_13601]** The GPT Driver shall be capable of

expired

channels

<span id="page-13-14"></span>**[SRS\_Gpt\_13602]** The GPT driver shall provide a

<span id="page-13-13"></span>**[SRS\_Gpt\_13603]** The GPT driver shall provide a

mode

<span id="page-13-1"></span>**[SRS\_Gpt\_13604]** The GPT driver shall support special

<span id="page-13-2"></span>**[SRS\_Gpt\_13605]** Different types of GPT Predef Timers

<span id="page-13-3"></span>**[SRS\_Gpt\_13606]** The GPT driver shall make it possible

GPT driver

Predef Timer

<span id="page-13-6"></span>**[SRS\_Gpt\_13607]** The GPT Predef Timers shall be

<span id="page-13-15"></span>**[SRS\_Gpt\_13608]** The GPT driver shall provide a

GPT Predef Timers

during the runtime

during the runtime

specific parameters

[\[SWS\\_Gpt\\_00014\]](#page-32-4) [\[SWS\\_Gpt\\_00015\]](#page-33-3) [\[SWS\\_Gpt\\_00405\]](#page-40-5) [\[SWS\\_Gpt\\_00406\]](#page-41-4)

[\[SWS\\_Gpt\\_00006\]](#page-25-1) [\[SWS\\_Gpt\\_00280\]](#page-25-2)

[\[SWS\\_Gpt\\_00014\]](#page-32-4) [\[SWS\\_Gpt\\_00015\]](#page-33-3)

[\[SWS\\_Gpt\\_00209\]](#page-42-1) [\[SWS\\_Gpt\\_00292\]](#page-41-3)

[\[SWS\\_Gpt\\_00206\]](#page-42-3) [\[SWS\\_Gpt\\_00327\]](#page-41-5)

[\[SWS\\_Gpt\\_00008\]](#page-26-1) [\[SWS\\_Gpt\\_00281\]](#page-26-2)

[\[SWS\\_Gpt\\_00151\]](#page-34-1) [\[SWS\\_Gpt\\_00288\]](#page-34-4)

[\[SWS\\_Gpt\\_00352\]](#page-25-4) [\[SWS\\_Gpt\\_00353\]](#page-25-5) [\[SWS\\_Gpt\\_00354\]](#page-25-6) [\[SWS\\_Gpt\\_00355\]](#page-25-7)

[\[SWS\\_Gpt\\_00359\]](#page-23-2)

[\[SWS\\_Gpt\\_00405\]](#page-40-5)

[\[SWS\\_Gpt\\_00233\]](#page-42-2)

[\[SWS\\_Gpt\\_00068\]](#page-25-3)

[\[SWS\\_Gpt\\_00357\]](#page-22-5)

[\[SWS\\_Gpt\\_00332\]](#page-42-4)

[\[SWS\\_Gpt\\_00356\]](#page-25-8)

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

**Table 6.1: RequirementsTracing**

15 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

the wake-up reason

AUTOSAR Basic Software shall implement notification mechanisms of

if the change of the operation mode leads to degradation of running

wake-up conditions depending on the

from a wake-up interrupt shall report

<span id="page-14-6"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-14-2"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-14-1"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-14-9"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

<span id="page-14-7"></span>**[SRS\_SPAL\_12067]** All driver modules shall set their

<span id="page-14-11"></span>**[SRS\_SPAL\_12069]** All drivers of the SPAL that wake up

<span id="page-14-3"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

function

<span id="page-14-5"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

<span id="page-14-8"></span>**[SRS\_SPAL\_12169]** All driver modules that provide

<span id="page-14-0"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-14-12"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

link time

<span id="page-14-4"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

error detection

driver implementations

<span id="page-14-10"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

<span id="page-15-0"></span>**7 Functional specification**

transitions of a timer channel are shown in [7.1](#page-15-1)

• [Gpt\\_StartTimer](#page-30-5)

• [Gpt\\_StopTimer](#page-31-4)

from "running" to "expired".c*()*

The GPT driver provides services for starting and stopping timer channels (logical timer instances assigned to a timer hardware), individual for each channel by calling of:

The "target time" is passed as a parameter to [Gpt\\_StartTimer](#page-30-5). So, for each start of a timer channel, the target time can be set individually. The states and the state

<span id="page-15-1"></span>**Figure 7.1: Channel states and state transitions**

If the timer has reached the target time (timer value = target time), the timer shall stop automatically and maintain its timer value unchanged. The channel state shall change

16 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

A timer channel can be configured in "one-shot mode" or in "continuous mode".

**[SWS\_Gpt\_00329]** dA timer channel starts counting at value zero.c*()*

**[SWS\_Gpt\_00185]** dIf a timer channel is configured in "one-shot mode":

**Figure 7.2: Timer channel in "one-shot mode"**

If the timer has reached the target time (timer value = target time), the timer shall continue running with the value "0" at next timer tick. So, the time interval of the recurrence is: target time + 1. This interval shall be independently of implementation, e.g. interrupt

If supported by hardware, it shall be possible to realize a free running timer. This means: A timer which rolls over automatically by hardware, if the target time is set to the maximum value the timer is able to count (max value = 2n -1, n=number of bits).c*()*

**Figure 7.3: Timer channel in "continuous mode"**

17 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

Both, the relative time elapsed and the time remaining can be queried by calling:

**[SWS\_Gpt\_00186]** dIf a timer channel is configured in "continuous mode":

**[SWS\_Gpt\_00330]** dIf a timer channel is configured in "continuous mode":

delays.c*()*

• [Gpt\\_GetTimeElapsed](#page-27-6)

• [Gpt\\_GetTimeRemaining](#page-28-4)

**Figure 7.4: of time elapsed / time remaining for a timer channel in "continuous mode"**

**[SWS\_Gpt\_00331]** dIf supported by hardware, a timer channel shall be able to be configured to call a notification function. If enabled, the function is called when the target time is reached (timer value = target time).c*()* Interrupt notifications can be enabled and

<span id="page-17-0"></span>**[SWS\_Gpt\_00127]** dIf supported by hardware, a timer channel shall be able to be configured as wakeup source of the ECU. If enabled, the wakeup occurs when the target time is reached (timer value = target time).c*[\(SRS\\_Gpt\\_13601\)](#page-13-0)* Wakeup interrupts can be enabled and disabled at runtime individually for each channel by calling of:

After initialization the GPT driver is in "normal mode". A wakeup interrupt can only occur when the driver is switched to "sleep mode". The operation mode can be set by

For a detailled description on wakeup handling please refer to the ECU State Manager specification [\[5\]](#page-9-7). The operation modes and the possible mode transitions of the GPT

18 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

disabled at runtime individually for each channel by calling of:

• [Gpt\\_EnableNotification](#page-32-6)

• [Gpt\\_DisableNotification](#page-33-5)

• [Gpt\\_EnableWakeup](#page-37-5)

• [Gpt\\_DisableWakeup](#page-36-5)

• [Gpt\\_SetMode](#page-34-5)

driver are shown in [7.5.](#page-18-3)

calling of:

<span id="page-18-3"></span>**Figure 7.5: GPT driver modes**

Beside the possibility to configure individual timer channels with individual properties, some GPT Predef Timers are defined. The API specified for "GPT timer channels" can

<span id="page-18-1"></span>**[SWS\_Gpt\_00382]** dA GPT Predef Timer is a free running up counter (user point of view). If the timer has reached the maximum value (max value = 2n -1, n=number of bits), the timer shall continue running with the value "0" at next timer tick.c*[\(SRS\\_Gpt\\_-](#page-13-1)*

GPT\_PREDEF\_TIMER\_1US\_16BIT 65535 16 bit 65 ms GPT\_PREDEF\_TIMER\_1US\_24BIT 16777215 24 bit 16 s

GPT\_PREDEF\_TIMER\_100US\_32BIT 100 µs 4294967295 32 bit 4.9 days

**Table 7.1: Types of GPT Predef Timers**

**[SWS\_Gpt\_00384]** dA GPT Predef Timer shall have a maximum tick tolerance of +/- 1

Which GPT Predef Timer(s) can be enabled depends on clock and available timer hardware (prescaler, width of timer register). It is recommended to enable all GPT Predef Timers to ensure compatibility of time based functionality for all platforms.

19 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

1 µs

*value*

*Number of bits*

4294967295 32 bit 71 minutes

*Maximum time span (circa values)*

<span id="page-18-0"></span>**7.1 GPT Predef Timers**

*[13604\)](#page-13-1)*

<span id="page-18-2"></span>**[SWS\_Gpt\_00383]** d

GPT\_PREDEF\_TIMER\_1US\_32BIT

c*[\(SRS\\_Gpt\\_13605\)](#page-13-2)*

not be used for GPT Predef Timers.

*Name of GPT Predef Timer Tick duration Maximum tick*

tick to ensure accuracy of time based functionality.c*()*

It is recommended to use one hardware timer per tick duration and to supply the hardware timer directly with the clock source "fclock = 1 / (tick duration)" by good choice of clock and prescaler(s). By this, the values of the timer counter register can be used directly without any need of adaptation (computation) for performance reasons. A lower bit timer can be derived from a higher bit timer by a simple software mask operation.

For implementation of GPT Predef Timers, special hardware features may be used:

• Timers may be cascaded synchronously to extend the timer range (number of

• Assembler code may be used to perform 64 bit arithmetic, if necessary GPT internal, e.g. if a 48 bit timer with tick duration 250 ns or 1 µs is used for all GPT

<span id="page-19-2"></span>**[SWS\_Gpt\_00385]** dIt shall be possible to configure which GPT Predef Timers are

**[SWS\_Gpt\_00386]** dIf a GPT Predef Timer is enabled, the timer(s) with the same tick

Implementation specific configuration parameters are allowed if needed, e.g. to select

the used hardware unit. All enabled GPT Predef Timers run after calling of:

• [Gpt\\_SetMode](#page-34-5)(GPT\_MODE\_NORMAL) ([\[SWS\\_Gpt\\_00392\]](#page-35-2))

• [Gpt\\_SetMode](#page-34-5)(GPT\_MODE\_SLEEP) ([\[SWS\\_Gpt\\_00393\]](#page-35-3))

• [Gpt\\_GetPredefTimerValue](#page-39-7) ([\[SWS\\_Gpt\\_00394\]](#page-39-4))

The current time value of the GPT Predef Timers can be got by calling of:

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

Section "Error Handling" of the document [\[2\]](#page-9-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it

20 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

• Timers may be cascaded asynchronously to use a timer as a prescaler

• Timers with bit number greater than 32 bit may be used

duration and lower bit number(s) shall be enabled also.c*()*

All enabled GPT Predef Timers are stopped by calling of:

bits)

Predef Timers

enabled.c*[\(SRS\\_Gpt\\_13606\)](#page-13-3)*

<span id="page-19-0"></span>**7.2 Version checking**

<span id="page-19-1"></span>**7.3 Error Classification**

• [Gpt\\_Init](#page-25-9) ([\[SWS\\_Gpt\\_00390\]](#page-26-5))

• [Gpt\\_DeInit](#page-26-6) ([\[SWS\\_Gpt\\_00391\]](#page-27-5))

constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* API service called without module initialization GPT\_E\_UNINIT 0x0A

API error return code: Init function failed GPT\_E\_INIT\_FAILED 0x0E API parameter checking: invalid channel GPT\_E\_PARAM\_CHANNEL 0x14 API parameter checking: invalid value GPT\_E\_PARAM\_VALUE 0x15 API parameter checking: invalid pointer GPT\_E\_PARAM\_POINTER 0x16 API parameter checking: invalid Predef Timer GPT\_E\_PARAM\_PREDEF\_TIMER 0x17 API parameter checking: invalid mode GPT\_E\_PARAM\_MODE 0x1F

<span id="page-20-11"></span><span id="page-20-10"></span><span id="page-20-9"></span><span id="page-20-8"></span><span id="page-20-7"></span><span id="page-20-5"></span><span id="page-20-4"></span>GPT\_E\_ALREADY\_INITIALIZED 0x0D

<span id="page-20-12"></span><span id="page-20-6"></span>GPT\_E\_BUSY 0x0B

**[SWS\_Gpt\_91000] Definiton of development errors in module Gpt** d

**[SWS\_Gpt\_91001] Definiton of runtime errors in module Gpt** d

*Type of error Related error code Error value*

21 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

API service called when driver is in wrong mode GPT\_E\_MODE 0x0C

BSW modules.

initialized

c*()*

(running)

c*()*

the respective subsections below.

API service for initialization called when already

<span id="page-20-1"></span>**7.3.2 Runtime Errors**

<span id="page-20-2"></span>**7.3.3 Transient Faults**

There are no transient faults.

<span id="page-20-3"></span>**7.3.4 Production Errors**

There are no production errors.

API service called when timer channel is still busy

<span id="page-20-0"></span>**7.3.1 Development Errors**

<span id="page-21-0"></span>**7.3.5 Extended Production Errors**

There are no extended production errors.

22 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-22-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

EcuM EcuM.h EcuM\_WakeupSourceType

<span id="page-22-5"></span>**[SWS\_Gpt\_00357] Definition of datatype Gpt\_ConfigType** d

<span id="page-22-6"></span>**[SWS\_Gpt\_00358] Definition of datatype Gpt\_ChannelType** d

*Type* –

GPT timer unit.

<span id="page-22-7"></span>**[SWS\_Gpt\_00278] Definition of imported datatypes of module Gpt** d

Std\_Types.h Std\_VersionInfoType

*Comment* Implementation specific configuration data structure, see chapter 10

for configurable parameters.

*Description* This is the type of the data structure including the configuration set required for initializing the

c*[\(SRS\\_BSW\\_00404,](#page-12-3) [SRS\\_BSW\\_00405,](#page-12-4) [SRS\\_BSW\\_00438,](#page-12-5) [SRS\\_BSW\\_00305,](#page-12-6)*

<span id="page-22-9"></span>5

23 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-22-1"></span>**8.1 Imported types**

c*[\(SRS\\_BSW\\_00348\)](#page-12-2)*

<span id="page-22-2"></span>**8.2 Type definitions**

*Name* Gpt\_ConfigType *Kind* Structure

<span id="page-22-8"></span>–

*[SRS\\_BSW\\_00414,](#page-12-7) [SRS\\_SPAL\\_12263\)](#page-14-0)*

<span id="page-22-3"></span>**8.2.1 Gpt\_ConfigType**

*Available via* Gpt.h

<span id="page-22-4"></span>**8.2.2 Gpt\_ChannelType**

*Kind* Type *Derived from* uint

*Name* Gpt\_ChannelType

*Elements*

> all values may be valid within this type. This type shall be chosen in order to have the most efficient implementation on a specific micro controller platform.

dependent (width of the timer register) and has to be described

by the supplier.

In sleep mode only wakeup capable channels

4 *Range* – – Implementation specific. But not

*Range* – – The range of this type is µC

*Range* GPT\_MODE\_NORMAL 0x00 Normal operation mode of the GPT

24 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-23-5"></span>GPT\_MODE\_SLEEP 0x01 Operation for reduced power operation mode.

are available.

*Description* Numeric ID of a GPT channel.

<span id="page-23-2"></span>**[SWS\_Gpt\_00359] Definition of datatype Gpt\_ValueType** d

*Description* Type for reading and setting the timer values (in number of ticks).

c*[\(SRS\\_BSW\\_00305,](#page-12-6) [SRS\\_SPAL\\_12063,](#page-14-1) [SRS\\_Gpt\\_12328\)](#page-13-4)*

<span id="page-23-3"></span>**[SWS\_Gpt\_00360] Definition of datatype Gpt\_ModeType** d

*Available via* Gpt.h

<span id="page-23-0"></span>**8.2.3 Gpt\_ValueType**

*Kind* Type *Derived from* uint

*Available via* Gpt.h

<span id="page-23-1"></span>**8.2.4 Gpt\_ModeType**

*Available via* Gpt.h

*Name* Gpt\_ModeType *Kind* Enumeration

*Description* Modes of the GPT driver.

c*[\(SRS\\_BSW\\_00441,](#page-13-5) [SRS\\_BSW\\_00305\)](#page-12-6)*

<span id="page-23-4"></span>*Name* Gpt\_ValueType

c*[\(SRS\\_BSW\\_00305\)](#page-12-6)*

<span id="page-24-8"></span>0x00 GPT Predef Timer with tick duration 1µs and

0x01 GPT Predef Timer with tick duration 1µs and

0x02 GPT Predef Timer with tick duration 1µs and

0x03 GPT Predef Timer with tick duration 100µs and range 32bit

range 16bit

range 24bit

range 32bit

<span id="page-24-0"></span>**8.2.5 Gpt\_PredefTimerType**

*Name* Gpt\_PredefTimerType

GPT\_PREDEF\_ TIMER\_1US\_16BIT

GPT\_PREDEF\_ TIMER\_1US\_24BIT

GPT\_PREDEF\_ TIMER\_1US\_32BIT

GPT\_PREDEF\_ TIMER\_100US\_32BIT

This is a list of functions provided for upper layer modules.

<span id="page-24-4"></span>**[SWS\_Gpt\_00279] Definition of API function Gpt\_GetVersionInfo** d

<span id="page-24-7"></span>Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

<span id="page-24-3"></span>**[SWS\_Gpt\_00338]** dIf development error detection is enabled for the GPT module:

[Info](#page-24-7) shall raise the error [GPT\\_E\\_PARAM\\_POINTER](#page-20-4).c*[\(SRS\\_BSW\\_00323\)](#page-12-9)*

If the parameter [VersionInfoPtr](#page-24-6) is a null pointer, the function [Gpt\\_GetVersion-](#page-24-7)

25 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

*Description* Type for GPT Predef Timers

<span id="page-24-1"></span>**8.3 Function definitions**

<span id="page-24-2"></span>**8.3.1 Gpt\_GetVersionInfo**

*Service ID [hex]* 0x00

*Return value* None

*Available via* Gpt.h

c*[\(SRS\\_BSW\\_00407\)](#page-12-8)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Gpt\_GetVersionInfo

*Syntax* void Gpt\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-24-6"></span>)

*Kind* Enumeration

*Available via* Gpt.h

c*[\(SRS\\_Gpt\\_13605\)](#page-13-2)*

*Range*

<span id="page-24-5"></span>**[SWS\_Gpt\_00389] Definition of datatype Gpt\_PredefTimerType** d

<span id="page-25-0"></span>**8.3.2 Gpt\_Init**

*Service Name* Gpt\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

*[SRS\\_SPAL\\_12057\)](#page-14-2)*

implementation:

controlled by the GPT driver.c*()*

touched.c*[\(SRS\\_SPAL\\_12125\)](#page-14-3)*

*[\(SRS\\_SPAL\\_12461\)](#page-14-4)*

register.c*[\(SRS\\_SPAL\\_12461\)](#page-14-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Gpt\_Init (

<span id="page-25-10"></span>)

*Description* Initializes the GPT driver.

<span id="page-25-2"></span>**[SWS\_Gpt\_00280] Definition of API function Gpt\_Init** d

*[SRS\\_BSW\\_00358,](#page-12-11) [SRS\\_BSW\\_00414,](#page-12-7) [SRS\\_SPAL\\_12057\)](#page-14-2)*

<span id="page-25-9"></span>[const Gpt\\_ConfigType\\*](#page-22-8) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to a selected configuration structure

c*[\(SRS\\_BSW\\_00404,](#page-12-3) [SRS\\_BSW\\_00405,](#page-12-4) [SRS\\_BSW\\_00438,](#page-12-5) [SRS\\_BSW\\_00101,](#page-12-10)*

<span id="page-25-1"></span>**[SWS\_Gpt\_00006]** dThe function [Gpt\\_Init](#page-25-9) shall initialize the hardware timer module according to a configuration set referenced by [ConfigPtr](#page-25-10).c*[\(SRS\\_BSW\\_00101,](#page-12-10)*

**[SWS\_Gpt\_00107]** dThe function [Gpt\\_Init](#page-25-9) shall disable all interrupt notifications,

<span id="page-25-3"></span>**[SWS\_Gpt\_00068]** dThe function [Gpt\\_Init](#page-25-9) shall only initialize the configured resources. Resources that are not configured in the configuration file shall not be

The following rules regarding initialization of controller registers shall apply to this driver

<span id="page-25-4"></span>• **[SWS\_Gpt\_00352]** dIf the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for initializing the

<span id="page-25-5"></span>• **[SWS\_Gpt\_00353]** dIf the register can affect several hardware modules and if it is an I/O register it shall be initialized by the PORT driver.c*[\(SRS\\_SPAL\\_12461\)](#page-14-4)*

<span id="page-25-6"></span>• **[SWS\_Gpt\_00354]** dIf the register can affect several hardware modules and if it is not an I/O register it shall be initialized by the MCU driver.c*[\(SRS\\_SPAL\\_12461\)](#page-14-4)*

<span id="page-25-7"></span>• **[SWS\_Gpt\_00355]** dOne-time writable registers that require initialization directly

<span id="page-25-8"></span>• **[SWS\_Gpt\_00356]** dAll other registers shall be initialized by the startup code.c

after reset shall be initialized by the startup code.c*[\(SRS\\_SPAL\\_12461\)](#page-14-4)*

**[SWS\_Gpt\_00307]** dIf development error detection is enabled for the GPT module:

26 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

If the GPT driver is not in operation mode "uninitialized", the function [Gpt\\_Init](#page-25-9) shall

**[SWS\_Gpt\_00258]** dThe function [Gpt\\_Init](#page-25-9) shall disable all wakeup interrupts, con-

**[SWS\_Gpt\_00339]** dThe function [Gpt\\_Init](#page-25-9) shall set the operation mode of the GPT driver to "normal mode". This leads to a behavior like [Gpt\\_SetMode](#page-34-5) is called with

**[SWS\_Gpt\_00309]** dA re-initialization of the GPT driver by executing the [Gpt\\_Init](#page-25-9)

<span id="page-26-5"></span>**[SWS\_Gpt\_00390]** dThe function [Gpt\\_Init](#page-25-9) shall start all enabled GPT Predef Timers

<span id="page-26-1"></span>**[SWS\_Gpt\_00008]** dThe function [Gpt\\_DeInit](#page-26-6) shall deinitialize the hardware used by the GPT driver (depending on configuration to the power on reset state. Values of registers which are not writeable are excluded. It's the responsibility of the hardware design that the state does not lead to undefined activities in the µC.c*[\(SRS\\_BSW\\_-](#page-12-12)*

**[SWS\_Gpt\_00105]** dThe function [Gpt\\_DeInit](#page-26-6) shall disable all interrupt notifications

<span id="page-26-3"></span>**[SWS\_Gpt\_00162]** dThe function [Gpt\\_DeInit](#page-26-6) shall influence only the peripherals,

<span id="page-26-4"></span>**[SWS\_Gpt\_00308]** dIf a postbuild multiple selectable configuration variant was used, the function [Gpt\\_DeInit](#page-26-6) shall further influence only the peripherals, which are al-

27 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

function requires a de-initialization before by executing a [Gpt\\_DeInit](#page-26-6).c*()*

<span id="page-26-2"></span>**[SWS\_Gpt\_00281] Definition of API function Gpt\_DeInit** d

c*[\(SRS\\_BSW\\_00336,](#page-12-12) [SRS\\_SPAL\\_12163,](#page-14-5) [SRS\\_Gpt\\_12116\)](#page-13-7)*

raise the error [GPT\\_E\\_ALREADY\\_INITIALIZED](#page-20-5).c*()*

trolled by the GPT driver.c*()*

parameter GPT\_MODE\_NORMAL.c*()*

at value "0".c*[\(SRS\\_Gpt\\_13607\)](#page-13-6)*

*Service Name* Gpt\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

*Syntax* void Gpt\_DeInit (

*Description* Deinitializes the GPT driver.

*[00336,](#page-12-12) [SRS\\_SPAL\\_12163,](#page-14-5) [SRS\\_Gpt\\_12116\)](#page-13-7)*

and wakeup interrupts, controlled by the GPT driver.c*()*

which are allocated by the static configuration.c*[\(SRS\\_Gpt\\_12116\)](#page-13-7)*

<span id="page-26-6"></span>void )

<span id="page-26-0"></span>**8.3.3 Gpt\_DeInit**

located by the runtime configuration set passed by the previous call of the function

<span id="page-27-1"></span>**[SWS\_Gpt\_00194]** dThe function [Gpt\\_DeInit](#page-26-6) shall be pre compile time configurable

**[SWS\_Gpt\_00363]** dThe function [Gpt\\_DeInit](#page-26-6) shall set the operation mode of the

**[SWS\_Gpt\_00234]** dIf any timer channel is in state "running", the function [Gpt\\_-](#page-26-6)

If the driver is not initialized, the function [Gpt\\_DeInit](#page-26-6) shall raise the error [GPT\\_E\\_-](#page-20-7)

<span id="page-27-5"></span>**[SWS\_Gpt\_00391]** dThe function [Gpt\\_DeInit](#page-26-6) shall stop all enabled GPT Predef

<span id="page-27-4"></span>**[SWS\_Gpt\_00282] Definition of API function Gpt\_GetTimeElapsed** d

<span id="page-27-6"></span>[Gpt\\_ChannelType](#page-22-9) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Return value* [Gpt\\_ValueType](#page-23-4) Elapsed timer value (in number of ticks)

<span id="page-27-3"></span>**[SWS\_Gpt\_00010]** dThe function [Gpt\\_GetTimeElapsed](#page-27-6) shall return the time already elapsed. When the [Channel](#page-27-7) is in mode "one-shot mode", this is the value

**[SWS\_Gpt\_00361]** dWhen the [Channel](#page-27-7) is in mode "continuous mode", the return value of [Gpt\\_GetTimeElapsed](#page-27-6) is the value relative to the last recurrence (target time reached) or to the start of the [Channel](#page-27-7) before the first recurrence occurs.c*()*

**[SWS\_Gpt\_00295]** dIf the function [Gpt\\_GetTimeElapsed](#page-27-6) is called on a timer [Chan](#page-27-7)[nel](#page-27-7) in state "initialized" ([Channel](#page-27-7) started never before), the function shall return the

28 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

relative to the point in time, the [Channel](#page-27-7) has been started.c*[\(SRS\\_Gpt\\_12117\)](#page-13-8)*

<span id="page-27-2"></span>**[SWS\_Gpt\_00220]** dIf development error detection is enabled for the GPT module:

On/Off by the configuration parameter: GptDeInitApi.c*[\(SRS\\_BSW\\_00171\)](#page-12-13)*

[Gpt\\_Init](#page-25-9).c*[\(SRS\\_Gpt\\_12116\)](#page-13-7)*

GPT driver to "uninitialized".c*()*

[UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

Timers.c*[\(SRS\\_Gpt\\_13607\)](#page-13-6)*

<span id="page-27-0"></span>**8.3.4 Gpt\_GetTimeElapsed**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Gpt.h

c*[\(SRS\\_Gpt\\_12117\)](#page-13-8)*

value "0".c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Gpt\_GetTimeElapsed

<span id="page-27-7"></span>)

*Description* Returns the time already elapsed.

[DeInit](#page-26-6) shall raise the runtime error [GPT\\_E\\_BUSY](#page-20-6).c*()*

*Syntax* [Gpt\\_ValueType](#page-23-4) Gpt\_GetTimeElapsed (

enabled)

-

**[SWS\_Gpt\_00297]** dIf the function [Gpt\\_GetTimeElapsed](#page-27-6) is called on a timer [Chan](#page-27-7)[nel](#page-27-7) in state "stopped", the function shall return the time value at the moment of stop-

**[SWS\_Gpt\_00299]** dIf the function [Gpt\\_GetTimeElapsed](#page-27-6) is called on a [Channel](#page-27-7) configured for "one-shot mode" in state "expired" (timer has reached the target time),

**[SWS\_Gpt\_00113]** dThe function [Gpt\\_GetTimeElapsed](#page-27-6) shall be fully reentrant, this

<span id="page-28-1"></span>**[SWS\_Gpt\_00195]** dThe function [Gpt\\_GetTimeElapsed](#page-27-6) shall be pre compile time configurable On/Off by the configuration parameter: [GptTimeElapsedApi](#page-59-0).c*[\(SRS\\_-](#page-12-13)*

If the driver is not initialized, the function [Gpt\\_GetTimeElapsed](#page-27-6) shall raise the error

If the parameter [Channel](#page-27-7) is invalid (not within the range specified by configuration), the function [Gpt\\_GetTimeElapsed](#page-27-6) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c

> initialized 0 running elapsed time stopped elapsed time at moment of

Invalid parameter "Channel" all 0 [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8) **Table 8.1: Return values and DET errors of Gpt\_GetTimeElapsed**

<span id="page-28-4"></span>5

29 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-28-3"></span>**[SWS\_Gpt\_00283] Definition of API function Gpt\_GetTimeRemaining** d

[Gpt\\_ChannelType](#page-22-9) Channel

stopping

target time -

<span id="page-28-2"></span>**[SWS\_Gpt\_00222]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00210]** dIf development error detection is enabled for GPT module:

State / Circumstance Timer channel state Return value Development error (if

Driver uninitialized - 0 [GPT\\_E\\_UNINIT](#page-20-7)

expired (only one-shot

mode)

<span id="page-28-0"></span>**8.3.5 Gpt\_GetTimeRemaining**

*Service ID [hex]* 0x04

*Service Name* Gpt\_GetTimeRemaining

)

*Syntax* [Gpt\\_ValueType](#page-23-4) Gpt\_GetTimeRemaining (

ping.c*()*

*[BSW\\_00171\)](#page-12-13)*

Driver initialized

*()*

the function shall return the target time.c*()*

means even for the same timer channel.c*()*

[GPT\\_E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

<span id="page-29-3"></span>4

<span id="page-29-2"></span>**[SWS\_Gpt\_00083]** dThe function [Gpt\\_GetTimeRemaining](#page-28-4) shall return the timer value remaining until the target time will be reached next time. The remaining time

**[SWS\_Gpt\_00301]** dIf the function [Gpt\\_GetTimeRemaining](#page-28-4) is called on a timer [Channel](#page-29-3) in state "initialized" ([Channel](#page-29-3) started never before), the function shall return

**[SWS\_Gpt\_00303]** dIf the function [Gpt\\_GetTimeRemaining](#page-28-4) is called on a timer [Channel](#page-29-3) in state "stopped", the function shall return the remaining time value at the

**[SWS\_Gpt\_00305]** dIf the function [Gpt\\_GetTimeRemaining](#page-28-4) is called on a [Channel](#page-29-3) configured for "one-shot mode" in state "expired" (timer has reached the target time),

**[SWS\_Gpt\_00114]** dThe function [Gpt\\_GetTimeRemaining](#page-28-4) shall be fully reentrant,

<span id="page-29-0"></span>**[SWS\_Gpt\_00196]** dThe function [Gpt\\_GetTimeRemaining](#page-28-4) shall be pre compile time configurable On/Off by the configuration parameter: [GptTimeRemainingApi](#page-59-1).c

If the driver is not initialized, the function [Gpt\\_GetTimeRemaining](#page-28-4) shall raise the

If the parameter [Channel](#page-29-3) is invalid (not within the range specified by configuration), the function [Gpt\\_GetTimeRemaining](#page-28-4) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c*()*

> running remaining time - 5

30 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

enabled)

<span id="page-29-1"></span>**[SWS\_Gpt\_00223]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00211]** dIf development error detection is enabled for GPT module:

State / Circumstance Timer channel state Return value Development error (if

Driver uninitialized - 0 [GPT\\_E\\_UNINIT](#page-20-7)

Driver initialized initialized 0 -

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Return value* [Gpt\\_ValueType](#page-23-4) Remaining timer value (in number of ticks)

is the "target time" minus the time already elapsed.c*[\(SRS\\_Gpt\\_12117\)](#page-13-8)*

*Description* Returns the time remaining until the target time is reached.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Gpt.h

c*[\(SRS\\_Gpt\\_12117\)](#page-13-8)*

the value "0".c*()*

moment of stopping.c*()*

*[\(SRS\\_BSW\\_00171\)](#page-12-13)*

the function shall return the value "0".c*()*

this means even for the same timer [Channel](#page-29-3).c*()*

error [GPT\\_E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

enabled)

-

4

stopped remaining time at moment of

Invalid parameter "Channel" all 0 [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8) **Table 8.2: Return values and DET errors of Gpt\_GetTimeRemaining**

stopping

0 -

State / Circumstance Timer channel state Return value Development error (if

expired (only one-shot

<span id="page-30-4"></span>**[SWS\_Gpt\_00284] Definition of API function Gpt\_StartTimer** d

<span id="page-30-5"></span>[Gpt\\_ChannelType](#page-22-9) Channel, [Gpt\\_ValueType](#page-23-4) Value

*Parameters (in)* Channel Numeric identifier of the GPT channel.

interrupt occurs, when the target time is reached.c*[\(SRS\\_Gpt\\_12128\)](#page-13-9)*

<span id="page-30-6"></span>Value Target time in number of ticks.

<span id="page-30-2"></span>**[SWS\_Gpt\_00274]** dThe function [Gpt\\_StartTimer](#page-30-5) shall start the selected timer

<span id="page-30-3"></span>**[SWS\_Gpt\_00275]** dIf configured and enabled, an interrupt notification or a wakeup

**[SWS\_Gpt\_00115]** dThe function [Gpt\\_StartTimer](#page-30-5) shall be reentrant, if the timer

**[SWS\_Gpt\_00364]** dThe state of the selected timer [Channel](#page-30-6) shall be changed to

If the parameter [Channel](#page-30-6) is invalid (not within the range specified by configuration), the function [Gpt\\_StartTimer](#page-30-5) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c*()*

31 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00212]** dIf development error detection is enabled for GPT module:

<span id="page-30-1"></span>**[SWS\_Gpt\_00218]** dIf development error detection is enabled for GPT module:

mode)

<span id="page-30-0"></span>**8.3.6 Gpt\_StartTimer**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

c*[\(SRS\\_Gpt\\_12128\)](#page-13-9)*

*Sync/Async* Synchronous

*Description* Starts a timer channel.

*Service Name* Gpt\_StartTimer

*Syntax* void Gpt\_StartTimer (

)

*Reentrancy* Reentrant (but not for the same timer channel)

[Channel](#page-30-6) with a defined target time.c*[\(SRS\\_Gpt\\_12128\)](#page-13-9)*

[Channel](#page-30-6)s used in concurrent calls are different.c*()*

"running" if [Gpt\\_StartTimer](#page-30-5) is called.c*()*

The function [Gpt\\_StartTimer](#page-30-5) shall raise the error [GPT\\_E\\_PARAM\\_VALUE](#page-20-9) if the parameter Value is "0" or not within the allowed range (exceeding the maximum timer

If the driver is not initialized, the function [Gpt\\_StartTimer](#page-30-5) shall raise the error [GPT\\_-](#page-20-7)

**[SWS\_Gpt\_00084]** dIf the function [Gpt\\_StartTimer](#page-30-5) is called on a [Channel](#page-30-6) in state

<span id="page-31-2"></span>**[SWS\_Gpt\_00013]** dThe function [Gpt\\_StopTimer](#page-31-4) shall stop the selected timer

**[SWS\_Gpt\_00343]** dThe state of the selected timer [Channel](#page-31-5) shall be changed to

If the function [Gpt\\_StopTimer](#page-31-4) is called on a [Channel](#page-31-5) in state "initialized", "stopped"

**[SWS\_Gpt\_00344]** dIf the function [Gpt\\_StopTimer](#page-31-4) is called on a [Channel](#page-31-5) in state "initialized", "stopped" or "expired", the function shall leave without any action (no

**[SWS\_Gpt\_00116]** dThe function [Gpt\\_StopTimer](#page-31-4) shall be reentrant, if the timer

32 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00213]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00099]** dIf development error detection is enabled for GPT module:

or "expired", the function shall not raise a development error.c*()*

[Channel](#page-31-5)s used in concurrent calls are different.c*()*

<span id="page-31-1"></span>**[SWS\_Gpt\_00224]** dIf development error detection is enabled for GPT module:

"running", the function shall raise the runtime error [GPT\\_E\\_BUSY](#page-20-6).c*()*

<span id="page-31-3"></span>**[SWS\_Gpt\_00285] Definition of API function Gpt\_StopTimer** d

<span id="page-31-4"></span>[Gpt\\_ChannelType](#page-22-9) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

resolution).c*[\(SRS\\_BSW\\_00323\)](#page-12-9)*

[E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

*Service Name* Gpt\_StopTimer

*Sync/Async* Synchronous

*Description* Stops a timer channel.

"stopped" if [Gpt\\_StopTimer](#page-31-4) is called.c*()*

*Syntax* void Gpt\_StopTimer (

<span id="page-31-5"></span>)

*Reentrancy* Reentrant (but not for the same timer channel)

<span id="page-31-0"></span>**8.3.7 Gpt\_StopTimer**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

[Channel](#page-31-5).c*[\(SRS\\_Gpt\\_12119\)](#page-13-10)*

change of the [Channel](#page-31-5) state).c*()*

c*[\(SRS\\_Gpt\\_12119\)](#page-13-10)*

If the parameter [Channel](#page-31-5) is invalid (not within the range specified by configuration),

If the driver is not initialized, the function [Gpt\\_StopTimer](#page-31-4) shall raise the error [GPT\\_-](#page-20-7)

the function [Gpt\\_StopTimer](#page-31-4) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c*()*

<span id="page-32-2"></span>**[SWS\_Gpt\_00225]** dIf development error detection is enabled for GPT module:

<span id="page-32-5"></span>**[SWS\_Gpt\_00286] Definition of API function Gpt\_EnableNotification** d

<span id="page-32-6"></span>[Gpt\\_ChannelType](#page-22-9) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Description* Enables the interrupt notification for a channel (relevant in normal mode).

<span id="page-32-4"></span>**[SWS\_Gpt\_00014]** dThe function [Gpt\\_EnableNotification](#page-32-6) shall enable the interrupt notification of the referenced [Channel](#page-32-7) configured for notification (see also [\[SWS\\_Gpt\\_00233\]](#page-42-2)). The function shall save an attribute like "notification enabled" of the [Channel](#page-32-7).c*[\(SRS\\_SPAL\\_00157,](#page-14-6) [SRS\\_SPAL\\_12067,](#page-14-7) [SRS\\_Gpt\\_12121\)](#page-13-11)* Comment: This attribute affects the interrupt notification always when the driver is in "normal

**[SWS\_Gpt\_00117]** dThe function [Gpt\\_EnableNotification](#page-32-6) shall be reentrant, if

<span id="page-32-1"></span>**[SWS\_Gpt\_00199]** dThe function [Gpt\\_EnableNotification](#page-32-6) shall be pre compile time configurable On/Off by the configuration parameter: [GptEnableDisableNoti-](#page-59-2)

If the driver is not initialized, the function [Gpt\\_EnableNotification](#page-32-6) shall raise the

33 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-32-3"></span>**[SWS\_Gpt\_00226]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00214]** dIf development error detection is enabled for GPT module:

[E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

<span id="page-32-0"></span>**8.3.8 Gpt\_EnableNotification**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

c*[\(SRS\\_Gpt\\_12121\)](#page-13-11)*

*Sync/Async* Synchronous

*Service Name* Gpt\_EnableNotification

*Syntax* void Gpt\_EnableNotification (

*Reentrancy* Reentrant (but not for the same timer channel)

mode". In "sleep mode" the attribute has no influence.

[ficationApi](#page-59-2).c*[\(SRS\\_BSW\\_00171\)](#page-12-13)*

error [GPT\\_E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

the timer [Channel](#page-32-7)s used in concurrent calls are different.c*()*

<span id="page-32-7"></span>)

If the parameter [Channel](#page-32-7) is invalid (not within the range specified by configuration), the function [Gpt\\_EnableNotification](#page-32-6) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c

If no valid notification function is configured (GptNotification), the function [Gpt\\_En-](#page-32-6)

**[SWS\_Gpt\_00377]** dIf development error detection is enabled for GPT module:

[ableNotification](#page-32-6) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c*()*

<span id="page-33-4"></span>**[SWS\_Gpt\_00287] Definition of API function Gpt\_DisableNotification** d

<span id="page-33-5"></span>[Gpt\\_ChannelType](#page-22-9) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Description* Disables the interrupt notification for a channel (relevant in normal mode).

<span id="page-33-3"></span>**[SWS\_Gpt\_00015]** dThe function [Gpt\\_DisableNotification](#page-33-5) shall disable the interrupt notification of the referenced Channel configured for notification (see also [\[SWS\\_Gpt\\_00233\]](#page-42-2)). The function shall save an attribute like "notification disabled" of the Channel.c*[\(SRS\\_SPAL\\_00157,](#page-14-6) [SRS\\_Gpt\\_12122,](#page-13-12) [SRS\\_SPAL\\_12067\)](#page-14-7)* Comment: This attribute affects the interrupt notification always when the driver is in "normal

**[SWS\_Gpt\_00118]** dThe function [Gpt\\_DisableNotification](#page-33-5) shall be reentrant, if

<span id="page-33-1"></span>**[SWS\_Gpt\_00200]** dThe function [Gpt\\_DisableNotification](#page-33-5) shall be pre compile time configurable On/Off by the configuration parameter: GptEnableDisableNotifica-

If the driver is not initialized, the function [Gpt\\_DisableNotification](#page-33-5) shall raise the

34 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-33-2"></span>**[SWS\_Gpt\_00227]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00217]** dIf development error detection is enabled for GPT module:

*()*

<span id="page-33-0"></span>**8.3.9 Gpt\_DisableNotification**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

tionApi.c*[\(SRS\\_BSW\\_00171\)](#page-12-13)*

error [GPT\\_E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

c*[\(SRS\\_Gpt\\_12122\)](#page-13-12)*

*Sync/Async* Synchronous

*Service Name* Gpt\_DisableNotification

)

*Syntax* void Gpt\_DisableNotification (

*Reentrancy* Reentrant (but not for the same timer channel)

mode". In "sleep mode" the attribute has no influence.

the timer Channels used in concurrent calls are different.c*()*

If the parameter Channel is invalid (not within the range specified by configuration), the function [Gpt\\_DisableNotification](#page-33-5) shall raise the error [GPT\\_E\\_PARAM\\_CHAN-](#page-20-8)

If no valid notification function is configured (GptNotification), the function [Gpt\\_Dis-](#page-33-5)

*Parameters (in)* Mode GPT\_MODE\_NORMAL: Normal operation mode of the GPT driver.

capable).

<span id="page-34-1"></span>**[SWS\_Gpt\_00151]** dThe function [Gpt\\_SetMode](#page-34-5) shall set the operation mode of the

**[SWS\_Gpt\_00255]** dThe function [Gpt\\_SetMode](#page-34-5) is only available if the configuration

The function [Gpt\\_SetMode](#page-34-5) shall enable the interrupt notification for all channels which are configured for notification and the notification is enabled (stored attribute) via the function [Gpt\\_EnableNotification](#page-32-6) prior. All other interrupt notifications shall be

The function [Gpt\\_SetMode](#page-34-5) shall enable the wakeup interrupts for all channels which are configured for wakeup and the wakeup is enabled (stored attribute) via the function

35 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

GPT driver to the given [Mode](#page-34-6) parameter.c*[\(SRS\\_SPAL\\_12169,](#page-14-8) [SRS\\_Gpt\\_13603\)](#page-13-13)*

<span id="page-34-2"></span>**[SWS\_Gpt\_00152]** dIf the parameter [Mode](#page-34-6) has the value GPT\_MODE\_NORMAL:

<span id="page-34-3"></span>**[SWS\_Gpt\_00153]** dIf the parameter [Mode](#page-34-6) has the value GPT\_MODE\_SLEEP:

See also Gpt\_ModeType.

GPT\_MODE\_SLEEP: Sleep mode of the GPT driver (wakeup

**[SWS\_Gpt\_00379]** dIf development error detection is enabled for GPT module:

[ableNotification](#page-33-5) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c*()*

<span id="page-34-4"></span>**[SWS\_Gpt\_00288] Definition of API function Gpt\_SetMode** d

<span id="page-34-5"></span>[Gpt\\_ModeType](#page-23-5) Mode

[NEL](#page-20-8).c*()*

<span id="page-34-0"></span>**8.3.10 Gpt\_SetMode**

*Service Name* Gpt\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

disabled.c*[\(SRS\\_Gpt\\_13603\)](#page-13-13)*

*Syntax* void Gpt\_SetMode (

<span id="page-34-6"></span>)

*Description* Sets the operation mode of the GPT.

parameter [GptReportWakeupSource](#page-49-0) is enabled.c*()*

c*[\(SRS\\_SPAL\\_12169,](#page-14-8) [SRS\\_Gpt\\_13603\)](#page-13-13)*

[Gpt\\_EnableWakeup](#page-37-5) prior. All other wakeup interrupts shall be disabled.c*[\(SRS\\_Gpt\\_-](#page-13-13)*

**[SWS\_Gpt\_00164]** dIf the function [Gpt\\_SetMode](#page-34-5) is called with parameter [Mode](#page-34-6) has the value GPT\_MODE\_SLEEP: All timer channels in state "running" which are not configured for wakeup or not enabled for wakeup interruption (stored attribute) via [Gpt\\_EnableWakeup](#page-37-5) shall be stopped and their state shall be changed to "stopped".c

**[SWS\_Gpt\_00165]** dIf the parameter [Mode](#page-34-6) has the value GPT\_MODE\_NORMAL, the function [Gpt\\_SetMode](#page-34-5) shall not restart automatically the timer channels which have

**[SWS\_Gpt\_00341]** dIf the parameter has the value GPT\_MODE\_SLEEP the function [Gpt\\_SetMode](#page-34-5) shall not start a wakeup timer automatically. First, the user shall call [Gpt\\_StartTimer](#page-30-5) to start a wakeup timer, after this the user shall call [Gpt\\_SetMode](#page-34-5)

If the driver is not initialized, the function [Gpt\\_SetMode](#page-34-5) shall raise the error [GPT\\_E\\_-](#page-20-7)

The function [Gpt\\_SetMode](#page-34-5) shall raise the error [GPT\\_E\\_PARAM\\_MODE](#page-20-10) if the parameter

<span id="page-35-0"></span>**[SWS\_Gpt\_00201]** dThe function [Gpt\\_SetMode](#page-34-5) shall be pre compile time configurable On/Off by the configuration parameter: [GptWakeupFunctionalityApi](#page-60-1).c

If the driver is in "sleep mode", the function [Gpt\\_SetMode](#page-34-5) shall restart all enabled

The function [Gpt\\_SetMode](#page-34-5) shall stop all enabled GPT Predef Timers.c*[\(SRS\\_Gpt\\_-](#page-13-6)*

36 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-35-2"></span>**[SWS\_Gpt\_00392]** dIf the parameter [Mode](#page-34-6) has the value GPT\_MODE\_NORMAL:

<span id="page-35-3"></span>**[SWS\_Gpt\_00393]** dIf the parameter [Mode](#page-34-6) has the value GPT\_MODE\_SLEEP:

<span id="page-35-1"></span>**[SWS\_Gpt\_00228]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00231]** dIf development error detection is enabled for GPT module:

been stopped by entering the sleep [Mode](#page-34-6).c*()*

with parameter GPT\_MODE\_SLEEP.c*()*

GPT Predef Timers at value "0".c*[\(SRS\\_Gpt\\_13607\)](#page-13-6)*

[UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

[Mode](#page-34-6) is invalid.c*()*

*[\(SRS\\_BSW\\_00171\)](#page-12-13)*

*[13607\)](#page-13-6)*

*[13603\)](#page-13-13)*

*()*

<span id="page-36-0"></span>**8.3.11 Gpt\_DisableWakeup**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

[ityApi](#page-60-1).c*[\(SRS\\_BSW\\_00171\)](#page-12-13)*

[GPT\\_E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

c*[\(SRS\\_Gpt\\_13602\)](#page-13-14)*

*Sync/Async* Synchronous

*Service Name* Gpt\_DisableWakeup

*Syntax* void Gpt\_DisableWakeup (

<span id="page-36-6"></span>)

"normal mode" the attribute has no influence.

WakeupSource is statically configured available.c*()*

channels used in concurrent calls are different.c*()*

*Reentrancy* Reentrant (but not for the same timer channel)

<span id="page-36-4"></span>**[SWS\_Gpt\_00289] Definition of API function Gpt\_DisableWakeup** d

<span id="page-36-5"></span>[Gpt\\_ChannelType](#page-22-9) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Description* Disables the wakeup interrupt of a channel (relevant in sleep mode).

<span id="page-36-3"></span>**[SWS\_Gpt\_00159]** dThe function [Gpt\\_DisableWakeup](#page-36-5) shall disable the wakeup interrupt of the referenced [Channel](#page-36-6) configured for wakeup. The function shall save an attribute like "wakeup disabled" of the [Channel](#page-36-6).c*[\(SRS\\_Gpt\\_13602\)](#page-13-14)* Comment: This attribute affects the wakeup interrupt always when the driver is in "sleep mode". In

**[SWS\_Gpt\_00157]** dThe function [Gpt\\_DisableWakeup](#page-36-5) is only feasible, if GptReport-

**[SWS\_Gpt\_00155]** dThe function [Gpt\\_DisableWakeup](#page-36-5) shall be reentrant, if the timer

<span id="page-36-1"></span>**[SWS\_Gpt\_00202]** dThe function [Gpt\\_DisableWakeup](#page-36-5) shall be pre compile time configurable On/Off by the configuration parameter: [GptWakeupFunctional-](#page-60-1)

If the parameter [Channel](#page-36-6) is invalid (not within the range specified by configuration) or channel wakeup is not enabled by configuration (GptEnableWakeup), the function

If the driver is not initialized, the function [Gpt\\_DisableWakeup](#page-36-5) shall raise the error

37 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00215]** dIf development error detection is enabled for GPT module:

<span id="page-36-2"></span>**[SWS\_Gpt\_00229]** dIf development error detection is enabled for GPT module:

[Gpt\\_DisableWakeup](#page-36-5) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c*()*

<span id="page-37-0"></span>**8.3.12 [Gpt\\_EnableWakeup](#page-37-5)**

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

c*[\(SRS\\_Gpt\\_13602\)](#page-13-14)*

*[\(SRS\\_BSW\\_00171\)](#page-12-13)*

*Sync/Async* Synchronous

*Service Name* Gpt\_EnableWakeup

*Syntax* void Gpt\_EnableWakeup (

<span id="page-37-6"></span>)

"normal mode" the attribute has no influence.

[GPT\\_E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

WakeupSource is statically configured available.c*()*

[Channel](#page-37-6)s used in concurrent calls are different.c*()*

*Reentrancy* Reentrant (but not for the same timer channel)

<span id="page-37-4"></span>**[SWS\_Gpt\_00290] Definition of API function Gpt\_EnableWakeup** d

<span id="page-37-5"></span>[Gpt\\_ChannelType](#page-22-9) Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Description* Enables the wakeup interrupt of a channel (relevant in sleep mode).

<span id="page-37-3"></span>**[SWS\_Gpt\_00160]** dThe function [Gpt\\_EnableWakeup](#page-37-5) shall enable the wakeup interrupt of the referenced [Channel](#page-37-6) configured for wakeup. The function shall save an attribute like "wakeup enabled" of the channel.c*[\(SRS\\_Gpt\\_13602\)](#page-13-14)* Comment: This attribute affects the wakeup interrupt always when the driver is in "sleep mode". In

**[SWS\_Gpt\_00158]** dThe function [Gpt\\_EnableWakeup](#page-37-5) is only feasible, if GptReport-

**[SWS\_Gpt\_00156]** dThe function [Gpt\\_EnableWakeup](#page-37-5) shall be reentrant, if the timer

<span id="page-37-1"></span>**[SWS\_Gpt\_00203]** dThe function [Gpt\\_EnableWakeup](#page-37-5) shall be pre compile time configurable On/Off by the configuration parameter: [GptWakeupFunctionalityApi](#page-60-1).c

If the driver is not initialized, the function [Gpt\\_EnableWakeup](#page-37-5) shall raise the error

If the parameter [Channel](#page-37-6) is invalid (not within the range specified by configuration) or channel wakeup is not enabled by configuration (GptEnableWakeup), the function

38 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-37-2"></span>**[SWS\_Gpt\_00230]** dIf development error detection is enabled for GPT module:

**[SWS\_Gpt\_00216]** dIf development error detection is enabled for GPT module:

[Gpt\\_EnableWakeup](#page-37-5) shall raise the error [GPT\\_E\\_PARAM\\_CHANNEL](#page-20-8).c*()*

<span id="page-38-0"></span>**8.3.13 Gpt\_CheckWakeup**

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Gpt.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Gpt\_CheckWakeup

*Syntax* void Gpt\_CheckWakeup (

)

**[SWS\_Gpt\_00328] Definition of API function Gpt\_CheckWakeup** d

<span id="page-38-2"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Information on wakeup source to be checked. The associated

*Description* Checks if a wakeup capable GPT channel is the source for a wakeup event and calls the ECU

**[SWS\_Gpt\_00321]** dThe function [Gpt\\_CheckWakeup](#page-38-2) shall check if a wakeup capable GPT channel is the source for a wakeup event and call EcuM\_SetWakeupEvent to

**[SWS\_Gpt\_00322]** dThe function [Gpt\\_CheckWakeup](#page-38-2) is only feasible, if GptReport-

**[SWS\_Gpt\_00323]** dThe function [Gpt\\_CheckWakeup](#page-38-2) shall be reentrant, by reason of

**[SWS\_Gpt\_00324]** dThe function [Gpt\\_CheckWakeup](#page-38-2) shall be pre compile time configurable On/Off by the configuration parameter: [GptWakeupFunctionalityApi](#page-60-1).c

If the driver is not initialized, the function [Gpt\\_CheckWakeup](#page-38-2) shall raise the error

39 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-38-1"></span>**[SWS\_Gpt\_00325]** dIf development error detection is enabled for GPT module:

indicate a valid timer wakeup event to the ECU State Manager [\[5\]](#page-9-7).c*()*

WakeupSource is statically configured available.c*()*

[GPT\\_E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

possible usage in concurrent interrupt service routines.c*()*

GPT channel can be determined from configuration data.

state manager service EcuM\_SetWakeupEvent in case of a valid GPT channel wakeup event.

<span id="page-39-0"></span>**8.3.14 Gpt\_GetPredefTimerValue**

*Service Name* Gpt\_GetPredefTimerValue

<span id="page-39-9"></span>)

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* Gpt.h

E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

have a chance to cope with missed timer support.

error [GPT\\_E\\_UNINIT](#page-20-7).c*[\(SRS\\_BSW\\_00406\)](#page-12-14)*

used.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType Gpt\_GetPredefTimerValue (

*Parameters (in)* PredefTimer GPT Predef Timer

uint32\* TimeValuePtr

<span id="page-39-4"></span>**[SWS\_Gpt\_00394] Definition of API function Gpt\_GetPredefTimerValue** d

<span id="page-39-7"></span>[Gpt\\_PredefTimerType](#page-24-8) PredefTimer,

*Parameters (out)* TimeValuePtr Pointer to time value destination data in RAM

c*[\(SRS\\_Gpt\\_13608\)](#page-13-15)* Note: It is strongly recommended to check the return value of the function [Gpt\\_GetPredefTimerValue](#page-39-7) on user software level. When E\_NOT\_OK is returned the time value - pointed by [TimeValuePtr](#page-39-8) - may be invalid and must not be

<span id="page-39-5"></span>**[SWS\_Gpt\_00395]** dThe function [Gpt\\_GetPredefTimerValue](#page-39-7) shall return the current value of the GPT Predef Timer passed by [PredefTimer](#page-39-9).c*[\(SRS\\_Gpt\\_13608\)](#page-13-15)*

**[SWS\_Gpt\_00396]** dIf the timer value of the function [Gpt\\_GetPredefTimerValue](#page-39-7)

<span id="page-39-6"></span>**[SWS\_Gpt\_00397]** dThe function [Gpt\\_GetPredefTimerValue](#page-39-7) shall be fully reen-

<span id="page-39-3"></span>**[SWS\_Gpt\_00402]** dIf the GPT driver is not initialized, in "sleep mode" or the GPT Predef Timer is not enabled, the function [Gpt\\_GetPredefTimerValue](#page-39-7) shall return

Note: This is to inform user software if the hardware timer is not running, independent of development error detection is enabled for GPT module enabled/disabled for the GPT module. The function [Gpt\\_GetPredefTimerValue](#page-39-7) is used by the Time Service module which is part of the Services Layer. The user of the Time Service module shall

If the driver is not initialized, the function [Gpt\\_GetPredefTimerValue](#page-39-7) shall raise the

40 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-39-2"></span>**[SWS\_Gpt\_00398]** dIf development error detection is enabled for GPT module:

<span id="page-39-1"></span>**[SWS\_Gpt\_00399]** dIf development error detection is enabled for GPT module:

is less than 32 bit (16bit or 24bit timer), the upper bits shall be filled with zero.c*()*

trant, this means even for the same GPT Predef Timer.c*[\(SRS\\_Gpt\\_13608\)](#page-13-15)*

<span id="page-39-8"></span>E\_NOT\_OK: aborted due to errors

*Return value* Std\_ReturnType E\_OK: no error has been detected

*Description* Delivers the current value of the desired GPT Predef Timer.

If the parameter [PredefTimer](#page-39-9) is invalid, the function [Gpt\\_GetPredefTimer-](#page-39-7)[Value](#page-39-7) shall raise the development error [GPT\\_E\\_PARAM\\_PREDEF\\_TIMER](#page-20-11).c*[\(SRS\\_-](#page-12-9)*

If the GPT Predef Timer passed by the parameter [PredefTimer](#page-39-9) is not enabled, the function [Gpt\\_GetPredefTimerValue](#page-39-7) shall raise the development error [GPT\\_E\\_-](#page-20-11)

**[SWS\_Gpt\_00401]** dIf the driver is in "sleep mode", the function [Gpt\\_GetPredef-](#page-39-7)

If the parameter [TimeValuePtr](#page-39-8) is a null pointer, the function [Gpt\\_GetPredef-](#page-39-7)[TimerValue](#page-39-7) shall raise the error [GPT\\_E\\_PARAM\\_POINTER](#page-20-4).c*[\(SRS\\_BSW\\_00369,](#page-12-15)*

Since the GPT is a driver module it doesn't provide any callback functions for lower

Note: This section defines all interfaces, which are required to fulfill the core function-

41 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

In this chapter all interfaces required from other modules are listed.

Det\_ReportRuntimeError Service to report runtime errors.

*API function Description*

c*[\(SRS\\_SPAL\\_00157,](#page-14-6) [SRS\\_SPAL\\_12064\)](#page-14-9)*

**[SWS\_Gpt\_00400]** dIf development error detection is enabled for GPT module:

<span id="page-40-4"></span>**[SWS\_Gpt\_00403]** dIf development error detection is enabled for GPT module:

[TimerValue](#page-39-7) shall raise the runtime error [GPT\\_E\\_MODE](#page-20-12).c*()*

*[BSW\\_00323\)](#page-12-9)*

[PARAM\\_PREDEF\\_TIMER](#page-20-11).c*()*

*[SRS\\_BSW\\_00323\)](#page-12-9)*

layer modules.

None.

<span id="page-40-0"></span>**8.4 Callback notifications**

<span id="page-40-1"></span>**8.5 Scheduled functions**

<span id="page-40-2"></span>**8.6 Expected interfaces**

<span id="page-40-3"></span>**8.6.1 Mandatory interfaces**

ality of the module.

<span id="page-40-5"></span>**[SWS\_Gpt\_00405]** d

wakeup sources. It will pass the argument to the integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same interrupt.

<span id="page-41-0"></span>**8.6.2 Optional interfaces**

of the module.

c*[\(SRS\\_SPAL\\_00157\)](#page-14-6)*

<span id="page-41-1"></span>**8.6.3 Configurable interfaces**

<span id="page-41-2"></span>**8.6.3.1 GPT Notification**

*Sync/Async* Synchronous

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None *Description* – *Available via* Gpt.h

**tion\_<channel>** d

are not fixed because they are configurable.

<span id="page-41-6"></span>*Service Name* Gpt\_Notification\_<channel>

*Syntax* void Gpt\_Notification\_<channel> ( void )

*Reentrancy* GPT user implementation dependant.

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-41-4"></span>**[SWS\_Gpt\_00406] Definition of optional interfaces in module Gpt** d

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

Det\_ReportError Det.h Service to report development errors.

EcuM\_CheckWakeup EcuM.h This function can be called to check the given

**[SWS\_Gpt\_00326]** dEcuM\_CheckWakeup shall be called within the Interrupt Service Routine, servicing the GPT channel wakeup event on wakeup-capable channels.c*()*

<span id="page-41-5"></span>**[SWS\_Gpt\_00327]** dThe ISR's, providing the wakeup events, shall be responsible for

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-41-3"></span>**[SWS\_Gpt\_00292] Definition of configurable interface Gpt\_Notifica-**

42 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

resetting the interrupt flags (if needed by hardware).c*[\(SRS\\_SPAL\\_12129\)](#page-14-10)*

*API Function Header File Description*

c*[\(SRS\\_BSW\\_00375,](#page-12-16) [SRS\\_SPAL\\_12069\)](#page-14-11)*

*[\(SRS\\_BSW\\_00375,](#page-12-16) [SRS\\_SPAL\\_12069\)](#page-14-11)*

function.c*[\(SRS\\_SPAL\\_12129\)](#page-14-10)*

by the configuration tool.c*()*

<span id="page-42-0"></span>**8.7 Error detection**

structure.c*()*

back function and shall be implemented by the user.

The notification prototype [Gpt\\_Notification\\_<channel>](#page-41-6) is for the notification call-

The GPT module's environment shall declare a separate notification for each channel

**[SWS\_Gpt\_00086]** dThe callback notifications [Gpt\\_Notification\\_<channel>](#page-41-6) shall be configurable as pointers to user defined functions within the configuration

<span id="page-42-1"></span>**[SWS\_Gpt\_00209]** dEach channel shall provide its own notification if configured.c

<span id="page-42-2"></span>**[SWS\_Gpt\_00233]** dThe GPT Driver shall invoke a notification whenever the defined

<span id="page-42-3"></span>**[SWS\_Gpt\_00206]** dThe ISR's, providing the timer events, shall be responsible for resetting the interrupt flags (if needed by hardware) and calling the according notification

**[SWS\_Gpt\_00362]** dFor all available channels, callback functions have to be declared

When a development error occurs the corresponding GPT function shall skip the de-

43 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**[SWS\_Gpt\_00093]** dWhen disabled, the GPT Driver will send no notification.c*()*

target time of the channel is reached.c*[\(SRS\\_SPAL\\_12067,](#page-14-7) [SRS\\_Gpt\\_12120\)](#page-13-16)*

<span id="page-42-4"></span>**[SWS\_Gpt\_00332]** dIf the GptDevErrorDetect switch is enabled:

sired functionality (leave service without any action).c*[\(SRS\\_SPAL\\_12448\)](#page-14-12)*

to avoid parameters in notification services and to improve run time efficiency.

<span id="page-43-0"></span>**9 Sequence diagrams**

<span id="page-43-2"></span>**9.2 GPT continuous mode**

Channel 2 is configured as "Continuous Mode"

synchronous and re-entrant.

<span id="page-43-1"></span>**9.1 Gpt\_Init**

All functions except Gpt\_Init, Gpt\_DeInit, Gpt\_GetVersionInfo and Gpt\_SetMode are

«module» Gpt

The ECU State Manager (EcuM) is responsible for calling the init function.

Gpt\_Init(const Gpt\_ConfigType\*)

Gpt\_Init()

**Figure 9.1: Sequence Diagram - Gpt\_Init**

44 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

«module» EcuM

> «Peripheral» GPT Hardware

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

- 

**Figure 9.2: Sequence Diagram - GPT continuous mode**

45 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver


-

- - --

- - --

-

-
-

-

 -

> --

-

 -

-

 -

 -

> - -

«module» Gpt

Gpt\_StartTimer()

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_ValueType)

Gpt\_Notification\_Channel2()

Gpt\_Notification\_Channel2()

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_EnableNotification()

Gpt\_Notification\_Channel2() Gpt\_StopTimer(Gpt\_ChannelType)

Gpt\_StopTimer()

<span id="page-44-0"></span>**9.3 GPT one-shot mode**

Channel 1 is configured for "One-shot Mode"

Gpt\_Notification\_Channel2()

Gpt\_Notification\_Channel2()

Gpt\_Notification\_Channel2()

Gpt\_GetTimeElapsed()

Gpt\_GetTimeElapsed(Gpt\_ValueType, Gpt\_ChannelType): Gpt\_ValueType

Gpt User

> «Peripheral» GPT Hardware

Timer has reached target time (set by Gpt\_StartTimer)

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

<span id="page-45-0"></span>**9.4 Disable/Enable Notifications**

time the 2nd time (period 2).

enabled.

 -

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_Notification\_Channel1()

Gpt\_Notification\_Channel1()

Gpt\_EnableNotification() Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_ValueType)

Gpt\_StartTimer()

Gpt\_GetTimeRemaining()

Gpt\_GetTimeRemaining(Gpt\_ValueType, Gpt\_ChannelType): Gpt\_ValueType

Gpt\_StopTimer(Gpt\_ChannelType)

Gpt\_StartTimer()

Gpt\_DeInit()

**Figure 9.3: Sequence Diagram - GPT one-shot mode**

The sequence diagram shown in this chapter explains the behavior of the driver, when the notification is disabled, while the timer is still running in continuous mode. If the notification is disabled, the user will not be informed, when the timer reaches the target

This notification is discarded and not made up again, when the notification is re-

46 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

Gpt\_DeInit()

Gpt\_StopTimer()

> «Peripheral» GPT Hardware

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

«module» Gpt

> -

--

-

- - --

- - --

 - - 

 --

 - 

 - 

Gpt User

- 

- 

<span id="page-46-0"></span>**9.5 Wakeup**

specification [\[5\]](#page-9-7).

 - 

 - -

 -

 -

- 

- -

 -- -

Gpt\_Notification\_<channel>()

Gpt\_EnableNotification()

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_StartTimer()

Gpt\_ValueType)

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_DisableNotification(Gpt\_ChannelType)

Gpt\_DisableNotification()

Gpt\_Notification\_<channel>()

Gpt\_Notification\_<channel>()

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_EnableNotification()

 -

 -

**Figure 9.4: Sequence Diagram - Disable/Enable Notifications**

Note: Sequence charts on timer wakeup can be found in the ECU state manager

47 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

Gpt\_Notification\_<channel>() -

<span id="page-47-0"></span>**10 Configuration specification**

<span id="page-47-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral.

<span id="page-47-3"></span>**10.2.1 Gpt**

**Included Containers**

GPT.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-47-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-47-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Gpt\_00407]** dThe GPT module shall reject configurations with partition map-

[GptChannelConfigSet](#page-53-1) 1 This container is the base of a Configuration Set which contains

[GptConfigurationOfOptApiServices](#page-58-2) 1 This container contains all configuration switches for configuring

48 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

[GptDriverConfiguration](#page-48-1) 1 This container contains the module-wide configuration

<span id="page-47-4"></span>the configured GPT channels. This way, different configuration

sets can be defined for post-build process.

optional API services of the GPT driver.

(parameters) of the GPT Driver

intend to leave Chapter [10.1](#page-47-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-60-0) specifies published information of the module GPT.

<span id="page-47-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-15-0) and Chapter [8.](#page-22-0)

**SWS Item [ECUC\_Gpt\_00336]**

**Module Name** Gpt

**Post-Build Variant Support** true

pings which are not supported by the implementation.c*()*

**Description** Configuration of the Gpt (General Purpose Timer) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

<span id="page-48-0"></span>**10.2.2 GptDriverConfiguration**

**Parent Container** [Gpt](#page-47-4)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Gpt\_00334]**

**Parent Container** [GptDriverConfiguration](#page-48-1)

**Type** EcucEnumerationParamDef

**Parameter Name** GptPredefTimer1usEnablingGrade

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Gpt\_00335]**

**Parent Container** [GptDriverConfiguration](#page-48-1)

**Type** EcucBooleanParamDef

**Parameter Name** GptPredefTimer100us32bitEnable

**Description** Enables/disables the GPT Predef Timer 100µs32bit.

GPT\_PREDEF\_

GPT\_PREDEF\_ TIMER\_1US\_16\_24BIT\_

ENABLED

**Range** 16bit timer enabled

**Configuration Parameters**

**SWS Item [ECUC\_Gpt\_00183] Container Name** GptDriverConfiguration

**SWS Item [ECUC\_Gpt\_00321] Parameter Name** GptDevErrorDetect **Parent Container** [GptDriverConfiguration](#page-48-1)

**Type** EcucBooleanParamDef

**Description** This container contains the module-wide configuration (parameters) of the GPT Driver

<span id="page-48-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the grade of enabling the GPT Predef Timers with 1µs tick duration.

5

49 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

TIMER\_1US\_16BIT\_ENABLED

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

16 and 24bit timers enabled

**Description** Switches the development error detection and notification on or off.

16, 24 and 32bit timers enabled

disabled

available in the according partition. Depending on the addressed timer resource the

a) In case of partition local timer resources (n:1 mapping) the API operates as an

b) In case of global timer resources (1:m mapping) the API operates on the global timer resource either by protected access to the resource or by implementing an according

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

GPT\_PREDEF\_

ENABLED

DISABLED

**Description** Enables/Disables wakeup source reporting.

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Gpt\_00337] Parameter Name** GptEcucPartitionRef **Parent Container** [GptDriverConfiguration](#page-48-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Gpt\_00322] Parameter Name** GptReportWakeupSource **Parent Container** [GptDriverConfiguration](#page-48-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

TIMER\_1US\_16\_24\_32BIT\_

GPT\_PREDEF\_TIMER\_1US\_

**Link time** –

<span id="page-49-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the GPT driver to zero or multiple ECUC partitions to make the driver API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

50 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

independent instance in the according ECUC partition.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

interfaces operate as follows:

kernel.

**Type** Reference to EcucPartition

**SWS Item [ECUC\_Gpt\_00338] Parameter Name** GptKernelEcucPartitionRef **Parent Container** [GptDriverConfiguration](#page-48-1)

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Description** Maps the GPT kernel to zero or one ECUC partitions to assign the driver kernel to a

without a kernel (refer to definition of GptEcucPartitionRef).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

(defined in module MCU).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[GptClockReferencePoint](#page-52-1) 1..\* This container contains a parameter, which represents a

51 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

the GPT driver is mapped to.

certain core. The ECUC partition referenced is a subset of the ECUC partitions where

reference to a container of the type McuClockReferencePoint

Note: The kernel reference shall not be set in case the GPT driver is implemented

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

+parameter

+parameter

+reference

+reference

+subContainer

+parameter

+parameter

GptPredefTimer100us32bitEnable: EcucBooleanParamDef

GptPredefTimer1usEnablingGrade: EcucEnumerationParamDef

GptEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

GptKernelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

GptClockReferencePoint: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.1: Scope of the GPT Driver configuration**

52 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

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

**[SWS\_Gpt\_CONSTR\_00001]** dThe ECUC partitions referenced by GptKernelEcuc-PartitionRef shall be a subset of the ECUC partitions referenced by GptEcucPartition-

**[SWS\_Gpt\_CONSTR\_00003]** dIf GptEcucPartitionRef references one or more ECUC partitions, GptKernelEcucPartitionRef shall have a multiplicity of one and reference one

**[SWS\_Gpt\_CONSTR\_00005]** dIn case of partition local timer resources, the module will operate as an independent instance in each of the partitions, means the called API

**Description** This container contains a parameter, which represents a reference to a container of the

53 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

support multiple clock references (hardware dependent).

<span id="page-52-1"></span>type McuClockReferencePoint (defined in module MCU). A container is needed to

Ref.c*()*

of these ECUC partitions as well.c*()*

<span id="page-52-0"></span>**10.2.3 GptClockReferencePoint**

**Configuration Parameters**

will only target the partition it is called in.c*()*

**SWS Item [ECUC\_Gpt\_00329] Container Name** GptClockReferencePoint **Parent Container** [GptDriverConfiguration](#page-48-1)

McuClockReferencePoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**SWS Item [ECUC\_Gpt\_00330] Parameter Name** GptClockReference **Parent Container** [GptClockReferencePoint](#page-52-1)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

GptClockReferencePoint: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-53-0"></span>**10.2.4 GptChannelConfigSet**

**Parent Container** [Gpt](#page-47-4)

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Gpt\_00269] Container Name** GptChannelConfigSet

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to a container of the type McuClockReferencePoint, to select an input clock.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

GptClockReference: EcucReferenceDef +reference +destination

**Figure 10.3: GptClockreferencePoint**

**Description** This container is the base of a Configuration Set which contains the configured GPT

[GptChannelConfiguration](#page-54-2) 1..\* This container contains the channel specific configuration of the GPT Driver.

54 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-53-1"></span>channels. This way, different configuration sets can be defined for post-build process.

automatically.

**Type** Reference to McuClockReferencePoint

The configuration editor for the GPT module can support the integrator by only allowing a selection of those clock reference points that can be connected physically to the GPT hardware peripheral. The desired frequency (desired by GPT) has to be the same as the selected and provided frequency of the MCU configuration. This has to be checked

<span id="page-54-1"></span>**10.2.5 GptChannelConfiguration**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Range** [0 .. INF] **Default value** –

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Gpt\_00331] Parameter Name** GptChannelTickFrequency **Parent Container** [GptChannelConfiguration](#page-54-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Range**

**Value Configuration Class**

**SWS Item [ECUC\_Gpt\_00184] Container Name** GptChannelConfiguration **Parent Container** [GptChannelConfigSet](#page-53-1)

**SWS Item [ECUC\_Gpt\_00308] Parameter Name** GptChannelId

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Gpt\_00309] Parameter Name** GptChannelMode **Parent Container** [GptChannelConfiguration](#page-54-2)

**Type** EcucEnumerationParamDef

**Parent Container** [GptChannelConfiguration](#page-54-2)

**Description** Configuration of an individual GPT channel.

**Description** Channel Id of the GPT channel. This value will be assigned to the symbolic name

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Specifies the behavior of the timer channel after the target time is reached.

**Link time** –

5

55 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Description** Specifies the tick frequency of the timer channel in Hz.

<span id="page-54-2"></span>derived of the GptChannelConfiguration container short name.

**Pre-compile time** X All Variants

GPT\_CH\_MODE\_CONTINUOUS After reaching the target time, the timer

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-54-0"></span>**Post-build time** X VARIANT-POST-BUILD

GPT\_CH\_MODE\_ONESHOT After reaching the target time, the timer stops

continues running with the value "zero" again.

automatically (timer expired).

4

**Description** Maximum value in ticks, the timer channel is able to count. With the next tick, the timer

**Link time** –

**Link time** –

**Link time** –

5

56 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Description** Function pointer to callback function (for non-wakeup notification)

rolls over to zero.

**Description** Enables wakeup capability of MCU for a channel.

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-55-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Gpt\_00312] Parameter Name** GptNotification

**Parent Container** [GptChannelConfiguration](#page-54-2)

**Type** EcucFunctionNameDef

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Gpt\_00311] Parameter Name** GptEnableWakeup **Parent Container** [GptChannelConfiguration](#page-54-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Gpt\_00332] Parameter Name** GptChannelTickValueMax **Parent Container** [GptChannelConfiguration](#page-54-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

4

**Link time** –

**Description** Reference to the GptClockReferencePoint from which the channel clock is derived.

**Link time** –

**Description** Maps a GPT channel to zero or multiple ECUC partitions to limit the access to this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

notification).

57 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

where the GPT driver is mapped to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[GptWakeupConfiguration](#page-58-3) 0..1 Function pointer to callback function (for non-wakeup

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Gpt\_00339]**

**Parameter Name** GptChannelEcucPartitionRef **Parent Container** [GptChannelConfiguration](#page-54-2)

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**SWS Item [ECUC\_Gpt\_00333] Parameter Name** GptChannelClkSrcRef **Parent Container** [GptChannelConfiguration](#page-54-2)

**Type** Reference to [GptClockReferencePoint](#page-52-1)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

channel group. The ECUC partitions referenced are a subset of the ECUC partitions

Gpt: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

GptChannelConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+subContainer

Ref.c*()*

GptChannelClkSrcRef: EcucReferenceDef

GptClockReferencePoint: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+destination

GptDriverConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> GptChannelId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

GptChannelMode: EcucEnumerationParamDef

GptWakeupConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

GptChannelTickFrequency: EcucFloatParamDef

> GptChannelTickValueMax: EcucIntegerParamDef

max = 18446744073709551615

GptChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: GptChannelConfiguration**

**[SWS\_Gpt\_CONSTR\_00002]** dThe ECUC partitions referenced by GptGroupEcuc-PartitionRef shall be a subset of the ECUC partitions referenced by GptEcucPartition-

**[SWS\_Gpt\_CONSTR\_00004]** dIf GptEcucPartitionRef references one or more ECUC partitions, GptKernelEcucPartitionRef shall have a multiplicity of greater than zero and

58 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

min = 0 max = INF

+parameter

+parameter

+reference

reference one or several of these ECUC partitions as well.c*()*

+subContainer

+parameter

+reference

+container

+parameter

+parameter

+parameter

min = 0

GptEnableWakeup: EcucBooleanParamDef

GptNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

> GPT\_CH\_MODE\_ONESHOT: EcucEnumerationLiteralDef

> > +destination

+literal

+reference

+destination

+literal

GptWakeupSourceRef: EcucReferenceDef requiresSymbolicNameValue = true

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

GPT\_CH\_MODE\_CONTINUOUS: EcucEnumerationLiteralDef

<span id="page-58-0"></span>**10.2.6 GptWakeupConfiguration**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-58-1"></span>**10.2.7 GptConfigurationOfOptApiServices**

**Container Name** GptConfigurationOfOptApiServices

**Parent Container** [GptConfigurationOfOptApiServices](#page-58-2)

<span id="page-58-2"></span>of the GPT driver.

**Description** Adds / removes the service Gpt\_DeInit() from the code.

**SWS Item [ECUC\_Gpt\_00193]**

**SWS Item [ECUC\_Gpt\_00314] Parameter Name** GptDeinitApi

**Type** EcucBooleanParamDef

**Parent Container** [Gpt](#page-47-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Gpt\_00235] Container Name** GptWakeupConfiguration **Parent Container** [GptChannelConfiguration](#page-54-2)

**SWS Item [ECUC\_Gpt\_00313] Parameter Name** GptWakeupSourceRef **Parent Container** [GptWakeupConfiguration](#page-58-3)

**Description** Function pointer to callback function (for wakeup notification).

**Type** Symbolic name reference to EcuMWakeupSource

**Description** In case the wakeup-capability is true this value is transmitted to the Ecu State Manager.

**Link time** –

**Description** This container contains all configuration switches for configuring optional API services

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

59 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

<span id="page-58-3"></span>Implementation Type: reference to EcuM\_WakeupSourceType

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Gpt\_00315]**

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Gpt\_00319] Parameter Name** GptVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** [GptConfigurationOfOptApiServices](#page-58-2)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Gpt\_00318] Parameter Name** GptTimeRemainingApi

**Type** EcucBooleanParamDef

**Parent Container** [GptConfigurationOfOptApiServices](#page-58-2)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Gpt\_00317] Parameter Name** GptTimeElapsedApi

**Type** EcucBooleanParamDef

**Parent Container** [GptConfigurationOfOptApiServices](#page-58-2)

**Value Configuration Class**

**Parameter Name** GptEnableDisableNotificationApi **Parent Container** [GptConfigurationOfOptApiServices](#page-58-2)

<span id="page-59-2"></span>from the code.

**Description** Adds / removes the services Gpt\_EnableNotification() and Gpt\_DisableNotification

**Link time** –

<span id="page-59-0"></span>**Post-build time** –

**Link time** –

<span id="page-59-1"></span>**Post-build time** –

**Description** Adds / removes the service Gpt\_GetTimeRemaining() from the code.

**Link time** –

**Post-build time** –

5

60 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Description** Adds / removes the service Gpt\_GetVersionInfo() from the code.

**Description** Adds / removes the service Gpt\_GetTimeElapsed() from the code

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

> GptTimeElapsedApi: EcucBooleanParamDef

+parameter

+parameter

GptTimeRemainingApi: +parameter EcucBooleanParamDef

GptDeinitApi: EcucBooleanParamDef

<span id="page-60-1"></span>4

**Link time** –

**Post-build time** –

**Description** Adds / removes the services Gpt\_SetMode(), Gpt\_EnableWakeup() Gpt\_Disable Wakeup() and Gpt\_CheckWakeup() from the code.

**Link time** –

**Post-build time** –

+container

GptEnableDisableNotificationApi: EcucBooleanParamDef

GptWakeupFunctionalityApi: EcucBooleanParamDef

GptVersionInfoApi: EcucBooleanParamDef defaultValue = false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

GptConfigurationOfOptApiServices: EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 1

+parameter

+parameter

+parameter

**Figure 10.5: GptConfigurationOfOptApiServices**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

**[SWS\_Gpt\_00380]** dThe standardized common published parameters as required by [SRS\_BSW\_00402] in the SRS General on Basic Software Modules [\[7\]](#page-9-9) shall be pub-

61 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

> Gpt: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Scope / Dependency** scope: local

<span id="page-60-0"></span>**10.3 Published Information**

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Gpt\_00320] Parameter Name** GptWakeupFunctionalityApi **Parent Container** [GptConfigurationOfOptApiServices](#page-58-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

lished within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the List of Basic Soft-

62 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver

Additional module-specific published parameters are listed below if applicable.

ware Modules [\[7\]](#page-9-9).c*()*

<span id="page-62-1"></span>**A Not applicable requirements**

<span id="page-62-0"></span>**[SWS\_Gpt\_NA\_00381]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00344, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_- BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_- BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_- BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_- BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_- BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_- BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00335, [SRS\\_-](#page-12-2) [BSW\\_00348,](#page-12-2) SRS\_BSW\_00353, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_- BSW\_00439, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_- BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_- BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_- BSW\_00009, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_- BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12462, SRS\_- SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12075, [SRS\\_SPAL\\_12064,](#page-14-9) SRS\_-*

*SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265)*

63 of 63 Document ID 30: AUTOSAR\_CP\_SWS\_GPTDriver