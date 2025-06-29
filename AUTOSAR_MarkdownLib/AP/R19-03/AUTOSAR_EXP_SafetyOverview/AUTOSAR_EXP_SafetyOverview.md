**Document Title** Explanation of Safety Overview

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• No content changes • minor layout changes

• rework chapters 1-5

ISO 26262

• Initial release

table

• restructuring of document inspired by

• add functional safety requirements

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 895

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 40

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 40

writing from the publisher.

[1 Introduction](#page-9-0) 10

[2 Assumption of Use and Objectives of the AUTOSAR Adaptive Platform](#page-12-1) 13

[3 System Description](#page-15-2) 16

[4 Hazard Analysis](#page-24-0) 25

[5 Safety Goals](#page-25-1) 26

[6 Functional Safety Concept](#page-26-1) 27

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

[4.1 Introduction](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.2 Top Level Hazards and Malfunctions](#page-25-0) . . . . . . . . . . . . . . . . . . . 26

[5.1 Top Level Safety Requirements](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . 26 [5.2 Potential Product Safety Rating or Metrics](#page-26-0) . . . . . . . . . . . . . . . . 27

[6.1 Derived AUTOSAR Adaptive Platform Functional Safety Requirements](#page-26-2) 27 [6.1.1 Safe Execution](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.1.2 Safe Communication](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [6.1.3 Safe Storage](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.1.4 Safe Configuration and Update](#page-28-1) . . . . . . . . . . . . . . . . . 29 [6.2 Functional Safety Requirements](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [6.2.1 Introduction](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[3.1 Element Under Investigation](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.2 Assumed System Context](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.1 Vehicle Context](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.2 ECU Context](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2.3 Microprocessor Context](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [3.2.4 Hardware Accelerator](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [3.3 General Hardware and Software Fault Considerations](#page-19-1) . . . . . . . . . 20 [3.3.1 Potential Hardware Faults and Safety Measures](#page-20-0) . . . . . . . 21 [3.3.2 Potential Software Faults and Safety Measures](#page-21-0) . . . . . . . . 22 [3.4 AUTOSAR Adaptive Platform Architecture Overview](#page-22-0) . . . . . . . . . . 23 [3.4.1 AUTOSAR Adaptive Platform Features](#page-22-1) . . . . . . . . . . . . 23 [3.4.2 AUTOSAR Adaptive Platform Architecture](#page-23-0) . . . . . . . . . . . 24 [3.4.3 AUTOSAR Adaptive Platform Functional Cluster](#page-23-1) . . . . . . . 24

[2.1 Assumption of Use](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2 Design Objectives](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.3 Scenarios](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.3.1 Example Scenario: HAD](#page-14-1) . . . . . . . . . . . . . . . . . . . . 15 [2.3.2 Example Scenario: Instrument Cluster](#page-15-0) . . . . . . . . . . . . . 16 [2.4 Top Level Feature Requests or Use Cases](#page-15-1) . . . . . . . . . . . . . . . . 16

[1.1 Purpose](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Scope](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.3 Intended audience](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Table of Contents**

3 of 40

[6.2.2 List of functional requirements](#page-29-2) . . . . . . . . . . . . . . . . . 30 [6.3 Functional Safety Artifacts](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.3.1 AP-SG-01](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.3.2 AP-SG-02](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.3.3 AP-SG-03](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.3.4 AP-SG-04](#page-35-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[A Abbreviations](#page-36-0) 37

[B Glossary](#page-38-0) 39

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

4 of 40

**Bibliography**

<span id="page-4-2"></span>[3] Glossary

<http://www.iso.org>

<span id="page-4-3"></span>[4] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-4-5"></span>[6] AUTOSAR Introduction

<span id="page-4-1"></span>[2] Utilization of Crypto Services

AUTOSAR\_TR\_Glossary

<span id="page-4-4"></span>[5] Layered Software Architecture

<span id="page-4-0"></span>[1] ISO 26262 (all parts) – Road vehicles – Functional Safety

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

<span id="page-4-16"></span>[17] Specification of Persistency

5 of 40

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_EXP\_ARAComAPI

AUTOSAR\_SWS\_Persistency

AUTOSAR\_EXP\_ParallelProcessingGuidelines

<http://www.opengroup.org/austin/papers/wp-apis.txt>

AUTOSAR\_TR\_FunctionalClusterShortnames

<span id="page-4-10"></span>[11] Mapping mixed-criticality applications on multi-core architectures

[https://www.autosar.org/fileadmin/ABOUT/AUTOSAR\\_Introduction.pdf](https://www.autosar.org/fileadmin/ABOUT/AUTOSAR_Introduction.pdf)

<span id="page-4-9"></span>[10] Design guidelines for using parallel processing technologies on Adaptive Platform

<span id="page-4-11"></span>[12] IEEE Standard for Information Technology- Standardized Application Environment

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

<span id="page-5-0"></span>[18] Specification of Platform Health Management for Adaptive Platform

AUTOSAR\_SWS\_PlatformHealthManagement

AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-5-3"></span>[21] Specification of Time Synchronization for Adaptive Platform

<span id="page-5-1"></span>[19] Specification of Identity and Access Management

<span id="page-5-2"></span>[20] Specification of RESTful communication

<span id="page-5-4"></span>[22] Specification of Diagnostic Log and Trace

AUTOSAR\_SWS\_CryptoInterface

AUTOSAR\_SWS\_ECUStateManager

<span id="page-5-7"></span>[25] Specification of Diagnostic Communication Manager

AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-5-9"></span>[27] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-5-10"></span>[28] Key words for use in RFCs to Indicate Requirement Levels

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-5-8"></span>[26] Specification of Network Management Interface

AUTOSAR\_SWS\_DiagnosticCommunicationManager

<span id="page-5-6"></span>[24] Specification of ECU State Manager

http://www.ietf.org/rfc/rfc2119.txt

<span id="page-5-11"></span>[29] Wikipedia, The Free Encyclopedia

<https://en.wikipedia.org/>

6 of 40

AUTOSAR\_SWS\_DiagnosticLogAndTrace

AUTOSAR\_SWS\_REST

AUTOSAR\_SWS\_TimeSync

<span id="page-5-5"></span>[23] Specification of Crypto Interface

<span id="page-6-0"></span>**Known Limitations**

The chapter [6](#page-26-1)

The chapters

**No ASIL Ratings**

are scheduled for later releases.

as well as the development processes.

**SEooC according to ISO26262 part 10**

final.

7 of 40

This explanatory document may contain assumptions, exemplary items, like reference models, use-cases, scenarios, and/or references to exemplary technical solutions, devices, processes or software. Any such assumptions or exemplary items contained in this document are for illustration purposes only. These assumptions are not part of the AUTOSAR standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR conformance products actually implementing such exemplary items, imply that intellectual property rights covering such items or assumptions are

licensed under the same rules as applicable to the AUTOSAR standard.

• Technical safety concept and technical safety requirements

• Functional safety concept and initial functional safety requirements

is still in development and open for discussion and should not be considered mature or

• Validation of safety requirements, safety analysis and exemplary use-cases

The AUTOSAR consortium, especially the AUTOSAR Adaptive Platform Feature-Teams are only providing an architecture definition, descriptions of the functional blocks and a *proof of concept* implementation, it is not possible to add ASIL ratings to each architectural item in this scope. It is only possible to give the reader some hints on how to combine the architectural items to achieve a safe architecture in his own very specific context: considering the underlying hardware, the products safety goals and metrics

If the AUTOSAR Adaptive Platform architecture definition itself can be considered being a SEooC according to ISO 26262 part 10 is still unresolved and not verified yet. According to the definition of an item, element or architecture from the ISO 26262 part 1, an architecture - in this case the software architecture - is a representation of the structure of the *item* or *element* and an *element* could be a *system*, a *software component* or a *software unit*, which eventually might also be an SEooC. Either way, following the ISO 26262 part 10 SEooC definition as a guideline for this document to create reusable content and similarities to a proper "Safety Manual" could be considered as a common starting point. Still, the AUTOSAR Adaptive Platform architecture will eventually be

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

Element

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

the basis for an software component, which could be considered as an *element* and SEooC according to ISO 26262 part 10. The goal of the AUTOSAR Adaptive Platform

1..\*

0..\*

0..\*

Item Function

1..\*

System

Component

3..\*

1..\*

SW-Unit

<span id="page-7-0"></span>**Figure 1: Relationship of item, system, component, hardware part and software unit,**

For autonomous driving cybersecurity, is expected to have a greater impact than in the past. Not only that communication channels and communication partners need to be authenticated and verified, they also need to be safe. The security concept and capabilities of the AUTOSAR Adaptive Platform can be found in the explanatory documentation [\[2\]](#page-4-1). This explanatory document, the AUTOSAR\_EXP\_SafetyOverview, safety topics only. It is the responsibility to the corresponding project-team, to decide if their specific safety goals can be fulfilled with state-of-the art cybersecurity measures.

• Authentication of communication partners within the vehicle network as well as

— AUTOSAR CONFIDENTIAL —

architecture is to enable and support systems up to ASIL D.

1..\*

Some security related safety features could be:

**Figure 3 - ISO 26262-10 [\[1\]](#page-4-0)**

**Cybersecurity**

• Secure boot

• ...

8 of 40

with the off-board world

• Secure key exchange

• Secure key storage

The security specific algorithms like encryption, decryption and signing are not directly considered safety related, they still need to be developed and integrated in compliance to ISO 26262 and with respect to cybersecurity guidelines and standards e.g.

This document might not cover all possible scenarios in which the AUTOSAR Adaptive Platform could be used. The safety related requirements are derived from some specific use cases and to the best knowledge of all the members of the AUTOSAR Adap-

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

tive Platform Feature-Teams, contributors and reviewers.

ISO 21434.

9 of 40

**Completeness**

Functional safety is a system characteristic which is taken into account from the beginning of the development of the AUTOSAR Adaptive Platform as it may influence system and software architectural design decisions. Therefore, the AUTOSAR Adaptive Platform specifications include requirements related to functional safety. Aspects such as complexity of the system design can be relevant for the achievement of functional

Software is one parameter that can influence complexity on system level. New techniques and concepts for software development can be used in order to minimize complexity and ease the achievement of functional safety. The AUTOSAR Adaptive Platform supports the development of safety-related systems by offering safety measures

However, the AUTOSAR Adaptive Platform is not a complete safe solution. The objective of this safety overview is to derive safety requirements from the top level safety goals and assumed use-cases or scenarios and allocate them to the architectural elements of the item, or to any external measure. The use of the AUTOSAR Adaptive Platform does not imply ISO 26262-10 compliance. It is still possible to build unsafe systems using the AUTOSAR Adaptive Platform safety measures and mechanisms. The architecture of the AUTOSAR Adaptive Platform can, in the best case, only be

Information about the AUTOSAR Adaptive Platform functional safety mechanisms and measures is currently distributed throughout the referenced documentation. Unless one knows how functional safety mechanisms are supported and where the necessary information is specifically located, it is difficult to evaluate how a safety-relevant system can be implemented using AUTOSAR efficiently. This explanatory document summarizes the key points related to functional safety in AUTOSAR and explains how

This document shall be explanatory and help the functional safety engineer to identify functional safety related topics within the AUTOSAR Adaptive Platform. The content of

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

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

10 of 40

considered to be an SEooC.

• Functional safety concept and functional safety requirements

• **[3-6]** Hazard analysis and risk assessment

• **[3-7]** Functional safety concept

• **[3-5]** Item definition

**dards, Figure 1 - ISO 26262-1 [\[1\]](#page-4-0)**

11 of 40

which could be mapped to the following chapters within the ISO 26262, figure [1.1:](#page-10-0)

as visualized in figure [1.2.](#page-11-0) Safety requirements are hierarchically structured and assigned or referenced from hazard to safety goal to functional requirement and artifact, according to ISO 21434, as illustrated in figure [1.3.](#page-12-3) The development process and organizational topics are not part of this overview, a risk assessment is not done (see chapter [Known Limitations\)](#page-6-0) every system description, scenario or use-case in this document are just explanatory and *for reference only*. The system design is out of scope!

<span id="page-10-0"></span>**Figure 1.1: Considered chapters of ISO 26262, Overview of the ISO 26262 series of stan-**

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**EXP\_Safety\_Overview**

**Chapter 4**

Hazard Analysis

**Chapter 5**

Specification of Top Level Safety Requirements

**Chapter 6**

Specification of Functional Safety Requirements

Allocation of Functional Safety Requirements

**Chapter 7**

Specification of Technical Safety Requirements

Allocation of Technical Safety Requirements

**Chapter 8**

Listing of Functional-Cluster Software Requirements

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**3-7 Hazard Analysis and Risk Assessment** Hazard Analysis and Risk Assessment

**ISO 26262:2018 AUTOSAR Adaptive Platform**

**3-7 Hazard Analysis and Risk Assessment** Specification of Safety Goals

Concept Phase

Product Development

after release for production

**ISO 26262 [\[1\]](#page-4-0)**

12 of 40

**3-8 Functional Safety Concept**

Allocation of Functional Safety Requirements Specification of Functional Safety Requirements

**4-6 Specification of Technical Safety Concept** Specification of Technical Safety Requirements Allocation of Technical Safety Requirements

**6-6 Specification of Software Safety Requirements** Software Safety Requirements

<span id="page-11-0"></span>**Figure 1.2: Structure of safety requirements and mapping to this Document, based on**

— AUTOSAR CONFIDENTIAL —

3-6 Results of hazard analysis

3-6 Safety Goal A 3-6 Safety Goal B 3-6 Safety Goal C

Functional Safety Requirement Allocated to Element

<span id="page-12-3"></span>**Figure 1.3: Hierarchy of safety goals and functional safety requirements**

This document shall provide an overview of the functional safety measures and mechanisms of the AUTOSAR Adaptive Platform and their implementation to those involved in the development of safety-relevant (ECU) systems. Therefore, this document is intended for the users of the AUTOSAR Adaptive Platform, including people involved in safety analysis. AUTOSAR specific and functional safety related glossary terms are covered by the AUTOSAR Glossary [\[3\]](#page-4-2) or the ISO 26262 [\[1\]](#page-4-0) itself, and are not copied if no additional information or interpretation hint related to this document is necessary.

<span id="page-12-1"></span>**2 Assumption of Use and Objectives of the AUTOSAR**

Assumptions of use for the AUTOSAR Adaptive Platform are in particular, but not lim-

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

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

13 of 40

Functional Safety Requirement Allocated to Element

> Complex Drivers

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

To solve the requirements for more processing power, e.g. for sensor-data processing (images, radar), multi-sensor data-fusion or machine-learning as well as enhanced multimedia capabilities like 2D/3D graphics acceleration, video and audio processing, the AUTOSAR Adaptive Platform shall support high performance computation units and accelerators, often realized through specialized and proprietary hardware compo-

The overall design objectives of the AUTOSAR Adaptive Platform are similar to those of the well known and established AUTOSAR Classic Platform, and therefore describes layers of abstraction, interfaces and some common behavior of an automotive software for an electronic control unit. The AUTOSAR Adaptive Platform is still providing an abstraction layer for the software developers e.g. AUTOSAR Runtime for Adaptive Applications ((ARA)), so that AUTOSAR Adaptive Platform applications could be exchanged between ECUs or being ported easily. From a systematic viewpoint this is similar to the AUTOSAR Classic Platform BSW and VFB layer - as described in AUTOSAR Classic Platform architecture documentation [\[4\]](#page-4-3) [\[5\]](#page-4-4), and shown for com-

Microcontroller

**Figure 2.1: AUTOSAR Classic Platform layered architecture [\[6\]](#page-4-5)**

— AUTOSAR CONFIDENTIAL —

<span id="page-13-1"></span>Microcontroller Abstraction Layer

ECU Abstraction Layer

Services Layer

Runtime Environment

Application Layer

nents and software interfaces.

<span id="page-13-0"></span>**2.2 Design Objectives**

parison in figures [2.1](#page-13-1) and [2.2.](#page-14-2)

14 of 40

(Virtual) Machine / Hardware

<span id="page-14-2"></span>**Figure 2.2: AUTOSAR Adaptive Platform layered architecture [\[6\]](#page-4-5)**

The second major objective is to allow dynamic software upgrades and more flexible development and deployment of applications and services within the vehicle in the field.

The third - and for the functional safety engineer most important - objective is the capability to execute applications with mixed criticality, from QM to ASIL D within one partition while maintaining freedom from interference. If the system contains several partitions, which may not even be ISO 26262 compliant at all (or QM at max), like infotainment-systems, freedom from interference is still required but **not** within the

For more details regarding the objectives of AUTOSAR especially the AUTOSAR Adaptive Platform please have a look into the AUTOSAR Introduction presentation [\[6\]](#page-4-5) and

The Highly Autonomous Driving (HAD) scenario has been chosen to investigate the safety capabilities of the AUTOSAR Adaptive Platform. This scenario does not only cover the requirement for high performance computing and dynamic software updates but also the corresponding highest safety case: ASIL D according to ISO 26262 [\[1\]](#page-4-0). The system design on vehicle level is assumed to contain several sensors, being directly connected to sensors or Sensor-ECUs (e.g. radar, lidar, vision, INS, GNSS). The vehicle is expected to have at least one ADAS-ECU for the autonomous driving functionality where AUTOSAR Adaptive Platform could be integrated, not only on that ADAS-ECU, but also on the Sensor-ECUs or any other before mentioned domain con-

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

scope of the AUTOSAR Adaptive Platform architecture and standards.

the explanatory AUTOSAR Adaptive Platform Design document [\[7\]](#page-4-6).

AUTOSAR Runtime for Adaptive Applications

AUTOSAR Adaptive Services

AUTOSAR Adaptive Foundation

<span id="page-14-0"></span>**2.3 Scenarios**

troller.

15 of 40

<span id="page-14-1"></span>**2.3.1 Example Scenario: HAD**

<span id="page-15-0"></span>**2.3.2 Example Scenario: Instrument Cluster**

is also not as trivial as an infotainment system.

failure, airbag failure or an engine failure.

<span id="page-15-6"></span><span id="page-15-4"></span>tions.

<span id="page-15-2"></span>**3 System Description**

ISO 26262-1 and ISO 26262-10.

16 of 40

<span id="page-15-3"></span>**3.1 Element Under Investigation**

Another example which is not as safety critical as HAD, but can be rated with an ASIL, is an instrument cluster. While the instrument cluster is not as safety critical as HAD, it

Let's consider the use case where the speedometer gives a wrong speed and the driver drives well above the speed limit, risking himself as well as the rest of the traffic. Another critical scenario may occur when a failure indication is not turned on e.g. brake

As the state of the art in the automotive industry advances, the instrument cluster would require high performance. Integrating instrument cluster on AUTOSAR Adaptive Platform would naturally make sense to cater the high performance requirements. In turn,

Based on the initial stakeholder analysis and AUTOSAR consortium premium partner requirements the following feature requests according to the intended use and scope

<span id="page-15-10"></span>**AP-FEAT-01** Provide flexible execution time and resources for multiple, mixed criticality applica-

**AP-FEAT-02** Provide dynamically configurable, updateable and upgradable runtime for multiple,

**AP-FEAT-06** Maintain correct configuration and monitor correct operation during the driving cycle

**Table 2.1: Top Level Safety Feature Requests**

The Element under investigation in this explanatory document is the AUTOSAR Adaptive Platform architecture running in a system-context roughly described in chapter [3.](#page-15-2) The AUTOSAR Adaptive Platform architecture will eventually be the basis for an software component, which could be considered as an *element* and SEooC according to

The AUTOSAR Adaptive Platform is intended to be solution independent, except for the fact that it is developed for the automotive industry and according to objectives

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**AP-FEAT-03** Provide information exchange between multiple, mixed criticality applications. **AP-FEAT-04** Provide information exchange between mixed criticality application and other external components such as sensors, actors or ECUs inside the vehicle. **AP-FEAT-05** Provide information exchange between mixed criticality application and other exter-

AUTOSAR Adaptive Platform should ensure functional safety requirements.

<span id="page-15-1"></span>**2.4 Top Level Feature Requests or Use Cases**

of the AUTOSAR Adaptive Platform have been identified:

<span id="page-15-8"></span><span id="page-15-7"></span>mixed criticality applications.

<span id="page-15-9"></span><span id="page-15-5"></span>nal components outside the vehicle.

described in chapter [2.](#page-12-1) Still, the platform it will be executed on needs to be investigated too, in order to derive some hazards and safety requirements. Some of which will eventually be satisfied by software features as described and defined in the AUTOSAR Adaptive Platform architecture, others by the OEM or their suppliers respectively. Modern ECUs contain highly modular embedded software, which can consist of both non-safety-related and safety-related software components, which perform functions with different ASIL ratings. According to ISO26262, if the embedded software consists of software components with different ASIL ratings, then either the entire software must be developed according to the highest ASIL and freedom from interference shall be ensured for software components with a higher ASIL rating from elements with an lower or equal ASIL rating, even or especially of decomposed from the functionality

**The following system-context descriptions are just educated guesses and assumptions, necessary for derivation and explanation of the safety requirements.**

At the time of the initial definition of the AUTOSAR Adaptive Platform high performance processing units developed as SEooC are not always reaching the safety rating of ASIL D by itself, therefore several simple systematic designs have been considered to be able to reach ASIL B or ASIL D by proper decomposition. The AUTOSAR Adaptive Platform architecture can only support the actual system or hardware developer to

> «block» **VEHICLE**

**Figure 3.1: Exemplary simplified vehicle system**

— AUTOSAR CONFIDENTIAL —

«block» **SENSOR**

> «block» **SAFETY-ECU**

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-16-2"></span>«block» **HAD-ECU**

of an higher ASIL, e.g. 2×ASIL B(D).

<span id="page-16-0"></span>**3.2 Assumed System Context**

<span id="page-16-1"></span>**3.2.1 Vehicle Context**

17 of 40

achieve the specific safety targets.

ECU2: HAD-ECU ASIL B(D)

ECU2: SAFETY-ECU ASIL D(D)

:SENSOR :SENSOR

<span id="page-17-1"></span>**Figure 3.2: Systematic redundancy**

:SENSOR :SENSOR

**Figure 3.3: Decomposition with safety checker**

The vehicle system design is **not** part of the AUTOSAR Adaptive Platform specification, still either option [\(3.2](#page-17-1) and [3.3\)](#page-17-2) could be a valid system setup. It is up to the final product developer and safety engineer to choose a proper system design and decomposition strategy to achieve the specific safety goals and fulfill the specific safety requirements.

In a typical safety compliant ECU it can be assumed that, besides a microprocessor (uP or SoC) dynamic and persistent memory, it will be equipped with a Power Management Integrated Circuit (PMIC), Watchdog and some on-board-sensors or drivers as well as several input output channels, e.g. digital, analog or for communication via a vehicle

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ECU1: HAD-ECU ASIL B(D)

<span id="page-17-2"></span>ECU1: HAD-ECU QM(D)

<span id="page-17-0"></span>**3.2.2 ECU Context**

18 of 40

bus like Ethernet, CAN or FlexRay.

BUS A

BUS B

PMIC

Temp

VIN

Some simple on-board safety measures are:

• Power monitoring (voltage and current)

• Temperature monitoring

<span id="page-18-0"></span>**3.2.3 Microprocessor Context**

19 of 40

• Input/output control

• Alive monitoring (Watchdog)

• Regulated and controlled power management

WakeUp

Wdg

SoC

LineDrv

RAM

<span id="page-18-1"></span>**Figure 3.4: Exemplary draft of a simple ECU design**

If the controller or the running software is not trustworthy anymore, e.g. if voltage levels are not stable or the watchdog has triggered, the line driver and the transceivers might

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

be disabled, to achieve the Fail-Silent behavior without software interaction.

A Microprocessor or SoC design could look like the one shown in figure [3.5](#page-19-2)

AI

AO

DI

DO

NvM

Tr

Phy

FLASH

RAM

uP uC

Wdg

Analog IO Timer

designs (as of 2018).

20 of 40

<span id="page-19-0"></span>**3.2.4 Hardware Accelerator**

RAM

Flash

HSM

COM Digital IO

**Figure 3.5: Exemplary draft of a simple MCU design**

A typical microprocessor suited for the AUTOSAR Adaptive Platform might contain several performance processing cores (uP) a Hardware Security Module (HSM) and in some cases also a peripheral micro-controller core (uC). The HSM and uC could be typical general purpose controller and be user-programmable or equipped with a firmware from the vendor. The main target for the AUTOSAR Adaptive Platform is the performance processor. The peripherals may or may not be accessible through the uP, peripheral access is not standardized in the AUTOSAR Adaptive Platform at the same level as it is in the AUTOSAR Classic Platform. The only hardware requirements from the AUTOSAR Adaptive Platform are indirectly defined through the OS, which shall provide multi-process support for isolation of applications and therefore requires a Memory Management Unit (MMU) according to [\[8,](#page-4-7) [9\]](#page-4-8). If the ECU shall communicate with other ECUs, support for Ethernet is intended with the SOME/IP protocol. External Flash and RAM is not directly required, but common practice in actual hardware

Hardware accelerators and parallel processing is respected within the AUTOSAR Adaptive Platform architecture. For more Information regarding this topic please read the "Design guidelines for using parallel processing technologies on Adaptive Platform [\[10\]](#page-4-9)". The software development process and the required software mechanisms for a hardware accelerator are basically the same as for the typical Microprocessor. There shall be mechanisms to check if software routines are scheduled correctly, the compu-

The hardware is not part of the AUTOSAR Adaptive Platform architecture, it is still necessary to respect the hardware to define the source of higher safety requirements eventually. This section to be considered as general a priori knowledge and collects and

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

tations are correct and the control flow shall be monitor able.

<span id="page-19-1"></span>**3.3 General Hardware and Software Fault Considerations**

<span id="page-19-2"></span>Peripherals

describe typical hardware and software faults along with the safety measures which might directly affect the Adaptive Platform. Most likely, not all hardware and software faults will be described here and not all effects will be analyzed sufficiently enough. Therefore, it is mandatory to perform a full safety evaluation for each safety-critical application built on top of the AUTOSAR Adaptive Platform according to the relevant

Incorrect execution of multiple applications with mixed criticality may be due to systematic faults (e.g. bugs in processor design) or random hardware faults. Natural phenomena, such as ionized radiation (e.g. high energy particle impacts), electromagnetic compliance, vibrations, aging effects or external environmental conditions, can lead to such malfunctions. Integrating applications with different criticalities on a single platform can be very tricky. Partitioning mechanisms on hardware level can be applied in order to isolate these applications [\[11\]](#page-4-10). Hardware partitioning based on safety criticality of AUTOSAR Adaptive Platform applications, ensures a lesser impact of single points of failure compared to software or logical partitioning as errors in one hardware partition do not have effect on other partitions. However, hardware partitioning techniques may compromise performance when two applications on different hardware partition

We may categorize hardware faults into three different classes; transient, intermittent and permanent. Transient fault may occur once and is not reproducible (e.g. Single Event Upset). An intermittent fault on the other hand occurs every now and then, but usually at irregular intervals (e.g. A fault occurring due to environmental conditions such as temperature or humidity). As the name suggests, a permanent fault is reproducible every time and will persist unless the faulty component is not replaced (e.g.

Following is a list of typical measures that can be taken in order to detect/avoid the

• Clock Monitoring, Power Monitoring, Timing Monitoring (timing predictions may be very inaccurate in high-performance microprocessors due to the inherent com-

• Plausibility Checks (but only applicable if checks are significantly easier to calcu-

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• Cyclic Hardware Part Test (using known test vectors)

• Shutdown Path Test ("Can the safe state be reached?")

• Memory Walk-Through Tests (e.g. test for writeability)

<span id="page-20-0"></span>**3.3.1 Potential Hardware Faults and Safety Measures**

industry standards.

need to communicate.

Single Event Latch-up).

above mentioned hardware faults:

• Cyclic Configuration Test

plexity of such systems)

• External Watchdog

21 of 40

late than the functions to be monitored)

• Hardware Lockstep CPU Cores (although this may not always be present in high-

• Proper Hardware Design (the choices in high-performance microprocessors may be very limited due to the complexity of hardware architecture and may result in

Hardware faults may impact software directly or indirectly. Examples of direct impact may include an arithmetic miscalculation (although the control flow of a program may be correct) or a wrong control flow may cause a jump in address which could result in undefined behavior, infinite loop or premature end of execution. Examples of indirect impact may include; affecting other CPU Cores (overload on OS, caches, memory, peripherals or cross-core interrupt flooding or an intense heating of one core may cause shutdown), memory corruption via software and misconfiguration of OS, platform services or peripherals (corruption of OS scheduling table or unintended execution of 'Dis-

Following is a list of typical measures that can be taken in order to detect/avoid the

• Program Flow Control ("Does the software pass-by known points in the right or-

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• End-to-End Protection

performance microprocessors)

common cause failures)

• Proper Communication Bus

above mentioned software faults:

der?")

• Checksums

• Arbitration

• Signatures

• Collision Detection

• Software Lockstep

• Parallel Execution

• Safety Checker

22 of 40

• Proper Shielding

• Redundant Execution (2oo2, 2oo2D, 2oo3)

• Proper Electromagnetic Compatibility (EMC)

<span id="page-21-0"></span>**3.3.2 Potential Software Faults and Safety Measures**

able Interrupts' instruction or misconfiguration of real-time clock).

• Redundant Execution (2oo2, 2oo2D, 2oo3)

• ECC Memory (Error detection for data and address links)

One of the robust safety measures would be to detect and prevent failure propagation via software in an AUTOSAR Adaptive Platform. Failure propagation can be detected by software monitors performing plausibility checks. With dual modular redundancy (DMR) a failure can be detected. Moreover, with a triple modular redundancy (TMR) in place and a voting mechanism, a failure can even be corrected. Thus, redundant execution is helpful in detecting if not correcting a failure propagation. Enforcement of security policies can help detect access violations e.g. a user process

In order to avoid failure propagation, access rights need to be restricted. The privileges should be reduced in user-mode. If a user process executes privileged operations, the OS should run plausibility checks before granting this. However, OS and drivers may be running in privileged mode and become a common cause of failure. Platform configurations (such as BIOS settings and special registers) should be read-only at runtime and read-write only before booting the OS. Only a reasonable bandwidth should be allocated for CPU computational power, memory and peripherals at runtime to avoid affecting the whole system due to a faulty module/component. Another measure to prevent failure propagation is to enforce mutual exclusion, through hardware or OS, for

<span id="page-22-0"></span>**3.4 AUTOSAR Adaptive Platform Architecture Overview**

as shown in figure [2.2](#page-14-2) (besides the specialized HAD applications of course):

• Application state management: start, stop, halt, etc.

• Configuration of ECU and application data

The HAD scenario and the resulting HAD-applications require the following capabilities from the underlining AUTOSAR Adaptive Platform Foundation Libraries and Services

• Runtime behavior monitoring: processing time, bus load, memory consumption,

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

accesses a resource it has no access rights to.

specific resources e.g flash, peripherals etc.

<span id="page-22-1"></span>**3.4.1 AUTOSAR Adaptive Platform Features**

• Safe and secure boot

etc.

23 of 40

• Execution of applications

• Scheduling of applications

• Access to application data

• Update of deployed applications

• Deployment of new applications

• Persistent data storage

• System monitoring

• Send and receive messages through vehicle networks: e.g CAN, CAN-FD, FlexRay,

This feature list is not only related to the mentioned HAD scenario and could be applied to other domain specific ECUs too and comes so far without any further deep

The layered architecture of the AUTOSAR Adaptive Platform is shown in figure [3.6](#page-23-2) and

<span id="page-23-2"></span>**Figure 3.6: AUTOSAR Adaptive Platform functional block**

tive Platform has several requirements regarding the OS [\[9\]](#page-4-8), like being an POSIX

The AUTOSAR Adaptive Platform functional cluster [\[14\]](#page-4-13) of the **Foundation Library**

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

The operating system (OS) itself is not directly part of the architecture, but the AUTOSAR Adap-

3. User Applications (Adaptive Applications and Non-Platform Services)

Ethernet

application and safety analysis on these topics.

2. AUTOSAR Adaptive Platform Services

PSE51 compliant OS [\[12\]](#page-4-11)[\[13\]](#page-4-12).

**ara::core** Core Types (core) [\[15\]](#page-4-14)

**ara::exec** Execution Management (em) [\[9\]](#page-4-8)

**ara::com** Communication Management (com) [\[16\]](#page-4-15)

are:

24 of 40

<span id="page-23-0"></span>**3.4.2 AUTOSAR Adaptive Platform Architecture**

can be divided into three main parts as described in figure [2.2](#page-14-2)

1. AUTOSAR Adaptive Platform Foundation Libraries

<span id="page-23-1"></span>**3.4.3 AUTOSAR Adaptive Platform Functional Cluster**

**ara::per** Persistency (per) [\[17\]](#page-4-16)

**ara::log** Log and Trace (log) [\[22\]](#page-5-4)

**ara::crypto** Cryptography (crypto) [\[23\]](#page-5-5)

**ara::sm** State Management (sm) [\[24\]](#page-5-6)

**ara::s2s** Signal to Service mapping (s2s)

**ara::nm** Network Management (nm) [\[26\]](#page-5-8)

planation of Adaptive Platform Design [\[7\]](#page-4-6)"

Most common hazards or malfunctions are

ISO 26262-6 table D2.4).

QM if violating the freedom from interference)

• Electromagnetic interference on the communication lines

• Hardware errors in communication hardware components

<span id="page-24-0"></span>**4 Hazard Analysis**

<span id="page-24-1"></span>**4.1 Introduction**

dangerous.

25 of 40

**ara::diag** Diagnostics (diag) [\[25\]](#page-5-7)

**ara::phm** Platform Health Management (phm) [\[18\]](#page-5-0)

**ara::rest** RESTful communication (rest) [\[20\]](#page-5-2)

**ara::tsync** Time Synchronization (tsync) [\[21\]](#page-5-3)

**ara::iam** Identity and Access Management (iam) [\[19\]](#page-5-1)

The functional cluster of the **Foundation Services** are:

**ara::ucm** Update and Configuration Management (ucm) [\[27\]](#page-5-9)

The detailed description for the AUTOSAR Adaptive Platform functional clusters can be found in the respective specialized documents. A summary is also part of the "Ex-

Any failure, hazard or malfunction which violates the safety goals is considered to be

• Hardware errors in CPUs, RAM, Flash or Bus of the MCU and their peripherals

• Any systematic and safety-relevant error in the software (also of lower ASIL or

• Software errors in communication drivers which cause corruption, delay, loss, repetition, re-sequencing, insertion, or masquerading of messages (taken from

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

Based on the initial hardware software fault considerations from chapter [3.3,](#page-19-1) the above mentioned failure sources and the safety goals, as well as the ISO 26262, which provides examples for faults which cause interference between software components,

faults can be grouped as follows:

• Exchange of information,

<span id="page-25-11"></span><span id="page-25-7"></span>cations

**AP-HA-06** Corruption of configuration

<span id="page-25-2"></span>**5.1 Top Level Safety Requirements**

<span id="page-25-6"></span><span id="page-25-4"></span>with mixed criticality

<span id="page-25-10"></span><span id="page-25-8"></span>tions with mixed criticality.

<span id="page-25-1"></span>**5 Safety Goals**

26 of 40

<span id="page-25-9"></span>tions

• Rights management.

• Authentication of applications and services,

<span id="page-25-0"></span>**4.2 Top Level Hazards and Malfunctions**

The top level hazards for the AUTOSAR Adaptive Platform considered to be

<span id="page-25-12"></span>tions and external components inside the vehicle

<span id="page-25-5"></span>tions and external components outside the vehicle

**AP-HA-02** Unintended, untimely and/or incorrect configuration, update and upgrade of appli-

**AP-HA-03** Unintended, untimely and/or incorrect exchange of information between applica-

**AP-HA-04** Unintended, untimely and/or incorrect exchange of information between applica-

**AP-HA-05** Unintended, untimely and/or incorrect exchange of information between applica-

**Table 4.1: Top Level Hazards and Malfunctions**

The AUTOSAR Adaptive Platform is only a part of "larger" item definition, as explained in the chapters before, the architecture will eventually the basis of a real software com-

<span id="page-25-14"></span>**AP-SG-01** Ensure correct computation, execution and execution order of multiple applications

**AP-SG-03** Ensure correct update and upgrade of multiple platform and non-platform applica-

**Table 5.1: Top Level Safety Requirements**

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ponent, which might correspond to the element definition of an SEooC [\[1\]](#page-4-0).

**AP-SG-02** Ensure correct configuration maintenance during the entire driving cycle

**AP-SG-04** Ensure correct exchange (transmission and reception) of information

<span id="page-25-13"></span><span id="page-25-3"></span>**AP-HA-01** Unintended, untimely and/or incorrect execution of applications

• Memory,

• Timing,

• Execution,

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

All Top Level Safety Requirements shall be achievable up to ASIL D. ASIL D Failoperational [5.1](#page-25-2) qualities shall be achievable, even if one of the Top Level Safety Goals

**Safety Dimension of required Safety**

**Table 5.2: Hazards and derived safety requirements**

<span id="page-26-2"></span>**6.1 Derived AUTOSAR Adaptive Platform Functional Safety Re-**

From the architectural safety goals [\(5.1\)](#page-25-2) and potential hazards [\(4.2\)](#page-25-0) from the previous chapters [4](#page-24-0) and [5](#page-25-1) and respecting the general Hardware and Software Fault Considerations [\(3.3\)](#page-19-1) the following functional requirements can be derived by walking through the typical lifecycle of an ECU and simple categories:

— AUTOSAR CONFIDENTIAL —

*safe execution*, *safe communication*, *safe storage* and *safe configuration and update*.

• Safe initialization needs to be taken into consideration [\[FSR\\_0001\]](#page-29-3)

• Check integrity of applications and services [\[FSR\\_0002\]](#page-30-0)

• Validation of application prerequisites [\[FSR\\_0003\]](#page-30-1) • Validation of application dependencies [\[FSR\\_0003\]](#page-30-1)

**Requirement** Availability Reliability Maintainability Integrity(1)

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-26-0"></span>**5.2 Potential Product Safety Rating or Metrics**

[AP-FEAT-01](#page-15-4) [AP-HA-01](#page-25-3) [AP-SG-01](#page-25-4) Fail Operational Fail Operational

[AP-FEAT-06](#page-15-5) [AP-HA-06](#page-25-5) [AP-SG-02](#page-25-6) Fail Operational Fail Operational

[AP-FEAT-02](#page-15-6) [AP-HA-02](#page-25-7) [AP-SG-03](#page-25-8) Fail Operational Fail Operational

[AP-FEAT-04](#page-15-7) [AP-HA-04](#page-25-9) [AP-SG-04](#page-25-10) Fail Operational Fail Operational

[AP-FEAT-03](#page-15-8) [AP-HA-03](#page-25-11) [AP-SG-04](#page-25-10) Fail Operational Fail Operational

[AP-FEAT-05](#page-15-9) [AP-HA-05](#page-25-12) [AP-SG-04](#page-25-10) Fail Operational Fail Operational

(1) AUTOSAR is not responsible for the safety integrity of the host application

<span id="page-26-1"></span>**6 Functional Safety Concept**

**quirements**

<span id="page-26-3"></span>**6.1.1 Safe Execution**

27 of 40

Starting with the initialization procedure:

is violated wherever applicable.

<span id="page-26-4"></span>**Feature Malfunction**

**Information:** The safe boot itself, is according to the Layered Architecture, below the AUTOSAR Adaptive Platform Layer and therefore not part of the AUTOSAR Adaptive Platform architectural design and the scope of this safety related investigation. The vigilant safety engineer shall still be

Depending on the architectural decision of the final product and its environment, the safety impact of the aforementioned tasks is difficult to rate. Considering dynamic deployment possibilities of AUTOSAR Adaptive Applications, these safety functions might be necessary to be executed during initialization in order maintain safety in environments supporting dynamic configurations of mixed criticality applications deployed on the same partition. If only pre-verified configurations are allowed to be uploaded to the system in a safe way, only integrity checks are required during startup to ensure that the applications

If all these start-up checks have been passed the following runtime capabilities needs to be provided:

**Information:** If the underlying hardware has the same ASIL rating as the software, then safe computation seems to be expected and it only needs to be investigated if the ASIL level of the hardware is lower than required by the function. Several AUTOSAR Adaptive Platform mechanisms can be combined to achieve these goal, e.g. repeated or redundant execution in combination with some sort of self-test libraries and control-flow monitoring. The AUTOSAR Adaptive Platform might not directly support this feature with a specific interface or description, but if this is known from the start, the customer specific implementation could respect this behavior in an easy fashion, in some cases maybe

During the runtime it could be expected that applications and services need to communicate with each other, not only on the same partition, but also through different partition, different controller, ECU borders and even with the off-board world. And additionally, dynamic deployment requires authentication of

• Provide an interface for an application or service to allow safe communication [\[FSR\\_0014\]](#page-32-1)

If dependencies are not met, that application is not fully operational, and based on the overall safety

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• Information about communication partners shall be available in the system

strategies, the full ECU is eventually not considered to be fully operational.

• Safe resource management to achieve freedom from interference [\[FSR\\_0008\]](#page-31-0)

• Dependable scheduling for applications and services [\[FSR\\_0028\]](#page-32-0)

• Safe transition of states in an application/service life cycle [\[FSR\\_0006\]](#page-31-1)

• Safe program execution [\[FSR\\_0030\]](#page-33-0)

even transparent to the application.

communication partners and therefore:

<span id="page-27-0"></span>**6.1.2 Safe Communication**

[\[FSR\\_0003\]](#page-30-1)

28 of 40

• Defined program execution time [\[FSR\\_0031\]](#page-33-1)

• Separation of applications and services [\[FSR\\_0008\]](#page-31-0) • Protection of applications and services [\[FSR\\_0008\]](#page-31-0) • Safe shutdown of application and services [\[FSR\\_0005\]](#page-30-2)

aware that the integrity needs to be verified before starting the corresponding partition.

have not been altered.

It is also expected that applications and services require to load and store data persistently in a non-

The AUTOSAR Adaptive Platform is hereby just providing an interface to the applications and services. The hardware specific mechanisms are part of the platform specific implementation, e.g. if the NvM is

The possibility for an external tester to modify the NvM without interacting with the application itself is just one part of safe configuration and update. The goal of the AUTOSAR Adaptive Platform is to provide means that applications can be deployed in the field and not only in workshops or during production. To prevent a wrong application from being deployed in the first place, the following tasks are necessary to

• Verify if an application is allowed to be deployed on the dedicated resource [\[FSR\\_0003\]](#page-30-1)

Part of this verification is indeed to check if the local and global dependencies are met, the ASIL rating of the machine/partition has the proper classification etc. Finally all the checks to ensure safe initialization and execution needs to be run before deployment, otherwise after the initialization, the system might end up in a failure mode. If the application is just optional, the impact might not be big because the

The dynamic deployment feature has a big impact on every foundation module or service helping to fulfill the above mentioned, roughly described, safety requirements. Every foundation application or service needs either the possibility to get the configuration data from the manifests, and interpret this dynamically during initialization, activation of the new application or the vendor needs to update the machine configuration as an attachment to the updated application and impacted applications and services from the foundation. This is considered to be a customer specific behavior, and therefore implementation specific. This depends on how open the integration platform might be designed and if the vendor wants

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

an eMMC NAND Flash with wear-leveling, an EEPROM, NAND-, NOR-flash or FRAM, etc.

• Verify if an application is allowed to be deployed on the vehicle [\[FSR\\_0003\]](#page-30-1) • Verify if an application is allowed to be deployed on the ECU [\[FSR\\_0003\]](#page-30-1)

application might just not get scheduled. If the application is an update, then:

• Mitigate or prevent loss of a valid configuration [\[FSR\\_0027\]](#page-32-2)

to and can keep track of each configuration of each car in the field.

• Mitigate or prevent unintended or incorrect alteration of a valid configuration

<span id="page-28-0"></span>**6.1.3 Safe Storage**

volatile memory unit, hence:

<span id="page-28-1"></span>**6.1.4 Safe Configuration and Update**

maintain correct configuration:

[\[FSR\\_0002\]](#page-30-0)

29 of 40

• Prevent unexpected alteration of data [\[FSR\\_0037\]](#page-33-2) • Detect unexpected alteration of data [\[FSR\\_0002\]](#page-30-0) • Prevent delay of data or storage access [\[FSR\\_0008\]](#page-31-0)

<span id="page-29-0"></span>**6.2 Functional Safety Requirements**

lute requirement of the specification due to legal issues.

understood and carefully weighed before choosing a different course.

prohibition of the specification due to legal issues.

plementing any behavior described with this label.

and software components

to ensure intended functionality.

requirement of the specification.

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as follows,

Note that the requirement level of the document in which they are used modifies the force of these

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the definition is an abso-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition is an absolute

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is an absolute

• SHALL NOT: This phrase means that the definition is an absolute prohibition of the specification. • SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before im-

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the

vendor feels that it enhances the product while another vendor may omit the same item.

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the

<span id="page-29-3"></span>**[FSR\_0001] The AUTOSAR Adaptive Platform shall provide safe initialization of hardware and**

*Description:* The AUTOSAR Adaptive Platform shall provide safe initialization of hardware

5

— AUTOSAR CONFIDENTIAL —

Safe initialization of the underlying hardware and the AUTOSAR Adaptive Platform functional cluster and services and the application software is required

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-29-1"></span>**6.2.1 Introduction**

based on [\[28\]](#page-5-10).

option provides.)

*Rationale:*

30 of 40

**software components** d

*Type:* draft

<span id="page-29-2"></span>**6.2.2 List of functional requirements**

words.

4

**[FSR\_0002] The AUTOSAR Adaptive Platform shall provide safe verification mechanisms of plat-**

The AUTOSAR Adaptive Platform shall provide safe verification mechanisms of

Due to the random hardware failures in the memory unit the data integrity is required to be verified to ensure no loss of data has occurred over time during

platform functional-clusters, applications, services and their respective

operation, stand-by or powered off and has not been tampered with.

**[FSR\_0003] The AUTOSAR Adaptive Platform shall check prerequisites and dependencies of**

*Description:* The AUTOSAR Adaptive Platform shall check prerequisites and dependencies

**[FSR\_0005] The AUTOSAR Adaptive Platform shall provide safe shutdown and termination of**

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

information, needs to be checked within the system

of AUTOSAR Adaptive Platform functional-clustersm applications and services

To Ensure intended functionality and verification of the configuration of functional-clusters, applications and services the prerequesites and dependencies, which among others are e.g. VIN, *(v)*ECU ID, version

**form functional-clusters, applications, services and their respective configuration data** d

Note: Not with respect to cybersecurity.

**AUTOSAR Adaptive Platform functional-clusters, applications and services** d

*Use Case:* [AP-FEAT-02](#page-15-6)

*Dependencies:* EM, UCM, PHM

–

configuration data

*Use Case:* [AP-FEAT-02,](#page-15-6) [AP-FEAT-06](#page-15-5)

*Use Case:* [AP-FEAT-02,](#page-15-6) [AP-FEAT-06](#page-15-5)

*Dependencies:* EM, UCM, PHM

–

*Dependencies:* EM, UCM, PHM

–

*AppliesTo:* AP

<span id="page-30-0"></span>c*[\(AP-SG-01,](#page-25-4) [AP-SG-02\)](#page-25-6)*

*Type:* draft

*AppliesTo:* AP

<span id="page-30-1"></span>c*[\(AP-SG-02,](#page-25-6) [AP-SG-03\)](#page-25-8)*

*Type:* draft

*AppliesTo:* AP

<span id="page-30-2"></span>c*[\(AP-SG-02,](#page-25-6) [AP-SG-03\)](#page-25-8)*

**application and services** d

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

31 of 40

*Description:* The AUTOSAR Adaptive Platform shall provide safe shutdown and termination

**[FSR\_0006] The AUTOSAR Adaptive Platform shall provide safe transition of states in an appli-**

*Description:* The AUTOSAR Adaptive Platform shall provide safe transition of states in an

*Rationale:* AUTOSAR Adaptive Platform is responsible for managing and monitoring the

**[FSR\_0008] The AUTOSAR Adaptive Platform shall provide safe resource management for the**

*Description:* The AUTOSAR Adaptive Platform shall provide safe resource management for

required and properly managed and authorized resource.

5

— AUTOSAR CONFIDENTIAL —

bandwidth, peripherals (like ADC, DAC, Timer) . . .

the AUTOSAR Adaptive Platform functional-clusters, applications and services

The functional clusters, applications and services of the AUTOSAR Adaptive Platform shall be ensured with adequate resources and availability to that resource in the expected time with sufficient freedom form interference. No unexpected or unhandled exception shall prevent access or delay access to a

Resources are - among other - CPU, runtime, memory consumption, net

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

Before termination of applications and services and/or shut-down of the AUTOSAR Adaptive integration or the whole ECU, the dependent applications have to be terminated properly in the right order to prevent conflicts or failures or unexpected behavior. Ensure safe degradation, fault evacuation and fault

of application and services

application/service life cycle

internal states of the application

**AUTOSAR Adaptive Platform functional-clusters, applications and services** d

containment.

*Use Case:* [AP-FEAT-01,](#page-15-4) [AP-FEAT-06](#page-15-5)

*Use Case:* [AP-FEAT-01,](#page-15-4) [AP-FEAT-06](#page-15-5)

–

–

*Type:* draft

*AppliesTo:* AP

<span id="page-31-1"></span>c*[\(AP-SG-01,](#page-25-4) [AP-SG-03\)](#page-25-8)*

**cation/service life cycle** d

*Type:* draft

*AppliesTo:* AP

*Type:* draft

*Use Case:* [AP-FEAT-01](#page-15-4)

*Supporting Material:*

<span id="page-31-0"></span>c*[\(AP-SG-01\)](#page-25-4)*

*Rationale:*

32 of 40

*Dependencies:* EM, SM, PHM

*Dependencies:* EM, SM, PHM

*Rationale:*

*Supporting Material:*

4

**[FSR\_0014] The AUTOSAR Adaptive Platform shall provide an interface for an application or**

*Description:* The AUTOSAR Adaptive Platform shall provide an interface for an application

*Rationale:* AUTOSAR Adaptive Platform shall provide a safe interface for exchange of

**[FSR\_0027] The AUTOSAR Adaptive Platform shall Prevent loss of a valid configuration** d

*Description:* The AUTOSAR Adaptive Platform shall prevent loss of a valid configuration

*Rationale:* AUTOSAR Adaptive Platform should provide mechanisms to switch back to the

**[FSR\_0028] The AUTOSAR Adaptive Platform shall provide dependable scheduling of AUTOSAR**

5

— AUTOSAR CONFIDENTIAL —

AUTOSAR Adaptive Platform functional-clusters, applications and services

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

*Description:* The AUTOSAR Adaptive Platform shall provide dependable scheduling of

or service to allow safe communication

information and managing access rights

*Use Case:* [AP-FEAT-03,](#page-15-8) [AP-FEAT-04,](#page-15-7) [AP-FEAT-05](#page-15-9)

latest working configuration

**Adaptive Platform functional-clusters, applications and services** d

*AppliesTo:* AP

*Supporting Material:*

*Dependencies:* EM, UCM, PHM

<span id="page-32-1"></span>c*[\(AP-SG-01,](#page-25-4) [AP-SG-02,](#page-25-6) [AP-SG-04\)](#page-25-10)*

*Type:* draft

*AppliesTo:* AP

*Type:* draft

*AppliesTo:* AP *Dependencies:* UCM

*Type:* draft

*Supporting Material:*

<span id="page-32-0"></span>c*[\(AP-SG-02\)](#page-25-6)*

33 of 40

*Supporting Material:*

<span id="page-32-2"></span>c*[\(AP-SG-04\)](#page-25-10)*

**service to allow safe communication** d

*Dependencies:* COM, S2S, E2E, PHM

–

*Use Case:* [AP-FEAT-02,](#page-15-6) [AP-FEAT-06](#page-15-5)

–

–

4

*Rationale:* Dependable scheduling is required to ensure the proper time-allocation for all the available functional-clusters, applications and services

**[FSR\_0030] The AUTOSAR Adaptive Platform shall provide safe program execution.** d

*Description:* The AUTOSAR Adaptive Platform shall provide safe program execution

user-applications and user-services.

Support of logical and temporal flow monitoring and detect if the program flow control is violated. The AUTOSAR Adaptive Platform shall offer support to detect and ensure that the program flow monitoring mechanisms are working

properly for the functional-cluster and services as well as for the

**[FSR\_0031] The AUTOSAR Adaptive Platform shall detect the program execution time violation** d

All the timing constraints of the functional-clusters, applications and services

Timing factors needs to be defined properly, e.g. expected program execution

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

*Description:* The AUTOSAR Adaptive Platform shall detect the program execution time

time, critical time-killing tasks, context switching time, etc.

**[FSR\_0037] The AUTOSAR Adaptive Platform shall prevent unexpected alteration of data** d

— AUTOSAR CONFIDENTIAL —

needs to be supervised and monitored.

*Use Case:* [AP-FEAT-01](#page-15-4)

*Dependencies:* EM, OS, PHM

–

*AppliesTo:* AP

<span id="page-33-0"></span>c*[\(AP-SG-01,](#page-25-4) [AP-SG-02\)](#page-25-6)*

*Type:* draft

*Use Case:* [AP-FEAT-01](#page-15-4)

*Dependencies:* EM, SM, OS, WDG, PHM

violation

*Use Case:* [AP-FEAT-01,](#page-15-4) [AP-FEAT-06](#page-15-5)

*Dependencies:* EM, SM, OS, PHM, WDG

–

–

*AppliesTo:* AP

*Type:* draft

*AppliesTo:* AP

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-33-1"></span>c*[\(AP-SG-01\)](#page-25-4)*

*Rationale:*

*Supporting Material:*

<span id="page-33-2"></span>c*[\(AP-SG-01\)](#page-25-4)*

34 of 40

*Type:* draft

*Use Case:* [AP-FEAT-06](#page-15-5)

c*[\(AP-SG-02,](#page-25-6) [AP-SG-03,](#page-25-8) [AP-SG-04\)](#page-25-10)*

*AppliesTo:* AP

and protected.

*Dependencies:* COM, S2S, E2E, PHM, IAM

–

*Rationale:*

*Supporting Material:*

35 of 40

*Description:* The AUTOSAR Adaptive Platform shall prevent unexpected alteration of data

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

Note: Not with respect to cybersecurity

Due to the random hardware failures in the memory unit the data integrity is required to be verified to ensure no alteration to data has occurred over time during operation, stand-by or powered off and has not been tampered with. To achieve freedom from interference, the access to data needs to be managed

<span id="page-35-0"></span>**6.3 Functional Safety Artifacts**

<span id="page-35-1"></span>**6.3.1 AP-SG-01**

**criticality**

EM, PHM, SM

<span id="page-35-2"></span>**6.3.2 AP-SG-02**

EM, PHM UCM, PER

<span id="page-35-3"></span>**6.3.3 AP-SG-03**

**mixed criticality**

<span id="page-35-4"></span>**6.3.4 AP-SG-04**

COM, PHM

36 of 40

UCM, PHM, COM[E2E], IAM, PER

artifact of the AUTOSAR Adaptive Platform have been identified:

**Ensure correct configuration, maintenance during entire driving cycle**

**Ensure correct exchange (transmission and reception) of information**

Based on the Hazard Analysis, the Safety Goals and the Functional Safety Requirements the following

**Ensure correct computation, execution and execution order of multiple applications with mixed**

**Ensure correct update and upgrade of multiple platform and non-platform applications with**

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-36-1"></span><span id="page-36-0"></span>**A Abbreviations**

**Abbreviation Description** 1oo2 one out of two 2oo2 two out of two 2oo3 two out of three

AD Automated Driving

BSW Basic Software (CP) CAN Controller Area Network

AP AUTOSAR Adaptive Platform

ADS Automated Driving Systems

ADAS Advanced Driver Assistance System

ASIL Automotive Safety Integrity Level

CCA Common Cause Failure Analysis CM Communication (AP functional cluster)

CP AUTOSAR Classic Platform DFA Dependent Failure Analysis DIN Deutsches Institut fÃ<sup>1</sup>

DMR Dual Modular Redundancy FO AUTOSAR Foundation

ECC Error Correction Code ECU Electronic Control Unit

FTTI Fault Tolerant Time Interval FSC Function Safety Concept FSR Functional Safety Requirement

HAD Highly Automated Driving HSM Hardware Security Module

E2E End-to-End

FIT Failures In Time

HA Hazard

HW Hardware

MAL Malfunction

IC Integrated Circuit IDef Item Definition

FSM Functional Safety Management FSM Review Functional Safety Milestone Review

ARA AUTOSAR Runtime for Adaptive Applications

CAN-FD Controller Area Network with Flexible Data-Rate

4

EEPROM Electrically Erasable Programmable Read-Only Memory

IAM Identity and Access Management (AP functional cluster)

PHM Platform Health Management (AP functional cluster)

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ISO International Standardization Organization

MM Methods and Methodology (AP) MMU Memory Management Unit MTBF Meant Time Between Failure MTTF Mean Time To Failure NvM Non-volatile Memory OS Operating System

pdf Probability density function

QM Quality Management RAM Random-Access Memory REST Representational State Transfer

37 of 40

PER Persistency (AP functional cluster)

PMIC Power Management Integrated Circuit

EM Execution Management (AP functional cluster)

r Normung

ROM Read-Only Memory

SOP Start of Production

uC Microcontroller (µC)

TMR Triple Modular Redundancy TPM Trusted Platform Module TSC Technical Safety Concept TSR Technical Safety Requirement

STL Self-Test Library

SW Software

vECU virtual ECU

Wdg Watchdog

38 of 40

VM Virtual Machine

VMM Virtual Machine Monitor

SOME/IP Service Oriented Middleware Over Ethernet / Internet Protocol

UCM Update and Configuration Management (AP functional cluster)

**Table A.1: List of Abbreviations**

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

SRS Safety Requirement Specification + Design Description

uP Microprocessor (µP) or Application-Processor

VFB Virtual Functional Bus (AUTOSAR Classic Platform)

SG Safety Goal SoC System on a Chip

All technical terms used throughout this document - except the ones listed here - can be found in the

**Accident** An unfortunate incident that happens unexpectedly and unintentionally, typically resulting in

**ASIL capability** Capability of an item or an element to meet assumed safety requirements assigned

**Context Switching Time** The time consumed by the CPU in switching from one process or thread to

**Cybersecurity** A set of techniques used to protect the integrity of networks, programs and data from

**Data Integrity** Data integrity is the maintenance of, and the assurance of the accuracy and consistency of, data over its entire life-cycle and is a critical aspect to the design, implementation and usage

**Memory Management Unit** Hardware element that handles virtual memory, memory translation and

**Mixed criticality** A system or partition contains, schedules and executes software components like AUTOSAR Adaptive Applications according to different ASIL Levels at the same time

**Virtual ECU** A virtual ECU is a logical, almost independent, integration package of an AUTOSAR Adaptive Platform which could be deployed in a well partitioned system, e.g. a virtual machine on top

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

a loss of some kind, such as injury, death or equipment damage

**Checksum** A value used to verify the integrity of a data stored or transmitted

attack, damage or unauthorized access. → *Security*

of any system which stores, processes, or retrieves data.[\[29\]](#page-5-11)

<span id="page-38-0"></span>**B Glossary**

with a given ASIL

caching operations

of a hypervisor

39 of 40

another

official AUTOSAR Glossary [\[3\]](#page-4-2) or ISO 26262 [\[1\]](#page-4-0).

[1 Relationship of item, system, component, hardware part and software unit, Figure 3 -](#page-7-0)

[1.1 Considered chapters of ISO 26262, Overview of the ISO 26262 series of standards, Fig-](#page-10-0)

[ISO 26262-10 \[1\]](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[ure 1 - ISO 26262-1 \[1\]](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Structure of safety requirements and mapping to this Document, based on ISO 26262 \[1\]](#page-11-0) 12 [1.3 Hierarchy of safety goals and functional safety requirements](#page-12-3) . . . . . . . . . . . . . . . . . 13 [2.1 AUTOSAR Classic Platform layered architecture \[6\]](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [2.2 AUTOSAR Adaptive Platform layered architecture \[6\]](#page-14-2) . . . . . . . . . . . . . . . . . . . . . 15 [3.1 Exemplary simplified vehicle system](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2 Systematic redundancy](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.3 Decomposition with safety checker](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.4 Exemplary draft of a simple ECU design](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.5 Exemplary draft of a simple MCU design](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.6 AUTOSAR Adaptive Platform functional block](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24

[2.1 Top Level Safety Feature Requests](#page-15-10) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1 Top Level Hazards and Malfunctions](#page-25-13) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [5.1 Top Level Safety Requirements](#page-25-14) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [5.2 Hazards and derived safety requirements](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.1 List of Abbreviations](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**List of Figures**

**List of Tables**

40 of 40