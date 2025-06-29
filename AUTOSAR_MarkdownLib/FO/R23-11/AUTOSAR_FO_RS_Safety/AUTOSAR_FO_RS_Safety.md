AUTOSAR Adaptive Platform and

Safety Requirements for

**Document Change History**

AUTOSAR Classic Platform

• Fix editorial issues

requirement

failure

chapter

CP E2E

structure

5

1 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

• include linked requirements from AP\_RS\_OperatingSystemInterface

• renamed safety goal to top level safety

• added safety need for recovery upon

• added support to include extracted requirements from component requirement specification

• add classic platform requirements

• add requirements for CP WDG, CP OS,

• rework top level safety requirements

• update PHM, EM, SM requirements

• update functional safety requirements to be AUTOSAR Platform and Foundation

• add TLSR RS\_SAF\_00006

**Document Title**

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 986

• Functional safety requirements for the

• Technical safety requirements for PHM, EM, SM, OS, PER, CM and UCM

AUTOSAR Adaptive Platform

4

2 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

• Initial release

AUTOSAR Release Management

2020-11-30 R20-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 How to Read This Document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[4.1 Top Level Safety Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Functional Safety Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Technical Safety Requirements](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [4.3.1 AUTOSAR Foundation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [4.3.1.1 Health Monitoring \(HM\)](#page-18-1) . . . . . . . . . . . . . . . . . 19 [4.3.2 AUTOSAR AdaptivePlatform](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [4.3.2.1 Functional Cluster: Platform Health Management](#page-19-1)

[\(PHM\)](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[agement \(UCM\)](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30

[4.3.2.2 Functional Cluster: Execution Management \(EM\)](#page-20-0) . . . 21 [4.3.2.3 Functional Cluster: State Management \(SM\)](#page-23-0) . . . . . 24 [4.3.2.4 Operating System Interface \(OSI\)](#page-24-0) . . . . . . . . . . . . 25 [4.3.2.5 Functional Cluster: Persistency \(PER\)](#page-26-0) . . . . . . . . . 27 [4.3.2.6 Functional Cluster: Communication Management \(CM\)](#page-26-1) 27

[4.3.2.7 Functional Cluster: Update and Configuration Man-](#page-29-0)

[4.3.3 AUTOSAR ClassicPlatform](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [4.3.3.1 Basic Software: Watchdog Manager \(WDGM\)](#page-31-1) . . . . . 32 [4.3.3.2 Basic Software: Operating System \(OS\)](#page-32-0) . . . . . . . . 33 [4.3.3.3 E2E Protection](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34

[5 Requirements Tracing](#page-35-0) 36

[6 References](#page-37-0) 38

[A Change history of AUTOSAR traceable items](#page-38-0) 39

[lease R22-11](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [A.1.1 Added Requirements in R22-11](#page-38-2) . . . . . . . . . . . . . . . . . 39 [A.1.2 Changed Requirements in R22-11](#page-38-3) . . . . . . . . . . . . . . . . 39 [A.1.3 Deleted Requirements in R22-11](#page-38-4) . . . . . . . . . . . . . . . . . 39

[lease R23-11](#page-38-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [A.2.1 Added Requirements in R23-11](#page-38-6) . . . . . . . . . . . . . . . . . 39 [A.2.2 Changed Requirements in R23-11](#page-38-7) . . . . . . . . . . . . . . . . 39 [A.2.3 Deleted Requirements in R23-11](#page-39-0) . . . . . . . . . . . . . . . . . 40

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-38-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-38-5)

4 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Conventions used](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2.1 Requirement Identifier Coding](#page-6-0) . . . . . . . . . . . . . . . . . . 7

**Contents**

This document specifies safety requirements on the AUTOSAR Platforms. based on the project objectives and high level safety requirements provided via FO\_RS\_Main[\[1\]](#page-37-1).

The functional safety requirements are derived from the top level safety requirements

This Document contains a view on technical safety requirements of the AUTOSAR Functional Cluster, Services and AUTOSAR Basic Software Modules. These requirements are extracted from the dedicated target requirement specifications and included

The AUTOSAR consortium, especially the AUTOSAR Adaptive Platform Working Groups are only providing an architecture definition, descriptions of the functional blocks and a *proof of concept* implementation, it is not possible to add an ASIL rat-

5 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-4-0"></span>**1 Scope of Document**

**No ASIL Ratings**

It makes use of the intended functionality described in

• AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture [\[3\]](#page-37-3)

and hazards mentioned in AUTOSAR\_EXP\_SafetyOverview[\[5\]](#page-37-5).

in this document to give the reader the full overview in one document.

ing to any requirement in this scope as described in ISO26262[\[6\]](#page-37-6).

• AUTOSAR\_AP\_EXP\_PlatformDesign [\[2\]](#page-37-2)

• AUTOSAR\_AP\_EXP\_SWArchitecture[\[4\]](#page-37-4).

<span id="page-5-0"></span>**2 How to Read This Document**

for to have a complete safety requirement catalog.

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[7\]](#page-37-7)).

Traceability ([\[7\]](#page-37-7)).

force of these words.

the specification.

<span id="page-5-2"></span>**2.2 Conventions used**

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

6 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

• an identifier to distinguish functional safety requirements and technical safety

• an identifier to identify a target component (either a Functional Cluster in the AUTOSAR Adaptive Platform or a Basic Software Component in the AUTOSAR

The coding pattern used in this requirements specification is RS\_SAF\_<Z><YY><XX>,

**0** safety goal or top level safety requirement functional safety requirement, where

**1** functional safety requirement for the AUTOSAR Adaptive Platform, where

7 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

different course.

another vendor may omit the same item.

The unique identifier for safety requirements shall consist of

**Z** is a single digit number, describing whether the requirement is a

<span id="page-6-0"></span>**2.2.1 Requirement Identifier Coding**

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

8 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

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

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[8\]](#page-37-8).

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

9 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-9-0"></span>**4 Requirements Specification**

<span id="page-9-1"></span>**4.1 Top Level Safety Requirements**

<span id="page-9-2"></span>**[RS\_SAF\_00001]**{DRAFT} **Safe Execution** d

processing.

ISO26262 [\[6\]](#page-37-6)

<span id="page-9-3"></span>**[RS\_SAF\_00002]**{DRAFT} **Safe Configuration** d

ISO 26262 [\[6\]](#page-37-6)

ISO 26262 [\[6\]](#page-37-6)

requirements.

*AppliesTo:* FO

*AppliesTo:* FO

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*[00150\)](#page-35-5)*

*AppliesTo:* FO

*Supporting Material:*

This chapter contains top level safety requirements for AUTOSAR in [4.1.](#page-9-1) Functional safety requirements in [4.2](#page-11-0) are derived from these requirements. The sub-chapter [4.3](#page-17-0) contains technical safety requirements which are derived from the functional safety

*Description:* AUTOSAR shall provide supporting mechanisms to monitor the control flow and

*Rationale:* To ensure freedom from interference with respect to timing [\[6\]](#page-37-6) and data

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00012,](#page-35-3) [RS\\_Main\\_00030\)](#page-35-4)*

*Rationale:* AUTOSAR needs to provide measures and mechanisms to keep the

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00012,](#page-35-3) [RS\\_Main\\_00030\)](#page-35-4)*

<span id="page-9-4"></span>**[RS\_SAF\_00003]**{DRAFT} **Safe Update or Safe Upgrade** d

performed correctly and safe.

the entire driving cycle of the vehicle.

*Description:* AUTOSAR shall provide mechanisms to support correct configuration during

*Description:* AUTOSAR shall provide mechanisms to support correct update and upgrade of

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00012,](#page-35-3) [RS\\_Main\\_00030,](#page-35-4) [RS\\_Main\\_-](#page-35-5)*

10 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

multiple platform and non-platform applications with mixed criticality.

AUTOSAR supports updatability during the life cycle of the machine and therefore the platform is responsible to ensure that these updates are

configuration consistent through out the whole driving cycle of the vehicle.

manage the execution order of multiple applications with mixed safety criticality.

<span id="page-10-0"></span>**[RS\_SAF\_00004]**{DRAFT} **Safe Exchange of Information** d

vehicle is also in scope.

<span id="page-10-2"></span>**[RS\_SAF\_00005]**{DRAFT} **Detection of Data Corruption** d

ISO 26262 [\[6\]](#page-37-6)

ISO 26262 [\[6\]](#page-37-6)

ISO 26262 [\[6\]](#page-37-6)

<span id="page-10-1"></span>**[RS\_SAF\_00006]**{DRAFT} **Safe Storage** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00010\)](#page-35-1)*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00010\)](#page-35-1)*

*AppliesTo:* FO

*Description:* AUTOSAR shall provide mechanisms to support safe exchange (transmission and reception) of information between safety critical applications.

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00012,](#page-35-3) [RS\\_Main\\_00030\)](#page-35-4)*

EXP\_SafetyOverview [\[5\]](#page-37-5) and ISO 26262 [\[6\]](#page-37-6).

ensure that it has not been altered.

*Description:* AUTOSAR shall provide mechanisms to detect faults while processing data, communicating with other systems or system elements.

*Description:* AUTOSAR shall provide mechanisms to support safe storage for applications.

11 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

Many applications need to store and retrieve data from volatile or non-volatile/persistent memory. If the Application is safety critical, data

elements need to be identified correctly and the data itself shall be checked to

increase product quality. A list of potential faults is described in

In a vehicle several ECUs with several software components are interrelating

Mechanisms to detect faults are required to achieve higher safety ratings and

with each other to fulfill a goal or functionality. AUTOSAR provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with elements outside of the

<span id="page-11-1"></span>**[RS\_SAF\_00007]**{DRAFT} **Recovery upon failure** d

faults.

ISO 26262 [\[6\]](#page-37-6)

<span id="page-11-0"></span>**4.2 Functional Safety Requirements**

components.

**initialization of software components.** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**figuration data.** d

*Description:*

*Rationale:*

*Use Case:* SUC\_02 *AppliesTo:* FO *Dependencies:* –

–

c*[\(RS\\_SAF\\_00001,](#page-9-2) [RS\\_SAF\\_00002\)](#page-9-3)*

*Use Case:* SUC\_02, SUC\_06

*AppliesTo:* FO

c*[\(RS\\_Main\\_00010\)](#page-35-1)*

*Description:* AUTOSAR shall Monitor, detect and provide means to react on detectable

• recover last known configuration in case of update failures

<span id="page-11-2"></span>**[RS\_SAF\_10001]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe**

*Description:* AUTOSAR shall provide mechanisms to support safe initialization of software

software is required to ensure the intended functionality.

<span id="page-11-3"></span>**[RS\_SAF\_10002]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe verification mechanisms of platform basic software modules, functionalclusters, software components, applications, services and their respective con-**

applications, services and their respective configuration data.

5

12 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

Note: Not with respect to cybersecurity.

operation, stand-by or powered off and has not been tampered with.

Safe initialization of the underlying hardware and the AUTOSAR Platforms basic software modules, functional cluster and services and the application

AUTOSAR shall provide mechanisms to support safe verification mechanisms of platform basic software modules, functional-clusters, software components,

Due to the random hardware failures in the memory unit, the data integrity is required to be verified to ensure no loss of data has occurred over time during

AUTOSAR expected to be capable of

• restarting applications in case of failures • restarting a machine/ECU in case of failures

4

<span id="page-12-0"></span>**[RS\_SAF\_10005]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe shutdown and termination of applications, software components, basic software**

*Description:* AUTOSAR shall provide mechanisms to support safe shutdown and termination

<span id="page-12-1"></span>**[RS\_SAF\_10006]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe transition of states in a basic software module, software component, application**

*Description:* AUTOSAR shall provide mechanisms to support safe transition of states in a

*Rationale:* AUTOSAR Platforms is responsible for managing and monitoring the internal

<span id="page-12-2"></span>**[RS\_SAF\_10008]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters,**

13 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

basic software module, software component, application or service life cycle.

of applications, software components, basic software modules and services.

Before termination of applications and services and/or shut-down of the AUTOSAR Platforms or the whole ECU, the dependent applications have to be

terminated properly in the right order to prevent conflicts or failures or unexpected behavior. Ensure safe degradation, fault evacuation and fault

*AppliesTo:* FO *Dependencies:* –

**modules and services.** d

–

c*[\(RS\\_SAF\\_00002,](#page-9-3) [RS\\_SAF\\_00003\)](#page-9-4)*

containment.

states of the application.

*Use Case:* SUC\_01, SUC\_06

–

c*[\(RS\\_SAF\\_00001,](#page-9-2) [RS\\_SAF\\_00003\)](#page-9-4)*

*Use Case:* SUC\_01, SUC\_06

–

*AppliesTo:* FO *Dependencies:* –

**or service life cycle.** d

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

c*()*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**applications and services and AUTOSAR Classic Platform basic software mod-**

bandwidth, peripherals (like ADC, DAC, Timer) . . .

<span id="page-13-0"></span>**[RS\_SAF\_10014]**{DRAFT} **AUTOSAR shall provide an interface to support safe communication for basic software module, software component, application or**

*Description:* AUTOSAR shall provide an interface to support safe communication for basic software module, software component, application or services.

<span id="page-13-1"></span>**[RS\_SAF\_10027]**{DRAFT} **AUTOSAR shall provide mechanisms to prevent the**

*Description:* AUTOSAR shall provide mechanisms to prevent the loss of a valid configuration

5

14 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Rationale:* AUTOSAR Platforms should provide mechanisms to switch back to the latest

on either machine or vehicle level.

working configuration

In a vehicle several ECUs with several software components are interrelating with each other to fulfill a goal or functionality. AUTOSAR Platforms provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with elements outside of the

AUTOSAR shall provide mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software

The basic software modules, functional clusters, services and applications of the AUTOSAR Platforms shall be ensured with adequate resources and availability to that resource in the expected time with sufficient freedom from interference. No unexpected or unhandled exception shall prevent access or delay access to a required and properly managed and authorized resource. Resources are - among other - CPU, runtime, memory consumption, net

**ules and software components.** d

components.

*Description:*

*Rationale:*

*Supporting Material:*

**services.** d

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_SAF\\_00004\)](#page-10-0)*

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

–

c*[\(RS\\_SAF\\_00001,](#page-9-2) [RS\\_SAF\\_00002,](#page-9-3) [RS\\_SAF\\_00004\)](#page-10-0)*

vehicle is also in scope.

*Use Case:* SUC\_03, SUC\_04, SUC\_05

–

**loss of a valid configuration.** d

4

<span id="page-14-1"></span>**[RS\_SAF\_10028]**{DRAFT} **AUTOSAR shall provide mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules**

• functional-clusters, services and applications,

• basic software modules and software components.

<span id="page-14-0"></span>**[RS\_SAF\_10030]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe**

well as for user-applications and user-services is not violated.

15 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Description:* AUTOSAR shall provide mechanisms to support safe program execution.

AUTOSAR shall provide mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software components.

Dependable scheduling is required to ensure the proper time-allocation for all

The AUTOSAR Platforms shall offer flow monitoring mechanisms to detect and ensure that the intended program flow of functional-clusters and services as

*Use Case:* SUC\_02, SUC\_06

–

c*[\(RS\\_SAF\\_00002,](#page-9-3) [RS\\_SAF\\_00007\)](#page-11-1)*

the available

**and software components.** d

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

**program execution.** d

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

–

c*[\(RS\\_SAF\\_00001,](#page-9-2) [RS\\_SAF\\_00002\)](#page-9-3)*

–

*AppliesTo:* CP,AP *Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_SAF\\_00001\)](#page-9-2)*

<span id="page-15-0"></span>**[RS\_SAF\_10031]**{DRAFT} **AUTOSAR shall provide mechanisms to detect pro-**

*Description:* AUTOSAR shall provide mechanisms to detect program execution time violation

<span id="page-15-1"></span>**[RS\_SAF\_10037]**{DRAFT} **AUTOSAR shall provide mechanisms to prevent unin-**

*Description:* AUTOSAR shall provide mechanisms to prevent unintended alteration of data.

<span id="page-15-2"></span>**[RS\_SAF\_10038]**{DRAFT} **AUTOSAR shall provide mechanisms to support that the safety relevant software is only updated/upgraded in a state that cannot**

*Rationale:* The update of safety critical application should be done when the car is stationary and at a safe location e.g. a parking garage.

16 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

AUTOSAR shall provide mechanisms to support that the safety relevant software is only updated/upgraded in a state that cannot cause a hazardous

To achieve freedom from interference in systems running applications with mixed safety criticality, protection of data against unintended alteration is

services and applications need to be supervised and monitored.

*Rationale:* All the timing constraints of the basic software modules, functional-clusters,

**gram execution time violation** d

*Use Case:* SUC\_01, SUC\_06

–

required.

c*[\(RS\\_SAF\\_00002,](#page-9-3) [RS\\_SAF\\_00003,](#page-9-4) [RS\\_SAF\\_00004\)](#page-10-0)*

–

**cause a hazardous situation.** d

*Use Case:* SUC\_02 *AppliesTo:* FO *Dependencies:* –

situation.

–

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_SAF\\_00001\)](#page-9-2)*

**tended alteration of data.** d

*Use Case:* SUC\_06 *AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_SAF\\_00003\)](#page-9-4)*

<span id="page-16-0"></span>**[RS\_SAF\_10039]**{DRAFT} **AUTOSAR shall support mechanisms to detect unin-**

following failure modes of the exchange of information:

• masquerade or incorrect addressing of information;

• blocking access to a communication channel

*Use Case:* SW-Cs or Adaptive Applications on different ECUs, Machines or Partitions exchange safety related data, using QM communication stack

<span id="page-16-1"></span>**[RS\_SAF\_10040]**{DRAFT} **AUTOSAR shall support data recovery mechanisms.** d

17 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

• asymmetric information sent from a sender to multiple receivers;

• information from a sender received by only a subset of the receivers;

There shall be a safety mechanism that detects communication errors. The

configuration and corresponding AUTOSAR basic software module). There shall be a support for all currently supported communication stacks (CAN, LIN,

To ensure safe data exchange between software components that fulfills ISO 26262-6:2018 D.2.4, while using a QM communication stack. D.2.4 defines

mechanism shall be fully built-in in AUTOSAR (including AUTOSAR

**tended alteration of data.** d

FlexRay, Ethernet).

• repetition of information;

• corruption of information;

ISO 26262-6:2018 D.2.4[\[6\]](#page-37-6)

*Description:* AUTOSAR shall support data recovery mechanisms

c*[\(RS\\_SAF\\_00002,](#page-9-3) [RS\\_SAF\\_00003,](#page-9-4) [RS\\_SAF\\_00004\)](#page-10-0)*

*Rationale:* Applications want to recover altered data.

ISO 26262[\[6\]](#page-37-6)

• incorrect sequence of information;

• loss of information; • delay of information; • insertion of information;

*Description:*

*Rationale:*

*AppliesTo:* CP, AP

*Use Case:* SUC\_06 *AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_SAF\\_00006\)](#page-10-1)*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

<span id="page-17-1"></span>**[RS\_SAF\_10041]**{DRAFT} **AUTOSAR shall allow integrators to select and config-**

*Description:* Based on individual safety concepts, AUTOSAR integrators need to individually configure the required mechanism to fulfill the safety requirements.

A high-level design change or new information requires a different

freely select the set of mechanisms to be deployed.

protection by changing the manifest or description file.

<span id="page-17-2"></span>**[RS\_SAF\_10042]**{DRAFT} **AUTOSAR shall provide mechanisms to detect time**

*Description:* AUTOSAR shall provide mechanisms to detect time synchronization violations.

machines within a network and have to work collaboratively.

Some of the following requirements are extracted from the dedicated requirements specifications, the extracted requirements are not named *RS\_SAF*. The source document is mentioned within the chapter. The requirements named *RS\_SAF* are to be consolidated with the corresponsing target specification, so that this chapter does not

18 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

data sources within the time domain.

contain any own requirements in the upcoming releases anymore.

The AUTOSAR Platform is designed to be used in various applications. It is possible that for specific applications, a particular type of fault will not occur. Therefore, it is reasonable to have the configurability such that integrators may

communication protection mechanism. An integrator can select the proper

Time synchronization is a critical functionality for a distributed system where functions are deployed and data is acquired asynchronously in various

A sender is adding a timestamp within a critical message and the receiver is 'running behind' and cannot detect the message delay if time-synchronization is not working properly. An important information from a sensor needs to be timestamped so that the information can be processed and fused with other

**ure the set of safety mechanisms to detect communication faults.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

–

<span id="page-17-0"></span>**4.3 Technical Safety Requirements**

*Dependencies:* –

c*[\(RS\\_SAF\\_00004\)](#page-10-0)*

*AppliesTo:* CP, AP

–

c*[\(RS\\_SAF\\_00004,](#page-10-0) [RS\\_SAF\\_00005\)](#page-10-2)*

**synchronization violations.** d

*Dependencies:* –

<span id="page-18-0"></span>**4.3.1 AUTOSAR Foundation**

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

-

*Dependencies:* -

*Supporting Material:*

-

*Dependencies:* -

*Supporting Material:*

*[SAF\\_10030\]](#page-14-0))*

<span id="page-18-1"></span>**4.3.1.1 Health Monitoring (HM)**

**[RS\_HM\_09125]** Health Monitoring shall provide an Alive Supervision

a Supervised Entity matches specified limits. *Rationale:* To detect if a periodic function is executed periodically according to

**[RS\_HM\_09222]** Health Monitoring shall provide a Logical Supervision

reached so that the join is performed

**[RS\_HM\_09235]** Health Monitoring shall provide a Deadline Supervision

*[\[RS\\_Main\\_00011\]](#page-35-2), [RS\_Main\_00340], [\[RS\\_SAF\\_10031\]](#page-15-0))*

shall be reached so that the join is performed. *Rationale:* To detect if the sequence in the execution is the same as specified/designed.

*Use Case:* Supervision of any software components: application software components or platform components (e.g. execution manager, state manager).

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00001], [\[RS\\_Main\\_00010\]](#page-35-1),*

19 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

shall be entered

*[\[RS\\_Main\\_00011\]](#page-35-2), [RS\_Main\_00340], [\[RS\\_SAF\\_10031\]](#page-15-0))*

specification/design.

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00001], [\[RS\\_Main\\_00010\]](#page-35-1),*

*Description:* Health Monitoring shall check if the frequency of reaching a given Checkpoint in

*Use Case:* A safety critical application with alive supervision get stuck at some point in

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00001], [\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_Main\\_00011\]](#page-35-2), [RS\_Main\_00340], [\[RS\\_SAF\\_10005\]](#page-12-0), [\[RS\\_SAF\\_10006\]](#page-12-1), [\[RS\\_-](#page-14-0)*

*Description:* Health Monitoring shall check if the sequence of Checkpoints in a Supervised

time during execution. HM detects that the supervised application is not alive.

Entity at runtime is the same as the one that is specified. This shall include: • start of if/else branch (decision node): exactly one of the code branches shall be entered, the choice is runtime-specific depending on logical condition • end of if/else branch (merge node): exactly one of the branches shall be

• fork of the flow into concurrent execution (fork node): all concurrent branches

• join of the flow of concurrent execution (join node): all concurrent branches

*Description:* Health Monitoring shall check if the elapsed time between two Checkpoints is

*Use Case:* A safety critical application is developed to reach specific checkpoints in a

**[RS\_PHM\_00115]** If supervision of State Management fails then Platform Health Man-

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10006\]](#page-12-1), [\[RS\\_SAF\\_10030\]](#page-14-0), [\[RS\\_-](#page-12-0)*

AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

*Rationale:* State Management is a fundamental functional cluster of the Adaptive

*Use Case:* SM is managing a safety critical application. Supervision of SM fails and is detected by PHM. PHM shall trigger a watchdog reset.

**[RS\_PHM\_00116]** If supervision of Execution Management fails then Platform Health

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10006\]](#page-12-1), [\[RS\\_SAF\\_10030\]](#page-14-0), [\[RS\\_-](#page-12-0)*

*Rationale:* Execution Management is a fundamental functional cluster of the Adaptive

*Use Case:* EM is managing safety critical applications and supervision of EM fails and is detected by PHM. PHM shall trigger a watchdog reset.

**[RS\_PHM\_00117]** Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other

20 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10005\]](#page-12-0), [\[RS\\_SAF\\_10006\]](#page-12-1))*

<span id="page-19-1"></span>**4.3.2.1 Functional Cluster: Platform Health Management (PHM)**

Checkpoint never arrives.

*Rationale:* To detect timeouts or loss of deadlines.

the violation.

-

<span id="page-19-0"></span>**4.3.2 AUTOSAR AdaptivePlatform**

agement shall trigger a watchdog reset.

Management shall trigger a watchdog reset.

than Execution Management and State Management fails.

*AppliesTo:* CP, AP

*Dependencies:* -

*Supporting Material:*

*[SAF\\_10005\]](#page-12-0))*

*[SAF\\_10005\]](#page-12-0))*

*Dependencies:* SM

*Dependencies:* EM

within the specified min and max limits, including the detection if the second

defined time window and is suddenly not behaving as intended. PHM detects

*Description:* Platform Health Management shall notify State Management in case an

except if SM or EM themselves fail.

the issue and reports to SM.

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10030\]](#page-14-0))*

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10030\]](#page-14-0))*

non-corresponding process.

*Dependencies:* RS\_IAM\_00002, RS\_IAM\_00010, RS\_Ids\_00810

<span id="page-20-0"></span>**4.3.2.2 Functional Cluster: Execution Management (EM)**

*Description:* A security event shall be raised if a checkpoint is reported from a

*Dependencies:* RS\_IAM\_00002, RS\_IAM\_00010

-

-

tion of each Modelled Process.

corresponding configured process.

*Dependencies:* -

*AppliesTo:* AP

*Use Case:* -

non-corresponding process.

*AppliesTo:* AP

*Use Case:* -

*Supporting Material:*

*Supporting Material:*

processes.

than Execution Management and State Management fails. *Rationale:* Recovery actions are coordinated in SM, the failures shall be reported to SM

*Use Case:* PHM supervises a safety critical application. This application fails. PHM detects

**[RS\_PHM\_00118]** PHM shall only process a checkpoint reported from corresponding

*Description:* PHM shall only process a checkpoint reported from corresponding processes.

**[RS\_PHM\_00119]** A security event shall be raised if a checkpoint is reported from a

*Rationale:* A malicious software might try to enforce a false positive or a false negative by reporting checkpoints corresponding to other processes.

**[RS\_EM\_00002]** Execution Management shall set-up one process for the execu-

*(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-35-1), [RS\_Main\_00049],*

21 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Rationale:* The checkpoint can only be considered valid if it was reported from the

AUTOSAR Adaptive Platform functional cluster, application or service other

*[RS\_Main\_00080], [RS\_Main\_00320], [\[RS\\_Main\\_00150\]](#page-35-5), [RS\_Main\_00420], [\[RS\\_-](#page-15-1)*

**[RS\_EM\_00005]** Execution Management shall support the configuration of OS re-

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00002], [\[RS\\_Main\\_00010\]](#page-35-1),*

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

**[RS\_EM\_00008]** Execution Management shall support the binding of all threads of

*(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-35-1), [RS\_Main\_00050], [RS\_Main\_00106], [RS\_Main\_00320], [RS\_Main\_00501], [\[RS\\_Main\\_00150\]](#page-35-5), [\[RS\\_-](#page-12-2)*

*Description:* Execution Management shall allow the binding of threads to specific set of

*Use Case:* A process can be assigned to designated cores to limit thread migration

**[RS\_EM\_00009]** Execution Management shall control the right to create child pro-

22 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

binding granularity shall be at process level. *Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

between cores available on the Machine.

processor cores based on configuration in the Execution Manifest. The

*[RS\_Main\_00106], [RS\_Main\_00340], [\[RS\\_Main\\_00150\]](#page-35-5), [\[RS\\_SAF\\_10008\]](#page-12-2))*

single process and groups of processs.

*Description:* Based on the Execution Manifest, Execution Management shall

allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

allocate OS resources to the process. The allocation shall be possible for

*Description:* For each instance of an Executable, Execution Management shall

Execution Manifest.

source budgets for process and groups of processes.

*Rationale:* Real-time guarantees shall be defined

a given process to a specified set of processor cores.

ulimit.

-

-

cesses for each process it starts.

*Rationale:* Isolation of Executable instances from each other.

*Use Case:* Safety and security related Applications require isolation.

*[SAF\\_10037\]](#page-15-1))*

*Dependencies:* -

*Dependencies:* -

*Supporting Material:*

*[SAF\\_10008\]](#page-12-2))*

*Supporting Material:*

*Dependencies:* -

-

*Supporting Material:*

*(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_Main\\_00011\]](#page-35-2),*

shall prevent such child processes from directly starting other processes,

required isolation of temporal and spatial properties. However, existing software may require rights to create child processes and it can be unpractical to modify it for use with AUTOSAR Adaptive Platform. For this reason, Execution Management allows selected processes to create child processes, but this must be configured by integrator and is not a right that is

*Description:* Execution Management is responsible for starting child processes and

*Rationale:* Execution Management needs full control of starting applications to ensure

*[RS\_Main\_00049], [\[RS\\_Main\\_00150\]](#page-35-5), [\[RS\\_SAF\\_10001\]](#page-11-2), [\[RS\\_SAF\\_10008\]](#page-12-2))*

*Use Case:* Segregation between applications with different safety and/or security

**[RS\_EM\_00050]** Execution Management shall perform Machine-wide coordina-

*(State: DRAFT; Upstream Requirements: [RS\_Main\_00460], [\[RS\\_SAF\\_10008\]](#page-12-2))*

*Use Case:* Usage of computation resources within the running processes shall be

necessary Machine-wide view for the coordination.

**[RS\_EM\_00053]** Execution Management shall provide APIs to the process to

*(State: OBSOLETE; Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-35-1), [RS\_Main\_00501],*

implemented on non-automotive grade microprocessors. The redundant

execution shall guarantee deterministic, i.e. reproducible results.

5

23 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Description:* Execution Management shall provide APIs to support deterministic

*Rationale:* High ASIL systems require safety mechanism like software lockstep to be

redundant execution of processes.

managed in the Machine to ensure that activities can be coordinated across processes. Registration enables Execution Management to form the

*Rationale:* Coordinated scheduling of activities across Executables.

support deterministic redundant execution of processes.

*Description:* Execution Management shall provide an API for a process to register its activities for being able to coordinate their execution.

unless configured otherwise.

granted by default.

properties.

-

-

*Dependencies:* -

tion of processes.

*Dependencies:* -

*Supporting Material:*

*[\[RS\\_SAF\\_10028\]](#page-14-1))*

*Dependencies:* -

*Supporting Material:*

4

**[RS\_EM\_00113]** Execution Management shall support time-triggered execution. *(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-35-1), [RS\_Main\_00501],*

*Description:* Execution Management shall facilitate time-triggered periodic execution. *Rationale:* Algorithms in processes can be time-triggered. The OS needs to provide

*Use Case:* Redundant execution of activities to implement software lockstep

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10001\]](#page-11-2))*

need to contain at least external timers, but are not limited to.

**[RS\_EM\_00151]** Execution Management shall be implemented at least according the

*Description:* Execution Management shall be implemented at least according the highest

*Rationale:* Execution Management manages process instantiation and termination of

managed by Execution Management in the system.

*Use Case:* An ASIL C, B and QM Application is running on the AUTOSAR Adaptive

**[RS\_SM\_00600]** State Management shall be implemented at least according to the highest safety integrity level from any process that is managed by State Management.

24 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

safety integrity level from any process that is supported on the platform.

according to the same safety standards as the highest rated safety application

Platform. Execution Management shall execute the ASIL C, B and the QM application, therefore Execution Management shall be implemented with an

all the processes and therefore needs to be developed and executed

highest safety integrity level from any process that is supported on the platform.

mechanisms to allow the time-triggered execution of applications. The triggers

*Use Case:* Redundant execution of activities to implement software lockstep

*Supporting Material:*

*[\[RS\\_SAF\\_10028\]](#page-14-1))*

*Dependencies:* -

*AppliesTo:* AP *Dependencies:* EM

*Supporting Material:*

*Supporting Material:*

-

-

ASIL C.

<span id="page-23-0"></span>**4.3.2.3 Functional Cluster: State Management (SM)**

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10001\]](#page-11-2))*

-

*Description:* State Management shall be implemented at least according to the highest

*Rationale:* SM manages state changes and recovery actions of all the processes and

*Use Case:* An ASIL C, B and QM Application is running on the adaptive Platform. SM shall

implemented with an ASIL C.

**[RS\_SM\_00601]** State Management shall coordinate recovery actions.

*Description:* State Management shall coordinate recovery actions.

*(State: DRAFT; Upstream Requirements: [\[RS\\_SAF\\_10005\]](#page-12-0), [\[RS\\_SAF\\_10006\]](#page-12-1))*

*Rationale:* State Management is a central functional cluster to which Platform Health

application or even ECU reset) should be triggered.

*Use Case:* PHM supervises a safety critical application. This application fails. PHM detects

**[RS\_OSI\_00201]** The Operating System shall provide mechanisms for system mem-

*(Upstream Requirements: [RS\_Main\_00002], [\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_Main\\_00011\]](#page-35-2), [\[RS\\_Main\\_00012\]](#page-35-3), [RS\_Main\_00106], [\[RS\\_Main\\_00150\]](#page-35-5), [RS\_Main\_00514], [\[RS\\_-](#page-12-2)*

the system integrator/architect may require a set of tools to configure memory

*Description:* The Operating System shall provide mechanisms to configure memory budgeting for each process or for groups of processes. *Rationale:* In order to ensure resource availability in the context of a multi-process system,

budgeting for each process or for groups of process.

5

25 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

manage the ASIL C, B and the QM application, therefore SM shall be

Management reports supervision failures and State Management decides which recovery action (e.g. functional group state change, notification to a safe

the issue and reports to SM. SM coordinates the error recovery actions.

*AppliesTo:* AP *Dependencies:* SM

*AppliesTo:* AP

*Supporting Material:*

ory budgeting.

*[SAF\\_10008\]](#page-12-2))*

*Dependencies:* -

*Dependencies:* SM, PHM

-

<span id="page-24-0"></span>**4.3.2.4 Operating System Interface (OSI)**

-

*Supporting Material:*

safety integrity level from any process that is managed by State Management.

therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by SM in the system

4

**[RS\_OSI\_00202]** The Operating System shall provide mechanisms for CPU time bud-

*(Upstream Requirements: [RS\_Main\_00002], [\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_Main\\_00011\]](#page-35-2), [\[RS\\_Main\\_00012\]](#page-35-3), [RS\_Main\_00106], [\[RS\\_Main\\_00150\]](#page-35-5), [RS\_Main\_00514], [\[RS\\_-](#page-12-2)*

budgeting in terms of CPU time for each process or group of processes.

system integrator/architect may require a set of tools to configure CPU time

*Description:* The Operating System shall provide mechanisms to configure resource

*Rationale:* In order to ensure schedulability in the context of a multi-process system, the

**[RS\_OSI\_00203]** The Operating System should provide mechanisms for binding pro-

*(Upstream Requirements: [RS\_Main\_00002], [\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_Main\\_00011\]](#page-35-2), [\[RS\\_Main\\_00012\]](#page-35-3), [RS\_Main\_00050], [RS\_Main\_00106], [RS\_Main\_00514], [\[RS\\_-](#page-12-2)*

*Description:* The Operating System should provide mechanisms for binding individual processes or groups of processes to CPU cores.

*Rationale:* In order to ensure correct task schedulability, the system integrator may require

**[RS\_OSI\_00206]** The Operating System shall provide multi-process support for isola-

*(Upstream Requirements: [\[RS\\_Main\\_00010\]](#page-35-1), [RS\_Main\_00049], [RS\_Main\_00106],*

26 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

a set of tools to configure the CPU affinity of processes. In a multi-core system, it may be relevant to ensure some process can only run on some CPU cores, to allow other less- or differently-restricted processes to concurrently progress.

allocated for each process or for groups of processes.

*Use Case:* security - protection against DoS attacks - resource starvation types.

*Use Case:* security - protection against DoS attacks - resource starvation types.

*Supporting Material:*

*[SAF\\_10008\]](#page-12-2))*

*Dependencies:* -

cesses to CPU cores.

*Dependencies:* - *Use Case:* -

tion of applications.

*Supporting Material:*

*Supporting Material:*

*[SAF\\_10008\]](#page-12-2))*

geting.

-

-

-

*[\[RS\\_SAF\\_10008\]](#page-12-2), [\[RS\\_SAF\\_10037\]](#page-15-1))*

*Description:* The Operating System shall provide mechanisms to let multiple processes

*Rationale:* Each process may have a different robustness, safety and security level. As a

another process without explicit data sharing.

consequence, an incorrect memory access from one process execution shall not result in a corruption of memory in another process, unless the data area is explicitly shared. In addition, a process may not access or read data from

The corruption may be caused by systematic or random failures. To be able to detect corrupted data, some redundancy is needed, which can be anything from a checksum to a full copy. Additionally, an adaptive application can register

The actual mechanisms used for ensuring data consistency are subject to

To be able to recover corrupted data, a redundant copy of the data is needed. Additionally, an adaptive application can register for receiving information about

The actual mechanisms and the granularity of redundancy are subject to

**[RS\_CM\_00223]** The Communication Management shall protect the transmission of events using E2E protocol. The E2E Protection has to be executed behind the event

27 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

run isolated from each other.

*Dependencies:* - *Use Case:* -

-

<span id="page-26-0"></span>**4.3.2.5 Functional Cluster: Persistency (PER)**

*(Upstream Requirements: [\[RS\\_Main\\_00011\]](#page-35-2), [\[RS\\_SAF\\_10039\]](#page-16-0))*

*(Upstream Requirements: [\[RS\\_Main\\_00011\]](#page-35-2), [\[RS\\_SAF\\_10040\]](#page-16-1))*

**Additional Information:**

*Description:* Persistency shall be able to recover data that was corrupted.

<span id="page-26-1"></span>**4.3.2.6 Functional Cluster: Communication Management (CM)**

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

28 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

perform an appropriate error handling. The access to the event data is identical

The provided E2E information shall be, for each event in the queue: E2E status, E2E state, and the sample. Note that in case applications are triggered, there may be a need of an application-level detection of timeouts. This is because in case of delay or loss, the event will not arrive and E2E check will not

communication, regardless of the bus used.

*[\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_SAF\\_10039\]](#page-16-0))*

[\[9\]](#page-37-9)

of the received event to the application.

a safe state.

be performed.

*[\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_SAF\\_10039\]](#page-16-0), [\[RS\\_SAF\\_10014\]](#page-13-0))*

received event to the application.

*Dependencies:* -

*Dependencies:* -

ods using E2E protocol.

*[\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_SAF\\_10039\]](#page-16-0))*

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

29 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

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

*[\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_SAF\\_10039\]](#page-16-0), [\[RS\\_SAF\\_10014\]](#page-13-0))*

non-safety-related data.

*[\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_SAF\\_10039\]](#page-16-0), [\[RS\\_SAF\\_10014\]](#page-13-0))*

related error reaction.

deadline.

-

[\[9\]](#page-37-9)

*Dependencies:* -

*Dependencies:* -

response deadline.

*Dependencies:* -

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

<span id="page-29-0"></span>**4.3.2.7 Functional Cluster: Update and Configuration Management (UCM)**

**[RS\_UCM\_00008]** UCM shall support a recovery mechanism in case of failed activation *(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00150\]](#page-35-5), [RS\_Main\_00503],*

*Description:* UCM shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Rationale:* A failed update shall not result in a loss of desired functionality of the AUTOSAR

*Use Case:* After a failed remote update the AUTOSAR Adaptive Platform recovers to

**[RS\_UCM\_00012]** UCM shall check the consistency of transferred Software Pack-

*(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00150\]](#page-35-5), [RS\_Main\_00503],*

5

30 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Description:* UCM shall check the consistency of the received Software Package. *Rationale:* AUTOSAR Adaptive Platform shall make sure that the Software

Package can be installed safely.

perform an appropriate error handling. The access to the response data is

Note, there may be a need of an application-level monitoring of a deadline to

invalid E2E check result and as a result it switches to a safe state.

of the method response to the application.

*[\[RS\\_Main\\_00011\]](#page-35-2), [\[RS\\_SAF\\_10027\]](#page-13-1))*

*Dependencies:* [RS\_UCM\_00021]

-

*Dependencies:* -

*Supporting Material:*

*Supporting Material:*

*[\[RS\\_SAF\\_10039\]](#page-16-0))*

*Dependencies:* -

age

*[\[RS\\_Main\\_00010\]](#page-35-1), [\[RS\\_SAF\\_10039\]](#page-16-0), [\[RS\\_SAF\\_10014\]](#page-13-0))*

stop waiting for a response.

Adaptive Platform.

the previous system state.

method response to the application.

4

Software Package, UCM shall check that provided Software Package

exited in an uncontrolled way and needs to be reverted or finished to return the

while an action was on going and UCM shall handle this by reverting or by

*Use Case:* To detect possible errors which might have occurred during creation of the

**[RS\_UCM\_00027]** UCM shall be able to safely recover from unexpected interruption. *(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00150\]](#page-35-5), [RS\_Main\_00503],*

*Description:* At startup, UCM shall be able to identify if some action was interrupted and

*Rationale:* UCM shall make sure that software should not be started up into inconsistent

*Use Case:* After unexpected reset or crash UCM shall identify that there was an interruption

**[RS\_UCM\_00030]** UCM shall be able to verify the updated software during activation *(State: DRAFT; Upstream Requirements: [\[RS\\_Main\\_00150\]](#page-35-5), [RS\_Main\_00503],*

*Description:* UCM shall require the updated software to be executed and verified before

*Rationale:* UCM shall declare activation to be successful only after it detects that Execution

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

31 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

declaring that SW was successfully activated.

Manager can execute the software successfully.

the Platform Health Manager.

meta-data and content match.

software into the previous state

finishing the unfinished action.

and not updatable state

*Supporting Material:*

*[\[RS\\_SAF\\_10027\]](#page-13-1))*

*Dependencies:* -

*Supporting Material:*

*[\[RS\\_SAF\\_10002\]](#page-11-3))*

*Dependencies:* -

*Supporting Material:*

-

-

-

<span id="page-31-0"></span>**4.3.3 AUTOSAR ClassicPlatform**

**level from Software Component.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10031\)](#page-15-0)*

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10001\)](#page-11-2)*

*Dependencies:* WdgIf, Wdg Drv

–

alive.

*Dependencies:* WdgIf, Wdg Drv

–

<span id="page-31-1"></span>**4.3.3.1 Basic Software: Watchdog Manager (WDGM)**

being supervised.

implemented with an ASIL C.

<span id="page-31-4"></span>**[RS\_SAF\_31102]**{DRAFT} **Watchdog Manager monitors aliveness.** d

<span id="page-31-3"></span>**[RS\_SAF\_31103]**{DRAFT} **Watchdog Manager monitors control flow.** d

components/applications and modules.

*Description:* Watchdog Manager shall monitor the control flow of safety relevant software

*Rationale:* Logical Supervision is one of the mechanisms of Watchdog Manager by which

5

32 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

it monitors safety relevant software components/applications and modules.

components/applications and modules.

*Description:* Watchdog Manager shall monitor the aliveness of safety relevant software

*Rationale:* Alive Supervision is one of the mechanisms of Watchdog Manager by which it

monitors safety relevant software components/applications and modules.

A safety critical functionality with alive supervision gets stuck at some point in time during execution. WdgM detects that the supervised application is not

<span id="page-31-2"></span>**[RS\_SAF\_31101]**{DRAFT} **Watchdog Manager inherits highest safety integrity**

*Description:* Watchdog Manager shall inherit at least the highest safety integrity level from any Software Component that is running on the platform.

> Watchdog Manager is responsible for ensuring part of the safe execution of safety relevant software components/applications, it should at least be

developed with the highest ASIL as the software component/application that is

An ASIL C, B and QM Application is running on the Classic Platform. WdgM shall supervise the ASIL C and B application, therefore WdgM shall be

4

the control flow violation.

c*[\(RS\\_SAF\\_10005,](#page-12-0) [RS\\_SAF\\_10006,](#page-12-1) [RS\\_SAF\\_10030\)](#page-14-0)*

the violation.

<span id="page-32-0"></span>**4.3.3.2 Basic Software: Operating System (OS)**

from other applications.

safety critical application.

<span id="page-32-2"></span>**[RS\_SAF\_31201]**{DRAFT} **Memory Protection of Applications** d

*Description:* The Operating System shall prevent applications from performing write accesses outside their assigned memory regions

33 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-32-1"></span>**[RS\_SAF\_31104]**{DRAFT} **Watchdog Manager monitors deadline.** d

minimum and maximum configured time limits.

*Rationale:* Deadline Supervision is one of the mechanisms of Watchdog Manager by which it monitors safety relevant functionalities.

A safety relevant functionality is developed to follow a specific control flow and is suddenly not following the intended sequence. Watchdog Manager detects

Watchdog Manager shall monitor that the duration between the checkpoints of safety relevant software components/applications and modules are within the

A safety critical application is developed to reach specific checkpoints in a defined time window and is suddenly not behaving as intended. WdgM detects

To achieve freedom from interference it is necessary to prevent applications from adversely affecting other applications. Access to private memory which is reserved for applications shall be protected against un-allowed write accesses

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from changing the memory assigned to the

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10037\)](#page-15-1)*

*Dependencies:* OSEK OS

–

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10031\)](#page-15-0)*

*Dependencies:* WdgIf, Wdg Drv

–

*AppliesTo:* CP

*Dependencies:* WdgIf, Wdg Drv

–

<span id="page-33-2"></span>**[RS\_SAF\_31202]**{DRAFT} **Timing Protection of Applications** d

shall be prevented.

26262:6-2018 D.2.4).

*Dependencies:* E2E Library, E2E Transformer, RTE, SWC

safety of E/E systems for automotive.

application.

propagate. A timing fault may be caused by

The Operating System shall not allow a timing fault in any application to

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from propagating its delay to the safety critical

• exceeding a statically/pre-runtime specified execution time budget • exceeding a statically/pre-runtime specified blocking time budget

• exceeding a statically/pre-runtime specified arrival rate *Rationale:* A timing fault in one application might trigger a chain of timing faults and this

<span id="page-33-1"></span>**[RS\_SAF\_31301]**{DRAFT} **E2E Protection with E2E Transformer and E2E Library**

Communication Service, E2E Transformer and E2E Library shall provide mechanisms for detection of errors during the exchange of information among software components, by considering all faults listed in the ISO standard (ISO

**The Result of the E2E check needs to be published to the application.** If E2E Transformer is used RTE Interfaces need to be developed according to

This requirement is created initially to fulfill the goal of AUTOSAR in supporting the development of safety-related systems by offering safety measures and mechanisms. As users may build project-specific applications, it is only

possible for AUTOSAR to provide the safe exchange of information. ISO 26262 is mentioned and to be followed, as it is the international standard for functional

the same ASIL Level as the Application and data being transformed.

Two ASIL rated applications on different control devices shall exchange information through a component (HW or SW) with a lower rated ASIL. E2E Transformer and E2E Library shall support safety mechanisms like a counter, a

checksum and a timestamp to allow the ASIL applications or the E2E Transformer and E2E Library implementations to detect and ensure that the

information has been transmitted correctly, in time and in-order.

5

34 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*AppliesTo:* CP

d

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10031\)](#page-15-0)*

<span id="page-33-0"></span>**4.3.3.3 E2E Protection**

*Dependencies:* OSEK OS

–

4

<span id="page-34-0"></span>**[RS\_SAF\_31302]**{DRAFT} **Allow integrators to configure safety mechanisms to**

safety mechanisms to detect communication faults.

of mechanisms to be deployed.

changing the Manifest.

*Dependencies:* E2E Library, E2E Transformer, RTE, SWC

Communication Service, E2E Transformer and E2E Library shall, based on individual safety concepts, allow integrators to select and configure the set of

Different communication buses and data information may have different needs

configurability (pre-deployment) such that integrators may freely select the set

A hi-level design change or new information requires a different communication

protection mechanism. An integrator can select the proper protection by

to be protected by the E2E. Therefore, it is reasonable to have the

35 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10001\)](#page-11-2)*

–

–

c*[\(RS\\_SAF\\_10014,](#page-13-0) [RS\\_SAF\\_10037\)](#page-15-1)*

**detect communication faults** d

> [\[RS\\_SAF\\_00003\]](#page-9-4) [\[RS\\_SAF\\_00004\]](#page-10-0) [\[RS\\_SAF\\_00005\]](#page-10-2) [\[RS\\_SAF\\_00006\]](#page-10-1)

> [\[RS\\_SAF\\_00003\]](#page-9-4) [\[RS\\_SAF\\_00004\]](#page-10-0)

[\[RS\\_SAF\\_00003\]](#page-9-4) [\[RS\\_SAF\\_00004\]](#page-10-0)

[\[RS\\_SAF\\_00003\]](#page-9-4) [\[RS\\_SAF\\_00004\]](#page-10-0)

[\[RS\\_SAF\\_10008\]](#page-12-2) [\[RS\\_SAF\\_10028\]](#page-14-1) [\[RS\\_SAF\\_10030\]](#page-14-0) [\[RS\\_SAF\\_10031\]](#page-15-0)

[\[RS\\_SAF\\_10008\]](#page-12-2) [\[RS\\_SAF\\_10027\]](#page-13-1) [\[RS\\_SAF\\_10028\]](#page-14-1) [\[RS\\_SAF\\_10037\]](#page-15-1)

[\[RS\\_SAF\\_10037\]](#page-15-1) [\[RS\\_SAF\\_10038\]](#page-15-2)

[\[RS\\_SAF\\_10037\]](#page-15-1) [\[RS\\_SAF\\_10039\]](#page-16-0) [\[RS\\_SAF\\_10041\]](#page-17-1) [\[RS\\_SAF\\_10042\]](#page-17-2)

[\[RS\\_SAF\\_31101\]](#page-31-2) [\[RS\\_SAF\\_31302\]](#page-34-0)

[\[RS\\_SAF\\_00007\]](#page-11-1)

[\[RS\\_SAF\\_00003\]](#page-9-4)

[\[RS\\_SAF\\_10039\]](#page-16-0)

[\[RS\\_SAF\\_10039\]](#page-16-0)

[\[RS\\_SAF\\_31103\]](#page-31-3)

[\[RS\\_SAF\\_31103\]](#page-31-3)

[\[RS\\_SAF\\_31301\]](#page-33-1)

[\[RS\\_SAF\\_31103\]](#page-31-3)

The following table references the requirements specified in [\[1\]](#page-37-1) and links to the fulfill-

<span id="page-35-0"></span>**5 Requirements Tracing**

<span id="page-35-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

**Requirement Description Satisfied by**

deployment and reallocation of AUTOSAR Application Software

**[RS\_SAF\_00005]** Detection of Data Corruption [\[RS\\_SAF\\_10041\]](#page-17-1) **[RS\_SAF\_00006]** Safe Storage [\[RS\\_SAF\\_10040\]](#page-16-1) **[RS\_SAF\_00007]** Recovery upon failure [\[RS\\_SAF\\_10027\]](#page-13-1)

> to support safe initialization of software components.

to support safe shutdown and termination of applications, software components, basic software modules

to support safe transition of states in a basic software module, software component, application or service life

to support safe communication for basic software module, software component, application or services.

to support safe program execution.

5

36 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

**[RS\_SAF\_10001]** AUTOSAR shall provide mechanisms

**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms

**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms

cycle.

**[RS\_SAF\_10014]** AUTOSAR shall provide an interface

**[RS\_SAF\_10030]** AUTOSAR shall provide mechanisms

and services.

<span id="page-35-1"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_SAF\\_00001\]](#page-9-2) [\[RS\\_SAF\\_00002\]](#page-9-3)

<span id="page-35-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_SAF\\_00001\]](#page-9-2) [\[RS\\_SAF\\_00002\]](#page-9-3)

<span id="page-35-3"></span>**[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_SAF\\_00001\]](#page-9-2) [\[RS\\_SAF\\_00002\]](#page-9-3)

<span id="page-35-4"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_SAF\\_00001\]](#page-9-2) [\[RS\\_SAF\\_00002\]](#page-9-3)

**[RS\_SAF\_00001]** Safe Execution [\[RS\\_SAF\\_10001\]](#page-11-2) [\[RS\\_SAF\\_10005\]](#page-12-0)

**[RS\_SAF\_00002]** Safe Configuration [\[RS\\_SAF\\_10001\]](#page-11-2) [\[RS\\_SAF\\_10002\]](#page-11-3)

**[RS\_SAF\_00003]** Safe Update or Safe Upgrade [\[RS\\_SAF\\_10002\]](#page-11-3) [\[RS\\_SAF\\_10005\]](#page-12-0)

**[RS\_SAF\_00004]** Safe Exchange of Information [\[RS\\_SAF\\_10008\]](#page-12-2) [\[RS\\_SAF\\_10014\]](#page-13-0)

ment of these.

[\[RS\\_SAF\\_31102\]](#page-31-4) [\[RS\\_SAF\\_31104\]](#page-32-1)

[\[RS\\_SAF\\_31201\]](#page-32-2) [\[RS\\_SAF\\_31301\]](#page-33-1)

[\[RS\\_SAF\\_31202\]](#page-33-2)

4

**Table 5.1: RequirementsTracing**

37 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

**Requirement Description Satisfied by**

to detect program execution time

to prevent unintended alteration of

**[RS\_SAF\_10031]** AUTOSAR shall provide mechanisms

violation

**[RS\_SAF\_10037]** AUTOSAR shall provide mechanisms

data.

<span id="page-37-0"></span>**6 References**

<span id="page-37-1"></span>[1] Main Requirements

AUTOSAR\_FO\_RS\_Main

<span id="page-37-3"></span>[3] Layered Software Architecture

<span id="page-37-5"></span>[5] Explanation of Safety Overview

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_E2E

<https://www.iso.org>

<span id="page-37-9"></span>[9] Requirements on E2E

<span id="page-37-8"></span>[8] Glossary

<span id="page-37-7"></span>[7] Standardization Template

<span id="page-37-2"></span>[2] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_FO\_EXP\_SafetyOverview

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-37-4"></span>[4] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-37-6"></span>[6] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

38 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-38-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R22-11**

<span id="page-38-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-38-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-38-4"></span>**A.1.3 Deleted Requirements in R22-11**

**AUTOSAR Release R23-11**

<span id="page-38-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-38-7"></span>**A.2.2 Changed Requirements in R23-11**

[10042\]](#page-17-2)

21704]

none

<span id="page-38-1"></span>**A.1 Traceable item history of this document according to**

[\[RS\\_SAF\\_00007\]](#page-11-1) [\[RS\\_SAF\\_10039\]](#page-16-0) [\[RS\\_SAF\\_10040\]](#page-16-1) [\[RS\\_SAF\\_10041\]](#page-17-1) [\[RS\\_SAF\\_-](#page-17-2)

[\[RS\\_SAF\\_10001\]](#page-11-2) [\[RS\\_SAF\\_10002\]](#page-11-3) [\[RS\\_SAF\\_10005\]](#page-12-0) [\[RS\\_SAF\\_10006\]](#page-12-1) [\[RS\\_SAF\\_-](#page-12-2) [10008\]](#page-12-2) [\[RS\\_SAF\\_10014\]](#page-13-0) [\[RS\\_SAF\\_10027\]](#page-13-1) [\[RS\\_SAF\\_10028\]](#page-14-1) [\[RS\\_SAF\\_10030\]](#page-14-0) [\[RS\\_-](#page-15-0) [SAF\\_10031\]](#page-15-0) [\[RS\\_SAF\\_10037\]](#page-15-1) [\[RS\\_SAF\\_10038\]](#page-15-2) [RS\_SAF\_21401] [\[RS\\_SAF\\_31202\]](#page-33-2)

[RS\_SAF\_21101] [RS\_SAF\_21102] [RS\_SAF\_21103] [RS\_SAF\_21104] [RS\_SAF\_- 21105] [RS\_SAF\_21106] [RS\_SAF\_21107] [RS\_SAF\_21201] [RS\_SAF\_21202] [RS\_- SAF\_21301] [RS\_SAF\_21302] [RS\_SAF\_21501] [RS\_SAF\_21502] [RS\_SAF\_21601] [RS\_SAF\_21602] [RS\_SAF\_21701] [RS\_SAF\_21702] [RS\_SAF\_21703] [RS\_SAF\_-

<span id="page-38-5"></span>**A.2 Traceable item history of this document according to**

[\[RS\\_SAF\\_00005\]](#page-10-2) [\[RS\\_SAF\\_00006\]](#page-10-1) [\[RS\\_SAF\\_00007\]](#page-11-1) [\[RS\\_SAF\\_10001\]](#page-11-2) [\[RS\\_SAF\\_-](#page-12-0) [10005\]](#page-12-0) [\[RS\\_SAF\\_10006\]](#page-12-1) [\[RS\\_SAF\\_10008\]](#page-12-2) [\[RS\\_SAF\\_10014\]](#page-13-0) [\[RS\\_SAF\\_10027\]](#page-13-1) [\[RS\\_-](#page-14-1) [SAF\\_10028\]](#page-14-1) [\[RS\\_SAF\\_10030\]](#page-14-0) [\[RS\\_SAF\\_10031\]](#page-15-0) [\[RS\\_SAF\\_10039\]](#page-16-0) [\[RS\\_SAF\\_10041\]](#page-17-1)

39 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety

<span id="page-39-0"></span>**A.2.3 Deleted Requirements in R23-11**

[RS\_SAF\_21401] [RS\_SAF\_21402] [RS\_SAF\_21403]

40 of 40 Document ID 986: AUTOSAR\_FO\_RS\_Safety