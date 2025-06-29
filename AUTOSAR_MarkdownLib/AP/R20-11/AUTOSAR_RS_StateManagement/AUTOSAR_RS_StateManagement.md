**Document Title** Requirements of State

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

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

**Document Identification No** 909

Management

**Document Change History**

1 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

• No content changes

• No content changes

Final to published

• Initial release

• Changed Document Status from

• Updated requirements due to reworked intended design

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-3-2) 4

[3 Requirements Specification](#page-4-0) 5

[4 Requirements Tracing](#page-8-0) 9

[5 References](#page-9-0) 10

[A History of Constraints and Specification Items](#page-9-1) 10

[to AUTOSAR Release R20-11](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11 [A.1.1 Added Traceables in R20-11](#page-10-1) . . . . . . . . . . . . . . . . . . 11 [A.1.2 Changed Traceables in R20-11](#page-10-2) . . . . . . . . . . . . . . . . . 11 [A.1.3 Deleted Traceables in R20-11](#page-10-3) . . . . . . . . . . . . . . . . . 11 [A.1.4 Added Constraints in R20-11](#page-10-4) . . . . . . . . . . . . . . . . . . 11 [A.1.5 Changed Constraints in R20-11](#page-10-5) . . . . . . . . . . . . . . . . 11 [A.1.6 Deleted Constraints in R20-11](#page-10-6) . . . . . . . . . . . . . . . . . 11

[to AUTOSAR Release R19-11](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12 [A.2.1 Added Traceables in 19-11](#page-11-1) . . . . . . . . . . . . . . . . . . . 12 [A.2.2 Changed Traceables in 19-11](#page-11-2) . . . . . . . . . . . . . . . . . . 12 [A.2.3 Deleted Traceables in 19-11](#page-11-3) . . . . . . . . . . . . . . . . . . 12 [A.2.4 Added Constraints in 19-11](#page-11-4) . . . . . . . . . . . . . . . . . . . 12 [A.2.5 Changed Constraints in 19-11](#page-11-5) . . . . . . . . . . . . . . . . . 12 [A.2.6 Deleted Constraints in 19-11](#page-11-6) . . . . . . . . . . . . . . . . . . 12

[to AUTOSAR Release R19-03](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [A.3.1 Added Traceables in 19-03](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [A.3.2 Changed Traceables in 19-03](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [A.3.3 Deleted Traceables in 19-03](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [A.3.4 Added Constraints in 19-03](#page-12-4) . . . . . . . . . . . . . . . . . . . 13 [A.3.5 Changed Constraints in 19-03](#page-12-5) . . . . . . . . . . . . . . . . . 13 [A.3.6 Deleted Constraints in 19-03](#page-12-6) . . . . . . . . . . . . . . . . . . 13

[A.1 Constraint and Specification Item History of this document according](#page-10-0)

[A.2 Constraint and Specification Item History of this document according](#page-11-0)

[A.3 Constraint and Specification Item History of this document according](#page-12-0)

3 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

[3.1 Functional Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [3.2 Functional Requirements](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [3.2.1 State Management](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . 5 [3.2.2 Support for Diagnostics](#page-6-0) . . . . . . . . . . . . . . . . . . . . . 7 [3.2.3 Virtualization support / Hierarchical State Management](#page-7-0) . . . 8 [3.2.4 Calibration and variant support](#page-7-1) . . . . . . . . . . . . . . . . . 8 [3.2.5 Dynamic communication paths](#page-7-2) . . . . . . . . . . . . . . . . . 8

[1.1 Document Conventions](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

<span id="page-3-0"></span>**1 Scope of Document**

plemented by the project itself.

([\[1\]](#page-9-2)).

Traceability ([\[1\]](#page-9-2)).

<span id="page-3-1"></span>**1.1 Document Conventions**

<span id="page-3-2"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

This document specifies requirements on [State Management](#page-3-3). [State Manage](#page-3-3)[ment](#page-3-3) implements interfaces of State Manager on the AUTOSAR Adaptive Platform, because [State Management](#page-3-3) is highly project specific and therefor to be im-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The glossary below includes acronyms and abbreviations relevant to the [State Man-](#page-3-3)

Process A process is a loaded instance of an [Executable](#page-4-4) to be executed

<span id="page-3-6"></span>Execution Management The element of the [AUTOSAR Adaptive Platform](#page-4-6) responsi-

<span id="page-3-3"></span>State Management The element defining modes of operation for [AUTOSAR Adap-](#page-4-6)

<span id="page-3-4"></span>Function Group A [Function Group](#page-3-4) is a set of coherent Modelled Pro-

<span id="page-3-5"></span>Function Group State The element of [State Management](#page-3-3) that characterizes the cur-

4 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

[Machine](#page-4-5) [Manifest](#page-4-9) [\[3\]](#page-9-4).

ble for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-4-6)

[tive Platform](#page-4-6). It allows flexible definition of functions which

cesses which need to be controlled consistently. Depending on the state of the [Function Group](#page-3-4), processes (related to the

Modelled Processes can belong to more than one [Function](#page-3-5)

"MachineState" is a [Function Group](#page-3-4) with a predefined name, which is mainly used to control [Machine](#page-4-5) lifecycle and processes of platform level [Applications](#page-4-8). Other [Function](#page-3-4) [Groups](#page-3-4) are sort of general purpose tools used (for example) to

rent status of a set of (functionally coherent) user-level [Appli](#page-4-8)[cations](#page-4-8). The set of [Function Groups](#page-3-4) and their [Function](#page-3-5) [Group States](#page-3-5) is machine specific and are configured in the

[tive Platform](#page-4-6) and [Adaptive Applications](#page-4-7).

Modelled Processes) are started or terminated.

control processes of user level [Applications](#page-4-8).

[Group State](#page-3-5) (but at exactly one [Function Group](#page-3-4)).

are active on the platform at any given time.

[agement](#page-3-3) module that are not included in the AUTOSAR glossary[\[2\]](#page-9-3).

on a [Machine](#page-4-5).

<span id="page-4-12"></span>Machine State The state of [Function Group](#page-3-4) "MachineState" with some

<span id="page-4-13"></span>Network Management A [Functional Cluster](#page-4-10) within the [Adaptive Platform](#page-4-11)

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-9-3) AUTOSAR Glossary or [\[3\]](#page-9-4) TPS Manifest Specification – they are repeated here for

**Table 2.2: Glossary-defined Technical Terms**

This chapter describes all requirements driving the work to define the [State Man-](#page-3-3)

This document specifies the requirements regarding the realization of the [State Man](#page-3-3)[agement](#page-3-3) on Adaptive Platform. Only the interfaces and abstract functionality will be

<span id="page-4-14"></span>**[RS\_SM\_00001]**{DRAFT} **[State Management](#page-3-3) shall coordinate and control mul-**

5 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

defined, because [State Management](#page-3-3) is highly project specific.

tracing purposes.

[agement](#page-3-3).

**Term Description**

<span id="page-4-11"></span><span id="page-4-0"></span>**3 Requirements Specification**

<span id="page-4-1"></span>**3.1 Functional Overview**

<span id="page-4-2"></span>**3.2 Functional Requirements**

<span id="page-4-3"></span>**3.2.1 State Management**

**tiple sets of [Applications](#page-4-8).** d

<span id="page-4-10"></span><span id="page-4-9"></span><span id="page-4-8"></span><span id="page-4-7"></span><span id="page-4-6"></span><span id="page-4-5"></span><span id="page-4-4"></span>Adaptive Application see [\[2\]](#page-9-3) AUTOSAR Glossary Application see [\[2\]](#page-9-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-9-3) AUTOSAR Glossary Executable see [\[2\]](#page-9-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-9-3) AUTOSAR Glossary Machine see [\[2\]](#page-9-3) AUTOSAR Glossary Manifest see [\[2\]](#page-9-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-9-3) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-9-3) AUTOSAR Glossary

predefined states (Startup/Shutdown/Restart).

[Services](#page-4-11). Part of Communication Management.

*Description:* [State Management](#page-3-3) shall allow to change the availability of [Applications](#page-4-8) based on internal decision and/or external requests.

<span id="page-5-0"></span>**[RS\_SM\_00004]**{DRAFT} **[State Management](#page-3-3) shall provide standardized inter-**

[State Management](#page-3-3) implementation shall be portable between different AUTOSAR Adaptive Platform compliant stacks. [State Management](#page-3-3) shall only depend on the standardized interfaces when it interacts with other [Functional Cluster](#page-4-10). Therefor [State Management](#page-3-3) shall provide

Support error reaction of "Platform Health Management", configure [Application](#page-4-8) availability based on "Diagnostic" and "Update and

[State Management](#page-3-3) shall support to implement one or more state machines. [State Management](#page-3-3) shall change its internal states in a project-specific manner based on requests from external inputs via its provided interfaces. [State Management](#page-3-3) may reflect the changes of its internal states based on

*Use Case:* Provide interface to influence [State Managements](#page-3-3) internal states.

design of a particular project.

interfaces over at least ara::com.

Configuration Management"

c*[\(RS\\_Main\\_00060,](#page-8-2) [RS\\_Main\\_01002,](#page-9-6) [RS\\_Main\\_01005\)](#page-9-7)*

<span id="page-5-1"></span>**[RS\_SM\_00005]**{DRAFT} **[State Management](#page-3-3) internal states.** d

internal states based on external inputs

*Description:* [State Management](#page-3-3) shall support to change [State Managements](#page-3-3) its

project-specific requirements via its provided interfaces.

5

6 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

[State Management](#page-3-3) shall coordinate and control one or multiple sets of [Applications](#page-4-8) ([Function Group State](#page-3-5)) and the platform ([Machine](#page-4-12) [State](#page-4-12)) itself so that the machine behaves as to fulfill the intended system

*Type:* draft

*Dependencies:* –

*Type:* draft

–

c*[\(RS\\_Main\\_00050,](#page-8-1) [RS\\_Main\\_00460\)](#page-9-5)*

*Rationale:*

*Supporting Material:*

**faces.** d

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Type:* draft

*Dependencies:* –

4

<span id="page-6-1"></span>**[RS\_SM\_00100]**{DRAFT} **[State Management](#page-3-3) shall support ECU reset** d

Diagnostic [Application](#page-4-8) [\[4\]](#page-9-8) shall support ECUReset according to ISO 14229-1 [\[5\]](#page-9-9). [State Management](#page-3-3) shall handle and coordinate the requests

<span id="page-6-2"></span>**[RS\_SM\_00101]**{DRAFT} **[State Management](#page-3-3) shall support diagnostic reset**

(Diagnostic) [Applications](#page-4-8) need to determine the cause of the last reset, e.g. to support UDS service ECUReset. The information on what triggered a reset is required so that as after a reset Diagnostics can determine whether it was a

planned (controlled, requested) reset or unplanned and have to react

7 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

*Description:* [State Management](#page-3-3) shall support the provision of the last reset cause to

[Functional Clusters](#page-4-10), e.g. Diagnostics.

*Description:* [State Management](#page-3-3) shall support to reset the ECU.

from Diagnostic [Application](#page-4-8).

*Use Case:* –

c*[\(RS\\_Main\\_00460\)](#page-9-5)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00260\)](#page-9-10)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00260\)](#page-9-10)*

*Rationale:*

*Supporting Material:*

**cause** d

*Rationale:*

*Supporting Material:*

–

<span id="page-6-0"></span>**3.2.2 Support for Diagnostics**

–

accordingly.

–

*Supporting Material:*

<span id="page-7-0"></span>**3.2.3 Virtualization support / Hierarchical State Management**

instances used in a hierarchically manner.

by instances with a higher priority

**[State Management](#page-3-3) instances.** d

*Type:* draft

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00511\)](#page-9-11)*

<span id="page-7-1"></span>**3.2.4 Calibration and variant support**

c*[\(RS\\_Main\\_00261,](#page-9-12) [RS\\_Main\\_00360\)](#page-9-13)*

<span id="page-7-2"></span>**3.2.5 Dynamic communication paths**

**based on calibration data.** d

*Type:* draft

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

**paths dynamically.** d

*Dependencies:*

<span id="page-7-5"></span>**[RS\_SM\_00200]**{DRAFT} **[State Management](#page-3-3) shall provide an interface between**

*Description:* [State Management](#page-3-3) shall provide an interface between [State Management](#page-3-3)

<span id="page-7-4"></span>**[RS\_SM\_00300]**{DRAFT} **[State Management](#page-3-3) shall support variant handling**

calibration data to enable only the wanted [Function Groups](#page-3-4).

<span id="page-7-3"></span>**[RS\_SM\_00400]**{DRAFT} **[State Management](#page-3-3) shall establish communication**

8 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

depending on read configuration data.

[State Management](#page-3-3) shall evaluate calibration data. [State Management](#page-3-3) should (or not) set [Function Groups](#page-3-4) to specified [Function Group State](#page-3-5)

For different car lines, countries or regions different [Function Groups](#page-3-4) will be allowed to be started. [State Management](#page-3-3) evaluates this information from

In a virtualized/hierarchical environment several instances of [State](#page-3-3)

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [State Management](#page-3-3) might be used and it should be possible to operate these instances in a hierarchically manner.

[Management](#page-3-3) will be active. Instances with lower priority have to be controlled

[State Management](#page-3-3) shall be able to evaluate which communication channels are needed by [Applications](#page-4-8) and therefor by their corresponding [Function](#page-3-4) [Group](#page-3-4). Opening and closing of these channels shall be done by requesting

communication with other ones. Therefore [State Management](#page-3-3) evaluates this

[Applications](#page-4-8) as part of a[Function Group](#page-3-4) will have a need to use

information from configuration and requests [Network Management](#page-4-13) to establish or shutdown the corresponding communication channel.

[State Management](#page-3-3) shall be able to evaluate which [Applications](#page-4-8) and therefor their corresponding [Function Group](#page-3-4) are needed by establishing communication channels. starting and stopping of [Applications](#page-4-8) shall be

[Applications](#page-4-8) as part of a [Function Group](#page-3-4) will have a need to use

The following table references the features specified in [\[6\]](#page-9-15) and links to the fulfillments

**Feature Description Satisfied by**

towards applications to implement concurrent

interface for communication between Applications

9 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

<span id="page-8-1"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-8-2"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

application internal control flows

communication with other ones. Therefore [State Management](#page-3-3) evaluates this information from configuration and requests [Execution Management](#page-3-6) to set a [Function Group](#page-3-4) (and therefor the related [Applications](#page-4-8)) to a dedicated

<span id="page-8-3"></span>**[RS\_SM\_00401]**{DRAFT} **[State Management](#page-3-3) shall control [Applications](#page-4-8) de-**

done on request from [Network Management](#page-4-13).

them from [Network Management](#page-4-13).

c*[\(RS\\_Main\\_00140,](#page-9-14) [RS\\_Main\\_01002,](#page-9-6) [RS\\_Main\\_01005\)](#page-9-7)*

**pending on dynamic communication paths .** d

state.

<span id="page-8-0"></span>**4 Requirements Tracing**

c*[\(RS\\_Main\\_00140,](#page-9-14) [RS\\_Main\\_01002,](#page-9-6) [RS\\_Main\\_01005\)](#page-9-7)*

*Type:* draft

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

of these.

*Type:* draft

AUTOSAR AP R20-11

[\[RS\\_SM\\_00001\]](#page-4-14)

[\[RS\\_SM\\_00004\]](#page-5-0)

<span id="page-9-14"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-9-10"></span>**[RS\_Main\_00260]** AUTOSAR shall provide diagnostics means during

<span id="page-9-5"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-9-7"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

System level

dynamically

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-9-0"></span>**5 References**

<span id="page-9-3"></span>[2] Glossary

<span id="page-9-2"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-9-8"></span>[4] Specification of Diagnostics

AUTOSAR\_SWS\_Diagnostics

<span id="page-9-4"></span>[3] Specification of Manifest

lease 2013-03) <http://www.iso.org>

<span id="page-9-15"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-9-6"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

communication mechanisms for applications

runtime, for production and services purposes

mode management on Application, ECU and

<span id="page-9-13"></span><span id="page-9-12"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration [\[RS\\_SM\\_00300\]](#page-7-4) **[RS\_Main\_00360]** AUTOSAR shall support variant management [\[RS\\_SM\\_00300\]](#page-7-4)

<span id="page-9-11"></span>**[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_SM\\_00200\]](#page-7-5)

<span id="page-9-9"></span>[5] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

<span id="page-9-1"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

10 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

AUTOSAR AP R20-11

[\[RS\\_SM\\_00400\]](#page-7-3) [\[RS\\_SM\\_00401\]](#page-8-3)

[\[RS\\_SM\\_00100\]](#page-6-1) [\[RS\\_SM\\_00101\]](#page-6-2)

[\[RS\\_SM\\_00001\]](#page-4-14) [\[RS\\_SM\\_00005\]](#page-5-1)

[\[RS\\_SM\\_00004\]](#page-5-0) [\[RS\\_SM\\_00400\]](#page-7-3) [\[RS\\_SM\\_00401\]](#page-8-3)

[\[RS\\_SM\\_00004\]](#page-5-0) [\[RS\\_SM\\_00400\]](#page-7-3) [\[RS\\_SM\\_00401\]](#page-8-3)

<span id="page-10-0"></span>**A.1 Constraint and Specification Item History of this document**

[State Management](#page-3-3) shall coordinate and control multiple sets of [Applica-](#page-4-8)

[State Management](#page-3-3) shall provide an interface between [State Manage-](#page-3-3)

[State Management](#page-3-3) shall support variant handling based on calibration

[State Management](#page-3-3) shall control [Applications](#page-4-8) depending on dynamic

**according to AUTOSAR Release R20-11**

[\[RS\\_SM\\_00004\]](#page-5-0) [State Management](#page-3-3) shall provide standardized interfaces.

[\[RS\\_SM\\_00101\]](#page-6-2) [State Management](#page-3-3) shall support diagnostic reset cause

[\[RS\\_SM\\_00400\]](#page-7-3) [State Management](#page-3-3) shall establish communication paths dynamically.

**Table A.1: Added Traceables in R20-11**

11 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

<span id="page-10-1"></span>**A.1.1 Added Traceables in R20-11**

[tions](#page-4-8).

data.

<span id="page-10-2"></span>**A.1.2 Changed Traceables in R20-11**

<span id="page-10-3"></span>**A.1.3 Deleted Traceables in R20-11**

<span id="page-10-4"></span>**A.1.4 Added Constraints in R20-11**

<span id="page-10-5"></span>**A.1.5 Changed Constraints in R20-11**

<span id="page-10-6"></span>**A.1.6 Deleted Constraints in R20-11**

[\[RS\\_SM\\_00005\]](#page-5-1) [State Management](#page-3-3) internal states.

[\[RS\\_SM\\_00100\]](#page-6-1) [State Management](#page-3-3) shall support ECU reset

communication paths .

[ment](#page-3-3) instances.

**Number Heading**

[\[RS\\_SM\\_00001\]](#page-4-14)

[\[RS\\_SM\\_00200\]](#page-7-5)

[\[RS\\_SM\\_00300\]](#page-7-4)

[\[RS\\_SM\\_00401\]](#page-8-3)

none

none

none

none

none

<span id="page-11-0"></span>**A.2 Constraint and Specification Item History of this document**

[State Management](#page-3-3) shall support variant handling based on calibration

**according to AUTOSAR Release R19-11**

[\[RS\\_SM\\_00004\]](#page-5-0) [State Management](#page-3-3) shall provide standardized interfaces.

[RS\_SM\_00500] [State Management](#page-3-3) shall support efficient resource usage.

[\[RS\\_SM\\_00400\]](#page-7-3) [State Management](#page-3-3) shall establish communication paths dynamically.

**Table A.2: Changed Traceables in 19-11**

**Table A.3: Deleted Traceables in 19-11**

12 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

<span id="page-11-1"></span>**A.2.1 Added Traceables in 19-11**

<span id="page-11-2"></span>**A.2.2 Changed Traceables in 19-11**

<span id="page-11-3"></span>**A.2.3 Deleted Traceables in 19-11**

<span id="page-11-4"></span>**A.2.4 Added Constraints in 19-11**

<span id="page-11-5"></span>**A.2.5 Changed Constraints in 19-11**

<span id="page-11-6"></span>**A.2.6 Deleted Constraints in 19-11**

**Number Heading**

data.

**Number Heading**

[\[RS\\_SM\\_00300\]](#page-7-4)

none

none

none

none

<span id="page-12-0"></span>**A.3 Constraint and Specification Item History of this document**

**Table A.4: Added Traceables in 19-03**

[\[RS\\_SM\\_00400\]](#page-7-3) [State Management](#page-3-3) shall establish communication paths dynamically.

**Table A.5: Changed Traceables in 19-03**

[RS\_SM\_00002] [State Management](#page-3-3) shall support Component State change requests.

**Table A.6: Deleted Traceables in 19-03**

13 of 13 Document ID 909: AUTOSAR\_RS\_StateManagement

[RS\_SM\_00201] [State Management](#page-3-3) shall provide the interface over ara::com.

[State Management](#page-3-3) shall control [Applications](#page-4-8) depending on dynamic

[State Management](#page-3-3) shall coordinate and control multiple sets of [Applica-](#page-4-8)

[State Management](#page-3-3) shall provide an interface between [State Manage-](#page-3-3)

**according to AUTOSAR Release R19-03**

communication paths .

[\[RS\\_SM\\_00005\]](#page-5-1) [State Management](#page-3-3) internal states.

[tions](#page-4-8).

[ment](#page-3-3) instances.

[\[RS\\_SM\\_00004\]](#page-5-0) [State Management](#page-3-3) shall provide standardized interfaces.

<span id="page-12-1"></span>**A.3.1 Added Traceables in 19-03**

<span id="page-12-2"></span>**A.3.2 Changed Traceables in 19-03**

<span id="page-12-3"></span>**A.3.3 Deleted Traceables in 19-03**

<span id="page-12-4"></span>**A.3.4 Added Constraints in 19-03**

<span id="page-12-5"></span>**A.3.5 Changed Constraints in 19-03**

<span id="page-12-6"></span>**A.3.6 Deleted Constraints in 19-03**

**Number Heading**

**Number Heading**

**Number Heading**

[\[RS\\_SM\\_00401\]](#page-8-3)

[\[RS\\_SM\\_00001\]](#page-4-14)

[\[RS\\_SM\\_00200\]](#page-7-5)

none

none

none