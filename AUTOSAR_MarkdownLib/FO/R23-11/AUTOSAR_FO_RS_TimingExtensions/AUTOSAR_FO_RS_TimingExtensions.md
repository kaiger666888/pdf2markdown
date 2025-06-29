**Document Title** Requirements on Timing

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 410

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

Extensions

**Document Change History**

5

1 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

• Editorial changes

RS\_Main\_00480

• No content changes

Adaptive Platform

• Added RS\_TIMEX\_00026

• Remove uptrace to defunct requirements RS\_Main\_00160, RS\_Main\_00161,

• Migration of document to standard AUTOSAR Foundation (FO)

• Added requirement for supporting

• Added requirement for supporting Classic Platform Software Custer

• Revised the structure of the document to comply with the specifications for AUTOSAR requirements specifications

RS\_TIMEX\_00021 is set to "removed" and all remaining references within the document have been cleaned up.

• Rationale has been given and reference

• Changed Document Status from Final to

• Added requirements RS\_TIMEX\_00022

to use case has been added for

• The status of requirement

RS\_TIMEX\_00014.

and RS\_TIMEX\_00023.

• Editorial changes.

• Editorial changes.

• Editorial changes.

• Editorial changes.

• Removed requirement

RS\_TIMEX\_00021 because it is an duplicate of RS\_TIMEX\_00009.

new features to be supported.

• Added requirements RS\_TIMEX\_00013 to RS\_TIMEX\_00021 in order to reflect

published

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration • Initial Release

