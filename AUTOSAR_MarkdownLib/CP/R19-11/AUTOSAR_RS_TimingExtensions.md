**Document Title** Requirements on Timing

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 34

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 410

Extensions

**Document Change History**

• The status of requirement RS\_TIMEX\_00021 is set to "removed" and all remaining

• Rationale has been given and reference to use case has been added for RS\_TIMEX\_00014. • Changed Document Status from

been cleaned up.

Final to published

Added requirements RS\_TIMEX\_00022 and RS\_TIMEX\_00023.

Editorial changes.

Editorial changes.

Editorial changes.

Editorial changes.

Document ID 410: AUTOSAR\_RS\_TimingExtensions

— AUTOSAR CONFIDENTIAL —

references within the document have

Removed requirement

Added requirements RS\_TIMEX\_00013 to

RS\_TIMEX\_00021 because it is an duplicate of RS\_TIMEX\_00009.

RS\_TIMEX\_00021 in order to reflect

new features to be supported.

2013-10-31 4.1.2

2 of 34

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

AUTOSAR Release Management

Administration

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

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

3 of 34

writing from the publisher.

[1 Scope of this document](#page-6-0) 7

[2 Conventions Used](#page-7-0) 8

[3 Use Case and Requirements Tracing](#page-8-0) 9

[4 Requirements](#page-11-0) 12

[5 Supported use cases](#page-23-0) 24

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

[5.1 End-to-end timing](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.1.1 Local Timing Analysis \(Scheduling Analysis\)](#page-23-2) . . . . . . . . . 24 [5.1.2 Analysis of end-to-end timing in open loop control systems](#page-24-0) . 25 [5.1.3 Analysis of end-to-end timing in closed loop control systems](#page-24-1) 25 [5.1.4 Validation of end-to-end timing](#page-24-2) . . . . . . . . . . . . . . . . . 25 [5.2 Synchronization](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [5.2.1 Sensor data fusion in multi-sensor systems](#page-25-1) . . . . . . . . . . 26 [5.2.2 Actuator synchronization](#page-25-2) . . . . . . . . . . . . . . . . . . . . 26 [5.2.3 Bus synchronization / Gateway](#page-26-0) . . . . . . . . . . . . . . . . . 27 [5.3 Early prediction](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.3.1 Modification impacts due to adding a component](#page-26-2) . . . . . . . 27 [5.3.2 Support for hardware dimensioning](#page-27-0) . . . . . . . . . . . . . . 28 [5.3.3 Topology decisions](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . 28

[4.1 Timing properties](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Timing constraints](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Optionality of timing constraints](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [4.4 Event chains](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.5 Structure of event chains](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.6 Triggering behavior of event chains](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [4.7 Synchronization of event chains](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [4.8 Multiple asynchronous time bases](#page-14-1) . . . . . . . . . . . . . . . . . . . . 15 [4.9 Loop-back signal flow in sender-receiver communication](#page-15-0) . . . . . . . . 16 [4.10 Validity of timing properties and constraints](#page-15-1) . . . . . . . . . . . . . . . 16 [4.11 Mode dependency](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.12 Sensor/actuator delay](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.13 Specification of timing resources](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [4.14 Runnable Entities](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.15 Timing Requirements of SW-Components](#page-18-1) . . . . . . . . . . . . . . . . 19 [4.16 Some elements of the Timing Extensions shall be blueprintable](#page-19-0) . . . . 20 [4.17 Synchronization constraint on events](#page-19-1) . . . . . . . . . . . . . . . . . . . 20 [4.18 Predefined events for port interfaces at VFB level](#page-20-0) . . . . . . . . . . . . 21 [4.19 AUTOSAR Methodology support](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [4.20 Support for events indicating variable accesses](#page-21-0) . . . . . . . . . . . . . 22 [4.21 Support for Logical Execution Time](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [4.22 Support for Specifying Synchronization](#page-22-0) . . . . . . . . . . . . . . . . . . 23

**Table of Contents**

4 of 34

[6 Change History](#page-29-0) 30

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

5 of 34

[6.1 Change History for AUTOSAR R4.0.3 against R4.0.1](#page-29-1) . . . . . . . . . . 30 [6.1.1 Removed SRS Items](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . 30 [6.1.2 Changed SRS Items](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . 30 [6.1.3 Added SRS Items](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.2 Change History for AUTOSAR R4.1.1 against R4.0.3](#page-29-5) . . . . . . . . . . 30 [6.2.1 Removed SRS Items](#page-29-6) . . . . . . . . . . . . . . . . . . . . . . 30 [6.2.2 Changed SRS Items](#page-29-7) . . . . . . . . . . . . . . . . . . . . . . . 30 [6.2.3 Added SRS Items](#page-29-8) . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.3 Change History for AUTOSAR R4.1.2 against R4.1.1](#page-30-0) . . . . . . . . . . 31 [6.3.1 Removed SRS Items](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [6.3.2 Changed SRS Items](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . 31 [6.3.3 Added SRS Items](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.4 Change History for AUTOSAR R4.1.3 against R4.1.2](#page-30-4) . . . . . . . . . . 31 [6.4.1 Removed SRS Items](#page-30-5) . . . . . . . . . . . . . . . . . . . . . . 31 [6.4.2 Changed SRS Items](#page-30-6) . . . . . . . . . . . . . . . . . . . . . . . 31 [6.4.3 Added SRS Items](#page-30-7) . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.5 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-31-0) . . . . . . . . . . 32 [6.5.1 Removed SRS Items](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . 32 [6.5.2 Changed SRS Items](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . 32 [6.5.3 Added SRS Items](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . 32 [6.6 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-31-4) . . . . . . . . . . 32 [6.6.1 Removed SRS Items](#page-31-5) . . . . . . . . . . . . . . . . . . . . . . 32 [6.6.2 Changed SRS Items](#page-31-6) . . . . . . . . . . . . . . . . . . . . . . . 32 [6.6.3 Added SRS Items](#page-31-7) . . . . . . . . . . . . . . . . . . . . . . . . 32 [6.7 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-31-8) . . . . . . . . . . 32 [6.7.1 Removed SRS Items](#page-31-9) . . . . . . . . . . . . . . . . . . . . . . 32 [6.7.2 Changed SRS Items](#page-31-10) . . . . . . . . . . . . . . . . . . . . . . . 32 [6.7.3 Added SRS Items](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.8 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-32-1) . . . . . . . . . . 33 [6.8.1 Removed SRS Items](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . 33 [6.8.2 Changed SRS Items](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . 33 [6.8.3 Added SRS Items](#page-32-4) . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.9 Change History for AUTOSAR R4.4.0 against R4.3.1](#page-32-5) . . . . . . . . . . 33 [6.9.1 Removed SRS Items](#page-32-6) . . . . . . . . . . . . . . . . . . . . . . 33 [6.9.2 Changed SRS Items](#page-32-7) . . . . . . . . . . . . . . . . . . . . . . . 33 [6.9.3 Added SRS Items](#page-32-8) . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.10 Change History for AUTOSAR R19-11 against R4.4.0](#page-33-0) . . . . . . . . . 34 [6.10.1 Removed SRS Items](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . 34 [6.10.2 Changed SRS Items](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . 34 [6.10.3 Added SRS Items](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . 34

**References**

6 of 34

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-5-1"></span>[2] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-5-0"></span>[1] Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

<span id="page-6-0"></span>**1 Scope of this document**

the AUTOSAR templates.

7 of 34

fication of Timing Extensions [\[1\]](#page-5-0).

This document collects the requirements on the Timing Model and its incorporation into

The main goal of the Timing Model is the extension of the AUTOSAR templates with timing information to enable the analysis and validation of a system's timing behavior.

The requirements collected in this document will be satisfied by the AUTOSAR Speci-

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-7-0"></span>**2 Conventions Used**

be used to indicate requirements.

in [TPS\_STDT\_00078].

8 of 34

The representation of requirements in AUTOSAR documents follows the table specified

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-8-0"></span>**3 Use Case and Requirements Tracing**

<span id="page-8-3"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

<span id="page-8-5"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

application internal control flows

related systems

<span id="page-8-4"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-8-6"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an abstraction from

<span id="page-8-7"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-8-8"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

sharing and optimization

<span id="page-8-9"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

hardware

systems

requirements.

<span id="page-8-1"></span>**[UC\_TIMEX\_- 00001]**

<span id="page-8-2"></span>**[UC\_TIMEX\_- 00002]**

9 of 34

The following table list all use cases, main requirements, and links them to the related

**Use Case Description Satisfied by**

towards applications to implement concurrent

reallocation of AUTOSAR Application Software

commonly used by Application Software to support

<span id="page-8-10"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_TIMEX\\_00022\]](#page-21-2)

Analysis of end-to-end timing in open loop control

— AUTOSAR CONFIDENTIAL —

Local Timing Analysis (Scheduling Analysis) [\[RS\\_TIMEX\\_00001\]](#page-11-3)

AUTOSAR CP R19-11

[\[RS\\_TIMEX\\_00022\]](#page-21-2) [\[RS\\_TIMEX\\_00023\]](#page-22-1)

[\[RS\\_TIMEX\\_00022\]](#page-21-2) [\[RS\\_TIMEX\\_00023\]](#page-22-1)

[\[RS\\_TIMEX\\_00022\]](#page-21-2) [\[RS\\_TIMEX\\_00023\]](#page-22-1)

[\[RS\\_TIMEX\\_00022\]](#page-21-2) [\[RS\\_TIMEX\\_00023\]](#page-22-1)

[\[RS\\_TIMEX\\_00022\]](#page-21-2) [\[RS\\_TIMEX\\_00023\]](#page-22-1)

[\[RS\\_TIMEX\\_00022\]](#page-21-2) [\[RS\\_TIMEX\\_00023\]](#page-22-1)

[\[RS\\_TIMEX\\_00022\]](#page-21-2) [\[RS\\_TIMEX\\_00023\]](#page-22-1)

[\[RS\\_TIMEX\\_00023\]](#page-22-1)

[\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

[\[RS\\_TIMEX\\_00001\]](#page-11-3) [\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00009\]](#page-15-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-9-0"></span>**[UC\_TIMEX\_- 00003]**

<span id="page-9-1"></span>**[UC\_TIMEX\_- 00004]**

<span id="page-9-2"></span>**[UC\_TIMEX\_- 00005]**

<span id="page-9-3"></span>**[UC\_TIMEX\_- 00006]**

<span id="page-9-4"></span>**[UC\_TIMEX\_- 00007]**

10 of 34

Analysis of end-to-end timing in closed loop

Validation of end-to-end timing [\[RS\\_TIMEX\\_00001\]](#page-11-3)

Sensor data fusion in multi-sensor systems [\[RS\\_TIMEX\\_00001\]](#page-11-3)

Actuator synchronization [\[RS\\_TIMEX\\_00001\]](#page-11-3)

Bus synchronization / Gateway [\[RS\\_TIMEX\\_00001\]](#page-11-3)

— AUTOSAR CONFIDENTIAL —

control systems

AUTOSAR CP R19-11

[\[RS\\_TIMEX\\_00001\]](#page-11-3) [\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00009\]](#page-15-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

[\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00009\]](#page-15-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

[\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

[\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

[\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

Document ID 410: AUTOSAR\_RS\_TimingExtensions

Modification impacts due to adding a component [\[RS\\_TIMEX\\_00001\]](#page-11-3)

Support for hardware dimensioning [\[RS\\_TIMEX\\_00001\]](#page-11-3)

Topology decisions [\[RS\\_TIMEX\\_00001\]](#page-11-3)

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-10-0"></span>**[UC\_TIMEX\_- 00008]**

<span id="page-10-1"></span>**[UC\_TIMEX\_- 00009]**

<span id="page-10-2"></span>**[UC\_TIMEX\_- 00010]**

11 of 34

AUTOSAR CP R19-11

[\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

[\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

[\[RS\\_TIMEX\\_00002\]](#page-11-4) [\[RS\\_TIMEX\\_00004\]](#page-12-2) [\[RS\\_TIMEX\\_00005\]](#page-13-2) [\[RS\\_TIMEX\\_00006\]](#page-13-3) [\[RS\\_TIMEX\\_00007\]](#page-14-2) [\[RS\\_TIMEX\\_00008\]](#page-14-3) [\[RS\\_TIMEX\\_00010\]](#page-15-2) [\[RS\\_TIMEX\\_00011\]](#page-16-2) [\[RS\\_TIMEX\\_00012\]](#page-16-3)

This chapter describes all requirements that are the basis for the AUTOSAR Specification of Timing Extensions [\[1\]](#page-5-0). The requirements trace back to main requirements [\[2\]](#page-5-1)

> The AUTOSAR templates shall provide the means to describe the timing properties of a system's dynamics, which are determined by the consumption

The description of timing properties in the AUTOSAR templates is an essential prerequisite for the analysis and validation of a system's timing behavior or its

impacts, support for hardware dimensioning, system configuration optimization

of computation, communication, and other hardware resources.

*Use Case:* Analysis and validation of timing behavior, early prediction of modification

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00008,](#page-10-0) [UC\\_-](#page-10-1)*

> The AUTOSAR templates shall provide the means to describe timing constraints, such as software and hardware latency, input/output delay, synchronization, and runnable execution order constraints with clearly defined semantics. Also, the scope and the boundaries of timing constraints shall be

> > 5

— AUTOSAR CONFIDENTIAL —

The description of timing constraints in the AUTOSAR templates is an essential prerequisite to formally capture expectations and limitations on a system's timing behavior which guide the system generation process and can be used to

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-11-0"></span>**4 Requirements**

<span id="page-11-1"></span>**4.1 Timing properties**

*Dependencies:* None identified.

*[TIMEX\\_00009,](#page-10-1) [UC\\_TIMEX\\_00010\)](#page-10-2)*

<span id="page-11-4"></span>**[RS\_TIMEX\_00002] Timing constraints** d

explicitly described.

validate a given system configuration.

<span id="page-11-2"></span>**4.2 Timing constraints**

*Type:* valid

*Description:*

*Rationale:*

12 of 34

None

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-11-3"></span>**[RS\_TIMEX\_00001] Timing properties** d

prediction early in the process.

4

*Use Case:* Analysis and validation of timing behavior, support for hardware dimensioning,

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00008,](#page-10-0) [UC\\_-](#page-10-1)*

*Description:* The usage of timing constraints in the AUTOSAR templates shall be optional.

safety-related sub-systems, but not for the complete system.

The AUTOSAR templates shall provide the means to describe timing specific

Document ID 410: AUTOSAR\_RS\_TimingExtensions

event chains. An event chain is used as the subject to attach a timing constraint. It describes the temporal correlation between two observable events, referred to as stimulus and response, that have a functional

*Rationale:* Event chains are an essential prerequisite to define the scope and semantics of

5

— AUTOSAR CONFIDENTIAL —

*Rationale:* Usually timing constraints are only specified for a limited number of e.g.

system configuration optimization

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-12-2)

*[TIMEX\\_00009,](#page-10-1) [UC\\_TIMEX\\_00010\)](#page-10-2)*

*Type:* valid

<span id="page-12-1"></span>**4.4 Event chains**

*Type:* valid

*Description:*

13 of 34

*Supporting Material:*

c*()*

*Dependencies:* None identified.

None

<span id="page-12-2"></span>**[RS\_TIMEX\_00004] Event chains** d

dependency.

timing constraints. *Use Case:* Analysis and validation of timing behavior

<span id="page-12-0"></span>**4.3 Optionality of timing constraints**

<span id="page-12-3"></span>**[RS\_TIMEX\_00003] Optionality of timing constraints** d

*Use Case:* Analysis and validation of timing behavior

None

*Supporting Material:*

4

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00008,](#page-10-0) [UC\\_-](#page-10-1)*

> It shall be possible to organize event chains in hierarchies. That is, event chains can be built up from arbitrary event sub-chains. Leaves of the hierarchy are atomic event chains. Atomic event chains are defined in the sense that stimulus

and response are clearly defined by the interaction semantics.

*Rationale:* A hierarchical event chain structure supports the scalability and evolution of

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00008,](#page-10-0) [UC\\_-](#page-10-1)*

*Description:* The AUTOSAR templates shall provide the means to describe the triggering behavior (e.g. periodic, sporadic, and arbitrary) of event chains.

5

— AUTOSAR CONFIDENTIAL —

The analysis and validation of an event chain's timing constraints requires to make assumptions about the occurrence characteristics of the according

Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Dependencies:* None identified.

*[TIMEX\\_00009,](#page-10-1) [UC\\_TIMEX\\_00010\)](#page-10-2)*

<span id="page-13-0"></span>**4.5 Structure of event chains**

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-12-2)

*[TIMEX\\_00009,](#page-10-1) [UC\\_TIMEX\\_00010\)](#page-10-2)*

*Type:* valid

*Rationale:*

14 of 34

None

*Type:* valid

*Description:*

*Supporting Material:*

<span id="page-13-2"></span>**[RS\_TIMEX\_00005] Structure of event chains** d

timing constraints. *Use Case:* Analysis and validation of timing behavior

<span id="page-13-1"></span>**4.6 Triggering behavior of event chains**

<span id="page-13-3"></span>**[RS\_TIMEX\_00006] Triggering behavior of event chains** d

stimulus and response events.

None

*Supporting Material:*

4

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00008,](#page-10-0) [UC\\_-](#page-10-1)*

> The AUTOSAR templates shall provide the means to describe timing constraints for the synchronization of multiple event chains with possibly

*Rationale:* Synchronization is a key issue when redundant communication is considered.

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00009,](#page-10-1) [UC\\_-](#page-10-2)*

*Description:* The AUTOSAR templates shall provide the means to describe multiple asynchronous clocks/time bases and their interrelation.

*Rationale:* In networked systems it is reasonable to describe synchronous events even for

5

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Use Case:* Analysis and validation of timing behavior

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-12-2)

*[TIMEX\\_00009,](#page-10-1) [UC\\_TIMEX\\_00010\)](#page-10-2)*

*Type:* valid

*Description:*

*Supporting Material:*

*[TIMEX\\_00010\)](#page-10-2)*

15 of 34

*Type:* valid

*Dependencies:* None identified.

<span id="page-14-0"></span>**4.7 Synchronization of event chains**

<span id="page-14-2"></span>**[RS\_TIMEX\_00007] Synchronization of event chains** d

*Use Case:* Analysis and validation of timing behavior *Dependencies:* [\[RS\\_TIMEX\\_00002\]](#page-11-4),[\[RS\\_TIMEX\\_00004\]](#page-12-2)

<span id="page-14-1"></span>**4.8 Multiple asynchronous time bases**

<span id="page-14-3"></span>**[RS\_TIMEX\_00008] Multiple asynchronous time bases** d

multiple asynchronous time bases.

*Use Case:* Analysis and validation of timing behavior

None

independent stimulus and response events.

None

*Supporting Material:*

4

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00009,](#page-10-1) [UC\\_-](#page-10-2)*

<span id="page-15-0"></span>**4.9 Loop-back signal flow in sender-receiver communication**

<span id="page-15-3"></span>**[RS\_TIMEX\_00009] Loop-back signal flow in sender-receiver communication** d

*Description:* It shall be possible to annotate connections among SW-Cs on VFB level, to

shall be buffered as the loop-back for the next execution.

runnable entities can be determined.

Requirements on BSW & RTE Features

c*[\(UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004\)](#page-9-1)*

<span id="page-15-1"></span>**4.10 Validity of timing properties and constraints**

<span id="page-15-2"></span>**[RS\_TIMEX\_00010] Validity of timing properties and constraints** d

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3), [\[RS\\_TIMEX\\_00003\]](#page-12-3)

indicate that a sender-receiver communication needs to be buffered.

sender-receiver communication there is a natural signal flow implied in this composition where one SW-Component produces some data which is then consumed and further processed by another software component. When such a setup also contains loop-back of signals it is no longer possible to determine which signal-flow is to be processed during one pass and which signal flow

A filter algorithm which is implemented using several software components and feeds the result of the algorithm back as an input. When this loop-back signal flow is annotated, the relationships between the other software components can be arranged in a sequence and the execution order of the involved

Analysis and validation of timing behavior in closed loop control systems

When software components are connected to work together using

*Supporting Material:*

*[TIMEX\\_00010\)](#page-10-2)*

*Rationale:*

*Use Case:*

*Supporting Material:*

16 of 34

*Type:* valid

None

The AUTOSAR templates shall provide the means to describe the validity of timing properties and constraints, e.g. for a certain hardware or software

To utilize timing properties and constraints correctly, it is necessary to know the context in which they were obtained: for example a WCET is only valid for a

The AUTOSAR templates shall provide the means to describe the dependency of timing properties and constraints on operation modes defined on system and

*Type:* valid

configuration.

None

*[TIMEX\\_00009,](#page-10-1) [UC\\_TIMEX\\_00010\)](#page-10-2)*

<span id="page-16-2"></span>**[RS\_TIMEX\_00011] Mode dependency** d

ECU level.

None

*[TIMEX\\_00009,](#page-10-1) [UC\\_TIMEX\\_00010\)](#page-10-2)*

<span id="page-16-1"></span>**4.12 Sensor/actuator delay**

<span id="page-16-3"></span>**[RS\_TIMEX\_00012] Sensor/actuator delay** d

*Use Case:* Analysis and validation of timing behavior

<span id="page-16-0"></span>**4.11 Mode dependency**

*Type:* valid

*Description:*

*Supporting Material:*

17 of 34

*Use Case:* Analysis and validation of timing behavior *Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3),[\[RS\\_TIMEX\\_00002\]](#page-11-4)

specific implementation and target platform.

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00008,](#page-10-0) [UC\\_-](#page-10-1)*

*Rationale:* Depending on the mode a system's behavior may change, which has an impact

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00008,](#page-10-0) [UC\\_-](#page-10-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

on the system's timing characteristics.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3),[\[RS\\_TIMEX\\_00002\]](#page-11-4),[\[RS\\_TIMEX\\_00010\]](#page-15-2)

*Description:*

*Rationale:*

*Supporting Material:*

The AUTOSAR templates shall provide the means to describe the time relation between a physical sensor acquisition (or a physical actuator change) and the availability (or provision) of the corresponding data on the port of a sensor (or

This information can be used to specify the time delay for the data flow between

a physical sensor (or actuator) to the corresponding sensor (or actuator) software component without referring to a concrete hardware realization.

c*[\(UC\\_TIMEX\\_00001,](#page-8-1) [UC\\_TIMEX\\_00002,](#page-8-2) [UC\\_TIMEX\\_00003,](#page-9-0) [UC\\_TIMEX\\_00004,](#page-9-1) [UC\\_TIMEX\\_00005,](#page-9-2) [UC\\_TIMEX\\_00006,](#page-9-3) [UC\\_TIMEX\\_00007,](#page-9-4) [UC\\_TIMEX\\_00008,](#page-10-0) [UC\\_-](#page-10-1)*

<span id="page-17-1"></span>**[RS\_TIMEX\_00013] Specification of timing resources for software-component**

The AUTOSAR templates shall provide means to impose execution time constraints on executable entities in order to ensure temporal resource

One of the main criteria for mapping of SW-C onto ECUs is the resource requirement of the complete SW system assigned to a single ECU. In order to estimate the total amount of resources required for a software system, it is necessary to have the information for each of the assigned SW-Cs. Concerning this use case, the relevant CPU specific resource information is the worst case execution time. Again, please note that the overall use case can not fully be covered within the scope of this document because the final assessment of resource consumption is only feasible in the context of an ECU configuration. On the other hand, the assessment in the scope of the ECU configuration

needs preparation by specifying resource claims in the scope of a

5

— AUTOSAR CONFIDENTIAL —

software-component. This constraint is mainly caused by the fact that the relevant basic software configuration can only be available in the scope of an ECU configuration for the first time in the workflow. It is obvious that the basic software contributes to a more or less large extend to the overall resource

For integration purposes it is necessary to specify the worst case execution time of an executable entity in order to ensure proper integration with regard to

Document ID 410: AUTOSAR\_RS\_TimingExtensions

actuator) software component on VFB level.

*Use Case:* Analysis and validation of timing behavior

<span id="page-17-0"></span>**4.13 Specification of timing resources**

consumption.

consumption.

temporal requirements.

*Dependencies:* [\[RS\\_TIMEX\\_00002\]](#page-11-4)

*[TIMEX\\_00009,](#page-10-1) [UC\\_TIMEX\\_00010\)](#page-10-2)*

None

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

**description** d

*Description:*

*Rationale:*

*Use Case:*

18 of 34

*Type:* valid

4

<span id="page-18-2"></span>**[RS\_TIMEX\_00014] Sequence of execution of runnable entities** d

an order of execution need to be enforced.

*Use Case:* Analysis and validation of timing behavior

<span id="page-18-1"></span>**4.15 Timing Requirements of SW-Components**

• Period

• Reaction time

<span id="page-18-3"></span>**[RS\_TIMEX\_00015] Timing-requirements of SW-Components** d

• how often it has to be run

actuator activation)

each runnable entity of a SW-Component (e.g.):

The SW-Component template must allow describing:

5

— AUTOSAR CONFIDENTIAL —

*Description:* The AUTOSAR templates shall provide means to specify constraints on the order of execution of different runnable entities.

> In some cases, data dependencies between runnable entities cannot be used to deduce an order of execution among a set of runnable entities. Either such data dependencies are ambiguous and therefore lead not to a specific order of execution, or no data dependencies do not exist among runnable entities and

> The SW-Component template must allow specifying the timing-requirements of

• the time between a stimulus like e.g. the state change of a hardware or software entity and the expected reaction of the system (e.g. response,

Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Dependencies:* [FDUC 3.2.8]

<span id="page-18-0"></span>**4.14 Runnable Entities**

*Dependencies:* [RS\_SWCT\_00090]

None

*Type:* valid

*Type:* valid

*Description:*

*Rationale:*

19 of 34

*Rationale:*

*Supporting Material:*

c*()*

None

*Supporting Material:*

c*()*

4

<span id="page-19-0"></span>**4.16 Some elements of the Timing Extensions shall be blueprint-**

<span id="page-19-2"></span>**[RS\_TIMEX\_00016] Some elements of the Timing Extensions shall be blueprint-**

*Rationale:* The information contained in the Application Interface Specification shall be

*Description:* The Timing Extension shall enable on to impose synchronization constraints on

systems where information from several wheels are important.

5

— AUTOSAR CONFIDENTIAL —

While building up systems it is necessary to specify that the occurrence of events shall be synchronous, like in case of a turn signal indicator, anti blocking

Document ID 410: AUTOSAR\_RS\_TimingExtensions

annotated with the tolerated age, periods, etc.

The Timing Extensions shall enable one to specifying timing constraints for elements, namely elements of port interfaces, part of the Application Interface

*Use Case:* None

**able**

*Type:* valid

*Use Case:* None

*Type:* valid

*Use Case:* None

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3)

*Rationale:*

20 of 34

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3)

None

*Supporting Material:*

c*()*

**able** d

*Description:*

*Supporting Material:*

c*()*

*Dependencies:* [\[RS\\_TIMEX\\_00013\]](#page-17-1)

None

specification.

<span id="page-19-1"></span>**4.17 Synchronization constraint on events**

<span id="page-19-3"></span>**[RS\_TIMEX\_00017] Synchronization constraint on events** d

two or more timing descrition events.

4

<span id="page-20-0"></span>**4.18 Predefined events for port interfaces at VFB level**

to ports, like trigger port.

such ports.

<span id="page-20-1"></span>**4.19 AUTOSAR Methodology support**

<span id="page-20-3"></span>**[RS\_TIMEX\_00019] AUTOSAR Methodology support** d

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3)

None

<span id="page-20-2"></span>**[RS\_TIMEX\_00018] Predefined events for port interfaces at VFB level** d

*Description:* The Timing Extensions shall provide timing description event types dedicated

*Description:* The Timing Extensions shall provide means to support reuse and the usage of timing models already specified on the SW-C type level.

— AUTOSAR CONFIDENTIAL —

use of timing models from different timing views.

The Timing Extensions lack the support of supporting reuse in an efficient way. In order to accomplish this the Timing Extension shall provide means to make

Document ID 410: AUTOSAR\_RS\_TimingExtensions

Due to the introduction of new types of ports, like the trigger port, the Timing Extensions shall provide specific types of timing description events to support

*Supporting Material:*

*Type:* valid

*Use Case:* None

*Type:* valid

*Use Case:* None

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3)

None

*Rationale:*

*Supporting Material:*

c*()*

21 of 34

*Rationale:*

*Supporting Material:*

c*()*

c*()*

None

<span id="page-21-0"></span>**4.20 Support for events indicating variable accesses**

variable access.

<span id="page-21-1"></span>**4.21 Support for Logical Execution Time**

<span id="page-21-2"></span>**[RS\_TIMEX\_00022] Support for Logical Execution Time** d

following shall be described:

entities.

executed in the context of LET.

entities and/or groups of executable entities.

5

— AUTOSAR CONFIDENTIAL —

*Type:* valid

*Use Case:* None

*Type:* valid

*Description:*

22 of 34

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3)

None

*Rationale:*

*Supporting Material:*

c*()*

<span id="page-21-3"></span>**[RS\_TIMEX\_00020] Support for events indicating variable accesses** d

*Description:* The Timing Extension shall provide means to reference the point-in-time when executable entities, namely runnable entities, access variables.

> In some cases it is necessary to reference the point-in-time when executable entities access variable data and being capable to impose timing constraints on these timing description events. For example, in the VFB timing view an age constraint is imposed on the point-in-time a variable data prototype is received. But there may be several executable entities accessing such variable data, but some of those executable entities may have different age timing constraints. In order to avoid that such runnable entities are mapped to a task with a higher activation frequency than required, it would be good to annotate the specific

> The AUTOSAR templates shall provide the means to support the description of *Logical Execution Time* (LET) respectively Time Determinism. In particular the

• The relation between LET intervals, like offset, gap and overlap.

• Executable entities and/or groups of executable entities that shall be

• Data exchange that shall be conducted in the context of a LET interval, namely the time deterministic exchange of data between executable

• Means to specify an order of execution among a number of executable

Document ID 410: AUTOSAR\_RS\_TimingExtensions

• Parameters of a LET *interval*: Length, type of recurrence and recurrence

4

and execution of executable entities, and

analysis early in the development process.

c*[\(RS\\_Main\\_00010,](#page-8-3) [RS\\_Main\\_00011,](#page-8-4) [RS\\_Main\\_00050,](#page-8-5) [RS\\_Main\\_00130,](#page-8-6) [RS\\_Main\\_-](#page-8-7)*

*Description:* The AUTOSAR templates shall provide the means to support specification of

*Use Case:* Ensure proper synchronization during execution of executable entities which are executed in different tasks and on different cores.

c*[\(RS\\_Main\\_00010,](#page-8-3) [RS\\_Main\\_00011,](#page-8-4) [RS\\_Main\\_00050,](#page-8-5) [RS\\_Main\\_00130,](#page-8-6) [RS\\_Main\\_-](#page-8-7)*

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

synchronization among executable entities and/or groups of executable entities.

In some cases it is not sufficient to specify the execution order of executable entities and use synchronization timing constraints to express that executable entities must not be executed before others have completed their execution. The Execution Order Constraint provided by the AUTOSAR Timing Extensions allows to specify an order among executable entities but does *not* provide means to specify where in this order synchronization means shall be used to guarantee that a number of executable entities complete execution before other executable entities are permitted to start execution. The Synchronization Timing Constraint provided by the AUTOSAR Timing Extensions allows specifying synchronization with regard to temporal characteristics, namely a

*Use Case:* Design and define timing behavior of applications as well as analysis and

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-11-3), [\[RS\\_TIMEX\\_00002\]](#page-11-4), [\[RS\\_TIMEX\\_00003\]](#page-12-3), [\[RS\\_TIMEX\\_00004\]](#page-12-2), [\[RS\\_TIMEX\\_00006\]](#page-13-3)

systems that ensures:

validation of timing behavior.

*[00150,](#page-8-7) [RS\\_Main\\_00200,](#page-8-8) [RS\\_Main\\_00410,](#page-8-9) [RS\\_Main\\_01001\)](#page-8-10)*

<span id="page-22-0"></span>**4.22 Support for Specifying Synchronization**

time interval.

*[00150,](#page-8-7) [RS\\_Main\\_00200,](#page-8-8) [RS\\_Main\\_00410,](#page-8-9) [RS\\_Main\\_01001\)](#page-8-10)*

*Dependencies:* [\[RS\\_TIMEX\\_00022\]](#page-21-2)

None

<span id="page-22-1"></span>**[RS\_TIMEX\_00023] Support for Specifying Synchronization** d

None

Time determinism is a crucial characteristic in embedded distributed real-time

• analysis and validation of such systems in order to perform timing

• reliable operation of such systems due to deterministic data exchange

*Rationale:*

*Supporting Material:*

*Type:* valid

*Rationale:*

*Supporting Material:*

23 of 34

<span id="page-23-0"></span>**5 Supported use cases**

timing-relevant problems. These include

<span id="page-23-1"></span>**5.1 End-to-end timing**

given timing constraints.

tion purposes.

lowing sections.

c*()*

24 of 34

The timing information in AUTOSAR shall support the following use cases.

• timing constraints mainly driven by closed loop control characteristics

• transmission of data in equidistant time slices, forced by FlexRay bus

One typical use case for the information given by the timing model of AUTOSAR is timing analysis. Timing analysis is a rather general term that can be split up into various sub-activities needed to be done to obtain an overall end-to-end timing analysis. It can be distinguished between the local timing analysis of a single resource (an ECU or bus) and the global timing analysis of several interconnected resources (ECUs and busses). Timing analysis results can be used for validation by comparing analysis results with

An engineer might want to analyze the local timing behavior of a single resource with no respect to global dependencies. Thus, the local timing analysis addresses isolated scheduling questions regarding either a single bus or an ECU (a processor on that ECU). For example, in an early design phase this can help to get an impression of the resource utilization. Furthermore, local timing analysis can be also used for optimiza-

Local timing analysis is a basis for end-to-end analysis. This is addressed in the fol-

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

• calculation of application data synchronous to bus schedule

<span id="page-23-2"></span>**5.1.1 Local Timing Analysis (Scheduling Analysis)**

**[UC\_TIMEX\_00001] Local Timing Analysis (Scheduling Analysis)** d

The functional use cases depicted within the following sections are derived by practical applications implemented and experienced within several pre-series projects. The use cases are gathered from chassis applications. They are derived from functional implementations of vehicle functions. Therefore, the following descriptions do not depict specific applications but explain common characteristics of chassis functions utilizing

<span id="page-24-0"></span>**5.1.2 Analysis of end-to-end timing in open loop control systems**

Analysis of end-to-end timing includes:

• Analysis of end-to-end delay

<span id="page-24-2"></span>**5.1.4 Validation of end-to-end timing**

given set of timing constraints.

**[UC\_TIMEX\_00004] Validation of end-to-end timing** d

the end-to-end delay.

d

c*()*

d

c*()*

c*()*

25 of 34

**[UC\_TIMEX\_00002] Analysis of end-to-end timing in open loop control systems**

Typical open loop control systems contain at least a sensor, a controller, and an actuator component. For analysis of such a control system the end-to-end timing is needed.

• Identification of different event chains and alternative event chain segments.

• Scrutinize the impact of different execution orders on timing properties, namely

• Determine the degrees of freedom in the event chain and/or the execution order.

• Select the most reasonable, i.e. most reliable or most effective, event chain.

**[UC\_TIMEX\_00003] Analysis of end-to-end timing in closed loop control systems**

In comparison to the analysis of end-to-end timing in open loop control systems the closed loop control systems contain one or more feedback loops. The analysis requires the identification and description of these feedback loops and how to deal with them in terms of timing. Furthermore, the impact of the timing properties shall be analyzable.

Based on the results obtained during the analysis of end-to-end timing it shall be possible to validate whether the actual/given timing behaviour of the system satisfies its constraints. Concrete examples include validation of response times, buffer sizes or throughput. In all cases results of the analysis methods or simulation/measurement can be used to determine the system timing behaviour to be validated against the

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-24-1"></span>**5.1.3 Analysis of end-to-end timing in closed loop control systems**

Synchronization in timing analysis is concerned with the time correlation of concurrent event chains within a common functional context. Two or more event chains are said to be synchronous, if the occurrences of the corresponding stimulus and/or response

A modern automobile typically features several sensors across its on-board network. These sensors can be used by many software functions. Some of them require data from different sensors simultaneously to calculate a more sophisticated correlation of

Examples for functions that include sensor data fusion are ACC (adaptive cruise control, requiring radar and wheel data) or PDC (park distance control, requiring several

Timing analysis of this kind of functions can not only focus on isolated signal paths of each sensor for its own. The more interesting part is the synchronization of these paths involved in the function. Hence, the timing model must be capable of expressing *synchronicity constraints* for several event chains and offer the information needed for

Additional to the before mentioned use case regarding sensor data fusion, it must be possible to synchronize actuators as well. Modern control systems contain distributed intelligent actuators, whose synchronization is crucial in order to ensure simultaneous operation. One example for an application of this use case is the synchronous door opening function. General speaking, such use cases have the common behavior that the access to the actuators is triggered by the same stimulus event. If the access shall be synchronized, then a specification of such timing constraints must be possible.

A typical example is the synchronization of the hazard warning light. First of all, event chains are specified for each indicator light, modeling the timing flow between the change of the hazard warning light switch and the state change of the indicators (e.g. blinking). The stimulus events of the several event chains are correlated, namely the change of the switch. For the response events (namely the activation of the indicator

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

events coincide in time with a certain predefined tolerance.

Herefore the following use cases shall be regarded.

<span id="page-25-1"></span>**5.2.1 Sensor data fusion in multi-sensor systems**

sensors of one type to gain an overall environment model).

**[UC\_TIMEX\_00005] Sensor data fusion in multi-sensor systems** d

<span id="page-25-0"></span>**5.2 Synchronization**

sensor information.

their validation.

<span id="page-25-2"></span>**5.2.2 Actuator synchronization**

**[UC\_TIMEX\_00006] Actuator synchronization** d

c*()*

26 of 34

lights) it must be possible to specify a synchronization constraint in order to restrict the

There are several scenarios for Gateway synchronization. The gateway could be synchronized with one or more FlexRay bus to reduce sending or reading delays of gateway tasks. It should also be possible to synchronize several gateway activities to opti-

The previous section has depicted general use cases, where an appropriate, timing augmented AUTOSAR meta model is an enabler for End-To-End timing analysis in different domains. In the following section regarding early prediction, we address now use cases where such an analysis framework can be used in order to enable *timing analysis during design phase*. Thus, an early prediction of the timing behavior can be done, resolving potential weak points in the design as soon as possible. The timing validation is made based on estimates or partly known timing information in system

occurrence of the response events, i.e. to force their synchronized activation.

<span id="page-26-0"></span>**5.2.3 Bus synchronization / Gateway**

<span id="page-26-1"></span>**5.3 Early prediction**

design or specification phases.

**[UC\_TIMEX\_00007] Bus synchronization / Gateway** d

mize the transmission time on the subsequent CAN.

<span id="page-26-2"></span>**5.3.1 Modification impacts due to adding a component**

**[UC\_TIMEX\_00008] Modification impacts due to adding a component** d

Component integration is a manifolded problem. First of all, the component to be integrated must provide timing data to enable analysis (and simulation, respectively) whether the component would fit into the target system, as well as to determine the impact on the target system. So the target system imposes some timing constraints on the component to be integrated. On the other hand the component to be integrated imposes some timing constraints on the target system in order to operate properly.

The timing uncertainty in this use-case is rather limited compared to use-case hardware dimensioning. Timing properties and most of the constraints are well known in the system already. Also the timing properties (and possible constraints) of the components that should be integrated are known at least in certain parts or can be provided on a rough estimate. Nevertheless, the impact on timing for integration of the additional component could be analyzed and validated. Even if the new component is not yet implemented (so properties are based on completely guessed values) this use-case can

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

c*()*

c*()*

27 of 34

avoid expensive software re-design or even hardware modifications (e.g. increased

The main reason for this use case is the fact that due to a wrong timing behaviour the integration of new software to existing systems can lead to unexpected phenomenons like priority inversion, deadlocks and so on. Therefore, a simple calculation of the established (let's say, *70 percent CPU usage*) and the new (*20 percent*, for example)

Hardware resources[1](#page-27-2) significantly influence the timing behavior of software. On the other hand hardware cost should be limited to the absolute minimum, since they dominate piece costs. Thus, for minimizing costs, it is straightforward to search in the

that barely fulfill the timing constraints. The basic questions which are of importance could be the clock-rate of an ECU, the bandwidth of a bus or the access speed for memory modules and so on. A basic requirement is that the influence of hardware configurations for timing properties are known (At least as guessed values). If this holds, timing behavior could be validated for certain hardware settings and the minimal

The main goal of fixing a specific topology is the optimization of the whole system with respect to predefined quality criteria. These may include maximum latencies, minimum bus load and so on. The mentioned decisions are made on the base of a state the system is in. To determine this state, analyzable information is needed which provides

With respect to timing, one meaningful optimization criterion is a minimum age of sensor data at its processing. Consider a FlexRay based communication system with a length of the communication cycle of 10ms. If a sensor ECU providing data each 40ms, there may be good reasons to use cycle multiplexing, assigning a certain slot at each

th communication cycle to the sensor ECU. However, reaching the goal of minimum data age, additional information is needed. Thus, defining the actual FlexRay slot to be

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-27-2"></span><sup>1</sup>e.g. computational power and bandwidth, but also access times for memory.

for this use case a fixed system topology is assumed

to allow software components to provide timing properties

software and their addition is not an acceptable consideration of timing behavior.

ECU-clock) in early design phases.

<span id="page-27-0"></span>**5.3.2 Support for hardware dimensioning**

hardware design space[2](#page-27-3)

<span id="page-27-1"></span>**5.3.3 Topology decisions**

**[UC\_TIMEX\_00009] Support for hardware dimensioning** d

cost solution could be chosen in early design phases.

**[UC\_TIMEX\_00010] Topology decisions** d

access to the system's characteristics.

c*()*

c*()*

4

<span id="page-27-3"></span>2

28 of 34

assigned to the sensor ECU (and multiplexed with other data or - even - ECUs) needs exact knowledge about the points in time when the sensor data can be written to the buffers of the FR communication controller. This slot should be as close as possible at the time the sensor is available in the HW buffers. This may include estimated jitter values and release offsets referred to a certain reference event (like the *FR cycle start*),

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

for example.

c*()*

29 of 34

<span id="page-29-0"></span>**6 Change History**

<span id="page-29-2"></span>**6.1.1 Removed SRS Items**

<span id="page-29-3"></span>**6.1.2 Changed SRS Items**

<span id="page-29-4"></span>**6.1.3 Added SRS Items**

<span id="page-29-6"></span>**6.2.1 Removed SRS Items**

<span id="page-29-7"></span>**6.2.2 Changed SRS Items**

<span id="page-29-8"></span>**6.2.3 Added SRS Items**

**Number Heading**

None.

None.

None.

None.

None.

30 of 34

<span id="page-29-1"></span>**6.1 Change History for AUTOSAR R4.0.3 against R4.0.1**

<span id="page-29-5"></span>**6.2 Change History for AUTOSAR R4.1.1 against R4.0.3**

[\[RS\\_TIMEX\\_00013\]](#page-17-1) Specification of timing resources (formerly RS\_SWCT\_02050)

[\[RS\\_TIMEX\\_00015\]](#page-18-3) Timing requirements for SW-C (formerly RS\_SWCT\_03080)

[\[RS\\_TIMEX\\_00016\]](#page-19-2) Some elements of the Timing Extensions shall be blueprintable

[\[RS\\_TIMEX\\_00014\]](#page-18-2) Sequence of execution of runnable entities [\[RS\\_TIMEX\\_00015\]](#page-18-3) Timing-requirements of SW-Components

[\[RS\\_TIMEX\\_00018\]](#page-20-2) Predefined events for port interfaces at VFB level

[\[RS\\_TIMEX\\_00020\]](#page-21-3) Support for events indicating variable accesses

[\[RS\\_TIMEX\\_00017\]](#page-19-3) Synchronization constraint on events

[RS\_TIMEX\_00021] Age constraint on assembly connector

[\[RS\\_TIMEX\\_00019\]](#page-20-3) AUTOSAR Methodology support

[\[RS\\_TIMEX\\_00014\]](#page-18-2) Sequence of execution of runnable entities (formerly RS\_SWCT\_03060)

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

[\[RS\\_TIMEX\\_00013\]](#page-17-1) Specification of timing resources for software-component description

**Table 6.1: Added Specification Items in 4.1.1**

[RS\_TIMEX\_00021] Age constraint on assembly connector. NOTE. Duplicate of

**Table 6.2: Removed Specification Items in 4.1.2**

<span id="page-30-0"></span>**6.3 Change History for AUTOSAR R4.1.2 against R4.1.1**

<span id="page-30-4"></span>**6.4 Change History for AUTOSAR R4.1.3 against R4.1.2**

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

[\[RS\\_TIMEX\\_00009\]](#page-15-3)

<span id="page-30-1"></span>**6.3.1 Removed SRS Items**

**Number Heading**

<span id="page-30-2"></span>**6.3.2 Changed SRS Items**

<span id="page-30-3"></span>**6.3.3 Added SRS Items**

<span id="page-30-5"></span>**6.4.1 Removed SRS Items**

<span id="page-30-6"></span>**6.4.2 Changed SRS Items**

<span id="page-30-7"></span>**6.4.3 Added SRS Items**

None.

None.

None.

None.

None.

31 of 34

<span id="page-31-0"></span>**6.5 Change History for AUTOSAR R4.2.1 against R4.1.3**

<span id="page-31-4"></span>**6.6 Change History for AUTOSAR R4.2.2 against R4.2.1**

<span id="page-31-8"></span>**6.7 Change History for AUTOSAR R4.3.0 against R4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-31-1"></span>**6.5.1 Removed SRS Items**

<span id="page-31-2"></span>**6.5.2 Changed SRS Items**

<span id="page-31-3"></span>**6.5.3 Added SRS Items**

<span id="page-31-5"></span>**6.6.1 Removed SRS Items**

<span id="page-31-6"></span>**6.6.2 Changed SRS Items**

<span id="page-31-7"></span>**6.6.3 Added SRS Items**

<span id="page-31-9"></span>**6.7.1 Removed SRS Items**

<span id="page-31-10"></span>**6.7.2 Changed SRS Items**

None.

None.

None.

None.

None.

None.

None.

None.

32 of 34

<span id="page-32-0"></span>**6.7.3 Added SRS Items**

<span id="page-32-2"></span>**6.8.1 Removed SRS Items**

<span id="page-32-3"></span>**6.8.2 Changed SRS Items**

<span id="page-32-4"></span>**6.8.3 Added SRS Items**

<span id="page-32-6"></span>**6.9.1 Removed SRS Items**

<span id="page-32-7"></span>**6.9.2 Changed SRS Items**

<span id="page-32-8"></span>**6.9.3 Added SRS Items**

**Number Heading**

[\[RS\\_TIMEX\\_00022\]](#page-21-2) Support for Logical Execution Time [\[RS\\_TIMEX\\_00023\]](#page-22-1) Support for Specifying Synchronization

<span id="page-32-1"></span>**6.8 Change History for AUTOSAR R4.3.1 against R4.3.0**

<span id="page-32-5"></span>**6.9 Change History for AUTOSAR R4.4.0 against R4.3.1**

**Table 6.3: Added Specification Items in 4.4.0**

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

None.

None.

None.

None.

None.

None.

33 of 34

<span id="page-33-0"></span>**6.10 Change History for AUTOSAR R19-11 against R4.4.0**

— AUTOSAR CONFIDENTIAL —

Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-33-1"></span>**6.10.1 Removed SRS Items**

<span id="page-33-2"></span>**6.10.2 Changed SRS Items**

<span id="page-33-3"></span>**6.10.3 Added SRS Items**

None.

None.

None.

34 of 34