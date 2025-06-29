• Migration of document to standard AUTOSAR Foundation (FO) • Added requirement for supporting

• Added requirement for supporting Classic Platform Software Custer

references within the document have

• Revised the structure of the document to comply with the specifications for AUTOSAR requirements specifications

• The status of requirement RS\_TIMEX\_00021 is set to "removed" and all remaining

• Rationale has been given and reference to use case has been added for RS\_TIMEX\_00014. • Changed Document Status from

been cleaned up.

Final to published

Added requirements RS\_TIMEX\_00022 and RS\_TIMEX\_00023.

Editorial changes.

1 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

Adaptive Platform

**Document Title** Requirements on Timing

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Document Identification No** 410

Extensions

**Document Change History**

Editorial changes.

Editorial changes.

Editorial changes.

Removed requirement

Added requirements RS\_TIMEX\_00013 to

RS\_TIMEX\_00021 because it is an duplicate of RS\_TIMEX\_00009.

RS\_TIMEX\_00021 in order to reflect

new features to be supported.

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration Initial Release

2 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Use Case and Requirements Tracing](#page-10-0) 11

[3 Requirements](#page-17-0) 18

[4 Supported use cases](#page-32-0) 33

[4.1 End-to-end timing](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.1.1 Use case 1: Local Timing Analysis \(Scheduling Analysis\)](#page-32-2) . . 33

[4.1.2 Use case 2: Analysis of end-to-end timing in open loop con-](#page-32-3)

[4.1.3 Use case 3: Analysis of end-to-end timing in closed loop con-](#page-33-0)

4 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

[trol systems](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[trol systems](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[3.1 Platform Independent Requirements](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [3.1.1 Timing properties](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.1.2 Timing constraints](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.1.3 Optionality of timing constraints](#page-18-0) . . . . . . . . . . . . . . . . 19 [3.1.4 Event chains](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.1.5 Structure of event chains](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [3.1.6 Triggering behavior of event chains](#page-20-0) . . . . . . . . . . . . . . 21 [3.1.7 Synchronization of event chains](#page-20-1) . . . . . . . . . . . . . . . . 21 [3.1.8 Multiple asynchronous time bases](#page-20-2) . . . . . . . . . . . . . . . 21 [3.1.9 Validity of timing properties and constraints](#page-21-0) . . . . . . . . . . 22 [3.1.10 Mode dependency](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.1.11 Sensor/actuator delay](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [3.1.12 Some elements of the Timing Extensions shall be blueprintable](#page-23-0) 24 [3.1.13 Synchronization constraint on events](#page-23-1) . . . . . . . . . . . . . 24 [3.1.14 AUTOSAR Methodology support](#page-24-0) . . . . . . . . . . . . . . . . 25 [3.2 Abstract Platform Requirements](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [3.3 Classic Platform Requirements](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . 25 [3.3.1 Loop-back signal flow in sender-receiver communication](#page-24-3) . . 25 [3.3.2 Specification of timing resources](#page-25-0) . . . . . . . . . . . . . . . . 26 [3.3.3 Runnable Entities](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.3.4 Timing Requirements of SW-Components](#page-26-1) . . . . . . . . . . . 27 [3.3.5 Predefined events for port interfaces at VFB level](#page-27-0) . . . . . . 28 [3.3.6 Support for events indicating variable accesses](#page-28-0) . . . . . . . . 29 [3.3.7 Support for Logical Execution Time](#page-28-1) . . . . . . . . . . . . . . 29 [3.3.8 Support for Specifying Synchronization](#page-29-0) . . . . . . . . . . . . 30 [3.3.9 Support for Software Cluster](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [3.4 Adaptive Platform Requirements](#page-30-1) . . . . . . . . . . . . . . . . . . . . . 31 [3.4.1 Support for Service Oriented Communication](#page-30-2) . . . . . . . . . 31

[1.1 Scope of this document](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Document Conventions](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Guidelines](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

[4.1.4 Use case 4: Validation of end-to-end timing](#page-33-1) . . . . . . . . . . 34 [4.2 Synchronization](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.2.1 Use case 5: Sensor data fusion in multi-sensor systems](#page-33-3) . . . 34 [4.2.2 Use case 6: Actuator synchronization](#page-34-0) . . . . . . . . . . . . . 35 [4.2.3 Use case 7: Bus synchronization and Gateway](#page-34-1) . . . . . . . . 35 [4.3 Early prediction](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [4.3.1 Use case 8: Modification impacts due to adding a component](#page-35-0) 36 [4.3.2 Use case 9: Support for hardware dimensioning](#page-35-1) . . . . . . . 36 [4.3.3 Use case 10: Topology decisions](#page-36-0) . . . . . . . . . . . . . . . . 37

[5 Change History](#page-37-0) 38

5 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

[5.1 Change History for AUTOSAR R4.0.3 against R4.0.1](#page-37-1) . . . . . . . . . . 38 [5.1.1 Removed SRS Items](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . 38 [5.1.2 Changed SRS Items](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . 38 [5.1.3 Added SRS Items](#page-37-4) . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.2 Change History for AUTOSAR R4.1.1 against R4.0.3](#page-37-5) . . . . . . . . . . 38 [5.2.1 Removed SRS Items](#page-37-6) . . . . . . . . . . . . . . . . . . . . . . 38 [5.2.2 Changed SRS Items](#page-37-7) . . . . . . . . . . . . . . . . . . . . . . . 38 [5.2.3 Added SRS Items](#page-37-8) . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.3 Change History for AUTOSAR R4.1.2 against R4.1.1](#page-38-0) . . . . . . . . . . 39 [5.3.1 Removed SRS Items](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . 39 [5.3.2 Changed SRS Items](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . 39 [5.3.3 Added SRS Items](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . 39 [5.4 Change History for AUTOSAR R4.1.3 against R4.1.2](#page-38-4) . . . . . . . . . . 39 [5.4.1 Removed SRS Items](#page-38-5) . . . . . . . . . . . . . . . . . . . . . . 39 [5.4.2 Changed SRS Items](#page-38-6) . . . . . . . . . . . . . . . . . . . . . . . 39 [5.4.3 Added SRS Items](#page-38-7) . . . . . . . . . . . . . . . . . . . . . . . . 39 [5.5 Change History for AUTOSAR R4.2.1 against R4.1.3](#page-39-0) . . . . . . . . . . 40 [5.5.1 Removed SRS Items](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . 40 [5.5.2 Changed SRS Items](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . 40 [5.5.3 Added SRS Items](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . . 40 [5.6 Change History for AUTOSAR R4.2.2 against R4.2.1](#page-39-4) . . . . . . . . . . 40 [5.6.1 Removed SRS Items](#page-39-5) . . . . . . . . . . . . . . . . . . . . . . 40 [5.6.2 Changed SRS Items](#page-39-6) . . . . . . . . . . . . . . . . . . . . . . . 40 [5.6.3 Added SRS Items](#page-39-7) . . . . . . . . . . . . . . . . . . . . . . . . 40 [5.7 Change History for AUTOSAR R4.3.0 against R4.2.2](#page-39-8) . . . . . . . . . . 40 [5.7.1 Removed SRS Items](#page-39-9) . . . . . . . . . . . . . . . . . . . . . . 40 [5.7.2 Changed SRS Items](#page-39-10) . . . . . . . . . . . . . . . . . . . . . . . 40 [5.7.3 Added SRS Items](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [5.8 Change History for AUTOSAR R4.3.1 against R4.3.0](#page-40-1) . . . . . . . . . . 41 [5.8.1 Removed SRS Items](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . 41 [5.8.2 Changed SRS Items](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . 41 [5.8.3 Added SRS Items](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . . . 41 [5.9 Change History for AUTOSAR R4.4.0 against R4.3.1](#page-40-5) . . . . . . . . . . 41 [5.9.1 Removed SRS Items](#page-40-6) . . . . . . . . . . . . . . . . . . . . . . 41 [5.9.2 Changed SRS Items](#page-40-7) . . . . . . . . . . . . . . . . . . . . . . . 41

[5.9.3 Added SRS Items](#page-40-8) . . . . . . . . . . . . . . . . . . . . . . . . 41 [5.10 Change History for AUTOSAR R19-11 against R4.4.0](#page-41-0) . . . . . . . . . 42 [5.10.1 Removed Specification Items](#page-41-1) . . . . . . . . . . . . . . . . . . 42 [5.10.2 Changed Specification Items](#page-41-2) . . . . . . . . . . . . . . . . . . 42 [5.10.3 Added Specification Items](#page-41-3) . . . . . . . . . . . . . . . . . . . 42 [5.11 Change History for AUTOSAR R20-11 against R19-11](#page-41-4) . . . . . . . . . 42 [5.11.1 Removed Specification Items](#page-41-5) . . . . . . . . . . . . . . . . . . 42 [5.11.2 Changed Specification Items](#page-41-6) . . . . . . . . . . . . . . . . . . 42 [5.11.3 Added Specification Items](#page-41-7) . . . . . . . . . . . . . . . . . . . 42

6 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

**References**

<span id="page-6-0"></span>[1] Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

<span id="page-6-2"></span>[3] Standardization Template

AUTOSAR\_RS\_Main

<span id="page-6-3"></span>[4] Main Requirements

<span id="page-6-1"></span>[2] Specification of Timing Extension for Adaptive Platform AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

7 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

AUTOSAR\_TPS\_StandardizationTemplate

This document defines the requirements imposed on the AUTOSAR Specification of Timing Extensions [\[1\]](#page-6-0) and [\[2\]](#page-6-1). In general, the AUTOSAR Specification of Timing Extensions shall support both AUTOSAR platforms, namely the Classic and Adaptive Platform. Therefore, the chapter [3](#page-17-0) is subdivided into three sections: section [3.1](#page-17-1) contains the requirements imposed on both platforms, section [3.3](#page-24-2) contains requirements that are imposed solely on the classic platform, and section [3.4](#page-30-1) contains requirements

This document collects the requirements on the Timing Model and its incorporation into

The main goal of the Timing Model is the extension of the AUTOSAR templates with timing information to enable the analysis and validation of a system's timing behavior.

The requirements collected in this document will be satisfied by the AUTOSAR Speci-

8 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-7-0"></span>**1 Introduction**

that are imposed solely on the adaptive platform.

<span id="page-7-1"></span>**1.1 Scope of this document**

fication of Timing Extension [\[1\]](#page-6-0) and [\[2\]](#page-6-1).

the AUTOSAR templates.

<span id="page-8-0"></span>**1.2 Document Conventions**

([\[3\]](#page-6-2)).

Traceability ([\[3\]](#page-6-2)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

9 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-9-0"></span>**1.3 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

10 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

if it cannot be split up in further requirements.

<span id="page-10-0"></span>**2 Use Case and Requirements Tracing**

<span id="page-10-3"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

related systems

<span id="page-10-4"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-10-1"></span>**[RS\_Main\_00030]** AUTOSAR shall support development processes for safety related systems

<span id="page-10-5"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-10-2"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

<span id="page-10-6"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an abstraction from

hardware

application internal control flows

towards applications to implement concurrent

component model for Application Software

11 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

requirements.

The following table list all use cases, main requirements, and links them to the related

**Use Case Description Satisfied by**

AUTOSAR FO R20-11

[\[RS\\_TIMEX\\_00022\]](#page-28-2) [\[RS\\_TIMEX\\_00023\]](#page-29-1) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

[\[RS\\_TIMEX\\_00022\]](#page-28-2) [\[RS\\_TIMEX\\_00023\]](#page-29-1) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00003\]](#page-18-2) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

[\[RS\\_TIMEX\\_00022\]](#page-28-2) [\[RS\\_TIMEX\\_00023\]](#page-29-1) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00022\]](#page-28-2) [\[RS\\_TIMEX\\_00023\]](#page-29-1)

<span id="page-11-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-11-0"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means to describe

interfaces of the entire system

<span id="page-11-1"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way to describe

Classic platforms

software systems deployed to Adaptive and / or

12 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

reallocation of AUTOSAR Application Software

AUTOSAR FO R20-11

[\[RS\\_TIMEX\\_00022\]](#page-28-2) [\[RS\\_TIMEX\\_00023\]](#page-29-1) [\[RS\\_TIMEX\\_00024\]](#page-30-4) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00006\]](#page-20-3) [\[RS\\_TIMEX\\_00007\]](#page-20-4) [\[RS\\_TIMEX\\_00008\]](#page-20-5) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00003\]](#page-18-2) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00006\]](#page-20-3) [\[RS\\_TIMEX\\_00007\]](#page-20-4) [\[RS\\_TIMEX\\_00008\]](#page-20-5) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00024\]](#page-30-4) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

<span id="page-12-0"></span>**[RS\_Main\_00180]** AUTOSAR shall provide mechanisms to protect

<span id="page-12-1"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

<span id="page-12-2"></span>**[RS\_Main\_00230]** AUTOSAR shall support network topologies including gateways

13 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

process

intellectual property in a shared development

AUTOSAR FO R20-11

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3) [\[RS\\_TIMEX\\_00022\]](#page-28-2) [\[RS\\_TIMEX\\_00023\]](#page-29-1) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

<span id="page-13-0"></span>**[RS\_Main\_00270]** AUTOSAR shall provide mitigation strategies towards new releases

<span id="page-13-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-13-2"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

14 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

support work-share in large inter and intra

AUTOSAR FO R20-11

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3) [\[RS\\_TIMEX\\_00025\]](#page-30-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

<span id="page-14-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify system

<span id="page-14-1"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

<span id="page-14-2"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall be analyzable and

support according methods to demonstrate the achievement of safety related properties

15 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

development

AUTOSAR FO R20-11

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

<span id="page-15-0"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management [\[RS\\_TIMEX\\_00001\]](#page-17-4)

commonly used by Application Software to support

16 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

mode management on Application, ECU and

<span id="page-15-3"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

System level

<span id="page-15-2"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test of implementations

<span id="page-15-1"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

AUTOSAR FO R20-11

[\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00022\]](#page-28-2) [\[RS\\_TIMEX\\_00023\]](#page-29-1)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

<span id="page-16-0"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be compliant to

<span id="page-16-1"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions [\[RS\\_TIMEX\\_00001\]](#page-17-4)

<span id="page-16-2"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_TIMEX\\_00022\]](#page-28-2)

17 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

ISO26262

AUTOSAR FO R20-11

[\[RS\\_TIMEX\\_00001\]](#page-17-4) [\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00002\]](#page-17-5) [\[RS\\_TIMEX\\_00004\]](#page-18-3) [\[RS\\_TIMEX\\_00005\]](#page-19-1) [\[RS\\_TIMEX\\_00009\]](#page-24-4) [\[RS\\_TIMEX\\_00010\]](#page-21-2) [\[RS\\_TIMEX\\_00011\]](#page-21-3) [\[RS\\_TIMEX\\_00012\]](#page-22-1) [\[RS\\_TIMEX\\_00013\]](#page-25-1) [\[RS\\_TIMEX\\_00014\]](#page-26-2) [\[RS\\_TIMEX\\_00015\]](#page-26-3) [\[RS\\_TIMEX\\_00016\]](#page-23-2) [\[RS\\_TIMEX\\_00017\]](#page-23-3) [\[RS\\_TIMEX\\_00018\]](#page-27-1) [\[RS\\_TIMEX\\_00019\]](#page-24-5) [\[RS\\_TIMEX\\_00020\]](#page-28-3)

[\[RS\\_TIMEX\\_00023\]](#page-29-1)

This chapter describes all requirements that are the basis for the AUTOSAR Specification of Timing Extensions [\[1\]](#page-6-0) and [\[2\]](#page-6-1). The requirements trace back to main require-

This section defines requirements imposed on all AUTOSAR platforms, namely the

The AUTOSAR templates shall provide the means to describe the timing properties of a system's dynamics, which are determined by the consumption

Analysis and validation of timing behavior, early prediction of modification impacts, support for hardware dimensioning, system configuration optimization. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0) [4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.1,](#page-35-0) [4.3.2](#page-35-1) and

The description of timing properties in the AUTOSAR templates is an essential prerequisite for the analysis and validation of a system's timing behavior or its

of computation, communication, and other hardware resources.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

18 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

AUTOSAR Classic, AUTOSAR Adaptive and AUTOSAR Abstract Platform.

<span id="page-17-0"></span>**3 Requirements**

<span id="page-17-2"></span>**3.1.1 Timing properties**

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-17-4"></span>**[RS\_TIMEX\_00001] Timing properties** d

[4.3.3](#page-36-0)

None

<span id="page-17-5"></span>**[RS\_TIMEX\_00002] Timing constraints** d

*Dependencies:* None identified.

*AppliesTo:* AP, CP

<span id="page-17-3"></span>**3.1.2 Timing constraints**

<span id="page-17-1"></span>**3.1 Platform Independent Requirements**

prediction early in the process.

ments [\[4\]](#page-6-3).

The AUTOSAR templates shall provide the means to describe timing constraints, such as software and hardware latency, input/output delay, synchronization, and execution order with clearly defined semantics. Also, the scope and the boundaries of timing constraints shall be explicitly described.

validate a given system configuration.

[4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.1,](#page-35-0) [4.3.2](#page-35-1) and [4.3.3](#page-36-0)

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

*Description:* The usage of timing constraints in the AUTOSAR templates shall be optional.

safety-related sub-systems, but not for the complete system.

19 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Rationale:* Usually timing constraints are only specified for a limited number of e.g.

The description of timing constraints in the AUTOSAR templates is an essential prerequisite to formally capture expectations and limitations on a system's timing behavior which guide the system generation process and can be used to

Analysis and validation of timing behavior, support for hardware dimensioning, system configuration optimization. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0) [4.1.4,](#page-33-1)

*Type:* valid

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-18-3)

None

<span id="page-18-0"></span>**3.1.3 Optionality of timing constraints**

<span id="page-18-2"></span>**[RS\_TIMEX\_00003] Optionality of timing constraints** d

*Use Case:* Analysis and validation of timing behavior

*AppliesTo:* AP, CP

*Type:* valid

*Dependencies:* None identified.

None

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00161\)](#page-11-1)*

<span id="page-18-3"></span>**[RS\_TIMEX\_00004] Event chains** d

*AppliesTo:* AP, CP

<span id="page-18-1"></span>**3.1.4 Event chains**

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

The AUTOSAR templates shall provide the means to describe timing specific

event chains. An event chain is used as the subject to attach a timing constraint. It describes the temporal correlation between two observable events, referred to as stimulus and response, that have a functional

*Rationale:* Event chains are an essential prerequisite to define the scope and semantics of

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

and response are clearly defined by the interaction semantics.

*Rationale:* A hierarchical event chain structure supports the scalability and evolution of

[4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.1,](#page-35-0) [4.3.2](#page-35-1) and [4.3.3](#page-36-0)

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

20 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

It shall be possible to organize event chains in hierarchies. That is, event chains can be built up from arbitrary event sub-chains. Leaves of the hierarchy are atomic event chains. Atomic event chains are defined in the sense that stimulus

[4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.1,](#page-35-0) [4.3.2](#page-35-1) and [4.3.3](#page-36-0)

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

*Type:* valid

*Dependencies:* None identified.

<span id="page-19-0"></span>**3.1.5 Structure of event chains**

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-18-3)

None

*AppliesTo:* AP, CP

*Type:* valid

*Description:*

*Supporting Material:*

<span id="page-19-1"></span>**[RS\_TIMEX\_00005] Structure of event chains** d

timing constraints.

None

*AppliesTo:* AP, CP

dependency.

timing constraints.

*Description:*

*Supporting Material:*

<span id="page-20-0"></span>**3.1.6 Triggering behavior of event chains**

*Type:* valid

*AppliesTo:* AP, CP

*Type:* valid

*AppliesTo:* AP, CP

*Description:*

*Supporting Material:*

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-18-3)

None

c*[\(RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161\)](#page-11-1)*

<span id="page-20-1"></span>**3.1.7 Synchronization of event chains**

<span id="page-20-4"></span>**[RS\_TIMEX\_00007] Synchronization of event chains** d

*Dependencies:* [\[RS\\_TIMEX\\_00002\]](#page-17-5),[\[RS\\_TIMEX\\_00004\]](#page-18-3)

None

c*[\(RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161\)](#page-11-1)*

<span id="page-20-2"></span>**3.1.8 Multiple asynchronous time bases**

<span id="page-20-5"></span>**[RS\_TIMEX\_00008] Multiple asynchronous time bases** d

independent stimulus and response events.

[4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.2](#page-35-1) and [4.3.3](#page-36-0)

*Rationale:*

*Supporting Material:*

<span id="page-20-3"></span>**[RS\_TIMEX\_00006] Triggering behavior of event chains** d

stimulus and response events.

*Description:* The AUTOSAR templates shall provide the means to describe the triggering behavior (e.g. periodic, sporadic, and arbitrary) of event chains.

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0)

The AUTOSAR templates shall provide the means to describe timing constraints for the synchronization of multiple event chains with possibly

*Rationale:* Synchronization is a key issue when redundant communication is considered. *Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0)

21 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

[4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.1,](#page-35-0) [4.3.2](#page-35-1) and [4.3.3](#page-36-0)

The analysis and validation of an event chain's timing constraints requires to make assumptions about the occurrence characteristics of the according

*Type:* valid

*Dependencies:* None identified.

None

c*[\(RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161\)](#page-11-1)*

<span id="page-21-0"></span>**3.1.9 Validity of timing properties and constraints**

configuration.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4),[\[RS\\_TIMEX\\_00002\]](#page-17-5)

None

<span id="page-21-3"></span>**[RS\_TIMEX\_00011] Mode dependency** d

*AppliesTo:* AP, CP

*Type:* valid

*AppliesTo:* AP, CP

<span id="page-21-1"></span>**3.1.10 Mode dependency**

*Description:*

*Rationale:*

*Supporting Material:*

*Supporting Material:*

*Description:* The AUTOSAR templates shall provide the means to describe multiple asynchronous clocks/time bases and their interrelation.

multiple asynchronous time bases.

[4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.2](#page-35-1) and [4.3.3](#page-36-0)

<span id="page-21-2"></span>**[RS\_TIMEX\_00010] Validity of timing properties and constraints** d

specific implementation and target platform.

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

[4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.1,](#page-35-0) [4.3.2](#page-35-1) and [4.3.3](#page-36-0)

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

22 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

*Rationale:* In networked systems it is reasonable to describe synchronous events even for

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0)

The AUTOSAR templates shall provide the means to describe the validity of timing properties and constraints, e.g. for a certain hardware or software

To utilize timing properties and constraints correctly, it is necessary to know the context in which they were obtained: for example a WCET is only valid for a

The AUTOSAR templates shall provide the means to describe the dependency of timing properties and constraints on operation modes defined on system and

The AUTOSAR templates shall provide the means to describe the time relation between a physical sensor acquisition (or a physical actuator change) and the availability (or provision) of the corresponding data to (from) a software

This information can be used to specify the time delay for the data flow between

a physical sensor (or actuator) to the corresponding sensor (or actuator) software component without referring to a concrete hardware realization.

*Rationale:* Depending on the mode a system's behavior may change, which has an impact

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-13-0) [00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00360,](#page-15-0) [RS\\_-](#page-15-1)*

on the system's timing characteristics.

*[Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

component dealing with this sensor (or actuator).

[4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.1,](#page-35-0) [4.3.2](#page-35-1) and [4.3.3](#page-36-0)

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-32-2) [4.1.2,](#page-32-3) [4.1.3,](#page-33-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

23 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

[4.1.4,](#page-33-1) [4.2.1,](#page-33-3) [4.2.2,](#page-34-0) [4.2.3,](#page-34-1) [4.3.1,](#page-35-0) [4.3.2](#page-35-1) and [4.3.3](#page-36-0) *Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4),[\[RS\\_TIMEX\\_00002\]](#page-17-5),[\[RS\\_TIMEX\\_00010\]](#page-21-2)

*Type:* valid

*AppliesTo:* AP, CP

<span id="page-22-0"></span>**3.1.11 Sensor/actuator delay**

*Dependencies:* [\[RS\\_TIMEX\\_00002\]](#page-17-5)

None

*AppliesTo:* AP, CP

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-22-1"></span>**[RS\_TIMEX\_00012] Sensor/actuator delay** d

ECU level.

None

*Description:*

*Supporting Material:*

<span id="page-23-0"></span>**3.1.12 Some elements of the Timing Extensions shall be blueprintable**

**able** d

*Description:*

*Supporting Material:*

*Type:* valid

*Use Case:* None

*AppliesTo:* AP, CP

*Type:* valid

*Use Case:* None

*AppliesTo:* AP, CP

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4)

None

*Rationale:*

*Supporting Material:*

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4)

None

<span id="page-23-1"></span>**3.1.13 Synchronization constraint on events**

specification.

<span id="page-23-2"></span>**[RS\_TIMEX\_00016] Some elements of the Timing Extensions shall be blueprint-**

*Rationale:* The information contained in the Application Interface Specification shall be

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

*Description:* The Timing Extension shall enable on to impose synchronization constraints on

systems where information from several wheels are important.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

24 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

While building up systems it is necessary to specify that the occurrence of events shall be synchronous, like in case of a turn signal indicator, anti blocking

annotated with the tolerated age, periods, etc.

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

<span id="page-23-3"></span>**[RS\_TIMEX\_00017] Synchronization constraint on events** d

two or more timing descrition events.

The Timing Extensions shall enable one to specifying timing constraints for elements, namely elements of port interfaces, part of the Application Interface

<span id="page-24-0"></span>**3.1.14 AUTOSAR Methodology support**

*Type:* valid

*Use Case:* None

*AppliesTo:* AP, CP

*Type:* valid

*Rationale:*

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4)

None

<span id="page-24-1"></span>**3.2 Abstract Platform Requirements**

<span id="page-24-2"></span>**3.3 Classic Platform Requirements**

*Rationale:*

*Supporting Material:*

<span id="page-24-5"></span>**[RS\_TIMEX\_00019] AUTOSAR Methodology support** d

*Description:* The Timing Extensions shall provide means to support reuse and the usage of timing models already specified on the SW-C type level.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

use of timing models from different timing views.

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

<span id="page-24-3"></span>**3.3.1 Loop-back signal flow in sender-receiver communication**

This section defines requirements imposed on the AUTOSAR Abstract Platform.

<span id="page-24-4"></span>**[RS\_TIMEX\_00009] Loop-back signal flow in sender-receiver communication** d

*Description:* It shall be possible to annotate connections among SW-Cs on VFB level, to

shall be buffered as the loop-back for the next execution. 5

25 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

indicate that a sender-receiver communication needs to be buffered.

sender-receiver communication there is a natural signal flow implied in this composition where one SW-Component produces some data which is then consumed and further processed by another software component. When such a setup also contains loop-back of signals it is no longer possible to determine which signal-flow is to be processed during one pass and which signal flow

When software components are connected to work together using

The Timing Extensions lack the support of supporting reuse in an efficient way. In order to accomplish this the Timing Extension shall provide means to make

4

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

<span id="page-25-1"></span>**[RS\_TIMEX\_00013] Specification of timing resources for software-component**

The AUTOSAR templates shall provide means to impose execution time constraints on executable entities in order to ensure temporal resource

One of the main criteria for mapping of SW-C onto ECUs is the resource requirement of the complete SW system assigned to a single ECU. In order to estimate the total amount of resources required for a software system, it is necessary to have the information for each of the assigned SW-Cs. Concerning this use case, the relevant CPU specific resource information is the worst case execution time. Again, please note that the overall use case can not fully be covered within the scope of this document because the final assessment of resource consumption is only feasible in the context of an ECU configuration. On the other hand, the assessment in the scope of the ECU configuration

needs preparation by specifying resource claims in the scope of a

5

26 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

software-component. This constraint is mainly caused by the fact that the relevant basic software configuration can only be available in the scope of an ECU configuration for the first time in the workflow. It is obvious that the basic software contributes to a more or less large extend to the overall resource

For integration purposes it is necessary to specify the worst case execution time of an executable entity in order to ensure proper integration with regard to

runnable entities can be determined.

also sections [4.1.2,](#page-32-3) [4.1.3](#page-33-0) and [4.1.4](#page-33-1)

Requirements on BSW & RTE Features

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4), [\[RS\\_TIMEX\\_00003\]](#page-18-2)

<span id="page-25-0"></span>**3.3.2 Specification of timing resources**

consumption.

consumption.

temporal requirements.

A filter algorithm which is implemented using several software components and feeds the result of the algorithm back as an input. When this loop-back signal flow is annotated, the relationships between the other software components can be arranged in a sequence and the execution order of the involved

Analysis and validation of timing behavior in closed loop control systems. See

*Use Case:*

*Supporting Material:*

**description** d

*Description:*

*Rationale:*

*Use Case:*

*Type:* valid

*AppliesTo:* CP

4

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

*Description:* The AUTOSAR templates shall provide means to specify constraints on the order of execution of different runnable entities.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

27 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

In some cases, data dependencies between runnable entities cannot be used to deduce an order of execution among a set of runnable entities. Either such data dependencies are ambiguous and therefore lead not to a specific order of execution, or no data dependencies do not exist among runnable entities and

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

<span id="page-26-2"></span>**[RS\_TIMEX\_00014] Sequence of execution of runnable entities** d

an order of execution need to be enforced. *Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1](#page-32-2)

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

<span id="page-26-3"></span>**[RS\_TIMEX\_00015] Timing-requirements of SW-Components** d

*Dependencies:* [FDUC 3.2.8]

None

*AppliesTo:* CP

<span id="page-26-0"></span>**3.3.3 Runnable Entities**

*Type:* valid

*AppliesTo:* CP

*Dependencies:* [RS\_SWCT\_00090]

None

<span id="page-26-1"></span>**3.3.4 Timing Requirements of SW-Components**

*Rationale:*

*Supporting Material:*

*Supporting Material:*

The SW-Component template must allow specifying the timing-requirements of

• the time between a stimulus like e.g. the state change of a hardware or software entity and the expected reaction of the system (e.g. response,

each runnable entity of a SW-Component (e.g.):

The SW-Component template must allow describing:

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

<span id="page-27-1"></span>**[RS\_TIMEX\_00018] Predefined events for port interfaces at VFB level** d

*Description:* The Timing Extensions shall provide timing description event types dedicated

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_-](#page-12-0) [00180,](#page-12-0) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_-](#page-13-2) [Main\\_00310,](#page-13-2) [RS\\_Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0)*

28 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

*[RS\\_Main\\_00460,](#page-15-1) [RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

Due to the introduction of new types of ports, like the trigger port, the Timing Extensions shall provide specific types of timing description events to support

<span id="page-27-0"></span>**3.3.5 Predefined events for port interfaces at VFB level**

to ports, like trigger port.

such ports.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4)

None

• Period

• Reaction time

• how often it has to be run

actuator activation)

*Type:* valid

*Use Case:* None

*AppliesTo:* CP

*Type:* valid

*Use Case:* None

*AppliesTo:* CP

*Rationale:*

*Supporting Material:*

*Dependencies:* [\[RS\\_TIMEX\\_00013\]](#page-25-1)

None

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-28-0"></span>**3.3.6 Support for events indicating variable accesses**

variable access.

*[RS\\_Main\\_00480,](#page-15-2) [RS\\_Main\\_00490,](#page-16-0) [RS\\_Main\\_00500\)](#page-16-1)*

<span id="page-28-2"></span>**[RS\_TIMEX\_00022] Support for Logical Execution Time** d

following shall be described:

executed in the context of LET.

5

29 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-28-1"></span>**3.3.7 Support for Logical Execution Time**

*Type:* valid

*Use Case:* None

*AppliesTo:* CP

*Type:* valid

*Description:*

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4)

None

*Rationale:*

*Supporting Material:*

<span id="page-28-3"></span>**[RS\_TIMEX\_00020] Support for events indicating variable accesses** d

*Description:* The Timing Extension shall provide means to reference the point-in-time when executable entities, namely runnable entities, access variables.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00180,](#page-12-0) [RS\\_Main\\_-](#page-12-1) [00200,](#page-12-1) [RS\\_Main\\_00230,](#page-12-2) [RS\\_Main\\_00270,](#page-13-0) [RS\\_Main\\_00300,](#page-13-1) [RS\\_Main\\_00310,](#page-13-2) [RS\\_-](#page-14-0) [Main\\_00320,](#page-14-0) [RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00350,](#page-14-2) [RS\\_Main\\_00360,](#page-15-0) [RS\\_Main\\_00460,](#page-15-1)*

> The AUTOSAR templates shall provide the means to support the description of *Logical Execution Time* (LET) respectively Time Determinism. In particular the

• The relation between LET intervals, like offset, gap and overlap.

• Executable entities and/or groups of executable entities that shall be

5

• Parameters of a LET *interval*: Length, type of recurrence and recurrence

In some cases it is necessary to reference the point-in-time when executable entities access variable data and being capable to impose timing constraints on these timing description events. For example, in the VFB timing view an age constraint is imposed on the point-in-time a variable data prototype is received. But there may be several executable entities accessing such variable data, but some of those executable entities may have different age timing constraints. In order to avoid that such runnable entities are mapped to a task with a higher activation frequency than required, it would be good to annotate the specific

4

entities and/or groups of executable entities.

and execution of executable entities, and

analysis early in the development process.

c*[\(RS\\_Main\\_00010,](#page-10-3) [RS\\_Main\\_00011,](#page-10-4) [RS\\_Main\\_00050,](#page-10-5) [RS\\_Main\\_00130,](#page-10-6) [RS\\_Main\\_-](#page-11-2)*

*Description:* The AUTOSAR templates shall provide the means to support specification of

*Use Case:* Ensure proper synchronization during execution of executable entities which are executed in different tasks and on different cores. 5

30 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

synchronization among executable entities and/or groups of executable entities.

In some cases it is not sufficient to specify the execution order of executable entities and use synchronization timing constraints to express that executable entities must not be executed before others have completed their execution. The Execution Order Constraint provided by the AUTOSAR Timing Extensions allows to specify an order among executable entities but does *not* provide means to specify where in this order synchronization means shall be used to guarantee that a number of executable entities complete execution before other executable entities are permitted to start execution. The Synchronization Timing Constraint provided by the AUTOSAR Timing Extensions allows specifying synchronization with regard to temporal characteristics, namely a

*Use Case:* Design and define timing behavior of applications as well as analysis and

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-17-4), [\[RS\\_TIMEX\\_00002\]](#page-17-5), [\[RS\\_TIMEX\\_00003\]](#page-18-2), [\[RS\\_TIMEX\\_00004\]](#page-18-3), [\[RS\\_TIMEX\\_00006\]](#page-20-3)

entities.

systems that ensures:

validation of timing behavior.

*[00150,](#page-11-2) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00410,](#page-15-3) [RS\\_Main\\_01001\)](#page-16-2)*

<span id="page-29-1"></span>**[RS\_TIMEX\_00023] Support for Specifying Synchronization** d

<span id="page-29-0"></span>**3.3.8 Support for Specifying Synchronization**

time interval.

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP

*Type:* valid

*Rationale:*

None

4 • Data exchange that shall be conducted in the context of a LET interval, namely the time deterministic exchange of data between executable

• Means to specify an order of execution among a number of executable

• reliable operation of such systems due to deterministic data exchange

Time determinism is a crucial characteristic in embedded distributed real-time

• analysis and validation of such systems in order to perform timing

4

c*[\(RS\\_Main\\_00010,](#page-10-3) [RS\\_Main\\_00011,](#page-10-4) [RS\\_Main\\_00050,](#page-10-5) [RS\\_Main\\_00130,](#page-10-6) [RS\\_Main\\_-](#page-11-2)*

*Description:* The AUTOSAR templates shall provide the means to support specification of

c*[\(RS\\_Main\\_00010,](#page-10-3) [RS\\_Main\\_00011,](#page-10-4) [RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00050,](#page-10-5) [RS\\_Main\\_-](#page-11-2)*

This section defines requirements specifically imposed on the AUTOSAR Adaptive

<span id="page-30-4"></span>**[RS\_TIMEX\_00024]**{DRAFT} **Support for Service Oriented Communication** d

31 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

*[00150,](#page-11-2) [RS\\_Main\\_00160,](#page-11-0) [RS\\_Main\\_00161,](#page-11-1) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00300\)](#page-13-1)*

The AUTOSAR Flexibility allows for specifying various software clusters. Some software clusters provide temporal and dynamic resources and other software clusters require temporal and dynamic resources. These provisions and needs are described using the capabilities of the timing extensions considering the

*Dependencies:* [\[RS\\_TIMEX\\_00022\]](#page-28-2)

None

<span id="page-30-0"></span>**3.3.9 Support for Software Cluster**

*[00150,](#page-11-2) [RS\\_Main\\_00200,](#page-12-1) [RS\\_Main\\_00410,](#page-15-3) [RS\\_Main\\_01001\)](#page-16-2)*

<span id="page-30-3"></span>**[RS\_TIMEX\_00025]**{DRAFT} **Support for Software Cluster** d

scope of one or more software clusters.

timing for software clusters.

*AppliesTo:* CP

*Type:* draft

*Use Case:* None

*AppliesTo:* CP

*Dependencies:* None identified.

None

<span id="page-30-1"></span>**3.4 Adaptive Platform Requirements**

<span id="page-30-2"></span>**3.4.1 Support for Service Oriented Communication**

*Rationale:*

*Supporting Material:*

Platform.

*Supporting Material:*

*Description:* The AUTOSAR templates shall provide the means to support specification of

*Rationale:* The AUTOSAR Adaptive Platform provides the service oriented communication

32 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

timing for service oriented communication.

for communications among adaptive applications.

*Type:* draft

*Use Case:* None

*AppliesTo:* AP

*Supporting Material:*

*Dependencies:* None identified.

None

c*[\(RS\\_Main\\_00150,](#page-11-2) [RS\\_Main\\_00161\)](#page-11-1)*

<span id="page-32-0"></span>**4 Supported use cases**

timing-relevant problems. These include

<span id="page-32-1"></span>**4.1 End-to-end timing**

given timing constraints.

tion purposes.

lowing sections.

Analysis of end-to-end timing includes:

The timing information in AUTOSAR shall support the following use cases.

• timing constraints mainly driven by closed loop control characteristics

• transmission of data in equidistant time slices, forced by FlexRay bus

One typical use case for the information given by the timing model of AUTOSAR is timing analysis. Timing analysis is a rather general term that can be split up into various sub-activities needed to be done to obtain an overall end-to-end timing analysis. It can be distinguished between the local timing analysis of a single resource (an ECU or bus) and the global timing analysis of several interconnected resources (ECUs and busses). Timing analysis results can be used for validation by comparing analysis results with

An engineer might want to analyze the local timing behavior of a single resource with no respect to global dependencies. Thus, the local timing analysis addresses isolated scheduling questions regarding either a single bus or an ECU (a processor on that ECU). For example, in an early design phase this can help to get an impression of the resource utilization. Furthermore, local timing analysis can be also used for optimiza-

Local timing analysis is a basis for end-to-end analysis. This is addressed in the fol-

<span id="page-32-3"></span>**4.1.2 Use case 2: Analysis of end-to-end timing in open loop control systems**

Typical open loop control systems contain at least a sensor, a controller, and an actuator component. For analysis of such a control system the end-to-end timing is needed.

33 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

• calculation of application data synchronous to bus schedule

<span id="page-32-2"></span>**4.1.1 Use case 1: Local Timing Analysis (Scheduling Analysis)**

The functional use cases depicted within the following sections are derived by practical applications implemented and experienced within several pre-series projects. The use cases are gathered from chassis applications. They are derived from functional implementations of vehicle functions. Therefore, the following descriptions do not depict specific applications but explain common characteristics of chassis functions utilizing

• Identification of different event chains and alternative event chain segments.

• Scrutinize the impact of different execution orders on timing properties, namely

• Determine the degrees of freedom in the event chain and/or the execution order.

• Select the most reasonable, i.e. most reliable or most effective, event chain.

<span id="page-33-0"></span>**4.1.3 Use case 3: Analysis of end-to-end timing in closed loop control systems**

In comparison to the analysis of end-to-end timing in open loop control systems the closed loop control systems contain one or more feedback loops. The analysis requires the identification and description of these feedback loops and how to deal with them in terms of timing. Furthermore, the impact of the timing properties shall be analyzable.

Based on the results obtained during the analysis of end-to-end timing it shall be possible to validate whether the actual/given timing behaviour of the system satisfies its constraints. Concrete examples include validation of response times, buffer sizes or throughput. In all cases results of the analysis methods or simulation/measurement can be used to determine the system timing behaviour to be validated against the

Synchronization in timing analysis is concerned with the time correlation of concurrent event chains within a common functional context. Two or more event chains are said to be synchronous, if the occurrences of the corresponding stimulus and/or response

A modern automobile typically features several sensors across its on-board network. These sensors can be used by many software functions. Some of them require data from different sensors simultaneously to calculate a more sophisticated correlation of

34 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

• Analysis of end-to-end delay

<span id="page-33-1"></span>**4.1.4 Use case 4: Validation of end-to-end timing**

events coincide in time with a certain predefined tolerance.

<span id="page-33-3"></span>**4.2.1 Use case 5: Sensor data fusion in multi-sensor systems**

Herefore the following use cases shall be regarded.

the end-to-end delay.

given set of timing constraints.

<span id="page-33-2"></span>**4.2 Synchronization**

sensor information.

Examples for functions that include sensor data fusion are ACC (adaptive cruise control, requiring radar and wheel data) or PDC (park distance control, requiring several

Timing analysis of this kind of functions can not only focus on isolated signal paths of each sensor for its own. The more interesting part is the synchronization of these paths involved in the function. Hence, the timing model must be capable of expressing *synchronicity constraints* for several event chains and offer the information needed for

Additional to the before mentioned use case regarding sensor data fusion, it must be possible to synchronize actuators as well. Modern control systems contain distributed intelligent actuators, whose synchronization is crucial in order to ensure simultaneous operation. One example for an application of this use case is the synchronous door opening function. General speaking, such use cases have the common behavior that the access to the actuators is triggered by the same stimulus event. If the access shall be synchronized, then a specification of such timing constraints must be possible.

A typical example is the synchronization of the hazard warning light. First of all, event chains are specified for each indicator light, modeling the timing flow between the change of the hazard warning light switch and the state change of the indicators (e.g. blinking). The stimulus events of the several event chains are correlated, namely the change of the switch. For the response events (namely the activation of the indicator lights) it must be possible to specify a synchronization constraint in order to restrict the

There are several scenarios for Gateway synchronization. The gateway could be synchronized with one or more FlexRay bus to reduce sending or reading delays of gateway tasks. It should also be possible to synchronize several gateway activities to opti-

The previous section has depicted general use cases, where an appropriate, timing augmented AUTOSAR meta model is an enabler for End-To-End timing analysis in different domains. In the following section regarding early prediction, we address now use cases where such an analysis framework can be used in order to enable *timing analysis during design phase*. Thus, an early prediction of the timing behavior can be done, resolving potential weak points in the design as soon as possible. The timing

35 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

occurrence of the response events, i.e. to force their synchronized activation.

<span id="page-34-1"></span>**4.2.3 Use case 7: Bus synchronization and Gateway**

mize the transmission time on the subsequent CAN.

<span id="page-34-2"></span>**4.3 Early prediction**

sensors of one type to gain an overall environment model).

<span id="page-34-0"></span>**4.2.2 Use case 6: Actuator synchronization**

their validation.

validation is made based on estimates or partly known timing information in system

Component integration is a manifolded problem. First of all, the component to be integrated must provide timing data to enable analysis (and simulation, respectively) whether the component would fit into the target system, as well as to determine the impact on the target system. So the target system imposes some timing constraints on the component to be integrated. On the other hand the component to be integrated imposes some timing constraints on the target system in order to operate properly.

The timing uncertainty in this use-case is rather limited compared to use-case hardware dimensioning. Timing properties and most of the constraints are well known in the system already. Also the timing properties (and possible constraints) of the components that should be integrated are known at least in certain parts or can be provided on a rough estimate. Nevertheless, the impact on timing for integration of the additional component could be analyzed and validated. Even if the new component is not yet implemented (so properties are based on completely guessed values) this use-case can avoid expensive software re-design or even hardware modifications (e.g. increased

The main reason for this use case is the fact that due to a wrong timing behaviour the integration of new software to existing systems can lead to unexpected phenomenons like priority inversion, deadlocks and so on. Therefore, a simple calculation of the established (let's say, *70 percent CPU usage*) and the new (*20 percent*, for example)

Hardware resources[1](#page-35-2) significantly influence the timing behavior of software. On the other hand hardware cost should be limited to the absolute minimum, since they dominate piece costs. Thus, for minimizing costs, it is straightforward to search in the

that barely fulfill the timing constraints. The basic questions which are of importance could be the clock-rate of an ECU, the bandwidth of a bus or the access speed for memory modules and so on. A basic requirement is that the influence of hardware configurations for timing properties are known (At least as guessed values). If this holds, timing behavior could be validated for certain hardware settings and the minimal

36 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

to allow software components to provide timing properties

software and their addition is not an acceptable consideration of timing behavior.

<span id="page-35-1"></span>**4.3.2 Use case 9: Support for hardware dimensioning**

cost solution could be chosen in early design phases.

for this use case a fixed system topology is assumed

<span id="page-35-2"></span><sup>1</sup>e.g. computational power and bandwidth, but also access times for memory.

<span id="page-35-0"></span>**4.3.1 Use case 8: Modification impacts due to adding a component**

design or specification phases.

ECU-clock) in early design phases.

hardware design space[2](#page-35-3)

<span id="page-35-3"></span>2

<span id="page-36-0"></span>**4.3.3 Use case 10: Topology decisions**

access to the system's characteristics.

4

for example.

The main goal of fixing a specific topology is the optimization of the whole system with respect to predefined quality criteria. These may include maximum latencies, minimum bus load and so on. The mentioned decisions are made on the base of a state the system is in. To determine this state, analyzable information is needed which provides

With respect to timing, one meaningful optimization criterion is a minimum age of sensor data at its processing. Consider a FlexRay based communication system with a length of the communication cycle of 10ms. If a sensor ECU providing data each 40ms, there may be good reasons to use cycle multiplexing, assigning a certain slot at each

th communication cycle to the sensor ECU. However, reaching the goal of minimum data age, additional information is needed. Thus, defining the actual FlexRay slot to be assigned to the sensor ECU (and multiplexed with other data or - even - ECUs) needs exact knowledge about the points in time when the sensor data can be written to the buffers of the FR communication controller. This slot should be as close as possible at the time the sensor is available in the HW buffers. This may include estimated jitter values and release offsets referred to a certain reference event (like the *FR cycle start*),

37 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-37-0"></span>**5 Change History**

<span id="page-37-2"></span>**5.1.1 Removed SRS Items**

<span id="page-37-3"></span>**5.1.2 Changed SRS Items**

<span id="page-37-4"></span>**5.1.3 Added SRS Items**

<span id="page-37-6"></span>**5.2.1 Removed SRS Items**

<span id="page-37-7"></span>**5.2.2 Changed SRS Items**

<span id="page-37-8"></span>**5.2.3 Added SRS Items**

**Number Heading**

None.

None.

None.

None.

None.

<span id="page-37-1"></span>**5.1 Change History for AUTOSAR R4.0.3 against R4.0.1**

<span id="page-37-5"></span>**5.2 Change History for AUTOSAR R4.1.1 against R4.0.3**

[\[RS\\_TIMEX\\_00013\]](#page-25-1) Specification of timing resources (formerly RS\_SWCT\_02050)

[\[RS\\_TIMEX\\_00015\]](#page-26-3) Timing requirements for SW-C (formerly RS\_SWCT\_03080)

[\[RS\\_TIMEX\\_00016\]](#page-23-2) Some elements of the Timing Extensions shall be blueprintable

[\[RS\\_TIMEX\\_00014\]](#page-26-2) Sequence of execution of runnable entities [\[RS\\_TIMEX\\_00015\]](#page-26-3) Timing-requirements of SW-Components

[\[RS\\_TIMEX\\_00018\]](#page-27-1) Predefined events for port interfaces at VFB level

[\[RS\\_TIMEX\\_00020\]](#page-28-3) Support for events indicating variable accesses

[\[RS\\_TIMEX\\_00017\]](#page-23-3) Synchronization constraint on events

[RS\_TIMEX\_00021] Age constraint on assembly connector

[\[RS\\_TIMEX\\_00019\]](#page-24-5) AUTOSAR Methodology support

[\[RS\\_TIMEX\\_00014\]](#page-26-2) Sequence of execution of runnable entities (formerly RS\_SWCT\_03060)

38 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

[\[RS\\_TIMEX\\_00013\]](#page-25-1) Specification of timing resources for software-component description

**Table 5.1: Added Specification Items in 4.1.1**

[RS\_TIMEX\_00021] Age constraint on assembly connector. NOTE. Duplicate of

**Table 5.2: Removed Specification Items in 4.1.2**

<span id="page-38-0"></span>**5.3 Change History for AUTOSAR R4.1.2 against R4.1.1**

<span id="page-38-4"></span>**5.4 Change History for AUTOSAR R4.1.3 against R4.1.2**

39 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

[\[RS\\_TIMEX\\_00009\]](#page-24-4)

<span id="page-38-1"></span>**5.3.1 Removed SRS Items**

**Number Heading**

<span id="page-38-2"></span>**5.3.2 Changed SRS Items**

<span id="page-38-3"></span>**5.3.3 Added SRS Items**

<span id="page-38-5"></span>**5.4.1 Removed SRS Items**

<span id="page-38-6"></span>**5.4.2 Changed SRS Items**

<span id="page-38-7"></span>**5.4.3 Added SRS Items**

None.

None.

None.

None.

None.

<span id="page-39-0"></span>**5.5 Change History for AUTOSAR R4.2.1 against R4.1.3**

<span id="page-39-4"></span>**5.6 Change History for AUTOSAR R4.2.2 against R4.2.1**

<span id="page-39-8"></span>**5.7 Change History for AUTOSAR R4.3.0 against R4.2.2**

40 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

<span id="page-39-1"></span>**5.5.1 Removed SRS Items**

<span id="page-39-2"></span>**5.5.2 Changed SRS Items**

<span id="page-39-3"></span>**5.5.3 Added SRS Items**

<span id="page-39-5"></span>**5.6.1 Removed SRS Items**

<span id="page-39-6"></span>**5.6.2 Changed SRS Items**

<span id="page-39-7"></span>**5.6.3 Added SRS Items**

<span id="page-39-9"></span>**5.7.1 Removed SRS Items**

<span id="page-39-10"></span>**5.7.2 Changed SRS Items**

None.

None.

None.

None.

None.

None.

None.

None.

<span id="page-40-0"></span>**5.7.3 Added SRS Items**

<span id="page-40-2"></span>**5.8.1 Removed SRS Items**

<span id="page-40-3"></span>**5.8.2 Changed SRS Items**

<span id="page-40-4"></span>**5.8.3 Added SRS Items**

<span id="page-40-6"></span>**5.9.1 Removed SRS Items**

<span id="page-40-7"></span>**5.9.2 Changed SRS Items**

<span id="page-40-8"></span>**5.9.3 Added SRS Items**

**Number Heading**

[\[RS\\_TIMEX\\_00022\]](#page-28-2) Support for Logical Execution Time [\[RS\\_TIMEX\\_00023\]](#page-29-1) Support for Specifying Synchronization

<span id="page-40-1"></span>**5.8 Change History for AUTOSAR R4.3.1 against R4.3.0**

<span id="page-40-5"></span>**5.9 Change History for AUTOSAR R4.4.0 against R4.3.1**

**Table 5.3: Added Specification Items in 4.4.0**

41 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

None.

None.

None.

None.

None.

None.

<span id="page-41-0"></span>**5.10 Change History for AUTOSAR R19-11 against R4.4.0**

<span id="page-41-4"></span>**5.11 Change History for AUTOSAR R20-11 against R19-11**

<span id="page-41-1"></span>**5.10.1 Removed Specification Items**

<span id="page-41-2"></span>**5.10.2 Changed Specification Items**

<span id="page-41-3"></span>**5.10.3 Added Specification Items**

<span id="page-41-5"></span>**5.11.1 Removed Specification Items**

<span id="page-41-6"></span>**5.11.2 Changed Specification Items**

<span id="page-41-7"></span>**5.11.3 Added Specification Items**

[\[RS\\_TIMEX\\_00025\]](#page-30-3) Support for Software Cluster

[\[RS\\_TIMEX\\_00024\]](#page-30-4) Support for Service Oriented Communication

**Table 5.4: Added Specification Items in 20-11**

42 of 42 Document ID 410: AUTOSAR\_RS\_TimingExtensions

**Number Heading**

None.

None.

None.

None.

None.