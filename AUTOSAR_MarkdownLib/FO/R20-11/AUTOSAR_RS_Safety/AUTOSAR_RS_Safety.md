Safety Requirements for

**Document Change History**

1 of 27 Document ID 986: AUTOSAR\_RS\_Safety

• Initial release

UCM

• Functional safety requirements for the AUTOSAR Adaptive Platform • Technical safety requirements for PHM, EM, SM, OS, PER, CM and

AUTOSAR Adaptive Platform

and AUTOSAR Classic Platform

**Document Title**

2020-11-30 R20-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R20-11

**Document Identification No** 986

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 27 Document ID 986: AUTOSAR\_RS\_Safety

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

[agement \(UCM\)](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23

[4.3.1.2 Functional Cluster: Execution Management \(EM\)](#page-16-0) . . 17 [4.3.1.3 Functional Cluster: State Management \(SM\)](#page-17-0) . . . . 18 [4.3.1.4 Operating System \(OS\)](#page-18-0) . . . . . . . . . . . . . . . . 19 [4.3.1.5 Functional Cluster: Persistency \(PER\)](#page-19-0) . . . . . . . . 20 [4.3.1.6 Functional Cluster: Communication Management \(CM\)](#page-20-0) 21

[4.3.1.7 Functional Cluster: Update and Configuration Man-](#page-22-0)

[5 Requirements Tracing](#page-23-0) 24

[6 References](#page-25-0) 26

3 of 27 Document ID 986: AUTOSAR\_RS\_Safety

[2.1 Requirements Guidelines](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.2 Conventions used](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.1 Requirement Identifier Coding](#page-4-1) . . . . . . . . . . . . . . . . . 5

**Table of Contents**

This document specifies safety requirements on the AUTOSAR Platform, the AUTOSAR Adaptive Platform in particular. This document elaborates the high level safety requirements written in RS\_Main. It makes use of the intended functionality described in EXP\_PlatformDesign document. The functional safety requirements are derived from the safety goals and hazards mentioned in EXP\_SafetyOverview. Technical safety requirements towards the AUTOSAR functional cluster and safety relevant

The AUTOSAR consortium, especially the AUTOSAR Adaptive Platform Working Groups are only providing an architecture definition, descriptions of the functional blocks and a *proof of concept* implementation, it is not possible to add an ASIL rat-

This document contains functional safety requirements which are generic and do not mention specific solutions/components of AUTOSAR. The technical safety requirements are then derived from functional safety requirements, which mention the specific responsibilities of AUTOSAR components. Each requirement has its unique identifier

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[2\]](#page-25-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[2\]](#page-25-2), chapter Support

4 of 27 Document ID 986: AUTOSAR\_RS\_Safety

applications are derived from the functional safety requirements.

ing to any requirement in this scope as described in ISO26262[\[1\]](#page-25-1).

starting with the prefix "RS\_SAF\_" (for "Safety Requirement").

The AUTOSAR Classic Platform is not in scope.

<span id="page-3-1"></span>**2 How to Read This Document**

<span id="page-3-2"></span>**2.1 Requirements Guidelines**

<span id="page-3-0"></span>**1 Scope of Document**

**No ASIL Ratings**

Traceability.

for Traceability.

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

5 of 27 Document ID 986: AUTOSAR\_RS\_Safety

<span id="page-4-0"></span>**2.2 Conventions used**

force of these words.

the specification.

different course.

this label.

provides.)

document are to be interpreted as follows, based on [\[3\]](#page-25-3).

an absolute requirement of the specification.

another vendor may omit the same item.

The unique identifier for safety requirements shall consist of

<span id="page-4-1"></span>**2.2.1 Requirement Identifier Coding**

• a document identifier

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

6 of 27 Document ID 986: AUTOSAR\_RS\_Safety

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

are not included in the AUTOSAR Glossary [\[4\]](#page-25-4).

S2S Signal to Service SG Safety Goal

<span id="page-6-1"></span>**4 Requirements Specification**

processing.

ISO26262 [\[1\]](#page-25-1)

**the entire life cycle of the platform.** d

functional safety requirements.

*Type:* draft

*AppliesTo:* AP

*Supporting Material:*

PHM Platform Health Management EM Execution Management SM State Management OS Operating System PER Persistency

CM Communication Management

UCM Update and Configuration Management

<span id="page-6-2"></span>**4.1 Top Level Safety Requirements and Safety Goals**

multiple applications with mixed criticality.

c*[\(RS\\_Main\\_00010,](#page-24-0) [RS\\_Main\\_00011,](#page-24-1) [RS\\_Main\\_00012,](#page-24-2) [RS\\_Main\\_00030\)](#page-24-3)*

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to RS\_Safety that

**Table 3.1: Acronyms and Abbreviations**

This chapter contains top level safety requirements (safety goals) for AUTOSAR in [4.1.](#page-6-2) Functional safety requirements in [4.2](#page-8-0) are derived from these safety goals. The sub-chapter [4.3](#page-13-0) contains technical safety requirements which are derived from the

<span id="page-6-3"></span>**[RS\_SAF\_00001]**{DRAFT} **AUTOSAR shall ensure correct computation, execu-**

*Description:* AUTOSAR shall ensure correct computation, execution and execution order of

<span id="page-6-4"></span>**[RS\_SAF\_00002]**{DRAFT} **AUTOSAR shall ensure correct configuration during**

7 of 27 Document ID 986: AUTOSAR\_RS\_Safety

**tion and execution order of multiple applications with mixed criticality.** d

*Rationale:* To ensure freedom from interference with respect to timing [\[1\]](#page-25-1) and data

*Description:* AUTOSAR shall ensure correct configuration during the entire life cycle of the

<span id="page-7-0"></span>**[RS\_SAF\_00003]**{DRAFT} **AUTOSAR shall ensure correct update and upgrade of**

*Description:* AUTOSAR shall ensure correct update and upgrade of multiple platform and

*Rationale:* AUTOSAR supports updatability during the life cycle and therefore the platform

c*[\(RS\\_Main\\_00010,](#page-24-0) [RS\\_Main\\_00011,](#page-24-1) [RS\\_Main\\_00012,](#page-24-2) [RS\\_Main\\_00030,](#page-24-3) [RS\\_Main\\_-](#page-24-4)*

<span id="page-7-1"></span>**[RS\_SAF\_00004]**{DRAFT} **AUTOSAR shall ensure correct exchange (transmis-**

*Description:* AUTOSAR shall ensure correct exchange (transmission and reception) of

c*[\(RS\\_Main\\_00010,](#page-24-0) [RS\\_Main\\_00011,](#page-24-1) [RS\\_Main\\_00012,](#page-24-2) [RS\\_Main\\_00030\)](#page-24-3)*

**cessing data, communicating with other systems or system elements.** d

<span id="page-7-2"></span>**[RS\_SAF\_00005]**{DRAFT} **AUTOSAR shall detect faults and failures while pro-**

8 of 27 Document ID 986: AUTOSAR\_RS\_Safety

is responsible to ensure that these updates are performed correctly and safe.

In a vehicle several ECUs with several software components are interrelating

with each other to fulfill a goal or functionality. AUTOSAR provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with elements outside of the

configuration consistent through out the whole life-cycle of the item.

*Rationale:* AUTOSAR needs to provide measures and mechanisms to keep the

c*[\(RS\\_Main\\_00010,](#page-24-0) [RS\\_Main\\_00011,](#page-24-1) [RS\\_Main\\_00012,](#page-24-2) [RS\\_Main\\_00030\)](#page-24-3)*

**multiple platform and non-platform applications with mixed criticality.** d

non-platform applications with mixed criticality.

*Type:* draft

*AppliesTo:* AP

*Type:* draft

*AppliesTo:* AP

*Type:* draft

*AppliesTo:* AP

*Supporting Material:*

*[00150\)](#page-24-4)*

*Rationale:*

*Supporting Material:*

*Supporting Material:*

platform.

ISO 26262 [\[1\]](#page-25-1)

ISO 26262 [\[1\]](#page-25-1)

**sion and reception) of information.** d

information.

ISO 26262 [\[1\]](#page-25-1)

vehicle is also in scope.

*Type:* draft

*AppliesTo:* AP

c*[\(RS\\_Main\\_00010\)](#page-24-0)*

*Type:* draft

*Use Case:* AP-UC-02

*Dependencies:* EM, SM, UCM, PHM

–

c*[\(RS\\_SAF\\_00001,](#page-6-3) [RS\\_SAF\\_00002\)](#page-6-4)*

**and their respective configuration data.** d

configuration data.

*AppliesTo:* AP

*Type:* draft

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:* AUTOSAR shall detect faults and failures while processing data,

configuration is a potential source of failure.

ISO 26262 [\[1\]](#page-25-1)

<span id="page-8-0"></span>**4.2 Functional Safety Requirements**

**initialization of hardware and software components.** d

and software components

to ensure intended functionality.

communicating with other systems or system elements.

<span id="page-8-2"></span>**[RS\_SAF\_10001]**{DRAFT} **The AUTOSAR Adaptive Platform shall provide safe**

*Description:* The AUTOSAR Adaptive Platform shall provide safe initialization of hardware

<span id="page-8-1"></span>**[RS\_SAF\_10002]**{DRAFT} **The AUTOSAR Adaptive Platform shall provide safe verification mechanisms of platform functional-clusters, applications, services**

5

9 of 27 Document ID 986: AUTOSAR\_RS\_Safety

The AUTOSAR Adaptive Platform shall provide safe verification mechanisms of

platform functional-clusters, applications, services and their respective

Safe initialization of the underlying hardware and the AUTOSAR Adaptive Platform functional cluster and services and the application software is required

Mechanisms to detect faults and failures are required to achieve higher safety ratings and increase product quality. A list of potential failures is described in EXP\_SafetyOverview [\[5\]](#page-26-0) and ISO 26262 [\[1\]](#page-25-1). Incorrect specification or

4

<span id="page-9-1"></span>**[RS\_SAF\_10005]**{DRAFT} **The AUTOSAR Adaptive Platform shall provide safe**

*Description:* The AUTOSAR Adaptive Platform shall provide safe shutdown and termination

<span id="page-9-0"></span>**[RS\_SAF\_10006]**{DRAFT} **The AUTOSAR Adaptive Platform shall provide safe**

*Description:* The AUTOSAR Adaptive Platform shall provide safe transition of states in an

*Rationale:* AUTOSAR Adaptive Platform is responsible for managing and monitoring the

5

10 of 27 Document ID 986: AUTOSAR\_RS\_Safety

Before termination of applications and services and/or shut-down of the AUTOSAR Adaptive Platform or the whole ECU, the dependent applications have to be terminated properly in the right order to prevent conflicts or failures or unexpected behavior. Ensure safe degradation, fault evacuation and fault

Note: Not with respect to cybersecurity.

**shutdown and termination of application and services.** d

of application and services.

**transition of states in an application/service life cycle.** d

application/service life cycle.

internal states of the application.

containment.

*Use Case:* [AP-UC-01], [AP-UC-06]

*Dependencies:* EM, SM, PHM, UCM, OS

–

c*[\(RS\\_SAF\\_00001,](#page-6-3) [RS\\_SAF\\_00003\)](#page-7-0)*

*Use Case:* [AP-UC-01], [AP-UC-06]

EM, SM, PHM

*Dependencies:* [\[RS\\_SAF\\_00001\]](#page-6-3)

Due to the random hardware failures in the memory unit the data integrity is required to be verified to ensure no loss of data has occurred over time during

operation, stand-by or powered off and has not been tampered with.

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* AP

*Type:* draft

*AppliesTo:* AP

*Type:* draft

*AppliesTo:* AP

*Use Case:* AP-UC-02, AP-UC-06

–

c*[\(RS\\_SAF\\_00002,](#page-6-4) [RS\\_SAF\\_00003\)](#page-7-0)*

*Dependencies:* EM, UCM, PER

4

<span id="page-10-0"></span>**[RS\_SAF\_10008]**{DRAFT} **The AUTOSAR Adaptive Platform shall provide safe resource management for the AUTOSAR Adaptive Platform functional-clusters,**

*Description:* The AUTOSAR Adaptive Platform shall provide safe resource management for

required and properly managed and authorized resource.

<span id="page-10-1"></span>**[RS\_SAF\_10014]**{DRAFT} **The AUTOSAR Adaptive Platform shall provide an in-**

*Description:* The AUTOSAR Adaptive Platform shall provide an interface for an application

In a vehicle several ECUs with several software components are interrelating with each other to fulfill a goal or functionality. AUTOSAR Adaptive Platform

provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with

11 of 27 Document ID 986: AUTOSAR\_RS\_Safety

**terface for an application or service to allow safe communication.** d

or service to allow safe communication.

elements outside of the vehicle is also in scope.

bandwidth, peripherals (like ADC, DAC, Timer) . . .

the AUTOSAR Adaptive Platform functional-clusters, applications and services.

The functional clusters, applications and services of the AUTOSAR Adaptive Platform shall be ensured with adequate resources and availability to that resource in the expected time with sufficient freedom from interference. No unexpected or unhandled exception shall prevent access or delay access to a

Resources are - among other - CPU, runtime, memory consumption, net

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

–

**applications and services.** d

*Use Case:* [AP-UC-01]

–

c*[\(RS\\_SAF\\_00001,](#page-6-3) [RS\\_SAF\\_00002,](#page-6-4) [RS\\_SAF\\_00004\)](#page-7-1)*

*Use Case:* [AP-UC-03], [AP-UC-04], [AP-UC-05]

*AppliesTo:* AP *Dependencies:* EM, OS

*Type:* draft

*AppliesTo:* AP

c*[\(RS\\_SAF\\_00004\)](#page-7-1)*

*Dependencies:* CM[E2E]

–

*Type:* draft

<span id="page-11-2"></span>**[RS\_SAF\_10027]**{DRAFT} **The AUTOSAR Adaptive Platform shall prevent loss of**

*Description:* The AUTOSAR Adaptive Platform shall prevent loss of a valid configuration.

latest working configuration

*Use Case:* [AP-UC-02], [AP-UC-06]

–

*Rationale:* AUTOSAR Adaptive Platform should provide mechanisms to switch back to the

<span id="page-11-1"></span>**[RS\_SAF\_10028]**{DRAFT} **The AUTOSAR Adaptive Platform shall provide dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, appli-**

*Description:* The AUTOSAR Adaptive Platform shall provide dependable scheduling of

*Rationale:* Dependable scheduling is required to ensure the proper time-allocation for all the available functional-clusters, applications and services.

<span id="page-11-0"></span>**[RS\_SAF\_10030]**{DRAFT} **The AUTOSAR Adaptive Platform shall provide safe**

5

12 of 27 Document ID 986: AUTOSAR\_RS\_Safety

*Description:* The AUTOSAR Adaptive Platform shall provide safe program execution.

AUTOSAR Adaptive Platform functional-clusters, applications and services.

The AUTOSAR Adaptive Platform shall offer flow monitoring mechanisms to detect and ensure that the intended program flow of functional-clusters and services as well as for user-applications and user-services is not violated.

**a valid configuration.** d

*Type:* draft

*AppliesTo:* AP *Dependencies:* UCM

c*[\(RS\\_SAF\\_00002\)](#page-6-4)*

**cations and services.** d

*Type:* draft

*AppliesTo:* AP *Dependencies:* EM, OS

**program execution.** d

*Type:* draft

*AppliesTo:* AP

*Use Case:* [AP-UC-01]

*Dependencies:* EM, SM, OS, PHM

*Supporting Material:*

*Rationale:*

*Use Case:* [AP-UC-01]

–

c*[\(RS\\_SAF\\_00001,](#page-6-3) [RS\\_SAF\\_00002\)](#page-6-4)*

*Supporting Material:*

4

<span id="page-12-0"></span>**[RS\_SAF\_10031]**{DRAFT} **The AUTOSAR Adaptive Platform shall detect the pro-**

*Description:* The AUTOSAR Adaptive Platform shall detect the program execution time

need to be supervised and monitored.

*Rationale:* All the timing constraints of the functional-clusters, applications and services

<span id="page-12-1"></span>**[RS\_SAF\_10037]**{DRAFT} **The AUTOSAR Adaptive Platform shall prevent unin-**

*Description:* The AUTOSAR Adaptive Platform shall prevent unintended alteration of data.

<span id="page-12-2"></span>**[RS\_SAF\_10038]**{DRAFT} **The AUTOSAR Adaptive Platform shall ensure that the safety relevant software is updated/upgraded in a state that cannot cause a haz-**

13 of 27 Document ID 986: AUTOSAR\_RS\_Safety

Note: Not with respect to cybersecurity.

Due to the random hardware failures in the memory unit the data integrity is required to be verified to ensure no alteration to data has occurred over time during operation, stand-by or powered off and has not been tampered with. To achieve freedom from interference, the access to data needs to be managed

*Supporting Material:*

c*[\(RS\\_SAF\\_00001\)](#page-6-3)*

*Type:* draft

*AppliesTo:* AP

c*[\(RS\\_SAF\\_00001\)](#page-6-3)*

**tended alteration of data.** d

*Use Case:* [AP-UC-06]

*Dependencies:* PER, PHM

–

*AppliesTo:* AP

**ardous situation.** d

*Type:* draft

*Supporting Material:*

*Rationale:*

*Supporting Material:*

–

**gram execution time violation.** d

violation.

*Use Case:* [AP-UC-01], [AP-UC-06]

*Dependencies:* EM, SM, OS, PHM

–

and protected.

c*[\(RS\\_SAF\\_00002,](#page-6-4) [RS\\_SAF\\_00003,](#page-7-0) [RS\\_SAF\\_00004\)](#page-7-1)*

*Description:* The AUTOSAR Adaptive Platform shall ensure that the safety relevant software

*Rationale:* The update of safety critical application should be done when the car is stationary and at a safe location e.g. a parking garage.

is updated/upgraded in a state that cannot cause a hazardous situation.

*Type:* draft

*AppliesTo:* AP

c*[\(RS\\_SAF\\_00003\)](#page-7-0)*

*Type:* draft

*AppliesTo:* AP *Dependencies:* PHM

*Rationale:*

*Use Case:*

*Supporting Material:*

*Supporting Material:*

*Use Case:* [AP-UC-02]

*Dependencies:* UCM, SM

–

<span id="page-13-1"></span>**4.3.1 AUTOSAR AdaptivePlatform**

<span id="page-13-0"></span>**4.3 Technical Safety Requirements**

executed.

–

implemented with an ASIL C

c*[\(RS\\_SAF\\_10002,](#page-8-1) [RS\\_SAF\\_10030,](#page-11-0) [RS\\_SAF\\_10031\)](#page-12-0)*

**Management and triggers a watchdog reset in case it fails.** d

<span id="page-13-2"></span>**4.3.1.1 Functional Cluster: Platform Health Management (PHM)**

<span id="page-13-3"></span>**[RS\_SAF\_21101]**{DRAFT} **Platform Health Management shall inherit at least the highest safety integrity level from any Process that is running on the platform.** d

*Description:* Platform Health Management shall inherit at least the highest safety integrity level from any Process that is running on the platform.

<span id="page-13-4"></span>**[RS\_SAF\_21102]**{DRAFT} **Platform Health Management shall supervise the State**

14 of 27 Document ID 986: AUTOSAR\_RS\_Safety

Platform Health Management is responsible for ensuring part of the safe execution of safety relevant processes/applications, it should at least be developed with the highest ASIL as the process/application that is being

An ASIL C, B and QM Application is running on the adaptive Platform. PHM shall supervise the ASIL C and B application, therefore PHM shall be

*Description:* Platform Health Management shall ensure that the State Management is functioning, and triggers a watchdog reset in case it fails.

*Use Case:* SM is managing a safety critical application. Supervision of SM fails and is detected by PHM. PHM shall trigger a watchdog reset.

<span id="page-14-0"></span>**[RS\_SAF\_21103]**{DRAFT} **Platform Health Management shall supervise the Exe-**

*Description:* Platform Health Management shall ensure that the Execution Management is functioning, and triggers a watchdog reset in case it fails.

*Use Case:* EM is managing safety critical applications and supervision of EM fails and is detected by PHM. PHM shall trigger a watchdog reset.

<span id="page-14-1"></span>**[RS\_SAF\_21104]**{DRAFT} **Platform Health Management shall monitor the alive-**

*Description:* Platform Health Management shall monitor the execution frequency of safety

*Rationale:* Alive Supervision is one of the mechanisms of Platform Health Management by which it monitors safety relevant processes/applications. *Use Case:* A safety critical application with alive supervision get stuck at some point in

5

15 of 27 Document ID 986: AUTOSAR\_RS\_Safety

time during execution. PHM detects that the supervised application is not alive.

Since Execution Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable option

**cution Management and triggers a watchdog reset in case it fails.** d

Since State Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the

watchdog) shall trigger a reset which is the only reasonable option

*Type:* draft

*AppliesTo:* AP

*Type:* draft

*AppliesTo:* AP

*Type:* draft

*Dependencies:* PHM, EM

–

*Dependencies:* PHM, SM

–

c*[\(RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_10030,](#page-11-0) [RS\\_SAF\\_10005\)](#page-9-1)*

c*[\(RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_10030,](#page-11-0) [RS\\_SAF\\_10005\)](#page-9-1)*

**ness of safety relevant applications and services.** d

relevant applications and services.

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

4

<span id="page-15-0"></span>**[RS\_SAF\_21105]**{DRAFT} **Platform Health Management shall monitor the control**

*Description:* Platform Health Management shall monitor the control flow of safety relevant

*Rationale:* Logical Supervision is one of the mechanisms of Platform Health Management by which it monitors safety relevant processes/applications. *Use Case:* A safety critical application is developed to follow a specific control flow and is

<span id="page-15-1"></span>**[RS\_SAF\_21106]**{DRAFT} **Platform Health Management shall monitor that the duration between the checkpoints of safety relevant applications and services**

16 of 27 Document ID 986: AUTOSAR\_RS\_Safety

suddenly not behaving as intended. PHM detects the control flow violation.

Platform Health Management shall monitor that the duration between the checkpoints of safety relevant applications and services are within the minimum

Management by which it monitors safety relevant processes/applications.

A safety critical application is developed to reach specific checkpoints in a defined time window and is suddenly not behaving as intended. PHM detects

*AppliesTo:* AP *Dependencies:* PHM

c*[\(RS\\_SAF\\_10031\)](#page-12-0)*

*Type:* draft

*AppliesTo:* AP *Dependencies:* PHM

*Type:* draft

*AppliesTo:* AP *Dependencies:* PHM

c*[\(RS\\_SAF\\_10031\)](#page-12-0)*

*Description:*

*Use Case:*

*Supporting Material:*

–

*Supporting Material:*

–

**flow of safety relevant applications and services.** d

applications and services.

c*[\(RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_10030\)](#page-11-0)*

the violation.

–

**are within the minimum and maximum configured time limits.** d

and maximum configured time limits.

*Rationale:* Deadline Supervision is one of the mechanisms of Platform Health

*Supporting Material:*

<span id="page-16-2"></span>**[RS\_SAF\_21107]**{DRAFT} **Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other than Execution Management and State Management fails.** d

than Execution Management and State Management fails. *Rationale:* Since the recovery actions are coordinated in SM, the failures shall be reported

<span id="page-16-1"></span>**[RS\_SAF\_21201]**{DRAFT} **Execution Management shall inherit at least the highest safety integrity level from any process that is running on the platform.** d

*Description:* Execution Management shall inherit at least the highest safety integrity level from any process that is running on the platform.

> EM manages process instantiation and termination of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by EM in the system

execute the ASIL C, B and the QM application, therefore EM shall be

<span id="page-16-3"></span>**[RS\_SAF\_21202]**{DRAFT} **Execution Management shall support fully deterministic execution (time determinism and data determinism) so that higher ASIL levels**

17 of 27 Document ID 986: AUTOSAR\_RS\_Safety

An ASIL C, B and QM Application is running on the adaptive Platform. EM shall

*Use Case:* PHM supervises a safety critical application. This application fails. PHM

to SM except if SM or EM themselves fail.

detects the issue and reports to SM.

<span id="page-16-0"></span>**4.3.1.2 Functional Cluster: Execution Management (EM)**

implemented with an ASIL C.

**can be achieved even when using parallel processing.** d

Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other

*Type:* draft

*AppliesTo:* AP

*Type:* draft

*AppliesTo:* AP *Dependencies:* EM

c*[\(RS\\_SAF\\_10001\)](#page-8-2)*

–

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* PHM, SM

–

c*[\(RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006\)](#page-9-0)*

*Description:*

*Supporting Material:*

Execution Management shall support fully deterministic execution (time

is restricted use of interrupts to achieve determinism, which is highly

*Use Case:* Two instances of the same application of the same ASIL can be executed for

<span id="page-17-1"></span>**[RS\_SAF\_21301]**{DRAFT} **State Management shall inherit at least the highest**

*Description:* State Management shall inherit at least the highest safety integrity level from

SM manages state changes and recovery actions of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by SM in the system

manage the ASIL C, B and the QM application, therefore SM shall be

<span id="page-17-2"></span>**[RS\_SAF\_21302]**{DRAFT} **State Management shall coordinate recovery actions.**

18 of 27 Document ID 986: AUTOSAR\_RS\_Safety

An ASIL C, B and QM Application is running on the adaptive Platform. SM shall

even when using parallel processing.

recommended to achieve ASIL D.

c*[\(RS\\_SAF\\_10028,](#page-11-1) [RS\\_SAF\\_10030,](#page-11-0) [RS\\_SAF\\_10031,](#page-12-0) [RS\\_SAF\\_10005\)](#page-9-1)*

**safety integrity level from any Process that is managed by it.** d

any Process that is managed by it.

implemented with an ASIL C.

<span id="page-17-0"></span>**4.3.1.3 Functional Cluster: State Management (SM)**

determinism and data determinism) so that higher ASIL levels can be achieved

According to ISO 26262-6 Table 3 one principle of software architectural design

decomposition to reach the higher ASIL level (with some additional measure)

*Type:* draft

*AppliesTo:* AP *Dependencies:* EM

*Type:* draft

*AppliesTo:* AP *Dependencies:* SM

c*[\(RS\\_SAF\\_10001\)](#page-8-2)*

–

*Rationale:*

*Use Case:*

*Supporting Material:*

d

–

*Description:*

*Rationale:*

*Supporting Material:*

*Type:* draft

*AppliesTo:* AP

*Dependencies:* SM, PHM

–

c*[\(RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006\)](#page-9-0)*

<span id="page-18-0"></span>**4.3.1.4 Operating System (OS)**

resources).

resources.

c*[\(RS\\_SAF\\_10008,](#page-10-0) [RS\\_SAF\\_10028,](#page-11-1) [RS\\_SAF\\_10031\)](#page-12-0)*

–

**of available resources).** d

*Type:* draft

*AppliesTo:* AP *Dependencies:* OS

*Description:*

*Rationale:*

*Supporting Material:*

**unlimited.** d

*Rationale:*

*Supporting Material:*

*Description:* State Management shall coordinate recovery actions.

application or even ECU reset) should be triggered. *Use Case:* PHM supervises a safety critical application. This application fails. PHM

<span id="page-18-1"></span>**[RS\_SAF\_21401]**{DRAFT} **The OS shall support a mechanism that prevents starvation of applications or processes on the basis of CPU usage (under the respect**

*Use Case:* A QM application and a ASIL B application are executed on the same core. OS

<span id="page-18-2"></span>**[RS\_SAF\_21402]**{DRAFT} **The OS shall support resource reservation for memory in the interval [min,max]. If max is not specified it shall be considered as**

19 of 27 Document ID 986: AUTOSAR\_RS\_Safety

State Management is a central functional cluster to which Platform Health Management reports supervision failures and State Management decides which recovery action (e.g. functional group state change, notification to a safe

detects the issue and reports to SM. SM coordinates the error recovery actions.

The OS shall support a mechanism that prevents starvation of applications or

To achieve freedom from interference it is necessary to prevent processes from being adversely affected by other processes that are consuming of excessive

ensures the defined amount of execution time for safety relevant application.

processes on the basis of CPU usage (under the respect of available

*Type:* draft

reserved.

allocated.

other processes.

<span id="page-19-0"></span>**4.3.1.5 Functional Cluster: Persistency (PER)**

safety critical application.

–

**memory accesses are made.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

d

*AppliesTo:* AP *Dependencies:* OS

c*[\(RS\\_SAF\\_10008\)](#page-10-0)*

*Type:* draft

*AppliesTo:* AP *Dependencies:* OS

c*[\(RS\\_SAF\\_10008\)](#page-10-0)*

–

*Description:* The OS shall support resource reservation for memory in the interval

[min,max]. If max is not specified it shall be considered as unlimited.

<span id="page-19-1"></span>**[RS\_SAF\_21403]**{DRAFT} **Operating System shall ensure that only allowed**

*Description:* Operating System shall ensure that only allowed memory accesses are made.

<span id="page-19-2"></span>**[RS\_SAF\_21501]**{DRAFT} **Persistency shall add integrity information to the persistent data if such a mechanism does not already exist in the operating system.**

20 of 27 Document ID 986: AUTOSAR\_RS\_Safety

adversely affecting other processes, through consumption of excessive resources. To this end the OS mechanisms to configure minimum guarantees on available memory are necessary. Optionally a maximum can be configured if not specified the process can consume all memory that is not otherwise

To achieve freedom from interference it is necessary to prevent processes from

A QM application and a ASIL application are executed on the same machine. OS is ensuring all applications are only getting the defined amount of memory

To achieve freedom from interference it is necessary to prevent processes from

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from changing the memory assigned to the

adversely affected other processes. Access to private memory which is reserved for a process shall be protected against un-allowed accesses from

*Description:* Persistency shall add integrity information to the persistent data if such a mechanism does not already exist in the operating system

*Use Case:* A safety critical application requests to store data to a persistent storage.

Persistency adds data integrity information and stores the data.

<span id="page-20-2"></span>**[RS\_SAF\_21502]**{DRAFT} **Persistency shall check the integrity of persistent data**

*Description:* Persistency shall check the integrity of persistent data when reading it if this is

within the OS, then this takes away AUTOSARs responsibility.

<span id="page-20-1"></span>**[RS\_SAF\_21601]**{DRAFT} **Communication Management shall provide mechanisms for detection of errors during the exchange of information among software components, by considering all faults listed in the ISO standard (ISO 26262:6-**

21 of 27 Document ID 986: AUTOSAR\_RS\_Safety

Without an integrity check during read, a corrupted piece of data being read can be wrongly treated as correct. If there exists an existing underlying mechanism which provides such a functionality with the required integrity, e.g.

Persistency reads requested data and checks the integrity information.

**when reading it if this is not already done by the operating system.** d

not already done by the operating system.

*Use Case:* A safety critical application requests data from a persistent storage.

<span id="page-20-0"></span>**4.3.1.6 Functional Cluster: Communication Management (CM)**

To be able to detect data corruption (violating data integrity), integrity information such as CRC is needed to be added when storing data. If there exists an existing underlying mechanism which provides such a functionality with the required integrity, e.g. within the OS, then this takes away AUTOSARs

*Type:* draft

*AppliesTo:* AP *Dependencies:* PER

c*[\(RS\\_SAF\\_10037\)](#page-12-1)*

*Type:* draft

*AppliesTo:* AP *Dependencies:* PER

c*[\(RS\\_SAF\\_10037\)](#page-12-1)*

**2018 D.2.4).** d

–

responsibility.

–

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

Communication Management shall provide mechanisms for detection of errors

This requirement is created initially to fulfill the goal of AUTOSAR in supporting the development of safety-related systems by offering safety measures and mechanisms. As users may build project-specific applications, it is only

possible for AUTOSAR to provide the safe exchange of information. ISO 26262 is mentioned and to be followed, as it is the international standard for functional

Communication Management shall support safety mechanisms like a counter, a

implementations to detect and ensure that the information has been transmitted

Communication Management shall, based on individual safety concepts, allow integrators to select and configure the set of safety mechanisms to detect

The AUTOSAR Platform is designed to be used in various applications. It is possible that for specific applications, a particular type of fault will not occur. Therefore, it is reasonable to have the configurability such that integrators may

A hi-level design change or new information requires a different communication

protection mechanism. An integrator can select the proper protection by changing the Manifest. Communication Management uses the changed

Two ASIL rated applications on different control devices shall exchange information through a component (HW or SW) with a lower rated ASIL.

checksum and a timestamp to allow the ASIL applications or the CM

<span id="page-21-0"></span>**[RS\_SAF\_21602]**{DRAFT} **Communication Management shall, based on individual safety concepts, allow integrators to select and configure the set of safety**

freely select the set of mechanisms to be deployed.

22 of 27 Document ID 986: AUTOSAR\_RS\_Safety

during the exchange of information among software components, by considering all faults listed in the ISO standard (ISO 26262:6-2018 D.2.4).

safety of E/E systems for automotive.

correctly, in time and in-order.

*Type:* draft

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP

*Type:* draft

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP

*Dependencies:* CM[E2E]

–

c*[\(RS\\_SAF\\_10014,](#page-10-1) [RS\\_SAF\\_10037\)](#page-12-1)*

*Dependencies:* CM[E2E]

–

c*[\(RS\\_SAF\\_10014,](#page-10-1) [RS\\_SAF\\_10037\)](#page-12-1)*

**mechanisms to detect communication faults.** d

communication faults.

descriptor after a system update.

<span id="page-22-0"></span>**4.3.1.7 Functional Cluster: Update and Configuration Management (UCM)**

ensure that it stays in a safe operating mode.

safety integrity is not ensured any more.

**cess of a safety relevant software.** d

–

software.

*Type:* draft

*AppliesTo:* AP *Dependencies:* UCM

c*[\(RS\\_SAF\\_10038\)](#page-12-2)*

*Type:* draft

*AppliesTo:* AP *Dependencies:* UCM

*[10008,](#page-10-0) [RS\\_SAF\\_10028\)](#page-11-1)*

–

**made unless the safety feature is available.** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-22-2"></span>**[RS\_SAF\_21701]**{DRAFT} **Update and Configuration Management (UCM) shall orchestrate the recovery to a safe operating mode in case of failed update pro-**

<span id="page-22-1"></span>**[RS\_SAF\_21702]**{DRAFT} **In case of software update/install of a safety relevant software, Update and Configuration Management shall verify the update/installation by checking the integrity of the updated or newly installed software.** d

integrity of the updated or newly installed software.

relevant software is installed correctly.

*Rationale:* Update and Configuration Management shall ensure that the updated safety

c*[\(RS\\_SAF\\_10001,](#page-8-2) [RS\\_SAF\\_10002,](#page-8-1) [RS\\_SAF\\_10005,](#page-9-1) [RS\\_SAF\\_10006,](#page-9-0) [RS\\_SAF\\_-](#page-10-0)*

<span id="page-22-3"></span>**[RS\_SAF\_21703]**{DRAFT} **If the verification of the update/installation of a safety relevant software fails, Update and Configuration Management shall ensure that a transition from non-hazardous state to a potentially hazardous state is not**

23 of 27 Document ID 986: AUTOSAR\_RS\_Safety

In case of software update/install of a safety relevant software, Update and Configuration Management shall verify the update/installation by checking the

A system update is going to be performed. The update package contains several modules. Update and Configuration Management shall check that the information within the update package is extracted and stored properly.

Update and Configuration Management (UCM) shall orchestrate the recovery to a safe operating mode in case of failed update process of a safety relevant

A failed update of a safety relevant software can cause a hazardous situation and to avoid such a situation, Update and Configuration Management shall

A system update has been performed and the new configuration is not stable and crashes. The system shall transition to a safe operating mode because the

If the verification of the update/installation of a safety relevant software fails, Update and Configuration Management shall ensure that a transition from non-hazardous state to a potentially hazardous state is not made unless the

The safety feature whose update failed shall be either available as it was or a retry should be made which eventually results in the updated safety feature. Unless this happens, the function group state which ensures that a hazardous

*Type:* draft

safety feature is available

situation cannot occur, shall not be changed.

<span id="page-23-1"></span>**[RS\_SAF\_21704]**{DRAFT} **Update and Configuration Management shall verify the integrity of the new configuration and ensure that a well known configura-**

consistent configuration which is considered safe.

The following table references the requirements specified in [\[6\]](#page-26-1) and links to the fulfill-

24 of 27 Document ID 986: AUTOSAR\_RS\_Safety

**Feature Description Satisfied by**

Update and Configuration Management shall verify the integrity of the new configuration and ensure that a well known configuration can be used in case

During transmission of a new configuration errors may occur and the integrity check may fail. To allow to continue operation Update and Configuration

Management shall provide a mechanism to roll back or load another known and

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *AppliesTo:* AP *Dependencies:* UCM

c*[\(RS\\_SAF\\_10038\)](#page-12-2)*

*Type:* draft

*Use Case:* – *AppliesTo:* AP *Dependencies:* UCM

c*[\(RS\\_SAF\\_10027\)](#page-11-2)*

ment of these.

–

<span id="page-23-0"></span>**5 Requirements Tracing**

*Description:*

*Rationale:*

*Supporting Material:*

–

**tion can be used in case the verification fails.** d

the verification fails.

<span id="page-24-0"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

related systems

<span id="page-24-1"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-24-2"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a software platform to

<span id="page-24-3"></span>**[RS\_Main\_00030]** AUTOSAR shall support development processes for safety related systems

<span id="page-24-4"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

**[RS\_SAF\_00001]** AUTOSAR shall ensure correct computation,

**[RS\_SAF\_00002]** AUTOSAR shall ensure correct configuration

**[RS\_SAF\_00003]** AUTOSAR shall ensure correct update and

**[RS\_SAF\_00004]** AUTOSAR shall ensure correct exchange

components.

services.

**[RS\_SAF\_10001]** The AUTOSAR Adaptive Platform shall provide

**[RS\_SAF\_10002]** The AUTOSAR Adaptive Platform shall provide

**[RS\_SAF\_10005]** The AUTOSAR Adaptive Platform shall provide

respective configuration data.

systems

support the development of highly available

reallocation of AUTOSAR Application Software

execution and execution order of multiple

during the entire life cycle of the platform.

upgrade of multiple platform and non-platform

(transmission and reception) of information.

safe initialization of hardware and software

safe verification mechanisms of platform

functional-clusters, applications, services and their

safe shutdown and termination of application and

25 of 27 Document ID 986: AUTOSAR\_RS\_Safety

applications with mixed criticality.

applications with mixed criticality.

AUTOSAR FO R20-11

[\[RS\\_SAF\\_00001\]](#page-6-3) [\[RS\\_SAF\\_00002\]](#page-6-4) [\[RS\\_SAF\\_00003\]](#page-7-0) [\[RS\\_SAF\\_00004\]](#page-7-1) [\[RS\\_SAF\\_00005\]](#page-7-2)

[\[RS\\_SAF\\_00001\]](#page-6-3) [\[RS\\_SAF\\_00002\]](#page-6-4) [\[RS\\_SAF\\_00003\]](#page-7-0) [\[RS\\_SAF\\_00004\]](#page-7-1)

[\[RS\\_SAF\\_00001\]](#page-6-3) [\[RS\\_SAF\\_00002\]](#page-6-4) [\[RS\\_SAF\\_00003\]](#page-7-0) [\[RS\\_SAF\\_00004\]](#page-7-1)

[\[RS\\_SAF\\_00001\]](#page-6-3) [\[RS\\_SAF\\_00002\]](#page-6-4) [\[RS\\_SAF\\_00003\]](#page-7-0) [\[RS\\_SAF\\_00004\]](#page-7-1)

[\[RS\\_SAF\\_00003\]](#page-7-0)

[\[RS\\_SAF\\_10001\]](#page-8-2) [\[RS\\_SAF\\_10005\]](#page-9-1) [\[RS\\_SAF\\_10008\]](#page-10-0) [\[RS\\_SAF\\_10028\]](#page-11-1) [\[RS\\_SAF\\_10030\]](#page-11-0) [\[RS\\_SAF\\_10031\]](#page-12-0)

[\[RS\\_SAF\\_10001\]](#page-8-2) [\[RS\\_SAF\\_10002\]](#page-8-1) [\[RS\\_SAF\\_10008\]](#page-10-0) [\[RS\\_SAF\\_10027\]](#page-11-2) [\[RS\\_SAF\\_10028\]](#page-11-1) [\[RS\\_SAF\\_10037\]](#page-12-1)

[\[RS\\_SAF\\_10002\]](#page-8-1) [\[RS\\_SAF\\_10005\]](#page-9-1) [\[RS\\_SAF\\_10037\]](#page-12-1) [\[RS\\_SAF\\_10038\]](#page-12-2)

[\[RS\\_SAF\\_10008\]](#page-10-0) [\[RS\\_SAF\\_10014\]](#page-10-1) [\[RS\\_SAF\\_10037\]](#page-12-1)

[\[RS\\_SAF\\_21201\]](#page-16-1) [\[RS\\_SAF\\_21301\]](#page-17-1) [\[RS\\_SAF\\_21702\]](#page-22-1)

[\[RS\\_SAF\\_21101\]](#page-13-3) [\[RS\\_SAF\\_21702\]](#page-22-1)

[\[RS\\_SAF\\_21102\]](#page-13-4) [\[RS\\_SAF\\_21103\]](#page-14-0) [\[RS\\_SAF\\_21105\]](#page-15-0) [\[RS\\_SAF\\_21107\]](#page-16-2) [\[RS\\_SAF\\_21202\]](#page-16-3) [\[RS\\_SAF\\_21302\]](#page-17-2) [\[RS\\_SAF\\_21702\]](#page-22-1)

**[RS\_SAF\_10006]** The AUTOSAR Adaptive Platform shall provide

**[RS\_SAF\_10008]** The AUTOSAR Adaptive Platform shall provide

**[RS\_SAF\_10014]** The AUTOSAR Adaptive Platform shall provide an

**[RS\_SAF\_10027]** The AUTOSAR Adaptive Platform shall prevent loss of a valid configuration.

**[RS\_SAF\_10028]** The AUTOSAR Adaptive Platform shall provide

**[RS\_SAF\_10030]** The AUTOSAR Adaptive Platform shall provide safe program execution.

**[RS\_SAF\_10031]** The AUTOSAR Adaptive Platform shall detect the program execution time violation.

**[RS\_SAF\_10037]** The AUTOSAR Adaptive Platform shall prevent unintended alteration of data.

**[RS\_SAF\_10038]** The AUTOSAR Adaptive Platform shall ensure that

<span id="page-25-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-25-3"></span>[3] Key words for use in RFCs to Indicate Requirement Levels

the safety relevant software is updated/upgraded in a state that cannot cause a hazardous situation.

26 of 27 Document ID 986: AUTOSAR\_RS\_Safety

life cycle.

and services.

communication.

services.

<span id="page-25-0"></span>**6 References**

<http://www.iso.org>

AUTOSAR\_TPS\_SystemTemplate

http://www.ietf.org/rfc/rfc2119.txt

AUTOSAR\_TR\_Glossary

<span id="page-25-2"></span>[2] System Template

<span id="page-25-4"></span>[4] Glossary

safe transition of states in an application/service

safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications

interface for an application or service to allow safe

dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and

AUTOSAR FO R20-11

[\[RS\\_SAF\\_21102\]](#page-13-4) [\[RS\\_SAF\\_21103\]](#page-14-0) [\[RS\\_SAF\\_21105\]](#page-15-0) [\[RS\\_SAF\\_21107\]](#page-16-2) [\[RS\\_SAF\\_21302\]](#page-17-2) [\[RS\\_SAF\\_21702\]](#page-22-1)

[\[RS\\_SAF\\_21401\]](#page-18-1) [\[RS\\_SAF\\_21402\]](#page-18-2) [\[RS\\_SAF\\_21403\]](#page-19-1) [\[RS\\_SAF\\_21702\]](#page-22-1)

[\[RS\\_SAF\\_21601\]](#page-20-1) [\[RS\\_SAF\\_21602\]](#page-21-0)

[\[RS\\_SAF\\_21704\]](#page-23-1)

[\[RS\\_SAF\\_21202\]](#page-16-3) [\[RS\\_SAF\\_21401\]](#page-18-1) [\[RS\\_SAF\\_21702\]](#page-22-1)

[\[RS\\_SAF\\_21101\]](#page-13-3) [\[RS\\_SAF\\_21102\]](#page-13-4) [\[RS\\_SAF\\_21103\]](#page-14-0) [\[RS\\_SAF\\_21105\]](#page-15-0) [\[RS\\_SAF\\_21202\]](#page-16-3)

[\[RS\\_SAF\\_21101\]](#page-13-3) [\[RS\\_SAF\\_21104\]](#page-14-1) [\[RS\\_SAF\\_21106\]](#page-15-1) [\[RS\\_SAF\\_21202\]](#page-16-3) [\[RS\\_SAF\\_21401\]](#page-18-1)

[\[RS\\_SAF\\_21501\]](#page-19-2) [\[RS\\_SAF\\_21502\]](#page-20-2) [\[RS\\_SAF\\_21601\]](#page-20-1) [\[RS\\_SAF\\_21602\]](#page-21-0)

[\[RS\\_SAF\\_21701\]](#page-22-2) [\[RS\\_SAF\\_21703\]](#page-22-3)

<span id="page-26-0"></span>[5] Explanation of Safety Overview

<span id="page-26-1"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_EXP\_SafetyOverview

27 of 27 Document ID 986: AUTOSAR\_RS\_Safety