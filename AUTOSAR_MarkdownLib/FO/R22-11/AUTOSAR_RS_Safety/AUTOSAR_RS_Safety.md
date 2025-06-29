Safety Requirements for

**Document Change History**

AUTOSAR Adaptive Platform

and AUTOSAR Classic Platform

• renamed safety goal to top level

• added safety need for recovery upon

• added support to include extracted requirements from component requirement specification

• add classic platform requirements

• add requirements for CP WDG, CP

• rework top level safety requirements

• update PHM, EM, SM requirements

requirements to be AUTOSAR

• Functional safety requirements for the AUTOSAR Adaptive Platform • Technical safety requirements for PHM, EM, SM, OS, PER, CM and

• add TLSR RS\_SAF\_00006

Platform and Foundation

• update functional safety

safety requirement

failure

chapter

structure

• Initial release

UCM

1 of 38 Document ID 986: AUTOSAR\_RS\_Safety

OS, CP E2E

<span id="page-0-0"></span>**Document Title**

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R22-11

**Document Identification No** 986

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 38 Document ID 986: AUTOSAR\_RS\_Safety

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 How to Read This Document](#page-4-0) 5

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[4.1 Top Level Safety Requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Safety Requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Technical Safety Requirements](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [4.3.1 AUTOSAR Foundation](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [4.3.1.1 Health Monitoring \(HM\)](#page-17-1) . . . . . . . . . . . . . . . . 18 [4.3.2 AUTOSAR AdaptivePlatform](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [4.3.2.1 Functional Cluster: Platform Health Management](#page-18-1)

[\(PHM\)](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[agement \(UCM\)](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29

[4.3.2.2 Functional Cluster: Execution Management \(EM\)](#page-19-0) . . 20 [4.3.2.3 Functional Cluster: State Management \(SM\)](#page-22-0) . . . . 23 [4.3.2.4 Operating System \(OS\)](#page-23-0) . . . . . . . . . . . . . . . . 24 [4.3.2.5 Functional Cluster: Persistency \(PER\)](#page-25-0) . . . . . . . . 26 [4.3.2.6 Functional Cluster: Communication Management \(CM\)](#page-26-0) 27

[4.3.2.7 Functional Cluster: Update and Configuration Man-](#page-28-0)

[4.3.3 AUTOSAR ClassicPlatform](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [4.3.3.1 Basic Software: Watchdog Manager \(WDGM\)](#page-30-1) . . . . 31 [4.3.3.2 Basic Software: Operating System \(OS\)](#page-32-0) . . . . . . . 33 [4.3.3.3 E2E Protection](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34

[5 Requirements Tracing](#page-35-0) 36

[6 References](#page-37-0) 38

3 of 38 Document ID 986: AUTOSAR\_RS\_Safety

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Conventions used](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.1 Requirement Identifier Coding](#page-5-0) . . . . . . . . . . . . . . . . . 6

**Contents**

This document specifies safety requirements on the AUTOSAR Platform, the AUTOSAR Adaptive Platform in particular. This document elaborates the high level safety requirements written in RS\_Main. It makes use of the intended functionality described in EXP\_PlatformDesign document. The functional safety requirements are derived from the top level safety requirements and hazards mentioned in EXP\_SafetyOverview. Technical safety requirements towards the AUTOSAR functional cluster and safety relevant applications are derived from the functional safety require-

The AUTOSAR consortium, especially the AUTOSAR Adaptive Platform Working Groups are only providing an architecture definition, descriptions of the functional blocks and a *proof of concept* implementation, it is not possible to add an ASIL rat-

4 of 38 Document ID 986: AUTOSAR\_RS\_Safety

ing to any requirement in this scope as described in ISO26262[\[1\]](#page-37-1).

<span id="page-3-0"></span>**1 Scope of Document**

The AUTOSAR Classic Platform is not in scope.

ments.

**No ASIL Ratings**

<span id="page-4-0"></span>**2 How to Read This Document**

for to have a complete safety requirement catalog.

<span id="page-4-1"></span>**2.1 Document Conventions**

([\[2\]](#page-37-2)).

Traceability ([\[2\]](#page-37-2)).

force of these words.

the specification.

<span id="page-4-2"></span>**2.2 Conventions used**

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

5 of 38 Document ID 986: AUTOSAR\_RS\_Safety

full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

• an identifier to distinguish functional safety requirements and technical safety

• an identifier to identify a target component (either a Functional Cluster in the AUTOSAR Adaptive Platform or a Basic Software Component in the AUTOSAR

The coding pattern used in this requirements specification is RS\_SAF\_<Z><YY><XX>,

**0** safety goal or top level safety requirement functional safety requirement, where

**1** functional safety requirement for the AUTOSAR Adaptive Platform, where

6 of 38 Document ID 986: AUTOSAR\_RS\_Safety

different course.

another vendor may omit the same item.

The unique identifier for safety requirements shall consist of

**Z** is a single digit number, describing whether the requirement is a

<span id="page-5-0"></span>**2.2.1 Requirement Identifier Coding**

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

7 of 38 Document ID 986: AUTOSAR\_RS\_Safety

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

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[3\]](#page-37-3).

S2S Signal to Service SG Safety Goal

PHM Platform Health Management EM Execution Management SM State Management OS Operating System PER Persistency

CM Communication Management

<span id="page-7-1"></span>UCM Update and Configuration Management

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to RS\_Safety that

**Table 3.1: Acronyms and Abbreviations**

8 of 38 Document ID 986: AUTOSAR\_RS\_Safety

<span id="page-8-0"></span>**4 Requirements Specification**

<span id="page-8-1"></span>**4.1 Top Level Safety Requirements**

<span id="page-8-2"></span>**[RS\_SAF\_00001]**{DRAFT} **Safe Execution** d

processing.

ISO26262 [\[1\]](#page-37-1)

<span id="page-8-3"></span>**[RS\_SAF\_00002]**{DRAFT} **Safe Configuration** d

ISO 26262 [\[1\]](#page-37-1)

ISO 26262 [\[1\]](#page-37-1)

requirements.

*AppliesTo:* FO

*AppliesTo:* FO

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*[00150\)](#page-35-5)*

*AppliesTo:* FO

*Supporting Material:*

This chapter contains top level safety requirements for AUTOSAR in [4.1.](#page-8-1) Functional safety requirements in [4.2](#page-10-0) are derived from these requirements. The sub-chapter [4.3](#page-16-0) contains technical safety requirements which are derived from the functional safety

*Description:* AUTOSAR shall provide supporting mechanisms to monitor the control flow and

*Rationale:* To ensure freedom from interference with respect to timing [\[1\]](#page-37-1) and data

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00012,](#page-35-3) [RS\\_Main\\_00030\)](#page-35-4)*

*Rationale:* AUTOSAR needs to provide measures and mechanisms to keep the

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00012,](#page-35-3) [RS\\_Main\\_00030\)](#page-35-4)*

<span id="page-8-4"></span>**[RS\_SAF\_00003]**{DRAFT} **Safe Update or Safe Upgrade** d

performed correctly and safe.

the entire driving cycle of the vehicle.

*Description:* AUTOSAR shall provide mechanisms to support correct configuration during

*Description:* AUTOSAR shall provide mechanisms to support correct update and upgrade of

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00012,](#page-35-3) [RS\\_Main\\_00030,](#page-35-4) [RS\\_Main\\_-](#page-35-5)*

9 of 38 Document ID 986: AUTOSAR\_RS\_Safety

multiple platform and non-platform applications with mixed criticality.

AUTOSAR supports updatability during the life cycle of the machine and therefore the platform is responsible to ensure that these updates are

configuration consistent through out the whole driving cycle of the vehicle.

manage the execution order of multiple applications with mixed safety criticality.

<span id="page-9-0"></span>**[RS\_SAF\_00004]**{DRAFT} **Safe Exchange of Information** d

vehicle is also in scope.

<span id="page-9-2"></span>**[RS\_SAF\_00005]**{DRAFT} **Detection of Data Corruption** d

ISO 26262 [\[1\]](#page-37-1)

ISO 26262 [\[1\]](#page-37-1)

<span id="page-9-1"></span>**[RS\_SAF\_00006]**{DRAFT} **Safe Storage** d

altered.

ISO 26262 [\[1\]](#page-37-1)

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

configuration is a potential source of failure.

*Description:* AUTOSAR shall provide mechanisms to detect faults and failures while

*Description:* AUTOSAR shall provide mechanisms to support safe storage for applications.

10 of 38 Document ID 986: AUTOSAR\_RS\_Safety

In a vehicle several ECUs with several software components are interrelating

processing data, communicating with other systems or system elements.

Mechanisms to detect faults and failures are required to achieve higher safety ratings and increase product quality. A list of potential failures is described in EXP\_SafetyOverview [\[4\]](#page-37-4) and ISO 26262 [\[1\]](#page-37-1). Incorrect specification or

Many applications need to store and retrieve data from persistent or volatile memory. If the Application is safety critical, data elements need to be identified correctly and the data itself shall be checked to ensure that it has not been

with each other to fulfill a goal or functionality. AUTOSAR provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with elements outside of the

<span id="page-10-1"></span>**[RS\_SAF\_00007]**{DRAFT} **Recovery upon failure** d

failures.

–

<span id="page-10-0"></span>**4.2 Functional Safety Requirements**

components.

to ensure intended functionality.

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

c*[\(RS\\_SAF\\_00001,](#page-8-2) [RS\\_SAF\\_00002\)](#page-8-3)*

*Use Case:* SUC\_02, SUC\_06

c*[\(RS\\_Main\\_00010\)](#page-35-1)*

*AppliesTo:* CP, AP

*Description:* AUTOSAR shall Monitor, detect and provide means to react on detectable

• restarting applications in case of failures • restarting a machine/ECU in case of failures

• recover last known configuration in case of update failures

<span id="page-10-2"></span>**[RS\_SAF\_10001]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe**

*Description:* AUTOSAR shall provide mechanisms to support safe initialization of software

<span id="page-10-3"></span>**[RS\_SAF\_10002]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe verification mechanisms of platform basic software modules, functionalclusters, software components, applications, services and their respective con-**

applications, services and their respective configuration data.

5

11 of 38 Document ID 986: AUTOSAR\_RS\_Safety

Note: Not with respect to cybersecurity.

Safe initialization of the underlying hardware and the AUTOSAR Adaptive Platform functional cluster and services and the application software is required

AUTOSAR shall provide mechanisms to support safe verification mechanisms of platform basic software modules, functional-clusters, software components,

Due to the random hardware failures in the memory unit the data integrity is required to be verified to ensure no loss of data has occurred over time during

operation, stand-by or powered off and has not been tampered with.

AUTOSAR expected to be capable of

4

<span id="page-11-0"></span>**[RS\_SAF\_10005]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe shutdown and termination of applications, software components, basic software**

*Description:* AUTOSAR shall provide mechanisms to support safe shutdown and termination

<span id="page-11-1"></span>**[RS\_SAF\_10006]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe transition of states in a basic software module, software component, application**

*Description:* AUTOSAR shall provide mechanisms to support safe transition of states in a

*Rationale:* AUTOSAR Adaptive Platform is responsible for managing and monitoring the

<span id="page-11-2"></span>**[RS\_SAF\_10008]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters,**

12 of 38 Document ID 986: AUTOSAR\_RS\_Safety

internal states of the application.

basic software module, software component, application or service life cycle.

of applications, software components, basic software modules and services.

Before termination of applications and services and/or shut-down of the AUTOSAR Adaptive Platform or the whole ECU, the dependent applications have to be terminated properly in the right order to prevent conflicts or failures or unexpected behavior. Ensure safe degradation, fault evacuation and fault

*AppliesTo:* FO *Dependencies:* –

**modules and services.** d

–

c*[\(RS\\_SAF\\_00002,](#page-8-3) [RS\\_SAF\\_00003\)](#page-8-4)*

containment.

*Use Case:* SUC\_01, SUC\_06

–

c*[\(RS\\_SAF\\_00001,](#page-8-2) [RS\\_SAF\\_00003\)](#page-8-4)*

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

required and properly managed and authorized resource.

<span id="page-12-0"></span>**[RS\_SAF\_10014]**{DRAFT} **AUTOSAR shall provide an interface to support safe communication for basic software module, software component, application or**

*Description:* AUTOSAR shall provide an interface to support safe communication for basic software module, software component, application or services.

elements outside of the vehicle is also in scope.

In a vehicle several ECUs with several software components are interrelating with each other to fulfill a goal or functionality. AUTOSAR Adaptive Platform

provides standardized interfaces and mechanisms to achieve safe communication between these components. Safe communication with

<span id="page-12-1"></span>**[RS\_SAF\_10027]**{DRAFT} **AUTOSAR shall provide mechanisms to prevent the**

*Description:* AUTOSAR shall provide mechanisms to prevent the loss of a valid configuration

*Rationale:* AUTOSAR Adaptive Platform should provide mechanisms to switch back to the

5

13 of 38 Document ID 986: AUTOSAR\_RS\_Safety

on either machine or vehicle level.

latest working configuration

bandwidth, peripherals (like ADC, DAC, Timer) . . .

AUTOSAR shall provide mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software

The functional clusters, applications and services of the AUTOSAR Adaptive Platform shall be ensured with adequate resources and availability to that resource in the expected time with sufficient freedom from interference. No unexpected or unhandled exception shall prevent access or delay access to a

Resources are - among other - CPU, runtime, memory consumption, net

**ules and software components.** d

components.

*Description:*

*Rationale:*

*Supporting Material:*

**services.** d

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_SAF\\_00004\)](#page-9-0)*

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

–

*Use Case:* SUC\_03, SUC\_04, SUC\_05

–

**loss of a valid configuration.** d

c*[\(RS\\_SAF\\_00001,](#page-8-2) [RS\\_SAF\\_00002,](#page-8-3) [RS\\_SAF\\_00004\)](#page-9-0)*

4

<span id="page-13-1"></span>**[RS\_SAF\_10028]**{DRAFT} **AUTOSAR shall provide mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules**

*Rationale:* Dependable scheduling is required to ensure the proper time-allocation for all the available functional-clusters, applications and services.

<span id="page-13-0"></span>**[RS\_SAF\_10030]**{DRAFT} **AUTOSAR shall provide mechanisms to support safe**

14 of 38 Document ID 986: AUTOSAR\_RS\_Safety

The AUTOSAR Adaptive Platform shall offer flow monitoring mechanisms to detect and ensure that the intended program flow of functional-clusters and services as well as for user-applications and user-services is not violated.

*Description:* AUTOSAR shall provide mechanisms to support safe program execution.

AUTOSAR shall provide mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software components.

*Use Case:* SUC\_02, SUC\_06

–

c*[\(RS\\_SAF\\_00002,](#page-8-3) [RS\\_SAF\\_00007\)](#page-10-1)*

**and software components.** d

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

**program execution.** d

*Use Case:* SUC\_01 *AppliesTo:* FO *Dependencies:* –

–

c*[\(RS\\_SAF\\_00001,](#page-8-2) [RS\\_SAF\\_00002\)](#page-8-3)*

–

*AppliesTo:* CP,AP *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_SAF\\_00001\)](#page-8-2)*

<span id="page-14-0"></span>**[RS\_SAF\_10031]**{DRAFT} **AUTOSAR shall provide mechanisms to detect pro-**

*Description:* AUTOSAR shall provide mechanisms to detect program execution time violation

<span id="page-14-1"></span>**[RS\_SAF\_10037]**{DRAFT} **AUTOSAR shall provide mechanisms to prevent unin-**

*Description:* AUTOSAR shall provide mechanisms to prevent unintended alteration of data.

<span id="page-14-2"></span>**[RS\_SAF\_10038]**{DRAFT} **AUTOSAR shall provide mechanisms to support that the safety relevant software is only updated/upgraded in a state that cannot**

*Rationale:* The update of safety critical application should be done when the car is stationary and at a safe location e.g. a parking garage.

15 of 38 Document ID 986: AUTOSAR\_RS\_Safety

AUTOSAR shall provide mechanisms to support that the safety relevant software is only updated/upgraded in a state that cannot cause a hazardous

To achieve freedom from interference in systems running applications with mixed safety criticality, protection of data against unintended alteration is

*Rationale:* All the timing constraints of the functional-clusters, applications and services

need to be supervised and monitored.

**gram execution time violation** d

*Use Case:* SUC\_01, SUC\_06

–

required.

c*[\(RS\\_SAF\\_00002,](#page-8-3) [RS\\_SAF\\_00003,](#page-8-4) [RS\\_SAF\\_00004\)](#page-9-0)*

–

**cause a hazardous situation.** d

*Use Case:* SUC\_02 *AppliesTo:* FO *Dependencies:* –

situation.

–

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_SAF\\_00001\)](#page-8-2)*

**tended alteration of data.** d

*Use Case:* SUC\_06 *AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_SAF\\_00003\)](#page-8-4)*

<span id="page-15-0"></span>**[RS\_SAF\_10039]**{DRAFT} **AUTOSAR shall support mechanisms to detect unin-**

following failure modes of the exchange of information:

• masquerade or incorrect addressing of information;

• blocking access to a communication channel *Use Case:* SW-Cs or Adaptive Applications on different ECUs, Machines or Partitions exchange safety related data, using QM communication stack

<span id="page-15-1"></span>**[RS\_SAF\_10040]**{DRAFT} **AUTOSAR shall support data recovery mechanisms.** d

16 of 38 Document ID 986: AUTOSAR\_RS\_Safety

• asymmetric information sent from a sender to multiple receivers;

• information from a sender received by only a subset of the receivers;

• repetition of information;

• corruption of information;

ISO 26262-6:2018 D.2.4[\[1\]](#page-37-1)

*Description:* AUTOSAR shall support data recovery mechanisms

c*[\(RS\\_SAF\\_00002,](#page-8-3) [RS\\_SAF\\_00003,](#page-8-4) [RS\\_SAF\\_00004\)](#page-9-0)*

*Rationale:* Applications want to recover altered data.

ISO 26262[\[1\]](#page-37-1)

• incorrect sequence of information;

• loss of information; • delay of information; • insertion of information;

There shall be a safety mechanism that detects communication errors. The

configuration and corresponding AUTOSAR basic software module). There shall be a support for all currently supported communication stacks (CAN, LIN,

To ensure safe data exchange between software components that fulfills ISO 26262-6:2018 D.2.4, while using a QM communication stack. D.2.4 defines

mechanism shall be fully built-in in AUTOSAR (including AUTOSAR

**tended alteration of data.** d

FlexRay, Ethernet).

•

*Description:*

*Rationale:*

*AppliesTo:* CP, AP

*Use Case:* SUC\_06 *AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_SAF\\_00006\)](#page-9-1)*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

<span id="page-16-1"></span>**[RS\_SAF\_10041]**{DRAFT} **AUTOSAR shall allow integrators to select and config-**

*Description:* Based on individual safety concepts, AUTOSAR integrators need to individually configure the required mechanism to fulfill the safety requirements.

<span id="page-16-2"></span>**[RS\_SAF\_10042]**{DRAFT} **AUTOSAR shall provide mechanisms to detect time**

*Description:* AUTOSAR shall provide mechanisms to detect time synchronization violations.

machines within a network and have to work collaboratively.

Some of the following requirements are extracted from the dedicated requirements specifications, the extracted requirements are not named *RS\_SAF*. The source document is mentioned within the chapter. The requirements named *RS\_SAF* are to be consolidated with the corresponsing target specification, so that this chapter does not

17 of 38 Document ID 986: AUTOSAR\_RS\_Safety

Time synchronization is a critical functionality for a distributed system where functions are deployed and data is acquired asynchronously in various

A sender is adding a timestamp within a critical message and the receiver is 'running behind' and cannot detect the message delay if time-synchronization is not working properly An important information from a sensor needs to be timestamped so that the information can be processed and fused with other

freely select the set of mechanisms to be deployed.

The AUTOSAR Platform is designed to be used in various applications. It is possible that for specific applications, a particular type of fault will not occur. Therefore, it is reasonable to have the configurability such that integrators may

A hi-level design change or new information requires a different communication

protection mechanism. An integrator can select the proper protection by

**ure the set of safety mechanisms to detect communication faults.** d

changing the manifest or description file.

data sources within the time domain.

contain any own requirements in the upcoming releases anymore.

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

–

<span id="page-16-0"></span>**4.3 Technical Safety Requirements**

*Dependencies:* –

c*[\(RS\\_SAF\\_00004\)](#page-9-0)*

*AppliesTo:* CP, AP

–

c*[\(RS\\_SAF\\_00004,](#page-9-0) [RS\\_SAF\\_00005\)](#page-9-2)*

**synchronization violations.** d

*Dependencies:* –

**[RS\_HM\_09125]**{DRAFT} **Health Monitoring shall provide an Alive Supervision** d

*Description:* Health Monitoring shall check if the frequency of reaching a given Checkpoint in

*Use Case:* A safety critical application with alive supervision get stuck at some point in

c*[\(RS\\_Main\\_00001,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00340,](#page-0-0) [RS\\_SAF\\_-](#page-14-0)*

**[RS\_HM\_09222]**{DRAFT} **Health Monitoring shall provide a Logical Supervision** d

reached so that the join is performed

*Rationale:* To detect if the sequence in the execution is the same as specified/designed.

*Use Case:* Supervision of any software components: application software components or platform components (e.g. execution manager, state manager).

c*[\(RS\\_Main\\_00001,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00340,](#page-0-0) [RS\\_SAF\\_-](#page-11-0)*

18 of 38 Document ID 986: AUTOSAR\_RS\_Safety

branches shall be entered

time during execution. HM detects that the supervised application is not alive.

Health Monitoring shall check if the sequence of Checkpoints in a Supervised Entity at runtime is the same as the one that is specified. This shall include:

• start of if/else branch (decision node): exactly one of the code branches shall be entered, the choice is runtime-specific depending on logical

• end of if/else branch (merge node): exactly one of the branches shall be

• fork of the flow into concurrent execution (fork node): all concurrent

• join of the flow of concurrent execution (join node): all concurrent branches shall be reached so that the join is performed.

a Supervised Entity matches specified limits. *Rationale:* To detect if a periodic function is executed periodically according to

specification/design.

condition

<span id="page-17-0"></span>**4.3.1 AUTOSAR Foundation**

*AppliesTo:* CP, AP

*Dependencies:* –

*Supporting Material:*

*Description:*

*AppliesTo:* CP, AP

–

*[10005,](#page-11-0) [RS\\_SAF\\_10006,](#page-11-1) [RS\\_SAF\\_10030\)](#page-13-0)*

*Dependencies:* –

*Supporting Material:*

*[10031\)](#page-14-0)*

<span id="page-17-1"></span>**4.3.1.1 Health Monitoring (HM)**

–

**[RS\_HM\_09235]**{DRAFT} **Health Monitoring shall provide a Deadline Supervision**

c*[\(RS\\_Main\\_00001,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00340,](#page-0-0) [RS\\_SAF\\_-](#page-14-0)*

**[RS\_PHM\_00115]**{DRAFT} **If supervision of State Management fails then Platform**

*Use Case:* SM is managing a safety critical application. Supervision of SM fails and is detected by PHM. PHM shall trigger a watchdog reset.

**[RS\_PHM\_00116]**{DRAFT} **If supervision of Execution Management fails then**

*Use Case:* EM is managing safety critical applications and supervision of EM fails and is detected by PHM. PHM shall trigger a watchdog reset. 5

19 of 38 Document ID 986: AUTOSAR\_RS\_Safety

Execution Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

State Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

<span id="page-18-1"></span>**4.3.2.1 Functional Cluster: Platform Health Management (PHM)**

**Health Management shall trigger a watchdog reset.** d

c*[\(RS\\_SAF\\_10006,](#page-11-1) [RS\\_SAF\\_10030,](#page-13-0) [RS\\_SAF\\_10005\)](#page-11-0)*

**Platform Health Management shall trigger a watchdog reset.** d

Checkpoint never arrives.

*Rationale:* To detect timeouts or loss of deadlines.

the violation.

–

<span id="page-18-0"></span>**4.3.2 AUTOSAR AdaptivePlatform**

Health Monitoring shall check if the elapsed time between two Checkpoints is within the specified min and max limits, including the detection if the second

A safety critical application is developed to reach specific checkpoints in a defined time window and is suddenly not behaving as intended. PHM detects

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* SM

*[10031\)](#page-14-0)*

*AppliesTo:* CP, AP

*Dependencies:* –

4

**[RS\_PHM\_00117]**{DRAFT} **Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other than Execution Management and State Management fails.** d

than Execution Management and State Management fails. *Rationale:* Recovery actions are coordinated in SM, the failures shall be reported to SM

**[RS\_EM\_00002]**{DRAFT} **Execution Management shall set-up one process for**

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00049,](#page-0-0) [RS\\_Main\\_00080,](#page-0-0) [RS\\_Main\\_00320,](#page-0-0) [RS\\_Main\\_-](#page-35-5)*

20 of 38 Document ID 986: AUTOSAR\_RS\_Safety

For each instance of an Executable, Execution Management shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

*Use Case:* PHM supervises a safety critical application. This application fails. PHM

except if SM or EM themselves fail.

detects the issue and reports to SM.

<span id="page-19-0"></span>**4.3.2.2 Functional Cluster: Execution Management (EM)**

Execution Manifest.

*Rationale:* Isolation of Executable instances from each other.

*Use Case:* Safety and security related Applications require isolation.

**the execution of each Modelled Process.** d

Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other

*Dependencies:* EM

c*[\(RS\\_SAF\\_10006,](#page-11-1) [RS\\_SAF\\_10030,](#page-13-0) [RS\\_SAF\\_10005\)](#page-11-0)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_SAF\\_10005,](#page-11-0) [RS\\_SAF\\_10006\)](#page-11-1)*

–

*[00150,](#page-35-5) [RS\\_Main\\_00420,](#page-0-0) [RS\\_SAF\\_10037\)](#page-14-1)*

**[RS\_EM\_00005]**{DRAFT} **Execution Management shall support the configura-**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

c*[\(RS\\_Main\\_00002,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00106,](#page-0-0) [RS\\_Main\\_00340,](#page-0-0) [RS\\_Main\\_-](#page-35-5)*

**[RS\_EM\_00008]**{DRAFT} **Execution Management shall support the binding of**

Execution Management shall allow the binding of threads to specific set of processor cores based on configuration in the Execution Manifest. The

**all threads of a given process to a specified set of processor cores.** d

binding granularity shall be at process level.

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism.

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00050,](#page-0-0) [RS\\_Main\\_00106,](#page-0-0) [RS\\_Main\\_00320,](#page-0-0) [RS\\_Main\\_-](#page-0-0)*

**[RS\_EM\_00009]**{DRAFT} **Execution Management shall ensure it is the sole en-**

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00049,](#page-0-0) [RS\\_Main\\_00150,](#page-35-5) [RS\\_SAF\\_-](#page-10-2)*

21 of 38 Document ID 986: AUTOSAR\_RS\_Safety

shall prevent such child processes from directly starting other processes.

required isolation of temporal and spatial properties. Only Execution

Execution Management needs full control of starting applications to ensure

*Description:* Execution Management is responsible for starting child processes and

*Use Case:* Segregation between applications with different safety and/or security

Management shall start processes.

Based on the Execution Manifest, Execution Management shall allocate OS resources to the process. The allocation shall be possible for

**tion of OS resource budgets for process and groups of processes.** d

single process and groups of processs.

*Rationale:* Real-time guarantees shall be defined

ulimit.

–

–

*[00501,](#page-0-0) [RS\\_Main\\_00150,](#page-35-5) [RS\\_SAF\\_10008\)](#page-11-2)*

properties.

–

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*[10001,](#page-10-2) [RS\\_SAF\\_10008\)](#page-11-2)*

*Dependencies:* –

**tity starting processes.** d

*Dependencies:* –

*[00150,](#page-35-5) [RS\\_SAF\\_10008\)](#page-11-2)*

**[RS\_EM\_00050]**{DRAFT} **Execution Management shall perform Machine-wide**

*Description:* Execution Management shall provide an API for a process to register its activities for being able to coordinate their execution.

necessary Machine-wide view for the coordination.

**[RS\_EM\_00053]**{DRAFT} **Execution Management shall provide APIs to the pro-**

**cess to support deterministic redundant execution of processes.** d

*Use Case:* Redundant execution of activities to implement software lockstep

redundant execution of processes.

*Description:* Execution Management shall provide APIs to support deterministic

Usage of computation resources within the running processes shall be managed in the Machine to ensure that activities can be coordinated across processes. Registration enables Execution Management to form the

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

Algorithms in processes can be time-triggered. The OS needs to provide mechanisms to allow the time-triggered execution of applications. The triggers

execution shall guarantee deterministic, i.e. reproducible results.

**[RS\_EM\_00113]**{DRAFT} **Execution Management shall support time-triggered**

need to contain at least external timers, but are not limited to.

22 of 38 Document ID 986: AUTOSAR\_RS\_Safety

*Description:* Execution Management shall facilitate time-triggered periodic execution.

*Use Case:* Redundant execution of activities to implement software lockstep

*Rationale:* Coordinated scheduling of activities across Executables.

**coordination of processes.** d

–

c*[\(RS\\_Main\\_00460,](#page-0-0) [RS\\_SAF\\_10008\)](#page-11-2)*

–

–

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00501,](#page-0-0) [RS\\_SAF\\_10028\)](#page-13-1)*

c*[\(RS\\_Main\\_00010,](#page-35-1) [RS\\_Main\\_00501,](#page-0-0) [RS\\_SAF\\_10028\)](#page-13-1)*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**execution.** d

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

**[RS\_EM\_00151]**{DRAFT} **Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported**

*Description:* Execution Management shall be implemented at least according the highest

implemented with an ASIL C.

<span id="page-22-0"></span>**4.3.2.3 Functional Cluster: State Management (SM)**

implemented with an ASIL C.

safety integrity level from any process that is supported on the platform.

execute the ASIL C, B and the QM application, therefore EM shall be

**[RS\_SM\_00600]**{DRAFT} **State Management shall be implemented at least according to the highest safety integrity level from any process that is managed by**

*Description:* State Management shall be implemented at least according to the highest

EM manages process instantiation and termination of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by EM in the system

An ASIL C, B and QM Application is running on the adaptive Platform. EM shall

safety integrity level from any process that is managed by State Management.

An ASIL C, B and QM Application is running on the adaptive Platform. SM shall

SM manages state changes and recovery actions of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by SM in the system

manage the ASIL C, B and the QM application, therefore SM shall be

23 of 38 Document ID 986: AUTOSAR\_RS\_Safety

**on the platform.** d

*AppliesTo:* AP

*Dependencies:* EM

c*[\(RS\\_SAF\\_10001\)](#page-10-2)*

**State Management.** d

*AppliesTo:* AP

*Dependencies:* SM

c*[\(RS\\_SAF\\_10001\)](#page-10-2)*

–

*Rationale:*

*Use Case:*

*Supporting Material:*

–

*Rationale:*

*Use Case:*

*Supporting Material:*

**[RS\_SM\_00601]**{DRAFT} **State Management shall coordinate recovery actions.** d

application or even ECU reset) should be triggered.

*Use Case:* PHM supervises a safety critical application. This application fails. PHM

<span id="page-23-1"></span>**[RS\_SAF\_21401]**{DRAFT} **The OS shall support a mechanism that prevents starvation of applications or processes on the basis of CPU usage (under the respect**

*Use Case:* A QM application and a ASIL B application are executed on the same core. OS

24 of 38 Document ID 986: AUTOSAR\_RS\_Safety

State Management is a central functional cluster to which Platform Health Management reports supervision failures and State Management decides which recovery action (e.g. functional group state change, notification to a safe

detects the issue and reports to SM. SM coordinates the error recovery actions.

The OS shall support a mechanism that prevents starvation of applications or

To achieve freedom from interference it is necessary to prevent processes from being adversely affected by other processes that are consuming of excessive

ensures the defined amount of execution time for safety relevant application.

processes on the basis of CPU usage (under the respect of available

*Description:* State Management shall coordinate recovery actions.

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* AP *Dependencies:* OS

*AppliesTo:* AP

*Dependencies:* SM, PHM

–

c*[\(RS\\_SAF\\_10005,](#page-11-0) [RS\\_SAF\\_10006\)](#page-11-1)*

<span id="page-23-0"></span>**4.3.2.4 Operating System (OS)**

resources).

resources.

c*[\(RS\\_SAF\\_10008,](#page-11-2) [RS\\_SAF\\_10028,](#page-13-1) [RS\\_SAF\\_10031\)](#page-14-0)*

–

**of available resources).** d

<span id="page-24-0"></span>**[RS\_SAF\_21402]**{DRAFT} **The OS shall support resource reservation for memory in the interval [min,max]. If max is not specified it shall be considered as**

<span id="page-24-1"></span>**[RS\_SAF\_21403]**{DRAFT} **Operating System shall ensure that only allowed mem-**

*Description:* Operating System shall ensure that only allowed memory accesses are made.

25 of 38 Document ID 986: AUTOSAR\_RS\_Safety

[min,max]. If max is not specified it shall be considered as unlimited.

adversely affecting other processes, through consumption of excessive resources. To this end the OS mechanisms to configure minimum guarantees on available memory are necessary. Optionally a maximum can be configured if not specified the process can consume all memory that is not otherwise

To achieve freedom from interference it is necessary to prevent processes from

A QM application and a ASIL application are executed on the same machine. OS is ensuring all applications are only getting the defined amount of memory

To achieve freedom from interference it is necessary to prevent processes from

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from changing the memory assigned to the

adversely affected other processes. Access to private memory which is reserved for a process shall be protected against un-allowed accesses from

*Description:* The OS shall support resource reservation for memory in the interval

**unlimited.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP *Dependencies:* OS

c*[\(RS\\_SAF\\_10008\)](#page-11-2)*

–

*AppliesTo:* AP *Dependencies:* OS

c*[\(RS\\_SAF\\_10008\)](#page-11-2)*

**ory accesses are made.** d

reserved.

allocated.

other processes.

safety critical application.

–

<span id="page-25-0"></span>**4.3.2.5 Functional Cluster: Persistency (PER)**

*Rationale:* Applications need to be sure to read valid data.

*Rationale:* Applications want to recover corrupted data.

corrupted data.

mechanisms.

–

c*[\(RS\\_Main\\_00011,](#page-35-2) [RS\\_SAF\\_10039\)](#page-15-0)*

**if persistent data was corrupted** d

–

c*[\(RS\\_Main\\_00011,](#page-35-2) [RS\\_SAF\\_10040\)](#page-15-1)*

**in persistent memory** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

**[RS\_PER\_00008]**{DRAFT} **Persistency shall support detection of data corruption**

granularity of redundancy are subject to configuration.

**[RS\_PER\_00009]**{DRAFT} **Persistency shall support data recovery mechanisms**

notification of the application in case recovery took place.

26 of 38 Document ID 986: AUTOSAR\_RS\_Safety

*Use Case:* If corruption of persistent data was detected it shall be possible to recover

Persistency shall support detection of data corruption in persistently stored data. The corruption may be caused by systematic or random failures. To be able to detect corrupted data, some redundancy is needed, which can be anything from a checksum to a full copy. The actual mechanisms and the

Notification to an Adaptive Application or functional cluster in case of corrupted

Persistency shall support a recovery mechanism if corruption of persistently stored data was detected. To be able to recover corrupted data, a redundant copy of the data is needed. The actual mechanisms and the granularity of redundancy are subject to configuration. Persistency shall also support a

data in persistent memory, which is essential for safety use cases. The detection of data corruption is also necessary to support data recovery

<span id="page-26-0"></span>**4.3.2.6 Functional Cluster: Communication Management (CM)**

**ecuted behind the event API.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*[10014\)](#page-12-0)*

*Dependencies:* –

*Dependencies:* –

[\[5\]](#page-37-5)

**[RS\_CM\_00223]**{DRAFT} **The Communication Management shall protect the transmission of events using E2E protocol. The E2E Protection has to be ex-**

*Description:* Application developers shall be able to have an E2E-protected event-based

application which failure modes are to be detected.

It shall be ensured that communication failure modes introduced by the

communication bus (on the E2E-protected serialized data) which are detectable by the E2E protocol are detected by Communication Management.Note: It depends on the used communication type (periodic/ non-periodic) and the

Application "A" receives an E2E-protected speed (as a part of an event). In case of a corruption or a loss, this is detected by a periodic polling by application and by E2E checks (CRC and a stuck-at counter), reported by Communication Management by E2E result. As a result, the application could

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the event data is identical

The provided E2E information shall be, for each event in the queue: E2E status, E2E state, and the sample. Note that in case applications are triggered, there may be a need of an application-level detection of timeouts. This is because in case of delay or loss, the event will not arrive and E2E check will not

enforce the safe state of its function, e.g. refusing to open tail gate.

**[RS\_CM\_00224]**{DRAFT} **The communication management shall provide the E2E**

*Description:* The communication management shall provide the E2E information of the

*Use Case:* Application "A" polls gets invalid E2E check result and as a result it switches to

c*[\(RS\\_Main\\_01002,](#page-0-0) [RS\\_Main\\_00060,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_SAF\\_10039,](#page-15-0) [RS\\_SAF\\_-](#page-12-0)*

27 of 38 Document ID 986: AUTOSAR\_RS\_Safety

for safety-related and non-safety-related data.

communication, regardless of the bus used.

c*[\(RS\\_Main\\_01002,](#page-0-0) [RS\\_Main\\_00060,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_SAF\\_10039\)](#page-15-0)*

**information of the received event to the application.** d

a safe state.

be performed.

received event to the application.

**[RS\_CM\_00400]**{DRAFT} **Communication Management shall protect the trans-**

*Description:* Communication Management shall, transparent to the application, protect the

It shall be ensured that communication failure modes introduced by the

communication bus (on the E2E-protected serialized request or response data) which are detectable by the E2E protocol are detected at the client side by Communication Management. Note: It depends on the used communication type (periodic/ non-periodic) and the application which failure modes are to be

In case of reception of invalid E2E check result, the application shall be able to propagate detected E2E failure modes to the response data provided to the client. The access to the request data is identical for safety-related and

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the same

The provided E2E information shall be E2E status, E2E state and object data.

Communication management shall provide an interface to detect delayed service responses at the client side by supervision of a predefined response

transmission of methods using E2E protocol.

*Use Case:* E2E protected method calls in client-server based communication

c*[\(RS\\_Main\\_01002,](#page-0-0) [RS\\_Main\\_00060,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_SAF\\_10039\)](#page-15-0)*

**information of the received method call to the application.** d

non-safety-related data.

**sion of a predefined response deadline.** d

deadline.

related error reaction.

received method call to the application.

**[RS\_CM\_00401]**{DRAFT} **The communication management shall provide the E2E**

*Description:* The communication management shall provide the E2E information of the

invalid E2E data are added to the response data

c*[\(RS\\_Main\\_01002,](#page-0-0) [RS\\_Main\\_00060,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_SAF\\_10039,](#page-15-0) [RS\\_SAF\\_-](#page-12-0)*

**[RS\_CM\_00403]**{DRAFT} **Communication management shall provide an interface to detect delay of E2E protected service responses at the client side by supervi-**

*Rationale:* A delayed response shall be detected and the application can apply a safety

*Use Case:* Client is sending a method call. Client is awaiting the response within 300ms. After reaching the deadline the fault is detected at client side. 5

28 of 38 Document ID 986: AUTOSAR\_RS\_Safety

**mission of methods using E2E protocol.** d

detected.

[\[5\]](#page-37-5)

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*[10014\)](#page-12-0)*

*Dependencies:* –

*Dependencies:* –

4

c*[\(RS\\_Main\\_01002,](#page-0-0) [RS\\_Main\\_00060,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_SAF\\_10039,](#page-15-0) [RS\\_SAF\\_-](#page-12-0)*

**[RS\_CM\_00404]**{DRAFT} **The communication management shall provide the E2E**

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the response data is

Note, there may be a need of an application-level monitoring of a deadline to

*Description:* The communication management shall provide the E2E information of the

identical for safety-related and non-safety-related data. *Use Case:* Application "A" requests a method call and receives with the response an

invalid E2E check result and as a result it switches to a safe state.

c*[\(RS\\_Main\\_01002,](#page-0-0) [RS\\_Main\\_00060,](#page-0-0) [RS\\_Main\\_00010,](#page-35-1) [RS\\_SAF\\_10039,](#page-15-0) [RS\\_SAF\\_-](#page-12-0)*

**[RS\_UCM\_00008]**{DRAFT} **[UCM](#page-7-1) shall support a recovery mechanism in case of**

*Description:* [UCM](#page-7-1) shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Rationale:* A failed update shall not result in a loss of desired functionality of the AUTOSAR

*Use Case:* After a failed remote update the AUTOSAR Adaptive Platform recovers to

29 of 38 Document ID 986: AUTOSAR\_RS\_Safety

c*[\(RS\\_Main\\_00150,](#page-35-5) [RS\\_Main\\_00503,](#page-0-0) [RS\\_Main\\_00011,](#page-35-2) [RS\\_SAF\\_10027\)](#page-12-1)*

<span id="page-28-0"></span>**4.3.2.7 Functional Cluster: Update and Configuration Management (UCM)**

**information of the method response to the application.** d

stop waiting for a response.

Adaptive Platform.

the previous system state.

method response to the application.

*Dependencies:* –

–

*Supporting Material:*

*[10014\)](#page-12-0)*

*Rationale:*

*Supporting Material:*

*[10014\)](#page-12-0)*

*Dependencies:* –

**failed activation** d

*Supporting Material:*

*Dependencies:* [\[RS\\_UCM\\_00021\]](#page-0-0)

–

**[RS\_UCM\_00012]**{DRAFT} **[UCM](#page-7-1) shall check the consistency of transferred Soft-**

**[RS\_UCM\_00027]**{DRAFT} **[UCM](#page-7-1) shall be able to safely recover from unexpected**

*Rationale:* [UCM](#page-7-1) shall make sure that software should not be started up into inconsistent

**[RS\_UCM\_00030]**{DRAFT} **[UCM](#page-7-1) shall be able to verify the updated software during**

*Rationale:* [UCM](#page-7-1) shall declare activation to be successful only after it detects that Execution

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

30 of 38 Document ID 986: AUTOSAR\_RS\_Safety

*Description:* [UCM](#page-7-1) shall require the updated software to be executed and verified before declaring that SW was successfully activated.

Manager can execute the software successfully.

the Platform Health Manager.

To detect possible errors which might have occurred during creation of the Software Package, [UCM](#page-7-1) shall check that provided Software Package

At startup, [UCM](#page-7-1) shall be able to identify if some action was interrupted and exited in an uncontrolled way and needs to be reverted or finished to return the

After unexpected reset or crash [UCM](#page-7-1) shall identify that there was an interruption while an action was on going and [UCM](#page-7-1) shall handle this by reverting or by

*Description:* [UCM](#page-7-1) shall check the consistency of the received Software Package. *Rationale:* AUTOSAR Adaptive Platform shall make sure that the Software

Package can be installed safely.

meta-data and content match.

software into the previous state

finishing the unfinished action.

and not updatable state

c*[\(RS\\_Main\\_00150,](#page-35-5) [RS\\_Main\\_00503,](#page-0-0) [RS\\_SAF\\_10027\)](#page-12-1)*

c*[\(RS\\_Main\\_00150,](#page-35-5) [RS\\_Main\\_00503,](#page-0-0) [RS\\_SAF\\_10002\)](#page-10-3)*

c*[\(RS\\_Main\\_00150,](#page-35-5) [RS\\_Main\\_00503,](#page-0-0) [RS\\_SAF\\_10039\)](#page-15-0)*

**ware Package** d

*Dependencies:* –

–

–

–

*Use Case:*

*Supporting Material:*

**interruption.** d

*Description:*

*Use Case:*

*Supporting Material:*

**activation** d

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

**[RS\_UCM\_00035]**{DRAFT} **UCM Master shall coordinate software update in a ve-**

*Description:* UCM Master is responsible of coordinating the distribution and processing of

**[RS\_UCM\_00037]**{DRAFT} **UCM Master shall ensure it is safe to perform any**

<span id="page-30-2"></span>**[RS\_SAF\_31101]**{DRAFT} **Watchdog Manager inherits highest safety integrity**

*Description:* Watchdog Manager shall inherit at least the highest safety integrity level from any Software Component that is running on the platform.

5

31 of 38 Document ID 986: AUTOSAR\_RS\_Safety

Watchdog Manager is responsible for ensuring part of the safe execution of safety relevant software components/applications, it should at least be

developed with the highest ASIL as the software component/application that is

*Description:* UCM Master shall start any update, removal or install of Software

*Rationale:* Software Package can have big or no impact on vehicle safety

have to consider vehicle safety.

<span id="page-30-1"></span>**4.3.3.1 Basic Software: Watchdog Manager (WDGM)**

being supervised.

There could be dependencies between Machines or ECUs that shall be

resolved by a central entity in the vehicle and that require specific processing or

Packages depending of safety requirements and kind of Software Package

Performing an update of autonomous driving features will require for instance to have vehicle standing still, closed doors, etc. but a simple service might not

Software Packagess in several ECUs

*Use Case:* Complete vehicle Electronic Control Units update

**hicle across multiple Electronic Control Units** d

activation ordering

c*[\(RS\\_Main\\_00011,](#page-35-2) [RS\\_Main\\_00503,](#page-0-0) [RS\\_SAF\\_10027\)](#page-12-1)*

–

–

c*[\(RS\\_Main\\_00011,](#page-35-2) [RS\\_SAF\\_10038\)](#page-14-2)*

<span id="page-30-0"></span>**4.3.3 AUTOSAR ClassicPlatform**

**level from Software Component.** d

**modification to the vehicle** d

*Rationale:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

4

implemented with an ASIL C.

<span id="page-31-1"></span>**[RS\_SAF\_31102]**{DRAFT} **Watchdog Manager monitors aliveness.** d

<span id="page-31-0"></span>**[RS\_SAF\_31103]**{DRAFT} **Watchdog Manager monitors control flow.** d

components/applications and modules.

<span id="page-31-2"></span>**[RS\_SAF\_31104]**{DRAFT} **Watchdog Manager monitors deadline.** d

minimum and maximum configured time limits.

5

32 of 38 Document ID 986: AUTOSAR\_RS\_Safety

the control flow violation.

c*[\(RS\\_SAF\\_10005,](#page-11-0) [RS\\_SAF\\_10006,](#page-11-1) [RS\\_SAF\\_10030\)](#page-13-0)*

*Description:* Watchdog Manager shall monitor the control flow of safety relevant software

*Rationale:* Logical Supervision is one of the mechanisms of Watchdog Manager by which

it monitors safety relevant software components/applications and modules.

A safety relevant functionality is developed to follow a specific control flow and is suddenly not following the intended sequence. Watchdog Manager detects

Watchdog Manager shall monitor that the duration between the checkpoints of safety relevant software components/applications and modules are within the

components/applications and modules.

*Description:* Watchdog Manager shall monitor the aliveness of safety relevant software

*Rationale:* Alive Supervision is one of the mechanisms of Watchdog Manager by which it

monitors safety relevant software components/applications and modules.

A safety critical functionality with alive supervision gets stuck at some point in time during execution. WdgM detects that the supervised application is not

An ASIL C, B and QM Application is running on the Classic Platform. WdgM shall supervise the ASIL C and B application, therefore WdgM shall be

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

*AppliesTo:* CP

*Dependencies:* WdgIf, Wdg Drv

–

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10031\)](#page-14-0)*

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10001\)](#page-10-2)*

*Dependencies:* WdgIf, Wdg Drv

–

alive.

*Dependencies:* WdgIf, Wdg Drv

–

4

A safety critical application is developed to reach specific checkpoints in a defined time window and is suddenly not behaving as intended. WdgM detects

To achieve freedom from interference it is necessary to prevent applications from adversely affecting other applications. Access to private memory which is reserved for applications shall be protected against un-allowed write accesses

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from changing the memory assigned to the

The Operating System shall not allow a timing fault in any application to

• exceeding a statically/pre-runtime specified arrival rate

*Rationale:* A timing fault in one application might trigger a chain of timing faults and this

5

33 of 38 Document ID 986: AUTOSAR\_RS\_Safety

• exceeding a statically/pre-runtime specified execution time budget • exceeding a statically/pre-runtime specified blocking time budget

A QM application and a ASIL application are executed on the same machine. OS prevents the QM application from propagating its delay to the safety critical

*Rationale:* Deadline Supervision is one of the mechanisms of Watchdog Manager by which it monitors safety relevant functionalities.

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10037\)](#page-14-1)*

*Dependencies:* OSEK OS

–

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10031\)](#page-14-0)*

*Dependencies:* WdgIf, Wdg Drv

–

the violation.

<span id="page-32-0"></span>**4.3.3.2 Basic Software: Operating System (OS)**

from other applications.

safety critical application.

shall be prevented.

application.

<span id="page-32-1"></span>**[RS\_SAF\_31202]**{DRAFT} **Timing Protection of Applications** d

propagate. A timing fault may be caused by

<span id="page-32-2"></span>**[RS\_SAF\_31201]**{DRAFT} **Memory Protection of Applications** d

*Description:* The Operating System shall prevent applications from performing write accesses outside their assigned memory regions

4

<span id="page-33-2"></span>**[RS\_SAF\_31301]**{DRAFT} **E2E Protection with E2E Transformer and E2E Library**

Communication Service, E2E Transformer and E2E Library shall provide mechanisms for detection of errors during the exchange of information among software components, by considering all faults listed in the ISO standard (ISO

**The Result of the E2E check needs to be published to the application.** If E2E Transformer is used RTE Interfaces need to be developed according to

This requirement is created initially to fulfill the goal of AUTOSAR in supporting the development of safety-related systems by offering safety measures and mechanisms. As users may build project-specific applications, it is only

possible for AUTOSAR to provide the safe exchange of information. ISO 26262 is mentioned and to be followed, as it is the international standard for functional

the same ASIL Level as the Application and data being transformed.

Two ASIL rated applications on different control devices shall exchange information through a component (HW or SW) with a lower rated ASIL. E2E Transformer and E2E Library shall support safety mechanisms like a counter, a

checksum and a timestamp to allow the ASIL applications or the E2E Transformer and E2E Library implementations to detect and ensure that the

information has been transmitted correctly, in time and in-order.

<span id="page-33-1"></span>**[RS\_SAF\_31302]**{DRAFT} **Allow integrators to configure safety mechanisms to**

5

34 of 38 Document ID 986: AUTOSAR\_RS\_Safety

safety mechanisms to detect communication faults.

Communication Service, E2E Transformer and E2E Library shall, based on individual safety concepts, allow integrators to select and configure the set of

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10031\)](#page-14-0)*

<span id="page-33-0"></span>**4.3.3.3 E2E Protection**

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*AppliesTo:* CP

–

c*[\(RS\\_SAF\\_10014,](#page-12-0) [RS\\_SAF\\_10037\)](#page-14-1)*

**detect communication faults** d

d

*Dependencies:* OSEK OS

–

26262:6-2018 D.2.4).

*Dependencies:* E2E Library, E2E Transformer, RTE, SWC

safety of E/E systems for automotive.

4

35 of 38 Document ID 986: AUTOSAR\_RS\_Safety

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

*AppliesTo:* CP

c*[\(RS\\_SAF\\_10001\)](#page-10-2)*

–

The following table references the requirements specified in [\[6\]](#page-37-6) and links to the fulfill-

<span id="page-35-1"></span>**Feature Description Satisfied by [RS\_Main\_00010]** Safety Mechanisms [\[RS\\_SAF\\_00001\]](#page-8-2)

<span id="page-35-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_SAF\\_00001\]](#page-8-2)

<span id="page-35-3"></span>**[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_SAF\\_00001\]](#page-8-2)

<span id="page-35-4"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_SAF\\_00001\]](#page-8-2)

reallocation of AUTOSAR Application Software

**[RS\_SAF\_00001]** Safe Execution [\[RS\\_SAF\\_10001\]](#page-10-2)

**[RS\_SAF\_00002]** Safe Configuration [\[RS\\_SAF\\_10001\]](#page-10-2)

**[RS\_SAF\_00003]** Safe Update or Safe Upgrade [\[RS\\_SAF\\_10002\]](#page-10-3)

**[RS\_SAF\_00004]** Safe Exchange of Information [\[RS\\_SAF\\_10008\]](#page-11-2)

**[RS\_SAF\_00005]** Detection of Data Corruption [\[RS\\_SAF\\_10041\]](#page-16-1) **[RS\_SAF\_00006]** Safe Storage [\[RS\\_SAF\\_10040\]](#page-15-1) **[RS\_SAF\_00007]** Recovery upon failure [\[RS\\_SAF\\_10027\]](#page-12-1)

36 of 38 Document ID 986: AUTOSAR\_RS\_Safety

<span id="page-35-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-35-0"></span>**5 Requirements Tracing**

ment of these.

AUTOSAR FO R22-11

[\[RS\\_SAF\\_00002\]](#page-8-3) [\[RS\\_SAF\\_00003\]](#page-8-4) [\[RS\\_SAF\\_00004\]](#page-9-0) [\[RS\\_SAF\\_00005\]](#page-9-2) [\[RS\\_SAF\\_00006\]](#page-9-1) [\[RS\\_SAF\\_00007\]](#page-10-1)

[\[RS\\_SAF\\_00002\]](#page-8-3) [\[RS\\_SAF\\_00003\]](#page-8-4) [\[RS\\_SAF\\_00004\]](#page-9-0)

[\[RS\\_SAF\\_00002\]](#page-8-3) [\[RS\\_SAF\\_00003\]](#page-8-4) [\[RS\\_SAF\\_00004\]](#page-9-0)

[\[RS\\_SAF\\_00002\]](#page-8-3) [\[RS\\_SAF\\_00003\]](#page-8-4) [\[RS\\_SAF\\_00004\]](#page-9-0)

[\[RS\\_SAF\\_00003\]](#page-8-4)

[\[RS\\_SAF\\_10005\]](#page-11-0) [\[RS\\_SAF\\_10008\]](#page-11-2) [\[RS\\_SAF\\_10028\]](#page-13-1) [\[RS\\_SAF\\_10030\]](#page-13-0) [\[RS\\_SAF\\_10031\]](#page-14-0)

[\[RS\\_SAF\\_10002\]](#page-10-3) [\[RS\\_SAF\\_10008\]](#page-11-2) [\[RS\\_SAF\\_10027\]](#page-12-1) [\[RS\\_SAF\\_10028\]](#page-13-1) [\[RS\\_SAF\\_10037\]](#page-14-1) [\[RS\\_SAF\\_10039\]](#page-15-0)

[\[RS\\_SAF\\_10005\]](#page-11-0) [\[RS\\_SAF\\_10037\]](#page-14-1) [\[RS\\_SAF\\_10038\]](#page-14-2) [\[RS\\_SAF\\_10039\]](#page-15-0)

[\[RS\\_SAF\\_10014\]](#page-12-0) [\[RS\\_SAF\\_10037\]](#page-14-1) [\[RS\\_SAF\\_10039\]](#page-15-0) [\[RS\\_SAF\\_10041\]](#page-16-1) [\[RS\\_SAF\\_10042\]](#page-16-2)

**[RS\_SAF\_10001]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10008]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10014]** AUTOSAR shall provide an interface to support

**[RS\_SAF\_10028]** AUTOSAR shall provide mechanisms to support

**[RS\_SAF\_10030]** AUTOSAR shall provide mechanisms to support safe program execution.

**[RS\_SAF\_10031]** AUTOSAR shall provide mechanisms to detect

**[RS\_SAF\_10037]** AUTOSAR shall provide mechanisms to prevent unintended alteration of data.

program execution time violation

service life cycle.

services.

safe initialization of software components.

safe transition of states in a basic software module, software component, application or

safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software components.

safe communication for basic software module, software component, application or services.

dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software components.

37 of 38 Document ID 986: AUTOSAR\_RS\_Safety

safe shutdown and termination of applications, software components, basic software modules and AUTOSAR FO R22-11

[\[RS\\_SAF\\_31101\]](#page-30-2) [\[RS\\_SAF\\_31302\]](#page-33-1)

[\[RS\\_SAF\\_31103\]](#page-31-0)

[\[RS\\_SAF\\_31103\]](#page-31-0)

[\[RS\\_SAF\\_21401\]](#page-23-1) [\[RS\\_SAF\\_21402\]](#page-24-0) [\[RS\\_SAF\\_21403\]](#page-24-1)

[\[RS\\_SAF\\_31301\]](#page-33-2)

[\[RS\\_SAF\\_21401\]](#page-23-1)

[\[RS\\_SAF\\_31103\]](#page-31-0)

[\[RS\\_SAF\\_21401\]](#page-23-1) [\[RS\\_SAF\\_31102\]](#page-31-1) [\[RS\\_SAF\\_31104\]](#page-31-2) [\[RS\\_SAF\\_31202\]](#page-32-1)

[\[RS\\_SAF\\_31201\]](#page-32-2) [\[RS\\_SAF\\_31301\]](#page-33-2)

<span id="page-37-0"></span>**6 References**

<span id="page-37-3"></span>[3] Glossary

<http://www.iso.org>

<span id="page-37-5"></span>[5] Requirements on E2E AUTOSAR\_RS\_E2E

<span id="page-37-6"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-37-2"></span>[2] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-37-4"></span>[4] Explanation of Safety Overview

AUTOSAR\_EXP\_SafetyOverview

<span id="page-37-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

38 of 38 Document ID 986: AUTOSAR\_RS\_Safety

AUTOSAR\_TPS\_StandardizationTemplate