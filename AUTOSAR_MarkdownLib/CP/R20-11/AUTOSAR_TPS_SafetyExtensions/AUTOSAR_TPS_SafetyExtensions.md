• Updated ISO 26262 references to

• Added History of Constraints and

• Changed Document Status from

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

relation of safety requirements;

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

"'Safety Extensions"'

Initial specification based on Concept

improved modeling of decomposition

the latest version

Specification Items

• Deleted empty page

Final to published

Editorial change

<span id="page-0-0"></span>**Document Title** Specification of Safety

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**Document Identification No** 671

Extensions

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Requirements Tracing](#page-8-0) 9

[3 Safety Extensions Overview](#page-9-0) 10

[4 Safety Requirements](#page-12-0) 13

[5 Safety Integrity Levels](#page-16-0) 17

[6 Safety Requirements Traceability and Allocation](#page-18-0) 19

[7 Safety Measures](#page-24-0) 25

[8 Application Notes](#page-26-0) 27

[A Mentioned Class Tables](#page-27-0) 28

[B History of Constraints and Specification Items](#page-35-0) 36

[to AUTOSAR Release R4.2.1](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36 [B.1.1 Created Traceables in R4.2.1](#page-35-2) . . . . . . . . . . . . . . . . . . 36 [B.1.2 Changed Traceables in R4.2.1](#page-35-3) . . . . . . . . . . . . . . . . . 36 [B.1.3 Deleted Traceables in R4.2.1](#page-35-4) . . . . . . . . . . . . . . . . . . 36 [B.1.4 Created Constraints in R4.2.1](#page-36-0) . . . . . . . . . . . . . . . . . 37 [B.1.5 Changed Constraints in R4.2.1](#page-36-1) . . . . . . . . . . . . . . . . . 37 [B.1.6 Deleted Constraints in R4.2.1](#page-36-2) . . . . . . . . . . . . . . . . . . 37

[to AUTOSAR Release R4.2.2](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . 37 [B.2.1 Added Traceables in R4.2.2](#page-36-4) . . . . . . . . . . . . . . . . . . . 37 [B.2.2 Changed Traceables in R4.2.2](#page-36-5) . . . . . . . . . . . . . . . . . 37 [B.2.3 Deleted Traceables in R4.2.2](#page-36-6) . . . . . . . . . . . . . . . . . . 37 [B.2.4 Added Constraints in R4.2.2](#page-36-7) . . . . . . . . . . . . . . . . . . 37 [B.2.5 Changed Constraints in R4.2.2](#page-36-8) . . . . . . . . . . . . . . . . . 37 [B.2.6 Deleted Constraints in R4.2.2](#page-37-0) . . . . . . . . . . . . . . . . . . 38

[to AUTOSAR Release R4.3.0](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [B.3.1 Added Traceables in R4.3.0](#page-37-2) . . . . . . . . . . . . . . . . . . . 38 [B.3.2 Changed Traceables in R4.3.0](#page-37-3) . . . . . . . . . . . . . . . . . 38

[B.1 Constraint and Specification Item History of this document according](#page-35-1)

[B.2 Constraint and Specification Item History of this document according](#page-36-3)

[B.3 Constraint and Specification Item History of this document according](#page-37-1)

3 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

[1.1 Overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Scope](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Document Conventions](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.4 Abbreviations](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.5 Glossary of Terms](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.6 Guidelines](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

[B.3.3 Deleted Traceables in R4.3.0](#page-37-4) . . . . . . . . . . . . . . . . . . 38 [B.3.4 Added Constraints in R4.3.0](#page-37-5) . . . . . . . . . . . . . . . . . . 38 [B.3.5 Changed Constraints in R4.3.0](#page-37-6) . . . . . . . . . . . . . . . . . 38 [B.3.6 Deleted Constraints in R4.3.0](#page-37-7) . . . . . . . . . . . . . . . . . . 38

[to AUTOSAR Release R4.3.1](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [B.4.1 Added Traceables in R4.3.1](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [B.4.2 Changed Traceables in R4.3.1](#page-38-2) . . . . . . . . . . . . . . . . . 39 [B.4.3 Deleted Traceables in R4.3.1](#page-38-3) . . . . . . . . . . . . . . . . . . 39 [B.4.4 Added Constraints in R4.3.1](#page-38-4) . . . . . . . . . . . . . . . . . . 39 [B.4.5 Changed Constraints in R4.3.1](#page-38-5) . . . . . . . . . . . . . . . . . 39 [B.4.6 Deleted Constraints in R4.3.1](#page-38-6) . . . . . . . . . . . . . . . . . . 39

[to AUTOSAR Release R4.4.0](#page-38-7) . . . . . . . . . . . . . . . . . . . . . . . 39 [B.5.1 Added Traceables in R4.4.0](#page-38-8) . . . . . . . . . . . . . . . . . . . 39 [B.5.2 Changed Traceables in R4.4.0](#page-38-9) . . . . . . . . . . . . . . . . . 39 [B.5.3 Deleted Traceables in R4.4.0](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [B.5.4 Added Constraints in R4.4.0](#page-39-1) . . . . . . . . . . . . . . . . . . 40 [B.5.5 Changed Constraints in R4.4.0](#page-39-2) . . . . . . . . . . . . . . . . . 40 [B.5.6 Deleted Constraints in R4.4.0](#page-39-3) . . . . . . . . . . . . . . . . . . 40

[to AUTOSAR Release R19-11](#page-39-4) . . . . . . . . . . . . . . . . . . . . . . . 40 [B.6.1 Added Traceables in R19-11](#page-39-5) . . . . . . . . . . . . . . . . . . 40 [B.6.2 Changed Traceables in R19-11](#page-39-6) . . . . . . . . . . . . . . . . . 40 [B.6.3 Deleted Traceables in R19-11](#page-39-7) . . . . . . . . . . . . . . . . . 40 [B.6.4 Added Constraints in R19-11](#page-39-8) . . . . . . . . . . . . . . . . . . 40 [B.6.5 Changed Constraints in R19-11](#page-40-0) . . . . . . . . . . . . . . . . 41 [B.6.6 Deleted Constraints in R19-11](#page-40-1) . . . . . . . . . . . . . . . . . 41

[to AUTOSAR Release R20-11](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . 41 [B.7.1 Added Traceables in R20-11](#page-40-3) . . . . . . . . . . . . . . . . . . 41 [B.7.2 Changed Traceables in R20-11](#page-40-4) . . . . . . . . . . . . . . . . . 41 [B.7.3 Deleted Traceables in R20-11](#page-40-5) . . . . . . . . . . . . . . . . . 41 [B.7.4 Added Constraints in R20-11](#page-40-6) . . . . . . . . . . . . . . . . . . 41 [B.7.5 Changed Constraints in R20-11](#page-40-7) . . . . . . . . . . . . . . . . 41 [B.7.6 Deleted Constraints in R20-11](#page-40-8) . . . . . . . . . . . . . . . . . 41

[B.4 Constraint and Specification Item History of this document according](#page-38-0)

[B.5 Constraint and Specification Item History of this document according](#page-38-7)

[B.6 Constraint and Specification Item History of this document according](#page-39-4)

[B.7 Constraint and Specification Item History of this document according](#page-40-2)

4 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**References**

<span id="page-4-0"></span>[1] Requirements on Safety Extensions AUTOSAR\_RS\_SafetyExtensions

AUTOSAR\_TR\_Methodology

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-4-2"></span>[3] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

5 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

<span id="page-4-1"></span>[2] Standardization Template

<http://www.iso.org>

<span id="page-4-3"></span>[4] Methodology

This document contains the specification of the AUTOSAR Safety Extensions and realizes the requirements stated in [\[1\]](#page-4-0). Safety extensions are expressed by existing (generic) AUTOSAR meta-model concepts. Native meta-model concepts might be introduced in upcoming releases. Section [3](#page-9-0) provides a more detailed overview on the

The scope of this document covers safety extensions that shall enable ISO 26262 development in an AUTOSAR context. These extensions allow a standardized exchange of safety information and provide the basis for consistent management among different

This document is not an introduction to functional safety in general or ISO 26262 in specific. Other safety standards or guidelines such as IEC 61508 or MISRA are out of

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

<span id="page-5-0"></span>**1 Introduction**

<span id="page-5-1"></span>**1.1 Overview**

extensions.

<span id="page-5-2"></span>**1.2 Scope**

scope.

([\[2\]](#page-4-1)).

Traceability ([\[2\]](#page-4-1)).

<span id="page-5-4"></span>**1.4 Abbreviations**

vendors and tools as required by ISO 26262.

<span id="page-5-3"></span>**1.3 Document Conventions**

*Abbreviation Meaning*

HW Hardware

ASIL Automotive Safety Integrity Level

HARA Hazard Analysis and Risk Assessment

DC Diagnostic Coverage ECC Error Correction Code EDC Error Detection Code

FSC Functional Safety Concept TSC Technical Safety Concept SEooC Safety Element out of Context

SM Safety Mechanism or Measure

**Table 1.1: Abbreviations**

In general this document will use terms related to safety as defined in ISO 26262-1, *Vocabulary* (see [\[3\]](#page-4-2)). For clarification table [1.2](#page-6-1) lists some terms with definitions in

ASIL attribute The ASIL for elements of the system specify the necessary re-

Fault, Failure, Error A **fault** is an abnormal condition that *may* cause an HW or SW

Safe state A safe state is always meant to be described on system level

Safety Mechanism A safety mechanism is a *technical solution [...], to detect faults*

Safety Requirement ISO 26262 defines a hierarchy of safety requirements: safety

**Table 1.2: Glossary of terms**

7 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

ISO 26262-3, 4 and 9.

ware is implemented (cp. section [7\)](#page-24-0). Safety Measure A safety measure is an *activity or solution to avoid systematic*

details.

quirements of ISO 26262 and **safety measures** to apply for avoiding unreasonable residual risk. See section [5](#page-16-0) for further

element to fail. An **error** describes the resulting discrepancy in a value or condition and is the consequence of a (set of) faults. A **failure** defines the termination of the ability of an HW or SW element to perform its function (see [\[3\]](#page-4-2)). Faults comprise systematic SW faults (i.e. "defects", "bugs"), random HW faults (e.g. due to stress/aging of the equipment) as well as systematic HW faults.

(see [\[3\]](#page-4-2)). A certain software state *may* be part of this "system state" or the relation might be undefined (e.g. if the microcontroller running the software is switched off in the safe state).

*or control failures in order to achieve or maintain a safe state* (see [\[3\]](#page-4-2)). The term is used in this specification exactly in this broader sense, so that not only the AUTOSAR safety mechanisms ("safety features") can be described, but any HW/SW or combined solution of the system for which an AUTOSAR soft-

*failures and to detect random hardware failures or control failures* (see [\[3\]](#page-4-2)). Therefore, a safety measure might only define a process activity like dedicated testing methods, additional code verifications, and so on (cp. section [7\)](#page-24-0). This specification will use the term safety measure to subsume both activities during development as well as safety measure implemented into the system.

goals, technical, hardware and software. In this document a safety requirement could be any of these. For details refer to

SWC Software Component URI Uniform Resource Identifier URL Uniform Resource Locator

SW Software

<span id="page-6-1"></span>*Term Definition*

<span id="page-6-0"></span>**1.5 Glossary of Terms**

relationship to AUTOSAR.

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-7-0"></span>**1.6 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

8 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

if it cannot be split up in further requirements.

<span id="page-8-0"></span>**2 Requirements Tracing**

Models

Models

Measures

other Requirements

ments of these.

<span id="page-8-1"></span>**[RS\_SAFEX\_-**

<span id="page-8-2"></span>**[RS\_SAFEX\_-**

<span id="page-8-7"></span>**[RS\_SAFEX\_-**

<span id="page-8-5"></span>**[RS\_SAFEX\_-**

<span id="page-8-4"></span>**[RS\_SAFEX\_-**

<span id="page-8-6"></span>**[RS\_SAFEX\_-**

<span id="page-8-10"></span>**[RS\_SAFEX\_-**

<span id="page-8-11"></span>**[RS\_SAFEX\_-**

<span id="page-8-12"></span>**[RS\_SAFEX\_-**

<span id="page-8-8"></span>**[RS\_SAFEX\_-**

<span id="page-8-9"></span>**[RS\_SAFEX\_-**

<span id="page-8-3"></span>**[RS\_SAFEX\_-**

<span id="page-8-16"></span>**[RS\_SAFEX\_-**

<span id="page-8-13"></span>**[RS\_SAFEX\_-**

<span id="page-8-17"></span>**[RS\_SAFEX\_-**

<span id="page-8-18"></span>**[RS\_SAFEX\_-**

<span id="page-8-20"></span>**[RS\_SAFEX\_-**

<span id="page-8-15"></span>**[RS\_SAFEX\_-**

<span id="page-8-14"></span>**[RS\_SAFEX\_-**

<span id="page-8-19"></span>**[RS\_SAFEX\_-**

**00001]**

**00002]**

**00003]**

**00004]**

**00005]**

**00006]**

**00007]**

**00008]**

**00009]**

**00010]**

**00011]**

**00012]**

**00013]**

**00014]**

**00015]**

**00016]**

**00017]**

**00018]**

**00022]**

**00023]**

The following table references the requirements specified in [\[1\]](#page-4-0) and links to the fulfill-

Safety Requirements Description by an URI [\[TPS\\_SAFEX\\_00105\]](#page-13-0)

Safety Requirements distinguishable [\[TPS\\_SAFEX\\_00102\]](#page-13-1)

Safety Requirements uniquely identifiable [\[TPS\\_SAFEX\\_00103\]](#page-12-2)

Status Information for Safety Requirements [\[TPS\\_SAFEX\\_00104\]](#page-13-2)

Hierarchy of Safety Requirements [\[TPS\\_SAFEX\\_00301\]](#page-18-1)

Decomposition of Safety Requirements [\[TPS\\_SAFEX\\_00302\]](#page-18-2)

Specification of Independence Requirements [\[TPS\\_SAFEX\\_00303\]](#page-19-0)

ASIL Attribute for Safety Requirements [\[TPS\\_SAFEX\\_00201\]](#page-16-1)

ASIL Attribute for AUTOSAR Elements [\[TPS\\_SAFEX\\_00202\]](#page-17-0)

Safety Requirements traceability [\[TPS\\_SAFEX\\_00101\]](#page-12-1)

Safety Measures traceability [\[TPS\\_SAFEX\\_00401\]](#page-24-1)

Safety Requirements Allocation [\[TPS\\_SAFEX\\_00306\]](#page-19-1)

Textual Description of Safety Measures [\[TPS\\_SAFEX\\_00401\]](#page-24-1)

Safety Measures uniquely identifiable [\[TPS\\_SAFEX\\_00402\]](#page-24-2)

Safety Measures Allocation [\[TPS\\_SAFEX\\_00305\]](#page-19-3)

Safety Mechanisms as special Safety Measures [\[TPS\\_SAFEX\\_00401\]](#page-24-1)

**Requirement Description Satisfied by**

Safety Requirements at least as expressive as

Safety Measures expressible within AUTOSAR

Relation between Safety Requirements and Safety

9 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

Safety Requirements expressible within AUTOSAR

AUTOSAR CP R20-11

[\[TPS\\_SAFEX\\_00101\]](#page-12-1)

[\[TPS\\_SAFEX\\_00101\]](#page-12-1)

[\[TPS\\_SAFEX\\_00308\]](#page-20-0)

[\[TPS\\_SAFEX\\_00401\]](#page-24-1)

[\[TPS\\_SAFEX\\_00307\]](#page-19-2)

[\[TPS\\_SAFEX\\_00309\]](#page-19-4)

<span id="page-9-0"></span>**3 Safety Extensions Overview**

ISO 26262.

26262-3 (section [5\)](#page-16-0),

26262-9 (section [6\)](#page-18-0)

tecture.

[\[RS\\_SAFEX\\_00021\]](#page-0-0)).

Safety is one of the key issues in automotive system design and development. ISO 26262 [\[3\]](#page-4-2) defines the current standard for functional safety which impacts almost all development activities, including software specifications, design and implementation. This document enables a standardized exchange of this safety information in an AUTOSAR context and provide the basis for consistent management as required by

The AUTOSAR standard addresses functional safety already by providing a number of features that can be facilitated to implement safe software, for example end to end protection, program flow monitoring, memory partitioning, user/supervisor-modes, and so on. These *safety mechanisms* are recognized as one integral part of an AUTOSAR system design. However, additional requirements from ISO 26262 for functional safety

• Safety requirements – clearly distinguishable from other requirements and fulfill-

• Safety integrity levels – for each AUTOSAR element following the schema of ISO

• Decomposition of safety requirements according to the needs as given in ISO

• Traceability and allocation of safety requirements and safety measures according

• Safety measures and safety mechanisms as required by ISO 26262-4 (section [7\)](#page-24-0). This goes beyond the pure SW safety mechanisms that exist in AUTOSAR and introduces an abstract way to reference any safety measure of a system archi-

This specification follows the approach to reuse available documentation capabilities of AUTOSAR to address these requirements. This means that the Safety Extensions define rules to exchange the aforementioned work products by using existing meta-model concepts (e.g. [StructuredReq](#page-32-0), [TraceableText](#page-34-0), [trace](#page-33-0)). Thereby, specifications of AUTOSAR remain backward compatible and can contain at the same time unified and tool-processable safety information for the development of safe SWCs and configurations (cp. RS-SafetyExtensions requirements [\[RS\\_SAFEX\\_00020\]](#page-0-0) and

The hierarchy of safety requirements for a system (*item* development in ISO 26262) and its relation to an AUTOSAR software architecture is depicted in figure [3.1.](#page-10-0) The hierarchy of safety requirements starts with safety goals that are identified for the hazards/hazardous events of the system. The ASIL is maintained as attribute at each safety goal and inherited consistently through the subsequent levels of functional safety requirements (as part of the FSC) and technical safety requirements (as part of the TSC).

10 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

software development need to be addressed, especially the following:

to ISO 26262 parts 4, 6 and 8 (section [6\)](#page-18-0), and

The latter will be refined into SW and HW safety requirements.

ing the needs as specified by ISO 26262 parts 4 and 8 (section [4\)](#page-12-0),

Each safety requirement[1](#page-10-1) must be allocated properly to an element of the system architecture, i.e. component, HW, SW or both (HW and SW). Hence, an element of an AUTOSAR specification might receive an ASIL which indicates that it is in the scope of

<span id="page-10-0"></span>**Figure 3.1: Hierarchy of safety requirements and allocation to system architecture ele-**

In cases where safety requirements are not available or will not be exchanged together with a specification, the AUTOSAR implementation must at least be *aware* that the element is used in a safety context. This is achieved by attaching the ASIL attribute to AUTOSAR elements independent from the allocation. Especially in cases of an SEooC development, where the safety requirements are not fully known at development time, the ASIL attribute supports the integration and verification of such parts in a later stage of development by matching the assumptions against the finalized safety requirements.

From the perspective of an AUTOSAR element the realization of allocated safety requirements is often dependent on the system context. For example, an implementer of a SWC shall be aware whether there is a memory protection (e.g by ECC/EDC/M-MU/MPU) supported by the underlying processor architecture in order to correctly implement the handling of safety related data. Especially decomposition and allocation of safety requirements to other elements of the architecture — as well as constraints and characteristics of supporting parts — need to be known during development time. This is generally the case for most error detection and error handling, degradation or timing aspects. For example, the system excerpt in figure [3.1](#page-10-0) indicates the availability of an external HW watchdog that might be a supportive element in the error handling procedures (e.g. deadline or output monitoring). The example application software might rely on this *safety mechanism* for certain failures that cannot be detected by the

<span id="page-10-1"></span><sup>1</sup>Functional safety requirements are allocated to a higher-level functional/logical architecture

11 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

an ISO 26262 development.

**ments**

component itself.

In order to convey the relevant information of this "safety context" for development, integration, and configuration of AUTOSAR software this specification provides an abstraction of *safety measure* or *safety mechanism* in addition to safety requirements. Figure [3.2](#page-11-0) shows the concept of the abstraction of different safety mechanisms avail-

<span id="page-11-0"></span>**Figure 3.2: Safety measures, safety requirements and allocations to elements of the**

As shown in the figure a (decomposed) safety requirement is first mapped to an abstract definition of a safety mechanism (here: *SM\_E2E*). In a subsequent step the safety mechanism is allocated to certain elements of an AUTOSAR model. In case the safety mechanism represents any other technology, this allocation is only implicit (not part of AUTOSAR). This allows for example the system integrator to verify whether freedom from interference in a decomposition is sufficiently achieved across the different technologies. Note that this abstraction is also useful, e.g. if the AUTOSAR (implementation) elements are not yet available in a distributed work between OEM supplier, but the system engineer wants to determine already what aspects are protected in which

The individual activities of defining safety requirements or safety measures, allocating safety requirements, and so on is described in the AUTOSAR Methodology (cp. [\[4\]](#page-4-3)). Hence, the Methodology addresses formally requirement [\[RS\\_SAFEX\\_00024\]](#page-0-0) of [\[1\]](#page-4-0)

12 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

able in the software stack and/or ECU hardware.

**architecture**

way by safety measures.

<span id="page-12-0"></span>**4 Safety Requirements**

AUTOSAR as follows:

requirements.

specifications.

This chapter defines how safety requirements will be mapped to AUTOSAR concepts. Basically, safety requirements follow the same rationale as normal requirements, but must fulfill additional criteria to meet ISO 26262 needs (cp. [\[3\]](#page-4-2), part 8, clause 6.4.2). This comprises mainly additional attributes and characteristics that are addressed in

• Safety requirements shall be unambiguously identifiable as safety requirements (see ISO 26262-8, clause 6.4.2.1). For this purpose requirements are tagged by

• Allocation information of safety requirements to elements of the (software) architecture shall be available (see ISO 26262-8, clause 6.4.2.3). Safety requirements are mapped to (any) object of the AUTOSAR architecture by means of a [trace](#page-33-0).

• Safety requirements shall have a unique identification that remains unchanged throughout the life-cycle of the requirement (ISO 26262-8, clause 6.4.2.5.a). This specification will make additional requirements on [shortName](#page-30-0) usage for safety

• Safety requirements shall have a status attribute (ISO 26262-8, clause 6.4.2.5.b). The status attribute is different from the AUTOSAR lifecycle information defined

• Safety requirements shall have an ASIL (ISO 26262-8, clause 6.4.2.5.c). The

• Safety requirements shall be structured hierarchically along design levels and each shall maintain a reference to the source at the upper level of the hierarchy (ISO 26262-8, clause 6.4.3.1 and clause 6.4.3.2). Since AUTOSAR allows the tracing of requirements as [TraceableText](#page-34-0) there is no extension required for

• If ASIL decomposition is applied, the decomposition must follow a number of rules that are defined in ISO 26262-9, clause 5. This specification introduces a special trace type that supports the concept of ASIL decomposition individually on each safety requirement. Moreover, the ASIL decomposition notation is supported at

<span id="page-12-1"></span>**[TPS\_SAFEX\_00101] Description of safety requirements** dSafety requirements shall be described as normal requirements using [StructuredReq](#page-32-0) as defined in [\[TPS\\_STDT\\_00060\]](#page-0-0). The [description](#page-32-1) shall contain the contents of the require-

Note that this integrates seamlessly in the traceability of text defined for AUTOSAR

<span id="page-12-2"></span>**[TPS\_SAFEX\_00103] Unique identifier of safety requirements** dSafety Requirements shall receive a unique ID across the extent of an AUTOSAR project. The ID

13 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

ments.c*[\(RS\\_SAFEX\\_00001,](#page-8-1) [RS\\_SAFEX\\_00002,](#page-8-2) [RS\\_SAFEX\\_00012\)](#page-8-3)*

the category attribute inherited by [StructuredReq](#page-32-0).

for requirements and hence it is mapped to a [Sdg](#page-31-0) property.

ASIL attribute is mapped to a [Sdg](#page-31-0) property.

expressing these hierarchical dependencies.

the ASIL attribute, for example ASIL B(D).

shall be maintained as [shortName](#page-30-0) for further references to the requirement and cor-

Note that safety requirement identifiers are thus much stricter than normal short names defined by [\[constr\\_2508\]](#page-0-0). The [shortName](#page-30-0) is used as a global unique ID, which is similar to the uniqueness of other elements as described in [\[constr\\_2538\]](#page-0-0). In addition, however, tools processing the safety extensions can facilitate the [uuid](#page-29-0) attribute to

<span id="page-13-1"></span>**[TPS\_SAFEX\_00102] Type of safety requirements** dSafety Requirements shall be marked unambiguously as safety requirement by the category attribute of [Struc-](#page-32-0)

These values extend the defined values in [\[constr\\_2540\]](#page-0-0) in [\[2\]](#page-4-1) in the context of safety.c

<span id="page-13-2"></span>**[TPS\_SAFEX\_00104] Status attribute** dSafety Requirements shall receive a status attribute as [AdminData](#page-27-1) containing a [Sdg](#page-31-0) data field with [gid=](#page-31-1)"SAFEX". The XML contents shall contain an [Sd](#page-30-1) element with attribute [gid=](#page-31-1)"STATUS".c*[\(RS\\_SAFEX\\_-](#page-8-6)*

The values of the status attribute are not prescribed and implementation specific.

For various reasons, it is not practicable to exchange a whole hierarchy of safety requirements inside the scope of an AUTOSAR project and/or a set of AUTOSAR XML documents. For example, the reference to HW safety requirements or safety goals might be deliberately excluded or safety requirements might be reside in a requirements database. In order to support the linking of such safety requirements that reside outside of AUTOSAR, this specification introduces the concept of External Safety

<span id="page-13-0"></span>**[TPS\_SAFEX\_00105] External Safety Requirements** dAn External Safety Requirement that shall be included *as reference* in an AUTOSAR document shall be marked with a category set to SAFETY\_EXTERNAL and the [description](#page-32-1) shall contain only an [Xfile](#page-34-1) URI to the location where the safety requirement resides.c*[\(RS\\_-](#page-8-7)*

14 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

respond to the general rule [\[TPS\\_GST\\_00021\]](#page-0-0).c*[\(RS\\_SAFEX\\_00005\)](#page-8-4)*

persist tool related identifiers.

• SAFETY\_GOAL

[turedReq](#page-32-0) set to one of the following:

• SAFETY\_FUNCTIONAL

• SAFETY\_TECHNICAL

• SAFETY\_SOFTWARE

• SAFETY\_HARDWARE

• SAFETY\_EXTERNAL

The ASIL attribute is defined in [\[TPS\\_SAFEX\\_00201\]](#page-16-1).

*[\(RS\\_SAFEX\\_00004\)](#page-8-5)*

*[00006\)](#page-8-6)*

Requirements.

*[SAFEX\\_00003\)](#page-8-7)*

Optionally the ASIL and/or status attributes might be set (as cache) for convenience as defined in [\[TPS\\_SAFEX\\_00201\]](#page-16-1) and [\[TPS\\_SAFEX\\_00104\]](#page-13-2) as well as the [tool](#page-34-2) and

The listing below shows an example how safety requirements shall be expressed in AUTOSAR XML (Note:This listing contains elements resulting from specification items

**Listing 4.1: AUTOSAR XML representation of a safety requirement**

**<!-- Traceability link to upper hierarchy (here: functional safety**

**<L-1 L=**"EN"**>**While CL15ON==1 FLM ECU shall switch the light off only if HW\_LB ==1 condition is true continuously for 20 ms. (CANmessage: CL15\_01 CAN-Signal: CL15ON Boolean, '1' if clamp 15 is

15 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**<TRACE-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**FSR02**</TRACE-REF>**

set to on '0' if clamp 15 is set to off).**</L-1>**

[toolVersion](#page-34-3).

**<STRUCTURED-REQ>**

**<LONG-NAME>**

**</LONG-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG> </SDGS> </ADMIN-DATA> <TRACE-REFS>**

**</TRACE-REFS> <TYPE>**Valid**</TYPE> <DESCRIPTION>**

**<P>**

**</P>**

**</DESCRIPTION> <RATIONALE /> <DEPENDENCIES /> <USE-CASE />**

**</STRUCTURED-REQ>**

**<STRUCTURED-REQ>**

**<LONG-NAME>**

**</LONG-NAME>**

**<ADMIN-DATA> <SDGS>**

**<SUPPORTING-MATERIAL />**

**<L-4 L=**"EN"**></L-4>**

**<SDG GID=**"SAFEX"**>**

<span id="page-14-0"></span>introduced in later sections of this document):

**<!-- A technical safety requirement -->**

**<SHORT-NAME>**SysSafReq05**</SHORT-NAME>**

**<CATEGORY>**SAFETY\_TECHNICAL**</CATEGORY>**

**<SD GID=**"STATUS"**>**PROPOSED**</SD>**

**<!-- An external technical safety requirement -->**

**<SHORT-NAME>**SysSafReq42**</SHORT-NAME>**

**<CATEGORY>**SAFETY\_EXTERNAL**</CATEGORY>**

**<SD GID=**"ASIL"**>**C**</SD>**

**<SD GID=**"ASIL"**>**B**</SD>**

**<SDG GID=**"SAFEX"**>**

**requirement) -->**

**<L-4 L=**"EN"**>**CL15\_ON light switch HW lib**</L-4>**

**<SD GID=**"STATUS"**>**ACCEPTED**</SD>**

SysSafReq42**</URL>**

**<SHORT-NAME>**SysSafReq42**</SHORT-NAME>**

**<TOOL>**My Requirements Tool**</TOOL> <TOOL-VERSION>**9.3.1**</TOOL-VERSION>**

**<TRACE-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**FSR02**</TRACE-REF>**

**<URL>**http://requirements.mycompany.com:6777/db/prj/safety/

16 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**</SDG> </SDGS> </ADMIN-DATA> <TRACE-REFS>**

**</TRACE-REFS> <TYPE>**Valid**</TYPE> <DESCRIPTION>**

**<L-1 L=**"FOR-ALL"**>**

**<XFILE>**

**</XFILE>**

**<SUPPORTING-MATERIAL/>**

**</L-1>**

**</DESCRIPTION> <RATIONALE /> <DEPENDENCIES /> <USE-CASE />**

**</STRUCTURED-REQ>**

**</P>**

[...]

**<P>**

<span id="page-16-0"></span>**5 Safety Integrity Levels**

of this document.

requirements).

• QM

• A

• B

• C

• D

• QM(A)

• QM(B)

• QM(C)

• QM(D)

• A(B)

• A(C)

• A(D)

• B(B)

• B(C)

• B(D)

• C(C)

• C(D)

• D(D)

c*[\(RS\\_SAFEX\\_00010\)](#page-8-8)*

This specification is intended to support the Automotive Safety Integrity Level (ASIL) of ISO 26262 [\[3\]](#page-4-2). Other safety integrity levels will not be considered and are out of scope

The ASIL is determined as part of the HARA in the concept phase as of ISO 26262-3 and assigned to each safety goal. A system design – and finally the software architecture – will inherited this ASIL as an attribute via the allocation of safety requirements to the technical/software architecture (cp. section [3,](#page-9-0) see section [6](#page-18-0) for allocation of safety

<span id="page-16-1"></span>**[TPS\_SAFEX\_00201] ASIL attribute of safety requirements** dSafety requirements shall receive an ASIL attribute. The ASIL is stored at an [AdminData](#page-27-1) that contains a [Sdg](#page-31-0) data with [gid=](#page-31-1)"SAFEX". The contents of this element shall contain an [Sd](#page-30-1) element

17 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

with attribute [gid=](#page-31-1)"ASIL". Valid values for this attribute are:

Note that the parentheses notation is used to express decomposed safety requirements. In this specification we will refer to the original ASIL (i.e. the value in parentheses) as the *contextual ASIL* before decomposition, since it belongs to the context of

<span id="page-17-2"></span>**[constr\_6200] Safety goals have no decomposed ASIL** dIf a safety requirement is of type SAFETY\_GOAL the valid values of the ASIL attribute are restricted to: QM, A,

<span id="page-17-0"></span>**[TPS\_SAFEX\_00202] ASIL for AUTOSAR elements (optional)** dAll AUTOSAR elements should receive an ASIL attribute, if at least one safety requirement is allocated to it. The ASIL shall be added as [Sdg](#page-31-0) data with [gid=](#page-31-1)"SAFEX" to the [AdminData](#page-27-1) section in XML. The XML contents shall contain an [Sd](#page-30-1) element with attribute [gid=](#page-31-1)"ASIL",

valid values are the same as in [\[TPS\\_SAFEX\\_00201\]](#page-16-1).c*[\(RS\\_SAFEX\\_00011\)](#page-8-9)*

from all of the allocated safety requirements.

considered in the comparison of ASIL values.

**<!-- Example AUTOSAR element with ASIL -->**

**<SHORT-NAME>**MyComponent**</SHORT-NAME>**

connected to safety requirements after implementation

**<APPLICATION-SW-COMPONENT-TYPE>**

**<SDG GID=**"SAFEX"**> <SD GID=**"ASIL"**>**B**</SD>**

**<ADMIN-DATA> <SDGS>**

**</SDGS> </ADMIN-DATA>**

**<PORTS>**

[...]

Note that the ASIL at an element according to [\[TPS\\_SAFEX\\_00202\]](#page-17-0) is optional.[1](#page-17-1)

ASIL is not specified at the element, the semantics is that it is derived as highest ASIL

<span id="page-17-3"></span>**[constr\_6201] Consistency of ASIL values** dThe ASIL of AUTOSAR elements and allocated safety requirements should be *consistent*. An ASIL is consistent if the value at an element is the same or higher of the maximum ASIL of allocated safety require-

Note that an ASIL of an AUTOSAR element might be higher than the ASIL of safety requirements for various reasons. For example, a SWC might be designed for reuse in higher safety integrity contexts and therefore be rated with higher ASIL. For decomposed requirements, however, it is open to interpretation how the contextual ASIL is

**Listing 5.1: Example for the AUTOSAR XML representation of an ASIL attribute at an**

<span id="page-17-1"></span><sup>1</sup>This might be useful in an SEooC or carry-over development, where an existing specification is

18 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

For an example of the ASIL attribute at safety requirements see listing [4.1.](#page-14-0)

safety goal.

B, C, or D.c*()*

ments.c*()*

**element**

AUTOSAR CP R20-11

If the

<span id="page-18-0"></span>**6 Safety Requirements Traceability and Allocation**

requirements and other elements. Mainly three types of traces are distinguished:

AUTOSAR specification itself and will be realized in the same way.

mechanism (see ISO 26262-4, clauses 6.4.1, 6.4.2, and 6.4.9).

[Data](#page-27-1) blocks using a [Referrable](#page-30-2) reference (via [sdx](#page-31-2) elements).

cation of the same e.g. during integration testing.

composed safety requirement.c*[\(RS\\_SAFEX\\_00008\)](#page-8-11)*

one other requirement.c*()*

of the trace has the semantic "refines".c*[\(RS\\_SAFEX\\_00007\)](#page-8-10)*

26262-8, clause 6.4.2.3).

The essential characteristics of safety requirements according to ISO 26262 is the management and maintenance of traceability. This specification refers to *traceability of safety requirements* as the generic term for different types of links between (safety)

1. *Refinement relations* between two levels of safety requirements, e.g. technical safety requirements that contribute to functional safety requirements (see ISO 26262-8, clause 6.4.3.1.a). This concept is similar to the upstream tracing of the

2. *Allocation relations* from safety requirements to software architecture elements, e.g. a SW safety requirement allocated to a port of an AUTOSAR SWC (see ISO

3. *Mapping relation* from safety requirements to safety measures/mechanisms, e.g. a safety requirement for a CRC that is mapped to an end to end protection safety

Note that traceability of safety requirements do not solely refer to references between text elements as in the current AUTOSAR documentation meta-model (see [\[TPS\\_GST\\_00243\]](#page-0-0)). Therefore, the different relation types are managed in [Admin-](#page-27-1)

*Decomposition* is a specialization of the refinement relation that has architectural implications. A decomposition of a safety requirement requires two *independent* elements in the system architecture to exist, for which freedom from interference can be guaranteed. In order to trace these decompositions via decomposed safety requirements down to software, we are increasing the awareness of implementors and enable verifi-

<span id="page-18-1"></span>**[TPS\_SAFEX\_00301] Safety requirement refinement relations** dRefinement relations of safety requirements shall be expressed by [trace](#page-33-0) associations. The direction

<span id="page-18-2"></span>**[TPS\_SAFEX\_00302] Decomposition of safety requirements** dDecomposition shall be specified at each of the two decomposing requirements into which a safety requirement is decomposed. For this purpose both of these decomposing requirements shall receive an [AdminData](#page-27-1) entry containing a [Sdg](#page-31-0) element named [gid=](#page-31-1)"DECOMPOSITION" that has a reference as [sdx](#page-31-2) (i.e. [Referrable](#page-30-2)) to the de-

<span id="page-18-3"></span>**[constr\_6202] Decomposition into two safety requirements** dA decomposition as specified by [\[TPS\\_SAFEX\\_00302\]](#page-18-2) shall be specified at exactly two decomposing

<span id="page-18-4"></span>**[constr\_6203] Decomposing only one safety requirement** dEach decomposing requirement specified according to [\[TPS\\_SAFEX\\_00302\]](#page-18-2) shall decompose maximum

19 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

safety requirements (not more) for each decomposed requirement.c*()*

<span id="page-19-0"></span>**[TPS\_SAFEX\_00303] Independence requirement link** dIf safety requirements express a means to achieve freedom from interference for elements of a decomposition, they shall be listed in addition to the decomposed requirement at both of the decomposing safety requirements. Therefore the [AdminData](#page-27-1) of each of the decomposing safety requirements receives a separate reference ([sdx](#page-31-2) entry) in an [Sdg](#page-31-0) element with

Note that the decomposed safety requirement and the requirement for independence may receive in addition the "reversed" trace to the decomposing safety requirements. In that way the whole traceability hierarchy can be navigated seamlessly by tools that

<span id="page-19-1"></span>**[TPS\_SAFEX\_00306] Allocation of safety requirements to AUTOSAR elements** dAllocation of a safety requirement to AUTOSAR elements is expressed by means of a reference in the [AdminData](#page-27-1) block that points to the AUTOSAR element. For each allocation reference, a [sdx](#page-31-2) reference shall be listed in a combined [Sdg](#page-31-0) element named

An alternative to the direct allocation of safety requirements to AUTOSAR elements is first a *mapping* to safety measures (if applicable) and subsequently to AUTOSAR elements. For example, a safety requirement to ensure safe communication could be mapped to a safety mechanism "End to End Protection" which in turn is allocated to an

<span id="page-19-3"></span>**[TPS\_SAFEX\_00305] Mapping of safety requirements to safety measures** dAllocation of a safety requirement to a safety measure shall be mapped to a [sdx](#page-31-2) reference in an [Sdg](#page-31-0) element (in [AdminData](#page-27-1) block) with name [gid=](#page-31-1)"MAPS\_TO" con-

As fully equivalent alternative the safety mechanism may contain a backward link to

<span id="page-19-4"></span>**[TPS\_SAFEX\_00309] Alternative relationship of the mapping relation** dMapping relations shall be expressed by a [trace](#page-33-0) associations from the safety measure to the safety requirement. The direction of the trace has the semantic "realizes".c*[\(RS\\_-](#page-8-14)*

<span id="page-19-2"></span>**[TPS\_SAFEX\_00307] Allocation of safety measures to AUTOSAR elements** dThe mapping of a safety measure to one (or more) AUTOSAR element(s) shall be expressed in [AdminData](#page-27-1) containing a [Sdg](#page-31-0) named [gid=](#page-31-1)"ALLOCATION", containing

From the perspective of an AUTOSAR element the allocation links have a *realizes* (or *satisfies*) semantics: the element has to implement all of the allocated safety requirements and defined safety mechanisms. Therefore this specification provides a fully

<span id="page-19-5"></span><sup>1</sup>This might be useful in cases where the (safety) requirements specification is baselined and should

20 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

equivalent alternative to these relations by means of a realizes relationship:[1](#page-19-5)

taining [sdx](#page-31-2) references to the safety measure(s).c*[\(RS\\_SAFEX\\_00022\)](#page-8-14)*

[sdx](#page-31-2) references to the AUTOSAR elements.c*[\(RS\\_SAFEX\\_00018\)](#page-8-15)*

[gid=](#page-31-1)"INDEPENDENCE".c*[\(RS\\_SAFEX\\_00009\)](#page-8-12)*

[gid=](#page-31-1)"ALLOCATION".c*[\(RS\\_SAFEX\\_00014\)](#page-8-13)*

the safety requirements it will realize:

are not aware of safety extensions.

end to end profile.

*[SAFEX\\_00022\)](#page-8-14)*

not be changed

<span id="page-20-0"></span>**[TPS\_SAFEX\_00308] Realizes relationship of AUTOSAR elements** dThe allocation of safety requirements or safety measures may be expressed by a realizes reference. The reference shall be added as [Sdg](#page-31-0) data to the [AdminData](#page-27-1) section of the element with attribute [gid=](#page-31-1)"REALIZES". The XML contents shall contain an [Sd](#page-30-1) element with a list of [sdx](#page-31-2) references referring to the allocated safety requirements.c

**Listing 6.1: Example for the AUTOSAR XML representation of realizes relationship**

**<!-- Example showing the <<realizes>> relationship (cp.**

**Listing 6.2: AUTOSAR XML representation of the various trace relations**

**<TRACE-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**SysSafReq05**</TRACE-REF> <TRACE-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**SysSafReq03**</TRACE-REF> <TRACE-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**SysSafReq47**</TRACE-REF>**

21 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**<SDX-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**ECU\_TSR\_03**</SDX-REF**

*[\(RS\\_SAFEX\\_00014\)](#page-8-13)*

**<AR-PACKAGE>**

**<ADMIN-DATA>**

**</SDG>**

**</SDG> </SDGS>**

[...]

**<STRUCTURED-REQ>**

**<LONG-NAME>**

**</LONG-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG> </SDGS> </ADMIN-DATA> <TRACE-REFS>**

**</TRACE-REFS> <TYPE>**Valid**</TYPE> <DESCRIPTION>**

**<P>**

**</ADMIN-DATA>**

**>**

**<SDG GID=**"SAFEX"**>**

**<SDG GID=**"ASIL"**> <SD>**B**</SD>**

**<SDGS>**

**<ELEMENTS>**

**<SHORT-NAME>**FLM\_swc**</SHORT-NAME>**

**TPS\_SAFEX\_00308) -->**

**<!-- A safety requirement that is decomposed-->**

**<L-4 L=**"EN"**>**Ensure CAN Msg received**</L-4>**

**<SD GID=**"STATUS"**>**PROPOSED**</SD>**

**<!-- optional links for traceability-->**

**<SHORT-NAME>**ECU\_TSR\_01**</SHORT-NAME>**

**<CATEGORY>**SAFETY\_TECHNICAL**</CATEGORY>**

**<SD GID=**"ASIL"**>**B**</SD>**

**<SDG GID=**"REALIZES"**>**

**<APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**FLM**</SHORT-NAME>**

[...]

**<L-1 L=**"EN"**>**The CAN message CAN BUS CAN\_CL15 shall be received

**<L-1 L=**"EN"**>**Example for TPS\_SAFEX\_00302, constr\_6202, and

**<L-4 L=**"EN"**>**Ensure correct CAN Bus Msg transformation**</L-4>**

**<SDX-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**ECU\_TSR\_01**</SDX-REF>**

**<SDX-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**ECU\_TSR\_047**</SDX-REF>**

**<SDX-REF DEST=**"APPLICATION-SW-COMPONENT-TYPE" **BASE=**"FLM\_pkg"**>**/

**<L-1 L=**"EN"**>**The correct transformation of CAN BUS CAN\_CL15 to the

22 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

logical CL15\_01 message shall be ensured.**</L-1>**

**<L-1 L=**"EN"**>**Example for TPS\_SAFEX\_00306]**</L-1>**

**<!-- Second decomposed technical safety requirement -->**

correctly.**</L-1>**

TPS\_SAFEX\_00303**</L-1>**

**<SHORT-NAME>**ECU\_TSR\_03**</SHORT-NAME>**

**<CATEGORY>**SAFETY\_TECHNICAL**</CATEGORY>**

**<SD GID=**"ASIL"**>**QM(B)**</SD> <SD GID=**"STATUS"**>**PROPOSED**</SD>**

**<SDG GID=**"DECOMPOSITION"**>**

**<SDG GID=**"INDEPENDENCE"**>**

**<SDG GID=**"ALLOCATION"**>**

**<!-- First decomposed technical safety requirement -->**

FLM\_pkg/FLM\_swc/FLM**</SDX-REF>**

**</P>**

**<P>**

**</P>**

**</STRUCTURED-REQ>**

**<STRUCTURED-REQ>**

**<LONG-NAME>**

**</LONG-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG>**

**</SDG>**

**</SDG>**

**</SDG> </SDGS> </ADMIN-DATA> <TYPE>**Valid**</TYPE> <DESCRIPTION>**

**<P>**

**</P>**

**<P>**

**</P>**

**</STRUCTURED-REQ>**

**</DESCRIPTION> <RATIONALE /> <DEPENDENCIES /> <USE-CASE />**

**<SUPPORTING-MATERIAL>**

**</SUPPORTING-MATERIAL>**

**</DESCRIPTION> <RATIONALE /> <DEPENDENCIES /> <USE-CASE />**

**<SUPPORTING-MATERIAL>**

**</SUPPORTING-MATERIAL>**

**<SDG GID=**"SAFEX"**>**

**<STRUCTURED-REQ>**

**<LONG-NAME>**

**</LONG-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG>**

**</SDG>**

**</SDG>**

**</SDG> </SDGS> </ADMIN-DATA> <TYPE>**Valid**</TYPE> <DESCRIPTION>**

**<P>**

**</P>**

**<P>**

**</P>**

**</STRUCTURED-REQ>**

**<STRUCTURED-REQ>**

**<LONG-NAME>**

**</LONG-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG> </SDGS> </ADMIN-DATA> <TRACE-REFS>**

**</DESCRIPTION> <RATIONALE /> <DEPENDENCIES /> <USE-CASE />**

**<SUPPORTING-MATERIAL>**

**</SUPPORTING-MATERIAL>**

**<SDG GID=**"SAFEX"**>**

**<SHORT-NAME>**ECU\_TSR\_05**</SHORT-NAME>**

**<CATEGORY>**SAFETY\_TECHNICAL**</CATEGORY>**

**<SD GID=**"ASIL"**>**B(B)**</SD>**

**<SDG GID=**"DECOMPOSITION"**>**

**<SDG GID=**"INDEPENDENCE"**>**

the safety goal.**</L-1>**

**<SHORT-NAME>**ECU\_TSR\_047**</SHORT-NAME>**

**<CATEGORY>**SAFETY\_TECHNICAL**</CATEGORY>**

**<SD GID=**"STATUS"**>**PROPOSED**</SD>**

**<SD GID=**"ASIL"**>**B**</SD>**

**<L-1 L=**"EN"**>**Example for TPS\_SAFEX\_00305**</L-1>**

**<!-- Technical safety requirement that expresses independence -->**

**<L-4 L=**"EN"**>**Freedom from interference in signal processing**</L-4>**

23 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**<SDG GID=**"MAPS\_TO"**>**

**<SD GID=**"STATUS"**>**PROPOSED**</SD>**

**<SDX-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**ECU\_TSR\_01**</SDX-REF>**

**<SDX-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**ECU\_TSR\_047**</SDX-REF>**

**<L-1 L=**"EN"**>**The ECU shall detect any potential communication faults affecting the signal CL15ON that could lead to a violation ot

**<SDX-REF DEST=**"TRACEABLE" **BASE=**"SAFEX"**>**SM\_E2E**</SDX-REF>**

**<SDG GID=**"SAFEX"**>**

**<L-4 L=**"EN"**>**CL15\_ON failure checks**</L-4>**

**<TRACE-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**ECU\_TSR\_03**</TRACE-REF> <TRACE-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**ECU\_TSR\_05**</TRACE-REF> <TRACE-REF DEST=**"STRUCTURED-REQ" **BASE=**"SAFEX"**>**ECU\_TSR\_01**</TRACE-REF>**

**<L-1 L=**"EN"**>**Independence of signal transformation and communication

**<L-1 L=**"EN"**>**This safety requirement is part of example for

24 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**<!-- optional links for traceability-->**

fault detection must be ensured**</L-1>**

**</TRACE-REFS> <TYPE>**Valid**</TYPE> <DESCRIPTION>**

**</DESCRIPTION> <RATIONALE /> <DEPENDENCIES /> <USE-CASE />**

**<SUPPORTING-MATERIAL>**

**</SUPPORTING-MATERIAL>**

TPS\_SAFEX\_00303**</L-1>**

**<P>**

**</P>**

**<P>**

**</P>**

<span id="page-24-0"></span>**7 Safety Measures**

ures.

**element**

**<TRACE>**

by the implementors.

*[SAFEX\\_00016,](#page-8-18) [RS\\_SAFEX\\_00023\)](#page-8-19)*

**<!-- Example safety mechanism -->**

not just implicitly communicated.

Safety of a system is achieved by means of *safety measures* that are applied at various stages of the development process and *safety mechanisms* which are implemented in a number of technologies into the system. This specification considers safety measures beyond the scope of the pure AUTOSAR software stack for a number of reasons:

• Software safety often relies on (external) hardware mechanisms for achieving its safety integrity, such as memory protection and partitioning, ECC/EDC, lock-step modes, external watchdogs, etc. During implementation these context dependencies should be explicitly part of the "runtime contract" for any software and

• Error detection and error handling will typically involve a complex interaction between both SW and HW, from the monitoring to the interrupt and handling routine(s), down to the shutoff paths of the actuator. Therefore any software safety mechanism shall be aware of the technological environment, safe state at system

• Software integration requires verification of the effectiveness of the safety mechanisms. If the software specification states which safety mechanisms are implemented or which measures are conducted, consistency checks and (semi-) automatic verification becomes possible, which in turn reduces systematic fail-

• Finally, any software is influenced by the HW/platform on which it runs. Understanding and avoiding (systematic) failures is only possible if the system level intend for a safety mechanism is documented, accessible and well understood

AUTOSAR provides already a number of safety mechanisms and features that can be used to implement safe software, for example end to end protection, program flow monitoring, watchdog manager, and so on. These features can be used as target for a mapping of [\[TPS\\_SAFEX\\_00305\]](#page-19-3). Note that this specification does not specify any

<span id="page-24-1"></span>**[TPS\_SAFEX\_00401] Definition of Safety Measure or Safety Mechanism** dA safety measure (or safety mechanism) shall be described as [TraceableText](#page-34-0). The category attribute shall mark the text block with SAFETY\_MEASURE or SAFETY\_MECHANISM respectively.c*[\(RS\\_SAFEX\\_00013,](#page-8-16) [RS\\_SAFEX\\_00015,](#page-8-17) [RS\\_-](#page-8-18)*

<span id="page-24-2"></span>**[TPS\_SAFEX\_00402] Unique identifier for safety measures** dA safety measure/mechanism shall receive a unique identifier as [shortName](#page-30-0). The ID shall be

**Listing 7.1: Example for the AUTOSAR XML representation of an ASIL attribute at an**

25 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

constraints on the textual descriptions except the requirements in this section.

unique across the extent of an AUTOSAR project.c*[\(RS\\_SAFEX\\_00017\)](#page-8-20)*

level, potential failures and constraints implied by the HW.

**<SHORT-NAME>**SM\_E2E**</SHORT-NAME>**

**<SDG GID=**"ALLOCATION"**>**

data and the

**<CATEGORY>**SAFETY\_MECHANISM**</CATEGORY>**

FLM/MyEnd2EndProfile**</SDX-REF>**

**<L-4 L=**"EN"**>**End to End protection of the signal CL15ON**</L-4>**

receiver to detect errors and handle them at runtime**</L-1>**

**<SDX-REF DEST=**"END-TO-END-PROTECTION-SET" **BASE=**"FLM\_swc"**>**/FLM\_swc/

**<L-1 L=**"EN"**>**E2E communication protection enabling the sender to protect

26 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**<LONG-NAME>**

**</LONG-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG> </SDGS> </ADMIN-DATA>**

**<P>**

**</P> </TRACE>** [...]

<span id="page-26-0"></span>**8 Application Notes**

No specific application notes for the current version of this specification.

27 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

<span id="page-27-0"></span>**A Mentioned Class Tables**

*Package* M2::MSR::AsamHdo::AdminData

basically four kinds of meta-data

*Attribute Type Mult. Kind Note*

*Class* **AdminData**

*Base ARObject*

docRevision (ordered)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document, but which are not contained

<span id="page-27-1"></span>administration information is to be treated as meta-data such as revision id or state of the file. There are

information can be given in general as well as related to a particular company.

DocRevision \* aggr This allows to denote information about the current

first. **Tags:**

**Tags:**

language LEnum 0..1 attr This attribute specifies the master language of the

sdg [Sdg](#page-31-0) \* aggr This property allows to keep special data which is not

5

28 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

• Revision information covering e.g. revision number, state, release date, changes. Note that this

revision of the object.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=50 xml.typeElement=false xml.typeWrapperElement=false

the master language is priority. **Tags:**xml.sequenceOffset=20

keep e.g. tool specific data. **Stereotypes:** atpSplitable

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=60 xml.typeElement=false xml.typeWrapperElement=false

Note that information about previous revisions can also be logged here. The entries shall be sorted descendant by date in order to reflect the history. Therefore the most recent entry representing the current version is denoted

document or the document fragment. The master language is the one in which the document is maintained and from which the other languages are derived from. In particular in case of inconsistencies, the information in

represented by the standard model. It can be utilized to

atp.Splitkey=sdg, sdg.variationPoint.shortLabel

directly in the scope of describing specific meta-model semantics.

• The language and/or used languages.

• Document meta-data specific for a company

*Note* AdminData represents the ability to express administrative information for an element. This

in the document. Therefore it should only be specified in the top level admin data. For each language provided in the document there is one entry in MultilanguagePlain Text. The content of each entry can be used for illustration of the language. The used language itself depends on the language attribute in the entry.

**Tags:**xml.sequenceOffset=30

4

usedLanguages MultiLanguagePlainText 0..1 aggr This property specifies the languages which are provided

**Table A.1: AdminData**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-28-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResult Point, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifestAddressableObject*, BinaryManifestItemDefinition, *Binary ManifestResource*, BinaryManifestResourceDefinition, BlockState, BswInternalTriggeringPoint, Bsw ModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTp Node, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *Collectable Element*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *Communication Controller*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructural Element*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplicationPartitionMapping, Cp SoftwareClusterToEcuInstanceMapping, CpSoftwareClusterToResourceMapping, *CryptoService Mapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogic Address, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, Ecuc ContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, Ecuc Query, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPdu Pool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, Mode SwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntity Group, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslation ElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, [StructuredReq,](#page-32-0) Sw GenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TDCpSoftwareClusterMapping, TDCp SoftwareClusterResourceMapping, TcpOptionFilterList, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, Topic1, TpAddress, TraceableTable, [TraceableText,](#page-34-0) *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

VariableAccess, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

5

29 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

*Class* **AdminData**

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-30-2)*

4

adminData [AdminData](#page-27-1) 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.2: Identifiable**

30 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

<span id="page-29-0"></span>uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**xml.sequenceOffset=-40

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Attribute Type Mult. Kind Note*

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the

same as the name of an XML - element.

element, white space should be preserved by applications. It is defined according to xml:space as

**Tags:**xml.attribute=true

xml.roleElement=false xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

declared by W3C.

xml.attribute=true xml.attributeRef=true xml.enforceMinMultiplicity=true

xml.name=space xml.nsPrefix=xml

**Tags:**

**Tags:**

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Class* **Sd**

*Base ARObject*

*Package* M2::MSR::AsamHdo::SpecialData

*Note* This class represents a primitive element in a special data group.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-30-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

*Attribute Type Mult. Kind Note*

<span id="page-30-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

<span id="page-30-1"></span>ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.3: Referrable**

gid NameToken 1 attr This attributes specifies an identifier. Gid comes from the

xmlSpace XmlSpaceEnum 0..1 attr This attribute is used to signal an intention that in that

**Table A.4: Sd**

31 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

value VerbatimStringPlain 1 attr This is the value of the special data.

SGML/XML-Term "Generic Identifier" which is the element name in XML. The role of this attribute is the

Identifiable to the sdg. By this, a shortName etc. can be

same as the name of an XML - element.

**Tags:**xml.attribute=true

assigned to the Sdg.

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=60

**Stereotypes:** atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=50

SpeicalData.

**Tags:**

groups. By this, any structure can be represented in

Sdg even to establish arbitrary relationships.

*Class* **Sdg**

*Base ARObject*

sdgContents Type

*Package* M2::MSR::AsamHdo::SpecialData

*Class* <<atpMixed>> **SdgContents** *Package* M2::MSR::AsamHdo::SpecialData

*Attribute Type Mult. Kind Note*

*Base ARObject*

<span id="page-31-0"></span>explicitly modeled in the meta-model.

*Attribute Type Mult. Kind Note*

*Note* Sdg (SpecialDataGroup) is a generic model which can be used to keep arbitrary information which is not

moderately since all elements should be defined in the meta-model.

Caption is available, it is possible to establish a reference to the sdg structure.

sdgCaption SdgCaption 0..1 aggr This aggregation allows to assign the properties of

[SdgContents](#page-31-3) 0..1 aggr This is the content of the Sdg.

<span id="page-31-3"></span>**Table A.5: Sdg**

*Note* This meta-class represents the possible contents of a special data group. It can be an arbitrary mix of

sdg [Sdg](#page-31-0) 0..1 aggr This aggregation allows to express nested special data

<span id="page-31-2"></span>sdx [Referrable](#page-30-2) 0..1 ref Reference to any identifiable element. This allows to use

5

32 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

references, of primitive special data and nested special data groups.

sd [Sd](#page-30-1) 0..1 aggr This is one particular special data element.

sdf Sdf 0..1 aggr This is one particular special data element.

<span id="page-31-1"></span>gid NameToken 1 attr This attributes specifies an identifier. Gid comes from the

Sdg can have various contents as defined by sdgContentsType. Special Data should only be used

Thereby SDG should be considered as a temporary solution when no explicit model is available. If an sdg

4

<span id="page-32-0"></span>**Table A.6: SdgContents**

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-28-0)*, *MultilanguageReferrable*, *Paginateable*, *[Referrable](#page-30-2)*,

appliesTo standardNameEnum \* attr This attribute represents the platform the requirement is

conflicts DocumentationBlock 0..1 aggr This represents an informal specification of conflicts.

date DateTime 1 attr This represents the date when the requirement was

dependencies DocumentationBlock 0..1 aggr This represents an informal specifiaction of

<span id="page-32-1"></span>description DocumentationBlock 0..1 aggr Ths represents the general description of the

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or authority

rationale DocumentationBlock 0..1 aggr This represents the rationale of the requirement.

remark DocumentationBlock 0..1 aggr This represents an informal remark. Note that this is not

5

33 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

DocumentationBlock 0..1 aggr This represents an informal specifiaction of the

assigned to. **Tags:**

initiated.

xml.sequenceOffset=25

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=5

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=8

which issued the requirement. **Tags:**xml.sequenceOffset=6

**Tags:**xml.sequenceOffset=20

essential part of the requirement. **Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=50

supporting material.

modeled as annotation, since these remark is still

superclass Traceable. **Tags:**xml.sequenceOffset=30

requirement.

requirement.

**Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=postBuild

xml.namePlural=APPLIES-TO-DEPENDENCIES

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

sdxf [Referrable](#page-30-2) 0..1 ref Additional reference with variant support.

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

features are collected.

*Attribute Type Mult. Kind Note*

*[Traceable](#page-33-1)*

*Class* <<atpMixed>> **SdgContents**

*Class* **StructuredReq**

supporting Material

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

requirements / constraints. This supports for example the

ProjectObjectives <- MainRequirements <- Features <-

4

acceptance tests.

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=7

**Tags:**xml.sequenceOffset=35

testedItem [Traceable](#page-33-1) \* ref This assocation represents the ability to trace on the

type String 1 attr This attribute allows to denote the type of requirement to

useCase DocumentationBlock 0..1 aggr This describes the relevant use cases. Note that formal

**Table A.7: StructuredReq**

while still maintaining the consistent sequence of shortName, longName, category.

<span id="page-33-1"></span>**Table A.8: TraceReferrable**

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

<span id="page-33-0"></span>trace [Traceable](#page-33-1) \* ref This assocation represents the ability to trace to upstream

**Table A.9: Traceable**

34 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

bottom up tracing

RequirementSpecs <- BSW/AI **Tags:**xml.sequenceOffset=20

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

etc.

relation.

Even if the model seems to be a bit awkward, it ensures backwards compatibility of the schema. This approach allows to have subclasses of Traceable which are either Identifiable or only Referrable

*Class* **StructuredReq**

*Class TraceReferrable* (abstract)

*Class Traceable* (abstract)

*Subclasses*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* [StructuredReq,](#page-32-0) *TimingConstraint*, TraceableTable, [TraceableText](#page-34-0)

reference target for all Traceables. *Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-30-2)*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-30-2)*

*Attribute Type Mult. Kind Note* – – – – –

*Note* This meta class is intended to add the category to the subclasses of Traceable.

*Class* **TraceableText**

*Class* **Xfile**

*[Traceable](#page-33-1)*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

<span id="page-34-0"></span>• **shortName** represents the tag for tracing • **longName** represents the head line

• **category** represents the kind of the tagged text

The following approach applies:

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::TextModel::InlineTextElements

*Base ARObject*, *[Referrable](#page-30-2)*, *SingleLanguageReferrable Attribute Type Mult. Kind Note*

*Note* This represents to reference an external file within a documentation.

*Note* This meta-class represents the ability to denote a traceable text item such as requirements etc.

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-28-0)*, *MultilanguageReferrable*, *Paginateable*, *[Referrable](#page-30-2)*,

<span id="page-34-1"></span>**Table A.10: TraceableText**

<span id="page-34-2"></span>tool String 0..1 attr This element describes the tool which was used to

url Url 0..1 aggr This represents the URL of the external file.

<span id="page-34-3"></span>toolVersion String 0..1 attr This element describes the tool version which was used

**Table A.11: Xfile**

35 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=30

generate the corresponding Xfile . Kept as a string since no specific syntax can be provided to denote a tool.

to generate the corresponding xfile. Kept as a string,

since no specific syntax can be specified.

text DocumentationBlock 1 aggr This represents the text to which the tag applies.

<span id="page-35-0"></span>**B History of Constraints and Specification Items**

**according to AUTOSAR Release R4.2.1**

<span id="page-35-2"></span>**B.1.1 Created Traceables in R4.2.1**

[\[TPS\\_SAFEX\\_00104\]](#page-13-2) Status attribute

[\[TPS\\_SAFEX\\_00101\]](#page-12-1) Description of safety requirements

[\[TPS\\_SAFEX\\_00103\]](#page-12-2) Unique identifier of safety requirements

[\[TPS\\_SAFEX\\_00201\]](#page-16-1) ASIL attribute of safety requirements [\[TPS\\_SAFEX\\_00202\]](#page-17-0) ASIL for AUTOSAR elements (optional) [\[TPS\\_SAFEX\\_00301\]](#page-18-1) Safety requirement refinement relations [\[TPS\\_SAFEX\\_00302\]](#page-18-2) Decomposition of safety requirements

[\[TPS\\_SAFEX\\_00102\]](#page-13-1) Type of safety requirements

[\[TPS\\_SAFEX\\_00105\]](#page-13-0) External Safety Requirements

[\[TPS\\_SAFEX\\_00303\]](#page-19-0) Independence requirement link

[\[TPS\\_SAFEX\\_00305\]](#page-19-3) Mapping of safety requirements to safety measures [\[TPS\\_SAFEX\\_00306\]](#page-19-1) Allocation of safety requirements to AUTOSAR elements [\[TPS\\_SAFEX\\_00307\]](#page-19-2) Allocation of safety measures to AUTOSAR elements

[\[TPS\\_SAFEX\\_00308\]](#page-20-0) Realizes relationship of AUTOSAR elements [\[TPS\\_SAFEX\\_00309\]](#page-19-4) Alternative relationship of the mapping relation [\[TPS\\_SAFEX\\_00401\]](#page-24-1) Definition of Safety Measure or Safety Mechanism

[\[TPS\\_SAFEX\\_00402\]](#page-24-2) Unique identifier for safety measures

<span id="page-35-3"></span>**B.1.2 Changed Traceables in R4.2.1**

<span id="page-35-4"></span>**B.1.3 Deleted Traceables in R4.2.1**

none

none

**Number Heading**

<span id="page-35-1"></span>**B.1 Constraint and Specification Item History of this document**

**Table B.1: Created Traceables in R4.2.1**

36 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

<span id="page-36-0"></span>**B.1.4 Created Constraints in R4.2.1**

[\[constr\\_6201\]](#page-17-3) Consistency of ASIL values

<span id="page-36-1"></span>**B.1.5 Changed Constraints in R4.2.1**

<span id="page-36-2"></span>**B.1.6 Deleted Constraints in R4.2.1**

<span id="page-36-4"></span>**B.2.1 Added Traceables in R4.2.2**

<span id="page-36-5"></span>**B.2.2 Changed Traceables in R4.2.2**

<span id="page-36-6"></span>**B.2.3 Deleted Traceables in R4.2.2**

<span id="page-36-7"></span>**B.2.4 Added Constraints in R4.2.2**

<span id="page-36-8"></span>**B.2.5 Changed Constraints in R4.2.2**

[\[constr\\_6200\]](#page-17-2) Safety goals have no decomposed ASIL

[\[constr\\_6202\]](#page-18-3) Decomposition into two safety requirements

**Table B.2: Created Constraints in R4.2.1**

<span id="page-36-3"></span>**B.2 Constraint and Specification Item History of this document**

37 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**according to AUTOSAR Release R4.2.2**

**Number Heading**

none

none

none

none

none

none

none

<span id="page-37-0"></span>**B.2.6 Deleted Constraints in R4.2.2**

<span id="page-37-2"></span>**B.3.1 Added Traceables in R4.3.0**

<span id="page-37-3"></span>**B.3.2 Changed Traceables in R4.3.0**

<span id="page-37-4"></span>**B.3.3 Deleted Traceables in R4.3.0**

<span id="page-37-5"></span>**B.3.4 Added Constraints in R4.3.0**

<span id="page-37-6"></span>**B.3.5 Changed Constraints in R4.3.0**

<span id="page-37-7"></span>**B.3.6 Deleted Constraints in R4.3.0**

[\[constr\\_6203\]](#page-18-4) Decomposing only one safety requirement

**Number Heading**

<span id="page-37-1"></span>**B.3 Constraint and Specification Item History of this document**

**Table B.3: Added Constraints in R4.3.0**

38 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**according to AUTOSAR Release R4.3.0**

none

none

none

none

none

none

<span id="page-38-0"></span>**B.4 Constraint and Specification Item History of this document**

<span id="page-38-7"></span>**B.5 Constraint and Specification Item History of this document**

39 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**according to AUTOSAR Release R4.4.0**

**according to AUTOSAR Release R4.3.1**

<span id="page-38-1"></span>**B.4.1 Added Traceables in R4.3.1**

<span id="page-38-2"></span>**B.4.2 Changed Traceables in R4.3.1**

<span id="page-38-3"></span>**B.4.3 Deleted Traceables in R4.3.1**

<span id="page-38-4"></span>**B.4.4 Added Constraints in R4.3.1**

<span id="page-38-5"></span>**B.4.5 Changed Constraints in R4.3.1**

<span id="page-38-6"></span>**B.4.6 Deleted Constraints in R4.3.1**

<span id="page-38-8"></span>**B.5.1 Added Traceables in R4.4.0**

<span id="page-38-9"></span>**B.5.2 Changed Traceables in R4.4.0**

none

none

none

none

none

none

none

none

<span id="page-39-0"></span>**B.5.3 Deleted Traceables in R4.4.0**

<span id="page-39-1"></span>**B.5.4 Added Constraints in R4.4.0**

<span id="page-39-2"></span>**B.5.5 Changed Constraints in R4.4.0**

<span id="page-39-3"></span>**B.5.6 Deleted Constraints in R4.4.0**

<span id="page-39-5"></span>**B.6.1 Added Traceables in R19-11**

<span id="page-39-6"></span>**B.6.2 Changed Traceables in R19-11**

<span id="page-39-7"></span>**B.6.3 Deleted Traceables in R19-11**

<span id="page-39-8"></span>**B.6.4 Added Constraints in R19-11**

<span id="page-39-4"></span>**B.6 Constraint and Specification Item History of this document**

40 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**according to AUTOSAR Release R19-11**

none

none

none

none

none

none

none

none

<span id="page-40-0"></span>**B.6.5 Changed Constraints in R19-11**

<span id="page-40-1"></span>**B.6.6 Deleted Constraints in R19-11**

<span id="page-40-3"></span>**B.7.1 Added Traceables in R20-11**

<span id="page-40-4"></span>**B.7.2 Changed Traceables in R20-11**

<span id="page-40-5"></span>**B.7.3 Deleted Traceables in R20-11**

<span id="page-40-6"></span>**B.7.4 Added Constraints in R20-11**

<span id="page-40-7"></span>**B.7.5 Changed Constraints in R20-11**

<span id="page-40-8"></span>**B.7.6 Deleted Constraints in R20-11**

<span id="page-40-2"></span>**B.7 Constraint and Specification Item History of this document**

41 of 41 Document ID 671: AUTOSAR\_TPS\_SafetyExtensions

**according to AUTOSAR Release R20-11**

none

none

none

none

none

none

none

none