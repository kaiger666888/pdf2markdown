1 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

**Document Title** Requirements on Time Service

**Document Change History**

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

requirements

Editorial changes

Initial release

Changed Document Status from

Add section 5 Requirements Tracing

New RS\_BRF\_ feature linked to all

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

**Document Identification No** 623

2 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

4 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

<span id="page-3-0"></span>**1 Scope of Document**

**Constraints**

This specification defines requirements of the BSW module Time Service.

First scope for specification of requirements on basic software modules is systems which are not safety relevant. For implementation of the basic software modules in safety relevant systems, it shall be checked if additional requirements are necessary.

5 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

<span id="page-4-0"></span>**2 Conventions to be used**

document are to be interpreted as:

of the specification.

specification.

Internet Engineering Task Force IETF).

specification due to legal issues.

choosing a different course.

feature the option provides.)

behavior described with this label.

the specification due to legal constraints.

specified in [1].

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

MUST NOT: This phrase means that the definition is an absolute prohibition of

may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

particular behavior is acceptable or even useful, but the full implications should

SHOULD: This word, or the adjective "RECOMMENDED", mean that there

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the

be understood and the case carefully weighed before implementing any

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

6 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

The Time Service module is part of the Services Layer. The module provides

Several "timer types" - so called "Time Service Predef Timers" - are available, if

The Time Service Predef Timers are based on so-called "GPT Predef Timers", which

The Time Service module does not use and distribute all features of the GPT driver.

All services are called by user ("polling mode"). Notifications are not supported.

Each Predef Timer has a predefined tick duration (physical time unit) and a predefined number of bits (physical range). By this, compatibility of time based functionality is ensured for all platforms which support the required Time Service

<span id="page-5-0"></span>**3 Functional Overview**

Time based state machine

Time measurement

Timeout supervision

Busy waiting

Predef Timers.

services for time based functionality. Use cases are:

supported by hardware and enabled by configuration.

are free running hardware timers, provided by the GPT driver.

The Time Service module is not the top of a "Timer Stack".

7 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

<span id="page-6-0"></span>**4 Acronyms, abbreviations and terms**

*Description*

this document.

Time Service Predef

Timer

*Term Description*

*Acronym / Abbreviation*

The acronyms and abbreviations defined in the table below have a local scope within

**Table 1: Acronyms and abbreviations**

GPT Predef Timer A GPT Predef Timer is a free running up counter provided by the GPT driver.

**Table 2: Terms**

Which GPT Predef Timer(s) are available depends on hardware (clock, hardware timers, prescaler, width of timer register, …) and configuration. A

A Time Service Predef Timer is a free running up counter with predefined physical time unit and range. The hardware timer functionality is based on the corresponding GPT Predef Timer. For each Predef Timer a set of API services is provided by the Time Service module. The user can instantiate any timers (only limited by available memory) and can use the instances

GPT Predef Timer has predefined physical time unit and range.

The terms defined in the table below have a local scope within this document.

completely independently of each other.

Reference time The reference time is a time value stored for each timer instance.

Timer instance A timer instance is a data object of an API data type.

SRS\_Tm\_00004, SRS\_Tm\_00005, SRS\_Tm\_00006, SRS\_Tm\_00007,

SRS\_Tm\_00001, SRS\_Tm\_00002, SRS\_Tm\_00003, SRS\_Tm\_00004, SRS\_Tm\_00005, SRS\_Tm\_00006, SRS\_Tm\_00007, SRS\_Tm\_00008

SRS\_Tm\_00001, SRS\_Tm\_00002, SRS\_Tm\_00003, SRS\_Tm\_00004, SRS\_Tm\_00005, SRS\_Tm\_00006, SRS\_Tm\_00007, SRS\_Tm\_00008

SRS\_Tm\_00008

8 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

<span id="page-7-0"></span>**5 Requirements Tracing**

RS\_BRF\_01056 AUTOSAR BSW modules shall

RS\_BRF\_01408 AUTOSAR shall provide a service

RS\_BRF\_01468 AUTOSAR services shall support

measurement

basic software layer

provide standardized interfaces

layer that is accessible from each

time services for relative time

**Requirement Description Satisfied by**

9 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

**6.1.1.1 [SRS\_Tm\_00001] Different types of Predef Timers shall be supported by** 

*Description:* The following types of Predef Timers shall be supported by the Time Service

16bit timer: To support 16bit hardware timers. 24bit timer: To support 24bit hardware timers. 32bit timer: To support 32bit hardware timers.

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

**6.1.1.2 [SRS\_Tm\_00002] The GPT Predef Timers shall be used as time base for** 

*Description:* The GPT Predef Timers shall be used as time base for the Predef Timers of

*Rationale:* The Time Service module has to use a driver module for hardware access

100µs32bit timer: covers automotive use cases (time span 4.9 days)

<span id="page-8-0"></span>**6 Requirements Specification**

**the Time Service module** 

*Rationale:* 1µs: high resolution timer.

module:

waiting

 Timer 1µs16bit Timer 1µs24bit Timer 1µs32bit Timer 100µs32bit

*Dependencies:* [SRS\_BSW\_00343] Specification and configuration of time

**the Predef Timers of the Time Service module** 

the Time Service module.

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01408, RS\_BRF\_01468)

*Use Case:* Read current timer value

⌋(RS\_BRF\_01408, RS\_BRF\_01468)

<span id="page-8-1"></span>**6.1 Functional Requirements**

<span id="page-8-2"></span>**6.1.1 General**

⌈

⌈

10 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

