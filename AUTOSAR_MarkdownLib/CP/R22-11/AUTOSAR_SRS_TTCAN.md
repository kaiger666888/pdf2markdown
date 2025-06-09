**Document Title** Requirements on TTCAN

**Document Change History**

• Editorial changes

• Editorial changes

• No content changes

• No content changes

Final to published

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

1 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

nameEditorial changes

• Changed Document Status from

• Update Requirements Tracing

• Adopted new RS\_Feature document

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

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

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[4.1 Functional Requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1 TTCAN support](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1.1 \[SRS\\_TtCan\\_41001\] The CAN stack shall support](#page-8-3)

[4.1.2 CAN Driver with TTCAN functionality](#page-8-4) . . . . . . . . . . . . . 9 [4.1.2.1 Configuration](#page-8-5) . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.2.2 Normal Operation](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [4.1.2.3 Fault Operation](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [4.1.3 CAN Interface with TTCAN functionality](#page-12-0) . . . . . . . . . . . . 13 [4.1.3.1 \[SRS\\_TtCan\\_41010\] A Job List shall be configurable.](#page-12-1) 13

[4.1.3.2 \[SRS\\_TtCan\\_41011\] If a Job List is available \(see](#page-12-2)

[4.1.3.3 \[SRS\\_TtCan\\_41012\] "Time Marks" \(see ISO 11898-](#page-13-0)

[4.1.3.4 \[SRS\\_TtCan\\_41013\] An occurred severe error \(S3\)](#page-13-1)

[4.2 Non-Functional Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.1 CAN dependence](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.1.1 \[SRS\\_TtCan\\_41002\] The additional TTCAN compo-](#page-14-2)

[5 Requirements Tracing](#page-15-0) 16

[6 References](#page-16-0) 17

4 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

[TTCAN according to ISO11898.](#page-8-3) . . . . . . . . . . . . 9

[SRS\\_TtCan\\_41010\) it shall be executed by a sepa-](#page-12-2)

[shall be processed as a BusOff \(see SRS\\_](#page-13-1)

[rate Job List Execution Function.](#page-12-2) . . . . . . . . . . . 13

[4:2004 \[7\]\) shall be configurable Pre-Compile-Time.](#page-13-0) 14

[Can\\_01029 of CAN SRS\)](#page-13-1) . . . . . . . . . . . . . . . 14

[nents shall be integrated into the CAN stack.](#page-14-2) . . . . 15

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

<span id="page-4-0"></span>**1 Scope of document**

This document specifies the additional TTCAN requirements for the CAN BSW stack.

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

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

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

6 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[1\]](#page-16-1)).

Traceability ([\[1\]](#page-16-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

7 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

provides.)

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

AUTOSAR Glossary [\[2\]](#page-16-2).

There are no additional acronyms and abbreviations that are not included in the

<span id="page-8-0"></span>**4 Requirements Specification**

<span id="page-8-1"></span>**4.1 Functional Requirements**

<span id="page-8-2"></span>**4.1.1 TTCAN support**

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-15-1)*

<span id="page-8-5"></span>**4.1.2.1 Configuration**

*Use Case:*

*Supporting Material:*

*Description:*

d

**ISO11898.**

This chapter describes all requirements driving the work to define the TTCAN. Only requirements are listed that are additional with respect to the CAN requirements [\[3\]](#page-16-3).

<span id="page-8-3"></span>**4.1.1.1 [SRS\_TtCan\_41001] The CAN stack shall support TTCAN according to**

<span id="page-8-7"></span>**[SRS\_TtCan\_41001] The CAN stack shall support TTCAN according to ISO11898.**

*Description:* The CAN stack shall additionally support part 4 of ISO11898 Time-triggered

ISO11898-4:2004 [\[4\]](#page-16-4), RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**4.1.2.1.1 [SRS\_TtCan\_41003] The Hardware Object Handles shall be mappable**

<span id="page-8-6"></span>**[SRS\_TtCan\_41003] The Hardware Object Handles shall be mappable to all types**

The configuration parameters shall be allowed to be of types

*Rationale:* A Hardware object shall be configurable to transmit or receive messages in a

5

9 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

specific time windows defined in ISO 11898-4:2004.

Pre-Compile-Time, Link-Time or Post-Build-Time.

**to all types of time windows defined in ISO 11898 by configuration.**

The hardware objects (SRS\_Can\_01039 CAN SRS) shall be mappable to the

Event synchronized time triggered communication

Time triggered communication,

**of time windows defined in ISO 11898 by configuration.** d

specific time window.

<span id="page-8-4"></span>**4.1.2 CAN Driver with TTCAN functionality**

communication [\[4\]](#page-16-4). TTCAN level 1 and level 2 shall be supported.

4

**4.1.2.1.2 [SRS\_TtCan\_41014] Configuration interfaces defined in ISO 11898-**

<span id="page-9-1"></span>**[SRS\_TtCan\_41014] Configuration interfaces defined in ISO 11898-4:2004 shall**

The configuration parameters shall be allowed to be of types

*Rationale:* Parameters like e.g. "operation mode" , "master/slave", "trigger" etc. need to be

**4.1.2.1.3 [SRS\_TtCan\_41004] The "Appl\_Watchdog\_Limit" (see chapter 10.1.2.7**

<span id="page-9-0"></span>**[SRS\_TtCan\_41004] The "Appl\_Watchdog\_Limit" (see chapter 10.1.2.7 of ISO**

Activation of "Application\_Watchdog" needs to be configured.

10 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

The configuration parameter shall be allowed to be of type Pre-Compile-Time,

The "configuration interfaces" of chapter 10 of ISO 11898-4:2004 shall be

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**4:2004 shall be configurable.**

configurable.

configured.

**11898-4:2004) shall be configurable.** d

*Rationale:* See description

*Use Case:* See Rationale.

Pre-Compile-Time.

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**of ISO 11898-4:2004) shall be configurable.**

Link-Time or Post-Build-Time.

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

*Use Case:* See Rationale.

*Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-15-2)*

**be configurable.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-15-1)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01464\)](#page-15-3)*

*Supporting Material:*

<span id="page-10-0"></span>**4.1.2.2 Normal Operation**

*Description:*

*Supporting Material:*

**TTCAN controller for synchronization purposes.** d

*Rationale:* Synchronizing application with communication if required

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**event synchronized time-triggered communication.** d

*Rationale:* Synchronizing communication with external events.

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

shall be supported.

functionality.

*Use Case:* See Rationale.

*Use Case:* See Rationale.

*Dependencies:* –

c*[\(RS\\_BRF\\_01432\)](#page-15-4)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01432\)](#page-15-4)*

**4.1.2.2.1 [SRS\_TtCan\_41005] The CAN Driver with TTCAN functionality shall**

<span id="page-10-1"></span>**[SRS\_TtCan\_41005] The CAN Driver with TTCAN functionality shall provide means for influencing timing parameters and providing information from the**

**provide means for influencing timing parameters and providing infor-**

**mation from the TTCAN controller for synchronization purposes.**

Timing parameters, synchronization state and master state (see ISO 11898-4:2004 for details) shall be provided by the CAN Driver with TTCAN

parameters during runtime (see ISO 11898-4:2004 for details).

**4.1.2.2.2 [SRS\_TtCan\_41006] The CAN Driver with TTCAN functionality shall support the event synchronized time-triggered communication.**

<span id="page-10-2"></span>**[SRS\_TtCan\_41006] The CAN Driver with TTCAN functionality shall support the**

*Description:* Event-Synchronized communication (see chapter 5.2.3 of ISO 11898-4:2004)

11 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

If a TTCAN controller is timing master, it shall be possible to adjust the timing

**4.1.2.2.3 [SRS\_TtCan\_41007] The CAN Driver with TTCAN functionality shall in-**

<span id="page-11-1"></span>**[SRS\_TtCan\_41007] The CAN Driver with TTCAN functionality shall indicate occurred events according to chapter 10.2.2 "Interrupt\_Status\_Vector" of ISO**

**4.1.2.3.1 [SRS\_TtCan\_41008] The CAN Driver with enabled TTCAN functionality**

<span id="page-11-2"></span>**[SRS\_TtCan\_41008] The CAN Driver with enabled TTCAN functionality shall pro-**

*Use Case:* Any state transition is notified to the CAN Interface with TTCAN functionality which forwards this notification to the responsible upper layer.

12 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

The CAN Driver with TTCAN functionality shall notify the CAN Interface with TTCAN functionality if the TTCAN Controller enters error level S3 (Severe Error, see ISO 11898-4:2004 [\[4\]](#page-16-4)). The notification is done by call of static (non-configurable) callback function implemented inside the CAN Interface with

**shall provide a notification for severe error (S3).**

*Description:* The events which will be supported by ISO 11898-4 shall be available to

**Vector" of ISO 11898-4:2004.**

application if needed.

*Use Case:* Application can react on occurred events.

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**11898-4:2004.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01328\)](#page-15-5)*

<span id="page-11-0"></span>**4.1.2.3 Fault Operation**

**vide a notification for severe error (S3).** d

*Rationale:* see ISO 11898-4:2004 [\[4\]](#page-16-4)

TTCAN functionality.

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_02168\)](#page-15-6)*

*Rationale:* See description

**dicate occurred events according to chapter 10.2.2 "Interrupt\_Status\_**

**4.1.2.3.2 [SRS\_TtCan\_41009] The CAN Driver with TTCAN functionality shall**

<span id="page-12-5"></span>**[SRS\_TtCan\_41009] The CAN Driver with TTCAN functionality shall not recover**

*Description:* The severe error (S3, see ISO 11898-4:2004 [\[4\]](#page-16-4)) recovery shall be software

*Description:* It shall be configurable Pre-Compile-Time and per controller, whether a Job List

<span id="page-12-2"></span>**4.1.3.2 [SRS\_TtCan\_41011] If a Job List is available (see SRS\_TtCan\_41010) it shall be executed by a separate Job List Execution Function.**

<span id="page-12-4"></span>**[SRS\_TtCan\_41011] If a Job List is available (see SRS\_TtCan\_41010) it shall be**

5

13 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

*Description:* The Job List Execution Function shall be called in task or interrupt context.

**not recover from severe error (S3) automatically.**

*Rationale:* see ISO 11898-4:2004 chapter 9 Failure handling [\[4\]](#page-16-4)

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

<span id="page-12-1"></span>**4.1.3.1 [SRS\_TtCan\_41010] A Job List shall be configurable.**

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**executed by a separate Job List Execution Function.** d

*Rationale:* Handling of BasicCAN hardware objects

<span id="page-12-3"></span>**[SRS\_TtCan\_41010] A Job List shall be configurable.** d

**from severe error (S3) automatically.** d

driven.

<span id="page-12-0"></span>**4.1.3 CAN Interface with TTCAN functionality**

shall be available. *Rationale:* Handling of BasicCAN hardware objects

*Use Case:* See Rationale

*Dependencies:* –

c*[\(RS\\_BRF\\_02168\)](#page-15-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01592\)](#page-15-7)*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

4

<span id="page-13-0"></span>**4.1.3.3 [SRS\_TtCan\_41012] "Time Marks" (see ISO 11898-4:2004 [7]) shall be**

<span id="page-13-3"></span>**[SRS\_TtCan\_41012] "Time Marks" (see ISO 11898-4:2004 ) shall be configurable**

<span id="page-13-1"></span>**4.1.3.4 [SRS\_TtCan\_41013] An occurred severe error (S3) shall be processed**

<span id="page-13-2"></span>**[SRS\_TtCan\_41013] An occurred severe error (S3) shall be processed as a Bus**

Handling and recovery is the same as for BusOff events. *Rationale:* The required behaviour for an occured severe error (see ISO 11898-4\_2004

14 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

[\[4\]](#page-16-4)) is the same as the AUTOSAR BSW behaviour of a detected BusOff.

*Description:* The "Time Marks" of ISO 11898-4:2004 shall be configurable.

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**as a BusOff (see SRS\_Can\_01029 of CAN SRS)**

Severe Error (see ISO 11898-4:2004 [\[4\]](#page-16-4)),

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**Off (see SRS\_Can\_01029 of CAN SRS)** d

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

**configurable Pre-Compile-Time.**

*Supporting Material:*

c*[\(RS\\_BRF\\_01592\)](#page-15-7)*

**Pre-Compile-Time.** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-15-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01640\)](#page-15-8)*

<span id="page-14-0"></span>**4.2 Non-Functional Requirements**

**grated into the CAN stack.**

<span id="page-14-2"></span>**4.2.1.1 [SRS\_TtCan\_41002] The additional TTCAN components shall be inte-**

<span id="page-14-3"></span>**[SRS\_TtCan\_41002] The additional TTCAN components shall be integrated into**

The CAN stack shall not be available twice (code optimization).

15 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

*Description:* TheCAN stack shall be extended by additional APIs, type definitions and

functionality to support TTCAN.

RS Features: RS\_BRF\_00312 [\[5\]](#page-16-5)

TTCAN completely uses the CAN stack.

<span id="page-14-1"></span>**4.2.1 CAN dependence**

**the CAN stack.** d

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-15-1)*

*Rationale:*

*Supporting Material:*

[\[SRS\\_TtCan\\_41007\]](#page-11-1)

[\[SRS\\_TtCan\\_41005\]](#page-10-1) [\[SRS\\_TtCan\\_41006\]](#page-10-2)

[\[SRS\\_TtCan\\_41004\]](#page-9-0)

[\[SRS\\_TtCan\\_41003\]](#page-8-6)

[\[SRS\\_TtCan\\_41010\]](#page-12-3) [\[SRS\\_TtCan\\_41011\]](#page-12-4)

[\[SRS\\_TtCan\\_41013\]](#page-13-2)

[\[SRS\\_TtCan\\_41002\]](#page-14-3) [\[SRS\\_TtCan\\_41012\]](#page-13-3) [\[SRS\\_TtCan\\_41014\]](#page-9-1)

[\[SRS\\_TtCan\\_41008\]](#page-11-2) [\[SRS\\_TtCan\\_41009\]](#page-12-5)

<span id="page-15-0"></span>**5 Requirements Tracing**

ments of these.

The following table references the requirements specified in [\[6\]](#page-16-6) and links to the fulfill-

**Feature Description Satisfied by**

of signals into transferrable protocol data units

on user request, time based, and requested via

<span id="page-15-1"></span>**[RS\_BRF\_01744]** AUTOSAR communication shall support TTCAN [\[SRS\\_TtCan\\_41001\]](#page-8-7)

classification and handling of abnormal operative

16 of 17 Document ID 441: AUTOSAR\_SRS\_TTCAN

executable entities on defined events

<span id="page-15-5"></span>**[RS\_BRF\_01328]** AUTOSAR RTE shall support scheduling of

services

<span id="page-15-4"></span>**[RS\_BRF\_01432]** AUTOSAR services shall support system time

<span id="page-15-3"></span>**[RS\_BRF\_01464]** AUTOSAR services shall support standardized handling of watchdogs

<span id="page-15-2"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall support mapping

<span id="page-15-7"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer data transfer

<span id="page-15-8"></span>**[RS\_BRF\_01640]** AUTOSAR communication shall support transmit and receive cancelation

<span id="page-15-6"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a central

conditions

the underlying bus

<span id="page-16-0"></span>**6 References**

<span id="page-16-2"></span>[2] Glossary

<span id="page-16-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

triggered communication

AUTOSAR\_RS\_Features

[7] Specification of TTCAN Driver

AUTOSAR\_SWS\_TTCANDriver

AUTOSAR\_SWS\_TTCANInterface

[9] General Requirements on Basic Software Modules

[8] Specification of TTCAN Interface

AUTOSAR\_SRS\_BSWGeneral

<span id="page-16-6"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-16-5"></span>[5] Requirements on AUTOSAR Features

<span id="page-16-3"></span>[3] Requirements on CAN AUTOSAR\_SRS\_CAN

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-16-4"></span>[4] ISO 11898-4:2004 - Road vehicles - Controller area network (CAN) - Part 4: Time-