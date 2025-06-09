**Document Title** Overview of Functional Safety

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 664

Measures in AUTOSAR

• Fixed AUTOSAR specification

• Changes in image and tables layout

references

• No content changes

• No content changes

• No content changes

published

• Editorial changes

editorial changes

5

1 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

• Removed Duplicated IDs

• Changed Document Status from Final to

features for functional safety is based on Chapters 4.2 and 4.3 from document TR\_SafetyConceptStatusReport\_233

• New Chapter: Use of AUTOSAR

• Minor corrections / clarifications /

AUTOSAR

• New Chapter: Hardware Diagnostics covers Core Test and RAM Test.

• Minor corrections / clarifications /

editorial changes.

• Initial Release

4

2 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

AUTOSAR

[1 Introduction](#page-6-0) 7

[2 Functional Safety Mechanisms](#page-8-0) 9

4 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

[2.1 Memory Partitioning](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[2.1.1 Fault Models](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.2 Description](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.2.1 Application Software](#page-10-0) . . . . . . . . . . . . . . . . . . . 11 [2.1.2.2 OS Applications](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.2.3 Communication and Code Sharing](#page-12-0) . . . . . . . . . . . 13 [2.1.2.4 Memory Partitioning within Application Software](#page-13-0) . . . . 14 [2.1.2.5 Memory Partitioning within Software Components](#page-14-0) . . . 15 [2.1.2.6 Implementation of Memory Partitioning](#page-16-0) . . . . . . . . . 17 [2.1.3 Detection and Reaction](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [2.1.4 Limitations](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [2.1.5 References to AUTOSAR Documents](#page-20-0) . . . . . . . . . . . . . . 21 [2.1.6 References to ISO26262](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [2.2 Timing Monitoring](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.2.1 Fault Models](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.2.2 Description](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.2.2.1 Supervised Entities](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [2.2.2.2 Watchdog Manager](#page-22-2) . . . . . . . . . . . . . . . . . . . . 23 [2.2.2.3 Timing Protection of the Operating System](#page-24-0) . . . . . . 25 [2.2.3 Detection and Reaction](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [2.2.4 Limitations](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [2.2.5 References to AUTOSAR Documents](#page-27-0) . . . . . . . . . . . . . . 28 [2.2.6 References to ISO26262](#page-27-1) . . . . . . . . . . . . . . . . . . . . . 28 [2.3 Logical Supervision](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [2.3.1 Fault Models](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [2.3.2 Description](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [2.3.3 Detection and Reaction](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [2.3.4 Limitations](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [2.3.5 References to AUTOSAR Documents](#page-32-1) . . . . . . . . . . . . . . 33 [2.3.6 References to ISO26262](#page-32-2) . . . . . . . . . . . . . . . . . . . . . 33 [2.4 End-2-End Protection](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [2.4.1 Fault Models](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [2.4.2 Description](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [2.4.2.1 End-2-End Profiles](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36 [2.4.2.2 End-2-End State Machine](#page-39-0) . . . . . . . . . . . . . . . . 40 [2.4.2.3 Integration of the End-2-End Protection Library](#page-40-0) . . . . 41 [2.4.2.4 End-2-End Protection Wrapper](#page-41-0) . . . . . . . . . . . . . 42

[1.1 Disclaimer](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Scope](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Purpose](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.4 Intended Audience](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

AUTOSAR

[2.4.2.5 Transmission Manager](#page-42-0) . . . . . . . . . . . . . . . . . . 43 [2.4.2.6 COM End-2-End Callout](#page-43-0) . . . . . . . . . . . . . . . . . 44 [2.4.2.7 RTE Data Transformer](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [2.4.3 Detection and Reaction](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47 [2.4.4 Limitations](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [2.4.5 References to AUTOSAR Documents](#page-47-0) . . . . . . . . . . . . . . 48 [2.4.6 References to ISO26262](#page-47-1) . . . . . . . . . . . . . . . . . . . . . 48

[time bases](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . 53

[asynchronous processing units](#page-57-0) . . . . . . . . . . . . . 58

[of applications](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . 60

[loss of data](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . 66

[to the e-Gas monitoring Concept](#page-68-0) . . . . . . . . . . . . 69

[3 Functional Safety Measures](#page-48-0) 49

[3.1 Functional Safety Measures of AUTOSAR](#page-48-1) . . . . . . . . . . . . . . . . . 49 [3.2 Traceability](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [3.3 Development Measures and the Evolution of the Standard](#page-49-1) . . . . . . . . 50 [3.4 Functional Safety Measures not delivered by AUTOSAR](#page-50-0) . . . . . . . . . 51 [3.5 Safety related Extensions of Methodology and Templates](#page-51-0) . . . . . . . . 52 [3.6 Safety Use Case](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [3.7 Use of AUTOSAR features for functional safety](#page-52-0) . . . . . . . . . . . . . . 53 [3.7.1 Timing Related Features](#page-52-1) . . . . . . . . . . . . . . . . . . . . . 53 [3.7.1.1 Features related to the provision of synchronized](#page-52-2)

[3.7.1.2 Features related to synchronization of processing of](#page-57-0)

[3.7.1.3 Features to allow time deterministic implementation](#page-59-0)

[3.7.1.4 Features related to protection against timing violation](#page-63-0) . 64 [3.7.2 E-Gas Monitoring Related Features](#page-65-0) . . . . . . . . . . . . . . . 66 [3.7.2.1 Communication protections against corruption and](#page-65-1)

[3.7.2.2 Priority access to SPI bus](#page-67-0) . . . . . . . . . . . . . . . . 68 [3.7.2.3 Testing and monitoring of I/O data and I/O HW](#page-67-1) . . . . 68

[3.7.2.4 Ability to make an AUTOSAR application compatible](#page-68-0)

[4 Hardware Diagnostics](#page-70-0) 71

5 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

[4.1 Core Test](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [4.1.1 Fault Models](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [4.1.2 Description](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [4.1.3 Detection and Reaction](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . 72 [4.1.4 Limitations](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [4.1.5 References to AUTOSAR Documents](#page-72-0) . . . . . . . . . . . . . . 73 [4.1.6 References to ISO26262](#page-72-1) . . . . . . . . . . . . . . . . . . . . . 73 [4.2 RAM Test](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [4.2.1 Fault Models](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [4.2.2 Description](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [4.2.3 Detection and Reaction](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . 75 [4.2.4 Limitations](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [4.2.5 References to AUTOSAR Documents](#page-74-2) . . . . . . . . . . . . . . 75 [4.2.6 References to ISO26262](#page-75-0) . . . . . . . . . . . . . . . . . . . . . 76

AUTOSAR

[A Appendix](#page-76-0) 77

[B Related Documentation](#page-77-0) 78

6 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

[A.1 Acronyms and abbreviations](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . 77

AUTOSAR

Functional safety is a system characteristic which is taken into account from the beginning, as it may influence system design decisions. Therefore AUTOSAR specifications

Aspects such as complexity of the system design can be relevant for the achievement

Software is one parameter that can influence complexity on system level. New techniques and concepts for software development can be used in order to minimize com-

AUTOSAR supports the development of safety-related systems by offering safety mea-

The use of AUTOSAR does not imply [\[1,](#page-77-1) ISO 26262] compliance. It is still possible to

This explanatory document represents the functional safety measures and mechanisms of the latest release of AUTOSAR. Some of the described mechanisms and measures may be implemented differently or may not be available in previous releases. The user of this document shall always consult the applicable referenced documents.

Functional Safety Mechanisms: This chapter contains AUTOSAR functional safety

• Memory: Partitioning mechanisms of AUTOSAR with the context of Application

• Timing: Temporal Program Flow Monitoring mechanisms using the Watchdog Manager and Timing Protection mechanisms using the Operating System.

• Exchange of Information: Communication fault detection mechanisms using the

Functional Safety Measures: This chapter contains topics related to the development

7 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

• Execution: Logical Supervision mechanisms using the Watchdog Manager.

sures and mechanisms. However AUTOSAR is not a complete safe solution.

build unsafe systems using the AUTOSAR safety measures and mechanisms.

The content of this document is structured into separate chapters as follows:

mechanisms related to freedom from interference between AUTOSAR SW-Cs.

Software development and deployment.

End-2-End Library and Extensions.

of safety-relevant systems. The following items are covered:

plexity and therefore can ease the achievement of functional safety.

<span id="page-6-0"></span>**1 Introduction**

<span id="page-6-1"></span>**1.1 Disclaimer**

<span id="page-6-2"></span>**1.2 Scope**

include requirements related to functional safety.

of functional safety in the automotive field.

AUTOSAR

• Functional Safety Measures of AUTOSAR, such as Traceability, Development

• Safety Use Case: An exemplary safety related system using AUTOSAR based

• Safety Extensions: How safety requirements can be expressed within the AU-TOSAR models and documents by means of the AUTOSAR meta-model.

Hardware Diagnostics: This chapter contains topics related to the premise, that the provided functionality of the microcontroller can be trusted. The following items are

Information about AUTOSAR functional safety mechanisms and measures is currently distributed throughout the referenced documentation. Unless one knows how functional safety mechanisms are supported and where the necessary information is specifically located, it is difficult to evaluate how a safety-relevant system can be im-

This explanatory document summarizes the key points related to functional safety in AUTOSAR and explains how the functional safety mechanisms and measures can be

Note: This document supersedes the AUTOSAR document "Technical Safety Concept

This document gives an overview of the functional safety measures and mechanisms of AUTOSAR and their implementation to those involved in the development of safetyrelevant (ECU) systems. Therefore this document is intended for the users of AU-

8 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

Measures and the Evolution of the Standard.

covered:

used.

• Core Test.

• RAM Test.

<span id="page-7-0"></span>**1.3 Purpose**

Status Report", ID: 233.

<span id="page-7-1"></span>**1.4 Intended Audience**

TOSAR, including people involved in safety analysis.

plemented using AUTOSAR efficiently.

• Functional Safety Measures not delivered by AUTOSAR.

on the guided tour example Front Light Management.

AUTOSAR

<span id="page-8-0"></span>**2 Functional Safety Mechanisms**

with different ASIL ratings.

According to ISO 26262[1](#page-8-2)

• Memory

• Timing

mechanisms[3](#page-8-4)

<span id="page-8-2"></span>1

2

<span id="page-8-4"></span>3

these terms.

• Execution

• Exchange of Information

tween software components.

<span id="page-8-1"></span>**2.1 Memory Partitioning**

see section [2.1.2.6](#page-16-0) for further details.

[ISO 26262-6 7.4.8] Coexistence

interference between such software components.

Modern ECUs contain highly modular embedded software, which can consist of both non-safety-related and safety-related software components, which perform functions

with different ASIL ratings, then either the entire software must be developed according to the highest ASIL, or freedom from interference shall be ensured for software

Furthermore, the ISO 26262[2](#page-8-3) standard provides examples for faults, which cause in-

During the course of the following chapter, an overview of AUTOSAR functional safety

mitigation of hardware and software faults to ensure freedom from interference be-

Note: AUTOSAR functional safety mechanisms are used to support the development of safety-related systems. Therefore, functional safety mechanisms (software and hard-

A modular implementation of embedded systems that consists of both safety-related software components of different ASILs or of safety-related and non-safety-related software components is facilitated by AUTOSAR features that support freedom from

Software Components which are developed according to a low ASIL rating may interfere by wrongfully accessing memory regions of software components with a higher ASIL rating. An execution of software components in separate memory regions or memory partitions supports the prevention of such memory access violations. Please

In the context of this document, functional safety mechanisms are a concrete product part, such as memory protection. They are considered as specialization of functional safety measures, which also include process steps, like a review. This definition is in line with the definition given in ISO 26262 for

9 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

<span id="page-8-3"></span>[ISO 26262-6, Annex D] Freedom from interference between software elements.

ware) are safety-related and must be developed and integrated accordingly.

is given. Those mechanisms assist with the prevention, detection and

components with a higher ASIL rating from elements with a lower ASIL rating.

terference between software components. The faults are grouped as follows:

, if the embedded software consists of software components

AUTOSAR

, the following memory-related effects of faults can be consid-

The features described in this chapter are part of the OS and the RTE functionality, which are required to enable groups of SW-Cs to run in separate memory partitions, in

order to provide freedom from interference between software components.

• Read or write access to memory allocated to another software element.

The functional safety mechanism Memory Partitioning provides protection by means of restricting access to memory and memory-mapped hardware. Memory partitioning means that OS-Applications reside in different memory areas (partitions) that are protected from each other. In particular, code executing in one partition cannot modify memory of a different partition. Moreover, memory partitioning enables to protect readonly memory segments (e.g. code execution), as well as to protect memory-mapped

The memory partitioning and user/supervisor-modes related features address the following goal: Supporting freedom from interference between software components by means of memory partitioning (e.g. memory-related faults in SW-Cs do not propagate to other software modules and SW-Cs executed in user-mode have restricted access

Memory Partitioning is an extension of the RTE and the OS, which is described in the AUTOSAR Specification as "One Partition will be implemented using one OS-

During the course of this chapter, this extension will be described as the relationship of Runnables, Tasks, Software Components and OS-Applications in the context of the

10 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

Application"[5](#page-9-3) and "SW-Cs grouped in separate user-mode memory partitions"[6](#page-9-4)

<span id="page-9-4"></span><span id="page-9-3"></span><sup>5</sup>CP\_TPS\_ECUConfiguration[\[2\]](#page-77-2), V3.5.0, R4.1 Rev 3, Page 154, ECUC\_EcuC\_00005 <sup>6</sup> Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2, Chapter 4.11 Safety

ered as a cause for interference between software components:

• Inconsistent data (e.g. due to update during data fetch).

<span id="page-9-0"></span>**2.1.1 Fault Models**

hardware.

<span id="page-9-1"></span>**2.1.2 Description**

AUTOSAR Methodology.

[ISO 26262-6, Annex D] D.2.3 Memory

<span id="page-9-2"></span>4

According to ISO 26262[4](#page-9-2)

• Corruption of content.

• Stack overflow or underflow.

to CPU instructions like e.g. reconfiguration).

AUTOSAR

.

In the AUTOSAR Architecture, Application Software is located above the RTE and consists of interconnected AUTOSAR Software Components, which atomically encap-

**Figure 2.1: Application Software**

AUTOSAR Software Components are hardware-independent, so they can be integrated onto any available ECU Hardware. To facilitate the inter- and intra-ECU information exchange, AUTOSAR Software Components communicate exclusively over

AUTOSAR Software Components contain a number of Functions and Variables, which provide the internal functionality. The internal structure of an AUTOSAR Software Component, its Variables and Function Calls, is hidden from the public view via the header

**Figure 2.2: Software Components**

11 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

files. Only the external RTE calls are presented at the public interface.

<span id="page-10-0"></span>**2.1.2.1 Application Software**

the RTE.

sulate parts of the Application Software functionality.

AUTOSAR

AUTOSAR Software Components also contain functions, which must be invoked at

Runnables cannot be executed by themselves; they must be assigned to executable entities of the operating system. Such an assignment can be performed by inserting

Runnables are then executed cyclically and/or event-driven in the context of their caller OS-Task. The assignment of Runnables to Tasks is performed according to [Figure](#page-11-1) [2.3](#page-11-1)

<span id="page-11-1"></span>**Figure 2.3: AUTOSAR Layered Software Architecture - Mapping of Runnables**

[Figure](#page-12-1) [2.4](#page-12-1) presents an interpretation of the relations from [Figure](#page-11-1) [2.3.](#page-11-1) Runnables from AUTOSAR Software Components are assigned to OS-Tasks according to this diagram.

12 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

runtime. Those C-functions are referred to as Runnables in AUTOSAR.

function calls of Runnables into OS-Task bodies.

and [Figure](#page-12-1) [2.4.](#page-12-1)

<span id="page-11-0"></span>**2.1.2.2 OS Applications**

AUTOSAR

<span id="page-12-1"></span>**Figure 2.4: Mapping of Software Components to OS-Applications** CP\_EXP\_LayeredSoftwareArchitecture[\[3\]](#page-77-3), V3.4.0, R4.1 Rev 3, Page 105

tion between the SW-Cs efficiently.

There are two classes of OS-Applications:

when supported by the processor."

<span id="page-12-0"></span>**2.1.2.3 Communication and Code Sharing**

<span id="page-12-2"></span><sup>7</sup>CP\_SWS\_OS[\[4\]](#page-77-4), V5.3.0 R4.1 Rev 3, Chapter 7.6.1

ported by the processor."[7](#page-12-2)

AUTOSAR OS-Applications are collections of Operating System objects such as Tasks, ISRs, Schedule Tables, Counters and Alarms that form a cohesive functional unit. All

The Operating System objects within an OS-Application may belong to different AU-TOSAR Software Components. The RTE implements a memory area which is accessible by all members of the OS-Application without restrictions to facilitate communica-

1. "Trusted OS-Applications are allowed to run with monitoring or protection features disabled at runtime. They may have unrestricted access to memory and the Operating System module's API. Trusted OS-Applications need not have their timing behavior enforced at runtime. They are allowed to run in privileged mode

2. "Non-Trusted OS-Applications are not allowed to run with monitoring or protection features disabled at runtime. They have restricted access to memory, restricted access to the Operating System module's API and have their timing behaviour enforced at runtime. They are not allowed to run in privileged mode when sup-

According to [Figure](#page-12-1) [2.4](#page-12-1) and [Figure](#page-11-1) [2.3,](#page-11-1) an OS-Application can contain multiple AU-TOSAR Software Components and associated Runnables. Runnables are only al-

13 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

objects which belong to the same OS-Application have access to each other.

AUTOSAR

lowed to directly access variables and to perform function calls within their respective

Internal Function Calls and Variables of a Software Component are not publically known by other Software Components, as their definitions are not presented by the

Therefore, a direct communication via variables and the execution of Code of other

In [Figure](#page-13-1) [2.5,](#page-13-1) this is illustrated by the example of code-sharing, which is only allowed within the Software Component and not between Software Components of one OS-Application. Communication with other Software Components shall be performed via

<span id="page-13-1"></span>**Figure 2.5: Code-Sharing within an OS-Application**

Application Software in an AUTOSAR ECU can consist of safety-related and nonsafety-related Software Components. Freedom from interference between Software Components with different ASIL ratings shall be ensured according to the requirements

The AUTOSAR Operating System provides freedom from interference for memoryrelated faults by placing OS-Applications into separate memory regions. This mechanism is called Memory Partitioning. OS-Applications are protected from each other, as code executing in the Memory Partition of one OS-Application cannot modify other memory regions. The corresponding requirements from the AUTOSAR OS specifica-

14 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

the RTE. Runnable 4 may not execute functions belonging to SW-C 2.2.

<span id="page-13-0"></span>**2.1.2.4 Memory Partitioning within Application Software**

Software Component.

of ISO 26262[8](#page-13-2)

<span id="page-13-2"></span>8

.

tion are presented in [Table](#page-14-1) [2.1.](#page-14-1)

[ISO 26262-6 7.4.8] Coexistence

header files of the external interface.

Software Components is not intended.

AUTOSAR

<span id="page-14-1"></span>**Req. ID Requirement Text**

Tasks of multiple OS-Applications.

[SWS\_Os\_00207] The Operating System module shall prevent write access to the OS-Application's private data

[SWS\_Os\_00355] The Operating System module shall prevent write access to all private stacks of Tasks/Category 2 ISRs of an OS-Application from other non-trusted OS-Applications. [SWS\_Os\_00356] The Operating System module shall prevent write access to all private data sections of a Task/ Category 2 ISR of an OS-Application from other non-trusted OS-Applications. **Table 2.1: AUTOSAR OS - Memory Partitioning for OS-Applications**

Application Software can consist of Software Components with different ASIL ratings.

However, Software Components with different ASIL ratings should not be assigned to the same OS-Application. Memory Partitioning does not provide freedom from interference between Software Components which are assigned to the same OS-Application. The Operating System only prevents other OS-Applications from performing improper accesses. A faulty Software Component would not be prevented from modifying mem-

sections from other non-trusted OS-Applications.

Specification of Operating System, V5.3.0 R4.1 Rev 3

ory areas of other Software Components within the same OS-Application.

<span id="page-14-0"></span>**2.1.2.5 Memory Partitioning within Software Components**

Note: Please consult the subsequent section for details on Task-level partitioning.

A Mixed-ASIL Software Component could consist of Runnables with different ASIL ratings and therefore requires an execution environment which supports freedom from interference between those Runnables. An execution of different Runnables of one Software Component in different Memory Partitions is not possible due to the following:

Memory Partitioning is performed at the level of OS-Applications. According to [Figure](#page-11-1) [2.3](#page-11-1) and [Figure](#page-12-1) [2.4](#page-12-1) however, a Software Component can only be assigned to one OS-Application and therefore has only one Memory Partition. Also, Runnables of

As shown in [Figure](#page-15-0) [2.6,](#page-15-0) Runnables of a Software Component cannot be distributed to

15 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

a Software Component can only be called by the Tasks of one OS-Application.

AUTOSAR

<span id="page-15-0"></span>**Figure 2.6: SWCs vs. Partitions**

Memory Partitioning cannot be used to separate Runnables within the same SW-C. If it is necessary to have a Software Component comprise Runnables with different ASIL-ratings and an independent execution with freedom from interference is required for those Runnables, then memory partitioning at OS-Application level is not sufficient, memory partitioning has to be performed at Task-level. This approach is shown in

<span id="page-15-1"></span>**Figure 2.7: Task Partitioning**

Requirements related to Memory Partitioning at Task-level are listed in the AUTOSAR OS specification in [Table](#page-16-1) [2.2.](#page-16-1) The use of the weak word "may" shows that an implementation of Task-level partitioning is optional for the AUTOSAR OS. Therefore, not every AUTOSAR OS implementation may support Task-level Memory Partitioning.

16 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

[Figure](#page-15-1) [2.7.](#page-15-1)

AUTOSAR

[SWS\_Os\_00208] The Operating System module may prevent write access to the private stack of Tasks/Category 2

[SWS\_Os\_00195] The Operating System module may prevent write access to the private data sections of a Task/

Specification of Operating System, V5.3.0 R4.1 Rev 3

<span id="page-16-0"></span>**2.1.2.6 Implementation of Memory Partitioning**

[10](#page-16-3) partitions, each containing one or more SW-Cs.

implemented using the mechanism Memory Partitioning.

**Table 2.2: AUTOSAR OS Requirements - Memory Partitioning for Tasks**

A broad variety of technical safety concepts on the system- and software level can be

[Figure](#page-17-0) [2.8](#page-17-0) shows a possible implementation whereas all Basic Software Modules are executed in one trusted/supervisor-mode[9](#page-16-2) memory partition (highlighted in red in [Figure](#page-17-0) [2.8\)](#page-17-0). Some SW-Cs are logically grouped and put in separate non- trusted/usermode memory partitions (highlighted in green). Selected SW-Cs belong to the same trusted/supervisor-mode memory partition as the Basic Software Modules (see fourth SW-C in [Figure](#page-17-0) [2.8](#page-17-0) highlighted in red). There may be several non-trusted/user-mode

<span id="page-16-2"></span><sup>9</sup>Supervisor Mode, Privileged Mode and Elevated Mode are synonyms for the elevated CPU mode.

<span id="page-16-3"></span><sup>10</sup>User Mode and Non-Privileged Mode are synonyms for a non-elevated CPU mode. Non-Trusted

17 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

Trusted Mode is a mode of the Software, which is executed under the elevated CPU Mode.

Mode is a mode of the Software, which is executed under the non-elevated CPU Mode.

ISRs of a non-trusted application from all other Tasks/ISRs in the same OS-Application.

Category 2 ISR of a non-trusted application from all other Tasks/ISRs in the same OS-Application.

<span id="page-16-1"></span>**Req. ID Requirement Text**

AUTOSAR

<span id="page-17-0"></span>**Figure 2.8: Memory partitioning and modes**

ing and User/Supervisor-Modes Related Features

supervisor-mode memory partitions is not restricted.

which has an MPU or similar hardware features[11](#page-17-1)

is only permissible in supervisor mode.

particular MPU instance.

<span id="page-17-1"></span><sup>11</sup>[ISO26262-6 7.4.9 b)] Partitioning

via dedicated hardware, a Memory Protection Unit (MPU).

Technical Safety Concept Status Report, V1.2.0, R4.1 Rev 1, Chapter 1.1.6 Memory Partition-

The execution of SW-Cs in non-trusted/user-mode memory partitions is restricted from modifying other memory regions, whereas the execution of SW-Cs of trusted/

Modern microcontrollers for safety relevant applications support memory partitioning

Note: It is assumed that memory partitioning will be implemented on a microcontroller

With a typical MPU implementation, access to multiple sections of the microcontroller address space can be allowed for non-trusted applications. Access control is defined as a combination of Read, Write and Execute accesses. The configuration of the MPU

Note: In some microcontroller implementations the MPU is integrated within the Processor Core. Therefore that MPU only controls accesses of the associated Core. Other Bus Masters, such as DMA controllers and additional Cores, are not controlled by this

The following table and use cases illustrate a set of possible scenarios when the con-

18 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

figuration of the memory protection unit is derived from system requirements.

.

AUTOSAR

O O O

O X O

X X X

Note: This table may be incomplete with respect to the features of the specific hardware

**Address Space Rationale Read Write Execute**

**Table 2.3: Configuration scenarios for Memory Protection**

Note: Side effects from performance point of view may arise due to Bus Contention,

• Software Components in the same partition have access to each other's RAM

• Software components do not have access to peripheral devices by definition, as they shall be not aware of the underlying microcontroller architecture. An unsafe system can be created when a software component is given direct access to

• Software Components in different partitions do not have access to each other's RAM regions, and therefore cannot corrupt each other's memory contents.

• Software components do not have access to peripheral devices by definition, as they shall be not aware of the underlying microcontroller architecture. A potentially unsafe system can be created when a software component is given direct

• MCAL Drivers are a collection of functions, such as Read/Write/Initialize. They must be executed by another entity, such as the BSW or a CDD. Please see

19 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

regions, and therefore can corrupt each other's memory contents.

memory contents. Flash memory must be erased and enabled for writing by a different mechanism first. Note: The following implications arise from the Security point of view: Reading and execution of foreign code may be used to obtain information which is otherwise

corruptions, thereby affecting the behavior of the

peripheral address space. E.g.: Acknowledgement of an Interrupt is performed via a read access to the Interrupt Controller, Read access to peripherals may

Flash Memory Read, Execute and Write accesses do not modify flash

not intended for the software.

Use Case 1: Software Components in the same Partition.

Use Case 2: Software Components in different Partitions.

RAM Write access to RAM may produce memory

cause I/O errors.

Peripheral Side effects are possible even when reading from

software.

devices in use.

Legend:

X - Protection is needed

O - Protection is optional

arbitration at interfaces, etc.

peripheral devices.

Use Case 3: MCAL Drivers

[Figure](#page-17-0) [2.8](#page-17-0) for details.

access to peripheral devices.

AUTOSAR

• MCAL Drivers need a Read/Write access to the peripheral space of the respective peripheral hardware module. Depending on the hardware architecture, supervi-

The functional safety mechanism Memory Partitioning provides protection by means of restricting access to memory and memory-mapped hardware. Code executing in one partition cannot modify memory of a different partition. Memory partitioning enables to protect read-only memory segments, as well as to protect memory-mapped hardware. Moreover, Software Components which are executed in user-mode have

The mechanism Memory Partitioning can be implemented with the support of microcontroller hardware such as Memory Protection Unit or Memory Management Unit. The microcontroller hardware must be configured appropriately by the Operating System to facilitate detection and prevention of incorrect memory accesses. The execution of Software Components which are executed in non-trusted/user-mode memory parti-

In case of a memory access violation or a CPU instruction violation in a non-trusted/ user-mode partition, the faulty access is blocked and an exception is raised by the microcontroller hardware. The OS and the RTE handle the erroneous software partition by performing either a partition shut down or restart of all SW-Cs of this partition.

Note: The actual reaction of the Operating System can be configured though the Protection Hook implementation. Please consult the OS SWS[12](#page-19-2) document for further de-

Note: The AUTOSAR Document "Explanation of Error Handling on Application Level"[13](#page-19-3) provides additional information on error handling. Within the document it is explained how error handling can be performed and where the required data (e.g. substitute values) can be obtained from. Furthermore the document provides a detailed explanation (user's manual) on how OS-Application/Partition termination and restart in AUTOSAR

The ISO26262[14](#page-19-4) standard requires freedom from interference between Software Components of different ASIL ratings. However, freedom from interference be-

20 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

1. Memory Partitioning of SW-Cs with the same ASIL rating.

<span id="page-19-3"></span><sup>13</sup>CP\_EXP\_ApplicationLevelErrorHandling[\[5\]](#page-77-5), R4.2 Rev 1, Chapter 8, Chapter 10

<span id="page-19-2"></span><sup>12</sup>Specification of Operating System, V5.3.0 R4.1 Rev 3

sor mode of the processor may be additionally required.

restricted access to CPU instructions like e.g. reconfiguration.

<span id="page-19-0"></span>**2.1.3 Detection and Reaction**

tions is then monitored.

tails.

is performed.

<span id="page-19-1"></span>**2.1.4 Limitations**

<span id="page-19-4"></span><sup>14</sup>[ISO 26262-9 Clause 6]

AUTOSAR

tween Software Components of the same ASIL rating is not required by the stan-

OS-Applications which consist of a large number of Software Components are allowed. In case a single Software Component causes a violation which results in shutdown or restart of the entire memory partition, all other correctly working

The execution of trusted/supervisor-mode memory partitions is not controlled by means of the Operating System and some MMU/MPU hardware implementa-

The implementation of task-level partitioning is not mandatory for AUTOSAR OS implementations. Freedom from Interference within the OS-Application may be

Depending on the architecture of the Application Software and the implementation of microcontroller hardware and the OS, there is a performance penalty associated with the use of Memory Partitioning. This penalty increases with the

The current specification of the Basic Software does not specify memory partitioning for Basic Software Components with different ASIL ratings from different

SW-Cs of this memory partition are affected as well.

3. Memory Partitioning not supported on task-level.

4. Performance penalty due to Memory Partitioning.

2. Memory Partitioning is not applicable for trusted OS-Applications.

number of context switches which are performed per time unit.

Source: Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2

AUTOSAR OS shall support to terminate and restart OSApplications

AUTOSAR OS shall support isolation and protection of application software

dom from interference for software components with different ASIL ratings.

AUTOSAR shall support usage of hardware memory protection features to enhance

The following references to the ISO26262 standard are related to the aspects of free-

21 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

dard.

tions.

suppliers.

safety

therefore not supported.

5. No Basic Software Partitioning.

<span id="page-20-1"></span>**2.1.6 References to ISO26262**

<span id="page-20-0"></span>**2.1.5 References to AUTOSAR Documents**

AUTOSAR

Additionally, concepts related to software partitioning and memory-related faults are

**Table 2.4: ISO26262 Memory Partitioning References**

Timing is an important property of embedded systems. Safe behavior requires that the

The right time can be described in terms of a set of timing constraints that have to be satisfied. However, an AUTOSAR software component cannot ensure proper timing by itself. It depends on proper support by the AUTOSAR runtime environment and the basic software. During integration the timing constraints of the AUTOSAR software

According to ISO 26262[15](#page-21-2), the following Timing- and Execution-related faults can be

Timing protection and monitoring can be described as monitoring of the following properties: Monitoring that tasks are dispatched at the specified time, meet their execution

To guarantee that safety-related functions will respect their timing constraints, tasks monopolizing the CPU (such as heavy CPU load, many interrupt requests) shall be

22 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

considered as a cause for interference between software components:

• Incorrect synchronization between software elements

systems actions and reactions are performed within the right time.

covered.

*ID ISO26262 Reference* 01 Part 6: [7.4.9] Partitioning

<span id="page-21-0"></span>**2.2 Timing Monitoring**

components need to be ensured.

• Blocking of execution

• Incorrect allocation of execution time

time budgets, and do not monopolize OS resources.

<span id="page-21-2"></span><sup>15</sup>[ISO 26262-6, Annex D] D.2.2 Timing and execution

<span id="page-21-1"></span>**2.2.1 Fault Models**

• Deadlocks

• Livelocks

detected and handled.

 Part 6: [D.2.1] Part 6: [D.2.3] Part 9: [6.2] Part 9: [6.4.3] Part 9: [6.4.4]

02 Part 6: [7.4.11] Dependent failure analysis

AUTOSAR

<span id="page-22-0"></span>**2.2.2 Description**

discussed thereafter.

This topic is discussed in Chapter [2.3.](#page-28-0)

<span id="page-22-1"></span>**2.2.2.1 Supervised Entities**

<span id="page-22-2"></span>**2.2.2.2 Watchdog Manager**

Flow Monitoring:

to recover from this failure will be taken.

The following timing monitoring mechanisms are provided by AUTOSAR:

2. Temporal Program Flow Monitoring using the Watchdog Manager.

This chapter will explain the applicability of the Watchdog Manager for implementing timing monitoring of Application Software. Temporal Program Flow Monitoring consists of the mechanisms Deadline Supervision and Alive Supervision, which will be

The Watchdog Manager also provides a mechanism called Logical Supervision, which can be combined with Deadline Supervision to provide a high diagnostic coverage.

Also, an overview of the Timing Protection mechanisms of AUTOSAR OS will be given.

The Watchdog Manager supervises the execution of Application Software in an AU-TOSAR ECU. The logical units of supervision are called Supervised Entities. There is no fixed relationship between Supervised Entities and the architectural building blocks in AUTOSAR. Typically a Supervised Entity may represent one SW-Cs or a Runnable within an SW-C, a BSW module or CDD depending on the choice of the developer.

Important places in a Supervised Entity are defined as Checkpoints. The code of Supervised Entities is interlaced with function calls of the Watchdog Manager. Those

calls are used to report to the Watchdog Manager that a Checkpoint is reached.

The Watchdog Manager is a basic software module of the AUTOSAR Architecture.

The Watchdog Manager links the triggering of the Watchdog Hardware[16](#page-22-3) to the supervision of software execution. When a violation of the configured temporal and/or logical constraints on program execution is detected, a number of configurable actions

The Watchdog Manager provides the following mechanisms for Temporal Program

Alive Supervision: Periodic Supervised Entities have constraints on the frequency with which they are executed. By means of Alive Supervision, Watchdog Manager checks periodically if the Checkpoints of a Supervised Entity have been reached within the

23 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

<span id="page-22-3"></span><sup>16</sup>See CP\_EXP\_LayeredSoftwareArchitecture[\[3\]](#page-77-3), V3.4.0, R4.1 Rev 3, Page 42, Page 82.

1. Timing Protection mechanisms using the Operating System.

AUTOSAR

given limits. This means that Watchdog Manager checks if a Supervised Entity is run

Alive Supervision is performed using a single Checkpoint without transitions. The supervised Entity must cyclically call the Checkpoint to signal its timely operation. The Watchdog Manager is executed periodically by the Operating System to verify the

A Supervised Entity can also be monitored by multiple instances of Alive Supervision, therefore containing an independent checkpoint per Alive Supervision. Please see

<span id="page-23-0"></span>**Figure 2.9: Alive Supervision with independent Checkpoints**

CP\_SWS\_WatchdogManager[\[6\]](#page-77-6), V2.5.0, R4.1 Rev 3, Page 43, Chapter 7.1.5 Alive Supervision

Deadline Supervision: Aperiodic or episodic Supervised Entities have individual constraints on the timing between two Checkpoints. By means of Deadline Supervision, the Watchdog Manager checks the timing of transitions between two Checkpoints of a Supervised Entity. This means that the Watchdog Manager checks if some steps in a Supervised Entity take a time that is within the configured minimum and maximum.

24 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

not too frequently or not too rarely.

Checkpoint parameters.

[Figure](#page-23-0) [2.9.](#page-23-0)

Functions

Please see [Figure](#page-24-1) [2.10.](#page-24-1)

AUTOSAR

If the second Checkpoint is never reached, then Deadline Supervision will fail to detect this issue. This issue appears because the timing checks are performed by the

CP\_SWS\_WatchdogManager[\[6\]](#page-77-6), V2.5.0, R4.1 Rev 3, Page 61, Chapter 7.3 Watchdog Han-

According to the AUTOSAR OS Specification, a timing fault in a real-time system oc-

The AUTOSAR OS does not offer deadline supervision for timing protection. Deadline supervision is insufficient to correctly identify the Task or Interrupt causing a timing fault in an AUTOSAR system. A deadline violation may be caused by unrelated Tasks or Interrupts interfering with the execution. Please consult the AUTOSAR OS Specifica-

Whether a task or interrupt meets its deadline in a fixed priority preemptive operating

• The blocking time that Task/Interrupt suffers from lower priority Tasks/Interrupts

25 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

Watchdog Manager after the second Checkpoint is called.

<span id="page-24-1"></span>**Figure 2.10: Deadline Supervision**

tion[17](#page-24-2) for further details.

<span id="page-24-0"></span>**2.2.2.3 Timing Protection of the Operating System**

curs when a task or interrupt misses its deadline at runtime.

system like AUTOSAR OS is determined by the following factors:

• The execution time of Task/Interrupt in the system.

locking shared resources or disabling interrupts.

• The inter-arrival rate of Task/Interrupt in the system.

<span id="page-24-2"></span><sup>17</sup>Specification of Operating System, V5.3.0 R4.1 Rev 3, Chapter 7.7.2

dling

AUTOSAR

For safe and accurate timing protection it is necessary for the operating system to control these factors at runtime to ensure that Tasks/Interrupts can meet their respective deadlines. The AUTOSAR OS provides the following timing protection mechanisms:

1. Execution Time Protection. An upper bound for execution time of Tasks or Cat2[18](#page-25-1) Interrupts, the so called Execution Budget, is monitored via the OS to prevent

2. Locking Time Protection. An upper bound for blocking of resources, locking and suspending of interrupts, the so called Lock Budget, is monitored by the OS.

3. Inter-Arrival Time Protection. A lower bound between tasks being activated or Cat 2 Interrupts arriving, a so called Time Frame, is monitored via the OS to prevent

Note: Execution time enforcement requires hardware support, e.g. a timing enforcement interrupt. If an interrupt is used to implement the time enforcement, the priority of this interrupt shall be high enough to "interrupt" the supervised tasks or interrupts.

The Watchdog Manager provides three mechanisms for Temporal and Logical Program Flow Monitoring: Deadline Supervision, Alive Supervision and Logical Supervision.

The supervision mechanisms are configured statically. For the monitoring of a Super-

Based on the results from each of enabled mechanisms, the status of the Supervised Entity (called Local Status) is computed. When the status of each Supervised Entity is determined, then based on each Local Supervision Status, the status of the whole

Depending on the Local Supervision Status of each Supervised Entity and on the Global Supervision Status, the Watchdog Manager initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the

The following error recovery mechanisms can be employed by the Watchdog Manager:

In case the Supervised Entity is an SW-C or a CDD, then the Watchdog Manager may inform the Supervised Entity about supervision failures via the RTE Mode mechanism. The Supervised Entity may then take its actions to recover from that

<span id="page-25-1"></span><sup>18</sup>Category 2 Interrupts are managed by the Operating System. Category 1 Interrupts are executed

26 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

vised Entity, more than one supervision mechanism can be employed.

MCU is determined (called Global Supervision Status).

Supervised Entity to a global reset of the ECU.

1. Error Handling in the Supervised Entity

outside of the Operating System and therefore cannot be monitored.

failure.

timing errors.

timing errors.

<span id="page-25-0"></span>**2.2.3 Detection and Reaction**

AUTOSAR

The Watchdog Manager may register an entry with the Diagnostic Event Manager (DEM) when it detects a supervision failure. A Supervised Entity may take

If the Watchdog Manager module detects a supervision failure in a Supervised Entity which is located in a non-trusted partition, the Watchdog Manager module

The Watchdog Manager indicates to the Watchdog Interface when Watchdog Interface shall no longer trigger the hardware watchdog. After the timeout of the hardware watchdog, the hardware watchdog resets the ECU or the MCU. This leads to a re-initialization of the ECU and/or MCU hardware and the complete

In case an immediate, global reaction to the supervision failure is necessary, the Watchdog Manager may directly cause an MCU reset. This will lead to a reinitialization of the MCU hardware and the complete software. Usually, a MCU

Note: The AUTOSAR Document "Explanation of Error Handling on Application Level"[19](#page-26-1) provides additional information on error handling. Within the document it is explained how error handling can be performed and where the required data (e.g. substitute values) can be obtained from. Furthermore the document provides a detailed explanation (user's manual) on how OS-Application/Partition termination and restart in AUTOSAR

1. The granularity of Checkpoints is not fixed by the Watchdog Manager. Few coarse-grained Checkpoints limit the detection abilities of the Watchdog Manager. For example, if an application SW-C only has one Checkpoint that indicates that a cyclic Runnable has been started, then the Watchdog Manager is only capable of detecting that this Runnable is re-started and check the timing constraints. In contrast, if that SW-C has Checkpoints at each block and branch in the Runnable the Watchdog Manager may also detect failures in the control flow of that SW-C. High granularity of Checkpoints causes a complex and large configuration of the

2. The Deadline Supervision has a weakness: it only detects the delays (when the End Checkpoint is reported), but it does not detect the timeouts (when the End

27 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

<span id="page-26-1"></span><sup>19</sup>CP\_EXP\_ApplicationLevelErrorHandling[\[5\]](#page-77-5), R4.2 Rev 1, Chapter 8, Chapter 10

recovery actions based on that error entry.

may request a partition shutdown by calling the BswM.

reset will not re-initialize the rest of the ECU hardware.

2. Partition Shutdown

3. Reset by Hardware Watchdog

re-initialization of software.

4. Immediate MCU Reset

is performed.

<span id="page-26-0"></span>**2.2.4 Limitations**

Watchdog Manager.

Checkpoint is not reported at all).

AUTOSAR

3. The nesting of Deadline Supervision (i.e. start 1, start 2, end 2, end 1) is not

4. The Alive Supervision function with more than one checkpoint per Supervised Entity is not consistently specified within the Specification of Watchdog Manager document. For now it is recommended to support only one alive supervision

5. In order to shutdown or restart (as error reaction) a partition containing Supervised Entities, the integrator code (OS Application's restart task) must deactivate (or deactivate + activate) all Supervised Entities of the involved partition, by calling available functions of Watchdog Manager. This is a bit complex, in future releases of the Specification of Watchdog Manager document it is considered to

6. Libraries cannot call BSWs, so libraries cannot be supervised by Watchdog Manager. Deadline Supervision could be used however by placing checkpoints before

7. It is not standardized how BSW modules are identified with Supervised Entity

The following references to the ISO26262 standard are related to the aspects of freedom from interference for software components with different ASIL ratings. Concepts

**Table 2.5: ISO26262 Timing Monitoring References**

28 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

and after a library call in the module's code to supervise libraries.

Source: Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2

09 Part 6: [7.4.12] NOTE 2, Monitoring of program execution by an external element

supported.

IDs.

checkpoint per Supervision Entity.

<span id="page-27-0"></span>**2.2.5 References to AUTOSAR Documents**

AUTOSAR shall support program flow monitoring

AUTOSAR OS shall support timing protection

AUTOSAR OS shall support timing protection

related to timing supervision are covered.

<span id="page-27-1"></span>**2.2.6 References to ISO26262**

*ID ISO26262 Reference* 03 Part 6: [D.2.1] 08 Part 6: [D.2.2]

add a new function of Watchdog Manager for this.

AUTOSAR

Logical Supervision is a technique for checking the correct execution of software and

Control flow errors cause a divergence from the valid (i.e. coded/compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can for example lead to

According to ISO 26262[20](#page-28-3), the following Timing- and Execution-related faults can be

Logical and temporal monitoring of program sequences is used in the automotive industry and mentioned e.g. in ISO 26262 as a measure to detect failures of the processing units (i.e. CPU, microcontroller) and as measure for the detection of failures of

Faults in execution of program sequences (i.e. invalid execution of program sequences)

Logical monitoring of program sequences is required/recommended/proposed by ISO

Logical Supervision of the execution sequence of a program enables the detection of errors that cause a divergence from the valid program sequence during the error-free execution of the application. An incorrect program flow occurs if one or more program instructions are processed either in an incorrect sequence or not even processed at

The Watchdog Manager supervises the execution of Application Software in an AU-TOSAR ECU. The logical units of supervision are called Supervised Entities. There is

29 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

data inconsistencies, data corruption, or other software failures.

• Incorrect synchronization between software elements

can lead to data corruption, process crashes, or fail-silence violations.

considered as a cause for interference between software components:

<span id="page-28-0"></span>**2.3 Logical Supervision**

focuses on control flow errors.

<span id="page-28-1"></span>**2.3.1 Fault Models**

• Deadlocks

• Livelocks

the HW clock.

26262, IEC 61508, MISRA.

<span id="page-28-2"></span>**2.3.2 Description**

all.

• Blocking of execution

• Incorrect allocation of execution time

<span id="page-28-3"></span><sup>20</sup>[ISO 26262-6, Annex D] D.2.2 Timing and execution

AUTOSAR

no fixed relationship between Supervised Entities and the architectural building blocks in AUTOSAR. Typically a Supervised Entity may represent one SW-Cs or a Runnable within an SW-C, a BSW module or CDD depending on the choice of the developer.

Places relevant for logical supervision in a Supervised Entity are defined as Checkpoints. The code of Supervised Entities is interlaced with function calls of the Watchdog Manager. Those calls are used to report to the Watchdog Manager that a Checkpoint

Each Supervised Entity has one or more Checkpoints. The Checkpoints and Transi-

A Graph may have one or more[21](#page-29-0) initial Checkpoints and one or more final Checkpoints. Any sequence of starting with any initial checkpoint and finishing with any final

A graph within a Supervised Entity is called an Internal Graph. Checkpoints from different Supervised Entities can be connected by External Transitions, forming an External

[Figure](#page-30-1) [2.11](#page-30-1) shows a Graph representation of a While-Loop, which consists of Check-

<span id="page-29-0"></span><sup>21</sup>Internal graphs can have only one initial Checkpoint. External graphs can have multiple initial Check-

30 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

checkpoint is correct, assuming that the checkpoints belong to the same Graph.

tions between the Checkpoints of a Supervised Entity form a Graph.

is reached.

Graph.

points.

points and Transitions.

AUTOSAR

<span id="page-30-1"></span>**Figure 2.11: Abstract Control Flow Graph of a While-Loop**

a Graph.

<span id="page-30-0"></span>**2.3.3 Detection and Reaction**

execution of program sequences.

CP\_SWS\_WatchdogManager[\[6\]](#page-77-6), V2.5.0, R4.1 Rev 3, Chapter 7.1.7 Logical Supervision

cording to the configured Graphs. This is called Logical Supervision.

details of Timing Monitoring mechanisms are described in Chapter [2.2.](#page-21-0)

At runtime, the Watchdog Manager verifies if the supervised Entities are executed ac-

Also, the Watchdog Manager can verify the timing of Checkpoints and Transitions within

The timing of Transitions between Checkpoints can be verified via Deadline Supervision, whereas Logical Monitoring verifies the correct order of the Checkpoints. The

During design phase the valid program sequences are identified and modeled. During runtime the Watchdog Manager uses this model to supervise or monitor the proper

The Watchdog Manager provides three mechanisms for Temporal and Logical Program Flow Monitoring: Deadline Supervision, Alive Supervision and Logical Supervision.

31 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

AUTOSAR

The supervision mechanisms are configured statically. For the monitoring of a Super-

Based on the results from each of enabled mechanisms, the status of the Supervised Entity (called Local Status) is computed. When the status of each Supervised Entity is determined, then based on each Local Supervision Status, the status of the whole

Depending on the Local Supervision Status of each Supervised Entity and on the Global Supervision Status, the Watchdog Manager initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the

In case the Supervised Entity is an SW-C or a CDD, then the Watchdog Manager may inform the Supervised Entity about supervision failures via the RTE Mode mechanism. The Supervised Entity may then take its actions to recover from that

The Watchdog Manager may register an entry with the Diagnostic Event Manager (DEM) when it detects a supervision failure. A Supervised Entity may take

If the Watchdog Manager module detects a supervision failure in a Supervised Entity which is located in a non-trusted partition, the Watchdog Manager module

The Watchdog Manager indicates to the Watchdog Interface when Watchdog Interface shall no longer trigger the hardware watchdog. After the timeout of the hardware watchdog, the hardware watchdog resets the ECU or the MCU. This leads to a re-initialization of the ECU and/or MCU hardware and the complete

In case an immediate, global reaction to the supervision failure is necessary, the Watchdog Manager may directly cause an MCU reset. This will lead to a

Note: The AUTOSAR Document "Explanation of Error Handling on Application Level"[22](#page-31-0) provides additional information on error handling. Within the document it is explained how error handling can be performed and where the required data (e.g. substitute values) can be obtained from. Furthermore the document provides a detailed explanation

32 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

re-initialization of the MCU hardware and the complete software.

<span id="page-31-0"></span><sup>22</sup>CP\_EXP\_ApplicationLevelErrorHandling[\[5\]](#page-77-5), R4.2 Rev 1, Chapter 8, Chapter 10

vised Entity, more than one supervision mechanism can be employed.

MCU is determined (called Global Supervision Status).

The following error recovery mechanisms can be employed:

Supervised Entity to a global reset of the ECU.

1. Error Handling in the Supervised Entity:

recovery actions based on that error entry.

may request a partition shutdown by calling the BswM.

failure.

2. Partition Shutdown

3. Reset by Hardware Watchdog

re-initialization of software.

4. Immediate MCU Reset

AUTOSAR

(user's manual) on how OS-Application/Partition termination and restart in AUTOSAR

1. For Logical Supervision, Watchdog manager does not support any overlapping graphs - a checkpoint shall belong to maximum one Graph. This is required to be

2. Watchdog Manager does not support Logical Supervision of concurrently executed Supervised Entities, because it follows only one instance of a Graph at a

3. In order to shutdown or restart (as error reaction) a partition containing Supervised Entities, the integrator code (OS Application's restart task) must deactivate (or deactivate + activate) all Supervised Entities of the involved partition, by call-

The following references to the ISO26262 standard are related to the aspects of freedom from interference for software components with different ASIL ratings. Concepts

09 Part 6: [7.4.12] NOTE 2, Monitoring of program execution by an external element and Temporal monitoring of

**Table 2.6: ISO26262 Logical Supervision References**

In a distributed system, the exchange of data between a sender and the receiver(s) can affect functional safety, if its safe behavior safety depends on the integrity of such data (see "Exchange of Information" fault example in the beginning of this chapter).

33 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

able to allocate a received Checkpoint notification to a Graph.

ing available functions of Watchdog Manager.

Source: Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2

<span id="page-32-1"></span>**2.3.5 References to AUTOSAR Documents**

AUTOSAR shall support program flow monitoring

<span id="page-32-2"></span>**2.3.6 References to ISO26262**

program execution

<span id="page-32-3"></span>**2.4 End-2-End Protection**

*ID ISO26262 Reference* 03 Part 6: [D.2.1] 08 Part 6: [D.2.2]

related to logical supervision are covered.

is performed.

<span id="page-32-0"></span>**2.3.4 Limitations**

time.

AUTOSAR

Therefore, such data shall be transmitted using mechanisms to protect it against the

According to ISO 26262[23](#page-33-1), the following Exchange of Information-related faults can be considered for each sender or each receiver software component executed in different

effects of faults within the communication link.

<span id="page-33-0"></span>**2.4.1 Fault Models**

software partitions or ECUs:

• Loss of information;

• Delay of information;

• Insertion of information;

• Corruption of information;

• Incorrect sequence of information;

• Masquerade or incorrect addressing of information;

• Blocking access to a communication channel.

<span id="page-33-1"></span><sup>23</sup> [ISO 26262-6, Annex D] D.2.4 Exchange of Information

• Asymmetric information sent from a sender to multiple receivers;

• Information from a sender received by only a subset of the receivers;

<span id="page-33-2"></span>**Figure 2.12: End-2-End Protection** CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.2.1, R4.1 Rev 3

34 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

• Repetition of information;

AUTOSAR

The concept of End-2-End protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link (see [Figure](#page-33-2) [2.12\)](#page-33-2). Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), systematic faults within the software implementing the VFB communication (e.g. RTE, IOC, COM and network

The following faults related to message exchange via communication network have

Loss of information A type of communication fault, were information or parts of information are removed from a

Masquerading A type of communication fault, were non-authentic information is accepted as authentic

A type of communication fault, which changes information.

**Table 2.7: Fault Models of a Communication Network** CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.2.1, R4.1 Rev 3, Chapter 4.3.3

From the perspective of Software Components, data transmission via the RTE behaves like a simple point-to-point connection. However, the implementation of this abstraction requires a highly complex infrastructure made up of software layers, communication stacks, drivers and the underlying hardware. Along with the complexity, the number of

The use of the End-2-End protection mechanism assumes that the integrity of safetyrelevant data has to be maintained during communication, protecting the data against

35 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

Insertion of information A type of communication fault, were additional information is inserted into a stream of transmitted

Incorrect addressing A type of communication fault, were information is accepted from an incorrect sender or by an

A type of communication fault, which modifies the sequence of the information in a stream of

A type of communication fault, were receivers do receive different information from the same

A type of communication fault, were some receivers do not receive the information

A type of communication fault, were the access to a communication channel is blocked.

Delay of information A type of communication fault, were information is received later than expected.

A type of communication fault, were information is received more than once.

stacks) inside the ECU and outside, such as on Gateways.

stream of transmitted information.

information by a receiver.

transmitted information.

incorrect receiver.

been considered in the End-2-End Library.

information.

sender.

potential sources for failures also increases.

the effects of faults within the communication link.

**Fault Model Description**

Repetition of information

Incorrect sequence of

Asymmetric information sent from a sender to multiple receivers

Information from a sender received by only a subset of the receivers

Blocking access to a communication channel

<span id="page-34-0"></span>**2.4.2 Description**

information

Corruption of information

AUTOSAR

The most important aspects of the End-2-End protection are the standardization of the protection capabilities and the flexible applicability of the mechanism. Mechanisms for safe data communication within and between ECUs though the concept of End-2-End

The architecture of the End-2-End protection is implemented as follows: Data Elements consisting of Application Data are extended on the sender side with additional control information, the End-2-End header. The control information usually contains a Checksum, a Counter and other options. The extended data element is provided to the RTE for transmission, as shown in [Figure](#page-35-1) [2.13.](#page-35-1) It shows the principle of E2E, but not all details required for implementation. Especially the usage of the RTE Data Transformer

Data Elements are verified at the receiver side by processing the contents of the End-2- End header against the Application Data. After the received data element is processed and accepted as correct, the control information is removed and Application Data is

AUTOSAR specifies a set of standardized and configurable End-2-End profiles, which implement a set of protection mechanisms and specify the data format for the attached

An End-2-End Profile uses a subset of the following data protection mechanisms:[24](#page-35-2)

36 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

to encode/decode complex data elements is omitted for simplicity.

protection will be described in this chapter.

<span id="page-35-1"></span>**Figure 2.13: Data Element for RTE**

<span id="page-35-0"></span>**2.4.2.1 End-2-End Profiles**

End-2-End header.

CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.2.1, R4.1 Rev 3, Chapter 8.1

provided to the target Software Component.

The error handling is performed at the receiver.

<span id="page-35-2"></span><sup>24</sup>CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.2.1, R4.1 Rev 3, SWS\_E2E\_00221

AUTOSAR

1. CRC Checksum, provided by the CRC library;

checked at receiver side for correct incrementation;

the system may contain potentially several ECUs).

ment timeout

specify Profiles 5 and 6.

follows:

2. Sequence Counter incremented at every transmission request, the value is

3. Alive Counter incremented at every transmission request, the value checked at the receiver side if it changes at all, but correct incrementation is not checked

4. A specific ID for every port data element sent over a port (global to system, where

5. Timeout detection: Receiver communication timeout and Sender acknowledge-

Three End-2-End Profiles are specified in the AUTOSAR Standard, Profile 1 with two variants, End-2-End Profile 2 and End-2-End Profile 4. Upcoming releases will also

Only the standardized End-2-End profiles shall be used, non-standard End-2-End Profile configurations may only be used in special cases, such as for legacy software.

The protection mechanisms of the End-2-End Profile 1 are described in Table 8 as

**Mechanism Description Fault Model**

CRC calculation. The CRC calculation is illustrated in [Figure](#page-37-0) [2.14.](#page-37-0) The Data ID value is not explicitly sent. As the ID is only known at the sender and the receiver, the CRC calculation can only be correctly

elements, the Counter and the Data ID. This value is explicitly sent.

**Table 2.8: Mechanisms in End-2-End Profile 1**

[Figure](#page-37-0) [2.14](#page-37-0) illustrates how the CRC calculation is performed in the End-2-End Profile 1. The value of Data ID is calculated into the CRC value, so both communication partners

37 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

must use the same Data ID to correctly verify the CRC Checksum of a message.

Counter A 4Bit Counter is incremented with every Send-Request. This Value is

Timeout Using a non-blocking read, the receiver can determine if the value of the counter has been increased.

Data ID Each sender-receiver port has a unique 16-Bit ID, which is used in the

performed by the corresponding partners.

CRC A CRC Checksum (8-Bit) calculation is performed over all data

explicitly sent.

AUTOSAR

AUTOSAR CP R23-11

Repetition, deletion, insertion, incorrect sequence

Insertion, addressing

Deletion, delay

faults

Corruption

<span id="page-37-0"></span>**Figure 2.14: CRC Calculation in End-2-End Profile 1** CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.2.1, R4.1 Rev 3, Chapter 8.3.4

Faults is diminished. This fault model is called Masquerading.

of the sequence counter determines which Data ID is used.

explicitly sent.

sums. This however limits the number of independent Data IDs to 255.

Data IDs.

Counter values to 256.

number of messages.

Sequence Number (Counter)

Although the length of the Data ID is 16 bits, leading to a large number of individual Data IDs, the length of the CRC checksum is only 8 bits. This means that different Data IDs will produce the same CRC checksum, thus limiting the number of independent

If a message is routed to the wrong destination, e.g. due to Bit-flips in a gateway, and the Data IDs produce the same CRC checksum, then the receiver would accept the misdirected message, assuming that the current counter value and the length of the message are both correct. The extent of the underlying protection against Addressing

It is possible to restrict the Data ID values so there is no overlap in the CRC Check-

The End-2-End Profile 2 takes a different approach in the use of the Data ID protection mechanisms. Each sender-receiver port pair has a list of Data IDs. The current value

An appropriate selection of Data IDs is required to increase the number of messages for which detection of masquerading is possible. However, there will be overlaps of the 8-Bit Data ID and Counter values, limiting the number of independent Data IDs and

If a single erroneously received message does not violate the safety goal of the system, then the End-2-End Profile 2 allows for protection against masquerading for a greater

A 4Bit Counter is incremented with every Send-Request. This Value is

5

38 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

**Mechanism Description Fault Model**

AUTOSAR

AUTOSAR CP R23-11

Unintended message repetition, message loss, insertion of messages, re-sequencing

4

The Data ID used for CRC calculation is an element of a pre-defined list and depends on the current value of the Counter. The list of Data IDs is unique for each Data Element and only known to the sender and

elements, the Counter and the Data ID. This value is explicitly sent.

**Table 2.9: Mechanisms in End-2-End Profile 2**

AUTOSAR supports PDUs up to 4kB in size, either through the TCP/IP stack or through TP services of FlexRay TP, CAN TP, etc. The End-2-End Profiles 1 and 2 support an ASIL-D compliant transmission of up to 30 or 42 byte PDUs, due to the short 8-Bit CRC

The AUTOSAR Release 4.2.1 introduces a new End-2-End Profile. The End-2-End Profile 4 is specifically designed for ASIL-D compliant transmission of long data. This is supported by the use of a special 32-Bit CRC polynomial. This polynomial is superior to the widely used IEEE 802.3 CRC, as it provides a higher Hamming Distance for long

**Mechanism Description Fault Model**

the CRC bytes) and over the user data. This Value is explicitly sent. Note: This CRC polynomial is different from the CRC-polynomials

The receiver reads the currently available data, i.e. checks if new data

**Table 2.10: Mechanisms in End-2-End Profile 4**

The End-2-End Profile 4 header provides the following control fields, which are trans-

<span id="page-38-0"></span>**Figure 2.15: End-2-End Profile 4 header**

39 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

Then, by means of the counter, the receiver can detect loss of

Counter A 16 Bit Counter is incremented with every Send-Request. This Value

CRC The 32 Bit CRC is calculated over the entire E2E header (excluding

used by FlexRay, CAN, LIN and TCP/IP.

Data **ID** The 32 Bit Data ID shall be unique for a specific data element within

is explicitly sent.

the network of ECUs. This Value is explicitly sent.

communication and timeouts.

is available.

mitted together with the protected data.

Timeout detection must be implemented by the SW-C. Message loss,

8 bit (not explicitly sent)

Safety Code (CRC) A CRC Checksum (8-Bit) calculation is performed over all data

the receiver.

Message Key used for CRC calculation (Data

Timeout (detection and handling implemented

by SW-C)

checksum.

data.

Timeout (detection and handling implemented

by SW-C)

ID)

AUTOSAR

AUTOSAR CP R23-11

Insertion of messages, masquerading

Message corruption, insertion of messages (masquerading)

Unintended message repetition, message loss, insertion of messages, re-sequencing

Message corruption, insertion of messages (masquerading)

Insertion of messages, masquerading

Message loss, message delay

message delay

Contrary to E2E Profiles 1 and 2, there is an explicit transmission of the data length, as data packets do not have a standard size. The 16 bits Length field is introduced to support variable-size data, which can have a different length in each transmission

Data Elements are verified at the receiver side by processing the contents of the End-2- End header against the Application Data using the End-2-End Profile's check-function. It determines whether the received data of this cycle is correct and provides additional

The AUTOSAR Release 4.2.1 introduces a State Machine, which helps to determine whether the received Application Data is acceptable with a greater level of detail. A new level of abstraction is introduced, so applications receive an overall status of the

The new state machine supports configurable settings for the number of lost or repeated packets, recoverable and non-recoverable communication faults, as well as initialization of communication. [Figure](#page-38-0) [2.15](#page-38-0) illustrates the design and features of the

40 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

communication, instead of dealing with the status of every single message.

cycle. Also there is an explicit transmission of the Data ID.

<span id="page-39-0"></span>**2.4.2.2 End-2-End State Machine**

information in case of detected faults.

state machine.

AUTOSAR

**Figure 2.16: End-2-End State Machine**

means of COM Callouts.

2-End callouts.

CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.0.0-0.10.4, R4.1 Rev 3, Chapter 7.8.1

<span id="page-40-0"></span>**2.4.2.3 Integration of the End-2-End Protection Library**

between SW-Cs by means of End-2-End Protection Wrapper.

To enable the proper usage of the End-2-End Library, different solutions are possible. They may depend on the integrity of RTE, COM or other basic software modules as

The End-2-End Library can be used to protect safety-related data elements exchanged

Furthermore, the End-2-End Library can be used to protect safety-related I-PDUs by

It is also possible to have mixed scenarios, where some data elements are protected at the SW-C level (e.g. with End-2-End protection Wrapper) and some with COM End-

Introduced in AUTOSAR Release 4.2.1, the RTE Data Transformer can also be used to protect data exchange of complex data elements between ECUs at the RTE level.

41 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

well as the usage of other SW/HW mechanisms (e.g. memory partitioning).

AUTOSAR

<span id="page-41-0"></span>**2.4.2.4 End-2-End Protection Wrapper**

the End-2-End Library.

Please see [Figure](#page-42-1) [2.17.](#page-42-1)

stack.

The End-2-End Protection Library can be used to protect the data communication between SW-Cs at the RTE level. To accomplish this, the End-2-End Protection Wrapper functions as a wrapper over the Rte\_Write and Rte\_Read functions, which are offered to SW-Cs. The End-2-End Protection Wrapper encapsulates the Rte\_Read/ Write invocations of the Software Component and protects the data exchange using

In this approach, every safety-related SW-C has its own additional sub-layer (a .h/.c file pair) called the End-2-End Protection Wrapper, which is responsible for marshalling of complex data elements into the layout identical to the corresponding I-PDUs (for inter-ECU communication), and for correct invocation of End-2-End Library and of RTE.

The usage of the End-2-End Protection Wrapper allows a use of VFB communication

The communication between such SW-Cs can be within an ECU (which means on the same or different cores or within the same or different memory partitions of a micro-

The end-to-end protection is a systematic solution for protecting SW-C communication, regardless of the communication resources used (e.g. COM and network, OS/ IOC or internal communication within the RTE). Relocation of SW-Cs may only require selection of other protection parameters, but no changes on SW-C application code.

Also, the use of the End-2-End protection wrapper supports safe communication between software components despite a potentially unsafe communication software

Note: The End-2-End Protection Wrapper does not support multiple instantiation of the SW-Cs. This means, if an SW-C is supposed to use End-2-End Protection Wrapper, then this SW-C must be single-instantiated. This limitation is based on the fact that multiple instances of a Software Component would have the same DataID, thus limiting

42 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

the capabilities of the underlying protection mechanisms.

between SW-Cs, without the need of further measures to ensure VFB's integrity.

controller) or across ECUs (SW-Cs connected by a VFB also using a network).

AUTOSAR

<span id="page-42-1"></span>**Figure 2.17: End-2-End Protection Wrapper - Communication Overview**

In an ECU system where integrity of operation is not provided for COM and RTE, it is

On the sender ECU, there is a dedicated SW-C called the Transmission Manager, containing End-2-End Protection Wrapper. The Transmission Manager collects safetyrelated data from related SW-Cs, combines them and protects them using the End-2-End Protection Wrapper. Finally, it provides the combined and protected Data as a

On the receiver ECU a Transmission Manager does the reverse steps for the reception

The Transmission Manager replaces the duties of the RTE and COM, such as merging

Note: The Transmission Manager SW-C module is neither part of End-2-End Library nor part of AUTOSAR. Also, the integrity of RTE communication between the SW-Cs

43 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.2.1, R4.1 Rev 3, Chapter 13.1.1

possible to transmit safety-related data through the network.

of Data Elements into PDUs and ensuring the integrity of data.

and the Transmission Manager shall be protected by other measures.

Data Element to the RTE. Please see [Figure](#page-43-1) [2.18.](#page-43-1)

<span id="page-42-0"></span>**2.4.2.5 Transmission Manager**

of such data.

AUTOSAR

<span id="page-43-1"></span>**Figure 2.18: Transmission Manager - Sender ECU**

<span id="page-43-0"></span>**2.4.2.6 COM End-2-End Callout**

CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.2.1, R4.1 Rev 3, Chapter 13.1.2

parameters that are appropriate for the given I-PDU.

In this approach, the End-2-End Library is used to protect the data exchange between COM modules. The End-2-End Library is invoked by COM, through COM End-2-End callouts, to protect and check the I-PDUs. The callout invokes the End-2-End Library

For each I-PDU to be protected and checked there is a separate callout function. Each callout function "knows" how each I-PDU needs to be protected and checked. This means that the callout invokes the End-2-End Library functions with settings and state

This solution works with all communication models, multiplicities offered by RTE for inter-ECU communication. In contrast to the Transmission Manager, this solution can only be used in systems where the integrity of operation of COM and RTE is provided.

44 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

with parameters appropriate for a given I-PDU. Please see [Figure](#page-44-1) [2.19.](#page-44-1)

AUTOSAR

<span id="page-44-1"></span>**Figure 2.19: COM Callout - Overview**

<span id="page-44-0"></span>**2.4.2.7 RTE Data Transformer**

a complex data element.

brary invocation can be illustrated as follows:

CP\_SWS\_E2ELibrary[\[7\]](#page-77-7), V3.2.1, R4.1 Rev 3, Chapter 13.2.1

protect the exchange of complex data elements between ECUs.

however limited by the physical properties of the interconnection bus.

serialized data array size can be dynamic on a transmission cycle basis.

are one or more data types (primitive data types), like in a C struct.

Introduced in AUTOSAR Release 4.2.1, the RTE Data Transformer can be used to

The main difference between the previously described mechanisms for End-2-End Li-

The End-2-End protection wrapper extends the complex data element[25](#page-44-2) under protection by adding data elements of the End-2-End header. The additional data elements can be seen by the SW-C but are ignored. The RTE Protection Wrapper, therefore, does not support the protection of individual signals, unless they are embedded within

COM maps the individual signals of a complex data element into PDUs. Using COM Callouts, the contents of the entire PDU are protected. The maximum PDU size is

Complex data elements can be prepared for transmission by being specifically arranged in a Byte-Array by a process called serialization. The serialized data array can be then protected using the End-2-End Library as a single piece. Furthermore, the

<span id="page-44-2"></span><sup>25</sup>A complex data element is an instance of a complex data type. Inside a complex data type, there

45 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

AUTOSAR

<span id="page-45-0"></span>**Figure 2.20: RTE Data Transformer - Overview**

<span id="page-45-1"></span><sup>26</sup>CP\_SWS\_E2ETransformer[\[8\]](#page-77-8), V0.9.1, R4.2 Rev 1

Ethernet)"

RTE is provided.

protocols.

Based on Concept "Sender/Receiver Serialization", V0.51, R4.2 Rev 1, Page 31, Figure 8 "Use Case 1: Transmission of large composite data types over networks with large PDUs (e.g

As illustrated in [Figure](#page-45-0) [2.20,](#page-45-0) the RTE Data Transformer accepts complex data (either a Sender/Receiver data element or a Client/Server operation with its arguments) from the RTE, performs a configurable chain of data transformations (such as Serialization, End-2-End Protection, Cryptographic functions, Compression) and provides the resulting byte array, which is finally transmitted to the receiver by COM (or RTE during intra-ECU communication). Data transformation for End-2-End Protection is implemented

The complete configuration of the RTE Data Transformer is performed via AUTOSAR System Template for Inter-ECU communication and Software-Component Template for Intra-ECU communication. The resulting code is fully generated and executed via the RTE. The Software Components do not have to be aware of the specific protection mechanism used, unless detailed knowledge of the detected faults is required. The RTE Data Transformer can only be used in systems, where the integrity of operation of

Note: The serialized data array size is not restricted by the PDU size of the interconnection network, as large data arrays can be transmitted using existing transport

46 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

by the End-2-End Transformer[26](#page-45-1), which internally uses the End-2-End Library.

AUTOSAR

Note: The individual data transformations are performed on data arrays and not complex data elements, therefore serialization is the first and respectively last data trans-

The End-to-End Communication Protection related features are implemented in AU-TOSAR 4.0 as a standard library. This library provides End-2-End communication protection mechanisms that enable the sender to protect data prior to transmission and

When the End-2-End Library is used, the detection of communication faults is signaled

Note: The AUTOSAR Document "Explanation of Error Handling on Application Level"[27](#page-46-2) provides additional information on error handling. Within the document it is explained how error handling can be performed and where the required data (e.g. substitute values) can be obtained from. Furthermore the document provides a detailed explanation (user's manual) on how OS-Application/Partition termination and restart in AUTOSAR

1. The appropriate usage of the End-2-End Library alone is not sufficient to achieve a safe End-2-End communication. Solely the user is responsible to demonstrate that the selected profile provides sufficient error detection capabilities for the considered network (e.g. by evaluation hardware failure rates, bit error rates, number of nodes in the network, repetition rate of messages and the usage of a gateway).

2. A communication between Software Components over the RTE is more than a simple Point-to-Point connection. Further fault models have to be considered, such as RTE errors in Data Conversion, Filtering, missing notifications, wrong order of parameters in client-server communication and delays in transmission. Those failure modes also have to be considered during the development of a

Local RTE communication can be protected against some of the faults mentioned above by other mechanisms, such as an RTE which employs internal partitioning

3. The use of the End-2-End protection for all Software Component communications of an ECU may be prohibitive due to runtime-overheads. Also, the limitations associated with the uniqueness of DataIDs may prevent this approach on Profile

47 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

the receiver to detect and handle errors in the communication link at runtime.

formation performed by the RTE Data Transformer.

<span id="page-46-0"></span>**2.4.3 Detection and Reaction**

to the receiver.

is performed.

<span id="page-46-1"></span>**2.4.4 Limitations**

safety-relevant system.

1 and 2 due to masquerading.

and other safety mechanisms and measures.

<span id="page-46-2"></span><sup>27</sup>CP\_EXP\_ApplicationLevelErrorHandling[\[5\]](#page-77-5), R4.2 Rev 1, Chapter 8, Chapter 10

AUTOSAR

4. The End-2-End Protection does not guarantee data actuality, because the End-

AUTOSAR shall offer methods to protect safety related data communication against

The following references to the ISO26262 standard are related to the aspects of freedom from interference for software components with different ASIL ratings. Concepts

**Table 2.11: ISO26262 Exchange of Information References**

48 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

2-End Profiles do not incorporate time stamps in the control data.

Source: Requirements on AUTOSAR Features, V1.2.1, R4.1 Rev 2

AUTOSAR shall provide end-to-end protection support as a library

AUTOSAR shall use hardware communication data integrity mechanisms

<span id="page-47-0"></span>**2.4.5 References to AUTOSAR Documents**

related to exchange of information are covered.

10 Part 6: [7.4.12] NOTE 2, Detection of data errors

<span id="page-47-1"></span>**2.4.6 References to ISO26262**

*ID ISO26262 Reference* 03 Part 6: [D.2.1] 09 Part 6: [D.2.4]

corruption

AUTOSAR

<span id="page-48-0"></span>**3 Functional Safety Measures**

the definition of AUTOSAR Basic Software.

005 Semi-formal Notations ISO 26262-6 Table 2,

<span id="page-48-1"></span>**3.1 Functional Safety Measures of AUTOSAR**

ISO26262-6 Table 1, 1c

ISO26262-6 Table 1, 1e

ISO26262-6 Table 1, 1f

ISO26262-6 Table 1,1h

1c Semi-formal notations

ISO26262-6 Table 3, 1c

ISO26262-6 Table 3, 1e

ISO26262-6 Table 3, 1g

data errors

execution

NOTE 3

ISO 26262-6 [7.4.12] NOTE 2, Detection of

ISO 26262-6 [7.4.12] NOTE 2, Temporal monitoring of program

5

49 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

from AUTOSAR.

**ID Functional Safety Measures**

002 Use of well-trusted

003 Use of unambiguous graphical representation

conventions

004 Use of naming

006 Restricted size of interfaces

007 Loose coupling

008 Restricted use of interrupts

009 Detection of data errors

monitoring

011 Graceful degradation ISO 26262-6 [7.4.12]

010 Control flow

between software components

001 Enforcement of strong typing

design principles

In addition to Functional Safety mechanisms provided by AUTOSAR, the development of safety-relevant software is supported by Functional Safety measures which originate

The following table provides a list of examples of ISO26262 Requirements mapped to

**ISO Reference AUTOSAR Requirement/Feature**

FO\_MMOD\_MetaModel\_059

Standard representation of the FO\_MMOD\_MetaModel\_059

AUTOSAR\_MOD\_AITable.xls CP\_EXP\_AIUserGuide\_442

FO\_MMOD\_MetaModel\_059

CP\_EXP\_AIChassis\_270

CP\_EXP\_AIPowertrain\_269

CP\_SWS\_E2ELibrary\_428 CP\_SWS\_CRCLibrary\_016

CP\_SWS\_WatchdogManager\_080

Matrix.

CP\_EXP\_AIBodyAndComfort\_268

CP\_EXP\_LayeredSoftwareArchitecture\_053

AUTOSAR Application Interfaces definition:

Per domain, application interfaces were proposed:

CP\_EXP\_AIOccupantAndPedestrianSafety\_271 CP\_EXP\_AIHMIMultimediaAndTelematics\_272

CP\_EXP\_LayeredSoftwareArchitecture\_053

CP\_EXP\_InterruptHandlingExplanation\_307

CP\_EXP\_LayeredSoftwareArchitecture\_053 Please see: Integration and Runtime Aspects - Partitioning Example of restarting partition. CP\_SWS\_FunctionInhibitionManager\_082

Please see: Interfaces: General Rules Layer Interaction

AUTOSAR

Acceptance Test for the AUTOSAR Stack

Fulfilled by AUTOSAR Quality Management

4

**Table 3.1: Mapping of ISO26262 Requirements to AUTOSAR Basic Software**

Traceability is a prerequisite for the implementation of safety-relevant systems. AU-TOSAR provides traceability from the AUTOSAR project objectives to the software

<span id="page-49-1"></span>**3.3 Development Measures and the Evolution of the Standard**

The AUTOSAR standard follows a defined life cycle, which is enforced by a dedicated Change Management. Therefore, the AUTOSAR version which is used during the

Systematic Faults during product development can be reduced when a defined version of AUTOSAR is used, as the specifications, the interfaces and the behavior can be

During the development of AUTOSAR specifications, a tracking of findings and bug fixes is performed with well-established tools ("Bugzilla"). Therefore it is possible to follow the incorporation of findings and bug fixes for the users of an AUTOSAR version

In model-based development, a hierarchically structured model of function blocks with well-defined inputs and outputs is used to control complexity, to model the functionality and to support code generation. Please see ISO26262 Part 6, Annex B for details. Model-based development is supported due to the use of standardized interfaces and exchange formats, as well as due to the flexibility of the AUTOSAR methodology to

The development process of AUTOSAR Specifications involves a comprehensive review process by multiple parties and work packages. The development milestones and the associated review process conditions are defined by AUTOSAR Quality Manage-

AUTOSAR supports the argumentation of Freedom from Interference by providing functional safety mechanisms. Please see [chapter](#page-8-0) [2](#page-8-0) for details on AUTOSAR Func-

50 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

Table 7, 1k Table 10, 1b

ISO26262-8 10.4.3-10.4.6

012 Interface test ISO 26262-6

specifications of the AUTOSAR architecture.

product development can be easily referenced.

Management

013 Document

<span id="page-49-0"></span>**3.2 Traceability**

clearly established.

support extensions.

tional Safety Mechanisms.

ment.

well ahead series production.

AUTOSAR

AUTOSAR provides a clear definition of people assignment to work packages, based

AUTOSAR provides a definition of the generic Software Architecture, based on modu-

Not all functional safety measures, which may be required for the development of safety-relevant applications, are delivered by AUTOSAR. Therefore the implementers of safety-relevant applications must ensure that the safety development life cycle is

As an example, the following functional safety measures are neither enforced nor de-

• The AUTOSAR specification does not define Safety Elements out of Context

• The AUTOSAR Specification does not define the use of systematic and structured techniques for system examination, risk analysis and management, such

• Implementation techniques of Software Components such as low complexity, ro-

bustness, defensive programming, conventions, coding rules.

• Validation and Verification against the AUTOSAR specification.

• Defect reporting, tracking, resolution with regard to implementation.

51 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

• Tracing of AUTOSAR features to Software Component implementation.

as Hazard Analysis (HARA) and Hazard & Operability Analysis (HAZOP).

<span id="page-50-0"></span>**3.4 Functional Safety Measures not delivered by AUTOSAR**

on the high expertise in the respective fields.

larity, formality and model-based development.

• No overall safety concept.

• No AUTOSAR safety case

• No confirmation measures

• No functional safety audits

• Software integration testing

• No conformance test

• No ASIL identification

livered by AUTOSAR. This list does not imply completeness.

• No dependent failure analysis is performed.

(SEooC) as described in ISO26262 Part 10, Chapter 9.

adequate.

AUTOSAR

<span id="page-51-0"></span>**3.5 Safety related Extensions of Methodology and Templates**

standardized form by means of the AUTOSAR templates.

the safety requirements as part of the AUTOSAR templates.

• Declare the safety mechanisms/safety measures[1](#page-51-2)

TOSAR system as part of the AUTOSAR templates.

current AUTOSAR specifications and methodology,

safety requirements as part of the AUTOSAR templates.

possible to:

explained above.

<span id="page-51-1"></span>**3.6 Safety Use Case**

"Front Light Management".

and include all details.

TOSAR,

<span id="page-51-2"></span>1

these terms.

The safety use case shall:

The document "Safety Extensions" provides requirements upon extensions in AU-TOSAR Methodology and Templates to realize and document functional safety of AU-TOSAR systems. It specifies, how the AUTOSAR meta-model is to be used to enhance AUTOSAR models by information for functional safety. With the safety extensions, it is

• Describe and exchange the part of a (technical) safety concept of a system which is relevant for the realization of that system using the AUTOSAR architecture in a

• Provide traceability between safety-related elements of the AUTOSAR model and

• Demonstrate the traceability between safety mechanisms/safety measures and

All the safety measures and mechanisms described in "Overview of Functional Safety Measures in AUTOSAR" can be modeled and traced using the Safety Extensions as

The "Safety Use Case" is delivered as auxiliary document. It describes an exemplary safety related system using AUTOSAR based on the AUTOSAR guided tour example

The document provides an overview of a Functional safety concept as well as the derived Technical safety concept on ECU level and is focused on AUTOSAR relevant parts. The example follows the ISO 26262 standard, but does not cover all aspects

• Provide an example to discuss and verify safety related concepts within AU-

• Identify improvement potential with respect to functional safety aspects in the

In the context of this document, functional safety mechanisms are a concrete product part, such as memory protection. They are considered as specialization of functional safety measures, which also include process steps, like a review. This definition is in line with the definition given in ISO 26262 for

52 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

• Provide a guideline for safety analyses on top of AUTOSAR methodology

AUTOSAR

AUTOSAR CP R23-11

that are applied for an AU-

Therefore the example can be adapted or changed in future to include new AUTOSAR

AUTOSAR provides a broad variety of features, mechanisms and measures for functional safety. The following chapter will give hints to the use of AUTOSAR features, which were not primarily dedicated for functional safety, but can support the implemen-

Timing is an important property of embedded systems. Safe behavior requires that the

The right time can be described in terms of a set of timing constraints that have to be satisfied. However, an AUTOSAR software component cannot ensure proper timing by itself. It depends on proper support by the AUTOSAR runtime environment and the basic software. During integration the timing constraints of the software components

The timing-related features address the following aspects to enable proper software

• Provision of synchronized time-bases to provide a common notion of time across

• Provision of means for synchronized execution of runnables within an AUTOSAR

• Support by the AUTOSAR RTE, BSW and Methodology for deterministic timing

• Support by the AUTOSAR RTE and BSW to detect and control timing violations

A synchronized time-base is a software time-base existing at a processing entity (e.g. a node of a distributed system) that is synchronized with software time-bases at different processing entities. A synchronized time-base can be achieved by time protocols or time agreement protocols that derive the synchronized time-base in a defined way from one or more physical time-bases. Examples are the network time protocol (NTP) and

53 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

<span id="page-52-2"></span>**3.7.1.1 Features related to the provision of synchronized time bases**

concepts or extend the complexity of the analyzed system.

tation of safety-relevant applications.

<span id="page-52-1"></span>**3.7.1 Timing Related Features**

need to be ensured.

a network of ECUs;

of software components;

FlexRay time agreement protocol.

and prevent their propagation.

<span id="page-52-0"></span>**3.7 Use of AUTOSAR features for functional safety**

systems actions and reactions are performed within the right time.

component timing within the AUTOSAR framework:

ECU and across a network of AUTOSAR ECUs;

AUTOSAR

The synchronization will apply to the clock rate and optionally apply also to the clock

A synchronized time-base allows synchronized action of the processing entities. Synchronized time-bases are often called "global time", as e.g. the so called "FlexRay global time". We do not use the term "global time" here because a single ECU sometimes has to cope with several synchronized time-bases which may vary in terms of

The synchronized time bases are established by the synchronized time-base manager

In the AUTOSAR ECU Architecture the "Synchronized Time-base Manager" BSW mod-

The application can access the AUTOSAR Service "Synchronized Time-Base Man-

ule implements an AUTOSAR Service as indicated in [Figure](#page-53-0) [3.1.](#page-53-0)

ager" via service ports with standardized AUTOSAR Interfaces.

<span id="page-53-0"></span>**Figure 3.1: The Synchronized Time - Base Manager in the ECU architecture**

CP\_SWS\_SynchronizedTimeBaseManager[\[9\]](#page-77-9), V1.2.1, R4.2 Rev 2, Chapter 7.6.1 Architecture

Different types of customers will use the synchronized time-bases: triggered customers, active customers and notification customers. Triggering customers (runnables)

54 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

absolute value.

BSW module.

is done via the OS.

rate and absolute value.

AUTOSAR

**Figure 3.2: Synchronized Time-base Manager as broker**

**3.7.1.1.1.1 Coverage Criteria of the Feature**

**ID Description**

**3.7.1.1.1.2 Coverage justification**

These 2 items are covered as follows

net and TTCAN clusters in AUTOSAR Release 4.2.2

TTCAN clusters.

Overview

filled if

such synchronization.

CP\_SWS\_SynchronizedTimeBaseManager[\[9\]](#page-77-9), V1.2.1, R4.2 Rev 2, Chapter 1.2 Functional

The Synchronized Time-base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) time bases to time bases on other nodes. It interacts with the <bus>TSyn modules of the BSW to achieve

Constraint: Provision of synchronized time bases is restricted to FlexRay, CAN, Ether-

The feature "Provision of a synchronized time-base within a cluster" is considered ful-

RS\_BRF\_00120\_CC01 There are means to provide the synchronized time base for FlexRay, CAN, Ethernet and

**Table 3.2: Coverage Criteria - Provision of a synchronized time-base within a cluster**

55 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

RS\_BRF\_00120\_CC02 The time base is provided in a dependable way and faults are detected and handled.

**3.7.1.1.1 Provision of a synchronized time-base within a cluster**

AUTOSAR

**BSW module Requirements Justification**

M\_00015

M\_00036)

M\_00036

**Table 3.3: Coverage Justification - Provision of a synchronized time-base within a cluster**

RS\_BRF\_00127\_CC01 There are means that customers can use the synchronized time base. The following types

**Table 3.4: Coverage Criteria - Services for accessing to synchronized time-bases**

56 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

SRS\_StbM\_20005, SWS\_ StbM\_00050, SWS\_Stb M\_00080, SWS\_Stb M\_00081, SWS\_Stb

(SRS\_StbM\_20007, SWS\_ StbM\_00030, SWS\_Stb M\_00031, SWS\_Stb M\_00032, SWS\_Stb M\_00033, SWS\_Stb M\_00034, SWS\_Stb M\_00035, SWS\_Stb

SRS\_StbM\_20007, SWS\_ StbM\_00030, SWS\_Stb M\_00031, SWS\_Stb M\_00032, SWS\_Stb M\_00033, SWS\_Stb M\_00034, SWS\_Stb M\_00035, SWS\_Stb

of customers are to be considered: triggered customers, active customers and notification

**Coverage Criteria Coverage Justification**

RS\_BRF\_00120\_CC01 CP\_SWS\_ Synchronized-

RS\_BRF\_00120\_CC02 AUTOSAR\_SRS\_

TimeBaseManager\_421

SynchronizedTimeBase

CP\_SWS\_ Synchronized-TimeBaseManager\_421 AUTOSAR\_SRS\_ SynchronizedTimeBase

CP\_SWS\_ Synchronized-TimeBaseManager\_421

**3.7.1.1.2 Services for accessing to synchronized time-bases**

Manager

Manager

**3.7.1.1.2.1 Coverage Criteria of the Feature**

customers.

**ID Description**

**3.7.1.1.2.2 Coverage justification**

This item is covered as follows

AUTOSAR

AUTOSAR CP R23-11

Means to provide a synchronized time base for FlexRay and TTCAN clusters: A module "synchronized time-base manager" is introduced in the AUTOSAR basic software. This Module acquires the time base from the FlexRay or TTCAN

interface.

Provision of dependable time base and fault detection and handling: • The Synchronized Time-base Manager continuously provides the definition of time. If synchronization is not specified or temporarily not available, the local time is provided instead. • The Synchronized Time-base Manager detects loss and re-establishment of synchronized time-bases and erroneous customer calls and reports such faults to the DEM and the notification customers.

base:

**BSW module Requirements Justification**

SRS\_StbM\_20001, SRS\_ StbM\_20002, SRS\_Stb M\_20009, SRS\_Os\_11002, SWS\_StbM\_00020, SWS\_ StbM\_00022, SWS\_Stb M\_00025, SWS\_Stb M\_00026, SWS\_Stb M\_00028, SWS\_Stb M\_00029, SWS\_Stb M\_00037, SWS\_Stb M\_00038, SWS\_Stb M\_00077, SWS\_Stb M\_00082, SWS\_Stb M\_00083, SWS\_Stb M\_00084, SWS\_Stb M\_00085, SWS\_Os\_00206, SWS\_Os\_00201, SWS\_ Os\_00013, SWS\_ Os\_00199, SWS\_ Os\_00227, SWS\_ Os\_00429, SWS\_ Os\_00430, SWS\_ Os\_00431, SWS\_ Os\_00462, SWS\_ Os\_00463, SWS\_ Os\_00435, SWS\_ Os\_00415, SWS\_ Os\_00416, SWS\_ Os\_00436, SWS\_ Os\_00437, SWS\_ Os\_00438, SWS\_ Os\_00417, SWS\_ Os\_00418, SWS\_ Os\_00419, SWS\_ Os\_00420, SWS\_

Os\_00421, SWS\_Os\_00422 SRS\_StbM\_20001, SRS\_ StbM\_20003, SRS\_Stb M\_20008, SRS\_Stb M\_20010, SWS\_Stb M\_00020, SWS\_Stb M\_00025, SWS\_Stb M\_00026, SWS\_Stb M\_00028, SWS\_Stb M\_00029, SWS\_Stb M\_00037, SWS\_Stb M\_00038, SWS\_Stb M\_00082, Chapter 11 in

SWS StbM.

**Table 3.5: Coverage Justification - Services for accessing to synchronized time-bases**

**3.7.1.1.3 Sync AUTOSAR OS with Global Time from providing bus system in a**

The feature "Sync AUTOSAR OS with Global Time from existent bus system in a well-

57 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

**Coverage Criteria Coverage Justification**

RS\_BRF\_00127\_CC01 SynchronizedTimeBase

**well-defined way**

**3.7.1.1.3.1 Coverage Criteria of the Feature**

defined way" is considered to be covered if

Manager

Manager

CP\_SRS\_OS\_008 CP\_SWS\_ Synchronized-TimeBaseManager\_421 CP\_SRS\_OS\_008 AUTOSAR\_SRS\_ SynchronizedTimeBase

CP\_SWS\_ Synchronized-TimeBaseManager\_421

AUTOSAR

AUTOSAR CP R23-11

Means that customers can use the synchronized time

synchronization between the synchronized time-base and the time base used be the OS for scheduling, i.e. the OS

• For the active customer and the notification customer it means to provide a service interface via the RTE for SW-C or an API for BSW

• For the triggered customer the BSW module "Synchronized Time-base Manager"

provides a

counter

**ID Description**

**system in a well-defined way**

.

**3.7.1.1.3.2 Coverage justification**

These 2 items are covered as follows

**Coverage Criteria Coverage Justification**

**bus system in a well-defined way**

**cessing units**

RS\_BRF\_00278\_CC01 There are means to provide the synchronized time base for FlexRay, CAN, Ethernet and

RS\_BRF\_00278\_CC02 Synchronization between the synchronized time-base and the time base used by the OS

**Table 3.6: Coverage Criteria - Sync AUTOSAR OS with Global Time from providing bus**

**BSW module Requirements Justification**

RS\_BRF\_00278\_CC01 is covered by RS\_

RS\_BRF\_00278\_CC02 is covered by RS\_

**Table 3.7: Coverage Justification - Sync AUTOSAR OS with Global Time from providing**

<span id="page-57-0"></span>**3.7.1.2 Features related to synchronization of processing of asynchronous pro-**

To synchronize runnables within a set of SW-Cs, they have to be attached to a synchronized RTE timing. For this it must be possible to specify that a set of RTE timing

Synchronization is possible within a single micro controller as well as across networks.

58 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

events (with the same period) within a SW-C composition are synchronized.

TTCAN clusters

for scheduling is provided.

AUTOSAR

AUTOSAR CP R23-11

BRF\_00120\_CC01 (for further traceability see

BRF\_00127\_CC01 (a) (for further traceability see

there)

there)

**Figure 3.3: Synchronization of processing of asynchronous processing units - Overview**

• The feature is restricted to RTE timing events only. The events are used to trigger

• The synchronization of runnables that are controlled by different AUTOSAR OS instances (e.g. if they are running on different ECUs or different µCs within one ECU) is only possible if they are located on ECUs within the same FlexRay, CAN,

The feature "Services for synchronization of SW-Cs" is considered to be covered if

have to be distinguished here:

microcontroller core.

same microcontroller.

within different ECUs.

the same operating system task.

microcontrollers within one ECU.

59 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

RS\_BRF\_00126\_CC01 • There are technical means to trigger runnables in a synchronized way, i.e. with minimum

different operating system tasks within one OS application.

jitter and (in case of serialized processing) fixed execution order. The following cases

**–** The runnables which are triggered by the synchronized timing events are mapped to

**–** The runnables which are triggered by the synchronized timing events are mapped to

**–** The runnables which are triggered by the synchronized timing events are mapped to different operating system tasks in different OS applications on the same

**–** The runnables which are triggered by the synchronized timing events are mapped to different operating system tasks in different OS applications on different cores of the

**–** The runnables which are triggered by the synchronized timing events are mapped to

different operating system tasks in different OS applications on different

The runnables which are triggered by the synchronized timing events are mapped to different operating system tasks in different OS applications on different microcontrollers

**3.7.1.2.1 Services for synchronization of SW-Cs**

**3.7.1.2.1.1 Coverage Criteria of the Feature**

Ethernet or TTCAN network cluster.

**ID Description**

Constraints:

runnables.

AUTOSAR

4 RS\_BRF\_00126\_CC02 The AUTOSAR methodology supports the specification of synchronization constraints for

**Table 3.8: Coverage Criteria - Services for synchronization of SW-Cs**

**BSW module Requirements Justification**

sws\_7804

RSTM002 chapter 3.7 in

**Table 3.9: Coverage Justification - Services for synchronization of SW-Cs**

<span id="page-59-0"></span>**3.7.1.3 Features to allow time deterministic implementation of applications**

Time deterministic implementation of applications requires to be able to specify timing constraints and analyze timing properties at different stages of development, i.e. during

60 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

SRS\_Rte\_00232, rte\_ sws\_7804, rte\_sws\_7805 SRS\_Rte\_00232, rte\_

covered by RS\_BRF\_00120 and RS\_BRF\_00127

RTE timing events.

CP\_SWS\_RTE\_084 CP\_SRS\_RTE\_083 CP\_SWS\_RTE\_084

TimingExtensions\_410

**3.7.1.2.1.2 Coverage justification**

These 2 items are covered as follows:

RS\_BRF\_00126\_CC01 CP\_SRS\_RTE\_083

RS\_BRF\_00126\_CC02 FO\_RS\_

**Coverage Criteria Coverage Justification**

AUTOSAR

AUTOSAR CP R23-11

a-c. In these cases the RTE configuration and RTE generation will take care of the synchronization of the runnables by either locating the runnables to the same task, using the same Os Alarm or OsScheduleTable ExpiryPoint to implemenent all TimingEvents, or using different OsAlarms or Os ScheduleTableExpiryPoints in different OsSchedule Tables based on different OS counters but with same period and max value. d-f. In these cases, the RTE configuration and RTE generation will take care of the synchronization of the runnables by using Os ScheduleTable ExpiryPoints in different explicitly synchronized OsSchedule Tables (). Furthermore the synchronized time-base manager will take care of the explicit synchronization of the schedule tables and of the establishment of the common synchronized time

base.

extensions.

The specification of synchronization constraints is supported by the timing

virtual integration on VFB level, development of SW-Cs, and finally the integration of

Furthermore, the runtime environment must provide suitable mechanisms to enforce

**Figure 3.4: VFB timing - Overview**

61 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

The feature "Support for timing constraints" is considered to be covered if

**3.7.1.3.1 Support for timing constraints**

Coverage Criteria of the Feature

SW-Cs into ECUs and of ECUs into a system of ECUs.

The following Figure illustrates a specification of VFB timing.

deterministic timing.

AUTOSAR

**–** a timing relation (min, max, nominal) between RTE events with a lower and upper

**–** constraints on the execution time (min,max) of a runnable

**–** the end-to-end timing related to external communication

**–** specification of non-preemptive execution of a code segment **–** static time-based scheduling for all tasks or for a subset of the tasks **–** the possibility to replace ISRs with time-based polling routines

**Table 3.10: Coverage Criteria - Support for timing constraints**

**–** the possibility of preemption of lower-priority tasks by higher-priority tasks

**BSW module Requirements Justification**

RSTM004,

RSTM012

RSTM002, RSTM003,

TimingExtensions\_411

section 3.6 in CP\_TPS\_ TimingExtensions\_411 RSTM001, RSTM002 sections 3.2, 3.6 CP\_TPS\_ TimingExtensions\_411 RSTM001, RSTM002 sections 3.2, 3.5 in CP\_TPS\_

TimingExtensions\_411 RSTM001, RSTM002 sections 3.2, 3.6 in CP\_TPS\_

TimingExtensions\_411 RSTM001, RSTM004 sections 3.2, 3.6 in CP\_TPS\_

TimingExtensions\_411

5

62 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

sections 3.3, 3.6 in CP\_TPS\_

**–** constraints on the triggering rate for a runnable

**–** the end-to-end timing related to IO accesses RS\_BRF\_00122\_CC02 • The scheduling strategies allow to enforce these timing constraints by providing the

**–** the time relation between a physical sensor acquisition (or a physical actuator change) and the availability of the corresponding data element on the port of a sensor SW-C (or

**ID Description**

These 2 items are covered as follows:

RS\_BRF\_00122\_CC01 FO\_RS\_

**Coverage Criteria Coverage Justification**

RS\_BRF\_00122\_CC01 • It is possible to specify the following timing constraints:

actuator SW-C)

following mechanisms:

TimingExtensions\_410

TimingExtensions\_411

TimingExtensions\_410

TimingExtensions\_411

TimingExtensions\_410

TimingExtensions\_411

TimingExtensions\_410

TimingExtensions\_411

TimingExtensions\_410

TimingExtensions\_411

TimingExtensions\_410

TimingExtensions\_411

CP\_TPS\_

FO\_RS\_

CP\_TPS\_

FO\_RS\_

CP\_TPS\_

FO\_RS\_

CP\_TPS\_

FO\_RS\_

CP\_TPS\_

FO\_RS\_

CP\_TPS\_

**–** fixed-priority based scheduling

bounds

AUTOSAR

AUTOSAR CP R23-11

• The specification of timing constraints and properties is possible using the AUTOSAR timing extensions as follows: **–** The AUTOSAR timing extensions allow the specification of event chains and of the triggering behavior of event chains. **–** The AUTOSAR timing extensions allow the specification of sensor/ actuator delays. **–** The AUTOSAR timing extensions allow the specification of timing events of SW-C internal behavior like start and termination of runnables and the specification of timing constraints related to these. **–** The AUTOSAR timing extensions allow to specify event triggering

> constraints. 5

4

SRS\_Os\_00097 SWS\_Os\_00001 SRS\_Os\_00098

Os\_00007 SRS\_Os\_00097 SWS\_Os\_00001

**Table 3.11: Coverage Justification - Support for timing constraints**

The feature "Responsiveness to external events" is considered to be covered if

**Table 3.12: Coverage Criteria - Responsiveness to external events**

63 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

RS\_BRF\_00123\_CC01 External events can be used as an initiator for scheduling.

SWS\_Os\_00002, SWS\_

RS\_BRF\_00122\_CC02 CP\_SRS\_OS\_008

CP\_SWS\_OS\_034 CP\_SRS\_OS\_008 CP\_SWS\_OS\_034 CP\_SRS\_OS\_008 CP\_SWS\_OS\_034

**3.7.1.3.2 Responsiveness to external events**

Coverage Criteria of the Feature

**ID Description**

This item is covered as follows:

AUTOSAR

AUTOSAR CP R23-11

4 **–** The AUTOSAR timing extensions allow to specify timing events related to bus communication and timing constraints for

**–** The AUTOSAR timing extensions allow to specify input/output latency constraints.

• The OS and the RTE provide the necessary scheduling mechanisms to enforce timing as

**–** Non-preemptive scheduling is supported

by OSEK OS. **–** The Operating System provides statically configurable schedule tables based on time

c.-e. These features are available with OSEK OS.

these.

follows:

tables.

**BSW module Requirements Justification**

rte\_sws\_7283

**Table 3.13: Coverage Justification - Responsiveness to external events**

Depending on the scalability class, the AUTOSAR OS can provide protection mechanisms against timing violation. As the OS is only aware of tasks and not of runnables, the OS provides protection mechanisms on task level with the fault containment region

Timing protection of SW-Cs at runtime requires monitoring of runnables and preventing the propagation of timing faults from one SW-C to another. If SW-Cs require protection from each other, then their runnables have to be placed into different OS applications

**Figure 3.5: Task Execution - Example**

Note: Please see the [subsubsection](#page-24-0) [2.2.2.3](#page-24-0) "Timing Protection of the Operating Sys-

64 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

SRS\_Rte\_00162, SRS\_ Rte\_00216, rte\_sws\_7229, rte\_sws\_7212, rte\_ sws\_7213, rte\_sws\_7214, rte\_sws\_7543, rte\_ sws\_7215, rte\_sws\_7216, rte\_sws\_7218, rte\_ sws\_7200, rte\_sws\_7201, rte\_sws\_7207, rte\_ sws\_7514, rte\_sws\_7542, rte\_sws\_7544, rte\_ sws\_7545, rte\_sws\_7548, rte\_sws\_7546, rte\_ sws\_7549, rte\_sws\_7282,

**Coverage Criteria Coverage Justification**

CP\_SWS\_RTE\_084

<span id="page-63-0"></span>**3.7.1.4 Features related to protection against timing violation**

which implies that they are placed into different task bodies.

RS\_BRF\_00123\_CC01 CP\_SRS\_RTE\_083

being the OS application.

tem".

AUTOSAR

AUTOSAR CP R23-11

• The RTE supports the use of external events as trigger execution of runnables and BSW schedulable entities.

**3.7.1.4.1 Runtime timing protection and monitoring**

for runnables.

CP\_SWS\_OS\_034

CP\_SWS\_RTE\_084

The feature "Runtime timing protection and monitoring" is considered to be covered if:

prevent timing faults from propagating from one OS application to another

**BSW module Requirements Justification**

SRS\_Os\_11008, SWS\_ Os\_00028, SWS\_ Os\_00089, SWS\_ Os\_00033, SWS\_ Os\_00037, SWS\_ Os\_00048, SWS\_ Os\_00064, SWS\_ Os\_00465, SWS\_ Os\_00469, SWS\_ Os\_00470, SWS\_ Os\_00471, SWS\_ Os\_00472, SWS\_

Os\_00473, SWS\_Os\_00474

SRS\_Rte\_00160, SRS\_ Rte\_00193, rte\_sws\_2697, sws\_rte\_7800, sws\_ rte\_7802 in 084

RS\_BRF\_00121\_CC01 The operating system provides mechanisms to detect timing faults on task level and to

RS\_BRF\_00121\_CC02 The RTE provides means to make use of the task level OS timing protection mechanisms

**Table 3.14: Coverage Criteria - Runtime timing protection and monitoring**

**Table 3.15: Coverage Justification - Runtime timing protection and monitoring**

This feature is considered fulfilled as the functionality can be realized within the soft-

65 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

ware component. There is no need for specific mechanisms in AUTOSAR.

Coverage Criteria of the Feature

**ID Description**

These 2 items are covered as follows:

RS\_BRF\_00121\_CC01 CP\_SRS\_OS\_008

RS\_BRF\_00121\_CC02 CP\_SRS\_RTE\_083

**3.7.1.4.2 Monitoring of local time**

**Coverage Criteria Coverage Justification**

AUTOSAR

AUTOSAR CP R23-11

The OS provides means to monitor execution time budgets, task activation frequencies, and resource locking times, and allows preventing fault propagation by stopping OS applications and freeing locked resources

The RTE provides

in order to allow a separation of runnables (which usually are chained within one task body) into chained tasks which then can be monitored by the task level OS mechanisms

debounced start of runnable entities and supports runnable execution chaining

<span id="page-65-0"></span>**3.7.2 E-Gas Monitoring Related Features**

part of the AUTOSAR standard.

Coverage Criteria of the Feature

against loss and corruption, which means:

4.0.

The E-Gas Monitoring Concept is a safety concept applicable e.g. for diesel and gasoline engine management. It is standardized by the AKEGAS working group and not

The possible realizations of the e-Gas monitoring concept in the context of AUTOSAR software architecture have been investigated. The features of this section ensure that a design approach as shown in the following figure can be used with AUTOSAR Release

In the design approach shown below, the monitoring related software is located in a Complex Driver (CDD). A CDD allows a direct access to the related inputs and outputs.

**Figure 3.6: E-Gas Monitoring Concept - Overview**

Constraint: It is assumed that end-to-end protection is used to protect the transmission of the necessary signals from the sender to the receiver (e.g. monitoring software).

The feature "Communication protection against corruption and loss of data" is considered fulfilled if the complete path of the data read by the Complex Drivers is protected

66 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

<span id="page-65-1"></span>**3.7.2.1 Communication protections against corruption and loss of data**

AUTOSAR

RS\_BRF\_00243\_CC01 the loss and corruption of data is detected if it happens on the way from the emitter node to

**Table 3.16: Coverage Criteria - Communication protections against corruption and loss**

**Figure 3.7: E-Gas Monitoring Concept - Communication protections against corruption**

**BSW module Requirements Justification**

E2E0043

5

67 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

SRS\_LIBS\_08527, SRS\_ LIBS\_08536, SWS\_ E2E\_00020, E2E0023, E2E0026, E2E0030,

RS\_BRF\_00243\_CC02 the loss and corruption of data is detected if it happens on the way from the Bus Specific

the BSW driver of the receiver node

interface to the Complex Driver

**ID Description**

**of data**

**and loss of data**

These 2 items are covered as follows

**Coverage Criteria Coverage Justification**

RS\_BRF\_00243\_CC01 CP\_SRS\_Libraries\_314

CP\_SWS\_E2ELibrary\_428

AUTOSAR

AUTOSAR CP R23-11

the detection of loss and corruption of data between the emitter node and the BSW of the receiver node is ensured by the protection mechanisms available with

CAN or FlexRay communication networks (CRC, checksum, process

counters)

4

**Table 3.17: Coverage Justification - Communication protections against corruption and**

RS\_BRF\_00251\_CC01 The Monitoring SW placed in the Complex Drivers SW can have access the SPI bus with a

**Table 3.18: Coverage Criteria - Priority access to SPI bus**

**Table 3.19: Coverage Justification - Priority access to SPI bus**

The feature "Testing and monitoring of I/O data and I/O HW" is considered fulfilled if:

68 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

access to the SPI from CDD is bounded.

bounded delay, this means that the priority access is scheduled so that the delay of the

**BSW module Requirements Justification**

SRS\_Spi\_12037, SWS\_ Spi\_00002 SWS\_ Spi\_00014, SWS\_ Spi\_00093, SWS\_ Spi\_00059

SRS\_LIBS\_08535, E2E0026, E2E0030

RS\_BRF\_00243\_CC02 CP\_SRS\_Libraries\_314

<span id="page-67-0"></span>**3.7.2.2 Priority access to SPI bus**

Coverage Criteria of the Feature

**ID Description**

This item is covered as follows:

RS\_BRF\_00251\_CC01 CP\_SRS\_

Coverage Criteria of the Feature

**Coverage Criteria Coverage Justification**

**loss of data**

CP\_SWS\_E2ELibrary\_428

The feature "Priority access to SPI bus is considered fulfilled if:

SPIHandlerDriver\_077

SPIHandlerDriver\_038

<span id="page-67-1"></span>**3.7.2.3 Testing and monitoring of I/O data and I/O HW**

CP\_SWS\_

AUTOSAR

AUTOSAR CP R23-11

the detection of loss and corruption of data between the Bus Specific Interface and the Complex Driver is ensured by the access of the Complex Driver to the frame payload dedicated to Safety and the application dependent end-to-end

Priority access is defined in and provided by the SPI Handler Driver

protection.

**ID Description**

These 2 items are covered as follows:

**toring Concept**

Coverage Criteria of the Feature

**ID Description**

**the e-Gas monitoring Concept**

These 4 items are covered as follows

the e-Gas monitoring Concept is covered if:

the ADC inputs.

the DIO inputs.

the PWM inputs.

**Coverage Criteria Coverage Justification**

RS\_BRF\_00248\_CC01 The Monitoring SW placed in the Complex Drivers SW can perform test of the related A/

RS\_BRF\_00248\_CC01 Support for ADC tests is

RS\_BRF\_00248\_CC02 The drivers dedicated to the

**Table 3.21: Coverage Justification - Testing and monitoring of I/O data and I/O HW**

<span id="page-68-0"></span>**3.7.2.4 Ability to make an AUTOSAR application compatible to the e-Gas moni-**

The feature [RS\_BRF\_00301] Ability to make an AUTOSAR application compatible to

RS\_BRF\_00301\_CC02 The e-Gas Monitoring SW placed in the Complex Drivers can access to the raw values of

RS\_BRF\_00301\_CC03 The e-Gas Monitoring SW placed in the Complex Drivers can access to the raw values of

RS\_BRF\_00301\_CC04 The e-Gas Monitoring SW placed in the Complex Drivers can access to the raw values of

**Table 3.22: Coverage Criteria - Ability to make an AUTOSAR application compatible to**

69 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

[BRF00244], [BRF00245], [BRF00246], [BRF00247], [BRF00249], [BRF00250] are fulfilled.

RS\_BRF\_00301\_CC01 The arguments of the [RS\_BRF\_00243], [RS\_BRF\_00251], [RS\_BRF\_00248],

safety-related actuators (throttle, injectors) of the shut-off path. **Table 3.20: Coverage Criteria - Testing and monitoring of I/O data and I/O HW**

RS\_BRF\_00248\_CC02 The Monitoring SW placed in the Complex Drivers can directly perform tests of the

D-Converter without disturbing a data acquisition related to normal operation.

**BSW module Requirements Justification**

AUTOSAR

AUTOSAR CP R23-11

ensured because it doesn't have any impact on ADC

injectors and the throttle actuator are Complex Drivers and therefore can implement the necessary test procedures.

drivers.

**BSW module Requirements Justification**

Adc\_00113

Dio\_00083

SRS\_Icu\_12436

SRS\_Icu\_12369 SWS\_Ico\_00021

**Table 3.23: Coverage Justification - Ability to make an AUTOSAR application compatible**

70 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

SRS\_SPAL\_12063, SWS\_

SRS\_Dio\_12352, SWS\_

SWS\_Ico\_00211, SWS\_ Ico\_00342, SWS\_ Ico\_00084, SWS\_ Ico\_00344, SWS\_ Ico\_00106, SWS\_ Ico\_00345, SWS\_ Ico\_00180, SWS\_ Ico\_00181, SWS\_ Ico\_00022, SWS\_

Ico\_00048, ICU272, ICU265

RS\_BRF\_00301\_CC01 The features [RS\_

**Coverage Criteria Coverage Justification**

RS\_BRF\_00301\_CC02 CP\_SRS\_ADCDriver\_111

RS\_BRF\_00301\_CC03 CP\_SRS\_DIODriver\_191

RS\_BRF\_00301\_CC04 CP\_SRS\_ICUDriver\_112

**to the e-Gas monitoring Concept**

CP\_SWS\_ADCDriver\_010

CP\_SWS\_DIODriver\_020

CP\_SWS\_ICUDriver\_023

AUTOSAR

AUTOSAR CP R23-11

BRF\_00243], [RS\_ BRF\_00251], [RS\_ BRF\_00248], [BRF00244], [BRF00245], [BRF00246], [BRF00247], [BRF00249], [BRF00250] are fully

ADC Drivers can provide raw data directly to the Complex Drivers

DIO Drivers can provide raw data directly to the Complex

ICU Drivers can provide raw data directly to the Complex

covered.

Drivers

Drivers

<span id="page-70-0"></span>**4 Hardware Diagnostics**

are supported using AUTOSAR.

microcontroller start-up and runtime.

<span id="page-70-1"></span>**4.1 Core Test**

<span id="page-70-2"></span>**4.1.1 Fault Models**

[\[10\]](#page-77-10) [\[11\]](#page-77-11).

1

According to ISO 26262[1](#page-70-3)

measures in hardware and software is required.

Modern microcontrollers for safety-relevant applications are highly complex devices. To ensure that the desired level of integrity is achieved by the microcontroller as part of a safety-relevant system, integration and use of functional safety mechanisms and

Microcontrollers must support the premise of the safety-relevant system, that the provided functionality can be trusted. Execution of Hardware Diagnostic mechanisms can support this premise. This chapter provides an overview of how hardware diagnostics

The general objective of test by software is to detect failures in processing units which lead to incorrect results. Core Test performs test by software of processing units during

units are typically considered for the derivation of diagnostic coverage. The following table provides a preliminary mapping between ISO26262 and Core Test requirements

**ID Processing unit parts Core Test SRS Requirements**

004 Interrupt Handling Core Interrupt and Exception Detection

001 ALU Data Path Core ALU Test

DMA transfer registers etc.), internal RAM

execution logic including flag registers and

006 Configuration Registers - 007 Other sub-elements not belonging to previous

<span id="page-70-3"></span>[ISO 26262-5, Annex D] Table D.1 Volatile Memory

addressing logic, memory and bus interfaces)

002 Registers (general purpose registers bank,

003 Address calculation (Load/Store Unit, DMA

005 Control Logic (Sequencer, coding and

stack control)

classes

, detection of failures in the following parts of the processing

Core Register Test

Cache Controller

-

-

**Table 4.1: Mapping between Processing Unit parts and Core Test requirements**

71 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

Core Address Generator Core Memory Interfaces

Memory Management/Protection Unit (MMU/MPU)

AUTOSAR

The Core Test Driver is an AUTOSAR Basic Software Module which accesses the microcontroller core directly without intermediate software layers. It is located in the

The Core Test Driver provides several tests to verify dedicated core functionality like e.g. general purpose registers or Arithmetical and Logical Unit (ALU). Furthermore, the Core Test Driver provides services for configuring, starting, polling, terminating and notifying applications about Core Test results. It also provides services for returning

The Core Test Driver can be used during ECU power-up and during application runtime. However it is assumed that each hardware functional block of the core under test can

If the execution of the Core Test Driver is to be embedded into a system safety architecture concept, then it is up to the user of the Core Test Driver to choose a suitable test combination and scheduled execution order to fulfill the safety requirements of the

Core Test reports errors in dedicated memory and bus interfaces (e.g. Tightly Coupled Memories, caches, systems bus) and dedicated supporting functionality (e.g. interrupt

Errors inside the CPU (e.g. ALU, Prefetch queue, registers) cannot be reliably reported

The Core test can be used to detect static hardware errors during power-up and at runtime. Transient faults and intermittent faults are not covered and cannot be

2. Core Test implementations may be limited to execution during start-up/power-up.

behavior and interference between test and application during runtime.

3. Test results are only available to the core which executes Core Test.

Core Test requires exclusive access to local core resources to avoid unwanted

Currently, there is no resource managing entity in AUTOSAR upper layers to sup-

72 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

controller) to the diagnostic event manager (DEM) as production errors.

to DEM, as these faults affect the correct operation of the Core itself.

1. Transient faults are not covered by Core Test.

port exclusive access to shared resources.

reliably detected by Core Test.

<span id="page-71-0"></span>**4.1.2 Description**

Abstraction Layer (MCAL).

test results in a predefined way.

<span id="page-71-1"></span>**4.1.3 Detection and Reaction**

system.

<span id="page-71-2"></span>**4.1.4 Limitations**

be accessed by the Core Test Driver exclusively.

AUTOSAR

MCAL drivers intentionally miss the ability of accessing test results being executed on other cores. Currently, there is no test managing entity in AUTOSAR

Faults within the CPU itself (e.g. ALU, MAC, Registers) cannot be reliably re-

ported to DEM, as they are being processed by the same faulty CPU.

upper layers to handle test result processing.

4. Core Test cannot report detected faults reliably.

Source: Requirements on Core Test, V1.4.0, R4.2 Rev 1

Core Interrupt and Exception Detection Tests Shall Be Available

Memory Management/Protection Unit (MMU/MPU) Test Shall Be Available

Shared Resources to Be Tested Shall Be Made Exclusively Available to Test

The following references to the ISO26262 standard are related to the aspects of test

**Table 4.2: ISO26262 Core Test References**

The general objective of RAM Test is to detect permanent failures which can cause

73 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

<span id="page-72-0"></span>**4.1.5 References to AUTOSAR Documents**

Core Address Generator Test Shall Be Available

Core Memory Interfaces Test Shall Be Available

Cache Controller Test Shall Be Available

Faults Shall Be Treated as Production Errors

Core Register Test Shall Be Available

Core ALU Test Shall Be Available

<span id="page-72-1"></span>**4.1.6 References to ISO26262**

by software for Processing Units.

010 Part 5: [D.2.3.1] Self Test by software

012 Part 5: [Table D.4] Processing Units 013 Part 5: [Table D.1] Analysed failure modes

corruption in the volatile memory.

011 Part 11: [Table 34] Combinatorial and sequential logic

*ID ISO26262 Reference*

<span id="page-72-2"></span>**4.2 RAM Test**

AUTOSAR

A Test algorithm with low coverage shall be available

A Test algorithm with medium coverage shall be available

A Test algorithm with high coverage shall be available

, detection of the following failures in the volatile memory

is typically considered for the derivation of diagnostic coverage. The following table provides a preliminary mapping between ISO26262 and RAM Test requirements [\[12\]](#page-77-12)

-

**Table 4.3: Mapping between Volatile Memory Failure Modes and RAM Test requirements**

The RAM Test Driver is an AUTOSAR Basic Software Module which accesses the microcontroller RAM directly without intermediate software layers. It is located in the

The RAM Test driver performs a test of the physical health of the RAM cells, it is not intended to test the contents of the RAM. Furthermore, RAM used for registers is also

Different algorithms exist to test RAM. They target different sets of fault models, achieve different coverages, result in different runtimes and are either destructive or non-destructive. Coverage also depends on the underlying physical RAM architecture.

An ECU safety analysis must be performed to determine which RAM Test diagnostic coverage rate (Low, Medium or High) is required. Appropriate RAM Test algorithms and further configuration parameters are then selected at compile time. At run time, the application software may choose between the compiled algorithms (and between

74 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

**ID Failure Modes of Volatile Memory RAM Test SRS Requirements**

Stuck-at for data, addresses and control

d.c. fault model for data, addresses (includes address lines within same block and inability to write to cell) and control interface, lines and

d.c. fault model for data, addresses (includes address lines within same block and inability to write to cell) and control interface, lines and

interface, lines and logic.

Soft error model for bit cells

Soft error model for bit cells

<span id="page-73-0"></span>**4.2.1 Fault Models**

[\[13\]](#page-77-13).

According to ISO 26262[2](#page-73-2)

001 Low Coverage (60%):

002 Medium Coverage (90%):

003 Medium Coverage (90%):

004 High Coverage (99%):

logic

<span id="page-73-1"></span>**4.2.2 Description**

further parameters).

<span id="page-73-2"></span>[ISO 26262-5, Annex D] Table D.1 Volatile Memory

tested.

2

Abstraction Layer (MCAL).

005 High Coverage (99%):

logic

AUTOSAR

The RAM Test driver supports synchronous test methods called "foreground test" and asynchronous tests called "background test". During the execution of a RAM test algo-

During the execution of non-destructive tests, the RAM Test module saves the contents

RAM Test reports errors to the diagnostic event manager (DEM) as production errors.

RAM Test can be used to detect static hardware errors during power-up and at runtime. Transient faults and intermittent faults are not covered and cannot be

2. During the execution of a RAM test algorithm, no other software and hardware shall be allowed to modify the RAM area under test The RAM Test module cannot ensure data consistency (e.g. during NMI, DMA transfers, multiple active cores in a Multicore system). Therefore the execution of RAM Test may be limited to

During the execution of destructive tests, the contents of RAM area under test

The RAM Test Module shall be usable to comply with requirements of the different ASIL

75 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

rithm, no other software shall be allowed to modify the RAM area under test.

of the RAM area under test and restores the original contents thereafter.

the power-up/sleep/shutdown phase of a microcontroller.

3. Destructive tests cause corruption of contents in memory under test.

1. Transient faults are not covered by RAM Test.

are not saved by the RAM Test module.

Source: Requirements on RAM Test, V2.0.1, R4.2 Rev 1

A Test algorithm with medium coverage shall be available

A Test algorithm with low coverage shall be available

A Test algorithm with high coverage shall be available

<span id="page-74-2"></span>**4.2.5 References to AUTOSAR Documents**

reliably detected by RAM Test.

<span id="page-74-0"></span>**4.2.3 Detection and Reaction**

<span id="page-74-1"></span>**4.2.4 Limitations**

levels of ISO 26262.

AUTOSAR

The following references to the ISO26262 standard are related to the aspects of RAM

**Table 4.4: ISO26262 RAM Test References**

76 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

<span id="page-75-0"></span>**4.2.6 References to ISO26262**

015 Part 11: [5.1.13.5] RAM Pattern test 016 Part 11: [5.1.13.7] RAM March test 012 Part 11: [Table 33] Volatile Memory

013 Part 5: [Table D.1] General semiconductor elements - Volatile Memory

*ID ISO26262 Reference*

Test.

AUTOSAR

<span id="page-76-0"></span>**A Appendix**

<span id="page-76-1"></span>**A.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:** HARA Hazard Analysis

HAZOP Hazard & Operability Analysis SEooC Safety Element out of Context HTM Hardware Test Manager

ASIL Automotive Safety Integrity Level

DMA Direct Memory Access EMC Electromagnetic Compatibility IOC Inter-OS-Application Communicator

CRC Cyclic Redundancy Check TP Transport Protocol BIST Built In Self Test

FTTI Fault Tolerant Time Interval

MSTP Microcontroller Specific Test Package

HTMSS Hardware Test Manager on Startup and Shutdown

Used acronyms and abbreviations not contained in the AUTOSAR glossary

**Table A.1: Acronyms and abbreviations used in the scope of this Document**

77 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

AUTOSAR

<span id="page-77-0"></span>**B Related Documentation**

<span id="page-77-2"></span>[2] Specification of ECU Configuration

<span id="page-77-4"></span>[4] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

<span id="page-77-6"></span>[6] Specification of Watchdog Manager

AUTOSAR\_CP\_SWS\_E2ELibrary

<span id="page-77-10"></span>[10] Requirements on Core Test

<span id="page-77-11"></span>[11] Specification of Core Test

<span id="page-77-12"></span>[12] Requirements on RAM Test

<span id="page-77-13"></span>[13] Specification of RAM Test

AUTOSAR\_CP\_SRS\_CoreTest

AUTOSAR\_CP\_SWS\_CoreTest

AUTOSAR\_CP\_SRS\_RAMTest

AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-77-8"></span>[8] Specification of Module E2E Transformer AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-77-3"></span>[3] Layered Software Architecture

AUTOSAR\_CP\_TPS\_ECUConfiguration

<https://www.iso.org>

<span id="page-77-1"></span>[1] ISO 26262 (all parts) – Road vehicles – Functional Safety

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_EXP\_ApplicationLevelErrorHandling

<span id="page-77-7"></span>[7] Specification of SW-C End-to-End Communication Protection Library

78 of 78 Document ID 664: AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

<span id="page-77-5"></span>[5] Explanation of Error Handling on Application Level

<span id="page-77-9"></span>[9] Specification of Synchronized Time-Base Manager

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_CP\_SWS\_WatchdogManager

AUTOSAR