**Document Title** Explanation of Safety Overview

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 895

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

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

2 of 33

writing from the publisher.

[1 Introduction](#page-8-0) 9

[2 Objectives of Adaptive AUTOSAR](#page-10-0) 11

[3 System Description](#page-15-0) 16

[3.1 Item Under Investigation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.1 ECU](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.2 Microprocessor](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.1.3 HW Accelerator](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2 AUTOSAR Adaptive Platform Architecture Overview](#page-17-1) . . . . . . . . . . 18 [3.2.1 AUTOSAR Adaptive Platform Architecture](#page-17-2) . . . . . . . . . . . 18 [3.2.2 AUTOSAR Adaptive Platform Functional Cluster](#page-17-3) . . . . . . . 18 [3.3 Functional Safety Mechanisms](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [3.3.1 Memory Partitioning](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19 [3.3.1.1 Fault Models](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [3.3.1.2 Description](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [3.3.1.3 Applications and Services](#page-19-2) . . . . . . . . . . . . . . . 20 [3.3.1.4 Memory Partitioning within application software](#page-20-0) . . . 21

[3.4 Hardware and Software Fault Considerations](#page-21-0) . . . . . . . . . . . . . . 22 [3.4.1 Hardware Faults and Safety Measures](#page-21-1) . . . . . . . . . . . . 22 [3.4.2 Software Faults and Safety Measures](#page-22-0) . . . . . . . . . . . . . 23

[4 Hazard Analysis and Risk Assessment & Safety Goals](#page-24-0) 25

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

[4.1 Top Level Safety Feature Requests](#page-24-1) . . . . . . . . . . . . . . . . . . . . 25 [4.2 Top Level Safety Goals](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.3 Top Level Hazards and Malfunctions](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [4.4 AUTOSAR Adaptive Platform Supported Failure Modes Targets](#page-25-1) . . . . 26 [4.5 Potential product safety rating or metrics](#page-25-2) . . . . . . . . . . . . . . . . . 26 [4.6 Dangerous Failures](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[2.1 Design Objectives](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Scenarios](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.3 Example Scenario: HAD](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.3.1 AUTOSAR Adaptive Platform features](#page-11-1) . . . . . . . . . . . . . 12 [2.3.2 Target HW](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.3.3 HW capabilities](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.3.3.1 Hypervisor](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.3.4 Safety Decomposition Strategies](#page-13-1) . . . . . . . . . . . . . . . . 14 [2.3.4.1 Safety Checker](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14 [2.3.4.2 Self-Test-Library](#page-13-3) . . . . . . . . . . . . . . . . . . . . 14 [2.3.4.3 SW Lockstep](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [2.3.5 Security Capabilities](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . 15

[1.1 Motivation](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.2 Scope](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.3 Intended Audience](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

[4.7 Safe States](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.8 Fault-tolerant time interval](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.9 Failure metrics](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[5 Functional Safety Concept](#page-28-0) 29

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

[quirements](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [5.1.1 Correct Execution \(AP-SG-01\)](#page-28-2) . . . . . . . . . . . . . . . . . 29 [5.1.2 Safe Communication](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [5.1.3 Safe Storage](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [5.1.4 Safe Configuration and Update](#page-30-1) . . . . . . . . . . . . . . . . . 31

[5.1 Derived AUTOSAR Adaptive Platform top level functional safety re-](#page-28-1)

**Bibliography**

<span id="page-4-0"></span>[1] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-4-2"></span>[3] AUTOSAR Introduction

<http://www.iso.org>

<span id="page-4-5"></span>[6] Utilization of Crypto Services

<span id="page-4-8"></span>[9] Specification of Platform Types

<span id="page-4-10"></span>[11] Explanation of ara::com API

<span id="page-4-11"></span>[12] Specification of Persistency

AUTOSAR\_SWS\_REST

5 of 33

AUTOSAR\_SWS\_TimeSync

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_EXP\_ARAComAPI

AUTOSAR\_SWS\_Persistency

AUTOSAR\_SWS\_HealthManagement

<span id="page-4-14"></span>[15] Specification of RESTful communication

<span id="page-4-13"></span>[14] Specification of Identity and Access Management

AUTOSAR\_SWS\_IdentityAndAccessManagement

<span id="page-4-15"></span>[16] Specification of Time Synchronization for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-4-16"></span>[17] Specification of Log and Trace for Adaptive Platform

AUTOSAR\_SWS\_AdaptiveLogAndTrace

<span id="page-4-9"></span>[10] Specification of Execution Management

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-4-1"></span>[2] Layered Software Architecture

AUTOSAR\_Introduction.pdf

<span id="page-4-3"></span>[4] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_EXP\_UtilizationOfCryptoServices

AUTOSAR\_EXP\_ParallelProcessingGuidelines

<span id="page-4-12"></span>[13] Specification of Health Management for Adaptive Platform

<span id="page-4-6"></span>[7] Specification of Operating System Interface AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-4-4"></span>[5] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

<span id="page-4-7"></span>[8] Design guidelines for using parallel processing technologies on Adaptive Platform

<span id="page-5-0"></span>[18] Specification of Crypto Interface

AUTOSAR\_SWS\_CryptoInterface

AUTOSAR\_SWS\_ECUStateManager

<span id="page-5-2"></span>[20] Specification of Diagnostic Communication Manager

AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-5-4"></span>[22] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-5-6"></span>[24] Mapping mixed-criticality applications on multi-core architectures

<span id="page-5-7"></span>[25] Specification of SW-C End-to-End Communication Protection Library

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

<span id="page-5-3"></span>[21] Specification of Network Management Interface

AUTOSAR\_SWS\_DiagnosticCommunicationManager

<span id="page-5-1"></span>[19] Specification of ECU State Manager

<span id="page-5-5"></span>[23] Methodology for Adaptive Platform

AUTOSAR\_SWS\_E2ELibrary

<span id="page-5-8"></span>[26] Requirements on E2E AUTOSAR\_RS\_E2E

6 of 33

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-5-9"></span>[27] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

**Known Limitations**

The chapter [5](#page-28-0)

final. The chapters

**No ASIL ratings**

7 of 33

• Technical Safety Concept

are scheduled for the later releases.

• Validation of Safety requirements

**SEooC according to ISO26262 part 10**

architecture is to enable and support systems up to ASIL-D.

• Safety Requirements

AUTOSAR specifications may contain exemplary items, like exemplary reference models, use-cases, scenarios, and/or references to exemplary technical solutions, devices, processes or software. Any such exemplary items are contained in the specifications for illustration purposes only, and they themselves are not part of the AUTOSAR standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR conformance of products actually implementing such exemplary items, imply that intellectual property rights covering such exemplary items are licensed under

• Functional Safety Concept and initial Functional Safety Requirements

is still in development and open discussion and should not be considered mature or

Whether the AUTOSAR Adaptive Platform architecture definition itself can be considered being a SEooC according to ISO26262 part 10 is still not verified yet. Either way, following the ISO26262 part 10 SEooC definition as a guideline for this document to create reusable content and similarities to a proper "Safety Manual" could be considered as an agreeable starting point. The safety goal of the AUTOSAR Adaptive Platform

The AUTOSAR consortium, especially the Adaptive AUTOSAR workgroups are only providing an architecture definition, descriptions of the functional blocks and - in the best case - a *proof of concept* implementation, it is not possible to add concrete ASIL ratings to each architectural item in this scope. It is only possible to give the reader and final user some hints on how to combine the architectural items to achieve a safe architecture in his own very specific context: considering the underlying hardware, the

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

products safety goals and metrics as well as the development processes.

the same rules as applicable to the AUTOSAR Standard.

This document might not cover all possible scenarios in which the AUTOSAR Adaptive Platform could be used. The safety related requirements are derived from some specific use cases and to the best knowledge of all the members of the Adaptive AUTOSAR

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**Completeness**

8 of 33

workgroups, contributers and reviewers.

Functional safety is a system characteristic which is taken into account from the beginning, as it may influence system and software architectural design decisions. Therefore, the AUTOSAR Adaptive Platform specifications include requirements related to functional safety. Aspects such as complexity of the system design can be relevant for

Software is one parameter that can influence complexity on system level. New techniques and concepts for software development can be used in order to minimize complexity and therefore can ease the achievement of functional safety. AUTOSAR Adaptive Platform supports the development of safety-related systems by offering safety

However, AUTOSAR Adaptive Platform is not a complete safe solution. The objective of this safety overview is to derive safety requirements from the top level safety goals and assumed use-cases to allocate them to the architectural elements of the item, or to any external measures. The use of the AUTOSAR Adaptive Platform does not imply ISO26262 part 10 compliance. It is still possible to build unsafe systems using the AUTOSAR safety measures and mechanisms. The Architecture of the AUTOSAR Adaptive Platform can only be considered to be an Safety Element out of Context

Information about AUTOSAR Adaptive Platform functional safety mechanisms and measures is currently distributed throughout the referenced documentation. Unless one knows how functional safety mechanisms are supported and where the necessary information is specifically located, it is difficult to evaluate how a safety-relevant system can be implemented using AUTOSAR efficiently. This explanatory document summarizes the key points related to functional safety in AUTOSAR and explains how

This document shall be explanatory and help the functional safety engineer to identify functional safety related topics within the AUTOSAR Adaptive Platform. The content of

• AUTOSAR Adaptive Platform objectives, use-cases and scenarios

• Functional Safety Concept and initial Functional Safety Requirements

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

the achievement of functional safety in the automotive field.

the functional safety mechanisms and measures can be used.

this document is structured into separate chapters as follows:

• System definition and context

• Top Level Safety Goals

<span id="page-8-0"></span>**1 Introduction**

measures and mechanisms.

(SEooC).

<span id="page-8-2"></span>**1.2 Scope**

9 of 33

<span id="page-8-1"></span>**1.1 Motivation**

<span id="page-9-0"></span>**1.3 Intended Audience**

analysis.

10 of 33

This document gives an overview of the functional safety measures and mechanisms of the AUTOSAR Adaptive Platform and their implementation to those involved in the development of safety-relevant (ECU) systems. Therefore, this document is intended for the users of the AUTOSAR Adaptive Platform, including people involved in safety

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

(Virtual) Machine / Hardware

<span id="page-10-3"></span>**(b) AUTOSAR Adaptive Platform**

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

AUTOSAR Runtime for Adaptive Applications

AUTOSAR Adaptive Services

<span id="page-10-0"></span>**2 Objectives of Adaptive AUTOSAR**

AUTOSAR Classic Platform architecture in [\[1\]](#page-4-0)[\[2\]](#page-4-1).

Microcontroller Microcontroller Abstraction Layer ECU Abstraction Layer

**(a) AUTOSAR Classic Platform**

<span id="page-10-2"></span>**2.2 Scenarios**

• Gateways

• etc.

11 of 33

• Body-Domain Controller

• Infotainment-systems

Services Layer Runtime Environment Application Layer

The overall design objectives of the AUTOSAR Adaptive Platform are similar to those of the well known and established AUTOSAR Classic Platform. The AUTOSAR Adaptive Platform is still providing an abstraction layer for the software developers AUTOSAR Runtime for Adaptive Applications (ARA) so that AUTOSAR Adaptive Platform applications could be exchanged between ECUs and developed, from a systematic viewpoint similar to the AUTOSAR Classic Platform BSW and VFB Layer - as it is described in

<span id="page-10-4"></span>**Figure 2.1: AUTOSAR layered architectures [\[3\]](#page-4-2)**

Scenarios for the AUTOSAR Adaptive Platform are in particular - but not only - auto-

To resolve the requirements for more processing power for image and sensor processing, multi-sensor data-fusion or machine-learning as well as enhanced multimedia capabilities like 2D/3D graphics acceleration, video and audio processing the AUTOSAR Adaptive Platform shall support high performance computation units and accelerators.

The second major objective is to allow dynamic software upgrades and more flexible

The third - and for the functional safety engineer most important - objective is the capability to execute applications with mixed criticality, from QM to ASIL-D within one partition while maintaining freedom from interference. If the System contains several

— AUTOSAR CONFIDENTIAL —

development and deployment of applications and services within the vehicle.

• Autonomous Driving (from driver assistance to fully autonomous driving)

AUTOSAR Adaptive Foundation

Complex Drivers

motive grade electronic control units from the following domains:

<span id="page-10-1"></span>**2.1 Design Objectives**

partitions, which may not even be ISO26262 compliant at all, like infotainment-systems, freedom from interference is still required but **not** within the scope of the AUTOSAR

For more details regarding the objectives of AUTOSAR especially the AUTOSAR Adaptive Platform please have a look into the AUTOSAR Introduction presentation [\[3\]](#page-4-2) and

The Highly Autonomous Driving (HAD) scenario has been chosen to investigate the safety capabilities of the AUTOSAR Adaptive Platform. This scenario does not only cover the requirement for high performance computing and dynamic software updates but also the corresponding highest safety case: ASIL-D according to ISO26262 [\[5\]](#page-4-4). The system design on vehicle level is assumed to contain several sensors (e.g. odometry, GPS) or Sensor-ECUs (e.g. radar, lidar, vision). The vehicle is expected to have at least one ADAS-ECU for the AD functionality where adaptive AUTOSAR could be integrated, not only on that ADAS-ECU, but also on the Sensor-ECUs or any other

The HAD scenario and the resulting HAD-applications require the following capabilities from the underlining AUTOSAR Adaptive Platform Foundation Libraries and Services

• runtime behavior monitoring: processing time, bus load, memory consumption,

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

as shown in figure [2.1b](#page-10-3) - besides the specialized HAD applications of course:

the explanatory AUTOSAR Adaptive Platform Design document [\[4\]](#page-4-3).

Adaptive Platform architecture and standards.

<span id="page-11-0"></span>**2.3 Example Scenario: HAD**

before mentioned domain controller.

• safe and secure boot

etc.

12 of 33

• execution of applications

• scheduling of applications

• access to application data

• update of deployed applications

• deployment of new applications

• persistent data storage

• system monitoring

<span id="page-11-1"></span>**2.3.1 AUTOSAR Adaptive Platform features**

• application state management: start, stop, halt, etc.

• configuration of ECU and application data

> ECU2: HAD-ECU ASIL B(D)

ECU2: SAFETY-ECU ASIL D(D)

:SENSOR :SENSOR

**(b) Systematic redundancy**

:SENSOR :SENSOR

<span id="page-12-2"></span>**(c) Decomposition with safety checker**

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ECU1: HAD-ECU ASIL B(D)

ECU1: HAD-ECU QM(D)

• send and receive messages through vehicle networks: e.g CAN, CAN-FD,

This feature list is not only related to the mentioned HAD scenario and could be applied to other domain specific ECUs too and comes so far without any further deep

At the time of the initial definition of the AUTOSAR Adaptive Platform typical high performance processing units are not always reaching the safety rating of ASIL-D by itself, therefore several simple systematic designs have been considered to be able to reach ASIL-B or ASIL-D by proper decomposition. The AUTOSAR Adaptive Platform architecture can only support the actual System or Hardware developer to achieve the

<span id="page-12-3"></span>**Figure 2.2: Systematic approaches on vehicle level**

The system design is **not** part of the AUTOSAR Adaptive Platform specification but both options are valid use-cases. It is up to the product developer to choose an proper

Memory Protection mechanisms, Error-Correction and Built-In Self-Tests are required HW capabilities from the known AUTOSAR Classic Platform world to achieve a safety

— AUTOSAR CONFIDENTIAL —

FlexRay, ETH

<span id="page-12-0"></span>**2.3.2 Target HW**

specific safety targets.

application and safety analysis on these topics.

«block» **VEHICLE**

**(a) Exemplary simplified vehicle system**

system design to achieve the safety goals.

«block» **SENSOR**

> «block» **SAFETY-ECU**

«block» **HAD-ECU**

<span id="page-12-1"></span>**2.3.3 HW capabilities**

rating.

To support proper partitioning for mixed criticality or to be able to execute non ISO26262 compliant software on the same system a well established feature like virtual machine monitor (VMM) or hypervisor could be used, see figure [2.3.](#page-13-4) The hypervisor should utilize special hardware capabilities to achieve the optimal performance ratings for e.g. safety, security and domain specific guests, like HAD. The safety classification

**HW**

<span id="page-13-4"></span>**Figure 2.3: Virtual Machine Monitor / Hypervisor / Microkernel**

This usage scenario is within the objectives of the AUTOSAR Adaptive Platform but

To achieve the targeted ASIL rating an optimal software decomposition could be considered. Therefore a software component could be split into safety related and nonsafety related parts or a mechanism known as *Software Lockstep* as described in sec-

A safety decomposition strategy could be to integrate the control flow or an value checker on a dedicated safety island. This could be a special safety ECU, a safety processor or safety partition on the same IC (SoC). Properly authenticated and with end-to-end (E2E) protection a status flag or values could be sent to this safety checker,

In some cases a self-test library (STL) is required to be scheduled properly to test if the hardware is still working within the right boundaries and if the internal hardware or

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

not part of its architectural specification as seen in [2.1](#page-10-4) and further in [3.3.](#page-17-4)

<span id="page-13-1"></span>**2.3.4 Safety Decomposition Strategies**

which decides if the result matches the expectations [2.2c.](#page-12-2)

tion [2.3.4.3](#page-14-0) could be used on.

<span id="page-13-2"></span>**2.3.4.1 Safety Checker**

<span id="page-13-3"></span>**2.3.4.2 Self-Test-Library**

14 of 33

**VMM / Hypervisor / Microkernel**

of the hypervisor must be equal to the highest ASIL rating on the layers above.

Security Safety ADAS

<span id="page-13-0"></span>**2.3.3.1 Hypervisor**

:Core (QM) :Core (ASIL-D)

Instance A

Instance A\*

QualifyResult()

Safety Checker

QualifyResult()

**(b) repeated execution**

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

software mechanisms are still active and working. Typically such an STL can be implemented as a normal AUTOSAR Adaptive Platform application and scheduled within

SW Lockstep could be required if an application needs to be executed on a HW which does not support the same classification and proper a ASIL decomposition is not possible (e.g. to achieve HW independent deployment). The easiest solution is just to run the application delayed on different cores, and therefore it is a scheduling strategy and a small extension to the applications might be required: the voting system. Such a *voter* or safety-checker shall control if both applications came to the same conclusion

the Fault Tolerant Time Interval (FTTI).

:Core (QM) :Core (QM) :Core (ASIL-D)

**(a) simultaneous execution**

Instance A\*

QualifyResult() Safety

Checker

<span id="page-14-2"></span>**Figure 2.4: Safe scheduling**

For autonomous driving security is expected to have a greater impact than in the past. Not only that communication channels and communication partners needs to be authenticated and verified, they also need to be safe. The security related topics of the AUTOSAR Adaptive Platform can be found in [\[6\]](#page-4-5). Some security related features are:

• authentication of communication partners within the vehicle network as well as

— AUTOSAR CONFIDENTIAL —

<span id="page-14-0"></span>**2.3.4.3 SW Lockstep**

within the expected time.

Instance A

QualifyResult()

<span id="page-14-1"></span>**2.3.5 Security Capabilities**

with the off-board world

• secure key exchange

• secure key storage

• secure boot

<span id="page-15-0"></span>**3 System Description**

<span id="page-15-1"></span>**3.1 Item Under Investigation**

a vehicle bus like Ethernet, CAN or FlexRay.

VIN

WakeUp

PMIC

Temp

Wdg

ture.

ASIL rating.

<span id="page-15-2"></span>**3.1.1 ECU**

16 of 33

The Item under investigation in this explanatory document is the AUTOSAR Adaptive Platform Architecture running in a context roughly described in the previous chapter. Since the AUTOSAR Adaptive Platform Architecture will eventually be a piece of software declared as a SEooC, the platform it will be executed on needs to be investigated too, in order to derive some safety requirements which will finally be satisfied by software features as described and defined in the AUTOSAR Adaptive Platform architec-

Modern ECUs contain highly modular embedded software, which can consist of both non-safety-related and safety-related software components, which perform functions with different ASIL ratings. According to ISO 26262, if the embedded software consists of software components with different ASIL ratings, then either the entire software must be developed according to the highest ASIL, or freedom from interference shall be ensured for software components with a higher ASIL rating from elements with a lower

In a typical safety compliant ECU it can be assumed that, besides an microprocessor (uP or SoC) dynamic and persistent memory, it will be equipped with a Power Management Integrated Circuit (PMIC), Watchdog and some on-board-sensors or drivers as well as several input output channels, e.g. digital, analog or for communication via

AI

AO

DI

SO

SoC

LineDrv

RAM

<span id="page-15-3"></span>**Figure 3.1: Exemplary draft of a common simple ECU design**

— AUTOSAR CONFIDENTIAL —

NvM

Tr

BUS A

BUS B

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

Phy

Some simple on-board safety measures are:

• power monitoring (voltage and current)

• temperature monitoring

• input/output control

<span id="page-16-0"></span>**3.1.2 Microprocessor**

• alive monitoring (Watchdog)

Analog IO Timer

actual HW designs (as of 2018).

17 of 33

• regulated and controlled power management

A Microprocessor design could look like shown in figure [3.2](#page-16-1)

uP uC

Wdg

If the controller or the running software is not trustworthy anymore, e.g. if voltage levels are not stable or the watchdog has triggered, the line driver and the Transceivers might

be disabled, to achieve the Fail-Silent behavior without software interaction.

RAM

Flash

HSM

FLASH

RAM

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

COM Digital IO

<span id="page-16-1"></span>**Figure 3.2: Exemplary draft of a common simple MCU design**

A typical microprocessor suited for the AUTOSAR Adaptive Platform might contain several performance processing cores (uP) a Hardware Security Module (HSM) and in some cases also a peripheral micro-controller core (uC). The HSM and uC could be typical general purpose controller and be user-programmable or equipped with a firmware from the vendor. The main target for the AUTOSAR Adaptive Platform is the performance processor. The peripherals may or may not be accessible through the uP, peripheral access is not standardized in the AUTOSAR Adaptive Platform. The only HW requirements from the AUTOSAR Adaptive Platform are indirectly defined trough the OS, which shall provide multi-process support for isolation of applications and therefore requires a Memory Management Unit (MMU) according to [\[7\]](#page-4-6). If the ECU shall communicate with other ECUs support for Ethernet is intended with the SOME/IP protocol. External Flash and RAM is not directly required, but common practice in

— AUTOSAR CONFIDENTIAL —

Peripherals

Hardware accelerators and parallel processing is respected within the of the AUTOSAR Adaptive Platform architecture. For more Information regarding this topic please read the "Design guidelines for using parallel processing technologies on Adaptive Platform [\[8\]](#page-4-7)". The software development process and the required SW mechanisms for a hardware accelerator are basically the same as for the typical Microprocessor. There shall be mechanisms to check if SW routines are scheduled correctly, the computations are

The layered architecture of the AUTOSAR Adaptive Platform is shown in [3.3](#page-17-4) and can

<span id="page-17-1"></span>**3.2 AUTOSAR Adaptive Platform Architecture Overview**

3. User Applications (Adaptive Applications and Non-Platform Services)

<span id="page-17-4"></span>(Virtual) Machine / Container / Hardware

AUTOSAR Adaptive Platform has several requirements regarding the OS.

**ara::crypto** Cryptography

**Figure 3.3: AUTOSAR Adaptive Platform functional blocks**

The operating system (OS) itself is not directly part of the architecture, but the

The AUTOSAR Adaptive Platform functional cluster of the **Foundation Library** are

— AUTOSAR CONFIDENTIAL —

**ara::log** Logging & Tracing

Adaptive Application

> **ara::state service** State Management

**ara::s2s service** Signal to Service Mapping

**ASW::XYZ** Non-PF Service

> **ara::diag service** Diagnostics

**ara::nm service** Network Management

**ara::ucm service** Update and Configuration Management

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**API** Func. Cluster

**SERVICE** Func. Cluster

**SERVICE** Non-PF Service

Legend

**ASW::ABC** Non-PF Service

<span id="page-17-0"></span>**3.1.3 HW Accelerator**

correct and the control flow shall be monitorable.

<span id="page-17-2"></span>**3.2.1 AUTOSAR Adaptive Platform Architecture**

2. AUTOSAR Adaptive Platform Services

AUTOSAR Runtime for Adaptive Applications (ARA)

**ara::com** Communication Mgnt.

> IPC (local) DDS

**ara::core** Core Types

Adaptive Application

User Applications

SOME/IP

18 of 33

**ara::exec** Execution Mgnt.

**POSIX PSE51 / C++ STL** Operating System

**ara::rest** RESTful **ara::per** Persistency

Adaptive Application

be divided into three main parts as described in figure [2.1b](#page-10-3)

1. AUTOSAR Adaptive Platform Foundation Libraries

**ara::phm** Platform Health Mgnt.

**ara::iam** Identity Access Mgnt.

<span id="page-17-3"></span>**3.2.2 AUTOSAR Adaptive Platform Functional Cluster**

**ara::time** Time Synchronization

Adaptive Application

ara::core Core Types [\[9\]](#page-4-8)

ara::per Persistency [\[12\]](#page-4-11)

ara::exec Execution Management [\[10\]](#page-4-9)

ara::com Communication Management [\[11\]](#page-4-10)

ara::phm Platform Health Management [\[13\]](#page-4-12) ara::iam Identity Access Management [\[14\]](#page-4-13) ara::rest RESTful communication [\[15\]](#page-4-14) ara::time Time Synchronization [\[16\]](#page-4-15) ara::log Logging & Tracing [\[17\]](#page-4-16) ara::crypto Cryptography [\[18\]](#page-5-0)

The functional cluster of the **Foundation Services** are

ara::ucm Update and Configuration Management [\[22\]](#page-5-4)

The detailed description for the AUTOSAR Adaptive Platform modules can be found in the respective specialized documents. A summary is also part of the "Explanation of

Furthermore, the ISO26262 standard provides examples for faults, which cause inter-

A modular implementation of embedded systems that consists of both safety-related software components of different ASIL or of safety-related and non-safety-related software components is facilitated by AUTOSAR features that support freedom from interference between such software components. AUTOSAR Adaptive Platform applications or services, which are developed according to a low ASIL rating may interfere by wrongfully accessing memory regions of software components with a higher ASIL

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

ference between software components. The faults are grouped as follows:

ara::state State Management [\[19\]](#page-5-1)

ara::s2s Signal to Service mapping ara::nm Network Management [\[21\]](#page-5-3)

<span id="page-18-0"></span>**3.3 Functional Safety Mechanisms**

• Authentication of applications and services

ara::diag Diagnostics [\[20\]](#page-5-2)

Adaptive Platform Design [\[4\]](#page-4-3)"

• Memory

• Timing

19 of 33

• Execution

• Exchange of Information

• Rights Management

<span id="page-18-1"></span>**3.3.1 Memory Partitioning**

rating. An execution of applications in separate memory regions or memory partitions supports the prevention of such memory access violations. The features described in this chapter are part of the OS and the ExecutionManager functionality, which are required to enable groups of applications or services to run in separate memory partitions, in order to provide freedom from interference to and from other applications or

According to ISO26262, the following memory-related effects of faults can be consid-

The functional safety mechanism memory partitioning provides protection by means of restricting access to memory and memory-mapped hardware. Memory partitioning means that Applications reside in different memory areas (partitions) that are protected from each other. In particular, code executing in one partition cannot modify memory of a different partition. Moreover, memory partitioning enables to protect read-only memory segments (e.g. code execution), as well as to protect memory-mapped hardware. The memory partitioning and user/supervisor-modes related features address the following goal: Supporting freedom from interference between software components by means of memory partitioning (e.g. memory-related faults in applications do not propagate to other software modules and applications executed in user-mode have restricted

Memory partitioning is provided by the VMM, the OS and HW through the MMU and VM-tags. The POSIX process and thread model will use the MMU to create an virtual

During the course of this chapter, this extension will be described as the relationship of Processes, Threads and Applications in the context of the AUTOSAR Methodology

In the AUTOSAR Adaptive Platform architecture, Adaptive Applications make use of the AUTOSAR Adaptive Platform Foundation Libraries and Services Layer. By including the interfaces to the AUTOSAR Adaptive Platform Foundation Libraries and Ser-

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• Read or write access to memory allocated to another software element.

ered as a cause for interference between software components:

access to CPU instructions like e.g. reconfiguration).

services.

<span id="page-19-0"></span>**3.3.1.1 Fault Models**

<span id="page-19-1"></span>**3.3.1.2 Description**

<span id="page-19-2"></span>**3.3.1.3 Applications and Services**

address space.

[\[23\]](#page-5-5).

20 of 33

• Corruption of content.

*MMU physical space*

.stack *virtual space*

···

.heap .data .text

.stack *virtual space*

···

.heap .data .text

**(b) Virtual/Physical Address Space**

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

0x00

0xff

0x00

vices Adaptive Applications can access and use the functional clusters provided by the

Adaptive Applications are intended to be hardware-independent, so that they can be integrated or deployed on any available ECU. To facilitate the inter- and intra-ECU information exchange, AUTOSAR Adaptive Platform application can communicate ex-

AUTOSAR Adaptive Platform application contain a number of functions and variables, which provide the internal functionality. The internal structure of an AUTOSAR Adaptive Platform application, its variables and function calls, is hidden from the public view. Inter process communication (IPC) can be realized through the ara::com, services or

AUTOSAR Adaptive Platform applications are executed cyclically or event-driven. Various scheduling mechanisms like Round Robin (RR), First-In-First-Out (FIFO) or Dead-

Application Software in an AUTOSAR ECU can consist of safety-related and nonsafety-related applications or services. Freedom from interference between applications, processes and threads with different ASIL ratings shall be ensured according to

— AUTOSAR CONFIDENTIAL —

AUTOSAR Adaptive Platform Foundation Libraries and Services.

0xff

0x00

0xff

**Process I**

.text .data .heap

**Threads**

.stack .stack .stack

**1 ... N**

**Process K**

.text .data .heap

**Threads**

.stack .stack .stack

**1 ... M**

**(a) Process and Thread Model**

clusively over the provided interfaces of ara::com

line could be used to achieve the intended runtime behavior.

<span id="page-20-0"></span>**3.3.1.4 Memory Partitioning within application software**

via RESTful communication.

the requirements of ISO26262.

AUTOSAR Adaptive Platform applications can consist of multiple processes with different ASIL levels. However, threads with different ASIL ratings should not be assigned to the same process. Memory partitioning does not provide freedom from interference between threads which are assigned to the same virtual address space. The operating system only prevents other processes from performing improper accesses. A faulty software thread in the same process would not be prevented from modifying memory

Even if the Hardware is not part of the AUTOSAR Adaptive Platform architecture, it is necessary to respect the HW to define the source of a higher safety requirement eventually. This section is meant to collect and describe typical hardware and software faults along with the safety measures which directly affects the adaptive platform. Most likely, not all hardware and software faults will be described here and not all effects will be analyzed sufficiently enough. Therefore, it is mandatory to perform a full safety evaluation for each safety-critical application built on top of the AUTOSAR Adaptive

Incorrect execution of multiple applications with mixed criticality may be due to systematic faults (e.g. bugs in processor design) or random hardware faults. Natural phenomena, such as ionized radiation (e.g. high energy particle impacts), electromagnetic compliance, vibrations, aging effects or external environmental conditions, can lead to such malfunctions. Integrating applications with different criticalities on a single platform can be very tricky. Partitioning mechanisms on hardware level can be applied in order to isolate these applications [\[24\]](#page-5-6). Hardware partitioning based on safety criticality of AUTOSAR Adaptive Platform applications, ensures a lesser impact of single points of failure compared to software or logical partitioning as errors in one hardware partition do not have effect on other partitions. However, hardware partitioning techniques may compromise performance when two applications on different hardware partition

We may categorize hardware faults into three different classes; transient, intermittent and permanent. Transient fault may occur once and is not reproducible (e.g. Single Event Upset). An intermittent fault on the other hand occurs every now and then, but usually at irregular intervals (e.g. A fault occurring due to environmental conditions such as temperature or humidity). As the name suggests, a permanent fault is reproducible every time and will persist unless the faulty component is not replaced (e.g.

Following is a list of typical measures that can be taken in order to detect/avoid the

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

areas of other threads within the same virtual address space.

<span id="page-21-0"></span>**3.4 Hardware and Software Fault Considerations**

Platform according to the relevant industry standards.

<span id="page-21-1"></span>**3.4.1 Hardware Faults and Safety Measures**

need to communicate.

Single Event Latch-up).

22 of 33

above mentioned hardware faults:

• Cyclic Configuration Test

plexity of such systems)

• External watchdog

• End-to-End Protection

performance microprocessors)

common cause failures)

• Proper communication BUS

above mentioned software faults:

23 of 33

• Proper shielding

• Cyclic hardware part test (using known test vectors)

• Memory Walk-through Tests (e.g. test for writability)

late than the functions to be monitored)

• Redundant Execution (2oo2, 2oo2D, 2oo3)

• Proper Electromagnetic Compatibility (EMC)

<span id="page-22-0"></span>**3.4.2 Software Faults and Safety Measures**

• Shutdown Path Test ("Can the safe state be reached?")

• ECC Memory, Error detection for data and address links

able Interrupts' instruction or misconfiguration of real-time clock).

• Redundant Execution (2oo2, 2oo2D, 2oo3)

• Clock Monitoring, Power Monitoring, Timing Monitoring (timing predictions may be very inaccurate in high-performance microprocessors due to the inherent com-

• Plausibility Checks (but only applicable if checks are significantly easier to calcu-

• Hardware Lockstep CPU Cores (although this may not always be present in high-

• Proper Hardware Design (the choices in high-performance microprocessors may be very limited due to the complexity of hardware architecture and may result in

Hardware faults may impact software directly or indirectly. Examples of direct impact may include an arithmetic miscalculation (although the control flow of a program may be correct) or a wrong control flow may cause a jump in address which could result in undefined behavior, infinite loop or premature end of execution. Examples of indirect impact may include; affecting other CPU Cores (overload on OS, caches, memory, peripherals or cross-core interrupt flooding or an intense heating of one core may cause shutdown), memory corruption via software and misconfiguration of OS, platform services or peripherals (corruption of OS scheduling table or unintended execution of 'Dis-

Following is a list of typical measures that can be taken in order to detect/avoid the

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• Program Flow Control ("Does the software pass-by known points in the right or-

One of the robust safety measures would be to detect and prevent failure propagation via software in an Adaptive AUTOSAR system. Failure propagation can be detected by software monitors performing plausibility checks. With dual modular redundancy (DMR) a failure can be detected. Moreover, with a triple modular redundancy (TMR) in place and a voting mechanism, a failure can even be corrected. Thus, redundant execution is helpful in detecting if not correcting a failure propagation. Enforcement of security policies can help detect access violations e.g. a user process accesses a

In order to avoid failure propagation, access rights need to be restricted. The privileges should be reduced in user-mode. If a user process executes privileged operations, the OS should run plausibility checks before granting this. However, OS and drivers may be running in privileged mode and become a common cause of failure. Platform configurations (such as BIOS settings and special registers) should be read-only at runtime and read-write only before booting the OS. Only a reasonable bandwidth should be allocated for CPU computational power, memory and peripherals at runtime to avoid affecting the whole system due to a faulty module/component. Another measure to prevent failure propagation is to enforce mutual exclusion, through hardware or OS, for

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

der?")

• Checksums

• Arbitration

• Signatures

• Collision Detection

• Software Lockstep

• Parallel Execution

resource it has no access rights to.

specific resources e.g flash, peripherals etc.

24 of 33

• Safety Checker

<span id="page-24-0"></span>**4 Hazard Analysis and Risk Assessment & Safety**

**AP-FEAT-01** Provide flexible execution time and resources for multiple, mixed crit-

**AP-FEAT-02** Provide dyn. configurable, updatable and upgrade runtime for multi-

**AP-FEAT-03** Provide information exchange between multiple, mixed criticality ap-

**AP-FEAT-04** Provide information exchange between mixed criticality application

**AP-FEAT-05** Provide information exchange between mixed criticality application and other external components outside the vehicle.

The AUTOSAR Adaptive Platform is only a part of "larger" item definition, as displayed above, there are no direct safety goals stemming from a hazard and risk analysis. Therefore the following Top Level Safety Goals are considered as they define the major

**AP-SG-01** Ensure correct computation and execution of multiple applications

**AP-SG-02** Ensure correct configuration maintenance during the entire driving

**AP-SG-03** Ensure correct update and upgrade of multiple applications with

**AP-SG-04** Ensure correct exchange (transmission and reception) of information

All Top Level Safety Goals shall be achieved with ASIL-D. ASIL-D Fail-operational qual-

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

and other external components as sensors, actors or ECUs inside

<span id="page-24-1"></span>**4.1 Top Level Safety Feature Requests**

plications.

the vehicle.

failure modes of the AUTOSAR Adaptive Platform.

cycle

25 of 33

with mixed criticality

mixed criticality (& platform)

ities shall be achieved, if one of the Top Level Safety Goals is violated [4.1.](#page-26-2)

<span id="page-24-2"></span>**4.2 Top Level Safety Goals**

icality applications.

ple, mixed criticality applications.

**AP-FEAT-06** Maintain correct configuration during the driving cycle

**Goals**

<span id="page-25-0"></span>**4.3 Top Level Hazards and Malfunctions**

applications

plications

**AP-HA-06** Corruption of configuration

or repair

**Availability** readiness for correct service **Reliability** continuing for correct service

<span id="page-25-2"></span>**4.5 Potential product safety rating or metrics**

**Maintainability** ability to undergo modifications and repairs

**Integrity** absence of unreasonable hazardous functionality

— AUTOSAR CONFIDENTIAL —

*alities*

**gets**

26 of 33

**AP-HA-01** unintended, untimely, incorrect execution of applications

**AP-HA-02** unintended, untimely, incorrect configuration, update and upgrade of

**AP-HA-03** unintended, untimely, incorrect exchange of information between ap-

**AP-HA-04** unintended, untimely, incorrect exchange of information between applications and external components inside the vehicle **AP-HA-05** unintended, untimely, incorrect exchange of information between applications and external components outside the vehicle

<span id="page-25-1"></span>**4.4 AUTOSAR Adaptive Platform Supported Failure Modes Tar-**

*Service of safety relevant function if fully operational and provided*

**Fail Degraded** The system continuous to operate in the presence of errors, accepting

a partial degradation of functionality or performance during recovery

*Service of safety relevant function is limited operational but provided - except for the erroneous function-*

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

the presence of the fault

faults, without any degradation

**Fail Silent** Fail-Silent is a property of a system in which no output is produced in

*Service of safety relevant function is discontinued to avoid harms due to hazard* **Fail Operational** The system continuous to fully operate in the presence of errors or

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Not in scope Not in scope

Availability Reliability Maintainability Integrity

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

Fail Degradation

<span id="page-26-2"></span>**Table 4.1: AUTOSAR Adaptive Platform - Hazards and derived Safety Goals**

Any failure which violates one of the Top Level Safety Goals above is considered to be

• any systematic and safety-relevant error in the SW (also of lower ASIL or QM if

• Software errors in communication drivers which cause corruption, delay, loss, repetition, re-sequencing, insertion, or masquerading of messages (taken from

In general, the fail-operational requirement for the ADP requires mitigation measures for all failure modes. That means for each detected failure mode, a possible degraded

The safe state **"fail-silent"** shall only be used when no alternative functionality is rea-

The following states of the AUTOSAR Adaptive Platform shall only be considered safe

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

Most common are - with respect to **AP-SG-01**, **AP-SG-02** & **AP-SG-03**:

• Hardware errors in CPUs, RAM, Flash or Bus of the MCU and

• Electromagnetic interference on the communication lines,

violating the freedom from interference)

• Hardware errors in communication hardware or

or alternative similar functionality shall be available.

states on the abstraction level of an ECU

**Feature Malfunction Safety Goal Dimension of required Safety**

[AP-FEAT-01](#page-24-1) [AP-HA-01](#page-25-0) [AP-SG-01](#page-24-2) Fail Operational Fail Operational or

[AP-FEAT-06](#page-24-1) [AP-HA-06](#page-25-0) [AP-SG-02](#page-24-2) Fail Operational Fail Operational or

[AP-FEAT-02](#page-24-1) [AP-HA-02](#page-25-0) [AP-SG-03](#page-24-2) Fail Operational Fail Operational or

[AP-FEAT-04](#page-24-1) [AP-HA-04](#page-25-0) [AP-SG-04](#page-24-2) Fail Operational Fail Operational or

[AP-FEAT-03](#page-24-1) [AP-HA-03](#page-25-0) [AP-SG-04](#page-24-2) Fail Operational Fail Operational or

[AP-FEAT-05](#page-24-1) [AP-HA-05](#page-25-0) [AP-SG-04](#page-24-2) Fail Operational Fail Operational or

<span id="page-26-0"></span>**4.6 Dangerous Failures**

With respect to **AP-SG-04**

<span id="page-26-1"></span>**4.7 Safe States**

sonably possible.

27 of 33

ISO 26262-6 table D2.4).

dangerous.

**AP-SAFE-1** Discontinuation of service (for fail-silent systems)

tems)

<span id="page-27-0"></span>**4.8 Fault-tolerant time interval**

three safe states.

abstraction level.

<span id="page-27-1"></span>**4.9 Failure metrics**

28 of 33

**AP-SAFE-2** Continuation of service with failure indication (for fail-operational sys-

**AP\_FTTI\_1** The fault-tolerant time interval (FTTI) It starts at the first transmission

**AP\_FTTI\_2** The time interval to detect latent faults Hence it is expected that at

**AP\_FM\_01** The standard ASIL D values for SPFM (99%) and LFM (90%) shall be

**AP\_FM\_02** Alternatively, the standard ASIL-C values shall be supported by the ECU which hosts an ADP for ASIL C applications. **AP\_FM\_03** Alternatively, the standard ASIL-B values shall be supported by the ECU which hosts an ADP for ASIL B applications. **AP\_FM\_04** Alternatively, the standard ASIL-A values shall be supported by the ECU which hosts an ADP for ASIL A applications. **AP\_FM\_05** Alternatively, for ECU which hosts an ADP for QM applications no

to these tests shall lead to a safe states.

failure rates have to be considered.

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

of a message influenced by a dangerous error. At its end the failure either shall be resolved by either the ECU operating correctly again and transmitting correct messages or the ECU adopting in one of the

least every driving cycle the ECU on which ADP is hosted will be power cycled (i.e. shut down) and thus be enabled to execute startup or shut-down self-tests. Any safety relevant failure detected due

supported by the ECU which hosts an ADP for ASIL D applications.

Note that on a higher abstraction level further safe states may exist (e.g. invalid qualifiers sent for specific data affected by an error) but those are not available on this

<span id="page-28-0"></span>**5 Functional Safety Concept**

functional requirements can be derived easily.

procedure the AUTOSAR Adaptive Platform shall provide:

• Authentication of applications and services [RS\_SAF\_0002]

• Validation of application prerequisites [RS\_SAF\_0003]

• Validation of application dependencies [RS\_SAF\_0004]

• Safe and secure initialization [RS\_SAF\_0001]

**safety requirements**

<span id="page-28-2"></span>**5.1.1 Correct Execution [\(AP-SG-01\)](#page-24-2)**

same partition.

following tasks evaluated:

[RS\_SAF\_0009]

29 of 33

<span id="page-28-1"></span>**5.1 Derived AUTOSAR Adaptive Platform top level functional**

From the architectural safety goals [\(4.2\)](#page-24-2) and potential hazards [\(4.3\)](#page-25-0) from chapter [4](#page-24-0) and respecting the general Hardware and Software Fault Considerations [\(3.4\)](#page-21-0) the following

By walking through the typical lifecycle of an ECU by starting with the initialization

The safe and secure boot itself, is below the AUTOSAR Adaptive Platform Layer in the overall controller SW architecture and therefore not a part of the AUTOSAR Adaptive Platform architectural design and this investigation. Depending on the architectural decision of the final product developer the safety impact of the aforementioned tasks is difficult to rate, but considering dynamic deployment this might be necessary to maintain safety in environments supporting mixed criticality application deployment on the

After the prerequisites are met and dependencies are resolved the global context needs to be verified according to the information provided in the manifests and the

• Calculate if all applications and services are schedulable [RS\_SAF\_0005]

If all these start-up checks have been passed the AUTOSAR Adaptive Platform need

• AUTOSAR Adaptive Platform shall provide safe scheduling [RS\_SAF\_0008]

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• AUTOSAR Adaptive Platform shall provide separation and protection of mixed criticality Adaptive Applications to fullfil freedom from interference

• Calculate if all described resources are available [RS\_SAF\_0006]

• Calculate if all timing criteria are met [RS\_SAF\_0007]

with respect to the defined ASIL level and partitioning.

to provide the following runtime capabilities:

• AUTOSAR Adaptive Platform shall provide safe and reliable runtime monitoring

• AUTOSAR Adaptive Platform shall provide control flow monitoring

• AUTOSAR Adaptive Platform shall monitor if timing constraints are met and do

• AUTOSAR Adaptive Platform shall monitor if the memory usage does not exceed

• AUTOSAR Adaptive Platform shall monitor if the network usage does not exceeds

• AUTOSAR Adaptive Platform shall provide a mechanism to detect application

If the underlying HW has the same ASIL rating as the SW, then safe computation seems to be expected and needs only to be investigated if the ASIL level of the HW is lower than required by the function. Several AUTOSAR Adaptive Platform mechanisms can be combined to achieve this goal, a short exemplary workflow is shown in [2.3.4.3.](#page-14-0) The AUTOSAR Adaptive Platform might not directly support this feature, but if this is known from the start, the customer specific implementation could respect this behavior

During the runtime it could be expected that applications and services need to communicate with each other, not only on the same partition, but also through partition, controller, ECU borders and even with the off-board world. And additionally, dynamic

• AUTOSAR Adaptive Platform shall provide an interface for an application or ser-

with all the cybersecurity requirements connected to this task. The security specific sub-requirements, like secure key exchange, key storage etc. and even encryption is not directly considered safety related if they are correct developed and integrated in compliance to ISO26262 and with respect to common cybersecurity guidelines and

If the communication is allowed by the security subsystem AUTOSAR Classic Platform already provides the End-2-End-Protection (E2E) concept for safe communica-

• AUTOSAR Adaptive Platform shall provide an interface for an application or ser-

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

behavior inconsistencies in a local and global scale [RS\_SAF\_0020]

in an easy fashion, in some cases maybe even transparent to application.

deployment requires authentication of communication partners and therefore

vice to allow safe and secure communication [RS\_SAF\_0014]

vice to generate E2E protected messages [RS\_SAF\_0015]

[RS\_SAF\_0010]

[RS\_SAF\_0019]

<span id="page-29-0"></span>**5.1.2 Safe Communication**

standards.

30 of 33

tion. Therefore

not exceed the defined limits [RS\_SAF\_0011]

the defined limits [RS\_SAF\_0012]

the defined limits [RS\_SAF\_0013]

• AUTOSAR Adaptive Platform shall provide an interface for an application or ser-

• AUTOSAR Adaptive Platform shall provide an interface for an application to ser-

The application and service authentication could be initiated during initialization of the vehicle ECUs and the vehicle network. The required communication partners should

• The Manifest shall contain information about communication partners (e.g. appli-

If dependencies are not met, that application is not fully operationally, and based on the overall safety strategies, the full ECU is eventually not considered to be fully oper-

It is also expected that applications and services require to load and store data persistently in a non-volatile memory unit. The AUTOSAR Adaptive Platform is also a means for isolation of the application from the hardware and peripheral interfaces (hardware

• AUTOSAR Adaptive Platform shall provide an interface for the application to load

• AUTOSAR Adaptive Platform shall provide an interface for an external tester or

• AUTOSAR Adaptive Platform shall prevent or mitigate alteration of, loss in, de-

The AUTOSAR Adaptive Platform is hereby just providing an interface to the applications and services. The HW specific mechanisms are part of the platform specific implementation, e.g. if the NvM is an eMMC NAND Flash with wear-leveling, an EEP-

The possibility for an external tester to modify the NvM without interacting with the application itself is just one part of safe configuration and update. The goal of the AUTOSAR Adaptive Platform is to provide means that applications can be deployed in the field and not only in workshops or even during production. To prevent an wrong application from being deployed in the first place the following tasks are necessary to

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

programming device to load and store data persistently [RS\_SAF\_0022]

vice to send and receive E2E protected messages [RS\_SAF\_0016]

vice to validate E2E protected messages [RS\_SAF\_0017]

More information about E2E protection can be found in [\[25\]](#page-5-7)[\[26\]](#page-5-8)[\[27\]](#page-5-9)

cation dependencies, required services) [RS\_SAF\_0018]

be mention in the manifest of the ECU or the application.

and store data persistently [RS\_SAF\_0021]

layed of data access or storage [RS\_SAF\_0023]

ROM, NAND-, NOR-flash or FRAM, etc.

<span id="page-30-1"></span>**5.1.4 Safe Configuration and Update**

maintain correct configuration.

31 of 33

ational.

<span id="page-30-0"></span>**5.1.3 Safe Storage**

abstraction), therefore

• verify if an application is allowed to be deployed on the vehicle [RS\_SAF\_0024]

• verify if an application is allowed to be deployed on the dedicated resource

• AUTOSAR Adaptive Platform shall mitigate or prevent unintended or incorrect

The dynamic deployment feature has a big impact on every foundation module or service helping to fulfill the above mentioned roughly described safety requirements. Every foundation application or service needs either the possibility to get the configuration data from the manifests, and interpret this dynamically during initialization, activation of the new application or the vendor needs to update the machine configuration as an attachment to the updated application and impacted applications and services from the foundation. This is considered to be a customer specific behavior, and therefore implementation specific. This depends on how open the integration platform might be designed and if the vendor wants and can keep track of each configuration of each car

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

• verify if an application is allowed to be deployed on the ECU [RS\_SAF\_0025]

Part of this verification is indeed to check if the local and global dependencies are met, the ASIL rating of the machine/partition has the proper classification etc. Finally all the check to ensure safe initialization and execution needs to be run before deployment, otherwise after the initialization, the system might end up in a failure mode. If the application is just optional, the impact might not be big because the application might

just not get scheduled. If the application shall be an update, then the

alteration to, loss of a valid configuration [RS\_SAF\_0027]

[RS\_SAF\_0026]

in the field.

[2.1 AUTOSAR layered architectures \[3\]](#page-10-4) . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Systematic approaches on vehicle level](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [2.3 Virtual Machine Monitor / Hypervisor / Microkernel](#page-13-4) . . . . . . . . . . . . 14 [2.4 Safe scheduling](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.1 Exemplary draft of a common simple ECU design](#page-15-3) . . . . . . . . . . . . . 16 [3.2 Exemplary draft of a common simple MCU design](#page-16-1) . . . . . . . . . . . . 17 [3.3 AUTOSAR Adaptive Platform functional blocks](#page-17-4) . . . . . . . . . . . . . . 18

[4.1 AUTOSAR Adaptive Platform - Hazards and derived Safety Goals](#page-26-2) . . . 27

— AUTOSAR CONFIDENTIAL —

Document ID 895: AUTOSAR\_EXP\_SafetyOverview

**List of Figures**

**List of Tables**