**6.1.2.1 [SRS\_Tm\_00003] The Time Service module shall make it possible to** 

*Description:* The Time Service module shall make it possible to configure which Predef

 Busy waiting, only for 1µs timers *Rationale:* To disable Predef Timers if not needed or related GPT Predef Timers not

For each enabled Predef Timer a set of API services shall be available:

**configure which Predef Timers are enabled** 

Timers are enabled.

available.

 Reset timer Get time span Shift timer

Synchronize timer

**6.1.4.1 [SRS\_Tm\_00004] The Time Service module shall provide a** 

*Description:* The Time Service module shall provide a synchronous service for each

can be used flexibly just like a library service. *Use Case:* Time measurement, time based state machine, timeout supervision, busy

Pointer to a timer instance defined by the user

enabled Predef Timer, to reset a timer instance. By this service a reference time is set, which is needed for further services. The service shall have the

Due to performance reasons, this service is required for each Predef Timer. A pointer is used (instead of an identifier) for referencing a timer instance to avoid user dependent configuration of module Time Service. So, the service

**synchronous service to reset a timer instance**

following parameter:

waiting

⌋(RS\_BRF\_01408, RS\_BRF\_01056, RS\_BRF\_01468)

<span id="page-9-0"></span>**6.1.2 Configuration**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

<span id="page-9-2"></span><span id="page-9-1"></span>**6.1.3 Initialization**

**6.1.4 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Rationale:* Basic functionality.

⌋(RS\_BRF\_01408, RS\_BRF\_01468)

⌈

⌈

11 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

*Description:* The Time Service module shall provide a synchronous service for each

**6.1.4.2 [SRS\_Tm\_00005] The Time Service module shall provide a** 

*Description:* The Time Service module shall provide a synchronous service for each

The service shall have the following parameter:

can be used flexibly just like a library service. *Use Case:* Time measurement, time based state machine, timeout supervision, busy

**synchronous service to shift the reference time of a timer instance** 

*Description:* The Time Service module shall provide a synchronous service for each

The service shall have the following parameters:

can be used flexibly just like a library service. *Use Case:* Measurement of the cycle time of a runnable piece of software without loss

Pointer to a timer instance defined by the user

Time value which has to be added to the reference time

Pointer to a timer instance defined by the user

enabled Predefined Timer, to get the time span. The time span is the time difference between the reference time and the current point in time.

Due to performance reasons, this service is required for each Predef Timer. A pointer is used (instead of an identifier) for referencing a timer instance to avoid user dependent configuration of module Time Service. So, the service

enabled Predef Timer, to shift the reference time of a timer instance. Shifting means to add a time value to the reference time to get a new reference time.

Due to performance reasons, this service is required for each Predef Timer. A pointer is used (instead of an identifier) for referencing a timer instance to avoid user dependent configuration of module Time Service. So, the service

enabled Predef Timer, to synchronize two timer instances. Synchronization means to set the reference time of a timer instance "Destination" to the

**synchronous service to get the time span** 

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* Extended functionality.

of accuracy

⌋(RS\_BRF\_01408, RS\_BRF\_01056, RS\_BRF\_01468)

**6.1.4.4 [SRS\_Tm\_00007] The Time Service module shall provide a** 

**synchronous service to synchronize two timer instances**

*Rationale:* Basic functionality.

waiting

⌋(RS\_BRF\_01408, RS\_BRF\_01056, RS\_BRF\_01468)

**6.1.4.3 [SRS\_Tm\_00006] The Time Service module shall provide a** 

reference time of a timer instance "Source". The service shall have the

 Pointer to a destination timer instance defined by the user Pointer to a source timer instance defined by the user

Due to performance reasons, this service is required for each Predef Timer. A pointer is used (instead of an identifier) for referencing a timer instance to avoid user dependent configuration of module Time Service. So, the service

enabled Predef Timer with tick duration 1µs to perform busy waiting (active waiting) by polling. The waiting time shall be restricted to 8 bits (255µs) to prevent long time blocking of code execution. The interrupts shall not be disabled, this means the real waiting time may be greater than the desired

Due to performance reasons, this service is required for each 1µs Predef

To reduce risk of bad implementation of busy waiting on user software level.

Timer. The service can be used flexibly just like a library service.

Access time to memory (bus width, wait states, ...)

Compiler version, compiler options, compiler optimizations

following parameters:

the same reference time.

**6.1.4.5 [SRS\_Tm\_00008] The Time Service module shall provide a** 

⌋(RS\_BRF\_01408, RS\_BRF\_01056, RS\_BRF\_01468)

waiting time.

⌋(RS\_BRF\_01408, RS\_BRF\_01056, RS\_BRF\_01468)

*Rationale:* Extended functionality.

can be used flexibly just like a library service. *Use Case:* Measurement of different time stamps (e.g. first call of some tasks) related to

**synchronous service with tick duration 1µs to perform busy waiting by** 

*Description:* The Time Service module shall provide a synchronous service for each

The service shall have the following parameter:

To ensure correct waiting time independent of:

Minimum waiting time

*Use Case:* Implementation of drivers (hardware dependant waiting times)

 CPU speed Pipeline effects Cache effects

*Rationale:* Extended functionality.

*Dependencies:* -- *Supporting Material:* --

**polling** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

12 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

13 of 13 Document ID 623: AUTOSAR\_SRS\_TimeService - AUTOSAR confidential -

<span id="page-12-0"></span>**7 References**

<span id="page-12-1"></span>**7.1 Deliverables of AUTOSAR**

[1] Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf