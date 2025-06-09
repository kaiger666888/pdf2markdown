**Document Title** Application Design Patterns

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 672

Catalogue

**Document Change History**

• Editorial changes

sensor interface

implemented

namespace

Final to published

• Editorial changes

• Editorial changes

• minor changes

1 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

of consolidated values

• Signal quality states introduction • Extension of definition of electrical

• Subfunctions per layer defined • Capability information introduced • FAQ and known issues section

• Separation of Sensor and Actuator in

• Changed Document Status from

• generalization of arbitration pattern, three examples: several setpoint requesters, several providers of estimated values, several providers

• reconsideration of signal definitions and tailored pattern for smart actuators and actuators with no

• First Release of document. Patterns

**–** Sensor and Actuator Pattern **–** Arbitration of Several Set-point

Requester Pattern • Previously published as part of

EXP\_AIPowertrain

feedback loop

• minor changes

covered:

2 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

• specification items added

2015-07-31 4.2.2

2014-10-31 4.2.1

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 About Patterns](#page-10-0) 11

[3 Sensor and Actuator Pattern](#page-12-0) 13

[1.1 Document conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Requirements Tracing](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Types of Pattern](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Describing Patterns](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Motivation](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2 Also Known As](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.3 Applicability](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.4 Solution](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.5 Naming](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.6 Example](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.6.1 Throttle Valve](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.6.2 Turbo Charger](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.6.3 Turbo Charger with Stages and Banks](#page-24-0) . . . . . . . . . . . . . 25 [3.6.4 Actuator without Feedback Loop](#page-25-0) . . . . . . . . . . . . . . . . 26 [3.6.5 Standard Sensor](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.6.6 Standard Sensor for Environment Temperature](#page-27-0) . . . . . . . . 28 [3.6.7 Distributing Device Abstraction](#page-28-0) . . . . . . . . . . . . . . . . . 29 [3.7 Sample Code and Model](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.8 Typical location of some common function within the specified layers](#page-32-0) . 33 [3.8.1 Virtual Device Coordinator \(DevCoorrVirt\)](#page-32-1) . . . . . . . . . . . 33 [3.8.1.1 Conversion and linearization of physical requested](#page-33-0)

[value](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[function test](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34

[tuator](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[3.8.1.2 DCM service / Diagnostic tester interface for basic](#page-33-1)

[3.8.1.6 Coordination of activation and deactivation of the ac-](#page-34-3)

[3.8.2 Actuator Device Driver \(DevDrvrActr\)](#page-35-0) . . . . . . . . . . . . . 36 [3.8.2.1 Dither of output value](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [3.8.2.2 Release function of output value](#page-35-2) . . . . . . . . . . . 36 [3.8.2.3 Limitation](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [3.8.2.4 Feed forward controller](#page-36-1) . . . . . . . . . . . . . . . . . 37 [3.8.2.5 Closed loop controller](#page-36-2) . . . . . . . . . . . . . . . . . 37 [3.8.2.6 Set point limitation](#page-36-3) . . . . . . . . . . . . . . . . . . . 37 [3.8.2.7 Set point gradient limitation](#page-36-4) . . . . . . . . . . . . . . 37 [3.8.2.8 Control deviation monitoring](#page-36-5) . . . . . . . . . . . . . . 37 [3.8.2.9 Capability](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38

4 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

[3.8.1.3 Cleaning / Ice breaking](#page-34-0) . . . . . . . . . . . . . . . . . 35 [3.8.1.4 Dither of setpoint](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35 [3.8.1.5 Release function of setpoint](#page-34-2) . . . . . . . . . . . . . . 35

**Table of Contents**

[3.8.3 Electrical Actuator Driver \(DrvrActrElec\)](#page-38-0) . . . . . . . . . . . . 39 [3.8.3.1 Power stage monitoring](#page-39-0) . . . . . . . . . . . . . . . . 40 [3.8.4 Virtual Device Driver \(DevSnsrVirt\)](#page-39-1) . . . . . . . . . . . . . . . 40 [3.8.4.1 Substitution](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . 40 [3.8.4.2 Inertia compensation](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [3.8.4.3 Signal qualifier evaluation](#page-40-1) . . . . . . . . . . . . . . . 41

[3.8.4.4 DCM service / Diagnostic tester interface for basic](#page-40-2)

[3.9 Known Issues](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [3.10 FAQ](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [3.11 Known Uses](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [3.12 Related Patterns](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [3.13 Anti-Patterns One Should be Aware of](#page-45-2) . . . . . . . . . . . . . . . . . . 46 [3.14 Further Readings](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[4 Arbitration between several requesters or providers](#page-46-0) 47

[5 Signal Quality States](#page-55-0) 56

5 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

[5.1 Problem](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [5.2 Applicability](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [5.3 Solution](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[4.1 Problem](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [4.2 Applicability](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [4.3 Solution](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [4.4 Examples](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [4.4.1 Several Setpoint Requesters](#page-49-1) . . . . . . . . . . . . . . . . . . 50 [4.4.2 Several Providers of Consolidated Values](#page-50-0) . . . . . . . . . . . 51 [4.4.3 Several Providers of Estimated Values](#page-52-0) . . . . . . . . . . . . . 53 [4.5 Sample Code and Model](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [4.6 Known Uses](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [4.7 Related Patterns](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[3.8.4.5 Plausibilization](#page-40-3) . . . . . . . . . . . . . . . . . . . . . 41 [3.8.5 Sensor Device Driver \(DevDrvrSnsr\)](#page-41-0) . . . . . . . . . . . . . . 42 [3.8.5.1 High level filtering](#page-41-1) . . . . . . . . . . . . . . . . . . . . 42 [3.8.5.2 Offset adaption](#page-41-2) . . . . . . . . . . . . . . . . . . . . . 42 [3.8.5.3 Zero point adaption](#page-42-0) . . . . . . . . . . . . . . . . . . . 43 [3.8.5.4 Drift detection](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . 43 [3.8.5.5 Conversion](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . 43 [3.8.5.6 Physical signal gradient calculation](#page-42-3) . . . . . . . . . . 43 [3.8.5.7 Physical signal gradient check](#page-42-4) . . . . . . . . . . . . . 43 [3.8.5.8 Stuck check diagnosis](#page-42-5) . . . . . . . . . . . . . . . . . 43 [3.8.5.9 Physical signal range check](#page-43-0) . . . . . . . . . . . . . . 44 [3.8.6 Electrical Sensor Driver \(DrvrSnsrElec\)](#page-43-1) . . . . . . . . . . . . 44 [3.8.6.1 Basic filter](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . 44 [3.8.6.2 Voltage compensation](#page-44-0) . . . . . . . . . . . . . . . . . 45 [3.8.6.3 Electrical diagnosis](#page-44-1) . . . . . . . . . . . . . . . . . . . 45

[function test](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . 41

[A Change History](#page-57-0) 58

[B Mentioned Class Tables](#page-59-0) 60

6 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

[A.1 Change History AUTOSAR R4.3.0](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58 [A.1.1 Added Constraints in R4.3.0](#page-57-2) . . . . . . . . . . . . . . . . . . 58 [A.1.2 Changed Constraints in R4.3.0](#page-57-3) . . . . . . . . . . . . . . . . . 58 [A.1.3 Deleted Constraints in R4.3.0](#page-57-4) . . . . . . . . . . . . . . . . . . 58 [A.1.4 Added Specification Items in R4.3.0](#page-57-5) . . . . . . . . . . . . . . 58 [A.1.5 Changed Specification Items in R4.3.0](#page-57-6) . . . . . . . . . . . . 58 [A.1.6 Deleted Specification Items in R4.3.0](#page-57-7) . . . . . . . . . . . . . 58 [A.2 Change History AUTOSAR R4.2.2](#page-57-8) . . . . . . . . . . . . . . . . . . . . 58 [A.2.1 Added Constraints in R4.2.2](#page-57-9) . . . . . . . . . . . . . . . . . . 58 [A.2.2 Changed Constraints in R4.2.2](#page-58-0) . . . . . . . . . . . . . . . . . 59 [A.2.3 Deleted Constraints in R4.2.2](#page-58-1) . . . . . . . . . . . . . . . . . . 59 [A.2.4 Added Specification Items in R4.2.2](#page-58-2) . . . . . . . . . . . . . . 59 [A.2.5 Changed Specification Items in R4.2.2](#page-58-3) . . . . . . . . . . . . 59 [A.2.6 Deleted Specification Items in R4.2.2](#page-58-4) . . . . . . . . . . . . . 59 [A.3 Change History AUTOSAR R4.2.1](#page-58-5) . . . . . . . . . . . . . . . . . . . . 59 [A.3.1 Added Constraints in R4.2.1](#page-58-6) . . . . . . . . . . . . . . . . . . 59 [A.3.2 Added Specification Items in R4.2.1](#page-58-7) . . . . . . . . . . . . . . 59

**References**

<span id="page-6-1"></span><span id="page-6-0"></span>[1] ANTLR parser generator V3

<span id="page-6-2"></span>[3] SW-C and System Modeling Guide

AUTOSAR\_MOD\_AISpecification

AUTOSAR\_TR\_SWCModelingGuide

<span id="page-6-3"></span>[4] XML Specification of Application Interfaces

[http://en.wikipedia.org/wiki/Architectural\\_pattern](http://en.wikipedia.org/wiki/Architectural_pattern)

[http://en.wikipedia.org/wiki/Design\\_Pattern](http://en.wikipedia.org/wiki/Design_Pattern)

<http://c2.com/cgi/wiki?DesignPatternTemplate>

<http://www.sei.cmu.edu/reports/09tr010.pdf>

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

7 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<http://en.wikipedia.org/wiki/Anti-pattern>

<span id="page-6-9"></span>[10] Software Design Pattern Template

<span id="page-6-11"></span>[12] Software Component Template

<span id="page-6-12"></span>[13] Layered Software Architecture

[http://en.wikipedia.org/wiki/Software\\_design\\_pattern](http://en.wikipedia.org/wiki/Software_design_pattern)

AUTOSAR\_TPS\_StandardizationTemplate

[2] Standardization Template

<span id="page-6-4"></span>[5] Main Requirements

<span id="page-6-5"></span>[6] Architectural Pattern

<span id="page-6-7"></span>[8] Design Pattern

<span id="page-6-8"></span>[9] Anti Pattern

AUTOSAR\_RS\_Main

<span id="page-6-6"></span>[7] Software Design Pattern

<span id="page-6-10"></span>[11] Secure Design Patterns

<span id="page-7-0"></span>**1 Introduction**

gering.

document:

[fier](#page-63-0)

<span id="page-7-1"></span>**1.1 Document conventions**

part of a shortName.

plied blueprint

[nentType](#page-66-0).

[SwComponentPrototype](#page-66-1).

short name [TPS\_STDT\_00004].

used in names are those standardized in [\[4\]](#page-6-3).

Technical terms (Class Names) are typeset in mono spaced font, e.g. FrameTrig-

When defining name patterns the syntax defined according to ANTLR is used [\[1\]](#page-6-0). The grammar for name patterns as defined in [\[2\]](#page-6-1), [TPS\_STDT\_00055], is used. In the following we just list the most important placeholders that are used throughout the

**anyName** This represents a string which is valid shortName according to [Identi-](#page-63-0)

**anyNamePart** This represents a string (([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?) which is valid

**blueprintName** This represents the shortName / shortLabel / symbol of the ap-

**componentName** This represents the shortName of the BSW module resp.

**componentTypeName** This represents the shortName of the dedicated [SwCompo-](#page-66-0)

**componentPrototypeName** This represents the shortName of the dedicated

**keyword** This represents the [abbrName](#page-64-0) of a keyword acting as a name part of the

For a complete description see [\[2\]](#page-6-1), [TPS\_STDT\_00055]. Additionally we assume that the naming rules as defined in [\[3\]](#page-6-2) are fulfilled. If applicable and available the keywords

8 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

ject. "Related" mainly could be both, aggregating or referencing.

**index** This represents a numerical index applicable for example to arrays.

Additionally we extend the grammar using the following place holders:

**anyLongName** This represents a string which is a valid longName.

ASW SwComponentType / ASW component prototype related to the derived ob-

The placeholder componentName in particular supports multiple derivation of a [PortPrototypeBlueprint](#page-65-0) in the context of different software component

shortName pattern to avoid invalid shortNames.

types resp. modules [TPS\_STDT\_00036].

Hint: The place holder "anyNamePart" shall not be used at the beginning of a

Additionally we assume that [TR\_SWNR\_0064] is fulfilled. This means that the long name starts with a capital letter and that all words except articles (e.g. "a", "the"), prepositions (e.g. "at", "by", "to") and conjunctions (e.g. "and", "or") start

**anyLongNamePart** This represents a string which is a valid part of a longName.

9 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

with a capital letter as well.

<span id="page-9-0"></span>**1.2 Requirements Tracing**

Requirements against this document are stated in the requirements document [\[5\]](#page-6-4).

<span id="page-9-8"></span>**[RS\_Main\_00060]** Standardized Application Communication Interface [\[TR\\_AIDPC\\_00006\]](#page-48-0)

<span id="page-9-1"></span>**[RS\_Main\_00080]** Formal Description Language [\[TR\\_AIDPC\\_00001\]](#page-12-4)

<span id="page-9-2"></span>**[RS\_Main\_00130]** Hardware Abstraction Layer [\[TR\\_AIDPC\\_00001\]](#page-12-4)

tion about individual specification items that fulfill a given requirement.

<span id="page-9-3"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-9-4"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-9-5"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

<span id="page-9-6"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

architecture

**Requirement Description Satisfied by**

communication mechanisms for applications

reallocation of AUTOSAR Application Software

commonly used by Application Software to support

<span id="page-9-7"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions [\[TR\\_AIDPC\\_00005\]](#page-17-1)

10 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

The following table references the requirements specified in [\[5\]](#page-6-4) and provides informa-

AUTOSAR CP R21-11

[\[TR\\_AIDPC\\_00007\]](#page-48-1)

[\[TR\\_AIDPC\\_00002\]](#page-13-1)

[\[TR\\_AIDPC\\_00002\]](#page-13-1)

[\[TR\\_AIDPC\\_00001\]](#page-12-4) [\[TR\\_AIDPC\\_00002\]](#page-13-1) [\[TR\\_AIDPC\\_00003\]](#page-13-2)

[\[TR\\_AIDPC\\_00001\]](#page-12-4) [\[TR\\_AIDPC\\_00002\]](#page-13-1)

[\[TR\\_AIDPC\\_00001\]](#page-12-4) [\[TR\\_AIDPC\\_00002\]](#page-13-1) [\[TR\\_AIDPC\\_00003\]](#page-13-2) [\[TR\\_AIDPC\\_00004\]](#page-14-0)

[\[TR\\_AIDPC\\_00003\]](#page-13-2)

This document gives an overview of the patterns defined in AUTOSAR for ease the usage of AUTOSAR architecture, AUTOSAR application interfaces and the AUTOSAR

**Architectural Pattern** An architectural pattern is a standard design in the field of soft-

**Design Pattern** In software engineering, a design pattern is a general reusable solu-

**Solution Pattern** A solution pattern describes a generic solution for a specific problem

**Design Patterns** A design pattern in architecture and computer science is a formal

**Anti-Patterns** In software engineering, an anti-pattern (or anti-pattern) is a pattern

The description of the patterns in this document follow a predefined structure. This structure was created based on the contents of the documents [\[7\]](#page-6-6), [\[10\]](#page-6-9), [\[11\]](#page-6-10), [\[1\]](#page-6-0), and

A pattern is described in a separate section and the header of the particular pattern contains the name of the pattern and the pattern identification (standardized name):

11 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

monly used but is ineffective and/or counterproductive in practice [\[9\]](#page-6-8).

way of documenting a solution to a design problem in a particular field of expertise

used in social or business operations or software engineering that may be com-

ware architecture. The concept of an architectural pattern has a broader scope than the concept of design pattern. The architectural patterns address various issues in software engineering, such as computer hardware performance limita-

tion to a commonly occurring problem within a given context in software design. A design pattern is not a finished design that can be transformed directly into source or machine code. It is a description or template for how to solve a problem that can be used in many different situations. Patterns are formalized best practices that the programmer must implement themselves in the application [\[7\]](#page-6-6).

meta-model. The focus is on application software (ASW).

The following categories/classifications of patterns are distinguished:

tions, high availability and minimization of a business risk [\[6\]](#page-6-5).

like for example error handling or job scheduling [\[6\]](#page-6-5).

An orthogonal classification of patterns is the following:

<span id="page-10-0"></span>**2 About Patterns**

<span id="page-10-1"></span>**2.1 Types of Pattern**

[\[8\]](#page-6-7).

[\[2\]](#page-6-1).

<span id="page-10-2"></span>**2.2 Describing Patterns**

{pattern name} ({pattern identification})

None

None

plicable

At the very beginning of the section describing a specific pattern the classification is

design pattern and its general rationale and purpose.

characteristics a system must have for the pattern to be useful in the design or implementation of the

scription of the pattern. This provides a detailed specification of the structural aspects of the pattern, using appro-

that are usable or should be used in the context of the pat-

example of how to implement

pattern, taken from existing

some relationship with the pattern; discussion of the differences between the pattern

**Table 2.1: Pattern Description Template**

12 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

The type of the pattern is one of the categories described in section [2.1.](#page-10-1)

Problem Yes The problem solved by the

Also Known As No Other names for the pattern,

Applicability Yes A general description of the

Solution Yes A textual or graphical de-

Naming No Describes naming pattern

Example Yes Example how to apply the

Known Uses No Examples of the use of the

Related Patterns No Other patterns that have

Anti-Patterns No Anti-Patterns you should be

Reading No Further material worthwhile

tern.

pattern.

the pattern.

aware of.

to know.

No Code or model providing an

systems or literature.

and similar patterns.

Section Mandatory Instruction Additional Information

if any are known.

program.

priate notations.

given as shown below:

Sample Code and

Model

**Classification** {type of pattern} Pattern

AUTOSAR CP R21-11

Indications: something you notice, hinting that this pattern may be applicable Contraindications: something that would indicate that this pattern would not be ap-

Also think about *Overdose Effect*: what undesirable thing happens if you keep applying the suggested action over and

Also think about *Side Effects*: new problems that you might expect to crop up upon applying the solution, or new issues that

Name pattern follow syntax defined according to ANTLR like it was decided to use in [\[2\]](#page-6-1), e.g. in

Other patterns that relate, either superordinate, subordinate, competitor, or neighboring patterns, with references to where

over and over and over.

come to the fore.

[TPS\_STDT\_00055].

they can be found.

None

None

None

None

None

<span id="page-12-0"></span>**3 Sensor and Actuator Pattern**

The Sensor/Actuator Design Pattern describes how to handle sensors or actuators that

The main intention of this pattern is standardizing application interfaces for SWC con-

• Independence of application software from concrete sensors and actuators con-

• Different code sharing cooperation models (software sharing), thus supporting

For standardizing interfaces it is useful to have an architectural design overview of a sensor/actuator composition. Therefore it was decided to create an architectural design pattern first and define the interface inside next. In a first step a layer model containing the main interfaces between those layers is created. Then the most common functions within the layers are defined and described for a common understanding in a second step. In the third step it is planned to describe also the interfaces in these

The pattern in general is a strong recommendation but is not mandatory to be followed. The interfaces which are standardized as a result from the pattern will be reserved exactly for the described usecase and shall not be used for other purpose even if the

The *Device Abstraction* is located above the RTE. It is a set of software components that abstracts from the sensors and actuators connected to a specific ECU. It uses

13 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

are connected to an ECU in the context of an overall architecture.

• Reusable code between different sensors and actuators.

trolling sensors and actuators, it focuses on aspects of:

• Deployment of functionality to different ECUs.

This pattern is also known as *Device Abstraction*.

<span id="page-12-4"></span>**[TR\_AIDPC\_00001] Access to Hardware by PSnsrAct** d

**Classification** Design Pattern

nected to a specific ECU.

different business models.

<span id="page-12-1"></span>**3.1 Motivation**

functions from step 2.

pattern is not followed.

<span id="page-12-3"></span>**3.3 Applicability**

<span id="page-12-2"></span>**3.2 Also Known As**

sensor actuator software components, the only components above RTE that are allowed to access the ECU abstraction interface.c*[\(RS\\_Main\\_00080,](#page-9-1) [RS\\_Main\\_00130,](#page-9-2)*

In case direct access to the Micro controller is required because specific interrupts and/or complex Micro controller peripherals to fulfill the special functional and timing requirements of the sensor evaluation or actuator control have to be implemented this pattern cannot be applied. Instead a complex driver implementation shall be used.

<span id="page-13-1"></span>**[TR\_AIDPC\_00002] Collaboration supported by PSnsrAct** dThe Sensor/Actuator Design Pattern supports software sharing (=collaboration between various partners) on different levels: Development partner one might deliver the sensors together with the basic electrical driver software (DrvrSnsrElec), development partner two might deliver the sensor device driver software (DevDrvrSnsr) and the third partner might develop the substitute models together with the virtual device drivers (DevSnsrVirt). There might be different suppliers for the same Sensor/Actuator or there might be sensors/actuators from different vendors used within one and the same system.c*[\(RS\\_Main\\_00080,](#page-9-1) [RS\\_-](#page-9-2)*

In case software sharing shall not be supported it is also possible to just implement the interfaces of the composition of a single sensor or actuator but not following the

<span id="page-13-2"></span>**[TR\_AIDPC\_00003] Deployment/Relocation supported by PSnsrAct** dThe Sensor/Actuator-Pattern also supports different deployment scenarios to ECUs. One ECU might provide the measured value of a sensor whereas another ECU is implementing the model that calculates the estimated value that may substitute the mea-

Note: In general a pattern is not applied without any changes but with extension by

In Figure [3.1](#page-14-1) that was taken from [\[12\]](#page-6-11) an example of the signal flow for a lamp (actuator) and a velocity sensor is shown. This signal flow pattern is refined by this sensor/actu-

14 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

• The composition pattern (splitting of component if they are getting too large and

sured sensor value.c*[\(RS\\_Main\\_00140,](#page-9-3) [RS\\_Main\\_00400,](#page-9-5) [RS\\_Main\\_00410\)](#page-9-6)*

are not maintainable any longer) is combined with this pattern.

combining several patterns to one solution. For example:

• The diagnosis pattern is combined with this pattern.

*[Main\\_00130,](#page-9-2) [RS\\_Main\\_00140,](#page-9-3) [RS\\_Main\\_00150,](#page-9-4) [RS\\_Main\\_00400\)](#page-9-5)*

internal three-level-architecture.

<span id="page-13-0"></span>**3.4 Solution**

ator pattern.

*[RS\\_Main\\_00140,](#page-9-3) [RS\\_Main\\_00150,](#page-9-4) [RS\\_Main\\_00400\)](#page-9-5)*

<span id="page-14-1"></span>**Figure 3.1: Sensor Actuator Signal Flow [\[12\]](#page-6-11)**

<span id="page-14-0"></span>**[TR\_AIDPC\_00004] Layers of PSnsrAct** dThe solution is proposing a three-level lay-

Each layers can be represented by a single [SwComponentType](#page-66-0) or also by a [Com](#page-59-1)[positionSwComponentType](#page-59-1) containing one or more [SwComponentType](#page-66-0)s. The electrical device driver layer in addition must contain at least one [SensorActuator-](#page-65-1)

In Figure [3.2](#page-15-0) the overall structure of the pattern is shown. Recursive elements are optional. Closed loop controlled actuator and position feedback is included. The naming

15 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

ering within a composition representing a sensor or actuator:

• electrical device driver layer,

• virtual device driver layer.

c*[\(RS\\_Main\\_00400\)](#page-9-5)*

[SwComponentType](#page-65-1).

• sensor/actuator device driver layer,

is simplified and will be explained in more detail later.

<span id="page-15-0"></span>**Figure 3.2: Sensor Actuator Pattern for Closed Loop**

The application software can rely on the existence of the consolidated value. The

The calculation of the consolidated value via the setpoint or estimated value is used in case of actuators without feedback loop. In Figure [3.8](#page-26-1) an example of an actuator without feedback loop calculating the consolidated value from the setpoint value is shown. Besides actuators with open loop control there are also smart actuators that can directly deal with the setpoint value itself. In this case the device driver actuator SW-C and the electrical driver actuator SW-C are only routing the setpoint value since

16 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

consolidated value can be calculated from the

• measured and/or raw value.

• estimated value,

• setpoint value,

the controlling of the actuator and thus the calculating of the output value etc. is realized within the smart actuator itself. However, the two layers, electrical device layer and

The pattern can be tailored for a standard sensor. In this case the consolidated value (Consold) is provided and the estimated value (Estimd) is requested, see Figure [3.9.](#page-27-1)

The signal flow is shown in Figure [3.3:](#page-16-0) The electrical raw value is requested from the ECU Abstraction. After basic filtering the signal is converted to a physical value representing the measured value. If the measured value is not suitable for the application the estimated value might be chosen to be the consolidated value, i.e. the value that can be used by the rest of the application software. Some applications request to explicitly know about the physical raw value. This is why this signal is also made available.

<span id="page-16-0"></span>**Figure 3.3: Signal Flow within Sensor and Actuator Pattern**

Please be aware: [SensorActuatorSwComponentType](#page-65-1)s are the only components that are allowed to access ECU Abstraction Software, namely [EcuAbstraction-](#page-60-0)[SwComponentType](#page-60-0). This is shown in Figure [3.4](#page-17-2) taken from [\[13\]](#page-6-12). Access is denoted

17 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

by "IO".

device driver layer, are additionally needed because of diagnosis etc.

<span id="page-17-2"></span>**Figure 3.4: Access to ECU Abstraction**

<span id="page-17-1"></span>**[TR\_AIDPC\_00005] Naming within PSnsrAct** dIn the following the semantic port

The overall name pattern for port short names is described in grammar [3.1.](#page-17-3) In the following these port (prototype blueprint) names are also referred to as signal names. In Table [3.1](#page-18-0) additionally the pattern for the corresponding long names is given.c*[\(RS\\_-](#page-9-7)*

**Listing 3.1: Name Pattern for Ports in Device Abstraction**

: ( **ElecRaw** | **ElecBascFild** | **Raw** | **Measd** | **Consold** | **Estimd** | **Outp** |

18 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

prototype (blueprint) definition together with the name patterns are described.

<span id="page-17-0"></span>**3.5 Naming**

<span id="page-17-3"></span>*[Main\\_00500\)](#page-9-7)*

**portName**

**grammar PSnsrActrPortNames**;

**sensorActuatorSignal**

**sensorActuatorSignalType**

**Sp** | **Reqd** ) ;

: {'sensorActuatorSignal'} ;

: {**anyName**}{'sensorActuatorSignalType'} ;

AUTOSAR Definition

quency, dutycycle [\[12\]](#page-6-11).

frequency, dutycycle.

provided.

tional.

Raw Value Physical raw/base sensor value. Sim-

(ElecBascFild) to physical value.

In case of a generic long name {anyLongNamePart} or {anyLongName}, resp., is

Generic Long Name of Signal

Electrical Raw Value

Electrical Basic Filtered Value

Measured Value

Consold {anyLongName} Value Consolidated physical value, either a mea-

Estimated Value

19 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

(EN)

**anyName**

empty.

: ('keyword')\* ;

<span id="page-18-0"></span>Generic Signal Name Long Name Pattern

ElecRaw Electrical Raw

ElecBascFild Electrical Basic Fil-

Raw Raw Value of {any-

Measd {anyLongName}

Estimd {anyLongName}

(EN)

of Concrete Sensor/Actuator Signal

Value of {anyLong-

tered Value of {any-LongNamePart}

LongNamePart}

(Measured)

(Estimated)

NamePart}

AUTOSAR CP R21-11

Electrical raw sensor value as provided by the ECU Abstraction. Typically this value is unfiltered. However, there are for example smart components doing some filtering themselves. This signal can only be represented in voltage, current, (period) time, binary value, fre-

Basic filtered electrical raw sensor value (e.g. maximum allowed phase shift is one scheduling raster or maximum 360 degree crankshaft rotation if exhaust gas pulsation dependent). Electrical representation of a technical signal [\[12\]](#page-6-11). This signal can only be represented in voltage, current, (period) time, binary value,

ple conversion of basic filtered electrical

Final filtered and offset corrected physical sensor value. Physical sensor value/standard sensor value. The physical sensor value is the linearized/filtered physical raw/base sensor value including offset. At this step a (significant) phase-shift could be possible.

sured value (Measd) or a modeled value (Estimd). Final filtered and offset corrected consolidated actuator value/physical sensor value. Virtual physical sensor value/fused sensor value that comes as close as possible to the technical signal. In case of inability to provide a physical sensor value (e.g. failure, implausibility or other reasons) a substitute value/default value or a frozen value is

Modelled value physical sensor value/standard sensor value. Can be used as a replacement for final filtered and offset corrected physical sensor value. The interface is op-

given system conditions.

the actuator.

as percentage.

centage.

at Second Bank

expressed e.g. as factor.

Capability Provides the dynamic instant capability typi-

Outp Output of {any-

Sp Setpoint {anyLong-

Reqd Requested Set-

Cpby Capability {any-

**grammar PSnsrActrAtomicSwcShortName**;

: **sensorActuatorComponentName** ;

**sensorActuatorComponentTypeName**

are given in Table [3.2.](#page-19-0)

scribed.

NamePart}

NamePart}

point {anyLong-

LongNamePart}

LongNamePart}

Output Value

Setpoint Value

Requested Setpoint

**Table 3.1: Signal Names and Semantics**

Some examples of short and long names for sensor/actuator signals or ports, resp.,

TrboChrgrReqd [PortPrototype](#page-64-1) Requested Setpoint for Turbo Charger

TrboChrgrStg3AtBnk2 [FlatInstanceDescriptor](#page-61-0) Value of Turbo Charger at Third Stage

**Table 3.2: Port Names Examples**

In grammar [3.2](#page-19-1) the pattern for component types and component prototypes for the atomic components within a composition representing a sensor or an actuator is de-

In some cases there might be parts of the implementation that can be reused for different sensors/actuators. Therefore the name pattern for the component type name is more generic and does not necessarily contain the Sensor/Actuator name. In other cases the Sensor/Actuator names are not sufficient to make the component type names unique so an additional identifier can be added to the component type name.

<span id="page-19-1"></span>**Listing 3.2: Name Pattern for Atomic Software Component Types in Device Abstraction**

20 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-19-0"></span>Short Name Class Long Name (EN)

Consold [PortPrototype](#page-64-1) Consolidated Value

TrboChrgr [PortPrototype](#page-64-1) Value of Turbo Charger

AUTOSAR CP R21-11

Final controller output (closed loop or open loop). It includes the necessary control actions to reach the requested setpoint in the

For example for realizing the requested actuator position a precontrol impulse to overcome the static friction is needed. In case of a smart actuator the output value might add a dedicated initialization duty cycle to wakeup

Final actuator setpoint. Typically expressed

Final requested physical setpoint. Typically expressed as percentage but could also be

cally based on output limitation but could also contain the limitation on rate of change of the consolidated value. It is expressed as per-

Typically expressed as percentage.

**sensorActuatorComponentPrototypeName** : **sensorActuatorComponentName** ;

**grammar PSnsrActrAtomicSwcShortNameRefined**;

: **sensorActuatorComponentName** ;

**DevCoorrVirt**) ({**device**}) ;

**sensorActuatorComponentPrototypeName** : **sensorActuatorComponentName** ;

**sensorActuatorComponentTypeName**

**sensorActuatorComponentName**

: ( **Snsr** | **Actr** ) ;

: 'anyName' ;

: 'anyName' ;

: ('keyword')\* ;

: ('keyword')\* ;

: (**Drvr**{**Device**}**Elec** | **DevDrvr**{**Device**} | **Dev**{**Device**}**Virt** | **DevCoorrVirt**

In grammar [3.3](#page-20-0) the pattern is more refined but still conforming to grammar [3.2](#page-19-1) because "For" is a standardized keyword. Note: the refined grammar is following [TR\_SWNR\_- 0034] that requests that field blocks are concatenated by adding an appropriate prepo-

<span id="page-20-0"></span>**Listing 3.3: Refined Name Pattern for Atomic Software Component Types in Device Ab-**

: (**Drvr**{**deviceType**}**Elec** | **DevDrvr**{**deviceType**} | **Dev**{**deviceType**}**Virt** |

: ( **For**{**sensor**}('anyNamePart') | **For**{**actuator**}('anyNamePart') ) ;

In grammar [3.4](#page-20-1) the pattern for the corresponding English long names of the compo-

21 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**sensorActuatorComponentName**

: ( **Snsr** | **Actr** ) ;

: ('keyword')\* ;

**Device**

sition.

**straction**

**deviceType**

**device**

**sensor**

**actuator**

**anyName**

**anyNamePart**

<span id="page-20-1"></span>nents is described.

**anyNamePart**

)('anyNamePart') ;

TLE8209: Electrical Sensor Driver

Virtual Device Driver for Any Tempera-

Turbo Charger: ACME T064

Driver

Bank

ture Sensor

**Listing 3.4: Pattern for English Long Names Atomic Software Component Types in De-**

: ('anyLongName') ( **Electrical Sensor Driver** | **Sensor Device Driver** | **Virtual Device Driver** | **Electrical Actuator Driver** | **Actuator Device**

In Table [3.3](#page-21-0) the generic sensor and actuator component short and long names are

**Table 3.3: Sensor and Actuator Component Name Patterns**

DrvrActrElecForTrboChrgr [SwComponentPrototype](#page-66-1) Turbo Charger: Electrical Sensor

DevSnsrVirtForTrboChrgr [SwComponentPrototype](#page-66-1) Turbo Charger: Virtual Device Driver

TrboChrgrStg3AtBnk2 [SwComponentPrototype](#page-66-1) Turbo Charger at Third Stage at First

**Table 3.4: Examples for Sensor and Actuator Names**

In grammar [3.5](#page-21-1) a pattern is described how to refine 'anyNamePart' as defined in grammar [3.3](#page-20-0) in case of a system with several banks and stages. In Table [3.5](#page-22-2) corresponding

<span id="page-21-1"></span>**Listing 3.5: Name Pattern for Signals in Device Abstraction in Case of a System with**

22 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

Generic Short Name Pattern Generic Long Name (EN) DrvrSnsrElec Electrical Sensor Driver DevDrvrSnsr Sensor Device Driver DevSnsrVirt Virtual Device Driver DrvrActrElec Electrical Actuator Driver DevDrvrActr Actuator Device Driver DevCoorrVirt Virtual Device Coordinator

Short Name Class Long Name (EN)

DrvrActrElecForTle8209 [SensorActuatorSwCompo-](#page-65-1)

DevSnsrVirtForAnyTSnsr [ApplicationSwComponent-](#page-59-2)[Type](#page-59-2)

TrboChrgrAcmeT064 [CompositionSwComponent-](#page-59-1)[Type](#page-59-1)

name examples are shown using this grammar part.

**grammar PSnsrActrStgBnkShortNames**;

[nentType](#page-65-1)

**Driver** | **Virtual Device Coordinator**) ('anyLongNamePart') ;

**vice Abstraction**

**anyLongName**

**anyLongNamePart**

<span id="page-21-0"></span>shown as pairs.

**Several Banks**

**grammar PSnsrActrAtomicSwcLongName**;

: **sensorActuatorComponentName** ;

**sensorActuatorComponentLongName**

**sensorActuatorComponentLongName**

: ('keyword')\* ;

: ('keyword')\* ;

at First Bank

ond Bank

**stageBank**

**indexStg**

**indexBnk**

<span id="page-22-0"></span>**3.6 Example**

<span id="page-22-1"></span>**3.6.1 Throttle Valve**

: (**Stg**{'indexStg'}(**AtBnk**{'indexBnk'}) ;

<span id="page-22-2"></span>Short Name Class Long Name (EN)

Figure [3.5](#page-23-1) shows an example device abstraction for a throttle valve.

TrboChrgrStg3rdAtBnk1st [PortPrototype](#page-64-1) Value of Turbo Charger at Third Stage

TrboChrgrStg3rdAtBnk2nd [SwComponentPrototype](#page-66-1) Turbo Charger at Third Stage at Sec-

**Table 3.5: Examples for Sensor and Actuator Names**

23 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

: ( 1**st** | 2**nd** | 3**rd** ) ;

: ( 1**st** | 2**nd** | 3**rd** ) ;

<span id="page-23-1"></span>**Figure 3.5: Device Abstraction for a Throttle Valve**

In Figure [3.6](#page-24-1) an example of a closed looped controlled device with position feedback

24 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-23-0"></span>**3.6.2 Turbo Charger**

— a turbo charger — is shown.

<span id="page-24-1"></span>**Figure 3.6: Device Abstraction for a Turbo Charger**

Hint: In most cases it is not recommended to use company names in model names (like "AcmeXYZ" used in the Figures). Company names etc. are only used in the examples to show the difference between type and prototype and what is the reason for the difference. For general rules and recommendations how to deal with variants in models, as for example expressed by the company names in the examples, please

In Figure [3.7](#page-25-1) a project system configuration for turbo charger with several stages and

25 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

refer to the modeling guides and templates.

banks is shown.

<span id="page-24-0"></span>**3.6.3 Turbo Charger with Stages and Banks**

<span id="page-25-1"></span>**Figure 3.7: Device Abstraction for a Turbo Charger with Banks and Stages**

In Figure [3.8](#page-26-1) an open loop controlled actuator is shown that calculates the consolidated value using the setpoint input as input. As described before there are alternatives how to calculate the consolidated value. No estimated value (Estimd) is used in this

26 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-25-0"></span>**3.6.4 Actuator without Feedback Loop**

example.

<span id="page-26-1"></span>**Figure 3.8: Example Actuator without Feedback Loop (Setpoint Alternative)**

In Figure [3.9](#page-27-1) a design pattern of blueprint components for a standard sensor is shown.

27 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-26-0"></span>**3.6.5 Standard Sensor**

<span id="page-27-1"></span>**Figure 3.9: Device Abstraction for Standard Sensor**

28 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-27-0"></span>**3.6.6 Standard Sensor for Environment Temperature**

In Figure [3.10](#page-28-1) a standard sensor for environment temperature is shown.

<span id="page-28-1"></span>**Figure 3.10: Device Abstraction for a Sensor measuring the Environment Temperature**

In Figure [3.12](#page-29-0) the ECU view derived from the VFB view of a temperature sensor as shown in Figure [3.11](#page-29-1) is shown. Finally it is shown that it is possible to also deploy the different SW-C to different ECUs. Of course timing constraints have to be considered

29 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-28-0"></span>**3.6.7 Distributing Device Abstraction**

before distributing components to different ECUs.

<span id="page-29-1"></span>**Figure 3.11: VFB View of Temperature Sensor Example**

<span id="page-29-0"></span>**Figure 3.12: ECU Views after Distribution of SW-Cs of Temperature Sensor to two ECUs**

30 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-30-0"></span>**3.7 Sample Code and Model**

The composition component is not shown.

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<IS-DEFAULT>false</IS-DEFAULT> <IS-GLOBAL>false</IS-GLOBAL>**

**<IS-DEFAULT>false</IS-DEFAULT> <IS-GLOBAL>false</IS-GLOBAL>**

**<SENSOR-ACTUATOR-SW-COMPONENT-TYPE>**

**DrvrSnsrElec</SHORT-NAME>**

**ElecRaw</SHORT-NAME>**

**/PACKAGE-REF><!--add**

**/PACKAGE-REF><!--add**

**package path -->**

**SHORT-LABEL>**

**package path -->**

**</REFERENCE-BASE> </REFERENCE-BASES>**

**<LONG-NAME>**

**</LONG-NAME>**

**<PORTS>**

**</INTRODUCTION>**

**<P-PORT-PROTOTYPE>**

**<LONG-NAME>**

**</LONG-NAME>**

**<ELEMENTS>**

<span id="page-30-1"></span>referenced by the [HwElement](#page-63-1).

**<REFERENCE-BASES> <REFERENCE-BASE>**

**-LABEL>**

**</REFERENCE-BASE> <REFERENCE-BASE>**

**<AR-PACKAGE>**

In Listing [3.6](#page-30-1) a blueprint for the components used in the Sensor/Actuator pattern is provided. The blueprint code is not complete but just gives an idea how it is realized.

Please note that the AUTOSAR meta model requests that a sensor actuator component type references a corresponding sensor or actuator, resp., using a [HwDescriptio](#page-62-0)[nEntity](#page-62-0), [\[12\]](#page-6-11). In this case a [HwElement](#page-63-1) is needed to be used. Since there is a standardized [HwCategory](#page-62-1) for sensors and actuators also a [HwType](#page-63-2) is defined that is

**Listing 3.6: Sensor/Actuator Pattern**

**<SHORT-LABEL NAME-PATTERN=**"{anyName}"**>HwDescriptionEntitys</SHORT**

**<PACKAGE-REF DEST=**"AR-PACKAGE"**><?xm-replace\_text {PACKAGE-REF}?><**

**<SHORT-LABEL NAME-PATTERN=**"{anyName}"**>PortInterfaces\_Blueprint</**

**<PACKAGE-REF DEST=**"AR-PACKAGE"**><?xm-replace\_text {PACKAGE-REF}?><**

**<SHORT-NAME NAME-PATTERN=**"{anyName}DrvrSnsrElec{anyNamePart}"**>**

**<L-4 L=**"EN"**>Driver for Electrical Signals of Sensor</L-4>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}ElecRaw{anyNamePart}"**>**

**<SHORT-NAME>SwComponentTypes\_Blueprint</SHORT-NAME>**

**<BASE-IS-THIS-PACKAGE>false</BASE-IS-THIS-PACKAGE>**

**<BASE-IS-THIS-PACKAGE>false</BASE-IS-THIS-PACKAGE>**

**<INTRODUCTION><!-- optional: add documentation -->**

**<L-4 L=**"EN"**>Electrical Raw Value</L-4>**

31 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"PortInterfaces\_Blueprint"**>ElecRaw1</PROVIDED-**

**<SHORT-NAME NAME-PATTERN=**"{anyName}ElecBascFild{anyNamePart}"

**<L-4 L=**"EN"**>Electrical Basic Filtered Value</L-4>**

**<!-- add correct reference to sensor actuator type --> <SENSOR-ACTUATOR-REF DEST=**"HW-DESCRIPTION-ENTITY" **BASE=**"

**<L-4 L=**"EN"**>Virtual Device Driver for Sensor</L-4>**

**<L-4 L=**"EN"**>Device Driver for Sensor</L-4>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"

**BASE=**"PortInterfaces\_Blueprint"**>ElecBascFild1</PROVIDED-**

HwDescriptionEntitys"**>SensorActuatorType</SENSOR-ACTUATOR-REF>**

**<SHORT-NAME NAME-PATTERN=**"DevDrvrSnsr{anyNamePart}"**>DevDrvrSnsr</**

**<SHORT-NAME NAME-PATTERN=**"DevSnsrVirt{anyNamePart}"**>DevSnsrVirt</**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>SensorActuatorType</SHORT-**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY" **BASE=**"HwCategorys"**> HwCategorys**/**SensorActuator</HW-CATEGORY-REF>**

32 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**INTERFACE-TREF>**

**INTERFACE-TREF>**

**</SENSOR-ACTUATOR-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**>ElecBascFild</SHORT-NAME>**

**</P-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**<LONG-NAME>**

**</LONG-NAME>**

**</P-PORT-PROTOTYPE>**

**SHORT-NAME>**

**SHORT-NAME>**

**<!-- Ports to be added --> </APPLICATION-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**<!-- Ports to be added --> </APPLICATION-SW-COMPONENT-TYPE>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<SHORT-NAME>HwTypes\_Blueprint</SHORT-NAME>**

**<SHORT-NAME>HwElements\_Blueprint</SHORT-NAME>**

**<LONG-NAME>**

**</LONG-NAME>**

**<LONG-NAME>**

**</LONG-NAME>**

**NAME>**

**</HW-TYPE> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <HW-TYPE>**

**</PORTS>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>mySensorActuatorElement</**

**<HW-TYPE-REF DEST=**"HW-TYPE" **BASE=**"HwTypes"**>HwTypes**/

The [HwCategory](#page-62-1)s should be provided centrally because they are standardized. Defi-

**Listing 3.7: HW Categories as used in Sensor/Actuator Pattern**

<span id="page-32-0"></span>**3.8 Typical location of some common function within the speci-**

This chapter is for detailed description of the distribution of features across the device abstraction layers. It provides some examples of some typical and common features and their recommended location within the specified layers of the S/A-Pattern. Scope

33 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

Virtual device is an abstraction of the physical representation of the actuator.

**<SHORT-NAME NAME-PATTERN=**"blueprintName"**>SensorActuator</SHORT-**

**SensorActuatorType</HW-TYPE-REF>**

<span id="page-32-2"></span>nition of [HwCategory](#page-62-1) "SensorActuator" is shown in Listing [3.7.](#page-32-2)

**<SHORT-NAME>HwCategorys\_Blueprint</SHORT-NAME>**

for this chapter is to make interface standardization easier.

<span id="page-32-1"></span>**3.8.1 Virtual Device Coordinator (DevCoorrVirt)**

**SHORT-NAME>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**fied layers**

**<HW-CATEGORY>**

**NAME> </HW-CATEGORY>**

**Figure 3.13: Typical functions in layer DevCoorrVirt**

Typically there is a delta between the mechanical endstops and the position where the physical effects are influenced due to the movement of the actuator. This gap could be compensated via offset compensation algorithm of the position sensor or via linearization of the requested setpoint value. The transfer function is used to compensate the

The DCM service interface is typically used as a tester interface and can overwrite the

34 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-33-1"></span>**3.8.1.2 DCM service / Diagnostic tester interface for basic function test**

requested value to perform a basic function test of the actuator.

<span id="page-33-0"></span>**3.8.1.1 Conversion and linearization of physical requested value**

actuator HW design/physics.

Overwrite/Ignore the requested value, in order to prepare the actuator for proper actuation. The function switches between two different setpoint values for a specific time

Continous overlayed/modulated signal on setpoint value to overcome static friction of

The release function is manipulating the requested setpoint value. This could be

Deactivation: To ensure safe operation, the actuator shall be shut off under certain conditions (incl. monitoring e.g. open hood) and shall be shut off to fail safe before

35 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

needed in case of a blocked actuator, i.e. the actuator got stuck at its position.

Activation: The actuator shall be activated as soon as actuation is requested.

<span id="page-34-3"></span>**3.8.1.6 Coordination of activation and deactivation of the actuator**

<span id="page-34-0"></span>**3.8.1.3 Cleaning / Ice breaking**

3. break up from ice

<span id="page-34-1"></span>**3.8.1.4 Dither of setpoint**

voltage supply is switched off.

<span id="page-34-2"></span>**3.8.1.5 Release function of setpoint**

1. condition the actuator for offset learning

2. clean particles/compounds from actuator

to either

actuator.

<span id="page-35-0"></span>**3.8.2 Actuator Device Driver (DevDrvrActr)**

<span id="page-35-1"></span>**3.8.2.1 Dither of output value**

<span id="page-35-2"></span>**3.8.2.2 Release function of output value**

a blocked actuator, i.e. the actuator got stuck at its position.

actuator.

**Figure 3.14: Typical functions in layer DevDrvrActr**

Continous overlayed/modulated signal on output value to overcome static friction of

The release function is manipulating the output value. This could be needed in case of

36 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

The output value is limited to protect the actuator from any mechanical or thermal

Example: Limitation of dutycycle at the mechanical endstops, e.g. to avoid overheating.

Effective current monitoring + housing/motor temperature monitoring is used as overheating protection. To protect the actuator of overheating, the energy input to the actuator or the temperature inside the actuator is observed. It is a dynamic limitation

Hint: The temperature information could also come as a consolidated value from an

The Feed Forward Controller compensatex the influcence of the known disturbances

The Closed Loop Controller uses feedback to control output of a dynamic system, i.e.

Protection of the actuator by limiting the set point gradient, e.g. in position close to the

Monitoring of the permanent deviation between setpoint and consolidated value.

37 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

in the controlled system. It calculates the pre-controlled output value.

the output value is adapted according to the consolidated value.

Set point limitation given by plant used as closed loop controller input.

damage at a static position. It is a static limitation of the output value.

**3.8.2.3.2 Dynamic limitation for overheating protection**

<span id="page-36-0"></span>**3.8.2.3 Limitation**

of the output value.

abstracted sensor SW component.

<span id="page-36-1"></span>**3.8.2.4 Feed forward controller**

<span id="page-36-2"></span>**3.8.2.5 Closed loop controller**

<span id="page-36-3"></span>**3.8.2.6 Set point limitation**

endstops.

<span id="page-36-4"></span>**3.8.2.7 Set point gradient limitation**

<span id="page-36-5"></span>**3.8.2.8 Control deviation monitoring**

**3.8.2.3.1 Static limitation**

Providing a Capability is a way of summarizing all active limitations on an actuator. The Capability is related to the requested set point, providing the dynamic boundaries

For example, an electric machine actuator SW composition will report its capability to the coordinator functionality in the application software. If the capability is reduced, the coordinator functionality in the application software may use this capability information to redistribute the requested set points differently between the actuators of the system

Signal (EN)

**Table 3.6: Signal Names and Semantics of function Capability**

The capability can be described as the temporary dynamic bounds of actuation. These bounds could depend on current working point of operation or some consolidated value. The capability is provided as percentage of maximum defined actuator limi-

For example, if the capability is provided as neutral (see figure [3.15\)](#page-37-1), the capability is set to 100%. Consequently, neutral capability does not reflect the current effectiveness

<span id="page-37-1"></span>**Figure 3.15: Example for providing neutral Capability information**

In another example (see figure [3.16\)](#page-38-1), the capability is provided as a function of the set point and output limitations. The dynamic set point and output limitations may then also

38 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

Generic Long Name of

<span id="page-37-0"></span>**3.8.2.9 Capability**

of possible usage.

Generic Signal Name

tations.

of the actuator.

to obtain the overall system control objective.

tor Signal (EN)

Cpby Capability {anyLong-NamePart}

be a function of the consolidated value.

Long Name Pattern of Concrete Sensor/Actua-

This following section presents examples of capability.

AUTOSAR CP R21-11

AUTOSAR Definition

pability typically based on output limitation but could also contain the limitation on rate of change of the consolidated value. It is expressed as percentage.

Capability Provides the dynamic instant ca-

<span id="page-38-1"></span>**Figure 3.16: Example for simple Capability calculation**

**Figure 3.17: Typical functions in layer DrvrActrElec**

39 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-38-0"></span>**3.8.3 Electrical Actuator Driver (DrvrActrElec)**

<span id="page-39-0"></span>**3.8.3.1 Power stage monitoring**

on-state or off-state of the power stage output.

<span id="page-39-1"></span>**3.8.4 Virtual Device Driver (DevSnsrVirt)**

<span id="page-39-2"></span>**3.8.4.1 Substitution**

ment value could be the estimated value.

1. Sensor diagnostic information

Example: The switching can happen based on:

An ECU might contain various power stages for driving different electrical loads. Common electrical faults at power stages are Short Circuit to Battery (SCB), Short Circuit to Ground (SCG), and Open Load (OL). These faults can occur during either

**Figure 3.18: Typical functions in layer DevSnsrVirt**

The function switches between the measured and a replacement value. The replace-

40 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

2. Sensor signal quality

<span id="page-40-0"></span>**3.8.4.2 Inertia compensation**

Examples: thermal inertia, mechanical inertia

<span id="page-40-1"></span>**3.8.4.3 Signal qualifier evaluation**

The function provides a predicted sensor value (forecast) to compensate the inertia of

The quality of the consolidated value is provided by that function. It is determined by

The DCM service interface is typically used to overwrite and stimulate the consolidated

The measured value is checked continously against another redundant sensor information. This redundant sensor information can be provided by any other sensor or by

Example: Offset diagnosis, in case difference (measured value vs. redundant value)

The measured value is checked at specific points in time (e.g. once in a driving cycle or at specific driving modes) against another redundant sensor information. This redundant sensor information can be provided by any other sensor or by the estimated

Hint: The conditional plausibilization can be used to compensate or just identify sensor

41 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

checking consolidated value and all sensor related diagnosis information.

<span id="page-40-2"></span>**3.8.4.4 DCM service / Diagnostic tester interface for basic function test**

3. Sensor availabilty

the sensor.

sensor value.

<span id="page-40-3"></span>**3.8.4.5 Plausibilization**

the estimated value.

individual tolerances.

value.

**3.8.4.5.1 Continous plausibilization**

**3.8.4.5.2 Conditional plausibilization**

exceeds certain threshold, e.g. tolerance threshold.

<span id="page-41-0"></span>**3.8.5 Sensor Device Driver (DevDrvrSnsr)**

<span id="page-41-1"></span>**3.8.5.1 High level filtering**

<span id="page-41-2"></span>**3.8.5.2 Offset adaption**

individual tolerances.

ical signal.

ments from user functions (regarding timing, accuracy).

**Figure 3.19: Typical functions in layer DevDrvrSnsr**

This function block contains every kind of filter which might lead to a significant phase shift of the sensor value in order to provide a physical sensor value, fitting to require-

Hint: Therefore a good trade-off between phase shift and accuracy has to be found.

The result of conditional plausibilization can be used to do an offset adaption of measured value to compensate individual tolerances of the sensor. The determined offset information is used to adapt the sensor signal to show values closer to the actual phys-

Hint: The conditional plausibilization can be used to compensate or just identify sensor

42 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

The zero point adaption is used to adjust the transfer function in the conversion to the

Example 1: Sensors measuring relative values (differential pressure) shall show 0 if

Example 2: The sensor value is adapted to the mechanical endstop position of an

Sensor values are monitored throughout the driving cycle and used to derive a sensor

Hint: Can be used for offset adaption, to improve sensor information or it can be used

The electrical signal is converted into physical representation by transfer function. In

In order to get information about the current dynamic of the sensed system, a gradient

The gradient of the physical signal is checked against a maximum. For certain sensors a maximum gradient should not be exceeded. In case the sensor shows a higher

Identify a "frozen" sensor information, in case the sensor signal does not change. A

43 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

permanent "frozen" sensor information could be indicated as a defect.

case of nonlinear signal, linearization will be part of transfer function as well.

Hint: The adaption of this zero point is done within the conversion block.

deviation compared to the first and last learned value.

<span id="page-42-3"></span>**3.8.5.6 Physical signal gradient calculation**

<span id="page-42-4"></span>**3.8.5.7 Physical signal gradient check**

gradient, it could be indicated as defect.

<span id="page-42-5"></span>**3.8.5.8 Stuck check diagnosis**

is calculated based on current and previous sensor information.

<span id="page-42-0"></span>**3.8.5.3 Zero point adaption**

there is equalized pressure.

<span id="page-42-1"></span>**3.8.5.4 Drift detection**

for diagnosis purpose only.

<span id="page-42-2"></span>**3.8.5.5 Conversion**

closed loop operated actuator.

physical zero point.

<span id="page-43-0"></span>**3.8.5.9 Physical signal range check**

continuous diagnosis of physical limits.

<span id="page-43-2"></span>**3.8.6.1 Basic filter**

significant phase shift to signal.

or PLL (phase locked loop).

<span id="page-43-1"></span>**3.8.6 Electrical Sensor Driver (DrvrSnsrElec)**

Comparison of physical sensor signal against minimum and maximum thresholds for

**Figure 3.20: Typical functions in layer DrvrSnsrElec**

A basic filter is needed to mitigate electric noise. The timing behavior shall not give any

Example: The definition of a significant phase shift is that it does not have any impact on the physical behaviour of the system. For signals influenced by the combustion the

Hint: Possible filter types for this use case could be FIR (finite impulse response) filter

Reason: The DevDrvrSnsr transfers electrical value to physical value. In case the sig-

44 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

phase shift should not exceed the time given by a 360deg camshaft rotation.

nal already has a phase shift, the timing within the upper layers cannot be compensated

Required for sensors with power supply from outside ECU. The seperate power supply creates a potential difference in reference voltage which needs to be compensated in

Examples: Short Circuit to Battery (SCB), Short Circuit to Ground (SCG), Open Circuit,

Sensor abstraction of sensors with typical digital interfaces (e.g. SENT, FAS) or which are connected via bus (e.g. CAN, LIN) is part of this pattern as well. Description of

• Why is the estimated value in Example "Actuator without Feedback Loop (Set-

An estimated value does not exist for every sensor. So there is no need for it to be used. In this example, the consolidated value is calculated based on the

The topic "signal qualifier" is not yet considered. At the moment (R19-11) there

• How are the names for the layers derived (e.g. DevCoorrVirt)? Can they be

45 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

The AUTOSAR abbreviations are given by strict rules [\[3\]](#page-6-2). Even the concatenation of the abbreviations is defined. The names should not be changed due to

Hint: This functionality can be realized in hardware alternatively.

It is needed to diagnose electrical faults on the sensor.

anymore.

SW.

<span id="page-44-0"></span>**3.8.6.2 Voltage compensation**

<span id="page-44-1"></span>**3.8.6.3 Electrical diagnosis**

Loose Contact.

<span id="page-44-3"></span>**3.10 FAQ**

setpoint.

changed?

<span id="page-44-2"></span>**3.9 Known Issues**

required extensions is in progress.

point Alternative)" not used?

backward compatibility reasons.

• Is there a signal quality considered in the pattern?

is no activity known for standardizing such a signal quality.

The sensor/actuator pattern is typically combined with the arbitration pattern to allow several set point requesters, several providers of consolidated values or several providers of estimated values. This is, arbitration is not done within

the sensor/actuator pattern but outside the device abstraction.

**Table 3.7: Related Patterns**

46 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-45-2"></span>**3.13 Anti-Patterns One Should be Aware of**

More information could be found in [\[12\]](#page-6-11) and [\[13\]](#page-6-12).

<span id="page-45-0"></span>**3.11 Known Uses**

<span id="page-45-1"></span>**3.12 Related Patterns**

Pattern Description

<span id="page-45-3"></span>**3.14 Further Readings**

Arbitration Pattern (see Chapter [4\)](#page-46-0)

None.

None.

<span id="page-46-0"></span>**4 Arbitration between several requesters or providers**

The number of requesters or providers, resp., has to be known at pre-compile time. The number of requesters or providers, resp., has to be known at implementation or

This pattern can be applied in the context of Sensor/Actuator Design Pattern, e.g. for modeling several setpoint requesters, several providers of consolidated values or

A new component for managing all requests from different requesters or providers, resp., is introduced. In Figure [4.1](#page-47-0) the overall pattern for requesters is shown in case sender receiver interfaces are used. In Figure [4.2](#page-48-2) the overall pattern for providers is

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different requests or providers. This is realized by different request or provide ports, one per requester or provider, resp. The port interface or at least the application data type is typically the same for all of these requesters

47 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

Arbitration between several different providers or requesters.

**Classification** Design Pattern

<span id="page-46-1"></span>**4.1 Problem**

<span id="page-46-2"></span>**4.2 Applicability**

<span id="page-46-3"></span>**4.3 Solution**

generation time of the arbiter component.

several providers of estimated values.

shown in case sender receiver interfaces are used.

or providers, resp., and the resulting request or arbitrated value.

<span id="page-47-0"></span>**Figure 4.1: Pattern "Arbitration between Several Requesters"**

48 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-48-2"></span>**Figure 4.2: Pattern "Arbitration between Several Providers"**

<span id="page-48-0"></span>**[TR\_AIDPC\_00006] Arbitration of requesters** dAn arbitration component is introduced to support several requesters of the same action but not necessarily of the same

<span id="page-48-1"></span>**[TR\_AIDPC\_00007] Arbitration of providers** dAn arbitration component is introduced

49 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

to support several providers of the same signal.c*[\(RS\\_Main\\_00060\)](#page-9-8)*

value.c*[\(RS\\_Main\\_00060\)](#page-9-8)*

<span id="page-49-0"></span>**4.4 Examples**

<span id="page-49-1"></span>**4.4.1 Several Setpoint Requesters**

In the context of the sensor/actuator pattern (see Chapter [3\)](#page-12-0) there might be several conflicting setpoint requesters. In this case a new component for managing all requests

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different requests. This is realized by different request ports, one per requester. The port interface or at least the application data

<span id="page-49-2"></span>**Figure 4.3: Pattern "Arbitration between Several Set-point Requester"**

50 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

type is typically the same for all of these requesters and the resulting request.

from different setpoint requesters is introduced, see Figure [4.3.](#page-49-2)

In grammar [4.1](#page-50-1) it is described how the provide ports of the requesters as well as the request ports of the arbiter should be named: they all have the suffix "Reqd" for "Required". So terms like "desired", "wished" etc. should not be used to avoid that too many terms with similar meanings are used without being able to distinguish them.

**Listing 4.1: Name Pattern for Ports of Arbiter and Requesters**

Figure [4.4](#page-50-2) shows the pattern in the context of the RTE. The Device Abstraction is designed as one large composition but this is not requested by the Sensor/Actuator

<span id="page-50-2"></span>**Figure 4.4: Arbitration between Several Requesters via RTE**

In the context of the sensor/actuator pattern [\(3\)](#page-12-0) there might be several sensors providing the same physical information. This is, there are several component all providing a

A new component for managing all consolidated values from different providers is in-

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different providers. This is realized by different

51 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-50-0"></span>**4.4.2 Several Providers of Consolidated Values**

consolidated values for a specific physical signal.

troduced, see Figure [4.5.](#page-51-0)

<span id="page-50-1"></span>**grammar PArbSpReqPortNames**;

: ('keyword')\* ;

: ({**anyName**}){'Reqd'} ;

**portName**

**anyName**

pattern.

request ports, one per provider. The port interface or at least the application data type is typically the same for all of these providers and the resulting consolidated value.

<span id="page-51-0"></span>**Figure 4.5: Pattern "Arbitration between Several Providers of Consolidated Values"**

In grammar [4.2](#page-51-1) it is described how the provide ports of the providers as well as the provide port of the arbiter should be named: they all have the suffix "Consold" for "Consolidated". So terms like "modeled" etc. should not be used to avoid that too many terms with similar meanings are used without being able to distinguish them.

<span id="page-51-1"></span>**Listing 4.2: Name Pattern for Ports of Arbiter and Providers of Consolidated Values**

52 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**grammar PArbrConsoldPortNames**;

: ({**anyName**}){'Consold'} ;

**portName**

**anyName**

: ('keyword')\* ;

<span id="page-52-0"></span>**4.4.3 Several Providers of Estimated Values**

In the context of the sensor/actuator pattern [\(3\)](#page-12-0) there might be several model for calculating an estimation value. However, in the end only one of the estimated values should be input to the sensor/actuator pattern. Therefore, a new component for managing all

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different providers. This is realized by different request ports, one per provider. The port interface or at least the application data type

53 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

is typically the same for all of these providers and the resulting estimated value.

estimated values from different providers is introduced, see Figure [4.6.](#page-53-0)

<span id="page-53-0"></span>**Figure 4.6: Pattern "Arbitration between Several Providers of Estimated Values"**

In grammar [4.3](#page-53-1) it is described how the provide ports of the providers as well as the provide port of the arbiter should be named: they all have the suffix "Estimd" for "Estimated". So terms like "modeled" etc. should not be used to avoid that too many terms

**Listing 4.3: Name Pattern for Ports of Arbiter and Providers of Estimated Values**

54 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-53-1"></span>with similar meanings are used without being able to distinguish them.

**grammar PArbEstimdPortNames**;

: ('keyword')\* ;

: ({**anyName**}){'Estimd'} ;

**portName**

**anyName**

<span id="page-54-0"></span>**4.5 Sample Code and Model**

This pattern is typically applied in the context of usage of the Sensor/Actuator Design

The sensor/actuator pattern is typically combined with the arbitration pattern to allow several set point requesters, several providers of consolidated values or several providers of estimated values. This is, arbitration is not done within

the sensor/actuator pattern but outside the device abstraction.

**Table 4.1: Related Patterns**

55 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

None.

Pattern.

<span id="page-54-1"></span>**4.6 Known Uses**

<span id="page-54-2"></span>**4.7 Related Patterns**

Sensor Actuator Pattern (see

Chapter [3\)](#page-12-0)

Pattern Description

<span id="page-55-0"></span>**5 Signal Quality States**

to be transferred along with the signal value.

dardize the states a signal quality can have.

For each (sensor) signal / value the corresponding quality information is also needed

The main intention is to have a common understanding of signal quality and to stan-

This scope of this pattern is the definition of signal quality states (e.g. the content of the signal quality interfaces). The implementation of such a signal quality interface is

The signal quality states defined in this document are a minimum set of recommended

UNDEFINED Undefined value No information about quality at all. It means that signal

original value. FROZEN Frozen value Frozen value. A valid value must have been calculated

INVALID Invalid value Value is not trustworthy and must not be used

signal value is frozen

**Table 5.1: Signal Quality States**

• Transitions from UNDEFINED to FROZEN is not allowed, because the previous

56 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

deactivation of functionality)

quality is not defined and the signal value is not initialized / calculated yet or is not calculated any more (e.g. desired

Modelled value or even defined constant value (mostly done by calibration). There is no information about the validity of the signal value, i.e. there is no additional information how "'good"' the replacement value represents the

before. There is no information about since how long the

not in scope of this document as there are several implementations possible.

Meaning

VALID Valid value Trustworthy value from main signal source

**Classification** Design Pattern

<span id="page-55-1"></span>**5.1 Problem**

<span id="page-55-2"></span>**5.2 Applicability**

signal quality states.

<span id="page-55-3"></span>**5.3 Solution**

<span id="page-55-4"></span>Signal quality State of related sig-

REPLACEMENT Replacement value

ity

Additional information to table [5.1:](#page-55-4)

value was not a valid value

nal value

with reduced valid-

• UNDEFINED level is default value of signal quality interfaces

57 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-57-0"></span>**A Change History**

<span id="page-57-2"></span>**A.1.1 Added Constraints in R4.3.0**

No constraints were added in this release.

<span id="page-57-3"></span>**A.1.2 Changed Constraints in R4.3.0**

<span id="page-57-4"></span>**A.1.3 Deleted Constraints in R4.3.0**

**Number Heading**

No constraints were deleted in this release.

<span id="page-57-5"></span>**A.1.4 Added Specification Items in R4.3.0**

<span id="page-57-6"></span>**A.1.5 Changed Specification Items in R4.3.0**

<span id="page-57-7"></span>**A.1.6 Deleted Specification Items in R4.3.0**

No specification items were deleted in this release.

<span id="page-57-8"></span>**A.2 Change History AUTOSAR R4.2.2**

<span id="page-57-9"></span>**A.2.1 Added Constraints in R4.2.2**

No constraints were added in this release.

No specification items were changed in this release.

**Table A.1: Added Specification Items in 4.3.0**

58 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

[\[TR\\_AIDPC\\_00006\]](#page-48-0) Arbitration of requesters [\[TR\\_AIDPC\\_00007\]](#page-48-1) Arbitration of providers

No constraints were changed in this release.

<span id="page-57-1"></span>**A.1 Change History AUTOSAR R4.3.0**

<span id="page-58-0"></span>**A.2.2 Changed Constraints in R4.2.2**

<span id="page-58-1"></span>**A.2.3 Deleted Constraints in R4.2.2**

**Number Heading**

[\[TR\\_AIDPC\\_00004\]](#page-14-0) Layers of PSnsrAct [\[TR\\_AIDPC\\_00005\]](#page-17-1) Naming within PSnsrAct

No constraints were deleted in this release.

<span id="page-58-2"></span>**A.2.4 Added Specification Items in R4.2.2**

[\[TR\\_AIDPC\\_00001\]](#page-12-4) Access to Hardware by PSnsrAct [\[TR\\_AIDPC\\_00002\]](#page-13-1) Collaboration supported by PSnsrAct

<span id="page-58-3"></span>**A.2.5 Changed Specification Items in R4.2.2**

<span id="page-58-4"></span>**A.2.6 Deleted Specification Items in R4.2.2**

No specification items were deleted in this release.

<span id="page-58-5"></span>**A.3 Change History AUTOSAR R4.2.1**

No constraints were added in this initial release.

<span id="page-58-7"></span>**A.3.2 Added Specification Items in R4.2.1**

No specification items were added in this initial release.

<span id="page-58-6"></span>**A.3.1 Added Constraints in R4.2.1**

No specification items were changed in this release.

[\[TR\\_AIDPC\\_00003\]](#page-13-2) Deployment/Relocation supported by PSnsrAct

**Table A.2: Added Specification Items in 4.2.2**

59 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

No constraints were changed in this release.

<span id="page-59-0"></span>**B Mentioned Class Tables**

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-66-0)*

*Class* **CompositionSwComponentType**

component [SwComponent](#page-66-1)

[Prototype](#page-66-1)

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-59-1"></span>**Table B.1: ApplicationSwComponentType**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-66-0)*

<span id="page-59-2"></span>*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-66-0)*

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means, hierarchical

\* aggr The instantiated components that are part of this

are not scheduled by the RTE.

for filling the internal structure.

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Tags:**

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

5

60 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

extract during the ECU integration.

composition. The aggregation of SwComponentPrototype is subject to variability with the purpose to support the conditional existence of a SwComponentPrototype. Please be aware: if the conditional existence of Sw ComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in that they

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier

atp.Splitkey=component.shortName, component.variation

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

5

directly in the scope of describing specific meta-model semantics.

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:**atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

4 The aggregation of SwConnectors is subject to variability

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with AssemblySw Connectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU integration.

atp.Splitkey=connector.shortName, connector.variation

applied for initValues of PPortComSpecs and RPortCom

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementors mainly because the RTE generator is not concerned about the CompositionSwComponent

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is not impacting

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:**atp.Splitkey=constantValueMapping

used ApplicationDataTypes in PortInterfaces.

4

**Tags:**

Spec.

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

Types.

**Tags:**

**Table B.2: CompositionSwComponentType**

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a software-component

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

5

61 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSw ComponentType introduces the possibility to link from the software representation to its hardware

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-66-0)*

compatibility.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

<span id="page-60-0"></span>vh.latestBindingTime=codeGenerationTime

Point.shortLabel

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

InstantiationRTEEvent

*Class* **EcuAbstractionSwComponentType**

*[ComponentType](#page-66-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template. **Tags:**atp.recommendedPackage=SwComponentTypes

Props

constantValue Mapping

dataType Mapping

instantiation RTEEventProps

4

<span id="page-61-0"></span>**Table B.3: EcuAbstractionSwComponentType**

*Note* Represents exactly one node (e.g. a component instance or data element) of the instance tree of a

instance to a flat representation and assign a unique name (shortName) to it.

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

Note that in addition it is possible to assign alias names via AliasNameAssignment.

role [Identifier](#page-63-0) 0..1 attr The role denotes the particular role of the downstream

rtePluginProps RtePluginProps 0..1 aggr The properties of a communication graph with respect to

5

62 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

SwDataDefProps 0..1 aggr The properties of this FlatInstanceDescriptor.

AtpFeature 0..1 iref Refers to the instance in the context of an "upstream"

[HwDescriptionEntity](#page-62-0) \* ref Reference from the EcuAbstractionComponentType to the

software system. The purpose of this element is to map the various nested representations of this

• Specify a unique name for an instance of a component prototype in the ECU extract of the

AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is valid

extract.

description of the used HwElements.

only, if the FlatMap is used in the context of an ECU

**InstanceRef implemented by:**AnyInstanceRef

the utilization of RTE Implementation Plug-in.

memory location described by this FlatInstanceDescriptor. It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclaration GroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous

descriptions, wich could be the system or system extract description, the basic software module description or (if a flat map is used in preliminary context) a description of an atomic component or composition. This reference is optional in case the flat map is used in ECU context. The reference shall be such that it uniquely defines the object instance in the given context. For example, if a 5

particular SwcInternalBehavior. **Tags:**xml.sequenceOffset=40

mode and next mode.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=rtePluginProps

The reference shall be such that it uniquely defines the object instance. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the Atomic SoftwareComponentType, which is refered by the

*Class* **EcuAbstractionSwComponentType**

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

system description

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Class* **FlatInstanceDescriptor**

Use cases:

hardware Element

ecuExtract Reference

swDataDef Props

upstream Reference

4 data prototype is declared as a role within an SwcInternal Behavior, it is not enough to state the SwcInternal Behavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular instance of Swc

4

<span id="page-62-1"></span>**Table B.4: FlatInstanceDescriptor**

*Note* This metaclass represents the ability to declare hardware categories and its particular attributes.

*Base ARElement*, *ARObject*, *AtpDefinition*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

hwAttributeDef HwAttributeDef \* aggr This aggregation describes particular hardware attribute

<span id="page-62-0"></span>**Table B.5: HwCategory**

definition.

HwAttributeValue \* aggr This aggregation represents a particular hardware

**Tags:**

hwCategory [HwCategory](#page-62-1) \* ref One of the associations representing one particular

hwType [HwType](#page-63-2) 0..1 ref This association is used to assign an optional HwType

**Table B.6: HwDescriptionEntity**

63 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

attribute value.

**Stereotypes:** atpVariation

xml.sequenceOffset=50

hwType reference.

category of the hardware entity. **Tags:**xml.sequenceOffset=30

vh.latestBindingTime=systemDesignTime

which contains the common attribute values for all occurences of this HwDescriptionEntity. Note that Hw Types can not be redefined and therefore shall not have a

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

**Tags:**atp.recommendedPackage=HwCategorys

*Note* This meta-class represents the ability to describe a hardware entity.

*PackageableElement*, *Referrable Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

*Subclasses* [HwElement,](#page-63-1) HwPin, HwPinGroup, [HwType](#page-63-2)

*Class HwDescriptionEntity* (abstract)

*Base ARObject*, *Referrable*

hwAttribute Value

InternalBehavior.

**Tags:**xml.sequenceOffset=20

**InstanceRef implemented by:**AnyInstanceRef

*Class* **FlatInstanceDescriptor**

*Class* **HwCategory**

*Class* **HwElement**

*Class* **HwType**

*Primitive* **Identifier**

hwElement Connection

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*PackageableElement*, *Referrable Attribute Type Mult. Kind Note*

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of

*Base ARElement*, *ARObject*, *CollectableElement*, *[HwDescriptionEntity](#page-62-0)*, *Identifiable*, *MultilanguageReferrable*,

hwPinGroup HwPinGroup \* aggr This aggregation is used to describe the connection

nestedElement [HwElement](#page-63-1) \* ref This association is used to establish hierarchies of hw

**Table B.7: HwElement**

*Note* This represents the ability to describe Hardware types on an abstract level. The particular types of

*Base ARElement*, *ARObject*, *CollectableElement*, *[HwDescriptionEntity](#page-62-0)*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-63-0"></span>**Table B.8: HwType**

5

64 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

**Tags:**atp.recommendedPackage=HwTypes

*PackageableElement*, *Referrable Attribute Type Mult. Kind Note* – – – – –

possible categories and attributes are defined in HwCategory.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

possible categories and attributes are defined in HwCategory.

**Tags:**atp.recommendedPackage=HwElements

<span id="page-63-1"></span>hardware are distinguished by the category. This category determines the applicable attributes. The

HwElementConnector \* aggr This represents one particular connection between two

**Tags:**

**Tags:**

**Tags:**

<span id="page-63-2"></span>hardware are distinguished by the category. This category determines the applicable attributes. The

hardware elements. **Stereotypes:** atpVariation

xml.sequenceOffset=110

**Stereotypes:** atpVariation

xml.sequenceOffset=90

any hierarchy level). **Stereotypes:** atpVariation

xml.sequenceOffset=70

vh.latestBindingTime=systemDesignTime

element has no pins but only pingroups.

vh.latestBindingTime=systemDesignTime

vh.latestBindingTime=systemDesignTime

facilities of a hardware element. Note that hardware

elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is not supported (at

value shall be defined when deriving objects from the

define the value of the identifier if the identifier in question

For more details refer to TPS\_StandardizationTemplate.

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

may consist of digits only.

PREPOSITION

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

4

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical

blueprintValue String 0..1 attr This represents a description that documents how the

namePattern String 0..1 attr This attribute represents a pattern which shall be used to

**Table B.9: Identifier**

construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

<span id="page-64-0"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

classification NameToken \* attr This attribute allows to attach classification to the

<span id="page-64-1"></span>**Table B.10: Keyword**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable* 5

65 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

is part of a blueprint.

**Tags:**xml.attribute=true

programming languages define for their Identifiers.

xml.xsd.customType=IDENTIFIER xml.xsd.maxLength=128

*Attribute Type Mult. Kind Note*

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*

This datatype represents a string, that can be used as a c-Identifier. It shall start with a letter, may consist of letters, digits and underscores.

*Primitive* **Identifier**

*Class* **Keyword**

*Class PortPrototype* (abstract)

existence of ports.

**Tags:**

xml.xsd.type=string

4

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

interface PortInterface 1 ref This is the interface for which the blueprint is defined. It

**Table B.12: PortPrototypeBlueprint**

<span id="page-65-1"></span>5

66 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**Tags:**atp.recommendedPackage=PortPrototypeBlueprints

<span id="page-65-0"></span>**Table B.11: PortPrototype**

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

PPortComSpec \* aggr Provided communication attributes per interface element

interface element.

RPortComSpec \* aggr Required communication attributes, one for each

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

**Tags:**atp.Status=draft

\* aggr Annotations on this parameter port.

communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 ref Reference to a collection of Log or Trace messages that will be used by the application.

\* aggr Collection of annotations of this ports sender/receiver

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

may be a blueprint itself or a standardized PortInterface

0..1 aggr Annotations on this delegated port.

*Class PortPrototype* (abstract)

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

ProtoypeBlueprint

*Class* **SensorActuatorSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mult. Kind Note*

Interfaces.

initValue PortPrototypeBlueprint InitValue

*Class* **PortPrototypeBlueprint**

Annotation

IoHwAbstractionServer

LogAndTraceMessage CollectionSet

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

logAndTrace Message CollectionSet

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

providedCom Spec

requiredCom Spec

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

Type to the description of the actual hardware.

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

Type can communicate.

**Stereotypes:** atpVariation

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

4

*Note* The SensorActuatorSwComponentType introduces the possibility to link from the software representation of a sensor/actuator to its hardware description provided by the ECU Resource Template.

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

sensorActuator [HwDescriptionEntity](#page-62-0) 0..1 ref Reference from the Sensor Actuator Software Component

<span id="page-66-1"></span>**Table B.13: SensorActuatorSwComponentType**

<span id="page-66-0"></span>**Table B.14: SwComponentPrototype**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses AtomicSwComponentType*, [CompositionSwComponentType,](#page-59-1) ParameterSwComponentType

port [PortPrototype](#page-64-1) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

5

67 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-66-0)*

**Stereotypes:** isOfType

**Tags:**atp.recommendedPackage=SwComponentTypes

*Class* **SensorActuatorSwComponentType**

*[ComponentType](#page-66-0)*

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

consistency Needs

*Attribute Type Mult. Kind Note*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type [SwComponentType](#page-66-0) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

ComponentType.

**Tags:**

4

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

**Table B.15: SwComponentType**

68 of 68 Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

*Class SwComponentType* (abstract)

Constraints

SwComponent Documentation

SwComponentMapping

swcMapping Constraint

swComponent Documentation