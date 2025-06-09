**Document Title** Requirements on Time Service

**Document Change History**

• No content changes

• Editorial changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

published

• Changed Document Status from Final to

• Add section 5 Requirements Tracing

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

1 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

**Document Identification No** 623

4

Administration • Initial release

2 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

• Editorial changes

requirements

• Editorial changes

• New RS\_BRF\_feature linked to all

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-13-0) 14

[6 References](#page-14-0) 15

[A Change history of AUTOSAR traceable items](#page-15-0) 16

[lease R24-11](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [A.1.1 Added Requirements in R24-11](#page-15-2) . . . . . . . . . . . . . . . . . 16 [A.1.2 Changed Requirements in R24-11](#page-15-3) . . . . . . . . . . . . . . . . 16 [A.1.3 Deleted Requirements in R24-11](#page-15-4) . . . . . . . . . . . . . . . . . 16

[lease R23-11](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [A.2.1 Added Requirements in R23-11](#page-15-6) . . . . . . . . . . . . . . . . . 16 [A.2.2 Changed Requirements in R23-11](#page-16-0) . . . . . . . . . . . . . . . . 17 [A.2.3 Deleted Requirements in R23-11](#page-16-1) . . . . . . . . . . . . . . . . . 17

[lease R22-11](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.3.1 Added Requirements in R22-11](#page-16-3) . . . . . . . . . . . . . . . . . 17 [A.3.2 Changed Requirements in R22-11](#page-17-0) . . . . . . . . . . . . . . . . 18 [A.3.3 Deleted Requirements in R22-11](#page-17-1) . . . . . . . . . . . . . . . . . 18

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-15-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-15-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-16-2)

4 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 General](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Configuration](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.3 Initialization](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.4 Normal Operation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

**Constraints**

This specification defines requirements of the BSW module Time Service.

First scope for specification of requirements on basic software modules is systems which are not safety relevant. For implementation of the basic software modules in safety relevant systems, it shall be checked if additional requirements are necessary.

5 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

([\[1\]](#page-14-1)).

Traceability ([\[1\]](#page-14-1)).

force of these words.

the specification.

different course.

this label.

provides.)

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

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

6 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-14-2).

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to Time Service that

GPT Predef Timer A GPT Predef Timer is a free running up counter provided by the GPT driver.

Time Service Predef Timer A Time Service Predef Timer is a free running up counter with predefined

independently of each other.

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

7 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

Reference time The reference time is a time value stored for each timer instance.

Timer instance A timer instance is a data object of an API data type.

Timer has predefined physical time unit and range.

Which GPT Predef Timer(s) are available depends on hardware (clock, hardware timers, prescaler, width of timer register, ...) and configuration. A GPT Predef

physical time unit and range. The hardware timer functionality is based on the corresponding GPT Predef Timer. For each Predef Timer a set of API services is provided by the Time Service module. The user can instantiate any timers (only

limited by available memory) and can use the instances completely

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

• Time measurement

• Timeout supervision

• Busy waiting

• Time based state machine

for time based functionality. Use cases are:

ported by hardware and enabled by configuration.

are free running hardware timers, provided by the GPT driver.

The Time Service module is **not** the top of a "Timer Stack".

This chapter describes all requirements driving the work to define the Time Service.

The Time Service module is part of the Services Layer. The module provides services

Several "timer types" - so called "Time Service Predef Timers" - are available, if sup-

Each Predef Timer has a predefined tick duration (physical time unit) and a predefined number of bits (physical range). By this, compatibility of time based functionality is ensured for all platforms which support the required Time Service Predef Timers.

The Time Service Predef Timers are based on so-called "GPT Predef Timers", which

The Time Service module does **not** use and distribute all features of the GPT driver.

8 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

All services are called by user ("polling mode"). Notifications are not supported.

<span id="page-8-0"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-13-1) [RS\\_BRF\\_01468](#page-13-2)

• Timer 1µs16bit • Timer 1µs24bit • Timer 1µs32bit • Timer 100µs32bit

1µs: high resolution timer.

16bit timer: To support 16bit hardware timers. 24bit timer: To support 24bit hardware timers. 32bit timer: To support 32bit hardware timers.

*Dependencies:* [SRS\_BSW\_00343] Specification and configuration of time

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

<span id="page-8-3"></span>**[SRS\_Tm\_00002] The GPT Predef Timers shall be used as time base for the**

*Description:* The GPT Predef Timers shall be used as time base for the Predef Timers of the

9 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

*Rationale:* The Time Service module has to use a driver module for hardware access

module:

waiting

**Predef Timers of the Time Service module**

*Use Case:* Read current timer value

–

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-13-1) [RS\\_BRF\\_01468](#page-13-2)

Time Service module.

–

<span id="page-8-2"></span>**[SRS\_Tm\_00001] Different types of Predef Timers shall be supported by the Time**

The following types of Predef Timers shall be supported by the Time Service

100µs32bit timer: covers automotive use cases (time span 4.9 days)

<span id="page-8-1"></span>**4.2.1 General**

**Service module**

*Description:*

*Rationale:*

*Supporting Material:*

c

d

c

d

<span id="page-9-2"></span>**[SRS\_Tm\_00003] The Time Service module shall make it possible to configure**

The Time Service module shall make it possible to configure which Predef

For each enabled Predef Timer a set of API services shall be available:

<span id="page-9-0"></span>**4.2.2 Configuration**

d

*Description:*

*Use Case:* – *Dependencies:* –

<span id="page-9-1"></span>**4.2.3 Initialization**

*Supporting Material:*

No content

c

**which Predef Timers are enabled**

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-13-1) [RS\\_BRF\\_01468](#page-13-2)

Timers are enabled.

• Synchronize timer

• Busy waiting, only for 1µs timers

*Rationale:* To disable Predef Timers if not needed or related GPT Predef Timers not

10 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

• Reset timer • Get time span • Shift timer

available.

–

<span id="page-10-1"></span>**[SRS\_Tm\_00004] The Time Service module shall provide a synchronous service**

The Time Service module shall provide a synchronous service for each enabled Predef Timer, to reset a timer instance. By this service a reference time is set, which is needed for further services. The service shall have the

Due to performance reasons, this service is required for each Predef Timer. A pointer is used (instead of an identifier) for referencing a timer instance to avoid user dependent configuration of module Time Service. So, the service can be

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-13-1) [RS\\_BRF\\_01056,](#page-13-3) [RS\\_BRF\\_01468](#page-13-2)

used flexibly just like a library service.

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-13-1) [RS\\_BRF\\_01056,](#page-13-3) [RS\\_BRF\\_01468](#page-13-2)

service shall have the following parameter:

used flexibly just like a library service.

Basic functionality.

waiting

• Pointer to a timer instance defined by the user

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

5

11 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

• Pointer to a timer instance defined by the user

*Use Case:* Time measurement, time based state machine, timeout supervision, busy

<span id="page-10-2"></span>**[SRS\_Tm\_00005] The Time Service module shall provide a synchronous service**

The Time Service module shall provide a synchronous service for each enabled Predefined Timer, to get the time span. The time span is the time difference between the reference time and the current point in time. The

Due to performance reasons, this service is required for each Predef Timer. A pointer is used (instead of an identifier) for referencing a timer instance to avoid user dependent configuration of module Time Service. So, the service can be

following parameter:

Basic functionality.

waiting

–

<span id="page-10-0"></span>**4.2.4 Normal Operation**

**to reset a timer instance**

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

c

d

*Dependencies:* –

**to get the time span**

4

<span id="page-11-0"></span>**[SRS\_Tm\_00006] The Time Service module shall provide a synchronous service**

The Time Service module shall provide a synchronous service for each enabled Predef Timer, to shift the reference time of a timer instance. Shifting means to add a time value to the reference time to get a new reference time.

Due to performance reasons, this service is required for each Predef Timer. A pointer is used (instead of an identifier) for referencing a timer instance to avoid user dependent configuration of module Time Service. So, the service can be

The Time Service module shall provide a synchronous service for each enabled Predef Timer, to synchronize two timer instances. Synchronization means to set the reference time of a timer instance "Destination" to the reference time of a timer instance "Source". The service shall have the following parameters:

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-13-1) [RS\\_BRF\\_01056,](#page-13-3) [RS\\_BRF\\_01468](#page-13-2)

used flexibly just like a library service.

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-13-1) [RS\\_BRF\\_01056,](#page-13-3) [RS\\_BRF\\_01468](#page-13-2)

The service shall have the following parameters: • Pointer to a timer instance defined by the user

• Time value which has to be added to the reference time

*Use Case:* Measurement of the cycle time of a runnable piece of software without loss of

<span id="page-11-1"></span>**[SRS\_Tm\_00007] The Time Service module shall provide a synchronous service**

• Pointer to a destination timer instance defined by the user

12 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

• Pointer to a source timer instance defined by the user 5

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

c

d

–

**to shift the reference time of a timer instance**

Extended functionality.

accuracy

–

**to synchronize two timer instances**

4

*Use Case:* Measurement of different time stamps (e.g. first call of some tasks) related to

<span id="page-12-0"></span>**[SRS\_Tm\_00008] The Time Service module shall provide a synchronous service**

Due to performance reasons, this service is required for each Predef Timer. A pointer is used (instead of an identifier) for referencing a timer instance to avoid user dependent configuration of module Time Service. So, the service can be

The Time Service module shall provide a synchronous service for each enabled Predef Timer with tick duration 1µs to perform busy waiting (active waiting) by polling. The waiting time shall be restricted to 8 bits (255µs) to prevent long time blocking of code execution. The interrupts shall not be disabled, this means the real waiting time may be greater than the desired waiting time.

Due to performance reasons, this service is required for each 1µs Predef

To reduce risk of bad implementation of busy waiting on user software level. To

Timer. The service can be used flexibly just like a library service.

Extended functionality.

the same reference time.

**with tick duration 1**µ**s to perform busy waiting by polling**

• Minimum waiting time

Extended functionality.

• CPU speed • Pipeline effects • Cache effects

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-13-1) [RS\\_BRF\\_01056,](#page-13-3) [RS\\_BRF\\_01468](#page-13-2)

The service shall have the following parameter:

ensure correct waiting time independent of:

*Use Case:* Implementation of drivers (hardware dependant waiting times)

• Access time to memory (bus width, wait states, ...)

• Compiler version, compiler options, compiler optimizations

13 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

used flexibly just like a library service.

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

–

*Supporting Material:*

c

c

d

*Dependencies:* –

–

[\[SRS\\_Tm\\_00004\]](#page-10-1) [\[SRS\\_Tm\\_00005\]](#page-10-2) [\[SRS\\_Tm\\_00006\]](#page-11-0) [\[SRS\\_Tm\\_00007\]](#page-11-1)

[\[SRS\\_Tm\\_00001\]](#page-8-2) [\[SRS\\_Tm\\_00002\]](#page-8-3) [\[SRS\\_Tm\\_00003\]](#page-9-2) [\[SRS\\_Tm\\_00004\]](#page-10-1) [\[SRS\\_Tm\\_00005\]](#page-10-2) [\[SRS\\_Tm\\_00006\]](#page-11-0) [\[SRS\\_Tm\\_00007\]](#page-11-1) [\[SRS\\_Tm\\_00008\]](#page-12-0)

[\[SRS\\_Tm\\_00001\]](#page-8-2) [\[SRS\\_Tm\\_00002\]](#page-8-3) [\[SRS\\_Tm\\_00003\]](#page-9-2) [\[SRS\\_Tm\\_00004\]](#page-10-1) [\[SRS\\_Tm\\_00005\]](#page-10-2) [\[SRS\\_Tm\\_00006\]](#page-11-0) [\[SRS\\_Tm\\_00007\]](#page-11-1) [\[SRS\\_Tm\\_00008\]](#page-12-0)

[\[SRS\\_Tm\\_00008\]](#page-12-0)

<span id="page-13-0"></span>**5 Requirements Tracing**

<span id="page-13-3"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-13-1"></span>**[RS\_BRF\_01408]** AUTOSAR shall provide a service

<span id="page-13-2"></span>**[RS\_BRF\_01468]** AUTOSAR services shall support

**Requirement Description Satisfied by**

basic software layer

measurement

provide standardized interfaces

layer that is accessible from each

time services for relative time

of these.

The following table references the features specified in [\[3\]](#page-14-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

14 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

<span id="page-14-0"></span>**6 References**

<span id="page-14-2"></span>[2] Glossary

<span id="page-14-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-14-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

15 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

<span id="page-15-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-15-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-15-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

module

the Time Service module

Timers are enabled

timer instance

time span

<span id="page-15-6"></span>**A.2.1 Added Requirements in R23-11**

**Number Heading**

[\[SRS\\_Tm\\_00001\]](#page-8-2)

[\[SRS\\_Tm\\_00002\]](#page-8-3)

[\[SRS\\_Tm\\_00003\]](#page-9-2)

[\[SRS\\_Tm\\_00004\]](#page-10-1)

[\[SRS\\_Tm\\_00005\]](#page-10-2)

<span id="page-15-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-15-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-15-5"></span>**A.2 Traceable item history of this document according to AU-**

5

16 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

Different types of Predef Timers shall be supported by the Time Service

The GPT Predef Timers shall be used as time base for the Predef Timers of

The Time Service module shall make it possible to configure which Predef

The Time Service module shall provide a synchronous service to reset a

The Time Service module shall provide a synchronous service to get the

4

duration 1µs to perform busy waiting by polling

**Table A.1: Added Requirements in R23-11**

<span id="page-16-2"></span>**A.3 Traceable item history of this document according to AU-**

Different types of Predef Timers shall be supported by the Time Service

The GPT Predef Timers shall be used as time base for the Predef Timers of

The Time Service module shall make it possible to configure which Predef

The Time Service module shall provide a synchronous service to reset a

The Time Service module shall provide a synchronous service to get the

The Time Service module shall provide a synchronous service to shift the

The Time Service module shall provide a synchronous service to

5

17 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

reference time of a timer instance

synchronize two timer instances

The Time Service module shall provide a synchronous service to shift the

The Time Service module shall provide a synchronous service with tick

The Time Service module shall provide a synchronous service to

**Number Heading**

<span id="page-16-0"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-16-1"></span>**A.2.3 Deleted Requirements in R23-11**

**TOSAR Release R22-11**

module

the Time Service module

reference time of a timer instance

synchronize two timer instances

Timers are enabled

timer instance

time span

<span id="page-16-3"></span>**A.3.1 Added Requirements in R22-11**

**Number Heading**

[\[SRS\\_Tm\\_00001\]](#page-8-2)

[\[SRS\\_Tm\\_00002\]](#page-8-3)

[\[SRS\\_Tm\\_00003\]](#page-9-2)

[\[SRS\\_Tm\\_00004\]](#page-10-1)

[\[SRS\\_Tm\\_00005\]](#page-10-2)

[\[SRS\\_Tm\\_00006\]](#page-11-0)

[\[SRS\\_Tm\\_00007\]](#page-11-1)

[\[SRS\\_Tm\\_00006\]](#page-11-0)

[\[SRS\\_Tm\\_00007\]](#page-11-1)

[\[SRS\\_Tm\\_00008\]](#page-12-0)

none

none

4

**Table A.2: Added Requirements in R22-11**

18 of 18 Document ID 623: AUTOSAR\_CP\_RS\_TimeService

duration 1µs to perform busy waiting by polling

The Time Service module shall provide a synchronous service with tick

**Number Heading**

<span id="page-17-0"></span>**A.3.2 Changed Requirements in R22-11**

<span id="page-17-1"></span>**A.3.3 Deleted Requirements in R22-11**

[\[SRS\\_Tm\\_00008\]](#page-12-0)

none

none