• Requirements from RS-Safety

• Changed Document Status from

• Updated requirements due to reworked intended design

considered

• No content changes

• No content changes

Final to published

• Initial release

**Document Title** Requirements of State

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 909

Management

**Document Change History**

1 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-4-2) 5

[3 Requirements Specification](#page-5-0) 6

[4 Requirements Tracing](#page-9-0) 10

[5 References](#page-10-0) 11

[A History of Constraints and Specification Items](#page-10-1) 11

[to AUTOSAR Release R21-11](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12 [A.1.1 Added Traceables in R21-11](#page-11-1) . . . . . . . . . . . . . . . . . . 12 [A.1.2 Changed Traceables in R21-11](#page-11-2) . . . . . . . . . . . . . . . . . 12 [A.1.3 Deleted Traceables in R21-11](#page-11-3) . . . . . . . . . . . . . . . . . 12 [A.1.4 Added Constraints in R21-11](#page-11-4) . . . . . . . . . . . . . . . . . . 12 [A.1.5 Changed Constraints in R21-11](#page-11-5) . . . . . . . . . . . . . . . . 12 [A.1.6 Deleted Constraints in R21-11](#page-12-0) . . . . . . . . . . . . . . . . . 13

[to AUTOSAR Release R20-11](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13 [A.2.1 Added Traceables in R20-11](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [A.2.2 Changed Traceables in R20-11](#page-12-3) . . . . . . . . . . . . . . . . . 13 [A.2.3 Deleted Traceables in R20-11](#page-12-4) . . . . . . . . . . . . . . . . . 13 [A.2.4 Added Constraints in R20-11](#page-12-5) . . . . . . . . . . . . . . . . . . 13 [A.2.5 Changed Constraints in R20-11](#page-13-0) . . . . . . . . . . . . . . . . 14 [A.2.6 Deleted Constraints in R20-11](#page-13-1) . . . . . . . . . . . . . . . . . 14

[to AUTOSAR Release R19-11](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [A.3.1 Added Traceables in 19-11](#page-13-3) . . . . . . . . . . . . . . . . . . . 14 [A.3.2 Changed Traceables in 19-11](#page-13-4) . . . . . . . . . . . . . . . . . . 14 [A.3.3 Deleted Traceables in 19-11](#page-13-5) . . . . . . . . . . . . . . . . . . 14 [A.3.4 Added Constraints in 19-11](#page-13-6) . . . . . . . . . . . . . . . . . . . 14 [A.3.5 Changed Constraints in 19-11](#page-13-7) . . . . . . . . . . . . . . . . . 14 [A.3.6 Deleted Constraints in 19-11](#page-14-0) . . . . . . . . . . . . . . . . . . 15

[A.1 Constraint and Specification Item History of this document according](#page-11-0)

[A.2 Constraint and Specification Item History of this document according](#page-12-1)

[A.3 Constraint and Specification Item History of this document according](#page-13-2)

3 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

[3.1 Functional Overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2 Functional Requirements](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2.1 State Management](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2.2 Support for Diagnostics](#page-7-0) . . . . . . . . . . . . . . . . . . . . . 8 [3.2.3 Virtualization support / Hierarchical State Management](#page-7-1) . . . 8 [3.2.4 Calibration and variant support](#page-8-0) . . . . . . . . . . . . . . . . . 9 [3.2.5 Dynamic communication paths](#page-8-1) . . . . . . . . . . . . . . . . . 9

[1.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

[A.4 Constraint and Specification Item History of this document according](#page-14-1)

4 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

[to AUTOSAR Release R19-03](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . 15 [A.4.1 Added Traceables in 19-03](#page-14-2) . . . . . . . . . . . . . . . . . . . 15 [A.4.2 Changed Traceables in 19-03](#page-14-3) . . . . . . . . . . . . . . . . . . 15 [A.4.3 Deleted Traceables in 19-03](#page-14-4) . . . . . . . . . . . . . . . . . . 15 [A.4.4 Added Constraints in 19-03](#page-14-5) . . . . . . . . . . . . . . . . . . . 15 [A.4.5 Changed Constraints in 19-03](#page-15-0) . . . . . . . . . . . . . . . . . 16 [A.4.6 Deleted Constraints in 19-03](#page-15-1) . . . . . . . . . . . . . . . . . . 16

<span id="page-4-0"></span>**1 Scope of Document**

plemented by the project itself.

([\[1\]](#page-10-2)).

Traceability ([\[1\]](#page-10-2)).

<span id="page-4-1"></span>**1.1 Document Conventions**

<span id="page-4-2"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

This document specifies requirements on [State Management](#page-4-3). [State Manage](#page-4-3)[ment](#page-4-3) implements interfaces of State Manager on the AUTOSAR Adaptive Platform, because [State Management](#page-4-3) is highly project specific and therefor to be im-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The glossary below includes acronyms and abbreviations relevant to the [State Man-](#page-4-3)

Process A process is a loaded instance of an [Executable](#page-5-2) to be executed

<span id="page-4-6"></span>Execution Management The element of the [AUTOSAR Adaptive Platform](#page-5-4) responsi-

<span id="page-4-3"></span>State Management The element defining modes of operation for [AUTOSAR Adap-](#page-5-4)

<span id="page-4-4"></span>Function Group A [Function Group](#page-4-4) is a set of coherent Modelled Pro-

<span id="page-4-5"></span>Function Group State The element of [State Management](#page-4-3) that characterizes the cur-

5 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

[Machine](#page-5-3) [Manifest](#page-5-7) [\[3\]](#page-10-4).

ble for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-5-4)

[tive Platform](#page-5-4). It allows flexible definition of functions which

cesses which need to be controlled consistently. Depending on the state of the [Function Group](#page-4-4), processes (related to the

Modelled Processes can belong to more than one [Function](#page-4-5)

"MachineState" is a [Function Group](#page-4-4) with a predefined name, which is mainly used to control [Machine](#page-5-3) lifecycle and processes of platform level [Applications](#page-5-6). Other [Function](#page-4-4) [Groups](#page-4-4) are sort of general purpose tools used (for example) to

rent status of a set of (functionally coherent) user-level [Appli](#page-5-6)[cations](#page-5-6). The set of [Function Groups](#page-4-4) and their [Function](#page-4-5) [Group States](#page-4-5) is machine specific and are configured in the

[tive Platform](#page-5-4) and [Adaptive Applications](#page-5-5).

Modelled Processes) are started or terminated.

control processes of user level [Applications](#page-5-6).

[Group State](#page-4-5) (but at exactly one [Function Group](#page-4-4)).

are active on the platform at any given time.

[agement](#page-4-3) module that are not included in the AUTOSAR glossary[\[2\]](#page-10-3).

on a [Machine](#page-5-3).

<span id="page-5-10"></span>Machine State The state of [Function Group](#page-4-4) "MachineState" with some

<span id="page-5-11"></span>Network Management A [Functional Cluster](#page-5-8) within the [Adaptive Platform](#page-5-9)

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-10-3) AUTOSAR Glossary or [\[3\]](#page-10-4) TPS Manifest Specification – they are repeated here for

**Table 2.2: Glossary-defined Technical Terms**

This chapter describes all requirements driving the work to define the [State Man-](#page-4-3)

This document specifies the requirements regarding the realization of the [State Man](#page-4-3)[agement](#page-4-3) on Adaptive Platform. Only the interfaces and abstract functionality will be

EM, PHM and SM are the main safety relevant functional clusters of the AUTOSAR Adaptive Platform. Consequently, their development may require certain processes to be followed - as recommended in ISO26262 and, for instance, RS\_SAF\_21301 [\[4\]](#page-10-5). A safety argumentation for the AUTOSAR Adaptive Platform, describing functional safety measures and use-cases is provided through Explanation of Safety Overview [\[5\]](#page-10-6).

6 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

defined, because [State Management](#page-4-3) is highly project specific.

tracing purposes.

[agement](#page-4-3).

**Term Description**

<span id="page-5-9"></span><span id="page-5-0"></span>**3 Requirements Specification**

<span id="page-5-1"></span>**3.1 Functional Overview**

<span id="page-5-8"></span><span id="page-5-7"></span><span id="page-5-6"></span><span id="page-5-5"></span><span id="page-5-4"></span><span id="page-5-3"></span><span id="page-5-2"></span>Adaptive Application see [\[2\]](#page-10-3) AUTOSAR Glossary Application see [\[2\]](#page-10-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-10-3) AUTOSAR Glossary Executable see [\[2\]](#page-10-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-10-3) AUTOSAR Glossary Machine see [\[2\]](#page-10-3) AUTOSAR Glossary Manifest see [\[2\]](#page-10-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-10-3) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-10-3) AUTOSAR Glossary

predefined states (Startup/Shutdown/Restart).

[Services](#page-5-9). Part of Communication Management.

<span id="page-6-0"></span>**3.2 Functional Requirements**

<span id="page-6-2"></span>**[RS\_SM\_00001]**{DRAFT} **[State Management](#page-4-3) shall coordinate and control mul-**

*Description:* [State Management](#page-4-3) shall allow to change the availability of [Applications](#page-5-6) based on internal decision and/or external requests.

<span id="page-6-3"></span>**[RS\_SM\_00004]**{DRAFT} **[State Management](#page-4-3) shall provide standardized inter-**

[State Management](#page-4-3) implementation shall be portable between different AUTOSAR Adaptive Platform compliant stacks. [State Management](#page-4-3) shall only depend on the standardized interfaces when it interacts with other [Functional Cluster](#page-5-8). Therefor [State Management](#page-4-3) shall provide

Support error reaction of "Platform Health Management", configure [Application](#page-5-6) availability based on "Diagnostic" and "Update and

[State Management](#page-4-3) shall support to implement one or more state machines. [State Management](#page-4-3) shall change its internal states in a project-specific manner based on requests from external inputs via its provided interfaces. [State Management](#page-4-3) may reflect the changes of its internal states based on

*Use Case:* Provide interface to influence [State Managements](#page-4-3) internal states.

design of a particular project.

interfaces over at least ara::com.

Configuration Management"

c*[\(RS\\_Main\\_00060,](#page-9-2) [RS\\_Main\\_01002,](#page-10-8) [RS\\_Main\\_01005\)](#page-10-9)*

<span id="page-6-4"></span>**[RS\_SM\_00005]**{DRAFT} **[State Management](#page-4-3) internal states.** d

internal states based on external inputs

*Description:* [State Management](#page-4-3) shall support to change [State Managements](#page-4-3) its

project-specific requirements via its provided interfaces. 5

7 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

[State Management](#page-4-3) shall coordinate and control one or multiple sets of [Applications](#page-5-6) ([Function Group State](#page-4-5)) and the platform ([Machine](#page-5-10) [State](#page-5-10)) itself so that the machine behaves as to fulfill the intended system

<span id="page-6-1"></span>**3.2.1 State Management**

*Rationale:*

*Supporting Material:*

**faces.** d

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

**tiple sets of [Applications](#page-5-6).** d

–

c*[\(RS\\_Main\\_00050,](#page-9-1) [RS\\_Main\\_00460\)](#page-10-7)*

4

<span id="page-7-2"></span>**[RS\_SM\_00100]**{DRAFT} **[State Management](#page-4-3) shall support ECU reset** d

Diagnostic [Application](#page-5-6) [\[6\]](#page-10-10) shall support ECUReset according to ISO 14229-1 [\[7\]](#page-10-11). [State Management](#page-4-3) shall handle and coordinate the requests

<span id="page-7-3"></span>**[RS\_SM\_00101]**{DRAFT} **[State Management](#page-4-3) shall support diagnostic reset**

(Diagnostic) [Applications](#page-5-6) need to determine the cause of the last reset, e.g. to support UDS service ECUReset. The information on what triggered a reset is required so that as after a reset Diagnostics can determine whether it was a

planned (controlled, requested) reset or unplanned and have to react

<span id="page-7-4"></span>**[RS\_SM\_00200]**{DRAFT} **[State Management](#page-4-3) shall provide an interface between**

8 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

*Description:* [State Management](#page-4-3) shall support the provision of the last reset cause to

[Functional Clusters](#page-5-8), e.g. Diagnostics.

<span id="page-7-1"></span>**3.2.3 Virtualization support / Hierarchical State Management**

*Description:* [State Management](#page-4-3) shall support to reset the ECU.

from Diagnostic [Application](#page-5-6).

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00460\)](#page-10-7)*

–

<span id="page-7-0"></span>**3.2.2 Support for Diagnostics**

–

accordingly.

–

**[State Management](#page-4-3) instances.** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**cause** d

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00260\)](#page-9-3)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00260\)](#page-9-3)*

*Description:* [State Management](#page-4-3) shall provide an interface between [State Management](#page-4-3)

<span id="page-8-3"></span>**[RS\_SM\_00300]**{DRAFT} **[State Management](#page-4-3) shall support variant handling**

calibration data to enable only the wanted [Function Groups](#page-4-4).

<span id="page-8-2"></span>**[RS\_SM\_00400]**{DRAFT} **[State Management](#page-4-3) shall establish communication**

5

9 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

depending on read configuration data.

them from [Network Management](#page-5-11).

[State Management](#page-4-3) shall evaluate calibration data. [State Management](#page-4-3) should (or not) set [Function Groups](#page-4-4) to specified [Function Group State](#page-4-5)

For different car lines, countries or regions different [Function Groups](#page-4-4) will be allowed to be started. [State Management](#page-4-3) evaluates this information from

[State Management](#page-4-3) shall be able to evaluate which communication channels are needed by [Applications](#page-5-6) and therefor by their corresponding [Function](#page-4-4) [Group](#page-4-4). Opening and closing of these channels shall be done by requesting

In a virtualized/hierarchical environment several instances of [State](#page-4-3)

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [State Management](#page-4-3) might be used and it should be possible to operate these instances in a hierarchically manner.

[Management](#page-4-3) will be active. Instances with lower priority have to be controlled

instances used in a hierarchically manner.

by instances with a higher priority

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

**paths dynamically.** d

*Description:*

c*[\(RS\\_Main\\_00511\)](#page-10-12)*

<span id="page-8-0"></span>**3.2.4 Calibration and variant support**

c*[\(RS\\_Main\\_00261,](#page-9-4) [RS\\_Main\\_00360\)](#page-9-5)*

<span id="page-8-1"></span>**3.2.5 Dynamic communication paths**

**based on calibration data.** d

*Dependencies:*

4

<span id="page-9-7"></span>**[RS\_SM\_00401]**{DRAFT} **[State Management](#page-4-3) shall control [Applications](#page-5-6) de-**

The following table references the features specified in [\[8\]](#page-10-13) and links to the fulfillments

**Feature Description Satisfied by**

towards applications to implement concurrent

communication mechanisms for applications

<span id="page-9-2"></span>**[RS\_Main\_00060]** Standardized Application Communication Interface [\[RS\\_SM\\_00004\]](#page-6-3)

<span id="page-9-3"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_SM\\_00100\]](#page-7-2)

<span id="page-9-5"></span><span id="page-9-4"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration [\[RS\\_SM\\_00300\]](#page-8-3) **[RS\_Main\_00360]** Variant Management Support [\[RS\\_SM\\_00300\]](#page-8-3)

10 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

<span id="page-9-1"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-9-6"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

application internal control flows

done on request from [Network Management](#page-5-11).

c*[\(RS\\_Main\\_00140,](#page-9-6) [RS\\_Main\\_01002,](#page-10-8) [RS\\_Main\\_01005\)](#page-10-9)*

c*[\(RS\\_Main\\_00140,](#page-9-6) [RS\\_Main\\_01002,](#page-10-8) [RS\\_Main\\_01005\)](#page-10-9)*

**pending on dynamic communication paths .** d

state.

<span id="page-9-0"></span>**4 Requirements Tracing**

[Applications](#page-5-6) as part of a[Function Group](#page-4-4) will have a need to use

information from configuration and requests [Network Management](#page-5-11) to establish or shutdown the corresponding communication channel.

[State Management](#page-4-3) shall be able to evaluate which [Applications](#page-5-6) and therefor their corresponding [Function Group](#page-4-4) are needed by establishing communication channels. starting and stopping of [Applications](#page-5-6) shall be

[Applications](#page-5-6) as part of a [Function Group](#page-4-4) will have a need to use

communication with other ones. Therefore [State Management](#page-4-3) evaluates this information from configuration and requests [Execution Management](#page-4-6) to set a [Function Group](#page-4-4) (and therefor the related [Applications](#page-5-6)) to a dedicated

communication with other ones. Therefore [State Management](#page-4-3) evaluates this

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

of these.

AUTOSAR AP R21-11

[\[RS\\_SM\\_00001\]](#page-6-2)

[\[RS\\_SM\\_00400\]](#page-8-2) [\[RS\\_SM\\_00401\]](#page-9-7)

[\[RS\\_SM\\_00101\]](#page-7-3)

<span id="page-10-7"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-10-9"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

System level

dynamically

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-0"></span>**5 References**

<span id="page-10-3"></span>[2] Glossary

Platform

<span id="page-10-2"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-10-4"></span>[3] Specification of Manifest

AUTOSAR\_RS\_Safety

<span id="page-10-10"></span>[6] Specification of Diagnostics

lease 2013-03) <http://www.iso.org>

<span id="page-10-13"></span>[8] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-10-6"></span>[5] Explanation of Safety Overview

AUTOSAR\_SWS\_Diagnostics

AUTOSAR\_EXP\_SafetyOverview

<span id="page-10-8"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

mode management on Application, ECU and

<span id="page-10-12"></span>**[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_SM\\_00200\]](#page-7-4)

<span id="page-10-5"></span>[4] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

<span id="page-10-11"></span>[7] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

<span id="page-10-1"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

11 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

AUTOSAR AP R21-11

[\[RS\\_SM\\_00001\]](#page-6-2) [\[RS\\_SM\\_00005\]](#page-6-4)

[\[RS\\_SM\\_00004\]](#page-6-3) [\[RS\\_SM\\_00400\]](#page-8-2) [\[RS\\_SM\\_00401\]](#page-9-7)

[\[RS\\_SM\\_00004\]](#page-6-3) [\[RS\\_SM\\_00400\]](#page-8-2) [\[RS\\_SM\\_00401\]](#page-9-7)

<span id="page-11-0"></span>**A.1 Constraint and Specification Item History of this document**

[State Management](#page-4-3) shall coordinate and control multiple sets of

[State Management](#page-4-3) shall provide an interface between [State](#page-4-3)

[State Management](#page-4-3) shall support variant handling based on calibration

[State Management](#page-4-3) shall control [Applications](#page-5-6) depending on dynamic

**according to AUTOSAR Release R21-11**

[Applications](#page-5-6).

[\[RS\\_SM\\_00100\]](#page-7-2) [State Management](#page-4-3) shall support ECU reset

[Management](#page-4-3) instances.

communication paths .

[\[RS\\_SM\\_00005\]](#page-6-4) [State Management](#page-4-3) internal states.

data.

<span id="page-11-2"></span>**A.1.2 Changed Traceables in R21-11**

<span id="page-11-3"></span>**A.1.3 Deleted Traceables in R21-11**

<span id="page-11-4"></span>**A.1.4 Added Constraints in R21-11**

<span id="page-11-5"></span>**A.1.5 Changed Constraints in R21-11**

[\[RS\\_SM\\_00004\]](#page-6-3) [State Management](#page-4-3) shall provide standardized interfaces.

[\[RS\\_SM\\_00101\]](#page-7-3) [State Management](#page-4-3) shall support diagnostic reset cause

[\[RS\\_SM\\_00400\]](#page-8-2) [State Management](#page-4-3) shall establish communication paths dynamically.

**Table A.1: Added Traceables in R21-11**

12 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

<span id="page-11-1"></span>**A.1.1 Added Traceables in R21-11**

**Number Heading**

[\[RS\\_SM\\_00001\]](#page-6-2)

[\[RS\\_SM\\_00200\]](#page-7-4)

[\[RS\\_SM\\_00300\]](#page-8-3)

[\[RS\\_SM\\_00401\]](#page-9-7)

none

none

none

none

<span id="page-12-0"></span>**A.1.6 Deleted Constraints in R21-11**

<span id="page-12-2"></span>**A.2.1 Added Traceables in R20-11**

[tions](#page-5-6).

data.

<span id="page-12-3"></span>**A.2.2 Changed Traceables in R20-11**

<span id="page-12-4"></span>**A.2.3 Deleted Traceables in R20-11**

<span id="page-12-5"></span>**A.2.4 Added Constraints in R20-11**

[\[RS\\_SM\\_00005\]](#page-6-4) [State Management](#page-4-3) internal states.

[\[RS\\_SM\\_00100\]](#page-7-2) [State Management](#page-4-3) shall support ECU reset

communication paths .

[ment](#page-4-3) instances.

**Number Heading**

[\[RS\\_SM\\_00001\]](#page-6-2)

[\[RS\\_SM\\_00200\]](#page-7-4)

[\[RS\\_SM\\_00300\]](#page-8-3)

[\[RS\\_SM\\_00401\]](#page-9-7)

none

none

none

<span id="page-12-1"></span>**A.2 Constraint and Specification Item History of this document**

[State Management](#page-4-3) shall coordinate and control multiple sets of [Applica-](#page-5-6)

[State Management](#page-4-3) shall provide an interface between [State Manage-](#page-4-3)

[State Management](#page-4-3) shall support variant handling based on calibration

[State Management](#page-4-3) shall control [Applications](#page-5-6) depending on dynamic

**according to AUTOSAR Release R20-11**

[\[RS\\_SM\\_00004\]](#page-6-3) [State Management](#page-4-3) shall provide standardized interfaces.

[\[RS\\_SM\\_00101\]](#page-7-3) [State Management](#page-4-3) shall support diagnostic reset cause

[\[RS\\_SM\\_00400\]](#page-8-2) [State Management](#page-4-3) shall establish communication paths dynamically.

**Table A.2: Added Traceables in R20-11**

13 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

none

<span id="page-13-0"></span>**A.2.5 Changed Constraints in R20-11**

<span id="page-13-1"></span>**A.2.6 Deleted Constraints in R20-11**

<span id="page-13-3"></span>**A.3.1 Added Traceables in 19-11**

<span id="page-13-4"></span>**A.3.2 Changed Traceables in 19-11**

<span id="page-13-5"></span>**A.3.3 Deleted Traceables in 19-11**

<span id="page-13-6"></span>**A.3.4 Added Constraints in 19-11**

<span id="page-13-7"></span>**A.3.5 Changed Constraints in 19-11**

**Number Heading**

data.

**Number Heading**

[\[RS\\_SM\\_00300\]](#page-8-3)

<span id="page-13-2"></span>**A.3 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R19-11**

[\[RS\\_SM\\_00004\]](#page-6-3) [State Management](#page-4-3) shall provide standardized interfaces.

[RS\_SM\_00500] [State Management](#page-4-3) shall support efficient resource usage.

[\[RS\\_SM\\_00400\]](#page-8-2) [State Management](#page-4-3) shall establish communication paths dynamically.

**Table A.3: Changed Traceables in 19-11**

**Table A.4: Deleted Traceables in 19-11**

14 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

[State Management](#page-4-3) shall support variant handling based on calibration

none

none

none

none

none

<span id="page-14-0"></span>**A.3.6 Deleted Constraints in 19-11**

<span id="page-14-2"></span>**A.4.1 Added Traceables in 19-03**

<span id="page-14-3"></span>**A.4.2 Changed Traceables in 19-03**

<span id="page-14-4"></span>**A.4.3 Deleted Traceables in 19-03**

<span id="page-14-5"></span>**A.4.4 Added Constraints in 19-03**

**Number Heading**

**Number Heading**

**Number Heading**

[\[RS\\_SM\\_00401\]](#page-9-7)

[\[RS\\_SM\\_00001\]](#page-6-2)

[\[RS\\_SM\\_00200\]](#page-7-4)

none

<span id="page-14-1"></span>**A.4 Constraint and Specification Item History of this document**

**Table A.5: Added Traceables in 19-03**

[\[RS\\_SM\\_00400\]](#page-8-2) [State Management](#page-4-3) shall establish communication paths dynamically.

**Table A.6: Changed Traceables in 19-03**

[RS\_SM\_00002] [State Management](#page-4-3) shall support Component State change requests.

**Table A.7: Deleted Traceables in 19-03**

15 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

[RS\_SM\_00201] [State Management](#page-4-3) shall provide the interface over ara::com.

[State Management](#page-4-3) shall control [Applications](#page-5-6) depending on dynamic

[State Management](#page-4-3) shall coordinate and control multiple sets of [Applica-](#page-5-6)

[State Management](#page-4-3) shall provide an interface between [State Manage-](#page-4-3)

**according to AUTOSAR Release R19-03**

[\[RS\\_SM\\_00005\]](#page-6-4) [State Management](#page-4-3) internal states.

[tions](#page-5-6).

[ment](#page-4-3) instances.

communication paths .

[\[RS\\_SM\\_00004\]](#page-6-3) [State Management](#page-4-3) shall provide standardized interfaces.

none

<span id="page-15-0"></span>**A.4.5 Changed Constraints in 19-03**

<span id="page-15-1"></span>**A.4.6 Deleted Constraints in 19-03**

16 of 16 Document ID 909: AUTOSAR\_RS\_StateManagement

none

none