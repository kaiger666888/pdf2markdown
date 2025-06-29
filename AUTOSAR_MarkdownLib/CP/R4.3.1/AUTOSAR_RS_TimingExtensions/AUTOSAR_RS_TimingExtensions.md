**Document Title** Requirements on Timing

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 410

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 30

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

Extensions

**Document Change History**

Editorial changes.

Editorial changes.

Editorial changes.

Editorial changes.

Removed requirement

Added requirements RS\_TIMEX\_00013 to

RS\_TIMEX\_00021 because it is an duplicate of RS\_TIMEX\_00009.

RS\_TIMEX\_00021 in order to reflect

Document ID 410: AUTOSAR\_RS\_TimingExtensions

new features to be supported.

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 30

writing from the publisher.

[1 Scope of this document](#page-5-0) 6

[2 Conventions Used](#page-6-0) 7

[3 Use Case and Requirements Tracing](#page-7-0) 8

[4 Requirements](#page-10-0) 11

[5 Supported use cases](#page-20-0) 21

[6 Change History](#page-26-0) 27

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

[5.1 End-to-end timing](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.1 Local Timing Analysis \(Scheduling Analysis\)](#page-20-2) . . . . . . . . . 21 [5.1.2 Analysis of end-to-end timing in open loop control systems](#page-21-0) . 22 [5.1.3 Analysis of end-to-end timing in closed loop control systems](#page-21-1) 22 [5.1.4 Validation of end-to-end timing](#page-21-2) . . . . . . . . . . . . . . . . . 22 [5.2 Synchronization](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.2.1 Sensor data fusion in multi-sensor systems](#page-22-1) . . . . . . . . . . 23 [5.2.2 Actuator synchronization](#page-22-2) . . . . . . . . . . . . . . . . . . . . 23 [5.2.3 Bus synchronization / Gateway](#page-23-0) . . . . . . . . . . . . . . . . . 24 [5.3 Early prediction](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.3.1 Modification impacts due to adding a component](#page-23-2) . . . . . . . 24 [5.3.2 Support for hardware dimensioning](#page-24-0) . . . . . . . . . . . . . . 25 [5.3.3 Topology decisions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . 25

[4.1 Timing properties](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Timing constraints](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Optionality of timing constraints](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12 [4.4 Event chains](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.5 Structure of event chains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.6 Triggering behavior of event chains](#page-12-0) . . . . . . . . . . . . . . . . . . . . 13 [4.7 Synchronization of event chains](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . 13 [4.8 Multiple asynchronous time bases](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [4.9 Loop-back signal flow in sender-receiver communication](#page-13-1) . . . . . . . . 14 [4.10 Validity of timing properties and constraints](#page-14-0) . . . . . . . . . . . . . . . 15 [4.11 Mode dependency](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.12 Sensor/actuator delay](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.13 Specification of timing resources](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [4.14 Runnable Entities](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.15 Timing Requirements of SW-Components](#page-16-0) . . . . . . . . . . . . . . . . 17 [4.16 Some elements of the Timing Extensions shall be blueprintable](#page-16-1) . . . . 17 [4.17 Synchronization constraint on events](#page-17-0) . . . . . . . . . . . . . . . . . . . 18 [4.18 Predefined events for port interfaces at VFB level](#page-17-1) . . . . . . . . . . . . 18 [4.19 AUTOSAR Methodology support](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18 [4.20 Support for events indicating variable accesses](#page-18-0) . . . . . . . . . . . . . 19 [4.21 Age constraint on assembly connector](#page-18-1) . . . . . . . . . . . . . . . . . . 19

**Table of Contents**

3 of 30

[6.1 Change History for AUTOSAR R4.0.3 against R4.0.1](#page-26-1) . . . . . . . . . . 27 [6.1.1 Removed SRS Items](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . 27 [6.1.2 Changed SRS Items](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . 27 [6.1.3 Added SRS Items](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.2 Change History for AUTOSAR R4.1.1 against R4.0.3](#page-26-5) . . . . . . . . . . 27 [6.2.1 Removed SRS Items](#page-26-6) . . . . . . . . . . . . . . . . . . . . . . 27 [6.2.2 Changed SRS Items](#page-26-7) . . . . . . . . . . . . . . . . . . . . . . . 27 [6.2.3 Added SRS Items](#page-26-8) . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.3 Change History for AUTOSAR R4.1.2 against R4.1.1](#page-27-0) . . . . . . . . . . 28 [6.3.1 Removed SRS Items](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28 [6.3.2 Changed SRS Items](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . 28 [6.3.3 Added SRS Items](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.4 Change History for AUTOSAR R4.1.3 against R4.1.2](#page-27-4) . . . . . . . . . . 28 [6.4.1 Removed SRS Items](#page-27-5) . . . . . . . . . . . . . . . . . . . . . . 28 [6.4.2 Changed SRS Items](#page-27-6) . . . . . . . . . . . . . . . . . . . . . . . 28 [6.4.3 Added SRS Items](#page-27-7) . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.5 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-28-0) . . . . . . . . . . 29 [6.5.1 Removed SRS Items](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . 29 [6.5.2 Changed SRS Items](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [6.5.3 Added SRS Items](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.6 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-28-4) . . . . . . . . . . 29 [6.6.1 Removed SRS Items](#page-28-5) . . . . . . . . . . . . . . . . . . . . . . 29 [6.6.2 Changed SRS Items](#page-28-6) . . . . . . . . . . . . . . . . . . . . . . . 29 [6.6.3 Added SRS Items](#page-28-7) . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.7 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-28-8) . . . . . . . . . . 29 [6.7.1 Removed SRS Items](#page-28-9) . . . . . . . . . . . . . . . . . . . . . . 29 [6.7.2 Changed SRS Items](#page-28-10) . . . . . . . . . . . . . . . . . . . . . . . 29 [6.7.3 Added SRS Items](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.8 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-29-1) . . . . . . . . . . 30 [6.8.1 Removed SRS Items](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . 30 [6.8.2 Changed SRS Items](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . 30 [6.8.3 Added SRS Items](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . 30

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

4 of 30

**Bibliography**

<span id="page-4-0"></span>[1] Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

York, NY, USA, 2002.

USA, 2001.

5 of 30

Digital Techniques, 152(2): 148 to 166, March 2005.

tems, p. 101 to 104, Geneva, Switzerland, March 2000.

<span id="page-4-1"></span>[2] R. Henia, A. Hamann, M. Jersak, R. Racu, K. Richter, and R. Ernst. System Level Performance Analysis - The SymTA/S Approach. IEE Proceedings Computers and

<span id="page-4-2"></span>[3] T. Pop, P. Eles, and Z. Peng. Holistic Scheduling and Analysis of Mixed Time/Event-Triggered Distributed Embedded Systems. In Proc. of the International Symposium on Hardware/Software Codesign (CODES), p. 187 to 192, New

<span id="page-4-3"></span>[4] M. G. Harbour, J. J. Gutierrez Garcia, J. C. Palencia Gutierrez, and J. M. Drake Moyano. MAST: Modeling and Analysis Suite for Real-Time Applications. In Proc. Euromicro Conference on Real-Time Systems (ECRTS), p. 125, Washington, DC,

<span id="page-4-4"></span>[5] L. Thiele, S. Chakraborty, and M. Naedele. Real-Time Calculus for Scheduling Hard Real-Time Systems. In Proc. International Symposium on Circuits and Sys-

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-5-0"></span>**1 Scope of this document**

the AUTOSAR templates.

6 of 30

fication of Timing Extensions [\[1\]](#page-4-0).

This document collects the requirements on the Timing Model and its incorporation into

The main goal of the Timing Model is the extension of the AUTOSAR templates with timing information to enable the analysis and validation of a system's timing behavior.

The requirements collected in this document will be satisfied by the AUTOSAR Speci-

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-6-0"></span>**2 Conventions Used**

be used to indicate requirements.

in [TPS\_STDT\_00078].

7 of 30

The representation of requirements in AUTOSAR documents follows the table specified

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-7-0"></span>**3 Use Case and Requirements Tracing**

<span id="page-7-2"></span>**[UC\_TIMEX\_00002]** Analysis of end-to-end timing in open loop control

<span id="page-7-3"></span>**[UC\_TIMEX\_00003]** Analysis of end-to-end timing in closed loop control systems

systems

8 of 30

The following table list all use cases and links them to the related requirements.

<span id="page-7-1"></span>**[UC\_TIMEX\_00001]** Local Timing Analysis (Scheduling Analysis) [\[RS\\_TIMEX\\_00001\]](#page-10-3)

<span id="page-7-4"></span>**[UC\_TIMEX\_00004]** Validation of end-to-end timing [\[RS\\_TIMEX\\_00001\]](#page-10-3)

— AUTOSAR CONFIDENTIAL —

**Use Case Description Satisfied by**

AUTOSAR CP Release 4.3.1

[\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

[\[RS\\_TIMEX\\_00001\]](#page-10-3) [\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00009\]](#page-13-3) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

[\[RS\\_TIMEX\\_00001\]](#page-10-3) [\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00009\]](#page-13-3) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

[\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00009\]](#page-13-3) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-8-0"></span>**[UC\_TIMEX\_00005]** Sensor data fusion in multi-sensor systems [\[RS\\_TIMEX\\_00001\]](#page-10-3)

<span id="page-8-1"></span>**[UC\_TIMEX\_00006]** Actuator synchronization [\[RS\\_TIMEX\\_00001\]](#page-10-3)

<span id="page-8-2"></span>**[UC\_TIMEX\_00007]** Bus synchronization / Gateway [\[RS\\_TIMEX\\_00001\]](#page-10-3)

<span id="page-8-3"></span>**[UC\_TIMEX\_00008]** Modification impacts due to adding a component [\[RS\\_TIMEX\\_00001\]](#page-10-3)

<span id="page-8-4"></span>**[UC\_TIMEX\_00009]** Support for hardware dimensioning [\[RS\\_TIMEX\\_00001\]](#page-10-3)

— AUTOSAR CONFIDENTIAL —

9 of 30

AUTOSAR CP Release 4.3.1

[\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

[\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

[\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

[\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

[\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-9-0"></span>**[UC\_TIMEX\_00010]** Topology decisions [\[RS\\_TIMEX\\_00001\]](#page-10-3)

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

10 of 30

AUTOSAR CP Release 4.3.1

[\[RS\\_TIMEX\\_00002\]](#page-10-4) [\[RS\\_TIMEX\\_00004\]](#page-11-3) [\[RS\\_TIMEX\\_00005\]](#page-11-4) [\[RS\\_TIMEX\\_00006\]](#page-12-2) [\[RS\\_TIMEX\\_00007\]](#page-12-3) [\[RS\\_TIMEX\\_00008\]](#page-13-2) [\[RS\\_TIMEX\\_00010\]](#page-14-3) [\[RS\\_TIMEX\\_00011\]](#page-14-4) [\[RS\\_TIMEX\\_00012\]](#page-14-5)

This chapter describes all requirements which are the basis for the AUTOSAR Specifi-

The AUTOSAR templates shall provide the means to describe the timing properties of a system's dynamics, which are determined by the consumption

The description of timing properties in the AUTOSAR templates is an essential prerequisite for the analysis and validation of a system's timing behavior or its

impacts, support for hardware dimensioning, system configuration optimization

of computation, communication, and other hardware resources.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00008,](#page-8-3)*

> The AUTOSAR templates shall provide the means to describe timing constraints, such as software and hardware latency, input/output delay, synchronization, and runnable execution order constraints with clearly defined semantics. Also, the scope and the boundaries of timing constraints shall be

*Use Case:* Analysis and validation of timing behavior, support for hardware dimensioning,

— AUTOSAR CONFIDENTIAL —

The description of timing constraints in the AUTOSAR templates is an essential prerequisite to formally capture expectations and limitations on a system's timing behavior which guide the system generation process and can be used to

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-10-0"></span>**4 Requirements**

cation of Timing Extensions.

<span id="page-10-1"></span>**4.1 Timing properties**

*Dependencies:* None identified.

<span id="page-10-2"></span>**4.2 Timing constraints**

*Type:* valid

*Description:*

*Rationale:*

*Supporting*

11 of 30

*Material:* None

*[UC\\_TIMEX\\_00009,](#page-8-4) [UC\\_TIMEX\\_00010\)](#page-9-0)*

<span id="page-10-4"></span>**[RS\_TIMEX\_00002] Timing constraints** d

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-11-3)

explicitly described.

validate a given system configuration.

system configuration optimization

*Material:* None

*Type:* valid

*Description:*

*Rationale:*

*Supporting*

<span id="page-10-3"></span>**[RS\_TIMEX\_00001] Timing properties** d

prediction early in the process.

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00008,](#page-8-3)*

*Description:* The usage of timing constraints in the AUTOSAR templates shall be optional.

safety-related sub-systems, but not for the complete system.

The AUTOSAR templates shall provide the means to describe timing specific

event chains. An event chain is used as the subject to attach a timing constraint. It describes the temporal correlation between two observable events, referred to as stimulus and response, that have a functional

*Rationale:* Event chains are an essential prerequisite to define the scope and semantics of

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00008,](#page-8-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Rationale:* Usually timing constraints are only specified for a limited number of e.g.

*[UC\\_TIMEX\\_00009,](#page-8-4) [UC\\_TIMEX\\_00010\)](#page-9-0)*

*Type:* valid

*Material:* None

<span id="page-11-1"></span>**4.4 Event chains**

*Type:* valid

*Description:*

*Supporting*

*Supporting*

c*()*

*Dependencies:* None identified.

<span id="page-11-3"></span>**[RS\_TIMEX\_00004] Event chains** d

*Dependencies:* None identified.

*[UC\\_TIMEX\\_00009,](#page-8-4) [UC\\_TIMEX\\_00010\)](#page-9-0)*

<span id="page-11-2"></span>**4.5 Structure of event chains**

<span id="page-11-4"></span>**[RS\_TIMEX\_00005] Structure of event chains** d

*Material:* None

*Type:* valid

12 of 30

dependency.

timing constraints. *Use Case:* Analysis and validation of timing behavior

<span id="page-11-0"></span>**4.3 Optionality of timing constraints**

<span id="page-11-5"></span>**[RS\_TIMEX\_00003] Optionality of timing constraints** d

*Use Case:* Analysis and validation of timing behavior

It shall be possible to organize event chains in hierarchies. That is, event chains can be built up from arbitrary event sub-chains. Leaves of the hierarchy are atomic event chains. Atomic event chains are defined in the sense that stimulus

and response are clearly defined by the interaction semantics. *Rationale:* A hierarchical event chain structure supports the scalability and evolvability of

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00008,](#page-8-3)*

*Description:* The AUTOSAR templates shall provide the means to describe the triggering behavior (e.g. periodic, sporadic, and arbitrary) of event chains.

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00008,](#page-8-3)*

> The AUTOSAR templates shall provide the means to describe timing constraints for the synchronization of multiple event chains with possibly

*Rationale:* Synchronization is a key issue when redundant communication is considered.

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

The analysis and validation of an event chain's timing constraints requires to make assumptions about the occurrence characteristics of the according

timing constraints. *Use Case:* Analysis and validation of timing behavior

<span id="page-12-0"></span>**4.6 Triggering behavior of event chains**

<span id="page-12-2"></span>**[RS\_TIMEX\_00006] Triggering behavior of event chains** d

stimulus and response events.

*Use Case:* Analysis and validation of timing behavior

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-11-3)

*[UC\\_TIMEX\\_00009,](#page-8-4) [UC\\_TIMEX\\_00010\)](#page-9-0)*

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-11-3)

*[UC\\_TIMEX\\_00009,](#page-8-4) [UC\\_TIMEX\\_00010\)](#page-9-0)*

<span id="page-12-1"></span>**4.7 Synchronization of event chains**

<span id="page-12-3"></span>**[RS\_TIMEX\_00007] Synchronization of event chains** d

*Use Case:* Analysis and validation of timing behavior *Dependencies:* [\[RS\\_TIMEX\\_00002\]](#page-10-4),[\[RS\\_TIMEX\\_00004\]](#page-11-3)

independent stimulus and response events.

*Description:*

*Supporting*

*Material:* None

*Type:* valid

*Material:* None

*Type:* valid

*Material:* None

*Description:*

*Supporting*

13 of 30

*Rationale:*

*Supporting*

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00009,](#page-8-4)*

*Description:* The AUTOSAR templates shall provide the means to describe multiple asynchronous clocks/time bases and their interrelation. *Rationale:* In networked systems it is reasonable to describe synchronous events even for

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00009,](#page-8-4)*

<span id="page-13-1"></span>**4.9 Loop-back signal flow in sender-receiver communication**

<span id="page-13-3"></span>**[RS\_TIMEX\_00009] Loop-back signal flow in sender-receiver communication** d

*Description:* It shall be possible to annotate connections among SWCs on VFB level, to

shall be buffered as the loop-back for the next execution.

— AUTOSAR CONFIDENTIAL —

runnable entities can be determined.

c*[\(UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004\)](#page-7-4)*

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3), [\[RS\\_TIMEX\\_00003\]](#page-11-5)

*Material:* Requirements on BSW & RTE Features

indicate that a sender-receiver communication needs to be buffered.

sender-receiver communication there is a natural signal flow implied in this composition where one SW-Component produces some data which is then consumed and further processed by another software component. When such a setup also contains loop-back of signals it is no longer possible to determine which signal-flow is to be processed during one pass and which signal flow

A filter algorithm which is implemented using several software components and feeds the result of the algorithm back as an input. When this loop-back signal flow is annotated, the relationships between the other software components can be arranged in a sequence and the execution order of the involved

Document ID 410: AUTOSAR\_RS\_TimingExtensions

Analysis and validation of timing behavior in closed loop control systems

When software components are connected to work together using

*[UC\\_TIMEX\\_00010\)](#page-9-0)*

*Type:* valid

*Material:* None

*[UC\\_TIMEX\\_00010\)](#page-9-0)*

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting*

14 of 30

*Supporting*

*Dependencies:* None identified.

<span id="page-13-0"></span>**4.8 Multiple asynchronous time bases**

<span id="page-13-2"></span>**[RS\_TIMEX\_00008] Multiple asynchronous time bases** d

*Use Case:* Analysis and validation of timing behavior

multiple asynchronous time bases.

<span id="page-14-0"></span>**4.10 Validity of timing properties and constraints**

configuration.

*[UC\\_TIMEX\\_00009,](#page-8-4) [UC\\_TIMEX\\_00010\)](#page-9-0)*

<span id="page-14-4"></span>**[RS\_TIMEX\_00011] Mode dependency** d

ECU level.

*[UC\\_TIMEX\\_00009,](#page-8-4) [UC\\_TIMEX\\_00010\)](#page-9-0)*

<span id="page-14-2"></span>**4.12 Sensor/actuator delay**

<span id="page-14-5"></span>**[RS\_TIMEX\_00012] Sensor/actuator delay** d

*Use Case:* Analysis and validation of timing behavior

<span id="page-14-1"></span>**4.11 Mode dependency**

*Type:* valid

*Material:* None

*Type:* valid

*Description:*

15 of 30

*Description:*

*Supporting*

*Use Case:* Analysis and validation of timing behavior *Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3),[\[RS\\_TIMEX\\_00002\]](#page-10-4)

*Type:* valid

*Material:* None

*Description:*

*Rationale:*

*Supporting*

<span id="page-14-3"></span>**[RS\_TIMEX\_00010] Validity of timing properties and constraints** d

specific implementation and target platform.

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00008,](#page-8-3)*

*Rationale:* Depending on the mode a system's behavior may change, which has an impact

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00008,](#page-8-3)*

on the system's timing characteristics.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3),[\[RS\\_TIMEX\\_00002\]](#page-10-4),[\[RS\\_TIMEX\\_00010\]](#page-14-3)

actuator) software component on VFB level.

— AUTOSAR CONFIDENTIAL —

The AUTOSAR templates shall provide the means to describe the validity of timing properties and constraints, e.g. for a certain hardware or software

To utilize timing properties and constraints correctly, it is necessary to know the context in which they were obtained: for example a WCET is only valid for a

The AUTOSAR templates shall provide the means to describe the dependency of timing properties and constraints on operation modes defined on system and

The AUTOSAR templates shall provide the means to describe the time relation between a physical sensor acquisition (or a physical actuator change) and the availability (or provision) of the corresponding data on the port of a sensor (or

Document ID 410: AUTOSAR\_RS\_TimingExtensions

This information can be used to specify the time delay for the data flow between

a physical sensor (or actuator) to the corresponding sensor (or actuator) software component without referring to a concrete hardware realization.

c*[\(UC\\_TIMEX\\_00001,](#page-7-1) [UC\\_TIMEX\\_00002,](#page-7-2) [UC\\_TIMEX\\_00003,](#page-7-3) [UC\\_TIMEX\\_00004,](#page-7-4) [UC\\_TIMEX\\_00005,](#page-8-0) [UC\\_TIMEX\\_00006,](#page-8-1) [UC\\_TIMEX\\_00007,](#page-8-2) [UC\\_TIMEX\\_00008,](#page-8-3)*

<span id="page-15-2"></span>**[RS\_TIMEX\_00013] Specification of timing resources for software-component**

One of the main criteria for mapping of SW-C onto ECUs is the resource requirement of the complete SW system assigned to a single ECU. In order to estimate the total amount of resources required for a software system, it is necessary to have the information for each of the assigned SW-Cs. Concerning this use case, the relevant CPU specific resource information is the worst case execution time. Again, please note that the overall use case can not fully be covered within the scope of this document because the final assessment of resource consumption is only feasible in the context of an ECU configuration. On the other hand, the assessment in the scope of the ECU configuration

needs preparation by specifying resource claims in the scope of a

time of an executable entity in order to ensure proper integration.

*Rationale:* For integration purposes it is necessary to specify the worst case execution

*Use Case:* It shall be possible to impose executim time constraints on executable entities in order to ensure temporal resource consumption.

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-15-3"></span>**[RS\_TIMEX\_00014] Sequence of execution of runnable entities** d

software-component. This constraint is mainly caused by the fact that the relevant basic software configuration can only be available in the scope of an ECU configuration for the first time in the workflow. It is obvious that the basic software contributes to a more or less large extend to the overall resource

*Rationale:*

*Supporting*

**description** d

*Description:*

*Supporting*

c*()*

16 of 30

*Type:* valid

*Material:* None

*Use Case:* Analysis and validation of timing behavior

<span id="page-15-0"></span>**4.13 Specification of timing resources**

consumption.

*Dependencies:* [FDUC 3.2.8]

<span id="page-15-1"></span>**4.14 Runnable Entities**

*Material:* None

*Type:* valid

*Dependencies:* [\[RS\\_TIMEX\\_00002\]](#page-10-4)

*[UC\\_TIMEX\\_00009,](#page-8-4) [UC\\_TIMEX\\_00010\)](#page-9-0)*

*Description:* The template must allow specifying: Constraint on the order of execution of

The SW-Component template must allow specifying the timing-requirements of

• the time between a stimulus like e.g. the state change of a hardware or software entity and the expected reaction of the system (e.g. response,

different runnable entities

<span id="page-16-0"></span>**4.15 Timing Requirements of SW-Components**

• Period

• Reaction time

<span id="page-16-2"></span>**[RS\_TIMEX\_00015] Timing-requirements of SW-Components** d

• how often it has to be run

actuator activation)

each runnable entity of a SW-Component (e.g.):

The SW-Component template must allow describing:

<span id="page-16-1"></span>**4.16 Some elements of the Timing Extensions shall be blueprint-**

<span id="page-16-3"></span>**[RS\_TIMEX\_00016] Some elements of the Timing Extensions shall be blueprint-**

*Rationale:* The information contained in the Application Interface Specification shall be

— AUTOSAR CONFIDENTIAL —

annotated with the tolerated age, periods, etc.

The Timing Extensions shall enable one to specifying timing constraints for elements, namely elements of port interfaces, part of the Application Interface

Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Rationale:* None *Use Case:* None

*Material:* None

*Type:* valid

*Use Case:* None

*Material:* None

**able**

*Type:* valid

*Use Case:* None

specification.

*Dependencies:* [\[RS\\_TIMEX\\_00013\]](#page-15-2)

*Description:*

*Rationale:*

*Supporting*

c*()*

**able** d

17 of 30

*Description:*

*Supporting*

c*()*

*Dependencies:* [RS\_SWCT\_00090]

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3)

<span id="page-17-0"></span>**4.17 Synchronization constraint on events**

<span id="page-17-3"></span>**[RS\_TIMEX\_00017] Synchronization constraint on events** d

two or more timing descrition events.

<span id="page-17-1"></span>**4.18 Predefined events for port interfaces at VFB level**

to ports, like trigger port.

such ports.

<span id="page-17-2"></span>**4.19 AUTOSAR Methodology support**

<span id="page-17-5"></span>**[RS\_TIMEX\_00019] AUTOSAR Methodology support** d

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3)

<span id="page-17-4"></span>**[RS\_TIMEX\_00018] Predefined events for port interfaces at VFB level** d

*Description:* The Timing Extensions shall provide timing description event types dedicated

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

Due to the introduction of new types of ports, like the trigger port, the Timing Extensions shall provide specific types of timing description events to support

*Description:* The Timing Extension shall enable on to impose synchronization constraints on

systems where information from several wheels are important.

While building up systems it is necessary to specify that the occurrence of events shall be synchronous, like in case of a turn signal indicator, anti blocking

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

c*()*

18 of 30

c*()*

c*()*

*Material:* None

*Type:* valid

*Use Case:* None

*Material:* None

*Type:* valid

*Use Case:* None

*Material:* None

*Type:* valid

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3)

*Description:* The Timing Extensions shall provide means to support reuse and the usage of timing models already specified on the SW-C type level.

use of timing models from different timing views.

<span id="page-18-0"></span>**4.20 Support for events indicating variable accesses**

variable access.

<span id="page-18-1"></span>**4.21 Age constraint on assembly connector**

<span id="page-18-3"></span>**[RS\_TIMEX\_00021] Age constraint on assembly connector** d

*Description:* The Timing Extension shall provide means to annotate assembly connectors in

— AUTOSAR CONFIDENTIAL —

order to resolve cycles in data flow and data dependencies respectively.

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-18-2"></span>**[RS\_TIMEX\_00020] Support for events indicating variable accesses** d

*Description:* The Timing Extension shall provide means to reference the point-in-time when executable entities, namely runnable entities, access variables.

> In some cases it is necessary to reference the point-in-time when executable entities access variable data and being capable to impose timing constraints on these timing description events. For example, in the VFB timing view an age constraint is imposed on the point-in-time a variable data prototype is received. But there may be several executable entities accessing such variable data, but some of those executable entities may have different age timing constraints. In order to aavoid that such runnable entities are mapped to task with a higher activation frequency than required, it would be good to annotate the specific

> The Timing Extensions lack the support of supporting reuse in an efficient way. In order to accomplish this the Timing Extension shall provide means to make

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

c*()*

19 of 30

c*()*

*Use Case:* None

*Material:* None

*Type:* valid

*Use Case:* None

*Material:* None

*Type:* removed

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3)

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3)

Typically, in complex systems it is often the case that SW-C produces data that is consumed by other SW-C which in turn produce data that is consumed by such SW-C again. In the simplest case, one SW-Cs produces data that is consumed by another one, and vice versa. In order to resolve such cyclic dependencies there must be a capability to annotate the producer-consumer relationship which is most important, such that the data required by one SW-C (A) is produced by the other SW-C (B) before the "'first"' SW-C (A) is executed.

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Rationale:*

*Supporting*

c*()*

20 of 30

*Use Case:* None

*Material:* None

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-10-3)

<span id="page-20-0"></span>**5 Supported use cases**

timing-relevant problems. These include

<span id="page-20-1"></span>**5.1 End-to-end timing**

given timing constraints.

tion purposes.

lowing sections.

c*()*

21 of 30

The timing information in AUTOSAR shall support the following use cases.

• timing constraints mainly driven by closed loop control characteristics

• transmission of data in equidistant time slices, forced by FlexRay bus

One typical use case for the information given by the timing model of AUTOSAR is timing analysis. Timing analysis is a rather general term that can be split up into various sub-activities needed to be done to obtain an overall end-to-end timing analysis. It can be distinguished between the local timing analysis of a single resource (an ECU or bus) and the global timing analysis of several interconnected resources (ECUs and busses). Timing analysis results can be used for validation by comparing analysis results with

An engineer might want to analyze the local timing behavior of a single resource with no respect to global dependencies. Thus, the local timing analysis addresses isolated scheduling questions regarding either a single bus or an ECU (a processor on that ECU). For example, in an early design phase this can help to get an impression of the resource utilization. Furthermore, local timing analysis can be also used for optimiza-

Local timing analysis is a basis for end-to-end analysis. This is addressed in the fol-

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

• calculation of application data synchronous to bus schedule

<span id="page-20-2"></span>**5.1.1 Local Timing Analysis (Scheduling Analysis)**

**[UC\_TIMEX\_00001] Local Timing Analysis (Scheduling Analysis)** d

The functional use cases depicted within the following sections are derived by practical applications implemented and experienced within several pre-series projects. The use cases are gathered from chassis applications. They are derived from functional implementations of vehicle functions. Therefore, the following descriptions do not depict specific applications but explain common characteristics of chassis functions utilizing

<span id="page-21-0"></span>**5.1.2 Analysis of end-to-end timing in open loop control systems**

Analysis of end-to-end timing includes:

• Analysis of end-to-end delay

<span id="page-21-2"></span>**5.1.4 Validation of end-to-end timing**

**[UC\_TIMEX\_00004] Validation of end-to-end timing** d

validated against the given set of timing constraints.

the end-to-end delay.

d

c*()*

d

c*()*

c*()*

22 of 30

**[UC\_TIMEX\_00002] Analysis of end-to-end timing in open loop control systems**

Typical open loop control systems contain at least a sensor, a controller, and an actuator component. For analysis of such a control system the end-to-end timing is needed.

• Identification of different event chains and alternative event chain segments.

• Scrutinize the impact of different execution orders on timing properties, namely

• Determine the degrees of freedom in the event chain and/or the execution order.

• Select the most reasonable, i.e. most reliable or most effective, event chain.

**[UC\_TIMEX\_00003] Analysis of end-to-end timing in closed loop control systems**

In comparison to the analysis of end-to-end timing in open loop control systems the closed loop control systems contain one or more feedback loops. The analysis requires the identification and description of these feedback loops and how to deal with them in terms of timing. Furthermore, the impact of the timing properties shall be analyzable.

Based on the results obtained during the analysis of end-to-end timing it shall be possible to validate whether the acual/given timing behaviour of the system satisfies its constraints. Concrete examples include validation of response times, buffer sizes or throughput. In all cases results of the analysis methods (e.g. [\[2\]](#page-4-1), [\[3\]](#page-4-2), [\[4\]](#page-4-3), [\[5\]](#page-4-4)) or simulation/measurement can be used to determine the system timing behaviour to be

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-21-1"></span>**5.1.3 Analysis of end-to-end timing in closed loop control systems**

Synchronization in timing analysis is concerned with the time correlation of concurrent event chains within a common functional context. Two or more event chains are said to be synchronous, if the occurences of the corresponding stimulus and/or response

A modern automobile typically features several sensors across its on-board network. These sensors can be used by many software functions. Some of them require data from different sensors simultaneously to calculate a more sophisticated correlation of

Examples for functions that include sensor data fusion are ACC (adaptive cruise control, requiring radar and wheel data) or PDC (park distance control, requiring several

Timing analysis of this kind of functions can not only focus on isolated signal paths of each sensor for its own. The more interesting part is the synchronization of these paths involved in the function. Hence, the timing model must be capable of expressing *synchronicity constraints* for several event chains and offer the information needed for

Additional to the before mentioned use case regarding sensor data fusion, it must be possible to synchronize actuators as well. Modern control systems contain distributed intelligent actuators, whose synchronization is crucial in order to ensure simultaneous operation. One example for an application of this use case is the synchronous door opening function. General speaking, such use cases have the common behavior that the access to the actuators is triggered by the same stimulus event. If the access shall be synchronized, then a specification of such timing constraints must be possible.

A typical example is the synchronization of the hazard warning light. First of all, event chains are specified for each indicator light, modeling the timing flow between the change of the hazard warning light switch and the state change of the indicators (e.g. blinking). The stimulus events of the several event chains are correlated, namely the change of the switch. For the response events (namely the activation of the indicator

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

events conincide in time with a certain predefined tolerance.

**[UC\_TIMEX\_00005] Sensor data fusion in multi-sensor systems** d

Herefore the following use cases shall be regarded.

<span id="page-22-1"></span>**5.2.1 Sensor data fusion in multi-sensor systems**

sensors of one type to gain an overall environment model).

<span id="page-22-0"></span>**5.2 Synchronization**

sensor information.

their validation.

<span id="page-22-2"></span>**5.2.2 Actuator synchronization**

**[UC\_TIMEX\_00006] Actuator synchronization** d

c*()*

23 of 30

lights) it must be possible to specify a synchronization constraint in order to restrict the

There are several scenarios for Gateway synchronization. The gateway could be synchronized with one or more FlexRay bus to reduce sending or reading delays of gatways tasks. It should also be possible to synchronize several gateway activities to

The previous section has depicted general use cases, where an appropriate, timing augmented AUTOSAR meta model is an enabler for End-To-End timing analysis in different domains. In the following section regarding early prediction, we address now use cases where such an analysis framework can be used in order to enable *timing analysis during design phase*. Thus, an early prediction of the timing behavior can be done, resolving potential weak points in the design as soon as possible. The timing validation is made based on estimates or partly known timing information in system

occurrence of the response events, i.e. to force their synchronized activation.

<span id="page-23-0"></span>**5.2.3 Bus synchronization / Gateway**

<span id="page-23-1"></span>**5.3 Early prediction**

design or specification phases.

**[UC\_TIMEX\_00007] Bus synchronization / Gateway** d

optimize the transmission time on the subsequent CAN.

<span id="page-23-2"></span>**5.3.1 Modification impacts due to adding a component**

**[UC\_TIMEX\_00008] Modification impacts due to adding a component** d

Component integration is a manifolded problem. First of all, the component to be integrated must provide timing data to enable analysis (and simulation, respectively) whether the component would fit into the target system, as well as to determine the impact on the target system. So the target system imposes some timing constraints on the component to be integrated. On the other hand the component to be integrated imposes some timing constraints on the target system in order to operate properly.

The timing uncertainty in this use-case is rather limited compared to use-case hardware dimensioning. Timing properties and most of the constraints are well known in the system already. Also the timing properties (and possible constraints) of the components that should be integrated are known at least in certain parts or can be provided on a rough estimate. Nevertheless, the impact on timing for intergration of the additional component could be analyzed and validated. Even if the new component is not yet implemented (so properties are based on completely guessed values) this use-case can

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

c*()*

c*()*

24 of 30

avoid expensive software re-design or even hardware modifications (e.g. increased

The main reason for this use case is the fact that due to a wrong timing behaviour the integration of new software to existing systems can lead to unexpected phenomenons like priority inversion, deadlocks and so on. Therefore, a simple calculation of the established (let's say, *70 percent CPU usage*) and the new (*20 percent*, for example)

Hardware resources[1](#page-24-2) significantly influence the timing behavior of software. On the other hand hardware cost should be limited to the absolute minimum, since they dominate piece costs. Thus, for minimizing costs, it is straightforward to search in the

that barely fullfil the timing constraints. The basic questions which are of importance could be the clock-rate of an ECU, the bandwidth of a bus or the access speed for memory modules and so on. A basic requirement is that the influence of hardware configurations for timing properties are known (At least as guessed values). If this holds, timing behavior could be validated for certain hardware settings and the minimal

The main goal of fixing a specific topology is the optimization of the whole system with respect to predefined quality criteria. These may include maximum latencies, minimum bus load and so on. The mentioned decisions are made on the base of a state the system is in. To determine this state, analyzable information is needed which provides

With respect to timing, one meaningful optimization criterion is a minimum age of sensor data at its processing. Consider a FlexRay based communication system with a length of the communication cycle of 10ms. If a sensor ECU providing data each 40ms, there may be good reasons to use cycle multiplexing, assigning a certain slot at each

th communication cycle to the sensor ECU. However, reaching the goal of minimum data age, additional information is needed. Thus, defining the actual FlexRay slot to be

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-24-2"></span><sup>1</sup>e.g. computational power and bandwidth, but also access times for memory.

for this use case a fixed system topology is assumed

to allow software components to provide timing properties

software and their addition is not an acceptable consideration of timing behavior.

ECU-clock) in early design phases.

<span id="page-24-0"></span>**5.3.2 Support for hardware dimensioning**

hardware design space[2](#page-24-3)

<span id="page-24-1"></span>**5.3.3 Topology decisions**

**[UC\_TIMEX\_00009] Support for hardware dimensioning** d

cost solution could be chosen in early design phases.

**[UC\_TIMEX\_00010] Topology decisions** d

access to the system's characteristics.

c*()*

c*()*

4

<span id="page-24-3"></span>2

25 of 30

assigned to the sensor ECU (and multiplexed with other data or - even - ECUs) needs exact knowledge about the points in time when the sensor data can be written to the buffers of the FR communication controller. This slot should be as close as possible at the time the sensor is availabe in the HW buffers. This may include estimated jitter values and release offsets referred to a certain reference event (like the *FR cycle start*), for example. Formal means for providing the mentioned information need to be

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

defined within the upcoming concept.

c*()*

26 of 30

<span id="page-26-0"></span>**6 Change History**

<span id="page-26-2"></span>**6.1.1 Removed SRS Items**

<span id="page-26-3"></span>**6.1.2 Changed SRS Items**

<span id="page-26-4"></span>**6.1.3 Added SRS Items**

<span id="page-26-6"></span>**6.2.1 Removed SRS Items**

<span id="page-26-7"></span>**6.2.2 Changed SRS Items**

<span id="page-26-8"></span>**6.2.3 Added SRS Items**

**Number Heading**

None.

None.

None.

None.

None.

27 of 30

<span id="page-26-1"></span>**6.1 Change History for AUTOSAR R4.0.3 against R4.0.1**

<span id="page-26-5"></span>**6.2 Change History for AUTOSAR R4.1.1 against R4.0.3**

[\[RS\\_TIMEX\\_00013\]](#page-15-2) Specification of timing resources (formerly RS\_SWCT\_02050)

[\[RS\\_TIMEX\\_00015\]](#page-16-2) Timing requirements for SW-C (formerly RS\_SWCT\_03080)

[\[RS\\_TIMEX\\_00016\]](#page-16-3) Some elements of the Timing Extensions shall be blueprintable

[\[RS\\_TIMEX\\_00014\]](#page-15-3) Sequence of execution of runnable entities [\[RS\\_TIMEX\\_00015\]](#page-16-2) Timing-requirements of SW-Components

[\[RS\\_TIMEX\\_00018\]](#page-17-4) Predefined events for port interfaces at VFB level

[\[RS\\_TIMEX\\_00020\]](#page-18-2) Support for events indicating variable accesses

[\[RS\\_TIMEX\\_00017\]](#page-17-3) Synchronization constraint on events

[\[RS\\_TIMEX\\_00021\]](#page-18-3) Age constraint on assembly connector

[\[RS\\_TIMEX\\_00019\]](#page-17-5) AUTOSAR Methodology support

[\[RS\\_TIMEX\\_00014\]](#page-15-3) Sequence of execution of runnable entities (formerly RS\_SWCT\_03060)

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

[\[RS\\_TIMEX\\_00013\]](#page-15-2) Specification of timing resources for software-component description

**Table 6.1: Added Specification Items in 4.1.1**

[\[RS\\_TIMEX\\_00021\]](#page-18-3) Age constraint on assembly connector. NOTE. Duplicate of

**Table 6.2: Removed Specification Items in 4.1.2**

<span id="page-27-0"></span>**6.3 Change History for AUTOSAR R4.1.2 against R4.1.1**

<span id="page-27-4"></span>**6.4 Change History for AUTOSAR R4.1.3 against R4.1.2**

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

[\[RS\\_TIMEX\\_00009\]](#page-13-3)

<span id="page-27-1"></span>**6.3.1 Removed SRS Items**

**Number Heading**

<span id="page-27-2"></span>**6.3.2 Changed SRS Items**

<span id="page-27-3"></span>**6.3.3 Added SRS Items**

<span id="page-27-5"></span>**6.4.1 Removed SRS Items**

<span id="page-27-6"></span>**6.4.2 Changed SRS Items**

<span id="page-27-7"></span>**6.4.3 Added SRS Items**

None.

None.

None.

None.

None.

28 of 30

<span id="page-28-0"></span>**6.5 Change History for AUTOSAR R4.2.1 against R4.1.3**

<span id="page-28-4"></span>**6.6 Change History for AUTOSAR R4.2.2 against R4.2.1**

<span id="page-28-8"></span>**6.7 Change History for AUTOSAR R4.3.0 against R4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-28-1"></span>**6.5.1 Removed SRS Items**

<span id="page-28-2"></span>**6.5.2 Changed SRS Items**

<span id="page-28-3"></span>**6.5.3 Added SRS Items**

<span id="page-28-5"></span>**6.6.1 Removed SRS Items**

<span id="page-28-6"></span>**6.6.2 Changed SRS Items**

<span id="page-28-7"></span>**6.6.3 Added SRS Items**

<span id="page-28-9"></span>**6.7.1 Removed SRS Items**

<span id="page-28-10"></span>**6.7.2 Changed SRS Items**

None.

None.

None.

None.

None.

None.

None.

None.

29 of 30

<span id="page-29-0"></span>**6.7.3 Added SRS Items**

<span id="page-29-2"></span>**6.8.1 Removed SRS Items**

<span id="page-29-3"></span>**6.8.2 Changed SRS Items**

<span id="page-29-4"></span>**6.8.3 Added SRS Items**

<span id="page-29-1"></span>**6.8 Change History for AUTOSAR R4.3.1 against R4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

None.

None.

None.

None.

30 of 30