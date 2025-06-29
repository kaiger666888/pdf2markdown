**Document Title** Explanation of Safety Overview

**Document Change History**

• moved functional and technical

• correction of typos and layout • updated abbreviation table

AUTOSAR Adaptive Platform

• Changed Document Status from

• restructuring of document inspired by

• add functional safety requirements

• editorial changes

• No content changes • editorial changes

Final to published

• No content changes • minor layout changes

• rework chapters 1-5

ISO 26262

• Initial release

table

1 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

safety requirements to RS\_Safety

• update of identified safety artifacts in

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 895

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-9-0) 10

[2 Assumption of Use and Objectives of the AUTOSAR Adaptive Platform](#page-12-1) 13

[3 System Description](#page-15-2) 16

[3.1 Element Under Investigation](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.2 Assumed System Context](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.1 Vehicle Context](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.2 ECU Context](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2.3 Microprocessor Context](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [3.2.4 Hardware Accelerator](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [3.2.5 Software Context](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.2.5.1 Dynamic Memory Allocation](#page-20-1) . . . . . . . . . . . . . . 21

[3.3 General Hardware and Software Fault Considerations](#page-20-2) . . . . . . . . . 21 [3.3.1 Potential Hardware Faults and Safety Measures](#page-20-3) . . . . . . . 21 [3.3.2 Potential Software Faults and Safety Measures](#page-21-0) . . . . . . . . 22 [3.4 AUTOSAR Adaptive Platform Architecture Overview](#page-23-0) . . . . . . . . . . 24 [3.4.1 AUTOSAR Adaptive Platform Features](#page-23-1) . . . . . . . . . . . . 24 [3.4.2 AUTOSAR Adaptive Platform Architecture](#page-23-2) . . . . . . . . . . . 24 [3.4.3 AUTOSAR Adaptive Platform Functional Cluster](#page-24-0) . . . . . . . 25

[4 Hazard Analysis](#page-25-0) 26

[5 Safety Goals](#page-26-1) 27

[6 Functional Safety Concept](#page-27-1) 28

3 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

[4.1 Introduction](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.2 Top level failures and malfunctions](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27

[5.1 Top Level Safety Requirements](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . 27 [5.2 Potential Product Safety Rating or Metrics](#page-27-0) . . . . . . . . . . . . . . . . 28

[6.1 Derived AUTOSAR Adaptive Platform Functional Safety Requirements](#page-27-2) 28 [6.1.1 Safe Execution](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.1.2 Safe Communication](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [6.1.3 Safe Storage](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.1.4 Safe Configuration and Update](#page-29-0) . . . . . . . . . . . . . . . . . 30

[2.1 Assumption of Use](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2 Design Objectives](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.3 Scenarios](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.3.1 Example Scenario: HAD](#page-14-1) . . . . . . . . . . . . . . . . . . . . 15 [2.3.2 Example Scenario: Instrument Cluster](#page-15-0) . . . . . . . . . . . . . 16 [2.4 Top Level Feature Requests or Use Cases](#page-15-1) . . . . . . . . . . . . . . . . 16

[1.1 Purpose](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Scope](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.3 Intended audience](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Table of Contents**

[6.2 Safety Artifacts of the AUTOSAR Adaptive Platform](#page-29-1) . . . . . . . . . . . 30 [6.2.1 Ensure correct computation, execution and execution order](#page-30-0)

[6.2.2 AUTOSAR shall ensure correct configuration during the en-](#page-30-1)

[6.2.3 AUTOSAR shall ensure correct update and upgrade of multi-](#page-30-2)

[6.2.4 AUTOSAR shall ensure correct exchange \(transmission and](#page-30-3)

[6.2.5 AUTOSAR shall detect faults and failures while processing](#page-31-0)

[A Abbreviations](#page-32-0) 33

[B Glossary](#page-33-0) 34

4 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

[of multiple applications with mixed criticality](#page-30-0) . . . . . . . . . . 31

[tire life cycle of the platform](#page-30-1) . . . . . . . . . . . . . . . . . . . 31

[ple platform and non-platform applications with mixed criticality](#page-30-2) 31

[reception\) of information](#page-30-3) . . . . . . . . . . . . . . . . . . . . 31

[data, communicating with other systems or system elements](#page-31-0) 32

**References**

<span id="page-4-2"></span>[3] Glossary

<http://www.iso.org>

<span id="page-4-3"></span>[4] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-4-5"></span>[6] AUTOSAR Introduction

<span id="page-4-1"></span>[2] Utilization of Crypto Services

AUTOSAR\_TR\_Glossary

<span id="page-4-4"></span>[5] Layered Software Architecture

<span id="page-4-0"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

[https://www.autosar.org/fileadmin/ABOUT/AUTOSAR\\_Introduction.pdf](https://www.autosar.org/fileadmin/ABOUT/AUTOSAR_Introduction.pdf)

<span id="page-4-9"></span>[10] Design guidelines for using parallel processing technologies on Adaptive Platform

<span id="page-4-11"></span>[12] IEEE Standard for Information Technology- Standardized Application Environment

5 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

AUTOSAR\_EXP\_UtilizationOfCryptoServices

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-4-6"></span>[7] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-4-8"></span>[9] Specification of Execution Management

<span id="page-4-7"></span>[8] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

AUTOSAR\_SWS\_ExecutionManagement

<https://doi.org/10.7873/DATE.2014.111>

<span id="page-4-12"></span>[13] API standards for Open Systems

<span id="page-4-13"></span>[14] Functional Cluster Shortnames

<span id="page-4-14"></span>[15] Specification of Platform Types

<span id="page-4-15"></span>[16] Explanation of ara::com API

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_EXP\_ARAComAPI

AUTOSAR\_EXP\_ParallelProcessingGuidelines

<http://www.opengroup.org/austin/papers/wp-apis.txt>

AUTOSAR\_TR\_FunctionalClusterShortnames

<span id="page-4-16"></span>[17] Specification of Diagnostic Communication Manager

AUTOSAR\_SWS\_DiagnosticCommunicationManager

<span id="page-4-10"></span>[11] Mapping mixed-criticality applications on multi-core architectures

<span id="page-5-0"></span>[18] Specification of Persistency

AUTOSAR\_SWS\_REST

AUTOSAR\_SWS\_TimeSync

<span id="page-5-6"></span>[24] Specification of Crypto Interface

<span id="page-5-10"></span>[28] Data Integrity Pattern

AUTOSAR\_SWS\_Persistency

<span id="page-5-1"></span>[19] Specification of Platform Health Management for Adaptive Platform

AUTOSAR\_SWS\_PlatformHealthManagement

AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-5-4"></span>[22] Specification of Time Synchronization for Adaptive Platform

<span id="page-5-2"></span>[20] Specification of Identity and Access Management

<span id="page-5-3"></span>[21] Specification of RESTful communication

<span id="page-5-5"></span>[23] Specification of Diagnostic Log and Trace

AUTOSAR\_SWS\_CryptoInterface

AUTOSAR\_SWS\_ECUStateManager

<span id="page-5-8"></span>[26] Specification of Network Management Interface

[http://en.wikipedia.org/wiki/Data\\_integrity](http://en.wikipedia.org/wiki/Data_integrity)

AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-5-9"></span>[27] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

6 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-5-7"></span>[25] Specification of ECU State Manager

AUTOSAR\_SWS\_DiagnosticLogAndTrace

<span id="page-6-0"></span>**Known Limitations**

• Technical safety concept

are scheduled for later releases.

as well as the development processes.

**SEooC according to ISO26262 part 10**

architecture is to enable and support systems up to ASIL D.

The chapters

**No ASIL Ratings**

This explanatory document may contain assumptions, exemplary items, like reference models, use-cases, scenarios, and/or references to exemplary technical solutions, devices, processes or software. Any such assumptions or exemplary items contained in this document are for illustration purposes only. These assumptions are not part of the AUTOSAR standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR conformance products actually implementing such exemplary items, imply that intellectual property rights covering such items or assumptions are

• Validation of safety requirements, safety analysis and exemplary use-cases

The AUTOSAR consortium, especially the AUTOSAR Adaptive Platform Working Groups are only providing an architecture definition, descriptions of the functional blocks and a *proof of concept* implementation, it is not possible to add ASIL ratings to each architectural item in this scope. It is only possible to give the reader some hints on how to combine the architectural items to achieve a safe architecture in his own very specific context: considering the underlying hardware, the products safety goals and metrics

If the AUTOSAR Adaptive Platform architecture definition itself can be considered being a SEooC according to ISO 26262 part 10 is still unresolved and not verified yet. According to the definition of an item, element or architecture from the ISO 26262 part 1, an architecture - in this case the software architecture - is a representation of the structure of the *item* or *element* and an *element* could be a *system*, a *software component* or a *software unit*, which eventually might also be an SEooC. Either way, following the ISO 26262 part 10 SEooC definition as a guideline for this document to create reusable content and similarities to a proper "Safety Manual" could be considered as a common starting point. Still, the AUTOSAR Adaptive Platform architecture will eventually be the basis for an software component, which could be considered as an *element* and SEooC according to ISO 26262 part 10. The goal of the AUTOSAR Adaptive Platform

7 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

licensed under the same rules as applicable to the AUTOSAR standard.

Element

Item Function

1..\*

System

1..\*

0..\*

0..\*

Component

1..\*

1..\*

**Figure 3 - ISO 26262-10 [\[1\]](#page-4-0)**

**Cybersecurity**

• Secure boot

• ...

with the off-board world

• Secure key exchange

• Secure key storage

1..\*

measures. Some security related safety features could be:

HW-Part / SW-Unit

<span id="page-7-0"></span>**Figure 1: Relationship of item, system, component, hardware part and software unit,**

For autonomous driving cybersecurity, is expected to have a greater impact than in the past. Not only that communication channels and communication partners need to be authenticated and verified, they also need to be safe. The security concept and capabilities of the AUTOSAR Adaptive Platform can be found in the explanatory documentation [\[2\]](#page-4-1). This explanatory document, the AUTOSAR\_EXP\_SafetyOverview, contains only safety topics. It is the responsibility of the corresponding project-team, to decide if their specific safety goals can be fulfilled with state-of-the art cybersecurity

• Authentication of communication partners within the vehicle network as well as

The security specific algorithms like encryption, decryption and signing are not directly considered safety related, they still need to be developed and integrated in compli-

8 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ance to ISO 26262 and with respect to cybersecurity guidelines and standards e.g.

This document might not cover all possible scenarios in which the AUTOSAR Adaptive Platform could be used. The safety related requirements are derived from some specific use cases and to the best knowledge of all the members of the AUTOSAR Adap-

9 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

tive Platform Working Groups, contributors and reviewers.

ISO 21434.

**Completeness**

Functional safety is a system characteristic which is taken into account from the beginning of the development of the AUTOSAR Adaptive Platform as it may influence system and software architectural design decisions. Therefore, the AUTOSAR Adaptive Platform specifications include requirements related to functional safety. Aspects such as complexity of the system design can be relevant for the achievement of functional

Software is one parameter that can influence complexity on system level. New techniques and concepts for software development can be used in order to minimize complexity and ease the achievement of functional safety. The AUTOSAR Adaptive Platform supports the development of safety-related systems by offering safety measures

However, the AUTOSAR Adaptive Platform is not a complete safe solution. The objective of this safety overview is to derive safety requirements from the top level safety goals and assumed use-cases or scenarios and allocate them to the architectural elements of the item, or to any external measure. The use of the AUTOSAR Adaptive Platform does not imply ISO 26262-10 compliance. It is still possible to build unsafe systems using the AUTOSAR Adaptive Platform safety measures and mechanisms. The architecture of the AUTOSAR Adaptive Platform can, in the best case, only be

Information about the AUTOSAR Adaptive Platform functional safety mechanisms and measures is currently distributed throughout the referenced documentation. Unless one knows how functional safety mechanisms are supported and where the necessary information is specifically located, it is difficult to evaluate how a safety-relevant system can be implemented using AUTOSAR efficiently. This explanatory document summarizes the key points related to functional safety in AUTOSAR and explains how

This document shall be explanatory and help the functional safety engineer to identify functional safety related topics within the AUTOSAR Adaptive Platform. The content of

10 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• AUTOSAR Adaptive Platform objectives, use-cases and scenarios

the functional safety mechanisms and measures can be used.

this document is structured into separate chapters as follows:

• System definition, system context and assumptions

<span id="page-9-0"></span>**1 Introduction**

safety in the automotive industry.

<span id="page-9-1"></span>**1.1 Purpose**

and mechanisms.

<span id="page-9-2"></span>**1.2 Scope**

• Hazard analysis

• Safety Goals

considered to be an SEooC.

• Functional safety concept

• **[3-7]** Functional safety concept

• **[3-6]** Hazard analysis and risk assessment

• **[3-5]** Item definition

**dards, Figure 1 - ISO 26262-1 [\[1\]](#page-4-0)**

which could be mapped to the following chapters within the ISO 26262, figure [1.1:](#page-10-0)

as visualized in figure [1.2.](#page-11-0) Safety requirements are hierarchically structured and assigned or referenced from hazard to safety goal to functional requirement and artifact, according to ISO 21434, as illustrated in figure [1.3.](#page-12-3) The development process and organizational topics are not part of this overview, a risk assessment is not done (see chapter [Known Limitations\)](#page-6-0) every system description, scenario or use-case in this document are just explanatory and *for reference only*. The system design is out of scope!

<span id="page-10-0"></span>**Figure 1.1: Considered chapters of ISO 26262, Overview of the ISO 26262 series of stan-**

11 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**EXP\_SafetyOverview**

**Chapter 4**

Hazards and Malfunctions

**Chapter 5**

Specification of Safety Goals

**Chapter 6**

Specification of Functional Safety Requirements

Allocation of Functional Safety Requirements

**Chapter 7**

Specification of Technical Safety Requirements

Allocation of Technical Safety Requirements

**Chapter 8**

Listing of Functional-Cluster Software Requirements

**3-6 Hazard Analysis and Risk Assessment** Hazard Analysis and Risk Assessment

**ISO 26262:2018 AUTOSAR Adaptive Platform**

**3-6 Hazard Analysis and Risk Assessment** Specification of Safety Goals

Concept Phase

Product Development

after release for production

**ISO 26262 [\[1\]](#page-4-0)**

**3-7 Functional Safety Concept**

Allocation of Functional Safety Requirements Specification of Functional Safety Requirements

**4-6 Technical Safety Concept** Specification of Technical Safety Requirements Allocation of Technical Safety Requirements

**6-6 Specification of Software Safety Requirements** Software Safety Requirements

<span id="page-11-0"></span>**Figure 1.2: Structure of safety requirements and mapping to this Document, based on**

12 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

3-6 Results of hazard analysis

3-6 Safety Goal A 3-6 Safety Goal B 3-6 Safety Goal C

Functional Safety Requirement Allocated to Element

<span id="page-12-3"></span>**Figure 1.3: Hierarchy of safety goals and functional safety requirements**

This document shall provide an overview of the functional safety measures and mechanisms of the AUTOSAR Adaptive Platform and their implementation to those involved in the development of safety-relevant (ECU) systems. Therefore, this document is intended for the users of the AUTOSAR Adaptive Platform, including people involved in safety analysis. AUTOSAR specific and functional safety related glossary terms are covered by the AUTOSAR Glossary [\[3\]](#page-4-2) or the ISO 26262 [\[1\]](#page-4-0) itself, and are not copied if no additional information or interpretation hint related to this document is necessary.

<span id="page-12-1"></span>**2 Assumption of Use and Objectives of the AUTOSAR**

Assumptions of use for the AUTOSAR Adaptive Platform are in particular, but not lim-

13 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• Autonomous Driving: from driver assistance to fully automated driving, including

ited to, automotive grade electronic control units from the following domains:

the ecosystem of AD, ADAS and or Sensor-ECUs where applicable,

3-7

Functional Safety Requirement Allocated to Element

3-7

3-7

<span id="page-12-0"></span>**1.3 Intended audience**

**Adaptive Platform**

<span id="page-12-2"></span>**2.1 Assumption of Use**

• Body-Domain Controller,

• Infotainment-systems, etc.

• Gateways,

Functional Safety Requirement Allocated to Element

Complex Drivers

To solve the requirements for more processing power, e.g. for sensor-data processing (images, radar), multi-sensor data-fusion or machine-learning as well as enhanced multimedia capabilities like 2D/3D graphics acceleration, video and audio processing, the AUTOSAR Adaptive Platform shall support high performance computation units and accelerators, often realized through specialized and proprietary hardware compo-

The overall design objectives of the AUTOSAR Adaptive Platform are similar to those of the well known and established AUTOSAR Classic Platform, and therefore describes layers of abstraction, interfaces and some common behavior of an automotive software for an electronic control unit. The AUTOSAR Adaptive Platform is still providing an abstraction layer for the software developers e.g. AUTOSAR Runtime for Adaptive Applications (ARA), so that AUTOSAR Adaptive Platform applications could be exchanged between ECUs or being ported easily. From a systematic viewpoint this is similar to the AUTOSAR Classic Platform BSW and VFB layer - as described in AUTOSAR Classic Platform architecture documentation [\[4\]](#page-4-3) [\[5\]](#page-4-4), and shown for comparison in figures [2.1](#page-13-1)

Microcontroller

**Figure 2.1: AUTOSAR Classic Platform layered architecture [\[6\]](#page-4-5)**

14 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-13-1"></span>Microcontroller Abstraction Layer

ECU Abstraction Layer

Services Layer

Runtime Environment

Application Layer

nents and software interfaces.

<span id="page-13-0"></span>**2.2 Design Objectives**

and [2.2.](#page-14-2)

(Virtual) Machine / Hardware

<span id="page-14-2"></span>**Figure 2.2: AUTOSAR Adaptive Platform layered architecture [\[6\]](#page-4-5)**

The second major objective is to allow dynamic software upgrades and more flexible development and deployment of applications and services within the vehicle in the field.

The third - and for the functional safety engineer most important - objective is the capability to execute applications with mixed criticality, from QM to ASIL D within one partition while maintaining freedom from interference. If the system contains several partitions, which may not even be ISO 26262 compliant at all (or QM at max), like infotainment-systems, freedom from interference is still required but **not** within the

For more details regarding the objectives of AUTOSAR especially the AUTOSAR Adaptive Platform please have a look into the AUTOSAR Introduction presentation [\[6\]](#page-4-5) and

The Highly Autonomous Driving (HAD) scenario has been chosen to investigate the safety capabilities of the AUTOSAR Adaptive Platform. This scenario does not only cover the requirement for high performance computing and dynamic software updates but also the corresponding highest safety case: ASIL D according to ISO 26262 [\[1\]](#page-4-0). The system design on vehicle level is assumed to contain several sensors, being directly connected to sensors or Sensor-ECUs (e.g. radar, lidar, vision, INS, GNSS). The vehicle is expected to have at least one ADAS-ECU for the autonomous driving functionality where AUTOSAR Adaptive Platform could be integrated, not only on that ADAS-ECU, but also on the Sensor-ECUs or any other before mentioned domain con-

15 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

scope of the AUTOSAR Adaptive Platform architecture and standards.

the explanatory AUTOSAR Adaptive Platform Design document [\[7\]](#page-4-6).

AUTOSAR Runtime for Adaptive Applications

AUTOSAR Adaptive Services

AUTOSAR Adaptive Foundation

<span id="page-14-0"></span>**2.3 Scenarios**

troller.

<span id="page-14-1"></span>**2.3.1 Example Scenario: HAD**

<span id="page-15-0"></span>**2.3.2 Example Scenario: Instrument Cluster**

is also not as trivial as an infotainment system.

failure, airbag failure or an engine failure.

Another example which is not as safety critical as HAD, but can be rated with an ASIL, is an instrument cluster. While the instrument cluster is not as safety critical as HAD, it

Let's consider the use case where the speedometer gives a wrong speed and the driver drives well above the speed limit, risking himself as well as the rest of the traffic. Another critical scenario may occur when a failure indication is not turned on e.g. brake

As the state of the art in the automotive industry advances, the instrument cluster would require high performance. Integrating instrument cluster on AUTOSAR Adaptive Platform would naturally make sense to cater the high performance requirements. In turn,

Based on the initial stakeholder analysis and AUTOSAR consortium partner requirements the following feature requests according to the intended use and scope of the

<span id="page-15-10"></span><span id="page-15-6"></span><span id="page-15-4"></span>**[AP-UC-01]** Provide flexible execution time and resources for multiple, mixed criticality applications. **[AP-UC-02]** Provide dynamically configurable, updateable and upgradable runtime for multiple, mixed

<span id="page-15-7"></span>**[AP-UC-04]** Provide information exchange between mixed criticality application and other external com-

<span id="page-15-9"></span>**[AP-UC-05]** Provide information exchange between mixed criticality application and other external com-

**Table 2.1: Top Level Safety Feature Requests**

The Element under investigation in this explanatory document is the AUTOSAR Adaptive Platform architecture running in a system-context roughly described in chapter [3.](#page-15-2) The AUTOSAR Adaptive Platform architecture will eventually be the basis for a soft-

16 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-15-5"></span>**[AP-UC-06]** Maintain correct configuration and monitor correct operation during the driving cycle

<span id="page-15-8"></span>**[AP-UC-03]** Provide information exchange between multiple, mixed criticality applications.

ponents such as sensors, actors or ECUs inside the vehicle.

AUTOSAR Adaptive Platform should ensure functional safety requirements.

<span id="page-15-1"></span>**2.4 Top Level Feature Requests or Use Cases**

AUTOSAR Adaptive Platform have been identified:

criticality applications.

ponents outside the vehicle.

<span id="page-15-2"></span>**3 System Description**

<span id="page-15-3"></span>**3.1 Element Under Investigation**

ware component, which could be considered as an *element* and SEooC according to

The AUTOSAR Adaptive Platform is intended to be solution independent, except for the fact that it is developed for the automotive industry and according to objectives described in chapter [2.](#page-12-1) Still, the platform it will be executed on needs to be investigated too, in order to derive some hazards and safety requirements. Some of which will eventually be satisfied by software features as described and defined in the AUTOSAR Adaptive Platform architecture, others by the OEM or their suppliers respectively. Modern ECUs contain highly modular embedded software, which can consist of both non-safety-related and safety-related software components, which perform functions with different ASIL ratings. According to ISO26262, if the embedded software consists of software components with different ASIL ratings, then the entire software must be developed according to the highest ASIL or freedom from interference shall be ensured for software components with a higher ASIL rating from elements with a lower or equal ASIL rating, even or especially if decomposed from the functionality of

**The following system-context descriptions are just educated guesses and assumptions, necessary for derivation and explanation of the safety requirements.**

At the time of the initial definition of the AUTOSAR Adaptive Platform high performance processing units developed as SEooC are not always reaching the safety rating of ASIL D by itself, therefore several simple systematic designs have been considered to be able to reach ASIL B or ASIL D by proper decomposition. The AUTOSAR Adaptive Platform architecture can only support the actual system or hardware developer to

17 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ISO 26262-1 and ISO 26262-10.

an higher ASIL, e.g. 2×ASIL B(D).

achieve the specific safety targets.

<span id="page-16-1"></span>**3.2.1 Vehicle Context**

<span id="page-16-0"></span>**3.2 Assumed System Context**

«block» **VEHICLE**

**Figure 3.1: Exemplary simplified vehicle system**

:SENSOR :SENSOR

<span id="page-17-1"></span>**Figure 3.2: Systematic redundancy**

:SENSOR :SENSOR

**Figure 3.3: Decomposition with safety checker**

The vehicle system design is **not** part of the AUTOSAR Adaptive Platform specification, still either option [\(3.2](#page-17-1) and [3.3\)](#page-17-2) could be a valid system setup. It is up to the final product developer and safety engineer to choose a proper system design and decomposition strategy to achieve the specific safety goals and fulfill the specific safety requirements.

In a typical safety compliant ECU it can be assumed that, besides a microprocessor (uP or SoC) dynamic and persistent memory, it will be equipped with a Power Management

18 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

«block» **SENSOR**

> «block» **SAFETY-ECU**

> > ECU2: HAD-ECU ASIL B(D)

ECU2: SAFETY-ECU ASIL D(D)

<span id="page-17-3"></span>«block» **HAD-ECU**

ECU1: HAD-ECU ASIL B(D)

<span id="page-17-2"></span>ECU1: HAD-ECU QM(D)

<span id="page-17-0"></span>**3.2.2 ECU Context**

BUS A

BUS B

Integrated Circuit (PMIC), Watchdog and some on-board-sensors or drivers as well as several input output channels, e.g. digital, analog or for communication via a vehicle

AO

DI

DO

AI

SoC

LineDrv

RAM

<span id="page-18-1"></span>**Figure 3.4: Exemplary draft of a simple ECU design**

If the controller or the running software is not trustworthy anymore, e.g. if voltage levels are not stable or the watchdog has triggered, the line driver and the transceivers might

19 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

be disabled, to achieve the Fail-Silent behavior without software interaction.

A Microprocessor or SoC design could look like the one shown in figure [3.5](#page-19-1)

NvM

Tr

Phy

bus like Ethernet, CAN or FlexRay.

VIN

Some simple on-board safety measures are:

• Power monitoring (voltage and current)

• Temperature monitoring

<span id="page-18-0"></span>**3.2.3 Microprocessor Context**

• Input/output control

• Alive monitoring (Watchdog)

• Regulated and controlled power management

WakeUp

PMIC

Temp

Wdg

FLASH

RAM

uP uC

Wdg

Analog IO Timer

designs (as of 2018).

<span id="page-19-0"></span>**3.2.4 Hardware Accelerator**

RAM

Flash

HSM

COM Digital IO

**Figure 3.5: Exemplary draft of a simple MCU design**

A typical microprocessor suited for the AUTOSAR Adaptive Platform might contain several performance processing cores (uP) a Hardware Security Module (HSM) and in some cases also a peripheral micro-controller core (uC). The HSM and uC could be typical general purpose controller and be user-programmable or equipped with a firmware from the vendor. The main target for the AUTOSAR Adaptive Platform is the performance processor. The peripherals may or may not be accessible through the uP, peripheral access is not standardized in the AUTOSAR Adaptive Platform at the same level as it is in the AUTOSAR Classic Platform. The only hardware requirements from the AUTOSAR Adaptive Platform are indirectly defined through the OS, which shall provide multi-process support for isolation of applications and therefore requires a Memory Management Unit (MMU) according to [\[8\]](#page-4-7)[\[9\]](#page-4-8). If the ECU shall communicate with other ECUs, support for Ethernet is intended with the SOME/IP protocol. External Flash and RAM is not directly required, but common practice in actual hardware

Hardware accelerators and parallel processing is respected within the AUTOSAR Adaptive Platform architecture. For more information regarding this topic please read the "Design guidelines for using parallel processing technologies on Adaptive Platform [\[10\]](#page-4-9)". The software development process and the required software mechanisms for a hardware accelerator are basically the same as for the typical Microprocessor. There shall be mechanisms to check if software routines are scheduled correctly, the compu-

20 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

tations are correct and the control flow shall be monitorable.

<span id="page-19-1"></span>Peripherals

<span id="page-20-0"></span>**3.2.5 Software Context**

industry standards.

need to communicate.

<span id="page-20-1"></span>**3.2.5.1 Dynamic Memory Allocation**

a watchdog is applied to handle timing violations.

<span id="page-20-3"></span>**3.3.1 Potential Hardware Faults and Safety Measures**

Dynamic memory allocation is inferred by some of the Adaptive platform APIs. Adaptive Platform vendors and Adaptive application developers are allowed to use dynamic memory allocation in safety relevant code including ASIL D, provided that they ensure proper error handling and cleanup in case of allocation failure, and that when running safety relevant code the memory allocation and deallocation functions (e.g. malloc and free, new and delete) have deterministic performance, meaning that either their worst execution / blocking time is a known value, or a dedicated safety mechanism such as

<span id="page-20-2"></span>**3.3 General Hardware and Software Fault Considerations**

The hardware is not part of the AUTOSAR Adaptive Platform architecture, it is still necessary to respect the hardware to define the source of higher safety requirements eventually. This section to be considered as general a priori knowledge and collects and describe typical hardware and software faults along with the safety measures which might directly affect the Adaptive Platform. Most likely, not all hardware and software faults will be described here and not all effects will be analyzed sufficiently enough. Therefore, it is mandatory to perform a full safety evaluation for each safety-critical application built on top of the AUTOSAR Adaptive Platform according to the relevant

Incorrect execution of multiple applications with mixed criticality may be due to systematic faults (e.g. bugs in processor design) or random hardware faults. Natural phenomena, such as ionized radiation (e.g. high energy particle impacts), electromagnetic compliance, vibrations, aging effects or external environmental conditions, can lead to such malfunctions. Integrating applications with different criticalities on a single platform can be very tricky. Partitioning mechanisms on hardware level can be applied in order to isolate these applications [\[11\]](#page-4-10). Hardware partitioning based on safety criticality of AUTOSAR Adaptive Platform applications, ensures a lesser impact of single points of failure compared to software or logical partitioning as errors in one hardware partition do not have effect on other partitions. However, hardware partitioning techniques may compromise performance when two applications on different hardware partition

We may categorize hardware faults into three different classes; transient, intermittent and permanent. Transient fault may occur once and is not reproducible (e.g. Single Event Upset). An intermittent fault on the other hand occurs every now and then, but usually at irregular intervals (e.g. A fault occurring due to environmental conditions

21 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

such as temperature or humidity). As the name suggests, a permanent fault is reproducible every time and will persist unless the faulty component is not replaced (e.g.

Following is a list of typical measures that can be taken in order to detect/avoid the

• Clock Monitoring, Power Monitoring, Timing Monitoring (timing predictions may be very inaccurate in high-performance microprocessors due to the inherent com-

• Plausibility Checks (but only applicable if checks are significantly easier to calcu-

• Hardware Lockstep CPU Cores (although this may not always be present in high-

• Proper Hardware Design (the choices in high-performance microprocessors may be very limited due to the complexity of hardware architecture and may result in

Hardware faults may impact software directly or indirectly. Examples of direct impact may include an arithmetic miscalculation (although the control flow of a program may be correct) or a wrong control flow may cause a jump in address which could result in undefined behavior, infinite loop or premature end of execution. Examples of indirect impact may include; affecting other CPU Cores (overload on OS, caches, memory, peripherals or cross-core interrupt flooding or an intense heating of one core may cause shutdown), memory corruption via software and misconfiguration of OS, platform ser-

22 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• Cyclic Hardware Part Test (using known test vectors)

• Shutdown Path Test ("Can the safe state be reached?")

• Memory Walk-Through Tests (e.g. test for writeability)

• ECC Memory (Error detection for data and address links)

Single Event Latch-up).

above mentioned hardware faults:

• Cyclic Configuration Test

plexity of such systems)

• External Watchdog

• End-to-End Protection

performance microprocessors)

common cause failures)

• Proper Communication Bus

• Proper Shielding

late than the functions to be monitored)

• Redundant Execution (2oo2, 2oo2D, 2oo3)

• Proper Electromagnetic Compatibility (EMC)

<span id="page-21-0"></span>**3.3.2 Potential Software Faults and Safety Measures**

vices or peripherals (corruption of OS scheduling table or unintended execution of 'Dis-

Following is a list of typical measures that can be taken in order to detect/avoid the

• Program Flow Control ("Does the software pass-by known points in the right or-

One of the robust safety measures would be to detect and prevent failure propagation via software in an AUTOSAR Adaptive Platform. Failure propagation can be detected by software monitors performing plausibility checks. With dual modular redundancy (DMR) a failure can be detected. Moreover, with a triple modular redundancy (TMR) in place and a voting mechanism, a failure can even be corrected. Thus, redundant execution is helpful in detecting if not correcting a failure propagation. Enforcement of security policies can help detect access violations e.g. a user process

In order to avoid failure propagation, access rights need to be restricted. The privileges should be reduced in user-mode. If a user process executes privileged operations, the OS should run plausibility checks before granting this. However, OS and drivers may be running in privileged mode and become a common cause of failure. Platform configurations (such as BIOS settings and special registers) should be read-only at runtime and read-write only before booting the OS. Only a reasonable bandwidth should be allocated for CPU computational power, memory and peripherals at runtime to avoid affecting the whole system due to a faulty module/component. Another measure to prevent failure propagation is to enforce mutual exclusion, through hardware or OS, for

23 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

able Interrupts' instruction or misconfiguration of real-time clock).

• Redundant Execution (2oo2, 2oo2D, 2oo3)

accesses a resource it has no access rights to.

specific resources e.g flash, peripherals etc.

above mentioned software faults:

der?")

• Checksums

• Arbitration

• Signatures

• Collision Detection

• Software Lockstep

• Parallel Execution

• Safety Checker

<span id="page-23-0"></span>**3.4 AUTOSAR Adaptive Platform Architecture Overview**

as shown in figure [2.2](#page-14-2) (besides the specialized HAD applications of course):

• Application state management: start, stop, halt, etc.

• Configuration of ECU and application data

The HAD scenario and the resulting HAD-applications require the following capabilities from the underlining AUTOSAR Adaptive Platform Foundation Libraries and Services

• Runtime behavior monitoring: processing time, bus load, memory consumption,

• Send and receive messages through vehicle networks: e.g CAN, CAN-FD, FlexRay,

This feature list is not only related to the mentioned HAD scenario and could be applied to other domain specific ECUs too and comes so far without any further deep

The layered architecture of the AUTOSAR Adaptive Platform is shown in figure [3.6](#page-24-1) and

24 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

3. User Applications (Adaptive Applications and Non-Platform Services)

<span id="page-23-1"></span>**3.4.1 AUTOSAR Adaptive Platform Features**

• Safe and secure boot

etc.

• Execution of applications

• Scheduling of applications

• Access to application data

• Update of deployed applications

• Deployment of new applications

application and safety analysis on these topics.

2. AUTOSAR Adaptive Platform Services

<span id="page-23-2"></span>**3.4.2 AUTOSAR Adaptive Platform Architecture**

can be divided into three main parts as described in figure [2.2](#page-14-2)

1. AUTOSAR Adaptive Platform Foundation Libraries

• Persistent data storage

• System monitoring

Ethernet

<span id="page-24-1"></span>**Figure 3.6: AUTOSAR Adaptive Platform functional block**

tive Platform has several requirements regarding the OS [\[9\]](#page-4-8), like being a POSIX PSE51

The AUTOSAR Adaptive Platform functional cluster [\[14\]](#page-4-13) of the **Foundation Library**

25 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-24-0"></span>**3.4.3 AUTOSAR Adaptive Platform Functional Cluster**

compliant OS [\[12\]](#page-4-11)[\[13\]](#page-4-12).

**ara::core** Core Types (core) [\[15\]](#page-4-14)

**ara::diag** Diagnostics (diag) [\[17\]](#page-4-16)

**ara::log** Log and Trace (log) [\[23\]](#page-5-5)

**ara::crypto** Cryptography (crypto) [\[24\]](#page-5-6)

**ara::per** Persistency (per) [\[18\]](#page-5-0)

**ara::exec** Execution Management (em) [\[9\]](#page-4-8)

**ara::com** Communication Management (com) [\[16\]](#page-4-15)

**ara::phm** Platform Health Management (phm) [\[19\]](#page-5-1)

**ara::rest** RESTful communication (rest) [\[21\]](#page-5-3)

**ara::tsync** Time Synchronization (tsync) [\[22\]](#page-5-4)

**ara::iam** Identity and Access Management (iam) [\[20\]](#page-5-2)

The functional cluster of the **Foundation Services** are:

are:

The operating system (OS) itself is not directly part of the architecture, but the AUTOSAR Adap-

**ara::sm** State Management (sm) [\[25\]](#page-5-7)

**ara::nm** Network Management (nm) [\[26\]](#page-5-8)

planation of Adaptive Platform Design [\[7\]](#page-4-6)"

<span id="page-25-0"></span>**4 Hazard Analysis**

<span id="page-25-1"></span>**4.1 Introduction**

ous.

**ara::ucm** Update and Configuration Management (ucm) [\[27\]](#page-5-9)

Most common safety related failures or malfunctions are

QM if violating the freedom from interference)

ISO 26262-6 clause D2.4).

faults can be grouped as follows:

• Exchange of information,

• Rights management.

• Authentication of applications and services,

• Memory,

• Timing,

• Execution,

• Electromagnetic interference on the communication lines

• Hardware errors in communication hardware components

The detailed description for the AUTOSAR Adaptive Platform functional clusters can be found in the respective specialized documents. A summary is also part of the "Ex-

Any failure or malfunction which violates the safety goals is considered to be danger-

• Hardware errors in CPUs, RAM, Flash or Bus of the MCU and their peripherals

• Any systematic and safety-relevant error in the software (also of lower ASIL or

• Software errors in communication drivers which cause corruption, delay, loss, repetition, re-sequencing, insertion, or masquerading of messages (taken from

Based on the initial hardware software fault considerations from chapter [3.3,](#page-20-2) the above mentioned failure sources and the safety goals, as well as the ISO 26262, which provides examples for faults which cause interference between software components,

26 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-26-0"></span>**4.2 Top level failures and malfunctions**

external components inside the vehicle

external components outside the vehicle

<span id="page-26-2"></span>**5.1 Top Level Safety Requirements**

ple applications with mixed criticality.

platform applications with mixed criticality.

other systems or system elements.

is violated wherever applicable.

<span id="page-26-5"></span>**[AP-HA-06]** Corruption of configuration

<span id="page-26-1"></span>**5 Safety Goals**

form.

<span id="page-26-14"></span><span id="page-26-3"></span>**[AP-HA-01]** Unintended, untimely and/or incorrect execution of applications

be

The top level safety related failures for the AUTOSAR Adaptive Platform considered to

<span id="page-26-11"></span><span id="page-26-7"></span>**[AP-HA-02]** Unintended, untimely and/or incorrect configuration, update and upgrade of applications **[AP-HA-03]** Unintended, untimely and/or incorrect exchange of information between applications

<span id="page-26-9"></span>**[AP-HA-04]** Unintended, untimely and/or incorrect exchange of information between applications and

<span id="page-26-12"></span>**[AP-HA-05]** Unintended, untimely and/or incorrect exchange of information between applications and

**Table 4.1: Top level failures and malfunctions**

The AUTOSAR Adaptive Platform is only a part of "larger" item definition, as explained in the chapters before, the architecture will eventually the basis of a real software com-

<span id="page-26-15"></span><span id="page-26-4"></span>**[RS\_SAF\_00001]** AUTOSAR shall ensure correct computation, execution and execution order of multi-

<span id="page-26-6"></span>**[RS\_SAF\_00002]** AUTOSAR shall ensure correct configuration during the entire life cycle of the plat-

<span id="page-26-8"></span>**[RS\_SAF\_00003]** AUTOSAR shall ensure correct update and upgrade of multiple platform and non-

<span id="page-26-10"></span>**[RS\_SAF\_00004]** AUTOSAR supports updatability during the life cycle and therefore the platform is

<span id="page-26-13"></span>**[RS\_SAF\_00005]** AUTOSAR shall detect faults and failures while processing data, communicating with

**Table 5.1: Top Level Safety Requirements**

All Top Level Safety Requirements shall be achievable up to ASIL D. ASIL D Failoperational [5.1](#page-26-2) qualities shall be achievable, even if one of the Top Level Safety Goals

27 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ponent, which might correspond to the element definition of an SEooC [\[1\]](#page-4-0).

responsible to ensure that these updates are performed correctly and safe.

**Safety Dimension of required safety**

Fail Operational Fail Operational

Fail Operational Fail Operational

Fail Operational Fail Operational

Fail Operational Fail Operational

Fail Operational Fail Operational

Fail Operational Fail Operational

**Table 5.2: Hazards and derived safety requirements**

<span id="page-27-2"></span>**6.1 Derived AUTOSAR Adaptive Platform Functional Safety Re-**

From the architectural safety goals [\(5.1\)](#page-26-2) and potential hazards [\(4.2\)](#page-26-0) from the previous chapters [4](#page-25-0) and [5](#page-26-1) and respecting the general Hardware and Software Fault Considerations [\(3.3\)](#page-20-2) the following functional requirements can be derived by walking through the typical lifecycle of an ECU and simple categories:

**Information:** The safe boot itself, is according to the Layered Architecture, below the AUTOSAR Adaptive Platform Layer and therefore not part of the AUTOSAR Adaptive Platform architectural design and the scope of this safety related investigation. The vigilant safety engineer shall still be

Depending on the architectural decision of the final product and its environment, the safety impact of the aforementioned tasks is difficult to rate. Considering dynamic deployment possibilities of AUTOSAR Adaptive Applications, these safety functions might be necessary to be executed during initialization in order maintain safety in environments supporting dynamic configurations of mixed criticality applications

28 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

*safe execution*, *safe communication*, *safe storage* and *safe configuration and update*.

• Safe initialization needs to be taken into consideration [RS\_SAF\_10001]

aware that the integrity needs to be verified before starting the corresponding partition.

• Check integrity of applications and services [RS\_SAF\_10002]

**Requirement** Availability Reliability Maintainability Integrity(1)

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

<span id="page-27-0"></span>**5.2 Potential Product Safety Rating or Metrics**

[00001\]](#page-26-4)

[00002\]](#page-26-6)

[00003\]](#page-26-8)

[00004\]](#page-26-10)

[00004\]](#page-26-10)

[00004\]](#page-26-10)

(1) AUTOSAR is not responsible for the safety integrity of the host application

<span id="page-27-4"></span>**Feature Malfunction**

[\[AP-UC-01\]](#page-15-4) [\[AP-HA-01\]](#page-26-3) [\[RS\\_SAF\\_-](#page-26-4)

[\[AP-UC-06\]](#page-15-5) [\[AP-HA-06\]](#page-26-5) [\[RS\\_SAF\\_-](#page-26-6)

[\[AP-UC-02\]](#page-15-6) [\[AP-HA-02\]](#page-26-7) [\[RS\\_SAF\\_-](#page-26-8)

[\[AP-UC-04\]](#page-15-7) [\[AP-HA-04\]](#page-26-9) [\[RS\\_SAF\\_-](#page-26-10)

[\[AP-UC-03\]](#page-15-8) [\[AP-HA-03\]](#page-26-11) [\[RS\\_SAF\\_-](#page-26-10)

[\[AP-UC-05\]](#page-15-9) [\[AP-HA-05\]](#page-26-12) [\[RS\\_SAF\\_-](#page-26-10)

<span id="page-27-1"></span>**6 Functional Safety Concept**

**quirements**

<span id="page-27-3"></span>**6.1.1 Safe Execution**

Starting with the initialization procedure:

AUTOSAR AP R20-11

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

deployed on the same partition. If only pre-verified configurations are allowed to be uploaded to the system in a safe way, only integrity checks are required during startup to ensure that the applications

If all these start-up checks have been passed the following runtime capabilities needs to be provided:

**Information:** If the underlying hardware has the same ASIL rating as the software, then safe computation seems to be expected and it only needs to be investigated if the ASIL level of the hardware is lower than required by the function. Several AUTOSAR Adaptive Platform mechanisms can be combined to achieve these goal, e.g. repeated or redundant execution in combination with some sort of self-test libraries and control-flow monitoring. The AUTOSAR Adaptive Platform might not directly support this feature with a specific interface or description, but if this is known from the start, the customer specific implementation could respect this behavior in an easy fashion, in some cases maybe

During the runtime it could be expected that applications and services need to communicate with each other, not only on the same partition, but also through different partition, different controller, ECU borders and even with the off-board world. And additionally, dynamic deployment requires authentication of

• Provide an interface for an application or service to allow safe communication [RS\_SAF\_10014]

If dependencies are not met, that application is not fully operational, and based on the overall safety

It is also expected that applications and services require to load and store data persistently in a non-

29 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

strategies, the full ECU is eventually not considered to be fully operational.

• Prevent unexpected alteration of data [RS\_SAF\_10037] • Detect unexpected alteration of data [RS\_SAF\_10002] • Prevent delay of data or storage access [RS\_SAF\_10008]

• Safe resource management to achieve freedom from interference [RS\_SAF\_10008]

• Dependable scheduling for applications and services [RS\_SAF\_10028]

• Safe transition of states in an application/service life cycle [RS\_SAF\_10006]

• Safe program execution [RS\_SAF\_10030]

even transparent to the application.

communication partners and therefore:

<span id="page-28-0"></span>**6.1.2 Safe Communication**

<span id="page-28-1"></span>**6.1.3 Safe Storage**

volatile memory unit, hence:

• Defined program execution time [RS\_SAF\_10031]

• Separation of applications and services [RS\_SAF\_10008] • Protection of applications and services [RS\_SAF\_10008] • Safe shutdown of application and services [RS\_SAF\_10005]

have not been altered.

The AUTOSAR Adaptive Platform is hereby just providing an interface to the applications and services. The hardware specific mechanisms are part of the platform specific implementation, e.g. if the NvM is

The possibility for an external tester to modify the NvM without interacting with the application itself is just one part of safe configuration and update. The goal of the AUTOSAR Adaptive Platform is to provide means that applications can be deployed in the field and not only in workshops or during production. To prevent a wrong application from being deployed in the first place, the following tasks are necessary to

Part of this verification is indeed to check if the local and global dependencies are met, the ASIL rating of the machine/partition has the proper classification etc. Finally all the checks to ensure safe initialization and execution needs to be run before deployment, otherwise after the initialization, the system might end up in a failure mode. Therefore it is recommended that updates of safety critical applications are

• Ensure that the safety relevant software is updated/upgraded in a state that cannot cause a

If the application is just optional, the impact might not be big because the application might just not get

The dynamic deployment feature has a big impact on every foundation module or service helping to fulfill the above mentioned, roughly described, safety requirements. Every foundation application or service needs either the possibility to get the configuration data from the manifests, and interpret this dynamically during initialization, activation of the new application or the vendor needs to update the machine configuration as an attachment to the updated application and impacted applications and services from the foundation. This is considered to be a customer specific behavior, and therefore implementation specific. This depends on how open the integration platform might be designed and if the vendor wants

Based on the Hazard Analysis, the Safety Goals and the Functional Safety Requirements the following

30 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

an eMMC NAND Flash with wear-leveling, an EEPROM, NAND-, NOR-flash or FRAM, etc.

• Verify if an application is allowed to be deployed on the vehicle • Verify if an application is allowed to be deployed on the ECU

• Verify if an application is allowed to be deployed on the dedicated resource

• Mitigate or prevent unintended or incorrect alteration of a valid configuration

<span id="page-29-1"></span>**6.2 Safety Artifacts of the AUTOSAR Adaptive Platform**

• Mitigate or prevent loss of a valid configuration [RS\_SAF\_10027]

to and can keep track of each configuration of each car in the field.

artifact of the AUTOSAR Adaptive Platform have been identified:

<span id="page-29-0"></span>**6.1.4 Safe Configuration and Update**

maintain correct configuration:

only performed in a safe state:

[RS\_SAF\_10002]

hazardous situation [RS\_SAF\_10038]

scheduled. If the application is an update, then:

<span id="page-30-0"></span>**6.2.1 Ensure correct computation, execution and execution order of multiple applications with**

**Information: Information** The architectural elements EM, SM and PHM are highly safety relevant; safe execution and safe health management are fundamental to the safe operation of an Adaptive Application. The EM, PHM, SM elements are inter-dependent and coordinate their activities to ensure

<span id="page-30-1"></span>**6.2.2 AUTOSAR shall ensure correct configuration during the entire life cycle of the platform**

<span id="page-30-2"></span>**6.2.3 AUTOSAR shall ensure correct update and upgrade of multiple platform and non-platform**

<span id="page-30-3"></span>**6.2.4 AUTOSAR shall ensure correct exchange (transmission and reception) of information**

31 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**mixed criticality**

functional safety within the AUTOSAR Adaptive Platform.

**applications with mixed criticality**

[\[RS\\_SAF\\_00001\]](#page-26-4)

[\[RS\\_SAF\\_00002\]](#page-26-6)

[\[RS\\_SAF\\_00003\]](#page-26-8)

• UCM • PHM

• PER • SM

[\[RS\\_SAF\\_00004\]](#page-26-10)

• CM • PHM

• CM[E2E]

• EM • PHM • UCM • PER

• EM • PHM • SM

<span id="page-31-0"></span>**6.2.5 AUTOSAR shall detect faults and failures while processing data, communicating with**

32 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**other systems or system elements**

[\[RS\\_SAF\\_00005\]](#page-26-13)

• CM[E2E]

• PHM • PER

<span id="page-32-0"></span>**A Abbreviations**

<span id="page-32-1"></span>**Abbreviation Description** 2oo2 two out of two

2oo3 two out of three AD Automated Driving

2oo2D two out of two with diagnostics

ADS Automated Driving Systems

FSR Functional Safety Requirement HAD Highly Automated Driving HSM Hardware Security Module NvM Non-volatile Memory

QM Quality Management

TMR Triple Modular Redundancy TSC Technical Safety Concept TSR Technical Safety Requirement

SG Safety Goal SoC System on a Chip SOP Start of Production

Wdg Watchdog

PMIC Power Management Integrated Circuit

**Table A.1: List of Abbreviations**

33 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ADAS Advanced Driver Assistance System ASIL Automotive Safety Integrity Level CCA Common Cause Failure Analysis DFA Dependent Failure Analysis DMR Dual Modular Redundancy ECC Error Correction Code

All technical terms used throughout this document - except the ones listed here - can be found in the

ASIL capability Capability of an item or an element to meet assumed safety re-

Checksum A value used to verify the integrity of a data stored or transmitted Context Switching Time The time consumed by the CPU in switching from one process or

Memory Management Unit Hardware element that handles virtual memory, memory translation and caching operations

**Table B.1: Glossary**

34 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

different ASIL Levels at the same time

thread to another

→ *Security*

hypervisor

quirements assigned with a given ASIL

A set of techniques used to protect the integrity of networks, programs and data from attack, damage or unauthorized access.

Data integrity is the maintenance of, and the assurance of the accuracy and consistency of, data over its entire life-cycle and is a critical aspect to the design, implementation and usage of any

A system or partition contains, schedules and executes software components like AUTOSAR Adaptive Applications according to

A virtual ECU is a logical, almost independent, integration package of an AUTOSAR Adaptive Platform which could be deployed in a well partitioned system, e.g. a virtual machine on top of a

system which stores, processes, or retrieves data.[\[28\]](#page-5-10)

<span id="page-33-0"></span>**B Glossary**

Cybersecurity

Data integrity

Mixed criticality

Virtual ECU

official AUTOSAR Glossary [\[3\]](#page-4-2) or ISO 26262 [\[1\]](#page-4-0).

<span id="page-33-1"></span>**Term Description**

[1 Relationship of item, system, component, hardware part and software unit, Figure 3 -](#page-7-0)

[1.1 Considered chapters of ISO 26262, Overview of the ISO 26262 series of standards, Fig-](#page-10-0)

[ISO 26262-10 \[1\]](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[ure 1 - ISO 26262-1 \[1\]](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Structure of safety requirements and mapping to this Document, based on ISO 26262 \[1\]](#page-11-0) 12 [1.3 Hierarchy of safety goals and functional safety requirements](#page-12-3) . . . . . . . . . . . . . . . . . 13 [2.1 AUTOSAR Classic Platform layered architecture \[6\]](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [2.2 AUTOSAR Adaptive Platform layered architecture \[6\]](#page-14-2) . . . . . . . . . . . . . . . . . . . . . 15 [3.1 Exemplary simplified vehicle system](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2 Systematic redundancy](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.3 Decomposition with safety checker](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.4 Exemplary draft of a simple ECU design](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.5 Exemplary draft of a simple MCU design](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.6 AUTOSAR Adaptive Platform functional block](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25

[2.1 Top Level Safety Feature Requests](#page-15-10) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1 Top level failures and malfunctions](#page-26-14) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.1 Top Level Safety Requirements](#page-26-15) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.2 Hazards and derived safety requirements](#page-27-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [A.1 List of Abbreviations](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [B.1 Glossary](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

35 of 35 Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**List of Figures**

**List of Tables**