Safety Requirements for

**Document Change History**

chapter

structure

• Initial release

UCM

1 of 30 Document ID 986: AUTOSAR\_RS\_Safety

OS, CP E2E

AUTOSAR Adaptive Platform

and AUTOSAR Classic Platform

• add classic platform requirements

• add requirements for CP WDG, CP

• rework top level safety requirements

• update PHM, EM, SM requirements

requirements to be AUTOSAR

• Functional safety requirements for the AUTOSAR Adaptive Platform • Technical safety requirements for PHM, EM, SM, OS, PER, CM and

• add TLSR RS\_SAF\_00006

Platform and Foundation

• update functional safety

**Document Title**

2021-11-25 R21-11

2020-11-30 R20-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R21-11

**Document Identification No** 986

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 30 Document ID 986: AUTOSAR\_RS\_Safety

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 How to Read This Document](#page-3-1) 4

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-6-1) 7

[4.1 Top Level Safety Requirements and Safety Goals](#page-6-2) . . . . . . . . . . . . 7 [4.2 Functional Safety Requirements](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . 9 [4.3 Technical Safety Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.1 AUTOSAR AdaptivePlatform](#page-13-1) . . . . . . . . . . . . . . . . . . 14 [4.3.1.1 Functional Cluster: Platform Health Management](#page-13-2)

[\(PHM\)](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[agement \(UCM\)](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22

[4.3.1.2 Functional Cluster: Execution Management \(EM\)](#page-16-0) . . 17 [4.3.1.3 Functional Cluster: State Management \(SM\)](#page-17-0) . . . . 18 [4.3.1.4 Operating System \(OS\)](#page-17-1) . . . . . . . . . . . . . . . . 18 [4.3.1.5 Functional Cluster: Persistency \(PER\)](#page-19-0) . . . . . . . . 20 [4.3.1.6 Functional Cluster: Communication Management \(CM\)](#page-20-0) 21

[4.3.1.7 Functional Cluster: Update and Configuration Man-](#page-21-0)

[4.3.2 AUTOSAR ClassicPlatform](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [4.3.2.1 Basic Software: Watchdog Manager \(WDGM\)](#page-23-1) . . . . 24 [4.3.2.2 Basic Software: Operating System \(OS\)](#page-24-0) . . . . . . . 25 [4.3.2.3 E2E Protection](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26

[5 Requirements Tracing](#page-27-0) 28

[6 References](#page-29-0) 30

3 of 30 Document ID 986: AUTOSAR\_RS\_Safety

[2.1 Document Conventions](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.2 Conventions used](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.1 Requirement Identifier Coding](#page-4-1) . . . . . . . . . . . . . . . . . 5

**Table of Contents**

This document specifies safety requirements on the AUTOSAR Platform, the AUTOSAR Adaptive Platform in particular. This document elaborates the high level safety requirements written in RS\_Main. It makes use of the intended functionality described in EXP\_PlatformDesign document. The functional safety requirements are derived from the safety goals and hazards mentioned in EXP\_SafetyOverview. Technical safety requirements towards the AUTOSAR functional cluster and safety relevant

The AUTOSAR consortium, especially the AUTOSAR Adaptive Platform Working Groups are only providing an architecture definition, descriptions of the functional blocks and a *proof of concept* implementation, it is not possible to add an ASIL rat-

This document contains functional safety requirements which are generic and do not mention specific solutions/components of AUTOSAR. The technical safety requirements are then derived from functional safety requirements, which mention the specific responsibilities of AUTOSAR components. Each requirement has its unique identifier

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

4 of 30 Document ID 986: AUTOSAR\_RS\_Safety

applications are derived from the functional safety requirements.

ing to any requirement in this scope as described in ISO26262[\[1\]](#page-29-1).

starting with the prefix "RS\_SAF\_" (for "Safety Requirement").

The AUTOSAR Classic Platform is not in scope.

<span id="page-3-1"></span>**2 How to Read This Document**

<span id="page-3-2"></span>**2.1 Document Conventions**

([\[2\]](#page-29-2)).

Traceability ([\[2\]](#page-29-2)).

<span id="page-3-0"></span>**1 Scope of Document**

**No ASIL Ratings**

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

The unique identifier for safety requirements shall consist of

<span id="page-4-1"></span>**2.2.1 Requirement Identifier Coding**

• a document identifier

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

5 of 30 Document ID 986: AUTOSAR\_RS\_Safety

<span id="page-4-0"></span>**2.2 Conventions used**

force of these words.

the specification.

different course.

this label.

provides.)

document are to be interpreted as follows.

• an identifier to distinguish functional safety requirements and technical safety

• an identifier to identify a target component (either a Functional Cluster in the AUTOSAR Adaptive Platform or a Basic Software Component in the AUTOSAR

The coding pattern used in this requirements specification is RS\_SAF\_<Z><YY><XX>,

**0** safety goal or top level safety requirement functional safety requirement, where

**1** functional safety requirement for the AUTOSAR Adaptive Platform, where

**2** technical safety requirement for the AUTOSAR Adaptive Platform, where

**YY** is a double digit number, describing whether the requirement addresses

**Z** is a single digit number, describing whether the requirement is a

**11** Platform Health Management (PHM)

**16** Communication Management (CM)

**17** Update and Configuration Management (UCM)

**3-9** reserved for future use, e.g. technical safety requirement for the AUTOSAR

6 of 30 Document ID 986: AUTOSAR\_RS\_Safety

**12** Execution Management (EM)

**13** State Management (SM)

**14** Operating System (OS)

**15** Persistency (PER)

**XX** is a double digit number

requirements

where

Classic Platform)

• a requirement number

**YY** *is reserved*

**YY** *is reserved*

**XX** is a double digit number

**XX** is a double digit number

**00** *reserved*

and

Classic Platform

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[3\]](#page-29-3).

S2S Signal to Service SG Safety Goal

<span id="page-6-1"></span>**4 Requirements Specification**

<span id="page-6-3"></span>**[RS\_SAF\_00001]**{DRAFT} **Safe Execution** d

processing.

ISO26262 [\[1\]](#page-29-1)

<span id="page-6-4"></span>**[RS\_SAF\_00002]**{DRAFT} **Safe Configuration** d

functional safety requirements.

*AppliesTo:* FO

*Supporting Material:*

PHM Platform Health Management EM Execution Management SM State Management OS Operating System PER Persistency

CM Communication Management

UCM Update and Configuration Management

<span id="page-6-2"></span>**4.1 Top Level Safety Requirements and Safety Goals**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to RS\_Safety that

**Table 3.1: Acronyms and Abbreviations**

This chapter contains top level safety requirements (safety goals) for AUTOSAR in [4.1.](#page-6-2) Functional safety requirements in [4.2](#page-8-0) are derived from these safety goals. The sub-chapter [4.3](#page-13-0) contains technical safety requirements which are derived from the

*Description:* AUTOSAR shall provide supporting mechanisms to monitor the control flow and

7 of 30 Document ID 986: AUTOSAR\_RS\_Safety

*Rationale:* To ensure freedom from interference with respect to timing [\[1\]](#page-29-1) and data

c*[\(RS\\_Main\\_00010,](#page-27-1) [RS\\_Main\\_00011,](#page-27-2) [RS\\_Main\\_00012,](#page-27-3) [RS\\_Main\\_00030\)](#page-27-4)*

manage the execution order of multiple applications with mixed safety criticality.

*Description:* AUTOSAR shall provide mechanisms to support correct configuration during

*Description:* AUTOSAR shall provide mechanisms to support correct update and upgrade of

c*[\(RS\\_Main\\_00010,](#page-27-1) [RS\\_Main\\_00011,](#page-27-2) [RS\\_Main\\_00012,](#page-27-3) [RS\\_Main\\_00030,](#page-27-4) [RS\\_Main\\_-](#page-27-5)*

*Description:* AUTOSAR shall provide mechanisms to support safe exchange (transmission and reception) of information between safety critical applications.

c*[\(RS\\_Main\\_00010,](#page-27-1) [RS\\_Main\\_00011,](#page-27-2) [RS\\_Main\\_00012,](#page-27-3) [RS\\_Main\\_00030\)](#page-27-4)*

*Description:* AUTOSAR shall provide mechanisms to detect faults and failures while

5

8 of 30 Document ID 986: AUTOSAR\_RS\_Safety

In a vehicle several ECUs with several software components are interrelating

processing data, communicating with other systems or system elements.

with each other to fulfill a goal or functionality. AUTOSAR provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with elements outside of the

multiple platform and non-platform applications with mixed criticality.

AUTOSAR supports updatability during the life cycle of the machine and therefore the platform is responsible to ensure that these updates are

configuration consistent through out the whole driving cycle of the vehicle.

*Rationale:* AUTOSAR needs to provide measures and mechanisms to keep the

c*[\(RS\\_Main\\_00010,](#page-27-1) [RS\\_Main\\_00011,](#page-27-2) [RS\\_Main\\_00012,](#page-27-3) [RS\\_Main\\_00030\)](#page-27-4)*

<span id="page-7-0"></span>**[RS\_SAF\_00003]**{DRAFT} **Safe Update or Safe Upgrade** d

performed correctly and safe.

<span id="page-7-1"></span>**[RS\_SAF\_00004]**{DRAFT} **Safe Exchange of Information** d

vehicle is also in scope.

<span id="page-7-2"></span>**[RS\_SAF\_00005]**{DRAFT} **Detection of Data Corruption** d

ISO 26262 [\[1\]](#page-29-1)

the entire driving cycle of the vehicle.

ISO 26262 [\[1\]](#page-29-1)

ISO 26262 [\[1\]](#page-29-1)

*AppliesTo:* FO

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*[00150\)](#page-27-5)*

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO

*AppliesTo:* FO

4

*Description:* AUTOSAR shall provide mechanisms to support safe storage for applications.

<span id="page-8-2"></span>**[RS\_SAF\_10001]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe**

*Description:* AUTOSAR shall provide mechanisms to support safe initialization of software

<span id="page-8-1"></span>**[RS\_SAF\_10002]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe verification mechanisms of platform basic software modules, functionalclusters, software components, applications, services and their respective con-**

9 of 30 Document ID 986: AUTOSAR\_RS\_Safety

Safe initialization of the underlying hardware and the AUTOSAR Adaptive Platform functional cluster and services and the application software is required

configuration is a potential source of failure.

ISO 26262 [\[1\]](#page-29-1)

<span id="page-8-3"></span>**[RS\_SAF\_00006]**{DRAFT} **Safe Storage** d

altered.

ISO 26262 [\[1\]](#page-29-1)

<span id="page-8-0"></span>**4.2 Functional Safety Requirements**

components.

to ensure intended functionality.

**initialization of software components.** d

Mechanisms to detect faults and failures are required to achieve higher safety ratings and increase product quality. A list of potential failures is described in EXP\_SafetyOverview [\[4\]](#page-29-4) and ISO 26262 [\[1\]](#page-29-1). Incorrect specification or

Many applications need to store and retrieve data from persistent or volatile memory. If the Application is safety critical, data elements need to be identified correctly and the data itself shall be checked to ensure that it has not been

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**figuration data.** d

*Use Case:* SUC-02 *AppliesTo:* FO *Dependencies:* –

–

c*[\(RS\\_SAF\\_00001,](#page-6-3) [RS\\_SAF\\_00002\)](#page-6-4)*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00010\)](#page-27-1)*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00010\)](#page-27-1)*

AUTOSAR shall provide mechanisms to support safe verification mechanisms of platform basic software modules, functional-clusters, software components,

Due to the random hardware failures in the memory unit the data integrity is required to be verified to ensure no loss of data has occurred over time during

operation, stand-by or powered off and has not been tampered with.

applications, services and their respective configuration data.

<span id="page-9-1"></span>**[RS\_SAF\_10005]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe shutdown and termination of applications, software components, basic software**

*Description:* AUTOSAR shall provide mechanisms to support safe shutdown and termination

<span id="page-9-0"></span>**[RS\_SAF\_10006]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe transition of states in a basic software module, software component, application**

*Description:* AUTOSAR shall provide mechanisms to support safe transition of states in a

*Rationale:* AUTOSAR Adaptive Platform is responsible for managing and monitoring the

5

10 of 30 Document ID 986: AUTOSAR\_RS\_Safety

internal states of the application.

basic software module, software component, application or service life cycle.

of applications, software components, basic software modules and services.

Before termination of applications and services and/or shut-down of the AUTOSAR Adaptive Platform or the whole ECU, the dependent applications have to be terminated properly in the right order to prevent conflicts or failures or unexpected behavior. Ensure safe degradation, fault evacuation and fault

Note: Not with respect to cybersecurity.

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* SUC-02, SUC-06

–

c*[\(RS\\_SAF\\_00002,](#page-6-4) [RS\\_SAF\\_00003\)](#page-7-0)*

containment.

*Use Case:* [SUC-01], [SUC-06]

–

c*[\(RS\\_SAF\\_00001,](#page-6-3) [RS\\_SAF\\_00003\)](#page-7-0)*

*Use Case:* [SUC-01], [SUC-06]

*AppliesTo:* FO *Dependencies:* –

**modules and services.** d

*AppliesTo:* FO *Dependencies:* –

**or service life cycle.** d

*AppliesTo:* FO *Dependencies:* –

4

<span id="page-10-0"></span>**[RS\_SAF\_10008]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software mod-**

required and properly managed and authorized resource.

<span id="page-10-1"></span>**[RS\_SAF\_10014]**{DRAFT} **AUTOSAR shall provide an interface to support safe communication for basic software module, software component, application or**

*Description:* AUTOSAR shall provide an interface to support safe communication for basic software module, software component, application or services.

elements outside of the vehicle is also in scope.

In a vehicle several ECUs with several software components are interrelating with each other to fulfill a goal or functionality. AUTOSAR Adaptive Platform

provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with

11 of 30 Document ID 986: AUTOSAR\_RS\_Safety

bandwidth, peripherals (like ADC, DAC, Timer) . . .

AUTOSAR shall provide mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software

The functional clusters, applications and services of the AUTOSAR Adaptive Platform shall be ensured with adequate resources and availability to that resource in the expected time with sufficient freedom from interference. No unexpected or unhandled exception shall prevent access or delay access to a

Resources are - among other - CPU, runtime, memory consumption, net

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**services.** d

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_SAF\\_00004\)](#page-7-1)*

*Use Case:* [SUC-01]

–

c*[\(RS\\_SAF\\_00001,](#page-6-3) [RS\\_SAF\\_00002,](#page-6-4) [RS\\_SAF\\_00004\)](#page-7-1)*

*Use Case:* [SUC-03], [SUC-04], [SUC-05]

–

*AppliesTo:* FO *Dependencies:* –

c*()*

–

**ules and software components.** d

components.

<span id="page-11-2"></span>**[RS\_SAF\_10027]**{DRAFT} **AUTOSAR shall provide mechanisms to prevent the**

*Rationale:* AUTOSAR Adaptive Platform should provide mechanisms to switch back to the

<span id="page-11-1"></span>**[RS\_SAF\_10028]**{DRAFT} **AUTOSAR shall provide mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules**

*Rationale:* Dependable scheduling is required to ensure the proper time-allocation for all the available functional-clusters, applications and services.

<span id="page-11-0"></span>**[RS\_SAF\_10030]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe**

12 of 30 Document ID 986: AUTOSAR\_RS\_Safety

The AUTOSAR Adaptive Platform shall offer flow monitoring mechanisms to detect and ensure that the intended program flow of functional-clusters and services as well as for user-applications and user-services is not violated.

*Description:* AUTOSAR shall provide mechanisms to support safe program execution.

AUTOSAR shall provide mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software components.

*Description:* AUTOSAR shall provide mechanisms to prevent the loss of a valid

**loss of a valid configuration.** d

*Use Case:* [SUC-02], [SUC-06]

–

**and software components.** d

*Use Case:* [SUC-01]

–

c*[\(RS\\_SAF\\_00001,](#page-6-3) [RS\\_SAF\\_00002\)](#page-6-4)*

–

*AppliesTo:* FO *Dependencies:* –

**program execution.** d

*Use Case:* [SUC-01]

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_SAF\\_00002\)](#page-6-4)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

configuration.

latest working configuration

<span id="page-12-0"></span>**[RS\_SAF\_10031]**{DRAFT} **AUTOSAR shall provide mechanisms to detect pro-**

*Description:* AUTOSAR shall provide mechanisms to detect program execution time violation

<span id="page-12-1"></span>**[RS\_SAF\_10037]**{DRAFT} **AUTOSAR shall provide mechanisms to prevent unin-**

*Description:* AUTOSAR shall provide mechanisms to prevent unintended alteration of data.

<span id="page-12-2"></span>**[RS\_SAF\_10038]**{DRAFT} **AUTOSAR shall provide mechanisms to support that the safety relevant software is only updated/upgraded in a state that cannot**

*Rationale:* The update of safety critical application should be done when the car is stationary and at a safe location e.g. a parking garage.

5

13 of 30 Document ID 986: AUTOSAR\_RS\_Safety

AUTOSAR shall provide mechanisms to support that the safety relevant software is only updated/upgraded in a state that cannot cause a hazardous

Due to the random hardware failures in the memory unit the data integrity is required to be verified to ensure no alteration to data has occurred over time during operation, stand-by or powered off and has not been tampered with. To achieve freedom from interference, the access to data needs to be managed

*Rationale:* All the timing constraints of the functional-clusters, applications and services

need to be supervised and monitored.

Note: Not with respect to cybersecurity.

c*[\(RS\\_SAF\\_00001\)](#page-6-3)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_SAF\\_00001\)](#page-6-3)*

**tended alteration of data.** d

*Use Case:* [SUC-06]

–

**cause a hazardous situation.** d

*Use Case:* [SUC-02]

*AppliesTo:* FO

situation.

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

**gram execution time violation** d

*Use Case:* [SUC-01], [AP-UC-06]

–

and protected.

c*[\(RS\\_SAF\\_00002,](#page-6-4) [RS\\_SAF\\_00003,](#page-7-0) [RS\\_SAF\\_00004\)](#page-7-1)*

4

<span id="page-13-3"></span>**[RS\_SAF\_21101]**{DRAFT} **Platform Health Management shall be implemented at least according the highest safety integrity level from any process that is sup-**

<span id="page-13-4"></span>**[RS\_SAF\_21102]**{DRAFT} **If supervision of State Management fails then Platform**

*Description:* If supervision of State Management fails then Platform Health Management

*Use Case:* SM is managing a safety critical application. Supervision of SM fails and is detected by PHM. PHM shall trigger a watchdog reset. 5

14 of 30 Document ID 986: AUTOSAR\_RS\_Safety

highest safety integrity level from any process that is supported on the platform.

Platform Health Management is responsible for ensuring part of the safe execution of safety relevant processes/applications, it should at least be developed with the highest ASIL as the process/application that is being

An ASIL C, B and QM Application is running on the adaptive Platform. PHM shall supervise the ASIL C and B application, therefore PHM shall be

Since State Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the

watchdog) shall trigger a reset which is the only reasonable option

*Description:* Platform Health Management shall be implemented at least according the

*Dependencies:* –

c*[\(RS\\_SAF\\_00003\)](#page-7-0)*

–

<span id="page-13-1"></span>**4.3.1 AUTOSAR AdaptivePlatform**

**ported on the platform.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*AppliesTo:* AP *Dependencies:* PHM

<span id="page-13-0"></span>**4.3 Technical Safety Requirements**

executed.

–

implemented with an ASIL C

c*[\(RS\\_SAF\\_10002,](#page-8-1) [RS\\_SAF\\_10030,](#page-11-0) [RS\\_SAF\\_10031\)](#page-12-0)*

**Health Management shall trigger a watchdog reset.** d

shall trigger a watchdog reset.

<span id="page-13-2"></span>**4.3.1.1 Functional Cluster: Platform Health Management (PHM)**

*Supporting Material:*

4

<span id="page-14-0"></span>**[RS\_SAF\_21103]**{DRAFT} **If supervision of Execution Management fails then**

*Use Case:* EM is managing safety critical applications and supervision of EM fails and is detected by PHM. PHM shall trigger a watchdog reset.

<span id="page-14-2"></span>**[RS\_SAF\_21104]**{DRAFT} **Platform Health Management shall monitor the alive-**

*Description:* Platform Health Management shall monitor the execution frequency of safety

*Rationale:* Alive Supervision is one of the mechanisms of Platform Health Management by which it monitors safety relevant processes/applications. *Use Case:* A safety critical application with alive supervision get stuck at some point in

<span id="page-14-1"></span>**[RS\_SAF\_21105]**{DRAFT} **Platform Health Management shall monitor the control**

15 of 30 Document ID 986: AUTOSAR\_RS\_Safety

time during execution. PHM detects that the supervised application is not alive.

Since Execution Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable option

*AppliesTo:* AP

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* AP

*AppliesTo:* AP *Dependencies:* PHM

c*[\(RS\\_SAF\\_10031\)](#page-12-0)*

*Supporting Material:*

*Dependencies:* PHM, EM

–

–

*Dependencies:* PHM, SM

–

c*[\(RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_10030,](#page-11-0) [RS\\_SAF\\_10005\)](#page-9-1)*

c*[\(RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_10030,](#page-11-0) [RS\\_SAF\\_10005\)](#page-9-1)*

**ness of safety relevant applications and services.** d

**flow of safety relevant applications and services.** d

relevant applications and services.

**Platform Health Management shall trigger a watchdog reset.** d

*Description:* If supervision of Execution Management fails then Platform Health Management shall trigger a watchdog reset.

*Description:* Platform Health Management shall monitor the control flow of safety relevant

*Rationale:* Logical Supervision is one of the mechanisms of Platform Health Management by which it monitors safety relevant processes/applications. *Use Case:* A safety critical application is developed to follow a specific control flow and is

<span id="page-15-1"></span>**[RS\_SAF\_21106]**{DRAFT} **Platform Health Management shall monitor that the duration between the checkpoints of safety relevant applications and services**

<span id="page-15-0"></span>**[RS\_SAF\_21107]**{DRAFT} **Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other than Execution Management and State Management fails.** d

than Execution Management and State Management fails. *Rationale:* Since the recovery actions are coordinated in SM, the failures shall be reported

5

16 of 30 Document ID 986: AUTOSAR\_RS\_Safety

*Use Case:* PHM supervises a safety critical application. This application fails. PHM

to SM except if SM or EM themselves fail.

detects the issue and reports to SM.

Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other

*Rationale:* Deadline Supervision is one of the mechanisms of Platform Health

suddenly not behaving as intended. PHM detects the control flow violation.

Platform Health Management shall monitor that the duration between the checkpoints of safety relevant applications and services are within the

Management by which it monitors safety relevant processes/applications.

A safety critical application is developed to reach specific checkpoints in a defined time window and is suddenly not behaving as intended. PHM detects

applications and services.

c*[\(RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_10030\)](#page-11-0)*

configured time limits.

the violation.

–

*AppliesTo:* AP *Dependencies:* PHM

–

**are within the configured time limits.** d

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*AppliesTo:* AP

*AppliesTo:* AP *Dependencies:* PHM

c*[\(RS\\_SAF\\_10031\)](#page-12-0)*

4

<span id="page-16-1"></span>**[RS\_SAF\_21201]**{DRAFT} **Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported**

*Description:* Execution Management shall be implemented at least according the highest

safety integrity level from any process that is supported on the platform.

execute the ASIL C, B and the QM application, therefore EM shall be

<span id="page-16-2"></span>**[RS\_SAF\_21202]**{DRAFT} **Execution Management shall support fully deterministic execution (time determinism and data determinism) so that higher ASIL levels**

Execution Management shall support fully deterministic execution (time

is restricted use of interrupts to achieve determinism, which is highly

*Use Case:* Two instances of the same application of the same ASIL can be executed for

17 of 30 Document ID 986: AUTOSAR\_RS\_Safety

determinism and data determinism) so that higher ASIL levels can be achieved

According to ISO 26262-6 Table 3 one principle of software architectural design

decomposition to reach the higher ASIL level (with some additional measure)

EM manages process instantiation and termination of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by EM in the system

An ASIL C, B and QM Application is running on the adaptive Platform. EM shall

*Dependencies:* PHM, SM

–

c*[\(RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006\)](#page-9-0)*

<span id="page-16-0"></span>**4.3.1.2 Functional Cluster: Execution Management (EM)**

implemented with an ASIL C.

**can be achieved even when using parallel processing.** d

even when using parallel processing.

recommended to achieve ASIL D.

*Supporting Material:*

**on the platform.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* AP *Dependencies:* EM

–

*AppliesTo:* AP *Dependencies:* EM

c*[\(RS\\_SAF\\_10001\)](#page-8-2)*

–

c*[\(RS\\_SAF\\_10028,](#page-11-1) [RS\\_SAF\\_10030,](#page-11-0) [RS\\_SAF\\_10031,](#page-12-0) [RS\\_SAF\\_10005\)](#page-9-1)*

<span id="page-17-2"></span>**[RS\_SAF\_21301]**{DRAFT} **State Management shall be implemented at least according to the highest safety integrity level from any process that is managed by**

safety integrity level from any process that is managed by State Management.

An ASIL C, B and QM Application is running on the adaptive Platform. SM shall

SM manages state changes and recovery actions of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by SM in the system

manage the ASIL C, B and the QM application, therefore SM shall be

<span id="page-17-3"></span>**[RS\_SAF\_21302]**{DRAFT} **State Management shall coordinate recovery actions.**

application or even ECU reset) should be triggered. *Use Case:* PHM supervises a safety critical application. This application fails. PHM

<span id="page-17-4"></span>**[RS\_SAF\_21401]**{DRAFT} **The OS shall support a mechanism that prevents starvation of applications or processes on the basis of CPU usage (under the respect**

18 of 30 Document ID 986: AUTOSAR\_RS\_Safety

State Management is a central functional cluster to which Platform Health Management reports supervision failures and State Management decides which recovery action (e.g. functional group state change, notification to a safe

detects the issue and reports to SM. SM coordinates the error recovery actions.

*Description:* State Management shall be implemented at least according to the highest

<span id="page-17-0"></span>**4.3.1.3 Functional Cluster: State Management (SM)**

implemented with an ASIL C.

*Description:* State Management shall coordinate recovery actions.

**State Management.** d

*AppliesTo:* AP *Dependencies:* SM

c*[\(RS\\_SAF\\_10001\)](#page-8-2)*

–

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* AP

*Dependencies:* SM, PHM

–

c*[\(RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006\)](#page-9-0)*

<span id="page-17-1"></span>**4.3.1.4 Operating System (OS)**

**of available resources).** d

d

The OS shall support a mechanism that prevents starvation of applications or

To achieve freedom from interference it is necessary to prevent processes from being adversely affected by other processes that are consuming of excessive

ensures the defined amount of execution time for safety relevant application.

processes on the basis of CPU usage (under the respect of available

*Use Case:* A QM application and a ASIL B application are executed on the same core. OS

<span id="page-18-0"></span>**[RS\_SAF\_21402]**{DRAFT} **The OS shall support resource reservation for memory in the interval [min,max]. If max is not specified it shall be considered as**

<span id="page-18-1"></span>**[RS\_SAF\_21403]**{DRAFT} **Operating System shall ensure that only allowed**

*Description:* Operating System shall ensure that only allowed memory accesses are made.

5

19 of 30 Document ID 986: AUTOSAR\_RS\_Safety

[min,max]. If max is not specified it shall be considered as unlimited.

adversely affecting other processes, through consumption of excessive resources. To this end the OS mechanisms to configure minimum guarantees on available memory are necessary. Optionally a maximum can be configured if not specified the process can consume all memory that is not otherwise

To achieve freedom from interference it is necessary to prevent processes from

A QM application and a ASIL application are executed on the same machine. OS is ensuring all applications are only getting the defined amount of memory

To achieve freedom from interference it is necessary to prevent processes from

adversely affected other processes. Access to private memory which is reserved for a process shall be protected against un-allowed accesses from

*Description:* The OS shall support resource reservation for memory in the interval

*Description:*

*Rationale:*

*Supporting Material:*

**unlimited.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*AppliesTo:* AP *Dependencies:* OS

c*[\(RS\\_SAF\\_10008\)](#page-10-0)*

*AppliesTo:* AP *Dependencies:* OS

resources).

resources.

c*[\(RS\\_SAF\\_10008,](#page-10-0) [RS\\_SAF\\_10028,](#page-11-1) [RS\\_SAF\\_10031\)](#page-12-0)*

reserved.

allocated.

other processes.

–

**memory accesses are made.** d

–

4

<span id="page-19-1"></span>**[RS\_SAF\_21501]**{DRAFT} **Persistency shall add integrity information to the persistent data if such a mechanism does not already exist in the operating system.**

> To be able to detect data corruption (violating data integrity), integrity information such as CRC is needed to be added when storing data. If there exists an existing underlying mechanism which provides such a functionality with the required integrity, e.g. within the OS, then this takes away AUTOSARs

*Description:* Persistency shall add integrity information to the persistent data if such a mechanism does not already exist in the operating system

*Use Case:* A safety critical application requests to store data to a persistent storage.

Persistency adds data integrity information and stores the data.

<span id="page-19-2"></span>**[RS\_SAF\_21502]**{DRAFT} **Persistency shall check the integrity of persistent data**

*Description:* Persistency shall check the integrity of persistent data when reading it if this is

within the OS, then this takes away AUTOSARs responsibility.

5

20 of 30 Document ID 986: AUTOSAR\_RS\_Safety

Without an integrity check during read, a corrupted piece of data being read can be wrongly treated as correct. If there exists an existing underlying mechanism which provides such a functionality with the required integrity, e.g.

Persistency reads requested data and checks the integrity information.

**when reading it if this is not already done by the operating system.** d

not already done by the operating system.

*Use Case:* A safety critical application requests data from a persistent storage.

safety critical application.

<span id="page-19-0"></span>**4.3.1.5 Functional Cluster: Persistency (PER)**

responsibility.

–

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from changing the memory assigned to the

*Use Case:*

*Supporting Material:*

d

*Rationale:*

*Supporting Material:*

*Rationale:*

*AppliesTo:* AP *Dependencies:* PER

c*[\(RS\\_SAF\\_10037\)](#page-12-1)*

*AppliesTo:* AP *Dependencies:* OS

c*[\(RS\\_SAF\\_10008\)](#page-10-0)*

–

4

<span id="page-20-1"></span>**[RS\_SAF\_21601]**{DRAFT} **Communication Management shall provide mechanisms for detection of errors during the exchange of information among software components, by considering all faults listed in the ISO standard (ISO 26262:6-**

Communication Management shall provide mechanisms for detection of errors

This requirement is created initially to fulfill the goal of AUTOSAR in supporting the development of safety-related systems by offering safety measures and mechanisms. As users may build project-specific applications, it is only

possible for AUTOSAR to provide the safe exchange of information. ISO 26262 is mentioned and to be followed, as it is the international standard for functional

Communication Management shall support safety mechanisms like a counter, a

implementations to detect and ensure that the information has been transmitted

Communication Management shall, based on individual safety concepts, allow integrators to select and configure the set of safety mechanisms to detect

Two ASIL rated applications on different control devices shall exchange information through a component (HW or SW) with a lower rated ASIL.

checksum and a timestamp to allow the ASIL applications or the CM

<span id="page-20-2"></span>**[RS\_SAF\_21602]**{DRAFT} **Communication Management shall, based on individual safety concepts, allow integrators to select and configure the set of safety**

5

21 of 30 Document ID 986: AUTOSAR\_RS\_Safety

during the exchange of information among software components, by considering all faults listed in the ISO standard (ISO 26262:6-2018 D.2.4).

<span id="page-20-0"></span>**4.3.1.6 Functional Cluster: Communication Management (CM)**

safety of E/E systems for automotive.

correctly, in time and in-order.

*AppliesTo:* AP *Dependencies:* PER

c*[\(RS\\_SAF\\_10037\)](#page-12-1)*

**2018 D.2.4).** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*AppliesTo:* AP

*Dependencies:* CM[E2E]

–

c*[\(RS\\_SAF\\_10014,](#page-10-1) [RS\\_SAF\\_10037\)](#page-12-1)*

**mechanisms to detect communication faults.** d

communication faults.

–

*Supporting Material:*

4

freely select the set of mechanisms to be deployed.

<span id="page-21-0"></span>**4.3.1.7 Functional Cluster: Update and Configuration Management (UCM)**

ensure that it stays in a safe operating mode.

safety integrity is not ensured any more.

<span id="page-21-2"></span>**[RS\_SAF\_21701]**{DRAFT} **Update and Configuration Management (UCM) shall orchestrate the recovery to a safe operating mode in case of failed update pro-**

<span id="page-21-1"></span>**[RS\_SAF\_21702]**{DRAFT} **If a safety relevant software is updated/installed Update and Configuration Management shall verify the integrity of the updated or**

*Description:* If a safety relevant software is updated/installed Update and Configuration

5

22 of 30 Document ID 986: AUTOSAR\_RS\_Safety

Update and Configuration Management (UCM) shall orchestrate the recovery to a safe operating mode in case of failed update process of a safety relevant

A failed update of a safety relevant software can cause a hazardous situation and to avoid such a situation, Update and Configuration Management shall

A system update has been performed and the new configuration is not stable and crashes. The system shall transition to a safe operating mode because the

Management shall verify the integrity of the updated or newly installed software.

descriptor after a system update.

The AUTOSAR Platform is designed to be used in various applications. It is possible that for specific applications, a particular type of fault will not occur. Therefore, it is reasonable to have the configurability such that integrators may

A hi-level design change or new information requires a different communication

protection mechanism. An integrator can select the proper protection by changing the Manifest. Communication Management uses the changed

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP *Dependencies:* UCM

c*[\(RS\\_SAF\\_10038\)](#page-12-2)*

**newly installed software.** d

*AppliesTo:* AP

*Dependencies:* CM[E2E]

–

c*[\(RS\\_SAF\\_10014,](#page-10-1) [RS\\_SAF\\_10037\)](#page-12-1)*

**cess of a safety relevant software.** d

–

software.

4

c*[\(RS\\_SAF\\_10001,](#page-8-2) [RS\\_SAF\\_10002,](#page-8-1) [RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_-](#page-10-0)*

<span id="page-22-1"></span>**[RS\_SAF\_21703]**{DRAFT} **If the verification of the update/installation of a safety relevant software fails, Update and Configuration Management shall ensure that a transition from non-hazardous state to a potentially hazardous state is not**

<span id="page-22-0"></span>**[RS\_SAF\_21704]**{DRAFT} **Update and Configuration Management shall verify the integrity of the new configuration and ensure that a well known configura-**

consistent configuration which is considered safe.

5

23 of 30 Document ID 986: AUTOSAR\_RS\_Safety

Update and Configuration Management shall verify the integrity of the new configuration and ensure that a well known configuration can be used in case

During transmission of a new configuration errors may occur and the integrity check may fail. To allow to continue operation Update and Configuration

Management shall provide a mechanism to roll back or load another known and

If the verification of the update/installation of a safety relevant software fails, Update and Configuration Management shall ensure that a transition from non-hazardous state to a potentially hazardous state is not made unless the

The safety feature whose update failed shall be either available as it was or a retry should be made which eventually results in the updated safety feature. Unless this happens, the function group state which ensures that a hazardous

A system update is going to be performed. The update package contains several modules. Update and Configuration Management shall check that the information within the update package is extracted and stored properly.

*Rationale:* Update and Configuration Management shall ensure that the updated safety

relevant software is installed correctly.

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:* – *AppliesTo:* AP *Dependencies:* UCM

c*[\(RS\\_SAF\\_10038\)](#page-12-2)*

–

**tion can be used in case the verification fails.** d

the verification fails.

*AppliesTo:* AP *Dependencies:* UCM

*[10008,](#page-10-0) [RS\\_SAF\\_10028\)](#page-11-1)*

–

**made unless the safety feature is available.** d

safety feature is available

situation cannot occur, shall not be changed.

4

<span id="page-23-2"></span>**[RS\_SAF\_31101]**{DRAFT} **Watchdog Manager inherits highest safety integrity**

*Description:* Watchdog Manager shall inherit at least the highest safety integrity level from any Software Component that is running on the platform.

> Watchdog Manager is responsible for ensuring part of the safe execution of safety relevant software components/applications, it should at least be

developed with the highest ASIL as the software component/application that is

An ASIL C, B and QM Application is running on the Classic Platform. WdgM shall supervise the ASIL C and B application, therefore WdgM shall be

*Use Case:* – *AppliesTo:* AP *Dependencies:* UCM

c*[\(RS\\_SAF\\_10027\)](#page-11-2)*

–

<span id="page-23-0"></span>**4.3.2 AUTOSAR ClassicPlatform**

**level from Software Component.** d

<span id="page-23-1"></span>**4.3.2.1 Basic Software: Watchdog Manager (WDGM)**

being supervised.

implemented with an ASIL C.

<span id="page-23-3"></span>**[RS\_SAF\_31102]**{DRAFT} **Watchdog Manager monitors aliveness.** d

components/applications and modules.

*Description:* Watchdog Manager shall monitor the aliveness of safety relevant software

*Rationale:* Alive Supervision is one of the mechanisms of Watchdog Manager by which it

5

24 of 30 Document ID 986: AUTOSAR\_RS\_Safety

monitors safety relevant software components/applications and modules.

A safety critical functionality with alive supervision gets stuck at some point in time during execution. WdgM detects that the supervised application is not

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*AppliesTo:* CP

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10001\)](#page-8-2)*

*Dependencies:* WdgIf, Wdg Drv

–

alive.

*Dependencies:* WdgIf, Wdg Drv

4

<span id="page-24-1"></span>**[RS\_SAF\_31103]**{DRAFT} **Watchdog Manager monitors control flow.** d

components/applications and modules.

<span id="page-24-2"></span>**[RS\_SAF\_31104]**{DRAFT} **Watchdog Manager monitors deadline.** d

minimum and maximum configured time limits.

*Rationale:* Deadline Supervision is one of the mechanisms of Watchdog Manager by which it monitors safety relevant functionalities.

the control flow violation.

c*[\(RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_10030\)](#page-11-0)*

the violation.

<span id="page-24-0"></span>**4.3.2.2 Basic Software: Operating System (OS)**

<span id="page-24-3"></span>**[RS\_SAF\_31201]**{DRAFT} **Memory Protection of Applications** d

25 of 30 Document ID 986: AUTOSAR\_RS\_Safety

*Description:* Watchdog Manager shall monitor the control flow of safety relevant software

*Rationale:* Logical Supervision is one of the mechanisms of Watchdog Manager by which

it monitors safety relevant software components/applications and modules.

A safety relevant functionality is developed to follow a specific control flow and is suddenly not following the intended sequence. Watchdog Manager detects

Watchdog Manager shall monitor that the duration between the checkpoints of safety relevant software components/applications and modules are within the

A safety critical application is developed to reach specific checkpoints in a defined time window and is suddenly not behaving as intended. WdgM detects

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10031\)](#page-12-0)*

*Dependencies:* WdgIf, Wdg Drv

–

*AppliesTo:* CP

*Dependencies:* WdgIf, Wdg Drv

–

c*[\(RS\\_SAF\\_10031\)](#page-12-0)*

–

*Description:* The Operating System shall prevent applications from performing write accesses outside their assigned memory regions

from other applications.

safety critical application.

<span id="page-25-2"></span>**[RS\_SAF\_31202]**{DRAFT} **Timing Protection of Applications** d

execution time budgets

shall be prevented.

application.

*Description:* The Operating System shall prevent applications from exceeding their assigned

<span id="page-25-1"></span>**[RS\_SAF\_31301]**{DRAFT} **E2E Protection with E2E Transformer and E2E Library**

26 of 30 Document ID 986: AUTOSAR\_RS\_Safety

*Rationale:* A timing fault in one application might trigger a chain of timing faults and this

To achieve freedom from interference it is necessary to prevent applications from adversely affecting other applications. Access to private memory which is reserved for applications shall be protected against un-allowed write accesses

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from changing the memory assigned to the

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from propagating its delay to the safety critical

*Rationale:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

d

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10031\)](#page-12-0)*

<span id="page-25-0"></span>**4.3.2.3 E2E Protection**

*Dependencies:* OSEK OS

–

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10037\)](#page-12-1)*

*Dependencies:* OSEK OS

–

Communication Service, E2E Transformer and E2E Library shall provide mechanisms for detection of errors during the exchange of information among software components, by considering all faults listed in the ISO standard (ISO

**The Result of the E2E check needs to be published to the application.** If E2E Transformer is used RTE Interfaces need to be developed according to

This requirement is created initially to fulfill the goal of AUTOSAR in supporting the development of safety-related systems by offering safety measures and mechanisms. As users may build project-specific applications, it is only

possible for AUTOSAR to provide the safe exchange of information. ISO 26262 is mentioned and to be followed, as it is the international standard for functional

the same ASIL Level as the Application and data being transformed.

Two ASIL rated applications on different control devices shall exchange information through a component (HW or SW) with a lower rated ASIL. E2E Transformer and E2E Library shall support safety mechanisms like a counter, a

checksum and a timestamp to allow the ASIL applications or the E2E Transformer and E2E Library implementations to detect and ensure that the

information has been transmitted correctly, in time and in-order.

<span id="page-26-0"></span>**[RS\_SAF\_31302]**{DRAFT} **Allow integrators to configure safety mechanisms to**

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

27 of 30 Document ID 986: AUTOSAR\_RS\_Safety

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10001\)](#page-8-2)*

–

*AppliesTo:* CP

–

c*[\(RS\\_SAF\\_10014,](#page-10-1) [RS\\_SAF\\_10037\)](#page-12-1)*

**detect communication faults** d

26262:6-2018 D.2.4).

*Dependencies:* E2E Library, E2E Transformer, RTE, SWC

safety of E/E systems for automotive.

The following table references the requirements specified in [\[5\]](#page-29-5) and links to the fulfill-

<span id="page-27-1"></span>**Feature Description Satisfied by [RS\_Main\_00010]** Safety Mechanisms [\[RS\\_SAF\\_00001\]](#page-6-3) [\[](#page-6-4)

<span id="page-27-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_SAF\\_00001\]](#page-6-3)

<span id="page-27-3"></span>**[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_SAF\\_00001\]](#page-6-3)

<span id="page-27-4"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_SAF\\_00001\]](#page-6-3)

reallocation of AUTOSAR Application Software

**[RS\_SAF\_00001]** Safe Execution [\[RS\\_SAF\\_10001\]](#page-8-2)

**[RS\_SAF\_00002]** Safe Configuration [\[RS\\_SAF\\_10001\]](#page-8-2)

**[RS\_SAF\_00003]** Safe Update or Safe Upgrade [\[RS\\_SAF\\_10002\]](#page-8-1)

**[RS\_SAF\_00004]** Safe Exchange of Information [\[RS\\_SAF\\_10008\]](#page-10-0)

safe initialization of software components.

safe verification mechanisms of platform basic software modules, functional-clusters, software components, applications, services and their

28 of 30 Document ID 986: AUTOSAR\_RS\_Safety

<span id="page-27-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

**[RS\_SAF\_10001]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10002]** AUTOSAR shall provide mechanisms to support

respective configuration data.

<span id="page-27-0"></span>**5 Requirements Tracing**

ment of these.

AUTOSAR FO R21-11

[RS\\_SAF\\_00002\]](#page-6-4) [\[](#page-7-0) [RS\\_SAF\\_00003\]](#page-7-0) [\[RS\\_SAF\\_00004\]](#page-7-1) [\[RS\\_SAF\\_00005\]](#page-7-2) [\[RS\\_SAF\\_00006\]](#page-8-3)

[\[RS\\_SAF\\_00002\]](#page-6-4) [\[RS\\_SAF\\_00003\]](#page-7-0) [\[RS\\_SAF\\_00004\]](#page-7-1)

[\[RS\\_SAF\\_00002\]](#page-6-4) [\[RS\\_SAF\\_00003\]](#page-7-0) [\[RS\\_SAF\\_00004\]](#page-7-1)

[\[RS\\_SAF\\_00002\]](#page-6-4) [\[RS\\_SAF\\_00003\]](#page-7-0) [\[RS\\_SAF\\_00004\]](#page-7-1)

[\[RS\\_SAF\\_00003\]](#page-7-0)

[\[RS\\_SAF\\_10005\]](#page-9-1) [\[RS\\_SAF\\_10008\]](#page-10-0) [\[RS\\_SAF\\_10028\]](#page-11-1) [\[RS\\_SAF\\_10030\]](#page-11-0) [\[RS\\_SAF\\_10031\]](#page-12-0)

[\[RS\\_SAF\\_10002\]](#page-8-1) [\[RS\\_SAF\\_10008\]](#page-10-0) [\[RS\\_SAF\\_10027\]](#page-11-2) [\[RS\\_SAF\\_10028\]](#page-11-1) [\[RS\\_SAF\\_10037\]](#page-12-1)

[\[RS\\_SAF\\_10005\]](#page-9-1) [\[RS\\_SAF\\_10037\]](#page-12-1) [\[RS\\_SAF\\_10038\]](#page-12-2)

[\[RS\\_SAF\\_10014\]](#page-10-1) [\[RS\\_SAF\\_10037\]](#page-12-1)

[\[RS\\_SAF\\_21201\]](#page-16-1) [\[RS\\_SAF\\_21301\]](#page-17-2) [\[RS\\_SAF\\_21702\]](#page-21-1) [\[RS\\_SAF\\_31101\]](#page-23-2) [\[RS\\_SAF\\_31302\]](#page-26-0)

[\[RS\\_SAF\\_21101\]](#page-13-3) [\[RS\\_SAF\\_21702\]](#page-21-1)

**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10008]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10014]** AUTOSAR shall provide an interface to support

**[RS\_SAF\_10027]** AUTOSAR shall provide mechanisms to prevent the loss of a valid configuration.

**[RS\_SAF\_10028]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10030]** AUTOSAR shall provide mechanisms to support safe program execution.

**[RS\_SAF\_10031]** AUTOSAR shall provide mechanisms to detect

**[RS\_SAF\_10037]** AUTOSAR shall provide mechanisms to prevent unintended alteration of data.

**[RS\_SAF\_10038]** AUTOSAR shall provide mechanisms to support

situation.

that the safety relevant software is only updated/ upgraded in a state that cannot cause a hazardous

29 of 30 Document ID 986: AUTOSAR\_RS\_Safety

program execution time violation

service life cycle.

services.

safe shutdown and termination of applications, software components, basic software modules and

safe transition of states in a basic software module, software component, application or

safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software components.

safe communication for basic software module, software component, application or services.

dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software components.

AUTOSAR FO R21-11

[\[RS\\_SAF\\_21102\]](#page-13-4) [\[RS\\_SAF\\_21103\]](#page-14-0) [\[RS\\_SAF\\_21105\]](#page-14-1) [\[RS\\_SAF\\_21107\]](#page-15-0) [\[RS\\_SAF\\_21202\]](#page-16-2) [\[RS\\_SAF\\_21302\]](#page-17-3) [\[RS\\_SAF\\_21702\]](#page-21-1) [\[RS\\_SAF\\_31103\]](#page-24-1)

[\[RS\\_SAF\\_21102\]](#page-13-4) [\[RS\\_SAF\\_21103\]](#page-14-0) [\[RS\\_SAF\\_21105\]](#page-14-1) [\[RS\\_SAF\\_21107\]](#page-15-0) [\[RS\\_SAF\\_21302\]](#page-17-3) [\[RS\\_SAF\\_21702\]](#page-21-1) [\[RS\\_SAF\\_31103\]](#page-24-1)

[\[RS\\_SAF\\_21401\]](#page-17-4) [\[RS\\_SAF\\_21402\]](#page-18-0) [\[RS\\_SAF\\_21403\]](#page-18-1) [\[RS\\_SAF\\_21702\]](#page-21-1)

[\[RS\\_SAF\\_21601\]](#page-20-1) [\[RS\\_SAF\\_21602\]](#page-20-2) [\[RS\\_SAF\\_31301\]](#page-25-1)

[\[RS\\_SAF\\_21704\]](#page-22-0)

[\[RS\\_SAF\\_21202\]](#page-16-2) [\[RS\\_SAF\\_21401\]](#page-17-4) [\[RS\\_SAF\\_21702\]](#page-21-1)

[\[RS\\_SAF\\_21101\]](#page-13-3) [\[RS\\_SAF\\_21102\]](#page-13-4) [\[RS\\_SAF\\_21103\]](#page-14-0) [\[RS\\_SAF\\_21105\]](#page-14-1) [\[RS\\_SAF\\_21202\]](#page-16-2) [\[RS\\_SAF\\_31103\]](#page-24-1)

[\[RS\\_SAF\\_21101\]](#page-13-3) [\[RS\\_SAF\\_21104\]](#page-14-2) [\[RS\\_SAF\\_21106\]](#page-15-1) [\[RS\\_SAF\\_21202\]](#page-16-2) [\[RS\\_SAF\\_21401\]](#page-17-4) [\[RS\\_SAF\\_31102\]](#page-23-3) [\[RS\\_SAF\\_31104\]](#page-24-2) [\[RS\\_SAF\\_31202\]](#page-25-2)

[\[RS\\_SAF\\_21501\]](#page-19-1) [\[RS\\_SAF\\_21502\]](#page-19-2) [\[RS\\_SAF\\_21601\]](#page-20-1) [\[RS\\_SAF\\_21602\]](#page-20-2) [\[RS\\_SAF\\_31201\]](#page-24-3) [\[RS\\_SAF\\_31301\]](#page-25-1)

[\[RS\\_SAF\\_21701\]](#page-21-2) [\[RS\\_SAF\\_21703\]](#page-22-1)

<span id="page-29-0"></span>**6 References**

<span id="page-29-3"></span>[3] Glossary

<http://www.iso.org>

<span id="page-29-5"></span>[5] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-29-2"></span>[2] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-29-4"></span>[4] Explanation of Safety Overview

AUTOSAR\_EXP\_SafetyOverview

<span id="page-29-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

30 of 30 Document ID 986: AUTOSAR\_RS\_Safety

AUTOSAR\_TPS\_StandardizationTemplate