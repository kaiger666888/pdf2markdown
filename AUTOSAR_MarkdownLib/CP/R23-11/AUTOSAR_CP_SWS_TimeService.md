**Document Title** Specification of Time Service

**Document Change History**

• Editorial changes

• Editorial changes

• No content changes

• Header File Cleanup

to Runtime Error

published

error"

5

1 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

• Changed [SWS\_Tm\_00059] to

• Artefact incluseion based on ArtefactAnalysis corrected

• Included Development Errors and Runtime Errors as artifacts

• Changed Document Status from final to

• Changed TM\_E\_HARDWARE\_TIMER

• Renamed "default error" to "development

[\[SWS\\_Tm\\_NA\\_00059\]](#page-47-0)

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

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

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

4 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[7.1 General behavior](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 GPT Predef Timers](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2 Time Service Predef Timers](#page-15-3) . . . . . . . . . . . . . . . . . . . 16 [7.1.3 Maximal measurable time span](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [7.1.4 Time quantization error](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.5 Execution times of services / measurement of short time spans](#page-19-0) 20 [7.1.6 Service ResetTimer](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.7 Service GetTimeSpan](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.8 Service ShiftTimer](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.9 Service SyncTimer](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.10 Service BusyWait](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.10.1 Unintentional behaviour of BusyWait services](#page-22-1) . . . . . 23 [7.1.11 Configuration of API services](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.2 Module initialization](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3 Sample code of use cases](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.1 Time measurement](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.2 Time based state machine](#page-24-3) . . . . . . . . . . . . . . . . . . . . 25 [7.3.3 Timeout supervision](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.4 Busy waiting](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4 Version check](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5 Error classification](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.1 Development Errors](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.2 Runtime Errors](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Assumptions](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Limitations](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Applicability to car domains](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 Use cases](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.1 Time measurement](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.1.2 Time based state machine](#page-8-0) . . . . . . . . . . . . . . . . . . . . 9 [1.1.3 Timeout supervision and busy waiting](#page-8-1) . . . . . . . . . . . . . . 9

**Contents**

[7.5.3 Transient Faults](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.4 Production Errors](#page-27-4) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.5 Extended Production Errors](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29

[8 API specification](#page-29-0) 30

[9 Sequence diagrams](#page-42-0) 43

[10 Configuration specification](#page-43-0) 44

5 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[9.1 Tm Normal Operation](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[10.1 How to read this chapter](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2 Containers and configuration parameters](#page-43-2) . . . . . . . . . . . . . . . . . . 44 [10.2.1 Tm](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.2 TmGeneral](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[8.1 Imported types](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2 Type Definitions](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.1 Tm\\_PredefTimer1us16bitType](#page-29-3) . . . . . . . . . . . . . . . . . . 30 [8.2.2 Tm\\_PredefTimer1us24bitType](#page-29-4) . . . . . . . . . . . . . . . . . . 30 [8.2.3 Tm\\_PredefTimer1us32bitType](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [8.2.4 Tm\\_PredefTimer100us32bitType](#page-30-1) . . . . . . . . . . . . . . . . . 31 [8.3 Function definitions](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1 Tm\\_GetVersionInfo](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.2 Tm\\_ResetTimer1us16bit](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [8.3.3 Tm\\_GetTimeSpan1us16bit](#page-31-1) . . . . . . . . . . . . . . . . . . . . 32 [8.3.4 Tm\\_ShiftTimer1us16bit](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.5 Tm\\_SyncTimer1us16bit](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.6 Tm\\_BusyWait1us16bit](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.7 Tm\\_ResetTimer1us24bit](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.3.8 Tm\\_GetTimeSpan1us24bit](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [8.3.9 Tm\\_ShiftTimer1us24bit](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.10 Tm\\_SyncTimer1us24bit](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.11 Tm\\_BusyWait1us24bit](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.12 Tm\\_ResetTimer1us32bit](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [8.3.13 Tm\\_GetTimeSpan1us32bit](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [8.3.14 Tm\\_ShiftTimer1us32bit](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.15 Tm\\_SyncTimer1us32bit](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.16 Tm\\_BusyWait1us32bit](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.17 Tm\\_ResetTimer100us32bit](#page-38-1) . . . . . . . . . . . . . . . . . . . . 39 [8.3.18 Tm\\_GetTimeSpan100us32bit](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [8.3.19 Tm\\_ShiftTimer100us32bit](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40 [8.3.20 Tm\\_SyncTimer100us32bit](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [8.4 Call-back Notifications](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5 Scheduled functions](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6 Expected Interfaces](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.1 Mandatory Interfaces](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.2 Optional Interfaces](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.3 Configurable Interfaces](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . 42

[10.3 Published Information](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[A Not applicable requirements](#page-47-1) 48

[B Change history of AUTOSAR traceable items](#page-48-0) 49

6 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[lease R23-11](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [B.1.1 Added Specification Items in R23-11](#page-48-2) . . . . . . . . . . . . . . . 49 [B.1.2 Changed Specification Items in R23-11](#page-48-3) . . . . . . . . . . . . . 49 [B.1.3 Deleted Specification Items in R23-11](#page-48-4) . . . . . . . . . . . . . . 49

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-48-1)

<span id="page-6-0"></span>**1 Introduction and functional overview**

Basic Software module "Time Service".

• Time measurement

• Timeout supervision

• Busy waiting

• Time based state machine

for time based functionality. Use cases are:

This specification specifies the functionality, API and the configuration of the AUTOSAR

The Time Service module is part of the Services Layer. The module provides services

**Figure 1.1: Architectural overview**

The Time Service module does not use and distribute all features of the GPT driver.

Several "timer types" - so called "Time Service Predef Timers" - are available, if sup-

Each Predef Timer has a predefined tick duration (physical time unit) and a predefined number of bits (physical range). By this, compatibility of time based functionality is

The Time Service Predef Timers are based on so-called "GPT Predef Timers", which

7 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

The Time Service module is not the top of a "Timer Stack".

ensured for all platforms which support the required Predef Timers.

are free running hardware timers, provided by the GPT driver [\[1\]](#page-10-3).

The following Time Service Predef Timers are defined:

• [Tm\\_PredefTimer1us16bitType](#page-29-5)

• [Tm\\_PredefTimer1us24bitType](#page-29-6)

ported by hardware and enabled by configuration.

• [Tm\\_PredefTimer1us32bitType](#page-30-4)

hardware timers are reused.

• Tm\_ResetTimer...

• Tm\_ShiftTimer...

• Tm\_SyncTimer...

• Tm\_BusyWait...

• Initialization phase

• Tasks

• OS hooks

<span id="page-7-0"></span>**1.1 Use cases**

• Tasks

• Functions

• Pieces of software

Time stamps can be generated.

<span id="page-7-1"></span>**1.1.1 Time measurement**

The time services can be used in:

• Cat2 interrupt service routines

measured, even run time and cycle time of:

• Cat2 interrupt service routines

• Tm\_GetTimeSpan...

• [Tm\\_PredefTimer100us32bitType](#page-30-5)

If a user wants to implement a time-based functionality, no user specific configuration of the Time Service module is necessary. The user can instantiate any timers (only limited by available memory) and can use the timer instances completely independently. So,

The following time based services are provided ("..." means: extension on the left side):

All services are called by user (polling mode). Notifications are not supported.

For implementation of the Time Service module no interrupts are needed.

By using the Time Service module, execution time and cycle time of code can be

8 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

Services of the Time Service module may be used to measure CPU load and task load, because the services may be called in the PreTaskHook (and PostTaskHook)

"Time base state machine" means: State transitions depending on timing. By using the Time Service module, time based state machines can be implemented, which are nearly independently from the cycle time of the calling task. The user software has to ensure that the cycle time of the task is short enough relating to the desired timing

By using the Time Service module, errors and ambiguous behavior may be prevented in software modules by applying Predef Timers instead of "loops" or "nop instructions"

Using "loops" or "nop instructions" is a poor and critical design, because time intervals

9 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

of the Operating System.

• CPU speed

• Pipeline effects

• Cache effects

<span id="page-8-0"></span>**1.1.2 Time based state machine**

behavior, due to polling of time information.

<span id="page-8-1"></span>**1.1.3 Timeout supervision and busy waiting**

to implement timeout supervision or busy waiting.

• Access time to memory (bus width, wait states, ...)

• Compiler version, compiler options, compiler optimizations

• Interruption by Interrupt Service Routines

implemented in such a way are dependent on:

<span id="page-9-0"></span>**2 Acronyms, abbreviations and terms**

official [\[2,](#page-10-4) AUTOSAR glossary].

**Acronym / Abbreviation: Description:** nop No Operation

**Term: Description:**

Only a few acronyms and abbreviations are listed here which are helpful to understand this document or which have a local scope. Further information can be found in the

**Table 2.1: Acronyms and abbreviations**

GPT Predef Timer A GPT Predef Timer is a free running up counter provided by the GPT driver [\[1\]](#page-10-3).

Time Service Predef Timer A Time Service Predef Timer is a free running up counter with predefined

independently of each other. Timer instance A timer instance is a data object of an API data type Tm\_PredefTimer...bitType,

Reference time The reference time is a time value stored for each timer instance. It's an

methodes provided as API services.

**Table 2.2: Terms**

10 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

Timer has predefined physical time unit and range.

Which GPT Predef Timer(s) are available depends on hardware (clock, hardware timers, prescaler, width of timer register, ...) and configuration. A GPT Predef

physical time unit and range. The hardware timer functionality is based on the corresponding GPT Predef Timer. For each Predef Timer a set of API services is provided by the Time Service module. The user can instantiate any timers (only

this means it is an instantiation of a Time Service Predef Timer on user software level. The user can instantiate any timers (only limited by available memory). The timer instances can be used completely independently of each other by

implementation specific element of the API data types Tm\_PredefTimer...bitType.

limited by available memory) and can use the instances completely

The terms defined in the table below have a local scope within this document.

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_CP\_SWS\_GPTDriver

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-5"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-10-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-6"></span>[4] Layered Software Architecture

<span id="page-10-2"></span>**3.2 Related specification**

General], which is also valid for Tm.

quired specification for Tm.

<span id="page-10-3"></span>[1] Specification of GPT Driver

<span id="page-10-4"></span>[2] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

**Functionality is based on HW timers which are not perhaps available**

The functionality of the Time Service module is based on hardware timers (GPT Predef Timers) provided by the GPT Driver [\[1\]](#page-10-3). Which GPT Predef Timer(s) can be enabled depends on clock and available timer hardware (prescaler, width of timer register). It is recommended to enable all GPT Predef Timers to ensure compatibility of time based

In this specification no Standardized AUTOSAR Interfaces are defined. This means the services of the Time Service module are not accessible by AUTOSAR Software Components (SW-Cs) which are located above the RTE [\[4\]](#page-10-6). In a further step (future AUTOSAR release/revision) the Standardized AUTOSAR Interfaces may be added to

Because the Time Service module uses the GPT module to get the current time of a hardware timer both modules should run on the same BSW partition. If the Time Service module is used in systems with distributed BSW (e.g. in multi-core systems) it's recommended to have a functional cluster with a Time Service and GPT module in

A master/satellite approach with GPT and Time Service master in one BSW partition and Time service satellite in another BSW partition seems not appropriate due to per-

12 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

each BSW partition to prevent inter-partition communication.

<span id="page-11-3"></span>**4.3 Applicability to car domains**

<span id="page-11-1"></span>**4.1 Assumptions**

No assumptions.

<span id="page-11-2"></span>**4.2 Limitations**

functionality for all platforms.

the specification.

formance reasons.

No restrictions.

**Multi Partition Support**

**No Standardized AUTOSAR Interfaces**

<span id="page-12-0"></span>**5 Dependencies to other modules**

This section describes the relations to other modules.

**GPT:**

driver].

The Time Service module has dependencies to the following other AUTOSAR modules:

The functionality of the Time Service module is based on so called "GPT Predef Timers". A GPT Predef Timer is a free running up counter provided by the [\[1,](#page-10-3) GPT

13 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[\[SWS\\_Tm\\_00017\]](#page-21-2) [\[SWS\\_Tm\\_00020\]](#page-21-3)

[\[SWS\\_Tm\\_00008\]](#page-20-2) [\[SWS\\_Tm\\_00012\]](#page-20-3) [\[SWS\\_Tm\\_00016\]](#page-21-4) [\[SWS\\_Tm\\_00018\]](#page-21-5) [\[SWS\\_Tm\\_00021\]](#page-22-3) [\[SWS\\_Tm\\_00037\]](#page-30-6)

[\[SWS\\_Tm\\_00008\]](#page-20-2) [\[SWS\\_Tm\\_00012\]](#page-20-3) [\[SWS\\_Tm\\_00038\]](#page-31-2) [\[SWS\\_Tm\\_00039\]](#page-31-3) [\[SWS\\_Tm\\_00043\]](#page-33-2) [\[SWS\\_Tm\\_00044\]](#page-34-2) [\[SWS\\_Tm\\_00048\]](#page-36-2) [\[SWS\\_Tm\\_00049\]](#page-36-3) [\[SWS\\_Tm\\_00053\]](#page-38-2) [\[SWS\\_Tm\\_00054\]](#page-39-2)

[\[SWS\\_Tm\\_00032\]](#page-29-8) [\[SWS\\_Tm\\_00033\]](#page-29-9) [\[SWS\\_Tm\\_00034\]](#page-30-8) [\[SWS\\_Tm\\_00035\]](#page-30-9) [\[SWS\\_Tm\\_00038\]](#page-31-2) [\[SWS\\_Tm\\_00039\]](#page-31-3) [\[SWS\\_Tm\\_00040\]](#page-32-2) [\[SWS\\_Tm\\_00041\]](#page-32-3) [\[SWS\\_Tm\\_00042\]](#page-33-3) [\[SWS\\_Tm\\_00043\]](#page-33-2) [\[SWS\\_Tm\\_00044\]](#page-34-2) [\[SWS\\_Tm\\_00045\]](#page-34-3) [\[SWS\\_Tm\\_00046\]](#page-35-2) [\[SWS\\_Tm\\_00047\]](#page-35-3) [\[SWS\\_Tm\\_00048\]](#page-36-2) [\[SWS\\_Tm\\_00049\]](#page-36-3) [\[SWS\\_Tm\\_00050\]](#page-37-2) [\[SWS\\_Tm\\_00051\]](#page-37-3) [\[SWS\\_Tm\\_00052\]](#page-38-3) [\[SWS\\_Tm\\_00053\]](#page-38-2) [\[SWS\\_Tm\\_00054\]](#page-39-2) [\[SWS\\_Tm\\_00055\]](#page-39-3)

[\[SWS\\_Tm\\_00001\]](#page-16-1) [\[SWS\\_Tm\\_00002\]](#page-16-2) [\[SWS\\_Tm\\_00003\]](#page-16-3) [\[SWS\\_Tm\\_00004\]](#page-16-4) [\[SWS\\_Tm\\_00005\]](#page-16-5) [\[SWS\\_Tm\\_00057\]](#page-41-2)

[\[SWS\\_Tm\\_00026\]](#page-23-1) [\[SWS\\_Tm\\_00027\]](#page-23-2)

[\[SWS\\_Tm\\_00038\]](#page-31-2) [\[SWS\\_Tm\\_00043\]](#page-33-2) [\[SWS\\_Tm\\_00048\]](#page-36-2) [\[SWS\\_Tm\\_00053\]](#page-38-2)

[\[SWS\\_Tm\\_00009\]](#page-20-4) [\[SWS\\_Tm\\_00039\]](#page-31-3) [\[SWS\\_Tm\\_00044\]](#page-34-2) [\[SWS\\_Tm\\_00049\]](#page-36-3)

[\[SWS\\_Tm\\_00006\]](#page-19-3) [\[SWS\\_Tm\\_00013\]](#page-21-6) [\[SWS\\_Tm\\_00040\]](#page-32-2) [\[SWS\\_Tm\\_00045\]](#page-34-3) [\[SWS\\_Tm\\_00050\]](#page-37-2) [\[SWS\\_Tm\\_00055\]](#page-39-3)

[\[SWS\\_Tm\\_00025\]](#page-22-2)

[\[SWS\\_Tm\\_00031\]](#page-29-7)

[\[SWS\\_Tm\\_00066\]](#page-22-4)

[\[SWS\\_Tm\\_00036\]](#page-30-7)

[\[SWS\\_Tm\\_00056\]](#page-40-5)

[\[SWS\\_Tm\\_00054\]](#page-39-2)

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-5"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-9"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-13-11"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-13-10"></span>**[SRS\_Tm\_00001]** Different types of Predef Timers shall

module

<span id="page-13-1"></span>**[SRS\_Tm\_00002]** The GPT Predef Timers shall be

<span id="page-13-12"></span>**[SRS\_Tm\_00004]** The Time Service module shall

<span id="page-13-6"></span>**[SRS\_Tm\_00005]** The Time Service module shall

<span id="page-13-2"></span>**[SRS\_Tm\_00006]** The Time Service module shall

<span id="page-13-7"></span>**[SRS\_Tm\_00003]** The Time Service module shall make

Timers are enabled

reset a timer instance

the time span

implementation

<span id="page-13-4"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

<span id="page-13-8"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Tm\\_00030\]](#page-27-5)

constants shall be placed and organized in a standard type header

Modules shall not return specific development error codes via the API

function to read out the version information of a dedicated module

be supported by the Time Service

used as time base for the Predef Timers of the Time Service module

it possible to configure which Predef

provide a synchronous service to

provide a synchronous service to get

provide a synchronous service to shift the reference time of a timer instance

5

14 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-13-3"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Tm\\_00007\]](#page-19-2) [\[SWS\\_Tm\\_00011\]](#page-20-1)

document.

The following tables reference the requirements specified in AUTOSAR SRS documents and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this

[\[SWS\\_Tm\\_00019\]](#page-21-7) [\[SWS\\_Tm\\_00041\]](#page-32-3) [\[SWS\\_Tm\\_00046\]](#page-35-2) [\[SWS\\_Tm\\_00051\]](#page-37-3)

[\[SWS\\_Tm\\_00022\]](#page-22-5) [\[SWS\\_Tm\\_00023\]](#page-22-6) [\[SWS\\_Tm\\_00024\]](#page-22-7) [\[SWS\\_Tm\\_00042\]](#page-33-3) [\[SWS\\_Tm\\_00047\]](#page-35-3) [\[SWS\\_Tm\\_00052\]](#page-38-3)

[\[SWS\\_Tm\\_00056\]](#page-40-5)

4

**Table 6.1: RequirementsTracing**

15 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**Requirement Description Satisfied by**

waiting by polling

provide a synchronous service to synchronize two timer instances

provide a synchronous service with tick duration 1µs to perform busy

<span id="page-14-0"></span>**[SRS\_Tm\_00007]** The Time Service module shall

<span id="page-14-1"></span>**[SRS\_Tm\_00008]** The Time Service module shall

Number of bits Maximum time

4294967295 32 bit 71 minutes

span (circa values)

<span id="page-15-0"></span>**7 Functional specification**

The functionality of the Time Service module is based on so called "GPT Predef

A Time Service Predef Timer is based on the corresponding GPT Predef Timer.

[Tm\\_PredefTimer1us16bitType](#page-29-5) 65535 16 bit 65 ms [Tm\\_PredefTimer1us24bitType](#page-29-6) 16777215 24 bit 16 s

[Tm\\_PredefTimer100us32bitType](#page-30-5) 100 µs 4294967295 32 bit 4.9 days

**Table 7.1: Characteristics of Time Service Predef Timers**

A timer instance can be created by defining a data object (RAM data) of a "Time Service

The data type (and so the timer instance) contains a so called "reference time". This

The detailed definition of the data types is out of scope of this specification, because

Each Time Service Predef Timer has its own set of API services, due to performance reasons, especially for the 1µs timers. The services provide "simple" functionalitiy like

16 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

1 µs

<sup>1</sup> Tm\_PredefTimer1us32bitType Timer1; /\* Define timer instance \*/

the structure element(s) shall not be used outside the Time Service module.

value

For each Time Service Predef Timer a data type is defined.

Data type name of Time Service Predef Timer Tick duration Maximum tick

<span id="page-15-1"></span>**7.1 General behavior**

<span id="page-15-2"></span>**7.1.1 GPT Predef Timers**

[Tm\\_PredefTimer1us32bitType](#page-30-4)

<sup>1</sup> typedef struct {

a stopwatch:

• ResetTimer

• ShiftTimer

• GetTimeSpan

<sup>3</sup> } Tm\_PredefTimer1us32bitType;

Timers", see [\[1,](#page-10-3) SWS GPTDriver].

<span id="page-15-3"></span>**7.1.2 Time Service Predef Timers**

Predef Timer data type", for example:

reference time is necessary for some API services.

Example for data type [Tm\\_PredefTimer1us32bitType](#page-30-4):

<sup>2</sup> uint32 ui32RefTime; /\* Reference time of the timer \*/

• SyncTime

*[\(SRS\\_Tm\\_00002\)](#page-13-1)*

*[Tm\\_00002\)](#page-13-1)*

*[Tm\\_00002\)](#page-13-1)*

*[Tm\\_00002\)](#page-13-1)*

*[\(SRS\\_Tm\\_00002\)](#page-13-1)*

<span id="page-16-0"></span>**7.1.3 Maximal measurable time span**

tions, see [\[SWS\\_Tm\\_00010\]](#page-20-5).

This chapter has to be considered on user software level.

• BusyWait (only for 1µs timers)

instance defined on user software level.

The service names are built of two parts:

1. what to do, e.g. Tm\_ResetTimer

2. which Predef Timer type is used, e.g. 1us32bit

Example of service name: [Tm\\_ResetTimer1us32bit](#page-36-5)

Each service has at least one parameter (e.g. [TimerPtr](#page-36-4)), which is a pointer to a timer

<span id="page-16-1"></span>**[SWS\_Tm\_00001]** dThe Time Service module shall use the GPT driver service Gpt\_- GetPredefTimerValue to get the current time value for the desired Predef Timer.c

<span id="page-16-2"></span>**[SWS\_Tm\_00002]** dThe "1us16bit" functions shall use the Timer GPT\_PREDEF\_TIMER\_1US\_16BIT as time base if a time base is needed.c*[\(SRS\\_-](#page-13-1)*

<span id="page-16-3"></span>**[SWS\_Tm\_00003]** dThe "1us24bit" functions shall use the Timer GPT\_PREDEF\_TIMER\_1US\_24BIT as time base if a time base is needed.c*[\(SRS\\_-](#page-13-1)*

<span id="page-16-4"></span>**[SWS\_Tm\_00004]** dThe "1us32bit" functions shall use the Timer GPT\_PREDEF\_TIMER\_1US\_32BIT as time base if a time base is needed.c*[\(SRS\\_-](#page-13-1)*

<span id="page-16-5"></span>**[SWS\_Tm\_00005]** dThe "100us32bit" functions shall use the Timer GPT\_PREDEF\_TIMER\_100US\_32BIT as time base if a time base is needed.c

The measurable time span is restricted to the maximum value of the corresponding GPT Predef Timer. A wrap-around of a timer is handled by the GetTimeSpan func-

The diagram "Free running up counter" below shows the general behaviour of a free running up counter provided by the GPT driver [\[1\]](#page-10-3). The services Tm\_ResetTimer...

17 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

and Tm\_GetTimeSpan... are used to measure three time spans, as example.

An example for a "1us16bit" function is: [Tm\\_ResetTimer1us16bit](#page-31-4)

**Figure 7.1: Free running up counter**

By calling Tm\_ResetTimer... the current time of the related GPT Predef Timer is stored

By calling Tm\_GetTimeSpan... the time difference between the current time and the

it is not possible to calculate the correct time span, because the maximum time span is exceeded. It is not possible to detect such an exceeding. This is not a fault of this specification, it's a logical consequence caused by the technical principle. See also

To ensure correct behavior under every possible circumstance, the user of the Get-

• whether an interrupt or resource lock is necessary on user software level

18 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

reference time is calculated and delivered. For details see chapter [7.1.7.](#page-20-0)

"Unintentional behaviour of BusyWait services" in chapter [7.1.10.1.](#page-22-1)

as a reference time. For details see chapter [7.1.6.](#page-19-1)

• Tm\_GetTimeSpan...<sup>1</sup>

• Tm\_GetTimeSpan...<sup>2</sup>

• Tm\_GetTimeSpan...<sup>3</sup>

TimeSpan service has to check:

• the task scheduling

• which Predef Timer is required/sufficient

the time span will be calculated correctly.

For:

For:

• whether the user software is tolerant of such problems

The theory of quantization error has to be considered at using/interpretation of the

Real time minimum Real time maximum Comment

The value delivered by a GetTimeSpan function has an accuracy of +/- 1 tick.

1 µs nearly 0 µs nearly 2 µs See

<span id="page-18-1"></span>**Figure 7.2: Time quantization example diagram**

19 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

3400 µs nearly 3399 µs nearly 3401 µs 56 100µs nearly 5500 µs nearly 5700 µs

This chapter has to be considered on user software level.

values delivered by the GetTimeSpan functions.

<span id="page-18-0"></span>**7.1.4 Time quantization error**

For example:

Value delivered by GetTimeSpan function

Value Tick

duration

AUTOSAR CP R23-11

figure [7.2](#page-18-1)

In the example diagram above both calls of [Tm\\_GetTimeSpan1us32bit](#page-36-6) (

If a GetTimeSpan function is used to check a minimum time, e.g. for:

For busy waiting please use the BusyWait services, see chapter [7.1.10.](#page-22-0)

<span id="page-19-0"></span>**7.1.5 Execution times of services / measurement of short time spans**

Depending on points in time the calls of [Tm\\_ResetTimer1us32bit](#page-36-5) and [Tm\\_Get-](#page-36-6)[TimeSpan1us32bit](#page-36-6) occur, the real time span can be in a range nearly 0µs to nearly

n+1 ticks must be observed by user software to ensure that an interval of at least n

If short time spans shall be measured on user software level, the execution times of the Tm services and the underlying GPT driver services shall be short enough related

• Realization of related GPT Predef Timer, see chapter GPT Predef Timer in [\[1,](#page-10-3)

The user has to check whether the execution times are sufficient for his use case.

<span id="page-19-3"></span>**[SWS\_Tm\_00006]** dThe ResetTimer functions shall reset the timer instance passed by the parameter [TimerPtr](#page-36-4). This means, the reference time of the timer instance shall

<span id="page-19-2"></span>**[SWS\_Tm\_00007]** dThe ResetTimer functions shall be reentrant, if the timer instances

20 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

be set to the current time of the related GPT Predef Timer.c*[\(SRS\\_Tm\\_00006\)](#page-13-2)*

The service ResetTimer resets a timer instance from user point of view.

An example for a ResetTimer function is: [Tm\\_ResetTimer1us32bit](#page-36-5)

used in concurrent calls are different.c*[\(SRS\\_BSW\\_00312\)](#page-13-3)*

deliver the value 1, this means 1µs.

• Timeout supervision

to the time spans to be measured.

• Implementation

SWS GPT Driver]

<span id="page-19-1"></span>**7.1.6 Service ResetTimer**

• CPU speed

The execution times are dependent on:

ticks has passed, see also [\[SWS\\_Tm\\_00024\]](#page-22-7).

This chapter has to be considered on user software level.

• Busy waiting

2µs.

AUTOSAR CP R23-11

<sup>1</sup> and <sup>2</sup>

)

<span id="page-20-2"></span>**[SWS\_Tm\_00008]** dIf development error detection for the Time Service module is enabled: If the pointer parameter is a null pointer, the ResetTimer functions shall raise the error [TM\\_E\\_PARAM\\_POINTER](#page-27-6) and shall return E\_NOT\_OK.c*[\(SRS\\_BSW\\_00369,](#page-13-4) [SRS\\_-](#page-13-5)*

<span id="page-20-4"></span>**[SWS\_Tm\_00009]** dThe GetTimeSpan functions shall calculate and deliver the time difference between the current time and the reference time of the timer instance.c

Note: The restriction of maximal measurable time span has to be considered on user

Note: Because the GetTimeSpan functions deliver time differences as integer values, the theory of quantization error has to be considered on user software level at using/in-

<span id="page-20-5"></span>**[SWS\_Tm\_00010]** dThe GetTimeSpan functions shall perform proper wrap-around handling at subtraction (current time - reference time), if value of current time is less

Hint: Proper wrap-around handling can be achieved e.g. by following C code:

<sup>1</sup> ui32TimeSpan = (uint32)(ui32CurrentTime - TimerPtr->ui32RefTime) & (uint32)

<span id="page-20-1"></span>**[SWS\_Tm\_00011]** dThe GetTimeSpan functions shall be fully reentrant, this means

<span id="page-20-3"></span>**[SWS\_Tm\_00012]** dIf development error detection for the Time Service module is enabled: If a pointer parameter is a null pointer, the GetTimeSpan functions shall raise the error [TM\\_E\\_PARAM\\_POINTER](#page-27-6) and shall return E\_NOT\_OK.c*[\(SRS\\_BSW\\_00369,](#page-13-4) [SRS\\_-](#page-13-5)*

**[SWS\_Tm\_00065]** dWhen an error is detected and the parameter [TimeSpanPtr](#page-36-7) is

Note: This is to achieve defined (repeatable) behavior on user software level, even if

21 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

not a null pointer, the GetTimeSpan functions shall deliver the time span "0".c*()*

<sup>1</sup> ui16TimeSpan = (uint16)(ui16CurrentTime - TimerPtr->ui16RefTime);

<sup>1</sup> ui32TimeSpan = (uint32)(ui32CurrentTime - TimerPtr->ui32RefTime;

even for the same timer instance.c*[\(SRS\\_BSW\\_00312\)](#page-13-3)*

the return value (E\_OK, E\_NOT\_OK) is not used.

An example for a GetTimeSpan function is: [Tm\\_GetTimeSpan1us32bit](#page-36-6)

*[BSW\\_00323\)](#page-13-5)*

*[\(SRS\\_Tm\\_00005\)](#page-13-6)*

For 16bit timer:

For 24bit timer:

For 32bit timer:

*[BSW\\_00323\)](#page-13-5)*

0x00FFFFFFu;

<span id="page-20-0"></span>**7.1.7 Service GetTimeSpan**

software level, see chapter [7.1.3.](#page-16-0)

than value of reference time.c*()*

terpretation of the values, see chapter [7.1.4.](#page-18-0)

<span id="page-21-0"></span>**7.1.8 Service ShiftTimer**

value of the timer.c*()*

For 16bit timer:

For 24bit timer:

For 32bit timer:

*[BSW\\_00323\)](#page-13-5)*

uint32)0x00FFFFFFu;

<span id="page-21-1"></span>**7.1.9 Service SyncTimer**

the parameter TimeValue to 0xFFFFFF.c*()*

used in concurrent calls are different.c*[\(SRS\\_BSW\\_00312\)](#page-13-3)*

An example for a "SyncTimer" function is: [Tm\\_SyncTimer1us32bit](#page-37-5)

instances used in concurrent calls are different.c*[\(SRS\\_BSW\\_00312\)](#page-13-3)*

reference time of the source timer instance.c*[\(SRS\\_Tm\\_00007\)](#page-14-0)*

error [TM\\_E\\_PARAM\\_POINTER](#page-27-6).c*[\(SRS\\_BSW\\_00323\)](#page-13-5)*

timer instance.c*[\(SRS\\_Tm\\_00006\)](#page-13-2)*

An example for a ShiftTimer function is: [Tm\\_ShiftTimer1us32bit](#page-37-4)

<span id="page-21-6"></span>**[SWS\_Tm\_00013]** dThe ShiftTimer functions shall shift the reference time of the timer instance. This means, the value TimeValue shall be added to the reference time of the

**[SWS\_Tm\_00014]** dThe ShiftTimer functions shall perform proper wrap-around handling at adding (reference time + TimeValue), if the sum is greater than the maximum

Hint: Proper wrap-around handling can be achieved e.g. by following C code:

<sup>1</sup> TimerPtr->ui16RefTime = (uint16)(TimerPtr->ui16RefTime + TimeValue);

<sup>1</sup> TimerPtr->ui32RefTime = (uint32)(TimerPtr->ui32RefTime + TimeValue);

<sup>1</sup> TimerPtr->ui32RefTime = (uint32)(TimerPtr->ui32RefTime + TimeValue) \& (

**[SWS\_Tm\_00015]** dThe ShiftTimer functions with range 24bit shall limit the value of

<span id="page-21-4"></span>**[SWS\_Tm\_00016]** dIf development error detection for the Time Service module is enabled: If the value of the parameter TimeValue is greater than 0xFFFFFF, the Shift-Timer functions with range 24bit shall raise the error [TM\\_E\\_PARAM\\_VALUE](#page-27-7).c*[\(SRS\\_-](#page-13-5)*

<span id="page-21-2"></span>**[SWS\_Tm\_00017]** dThe ShiftTimer functions shall be reentrant, if the timer instances

<span id="page-21-5"></span>**[SWS\_Tm\_00018]** dIf development error detection for the Time Service module is enabled: If the pointer parameter is a null pointer, the ShiftTimer functions shall raise the

<span id="page-21-7"></span>**[SWS\_Tm\_00019]** dThe SyncTimer functions shall synchronize two timer instances. This means, the reference time of the destination timer instance shall be set to the

<span id="page-21-3"></span>**[SWS\_Tm\_00020]** dThe SyncTime functions shall be reentrant, if the destination timer

22 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-22-3"></span>**[SWS\_Tm\_00021]** dIf development error detection for the Time Service module is enabled: If a pointer parameter is a null pointer, the SyncTimer functions shall raise the

The service BusyWait performs busy waiting (active waiting) by polling with a guaranteed minimum waiting time. The BusyWait service should be used instead of own

• "loops" or "nop instructions" are used instead of hardware timers, see chapter

Note: The specification of the BusyWait functions considers the theory of quantization

Note: Because the BusyWait service is based on polling, the user of the BusyWait

The service is available for Predef Timers with tick duration 1µs. The waiting time is

<span id="page-22-5"></span>**[SWS\_Tm\_00022]** dThe BusyWait functions shall perform busy waiting for the mini-

<span id="page-22-6"></span>**[SWS\_Tm\_00023]** dThe BusyWait functions shall not disable the interrupts. This means the real waiting time may be greater than the desired waiting time.c*[\(SRS\\_-](#page-14-1)*

<span id="page-22-7"></span>**[SWS\_Tm\_00024]** dThe BusyWait functions shall guarantee the minimum waiting. This means, n+1 ticks must be observed to ensure that an interval of at least n ticks

<span id="page-22-2"></span>**[SWS\_Tm\_00025]** dThe BusyWait functions shall be reentrant.c*[\(SRS\\_BSW\\_00312\)](#page-13-3)*

<span id="page-22-4"></span>**[SWS\_Tm\_00066]** dWhen an error is detected, the BusyWait functions shall return

Because the BusyWait services are based on polling, the user of a BusyWait service

23 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

E\_NOT\_OK and shall abort "waiting" immediately.c*[\(SRS\\_BSW\\_00369\)](#page-13-4)*

<span id="page-22-1"></span>**7.1.10.1 Unintentional behaviour of BusyWait services**

This chapter has to be considered on user software level.

is responsible for avoiding unintentional behaviour.

service is responsible for avoiding unintentional behaviour, see chapter [7.1.10.1.](#page-22-1)

restricted to 8 bits (255µs) to prevent long time blocking of code execution.

mum time passed by the parameter [WaitingTimeMin](#page-38-5).c*[\(SRS\\_Tm\\_00008\)](#page-14-1)*

An example for a BusyWait function is: [Tm\\_BusyWait1us32bit](#page-38-4)

implementations on user software level to avoid risks of bad implementations.

error [TM\\_E\\_PARAM\\_POINTER](#page-27-6).c*[\(SRS\\_BSW\\_00323\)](#page-13-5)*

• minimum waiting time is not guaranteed

<span id="page-22-0"></span>**7.1.10 Service BusyWait**

Risks may be:

[1.1](#page-7-0)

*[Tm\\_00008\)](#page-14-1)*

has passed.c*[\(SRS\\_Tm\\_00008\)](#page-14-1)*

error, see chapter [7.1.4.](#page-18-0)

Tm\_BusyWait1us16bit(50); /\* Wait for 50us \*/

Example of unintentional behaviour:

16-bit base timer value in µs

2 2 Task goes in state Ready 21055 21055 Task still in state Ready

65536 0 Task still in state Ready

Wait service has to check:

• the task scheduling

Ready) for more than 71 minutes.

<span id="page-23-0"></span>**7.1.11 Configuration of API services**

configuration parameters in chapter [10.](#page-43-0)

SyncTimer.c*[\(SRS\\_Tm\\_00003\)](#page-13-7)*

Action

[BusyWait1us24bit](#page-35-4), [Tm\\_BusyWait1us32bit](#page-38-4))

• whether the user software is tolerant of such problems

65535 65535 Task still in state Ready, wrap-around of timer value with next tick

65559 23 Task goes in state Running again. Problem: Busy wait service does not return

• whether an interrupt or resource lock is necessary on user software level

By using the service [Tm\\_BusyWait1us32bit](#page-38-4) a problem as described above can only occur, if a task which calls the busy wait service is preempted (not executed, in state

The Time Service module allows to configure which Predef Timers are enabled, see

<span id="page-23-1"></span>**[SWS\_Tm\_00026]** dFor each Predef Timer enabled by configuration the following set of API services shall be available: ResetTimer, GetTimeSpan, ShiftTimer,

<span id="page-23-2"></span>**[SWS\_Tm\_00027]** dFor each Predef Timer with tick duration 1µs enabled by configu-

24 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

Example of configuration parameter: [TmEnablePredefTimer1us16bit](#page-45-0)

ration the API service BusyWait shall be available.c*[\(SRS\\_Tm\\_00003\)](#page-13-7)*

although 65559µs (> 50µs) elapsed since calling.

To ensure correct behavior under every possible circumstance, the user of the Busy-

• which Busy wait service is required/sufficient ([Tm\\_BusyWait1us16bit](#page-33-4), [Tm\\_-](#page-35-4)

0 0 Task is in state Running Call of service

Elapsed time in

µs

<span id="page-24-0"></span>**7.2 Module initialization**

<span id="page-24-1"></span>**7.3 Sample code of use cases**

Sometimes execution time of code shall be measured.

<sup>6</sup> uint32 RunTimeIsr1\_us; /\* Gross runtime of Isr1 \*/

<sup>10</sup> (void)Tm\_ResetTimer1us24bit(&TimerIsr1);

<sup>16</sup> (void)Tm\_ResetTimer1us24bit(&TimerTask100ms);

<sup>4</sup> Tm\_PredefTimer1us24bitType TimerIsr1; /\* Define timer instance \*/ <sup>5</sup> Tm\_PredefTimer1us24bitType TimerTask100ms; /\* Define timer instance \*/

<sup>7</sup> uint32 RunTimeTask100ms\_us; /\* Gross runtime of Task100ms \*/

<sup>12</sup> (void)Tm\_GetTimeSpan1us24bit(&TimerIsr1, &RunTimeIsr1\_us);

tionality nearly independently from the cycle time of the calling task.

<sup>18</sup> (void)Tm\_GetTimeSpan1us24bit(&TimerTask100ms, &RunTimeTask100ms\_us);

By implementing a time based state machine it is possible to realize time based func-

25 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

scribed in chapter [1.1.](#page-7-0)

Sample code: <sup>1</sup> #include "Os.h" <sup>2</sup> #include "Tm.h"

<sup>9</sup> ISR(Isr1) {

<sup>11</sup> /\* Code \*/

<sup>17</sup> /\* Code \*/

Sample code: <sup>1</sup> #include "Os.h"

<sup>15</sup> TASK(Task100ms) {

<sup>19</sup> (void)TerminateTask();

<span id="page-24-3"></span>**7.3.2 Time based state machine**

3

8

<sup>13</sup> } 14

<sup>20</sup> }

<span id="page-24-2"></span>**7.3.1 Time measurement**

[7.1.1.](#page-15-2)

There is no requirement for an init function (Tm\_Init). No variables (e.g. states) or hardware resources have to be initialized by the Time Service module. All GPT Predef Timers required by the Time Service module (assumed to be configured correct) run automatically whenwever possible. This is ensured by the GPT driver, see chapter

This chapter contains example code of use cases in addition to the use cases de-

#include "Tm.h"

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

<span id="page-25-0"></span>**7.3.3 Timeout supervision**

Sample code:

#include "Tm.h"

#include "Register.h"

 #define MY\_INIT 0 #define MY\_WAIT1 1 #define MY\_WAIT2 2

uint8\_least State = MY\_INIT;

 uint32 WaitingTime1\_us = 500000u; /\* 500ms \*/ uint32 WaitingTime2\_us = 250000u; /\* 250ms \*/

(void)Tm\_GetTimeSpan1us24bit(&Timer, &Time\_us);

Tm\_ShiftTimer1us24bit(&Timer, WaitingTime1\_us);

(void)Tm\_GetTimeSpan1us24bit(&Timer, &Time\_us);

Tm\_ShiftTimer1us24bit(&Timer, WaitingTime2\_us);

reaction is expected within certain but short time frame.

Tm\_PredefTimer1us32bitType Timer1; /\* Define timer instance \*/

In case of hardware accessing MCAL driver, sometimes it is necessary that a hardware

26 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

(void)Tm\_ResetTimer1us24bit(&Timer);

if (Time\_us >= WaitingTime1\_us) {

if (Time\_us >= WaitingTime2\_us) {

static Tm\_PredefTimer1us24bitType Timer; /\* Define timer instance \*/

 uint16 StatusRegisterBit0; uint32 TimeElapsed\_us;

void SampleFunction(void) {

<span id="page-26-0"></span>**7.3.4 Busy waiting**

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

(void)Tm\_BusyWait1us32bit(50);

case CANIF\_TRCV\_MODE\_STANDBY: {

SetPinEnableHigh();

SetPinEnableLow();

<span id="page-26-1"></span>**7.4 Version check**

(void)Tm\_ResetTimer1us32bit(&Timer1);

StatusRegisterBit0 = HW\_STATUS\_REG & 0x0001u;

(void)Tm\_GetTimeSpan1us32bit(&Timer1, &TimeElapsed\_us);

&& (TimeElapsed\_us <= 40) /\* Timeout 40us \*/);

} while ( (StatusRegisterBit0 != 0x0001u) /\* Wait until bit 0 is set\*/

In case of hardware accessing MCAL driver, sometimes it is necessary that a certain

Std\_ReturnType CanTrcv\_SetOpMode(uint8 Transceiver, CanIf\_TrcvModeType

/\* Busy waiting: 50us (for TJA1054: at least 50us) \*/

Please refer to chapter "Version Check" in SWS\_BSWGeneral.

27 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

}

}

}

 } }

}

do {

<span id="page-27-0"></span>**7.5 Error classification**

<span id="page-27-1"></span>**7.5.1 Development Errors**

<span id="page-27-2"></span>**7.5.2 Runtime Errors**

[WARE\\_TIMER](#page-27-8).c*()*

<span id="page-27-3"></span>**7.5.3 Transient Faults**

There are no transient faults.

<span id="page-27-4"></span>**7.5.4 Production Errors**

ly/more in detail.c*()*

c*()*

c*()*

**[SWS\_Tm\_00063]** dWhen an error occurs the corresponding Time Service function shall return without any action, unless it is specified for the specific function different-

<span id="page-27-7"></span><span id="page-27-6"></span>*Type of error Related error code Error value* API parameter checking: invalid pointer TM\_E\_PARAM\_POINTER 0x01 API parameter checking: invalid value TM\_E\_PARAM\_VALUE 0x02

<span id="page-27-5"></span>**[SWS\_Tm\_00030]** dAdditional errors that are detected because of specific implementation shall be added in the specific implementation specification. The classification

and enumeration shall be compatible to the errors listed.c*[\(SRS\\_BSW\\_00337\)](#page-13-8)*

<span id="page-27-8"></span>*Type of error Related error code Error value* Access to underlying hardware timer failed TM\_E\_HARDWARE\_TIMER 0x03

**[SWS\_Tm\_00064]** dIf the underlying GPT driver service returns E\_NOT\_OK, the functions ResetTimer, GetTimeSpan and BusyWait shall raise the error [TM\\_E\\_HARD-](#page-27-8)

28 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**[SWS\_Tm\_00067] Definiton of runtime errors in module Tm** d

No production errors are defined for the Time Service module.

**[SWS\_Tm\_00028] Definiton of development errors in module Tm** d

<span id="page-28-0"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

29 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-29-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

<span id="page-29-7"></span>**[SWS\_Tm\_00031] Definition of imported datatypes of module Tm** d

<span id="page-29-5"></span>Std\_Types.h Std\_VersionInfoType

<span id="page-29-8"></span>**[SWS\_Tm\_00032] Definition of datatype Tm\_PredefTimer1us16bitType** d

<span id="page-29-9"></span>**[SWS\_Tm\_00033] Definition of datatype Tm\_PredefTimer1us24bitType** d

*Description* Data type of Time Service Predef Timer 1us24bit. The structure contains the reference time.

30 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

*Description* Data type of Time Service Predef Timer 1us16bit. The structure contains the reference time.

*Module Header File Imported Type* Gpt Gpt.h Gpt\_PredefTimerType Std Std\_Types.h Std\_ReturnType

<span id="page-29-1"></span>**8.1 Imported types**

c*[\(SRS\\_BSW\\_00348\)](#page-13-9)*

<span id="page-29-2"></span>**8.2 Type Definitions**

*Kind* Structure

*Kind* Structure

*Available via* Tm.h

c*[\(SRS\\_Tm\\_00001\)](#page-13-10)*

*Available via* Tm.h

c*[\(SRS\\_Tm\\_00001\)](#page-13-10)*

<span id="page-29-3"></span>**8.2.1 Tm\_PredefTimer1us16bitType**

*Name* Tm\_PredefTimer1us16bitType

<span id="page-29-4"></span>**8.2.2 Tm\_PredefTimer1us24bitType**

<span id="page-29-6"></span>*Name* Tm\_PredefTimer1us24bitType

<span id="page-30-0"></span>**8.2.3 Tm\_PredefTimer1us32bitType**

<span id="page-30-4"></span>*Name* Tm\_PredefTimer1us32bitType

<span id="page-30-1"></span>**8.2.4 Tm\_PredefTimer100us32bitType**

<span id="page-30-5"></span>*Name* Tm\_PredefTimer100us32bitType

*Kind* Structure

*Kind* Structure

<span id="page-30-2"></span>**8.3 Function definitions**

*Service Name* Tm\_GetVersionInfo

*Syntax* void Tm\_GetVersionInfo (

)

*Description* Returns the version information of this module.

<span id="page-30-3"></span>**8.3.1 Tm\_GetVersionInfo**

*Service ID [hex]* 0x1

*Return value* None

*Available via* Tm.h

c*[\(SRS\\_BSW\\_00407\)](#page-13-11)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* Tm.h

c*[\(SRS\\_Tm\\_00001\)](#page-13-10)*

*Available via* Tm.h

c*[\(SRS\\_Tm\\_00001\)](#page-13-10)*

<span id="page-30-8"></span>**[SWS\_Tm\_00034] Definition of datatype Tm\_PredefTimer1us32bitType** d

*Description* Data type of Time Service Predef Timer 1us32bit. The structure contains the reference time.

<span id="page-30-9"></span>**[SWS\_Tm\_00035] Definition of datatype Tm\_PredefTimer100us32bitType** d

<span id="page-30-7"></span>**[SWS\_Tm\_00036] Definition of API function Tm\_GetVersionInfo** d

<span id="page-30-10"></span>Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

<span id="page-30-6"></span>**[SWS\_Tm\_00037]** dIf development error detection for the Time Service module is enabled: If the parameter VersionInfoPtr is a null pointer, the function [Tm\\_GetVersion-](#page-30-10)

31 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

[Info](#page-30-10) shall raise the error [TM\\_E\\_PARAM\\_POINTER](#page-27-6).c*[\(SRS\\_BSW\\_00323\)](#page-13-5)*

*Description* Data type of Time Service Predef Timer 100µs32bit. The structure contains the reference time.

<span id="page-31-0"></span>**8.3.2 Tm\_ResetTimer1us16bit**

*Service ID [hex]* 0x2

*Parameters (in)* None *Parameters (inout)* None

*Available via* Tm.h

*Service ID [hex]* 0x3

*Parameters (inout)* None

*Available via* Tm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-31-1"></span>**8.3.3 Tm\_GetTimeSpan1us16bit**

*Service Name* Tm\_GetTimeSpan1us16bit

)

*Sync/Async* Synchronous

*Service Name* Tm\_ResetTimer1us16bit

)

*Syntax* Std\_ReturnType Tm\_ResetTimer1us16bit (

*Reentrancy* Reentrant but not for the same timer instance

*Description* Resets a timer instance (user point of view).

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00004,](#page-13-12) [SRS\\_BSW\\_00369\)](#page-13-4)*

*Syntax* Std\_ReturnType Tm\_GetTimeSpan1us16bit (

uint16\* TimeSpanPtr

*Description* Delivers the time difference (current time - reference time).

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00005,](#page-13-6) [SRS\\_BSW\\_00369\)](#page-13-4)*

<span id="page-31-2"></span>**[SWS\_Tm\_00038] Definition of API function Tm\_ResetTimer1us16bit** d

<span id="page-31-4"></span>[Tm\\_PredefTimer1us16bitType\\*](#page-29-5) TimerPtr

*Parameters (out)* TimerPtr Pointer to a timer instance defined by the user.

<span id="page-31-3"></span>**[SWS\_Tm\_00039] Definition of API function Tm\_GetTimeSpan1us16bit** d

*Parameters (in)* TimerPtr Pointer to a timer instance defined by the user.

*Parameters (out)* TimeSpanPtr Pointer to time span destination data in RAM

[const Tm\\_PredefTimer1us16bitType\\*](#page-29-5) TimerPtr,

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

32 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-32-0"></span>**8.3.4 Tm\_ShiftTimer1us16bit**

*Service ID [hex]* 0x4

*Parameters (out)* None *Return value* None

*Available via* Tm.h

*Service ID [hex]* 0x5

*Parameters (inout)* None

*Return value* None

*Available via* Tm.h

*Sync/Async* Synchronous

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00006\)](#page-13-2)*

*Service Name* Tm\_SyncTimer1us16bit

*Syntax* void Tm\_SyncTimer1us16bit (

*Reentrancy* Reentrant but not for the same destination timer instance

)

*Description* Synchronizes two timer instances.

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00007\)](#page-14-0)*

<span id="page-32-1"></span>**8.3.5 Tm\_SyncTimer1us16bit**

*Sync/Async* Synchronous

*Service Name* Tm\_ShiftTimer1us16bit

*Syntax* void Tm\_ShiftTimer1us16bit (

*Reentrancy* Reentrant but not for the same timer instance

*Description* Shifts the reference time of the timer instance.

)

uint16 TimeValue

<span id="page-32-2"></span>**[SWS\_Tm\_00040] Definition of API function Tm\_ShiftTimer1us16bit** d

[Tm\\_PredefTimer1us16bitType\\*](#page-29-5) TimerPtr,

*Parameters (in)* TimeValue Time value in µs, the reference time has to be shifted. *Parameters (inout)* TimerPtr Pointer to a timer instance defined by the user.

<span id="page-32-3"></span>**[SWS\_Tm\_00041] Definition of API function Tm\_SyncTimer1us16bit** d

[Tm\\_PredefTimer1us16bitType\\*](#page-29-5) TimerDstPtr, [const Tm\\_PredefTimer1us16bitType\\*](#page-29-5) TimerSrcPtr

*Parameters (in)* TimerSrcPtr Pointer to the source timer instance defined by the user.

*Parameters (out)* TimerDstPtr Pointer to the destination timer instance defined by the user.

33 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-33-0"></span>**8.3.6 Tm\_BusyWait1us16bit**

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None

*Available via* Tm.h

BusyWait.

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00008\)](#page-14-1)*

<span id="page-33-1"></span>**8.3.7 Tm\_ResetTimer1us24bit**

*Service ID [hex]* 0x7

*Parameters (in)* None *Parameters (inout)* None

*Available via* Tm.h

*Sync/Async* Synchronous

*Service Name* Tm\_ResetTimer1us24bit

)

*Syntax* Std\_ReturnType Tm\_ResetTimer1us24bit (

*Reentrancy* Reentrant but not for the same timer instance

*Description* Resets a timer instance (user point of view).

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00004,](#page-13-12) [SRS\\_BSW\\_00369\)](#page-13-4)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Tm\_BusyWait1us16bit

)

*Syntax* Std\_ReturnType Tm\_BusyWait1us16bit (

<span id="page-33-4"></span>uint8 WaitingTimeMin

*Parameters (in)* WaitingTimeMin Minimum waiting time in microseconds.

*Description* Performs busy waiting by polling with a guaranteed minimum waiting time.

<span id="page-33-2"></span>**[SWS\_Tm\_00043] Definition of API function Tm\_ResetTimer1us24bit** d

[Tm\\_PredefTimer1us24bitType\\*](#page-29-6) TimerPtr

*Parameters (out)* TimerPtr Pointer to a timer instance defined by the user.

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

34 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

Note: Because the BusyWait service is based on polling, the user of the BusyWait service is responsible for avoiding unintentional behaviour, see chapter [7.1.10](#page-22-0) Service

no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-33-3"></span>**[SWS\_Tm\_00042] Definition of API function Tm\_BusyWait1us16bit** d

<span id="page-34-0"></span>**8.3.8 Tm\_GetTimeSpan1us24bit**

*Service ID [hex]* 0x8

*Parameters (inout)* None

*Available via* Tm.h

*Service ID [hex]* 0x9

*Parameters (out)* None *Return value* None

*Available via* Tm.h

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00006\)](#page-13-2)*

*Sync/Async* Synchronous

<span id="page-34-1"></span>**8.3.9 Tm\_ShiftTimer1us24bit**

*Service Name* Tm\_ShiftTimer1us24bit

*Syntax* void Tm\_ShiftTimer1us24bit (

*Reentrancy* Reentrant but not for the same timer instance

*Description* Shifts the reference time of the timer instance.

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Tm\_GetTimeSpan1us24bit

)

*Syntax* Std\_ReturnType Tm\_GetTimeSpan1us24bit (

uint32\* TimeSpanPtr

*Description* Delivers the time difference (current time - reference time).

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00005,](#page-13-6) [SRS\\_BSW\\_00369\)](#page-13-4)*

uint32 TimeValue

<span id="page-34-2"></span>**[SWS\_Tm\_00044] Definition of API function Tm\_GetTimeSpan1us24bit** d

*Parameters (in)* TimerPtr Pointer to a timer instance defined by the user.

*Parameters (out)* TimeSpanPtr Pointer to time span destination data in RAM

<span id="page-34-3"></span>**[SWS\_Tm\_00045] Definition of API function Tm\_ShiftTimer1us24bit** d

*Parameters (inout)* TimerPtr Pointer to a timer instance defined by the user.

[Tm\\_PredefTimer1us24bitType\\*](#page-29-6) TimerPtr,

*Parameters (in)* TimeValue Time value in µs, the reference time has to be shifted. Range:

35 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

0-0xFFFFFF

[const Tm\\_PredefTimer1us24bitType\\*](#page-29-6) TimerPtr,

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-35-0"></span>**8.3.10 Tm\_SyncTimer1us24bit**

*Service ID [hex]* 0xa

*Parameters (inout)* None

*Return value* None

*Available via* Tm.h

*Service ID [hex]* 0xb

*Parameters (inout)* None *Parameters (out)* None

*Available via* Tm.h

BusyWait.

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00008\)](#page-14-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous

*Service Name* Tm\_SyncTimer1us24bit

*Syntax* void Tm\_SyncTimer1us24bit (

*Reentrancy* Reentrant but not for the same destination timer instance

)

*Description* Synchronizes two timer instances.

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00007\)](#page-14-0)*

*Service Name* Tm\_BusyWait1us24bit

)

*Syntax* Std\_ReturnType Tm\_BusyWait1us24bit (

<span id="page-35-4"></span>uint8 WaitingTimeMin

*Parameters (in)* WaitingTimeMin Minimum waiting time in microseconds.

*Description* Performs busy waiting by polling with a guaranteed minimum waiting time.

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

Note: Because the BusyWait service is based on polling, the user of the BusyWait service is responsible for avoiding unintentional behaviour, see chapter [7.1.10](#page-22-0) Service

36 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-35-1"></span>**8.3.11 Tm\_BusyWait1us24bit**

<span id="page-35-2"></span>**[SWS\_Tm\_00046] Definition of API function Tm\_SyncTimer1us24bit** d

[Tm\\_PredefTimer1us24bitType\\*](#page-29-6) TimerDstPtr, [const Tm\\_PredefTimer1us24bitType\\*](#page-29-6) TimerSrcPtr

*Parameters (in)* TimerSrcPtr Pointer to the source timer instance defined by the user.

<span id="page-35-3"></span>**[SWS\_Tm\_00047] Definition of API function Tm\_BusyWait1us24bit** d

*Parameters (out)* TimerDstPtr Pointer to the destination timer instance defined by the user.

<span id="page-36-0"></span>**8.3.12 Tm\_ResetTimer1us32bit**

*Service ID [hex]* 0xc

*Parameters (in)* None *Parameters (inout)* None

*Available via* Tm.h

*Service ID [hex]* 0xd

*Parameters (inout)* None

*Available via* Tm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-36-1"></span>**8.3.13 Tm\_GetTimeSpan1us32bit**

*Service Name* Tm\_GetTimeSpan1us32bit

)

*Sync/Async* Synchronous

*Service Name* Tm\_ResetTimer1us32bit

)

*Syntax* Std\_ReturnType Tm\_ResetTimer1us32bit (

*Reentrancy* Reentrant but not for the same timer instance

*Description* Resets a timer instance (user point of view).

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00004,](#page-13-12) [SRS\\_BSW\\_00369\)](#page-13-4)*

*Syntax* Std\_ReturnType Tm\_GetTimeSpan1us32bit (

uint32\* TimeSpanPtr

*Description* Delivers the time difference (current time - reference time).

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00005,](#page-13-6) [SRS\\_BSW\\_00369\)](#page-13-4)*

<span id="page-36-2"></span>**[SWS\_Tm\_00048] Definition of API function Tm\_ResetTimer1us32bit** d

<span id="page-36-5"></span>[Tm\\_PredefTimer1us32bitType\\*](#page-30-4) TimerPtr

*Parameters (out)* TimerPtr Pointer to a timer instance defined by the user.

<span id="page-36-3"></span>**[SWS\_Tm\_00049] Definition of API function Tm\_GetTimeSpan1us32bit** d

*Parameters (in)* TimerPtr Pointer to a timer instance defined by the user.

*Parameters (out)* TimeSpanPtr Pointer to time span destination data in RAM

<span id="page-36-6"></span>[const Tm\\_PredefTimer1us32bitType\\*](#page-30-4) TimerPtr,

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

37 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-36-7"></span>no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

<span id="page-36-4"></span>no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-37-0"></span>**8.3.14 Tm\_ShiftTimer1us32bit**

*Service ID [hex]* 0xe

*Parameters (out)* None *Return value* None

*Available via* Tm.h

*Service ID [hex]* 0xf

*Parameters (inout)* None

*Return value* None

*Available via* Tm.h

*Sync/Async* Synchronous

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00006\)](#page-13-2)*

<span id="page-37-1"></span>**8.3.15 Tm\_SyncTimer1us32bit**

*Service Name* Tm\_SyncTimer1us32bit

*Syntax* void Tm\_SyncTimer1us32bit (

*Reentrancy* Reentrant but not for the same destination timer instance

)

*Description* Synchronizes two timer instances.

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00007\)](#page-14-0)*

*Sync/Async* Synchronous

*Service Name* Tm\_ShiftTimer1us32bit

*Syntax* void Tm\_ShiftTimer1us32bit (

*Reentrancy* Reentrant but not for the same timer instance

*Description* Shifts the reference time of the timer instance.

)

uint32 TimeValue

<span id="page-37-2"></span>**[SWS\_Tm\_00050] Definition of API function Tm\_ShiftTimer1us32bit** d

<span id="page-37-4"></span>[Tm\\_PredefTimer1us32bitType\\*](#page-30-4) TimerPtr,

*Parameters (in)* TimeValue Time value in µs, the reference time has to be shifted. *Parameters (inout)* TimerPtr Pointer to a timer instance defined by the user.

<span id="page-37-3"></span>**[SWS\_Tm\_00051] Definition of API function Tm\_SyncTimer1us32bit** d

<span id="page-37-5"></span>[Tm\\_PredefTimer1us32bitType\\*](#page-30-4) TimerDstPtr, [const Tm\\_PredefTimer1us32bitType\\*](#page-30-4) TimerSrcPtr

*Parameters (in)* TimerSrcPtr Pointer to the source timer instance defined by the user.

*Parameters (out)* TimerDstPtr Pointer to the destination timer instance defined by the user.

38 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-38-0"></span>**8.3.16 Tm\_BusyWait1us32bit**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Tm.h

*Service ID [hex]* 0x11

*Parameters (in)* None *Parameters (inout)* None

*Available via* Tm.h

*Sync/Async* Synchronous

BusyWait.

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00008\)](#page-14-1)*

<span id="page-38-1"></span>**8.3.17 Tm\_ResetTimer100us32bit**

*Service Name* Tm\_ResetTimer100us32bit

)

*Syntax* Std\_ReturnType Tm\_ResetTimer100us32bit (

*Reentrancy* Reentrant but not for the same timer instance

*Description* Resets a timer instance (user point of view).

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00004,](#page-13-12) [SRS\\_BSW\\_00369\)](#page-13-4)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Tm\_BusyWait1us32bit

)

*Syntax* Std\_ReturnType Tm\_BusyWait1us32bit (

<span id="page-38-4"></span>uint8 WaitingTimeMin

*Parameters (in)* WaitingTimeMin Minimum waiting time in microseconds.

*Description* Performs busy waiting by polling with a guaranteed minimum waiting time.

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

Note: Because the BusyWait service is based on polling, the user of the BusyWait service is responsible for avoiding unintentional behaviour, see chapter [7.1.10](#page-22-0) Service

<span id="page-38-2"></span>**[SWS\_Tm\_00053] Definition of API function Tm\_ResetTimer100us32bit** d

[Tm\\_PredefTimer100us32bitType\\*](#page-30-5) TimerPtr

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

39 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

*Parameters (out)* TimerPtr Pointer to a timer instance defined by the user.

<span id="page-38-5"></span>no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-38-3"></span>**[SWS\_Tm\_00052] Definition of API function Tm\_BusyWait1us32bit** d

<span id="page-39-0"></span>**8.3.18 Tm\_GetTimeSpan100us32bit**

*Service Name* Tm\_GetTimeSpan100us32bit

)

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Available via* Tm.h

*Service ID [hex]* 0x13

*Parameters (out)* None *Return value* None

*Available via* Tm.h

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00006\)](#page-13-2)*

*Sync/Async* Synchronous

<span id="page-39-1"></span>**8.3.19 Tm\_ShiftTimer100us32bit**

*Service Name* Tm\_ShiftTimer100us32bit

)

*Syntax* void Tm\_ShiftTimer100us32bit (

*Reentrancy* Reentrant but not for the same timer instance

*Description* Shifts the reference time of the timer instance.

uint32 TimeValue

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType Tm\_GetTimeSpan100us32bit (

uint32\* TimeSpanPtr

*Description* Delivers the time difference (current time - reference time).

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00005,](#page-13-6) [SRS\\_BSW\\_00369\)](#page-13-4)*

*Parameters (in)* TimerPtr Pointer to a timer instance defined by the user.

*Parameters (out)* TimeSpanPtr Pointer to time span destination data in RAM

<span id="page-39-3"></span>**[SWS\_Tm\_00055] Definition of API function Tm\_ShiftTimer100us32bit** d

[Tm\\_PredefTimer100us32bitType\\*](#page-30-5) TimerPtr,

*Parameters (in)* TimeValue Time value in unit 100µs, the reference time has to be shifted.

40 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

*Parameters (inout)* TimerPtr Pointer to a timer instance defined by the user.

<span id="page-39-2"></span>**[SWS\_Tm\_00054] Definition of API function Tm\_GetTimeSpan100us32bit** d

[const Tm\\_PredefTimer100us32bitType\\*](#page-30-5) TimerPtr,

*Return value* Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and

no development error has been detected

E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-40-0"></span>**8.3.20 Tm\_SyncTimer100us32bit**

*Service Name* Tm\_SyncTimer100us32bit

)

*Description* Synchronizes two timer instances.

c*[\(SRS\\_Tm\\_00001,](#page-13-10) [SRS\\_Tm\\_00007\)](#page-14-0)*

<span id="page-40-1"></span>**8.4 Call-back Notifications**

<span id="page-40-2"></span>**8.5 Scheduled functions**

<span id="page-40-3"></span>**8.6 Expected Interfaces**

<span id="page-40-4"></span>**8.6.1 Mandatory Interfaces**

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Return value* None

*Available via* Tm.h

None.

None.

the module.

*Sync/Async* Synchronous

*Syntax* void Tm\_SyncTimer100us32bit (

*Reentrancy* Reentrant but not for the same destination timer instance

In this chapter all interfaces required from other modules are listed.

This chapter defines all interfaces, which are required to fulfill the core functionality of

41 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-40-5"></span>**[SWS\_Tm\_00056] Definition of API function Tm\_SyncTimer100us32bit** d

[Tm\\_PredefTimer100us32bitType\\*](#page-30-5) TimerDstPtr, [const Tm\\_PredefTimer100us32bitType\\*](#page-30-5) TimerSrcPtr

*Parameters (in)* TimerSrcPtr Pointer to the source timer instance defined by the user.

*Parameters (out)* TimerDstPtr Pointer to the destination timer instance defined by the user.

been configured then this callout shall be called.

<span id="page-41-2"></span>**[SWS\_Tm\_00057] Definition of mandatory interfaces in module Tm** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Gpt\_GetPredefTimerValue Gpt.h Delivers the current value of the desired GPT Predef

This chapter defines all interfaces, which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kinds of inter-

42 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**[SWS\_Tm\_00060] Definition of optional interfaces in module Tm** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

Timer.

*API Function Header File Description*

c*[\(SRS\\_Tm\\_00002\)](#page-13-1)*

of the module.

c*()*

None.

<span id="page-41-0"></span>**8.6.2 Optional Interfaces**

<span id="page-41-1"></span>**8.6.3 Configurable Interfaces**

faces is not fixed because they are configurable.

<span id="page-42-0"></span>**9 Sequence diagrams**

<span id="page-42-1"></span>**9.1 Tm Normal Operation**

---- - - - - ---- -

---- - - -

 -

 -

 -

 -

 -

 -  -

 -

 -

 -

 -

 - - 

Tm\_GetTimeSpan1us32bit(&Timer1, &TimeSpan1)

 - -

Tm\_GetTimeSpan1us32bit(&Timer2, &TimeSpan2)

 ---- - -

Tm\_ShiftTimer1us32bit(&Timer1, TimeSpan1)

 - -

Tm\_GetTimeSpan1us32bit(&Timer1, &TimeSpan3)

 - -

Tm\_GetTimeSpan1us32bit(&Timer2, &TimeSpan4)

Tm User «module»

Tm\_ResetTimer1us32bit(&Timer1)

Tm\_SyncTimer1us32bit(&Timer2, &Timer1)

Tm

 -

 -

**Figure 9.1: Sequence diagram "Tm\_Normal\_Operation"**

43 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

AUTOSAR CP R23-11

«module» Gpt

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

<span id="page-43-0"></span>**10 Configuration specification**

<span id="page-43-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral.

<span id="page-43-3"></span>**10.2.1 Tm**

**Included Containers**

Tm.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-43-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-43-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-43-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-46-0) specifies published information of the module Tm.

<span id="page-43-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the Time Service module.

**Container Name Multiplicity Scope / Dependency**

[TmGeneral](#page-44-1) 1 General configuration of Time Service module.

44 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

of the parameters describe Chapter [7](#page-15-0) and Chapter [8.](#page-29-0)

**SWS Item [ECUC\_Tm\_00008]**

**Supported Config Variants** VARIANT-PRE-COMPILE

<span id="page-43-4"></span>**Module Name** Tm

**Post-Build Variant Support** false

TmDevErrorDetect: EcucBooleanParamDef defaultValue = false TmEnablePredefTimer1us16bit: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TmEnablePredefTimer1us24bit: EcucBooleanParamDef

TmEnablePredefTimer1us32bit: EcucBooleanParamDef

TmEnablePredefTimer100us32bit: EcucBooleanParamDef

> TmVersionInfoApi: EcucBooleanParamDef defaultValue = false

Tm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-44-0"></span>**10.2.2 TmGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [TmGeneral](#page-44-1)

**SWS Item [ECUC\_Tm\_00006]**

**Parameter Name** TmEnablePredefTimer100us32bit

**SWS Item [ECUC\_Tm\_00001]**

**SWS Item [ECUC\_Tm\_00002] Parameter Name** TmDevErrorDetect **Parent Container** [TmGeneral](#page-44-1)

**Type** EcucBooleanParamDef

**Description** General configuration of Time Service module.

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

45 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**Pre-compile time** X All Variants

**Container Name** TmGeneral **Parent Container** [Tm](#page-43-4)

TmGeneral: EcucParamConfContainerDef

<span id="page-44-1"></span>**Figure 10.1: Configuration Tm**

+container

4 **Description** Specifies if the Predef Timer 100µs32bit shall be enabled (functionality and set of API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Specifies if the Predef Timer 1µs16bit shall be enabled (functionality and set of API

**Link time** –

**Post-build time** –

**Description** Specifies if the Predef Timer 1µs24bit shall be enabled (functionality and set of API

**Link time** –

**Post-build time** –

**Description** Specifies if the Predef Timer 1µs32bit shall be enabled (functionality and set of API

5

46 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

services). ON or OFF.

<span id="page-45-0"></span>services). ON or OFF.

services). ON or OFF.

services). ON or OFF.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [TmGeneral](#page-44-1)

**Scope / Dependency** scope: ECU

**Parent Container** [TmGeneral](#page-44-1)

**Scope / Dependency** scope: ECU

**Parent Container** [TmGeneral](#page-44-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_Tm\_00005]**

**Type** EcucBooleanParamDef

**Parameter Name** TmEnablePredefTimer1us32bit

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Tm\_00004]**

**Type** EcucBooleanParamDef

**Parameter Name** TmEnablePredefTimer1us24bit

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Tm\_00003]**

**Type** EcucBooleanParamDef

**Parameter Name** TmEnablePredefTimer1us16bit

**Value Configuration Class**

**Type** EcucBooleanParamDef

4

**Link time** –

**Post-build time** –

**Description** Adds / removes the service Tm\_GetVersionInfo() from the code. ON or OFF.

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

47 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-46-0"></span>**10.3 Published Information**

**SWS Item [ECUC\_Tm\_00007] Parameter Name** TmVersionInfoApi **Parent Container** [TmGeneral](#page-44-1)

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-47-1"></span>**A Not applicable requirements**

*BSW\_00341, SRS\_BSW\_00334)*

<span id="page-47-0"></span>**[SWS\_Tm\_NA\_00059]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00344, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_- BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_- BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_- BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_- BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_- BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_- BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00335, SRS\_- BSW\_00353, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_BSW\_00439, SRS\_- BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_- BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_- BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_- BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_-*

48 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService

<span id="page-48-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R23-11**

<span id="page-48-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-48-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-48-4"></span>**B.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-48-1"></span>**B.1 Traceable item history of this document according to AU-**

49 of 49 Document ID 624: AUTOSAR\_CP\_SWS\_TimeService