2 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Use Case and Requirements Tracing](#page-10-0) 11

[3 Requirements](#page-13-0) 14

[4 Supported use cases](#page-27-0) 28

[4.1 End-to-end timing](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.1.1 Use case 1: Local Timing Analysis \(Scheduling Analysis\)](#page-27-2) . . . 28

[4.1.2 Use case 2: Analysis of end-to-end timing in open loop con-](#page-27-3)

[4.1.3 Use case 3: Analysis of end-to-end timing in closed loop con-](#page-28-0)

4 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

[trol systems](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[trol systems](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[3.1 Platform Independent Requirements](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [3.1.1 Timing properties](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.1.2 Timing constraints](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.1.3 Optionality of timing constraints](#page-14-0) . . . . . . . . . . . . . . . . . 15 [3.1.4 Event chains](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.1.5 Structure of event chains](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [3.1.6 Triggering behavior of event chains](#page-15-1) . . . . . . . . . . . . . . . 16 [3.1.7 Synchronization of event chains](#page-16-0) . . . . . . . . . . . . . . . . . 17 [3.1.8 Multiple asynchronous time bases](#page-16-1) . . . . . . . . . . . . . . . . 17 [3.1.9 Validity of timing properties and constraints](#page-17-0) . . . . . . . . . . . 18 [3.1.10 Mode dependency](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.1.11 Sensor/actuator delay](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [3.1.12 Some elements of the Timing Extensions shall be blueprintable](#page-18-1) 19 [3.1.13 Synchronization constraint on events](#page-19-0) . . . . . . . . . . . . . . 20 [3.1.14 AUTOSAR Methodology support](#page-19-1) . . . . . . . . . . . . . . . . . 20 [3.1.15 Support for System Level Logical Execution Time](#page-20-0) . . . . . . . 21 [3.2 Classic Platform Requirements](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . 21 [3.2.1 Loop-back signal flow in sender-receiver communication](#page-20-2) . . . 21 [3.2.2 Specification of timing resources](#page-21-0) . . . . . . . . . . . . . . . . . 22 [3.2.3 Runnable Entities](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.2.4 Timing Requirements of SW-Components](#page-22-1) . . . . . . . . . . . . 23 [3.2.5 Predefined events for port interfaces at VFB level](#page-23-0) . . . . . . . 24 [3.2.6 Support for events indicating variable accesses](#page-23-1) . . . . . . . . . 24 [3.2.7 Support for Logical Execution Time](#page-24-0) . . . . . . . . . . . . . . . 25 [3.2.8 Support for Specifying Synchronization](#page-25-0) . . . . . . . . . . . . . 26 [3.2.9 Support for Software Cluster](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [3.3 Adaptive Platform Requirements](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [3.3.1 Support for Service Oriented Communication](#page-26-1) . . . . . . . . . . 27

[1.1 Scope of this document](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Document Conventions](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Guidelines](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[4.1.4 Use case 4: Validation of end-to-end timing](#page-28-1) . . . . . . . . . . . 29 [4.2 Synchronization](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.2.1 Use case 5: Sensor data fusion in multi-sensor systems](#page-28-3) . . . . 29 [4.2.2 Use case 6: Actuator synchronization](#page-29-0) . . . . . . . . . . . . . . 30 [4.2.3 Use case 7: Bus synchronization and Gateway](#page-29-1) . . . . . . . . . 30 [4.3 Early prediction](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [4.3.1 Use case 8: Modification impacts due to adding a component](#page-30-0) . 31 [4.3.2 Use case 9: Support for hardware dimensioning](#page-30-1) . . . . . . . . 31 [4.3.3 Use case 10: Topology decisions](#page-31-0) . . . . . . . . . . . . . . . . . 32

[5 Change History](#page-32-0) 33

[5.9 Change History of this document according to AUTOSAR Release](#page-36-0)

5 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

[R19-11](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [5.9.1 Added Requirements in R19-11](#page-36-1) . . . . . . . . . . . . . . . . . 37

[5.1 Change History of this document according to AUTOSAR Release 4.1.1](#page-32-1) 33 [5.1.1 Added Requirements in R4.1.1](#page-32-2) . . . . . . . . . . . . . . . . . . 33 [5.1.2 Changed Requirements in R4.1.1](#page-32-3) . . . . . . . . . . . . . . . . 33 [5.1.3 Deleted Requirements in R4.1.1](#page-32-4) . . . . . . . . . . . . . . . . . 33 [5.2 Change History of this document according to AUTOSAR Release 4.1.2](#page-32-5) 33 [5.2.1 Added Requirements in R4.1.2](#page-32-6) . . . . . . . . . . . . . . . . . . 33 [5.2.2 Changed Requirements in R4.1.2](#page-33-0) . . . . . . . . . . . . . . . . 34 [5.2.3 Deleted Requirements in R4.1.2](#page-33-1) . . . . . . . . . . . . . . . . . 34 [5.3 Change History of this document according to AUTOSAR Release 4.1.3](#page-33-2) 34 [5.3.1 Added Requirements in R4.1.3](#page-33-3) . . . . . . . . . . . . . . . . . . 34 [5.3.2 Changed Requirements in R4.1.3](#page-33-4) . . . . . . . . . . . . . . . . 34 [5.3.3 Deleted Requirements in R4.1.3](#page-33-5) . . . . . . . . . . . . . . . . . 34 [5.4 Change History of this document according to AUTOSAR Release 4.2.1](#page-33-6) 34 [5.4.1 Added Requirements in R4.2.1](#page-33-7) . . . . . . . . . . . . . . . . . . 34 [5.4.2 Changed Requirements in R4.2.1](#page-33-8) . . . . . . . . . . . . . . . . 34 [5.4.3 Deleted Requirements in R4.2.1](#page-34-0) . . . . . . . . . . . . . . . . . 35 [5.5 Change History of this document according to AUTOSAR Release 4.2.2](#page-34-1) 35 [5.5.1 Added Requirements in R4.2.2](#page-34-2) . . . . . . . . . . . . . . . . . . 35 [5.5.2 Changed Requirements in R4.2.2](#page-34-3) . . . . . . . . . . . . . . . . 35 [5.5.3 Deleted Requirements in R4.2.2](#page-34-4) . . . . . . . . . . . . . . . . . 35 [5.6 Change History of this document according to AUTOSAR Release 4.3.0](#page-34-5) 35 [5.6.1 Added Requirements in R4.3.0](#page-34-6) . . . . . . . . . . . . . . . . . . 35 [5.6.2 Changed Requirements in R4.3.0](#page-34-7) . . . . . . . . . . . . . . . . 35 [5.6.3 Deleted Requirements in R4.3.0](#page-34-8) . . . . . . . . . . . . . . . . . 35 [5.7 Change History of this document according to AUTOSAR Release 4.3.1](#page-35-0) 36 [5.7.1 Added Requirements in R4.3.1](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [5.7.2 Changed Requirements in R4.3.1](#page-35-2) . . . . . . . . . . . . . . . . 36 [5.7.3 Deleted Requirements in R4.3.1](#page-35-3) . . . . . . . . . . . . . . . . . 36 [5.8 Change History of this document according to AUTOSAR Release 4.4.0](#page-35-4) 36 [5.8.1 Added Requirements in R4.4.0](#page-35-5) . . . . . . . . . . . . . . . . . . 36 [5.8.2 Changed Requirements in R4.4.0](#page-35-6) . . . . . . . . . . . . . . . . 36 [5.8.3 Deleted Requirements in R4.4.0](#page-35-7) . . . . . . . . . . . . . . . . . 36

[5.9.2 Changed Requirements in R19-11](#page-36-2) . . . . . . . . . . . . . . . . 37 [5.9.3 Deleted Requirements in R19-11](#page-36-3) . . . . . . . . . . . . . . . . . 37

[R20-11](#page-36-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [5.10.1 Added Requirements in R20-11](#page-36-5) . . . . . . . . . . . . . . . . . 37 [5.10.2 Changed Requirements in R20-11](#page-36-6) . . . . . . . . . . . . . . . . 37 [5.10.3 Deleted Requirements in R20-11](#page-36-7) . . . . . . . . . . . . . . . . . 37

[R21-11](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.11.1 Added Requirements in R21-11](#page-37-1) . . . . . . . . . . . . . . . . . 38 [5.11.2 Changed Requirements in R21-11](#page-37-2) . . . . . . . . . . . . . . . . 38 [5.11.3 Deleted Requirements in R21-11](#page-37-3) . . . . . . . . . . . . . . . . . 38

[R22-11](#page-37-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.12.1 Added Requirements in R22-11](#page-37-5) . . . . . . . . . . . . . . . . . 38 [5.12.2 Changed Requirements in R22-11](#page-37-6) . . . . . . . . . . . . . . . . 38 [5.12.3 Deleted Requirements in R22-11](#page-37-7) . . . . . . . . . . . . . . . . . 38

[R23-11](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [5.13.1 Added Requirements in R23-11](#page-38-1) . . . . . . . . . . . . . . . . . 39 [5.13.2 Changed Requirements in R23-11](#page-38-2) . . . . . . . . . . . . . . . . 39 [5.13.3 Deleted Requirements in R23-11](#page-38-3) . . . . . . . . . . . . . . . . . 39

[5.10 Change History of this document according to AUTOSAR Release](#page-36-4)

[5.11 Change History of this document according to AUTOSAR Release](#page-37-0)

[5.12 Change History of this document according to AUTOSAR Release](#page-37-4)

[5.13 Change History of this document according to AUTOSAR Release](#page-38-0)

6 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

**References**

<span id="page-6-0"></span>[1] Specification of Timing Extensions for Classic Platform

<span id="page-6-1"></span>[2] Specification of Timing Extensions for Adaptive Platform

7 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_TPS\_TimingExtensions

AUTOSAR\_AP\_TPS\_TimingExtensions

AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-6-2"></span>[3] Standardization Template

AUTOSAR\_FO\_RS\_Main

<span id="page-6-4"></span>[5] Timing Analysis and Design

<span id="page-6-3"></span>[4] Main Requirements

This document defines the requirements imposed on the AUTOSAR Specification of Timing Extensions [\[1\]](#page-6-0) and [\[2\]](#page-6-1). In general, the AUTOSAR Specification of Timing Extensions shall support both AUTOSAR platforms, namely the Classic and Adaptive Platform. Therefore, the chapter [3](#page-13-0) is subdivided into three sections: section [3.1](#page-13-1) contains the requirements imposed on both platforms, section [3.2](#page-20-1) contains requirements that are imposed solely on the classic platform, and section [3.3](#page-26-0) contains requirements

This document collects the requirements on the Timing Model and its incorporation into

The main goal of the Timing Model is the extension of the AUTOSAR templates with timing information to enable the analysis and validation of a system's timing behavior.

The requirements collected in this document will be satisfied by the AUTOSAR Speci-

8 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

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

9 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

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

10 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

if it cannot be split up in further requirements.

[\[RS\\_TIMEX\\_00025\]](#page-25-3) [\[RS\\_TIMEX\\_00026\]](#page-20-3)

[\[RS\\_TIMEX\\_00025\]](#page-25-3) [\[RS\\_TIMEX\\_00026\]](#page-20-3)

[\[RS\\_TIMEX\\_00003\]](#page-14-2) [\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3) [\[RS\\_TIMEX\\_00025\]](#page-25-3)

[\[RS\\_TIMEX\\_00022\]](#page-24-1) [\[RS\\_TIMEX\\_00023\]](#page-25-2) [\[RS\\_TIMEX\\_00025\]](#page-25-3) [\[RS\\_TIMEX\\_00026\]](#page-20-3)

[\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00022\]](#page-24-1) [\[RS\\_TIMEX\\_00023\]](#page-25-2) [\[RS\\_TIMEX\\_00024\]](#page-26-2) [\[RS\\_TIMEX\\_00025\]](#page-25-3)

[\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3)

[\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3) [\[RS\\_TIMEX\\_00022\]](#page-24-1) [\[RS\\_TIMEX\\_00023\]](#page-25-2) [\[RS\\_TIMEX\\_00025\]](#page-25-3)

[\[RS\\_TIMEX\\_00026\]](#page-20-3)

[\[RS\\_TIMEX\\_00026\]](#page-20-3)

[\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00026\]](#page-20-3)

<span id="page-10-0"></span>**2 Use Case and Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-10-7"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

<span id="page-10-9"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

internal control flows

Framework towards applications to implement concurrent application

deployment and reallocation of AUTOSAR Application Software

requirements.

The following table list all use cases, main requirements, and links them to the related

<span id="page-10-5"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_TIMEX\\_00022\]](#page-24-1) [\[RS\\_TIMEX\\_00023\]](#page-25-2)

<span id="page-10-6"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_TIMEX\\_00022\]](#page-24-1) [\[RS\\_TIMEX\\_00023\]](#page-25-2)

<span id="page-10-1"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5)

<span id="page-10-2"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5)

<span id="page-10-8"></span>**[RS\_Main\_00130]** Hardware Abstraction Layer [\[RS\\_TIMEX\\_00022\]](#page-24-1) [\[RS\\_TIMEX\\_00023\]](#page-25-2)

<span id="page-10-3"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5)

<span id="page-10-4"></span>**[RS\_Main\_00200]** Resource Efficiency [\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5)

5

11 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

[\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3)

[\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5) [\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5) [\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3)

[\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5) [\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5) [\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00006\]](#page-15-3) [\[RS\\_TIMEX\\_00007\]](#page-16-2) [\[RS\\_TIMEX\\_00008\]](#page-16-3) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3)

[\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3)

[\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00025\]](#page-25-3)

[\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00020\]](#page-23-3)

4

<span id="page-11-0"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5)

**Requirement Description Satisfied by**

exchange formats to support work-share in large inter and intra company development groups

Application Software design methods

specify system development

continuous timing requirement

<span id="page-11-5"></span>**[RS\_Main\_00350]** Documented Software Architecture [\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5)

<span id="page-11-6"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5)

5

12 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

<span id="page-11-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

<span id="page-11-2"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical

<span id="page-11-3"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

<span id="page-11-4"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

analysis

[\[RS\\_TIMEX\\_00022\]](#page-24-1) [\[RS\\_TIMEX\\_00023\]](#page-25-2)

[\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5) [\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5) [\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00001\]](#page-13-4) [\[RS\\_TIMEX\\_00002\]](#page-13-5) [\[RS\\_TIMEX\\_00004\]](#page-14-3) [\[RS\\_TIMEX\\_00005\]](#page-15-2) [\[RS\\_TIMEX\\_00009\]](#page-20-4) [\[RS\\_TIMEX\\_00010\]](#page-17-2) [\[RS\\_TIMEX\\_00011\]](#page-17-3) [\[RS\\_TIMEX\\_00012\]](#page-18-2) [\[RS\\_TIMEX\\_00013\]](#page-21-1) [\[RS\\_TIMEX\\_00014\]](#page-22-2) [\[RS\\_TIMEX\\_00015\]](#page-22-3) [\[RS\\_TIMEX\\_00016\]](#page-18-3) [\[RS\\_TIMEX\\_00017\]](#page-19-2) [\[RS\\_TIMEX\\_00018\]](#page-23-2) [\[RS\\_TIMEX\\_00019\]](#page-19-3) [\[RS\\_TIMEX\\_00020\]](#page-23-3)

[\[RS\\_TIMEX\\_00026\]](#page-20-3)

[\[RS\\_TIMEX\\_00026\]](#page-20-3)

4

**Requirement Description Satisfied by**

compliant to ISO26262

specifications for routines commonly used by Application Software to support sharing and optimization

to organize mode management on Application, ECU and System level

<span id="page-12-4"></span>**[RS\_Main\_01001]** Intra ECU Communication Support [\[RS\\_TIMEX\\_00022\]](#page-24-1) [\[RS\\_TIMEX\\_00023\]](#page-25-2)

**Table 2.1: RequirementsTracing**

13 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

<span id="page-12-3"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

<span id="page-12-0"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-12-1"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-12-2"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

This chapter describes all requirements that are the basis for the AUTOSAR Specification of Timing Extensions [\[1\]](#page-6-0) and [\[2\]](#page-6-1). The requirements trace back to main require-

This section defines requirements imposed on all AUTOSAR platforms, namely the

The AUTOSAR templates shall provide the means to describe the timing properties of a system's dynamics, which are determined by the consumption

Analysis and validation of timing behavior, early prediction of modification impacts, support for hardware dimensioning, system configuration optimization. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0) [4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.1,](#page-30-0) [4.3.2](#page-30-1) and

The description of timing properties in the AUTOSAR templates is an essential prerequisite for the analysis and validation of a system's timing behavior or its

of computation, communication, and other hardware resources.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

> The AUTOSAR templates shall provide the means to describe timing constraints, such as software and hardware latency, input/output delay, synchronization, and execution order with clearly defined semantics. Also, the scope and the boundaries of timing constraints shall be explicitly described.

> > 5

14 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

AUTOSAR Classic, AUTOSAR Adaptive and AUTOSAR Abstract Platform.

<span id="page-13-0"></span>**3 Requirements**

<span id="page-13-2"></span>**3.1.1 Timing properties**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* -

*AppliesTo:* AP, CP

<span id="page-13-3"></span>**3.1.2 Timing constraints**

<span id="page-13-4"></span>**[RS\_TIMEX\_00001] Timing properties** d

[4.3.3](#page-31-0)

<span id="page-13-5"></span>**[RS\_TIMEX\_00002] Timing constraints** d

-

<span id="page-13-1"></span>**3.1 Platform Independent Requirements**

prediction early in the process.

ments [\[4\]](#page-6-3).

4

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

*Description:* The usage of timing constraints in the AUTOSAR templates shall be optional.

safety-related sub-systems, but not for the complete system.

The AUTOSAR templates shall provide the means to describe timing specific

event chains. An event chain is used as the subject to attach a timing constraint. It describes the temporal correlation between two observable events, referred to as stimulus and response, that have a functional

*Rationale:* Event chains are an essential prerequisite to define the scope and semantics of

5

15 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

*Rationale:* Usually timing constraints are only specified for a limited number of e.g.

validate a given system configuration.

[4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.1,](#page-30-0) [4.3.2](#page-30-1) and [4.3.3](#page-31-0)

The description of timing constraints in the AUTOSAR templates is an essential prerequisite to formally capture expectations and limitations on a system's timing behavior which guide the system generation process and can be used to

Analysis and validation of timing behavior, support for hardware dimensioning, system configuration optimization. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0) [4.1.4,](#page-28-1)

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-14-3)

-

<span id="page-14-0"></span>**3.1.3 Optionality of timing constraints**

<span id="page-14-2"></span>**[RS\_TIMEX\_00003] Optionality of timing constraints** d

*Use Case:* Analysis and validation of timing behavior

*AppliesTo:* AP, CP

*Dependencies:* -

c*[\(RS\\_Main\\_00030\)](#page-10-1)*

<span id="page-14-1"></span>**3.1.4 Event chains**

*Supporting Material:*

*Description:*

*AppliesTo:* AP, CP

-

<span id="page-14-3"></span>**[RS\_TIMEX\_00004] Event chains** d

dependency.

timing constraints.

4 *Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

and response are clearly defined by the interaction semantics.

*Rationale:* A hierarchical event chain structure supports the scalability and evolution of

[4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.1,](#page-30-0) [4.3.2](#page-30-1) and [4.3.3](#page-31-0)

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

*Description:* The AUTOSAR templates shall provide the means to describe the triggering behavior (e.g. periodic, sporadic, and arbitrary) of event chains.

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0)

5

16 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

[4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.1,](#page-30-0) [4.3.2](#page-30-1) and [4.3.3](#page-31-0)

The analysis and validation of an event chain's timing constraints requires to make assumptions about the occurrence characteristics of the according

It shall be possible to organize event chains in hierarchies. That is, event chains can be built up from arbitrary event sub-chains. Leaves of the hierarchy are atomic event chains. Atomic event chains are defined in the sense that stimulus

[4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.1,](#page-30-0) [4.3.2](#page-30-1) and [4.3.3](#page-31-0)

*Dependencies:* -

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*AppliesTo:* AP, CP

-

<span id="page-15-0"></span>**3.1.5 Structure of event chains**

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-14-3)

-

<span id="page-15-1"></span>**3.1.6 Triggering behavior of event chains**

<span id="page-15-3"></span>**[RS\_TIMEX\_00006] Triggering behavior of event chains** d

stimulus and response events.

*AppliesTo:* AP, CP

<span id="page-15-2"></span>**[RS\_TIMEX\_00005] Structure of event chains** d

timing constraints.

4

The AUTOSAR templates shall provide the means to describe timing constraints for the synchronization of multiple event chains with possibly

*Rationale:* Synchronization is a key issue when redundant communication is considered. *Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0)

*Dependencies:* [\[RS\\_TIMEX\\_00004\]](#page-14-3)

-

<span id="page-16-0"></span>**3.1.7 Synchronization of event chains**

<span id="page-16-2"></span>**[RS\_TIMEX\_00007] Synchronization of event chains** d

*Dependencies:* [\[RS\\_TIMEX\\_00002\]](#page-13-5),[\[RS\\_TIMEX\\_00004\]](#page-14-3)

<span id="page-16-3"></span>**[RS\_TIMEX\_00008] Multiple asynchronous time bases** d

multiple asynchronous time bases.

[4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.2](#page-30-1) and [4.3.3](#page-31-0)

*Description:* The AUTOSAR templates shall provide the means to describe multiple asynchronous clocks/time bases and their interrelation.

*Rationale:* In networked systems it is reasonable to describe synchronous events even for

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0)

17 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

independent stimulus and response events.

[4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.2](#page-30-1) and [4.3.3](#page-31-0)

*AppliesTo:* AP, CP

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00340\)](#page-11-4)*

*Dependencies:* -

c*[\(RS\\_Main\\_00340\)](#page-11-4)*

*Supporting Material:*

*AppliesTo:* AP, CP

-

*AppliesTo:* AP, CP

-

<span id="page-16-1"></span>**3.1.8 Multiple asynchronous time bases**

c*[\(RS\\_Main\\_00340\)](#page-11-4)*

<span id="page-17-0"></span>**3.1.9 Validity of timing properties and constraints**

configuration.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4),[\[RS\\_TIMEX\\_00002\]](#page-13-5)

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* AP, CP

<span id="page-17-1"></span>**3.1.10 Mode dependency**

*AppliesTo:* AP, CP

-

-

<span id="page-17-3"></span>**[RS\_TIMEX\_00011] Mode dependency** d

ECU level.

<span id="page-17-2"></span>**[RS\_TIMEX\_00010] Validity of timing properties and constraints** d

specific implementation and target platform.

[4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.1,](#page-30-0) [4.3.2](#page-30-1) and [4.3.3](#page-31-0)

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

*Rationale:* Depending on the mode a system's behavior may change, which has an impact

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_-](#page-11-4)*

18 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

*[00340,](#page-11-4) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

on the system's timing characteristics.

[4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.1,](#page-30-0) [4.3.2](#page-30-1) and [4.3.3](#page-31-0) *Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4),[\[RS\\_TIMEX\\_00002\]](#page-13-5),[\[RS\\_TIMEX\\_00010\]](#page-17-2)

The AUTOSAR templates shall provide the means to describe the validity of timing properties and constraints, e.g. for a certain hardware or software

To utilize timing properties and constraints correctly, it is necessary to know the context in which they were obtained: for example a WCET is only valid for a

The AUTOSAR templates shall provide the means to describe the dependency of timing properties and constraints on operation modes defined on system and

The AUTOSAR templates shall provide the means to describe the time relation between a physical sensor acquisition (or a physical actuator change) and the availability (or provision) of the corresponding data to (from) a software

This information can be used to specify the time delay for the data flow between

a physical sensor (or actuator) to the corresponding sensor (or actuator) software component without referring to a concrete hardware realization.

component dealing with this sensor (or actuator).

[4.1.4,](#page-28-1) [4.2.1,](#page-28-3) [4.2.2,](#page-29-0) [4.2.3,](#page-29-1) [4.3.1,](#page-30-0) [4.3.2](#page-30-1) and [4.3.3](#page-31-0)

<span id="page-18-1"></span>**3.1.12 Some elements of the Timing Extensions shall be blueprintable**

*Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1,](#page-27-2) [4.1.2,](#page-27-3) [4.1.3,](#page-28-0)

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

<span id="page-18-3"></span>**[RS\_TIMEX\_00016] Some elements of the Timing Extensions shall be blueprint-**

*Rationale:* The information contained in the Application Interface Specification shall be

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

19 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

annotated with the tolerated age, periods, etc.

The Timing Extensions shall enable one to specifying timing constraints for elements, namely elements of port interfaces, part of the Application Interface

<span id="page-18-0"></span>**3.1.11 Sensor/actuator delay**

*Dependencies:* [\[RS\\_TIMEX\\_00002\]](#page-13-5)

-

specification.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4)

-

*AppliesTo:* AP, CP

*Description:*

*Rationale:*

*Supporting Material:*

**able** d

*Description:*

*Supporting Material:*

*Use Case:* -

*AppliesTo:* AP, CP

<span id="page-18-2"></span>**[RS\_TIMEX\_00012] Sensor/actuator delay** d

<span id="page-19-0"></span>**3.1.13 Synchronization constraint on events**

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* -

*AppliesTo:* AP, CP

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4)

-

*Use Case:* -

*AppliesTo:* AP, CP

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4)

-

<span id="page-19-1"></span>**3.1.14 AUTOSAR Methodology support**

<span id="page-19-3"></span>**[RS\_TIMEX\_00019] AUTOSAR Methodology support** d

<span id="page-19-2"></span>**[RS\_TIMEX\_00017] Synchronization constraint on events** d

two or more timing descrition events.

*Description:* The Timing Extension shall enable on to impose synchronization constraints on

systems where information from several wheels are important.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

*Description:* The Timing Extensions shall provide means to support reuse and the usage of timing models already specified on the SW-C type level.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

20 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

use of timing models from different timing views.

The Timing Extensions lack the support of supporting reuse in an efficient way. In order to accomplish this the Timing Extension shall provide means to make

While building up systems it is necessary to specify that the occurrence of events shall be synchronous, like in case of a turn signal indicator, anti blocking

<span id="page-20-0"></span>**3.1.15 Support for System Level Logical Execution Time**

be described:

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*AppliesTo:* AP, CP

[\[5\]](#page-6-4)

<span id="page-20-1"></span>**3.2 Classic Platform Requirements**

<span id="page-20-3"></span>**[RS\_TIMEX\_00026]**{DRAFT} **Support for System Level Logical Execution Time** d

• The (hierarchical) composition of SL-LET intervals.

*Use Case:* Design and define timing behavior of applications as well as analysis and

c*[\(RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00011,](#page-10-6) [RS\\_Main\\_00050,](#page-10-7) [RS\\_Main\\_00130,](#page-10-8) [RS\\_Main\\_-](#page-10-9)*

<span id="page-20-4"></span>**[RS\_TIMEX\_00009] Loop-back signal flow in sender-receiver communication** d

*Description:* It shall be possible to annotate connections among SW-Cs on VFB level, to

shall be buffered as the loop-back for the next execution. 5

21 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

indicate that a sender-receiver communication needs to be buffered.

sender-receiver communication there is a natural signal flow implied in this composition where one SW-Component produces some data which is then consumed and further processed by another software component. When such a setup also contains loop-back of signals it is no longer possible to determine which signal-flow is to be processed during one pass and which signal flow

When software components are connected to work together using

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4), [\[RS\\_TIMEX\\_00002\]](#page-13-5), [\[RS\\_TIMEX\\_00003\]](#page-14-2), [\[RS\\_TIMEX\\_00004\]](#page-14-3), [\[RS\\_TIMEX\\_00006\]](#page-15-3)

validation of timing behavior.

*[00150,](#page-10-9) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_00410,](#page-12-3) [RS\\_Main\\_01001\)](#page-12-4)*

<span id="page-20-2"></span>**3.2.1 Loop-back signal flow in sender-receiver communication**

The AUTOSAR templates shall provide the means to support the description of *System Level Logical Execution Time* (SL-LET). In particular the following shall

• Parameters of a SL-LET *interval*: Length, type of recurrence and recurrence.

• Data that is exchanged at the beginning and the end of a SL-LET interval.

• The relation between SL-LET intervals, like offset, gap and overlap.

• LET intervals that are associated with a SL-LET interval (CP only).

SL-LET intervals refer to exchanged data types (e.g. ports of a SW component), LET intervals refer to a group of executable entities.

SL-LET can be used to describe a time-deterministic data flow in different design stages respectively on different abstraction levels. SL-LET intervals can be refined/decomposed and may be associated with LET intervals in CP. While

4

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

<span id="page-21-1"></span>**[RS\_TIMEX\_00013] Specification of timing resources for software-component**

The AUTOSAR templates shall provide means to impose execution time constraints on executable entities in order to ensure temporal resource

One of the main criteria for mapping of SW-C onto ECUs is the resource requirement of the complete SW system assigned to a single ECU. In order to estimate the total amount of resources required for a software system, it is necessary to have the information for each of the assigned SW-Cs. Concerning this use case, the relevant CPU specific resource information is the worst case execution time. Again, please note that the overall use case can not fully be covered within the scope of this document because the final assessment of resource consumption is only feasible in the context of an ECU configuration. On the other hand, the assessment in the scope of the ECU configuration

needs preparation by specifying resource claims in the scope of a

22 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

software-component. This constraint is mainly caused by the fact that the relevant basic software configuration can only be available in the scope of an ECU configuration for the first time in the workflow. It is obvious that the basic software contributes to a more or less large extend to the overall resource

For integration purposes it is necessary to specify the worst case execution time of an executable entity in order to ensure proper integration with regard to

runnable entities can be determined.

also sections [4.1.2,](#page-27-3) [4.1.3](#page-28-0) and [4.1.4](#page-28-1)

Requirements on BSW & RTE Features

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4), [\[RS\\_TIMEX\\_00003\]](#page-14-2)

<span id="page-21-0"></span>**3.2.2 Specification of timing resources**

consumption.

consumption.

-

temporal requirements.

A filter algorithm which is implemented using several software components and feeds the result of the algorithm back as an input. When this loop-back signal flow is annotated, the relationships between the other software components can be arranged in a sequence and the execution order of the involved

Analysis and validation of timing behavior in closed loop control systems. See

*Use Case:*

*Supporting Material:*

**description** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* - *AppliesTo:* CP

*AppliesTo:* CP

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

*Description:* The AUTOSAR templates shall provide means to specify constraints on the order of execution of different runnable entities.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

In some cases, data dependencies between runnable entities cannot be used to deduce an order of execution among a set of runnable entities. Either such data dependencies are ambiguous and therefore lead not to a specific order of execution, or no data dependencies do not exist among runnable entities and

The SW-Component template must allow specifying the timing-requirements of

• the time between a stimulus like e.g. the state change of a hardware or software entity and the expected reaction of the system (e.g. response,

<span id="page-22-2"></span>**[RS\_TIMEX\_00014] Sequence of execution of runnable entities** d

an order of execution need to be enforced. *Use Case:* Analysis and validation of timing behavior. See also sections [4.1.1](#page-27-2)

<span id="page-22-0"></span>**3.2.3 Runnable Entities**

*Dependencies:* [RS\_SWCT\_00090]

-

<span id="page-22-1"></span>**3.2.4 Timing Requirements of SW-Components**

• Period

*Dependencies:* [\[RS\\_TIMEX\\_00013\]](#page-21-1)

-

• Reaction time

• how often it has to be run

actuator activation)

<span id="page-22-3"></span>**[RS\_TIMEX\_00015] Timing-requirements of SW-Components** d

each runnable entity of a SW-Component (e.g.):

The SW-Component template must allow describing:

23 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

*AppliesTo:* CP

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* -

*AppliesTo:* CP

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

<span id="page-23-0"></span>**3.2.5 Predefined events for port interfaces at VFB level**

to ports, like trigger port.

<span id="page-23-1"></span>**3.2.6 Support for events indicating variable accesses**

variable access.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4)

-

<span id="page-23-3"></span>**[RS\_TIMEX\_00020] Support for events indicating variable accesses** d

such ports.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4)

-

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* -

*AppliesTo:* CP

*Use Case:* -

*AppliesTo:* CP

<span id="page-23-2"></span>**[RS\_TIMEX\_00018] Predefined events for port interfaces at VFB level** d

*Description:* The Timing Extensions shall provide timing description event types dedicated

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

*Description:* The Timing Extension shall provide means to reference the point-in-time when executable entities, namely runnable entities, access variables.

c*[\(RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00080,](#page-10-2) [RS\\_Main\\_00180,](#page-10-3) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_-](#page-11-0) [00230,](#page-11-0) [RS\\_Main\\_00300,](#page-11-1) [RS\\_Main\\_00310,](#page-11-2) [RS\\_Main\\_00320,](#page-11-3) [RS\\_Main\\_00340,](#page-11-4) [RS\\_-](#page-11-5) [Main\\_00350,](#page-11-5) [RS\\_Main\\_00360,](#page-11-6) [RS\\_Main\\_00460,](#page-12-0) [RS\\_Main\\_00490,](#page-12-1) [RS\\_Main\\_00500\)](#page-12-2)*

24 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

In some cases it is necessary to reference the point-in-time when executable entities access variable data and being capable to impose timing constraints on these timing description events. For example, in the VFB timing view an age constraint is imposed on the point-in-time a variable data prototype is received. But there may be several executable entities accessing such variable data, but some of those executable entities may have different age timing constraints. In order to avoid that such runnable entities are mapped to a task with a higher activation frequency than required, it would be good to annotate the specific

Due to the introduction of new types of ports, like the trigger port, the Timing Extensions shall provide specific types of timing description events to support

The AUTOSAR templates shall provide the means to support the description of *Logical Execution Time* (LET) respectively Time Determinism. In particular the

• Parameters of a LET *interval*: Length, type of recurrence and recurrence

• The relation between LET intervals, like offset, gap and overlap.

• Executable entities and/or groups of executable entities that shall be

• Data exchange that shall be conducted in the context of a LET interval, namely the time deterministic exchange of data between executable entities

• Means to specify an order of execution among a number of executable

Time determinism is a crucial characteristic in embedded distributed real-time

• reliable operation of such systems due to deterministic data exchange and

• analysis and validation of such systems in order to perform timing analysis

<span id="page-24-0"></span>**3.2.7 Support for Logical Execution Time**

entities.

systems that ensures:

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP

-

<span id="page-24-1"></span>**[RS\_TIMEX\_00022] Support for Logical Execution Time** d

following shall be described:

executed in the context of LET.

and/or groups of executable entities.

execution of executable entities, and

early in the development process.

*Dependencies:* [\[RS\\_TIMEX\\_00001\]](#page-13-4), [\[RS\\_TIMEX\\_00002\]](#page-13-5), [\[RS\\_TIMEX\\_00003\]](#page-14-2), [\[RS\\_TIMEX\\_00004\]](#page-14-3), [\[RS\\_TIMEX\\_00006\]](#page-15-3)

validation of timing behavior.

*[00150,](#page-10-9) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_00410,](#page-12-3) [RS\\_Main\\_01001\)](#page-12-4)*

*Use Case:* Design and define timing behavior of applications as well as analysis and

c*[\(RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00011,](#page-10-6) [RS\\_Main\\_00050,](#page-10-7) [RS\\_Main\\_00130,](#page-10-8) [RS\\_Main\\_-](#page-10-9)*

25 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

<span id="page-25-0"></span>**3.2.8 Support for Specifying Synchronization**

time interval.

*[00150,](#page-10-9) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_00410,](#page-12-3) [RS\\_Main\\_01001\)](#page-12-4)*

<span id="page-25-3"></span>**[RS\_TIMEX\_00025] Support for Software Cluster** d

timing for software clusters.

scope of one or more software clusters.

*Dependencies:* [\[RS\\_TIMEX\\_00022\]](#page-24-1)

-

<span id="page-25-1"></span>**3.2.9 Support for Software Cluster**

-

*[00150,](#page-10-9) [RS\\_Main\\_00200,](#page-10-4) [RS\\_Main\\_00300\)](#page-11-1)*

*AppliesTo:* CP

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* - *Dependencies:* - *AppliesTo:* CP

*Rationale:*

<span id="page-25-2"></span>**[RS\_TIMEX\_00023] Support for Specifying Synchronization** d

*Description:* The AUTOSAR templates shall provide the means to support specification of

*Use Case:* Ensure proper synchronization during execution of executable entities which are executed in different tasks and on different cores.

c*[\(RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00011,](#page-10-6) [RS\\_Main\\_00050,](#page-10-7) [RS\\_Main\\_00130,](#page-10-8) [RS\\_Main\\_-](#page-10-9)*

*Description:* The AUTOSAR templates shall provide the means to support specification of

c*[\(RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00011,](#page-10-6) [RS\\_Main\\_00030,](#page-10-1) [RS\\_Main\\_00050,](#page-10-7) [RS\\_Main\\_-](#page-10-9)*

26 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

The AUTOSAR Flexibility allows for specifying various software clusters. Some software clusters provide temporal and dynamic resources and other software clusters require temporal and dynamic resources. These provisions and needs are described using the capabilities of the timing extensions considering the

synchronization among executable entities and/or groups of executable entities.

In some cases it is not sufficient to specify the execution order of executable entities and use synchronization timing constraints to express that executable entities must not be executed before others have completed their execution. The Execution Order Constraint provided by the AUTOSAR Timing Extensions allows to specify an order among executable entities but does *not* provide means to specify where in this order synchronization means shall be used to guarantee that a number of executable entities complete execution before other executable entities are permitted to start execution. The Synchronization Timing Constraint provided by the AUTOSAR Timing Extensions allows specifying synchronization with regard to temporal characteristics, namely a

<span id="page-26-0"></span>**3.3 Adaptive Platform Requirements**

<span id="page-26-1"></span>**3.3.1 Support for Service Oriented Communication**

Platform.

*Use Case:* - *Dependencies:* - *AppliesTo:* AP

c*[\(RS\\_Main\\_00150\)](#page-10-9)*

-

*Supporting Material:*

This section defines requirements specifically imposed on the AUTOSAR Adaptive

<span id="page-26-2"></span>**[RS\_TIMEX\_00024]**{DRAFT} **Support for Service Oriented Communication** d

for communications among adaptive applications.

timing for service oriented communication.

*Description:* The AUTOSAR templates shall provide the means to support specification of

*Rationale:* The AUTOSAR Adaptive Platform provides the service oriented communication

27 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

<span id="page-27-0"></span>**4 Supported use cases**

timing-relevant problems. These include

<span id="page-27-1"></span>**4.1 End-to-end timing**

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

<span id="page-27-3"></span>**4.1.2 Use case 2: Analysis of end-to-end timing in open loop control systems**

Typical open loop control systems contain at least a sensor, a controller, and an actuator component. For analysis of such a control system the end-to-end timing is needed.

28 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

• calculation of application data synchronous to bus schedule

<span id="page-27-2"></span>**4.1.1 Use case 1: Local Timing Analysis (Scheduling Analysis)**

The functional use cases depicted within the following sections are derived by practical applications implemented and experienced within several pre-series projects. The use cases are gathered from chassis applications. They are derived from functional implementations of vehicle functions. Therefore, the following descriptions do not depict specific applications but explain common characteristics of chassis functions utilizing

• Identification of different event chains and alternative event chain segments.

• Scrutinize the impact of different execution orders on timing properties, namely

• Determine the degrees of freedom in the event chain and/or the execution order.

• Select the most reasonable, i.e. most reliable or most effective, event chain.

<span id="page-28-0"></span>**4.1.3 Use case 3: Analysis of end-to-end timing in closed loop control systems**

In comparison to the analysis of end-to-end timing in open loop control systems the closed loop control systems contain one or more feedback loops. The analysis requires the identification and description of these feedback loops and how to deal with them in terms of timing. Furthermore, the impact of the timing properties shall be analyzable.

Based on the results obtained during the analysis of end-to-end timing it shall be possible to validate whether the actual/given timing behaviour of the system satisfies its constraints. Concrete examples include validation of response times, buffer sizes or throughput. In all cases results of the analysis methods or simulation/measurement can be used to determine the system timing behaviour to be validated against the

Synchronization in timing analysis is concerned with the time correlation of concurrent event chains within a common functional context. Two or more event chains are said to be synchronous, if the occurrences of the corresponding stimulus and/or response

A modern automobile typically features several sensors across its on-board network. These sensors can be used by many software functions. Some of them require data from different sensors simultaneously to calculate a more sophisticated correlation of

29 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

• Analysis of end-to-end delay

<span id="page-28-1"></span>**4.1.4 Use case 4: Validation of end-to-end timing**

events coincide in time with a certain predefined tolerance.

<span id="page-28-3"></span>**4.2.1 Use case 5: Sensor data fusion in multi-sensor systems**

Herefore the following use cases shall be regarded.

the end-to-end delay.

given set of timing constraints.

<span id="page-28-2"></span>**4.2 Synchronization**

sensor information.

Examples for functions that include sensor data fusion are ACC (adaptive cruise control, requiring radar and wheel data) or PDC (park distance control, requiring several

Timing analysis of this kind of functions can not only focus on isolated signal paths of each sensor for its own. The more interesting part is the synchronization of these paths involved in the function. Hence, the timing model must be capable of expressing *synchronicity constraints* for several event chains and offer the information needed for

Additional to the before mentioned use case regarding sensor data fusion, it must be possible to synchronize actuators as well. Modern control systems contain distributed intelligent actuators, whose synchronization is crucial in order to ensure simultaneous operation. One example for an application of this use case is the synchronous door opening function. General speaking, such use cases have the common behavior that the access to the actuators is triggered by the same stimulus event. If the access shall be synchronized, then a specification of such timing constraints must be possible.

A typical example is the synchronization of the hazard warning light. First of all, event chains are specified for each indicator light, modeling the timing flow between the change of the hazard warning light switch and the state change of the indicators (e.g. blinking). The stimulus events of the several event chains are correlated, namely the change of the switch. For the response events (namely the activation of the indicator lights) it must be possible to specify a synchronization constraint in order to restrict the

There are several scenarios for Gateway synchronization. The gateway could be synchronized with one or more FlexRay bus to reduce sending or reading delays of gateway tasks. It should also be possible to synchronize several gateway activities to opti-

The previous section has depicted general use cases, where an appropriate, timing augmented AUTOSAR meta model is an enabler for End-To-End timing analysis in different domains. In the following section regarding early prediction, we address now use cases where such an analysis framework can be used in order to enable *timing analysis during design phase*. Thus, an early prediction of the timing behavior can be done, resolving potential weak points in the design as soon as possible. The timing

30 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

occurrence of the response events, i.e. to force their synchronized activation.

<span id="page-29-1"></span>**4.2.3 Use case 7: Bus synchronization and Gateway**

mize the transmission time on the subsequent CAN.

<span id="page-29-2"></span>**4.3 Early prediction**

sensors of one type to gain an overall environment model).

<span id="page-29-0"></span>**4.2.2 Use case 6: Actuator synchronization**

their validation.

validation is made based on estimates or partly known timing information in system

Component integration is a manifolded problem. First of all, the component to be integrated must provide timing data to enable analysis (and simulation, respectively) whether the component would fit into the target system, as well as to determine the impact on the target system. So the target system imposes some timing constraints on the component to be integrated. On the other hand the component to be integrated imposes some timing constraints on the target system in order to operate properly.

The timing uncertainty in this use-case is rather limited compared to use-case hardware dimensioning. Timing properties and most of the constraints are well known in the system already. Also the timing properties (and possible constraints) of the components that should be integrated are known at least in certain parts or can be provided on a rough estimate. Nevertheless, the impact on timing for integration of the additional component could be analyzed and validated. Even if the new component is not yet implemented (so properties are based on completely guessed values) this use-case can avoid expensive software re-design or even hardware modifications (e.g. increased

The main reason for this use case is the fact that due to a wrong timing behaviour the integration of new software to existing systems can lead to unexpected phenomenons like priority inversion, deadlocks and so on. Therefore, a simple calculation of the established (let's say, *70 percent CPU usage*) and the new (*20 percent*, for example)

Hardware resources[1](#page-30-2) significantly influence the timing behavior of software. On the other hand hardware cost should be limited to the absolute minimum, since they dominate piece costs. Thus, for minimizing costs, it is straightforward to search in the

that barely fulfill the timing constraints. The basic questions which are of importance could be the clock-rate of an ECU, the bandwidth of a bus or the access speed for memory modules and so on. A basic requirement is that the influence of hardware configurations for timing properties are known (At least as guessed values). If this holds, timing behavior could be validated for certain hardware settings and the minimal

31 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

to allow software components to provide timing properties

software and their addition is not an acceptable consideration of timing behavior.

<span id="page-30-1"></span>**4.3.2 Use case 9: Support for hardware dimensioning**

cost solution could be chosen in early design phases.

<span id="page-30-3"></span>for this use case a fixed system topology is assumed

<span id="page-30-2"></span><sup>1</sup>e.g. computational power and bandwidth, but also access times for memory.

<span id="page-30-0"></span>**4.3.1 Use case 8: Modification impacts due to adding a component**

design or specification phases.

ECU-clock) in early design phases.

hardware design space[2](#page-30-3)

2

<span id="page-31-0"></span>**4.3.3 Use case 10: Topology decisions**

access to the system's characteristics.

4

for example.

The main goal of fixing a specific topology is the optimization of the whole system with respect to predefined quality criteria. These may include maximum latencies, minimum bus load and so on. The mentioned decisions are made on the base of a state the system is in. To determine this state, analyzable information is needed which provides

With respect to timing, one meaningful optimization criterion is a minimum age of sensor data at its processing. Consider a FlexRay based communication system with a length of the communication cycle of 10ms. If a sensor ECU providing data each 40ms, there may be good reasons to use cycle multiplexing, assigning a certain slot at each

th communication cycle to the sensor ECU. However, reaching the goal of minimum data age, additional information is needed. Thus, defining the actual FlexRay slot to be assigned to the sensor ECU (and multiplexed with other data or - even - ECUs) needs exact knowledge about the points in time when the sensor data can be written to the buffers of the FR communication controller. This slot should be as close as possible at the time the sensor is available in the HW buffers. This may include estimated jitter values and release offsets referred to a certain reference event (like the *FR cycle start*),

32 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

Please note that the lists in this chapter also include requirement items that have been removed from the specification in a later version. These requirement items do not

<span id="page-32-1"></span>**5.1 Change History of this document according to AUTOSAR Re-**

[\[RS\\_TIMEX\\_00013\]](#page-21-1) Specification of timing resources (formerly RS\_SWCT\_02050)

[\[RS\\_TIMEX\\_00015\]](#page-22-3) Timing requirements for SW-C (formerly RS\_SWCT\_03080)

[\[RS\\_TIMEX\\_00016\]](#page-18-3) Some elements of the Timing Extensions shall be blueprintable

[\[RS\\_TIMEX\\_00014\]](#page-22-2) Sequence of execution of runnable entities [\[RS\\_TIMEX\\_00015\]](#page-22-3) Timing-requirements of SW-Components

[\[RS\\_TIMEX\\_00018\]](#page-23-2) Predefined events for port interfaces at VFB level

[\[RS\\_TIMEX\\_00020\]](#page-23-3) Support for events indicating variable accesses

[\[RS\\_TIMEX\\_00017\]](#page-19-2) Synchronization constraint on events

[RS\_TIMEX\_00021] Age constraint on assembly connector

[\[RS\\_TIMEX\\_00019\]](#page-19-3) AUTOSAR Methodology support

<span id="page-32-3"></span>**5.1.2 Changed Requirements in R4.1.1**

<span id="page-32-4"></span>**5.1.3 Deleted Requirements in R4.1.1**

<span id="page-32-6"></span>**5.2.1 Added Requirements in R4.1.2**

**lease 4.1.2**

none

none

none

[\[RS\\_TIMEX\\_00014\]](#page-22-2) Sequence of execution of runnable entities (formerly RS\_SWCT\_03060)

**Table 5.1: Added Specification Items in 4.1.1**

<span id="page-32-5"></span>**5.2 Change History of this document according to AUTOSAR Re-**

33 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

[\[RS\\_TIMEX\\_00013\]](#page-21-1) Specification of timing resources for software-component description

<span id="page-32-0"></span>**5 Change History**

**lease 4.1.1**

**Number Heading**

appear as hyperlinks in the document.

<span id="page-32-2"></span>**5.1.1 Added Requirements in R4.1.1**

<span id="page-33-0"></span>**5.2.2 Changed Requirements in R4.1.2**

<span id="page-33-1"></span>**5.2.3 Deleted Requirements in R4.1.2**

<span id="page-33-3"></span>**5.3.1 Added Requirements in R4.1.3**

<span id="page-33-4"></span>**5.3.2 Changed Requirements in R4.1.3**

<span id="page-33-5"></span>**5.3.3 Deleted Requirements in R4.1.3**

<span id="page-33-7"></span>**5.4.1 Added Requirements in R4.2.1**

<span id="page-33-8"></span>**5.4.2 Changed Requirements in R4.2.1**

[\[RS\\_TIMEX\\_00009\]](#page-20-4)

[RS\_TIMEX\_00021] Age constraint on assembly connector. NOTE. Duplicate of

**Table 5.2: Removed Specification Items in 4.1.2**

<span id="page-33-2"></span>**5.3 Change History of this document according to AUTOSAR Re-**

<span id="page-33-6"></span>**5.4 Change History of this document according to AUTOSAR Re-**

34 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

**Number Heading**

**lease 4.1.3**

**lease 4.2.1**

none

none

none

none

none

none

<span id="page-34-0"></span>**5.4.3 Deleted Requirements in R4.2.1**

<span id="page-34-2"></span>**5.5.1 Added Requirements in R4.2.2**

<span id="page-34-3"></span>**5.5.2 Changed Requirements in R4.2.2**

<span id="page-34-4"></span>**5.5.3 Deleted Requirements in R4.2.2**

<span id="page-34-6"></span>**5.6.1 Added Requirements in R4.3.0**

<span id="page-34-7"></span>**5.6.2 Changed Requirements in R4.3.0**

<span id="page-34-8"></span>**5.6.3 Deleted Requirements in R4.3.0**

**lease 4.2.2**

**lease 4.3.0**

<span id="page-34-1"></span>**5.5 Change History of this document according to AUTOSAR Re-**

<span id="page-34-5"></span>**5.6 Change History of this document according to AUTOSAR Re-**

35 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

none

none

none

none

none

none

none

<span id="page-35-0"></span>**5.7 Change History of this document according to AUTOSAR Re-**

<span id="page-35-4"></span>**5.8 Change History of this document according to AUTOSAR Re-**

**Table 5.3: Added Specification Items in 4.4.0**

36 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

**lease 4.3.1**

**lease 4.4.0**

**Number Heading**

none

none

none

none

none

<span id="page-35-1"></span>**5.7.1 Added Requirements in R4.3.1**

<span id="page-35-2"></span>**5.7.2 Changed Requirements in R4.3.1**

<span id="page-35-3"></span>**5.7.3 Deleted Requirements in R4.3.1**

<span id="page-35-5"></span>**5.8.1 Added Requirements in R4.4.0**

<span id="page-35-6"></span>**5.8.2 Changed Requirements in R4.4.0**

<span id="page-35-7"></span>**5.8.3 Deleted Requirements in R4.4.0**

[\[RS\\_TIMEX\\_00022\]](#page-24-1) Support for Logical Execution Time [\[RS\\_TIMEX\\_00023\]](#page-25-2) Support for Specifying Synchronization

<span id="page-36-0"></span>**5.9 Change History of this document according to AUTOSAR Re-**

<span id="page-36-4"></span>**5.10 Change History of this document according to AUTOSAR Re-**

**Table 5.4: Added Specification Items in 20-11**

37 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

**lease R19-11**

none

none

none

none

none

<span id="page-36-1"></span>**5.9.1 Added Requirements in R19-11**

<span id="page-36-2"></span>**5.9.2 Changed Requirements in R19-11**

<span id="page-36-3"></span>**5.9.3 Deleted Requirements in R19-11**

<span id="page-36-5"></span>**5.10.1 Added Requirements in R20-11**

[\[RS\\_TIMEX\\_00025\]](#page-25-3) Support for Software Cluster

<span id="page-36-6"></span>**5.10.2 Changed Requirements in R20-11**

<span id="page-36-7"></span>**5.10.3 Deleted Requirements in R20-11**

[\[RS\\_TIMEX\\_00024\]](#page-26-2) Support for Service Oriented Communication

**lease R20-11**

**Number Heading**

<span id="page-37-0"></span>**5.11 Change History of this document according to AUTOSAR Re-**

<span id="page-37-4"></span>**5.12 Change History of this document according to AUTOSAR Re-**

**Table 5.5: Added Requirements in R22-11**

38 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

**lease R21-11**

none

none

none

none

none

<span id="page-37-1"></span>**5.11.1 Added Requirements in R21-11**

<span id="page-37-2"></span>**5.11.2 Changed Requirements in R21-11**

<span id="page-37-3"></span>**5.11.3 Deleted Requirements in R21-11**

<span id="page-37-5"></span>**5.12.1 Added Requirements in R22-11**

<span id="page-37-6"></span>**5.12.2 Changed Requirements in R22-11**

<span id="page-37-7"></span>**5.12.3 Deleted Requirements in R22-11**

[\[RS\\_TIMEX\\_00026\]](#page-20-3) Support for System Level Logical Execution Time

**lease R22-11**

**Number Heading**

<span id="page-38-0"></span>**5.13 Change History of this document according to AUTOSAR Re-**

39 of 39 Document ID 410: AUTOSAR\_FO\_RS\_TimingExtensions

**lease R23-11**

none

none

none

<span id="page-38-1"></span>**5.13.1 Added Requirements in R23-11**

<span id="page-38-2"></span>**5.13.2 Changed Requirements in R23-11**

<span id="page-38-3"></span>**5.13.3 Deleted Requirements in R23-11**