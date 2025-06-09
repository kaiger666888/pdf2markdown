**Document Title** Requirements on TTCAN

**Document Change History**

• Editorial changes

• No content changes

• No content changes

Final to published

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

1 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

nameEditorial changes

• Changed Document Status from

• Update Requirements Tracing

• Adopted new RS\_Feature document

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-10-31 4.1.2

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

**Document Identification No** 441

• Formal Update regarding

BSWAndRTE\_Features

• Editorial Change • Traceability of

TPS\_StandardizationTemplate\_535

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

Administration

Administration • Initial Release

2 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Scope of document](#page-4-0) 5

[2 Conventions to be used](#page-4-1) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-5-1) 6

[4.1 Functional Requirements](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.1.1 TTCAN support](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.1.1.1 \[SRS\\_TtCan\\_41001\] The CAN stack shall support](#page-5-4)

[4.1.2 CAN Driver with TTCAN functionality](#page-6-0) . . . . . . . . . . . . . 7 [4.1.2.1 Configuration](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.2.2 Normal Operation](#page-7-0) . . . . . . . . . . . . . . . . . . . . 8 [4.1.2.3 Fault Operation](#page-8-0) . . . . . . . . . . . . . . . . . . . . . 9 [4.1.3 CAN Interface with TTCAN functionality](#page-9-0) . . . . . . . . . . . . 10 [4.1.3.1 \[SRS\\_TtCan\\_41010\] A Job List shall be configurable.](#page-9-1) 10

[4.1.3.2 \[SRS\\_TtCan\\_41011\] If a Job List is available \(see](#page-10-0)

[4.1.3.3 \[SRS\\_TtCan\\_41012\] "Time Marks" \(see ISO 11898-](#page-10-1)

[4.1.3.4 \[SRS\\_TtCan\\_41013\] An occurred severe error \(S3\)](#page-10-2)

[4.2 Non-Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 CAN dependence](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.1 \[SRS\\_TtCan\\_41002\] The additional TTCAN compo-](#page-11-2)

[5 Requirements Tracing](#page-11-3) 12

[6 References](#page-12-0) 13

4 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

[TTCAN according to ISO11898.](#page-5-4) . . . . . . . . . . . . 6

[SRS\\_TtCan\\_41010\) it shall be executed by a sepa-](#page-10-0)

[shall be processed as a BusOff \(see SRS\\_](#page-10-2)

[rate Job List Execution Function.](#page-10-0) . . . . . . . . . . . 11

[4:2004 \[7\]\) shall be configurable Pre-Compile-Time.](#page-10-1) 11

[Can\\_01029 of CAN SRS\)](#page-10-2) . . . . . . . . . . . . . . . 11

[nents shall be integrated into the CAN stack.](#page-11-2) . . . . 12

[2.1 Document Conventions](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

<span id="page-4-0"></span>**1 Scope of document**

<span id="page-4-1"></span>**2 Conventions to be used**

document are to be interpreted as follows.

<span id="page-4-2"></span>**2.1 Document Conventions**

([\[1\]](#page-12-1)).

Traceability ([\[1\]](#page-12-1)).

force of these words.

the specification.

different course.

this label.

This document specifies the additional TTCAN requirements for the CAN BSW stack.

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

5 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

There are no additional acronyms and abbreviations that are not included in the

This chapter describes all requirements driving the work to define the TTCAN. Only requirements are listed that are additional with respect to the CAN requirements [\[3\]](#page-12-3).

<span id="page-5-4"></span>**4.1.1.1 [SRS\_TtCan\_41001] The CAN stack shall support TTCAN according to**

<span id="page-5-5"></span>**[SRS\_TtCan\_41001] The CAN stack shall support TTCAN according to ISO11898.**

*Description:* The CAN stack shall additionally support part 4 of ISO11898 Time-triggered

ISO11898-4:2004 [\[4\]](#page-12-4), RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

6 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

Event synchronized time triggered communication

Time triggered communication,

communication [\[4\]](#page-12-4). TTCAN level 1 and level 2 shall be supported.

another vendor may omit the same item.

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

<span id="page-5-1"></span>**4 Requirements Specification**

<span id="page-5-2"></span>**4.1 Functional Requirements**

provides.)

AUTOSAR Glossary [\[2\]](#page-12-2).

<span id="page-5-3"></span>**4.1.1 TTCAN support**

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-12-6)*

*Use Case:*

*Supporting Material:*

d

**ISO11898.**

<span id="page-6-0"></span>**4.1.2 CAN Driver with TTCAN functionality**

**of time windows defined in ISO 11898 by configuration.** d

specific time window.

**4:2004 shall be configurable.**

configurable.

configured.

*Use Case:* See Rationale.

Pre-Compile-Time.

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

**4.1.2.1.1 [SRS\_TtCan\_41003] The Hardware Object Handles shall be mappable**

<span id="page-6-2"></span>**[SRS\_TtCan\_41003] The Hardware Object Handles shall be mappable to all types**

The configuration parameters shall be allowed to be of types

*Rationale:* A Hardware object shall be configurable to transmit or receive messages in a

**4.1.2.1.2 [SRS\_TtCan\_41014] Configuration interfaces defined in ISO 11898-**

<span id="page-6-3"></span>**[SRS\_TtCan\_41014] Configuration interfaces defined in ISO 11898-4:2004 shall**

The configuration parameters shall be allowed to be of types

*Rationale:* Parameters like e.g. "operation mode" , "master/slave", "trigger" etc. need to be

7 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

The "configuration interfaces" of chapter 10 of ISO 11898-4:2004 shall be

specific time windows defined in ISO 11898-4:2004.

Pre-Compile-Time, Link-Time or Post-Build-Time.

**to all types of time windows defined in ISO 11898 by configuration.**

The hardware objects (SRS\_Can\_01039 CAN SRS) shall be mappable to the

<span id="page-6-1"></span>**4.1.2.1 Configuration**

*Use Case:* See Rationale.

*Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-12-7)*

**be configurable.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-12-6)*

*Description:*

*Supporting Material:*

*Description:*

**4.1.2.1.3 [SRS\_TtCan\_41004] The "Appl\_Watchdog\_Limit" (see chapter 10.1.2.7**

<span id="page-7-2"></span>**[SRS\_TtCan\_41004] The "Appl\_Watchdog\_Limit" (see chapter 10.1.2.7 of ISO**

Activation of "Application\_Watchdog" needs to be configured.

**4.1.2.2.1 [SRS\_TtCan\_41005] The CAN Driver with TTCAN functionality shall**

<span id="page-7-1"></span>**[SRS\_TtCan\_41005] The CAN Driver with TTCAN functionality shall provide means for influencing timing parameters and providing information from the**

**provide means for influencing timing parameters and providing infor-**

**mation from the TTCAN controller for synchronization purposes.**

Timing parameters, synchronization state and master state (see ISO 11898-4:2004 for details) shall be provided by the CAN Driver with TTCAN

parameters during runtime (see ISO 11898-4:2004 for details).

8 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

If a TTCAN controller is timing master, it shall be possible to adjust the timing

The configuration parameter shall be allowed to be of type Pre-Compile-Time,

**of ISO 11898-4:2004) shall be configurable.**

Link-Time or Post-Build-Time.

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

**TTCAN controller for synchronization purposes.** d

*Rationale:* Synchronizing application with communication if required

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

functionality.

*Use Case:* See Rationale.

*Dependencies:* –

c*[\(RS\\_BRF\\_01432\)](#page-11-4)*

**11898-4:2004) shall be configurable.** d

*Rationale:* See description

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01464\)](#page-12-8)*

<span id="page-7-0"></span>**4.1.2.2 Normal Operation**

**4.1.2.2.2 [SRS\_TtCan\_41006] The CAN Driver with TTCAN functionality shall support the event synchronized time-triggered communication.**

<span id="page-8-2"></span>**[SRS\_TtCan\_41006] The CAN Driver with TTCAN functionality shall support the**

*Description:* Event-Synchronized communication (see chapter 5.2.3 of ISO 11898-4:2004)

**4.1.2.2.3 [SRS\_TtCan\_41007] The CAN Driver with TTCAN functionality shall in-**

<span id="page-8-1"></span>**[SRS\_TtCan\_41007] The CAN Driver with TTCAN functionality shall indicate occurred events according to chapter 10.2.2 "Interrupt\_Status\_Vector" of ISO**

**4.1.2.3.1 [SRS\_TtCan\_41008] The CAN Driver with enabled TTCAN functionality**

<span id="page-8-3"></span>**[SRS\_TtCan\_41008] The CAN Driver with enabled TTCAN functionality shall pro-**

9 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

**shall provide a notification for severe error (S3).**

*Description:* The events which will be supported by ISO 11898-4 shall be available to

**dicate occurred events according to chapter 10.2.2 "Interrupt\_Status\_**

**event synchronized time-triggered communication.** d

*Rationale:* Synchronizing communication with external events.

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

shall be supported.

**Vector" of ISO 11898-4:2004.**

application if needed.

*Use Case:* Application can react on occurred events.

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

*Use Case:* See Rationale.

*Dependencies:* –

c*[\(RS\\_BRF\\_01432\)](#page-11-4)*

**11898-4:2004.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01328\)](#page-11-5)*

<span id="page-8-0"></span>**4.1.2.3 Fault Operation**

**vide a notification for severe error (S3).** d

*Supporting Material:*

*Rationale:* See description

The CAN Driver with TTCAN functionality shall notify the CAN Interface with TTCAN functionality if the TTCAN Controller enters error level S3 (Severe Error, see ISO 11898-4:2004 [\[4\]](#page-12-4)). The notification is done by call of static (non-configurable) callback function implemented inside the CAN Interface with

*Use Case:* Any state transition is notified to the CAN Interface with TTCAN functionality which forwards this notification to the responsible upper layer.

**4.1.2.3.2 [SRS\_TtCan\_41009] The CAN Driver with TTCAN functionality shall**

<span id="page-9-3"></span>**[SRS\_TtCan\_41009] The CAN Driver with TTCAN functionality shall not recover**

*Description:* The severe error (S3, see ISO 11898-4:2004 [\[4\]](#page-12-4)) recovery shall be software

*Description:* It shall be configurable Pre-Compile-Time and per controller, whether a Job List

5

10 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

**not recover from severe error (S3) automatically.**

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_02168\)](#page-12-9)*

TTCAN functionality.

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

*Rationale:* see ISO 11898-4:2004 chapter 9 Failure handling [\[4\]](#page-12-4)

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

<span id="page-9-1"></span>**4.1.3.1 [SRS\_TtCan\_41010] A Job List shall be configurable.**

<span id="page-9-2"></span>**[SRS\_TtCan\_41010] A Job List shall be configurable.** d

*Rationale:* see ISO 11898-4:2004 [\[4\]](#page-12-4)

**from severe error (S3) automatically.** d

driven.

<span id="page-9-0"></span>**4.1.3 CAN Interface with TTCAN functionality**

shall be available. *Rationale:* Handling of BasicCAN hardware objects

*Use Case:* See Rationale

*Dependencies:* –

c*[\(RS\\_BRF\\_02168\)](#page-12-9)*

*Use Case:* – *Dependencies:* –

4

<span id="page-10-0"></span>**4.1.3.2 [SRS\_TtCan\_41011] If a Job List is available (see SRS\_TtCan\_41010) it shall be executed by a separate Job List Execution Function.**

<span id="page-10-3"></span>**[SRS\_TtCan\_41011] If a Job List is available (see SRS\_TtCan\_41010) it shall be**

<span id="page-10-1"></span>**4.1.3.3 [SRS\_TtCan\_41012] "Time Marks" (see ISO 11898-4:2004 [7]) shall be**

<span id="page-10-5"></span>**[SRS\_TtCan\_41012] "Time Marks" (see ISO 11898-4:2004 ) shall be configurable**

<span id="page-10-2"></span>**4.1.3.4 [SRS\_TtCan\_41013] An occurred severe error (S3) shall be processed**

<span id="page-10-4"></span>**[SRS\_TtCan\_41013] An occurred severe error (S3) shall be processed as a Bus**

11 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

*Description:* The "Time Marks" of ISO 11898-4:2004 shall be configurable.

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

**as a BusOff (see SRS\_Can\_01029 of CAN SRS)**

**Off (see SRS\_Can\_01029 of CAN SRS)** d

*Description:* The Job List Execution Function shall be called in task or interrupt context.

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

**executed by a separate Job List Execution Function.** d

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

*Rationale:* Handling of BasicCAN hardware objects

**configurable Pre-Compile-Time.**

*Supporting Material:*

c*[\(RS\\_BRF\\_01592\)](#page-12-10)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01592\)](#page-12-10)*

**Pre-Compile-Time.** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-12-6)*

*Supporting Material:*

[\[SRS\\_TtCan\\_41007\]](#page-8-1)

[\[SRS\\_TtCan\\_41005\]](#page-7-1) [\[SRS\\_TtCan\\_41006\]](#page-8-2)

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01640\)](#page-12-11)*

**the CAN stack.** d

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-12-6)*

ments of these.

<span id="page-11-3"></span>**5 Requirements Tracing**

*Rationale:*

*Supporting Material:*

<span id="page-11-1"></span>**4.2.1 CAN dependence**

Severe Error (see ISO 11898-4:2004 [\[4\]](#page-12-4)),

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

<span id="page-11-0"></span>**4.2 Non-Functional Requirements**

**grated into the CAN stack.**

Handling and recovery is the same as for BusOff events. *Rationale:* The required behaviour for an occured severe error (see ISO 11898-4\_2004

<span id="page-11-2"></span>**4.2.1.1 [SRS\_TtCan\_41002] The additional TTCAN components shall be inte-**

<span id="page-11-6"></span>**[SRS\_TtCan\_41002] The additional TTCAN components shall be integrated into**

The CAN stack shall not be available twice (code optimization).

The following table references the requirements specified in [\[6\]](#page-12-12) and links to the fulfill-

12 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN

**Feature Description Satisfied by**

executable entities on defined events

<span id="page-11-5"></span>**[RS\_BRF\_01328]** AUTOSAR RTE shall support scheduling of

services

<span id="page-11-4"></span>**[RS\_BRF\_01432]** AUTOSAR services shall support system time

*Description:* TheCAN stack shall be extended by additional APIs, type definitions and

functionality to support TTCAN.

RS Features: RS\_BRF\_00312 [\[5\]](#page-12-5)

TTCAN completely uses the CAN stack.

[\[4\]](#page-12-4)) is the same as the AUTOSAR BSW behaviour of a detected BusOff.

[\[SRS\\_TtCan\\_41004\]](#page-7-2)

[\[SRS\\_TtCan\\_41003\]](#page-6-2)

[\[SRS\\_TtCan\\_41010\]](#page-9-2) [\[SRS\\_TtCan\\_41011\]](#page-10-3)

[\[SRS\\_TtCan\\_41013\]](#page-10-4)

[\[SRS\\_TtCan\\_41002\]](#page-11-6) [\[SRS\\_TtCan\\_41012\]](#page-10-5) [\[SRS\\_TtCan\\_41014\]](#page-6-3)

[\[SRS\\_TtCan\\_41008\]](#page-8-3) [\[SRS\\_TtCan\\_41009\]](#page-9-3)

<span id="page-12-8"></span>**[RS\_BRF\_01464]** AUTOSAR services shall support standardized handling of watchdogs

<span id="page-12-7"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall support mapping

<span id="page-12-10"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer data transfer

<span id="page-12-11"></span>**[RS\_BRF\_01640]** AUTOSAR communication shall support transmit and receive cancelation

<span id="page-12-9"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a central

conditions

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-12-0"></span>**6 References**

<span id="page-12-2"></span>[2] Glossary

<span id="page-12-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

triggered communication

AUTOSAR\_RS\_Features

[7] Specification of TTCAN Driver

AUTOSAR\_SWS\_TTCANDriver

AUTOSAR\_SWS\_TTCANInterface

[9] General Requirements on Basic Software Modules

[8] Specification of TTCAN Interface

AUTOSAR\_SRS\_BSWGeneral

<span id="page-12-12"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-12-5"></span>[5] Requirements on AUTOSAR Features

<span id="page-12-3"></span>[3] Requirements on CAN AUTOSAR\_SRS\_CAN

the underlying bus

of signals into transferrable protocol data units

on user request, time based, and requested via

<span id="page-12-6"></span>**[RS\_BRF\_01744]** AUTOSAR communication shall support TTCAN [\[SRS\\_TtCan\\_41001\]](#page-5-5)

classification and handling of abnormal operative

<span id="page-12-4"></span>[4] ISO 11898-4:2004 - Road vehicles - Controller area network (CAN) - Part 4: Time-

13 of 13 Document ID 441: AUTOSAR\_SRS\_TTCAN