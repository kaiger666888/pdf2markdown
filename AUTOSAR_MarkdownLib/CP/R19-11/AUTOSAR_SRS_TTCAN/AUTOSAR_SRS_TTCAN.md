1 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

**Document Change History**

Document Title Requirements on TTCAN

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

 Editorial Change Traceability of

Initial Release

Changed Document Status from

Update Requirements Tracing

Adopted new RS\_Feature document

TPS\_StandardizationTemplate\_535

nameEditorial changes

Formal Update regarding

BSWAndRTE\_Features

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 441

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

4 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

This document specifies the additional TTCAN requirements for the CAN BSW stack.

<span id="page-3-0"></span>**1 Scope of document**

5 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

<span id="page-4-0"></span>**2 How to read this document**

choosing a different course.

feature the option provides.)

any behavior described with this label.

<span id="page-4-1"></span>**2.1 Conventions used**

specified in [\[6\].](#page-12-3)

unique ID rather than chapter or page numbers!

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

for Comment RFC 2119 from the Internet Engineering Task Force IETF)

level of the document in which they are used modifies the force of these words.

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

In requirements, the following specific semantics are used (taken from Request

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

6 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

<span id="page-5-0"></span>**3 Acronyms and abbrevations**

*Acronym: Description:*

CAN Controller Area Network TTCAN Time Triggered CAN

7 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

*Description:* The "configuration interfaces" of chapter 10 of ISO 11898-4:2004 shall be

**4.1.2.1.2 [SRS\_TtCan\_41014] Configuration interfaces defined in ISO 11898-**

<span id="page-6-0"></span>**4 Requirements Specification**

*Use Case:* Time triggered communication,

<span id="page-6-3"></span>**4.1.2 CAN Driver with TTCAN functionality**

This chapter describes functional requirements that shall be fulfilled to support TTCAN. Only requirements are listed that are additional with respect to the CAN

**4.1.1.1 [SRS\_TtCan\_41001] The CAN stack shall support TTCAN according to** 

*Description:* The CAN stack shall additionally support part 4 of ISO11898 Time-

Event synchronized time triggered communication

**4.1.2.1.1 [SRS\_TtCan\_41003] The Hardware Object Handles shall be mappable to all types of time windows defined in ISO 11898 by configuration.**

*Description:* The hardware objects (SRS\_Can\_01039 CAN SRS) shall be mappable to

*Rationale:* A Hardware object shall be configurable to transmit or receive messages in

Time, Link-Time or Post-Build-Time.

a specific time window.

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

**4:2004 shall be configurable.**

the specific time windows defined in ISO 11898-4:2004.

The configuration parameters shall be allowed to be of types Pre-Compile-

*Supporting Material:* ISO11898-4:2004 [\[7\],](#page-12-5) RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

triggered communication [\[7\].](#page-12-5) TTCAN level 1 and level 2 shall be supported.

<span id="page-6-1"></span>**4.1 Functional requirements** 

requirements [\[3\].](#page-12-4)

⌈

⌈

⌈

<span id="page-6-2"></span>**4.1.1 TTCAN support**

**ISO11898.**

*Type:* Valid

*Rationale:* --

*Dependencies:* --

**4.1.2.1 Configuration**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋( RS\_BRF\_01560)

*Use Case:* See Rationale.

⌋(RS\_BRF\_01744)

The configuration parameters shall be allowed to be of types Pre-Compile-

The configuration parameter shall be allowed to be of type Pre-Compile-

11898-4:2004 for details) shall be provided by the CAN Driver with TTCAN

If a TTCAN controller is timing master, it shall be possible to adjust the timing parameters during runtime (see ISO 11898-4:2004 for details).

*Rationale:* Parameters like e.g. "operation mode" , "master/slave", "trigger" etc. need

**4.1.2.1.3 [SRS\_TtCan\_41004] The "Appl\_Watchdog\_Limit" (see chapter 10.1.2.7**

**4.1.2.2.1 [SRS\_TtCan\_41005] The CAN Driver with TTCAN functionality shall** 

*Description:* Timing parameters, synchronization state and master state (see ISO

**provide means for influencing timing parameters and providing information from the TTCAN controller for synchronization purposes.**

8 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

**4.1.2.2.2 [SRS\_TtCan\_41006] The CAN Driver with TTCAN functionality shall support the event synchronized time-triggered communication.**

*Description:* Event-Synchronized communication (see chapter 5.2.3 of ISO 11898-

configurable.

to be configured.

**of ISO 11898-4:2004) shall be configurable.**

*Description:* Activation of "Application\_Watchdog" needs to be configured.

Time, Link-Time or Post-Build-Time.

Time.

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

functionality.

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

*Rationale:* Synchronizing application with communication if required

4:2004) shall be supported. *Rationale:* Synchronizing communication with external events.

*Use Case:* See Rationale.

*Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**4.1.2.2 Normal Operation**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Use Case:* See Rationale.

⌋(RS\_BRF\_01432)

*Use Case:* See Rationale.

⌋(RS\_BRF\_01464)

*Rationale:* See description

⌋(RS\_BRF\_01744)

⌈

⌈

⌈

9 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

**4.1.2.2.3 [SRS\_TtCan\_41007] The CAN Driver with TTCAN functionality shall** 

*Description:* The events which will be supported by ISO 11898-4 shall be available to

**4.1.2.3.1 [SRS\_TtCan\_41008] The CAN Driver with enabled TTCAN functionality** 

*Description:* The CAN Driver with TTCAN functionality shall notify the CAN Interface

*Use Case:* Any state transition is notified to the CAN Interface with TTCAN

**4.1.2.3.2 [SRS\_TtCan\_41009] The CAN Driver with TTCAN functionality shall** 

*Description:* The severe error (S3, see ISO 11898-4:2004 [\[7\]\)](#page-12-5) recovery shall be

with TTCAN functionality if the TTCAN Controller enters error level S3 (Severe Error, see ISO 11898-4:2004 [\[7\]\)](#page-12-5). The notification is done by call of static (non-configurable) callback function implemented inside the CAN

functionality which forwards this notification to the responsible upper layer.

**"Interrupt\_Status\_Vector" of ISO 11898-4:2004.**

**shall provide a notification for severe error (S3).**

Interface with TTCAN functionality.

**not recover from severe error (S3) automatically.**

software driven.

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

*Rationale:* see ISO 11898-4:2004 chapter 9 Failure handling [\[7\]](#page-12-5)

application if needed.

*Use Case:* Application can react on occurred events.

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

*Rationale:* see ISO 11898-4:2004 [\[7\]](#page-12-5)

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

**indicate occurred events according to chapter 10.2.2** 

⌋(RS\_BRF\_01432)

*Type:* Valid

*Dependencies:* --

**4.1.2.3 Fault Operation**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_02168)

*Use Case:* See Rationale

⌋(RS\_BRF\_02168)

⌋(RS\_BRF\_01328)

*Rationale:* See description

⌈

⌈

⌈

10 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

<span id="page-9-0"></span>**4.1.3 CAN Interface with TTCAN functionality**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Type:* Valid

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01640)

*Rationale:* -- *Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01744)

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01592)

⌋(RS\_BRF\_01592)

⌈

⌈

⌈

⌈

**4.1.3.1 [SRS\_TtCan\_41010] A Job List shall be configurable.**

List shall be available.

*Rationale:* Handling of BasicCAN hardware objects

*Rationale:* Handling of BasicCAN hardware objects

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

**configurable Pre-Compile-Time.**

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

*Description:* It shall be configurable Pre-Compile-Time and per controller, whether a Job

**4.1.3.2 [SRS\_TtCan\_41011] If a Job List is available (see SRS\_TtCan\_41010) it shall be executed by a separate Job List Execution Function.**

*Description:* The Job List Execution Function shall be called in task or interrupt context.

**4.1.3.3 [SRS\_TtCan\_41012] "Time Marks" (see ISO 11898-4:2004 [\[7\]\)](#page-12-5) shall be** 

**4.1.3.4 [SRS\_TtCan\_41013] An occurred severe error (S3) shall be processed** 

*Rationale:* The required behaviour for an occured severe error (see ISO 11898-

Handling and recovery is the same as for BusOff events.

4\_2004 [\[7\]\)](#page-12-5) is the same as the AUTOSAR BSW behaviour of a detected

*Description:* The "Time Marks" of ISO 11898-4:2004 shall be configurable.

**as a BusOff (see SRS\_Can\_01029 of CAN SRS)**

*Description:* Severe Error (see ISO 11898-4:2004 [\[7\]\)](#page-12-5),

BusOff.

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

11 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

**4.2.1.1 [SRS\_TtCan\_41002] The additional TTCAN components shall be** 

*Description:* TheCAN stack shall be extended by additional APIs, type definitions and

The CAN stack shall not be available twice (code optimization).

functionality to support TTCAN.

<span id="page-10-0"></span>**4.2 Non-functional requirements**

**integrated into the CAN stack.**

*Rationale:* TTCAN completely uses the CAN stack.

*Supporting Material:* RS Features: RS\_BRF\_00312 [\[5\]](#page-12-6)

<span id="page-10-1"></span>**4.2.1 CAN dependence**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01744)

⌈

SRS\_TtCan\_41007

SRS\_TtCan\_41005, SRS\_TtCan\_41006

SRS\_TtCan\_41004

SRS\_TtCan\_41003

SRS\_TtCan\_41010, SRS\_TtCan\_41011

SRS\_TtCan\_41013

SRS\_TtCan\_41001, SRS\_TtCan\_41002, SRS\_TtCan\_41012, SRS\_TtCan\_41014

SRS\_TtCan\_41008, SRS\_TtCan\_41009

12 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Requirements Tracing**

time services

RS\_BRF\_01328 AUTOSAR RTE shall support scheduling of

RS\_BRF\_01432 AUTOSAR services shall support system

RS\_BRF\_01464 AUTOSAR services shall support

RS\_BRF\_01560 AUTOSAR communication shall support

RS\_BRF\_01592 AUTOSAR communication shall offer data

RS\_BRF\_01640 AUTOSAR communication shall support transmit and receive cancelation

RS\_BRF\_01744 AUTOSAR communication shall support

RS\_BRF\_02168 AUTOSAR diagnostics shall provide a

abnormal operative conditions

requested via the underlying bus

protocol data units

TTCAN

executable entities on defined events

standardized handling of watchdogs

mapping of signals into transferrable

transfer on user request, time based, and

central classification and handling of

**Requirement Description Satisfied by**

13 of 13 Document ID 441:AUTOSAR\_SRS\_TTCAN - AUTOSAR confidential -

<span id="page-12-0"></span>**6 References**

<span id="page-12-1"></span>**6.1 Deliverables of AUTOSAR** 

[1] **[Ttcan]** Specification of TTCAN Driver AUTOSAR\_SWS\_TTCANDriver.pdf

<span id="page-12-4"></span>[3] **[SrsCan]** Requirements on CAN

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_CAN.pdf

<span id="page-12-2"></span>**6.2 Related standard and norms**

Part4: Time triggered communication

[2] **[TtcanIf]** Specification of TTCAN Interface AUTOSAR\_SWS\_TTCANInterface.pdf

AUTOSAR\_RS\_Features.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-12-3"></span>[6] **[TPS\_STDT\_0078]** Software Standardization Template

[4] **[SrsGeneral]** General Requirements on Basic Software Modules

<span id="page-12-6"></span>[5] **[RS\_Features]** Requirements on AUTOSAR Features,

<span id="page-12-5"></span>[7] ISO 11898-4 (2004-08-01), Road vehicles – Controller Area Network (CAN)