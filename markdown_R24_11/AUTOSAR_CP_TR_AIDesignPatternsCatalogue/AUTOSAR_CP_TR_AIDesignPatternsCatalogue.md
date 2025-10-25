**Document Title** Application Design Patterns

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 672

Catalogue

**Document Change History**

5

1 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

• Editorial changes

• Editorial changes

• Usage options for

• Editorial changes

• Editorial changes

sensor interface

SensorActuator-Pattern

• Signal quality states introduction

• Extension of definition of electrical

• Table for interface definitions introduced

• Subfunctions per layer defined

• FAQ and known issues section

implemented

namespace

published

• Editorial changes

• Editorial changes

consolidated values

• minor changes

• minor changes

covered:

2 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

• Capability information introduced

• Separation of Sensor and Actuator in

• generalization of arbitration pattern, three examples: several setpoint requesters, several providers of

estimated values, several providers of

• reconsideration of signal definitions and tailored pattern for smart actuators and

actuators with no feedback loop

• First Release of document. Patterns

**–** Sensor and Actuator Pattern **–** Arbitration of Several Set-point

• Previously published as part of

• specification items added

Requester Pattern

EXP\_AIPowertrain

• Changed Document Status from Final to

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 About Patterns](#page-9-0) 10

[3 Sensor and Actuator Pattern](#page-11-0) 12

[1.1 Document conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Types of Pattern](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2 Describing Patterns](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Motivation](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.2 Also Known As](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 Applicability](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.4 Solution](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.5 Naming](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.6 Interface definitions](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.7 Sensor Actuator types](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.7.1 Sensor](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.7.2 Actuator without Feedback Loop](#page-23-1) . . . . . . . . . . . . . . . . . 24 [3.7.3 Actuator with Feedback Loop](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [3.8 Usage of pattern](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [3.9 Examples](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.9.1 Throttle Valve](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.9.2 Turbo Charger](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.9.3 Turbo Charger with Stages and Banks](#page-28-0) . . . . . . . . . . . . . . 29 [3.9.4 Sensor for Environment Temperature](#page-29-0) . . . . . . . . . . . . . . 30 [3.9.5 Standard Sensor](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.9.6 Standard Sensor for Environment Temperature](#page-31-0) . . . . . . . . . 32 [3.9.7 Distributing Device Abstraction](#page-32-0) . . . . . . . . . . . . . . . . . . 33 [3.10 Sample Code and Model](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.11 Typical location of some common function within the specified layers](#page-36-0) . . 37 [3.11.1 Virtual Device Coordinator \(DevCoorrVirt\)](#page-36-1) . . . . . . . . . . . . 37 [3.11.1.1 Conversion and linearization of physical requested value3](#page-37-0)8

[3.11.1.2 DCM service / Diagnostic tester interface for basic](#page-37-1)

[3.11.1.6 Coordination of activation and deactivation of the ac-](#page-38-3)

[3.11.2 Actuator Device Driver \(DevDrvrActr\)](#page-39-0) . . . . . . . . . . . . . . 40 [3.11.2.1 Dither of output value](#page-39-1) . . . . . . . . . . . . . . . . . . . 40 [3.11.2.2 Release function of output value](#page-39-2) . . . . . . . . . . . . 40 [3.11.2.3 Limitation](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [3.11.2.4 Feed forward controller](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [3.11.2.5 Closed loop controller](#page-40-2) . . . . . . . . . . . . . . . . . . 41

4 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

[3.11.1.3 Cleaning / Ice breaking](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [3.11.1.4 Dither of setpoint](#page-38-1) . . . . . . . . . . . . . . . . . . . . . 39 [3.11.1.5 Release function of setpoint](#page-38-2) . . . . . . . . . . . . . . . 39

[function test](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . 38

[tuator](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

**Contents**

[3.11.2.6 Set point limitation](#page-40-3) . . . . . . . . . . . . . . . . . . . . 41 [3.11.2.7 Set point gradient limitation](#page-40-4) . . . . . . . . . . . . . . . 41 [3.11.2.8 Control deviation monitoring](#page-40-5) . . . . . . . . . . . . . . . 41 [3.11.2.9 Capability](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [3.11.3 Electrical Actuator Driver \(DrvrActrElec\)](#page-42-0) . . . . . . . . . . . . . 43 [3.11.3.1 Power stage monitoring](#page-43-0) . . . . . . . . . . . . . . . . . 44 [3.11.4 Virtual Device Driver \(DevSnsrVirt\)](#page-43-1) . . . . . . . . . . . . . . . . 44 [3.11.4.1 Substitution](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . 44 [3.11.4.2 Inertia compensation](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [3.11.4.3 Signal qualifier evaluation](#page-44-1) . . . . . . . . . . . . . . . . 45

[3.11.4.4 DCM service / Diagnostic tester interface for basic](#page-44-2)

[3.12 Known Issues](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [3.13 FAQ](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [3.14 Known Uses](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [3.15 Related Patterns](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [3.16 Anti-Patterns One Should be Aware of](#page-49-2) . . . . . . . . . . . . . . . . . . . 50 [3.17 Further Readings](#page-49-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[4 Arbitration between several requesters or providers](#page-50-0) 51

[5 Signal Quality States](#page-59-0) 60

5 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

[4.1 Problem](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [4.2 Applicability](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [4.3 Solution](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [4.4 Examples](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [4.4.1 Several Setpoint Requesters](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [4.4.2 Several Providers of Consolidated Values](#page-54-0) . . . . . . . . . . . . 55 [4.4.3 Several Providers of Estimated Values](#page-56-0) . . . . . . . . . . . . . . 57 [4.5 Sample Code and Model](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [4.6 Known Uses](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [4.7 Related Patterns](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

[3.11.4.5 Plausibilization](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . 45 [3.11.5 Sensor Device Driver \(DevDrvrSnsr\)](#page-45-0) . . . . . . . . . . . . . . . 46 [3.11.5.1 High level filtering](#page-45-1) . . . . . . . . . . . . . . . . . . . . . 46 [3.11.5.2 Offset adaption](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . 46 [3.11.5.3 Zero point adaption](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47 [3.11.5.4 Drift detection](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . 47 [3.11.5.5 Conversion](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . 47 [3.11.5.6 Physical signal gradient calculation](#page-46-3) . . . . . . . . . . . 47 [3.11.5.7 Physical signal gradient check](#page-46-4) . . . . . . . . . . . . . . 47 [3.11.5.8 Stuck check diagnosis](#page-46-5) . . . . . . . . . . . . . . . . . . 47 [3.11.5.9 Physical signal range check](#page-47-0) . . . . . . . . . . . . . . . 48 [3.11.6 Electrical Sensor Driver \(DrvrSnsrElec\)](#page-47-1) . . . . . . . . . . . . . 48 [3.11.6.1 Basic filter](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [3.11.6.2 Voltage compensation](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [3.11.6.3 Electrical diagnosis](#page-48-1) . . . . . . . . . . . . . . . . . . . . 49

[function test](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . 45

[5.1 Problem](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [5.2 Applicability](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [5.3 Solution](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [5.3.1 Implementation proposal](#page-60-0) . . . . . . . . . . . . . . . . . . . . . 61

[A Change history of AUTOSAR traceable items](#page-61-0) 62

[lease R24-11](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [A.1.1 Added Specification Items in R24-11](#page-61-2) . . . . . . . . . . . . . . . 62 [A.1.2 Changed Specification Items in R24-11](#page-61-3) . . . . . . . . . . . . . 62 [A.1.3 Deleted Specification Items in R24-11](#page-61-4) . . . . . . . . . . . . . . 62

[lease R23-11](#page-61-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [A.2.1 Added Specification Items in R23-11](#page-61-6) . . . . . . . . . . . . . . . 62 [A.2.2 Changed Specification Items in R23-11](#page-61-7) . . . . . . . . . . . . . 62 [A.2.3 Deleted Specification Items in R23-11](#page-61-8) . . . . . . . . . . . . . . 62

[lease R22-11](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [A.3.1 Added Specification Items in R22-11](#page-62-1) . . . . . . . . . . . . . . . 63 [A.3.2 Changed Specification Items in R22-11](#page-62-2) . . . . . . . . . . . . . 63 [A.3.3 Deleted Specification Items in R22-11](#page-62-3) . . . . . . . . . . . . . . 63 [A.3.4 Added Constraints in R22-11](#page-62-4) . . . . . . . . . . . . . . . . . . . 63 [A.3.5 Changed Constraints in R22-11](#page-62-5) . . . . . . . . . . . . . . . . . 63 [A.3.6 Deleted Constraints in R22-11](#page-62-6) . . . . . . . . . . . . . . . . . . 63

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-61-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-61-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-62-0)

[B Mentioned Class Tables](#page-63-0) 64

6 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

**References**

<span id="page-6-0"></span>[1] ANTLR parser generator V3

<http://www.antlr.org>

<span id="page-6-4"></span>[5] Architectural Pattern

<span id="page-6-6"></span>[7] Design Pattern

<span id="page-6-7"></span>[8] Anti Pattern

<span id="page-6-5"></span>[6] Software Design Pattern

<span id="page-6-9"></span>[10] Secure Design Patterns

<span id="page-6-10"></span>[11] Software Component Template

<span id="page-6-11"></span>[12] Layered Software Architecture

<span id="page-6-1"></span>[2] Standardization Template

<span id="page-6-2"></span>[3] SW-C and System Modeling Guide

AUTOSAR\_FO\_TPS\_StandardizationTemplate

[http://en.wikipedia.org/wiki/Architectural\\\_pattern](http://en.wikipedia.org/wiki/Architectural_pattern)

[http://en.wikipedia.org/wiki/Design\\\_Pattern](http://en.wikipedia.org/wiki/Design_Pattern)

<http://c2.com/cgi/wiki?DesignPatternTemplate>

<http://www.sei.cmu.edu/reports/09tr010.pdf>

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

7 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<http://en.wikipedia.org/wiki/Anti-pattern>

<span id="page-6-8"></span>[9] Software Design Pattern Template

[http://en.wikipedia.org/wiki/Software\\\_design\\\_pattern](http://en.wikipedia.org/wiki/Software_design_pattern)

AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-6-3"></span>[4] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

<span id="page-7-0"></span>**1 Introduction**

gering.

document:

[fier](#page-67-0)

<span id="page-7-1"></span>**1.1 Document conventions**

part of a [shortName](#page-69-0).

plied blueprint

[nentType](#page-70-0).

[SwComponentPrototype](#page-70-1).

short name [TPS\_STDT\_00004].

used in names are those standardized in [\[4\]](#page-6-3).

Technical terms (Class Names) are typeset in mono spaced font, e.g. FrameTrig-

When defining name patterns the syntax defined according to ANTLR is used [\[1\]](#page-6-0). The grammar for name patterns as defined in [\[2\]](#page-6-1), [TPS\_STDT\_00055], is used. In the following we just list the most important placeholders that are used throughout the

**anyName** This represents a string which is valid [shortName](#page-69-0) according to [Identi-](#page-67-0)

**anyNamePart** This represents a string (([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?) which is valid

**blueprintName** This represents the [shortName](#page-69-0) / shortLabel / symbol of the ap-

**componentName** This represents the [shortName](#page-69-0) of the BSW module resp.

**componentTypeName** This represents the [shortName](#page-69-0) of the dedicated [SwCompo-](#page-70-0)

**componentPrototypeName** This represents the [shortName](#page-69-0) of the dedicated

**keyword** This represents the [abbrName](#page-68-0) of a keyword acting as a name part of the

For a complete description see [\[2\]](#page-6-1), [TPS\_STDT\_00055]. Additionally we assume that the naming rules as defined in [\[3\]](#page-6-2) are fulfilled. If applicable and available the keywords

8 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

ject. "Related" mainly could be both, aggregating or referencing.

**index** This represents a numerical index applicable for example to arrays.

Additionally we extend the grammar using the following place holders:

**anyLongName** This represents a string which is a valid longName.

ASW SwComponentType / ASW component prototype related to the derived ob-

The placeholder componentName in particular supports multiple derivation of a [PortPrototypeBlueprint](#page-69-1) in the context of different software component

[shortName](#page-69-0) pattern to avoid invalid [shortName](#page-69-0)s.

types resp. modules [TPS\_STDT\_00036].

Hint: The place holder "anyNamePart" shall not be used at the beginning of a

Additionally we assume that AUTOSAR name pattern is fulfilled. This means that the long name starts with a capital letter and that all words except articles (e.g. "a", "the"), prepositions (e.g. "at", "by", "to") and conjunctions (e.g. "and", "or")

**anyLongNamePart** This represents a string which is a valid part of a longName.

9 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

start with a capital letter as well.

This document gives an overview of the patterns defined in AUTOSAR for ease the usage of AUTOSAR architecture, AUTOSAR application interfaces and the AUTOSAR

**Architectural Pattern** An architectural pattern is a standard design in the field of soft-

**Design Pattern** In software engineering, a design pattern is a general reusable solu-

**Solution Pattern** A solution pattern describes a generic solution for a specific problem

**Design Patterns** A design pattern in architecture and computer science is a formal

**Anti-Patterns** In software engineering, an anti-pattern (or anti-pattern) is a pattern

The description of the patterns in this document follow a predefined structure. This structure was created based on the contents of the documents [\[6\]](#page-6-5), [\[9\]](#page-6-8), [\[10\]](#page-6-9), [\[1\]](#page-6-0), and

A pattern is described in a separate section and the header of the particular pattern contains the name of the pattern and the pattern identification (standardized name):

10 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

monly used but is ineffective and/or counterproductive in practice [\[8\]](#page-6-7).

way of documenting a solution to a design problem in a particular field of expertise

used in social or business operations or software engineering that may be com-

ware architecture. The concept of an architectural pattern has a broader scope than the concept of design pattern. The architectural patterns address various issues in software engineering, such as computer hardware performance limita-

tion to a commonly occurring problem within a given context in software design. A design pattern is not a finished design that can be transformed directly into source or machine code. It is a description or template for how to solve a problem that can be used in many different situations. Patterns are formalized best practices that the programmer must implement themselves in the application [\[6\]](#page-6-5).

meta-model. The focus is on application software (ASW).

The following categories/classifications of patterns are distinguished:

tions, high availability and minimization of a business risk [\[5\]](#page-6-4).

like for example error handling or job scheduling [\[5\]](#page-6-4).

An orthogonal classification of patterns is the following:

<span id="page-9-0"></span>**2 About Patterns**

<span id="page-9-1"></span>**2.1 Types of Pattern**

[\[7\]](#page-6-6).

[\[2\]](#page-6-1).

<span id="page-9-2"></span>**2.2 Describing Patterns**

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

11 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

The type of the pattern is one of the categories described in section [2.1.](#page-9-1)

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

AUTOSAR CP R24-11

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

<span id="page-11-0"></span>**3 Sensor and Actuator Pattern**

The Sensor/Actuator Design Pattern describes how to handle sensors or actuators that

The main intention of this pattern is standardizing application interfaces for SWC con-

• Independence of application software from concrete sensors and actuators con-

• Different code sharing cooperation models (software sharing), thus supporting

For standardizing interfaces it is useful to have an architectural design overview of a sensor/actuator composition. Therefore it was decided to create an architectural design pattern first and define the interface inside next. In a first step a layer model containing the main interfaces between those layers is created. Then the most common functions within the layers are defined and described for a common understanding in a second step. In the third step it is planned to describe also the interfaces in these

The pattern in general is a strong recommendation but is not mandatory to be followed. The interfaces which are standardized as a result from the pattern will be reserved exactly for the described usecase and shall not be used for other purpose even if the

The *Device Abstraction* is located above the RTE. It is a set of software components that abstracts from the sensors and actuators connected to a specific ECU. It uses sensor actuator software components, the only components above RTE that are allowed

12 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

are connected to an ECU in the context of an overall architecture.

• Reusable code between different sensors and actuators.

trolling sensors and actuators, it focuses on aspects of:

• Deployment of functionality to different ECUs.

This pattern is also known as *Device Abstraction*.

to access the ECU abstraction interface.

**Classification** Design Pattern

nected to a specific ECU.

different business models.

<span id="page-11-1"></span>**3.1 Motivation**

functions from step 2.

pattern is not followed.

<span id="page-11-3"></span>**3.3 Applicability**

<span id="page-11-2"></span>**3.2 Also Known As**

In case direct access to the Micro controller is required because specific interrupts and/or complex Micro controller peripherals to fulfill the special functional and timing requirements of the sensor evaluation or actuator control have to be implemented this pattern cannot be applied. Instead a complex driver implementation shall be used.

The Sensor/Actuator Design Pattern supports software sharing (=collaboration between various partners) on different levels: Development partner one might deliver the sensors together with the basic electrical driver software (DrvrSnsrElec), development partner two might deliver the sensor device driver software (DevDrvrSnsr) and the third partner might develop the substitute models together with the virtual device drivers (DevSnsrVirt). There might be different suppliers for the same Sensor/Actuator or there might be sensors/actuators from different vendors used within one and the

In case software sharing shall not be supported it is also possible to just implement the interfaces of the composition of a single sensor or actuator but not following the

The Sensor/Actuator-Pattern also supports different deployment scenarios to ECUs. One ECU might provide the measured value of a sensor whereas another ECU is implementing the model that calculates the estimated value that may substitute the

Note: In general a pattern is not applied without any changes but with extension by

In Figure [3.1](#page-13-0) that was taken from [\[11\]](#page-6-10) an example of the signal flow for a lamp (actuator) and a velocity sensor is shown. This signal flow pattern is refined by this sensor/actu-

13 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

are not maintainable any longer) is combined with this pattern.

• The composition pattern (splitting of component if they are getting too large and

combining several patterns to one solution. For example:

• The diagnosis pattern is combined with this pattern.

same system.

internal three-level-architecture.

measured sensor value.

<span id="page-12-0"></span>**3.4 Solution**

ator pattern.

<span id="page-13-0"></span>**Figure 3.1: Sensor Actuator Signal Flow [\[11\]](#page-6-10)**

The solution is proposing a three-level layering within a composition representing a

Each layers can be represented by a single [SwComponentType](#page-70-0) or also by a [Com](#page-63-1)[positionSwComponentType](#page-63-1) containing one or more [SwComponentType](#page-70-0)s. The electrical device driver layer in addition must contain at least one [SensorActuator-](#page-69-2)

In Figure [3.2](#page-14-0) the overall structure of the pattern is shown. Recursive elements are optional. Closed loop controlled actuator and position feedback is included. The naming

14 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

sensor or actuator:

[SwComponentType](#page-69-2).

• electrical device driver layer,

• virtual device driver layer.

• sensor/actuator device driver layer,

is simplified and will be explained in more detail later.

<span id="page-14-0"></span>**Figure 3.2: Sensor Actuator Pattern for Closed Loop**

The application software can rely on the existence of the consolidated value. The

The calculation of the consolidated value via the setpoint or estimated value is used in case of actuators without feedback loop. In Figure [3.6](#page-24-1) an example of an actuator without feedback loop calculating the consolidated value from the setpoint value is shown. Besides actuators with open loop control there are also smart actuators that can directly deal with the setpoint value itself. In this case the device driver actuator SW-C and the electrical driver actuator SW-C are only routing the setpoint value since

15 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

consolidated value can be calculated from the

• measured and/or raw value.

• estimated value,

• setpoint value,

the controlling of the actuator and thus the calculating of the output value etc. is realized within the smart actuator itself. However, the two layers, electrical device layer and

The pattern can be tailored for a standard sensor. In this case the consolidated value (Consold) is provided and the estimated value (Estimd) is requested, see Figure [3.5.](#page-23-2)

The signal flow is shown in Figure [3.3:](#page-15-0) The electrical raw value is requested from the ECU Abstraction. After basic filtering the signal is converted to a physical value representing the measured value. If the measured value is not suitable for the application the estimated value might be chosen to be the consolidated value, i.e. the value that can be used by the rest of the application software. Some applications request to explicitly know about the physical raw value. This is why this signal is also made available.

<span id="page-15-0"></span>**Figure 3.3: Signal Flow within Sensor and Actuator Pattern**

Please be aware: [SensorActuatorSwComponentType](#page-69-2)s are the only components that are allowed to access ECU Abstraction Software, namely [EcuAbstraction-](#page-65-0)[SwComponentType](#page-65-0). This is shown in Figure [3.4](#page-16-1) taken from [\[12\]](#page-6-11). Access is denoted

16 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

by "IO".

device driver layer, are additionally needed because of diagnosis etc.

<span id="page-16-1"></span>**Figure 3.4: Access to ECU Abstraction**

In the following the semantic port prototype (blueprint) definition together with the name

The overall name pattern for port short names is described in grammar [3.1.](#page-16-2) In the following these port (prototype blueprint) names are also referred to as signal names.

: ( **ElecRaw** | **ElecBascFild** | **Raw** | **Measd** | **Consold** | **Estimd** | **Outp** |

17 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

In Table [3.1](#page-17-0) additionally the pattern for the corresponding long names is given.

<span id="page-16-0"></span>**3.5 Naming**

**portName**

**anyName**

patterns are described.

**sensorActuatorSignal**

**sensorActuatorSignalType**

**Sp** | **Reqd** ) ;

<span id="page-16-2"></span>**grammar PSnsrActrPortNames**;

: {'sensorActuatorSignal'} ;

: {**anyName**}{'sensorActuatorSignalType'} ;

**Listing 3.1: Name Pattern for Ports in Device Abstraction**

In addition to port prototypes, interface names are extended with sequence number. Usage and handling of sequence numbers is described in [\[3\]](#page-6-2) in [TR\_SWNR\_00044].

: ( **ElecRaw** | **ElecBascFild** | **Raw** | **Measd** | **Consold** | **Estimd** | **Outp** | **Sp** |

**Listing 3.2: Name Pattern for PortInterfaces in Device Abstraction**

In case of a generic long name {anyLongNamePart} or {anyLongName}, resp., is

Generic Long Name of Signal

Electrical Raw Value

Electrical Basic Filtered Value

Measured Value

18 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

AUTOSAR Definition

quency, dutycycle [\[11\]](#page-6-10).

frequency, dutycycle.

Raw Value Physical raw/base sensor value. Sim-

ElecBascFild) to physical value.

Electrical raw sensor value as provided by the ECU Abstraction. Typically this value is unfiltered. However, there are for example smart components doing some filtering themselves. This signal can only be represented in voltage, current, (period) time, binary value, fre-

Basic filtered electrical raw sensor value (e.g. maximum allowed phase shift is one scheduling raster or maximum 360 degree crankshaft rotation if exhaust gas pulsation dependent). Electrical representation of a technical signal [\[11\]](#page-6-10). This signal can only be represented in voltage, current, (period) time, binary value,

ple conversion of basic filtered electrical (

Final filtered and offset corrected physical sensor value. Physical sensor value/standard sensor value. The physical sensor value is the linearized/filtered physical raw/base sensor value including offset. At this step a (significant) phase-shift could be possible.

(EN)

: {**anyName**}{'sensorActuatorSignalType'}{**sequenceNumber**} ;

: ('keyword')\* ;

**interfaceName**

**sensorActuatorSignal**

**Reqd** ) ;

: ('keyword')\* ;

**anyName**

empty.

**sensorActuatorSignalType**

**grammar PSnsrActrPortInterfaceNames**;

<span id="page-17-0"></span>Generic Signal Name Long Name Pattern

ElecRaw Electrical Raw

ElecBascFild Electrical Basic Fil-

Raw Raw Value of {any-

Measd {anyLongName}

(EN)

of Concrete Sensor/Actuator Signal

Value of {anyLong-

tered Value of {any-LongNamePart}

LongNamePart}

(Measured)

NamePart}

: {'sensorActuatorSignal'} ;

Consold {anyLongName} Value Consolidated physical value, either a mea-

Estimated Value

Output Value

Setpoint Value

Requested Setpoint

**Table 3.1: Signal Names and Semantics**

Some examples of short and long names for sensor/actuator signals or ports, resp.,

TrboChrgrReqd [PortPrototype](#page-68-1) Requested Setpoint for Turbo Charger

**Table 3.2: Port Names Examples**

19 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-18-0"></span>Short Name Class Long Name (EN)

Consold [PortPrototype](#page-68-1) Consolidated Value TrboChrgr [PortPrototype](#page-68-1) Value of Turbo Charger

Estimd {anyLongName}

Outp Output of {any-

Sp Setpoint {anyLong-

Reqd Requested Set-

Cpby Capability {any-

are given in Table [3.2.](#page-18-0)

NamePart}

NamePart}

point {anyLong-

LongNamePart}

(Estimated)

LongNamePart}

provided.

tional.

the actuator.

as percentage.

centage.

expressed e.g. as factor.

Capability Provides the dynamic instant capability typi-

given system conditions.

AUTOSAR CP R24-11

sured value (Measd) or a modeled value ( Estimd). Final filtered and offset corrected consolidated actuator value/physical sensor value. Virtual physical sensor value/fused sensor value that comes as close as possible to the technical signal. In case of inability to provide a physical sensor value (e.g. failure, implausibility or other reasons) a substitute value/default value or a frozen value is

Modelled value physical sensor value/standard sensor value. Can be used as a replacement for final filtered and offset corrected physical sensor value. The interface is op-

Final controller output (closed loop or open loop). It includes the necessary control actions to reach the requested setpoint in the

For example for realizing the requested actuator position a precontrol impulse to overcome the static friction is needed. In case of a smart actuator the output value might add a dedicated initialization duty cycle to wakeup

Final actuator setpoint. Typically expressed

Final requested physical setpoint. Typically expressed as percentage but could also be

cally based on output limitation but could also contain the limitation on rate of change of the consolidated value. It is expressed as per-

Typically expressed as percentage.

In grammar [3.3](#page-19-0) the pattern for component types and component prototypes for the atomic components within a composition representing a sensor or an actuator is de-

In some cases there might be parts of the implementation that can be reused for different sensors/actuators. Therefore the name pattern for the component type name is more generic and does not necessarily contain the Sensor/Actuator name. In other cases the Sensor/Actuator names are not sufficient to make the component type names unique so an additional identifier can be added to the component type name.

: (**Drvr**{**Device**}**Elec** | **DevDrvr**{**Device**} | **Dev**{**Device**}**Virt** | **DevCoorrVirt**

**Listing 3.3: Name Pattern for Atomic Software Component Types in Device Abstraction**

In grammar [3.4](#page-19-1) the pattern is more refined but still conforming to grammar [3.3](#page-19-0) because "For" is a standardized keyword. Note: the refined grammar requests that field blocks

: (**Drvr**{**deviceType**}**Elec** | **DevDrvr**{**deviceType**} | **Dev**{**deviceType**}**Virt** |

: ( **For**{**sensor**}('anyNamePart') | **For**{**actuator**}('anyNamePart') ) ;

20 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

scribed.

**Device**

**anyNamePart**

**deviceType**

**device**

**sensor**

**actuator**

<span id="page-19-0"></span>**grammar PSnsrActrAtomicSwcShortName**;

**sensorActuatorComponentPrototypeName** : **sensorActuatorComponentName** ;

: **sensorActuatorComponentName** ;

are concatenated by adding an appropriate preposition.

<span id="page-19-1"></span>**grammar PSnsrActrAtomicSwcShortNameRefined**;

: **sensorActuatorComponentName** ;

**DevCoorrVirt**) ({**device**}) ;

**sensorActuatorComponentPrototypeName** : **sensorActuatorComponentName** ;

**sensorActuatorComponentTypeName**

**sensorActuatorComponentName**

: ( **Snsr** | **Actr** ) ;

: ('keyword')\* ;

)('anyNamePart') ;

**sensorActuatorComponentTypeName**

**sensorActuatorComponentName**

: ( **Snsr** | **Actr** ) ;

: 'anyName' ;

TLE8209: Electrical Sensor Driver

Virtual Device Driver for Any Tempera-

Driver

ture Sensor

**Listing 3.4: Refined Name Pattern for Atomic Software Component Types in Device**

In grammar [3.5](#page-20-0) the pattern for the corresponding English long names of the compo-

: ('anyLongName') ( **Electrical Sensor Driver** | **Sensor Device Driver** | **Virtual Device Driver** | **Electrical Actuator Driver** | **Actuator Device**

**Listing 3.5: Pattern for English Long Names Atomic Software Component Types in**

In Table [3.3](#page-20-1) the generic sensor and actuator component short and long names are

**Table 3.3: Sensor and Actuator Component Name Patterns**

DrvrActrElecForTrboChrgr [SwComponentPrototype](#page-70-1) Turbo Charger: Electrical Sensor

DevSnsrVirtForTrboChrgr [SwComponentPrototype](#page-70-1) Turbo Charger: Virtual Device Driver

21 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Generic Short Name Pattern Generic Long Name (EN) DrvrSnsrElec Electrical Sensor Driver DevDrvrSnsr Sensor Device Driver DevSnsrVirt Virtual Device Driver DrvrActrElec Electrical Actuator Driver DevDrvrActr Actuator Device Driver DevCoorrVirt Virtual Device Coordinator

Short Name Class Long Name (EN)

DrvrActrElecForTle8209 [SensorActuatorSwCompo-](#page-69-2)

DevSnsrVirtForAnyTSnsr [ApplicationSwComponent-](#page-63-2)[Type](#page-63-2)

[nentType](#page-69-2)

**Driver** | **Virtual Device Coordinator**) ('anyLongNamePart') ;

: 'anyName' ;

: ('keyword')\* ;

: ('keyword')\* ;

<span id="page-20-0"></span>**grammar PSnsrActrAtomicSwcLongName**;

: **sensorActuatorComponentName** ;

**sensorActuatorComponentLongName**

**sensorActuatorComponentLongName**

: ('keyword')\* ;

: ('keyword')\* ;

**anyName**

**anyNamePart**

**Abstraction**

**anyLongName**

**anyLongNamePart**

**Device Abstraction**

<span id="page-20-1"></span>shown as pairs.

nents is described.

Turbo Charger: ACME T064

TrboChrgrAcmeT064 [CompositionSwComponent-](#page-63-1)[Type](#page-63-1)

name examples are shown using this grammar part.

: (**Stg**{'indexStg'}(**AtBnk**{'indexBnk'}) ;

<span id="page-21-1"></span>**grammar PSnsrActrStgBnkShortNames**;

: ( 1**st** | 2**nd** | 3**rd** ) ;

: ( 1**st** | 2**nd** | 3**rd** ) ;

<span id="page-21-0"></span>**3.6 Interface definitions**

Measd, Consold, Estimd, Raw (binary)

Measd, Consold, Es-

Measd, Consold, Es-

Measd, Consold, Es-

timd, Raw (T)

timd, Raw (P)

timd, Raw (Posn)

**stageBank**

**indexStg**

**indexBnk**

**Banks**

**Several Banks**

**Table 3.4: Examples for Sensor and Actuator Names**

In grammar [3.6](#page-21-1) a pattern is described how to refine 'anyNamePart' as defined in grammar [3.4](#page-19-1) in case of a system with several banks and stages. In Table [3.5](#page-21-2) corresponding

**Listing 3.6: Name Pattern for Signals in Device Abstraction in Case of a System with**

TrboChrgrStg3rdAtBnk1st [PortPrototype](#page-68-1) Value of Turbo Charger at Third Stage

TrboChrgrStg3rdAtBnk2nd [SwComponentPrototype](#page-70-1) Turbo Charger at Third Stage at Sec-

**Table 3.5: Sensor, Actuator and Port Names examples in Case of a System with Several**

The following table defines the default attribute for all previously described PortInterfaces. SI units shall be used for SensorActuator PortInterfaces whenever possible.

<span id="page-21-3"></span>Interface name ImplDatatype CompuMethod Unit PhysicalDimension

22 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Reqd sint16 100/(2<sup>13</sup>) Perc (%) Ratio Cpby sint16 100/(2<sup>13</sup>) Perc (%) Ratio Sp sint16 100/(2<sup>13</sup>) Perc (%) Ratio Outp sint16 100/(2<sup>13</sup>) Perc (%) Ratio

at First Bank

ond Bank

n.a. 1 - Dimensionless

float32 1 Pa (Pa) Pressure

float32 1 Perc (%) Ratio

float32 1 Kelvin (K) Absolute Tempera-

ture / Relative Tem-

perature

<span id="page-21-2"></span>Short Name Class Long Name (EN)

float32 1 Ampr (A) Electric Current

float32 1 PerSec (1/s) Rotational Speed

float32 1 Ohm (Ohm) Electric Resistance

(kg/m<sup>3</sup> )

(mol/m<sup>3</sup> )

n.a. 1 - Dimensionless

float32 1 Ampr (A) Electric Current

float32 1 Volt (V) Voltage

float32 1 Watt (W) Power

float32 1 Perc (%) Ratio

float32 1 NwtMtr (Nm) Torque

float32 1 s Time

float32 1 Perc (%) Ratio

float32 1 Volt (V) Voltage

float32 1 Hz Frequency

float32 1 KiloGrPerMtrCubd

float32 1 MolPerMtrCubd

**Table 3.6: Interface Properties**

23 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Measd, Consold, Es-

Measd, Consold, Es-

Measd, Consold, Es-

Measd, Consold, Es-

Measd, Consold, Es-

Measd, Consold, Estimd, Raw (RelHum)

Measd, Consold, Estimd, Raw (AbsHum)

Measd, Consold, Es-

Measd, Consold, Es-

ElecRaw, ElecBasc-

ElecRaw, ElecBasc-

ElecRaw, ElecBasc-

ElecRaw, ElecBasc-

ElecRaw, ElecBasc-

ElecRaw, ElecBasc-

• Sensor (Snsr)

<span id="page-22-0"></span>**3.7 Sensor Actuator types**

• Actuator without feedback (Actr)

• Actuator with feedback (ActrWithFb)

The following S/A types are available as SwComponentTypes:

timd, Raw (I)

timd, Raw (N)

timd, Raw (U)

timd, Raw (R)

timd, Raw (Pwr)

timd, Raw (Tq)

Fild (binary)

Fild (I)

Fild (Ti)

Fild (Frq)

Fild (U)

Fild (DutyCyc)

timd, Raw (Conc)

AUTOSAR CP R24-11

Mass Density

Concentration

In Figure [3.5](#page-23-2) a design pattern of blueprint components for a sensor is shown.

<span id="page-23-2"></span>**Figure 3.5: Device Abstraction for Sensor**

In Figure [3.6](#page-24-1) an open loop controlled actuator is shown. In addition to the actuator chain it is possible to also provide and calculate the consolidated value using

24 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-23-1"></span>**3.7.2 Actuator without Feedback Loop**

<span id="page-23-0"></span>**3.7.1 Sensor**

the setpoint input, but there are alternatives how to calculate the consolidated value.

<span id="page-24-1"></span>**Figure 3.6: Example Actuator without Feedback Loop (Setpoint Alternative)**

In Figure [3.7](#page-25-1) a design pattern of blueprint components for a typical closed loop con-

25 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-24-0"></span>**3.7.3 Actuator with Feedback Loop**

trolled device with (position) feedback is shown.

<span id="page-25-1"></span>**Figure 3.7: Device Abstraction for Actuator with Feedback**

S/A types defined in [3.7](#page-22-0) are stored and available via AI tool. User can either take SwComponentTypes directly and create one or multiple instances, or he/she can take

During single or multi instantiation SwComponentPrototypes with different names, but same content are generated. The blueprint mechanism offers the possibility to flexible change name, content and even rename ports. From point of creation, it has to be

26 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

The SensorActuator-Pattern can be used in different ways, see figure [3.8.](#page-26-2)

them as a blueprint with the need to extend and adjust them afterwards.

<span id="page-25-0"></span>**3.8 Usage of pattern**

maintained separately.

<span id="page-26-2"></span>**Figure 3.8: Usage options for SensorActuator-Pattern**

27 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Figure [3.9](#page-27-1) shows an example device abstraction for a throttle valve.

<span id="page-26-0"></span>**3.9 Examples**

<span id="page-26-1"></span>**3.9.1 Throttle Valve**

<span id="page-27-1"></span>**Figure 3.9: Device Abstraction for a Throttle Valve**

In Figure [3.10](#page-28-1) an example of a closed looped controlled device with position feedback

28 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-27-0"></span>**3.9.2 Turbo Charger**

— a turbo charger — is shown.

<span id="page-28-1"></span>**Figure 3.10: Device Abstraction for a Turbo Charger**

Hint: In most cases it is not recommended to use company names in model names (like "AcmeXYZ" used in the Figures). Company names etc. are only used in the examples to show the difference between type and prototype and what is the reason for the difference. For general rules and recommendations how to deal with variants in models, as for example expressed by the company names in the examples, please

In Figure [3.11](#page-29-1) a project system configuration for turbo charger with several stages and

29 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

refer to the modeling guides and templates.

banks is shown.

<span id="page-28-0"></span>**3.9.3 Turbo Charger with Stages and Banks**

<span id="page-29-1"></span>**Figure 3.11: Device Abstraction for a Turbo Charger with Banks and Stages**

30 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

In Figure [3.12](#page-30-1) a typical sensor for environment temperature is shown.

<span id="page-29-0"></span>**3.9.4 Sensor for Environment Temperature**

<span id="page-30-1"></span>**Figure 3.12: Device Abstraction for a Sensor measuring the Environment Temperature**

In Figure [3.13](#page-31-1) a design pattern of blueprint components for a standard sensor is shown.

31 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-30-0"></span>**3.9.5 Standard Sensor**

<span id="page-31-1"></span>**Figure 3.13: Device Abstraction for Standard Sensor**

32 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-31-0"></span>**3.9.6 Standard Sensor for Environment Temperature**

In Figure [3.14](#page-32-1) a standard sensor for environment temperature is shown.

<span id="page-32-1"></span>**Figure 3.14: Device Abstraction for a Sensor measuring the Environment Temperature**

In Figure [3.16](#page-33-0) the ECU view derived from the VFB view of a temperature sensor as shown in Figure [3.15](#page-33-1) is shown. Finally it is shown that it is possible to also deploy the different SW-C to different ECUs. Of course timing constraints have to be considered

33 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-32-0"></span>**3.9.7 Distributing Device Abstraction**

before distributing components to different ECUs.

<span id="page-33-1"></span>**Figure 3.15: VFB View of Temperature Sensor Example**

<span id="page-33-0"></span>**Figure 3.16: ECU Views after Distribution of SW-Cs of Temperature Sensor to two ECUs**

34 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-34-0"></span>**3.10 Sample Code and Model**

The composition component is not shown.

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<IS-DEFAULT>**false**</IS-DEFAULT>**

**<IS-DEFAULT>**false**</IS-DEFAULT>**

**<SENSOR-ACTUATOR-SW-COMPONENT-TYPE>**

DrvrSnsrElec**</SHORT-NAME>**

referenced by the [HwElement](#page-66-0).

**<REFERENCE-BASES> <REFERENCE-BASE>**

**LABEL>**

**</REFERENCE-BASE> <REFERENCE-BASE>**

**</REFERENCE-BASE> </REFERENCE-BASES>**

**<LONG-NAME>**

**</LONG-NAME>**

**<PORTS>**

**</INTRODUCTION>**

**<P-PORT-PROTOTYPE>**

**<LONG-NAME>**

**</LONG-NAME>**

**<LONG-NAME>**

**</P-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**</SHORT-NAME>**

**<ELEMENTS>**

**SHORT-LABEL>**

<span id="page-34-1"></span>**<AR-PACKAGE>**

In Listing [3.7](#page-34-1) a blueprint for the components used in the Sensor/Actuator pattern is provided. The blueprint code is not complete but just gives an idea how it is realized.

Please note that the AUTOSAR meta model requests that a sensor actuator component type references a corresponding sensor or actuator, resp., using a [HwDescriptio](#page-65-1)[nEntity](#page-65-1), [\[11\]](#page-6-10). In this case a [HwElement](#page-66-0) is needed to be used. Since there is a standardized [HwCategory](#page-65-2) for sensors and actuators also a [HwType](#page-67-1) is defined that is

**<SHORT-LABEL NAME-PATTERN=**"{anyName}"**>**HwDescriptionEntitys**</SHORT-**

**<PACKAGE-REF DEST=**"AR-PACKAGE"**>**/HwElements\_Blueprint**</PACKAGE-REF>**

**<SHORT-LABEL NAME-PATTERN=**"{anyName}"**>**PortInterfaces\_Blueprint**</**

**<SHORT-NAME NAME-PATTERN=**"{anyName}DrvrSnsrElec{anyNamePart}"**>**

**<L-4 L=**"EN"**>**Driver for Electrical Signals of Sensor**</L-4>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}ElecRaw{anyNamePart}"**>**ElecRaw

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**" PortInterfaces\_Blueprint"**>**ElecRaw1**</PROVIDED-INTERFACE-TREF>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}ElecBascFild{anyNamePart}"**>**

35 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

**<SHORT-NAME>**SwComponentTypes\_Blueprint**</SHORT-NAME>**

**<BASE-IS-THIS-PACKAGE>**false**</BASE-IS-THIS-PACKAGE>**

**<BASE-IS-THIS-PACKAGE>**false**</BASE-IS-THIS-PACKAGE>**

**<INTRODUCTION><!-- optional: add documentation -->**

**<L-4 L=**"EN"**>**Electrical Raw Value**</L-4>**

ElecBascFild**</SHORT-NAME>**

PortInterfaces\_Blueprint**</PACKAGE-REF>**

**<PACKAGE-REF DEST=**"AR-PACKAGE"**>**/AUTOSAR/AISpecification/

**<L-4 L=**"EN"**>**Electrical Basic Filtered Value**</L-4>**

**<!-- add correct reference to sensor actuator type --> <SENSOR-ACTUATOR-REF DEST=**"HW-DESCRIPTION-ENTITY" **BASE=**"

**<L-4 L=**"EN"**>**Device Driver for Sensor**</L-4>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**" PortInterfaces\_Blueprint"**>**ElecBascFild1**</PROVIDED-INTERFACE-**

HwDescriptionEntitys"**>**mySensorActuatorElement**</SENSOR-ACTUATOR-**

**<SHORT-NAME NAME-PATTERN=**"DevDrvrSnsr{anyNamePart}"**>**DevDrvrSnsr**</**

**<SHORT-NAME NAME-PATTERN=**"DevSnsrVirt{anyNamePart}"**>**DevSnsrVirt**</**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**SensorActuatorType**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**mySensorActuatorElement**</SHORT-**

**<HW-TYPE-REF DEST=**"HW-TYPE" **BASE=**"HwTypes"**>**/HwTypes\_Blueprint/

36 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY" **BASE=**"HwCategorys"**>**/ HwCategorys\_Blueprint/SensorActuator**</HW-CATEGORY-REF>**

**<L-4 L=**"EN"**>**Virtual Device Driver for Sensor**</L-4>**

**</LONG-NAME>**

**TREF> </P-PORT-PROTOTYPE>**

**SHORT-NAME>**

**SHORT-NAME>**

**<!-- Ports to be added --> </APPLICATION-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**<!-- Ports to be added --> </APPLICATION-SW-COMPONENT-TYPE>**

**<!-- AR-PACKAGE: HwTypes\_Blueprint -->**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<!-- AR-PACKAGE: HwElements\_Blueprint -->**

**<SHORT-NAME>**HwElements\_Blueprint**</SHORT-NAME>**

SensorActuatorType**</HW-TYPE-REF>**

**<SHORT-NAME>**HwTypes\_Blueprint**</SHORT-NAME>**

**</SENSOR-ACTUATOR-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**</PORTS>**

**REF>**

**<LONG-NAME>**

**</LONG-NAME>**

**<LONG-NAME>**

**</LONG-NAME>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS> <HW-TYPE>**

**</HW-TYPE> </ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS>**

**<HW-ELEMENT>**

**</HW-ELEMENT>**

**NAME>**

**Listing 3.7: Sensor/Actuator Pattern**

The [HwCategory](#page-65-2)s should be provided centrally because they are standardized. Defi-

**Listing 3.8: HW Categories as used in Sensor/Actuator Pattern**

<span id="page-36-0"></span>**3.11 Typical location of some common function within the speci-**

This chapter is for detailed description of the distribution of features across the device abstraction layers. It provides some examples of some typical and common features and their recommended location within the specified layers of the S/A-Pattern. Scope

37 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Virtual device is an abstraction of the physical representation of the actuator.

**<SHORT-NAME NAME-PATTERN=**"blueprintName"**>**SensorActuator**</SHORT-NAME>**

nition of [HwCategory](#page-65-2) "SensorActuator" is shown in Listing [3.8.](#page-36-2)

**<SHORT-NAME>**HwCategorys\_Blueprint**</SHORT-NAME>**

**<!-- add additional HW categories -->**

for this chapter is to make interface standardization easier.

<span id="page-36-1"></span>**3.11.1 Virtual Device Coordinator (DevCoorrVirt)**

<span id="page-36-2"></span>**<!-- AR-PACKAGE: HwCategorys\_Blueprint -->**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**</AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE>**

**<HW-CATEGORY>**

**</HW-CATEGORY>**

**fied layers**

**Figure 3.17: Typical functions in layer DevCoorrVirt**

Typically there is a delta between the mechanical endstops and the position where the physical effects are influenced due to the movement of the actuator. This gap could be compensated via offset compensation algorithm of the position sensor or via linearization of the requested setpoint value. The transfer function is used to compensate the

<span id="page-37-1"></span>**3.11.1.2 DCM service / Diagnostic tester interface for basic function test**

requested value to perform a basic function test of the actuator.

The DCM service interface is typically used as a tester interface and can overwrite the

38 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-37-0"></span>**3.11.1.1 Conversion and linearization of physical requested value**

actuator HW design/physics.

<span id="page-38-0"></span>**3.11.1.3 Cleaning / Ice breaking**

3. break up from ice

<span id="page-38-1"></span>**3.11.1.4 Dither of setpoint**

voltage supply is switched off.

<span id="page-38-2"></span>**3.11.1.5 Release function of setpoint**

1. condition the actuator for offset learning

2. clean particles/compounds from actuator

to either

actuator.

Overwrite/Ignore the requested value, in order to prepare the actuator for proper actuation. The function switches between two different setpoint values for a specific time

Continous overlayed/modulated signal on setpoint value to overcome static friction of

The release function is manipulating the requested setpoint value. This could be

Deactivation: To ensure safe operation, the actuator shall be shut off under certain conditions (incl. monitoring e.g. open hood) and shall be shut off to fail safe before

39 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

needed in case of a blocked actuator, i.e. the actuator got stuck at its position.

<span id="page-38-3"></span>**3.11.1.6 Coordination of activation and deactivation of the actuator**

Activation: The actuator shall be activated as soon as actuation is requested.

<span id="page-39-0"></span>**3.11.2 Actuator Device Driver (DevDrvrActr)**

<span id="page-39-1"></span>**3.11.2.1 Dither of output value**

<span id="page-39-2"></span>**3.11.2.2 Release function of output value**

a blocked actuator, i.e. the actuator got stuck at its position.

actuator.

**Figure 3.18: Typical functions in layer DevDrvrActr**

Continous overlayed/modulated signal on output value to overcome static friction of

The release function is manipulating the output value. This could be needed in case of

40 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

The output value is limited to protect the actuator from any mechanical or thermal

Example: Limitation of dutycycle at the mechanical endstops, e.g. to avoid overheating.

Effective current monitoring + housing/motor temperature monitoring is used as overheating protection. To protect the actuator of overheating, the energy input to the actuator or the temperature inside the actuator is observed. It is a dynamic limitation

Hint: The temperature information could also come as a consolidated value from an

The Feed Forward Controller compensatex the influcence of the known disturbances

The Closed Loop Controller uses feedback to control output of a dynamic system, i.e.

Protection of the actuator by limiting the set point gradient, e.g. in position close to the

Monitoring of the permanent deviation between setpoint and consolidated value.

41 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

in the controlled system. It calculates the pre-controlled output value.

the output value is adapted according to the consolidated value.

Set point limitation given by plant used as closed loop controller input.

damage at a static position. It is a static limitation of the output value.

**3.11.2.3.2 Dynamic limitation for overheating protection**

<span id="page-40-0"></span>**3.11.2.3 Limitation**

of the output value.

abstracted sensor SW component.

<span id="page-40-1"></span>**3.11.2.4 Feed forward controller**

<span id="page-40-2"></span>**3.11.2.5 Closed loop controller**

<span id="page-40-3"></span>**3.11.2.6 Set point limitation**

endstops.

<span id="page-40-4"></span>**3.11.2.7 Set point gradient limitation**

<span id="page-40-5"></span>**3.11.2.8 Control deviation monitoring**

**3.11.2.3.1 Static limitation**

Providing a Capability is a way of summarizing all active limitations on an actuator. The Capability is related to the requested set point, providing the dynamic boundaries

For example, an electric machine actuator SW composition will report its capability to the coordinator functionality in the application software. If the capability is reduced, the coordinator functionality in the application software may use this capability information to redistribute the requested set points differently between the actuators of the system

Signal (EN)

**Table 3.7: Signal Names and Semantics of function Capability**

The capability can be described as the temporary dynamic bounds of actuation. These bounds could depend on current working point of operation or some consolidated value. The capability is provided as percentage of maximum defined actuator limi-

For example, if the capability is provided as neutral (see figure [3.19\)](#page-41-1), the capability is set to 100%. Consequently, neutral capability does not reflect the current effectiveness

<span id="page-41-1"></span>**Figure 3.19: Example for providing neutral Capability information**

In another example (see figure [3.20\)](#page-42-1), the capability is provided as a function of the set point and output limitations. The dynamic set point and output limitations may then also

42 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Generic Long Name of

<span id="page-41-0"></span>**3.11.2.9 Capability**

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

AUTOSAR CP R24-11

AUTOSAR Definition

pability typically based on output limitation but could also contain the limitation on rate of change of the consolidated value. It is expressed as percentage.

Capability Provides the dynamic instant ca-

<span id="page-42-1"></span>**Figure 3.20: Example for simple Capability calculation**

**Figure 3.21: Typical functions in layer DrvrActrElec**

43 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-42-0"></span>**3.11.3 Electrical Actuator Driver (DrvrActrElec)**

<span id="page-43-0"></span>**3.11.3.1 Power stage monitoring**

on-state or off-state of the power stage output.

<span id="page-43-1"></span>**3.11.4 Virtual Device Driver (DevSnsrVirt)**

<span id="page-43-2"></span>**3.11.4.1 Substitution**

ment value could be the estimated value.

1. Sensor diagnostic information

Example: The switching can happen based on:

An ECU might contain various power stages for driving different electrical loads. Common electrical faults at power stages are Short Circuit to Battery (SCB), Short Circuit to Ground (SCG), and Open Load (OL). These faults can occur during either

**Figure 3.22: Typical functions in layer DevSnsrVirt**

The function switches between the measured and a replacement value. The replace-

44 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

2. Sensor signal quality

<span id="page-44-0"></span>**3.11.4.2 Inertia compensation**

Examples: thermal inertia, mechanical inertia

<span id="page-44-1"></span>**3.11.4.3 Signal qualifier evaluation**

The function provides a predicted sensor value (forecast) to compensate the inertia of

The quality of the consolidated value is provided by that function. It is determined by

The DCM service interface is typically used to overwrite and stimulate the consolidated

The measured value is checked continously against another redundant sensor information. This redundant sensor information can be provided by any other sensor or by

Example: Offset diagnosis, in case difference (measured value vs. redundant value)

The measured value is checked at specific points in time (e.g. once in a driving cycle or at specific driving modes) against another redundant sensor information. This redundant sensor information can be provided by any other sensor or by the estimated

Hint: The conditional plausibilization can be used to compensate or just identify sensor

45 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

checking consolidated value and all sensor related diagnosis information.

<span id="page-44-2"></span>**3.11.4.4 DCM service / Diagnostic tester interface for basic function test**

3. Sensor availabilty

the sensor.

sensor value.

<span id="page-44-3"></span>**3.11.4.5 Plausibilization**

the estimated value.

individual tolerances.

value.

**3.11.4.5.1 Continous plausibilization**

**3.11.4.5.2 Conditional plausibilization**

exceeds certain threshold, e.g. tolerance threshold.

<span id="page-45-0"></span>**3.11.5 Sensor Device Driver (DevDrvrSnsr)**

<span id="page-45-1"></span>**3.11.5.1 High level filtering**

<span id="page-45-2"></span>**3.11.5.2 Offset adaption**

ical signal.

individual tolerances.

ments from user functions (regarding timing, accuracy).

**Figure 3.23: Typical functions in layer DevDrvrSnsr**

This function block contains every kind of filter which might lead to a significant phase shift of the sensor value in order to provide a physical sensor value, fitting to require-

Hint: Therefore a good trade-off between phase shift and accuracy has to be found.

The result of conditional plausibilization can be used to do an offset adaption of measured value to compensate individual tolerances of the sensor. The determined offset information is used to adapt the sensor signal to show values closer to the actual phys-

Hint: The conditional plausibilization can be used to compensate or just identify sensor

46 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

The zero point adaption is used to adjust the transfer function in the conversion to the

Example 1: Sensors measuring relative values (differential pressure) shall show 0 if

Example 2: The sensor value is adapted to the mechanical endstop position of an

Sensor values are monitored throughout the driving cycle and used to derive a sensor

Hint: Can be used for offset adaption, to improve sensor information or it can be used

The electrical signal is converted into physical representation by transfer function. In

In order to get information about the current dynamic of the sensed system, a gradient

The gradient of the physical signal is checked against a maximum. For certain sensors a maximum gradient should not be exceeded. In case the sensor shows a higher

Identify a "frozen" sensor information, in case the sensor signal does not change. A

47 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

permanent "frozen" sensor information could be indicated as a defect.

case of nonlinear signal, linearization will be part of transfer function as well.

Hint: The adaption of this zero point is done within the conversion block.

deviation compared to the first and last learned value.

<span id="page-46-3"></span>**3.11.5.6 Physical signal gradient calculation**

<span id="page-46-4"></span>**3.11.5.7 Physical signal gradient check**

gradient, it could be indicated as defect.

<span id="page-46-5"></span>**3.11.5.8 Stuck check diagnosis**

is calculated based on current and previous sensor information.

<span id="page-46-0"></span>**3.11.5.3 Zero point adaption**

there is equalized pressure.

<span id="page-46-1"></span>**3.11.5.4 Drift detection**

for diagnosis purpose only.

<span id="page-46-2"></span>**3.11.5.5 Conversion**

closed loop operated actuator.

physical zero point.

<span id="page-47-0"></span>**3.11.5.9 Physical signal range check**

continuous diagnosis of physical limits.

<span id="page-47-2"></span>**3.11.6.1 Basic filter**

significant phase shift to signal.

or PLL (phase locked loop).

<span id="page-47-1"></span>**3.11.6 Electrical Sensor Driver (DrvrSnsrElec)**

Comparison of physical sensor signal against minimum and maximum thresholds for

**Figure 3.24: Typical functions in layer DrvrSnsrElec**

A basic filter is needed to mitigate electric noise. The timing behavior shall not give any

Example: The definition of a significant phase shift is that it does not have any impact on the physical behaviour of the system. For signals influenced by the combustion the

Hint: Possible filter types for this use case could be FIR (finite impulse response) filter

Reason: The DevDrvrSnsr transfers electrical value to physical value. In case the sig-

48 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

phase shift should not exceed the time given by a 360deg camshaft rotation.

nal already has a phase shift, the timing within the upper layers cannot be compensated

Required for sensors with power supply from outside ECU. The seperate power supply creates a potential difference in reference voltage which needs to be compensated in

Examples: Short Circuit to Battery (SCB), Short Circuit to Ground (SCG), Open Circuit,

Sensor abstraction of sensors with typical digital interfaces (e.g. SENT, FAS) or which are connected via bus (e.g. CAN, LIN) is part of this pattern as well. Description of

• Why is the estimated value in Example "Actuator without Feedback Loop (Set-

An estimated value does not exist for every sensor. So there is no need for it to be used. In this example, the consolidated value is calculated based on the

The topic "signal qualifier" is not yet considered. At the moment (R19-11) there

• How are the names for the layers derived (e.g. DevCoorrVirt)? Can they be

49 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

The AUTOSAR abbreviations are given by strict rules [\[3\]](#page-6-2). Even the concatenation of the abbreviations is defined. The names should not be changed due to

Hint: This functionality can be realized in hardware alternatively.

It is needed to diagnose electrical faults on the sensor.

anymore.

SW.

Loose Contact.

<span id="page-48-3"></span>**3.13 FAQ**

setpoint.

changed?

<span id="page-48-0"></span>**3.11.6.2 Voltage compensation**

<span id="page-48-1"></span>**3.11.6.3 Electrical diagnosis**

<span id="page-48-2"></span>**3.12 Known Issues**

required extensions is in progress.

point Alternative)" not used?

backward compatibility reasons.

• Is there a signal quality considered in the pattern?

is no activity known for standardizing such a signal quality.

The sensor/actuator pattern is typically combined with the arbitration pattern to allow several set point requesters, several providers of consolidated values or several providers of estimated values. This is, arbitration is not done within

the sensor/actuator pattern but outside the device abstraction.

**Table 3.8: Related Patterns**

50 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-49-2"></span>**3.16 Anti-Patterns One Should be Aware of**

More information could be found in [\[11\]](#page-6-10) and [\[12\]](#page-6-11).

<span id="page-49-0"></span>**3.14 Known Uses**

<span id="page-49-1"></span>**3.15 Related Patterns**

Pattern Description

<span id="page-49-3"></span>**3.17 Further Readings**

Arbitration Pattern (see Chapter [4\)](#page-50-0)

None.

None.

<span id="page-50-0"></span>**4 Arbitration between several requesters or providers**

The number of requesters or providers, resp., has to be known at pre-compile time. The number of requesters or providers, resp., has to be known at implementation or

This pattern can be applied in the context of Sensor/Actuator Design Pattern, e.g. for modeling several setpoint requesters, several providers of consolidated values or

A new component for managing all requests from different requesters or providers, resp., is introduced. In Figure [4.1](#page-51-0) the overall pattern for requesters is shown in case sender receiver interfaces are used. In Figure [4.2](#page-52-0) the overall pattern for providers is

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different requests or providers. This is realized by different request or provide ports, one per requester or provider, resp. The port interface or at least the application data type is typically the same for all of these requesters

51 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Arbitration between several different providers or requesters.

**Classification** Design Pattern

<span id="page-50-1"></span>**4.1 Problem**

<span id="page-50-2"></span>**4.2 Applicability**

<span id="page-50-3"></span>**4.3 Solution**

generation time of the arbiter component.

several providers of estimated values.

shown in case sender receiver interfaces are used.

or providers, resp., and the resulting request or arbitrated value.

<span id="page-51-0"></span>**Figure 4.1: Pattern "Arbitration between Several Requesters"**

52 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-52-0"></span>**Figure 4.2: Pattern "Arbitration between Several Providers"**

An arbitration component is introduced to support several requesters of the same ac-

An arbitration component is introduced to support several providers of the same signal.

53 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

tion but not necessarily of the same value.

<span id="page-53-0"></span>**4.4 Examples**

<span id="page-53-1"></span>**4.4.1 Several Setpoint Requesters**

In the context of the sensor/actuator pattern (see Chapter [3\)](#page-11-0) there might be several conflicting setpoint requesters. In this case a new component for managing all requests

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different requests. This is realized by different request ports, one per requester. The port interface or at least the application data

<span id="page-53-2"></span>**Figure 4.3: Pattern "Arbitration between Several Set-point Requester"**

54 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

type is typically the same for all of these requesters and the resulting request.

from different setpoint requesters is introduced, see Figure [4.3.](#page-53-2)

In grammar [4.1](#page-54-1) it is described how the provide ports of the requesters as well as the request ports of the arbiter should be named: they all have the suffix "Reqd" for "Required". So terms like "desired", "wished" etc. should not be used to avoid that too many terms with similar meanings are used without being able to distinguish them.

**Listing 4.1: Name Pattern for Ports of Arbiter and Requesters**

Figure [4.4](#page-54-2) shows the pattern in the context of the RTE. The Device Abstraction is designed as one large composition but this is not requested by the Sensor/Actuator

<span id="page-54-2"></span>**Figure 4.4: Arbitration between Several Requesters via RTE**

In the context of the sensor/actuator pattern [\(3\)](#page-11-0) there might be several sensors providing the same physical information. This is, there are several component all providing a

A new component for managing all consolidated values from different providers is in-

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different providers. This is realized by different

55 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-54-0"></span>**4.4.2 Several Providers of Consolidated Values**

consolidated values for a specific physical signal.

troduced, see Figure [4.5.](#page-55-0)

<span id="page-54-1"></span>**grammar PArbSpReqPortNames**;

: ('keyword')\* ;

: ({**anyName**}){'Reqd'} ;

**portName**

**anyName**

pattern.

request ports, one per provider. The port interface or at least the application data type is typically the same for all of these providers and the resulting consolidated value.

<span id="page-55-0"></span>**Figure 4.5: Pattern "Arbitration between Several Providers of Consolidated Values"**

In grammar [4.2](#page-55-1) it is described how the provide ports of the providers as well as the provide port of the arbiter should be named: they all have the suffix "Consold" for "Consolidated". So terms like "modeled" etc. should not be used to avoid that too many terms with similar meanings are used without being able to distinguish them.

56 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-55-1"></span>**grammar PArbrConsoldPortNames**;

: ({**anyName**}){'Consold'} ;

**portName**

**anyName**

**Listing 4.2: Name Pattern for Ports of Arbiter and Providers of Consolidated Values**

In the context of the sensor/actuator pattern [\(3\)](#page-11-0) there might be several model for calculating an estimation value. However, in the end only one of the estimated values should be input to the sensor/actuator pattern. Therefore, a new component for managing all

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different providers. This is realized by different request ports, one per provider. The port interface or at least the application data type

57 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

is typically the same for all of these providers and the resulting estimated value.

estimated values from different providers is introduced, see Figure [4.6.](#page-57-0)

: ('keyword')\* ;

<span id="page-56-0"></span>**4.4.3 Several Providers of Estimated Values**

<span id="page-57-0"></span>**Figure 4.6: Pattern "Arbitration between Several Providers of Estimated Values"**

In grammar [4.3](#page-57-1) it is described how the provide ports of the providers as well as the provide port of the arbiter should be named: they all have the suffix "Estimd" for "Estimated". So terms like "modeled" etc. should not be used to avoid that too many terms

**Listing 4.3: Name Pattern for Ports of Arbiter and Providers of Estimated Values**

58 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

with similar meanings are used without being able to distinguish them.

<span id="page-57-1"></span>**grammar PArbEstimdPortNames**;

: ('keyword')\* ;

: ({**anyName**}){'Estimd'} ;

**portName**

**anyName**

<span id="page-58-0"></span>**4.5 Sample Code and Model**

This pattern is typically applied in the context of usage of the Sensor/Actuator Design

The sensor/actuator pattern is typically combined with the arbitration pattern to allow several set point requesters, several providers of consolidated values or several providers of estimated values. This is, arbitration is not done within

the sensor/actuator pattern but outside the device abstraction.

**Table 4.1: Related Patterns**

59 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

None.

Pattern.

<span id="page-58-1"></span>**4.6 Known Uses**

<span id="page-58-2"></span>**4.7 Related Patterns**

Sensor Actuator Pattern (see

Chapter [3\)](#page-11-0)

Pattern Description

<span id="page-59-0"></span>**5 Signal Quality States**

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

60 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

deactivation of functionality)

quality is not defined and the signal value is not initialized / calculated yet or is not calculated any more (e.g. desired

Modelled value or even defined constant value (mostly done by calibration). There is no information about the validity of the signal value, i.e. there is no additional information how "'good"' the replacement value represents the

before. There is no information about since how long the

not in scope of this document as there are several implementations possible.

Meaning

VALID Valid value Trustworthy value from main signal source

**Classification** Design Pattern

<span id="page-59-1"></span>**5.1 Problem**

<span id="page-59-2"></span>**5.2 Applicability**

signal quality states.

<span id="page-59-3"></span>**5.3 Solution**

<span id="page-59-4"></span>Signal quality State of related sig-

REPLACEMENT Replacement value

ity

Additional information to table [5.1:](#page-59-4)

value was not a valid value

nal value

with reduced valid-

• UNDEFINED level is default value of signal quality interfaces

float32 value; //datatype depending on need

signals. The datatype is variable (also refer to table [3.6\)](#page-21-3).

For easier reuse and collaboration an example implementation of a signal quality in C code is given. It is recommended to store the signal quality along with its value in a

**Listing 5.1: Signal quality implementation proposal**

This is an example for a value given in float and its corresponding quality information, since float is the preferred datatype within *Device Abstraction* pattern for sensor

61 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

RECORD (=struct) datatype. Having that RTE will guarantee data consistency.

<span id="page-60-0"></span>**5.3.1 Implementation proposal**

typedef struct {

uint8 quality; } SignalQuality\_t;

<span id="page-61-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R24-11**

<span id="page-61-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-61-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-61-4"></span>**A.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-61-6"></span>**A.2.1 Added Specification Items in R23-11**

<span id="page-61-7"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-61-8"></span>**A.2.3 Deleted Specification Items in R23-11**

none

none

none

none

none

none

<span id="page-61-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-61-5"></span>**A.2 Traceable item history of this document according to**

62 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

<span id="page-62-0"></span>**A.3 Traceable item history of this document according to**

**Table A.1: Deleted Specification Items in R22-11**

63 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

**AUTOSAR Release R22-11**

<span id="page-62-1"></span>**A.3.1 Added Specification Items in R22-11**

<span id="page-62-2"></span>**A.3.2 Changed Specification Items in R22-11**

<span id="page-62-3"></span>**A.3.3 Deleted Specification Items in R22-11**

[TR\_AIDPC\_00004] Layers of PSnsrAct [TR\_AIDPC\_00005] Naming within PSnsrAct [TR\_AIDPC\_00006] Arbitration of requesters [TR\_AIDPC\_00007] Arbitration of providers

<span id="page-62-4"></span>**A.3.4 Added Constraints in R22-11**

<span id="page-62-5"></span>**A.3.5 Changed Constraints in R22-11**

<span id="page-62-6"></span>**A.3.6 Deleted Constraints in R22-11**

[TR\_AIDPC\_00001] Access to Hardware by PSnsrAct [TR\_AIDPC\_00002] Collaboration supported by PSnsrAct

[TR\_AIDPC\_00003] Deployment/Relocation supported by PSnsrAct

**Number Heading**

none

none

none

none

none

<span id="page-63-0"></span>**B Mentioned Class Tables**

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-70-0)*

*Class* **CompositionSwComponentType**

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

<span id="page-63-3"></span>[Prototype](#page-70-1)

component [SwComponent](#page-70-1)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-63-1"></span>**Table B.1: ApplicationSwComponentType**

*Note* A CompositionSwComponentType aggregates [SwComponentPrototype](#page-70-1)s (that in turn are typed by

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-69-3)*, *[SwComponentType](#page-70-0)*

<span id="page-63-2"></span>*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-69-3)*, *[Sw](#page-70-0)*

SwComponentTypes) as well as SwConnectors for primarily connecting [SwComponentPrototype](#page-70-1)s among each others and towards the surface of the CompositionSwComponentType. By this means, a

> \* aggr The instantiated components that are part of this composition. The aggregation of

> > resolved post-build, the deselected

extract during the ECU integration.

supplier for filling the internal structure. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

not scheduled by the RTE.

**Tags:**

5

64 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Point.shortLabel

[SwComponentPrototype](#page-70-1) is subject to variability with the purpose to support the conditional existence of a [SwComponentPrototype](#page-70-1). Please be aware: if the conditional existence of [SwComponentPrototype](#page-70-1)s is

[SwComponentPrototype](#page-70-1)s are still contained in the ECUs build but the instances are inactive in that they are

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the [CompositionSwComponentType](#page-63-1) could be to deliver an empty [CompositionSwComponentType](#page-63-1) to e.g. a

atp.Splitkey=component.shortName, component.variation

directly in the scope of describing specific meta-model semantics.

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:** atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

hierarchical structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

connection among [PortPrototype](#page-68-1)s. They can have

[CompositionSwComponentType](#page-63-1). Details are refined

atp.Splitkey=connector.shortName, connector.variation

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of [CompositionSwComponentType](#page-63-1)s. In this case it would be reasonable to be able to also provide the intended mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementors mainly because

The aggregation of SwConnectors is subject to variability with the purpose to support variant data flow. The aggregation is marked as atpSplitable in order to

allow the extension of the ECU extract with AssemblySwConnectors between [ApplicationSwComponentType](#page-63-2)s and ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation

\* ref Reference to the ConstantSpecificationMapping to be applied for initValues of PPortComSpecs and

**Tags:** atp.Splitkey=constantValueMapping

for the used ApplicationDataTypes in

the RTE generator is not concerned about the [CompositionSwComponentType](#page-63-1)s.

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner [PortPrototype](#page-68-1) matches then the mapping to ImplementationDataTypes is not

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

many roles in the context of a

by subclasses.

integration.

Point.shortLabel

RPortComSpec.

PortInterfaces.

impacting compatibility. **Stereotypes:** atpSplitable

**Tags:**

5

65 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

DataTypeMappingSet \* ref Reference to the DataTypeMappingSet to be applied

**Tags:**

4

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

InstantiationRTEEvent

Props

constantValue Mapping

dataType Mapping

instantiation RTEEventProps

PhysicalDimensionMappingSet that is applicable in

4

**Table B.2: CompositionSwComponentType**

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a software-component

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-65-2"></span>**Table B.3: EcuAbstractionSwComponentType**

*Note* This metaclass represents the ability to declare hardware categories and its particular attributes.

*Base ARElement*, *ARObject*, *AtpDefinition*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

hwAttributeDef HwAttributeDef \* aggr This aggregation describes particular hardware attribute

<span id="page-65-1"></span>**Table B.4: HwCategory**

5

66 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSw ComponentType introduces the possibility to link from the software representation to its hardware

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-69-3)*, *[Sw](#page-70-0)*

[HwDescriptionEntity](#page-65-1) \* ref Reference from the EcuAbstractionComponentType to the

definition.

0..1 ref This reference identifies the

the context of the enclosing

[CompositionSwComponentType](#page-63-1). The PhysicalDimensionMappings contained in the PhysicalDimensionMappingSet shall be taken into account for the assessment of the compatibility of PhysicalDimensions in the context of creation of a PortInterfaceMapping in the scope of the

<span id="page-65-0"></span>[CompositionSwComponentType](#page-63-1).

description of the used HwElements.

*Class* **CompositionSwComponentType**

PhysicalDimension MappingSet

*Class* **EcuAbstractionSwComponentType**

*[ComponentType](#page-70-0)*

*Attribute Type Mult. Kind Note*

*PackageableElement*, *[Referrable](#page-69-3)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

*Subclasses* [HwElement,](#page-66-0) HwPin, HwPinGroup, [HwType](#page-67-1)

*Aggregated by* ARPackage.element

*Class* **HwCategory**

*Aggregated by* ARPackage.element

*Class HwDescriptionEntity* (abstract)

*Base ARObject*, *[Referrable](#page-69-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template. **Tags:** atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

**Tags:** atp.recommendedPackage=HwCategorys

*Note* This meta-class represents the ability to describe a hardware entity.

physical Dimension Mapping

hardware Element

atp.Splitkey=hwAttributeValue, hwAttributeValue.variation

4

hwCategory [HwCategory](#page-65-2) \* ref One of the associations representing one particular

hwType [HwType](#page-67-1) 0..1 ref This association is used to assign an optional HwType

<span id="page-66-0"></span>**Table B.5: HwDescriptionEntity**

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of

*Base ARElement*, *ARObject*, *CollectableElement*, *[HwDescriptionEntity](#page-65-1)*, *Identifiable*, *MultilanguageReferrable*,

hwPinGroup HwPinGroup \* aggr This aggregation is used to describe the connection

5

67 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

possible categories and attributes are defined in HwCategory.

**Tags:** atp.recommendedPackage=HwElements

hardware are distinguished by the category. This category determines the applicable attributes. The

HwElementConnector \* aggr This represents one particular connection between two

**Tags:**

**Tags:**

hardware elements.

xml.sequenceOffset=110

**Stereotypes:** atpSplitable; atpVariation

Connection.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

element has no pins but only pingroups. **Stereotypes:** atpSplitable; atpVariation

Group.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

xml.sequenceOffset=90

atp.Splitkey=hwPinGroup.shortName, hwPin

atp.Splitkey=hwElementConnection, hwElement

facilities of a hardware element. Note that hardware

HwAttributeValue \* aggr This aggregation represents a particular hardware

**Tags:**

attribute value.

Point.shortLabel

hwType reference.

xml.sequenceOffset=50

category of the hardware entity. **Tags:** xml.sequenceOffset=30

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

which contains the common attribute values for all occurences of this HwDescriptionEntity. Note that Hw Types can not be redefined and therefore shall not have a

*Class HwDescriptionEntity* (abstract)

hwAttribute Value

*Class* **HwElement**

*Aggregated by* ARPackage.element

hwElement Connection

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*PackageableElement*, *[Referrable](#page-69-3)*

*Attribute Type Mult. Kind Note*

elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is not supported (at

**Stereotypes:** atpSplitable; atpVariation

Element.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

atp.Splitkey=nestedElement.hwElement, nested

value shall be defined when deriving objects from the

define the value of the identifier if the identifier in question

For more details refer to TPS\_StandardizationTemplate.

4

**Table B.6: HwElement**

*Note* This represents the ability to describe Hardware types on an abstract level. The particular types of

*Base ARElement*, *ARObject*, *CollectableElement*, *[HwDescriptionEntity](#page-65-1)*, *Identifiable*, *MultilanguageReferrable*,

**Table B.7: HwType**

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical

blueprintValue String 0..1 attr This represents a description that documents how the

namePattern String 0..1 attr This attribute represents a pattern which shall be used to

**Table B.8: Identifier**

68 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

is part of a blueprint.

**Tags:** xml.attribute=true

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

**Tags:** atp.recommendedPackage=HwTypes

*PackageableElement*, *[Referrable](#page-69-3)*

*Attribute Type Mult. Kind Note* – – – – –

> xml.xsd.customType=IDENTIFIER xml.xsd.maxLength=128

*Attribute Type Mult. Kind Note*

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*

possible categories and attributes are defined in HwCategory.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

This datatype represents a string, that can be used as a c-Identifier. It shall start with a letter, may consist of letters, digits and underscores.

<span id="page-67-0"></span>programming languages define for their Identifiers.

any hierarchy level).

xml.sequenceOffset=70

**Tags:**

<span id="page-67-1"></span>hardware are distinguished by the category. This category determines the applicable attributes. The

nestedElement [HwElement](#page-66-0) \* ref This association is used to establish hierarchies of hw

*Class* **HwElement**

*Class* **HwType**

*Aggregated by* ARPackage.element

**Tags:**

xml.xsd.type=string

*Primitive* **Identifier**

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

may consist of digits only.

PREPOSITION

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Class* **Keyword**

*Aggregated by* KeywordSet.keyword

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-69-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-70-0)*[.port](#page-70-2) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

<span id="page-68-0"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

classification NameToken \* attr This attribute allows to attach classification to the

<span id="page-68-1"></span>**Table B.9: Keyword**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-69-3)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

**Table B.10: PortPrototype**

69 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

*Class* **PortPrototypeBlueprint**

<span id="page-69-1"></span>ProtoypeBlueprint

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class* **SensorActuatorSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

Interfaces.

initValue PortPrototypeBlueprint InitValue

*Class Referrable* (abstract)

*Base ARObject*

providedCom Spec

requiredCom Spec

shortName Fragment

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-69-3)*

interface PortInterface 1 ref This is the interface for which the blueprint is defined. It

<span id="page-69-3"></span>**Table B.11: PortPrototypeBlueprint**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

**Tags:** atp.recommendedPackage=PortPrototypeBlueprints

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

PPortComSpec \* aggr Provided communication attributes per interface element

interface element.

RPortComSpec \* aggr Required communication attributes, one for each

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *[HwDescriptionEntity](#page-65-1)*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-69-2"></span>**Table B.12: Referrable**

*Note* The SensorActuatorSwComponentType introduces the possibility to link from the software representation of a sensor/actuator to its hardware description provided by the ECU Resource Template.

5

70 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-69-0"></span>shortName [Identifier](#page-67-0) 1 attr This specifies an identifying shortName for the object. It

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

may be a blueprint itself or a standardized PortInterface

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

Type to the description of the actual hardware.

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Type can communicate.

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

4

sensorActuator [HwDescriptionEntity](#page-65-1) 0..1 ref Reference from the Sensor Actuator Software Component

<span id="page-70-1"></span>**Table B.13: SensorActuatorSwComponentType**

<span id="page-70-0"></span>**Table B.14: SwComponentPrototype**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-69-3) Subclasses AtomicSwComponentType*, [CompositionSwComponentType,](#page-63-1) ParameterSwComponentType

<span id="page-70-2"></span>port [PortPrototype](#page-68-1) \* aggr The PortPrototypes through which this SwComponent

5

71 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

*Type*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-69-3)*, *[Sw](#page-70-0)*

**Stereotypes:** isOfType

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

*Class* **SensorActuatorSwComponentType**

*[ComponentType](#page-70-0)*

*Attribute Type Mult. Kind Note*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-63-1)[component](#page-63-3)

type [SwComponentType](#page-70-0) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-69-3)*

*Aggregated by* ARPackage.element

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Aggregated by* ARPackage.element

consistency Needs

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

atp.Splitkey=portGroup.shortName, portGroup.variation

4

**Tags:**

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

**Table B.15: SwComponentType**

72 of 72 Document ID 672: AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

Point.shortLabel

ComponentType.

portGroup PortGroup \* aggr A port group being part of this component.

*Class SwComponentType* (abstract)

Constraints

SwComponent Documentation

SwComponentMapping

swcMapping Constraint

swComponent Documentation