**Document Title** Requirements on TTCAN

**Document Change History**

• Editorial changes

• Editorial changes

• Editorial changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

• Update Requirements Tracing

published

• Changed Document Status from Final to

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

2016-11-30 4.3.0

2014-10-31 4.2.1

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

• Adopted new RS\_Feature document

TPS\_StandardizationTemplate\_535

• Traceability of BSWAndRTE\_Features

nameEditorial changes

• Formal Update regarding

• Editorial changes

• Editorial Change

4

Administration • Initial Release

2 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

AUTOSAR Release Management

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[4.1 Functional Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 TTCAN support](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1.1 \[SRS\\_TtCan\\_41001\] The CAN stack shall support](#page-9-3)

[4.1.2 CAN Driver with TTCAN functionality](#page-9-4) . . . . . . . . . . . . . . 10 [4.1.2.1 Configuration](#page-9-5) . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.2.2 Normal Operation](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [4.1.2.3 Fault Operation](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.3 CAN Interface with TTCAN functionality](#page-13-0) . . . . . . . . . . . . . 14 [4.1.3.1 \[SRS\\_TtCan\\_41010\] A Job List shall be configurable.](#page-13-1) 14

[4.1.3.2 \[SRS\\_TtCan\\_41011\] If a Job List is available \(see](#page-13-2)

[4.1.3.3 \[SRS\\_TtCan\\_41012\] "Time Marks" \(see ISO 11898-](#page-14-0)

[4.1.3.4 \[SRS\\_TtCan\\_41013\] An occurred severe error \(S3\)](#page-14-1)

[4.2 Non-Functional Requirements](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2.1 CAN dependence](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2.1.1 \[SRS\\_TtCan\\_41002\] The additional TTCAN compo-](#page-15-2)

[5 Requirements Tracing](#page-16-0) 17

[6 References](#page-17-0) 18

[A Change history of AUTOSAR traceable items](#page-18-0) 19

[lease R22-11](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.1.1 Added Requirements in R22-11](#page-18-2) . . . . . . . . . . . . . . . . . 19 [A.1.2 Changed Requirements in R22-11](#page-18-3) . . . . . . . . . . . . . . . . 19 [A.1.3 Deleted Requirements in R22-11](#page-18-4) . . . . . . . . . . . . . . . . . 19

[lease R23-11](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.2.1 Added Requirements in R23-11](#page-18-6) . . . . . . . . . . . . . . . . . 19 [A.2.2 Changed Requirements in R23-11](#page-18-7) . . . . . . . . . . . . . . . . 19

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-18-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-18-5)

4 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

[TTCAN according to ISO11898.](#page-9-3) . . . . . . . . . . . . . 10

[SRS\\_TtCan\\_41010\) it shall be executed by a sepa-](#page-13-2)

[shall be processed as a BusOff \(see SRS\\_](#page-14-1)

[rate Job List Execution Function.](#page-13-2) . . . . . . . . . . . . 14

[4:2004 \[7\]\) shall be configurable Pre-Compile-Time.](#page-14-0) . 15

[Can\\_01029 of CAN SRS\)](#page-14-1) . . . . . . . . . . . . . . . . 15

[nents shall be integrated into the CAN stack.](#page-15-2) . . . . . 16

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[A.2.3 Deleted Requirements in R23-11](#page-18-8) . . . . . . . . . . . . . . . . . 19

<span id="page-5-0"></span>**1 Scope of document**

This document specifies the additional TTCAN requirements for the CAN BSW stack.

<span id="page-6-0"></span>**2 Conventions to be used**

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

7 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

<span id="page-6-1"></span>**2.1 Document Conventions**

([\[1\]](#page-17-1)).

Traceability ([\[1\]](#page-17-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

8 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

provides.)

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

AUTOSAR Glossary [\[2\]](#page-17-2).

There are no additional acronyms and abbreviations that are not included in the

<span id="page-9-0"></span>**4 Requirements Specification**

<span id="page-9-1"></span>**4.1 Functional Requirements**

<span id="page-9-2"></span>**4.1.1 TTCAN support**

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-16-1)*

<span id="page-9-5"></span>**4.1.2.1 Configuration**

*Use Case:*

*Supporting Material:*

*Description:*

d

**ISO11898.**

This chapter describes all requirements driving the work to define the TTCAN. Only requirements are listed that are additional with respect to the CAN requirements [\[3\]](#page-17-3).

<span id="page-9-3"></span>**4.1.1.1 [SRS\_TtCan\_41001] The CAN stack shall support TTCAN according to**

<span id="page-9-7"></span>**[SRS\_TtCan\_41001] The CAN stack shall support TTCAN according to ISO11898.**

*Description:* The CAN stack shall additionally support part 4 of ISO11898 Time-triggered

ISO11898-4:2004 [\[4\]](#page-17-4), RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**4.1.2.1.1 [SRS\_TtCan\_41003] The Hardware Object Handles shall be mappable**

<span id="page-9-6"></span>**[SRS\_TtCan\_41003] The Hardware Object Handles shall be mappable to all types**

The configuration parameters shall be allowed to be of types

*Rationale:* A Hardware object shall be configurable to transmit or receive messages in a

5

10 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

specific time windows defined in ISO 11898-4:2004.

Pre-Compile-Time, Link-Time or Post-Build-Time.

**to all types of time windows defined in ISO 11898 by configuration.**

The hardware objects (SRS\_Can\_01039 CAN SRS) shall be mappable to the

Event synchronized time triggered communication

Time triggered communication,

**of time windows defined in ISO 11898 by configuration.** d

specific time window.

<span id="page-9-4"></span>**4.1.2 CAN Driver with TTCAN functionality**

communication [\[4\]](#page-17-4). TTCAN level 1 and level 2 shall be supported.

4

**4.1.2.1.2 [SRS\_TtCan\_41014] Configuration interfaces defined in ISO 11898-**

<span id="page-10-1"></span>**[SRS\_TtCan\_41014] Configuration interfaces defined in ISO 11898-4:2004 shall**

The configuration parameters shall be allowed to be of types

*Rationale:* Parameters like e.g. "operation mode" , "master/slave", "trigger" etc. need to be

**4.1.2.1.3 [SRS\_TtCan\_41004] The "Appl\_Watchdog\_Limit" (see chapter 10.1.2.7**

<span id="page-10-0"></span>**[SRS\_TtCan\_41004] The "Appl\_Watchdog\_Limit" (see chapter 10.1.2.7 of ISO**

Activation of "Application\_Watchdog" needs to be configured.

11 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

The configuration parameter shall be allowed to be of type Pre-Compile-Time,

The "configuration interfaces" of chapter 10 of ISO 11898-4:2004 shall be

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**4:2004 shall be configurable.**

configurable.

configured.

**11898-4:2004) shall be configurable.** d

*Rationale:* See description

*Use Case:* See Rationale.

Pre-Compile-Time.

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**of ISO 11898-4:2004) shall be configurable.**

Link-Time or Post-Build-Time.

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

*Use Case:* See Rationale.

*Dependencies:* –

c*[\(RS\\_BRF\\_01560\)](#page-16-2)*

**be configurable.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-16-1)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01464\)](#page-16-3)*

*Supporting Material:*

<span id="page-11-0"></span>**4.1.2.2 Normal Operation**

*Description:*

*Supporting Material:*

**TTCAN controller for synchronization purposes.** d

*Rationale:* Synchronizing application with communication if required

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**event synchronized time-triggered communication.** d

*Rationale:* Synchronizing communication with external events.

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

shall be supported.

functionality.

*Use Case:* See Rationale.

*Use Case:* See Rationale.

*Dependencies:* –

c*[\(RS\\_BRF\\_01432\)](#page-16-4)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01432\)](#page-16-4)*

**4.1.2.2.1 [SRS\_TtCan\_41005] The CAN Driver with TTCAN functionality shall**

<span id="page-11-1"></span>**[SRS\_TtCan\_41005] The CAN Driver with TTCAN functionality shall provide means for influencing timing parameters and providing information from the**

**provide means for influencing timing parameters and providing infor-**

**mation from the TTCAN controller for synchronization purposes.**

Timing parameters, synchronization state and master state (see ISO 11898-4:2004 for details) shall be provided by the CAN Driver with TTCAN

parameters during runtime (see ISO 11898-4:2004 for details).

**4.1.2.2.2 [SRS\_TtCan\_41006] The CAN Driver with TTCAN functionality shall support the event synchronized time-triggered communication.**

<span id="page-11-2"></span>**[SRS\_TtCan\_41006] The CAN Driver with TTCAN functionality shall support the**

*Description:* Event-Synchronized communication (see chapter 5.2.3 of ISO 11898-4:2004)

12 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

If a TTCAN controller is timing master, it shall be possible to adjust the timing

**4.1.2.2.3 [SRS\_TtCan\_41007] The CAN Driver with TTCAN functionality shall in-**

<span id="page-12-1"></span>**[SRS\_TtCan\_41007] The CAN Driver with TTCAN functionality shall indicate occurred events according to chapter 10.2.2 "Interrupt\_Status\_Vector" of ISO**

**4.1.2.3.1 [SRS\_TtCan\_41008] The CAN Driver with enabled TTCAN functionality**

<span id="page-12-2"></span>**[SRS\_TtCan\_41008] The CAN Driver with enabled TTCAN functionality shall pro-**

*Use Case:* Any state transition is notified to the CAN Interface with TTCAN functionality which forwards this notification to the responsible upper layer.

13 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

The CAN Driver with TTCAN functionality shall notify the CAN Interface with TTCAN functionality if the TTCAN Controller enters error level S3 (Severe Error, see ISO 11898-4:2004 [\[4\]](#page-17-4)). The notification is done by call of static (non-configurable) callback function implemented inside the CAN Interface with

**shall provide a notification for severe error (S3).**

*Description:* The events which will be supported by ISO 11898-4 shall be available to

**Vector" of ISO 11898-4:2004.**

application if needed.

*Use Case:* Application can react on occurred events.

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**11898-4:2004.** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01328\)](#page-16-5)*

<span id="page-12-0"></span>**4.1.2.3 Fault Operation**

**vide a notification for severe error (S3).** d

*Rationale:* see ISO 11898-4:2004 [\[4\]](#page-17-4)

TTCAN functionality.

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_02168\)](#page-16-6)*

*Rationale:* See description

**dicate occurred events according to chapter 10.2.2 "Interrupt\_Status\_**

**4.1.2.3.2 [SRS\_TtCan\_41009] The CAN Driver with TTCAN functionality shall**

<span id="page-13-5"></span>**[SRS\_TtCan\_41009] The CAN Driver with TTCAN functionality shall not recover**

*Description:* The severe error (S3, see ISO 11898-4:2004 [\[4\]](#page-17-4)) recovery shall be software

*Description:* It shall be configurable Pre-Compile-Time and per controller, whether a Job List

<span id="page-13-2"></span>**4.1.3.2 [SRS\_TtCan\_41011] If a Job List is available (see SRS\_TtCan\_41010) it shall be executed by a separate Job List Execution Function.**

<span id="page-13-4"></span>**[SRS\_TtCan\_41011] If a Job List is available (see SRS\_TtCan\_41010) it shall be**

5

14 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

*Description:* The Job List Execution Function shall be called in task or interrupt context.

**not recover from severe error (S3) automatically.**

*Rationale:* see ISO 11898-4:2004 chapter 9 Failure handling [\[4\]](#page-17-4)

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

<span id="page-13-1"></span>**4.1.3.1 [SRS\_TtCan\_41010] A Job List shall be configurable.**

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**executed by a separate Job List Execution Function.** d

*Rationale:* Handling of BasicCAN hardware objects

<span id="page-13-3"></span>**[SRS\_TtCan\_41010] A Job List shall be configurable.** d

**from severe error (S3) automatically.** d

driven.

<span id="page-13-0"></span>**4.1.3 CAN Interface with TTCAN functionality**

shall be available. *Rationale:* Handling of BasicCAN hardware objects

*Use Case:* See Rationale

*Dependencies:* –

c*[\(RS\\_BRF\\_02168\)](#page-16-6)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01592\)](#page-16-7)*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

4

<span id="page-14-0"></span>**4.1.3.3 [SRS\_TtCan\_41012] "Time Marks" (see ISO 11898-4:2004 [7]) shall be**

<span id="page-14-3"></span>**[SRS\_TtCan\_41012] "Time Marks" (see ISO 11898-4:2004 ) shall be configurable**

<span id="page-14-1"></span>**4.1.3.4 [SRS\_TtCan\_41013] An occurred severe error (S3) shall be processed**

<span id="page-14-2"></span>**[SRS\_TtCan\_41013] An occurred severe error (S3) shall be processed as a Bus**

Handling and recovery is the same as for BusOff events. *Rationale:* The required behaviour for an occured severe error (see ISO 11898-4\_2004

15 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

[\[4\]](#page-17-4)) is the same as the AUTOSAR BSW behaviour of a detected BusOff.

*Description:* The "Time Marks" of ISO 11898-4:2004 shall be configurable.

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**as a BusOff (see SRS\_Can\_01029 of CAN SRS)**

Severe Error (see ISO 11898-4:2004 [\[4\]](#page-17-4)),

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**Off (see SRS\_Can\_01029 of CAN SRS)** d

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

**configurable Pre-Compile-Time.**

*Supporting Material:*

c*[\(RS\\_BRF\\_01592\)](#page-16-7)*

**Pre-Compile-Time.** d

*Rationale:* – *Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-16-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01640\)](#page-16-8)*

<span id="page-15-0"></span>**4.2 Non-Functional Requirements**

**grated into the CAN stack.**

<span id="page-15-2"></span>**4.2.1.1 [SRS\_TtCan\_41002] The additional TTCAN components shall be inte-**

<span id="page-15-3"></span>**[SRS\_TtCan\_41002] The additional TTCAN components shall be integrated into**

The CAN stack shall not be available twice (code optimization).

16 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

*Description:* TheCAN stack shall be extended by additional APIs, type definitions and

functionality to support TTCAN.

RS Features: RS\_BRF\_00312 [\[5\]](#page-17-5)

TTCAN completely uses the CAN stack.

<span id="page-15-1"></span>**4.2.1 CAN dependence**

**the CAN stack.** d

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01744\)](#page-16-1)*

*Rationale:*

*Supporting Material:*

<span id="page-16-0"></span>**5 Requirements Tracing**

<span id="page-16-5"></span>**[RS\_BRF\_01328]** AUTOSAR RTE shall support

<span id="page-16-4"></span>**[RS\_BRF\_01432]** AUTOSAR services shall support

<span id="page-16-3"></span>**[RS\_BRF\_01464]** AUTOSAR services shall support

<span id="page-16-2"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall

<span id="page-16-8"></span>**[RS\_BRF\_01640]** AUTOSAR communication shall

<span id="page-16-1"></span>**[RS\_BRF\_01744]** AUTOSAR communication shall

<span id="page-16-7"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer

underlying bus

cancelation

<span id="page-16-6"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

support TTCAN

**Requirement Description Satisfied by**

defined events

system time services

scheduling of executable entities on

standardized handling of watchdogs

support mapping of signals into transferrable protocol data units

data transfer on user request, time based, and requested via the

central classification and handling of abnormal operative conditions

**Table 5.1: RequirementsTracing**

17 of 19 Document ID 441: AUTOSAR\_CP\_SRS\_TTCAN

support transmit and receive

ments of these.

The following table references the requirements specified in [\[6\]](#page-17-6) and links to the fulfill-

[\[SRS\\_TtCan\\_41007\]](#page-12-1)

[\[SRS\\_TtCan\\_41004\]](#page-10-0)

[\[SRS\\_TtCan\\_41003\]](#page-9-6)

[\[SRS\\_TtCan\\_41013\]](#page-14-2)

[\[SRS\\_TtCan\\_41005\]](#page-11-1) [\[SRS\\_TtCan\\_41006\]](#page-11-2)

[\[SRS\\_TtCan\\_41010\]](#page-13-3) [\[SRS\\_TtCan\\_41011\]](#page-13-4)

[\[SRS\\_TtCan\\_41001\]](#page-9-7) [\[SRS\\_TtCan\\_41002\]](#page-15-3) [\[SRS\\_TtCan\\_41012\]](#page-14-3) [\[SRS\\_TtCan\\_41014\]](#page-10-1)

[\[SRS\\_TtCan\\_41008\]](#page-12-2) [\[SRS\\_TtCan\\_41009\]](#page-13-5)

<span id="page-17-0"></span>**6 References**

<span id="page-17-2"></span>[2] Glossary

<span id="page-17-1"></span>[1] Standardization Template

<span id="page-17-3"></span>[3] Requirements on CAN

<span id="page-17-6"></span>[6] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SRS\_CAN

triggered communication

AUTOSAR\_FO\_RS\_Main

[7] Specification of TTCAN Driver

[8] Specification of TTCAN Interface

<span id="page-17-5"></span>[5] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_CP\_SWS\_TTCANDriver

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SWS\_TTCANInterface

[9] General Requirements on Basic Software Modules

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-17-4"></span>[4] ISO 11898-4:2004 - Road vehicles - Controller area network (CAN) - Part 4:Time-

<span id="page-18-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R22-11**

<span id="page-18-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-18-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-18-4"></span>**A.1.3 Deleted Requirements in R22-11**

**AUTOSAR Release R23-11**

<span id="page-18-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-18-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-18-8"></span>**A.2.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-18-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-18-5"></span>**A.2 Traceable item history of this document according to**