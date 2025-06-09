• Major rework of whole specification,

• [SRS\_BSW\_00334] removed from

• Changed [SWS\_Tm\_00059] to

• Artefact incluseion based on ArtefactAnalysis corrected

• Included Development Errors and Runtime Errors as artifacts

• Changed Document Status from final to

• Changed TM\_E\_HARDWARE\_TIMER

• Renamed "default error" to "development

added service interface

[\[SWS\\_Tm\\_NA\\_00059\]](#page-45-0)

[\[SWS\\_Tm\\_NA\\_00059\]](#page-45-0)

• Editorial changes

• Editorial changes

• No content changes

• Header File Cleanup

to Runtime Error

published

error"

5

1 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**Document Title** Specification of Time Service

**Document Change History**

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

**Document Identification No** 624

• Removed the definition of "configuration

• Added line "Supported Config Variants" to the table of hte module definition in

variants" from 10.2.1 Variants

• Removed [SWS\_Tm\_00058]

[SRS\_BSW\_00338], [SRS\_BSW\_00376], [SRS\_BSW\_00435], [SRS\_BSW\_00436]

• Editorial changes

• Editorial changes

• Editorial changes

• Removed [SRS\_BSW\_00326],

10.2.2 Tm

4

Administration • Initial release

2 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-17-30 4.2.2

2014-10-30 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms, abbreviations and terms](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-15-0) 16

[7.1 TM Predef Timers](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Background](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2 Time Service Predef Timers](#page-15-3) . . . . . . . . . . . . . . . . . . . 16 [7.1.3 Timing aspects to consider](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [7.1.3.1 Maximal measurable time span](#page-16-1) . . . . . . . . . . . . . 17 [7.1.3.2 Time quantization error](#page-17-0) . . . . . . . . . . . . . . . . . 18

[7.1.3.3 Execution times of services / measurement of short](#page-19-0)

[7.1.4 API Services](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.4.1 Service ResetTimer](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [7.1.4.2 Service GetTimeSpan](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [7.1.4.3 Service ShiftTimer](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.1.4.4 Service SyncTimer](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.1.4.5 Service BusyWait](#page-21-2) . . . . . . . . . . . . . . . . . . . . . 22 [7.1.4.6 Unintentional behavior of BusyWait services](#page-22-0) . . . . . . 23 [7.1.5 Configuration of Predef Timers](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [7.1.6 Sample code of use cases](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.1.6.1 Time measurement](#page-24-1) . . . . . . . . . . . . . . . . . . . . 25 [7.1.6.2 time-based state machine](#page-24-2) . . . . . . . . . . . . . . . . 25 [7.1.6.3 Timeout supervision](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [7.1.6.4 Busy waiting](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27

[7.2 Version check](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3 Error classification](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

4 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[time spans](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Assumptions](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Limitations](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Applicability to car domains](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 Use cases](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.1 Time measurement](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.2 time-based state machine](#page-7-2) . . . . . . . . . . . . . . . . . . . . . 8 [1.1.3 Timeout supervision and busy waiting](#page-8-0) . . . . . . . . . . . . . . 9

**Contents**

[7.3.1 Development Errors](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.2 Runtime Errors](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.3 Production Errors](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.4 Extended Production Errors](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29

[8 API specification](#page-29-0) 30

[9 Sequence diagrams](#page-39-0) 40

[10 Configuration specification](#page-40-0) 41

[A Not applicable requirements](#page-45-1) 46

[B History of Constraints and Specification Items](#page-46-0) 47

5 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[B.1 Differences between R23-11 and R24-11](#page-46-1) . . . . . . . . . . . . . . . . . 47 [B.1.1 Added Specification Items in R24-11](#page-46-2) . . . . . . . . . . . . . . . 47 [B.1.2 Changed Specification Items in R24-11](#page-46-3) . . . . . . . . . . . . . 47 [B.1.3 Deleted Specification Items in R24-11](#page-46-4) . . . . . . . . . . . . . . 47 [B.1.4 Added Constraints in R24-11](#page-46-5) . . . . . . . . . . . . . . . . . . . 47

[9.1 Tm Normal Operation](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[10.1 How to read this chapter](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2 Containers and configuration parameters](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [10.2.1 Tm](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2.2 TmGeneral](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.3 TmPreDefTimerInstance](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [10.3 Published Information](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[8.1 Imported types](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2 Type Definitions](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.1 Tm\\_ConfigType](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3 Function definitions](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1 Tm\\_Init](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.2 Tm\\_GetVersionInfo](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.3 Tm\\_ResetTimer](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.4 Tm\\_GetTimeSpan](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.5 Tm\\_ShiftTimer](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.6 Tm\\_SyncTimer](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.7 Tm\\_BusyWait1us](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4 Call-back Notifications](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.5 Scheduled functions](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.6 Expected Interfaces](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.1 Mandatory Interfaces](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.2 Optional Interfaces](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.3 Configurable Interfaces](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . 37 [8.7 Service Interfaces](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.7.1 Provided Ports of Tm](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.7.2 Client-Server-Interfaces](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . 38 [8.7.2.1 TmPreDefTimerService](#page-37-3) . . . . . . . . . . . . . . . . . 38

[B.1.5 Changed Constraints in R24-11](#page-46-6) . . . . . . . . . . . . . . . . . 47 [B.1.6 Deleted Constraints in R24-11](#page-47-0) . . . . . . . . . . . . . . . . . . 48 [B.2 Differences between R22-11 and R23-11](#page-47-1) . . . . . . . . . . . . . . . . . 48 [B.2.1 Added Specification Items in R23-11](#page-47-2) . . . . . . . . . . . . . . . 48 [B.2.2 Changed Specification Items in R23-11](#page-47-3) . . . . . . . . . . . . . 48 [B.2.3 Deleted Specification Items in R23-11](#page-47-4) . . . . . . . . . . . . . . 48

[C Migration from Operating System](#page-48-0) 49

6 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-6-0"></span>**1 Introduction and functional overview**

Basic Software module "Time Service".

• Time measurement

• Timeout supervision

• Busy waiting

• time-based state machine

for time-based functionality. Use cases are:

by hardware and enabled by configuration.

The following time-based services are provided:

• [Tm\\_ResetTimer](#page-31-1)

• [Tm\\_GetTimeSpan](#page-32-1)

• [Tm\\_ShiftTimer](#page-33-1)

This specification specifies the functionality, API and the configuration of the AUTOSAR

The Time Service module is part of the Services Layer. The module provides services

**Figure 1.1: Architectural overview**

The Time Service module does not use and distribute all features of the GPT driver.

Several types of - so called "Time Service Predef Timers" - are available, if supported

Each Predef Timer has a predefined tick duration (physical time unit) and a predefined number of bits (physical range, width). By this, compatibility of time-based functionality

The Time Service Predef Timers are based on so-called "GPT Predef Timers", which

7 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

is ensured for all platforms which support the required Predef Timers.

are free running hardware timers, provided by the GPT driver [\[1\]](#page-10-3).

• [Tm\\_SyncTimer](#page-34-1)

• Tasks

• OS hooks

<span id="page-7-0"></span>**1.1 Use cases**

• Tasks

• Functions

• Pieces of software

of the Operating System.

Time stamps can be generated.

<span id="page-7-2"></span>**1.1.2 time-based state machine**

behavior, due to polling of time information.

<span id="page-7-1"></span>**1.1.1 Time measurement**

• [Tm\\_BusyWait1us](#page-35-3)

The time services can be used in:

• Cat2 interrupt service routines

measured, even run time and cycle time of:

• Cat2 interrupt service routines

• Initialization phase (after a call to [Tm\\_Init](#page-30-3))

All services are called by user (polling mode). Notifications are not supported.

For implementation of the Time Service module no interrupts are needed.

By using the Time Service module, execution time and cycle time of code can be

Services of the Time Service module may be used to measure CPU load and task load, because the services may be called in the PreTaskHook (and PostTaskHook)

"Time base state machine" means: State transitions depending on timing. By using the Time Service module, time-based state machines can be implemented, which are nearly independently from the cycle time of the calling task. The user software has to ensure that the cycle time of the task is short enough relating to the desired timing

8 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-8-0"></span>**1.1.3 Timeout supervision and busy waiting**

to implement timeout supervision or busy waiting.

• Access time to memory (bus width, wait states, ...)

• Compiler version, compiler options, compiler optimizations

• Interruption by Interrupt Service Routines

implemented in such a way are dependent on:

• CPU speed

• Pipeline effects

• Cache effects

By using the Time Service module, errors and ambiguous behavior may be prevented in software modules by applying Predef Timers instead of "loops" or "nop instructions"

Using "loops" or "nop instructions" is a poor and critical design, because time intervals

9 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-9-0"></span>**2 Acronyms, abbreviations and terms**

official [\[2,](#page-10-4) AUTOSAR glossary].

**Acronym / Abbreviation: Description:** nop No Operation

**Term: Description:**

Only a few acronyms and abbreviations are listed here which are helpful to understand this document or which have a local scope. Further information can be found in the

**Table 2.1: Acronyms and abbreviations**

GPT Predef Timer A GPT Predef Timer is a free running up counter provided by the GPT driver [\[1\]](#page-10-3).

Time Service Predef Timer A Time Service Predef Timer is a free running up counter with predefined

Timer instance A timer instance is a configured object (of a Time Service Predef Timer) and is

Reference time The reference time is a time value stored for each timer instance. It represents the "start" time of the timer instance. **Table 2.2: Terms**

10 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

are completely independently of each other.

the PreDef Timers.

Timer has predefined physical time unit and range.

Which GPT Predef Timer(s) are available depends on hardware (clock, hardware timers, prescaler, width of timer register, ...) and configuration. A GPT Predef

physical time unit and range. The hardware timer functionality is based on the corresponding GPT Predef Timer. The user uses timer instances to interact with

used as handle in APIs. The user can configure any number of instances, they

The terms defined in the table below have a local scope within this document.

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_CP\_SWS\_GPTDriver

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-5"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-3"></span>[1] Specification of GPT Driver

<span id="page-10-2"></span>**3.2 Related specification**

General], which is also valid for Tm.

quired specification for Tm.

<span id="page-10-4"></span>[2] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-10-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-11-0"></span>**4 Constraints and assumptions**

The Time Service module is using hardware timers which may be impacted when the ECU is in SLEEP mode. This means that it depends on the hardware if a timer still counts in such a situation or if it stops while the ECU is in SLEEP. As the Time Service module itself cannot detect this it is assumed that the users of the module are aware of such situations. As a consequence it is assumed that users don't measure time across

The functionality of the Time Service module is based on hardware timers (GPT Predef Timers) provided by the GPT Driver [\[1\]](#page-10-3). Which GPT Predef Timer(s) can be enabled depends on clock and available timer hardware (prescaler, width of timer register). It is recommended to enable all GPT Predef Timers to ensure compatibility of time-based

12 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

SLEEP periods and that they reset the Time Service timers after a SLEEP.

**Functionality is based on HW timers which are not perhaps available**

<span id="page-11-1"></span>**4.1 Assumptions**

<span id="page-11-2"></span>**4.2 Limitations**

functionality for all platforms.

No restrictions.

<span id="page-11-3"></span>**4.3 Applicability to car domains**

<span id="page-12-0"></span>**5 Dependencies to other modules**

This section describes the relations to other modules.

**GPT:**

driver].

The Time Service module has dependencies to the following other AUTOSAR modules:

The functionality of the Time Service module is based on so called "GPT Predef Timers". A GPT Predef Timer is a free running up counter provided by the [\[1,](#page-10-3) GPT

13 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[\[SWS\\_Tm\\_91000\]](#page-29-4) [\[SWS\\_Tm\\_91001\]](#page-30-4)

[\[SWS\\_Tm\\_00008\]](#page-31-2) [\[SWS\\_Tm\\_00012\]](#page-32-2) [\[SWS\\_Tm\\_00016\]](#page-33-2) [\[SWS\\_Tm\\_00018\]](#page-33-3) [\[SWS\\_Tm\\_00021\]](#page-34-3) [\[SWS\\_Tm\\_00037\]](#page-31-3) [\[SWS\\_Tm\\_00068\]](#page-19-2) [\[SWS\\_Tm\\_00077\]](#page-34-4)

[\[SWS\\_Tm\\_00008\]](#page-31-2) [\[SWS\\_Tm\\_00012\]](#page-32-2) [\[SWS\\_Tm\\_00066\]](#page-35-4) [\[SWS\\_Tm\\_91002\]](#page-31-4)

[\[SWS\\_Tm\\_00068\]](#page-19-2) [\[SWS\\_Tm\\_00082\]](#page-32-3)

[\[SWS\\_Tm\\_91002\]](#page-31-4) [\[SWS\\_Tm\\_91003\]](#page-32-4) [\[SWS\\_Tm\\_91004\]](#page-33-4) [\[SWS\\_Tm\\_91005\]](#page-34-5)

[\[SWS\\_Tm\\_00001\]](#page-16-2) [\[SWS\\_Tm\\_00057\]](#page-36-4)

[\[SWS\\_Tm\\_00006\]](#page-20-2) [\[SWS\\_Tm\\_00063\]](#page-27-4)

[\[SWS\\_Tm\\_00082\]](#page-32-3)

[\[SWS\\_Tm\\_91001\]](#page-30-4)

[\[SWS\\_Tm\\_00031\]](#page-29-5)

[\[SWS\\_Tm\\_91001\]](#page-30-4)

[\[SWS\\_Tm\\_91003\]](#page-32-4)

[\[SWS\\_Tm\\_91001\]](#page-30-4)

[\[SWS\\_Tm\\_91001\]](#page-30-4)

[\[SWS\\_Tm\\_00036\]](#page-30-5)

[\[SWS\\_Tm\\_91001\]](#page-30-4)

[\[SWS\\_Tm\\_91006\]](#page-35-5)

[\[SWS\\_Tm\\_91002\]](#page-31-4)

<span id="page-13-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

<span id="page-13-17"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Tm\\_00020\]](#page-34-2)

Modules shall check passed API

<span id="page-13-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Tm\\_00030\]](#page-27-3)

constants shall be placed and organized in a standard type header

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

configuration and conditions for

function to read out the version information of a dedicated module

configuration structure as single

<span id="page-13-6"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Tm\\_00064\]](#page-28-2)

be supported by the Time Service

used as time base for the Predef Timers of the Time Service module

provide a synchronous service to

5

14 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

reset a timer instance

detecting an error

implementation

post-build configuration

parameters for validity

<span id="page-13-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-9"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-13-7"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-13-12"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-13-16"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-13-2"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-13-10"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-13-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-13-14"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-13-13"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-13-15"></span>**[SRS\_Tm\_00001]** Different types of Predef Timers shall

module

<span id="page-13-1"></span>**[SRS\_Tm\_00002]** The GPT Predef Timers shall be

<span id="page-13-4"></span>**[SRS\_Tm\_00004]** The Time Service module shall

<span id="page-13-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

document.

The following tables reference the requirements specified in AUTOSAR SRS documents and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this

[\[SWS\\_Tm\\_00009\]](#page-20-3) [\[SWS\\_Tm\\_00010\]](#page-20-4) [\[SWS\\_Tm\\_00063\]](#page-27-4) [\[SWS\\_Tm\\_00065\]](#page-32-5) [\[SWS\\_Tm\\_00069\]](#page-20-5) [\[SWS\\_Tm\\_91003\]](#page-32-4)

[\[SWS\\_Tm\\_00013\]](#page-21-3) [\[SWS\\_Tm\\_00014\]](#page-21-4) [\[SWS\\_Tm\\_00063\]](#page-27-4) [\[SWS\\_Tm\\_91004\]](#page-33-4) [\[SWS\\_Tm\\_CONSTR\\_00002\]](#page-19-3)

[\[SWS\\_Tm\\_00019\]](#page-21-5) [\[SWS\\_Tm\\_00063\]](#page-27-4)

[\[SWS\\_Tm\\_00022\]](#page-22-1) [\[SWS\\_Tm\\_00023\]](#page-22-2) [\[SWS\\_Tm\\_00024\]](#page-22-3) [\[SWS\\_Tm\\_00070\]](#page-22-4)

[\[SWS\\_Tm\\_91005\]](#page-34-5)

[\[SWS\\_Tm\\_91006\]](#page-35-5)

4

**Table 6.1: Requirements Tracing**

15 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**Requirement Description Satisfied by**

provide a synchronous service to get

provide a synchronous service to shift the reference time of a timer instance

provide a synchronous service to synchronize two timer instances

provide a synchronous service with tick duration 1µs to perform busy

<span id="page-14-1"></span>**[SRS\_Tm\_00005]** The Time Service module shall

<span id="page-14-0"></span>**[SRS\_Tm\_00006]** The Time Service module shall

<span id="page-14-2"></span>**[SRS\_Tm\_00007]** The Time Service module shall

<span id="page-14-3"></span>**[SRS\_Tm\_00008]** The Time Service module shall

the time span

waiting by polling

Number of bits Maximum time

4294967295 32 bit 71 minutes

span (circa values)

<span id="page-15-0"></span>**7 Functional specification**

This functionality of the Time Service module is based on so called "GPT Predef

A Time Service Predef Timer is based on the corresponding GPT Predef Timer. The Time Service module assumes that the GPT is configured in a way suitable for the

TM\_PREDEF\_TIMER\_1US\_16BIT 65535 16 bit 65 ms TM\_PREDEF\_TIMER\_1US\_24BIT 16777215 24 bit 16 s

TM\_PREDEF\_TIMER\_100US\_32BIT 100 µs 4294967295 32 bit 4.9 days

**Table 7.1: Characteristics of Time Service Predef Timers**

Users of Time Service require a timer instance to access the functionality offered in Time Service module. A timer instance has to be configured (via [TmPreDefTimerIn-](#page-42-1)

The Time Service module offers a set of API services which are available to its users.

Additionally the service [Tm\\_BusyWait1us](#page-35-3) is available for short waiting times.

16 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

1 µs

value

<span id="page-15-1"></span>**7.1 TM Predef Timers**

Timers", see [\[1,](#page-10-3) SWS GPTDriver].

<span id="page-15-3"></span>**7.1.2 Time Service Predef Timers**

The following resolutions are available:

TM\_PREDEF\_TIMER\_1US\_32BIT

[stance](#page-42-1)) before it can be used.

• [Tm\\_ResetTimer](#page-31-1)

• [Tm\\_GetTimeSpan](#page-32-1)

• [Tm\\_ShiftTimer](#page-33-1)

• [Tm\\_SyncTimer](#page-34-1)

Type of Time Service Predef Timer Tick duration Maximum tick

The following services are offered for timer instances:

<span id="page-15-2"></span>**7.1.1 Background**

Time Service.

<span id="page-16-2"></span>**[SWS\_Tm\_00001]**

*Upstream requirements:* [SRS\\_Tm\\_00002](#page-13-1)

for the desired timer instance.c

for users of [Tm\\_BusyWait1us](#page-35-3)

function, see [\[SWS\\_Tm\\_00010\]](#page-20-4).

<span id="page-16-0"></span>**7.1.3 Timing aspects to consider**

<span id="page-16-1"></span>**7.1.3.1 Maximal measurable time span**

dThe Time Service module shall use the GPT driver service Gpt\_GetPredefTimer-Value with the related resolution and width of the timers to get the current time value

This chapter contains several aspects of the provided Time Service functionality which has to be considered on user software level. Chapter [7.1.4.6](#page-22-0) contains additional hints

The measurable time span is restricted to the maximum value of the corresponding GPT Predef Timer. A wrap-around of a timer is handled by the [Tm\\_GetTimeSpan](#page-32-1)

The diagram "Free running up counter" below shows the general behavior of a free running up counter provided by the GPT driver [\[1\]](#page-10-3). The services [Tm\\_ResetTimer](#page-31-1) and

**Figure 7.1: Free running up counter**

By calling [Tm\\_ResetTimer](#page-31-1) the current time of the related GPT Predef Timer is stored

17 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

as a reference time in the timer instance. For details see chapter [7.1.4.1.](#page-20-0)

[Tm\\_GetTimeSpan](#page-32-1) are used to measure three time spans, as example.

By calling [Tm\\_GetTimeSpan](#page-32-1) the time difference between the current time and the

it is not possible to calculate the correct time span, because the maximum time span is exceeded. It is not possible for the Time Service module to detect such an exceeding. This is not a fault of this specification, it's a logical consequence caused by the technical principle. See also "Unintentional behavior of [Tm\\_BusyWait1us](#page-35-3) services" in chapter

To ensure correct behavior under every possible circumstance, the user of the [Tm\\_-](#page-32-1)

• whether an interrupt or resource lock is necessary on user software level

The theory of quantization error has to be considered at using/interpretation of the

Real time minimum Real time maximum Comment

The value delivered by a [Tm\\_GetTimeSpan](#page-32-1) function has an accuracy of +/- 1 tick.

1 µs nearly 0 µs nearly 2 µs See

18 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

3400 µs nearly 3399 µs nearly 3401 µs 56 100µs nearly 5500 µs nearly 5700 µs

reference time is calculated and delivered. For details see chapter [7.1.4.2.](#page-20-1)

For:

For:

[7.1.4.6.](#page-22-0)

For example:

Value delivered by [Tm\\_GetTimeSpan](#page-32-1)

Value Tick

duration

function

• [Tm\\_GetTimeSpan](#page-32-1)<sup>1</sup>

• [Tm\\_GetTimeSpan](#page-32-1)<sup>2</sup>

• [Tm\\_GetTimeSpan](#page-32-1)<sup>3</sup>

the time span will be calculated correctly.

[GetTimeSpan](#page-32-1) service has to check:

<span id="page-17-0"></span>**7.1.3.2 Time quantization error**

• the task scheduling

• which Predef Timer is required/sufficient

values delivered by the [Tm\\_GetTimeSpan](#page-32-1) function.

• whether the user software is tolerant of such problems

AUTOSAR CP R24-11

figure [7.2](#page-18-0)

<sup>1</sup> and <sup>2</sup>

) deliver the

<span id="page-18-0"></span>**Figure 7.2: Time quantization example diagram**

Depending on points in time the calls of [Tm\\_ResetTimer](#page-31-1) and [Tm\\_GetTimeSpan](#page-32-1) oc-

n+1 ticks must be observed by user software to ensure that an interval of at least n

19 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

For busy waiting please use the [Tm\\_BusyWait1us](#page-35-3) service, see chapter [7.1.4.5.](#page-21-2)

In the example diagram above both calls of [Tm\\_GetTimeSpan](#page-32-1) (

cur, the real time span can be in a range nearly 0µs to nearly 2µs.

If a [Tm\\_GetTimeSpan](#page-32-1) function is used to check a minimum time, e.g. for:

value 1, this means 1µs.

• Timeout supervision

ticks has passed, see also [\[SWS\\_Tm\\_00024\]](#page-22-3).

• Busy waiting

<span id="page-19-0"></span>**7.1.3.3 Execution times of services / measurement of short time spans**

to the time spans to be measured.

• Implementation

SWS GPT Driver]

development error [TM\\_E\\_STATE](#page-27-5).c

timer value shall always be 0.

*Upstream requirements:* [SRS\\_Tm\\_00006](#page-14-0)

• CPU speed

<span id="page-19-1"></span>**7.1.4 API Services**

timer instance.

The execution times are dependent on:

If short time spans shall be measured on user software level, the execution times of the Tm services and the underlying GPT driver services shall be short enough related

• Realization of related GPT Predef Timer, see chapter GPT Predef Timer in [\[1,](#page-10-3)

The user has to check whether the execution times are sufficient for his use case.

The [Tm\\_GetTimeSpan](#page-32-1), [Tm\\_ShiftTimer](#page-33-1) and [Tm\\_SyncTimer](#page-34-1) services require timer instance(s) as input. It is assumed that these timer instance(s) do have a valid reference time. This means there was a previous call to [Tm\\_ResetTimer](#page-31-1) which used the

dIf development error detection for the Time Service module is enabled: If a timer instance provided by the user in a call to [Tm\\_GetTimeSpan](#page-32-1), [Tm\\_ShiftTimer](#page-33-1) or [Tm\\_SyncTimer](#page-34-1) does not contain a reference time the called function shall raise the

The [Tm\\_GetTimeSpan](#page-32-1) and the [Tm\\_ShiftTimer](#page-33-1) services provide or require a timer value. For both services the type of the timer value is fixed to a 32 bit type (uint32). If predef timers are used with a smaller width (16bit or 24bit), the "unused" part of the

Example: If a timer instance is using a 16bit pre def timer then values of the timer are

dWhen [Tm\\_ShiftTimer](#page-33-1) is called with a timer instance using a 16bit (or 24bit) the Time Service module assumes that the value of the parameter TimeValue is in the

20 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-19-2"></span>**[SWS\_Tm\_00068] Development error when refernce time is missing**

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-2) [SRS\\_BSW\\_00323](#page-13-3)

always in the range of 0x00000000 and 0x0000FFFF.

range of 0x0000 to 0xFFFF (or 0x000000 to 0xFFFFFF).c

<span id="page-19-3"></span>**[SWS\_Tm\_CONSTR\_00002] Assumption on provided timer value**

<span id="page-20-5"></span>**[SWS\_Tm\_00069] Range of timer values**

dFor timer instance using a 16bit (or 24bit) the [Tm\\_GetTimeSpan](#page-32-1) will always return a timer value between 0x00000000 and 0x0000FFFF (or 0x00000000 and

The service [Tm\\_ResetTimer](#page-31-1) resets a timer instance from user point of view.

dThe [Tm\\_ResetTimer](#page-31-1) function shall reset the provided timer instance. This means, the reference time of the timer instance shall be set to the current time of the related

The service [Tm\\_GetTimeSpan](#page-32-1) returns the current timer value of the timer instance.

dThe [Tm\\_GetTimeSpan](#page-32-1) function shall calculate and deliver the time difference be-

Note: The restriction of maximal measurable time span has to be considered on user

Note: Because the [Tm\\_GetTimeSpan](#page-32-1) function deliver time differences as integer values, the theory of quantization error has to be considered on user software level at

dThe [Tm\\_GetTimeSpan](#page-32-1) function shall perform proper wrap-around handling at subtraction (current time - reference time), if value of current time is less than value of

21 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

tween the current time and the reference time of the timer instance.c

using/interpretation of the values, see chapter [7.1.3.2.](#page-17-0)

*Upstream requirements:* [SRS\\_Tm\\_00005](#page-14-1)

*Upstream requirements:* [SRS\\_Tm\\_00004](#page-13-4)

<span id="page-20-1"></span>**7.1.4.2 Service GetTimeSpan**

*Upstream requirements:* [SRS\\_Tm\\_00005](#page-14-1)

software level, see chapter [7.1.3.1.](#page-16-1)

*Upstream requirements:* [SRS\\_Tm\\_00005](#page-14-1)

<span id="page-20-0"></span>**7.1.4.1 Service ResetTimer**

0x00FFFFFF).c

<span id="page-20-2"></span>**[SWS\_Tm\_00006]**

GPT Predef Timer.c

<span id="page-20-3"></span>**[SWS\_Tm\_00009]**

<span id="page-20-4"></span>**[SWS\_Tm\_00010]**

reference time.c

<span id="page-21-0"></span>**7.1.4.3 Service ShiftTimer**

*Upstream requirements:* [SRS\\_Tm\\_00006](#page-14-0)

*Upstream requirements:* [SRS\\_Tm\\_00006](#page-14-0)

*Upstream requirements:* [SRS\\_Tm\\_00007](#page-14-2)

• minimum waiting time is not guaranteed

quantization error, see chapter [7.1.3.2.](#page-17-0)

<span id="page-21-1"></span>**7.1.4.4 Service SyncTimer**

dThe [Tm\\_ShiftTimer](#page-33-1) function shall shift the reference time of the timer instance. This means, the provided timer value shall be added to the reference time of the timer

dThe [Tm\\_ShiftTimer](#page-33-1) function shall perform proper wrap-around handling at adding (reference time + TimeValue), if the sum is greater than the maximum value of the

dThe [Tm\\_SyncTimer](#page-34-1) function shall synchronize two timer instances. This means, the reference time of the destination timer instance shall be set to the reference time of the

The service [Tm\\_BusyWait1us](#page-35-3) performs busy waiting (active waiting) by polling with a guaranteed minimum waiting time. The [Tm\\_BusyWait1us](#page-35-3) service should be used instead of own implementations on user software level to avoid risks of bad implemen-

• "loops" or "nop instructions" are used instead of hardware timers, see chapter

Note: The specification of the [Tm\\_BusyWait1us](#page-35-3) function considers the theory of

22 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-21-3"></span>**[SWS\_Tm\_00013]**

<span id="page-21-4"></span>**[SWS\_Tm\_00014]**

<span id="page-21-5"></span>**[SWS\_Tm\_00019]**

source timer instance.c

<span id="page-21-2"></span>**7.1.4.5 Service BusyWait**

instance.c

timer.c

tations.

Risks may be:

[1.1](#page-7-0)

Note: Because the [Tm\\_BusyWait1us](#page-35-3) service is based on polling, the user of the [Tm\\_-](#page-35-3) [BusyWait1us](#page-35-3) service is responsible for avoiding unintentional behavior, see chapter

The service is available with tick duration of 1µs. The waiting time is restricted to 8 bits

dThe [Tm\\_BusyWait1us](#page-35-3) function shall perform busy waiting for the minimum time

dThe [Tm\\_BusyWait1us](#page-35-3) function shall not disable the interrupts. This means the real

dThe [Tm\\_BusyWait1us](#page-35-3) function shall guarantee the minimum waiting. This means, n+1 ticks must be observed to ensure that an interval of at least n ticks have passed.c

dThe [Tm\\_BusyWait1us](#page-35-3) function shall always use a PreDef Timer with 1µs resolution

Because the [Tm\\_BusyWait1us](#page-35-3) service is based on polling, the user of [Tm\\_Busy-](#page-35-3)

Unintentional behavior can occur when an ongoing call of [Tm\\_BusyWait1us](#page-35-3) is pre-

1. A Task A calls [Tm\\_BusyWait1us](#page-35-3) with waiting time of 10µs. The function reads

23 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

2. After 2µs the scheduler preempts Task A, and another Task is executed.

(255µs) to prevent long time blocking of code execution.

waiting time may be greater than the desired waiting time.c

*Upstream requirements:* [SRS\\_Tm\\_00008](#page-14-3)

*Upstream requirements:* [SRS\\_Tm\\_00008](#page-14-3)

*Upstream requirements:* [SRS\\_Tm\\_00008](#page-14-3)

*Upstream requirements:* [SRS\\_Tm\\_00008](#page-14-3)

<span id="page-22-4"></span>**[SWS\_Tm\_00070] Resolution of busy waiting**

<span id="page-22-0"></span>**7.1.4.6 Unintentional behavior of BusyWait services**

This chapter has to be considered on user software level.

empted or interrupted. Here is a possible scenario:

[Wait1us](#page-35-3) service is responsible for avoiding unintentional behavior.

the current value of the timer. The current value is 0.

passed by the parameter [WaitingTimeMin](#page-35-6).c

[7.1.4.6.](#page-22-0)

<span id="page-22-1"></span>**[SWS\_Tm\_00022]**

<span id="page-22-2"></span>**[SWS\_Tm\_00023]**

<span id="page-22-3"></span>**[SWS\_Tm\_00024]**

and 32bit width.c

3. Task A stays preempted for a long time. In the meantime the timer wraps around

4. Shortly afterwards Task A continues. The next value which is read in the function

5. For [Tm\\_BusyWait1us](#page-35-3) it looks like that just 1µs has passed. So it still loops until

The waiting time in the above example is in the end extremely long. By using the service [Tm\\_BusyWait1us](#page-35-3) a problem as described above can only occur, if a task which calls the busy wait function is preempted for more than 71 minutes. See also

To ensure correct behavior under every possible circumstance, the user of the [Tm\\_-](#page-35-3)

• whether an interrupt or resource lock is necessary on user software level

The Time Service module requires that timer instances are configured before they can be used. See [TmPreDefTimerInstance](#page-42-1) for details. For each timer instance the type of the underlying timer has to be provided (see [TmPreDefTimerType](#page-43-0)). Additionally it has to be specified if the timer instance is used on application level (access via ports)

There is a restriction regarding the availability of port(s) and timer types: For ports only

<span id="page-23-2"></span>**[SWS\_Tm\_CONSTR\_00001] Service interface always use 32bit wide 1us resolution** dThe Time Service module only support ports for configured timer instances of

<span id="page-23-1"></span>**[SWS\_Tm\_00071] Configuration check** dIf a configuration contains a [TmPreDef-](#page-42-1)[TimerInstance](#page-42-1) where the [TmTimerUser](#page-43-1) equals PORT and the [TmPreDefTimer-](#page-43-0)[Type](#page-43-0) is not equal TM\_PREDEF\_TIMER\_1US\_32BIT then the generator tool of the

24 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

or just from other modules via its C-API. This can be specified in [TmTimerUser](#page-43-1).

PreDef Timers of type TM\_PREDEF\_TIMER\_1US\_32BIT are allowed.

• whether the user software is tolerant of such problems

and the value is again 0

[Tm\\_BusyWait1us](#page-35-3) is 3

the timer reaches 10.

[BusyWait1us](#page-35-3) service has to check:

<span id="page-23-0"></span>**7.1.5 Configuration of Predef Timers**

type TM\_PREDEF\_TIMER\_1US\_32BIT.c

Time Service module shall report an error.c

• the task scheduling

[\[SWS\\_Tm\\_00070\]](#page-22-4).

<span id="page-24-0"></span>**7.1.6 Sample code of use cases**

scribed in chapter [1.1.](#page-7-0)

Sample code: #include "Os.h" #include "Tm.h"

 } 

}

ISR(Isr1) {

/\* Code \*/

/\* Code \*/

Sample code: #include "Os.h" #include "Tm.h"

 #define MY\_INIT 0 #define MY\_WAIT1 1 #define MY\_WAIT2 2

TASK(Task100ms) {

RunTimeIsr1us);

RunTimeTask100us); (void)TerminateTask();

<span id="page-24-2"></span>**7.1.6.2 time-based state machine**

<span id="page-24-1"></span>**7.1.6.1 Time measurement**

Sometimes execution time of code shall be measured.

instance with a 1us resolution \*/

timer instance with a 1us resolution \*/

uint32 RunTimeIsr1us; /\* Gross runtime of Isr1 \*/

uint32 RunTimeTask100us; /\* Gross runtime of Task100ms \*/

(void)Tm\_ResetTimer(TmConf\_TmPreDefTimerInstance\_TimerIsr1);

(void)Tm\_GetTimeSpan(TmConf\_TmPreDefTimerInstance\_TimerIsr1, &

(void)Tm\_ResetTimer(TmConf\_TmPreDefTimerInstance\_TimerTask100us);

tionality nearly independently from the cycle time of the calling task.

(void)Tm\_GetTimeSpan(TmConf\_TmPreDefTimerInstance\_TimerTask100us, &

By implementing a time-based state machine it is possible to realize time-based func-

25 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

This chapter contains example code of use cases in addition to the use cases de-

/\* TmConf\_TmPreDefTimerInstance\_TimerIsr1 = Name of the configured timer

/\* TmConf\_TmPreDefTimerInstance\_TimerTask100us = Name of the configured

/\* TmConf\_TmPreDefTimerInstance\_Timer = Name of configured timer instance.

(void)Tm\_GetTimeSpan(TmConf\_TmPreDefTimerInstance\_Timer, &Time\_us);

Tm\_ShiftTimer(TmConf\_TmPreDefTimerInstance\_Timer, WaitingTime1\_us);

(void)Tm\_GetTimeSpan(TmConf\_TmPreDefTimerInstance\_Timer, &Time\_us);

Tm\_ShiftTimer(TmConf\_TmPreDefTimerInstance\_Timer, WaitingTime2\_us);

In case of hardware accessing MCAL driver, sometimes it is necessary that a hardware

/\* TmConf\_TmPreDefTimerInstance\_Timer1 = Name of configured timer instance

26 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

\*/

TASK(Task5ms) {

 switch (State) { case MY\_INIT: {

break;

}

 } break;

 } break;

 } }

}

}

State = MY\_WAIT1;

/\* Action ... \*/

State = MY\_WAIT2;

 case MY\_WAIT1: { uint32 Time\_us;

 case MY\_WAIT2: { uint32 Time\_us;

/\* Action ... \*/

State = MY\_WAIT1;

(void)TerminateTask();

Sample code:

#include "Tm.h"

\*/

#include "Register.h"

 uint16 StatusRegisterBit0; uint32 TimeElapsed\_us;

<span id="page-25-0"></span>**7.1.6.3 Timeout supervision**

reaction is expected within certain but short time frame.

uint8\_least State = MY\_INIT;

 uint32 WaitingTime1\_us = 500000u; /\* 500ms \*/ uint32 WaitingTime2\_us = 250000u; /\* 250ms \*/

if (Time\_us >= WaitingTime1\_us) {

if (Time\_us >= WaitingTime2\_us) {

(void)Tm\_ResetTimer(TmConf\_TmPreDefTimerInstance\_Timer);

}

}

}

 } }

}

do {

void SampleFunction(void) {

TimeElapsed\_us);

<span id="page-26-0"></span>**7.1.6.4 Busy waiting**

Sample code: #include "Tm.h"

OpMode) { /\* Code \*/

switch(OpMode) {

 /\* Code \*/ break;

/\* Code \*/

 /\* Code \*/ break;

 /\* Code \*/ break;

/\* Code \*/

but short time frame shall elapse.

case CANIF\_TRCV\_MODE\_NORMAL: {

case CANIF\_TRCV\_MODE\_SLEEP: {

(void)Tm\_BusyWait1us(50);

case CANIF\_TRCV\_MODE\_STANDBY: {

SetPinEnableHigh();

SetPinEnableLow();

<span id="page-26-1"></span>**7.2 Version check**

(void)Tm\_ResetTimer(TmConf\_TmPreDefTimerInstance\_Timer1);

&& (TimeElapsed\_us <= 40) /\* Timeout 40us \*/);

(void)Tm\_GetTimeSpan(TmConf\_TmPreDefTimerInstance\_Timer1, &

} while ( (StatusRegisterBit0 != 0x0001u) /\* Wait until bit 0 is set\*/

In case of hardware accessing MCAL driver, sometimes it is necessary that a certain

Std\_ReturnType CanTrcv\_SetOpMode(uint8 Transceiver, CanIf\_TrcvModeType

/\* Busy waiting: 50us (for TJA1054: at least 50us) \*/

Please refer to chapter "Version Check" in [\[3,](#page-10-5) SWS BSW General].

27 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

StatusRegisterBit0 = HW\_STATUS\_REG & 0x0001u;

<span id="page-27-0"></span>**7.3 Error classification**

<span id="page-27-1"></span>**7.3.1 Development Errors**

API parameter checking: incompatible timer

A provided timer instance was not initialized via

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-13-5)

be compatible to the errors listed.c

instances for Tm\_SyncTimer

<span id="page-27-3"></span>**[SWS\_Tm\_00030]**

<span id="page-27-2"></span>**7.3.2 Runtime Errors**

Tm\_ResetTimer

c

c

*Upstream requirements:* [SRS\\_Tm\\_00004,](#page-13-4) [SRS\\_Tm\\_00005,](#page-14-1) [SRS\\_Tm\\_00006,](#page-14-0) [SRS\\_Tm\\_00007](#page-14-2)

*Type of error Related error code Error value* API parameter checking: invalid pointer TM\_E\_PARAM\_POINTER 0x01 API parameter checking: invalid value TM\_E\_PARAM\_VALUE 0x02

dAdditional errors that are detected because of specific implementation shall be added in the specific implementation specification. The classification and enumeration shall

*Type of error Related error code Error value* Access to underlying hardware timer failed TM\_E\_HARDWARE\_TIMER 0x03

28 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-27-9"></span><span id="page-27-8"></span><span id="page-27-7"></span>TM\_E\_PARAM\_SYNC 0x03

<span id="page-27-6"></span><span id="page-27-5"></span>TM\_E\_STATE 0x04

<span id="page-27-10"></span>**[SWS\_Tm\_00028] Definiton of development errors in module Tm** d

**[SWS\_Tm\_00067] Definiton of runtime errors in module Tm** d

dWhen an error occurs the corresponding Time Service function shall return without any action, unless it is specified for the specific function differently/more in detail.c

<span id="page-27-4"></span>**[SWS\_Tm\_00063]**

<span id="page-28-2"></span>**[SWS\_Tm\_00064]**

[E\\_HARDWARE\\_TIMER](#page-27-6).c

<span id="page-28-0"></span>**7.3.3 Production Errors**

<span id="page-28-1"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_BSW\\_00452](#page-13-6)

No production errors are defined for the Time Service module.

dIf the underlying GPT driver service returns E\_NOT\_OK, the functions [Tm\\_Reset-](#page-31-1)[Timer](#page-31-1), [Tm\\_GetTimeSpan](#page-32-1) and [Tm\\_BusyWait1us](#page-35-3) shall raise the runtime error [TM\\_-](#page-27-6)

29 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-29-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-13-7)

*Module Header File Imported Type* Gpt Gpt.h Gpt\_PredefTimerType Std Std\_Types.h Std\_ReturnType

<span id="page-29-4"></span>**[SWS\_Tm\_91000] Definition of datatype Tm\_ConfigType**

<span id="page-29-6"></span>implementation specific *Type* –

In this chapter all types included from the following modules are listed:

<span id="page-29-5"></span>**[SWS\_Tm\_00031] Definition of imported datatypes of module Tm**

Std\_Types.h Std\_VersionInfoType

*Comment* The contents of the initialization data structure are implementation

specific

30 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

*Description* This type contains the implementation-specific configuration structure.

<span id="page-29-1"></span>**8.1 Imported types**

<span id="page-29-2"></span>**8.2 Type Definitions**

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-13-8)

*Name* Tm\_ConfigType *Kind* Structure

*Available via* Tm.h

<span id="page-29-3"></span>**8.2.1 Tm\_ConfigType**

d

c

d

c

*Elements*

<span id="page-30-0"></span>**8.3 Function definitions**

*Service Name* Tm\_Init

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Tm.h

<span id="page-30-2"></span>**8.3.2 Tm\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-13-14)

*Syntax* void Tm\_GetVersionInfo (

)

*Description* Returns the version information of this module.

*Service Name* Tm\_GetVersionInfo

*Service ID [hex]* 0x1

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Tm\_Init (

)

are used.

<span id="page-30-4"></span>**[SWS\_Tm\_91001] Definition of API function Tm\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-13-9) [SRS\\_BSW\\_00404,](#page-13-10) [SRS\\_BSW\\_00405,](#page-13-11) [SRS\\_BSW\\_-](#page-13-8) [00101,](#page-13-8) [SRS\\_BSW\\_00358,](#page-13-12) [SRS\\_BSW\\_00414](#page-13-13)

<span id="page-30-3"></span>[const Tm\\_ConfigType\\*](#page-29-6) config

<span id="page-30-5"></span>**[SWS\_Tm\_00036] Definition of API function Tm\_GetVersionInfo**

<span id="page-30-6"></span>Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

5

31 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

*Parameters (in)* config Pointer to the Time Service module's configuration dat

*Description* This service initializes the Time Service module. Is shall be called before other functional APIs

<span id="page-30-1"></span>**8.3.1 Tm\_Init**

d

c

d

4

dIf development error detection for the Time Service module is enabled: If the parameter VersionInfoPtr is a null pointer, the function [Tm\\_GetVersionInfo](#page-30-6) shall raise the

E\_NOT\_OK. *Description* Reset a timer instance by setting the reference time to the current value of the related PreDef

dIf development error detection for the Time Service module is enabled: If the parameter timerId is not a valid timer instance, the [Tm\\_ResetTimer](#page-31-1) functions shall raise the

32 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

The underlying GPT driver service has returned E\_OK. E\_NOT\_OK: The underlying GPT driver service has not returned

<span id="page-31-4"></span>**[SWS\_Tm\_91002] Definition of API function Tm\_ResetTimer**

*Upstream requirements:* [SRS\\_Tm\\_00001,](#page-13-15) [SRS\\_Tm\\_00004,](#page-13-4) [SRS\\_BSW\\_00369](#page-13-16)

*Available via* Tm.h

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-3)

error [TM\\_E\\_PARAM\\_POINTER](#page-27-7).c

*Service Name* Tm\_ResetTimer

*Sync/Async* Synchronous

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Tm.h

<span id="page-31-2"></span>**[SWS\_Tm\_00008]**

*Syntax* Std\_ReturnType Tm\_ResetTimer (

*Reentrancy* Reentrant but not for the same timerId

*Return value* Std\_ReturnType E\_OK:

Timer.

development error [TM\\_E\\_PARAM\\_VALUE](#page-27-8).c

)

<span id="page-31-1"></span>uint32 timerId

*Parameters (in)* timerId A timer instance handle.

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-13-16) [SRS\\_BSW\\_00323](#page-13-3)

<span id="page-31-0"></span>**8.3.3 Tm\_ResetTimer**

<span id="page-31-3"></span>**[SWS\_Tm\_00037]**

c

d

c

E\_NOT\_OK: The underlying GPT driver service has not returned

<span id="page-32-0"></span>**8.3.4 Tm\_GetTimeSpan**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* Tm.h

<span id="page-32-2"></span>**[SWS\_Tm\_00012]**

<span id="page-32-5"></span>**[SWS\_Tm\_00065]**

"0".c

<span id="page-32-3"></span>**[SWS\_Tm\_00082] Unknown timer**

development error [TM\\_E\\_PARAM\\_VALUE](#page-27-8).c

development error [TM\\_E\\_PARAM\\_POINTER](#page-27-7).c

*Upstream requirements:* [SRS\\_Tm\\_00005](#page-14-1)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Tm\_GetTimeSpan

*Syntax* Std\_ReturnType Tm\_GetTimeSpan (

)

<span id="page-32-1"></span>uint32 timerId, uint32\* timeSpan

*Parameters (in)* timerId A timer instance handle.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-2) [SRS\\_BSW\\_00323](#page-13-3)

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-13-16) [SRS\\_BSW\\_00323](#page-13-3)

*Parameters (out)* timeSpan Pointer to location where the time will be stored.

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK.

E\_OK. *Description* Delivers the (relative) value of the time since the last reset (or shifting) of the timer instance.

dIf development error detection for the Time Service module is enabled: If the parameter timerId is not a valid timer instance, the [Tm\\_GetTimeSpan](#page-32-1) functions shall raise the

dIf development error detection for the Time Service module is enabled: If the pointer parameter (timeSpan) is a null pointer, the [Tm\\_GetTimeSpan](#page-32-1) functions shall raise the

dWhen [Tm\\_GetTimeSpan](#page-32-1) returns E\_NOT\_OK it shall set the value for the timeSpan to

33 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

d

c

<span id="page-32-4"></span>**[SWS\_Tm\_91003] Definition of API function Tm\_GetTimeSpan** *Upstream requirements:* [SRS\\_Tm\\_00001,](#page-13-15) [SRS\\_Tm\\_00005,](#page-14-1) [SRS\\_BSW\\_00369](#page-13-16)

<span id="page-33-0"></span>**8.3.5 Tm\_ShiftTimer**

*Service Name* Tm\_ShiftTimer

*Sync/Async* Synchronous

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Tm.h

error [TM\\_E\\_PARAM\\_VALUE](#page-27-8).c

<span id="page-33-3"></span>**[SWS\_Tm\_00018]**

<span id="page-33-2"></span>**[SWS\_Tm\_00016]**

performed.

*Syntax* void Tm\_ShiftTimer (

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-3)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-3)

)

d

c

<span id="page-33-4"></span>**[SWS\_Tm\_91004] Definition of API function Tm\_ShiftTimer**

<span id="page-33-1"></span>uint32 timerId, uint32 timeValue

*Parameters (in)* timerId A timer instance handle.

timeValue Time value in in units (e.g. µs), the reference time has to be

shifted.

dIf development error detection for the Time Service module is enabled: If the timerId is not a valid timer instance, the [Tm\\_ShiftTimer](#page-33-1) functions shall raise the development

dIf development error detection for the Time Service module is enabled: If the value of the parameter timeValue is greater than the maximum allowed of the base GPT predef timer (0xFFFFFF for 24bit timers and 0xFFFF for 16bit timers), the [Tm\\_ShiftTimer](#page-33-1)

Note: A shift by "0" is considered a valid request although no real adjustments are

34 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

functions shall raise the development error [TM\\_E\\_PARAM\\_VALUE](#page-27-8).c

*Upstream requirements:* [SRS\\_Tm\\_00001,](#page-13-15) [SRS\\_Tm\\_00006](#page-14-0)

*Reentrancy* Reentrant but not for the same timer instance

*Description* Shifts the reference time of the timer instance.

<span id="page-34-0"></span>**8.3.6 Tm\_SyncTimer**

*Service Name* Tm\_SyncTimer

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Tm.h

error [TM\\_E\\_PARAM\\_VALUE](#page-27-8).c

<span id="page-34-3"></span>**[SWS\_Tm\_00021]**

<span id="page-34-2"></span>**[SWS\_Tm\_00020]**

calls are different.c

*Sync/Async* Synchronous

*Syntax* void Tm\_SyncTimer (

)

*Description* Synchronizes two timer instances.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-3)

<span id="page-34-4"></span>**[SWS\_Tm\_00077] Resolution mismatch** *Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-3)

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-13-17)

shall raise the development error [TM\\_E\\_PARAM\\_SYNC](#page-27-9).c

d

c

<span id="page-34-5"></span>**[SWS\_Tm\_91005] Definition of API function Tm\_SyncTimer**

<span id="page-34-1"></span>uint32 timerIdSrc, uint32 timerIdDst

*Reentrancy* Non Reentrant Conditionally reentrant (see [SWS\_Tm\_00020])

*Parameters (in)* timerIdSrc Source timer instance defined by the user.

timerIdDst Destination timer instance defined by the user.

dIf development error detection for the Time Service module is enabled: If a parameter is not a valid timer instance, the [Tm\\_SyncTimer](#page-34-1) functions shall raise the development

dIf development error detection for the Time Service module is enabled: If the resolution or the width of the two timer instances are not equal , the [Tm\\_SyncTimer](#page-34-1) functions

dThe SyncTime functions shall be reentrant, if the timer instances used in concurrent

35 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

*Upstream requirements:* [SRS\\_Tm\\_00001,](#page-13-15) [SRS\\_Tm\\_00007](#page-14-2)

<span id="page-35-6"></span>E\_NOT\_OK: The underlying GPT driver service has not returned

<span id="page-35-0"></span>**8.3.7 Tm\_BusyWait1us**

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* Tm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Tm\_BusyWait1us

d

c

BusyWait.

None.

None.

<span id="page-35-4"></span>**[SWS\_Tm\_00066]**

abort "waiting" immediately.c

(most likely) not reached.

<span id="page-35-1"></span>**8.4 Call-back Notifications**

<span id="page-35-2"></span>**8.5 Scheduled functions**

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-13-16)

<span id="page-35-5"></span>**[SWS\_Tm\_91006] Definition of API function Tm\_BusyWait1us**

<span id="page-35-3"></span>uint8 WaitingTimeMin

*Parameters (in)* WaitingTimeMin Minimum waiting time in microseconds.

*Description* Performs busy waiting by polling with a guaranteed minimum waiting time.

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK.

E\_OK.

Note: Because the BusyWait service is based on polling, the user of the BusyWait service is responsible for avoiding unintentional behavior, see chapter [7.1.4.5](#page-21-2) Service

dWhen an error is detected, the BusyWait functions shall return E\_NOT\_OK and shall

The [\[SWS\\_Tm\\_00066\]](#page-35-4) means that if an error is returned the minimal waiting time is

36 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

*Upstream requirements:* [SRS\\_Tm\\_00001,](#page-13-15) [SRS\\_Tm\\_00008](#page-14-3)

*Syntax* Std\_ReturnType Tm\_BusyWait1us (

)

been configured then this callout shall be called.

<span id="page-36-0"></span>**8.6 Expected Interfaces**

<span id="page-36-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-36-2"></span>**8.6.2 Optional Interfaces**

<span id="page-36-3"></span>**8.6.3 Configurable Interfaces**

of the module.

*Upstream requirements:* [SRS\\_Tm\\_00002](#page-13-1)

the module.

d

c

c

None.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

The Time Service module does not have such functions.

This chapter defines all interfaces, which are required to fulfill the core functionality of

<span id="page-36-4"></span>**[SWS\_Tm\_00057] Definition of mandatory interfaces required by module Tm**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Gpt\_GetPredefTimerValue Gpt.h Delivers the current value of the desired GPT Predef

This chapter defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_Tm\_00060] Definition of optional interfaces requested by module Tm** d

In this chapter all interfaces are listed where the target function could be configured.

37 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

Det\_ReportError Det.h Service to report development errors.

Timer.

<span id="page-37-0"></span>**8.7 Service Interfaces**

<span id="page-37-1"></span>**8.7.1 Provided Ports of Tm**

*Description* –

*Name* TmPreDefTimer\_{Name}

*Port Defined Type* uint32

<span id="page-37-2"></span>**8.7.2 Client-Server-Interfaces**

<span id="page-37-3"></span>**8.7.2.1 TmPreDefTimerService**

*Name* TmPreDefTimerService

*Operation* GetTimeSpan

*Mapped to API* [Tm\\_GetTimeSpan](#page-32-1)

*Comment* – *IsService* true *Variation* –

*Comment* –

*Variation* – *Parameters* timeSpan

**Tm** d

c

<span id="page-37-7"></span>**[SWS\_Tm\_91007] Definition of Port TmPreDefTimer\_{Name} provided by module**

*Kind* ProvidedPort *Interface* [TmPreDefTimerService](#page-37-4)

*Variation* {ecuc(Tm/TmPreDefTimerInstance/TmTimerUser) == PORT AND

*Argument Value(s) Value* {ecuc(Tm/TmPreDefTimerInstance/TmPreDefTimerInstanceId)}

Name = {ecuc(Tm/TmPreDefTimerInstance.SHORT-NAME)}

The offered ClientServerInterface provides functionality to reset, get and shift a timer. The C API additionally offers [Tm\\_SyncTimer](#page-34-1) and [Tm\\_BusyWait1us](#page-35-3) which are not part of the ClientServerInterface. The reasons are: SWCs should not really perform busy waiting and for synchronization the SWC would require access to the generated

symbols of the instance Ids which is currently not possible for the application.

<span id="page-37-8"></span>**[SWS\_Tm\_91008] Definition of ClientServerInterface TmPreDefTimerService** d

<span id="page-37-6"></span><span id="page-37-5"></span><span id="page-37-4"></span>1 E\_NOT\_OK Operation failed

5

38 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

*Possible Errors* 0 E\_OK Operation successful

*Type* uint32

4

*Comment* The current value of the timer.

*Comment* This service sets the reference time to the current value of the underlying predef timer

*Comment* The value by which the timer is shifted.

39 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-37-6)

[E\\_NOT\\_OK](#page-37-6)

value

*Comment* This service shifts the reference time by the given value.

*Type* uint32 *Direction* IN

*Variation* –

*Possible Errors* [E\\_OK](#page-37-5)

*Variation* – *Possible Errors* [E\\_OK](#page-37-5)

*Variation* –

*Possible Errors* [E\\_OK](#page-37-5)

*Parameters*

c

*Operation* ResetTimer

*Operation* ShiftTimer

*Mapped to API* [Tm\\_ShiftTimer](#page-33-1)

*Mapped to API* [Tm\\_ResetTimer](#page-31-1)

<span id="page-39-0"></span>**9 Sequence diagrams**

<span id="page-39-1"></span>**9.1 Tm Normal Operation**

**Figure 9.1: Sequence diagram TmNormalOperation**

40 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-40-0"></span>**10 Configuration specification**

<span id="page-40-1"></span>**10.1 How to read this chapter**

<span id="page-40-4"></span>**Module Name** Tm

**Post-Build Variant Support** false

SWS BSW General].

<span id="page-40-3"></span>**10.2.1 Tm**

**Included Containers**

c

Tm.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-40-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-40-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3,](#page-10-5)

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-40-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-44-0) specifies published information of the module Tm.

<span id="page-40-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-15-0) and Chapter [8.](#page-29-0)

<span id="page-40-5"></span>**[ECUC\_Tm\_00008] Definition of EcucModuleDef Tm** d

**Description** Configuration of the Time Service module.

**Container Name Multiplicity Scope / Dependency**

[TmGeneral](#page-41-1) 1 General configuration of Time Service module. [TmPreDefTimerInstance](#page-42-1) 0..\* Contains all configurable elements for timer instances

41 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**Supported Config Variants** VARIANT-PRE-COMPILE

<span id="page-41-0"></span>**10.2.2 TmGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-41-1"></span>**Container Name** TmGeneral **Parent Container** [Tm](#page-40-4)

**Parameter Name** TmDevErrorDetect **Parent Container** [TmGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TmVersionInfoApi **Parent Container** [TmGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

<span id="page-41-6"></span>**[ECUC\_Tm\_00001] Definition of EcucParamConfContainerDef TmGeneral** d

**Description** General configuration of Time Service module.

**Parameter Name Multiplicity ECUC ID**

[TmDevErrorDetect](#page-41-2) 1 [\[ECUC\\_Tm\\_00002\]](#page-41-3) [TmVersionInfoApi](#page-41-4) 1 [\[ECUC\\_Tm\\_00007\]](#page-41-5)

**Description** Switches the development error detection and notification on or off.

<span id="page-41-3"></span>**[ECUC\_Tm\_00002] Definition of EcucBooleanParamDef TmDevErrorDetect** d

<span id="page-41-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-41-5"></span>**[ECUC\_Tm\_00007] Definition of EcucBooleanParamDef TmVersionInfoApi** d

**Description** Adds / removes the service Tm\_GetVersionInfo() from the code. ON or OFF.

<span id="page-41-4"></span>5

42 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-42-1"></span>4

<span id="page-42-4"></span>**[ECUC\_Tm\_00009] Definition of EcucParamConfContainerDef TmPreDefTimerIn-**

<span id="page-42-3"></span>**[ECUC\_Tm\_00010] Definition of EcucIntegerParamDef TmPreDefTimerInstance**

<span id="page-42-2"></span>**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

<span id="page-42-0"></span>**10.2.3 TmPreDefTimerInstance**

**Parent Container** [Tm](#page-40-4)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Id** d

**Container Name** TmPreDefTimerInstance

**Parameter Name** TmPreDefTimerInstanceId **Parent Container** [TmPreDefTimerInstance](#page-42-1) **Description** Instance handle of the timer.

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Contains all configurable elements for timer instances

**Parameter Name Multiplicity ECUC ID**

[TmPreDefTimerInstanceId](#page-42-2) 1 [\[ECUC\\_Tm\\_00010\]](#page-42-3) [TmPreDefTimerType](#page-43-0) 1 [\[ECUC\\_Tm\\_00011\]](#page-43-2) [TmTimerUser](#page-43-1) 1 [\[ECUC\\_Tm\\_00012\]](#page-43-3)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

43 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

c

**stance** d

<span id="page-43-0"></span>predef timer with 100us resolution and 32bit

predef timer with 1us resolution and 16bit width.

predef timer with 1us resolution and 24bit width.

predef timer with 1us resolution and 32bit width.

width

<span id="page-43-1"></span>PORT timer instance is used via port interface.

**Pre-compile time** X All Variants

4

<span id="page-43-2"></span>**[ECUC\_Tm\_00011] Definition of EcucEnumerationParamDef TmPreDefTimer**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-43-3"></span>**[ECUC\_Tm\_00012] Definition of EcucEnumerationParamDef TmTimerUser** d

**Description** Specifies if timer instance is used via C-API or via port interface.

**Range** CAPI timer instance is used via C-API

**Link time** –

**Post-build time** –

44 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

withAuto = true

**Description** Configures the type of PreDef timer used from GPT

TM\_PREDEF\_ TIMER\_100US\_32BIT

TM\_PREDEF\_ TIMER\_1US\_16BIT

TM\_PREDEF\_ TIMER\_1US\_24BIT

TM\_PREDEF\_ TIMER\_1US\_32BIT

**Scope / Dependency** scope: local

**Parameter Name** TmPreDefTimerType **Parent Container** [TmPreDefTimerInstance](#page-42-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TmTimerUser

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [TmPreDefTimerInstance](#page-42-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

c

**Type** d

**Range**

c

c

<span id="page-44-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-10-5) SWS BSW General].

45 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-45-1"></span>**A Not applicable requirements**

00341

dThese requirements are not applicable to this specification.c

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-13-9) SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_-

46 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

00170, SRS\_BSW\_00398, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_- 00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_- 00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_- 00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_- 00335, SRS\_BSW\_00353, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_BSW\_00439, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_- 00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_- 00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_-

<span id="page-45-0"></span>**[SWS\_Tm\_NA\_00059]**

<span id="page-46-0"></span>**B History of Constraints and Specification Items**

[\[ECUC\\_Tm\\_00009\]](#page-42-4) [\[ECUC\\_Tm\\_00010\]](#page-42-3) [\[ECUC\\_Tm\\_00011\]](#page-43-2) [\[ECUC\\_Tm\\_00012\]](#page-43-3) [\[SWS\\_Tm\\_00068\]](#page-19-2) [\[SWS\\_Tm\\_00069\]](#page-20-5) [\[SWS\\_Tm\\_00070\]](#page-22-4) [\[SWS\\_Tm\\_00071\]](#page-23-1) [\[SWS\\_-](#page-34-4) [Tm\\_00077\]](#page-34-4) [\[SWS\\_Tm\\_00082\]](#page-32-3) [\[SWS\\_Tm\\_91000\]](#page-29-4) [\[SWS\\_Tm\\_91001\]](#page-30-4) [\[SWS\\_Tm\\_-](#page-31-4) [91002\]](#page-31-4) [\[SWS\\_Tm\\_91003\]](#page-32-4) [\[SWS\\_Tm\\_91004\]](#page-33-4) [\[SWS\\_Tm\\_91005\]](#page-34-5) [\[SWS\\_Tm\\_91006\]](#page-35-5)

[\[ECUC\\_Tm\\_00001\]](#page-41-6) [\[ECUC\\_Tm\\_00008\]](#page-40-5) [\[SWS\\_Tm\\_00001\]](#page-16-2) [\[SWS\\_Tm\\_00006\]](#page-20-2) [\[SWS\\_Tm\\_00008\]](#page-31-2) [\[SWS\\_Tm\\_00009\]](#page-20-3) [\[SWS\\_Tm\\_00010\]](#page-20-4) [\[SWS\\_Tm\\_00012\]](#page-32-2) [\[SWS\\_-](#page-21-3) [Tm\\_00013\]](#page-21-3) [\[SWS\\_Tm\\_00014\]](#page-21-4) [\[SWS\\_Tm\\_00016\]](#page-33-2) [\[SWS\\_Tm\\_00018\]](#page-33-3) [\[SWS\\_Tm\\_-](#page-21-5) [00019\]](#page-21-5) [\[SWS\\_Tm\\_00020\]](#page-34-2) [\[SWS\\_Tm\\_00021\]](#page-34-3) [\[SWS\\_Tm\\_00022\]](#page-22-1) [\[SWS\\_Tm\\_00023\]](#page-22-2)

[ECUC\_Tm\_00003] [ECUC\_Tm\_00004] [ECUC\_Tm\_00005] [ECUC\_Tm\_00006] [SWS\_Tm\_00002] [SWS\_Tm\_00003] [SWS\_Tm\_00004] [SWS\_Tm\_00005] [SWS\_- Tm\_00007] [SWS\_Tm\_00011] [SWS\_Tm\_00015] [SWS\_Tm\_00017] [SWS\_Tm\_- 00025] [SWS\_Tm\_00026] [SWS\_Tm\_00027] [SWS\_Tm\_00032] [SWS\_Tm\_00033] [SWS\_Tm\_00034] [SWS\_Tm\_00035] [SWS\_Tm\_00038] [SWS\_Tm\_00039] [SWS\_- Tm\_00040] [SWS\_Tm\_00041] [SWS\_Tm\_00042] [SWS\_Tm\_00043] [SWS\_Tm\_- 00044] [SWS\_Tm\_00045] [SWS\_Tm\_00046] [SWS\_Tm\_00047] [SWS\_Tm\_00048] [SWS\_Tm\_00049] [SWS\_Tm\_00050] [SWS\_Tm\_00051] [SWS\_Tm\_00052] [SWS\_-

47 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[\[SWS\\_Tm\\_00024\]](#page-22-3) [\[SWS\\_Tm\\_00028\]](#page-27-10) [\[SWS\\_Tm\\_00064\]](#page-28-2) [\[SWS\\_Tm\\_00065\]](#page-32-5)

Tm\_00053] [SWS\_Tm\_00054] [SWS\_Tm\_00055] [SWS\_Tm\_00056]

[\[SWS\\_Tm\\_CONSTR\\_00001\]](#page-23-2) [\[SWS\\_Tm\\_CONSTR\\_00002\]](#page-19-3)

<span id="page-46-1"></span>**B.1 Differences between R23-11 and R24-11**

<span id="page-46-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-46-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-46-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-46-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-46-6"></span>**B.1.5 Changed Constraints in R24-11**

none

[\[SWS\\_Tm\\_91007\]](#page-37-7) [\[SWS\\_Tm\\_91008\]](#page-37-8)

<span id="page-47-0"></span>**B.1.6 Deleted Constraints in R24-11**

<span id="page-47-1"></span>**B.2 Differences between R22-11 and R23-11**

<span id="page-47-2"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-47-3"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-47-4"></span>**B.2.3 Deleted Specification Items in R23-11**

48 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

none

none

none

none

<span id="page-48-0"></span>**C Migration from Operating System**

a timer instance which is accordingly configured.

and absolute values are the same.

to use the Tm module:

**Availability of ports**

**Port interfaces**

In previous releases of AUTOSAR only the Operating System (Os) offered a timer related port interface to software components. This Os interface was replaced by a service interface of the Time Service module (see chapter [8.7\)](#page-37-0). The following hints shall help users which have used the port interface from the Os to migrate their application

The Os offered a port per Counter object. Counter objects are similar to timer instances of the Time Service module. The Tm module offers a port per timer instance, depending on the configuration (see [TmTimerUser](#page-43-1)). When migrating an application from using Os ports to Tm it is suggested to replace the used Os ports by a Tm port of

The Os offered a client server interface with two operations: GetCounterValue and GetElapsedValue. The client server interface of the Tm module provides operations for resetting, getting, shifting and syncing (same functionality as provided by [Tm\\_-](#page-31-1)

The GetCounterValue operation can be replaced by a combination of ResetTimer, ShiftTimer and GetTimeSpan operations. The difference is that the Os function always returns the absolute value of the Os Counter. The Tm operations return always relative values. A solution can be to shift the reference time to "0" so that the relative

49 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[ResetTimer](#page-31-1), [Tm\\_GetTimeSpan](#page-32-1), [Tm\\_ShiftTimer](#page-33-1), and [Tm\\_SyncTimer](#page-34-1)).

The GetElapsedValue operation can be replaced by GetTimeSpan.