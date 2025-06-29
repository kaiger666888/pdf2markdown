AUTOSAR Adaptive Platform and

Safety Requirements for

**Document Change History**

5

1 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

AUTOSAR Classic Platform

• Fix editorial issues

• Add change history

• Fix editorial issues

requirement

failure

• include linked requirements from AP\_RS\_OperatingSystemInterface

• renamed safety goal to top level safety

• added safety need for recovery upon

• added support to include extracted requirements from component requirement specification

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 986

• add classic platform requirements

• add requirements for CP WDG, CP OS,

• rework top level safety requirements

• update PHM, EM, SM requirements

• update functional safety requirements to be AUTOSAR Platform and Foundation

• Functional safety requirements for the

• Technical safety requirements for PHM, EM, SM, OS, PER, CM and UCM

AUTOSAR Adaptive Platform

• add TLSR RS\_SAF\_00006

4

2 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

chapter

CP E2E

structure

• Initial release

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 How to Read This Document](#page-6-0) 7

[3 Acronyms and abbreviations](#page-9-0) 10

[4 Requirements Specification](#page-10-0) 11

[4.1 Top Level Safety Requirements](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Safety Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 Technical Safety Requirements](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3.1 AUTOSAR Foundation](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [4.3.1.1 Health Monitoring \(HM\)](#page-22-1) . . . . . . . . . . . . . . . . . 23 [4.3.2 AUTOSAR AdaptivePlatform](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [4.3.2.1 Functional Cluster: Platform Health Management](#page-23-1)

[\(PHM\)](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[agement \(UCM\)](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33

[4.3.2.2 Functional Cluster: Execution Management \(EM\)](#page-24-0) . . . 25 [4.3.2.3 Functional Cluster: State Management \(SM\)](#page-26-0) . . . . . 27 [4.3.2.4 Operating System Interface \(OSI\)](#page-27-0) . . . . . . . . . . . . 28 [4.3.2.5 Functional Cluster: Persistency \(PER\)](#page-29-0) . . . . . . . . . 30 [4.3.2.6 Functional Cluster: Communication Management \(CM\)](#page-29-1) 30

[4.3.2.7 Functional Cluster: Update and Configuration Man-](#page-32-0)

[4.3.3 AUTOSAR ClassicPlatform](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [4.3.3.1 Basic Software: Watchdog Manager \(WDGM\)](#page-34-1) . . . . . 35 [4.3.3.2 Basic Software: Operating System \(OS\)](#page-36-0) . . . . . . . . 37 [4.3.3.3 E2E Protection](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38

[5 Requirements Tracing](#page-39-0) 40

[6 References](#page-41-0) 42

[A Change history of AUTOSAR traceable items and requirements](#page-42-0) 43

4 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

[A.1 Traceable item history of this document according to](#page-42-1) . . . . . . . . . . . 43 [A.1.1 AUTOSAR Release R22-11](#page-42-2) . . . . . . . . . . . . . . . . . . . . 43 [A.1.2 Added Requirements in R22-11](#page-42-3) . . . . . . . . . . . . . . . . . 43 [A.1.3 Changed Requirements in R22-11](#page-42-4) . . . . . . . . . . . . . . . . 43 [A.1.4 Deleted Requirements in R22-11](#page-42-5) . . . . . . . . . . . . . . . . . 43 [A.1.5 AUTOSAR Release R23-11](#page-42-6) . . . . . . . . . . . . . . . . . . . . 43 [A.1.6 Added Requirements in R23-11](#page-42-7) . . . . . . . . . . . . . . . . . 43 [A.1.7 Changed Requirements in R23-11](#page-42-8) . . . . . . . . . . . . . . . . 43 [A.1.8 Deleted Requirements in R23-11](#page-43-0) . . . . . . . . . . . . . . . . . 44 [A.2 Changed Requirements in this document according to](#page-43-1) . . . . . . . . . . 44

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Conventions used](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2.1 Requirement Identifier Coding](#page-7-0) . . . . . . . . . . . . . . . . . . 8

**Contents**

[A.2.1 AUTOSAR Release R24-11](#page-43-2) . . . . . . . . . . . . . . . . . . . . 44 [A.2.2 Added Requirements in R24-11](#page-43-3) . . . . . . . . . . . . . . . . . 44 [A.2.3 Changed Requirements in R24-11](#page-43-4) . . . . . . . . . . . . . . . . 44 [A.2.4 Deleted Requirements in R24-11](#page-43-5) . . . . . . . . . . . . . . . . . 44

5 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

This document specifies safety requirements on the AUTOSAR Platforms. based on the project objectives and high level safety requirements provided via FO\_RS\_Main[\[1\]](#page-41-1).

The functional safety requirements are derived from the top level safety requirements

This Document contains a view on technical safety requirements of the AUTOSAR Functional Cluster, Services and AUTOSAR Basic Software Modules. These requirements are extracted from the dedicated target requirement specifications and included

The AUTOSAR consortium, especially the AUTOSAR Adaptive Platform Working Groups are only providing an architecture definition, descriptions of the functional blocks and a *proof of concept* implementation, it is not possible to add an ASIL rat-

6 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-5-0"></span>**1 Scope of Document**

**No ASIL Ratings**

It makes use of the intended functionality described in

• AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture [\[3\]](#page-41-3)

and hazards mentioned in AUTOSAR\_EXP\_SafetyOverview[\[5\]](#page-41-5).

in this document to give the reader the full overview in one document.

ing to any requirement in this scope as described in ISO26262[\[6\]](#page-41-6).

• AUTOSAR\_AP\_EXP\_PlatformDesign [\[2\]](#page-41-2)

• AUTOSAR\_AP\_EXP\_SWArchitecture[\[4\]](#page-41-4).

<span id="page-6-0"></span>**2 How to Read This Document**

for to have a complete safety requirement catalog.

<span id="page-6-1"></span>**2.1 Document Conventions**

([\[7\]](#page-41-7)).

Traceability ([\[7\]](#page-41-7)).

force of these words.

the specification.

<span id="page-6-2"></span>**2.2 Conventions used**

document are to be interpreted as follows.

starting with the prefix "RS\_SAF\_" (for "Safety Requirement").

This document contains functional safety requirements which are generic and do not mention specific solutions/components of AUTOSAR. The technical safety requirements are then derived from functional safety requirements, which mention the specific responsibilities of AUTOSAR components. Each requirement has its unique identifier

Technical Safety Requirements are partly extracted from the dedicated target component requirement specification and will therefore not have the prefix "RS\_SAF\_". Not all technical requirements have been consolidated yet, the goal is to have all technical requirements being part of the target requirements specification and only included here

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the

7 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

• an identifier to distinguish functional safety requirements and technical safety

• an identifier to identify a target component (either a Functional Cluster in the AUTOSAR Adaptive Platform or a Basic Software Component in the AUTOSAR

The coding pattern used in this requirements specification is RS\_SAF\_<Z><YY><XX>,

**0** safety goal or top level safety requirement functional safety requirement, where

**1** functional safety requirement for the AUTOSAR Adaptive Platform, where

8 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

different course.

another vendor may omit the same item.

The unique identifier for safety requirements shall consist of

**Z** is a single digit number, describing whether the requirement is a

<span id="page-7-0"></span>**2.2.1 Requirement Identifier Coding**

• a document identifier

requirements

Classic Platform)

• a requirement number

**YY** *is reserved*

**YY** *is reserved*

**XX** is a double digit number

**XX** is a double digit number

this label.

provides.)

where

**2** technical safety requirement for the AUTOSAR Adaptive Platform, where

**11** Platform Health Management (PHM)

**16** Communication Management (CM)

**11** Watchdog Manager (WDGM)

**12** Operating System (OS)

**13** E2E Protection (E2E)

**XX** is a double digit number

**17** Update and Configuration Management (UCM)

**3** technical safety requirement for the AUTOSAR Classic Platform, where

9 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

**YY** is a double digit number, describing whether the requirement addresses

**12** Execution Management (EM)

**13** State Management (SM)

**14** Operating System (OS)

**15** Persistency (PER)

**XX** is a double digit number

**00** *reserved*

**00** *reserved*

and

and

**4-9** reserved for future use

**YY** is a double digit number, describing whether the requirement addresses

<span id="page-9-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[8\]](#page-41-8).

EM Execution Management SM State Management

CM Communication Management

TLSR Top Level Safety Requirement

UCM Update and Configuration Management

**Abbreviation / Acronym: Description:**

PER Persistency

WDG Watchdog

S2S Signal to Service SG Safety Goal

The glossary below includes acronyms and abbreviations relevant to RS\_Safety that

**Table 3.1: Acronyms and Abbreviations**

10 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-10-0"></span>**4 Requirements Specification**

<span id="page-10-1"></span>**4.1 Top Level Safety Requirements**

processing.

ISO26262 [\[6\]](#page-41-6)

ISO 26262 [\[6\]](#page-41-6)

<span id="page-10-3"></span>**[RS\_SAF\_00002] Safe Configuration**

*Status:* DRAFT

<span id="page-10-2"></span>**[RS\_SAF\_00001] Safe Execution** *Status:* DRAFT

*AppliesTo:* FO

*AppliesTo:* FO

*Supporting Material:*

*Supporting Material:*

requirements.

d

c

d

c

This chapter contains top level safety requirements for AUTOSAR in [4.1.](#page-10-1) Functional safety requirements in [4.2](#page-13-0) are derived from these requirements. The sub-chapter [4.3](#page-21-0) contains technical safety requirements which are derived from the functional safety

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-1) [RS\\_Main\\_00011,](#page-39-2) [RS\\_Main\\_00012,](#page-39-3) [RS\\_Main\\_00030](#page-39-4)

*Description:* AUTOSAR shall provide supporting mechanisms to monitor the control flow and

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-1) [RS\\_Main\\_00011,](#page-39-2) [RS\\_Main\\_00012,](#page-39-3) [RS\\_Main\\_00030](#page-39-4)

*Description:* AUTOSAR shall provide mechanisms to support correct configuration during

11 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

configuration consistent through out the whole driving cycle of the vehicle.

*Rationale:* AUTOSAR needs to provide measures and mechanisms to keep the

the entire driving cycle of the vehicle.

*Rationale:* To ensure freedom from interference with respect to timing [\[6\]](#page-41-6) and data

manage the execution order of multiple applications with mixed safety criticality.

<span id="page-11-0"></span>**[RS\_SAF\_00003] Safe Update or Safe Upgrade**

ISO 26262 [\[6\]](#page-41-6)

<span id="page-11-1"></span>**[RS\_SAF\_00004] Safe Exchange of Information**

vehicle is also in scope.

ISO 26262 [\[6\]](#page-41-6)

[RS\\_Main\\_00150](#page-39-5)

performed correctly and safe.

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-1) [RS\\_Main\\_00011,](#page-39-2) [RS\\_Main\\_00012,](#page-39-3) [RS\\_Main\\_00030,](#page-39-4)

*Description:* AUTOSAR shall provide mechanisms to support correct update and upgrade of

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-1) [RS\\_Main\\_00011,](#page-39-2) [RS\\_Main\\_00012,](#page-39-3) [RS\\_Main\\_00030](#page-39-4)

*Description:* AUTOSAR shall provide mechanisms to support safe exchange (transmission and reception) of information between safety critical applications.

12 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

In a vehicle several ECUs with several software components are interrelating

with each other to fulfill a goal or functionality. AUTOSAR provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with elements outside of the

multiple platform and non-platform applications with mixed criticality.

AUTOSAR supports updatability during the life cycle of the machine and therefore the platform is responsible to ensure that these updates are

*Status:* DRAFT

d

c

d

c

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO

*AppliesTo:* FO

*Status:* DRAFT

<span id="page-12-2"></span>**[RS\_SAF\_00005] Detection of Data Corruption**

ISO 26262 [\[6\]](#page-41-6)

ISO 26262 [\[6\]](#page-41-6)

<span id="page-12-0"></span>**[RS\_SAF\_00007] Recovery upon failure**

*Upstream requirements:* [RS\\_Main\\_00010](#page-39-1)

faults.

*Status:* DRAFT

*Description:* AUTOSAR shall provide mechanisms to detect faults while processing data, communicating with other systems or system elements.

*Description:* AUTOSAR shall provide mechanisms to support safe storage for applications.

*Description:* AUTOSAR shall Monitor, detect and provide means to react on detectable

• recover last known configuration in case of update failures 5

13 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

AUTOSAR expected to be capable of

• restarting applications in case of failures • restarting a machine/ECU in case of failures

ensure that it has not been altered.

Many applications need to store and retrieve data from volatile or non-volatile/persistent memory. If the Application is safety critical, data

elements need to be identified correctly and the data itself shall be checked to

EXP\_SafetyOverview [\[5\]](#page-41-5) and ISO 26262 [\[6\]](#page-41-6).

increase product quality. A list of potential faults is described in

Mechanisms to detect faults are required to achieve higher safety ratings and

*Status:* DRAFT

d

c

d

c

d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*AppliesTo:* FO

*AppliesTo:* FO

<span id="page-12-1"></span>**[RS\_SAF\_00006] Safe Storage** *Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00010](#page-39-1)

*Upstream requirements:* [RS\\_Main\\_00010](#page-39-1)

4

<span id="page-13-1"></span>**[RS\_SAF\_10001] AUTOSAR shall provide mechanisms to support safe initializa-**

*Description:* AUTOSAR shall provide mechanisms to support safe initialization of software

software is required to ensure the intended functionality.

<span id="page-13-2"></span>**[RS\_SAF\_10002] AUTOSAR shall provide mechanisms to support safe verification mechanisms of platform basic software modules, functional-clusters, software components, applications, services and their respective configuration**

> applications, services and their respective configuration data. 5

14 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

Safe initialization of the underlying hardware and the AUTOSAR Platforms basic software modules, functional cluster and services and the application

AUTOSAR shall provide mechanisms to support safe verification mechanisms of platform basic software modules, functional-clusters, software components,

*AppliesTo:* FO

ISO 26262 [\[6\]](#page-41-6)

<span id="page-13-0"></span>**4.2 Functional Safety Requirements**

*Upstream requirements:* [RS\\_SAF\\_00001,](#page-10-2) [RS\\_SAF\\_00002](#page-10-3)

*Upstream requirements:* [RS\\_SAF\\_00002,](#page-10-3) [RS\\_SAF\\_00003](#page-11-0)

components.

**tion of software components.** *Status:* DRAFT

*Use Case:* SUC\_02 *AppliesTo:* FO *Dependencies:* –

–

*Status:* DRAFT

*Supporting Material:*

c

d

c

**data.**

*Description:*

d

*Rationale:*

*Supporting Material:*

4

<span id="page-14-0"></span>**[RS\_SAF\_10005] AUTOSAR shall provide mechanisms to support safe shutdown and termination of applications, software components, basic software modules**

*Description:* AUTOSAR shall provide mechanisms to support safe shutdown and termination

<span id="page-14-1"></span>**[RS\_SAF\_10006] AUTOSAR shall provide mechanisms to support safe transition of states in a basic software module, software component, application or service**

*Description:* AUTOSAR shall provide mechanisms to support safe transition of states in a

*Rationale:* AUTOSAR Platforms is responsible for managing and monitoring the internal

5

15 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

states of the application.

basic software module, software component, application or service life cycle.

of applications, software components, basic software modules and services.

Before termination of applications and services and/or shut-down of the AUTOSAR Platforms or the whole ECU, the dependent applications have to be

terminated properly in the right order to prevent conflicts or failures or unexpected behavior. Ensure safe degradation, fault evacuation and fault

Note: Not with respect to cybersecurity.

Due to the random hardware failures in the memory unit, the data integrity is required to be verified to ensure no loss of data has occurred over time during

operation, stand-by or powered off and has not been tampered with.

*Rationale:*

*Supporting Material:*

**and services.**

*Rationale:*

*Supporting Material:*

**life cycle.**

*Status:* DRAFT

c

d

c

d

*Use Case:* SUC\_02, SUC\_06

–

*Status:* DRAFT

*Use Case:* SUC\_01, SUC\_06

–

*AppliesTo:* FO *Dependencies:* –

*Upstream requirements:* [RS\\_SAF\\_00001,](#page-10-2) [RS\\_SAF\\_00003](#page-11-0)

containment.

*AppliesTo:* FO *Dependencies:* –

4

<span id="page-15-0"></span>**[RS\_SAF\_10008] AUTOSAR shall provide mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and**

> AUTOSAR shall provide mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software

The basic software modules, functional clusters, services and applications of the AUTOSAR Platforms shall be ensured with adequate resources and availability to that resource in the expected time with sufficient freedom from interference. No unexpected or unhandled exception shall prevent access or delay access to a required and properly managed and authorized resource. Resources are - among other - CPU, runtime, memory consumption, net

*Upstream requirements:* [RS\\_SAF\\_00001,](#page-10-2) [RS\\_SAF\\_00002,](#page-10-3) [RS\\_SAF\\_00004](#page-11-1)

bandwidth, peripherals (like ADC, DAC, Timer) . . .

16 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Use Case:* SUC\_01, SUC\_06

–

*AppliesTo:* FO *Dependencies:* –

**software components.**

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

–

*Status:* DRAFT

components.

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Supporting Material:*

c

<span id="page-16-0"></span>**[RS\_SAF\_10014] AUTOSAR shall provide an interface to support safe communication for basic software module, software component, application or services.**

*Description:* AUTOSAR shall provide an interface to support safe communication for basic software module, software component, application or services.

<span id="page-16-1"></span>**[RS\_SAF\_10027] AUTOSAR shall provide mechanisms to prevent the loss of a**

*Description:* AUTOSAR shall provide mechanisms to prevent the loss of a valid configuration

<span id="page-16-2"></span>**[RS\_SAF\_10028] AUTOSAR shall provide mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and**

17 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Rationale:* AUTOSAR Platforms should provide mechanisms to switch back to the latest

In a vehicle several ECUs with several software components are interrelating with each other to fulfill a goal or functionality. AUTOSAR Platforms provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with elements outside of the

*Status:* DRAFT

d

*Rationale:*

*Supporting Material:*

c

d

c

*AppliesTo:* FO *Dependencies:* –

**valid configuration.**

*Status:* DRAFT

*Use Case:* SUC\_02, SUC\_06

–

*AppliesTo:* CP,AP *Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_SAF\\_00004](#page-11-1)

*Use Case:* SUC\_03, SUC\_04, SUC\_05

–

vehicle is also in scope.

*Upstream requirements:* [RS\\_SAF\\_00002,](#page-10-3) [RS\\_SAF\\_00007](#page-12-0)

working configuration

on either machine or vehicle level.

**services and AUTOSAR Classic Platform basic software modules and software**

• functional-clusters, services and applications,

• basic software modules and software components.

<span id="page-17-0"></span>**[RS\_SAF\_10030] AUTOSAR shall provide mechanisms to support safe program**

*Description:* AUTOSAR shall provide mechanisms to support safe program execution.

well as for user-applications and user-services is not violated.

18 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

AUTOSAR shall provide mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software components.

Dependable scheduling is required to ensure the proper time-allocation for all

The AUTOSAR Platforms shall offer flow monitoring mechanisms to detect and ensure that the intended program flow of functional-clusters and services as

**components.**

*Description:*

*Rationale:*

*Supporting Material:*

**execution.**

*Rationale:*

*Supporting Material:*

c

d

c

d

*Status:* DRAFT

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

–

*Status:* DRAFT

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

*Upstream requirements:* [RS\\_SAF\\_00001](#page-10-2)

–

*Upstream requirements:* [RS\\_SAF\\_00001,](#page-10-2) [RS\\_SAF\\_00002](#page-10-3)

the available

<span id="page-18-0"></span>**[RS\_SAF\_10031] AUTOSAR shall provide mechanisms to detect program execu-**

*Description:* AUTOSAR shall provide mechanisms to detect program execution time violation

<span id="page-18-1"></span>**[RS\_SAF\_10037] AUTOSAR shall provide mechanisms to prevent unintended**

*Description:* AUTOSAR shall provide mechanisms to prevent unintended alteration of data.

19 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

To achieve freedom from interference in systems running applications with mixed safety criticality, protection of data against unintended alteration is

*Upstream requirements:* [RS\\_SAF\\_00002,](#page-10-3) [RS\\_SAF\\_00003,](#page-11-0) [RS\\_SAF\\_00004](#page-11-1)

services and applications need to be supervised and monitored.

*Rationale:* All the timing constraints of the basic software modules, functional-clusters,

**tion time violation**

*AppliesTo:* FO *Dependencies:* –

**alteration of data.**

*Status:* DRAFT

*Use Case:* SUC\_06 *AppliesTo:* FO *Dependencies:* –

required.

–

*Supporting Material:*

d

c

d

c

*Rationale:*

*Supporting Material:*

*Status:* DRAFT

*Use Case:* SUC\_01, SUC\_06

–

*Upstream requirements:* [RS\\_SAF\\_00001](#page-10-2)

<span id="page-19-1"></span>**[RS\_SAF\_10038] AUTOSAR shall provide mechanisms to support that the safety relevant software is only updated/upgraded in a state that cannot cause a haz-**

*Rationale:* The update of safety critical application should be done when the car is stationary and at a safe location e.g. a parking garage.

<span id="page-19-0"></span>**[RS\_SAF\_10039] AUTOSAR shall support mechanisms to detect unintended al-**

There shall be a safety mechanism that detects communication errors. The

configuration and corresponding AUTOSAR basic software module). There shall be a support for all currently supported communication stacks (CAN, LIN,

To ensure safe data exchange between software components that fulfills ISO 26262-6:2018 D.2.4, while using a QM communication stack. D.2.4 defines

5

mechanism shall be fully built-in in AUTOSAR (including AUTOSAR

following failure modes of the exchange of information:

• masquerade or incorrect addressing of information;

5

20 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Upstream requirements:* [RS\\_SAF\\_00002,](#page-10-3) [RS\\_SAF\\_00003,](#page-11-0) [RS\\_SAF\\_00004](#page-11-1)

FlexRay, Ethernet).

• repetition of information;

• corruption of information;

• incorrect sequence of information;

• loss of information; • delay of information; • insertion of information;

AUTOSAR shall provide mechanisms to support that the safety relevant software is only updated/upgraded in a state that cannot cause a hazardous

**ardous situation.**

*Description:*

*Supporting Material:*

**teration of data.**

*Description:*

*Rationale:*

d

c

d

*Status:* DRAFT

*Use Case:* SUC\_02 *AppliesTo:* FO *Dependencies:* –

*Upstream requirements:* [RS\\_SAF\\_00003](#page-11-0)

situation.

–

*Status:* DRAFT

4

• blocking access to a communication channel

<span id="page-20-0"></span>**[RS\_SAF\_10040] AUTOSAR shall support data recovery mechanisms.**

<span id="page-20-1"></span>**[RS\_SAF\_10041] AUTOSAR shall allow integrators to select and configure the**

*Description:* Based on individual safety concepts, AUTOSAR integrators need to individually configure the required mechanism to fulfill the safety requirements.

5

21 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

freely select the set of mechanisms to be deployed.

The AUTOSAR Platform is designed to be used in various applications. It is possible that for specific applications, a particular type of fault will not occur. Therefore, it is reasonable to have the configurability such that integrators may

ISO 26262-6:2018 D.2.4[\[6\]](#page-41-6)

*Description:* AUTOSAR shall support data recovery mechanisms

**set of safety mechanisms to detect communication faults.**

*Upstream requirements:* [RS\\_SAF\\_00004,](#page-11-1) [RS\\_SAF\\_00005](#page-12-2)

*Rationale:* Applications want to recover altered data.

ISO 26262[\[6\]](#page-41-6)

*AppliesTo:* CP, AP

*Status:* DRAFT

*Use Case:* SUC\_06 *AppliesTo:* CP, AP

*Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_SAF\\_00006](#page-12-1)

*Dependencies:* –

*Supporting Material:*

c

d

c

d

*Rationale:*

*Use Case:* SW-Cs or Adaptive Applications on different ECUs, Machines or Partitions exchange safety related data, using QM communication stack

• asymmetric information sent from a sender to multiple receivers;

• information from a sender received by only a subset of the receivers;

4

4

<span id="page-21-1"></span>**[RS\_SAF\_10042] AUTOSAR shall provide mechanisms to detect time synchro-**

*Description:* AUTOSAR shall provide mechanisms to detect time synchronization violations.

machines within a network and have to work collaboratively.

Some of the following requirements are extracted from the dedicated requirements specifications, the extracted requirements are not named *RS\_SAF*. The source document is mentioned within the chapter. The requirements named *RS\_SAF* are to be consolidated with the corresponsing target specification, so that this chapter does not

22 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

data sources within the time domain.

contain any own requirements in the upcoming releases anymore.

Time synchronization is a critical functionality for a distributed system where functions are deployed and data is acquired asynchronously in various

A sender is adding a timestamp within a critical message and the receiver is 'running behind' and cannot detect the message delay if time-synchronization is not working properly. An important information from a sensor needs to be timestamped so that the information can be processed and fused with other

protection by changing the manifest or description file.

A high-level design change or new information requires a different

communication protection mechanism. An integrator can select the proper

*Use Case:*

*Supporting Material:*

c

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP, AP

–

<span id="page-21-0"></span>**4.3 Technical Safety Requirements**

*Dependencies:* –

*AppliesTo:* CP, AP

–

*Dependencies:* –

**nization violations.**

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_00004](#page-11-1)

<span id="page-22-0"></span>**4.3.1 AUTOSAR Foundation**

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

–

*Dependencies:* –

*Supporting Material:*

–

*Dependencies:* –

*Supporting Material:*

*[SAF\\_10030\]](#page-17-0))*

<span id="page-22-1"></span>**4.3.1.1 Health Monitoring (HM)**

**[RS\_HM\_09125]** Health Monitoring shall provide an Alive Supervision

a Supervised Entity matches specified limits. *Rationale:* To detect if a periodic function is executed periodically according to

**[RS\_HM\_09222]** Health Monitoring shall provide a Logical Supervision

reached so that the join is performed

**[RS\_HM\_09235]** Health Monitoring shall provide a Deadline Supervision

*[\[RS\\_Main\\_00011\]](#page-39-2), [RS\_Main\_00340], [\[RS\\_SAF\\_10031\]](#page-18-0))*

shall be reached so that the join is performed. *Rationale:* To detect if the sequence in the execution is the same as specified/designed.

*Use Case:* Supervision of any software components: application software components or platform components (e.g. execution manager, state manager).

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00001], [\[RS\\_Main\\_00010\]](#page-39-1),*

23 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

shall be entered

*[\[RS\\_Main\\_00011\]](#page-39-2), [RS\_Main\_00340], [\[RS\\_SAF\\_10031\]](#page-18-0))*

specification/design.

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00001], [\[RS\\_Main\\_00010\]](#page-39-1),*

*Description:* Health Monitoring shall check if the frequency of reaching a given Checkpoint in

*Use Case:* A safety critical application with alive supervision get stuck at some point in

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00001], [\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_Main\\_00011\]](#page-39-2), [RS\_Main\_00340], [\[RS\\_SAF\\_10005\]](#page-14-0), [\[RS\\_SAF\\_10006\]](#page-14-1), [\[RS\\_-](#page-17-0)*

*Description:* Health Monitoring shall check if the sequence of Checkpoints in a Supervised

time during execution. HM detects that the supervised application is not alive.

Entity at runtime is the same as the one that is specified. This shall include: • start of if/else branch (decision node): exactly one of the code branches shall be entered, the choice is runtime-specific depending on logical condition • end of if/else branch (merge node): exactly one of the branches shall be

• fork of the flow into concurrent execution (fork node): all concurrent branches

• join of the flow of concurrent execution (join node): all concurrent branches

*Description:* Health Monitoring shall check if the elapsed time between two Checkpoints is

*Use Case:* A safety critical application is developed to reach specific checkpoints in a

**[RS\_PHM\_00115]** If supervision of State Management fails then Platform Health Man-

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10006\]](#page-14-1), [\[RS\\_SAF\\_10030\]](#page-17-0), [\[RS\\_-](#page-14-0)*

*Use Case:* SM is managing a safety critical Adaptive Applications. Supervision of

**[RS\_PHM\_00116]** If supervision of Execution Management fails then Platform Health

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10006\]](#page-14-1), [\[RS\\_SAF\\_10030\]](#page-17-0), [\[RS\\_-](#page-14-0)*

*Rationale:* Execution Management is a fundamental functional cluster of the Adaptive

*Use Case:* EM is managing safety critical Adaptive Applications and supervision of

**[RS\_PHM\_00117]** Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, Adaptive Applica-

24 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

tion or service other than Execution Management and State Management fails. *(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10005\]](#page-14-0), [\[RS\\_SAF\\_10006\]](#page-14-1))*

AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

SM fails and is detected by PHM. PHM shall trigger a watchdog reset.

AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

EM fails and is detected by PHM. PHM shall trigger a watchdog reset.

*Rationale:* State Management is a fundamental functional cluster of the Adaptive

<span id="page-23-1"></span>**4.3.2.1 Functional Cluster: Platform Health Management (PHM)**

Checkpoint never arrives.

*Rationale:* To detect timeouts or loss of deadlines.

the violation.

–

<span id="page-23-0"></span>**4.3.2 AUTOSAR AdaptivePlatform**

agement shall trigger a watchdog reset.

Management shall trigger a watchdog reset.

*AppliesTo:* CP, AP

*Dependencies:* –

*Supporting Material:*

*[SAF\\_10005\]](#page-14-0))*

*[SAF\\_10005\]](#page-14-0))*

*Dependencies:* SM

*Dependencies:* EM

within the specified min and max limits, including the detection if the second

defined time window and is suddenly not behaving as intended. PHM detects

*Description:* Platform Health Management shall notify State Management in case an

*Rationale:* Recovery actions are coordinated in SM, the failures shall be reported to SM

*Use Case:* PHM supervises a safety critical Adaptive Application. This application

**[RS\_PHM\_00118]** PHM shall only process a checkpoint reported from corresponding

*Description:* PHM shall only process a checkpoint reported from corresponding processes.

**[RS\_PHM\_00119]** A security event shall be raised if a checkpoint is reported from a

*Rationale:* A malicious software might try to enforce a false positive or a false negative by reporting checkpoints corresponding to other processes.

**[RS\_EM\_00002]** Execution Management shall set-up one process for the execution of

*(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-39-1), [RS\_Main\_00049],*

25 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Rationale:* The checkpoint can only be considered valid if it was reported from the

fails. PHM detects the issue and reports to SM.

Management fails.

*Dependencies:* –

*AppliesTo:* AP

*Use Case:* –

non-corresponding process.

*AppliesTo:* AP

*Use Case:* –

each Modelled Process.

*Supporting Material:*

*Supporting Material:*

processes.

except if SM or EM themselves fail.

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10030\]](#page-17-0))*

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10030\]](#page-17-0))*

non-corresponding process.

*Dependencies:* RS\_IAM\_00002, RS\_IAM\_00010, RS\_Ids\_00810

<span id="page-24-0"></span>**4.3.2.2 Functional Cluster: Execution Management (EM)**

*Description:* A security event shall be raised if a checkpoint is reported from a

*Dependencies:* RS\_IAM\_00002, RS\_IAM\_00010

–

–

corresponding configured process.

AUTOSAR Adaptive Platform functional cluster, Adaptive

Application or service other than Execution Management and State

*[RS\_Main\_00080], [RS\_Main\_00320], [\[RS\\_Main\\_00150\]](#page-39-5), [RS\_Main\_00420], [\[RS\\_-](#page-18-1)*

**[RS\_EM\_00005]** Execution Management shall support the configuration of OS re-

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00002], [\[RS\\_Main\\_00010\]](#page-39-1),*

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

**[RS\_EM\_00008]** Execution Management shall support the binding of all threads of a

*(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-39-1), [RS\_Main\_00050], [RS\_Main\_00106], [RS\_Main\_00320], [RS\_Main\_00501], [\[RS\\_Main\\_00150\]](#page-39-5), [\[RS\\_-](#page-15-0)*

*Description:* Execution Management shall allow the binding of threads to specific set of

*Use Case:* A Process can be assigned to designated cores to limit thread migration

**[RS\_EM\_00009]** Execution Management shall control the right to create child process

26 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

binding granularity shall be at process level. *Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

between cores available on the Machine.

processor cores based on configuration in the Execution Manifest. The

*[RS\_Main\_00106], [RS\_Main\_00340], [\[RS\\_Main\\_00150\]](#page-39-5), [\[RS\\_SAF\\_10008\]](#page-15-0))*

single Process and groups of Processs.

*Description:* Based on the Execution Manifest, Execution Management shall

allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

allocate OS resources to the Process. The allocation shall be possible for

*Description:* For each instance of an Executable, Execution Management shall

Execution Manifest.

source budgets for process and groups of processes.

*Rationale:* Real-time guarantees shall be defined

given process to a specified set of processor cores.

ulimit.

–

–

*Rationale:* Isolation of Executable instances from each other.

*Use Case:* Safety and security related applications require isolation.

*[SAF\\_10037\]](#page-18-1))*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*[SAF\\_10008\]](#page-15-0))*

*Supporting Material:*

*Dependencies:* –

for each process it starts.

–

*(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_Main\\_00011\]](#page-39-2),*

shall prevent such child Processes from directly starting other Processes,

required isolation of temporal and spatial properties. However, existing software may require rights to create child Processes and it can be unpractical to modify it for use with AUTOSAR Adaptive Platform. For this reason, Execution Management allows selected Processes to create child Processes, but this must be configured by integrator and is not a right that is

*Description:* Execution Management is responsible for starting child Processes and

*Rationale:* Execution Management needs full control of starting applications to ensure

*[RS\_Main\_00049], [\[RS\\_Main\\_00150\]](#page-39-5), [\[RS\\_SAF\\_10001\]](#page-13-1), [\[RS\\_SAF\\_10008\]](#page-15-0))*

*Use Case:* Segregation between applications with different safety and/or security

**[RS\_EM\_00151]** Execution Management shall be implemented at least according the

*Description:* Execution Management shall be implemented at least according the highest

*Rationale:* Execution Management manages Process instantiation and termination of

**[RS\_SM\_00600]** State Management shall be implemented at least according to the highest safety integrity level from any process that is managed by State Management.

27 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

managed by Execution Management in the system.

*Use Case:* An ASIL C, B and QM application is running on the AUTOSAR Adaptive

safety integrity level from any Process that is supported on the platform.

according to the same safety standards as the highest rated safety application

Platform. Execution Management shall execute the ASIL C, B and the QM application, therefore Execution Management shall be implemented with an

all the Processes and therefore needs to be developed and executed

highest safety integrity level from any process that is supported on the platform.

unless configured otherwise.

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10001\]](#page-13-1))*

granted by default.

properties.

ASIL C.

<span id="page-26-0"></span>**4.3.2.3 Functional Cluster: State Management (SM)**

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10001\]](#page-13-1))*

–

–

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Description:* State Management shall be implemented at least according to the highest

*Rationale:* State Management manages state changes and recovery actions of all the

*Use Case:* An ASIL C, B and QM Application is running on the adaptive Platform. State

State Management shall be implemented with an ASIL C.

State Management in the system.

**[RS\_SM\_00601]** State Management shall coordinate recovery actions.

*Description:* State Management shall coordinate recovery actions.

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10005\]](#page-14-0), [\[RS\\_SAF\\_10006\]](#page-14-1))*

application or even ECU reset) should be triggered.

Management coordinates the error recovery actions.

*Rationale:* State Management is a central functional cluster to which Platform Health

*Use Case:* PHM supervises a safety critical Adaptive Applications. This application

**[RS\_OSI\_00201]** The Operating System shall provide mechanisms for system mem-

*(Upstream Requirements: [RS\_Main\_00002], [\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_Main\\_00011\]](#page-39-2), [\[RS\\_Main\\_00012\]](#page-39-3), [RS\_Main\_00106], [\[RS\\_Main\\_00150\]](#page-39-5), [RS\_Main\_00514], [\[RS\\_-](#page-15-0)*

*Description:* The Operating System shall provide mechanisms to configure memory budgeting for each Process or for groups of Processes.

*Rationale:* In order to ensure resource availability in the context of a multi-Process

system, the system integrator/architect may require a set of tools to configure

memory budgeting for each Process or for groups of Processes.

5

28 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

Management.

–

–

<span id="page-27-0"></span>**4.3.2.4 Operating System Interface (OSI)**

*Dependencies:* –

*Dependencies:* PHM

*Supporting Material:*

ory budgeting.

*[SAF\\_10008\]](#page-15-0))*

*Dependencies:* –

*Supporting Material:*

safety integrity level from any process that is managed by State

processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by

Management shall manage the ASIL C, B and the QM application, therefore

Management reports supervision failures and State Management decides which recovery action (e.g. functional group state change, notification to a safe

fails. PHM detects the issue and reports to State Management. State

4

**[RS\_OSI\_00202]** The Operating System shall provide mechanisms for CPU time bud-

*(Upstream Requirements: [RS\_Main\_00002], [\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_Main\\_00011\]](#page-39-2), [\[RS\\_Main\\_00012\]](#page-39-3), [RS\_Main\_00106], [\[RS\\_Main\\_00150\]](#page-39-5), [RS\_Main\_00514], [\[RS\\_-](#page-15-0)*

budgeting in terms of CPU time for each Process or group of Processes.

system integrator/architect may require a set of tools to configure CPU time

*Description:* The Operating System shall provide mechanisms to configure resource

*Rationale:* In order to ensure schedulability in the context of a multi-Process system, the

allocated for each Process or for groups of Processes.

**[RS\_OSI\_00203]** The Operating System should provide mechanisms for binding Pro-

*(Upstream Requirements: [RS\_Main\_00002], [\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_Main\\_00011\]](#page-39-2), [\[RS\\_Main\\_00012\]](#page-39-3), [RS\_Main\_00050], [RS\_Main\_00106], [RS\_Main\_00514], [\[RS\\_-](#page-15-0)*

*Description:* The Operating System should provide mechanisms for binding individual Process or groups of Processes to CPU cores. *Rationale:* In order to ensure correct Task schedulability, the system integrator may

**[RS\_OSI\_00206]** The Operating System shall provide multi-Process support for isola-

*(Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-39-1), [RS\_Main\_00049], [RS\_Main\_00106],*

29 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

require a set of tools to configure the CPU affinity of Processes. In a

multi-core system, it may be relevant to ensure some Processes can only run on some CPU cores, to allow other less- or differently-restricted Processes to

*Use Case:* security - protection against DoS attacks - resource starvation types.

*Use Case:* security - protection against DoS attacks - resource starvation types.

*Supporting Material:*

*[SAF\\_10008\]](#page-15-0))*

*Supporting Material:*

*[SAF\\_10008\]](#page-15-0))*

*Dependencies:* –

cesses to CPU cores.

*Dependencies:* – *Use Case:* –

tion of applications.

*Supporting Material:*

geting.

–

–

–

*[\[RS\\_SAF\\_10008\]](#page-15-0), [\[RS\\_SAF\\_10037\]](#page-18-1))*

concurrently progress.

*Description:* The Operating System shall provide mechanisms to let multiple Processes

*Rationale:* Each Process may have a different robustness, safety and security level. As a

another Process without explicit data sharing.

consequence, an incorrect memory access from one Process execution shall not result in a corruption of memory in another Process, unless the data area is explicitly shared. In addition, a Process may not access or read data from

The corruption may be caused by systematic or random failures. To be able to detect corrupted data, some redundancy is needed, which can be anything from a checksum to a full copy. Additionally, an adaptive application can register

The actual mechanisms used for ensuring data consistency are subject to

To be able to recover corrupted data, a redundant copy of the data is needed. Additionally, an adaptive application can register for receiving information about

The actual mechanisms and the granularity of redundancy are subject to

**[RS\_CM\_00223]** The Communication Management shall protect the transmission of events using E2E protocol. The E2E Protection has to be executed behind the event

30 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

run isolated from each other.

*Dependencies:* – *Use Case:* –

–

<span id="page-29-0"></span>**4.3.2.5 Functional Cluster: Persistency (PER)**

*(Upstream Requirements: [\[RS\\_Main\\_00011\]](#page-39-2), [\[RS\\_SAF\\_10039\]](#page-19-0))*

*(Upstream Requirements: [\[RS\\_Main\\_00011\]](#page-39-2), [\[RS\\_SAF\\_10040\]](#page-20-0))*

**Additional Information:**

*Description:* Persistency shall be able to recover data that was corrupted.

<span id="page-29-1"></span>**4.3.2.6 Functional Cluster: Communication Management (CM)**

**Additional Information:**

*Description:* Persistency shall be able to detect data corruption in persistent memory.

for receiving information about data corruption.

**[RS\_PER\_00008]** Detection of Data Corruption

configuration.

**[RS\_PER\_00009]** Recovery of Corrupted Data

data recovery.

configuration.

*Supporting Material:*

API.

*(State: DRAFT; Upstream Requirements: [RS\_Main\_01002], [RS\_Main\_00060],*

communication bus (on the E2E-protected serialized data) which are detectable by the E2E protocol are detected by Communication Management.Note: It depends on the used communication type (periodic/ non-periodic) and the

*Description:* Application developers shall be able to have an E2E-protected event-based

*Rationale:* It shall be ensured that communication failure modes introduced by the

application which failure modes are to be detected.

*Use Case:* Application "A" receives an E2E-protected speed (as a part of an event). In

case of a corruption or a loss, this is detected by a periodic polling by application and by E2E checks (CRC and a stuck-at counter), reported by Communication Management by E2E result. As a result, the application could

enforce the safe state of its function, e.g. refusing to open tail gate.

**[RS\_CM\_00224]** The communication management shall provide the E2E information

*(State: DRAFT; Upstream Requirements: [RS\_Main\_01002], [RS\_Main\_00060],*

*Description:* The communication management shall provide the E2E information of the

for safety-related and non-safety-related data.

*Rationale:* In case of reception of invalid E2E check result, the application shall be able to

*Use Case:* Application "A" polls gets invalid E2E check result and as a result it switches to

**[RS\_CM\_00400]** Communication Management shall protect the transmission of meth-

*(State: DRAFT; Upstream Requirements: [RS\_Main\_01002], [RS\_Main\_00060],*

31 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

perform an appropriate error handling. The access to the event data is identical

The provided E2E information shall be, for each event in the queue: E2E status, E2E state, and the sample. Note that in case applications are triggered, there may be a need of an application-level detection of timeouts. This is because in case of delay or loss, the event will not arrive and E2E check will not

communication, regardless of the bus used.

*[\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_SAF\\_10039\]](#page-19-0))*

[\[9\]](#page-41-9)

of the received event to the application.

a safe state.

be performed.

*[\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_SAF\\_10039\]](#page-19-0), [\[RS\\_SAF\\_10014\]](#page-16-0))*

received event to the application.

*Dependencies:* –

*Dependencies:* –

ods using E2E protocol.

*[\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_SAF\\_10039\]](#page-19-0))*

*Supporting Material:*

*Supporting Material:*

*Description:* Communication Management shall, transparent to the application, protect the

**[RS\_CM\_00401]** The communication management shall provide the E2E information

*(State: DRAFT; Upstream Requirements: [RS\_Main\_01002], [RS\_Main\_00060],*

*Description:* The communication management shall provide the E2E information of the

*Rationale:* In case of reception of invalid E2E check result, the application shall be able to

*Use Case:* Application "B" provides a method and this method is called by application "A"

**[RS\_CM\_00403]** Communication management shall provide an interface to detect delay of E2E protected service responses at the client side by supervision of a predefined

*(State: DRAFT; Upstream Requirements: [RS\_Main\_01002], [RS\_Main\_00060],*

*Description:* Communication management shall provide an interface to detect delayed

*Rationale:* A delayed response shall be detected and the application can apply a safety

*Use Case:* Client is sending a method call. Client is awaiting the response within 300ms. After reaching the deadline the fault is detected at client side.

32 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

invalid E2E data are added to the response data

propagate detected E2E failure modes to the response data provided to the client. The access to the request data is identical for safety-related and

and receives with the request invalid E2E check result and as a result the same

The provided E2E information shall be E2E status, E2E state and object data.

service responses at the client side by supervision of a predefined response

received method call to the application.

communication bus (on the E2E-protected serialized request or response data) which are detectable by the E2E protocol are detected at the client side by Communication Management. Note: It depends on the used communication type (periodic/ non-periodic) and the application which failure modes are to be

transmission of methods using E2E protocol.

*Use Case:* E2E protected method calls in client-server based communication

detected.

of the received method call to the application.

*[\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_SAF\\_10039\]](#page-19-0), [\[RS\\_SAF\\_10014\]](#page-16-0))*

non-safety-related data.

*[\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_SAF\\_10039\]](#page-19-0), [\[RS\\_SAF\\_10014\]](#page-16-0))*

related error reaction.

deadline.

–

[\[9\]](#page-41-9)

*Dependencies:* –

*Dependencies:* –

response deadline.

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Rationale:* It shall be ensured that communication failure modes introduced by the

**[RS\_CM\_00404]** The communication management shall provide the E2E information

*(State: DRAFT; Upstream Requirements: [RS\_Main\_01002], [RS\_Main\_00060],*

*Description:* The communication management shall provide the E2E information of the

*Rationale:* In case of reception of invalid E2E check result, the application shall be able to

identical for safety-related and non-safety-related data.

*Use Case:* Application "A" requests a method call and receives with the response an

<span id="page-32-0"></span>**4.3.2.7 Functional Cluster: Update and Configuration Management (UCM)**

**[RS\_UCM\_00008]** UCM shall support a recovery mechanism in case of failed activation *(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00150\]](#page-39-5), [RS\_Main\_00503],*

*Description:* UCM shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Rationale:* A failed update shall not result in a loss of desired functionality of the AUTOSAR

*Use Case:* After a failed remote update the AUTOSAR Adaptive Platform recovers to

**[RS\_UCM\_00012]** UCM shall check the consistency of transferred Software Pack-

*(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00150\]](#page-39-5), [RS\_Main\_00503],*

5

33 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Description:* UCM shall check the consistency of the received Software Package. *Rationale:* AUTOSAR Adaptive Platform shall make sure that the Software

Package can be installed safely.

perform an appropriate error handling. The access to the response data is

Note, there may be a need of an application-level monitoring of a deadline to

invalid E2E check result and as a result it switches to a safe state.

of the method response to the application.

*[\[RS\\_Main\\_00011\]](#page-39-2), [\[RS\\_SAF\\_10027\]](#page-16-1))*

*Dependencies:* [RS\_UCM\_00021]

–

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*[\[RS\\_SAF\\_10039\]](#page-19-0))*

*Dependencies:* –

age

*[\[RS\\_Main\\_00010\]](#page-39-1), [\[RS\\_SAF\\_10039\]](#page-19-0), [\[RS\\_SAF\\_10014\]](#page-16-0))*

stop waiting for a response.

Adaptive Platform.

the previous system state.

method response to the application.

4

Software Package, UCM shall check that provided Software Package

exited in an uncontrolled way and needs to be reverted or finished to return the

while an action was on going and UCM shall handle this by reverting or by

*Use Case:* To detect possible errors which might have occurred during creation of the

**[RS\_UCM\_00027]** UCM shall be able to safely recover from unexpected interruption. *(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00150\]](#page-39-5), [RS\_Main\_00503],*

*Description:* At startup, UCM shall be able to identify if some action was interrupted and

*Rationale:* UCM shall make sure that software should not be started up into inconsistent

*Use Case:* After unexpected reset or crash UCM shall identify that there was an interruption

**[RS\_UCM\_00030]** UCM shall be able to verify the updated software during activation *(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00150\]](#page-39-5), [RS\_Main\_00503],*

*Description:* UCM shall require the updated software to be executed and verified before

*Rationale:* UCM shall declare activation to be successful only after it detects that Execution

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

34 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

declaring that SW was successfully activated.

Manager can execute the software successfully.

the Platform Health Manager.

meta-data and content match.

software into the previous state

finishing the unfinished action.

and not updatable state

*Supporting Material:*

*[\[RS\\_SAF\\_10027\]](#page-16-1))*

*Dependencies:* –

*Supporting Material:*

*[\[RS\\_SAF\\_10002\]](#page-13-2))*

*Dependencies:* –

*Supporting Material:*

–

–

–

<span id="page-34-0"></span>**4.3.3 AUTOSAR ClassicPlatform**

**Software Component.**

d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP

c

d

*AppliesTo:* CP

*Dependencies:* WdgIf, Wdg Drv

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10031](#page-18-0)

alive.

*Dependencies:* WdgIf, Wdg Drv

–

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10001](#page-13-1)

<span id="page-34-1"></span>**4.3.3.1 Basic Software: Watchdog Manager (WDGM)**

being supervised.

implemented with an ASIL C.

<span id="page-34-3"></span>**[RS\_SAF\_31102] Watchdog Manager monitors aliveness.**

<span id="page-34-2"></span>**[RS\_SAF\_31101] Watchdog Manager inherits highest safety integrity level from**

*Description:* Watchdog Manager shall inherit at least the highest safety integrity level from any Software Component that is running on the platform.

*Description:* Watchdog Manager shall monitor the aliveness of safety relevant software

*Rationale:* Alive Supervision is one of the mechanisms of Watchdog Manager by which it

35 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

monitors safety relevant software components/applications and modules.

A safety critical functionality with alive supervision gets stuck at some point in time during execution. WdgM detects that the supervised application is not

components/applications and modules.

Watchdog Manager is responsible for ensuring part of the safe execution of safety relevant software components/applications, it should at least be

developed with the highest ASIL as the software component/application that is

An ASIL C, B and QM Application is running on the Classic Platform. WdgM shall supervise the ASIL C and B application, therefore WdgM shall be

<span id="page-35-0"></span>**[RS\_SAF\_31103] Watchdog Manager monitors control flow.**

*Upstream requirements:* [RS\\_SAF\\_10005,](#page-14-0) [RS\\_SAF\\_10006,](#page-14-1) [RS\\_SAF\\_10030](#page-17-0)

components/applications and modules.

the control flow violation.

<span id="page-35-1"></span>**[RS\_SAF\_31104] Watchdog Manager monitors deadline.**

minimum and maximum configured time limits.

*Rationale:* Deadline Supervision is one of the mechanisms of Watchdog Manager by which it monitors safety relevant functionalities.

36 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Description:* Watchdog Manager shall monitor the control flow of safety relevant software

*Rationale:* Logical Supervision is one of the mechanisms of Watchdog Manager by which

it monitors safety relevant software components/applications and modules.

A safety relevant functionality is developed to follow a specific control flow and is suddenly not following the intended sequence. Watchdog Manager detects

Watchdog Manager shall monitor that the duration between the checkpoints of safety relevant software components/applications and modules are within the

A safety critical application is developed to reach specific checkpoints in a defined time window and is suddenly not behaving as intended. WdgM detects

*Status:* DRAFT

d

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP

*Dependencies:* WdgIf, Wdg Drv

–

c

d

*AppliesTo:* CP

*Dependencies:* WdgIf, Wdg Drv

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10031](#page-18-0)

the violation.

–

<span id="page-36-0"></span>**4.3.3.2 Basic Software: Operating System (OS)**

*Status:* DRAFT

d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP

*Dependencies:* OSEK OS

–

c

d

*AppliesTo:* CP

*Dependencies:* OSEK OS

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10031](#page-18-0)

–

*Upstream requirements:* [RS\\_SAF\\_10037](#page-18-1)

<span id="page-36-2"></span>**[RS\_SAF\_31201] Memory Protection of Applications**

from other applications.

safety critical application.

<span id="page-36-1"></span>**[RS\_SAF\_31202] Timing Protection of Applications**

shall be prevented.

application.

*Description:* The Operating System shall prevent applications from performing write accesses outside their assigned memory regions

> To achieve freedom from interference it is necessary to prevent applications from adversely affecting other applications. Access to private memory which is reserved for applications shall be protected against un-allowed write accesses

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from changing the memory assigned to the

The Operating System shall not allow a timing fault in any application to

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from propagating its delay to the safety critical

• exceeding a statically/pre-runtime specified execution time budget • exceeding a statically/pre-runtime specified blocking time budget

• exceeding a statically/pre-runtime specified arrival rate *Rationale:* A timing fault in one application might trigger a chain of timing faults and this

37 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

propagate. A timing fault may be caused by

<span id="page-37-0"></span>**4.3.3.3 E2E Protection**

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*AppliesTo:* CP

**communication faults**

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10001](#page-13-1)

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10014,](#page-16-0) [RS\\_SAF\\_10037](#page-18-1)

26262:6-2018 D.2.4).

*Dependencies:* E2E Library, E2E Transformer, RTE, SWC

safety of E/E systems for automotive.

<span id="page-37-2"></span>**[RS\_SAF\_31301] E2E Protection with E2E Transformer and E2E Library**

Communication Service, E2E Transformer and E2E Library shall provide mechanisms for detection of errors during the exchange of information among software components, by considering all faults listed in the ISO standard (ISO

**The Result of the E2E check needs to be published to the application.** If E2E Transformer is used RTE Interfaces need to be developed according to

This requirement is created initially to fulfill the goal of AUTOSAR in supporting the development of safety-related systems by offering safety measures and mechanisms. As users may build project-specific applications, it is only

possible for AUTOSAR to provide the safe exchange of information. ISO 26262 is mentioned and to be followed, as it is the international standard for functional

the same ASIL Level as the Application and data being transformed.

Two ASIL rated applications on different control devices shall exchange information through a component (HW or SW) with a lower rated ASIL. E2E Transformer and E2E Library shall support safety mechanisms like a counter, a

checksum and a timestamp to allow the ASIL applications or the E2E Transformer and E2E Library implementations to detect and ensure that the

information has been transmitted correctly, in time and in-order.

<span id="page-37-1"></span>**[RS\_SAF\_31302] Allow integrators to configure safety mechanisms to detect**

safety mechanisms to detect communication faults.

5

38 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

Communication Service, E2E Transformer and E2E Library shall, based on individual safety concepts, allow integrators to select and configure the set of

4

39 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

of mechanisms to be deployed.

changing the Manifest.

*Dependencies:* E2E Library, E2E Transformer, RTE, SWC

to be protected by the E2E. Therefore, it is reasonable to have the

Different communication buses and data information may have different needs

configurability (pre-deployment) such that integrators may freely select the set

A hi-level design change or new information requires a different communication

protection mechanism. An integrator can select the proper protection by

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP

–

> [\[RS\\_SAF\\_00003\]](#page-11-0) [\[RS\\_SAF\\_00004\]](#page-11-1) [\[RS\\_SAF\\_00005\]](#page-12-2) [\[RS\\_SAF\\_00006\]](#page-12-1)

> [\[RS\\_SAF\\_00003\]](#page-11-0) [\[RS\\_SAF\\_00004\]](#page-11-1)

[\[RS\\_SAF\\_00003\]](#page-11-0) [\[RS\\_SAF\\_00004\]](#page-11-1)

[\[RS\\_SAF\\_00003\]](#page-11-0) [\[RS\\_SAF\\_00004\]](#page-11-1)

[\[RS\\_SAF\\_10008\]](#page-15-0) [\[RS\\_SAF\\_10028\]](#page-16-2) [\[RS\\_SAF\\_10030\]](#page-17-0) [\[RS\\_SAF\\_10031\]](#page-18-0)

[\[RS\\_SAF\\_10008\]](#page-15-0) [\[RS\\_SAF\\_10027\]](#page-16-1) [\[RS\\_SAF\\_10028\]](#page-16-2) [\[RS\\_SAF\\_10037\]](#page-18-1)

[\[RS\\_SAF\\_10037\]](#page-18-1) [\[RS\\_SAF\\_10038\]](#page-19-1)

[\[RS\\_SAF\\_10037\]](#page-18-1) [\[RS\\_SAF\\_10039\]](#page-19-0) [\[RS\\_SAF\\_10041\]](#page-20-1) [\[RS\\_SAF\\_10042\]](#page-21-1)

[\[RS\\_SAF\\_31101\]](#page-34-2) [\[RS\\_SAF\\_31302\]](#page-37-1)

[\[RS\\_SAF\\_00007\]](#page-12-0)

[\[RS\\_SAF\\_00003\]](#page-11-0)

[\[RS\\_SAF\\_10039\]](#page-19-0)

[\[RS\\_SAF\\_10039\]](#page-19-0)

[\[RS\\_SAF\\_31103\]](#page-35-0)

[\[RS\\_SAF\\_31103\]](#page-35-0)

[\[RS\\_SAF\\_31301\]](#page-37-2)

[\[RS\\_SAF\\_31103\]](#page-35-0)

The following table references the requirements specified in [\[1\]](#page-41-1) and links to the fulfill-

<span id="page-39-0"></span>**5 Requirements Tracing**

<span id="page-39-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

**Requirement Description Satisfied by**

deployment and reallocation of AUTOSAR Application Software

**[RS\_SAF\_00005]** Detection of Data Corruption [\[RS\\_SAF\\_10041\]](#page-20-1) **[RS\_SAF\_00006]** Safe Storage [\[RS\\_SAF\\_10040\]](#page-20-0) **[RS\_SAF\_00007]** Recovery upon failure [\[RS\\_SAF\\_10027\]](#page-16-1)

> to support safe initialization of software components.

to support safe shutdown and termination of applications, software components, basic software modules

to support safe transition of states in a basic software module, software component, application or service life

to support safe communication for basic software module, software component, application or services.

to support safe program execution.

5

40 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

**[RS\_SAF\_10001]** AUTOSAR shall provide mechanisms

**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms

**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms

cycle.

**[RS\_SAF\_10014]** AUTOSAR shall provide an interface

**[RS\_SAF\_10030]** AUTOSAR shall provide mechanisms

and services.

<span id="page-39-1"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_SAF\\_00001\]](#page-10-2) [\[RS\\_SAF\\_00002\]](#page-10-3)

<span id="page-39-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_SAF\\_00001\]](#page-10-2) [\[RS\\_SAF\\_00002\]](#page-10-3)

<span id="page-39-3"></span>**[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_SAF\\_00001\]](#page-10-2) [\[RS\\_SAF\\_00002\]](#page-10-3)

<span id="page-39-4"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_SAF\\_00001\]](#page-10-2) [\[RS\\_SAF\\_00002\]](#page-10-3)

**[RS\_SAF\_00001]** Safe Execution [\[RS\\_SAF\\_10001\]](#page-13-1) [\[RS\\_SAF\\_10005\]](#page-14-0)

**[RS\_SAF\_00002]** Safe Configuration [\[RS\\_SAF\\_10001\]](#page-13-1) [\[RS\\_SAF\\_10002\]](#page-13-2)

**[RS\_SAF\_00003]** Safe Update or Safe Upgrade [\[RS\\_SAF\\_10002\]](#page-13-2) [\[RS\\_SAF\\_10005\]](#page-14-0)

**[RS\_SAF\_00004]** Safe Exchange of Information [\[RS\\_SAF\\_10008\]](#page-15-0) [\[RS\\_SAF\\_10014\]](#page-16-0)

ment of these.

[\[RS\\_SAF\\_31102\]](#page-34-3) [\[RS\\_SAF\\_31104\]](#page-35-1)

[\[RS\\_SAF\\_31201\]](#page-36-2) [\[RS\\_SAF\\_31301\]](#page-37-2)

[\[RS\\_SAF\\_31202\]](#page-36-1)

4

**Table 5.1: Requirements Tracing**

41 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

**Requirement Description Satisfied by**

to detect program execution time

to prevent unintended alteration of

**[RS\_SAF\_10031]** AUTOSAR shall provide mechanisms

violation

**[RS\_SAF\_10037]** AUTOSAR shall provide mechanisms

data.

<span id="page-41-0"></span>**6 References**

<span id="page-41-1"></span>[1] Main Requirements

AUTOSAR\_FO\_RS\_Main

<span id="page-41-3"></span>[3] Layered Software Architecture

<span id="page-41-5"></span>[5] Explanation of Safety Overview

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_E2E

<https://www.iso.org>

<span id="page-41-9"></span>[9] Requirements on E2E

<span id="page-41-8"></span>[8] Glossary

<span id="page-41-7"></span>[7] Standardization Template

<span id="page-41-2"></span>[2] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_FO\_EXP\_SafetyOverview

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-41-4"></span>[4] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-41-6"></span>[6] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

42 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-42-0"></span>**A Change history of AUTOSAR traceable items and**

[\[RS\\_SAF\\_00007\]](#page-12-0) [\[RS\\_SAF\\_10039\]](#page-19-0) [\[RS\\_SAF\\_10040\]](#page-20-0) [\[RS\\_SAF\\_10041\]](#page-20-1) [\[RS\\_SAF\\_-](#page-21-1)

[\[RS\\_SAF\\_10001\]](#page-13-1) [\[RS\\_SAF\\_10002\]](#page-13-2) [\[RS\\_SAF\\_10005\]](#page-14-0) [\[RS\\_SAF\\_10006\]](#page-14-1) [\[RS\\_SAF\\_-](#page-15-0) [10008\]](#page-15-0) [\[RS\\_SAF\\_10014\]](#page-16-0) [\[RS\\_SAF\\_10027\]](#page-16-1) [\[RS\\_SAF\\_10028\]](#page-16-2) [\[RS\\_SAF\\_10030\]](#page-17-0) [\[RS\\_-](#page-18-0) [SAF\\_10031\]](#page-18-0) [\[RS\\_SAF\\_10037\]](#page-18-1) [\[RS\\_SAF\\_10038\]](#page-19-1) [RS\_SAF\_21401] [\[RS\\_SAF\\_31202\]](#page-36-1)

[RS\_SAF\_21101] [RS\_SAF\_21102] [RS\_SAF\_21103] [RS\_SAF\_21104] [RS\_SAF\_- 21105] [RS\_SAF\_21106] [RS\_SAF\_21107] [RS\_SAF\_21201] [RS\_SAF\_21202] [RS\_- SAF\_21301] [RS\_SAF\_21302] [RS\_SAF\_21501] [RS\_SAF\_21502] [RS\_SAF\_21601] [RS\_SAF\_21602] [RS\_SAF\_21701] [RS\_SAF\_21702] [RS\_SAF\_21703] [RS\_SAF\_-

[\[RS\\_SAF\\_00005\]](#page-12-2) [\[RS\\_SAF\\_00006\]](#page-12-1) [\[RS\\_SAF\\_00007\]](#page-12-0) [\[RS\\_SAF\\_10001\]](#page-13-1) [\[RS\\_SAF\\_-](#page-14-0) [10005\]](#page-14-0) [\[RS\\_SAF\\_10006\]](#page-14-1) [\[RS\\_SAF\\_10008\]](#page-15-0) [\[RS\\_SAF\\_10014\]](#page-16-0) [\[RS\\_SAF\\_10027\]](#page-16-1) [\[RS\\_-](#page-16-2) [SAF\\_10028\]](#page-16-2) [\[RS\\_SAF\\_10030\]](#page-17-0) [\[RS\\_SAF\\_10031\]](#page-18-0) [\[RS\\_SAF\\_10039\]](#page-19-0) [\[RS\\_SAF\\_10041\]](#page-20-1)

43 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-42-1"></span>**A.1 Traceable item history of this document according to**

**requirements**

<span id="page-42-2"></span>**A.1.1 AUTOSAR Release R22-11**

[10042\]](#page-21-1)

21704]

none

<span id="page-42-3"></span>**A.1.2 Added Requirements in R22-11**

<span id="page-42-4"></span>**A.1.3 Changed Requirements in R22-11**

<span id="page-42-5"></span>**A.1.4 Deleted Requirements in R22-11**

<span id="page-42-6"></span>**A.1.5 AUTOSAR Release R23-11**

<span id="page-42-7"></span>**A.1.6 Added Requirements in R23-11**

<span id="page-42-8"></span>**A.1.7 Changed Requirements in R23-11**

<span id="page-43-0"></span>**A.1.8 Deleted Requirements in R23-11**

<span id="page-43-2"></span>**A.2.1 AUTOSAR Release R24-11**

none

none

none

<span id="page-43-3"></span>**A.2.2 Added Requirements in R24-11**

<span id="page-43-4"></span>**A.2.3 Changed Requirements in R24-11**

<span id="page-43-5"></span>**A.2.4 Deleted Requirements in R24-11**

[RS\_SAF\_21401] [RS\_SAF\_21402] [RS\_SAF\_21403]

<span id="page-43-1"></span>**A.2 Changed Requirements in this document according to**

44 of 44 Document ID 986: AUTOSAR\_FO\_RS\_Safety