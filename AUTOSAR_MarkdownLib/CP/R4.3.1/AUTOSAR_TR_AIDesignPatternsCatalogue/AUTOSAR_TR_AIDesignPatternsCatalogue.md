• generalization of arbitration pattern, three examples: several setpoint requesters, several providers of estimated values, several providers

• reconsideration of signal definitions and tailored pattern for smart actuators and actuators with no

• First Release of document. Patterns

**–** Sensor and Actuator Pattern **–** Arbitration of Several Set-point

Requester Pattern • Previously published as part of

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

EXP\_AIPowertrain

of consolidated values

• specification items added

• minor changes

feedback loop

• minor changes

covered:

— AUTOSAR CONFIDENTIAL —

**Document Title** Design Patterns Catalogue

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Classification** Auxiliary

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 672

**Document Status** Final

**Part of Standard Release** 4.3.0

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This specification and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it

The material contained in this specification is protected by copyright and other types of Intellectual Property Rights. The commercial exploitation of the material contained in

This specification may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the specification may be utilized or reproduced, in any form or by any means, without

The AUTOSAR specifications have been developed for automotive applications only.

AUTOSAR specifications may contain exemplary items (exemplary reference models, "use cases", and/or references to exemplary technical solutions, devices, processes or

Any such exemplary items are contained in the specifications for illustration purposes only, and they themselves are not part of the AUTOSAR Standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR conformance of products actually implementing such exemplary items, imply that intellectual property rights covering such exemplary items are licensed under the same rules as applicable

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

They have neither been developed, nor tested for non-automotive applications.

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this specification requires a license to such Intellectual Property Rights.

shall not be liable for any use of the specification.

permission in writing from the publisher.

**Disclaimer**

**Advice for users**

to the AUTOSAR Standard.

software).

**Table of Contents**

3 of 53

[1 Introduction](#page-5-0) 6

[2 About Patterns](#page-8-0) 9

[3 Sensor and Actuator Pattern](#page-10-0) 11

[4 Arbitration between several requesters or providers](#page-31-0) 32

[A Change History](#page-40-0) 41

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

[A.1 Change History AUTOSAR R4.3.0](#page-40-1) . . . . . . . . . . . . . . . . . . . . 41 [A.1.1 Added Constraints in R4.3.0](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [A.1.2 Changed Constraints in R4.3.0](#page-40-3) . . . . . . . . . . . . . . . . . 41

[4.1 Problem](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.2 Applicability](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.3 Solution](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.4 Examples](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [4.4.1 Several Setpoint Requesters](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [4.4.2 Several Providers of Consolidated Values](#page-35-0) . . . . . . . . . . . 36 [4.4.3 Several Providers of Estimated Values](#page-37-0) . . . . . . . . . . . . . 38 [4.5 Sample Code and Model](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [4.6 Known Uses](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [4.7 Related Patterns](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[1.1 Document conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Requirements Tracing](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Types of Pattern](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Describing Patterns](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Problem](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Also Known As](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Applicability](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.4 Solution](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.5 Naming](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.6 Example](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.6.1 Throttle Valve](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.6.2 Turbo Charger](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.6.3 Turbo Charger with Stages and Banks](#page-22-0) . . . . . . . . . . . . . 23 [3.6.4 Actuator without Feedback Loop](#page-23-0) . . . . . . . . . . . . . . . . 24 [3.6.5 Standard Sensor](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.6.6 Standard Sensor for Environment Temperature](#page-25-0) . . . . . . . . 26 [3.6.7 Distributing Device Abstraction](#page-26-0) . . . . . . . . . . . . . . . . . 27 [3.7 Sample Code and Model](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.8 Known Uses](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.9 Related Patterns](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.10 Anti-Patterns One Should be Aware of](#page-30-2) . . . . . . . . . . . . . . . . . . 31 [3.11 Further Readings](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[A.1.3 Deleted Constraints in R4.3.0](#page-40-4) . . . . . . . . . . . . . . . . . . 41 [A.1.4 Added Specification Items in R4.3.0](#page-40-5) . . . . . . . . . . . . . . 41 [A.1.5 Changed Specification Items in R4.3.0](#page-40-6) . . . . . . . . . . . . 41 [A.1.6 Deleted Specification Items in R4.3.0](#page-40-7) . . . . . . . . . . . . . 41 [A.2 Change History AUTOSAR R4.2.2](#page-40-8) . . . . . . . . . . . . . . . . . . . . 41 [A.2.1 Added Constraints in R4.2.2](#page-40-9) . . . . . . . . . . . . . . . . . . 41 [A.2.2 Changed Constraints in R4.2.2](#page-41-0) . . . . . . . . . . . . . . . . . 42 [A.2.3 Deleted Constraints in R4.2.2](#page-41-1) . . . . . . . . . . . . . . . . . . 42 [A.2.4 Added Specification Items in R4.2.2](#page-41-2) . . . . . . . . . . . . . . 42 [A.2.5 Changed Specification Items in R4.2.2](#page-41-3) . . . . . . . . . . . . 42 [A.2.6 Deleted Specification Items in R4.2.2](#page-41-4) . . . . . . . . . . . . . 42 [A.3 Change History AUTOSAR R4.2.1](#page-41-5) . . . . . . . . . . . . . . . . . . . . 42 [A.3.1 Added Constraints in R4.2.1](#page-41-6) . . . . . . . . . . . . . . . . . . 42 [A.3.2 Added Specification Items in R4.2.1](#page-41-7) . . . . . . . . . . . . . . 42

[B Mentioned Class Tables](#page-42-0) 43

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**References**

<span id="page-4-1"></span><span id="page-4-0"></span>[1] ANTLR parser generator V3

<span id="page-4-2"></span>[3] SW-C and System Modeling Guide

AUTOSAR\_MOD\_AISpecification

AUTOSAR\_TR\_SWCModelingGuide

<span id="page-4-3"></span>[4] XML Specification of Application Interfaces

[http://en.wikipedia.org/wiki/Architectural\\_pattern](http://en.wikipedia.org/wiki/Architectural_pattern)

[http://en.wikipedia.org/wiki/Design\\_Pattern](http://en.wikipedia.org/wiki/Design_Pattern)

<http://c2.com/cgi/wiki?DesignPatternTemplate>

<http://www.sei.cmu.edu/reports/09tr010.pdf>

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<http://en.wikipedia.org/wiki/Anti-pattern>

<span id="page-4-9"></span>[10] Software Design Pattern Template

<span id="page-4-11"></span>[12] Software Component Template

<span id="page-4-12"></span>[13] Layered Software Architecture

[http://en.wikipedia.org/wiki/Software\\_design\\_pattern](http://en.wikipedia.org/wiki/Software_design_pattern)

AUTOSAR\_TPS\_StandardizationTemplate

[2] Standardization Template

<span id="page-4-4"></span>[5] Main Requirements

<span id="page-4-5"></span>[6] Architectural Pattern

<span id="page-4-7"></span>[8] Design Pattern

<span id="page-4-8"></span>[9] Anti Pattern

5 of 53

AUTOSAR\_RS\_Main

<span id="page-4-6"></span>[7] Software Design Pattern

<span id="page-4-10"></span>[11] Secure Design Patterns

<span id="page-5-0"></span>**1 Introduction**

gering.

document:

[fier](#page-48-0)

<span id="page-5-1"></span>**1.1 Document conventions**

part of a shortName.

plied blueprint

[nentType](#page-51-0).

6 of 53

[SwComponentPrototype](#page-51-1).

short name [TPS\_STDT\_00004].

used in names are those standardized in [\[4\]](#page-4-3).

Technical terms (Class Names) are typeset in mono spaced font, e.g. FrameTrig-

When defining name patterns the syntax defined according to ANTLR is used [\[1\]](#page-4-0). The grammar for name patterns as defined in [\[2\]](#page-4-1), [TPS\_STDT\_00055], is used. In the following we just list the most important placeholders that are used throughout the

**anyName** This represents a string which is valid shortName according to [Identi-](#page-48-0)

**anyNamePart** This represents a string (([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?) which is valid

**blueprintName** This represents the shortName / shortLabel / symbol of the ap-

**componentName** This represents the shortName of the BSW module resp.

**componentTypeName** This represents the shortName of the dedicated [SwCompo-](#page-51-0)

**componentPrototypeName** This represents the shortName of the dedicated

**keyword** This represents the [abbrName](#page-49-0) of a keyword acting as a name part of the

For a complete description see [\[2\]](#page-4-1), [TPS\_STDT\_00055]. Additionally we assume that the naming rules as defined in [\[3\]](#page-4-2) are fulfilled. If applicable and available the keywords

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

ject. "Related" mainly could be both, aggregating or referencing.

**index** This represents a numerical index applicable for example to arrays.

Additionally we extend the grammar using the following place holders:

**anyLongName** This represents a string which is a valid longName.

ASW SwComponentType / ASW component prototype related to the derived ob-

The placeholder componentName in particular supports multiple derivation of a [PortPrototypeBlueprint](#page-50-0) in the context of different software component

shortName pattern to avoid invalid shortNames.

types resp. modules [TPS\_STDT\_00036].

Hint: The place holder "anyNamePart" shall not be used at the beginning of a

Additionally we assume that [TR\_SWNR\_0064] is fulfilled. This means that the long name starts with a capital letter and that all words except articles (e.g. "a", "the"), prepositions (e.g. "at", "by", "to") and conjunctions (e.g. "and", "or") start

**anyLongNamePart** This represents a string which is a valid part of a longName.

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

with a capital letter as well.

> [\[TR\\_AIDPC\\_00006\]](#page-33-0) [\[TR\\_AIDPC\\_00007\]](#page-33-1)

> [\[TR\\_AIDPC\\_00001\]](#page-10-4) [\[TR\\_AIDPC\\_00002\]](#page-10-5)

> [\[TR\\_AIDPC\\_00001\]](#page-10-4) [\[TR\\_AIDPC\\_00002\]](#page-10-5)

> [\[TR\\_AIDPC\\_00001\]](#page-10-4) [\[TR\\_AIDPC\\_00002\]](#page-10-5) [\[TR\\_AIDPC\\_00003\]](#page-11-1)

> [\[TR\\_AIDPC\\_00001\]](#page-10-4) [\[TR\\_AIDPC\\_00002\]](#page-10-5)

> [\[TR\\_AIDPC\\_00001\]](#page-10-4) [\[TR\\_AIDPC\\_00002\]](#page-10-5) [\[TR\\_AIDPC\\_00003\]](#page-11-1) [\[TR\\_AIDPC\\_00004\]](#page-12-0)

> [\[TR\\_AIDPC\\_00003\]](#page-11-1)

<span id="page-7-0"></span>**1.2 Requirements Tracing**

Requirements against this document are stated in the requirements document [\[5\]](#page-4-4).

tion about individual specification items that fulfill a given requirement.

<span id="page-7-8"></span>**[RS\_MAIN\_00060]** AUTOSAR shall provide a standardized software

<span id="page-7-1"></span>**[RS\_MAIN\_00080]** AUTOSAR shall provide means to describe a

<span id="page-7-2"></span>**[RS\_MAIN\_00130]** AUTOSAR shall provide an abstraction from

<span id="page-7-3"></span>**[RS\_MAIN\_00140]** AUTOSAR shall provide network independent

<span id="page-7-4"></span>**[RS\_MAIN\_00150]** AUTOSAR shall support the deployment and

<span id="page-7-5"></span>**[RS\_MAIN\_00400]** AUTOSAR shall provide a layered software

<span id="page-7-6"></span>**[RS\_MAIN\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

hardware

architecture

8 of 53

**Requirement Description Satisfied by**

component model for Application Software

communication mechanisms for applications

reallocation of AUTOSAR Application Software

commonly used by Application Software to support

<span id="page-7-7"></span>**[RS\_MAIN\_00500]** AUTOSAR shall provide naming conventions [\[TR\\_AIDPC\\_00005\]](#page-15-1)

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

interface for communication between Applications

The following table references the requirements specified in [\[5\]](#page-4-4) and provides informa-

<span id="page-8-0"></span>**2 About Patterns**

<span id="page-8-1"></span>**2.1 Types of Pattern**

[\[8\]](#page-4-7).

[\[2\]](#page-4-1).

9 of 53

<span id="page-8-2"></span>**2.2 Describing Patterns**

{pattern name} ({pattern identification})

This document gives an overview of the patterns defined in AUTOSAR for ease the usage of AUTOSAR architecture, AUTOSAR application interfaces and the AUTOSAR

**Architectural Pattern** An architectural pattern is a standard design in the field of soft-

**Design Pattern** In software engineering, a design pattern is a general reusable solu-

**Solution Pattern** A solution pattern describes a generic solution for a specific problem

**Design Patterns** A design pattern in architecture and computer science is a formal

**Anti-Patterns** In software engineering, an anti-pattern (or anti-pattern) is a pattern

The description of the patterns in this document follow a predefined structure. This structure was created based on the contents of the documents [\[7\]](#page-4-6), [\[10\]](#page-4-9), [\[11\]](#page-4-10), [\[1\]](#page-4-0), and

A pattern is described in a separate section and the header of the particular pattern contains the name of the pattern and the pattern identification (standardized name):

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

monly used but is ineffective and/or counterproductive in practice [\[9\]](#page-4-8).

way of documenting a solution to a design problem in a particular field of expertise

used in social or business operations or software engineering that may be com-

ware architecture. The concept of an architectural pattern has a broader scope than the concept of design pattern. The architectural patterns address various issues in software engineering, such as computer hardware performance limita-

tion to a commonly occurring problem within a given context in software design. A design pattern is not a finished design that can be transformed directly into source or machine code. It is a description or template for how to solve a problem that can be used in many different situations. Patterns are formalized best practices that the programmer must implement themselves in the application [\[7\]](#page-4-6).

meta-model. The focus is on application software (ASW).

The following categories/classifications of patterns are distinguished:

tions, high availability and minimization of a business risk [\[6\]](#page-4-5).

like for example error handling or job scheduling [\[6\]](#page-4-5).

An orthogonal classification of patterns is the following:

Indications: something you notice, hinting that this pattern may be applicable Contraindications: something that would indicate that this pattern would not be ap-

Also think about *Overdose Effect*: what undesirable thing happens if you keep applying the suggested action over and

Also think about *Side Effects*: new problems that you might expect to crop up upon applying the solution, or new issues that

Name pattern follow syntax defined according to ANTLR like it was decided to use in [\[2\]](#page-4-1), e.g. in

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

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

At the very beginning of the section describing a specific pattern the classification is

design pattern and its general rationale and purpose.

characteristics a system must have for the pattern to be useful in the design or implementation of the

scription of the pattern. This provides a detailed specification of the structural aspects of the pattern, using appro-

that are usable or should be used in the context of the pat-

example of how to implement

pattern, taken from existing

some relationship with the pattern; discussion of the differences between the pattern

**Table 2.1: Pattern Description Template**

— AUTOSAR CONFIDENTIAL —

None

None

plicable

The type of the pattern is one of the categories described in section [2.1.](#page-8-1)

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

10 of 53

**Classification** {type of pattern} Pattern

<span id="page-10-0"></span>**3 Sensor and Actuator Pattern**

The Sensor/Actuator Design Pattern describes how to handle sensors or actuators that are connected to an ECU in the context of an overall architecture. The Sensor/Actuator

• Independence of application software from concrete sensors and actuators con-

• Different code sharing cooperation models (software sharing), thus supporting

The *Device Abstraction* is located above the RTE. It is a set of software components that abstracts from the sensors and actuators connected to a specific ECU. It uses sensor actuator software components, the only components above RTE that are allowed to access the ECU abstraction interface. c*[\(RS\\_MAIN\\_00080,](#page-7-1) [RS\\_MAIN\\_00130,](#page-7-2)*

In case direct access to the Micro controller is required because specific interrupts and/or complex Micro controller peripherals to fulfill the special functional and timing requirements of the sensor evaluation or actuator control have to be implemented this pattern cannot be applied. Instead a complex driver implementation shall be used.

<span id="page-10-5"></span>**[TR\_AIDPC\_00002] Collaboration supported by PSnsrAct** d The Sensor/Actuator Design Pattern supports software sharing (=collaboration between various partners) on different levels: Development partner one might deliver the sensors together with the basic electrical driver software (DrvrSnsrElec), development partner two might deliver the sensor device driver software (DevDrvrSnsr) and the third partner might develop the substitute models together with the virtual device drivers (DevSnsrVirt). There might be

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

• Reusable code between different sensors and actuators.

• Deployment of functionality to different ECUs.

This pattern is also known as *Device Abstraction*.

<span id="page-10-4"></span>**[TR\_AIDPC\_00001] Access to Hardware by PSnsrAct** d

*[RS\\_MAIN\\_00140,](#page-7-3) [RS\\_MAIN\\_00150,](#page-7-4) [RS\\_MAIN\\_00400\)](#page-7-5)*

**Classification** Design Pattern

Design Pattern focuses on aspects of:

nected to a specific ECU.

different business models.

<span id="page-10-2"></span>**3.2 Also Known As**

<span id="page-10-3"></span>**3.3 Applicability**

11 of 53

<span id="page-10-1"></span>**3.1 Problem**

different suppliers for the same Sensor/Actuator or there might be sensors/actuators from different vendors used within one and the same system. c*[\(RS\\_MAIN\\_00080,](#page-7-1)*

In case software sharing shall not be supported it is also possible to just implement the interfaces of the composition of a single sensor or actuator but not following the

**[TR\_AIDPC\_00003] Deployment/Relocation supported by PSnsrAct** d The Sensor/Actuator-Pattern also supports different deployment scenarios to ECUs. One ECU might provide the measured value of a sensor whereas another ECU is implementing the model that calculates the estimated value that may substitute the mea-

Note: In general a pattern is not applied without any changes but with extension by

In Figure [3.1](#page-12-1) that was taken from [\[12\]](#page-4-11) an example of the signal flow for a lamp (actuator) and a velocity sensor is shown. This signal flow pattern is refined by this sensor/actu-

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

• The composition pattern (splitting of component if they are getting too large and

sured sensor value. c*[\(RS\\_MAIN\\_00140,](#page-7-3) [RS\\_MAIN\\_00400,](#page-7-5) [RS\\_MAIN\\_00410\)](#page-7-6)*

are not maintainable any longer) is combined with this pattern.

combining several patterns to one solution. For example:

• The diagnosis pattern is combined with this pattern.

*[RS\\_MAIN\\_00130,](#page-7-2) [RS\\_MAIN\\_00140,](#page-7-3) [RS\\_MAIN\\_00150,](#page-7-4) [RS\\_MAIN\\_00400\)](#page-7-5)*

<span id="page-11-1"></span>internal three-level-architecture.

<span id="page-11-0"></span>**3.4 Solution**

ator pattern.

<span id="page-12-1"></span>**Figure 3.1: Sensor Actuator Signal Flow [\[12\]](#page-4-11)**

<span id="page-12-0"></span>**[TR\_AIDPC\_00004] Layers of PSnsrAct** d The solution is proposing a three-level

In Figure [3.2](#page-13-0) the overall structure of the pattern is shown. Recursive elements are optional. Closed loop controlled actuator and position feedback is included. The naming

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

layering within a composition representing a sensor or actuator:

• electrical device driver layer,

• virtual device driver layer.

c*[\(RS\\_MAIN\\_00400\)](#page-7-5)*

13 of 53

• sensor/actuator device driver layer,

is simplified and will be explained in more detail later.

<span id="page-13-0"></span>**Figure 3.2: Sensor Actuator Pattern for Closed Loop**

The application software can rely on the existence of the consolidated value. The

The calculation of the consolidated value via the setpoint or estimated value is used in case of actuators without feedback loop. In Figure [3.8](#page-24-1) an example of an actuator without feedback loop calculating the consolidated value from the setpoint value is shown. Besides actuators with open loop control there are also smart actuators that can directly deal with the setpoint value itself. In this case the device driver actuator SW-C and the electrical driver actuator SW-C are only routing the setpoint value since

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

consolidated value can be calculated from the

• measured and/or raw value.

• estimated value,

• setpoint value,

the controlling of the actuator and thus the calculating of the output value etc. is realized within the smart actuator itself. However, the two layers, electrical device layer and

The pattern can be tailored for a standard sensor. In this case the consolidated value is provided (Consold) and the estimated value (Estimd) is requested, see Figure [3.9.](#page-25-1)

The signal flow is shown in Figure [3.3:](#page-14-0) The electrical raw value is requested from the ECU Abstraction. After basic filtering the signal is converted to a physical value representing the measured value. If the measured value is not suitable for the application the estimated value might be chosen to be the consolidated value, i.e. the value that can be used by the rest of the application software. Some applications request to explicitly know about the physical raw value. This is why this signal is also made available.

<span id="page-14-0"></span>**Figure 3.3: Signal Flow within Sensor and Actuator Pattern**

Please be aware: [SensorActuatorSwComponentType](#page-50-1)s are the only components that are allowed to access ECU Abstraction Software, namely [EcuAbstraction-](#page-44-0)[SwComponentType](#page-44-0). This is shown in Figure [3.4](#page-15-2) taken from [\[13\]](#page-4-12). Access is denoted

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

by "IO".

15 of 53

device driver layer, are additionally needed because of diagnosis etc.

<span id="page-15-2"></span>**Figure 3.4: Access to ECU Abstraction**

<span id="page-15-1"></span>**[TR\_AIDPC\_00005] Naming within PSnsrAct** d In the following the semantic port

The overall name pattern for port short names is described in grammar [3.1.](#page-15-3) In the following these port (prototype blueprint) names are also referred to as signal names. In Table [3.1](#page-16-0) additionally the pattern for the corresponding long names is given. c

**Listing 3.1: Name Pattern for Ports in Device Abstraction**

: ( **ElecRaw** | **ElecBascFild** | **Raw** | **Measd** | **Consold** | **Estimd** | **Outp** |

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

prototype (blueprint) definition together with the name patterns are described.

<span id="page-15-0"></span>**3.5 Naming**

<span id="page-15-3"></span>*[\(RS\\_MAIN\\_00500\)](#page-7-7)*

**sensorActuatorSignal**

**sensorActuatorSignalType**

**Sp** | **Reqd** ) ;

**portName**

16 of 53

**grammar PSnsrActrPortNames**;

: {'sensorActuatorSignal'} ;

: {**anyName**}{'sensorActuatorSignalType'} ;

Electrical raw sensor value as provided by the ECU Abstraction. Typically this value is unfiltered. However, there are for example smart components doing some filtering themselves. Electrical signals can only be represented in

Basic filtered electrical raw sensor value (e.g. maximum allowed phase shift is one scheduling raster or maximum 360 degree crankshaft rotation if exhaust gas pulsation dependent). Electrical representation of a technical signal [\[12\]](#page-4-11). Electrical signals can only be rep-

ple conversion of basic filtered electrical

Final filtered and offset corrected physical sensor value. Physical sensor value/standard sensor value. The physical sensor value is the linearized/filtered physical raw/base sensor value including offset. At this step a (significant) phase-shift could be possible.

sured value (Measd) or a modeled value (Estimd). Final filtered and offset corrected consolidated actuator value/physical sensor value. Virtual physical sensor value/fused sensor value that comes as close as possible to the technical signal. In case of inability to provide a physical sensor value (e.g. failure, implausibility or other reasons) a substitute value/default value or a frozen value is

Final filtered and offset corrected physical sensor value replacement model value for physical sensor value/standard sensor value.

resented in voltage, current and time.

(ElecBascFild) to physical value.

Raw Value Physical raw/base sensor value. Sim-

AUTOSAR Definition

voltage, current and time [\[12\]](#page-4-11).

**anyName**

empty.

: ('keyword')\* ;

<span id="page-16-0"></span>Generic Signal Name Long Name Pattern

ElecRaw Electrical Raw

ElecBascFild Electrical Basic Fil-

Raw Raw Value of {any-

Measd {anyLongName}

Estimd {anyLongName}

17 of 53

(EN)

of Concrete Sensor/Actuator Signal

Value of {anyLong-

tered Value of {any-LongNamePart}

LongNamePart}

(Measured)

(Estimated)

NamePart}

In case of a generic long name {anyLongNamePart} or {anyLongName}, resp., is

Generic Long Name of Signal

Electrical Raw Value

Electrical Basic Filtered Value

Measured Value

Consold {anyLongName} Value Consolidated physical value, either a mea-

Estimated Value

— AUTOSAR CONFIDENTIAL —

provided.

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

(EN)

Final controller output (closed loop or open loop). It includes the necessary control actions to reach the requested setpoint in the

For example for realizing the requested actuator position a precontrol impulse to overcome the static friction is needed. In case of a smart actuator the output value might add a dedicated initialization duty cycle to wakeup

Final actuator setpoint. Typically expressed

Final requested physical setpoint. Typically expressed as percentage but could also be

Typically expressed as percentage.

given system conditions.

the actuator.

as percentage.

expressed e.g. as factor.

at Second Bank

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

Outp Output of {any-

Sp Setpoint {anyLong-

Reqd Requested Set-

**grammar PSnsrActrAtomicSwcShortName**;

**sensorActuatorComponentPrototypeName** : **sensorActuatorComponentName** ;

: **sensorActuatorComponentName** ;

**sensorActuatorComponentTypeName**

**sensorActuatorComponentName**

are given in Table [3.2.](#page-17-0)

scribed.

18 of 53

NamePart}

NamePart}

point {anyLong-

<span id="page-17-0"></span>Short Name Class Long Name (EN)

Consold [PortPrototype](#page-49-1) Consolidated Value

TrboChrgr [PortPrototype](#page-49-1) Value of Turbo Charger

LongNamePart}

Output Value

Setpoint Value

Requested Setpoint

**Table 3.1: Signal Names and Semantics**

Some examples of short and long names for sensor/actuator signals or ports, resp.,

TrboChrgrReqd [PortPrototype](#page-49-1) Requested Setpoint for Turbo Charger

TrboChrgrStg3AtBnk2 [FlatInstanceDescriptor](#page-45-0) Value of Turbo Charger at Third Stage

**Table 3.2: Port Names Examples**

In grammar [3.2](#page-17-1) the pattern for component types and component prototypes for the atomic components within a composition representing a sensor or an actuator is de-

In some cases there might be parts of the implementation that can be reused for different sensors/actuators. Therefore the name pattern for the component type name is more generic and does not necessarily contain the Sensor/Actuator name. In other cases the Sensor/Actuator names are not sufficient to make the component type names unique so an additional identifier can be added to the component type name.

<span id="page-17-1"></span>**Listing 3.2: Name Pattern for Atomic Software Component Types in Device Abstraction**

— AUTOSAR CONFIDENTIAL —

: (**Drv**{**Device**}**Elec** | **DevDrv**{**Device**} | **Dev**{**Device**}**Virt** | **DevCoorrVirt**)(

In grammar [3.3](#page-18-0) the pattern is more refined but still conforming to grammar [3.2](#page-17-1) because "For" is a standardized keyword. Note: the refined grammar is following [TR\_SWNR\_0034] that requests that field blocks are concatenated by adding an ap-

<span id="page-18-0"></span>**Listing 3.3: Refined Name Pattern for Atomic Software Component Types in Device Ab-**

: (**Drv**{**deviceType**}**Elec** | **DevDrv**{**deviceType**} | **Dev**{**deviceType**}**Virt** |

: ( **For**{**sensor**}('anyNamePart') | **For**{**actuator**}('anyNamePart') ) ;

In grammar [3.4](#page-18-1) the pattern for the corresponding English long names of the compo-

<span id="page-18-1"></span>**Listing 3.4: Pattern for English Long Names Atomic Software Component Types in De-**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

'anyNamePart') ;

: ( **Snsr** | **Actr** ) ;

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

**grammar PSnsrActrAtomicSwcLongName**;

**sensorActuatorComponentLongName**

: ('keyword')\* ;

propriate preposition.

**Device**

**anyNamePart**

**straction**

**deviceType**

**device**

**sensor**

**actuator**

**anyName**

**anyNamePart**

nents is described.

**vice Abstraction**

TLE8209: Electrical Sensor Driver

Virtual Device Driver for Any Tempera-

Turbo Charger: ACME T064

Driver

Bank

ture Sensor

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

: **sensorActuatorComponentName** ;

: ('anyLongName') ( **Electrical Sensor Driver** | **Sensor Device Driver** | **Virtual Device Drive** | **Electrical Actuator Driver** | **Actuator Device**

In Table [3.3](#page-19-0) the generic sensor and actuator component short and long names are

**Table 3.3: Sensor and Actuator Component Name Patterns**

DrvrActrElecForTrboChrgr [SwComponentPrototype](#page-51-1) Turbo Charger: Electrical Sensor

DevSnsrVirtForTrboChrgr [SwComponentPrototype](#page-51-1) Turbo Charger: Virtual Device Driver

TrboChrgrStg3AtBnk2 [SwComponentPrototype](#page-51-1) Turbo Charger at Third Stage at First

**Table 3.4: Examples for Sensor and Actuator Names**

In grammar [3.5](#page-19-1) a pattern is described how to refine 'anyNamePart' as defined in grammar [3.3](#page-18-0) in case of a system with several banks and stages. In Table [3.5](#page-20-2) corresponding

<span id="page-19-1"></span>**Listing 3.5: Name Pattern for Signals in Device Abstraction in Case of a System with**

— AUTOSAR CONFIDENTIAL —

Generic Short Name Pattern Generic Long Name (EN) DrvrSnsrElec Electrical Sensor Driver DevDrvrSnsr Sensor Device Driver DevSnsrVirt Virtual Device Driver DrvrActrElec Electrical Actuator Driver DevDrvrActr Actuator Device Driver DevCoorrVirt Virtual Device Coordinator

Short Name Class Long Name (EN)

DrvrActrElecForTle8209 [SensorActuatorSwCompo-](#page-50-1)

DevSnsrVirtForAnyTSnsr [ApplicationSwComponent-](#page-42-1)[Type](#page-42-1)

TrboChrgrAcmeT064 [CompositionSwComponent-](#page-42-2)[Type](#page-42-2)

name examples are shown using this grammar part.

: (**Stg**{'indexStg'}(**AtBnk**{'indexBnk'}) ;

**grammar PSnsrActrStgBnkShortNames**;

[nentType](#page-50-1)

**Driver** | **Virtual Device Coordinator**) ('anyLongNamePart') ;

**sensorActuatorComponentLongName**

: ('keyword')\* ;

: ('keyword')\* ;

**anyLongName**

**anyLongNamePart**

<span id="page-19-0"></span>shown as pairs.

**Several Banks**

**stageBank**

**indexStg**

: ( 1**st** | 2**nd** | 3**rd** ) ;

: ( 1**st** | 2**nd** | 3**rd** ) ;

<span id="page-20-2"></span>Short Name Class Long Name (EN)

Figure [3.5](#page-21-1) shows an example device abstraction for a throttle valve.

TrboChrgrStg3rdAtBnk1st [PortPrototype](#page-49-1) Value of Turbo Charger at Third Stage

TrboChrgrStg3rdAtBnk2nd [SwComponentPrototype](#page-51-1) Turbo Charger at Third Stage at Sec-

**Table 3.5: Examples for Sensor and Actuator Names**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

at First Bank

ond Bank

**indexBnk**

<span id="page-20-0"></span>**3.6 Example**

21 of 53

<span id="page-20-1"></span>**3.6.1 Throttle Valve**

<span id="page-21-1"></span>**Figure 3.5: Device Abstraction for a Throttle Valve**

In Figure [3.6](#page-22-1) an example of a closed looped controlled device with position feedback

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-21-0"></span>**3.6.2 Turbo Charger**

22 of 53

— a turbo charger — is shown.

<span id="page-22-1"></span>**Figure 3.6: Device Abstraction for a Turbo Charger**

Hint: In most cases it is not recommended to use company names in model names (like "AcmeXYZ" used in the Figures). Company names etc. are only used in the examples to show the difference between type and prototype and what is the reason for the difference. For general rules and recommendations how to deal with variants in models, as for example expressed by the company names in the examples, please

In Figure [3.7](#page-23-1) a project system configuration for turbo charger with several stages and

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

refer to the modeling guides and templates.

banks is shown.

23 of 53

<span id="page-22-0"></span>**3.6.3 Turbo Charger with Stages and Banks**

<span id="page-23-1"></span>**Figure 3.7: Device Abstraction for a Turbo Charger with Banks and Stages**

In Figure [3.8](#page-24-1) an open loop controlled actuator is shown that calculates the consolidated value using the setpoint input as input. As described before there are alternatives how

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-23-0"></span>**3.6.4 Actuator without Feedback Loop**

to calculate the consolidated value.

<span id="page-24-1"></span>**Figure 3.8: Example Actuator without Feedback Loop (Setpoint Alternative)**

In Figure [3.9](#page-25-1) a design pattern of blueprint components for a standard sensor is shown.

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-24-0"></span>**3.6.5 Standard Sensor**

<span id="page-25-1"></span>**Figure 3.9: Device Abstraction for Standard Sensor**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-25-0"></span>**3.6.6 Standard Sensor for Environment Temperature**

26 of 53

In Figure [3.10](#page-26-1) a standard sensor for environment temperature is shown.

<span id="page-26-1"></span>**Figure 3.10: Device Abstraction for a Sensor measuring the Environment Temperature**

In Figure [3.12](#page-27-0) the ECU view derived from the VFB view of a temperature sensor as shown in Figure [3.11](#page-27-1) is shown. Finally it is shown that it is possible to also deploy the different SW-C to different ECUs. Of course timing constraints have to be considered

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-26-0"></span>**3.6.7 Distributing Device Abstraction**

27 of 53

before distributing components to different ECUs.

<span id="page-27-1"></span>**Figure 3.11: VFB View of Temperature Sensor Example**

<span id="page-27-0"></span>**Figure 3.12: ECU Views after Distribution of SW-Cs of Temperature Sensor to two ECUs**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-28-0"></span>**3.7 Sample Code and Model**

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

29 of 53

**</INTRODUCTION>**

**<P-PORT-PROTOTYPE>**

**<LONG-NAME>**

**</LONG-NAME>**

**<ELEMENTS>**

<span id="page-28-1"></span>referenced by the [HwElement](#page-47-0).

**<REFERENCE-BASES> <REFERENCE-BASE>**

**-LABEL>**

**</REFERENCE-BASE> <REFERENCE-BASE>**

**<AR-PACKAGE>**

In Listing [3.6](#page-28-1) a blueprint for the components used in the Sensor/Actuator pattern is provided. The blueprint code is not complete but just gives an idea how it is realized.

Please note that the AUTOSAR meta model requests that a sensor actuator component type references a corresponding sensor or actuator, resp., using a [HwDescriptio](#page-46-0)[nEntity](#page-46-0), [\[12\]](#page-4-11). In this case a [HwElement](#page-47-0) is needed to be used. Since there is a standardized [HwCategory](#page-46-1) for sensors and actuators also a [HwType](#page-48-1) is defined that is

**Listing 3.6: Sensor/Actuator Pattern**

**<SHORT-LABEL NAME-PATTERN=**"{anyName}"**>HwDescriptionEntitys</SHORT**

**<PACKAGE-REF DEST=**"AR-PACKAGE"**><?xm-replace\_text {PACKAGE-REF}?><**

**<SHORT-LABEL NAME-PATTERN=**"{anyName}"**>PortInterfaces\_Blueprint</**

**<PACKAGE-REF DEST=**"AR-PACKAGE"**><?xm-replace\_text {PACKAGE-REF}?><**

**<SHORT-NAME NAME-PATTERN=**"{anyName}DrvrSnsrElec{anyNamePart}"**>**

**<L-4 L=**"EN"**>Driver for Electrical Signals of Sensor</L-4>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}ElecRaw{anyNamePart}"**>**

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**<SHORT-NAME>SwComponentTypes\_Blueprint</SHORT-NAME>**

**<BASE-IS-THIS-PACKAGE>false</BASE-IS-THIS-PACKAGE>**

**<BASE-IS-THIS-PACKAGE>false</BASE-IS-THIS-PACKAGE>**

**<INTRODUCTION><!-- optional: add documentation -->**

**<L-4 L=**"EN"**>Electrical Raw Value</L-4>**

— AUTOSAR CONFIDENTIAL —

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

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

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

30 of 53

**<HW-ELEMENT>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <HW-TYPE>**

**</PORTS>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>mySensorActuatorElement</**

**<HW-TYPE-REF DEST=**"HW-TYPE" **BASE=**"HwTypes"**>HwTypes**/

The [HwCategory](#page-46-1)s should be provided centrally because they are standardized. Defi-

**Listing 3.7: HW Categories as used in Sensor/Actuator Pattern**

**<SHORT-NAME NAME-PATTERN=**"blueprintName"**>SensorActuator</SHORT-**

The sensor/actuator pattern is typically combined with the arbitration pattern to allow several set point requesters, several providers of consolidated values or several providers of estimated values. This is, arbitration is not done within

the sensor/actuator pattern but outside the device abstraction.

**Table 3.6: Related Patterns**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-30-2"></span>**3.10 Anti-Patterns One Should be Aware of**

More information could be found in [\[12\]](#page-4-11) and [\[13\]](#page-4-12).

**SensorActuatorType</HW-TYPE-REF>**

<span id="page-30-4"></span>nition of [HwCategory](#page-46-1) "SensorActuator" is shown in Listing [3.7.](#page-30-4)

**<SHORT-NAME>HwCategorys\_Blueprint</SHORT-NAME>**

**SHORT-NAME>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

<span id="page-30-0"></span>**3.8 Known Uses**

<span id="page-30-1"></span>**3.9 Related Patterns**

Arbitration Pattern (see Chapter [4\)](#page-31-0)

Pattern Description

<span id="page-30-3"></span>**3.11 Further Readings**

None.

None.

31 of 53

**<HW-CATEGORY>**

**NAME> </HW-CATEGORY>**

<span id="page-31-0"></span>**4 Arbitration between several requesters or providers**

The number of requesters or providers, resp., has to be known at pre-compile time. The number of requesters or providers, resp., has to be known at implementation or

This pattern can be applied in the context of Sensor/Actuator Design Pattern, e.g. for modeling several setpoint requesters, several providers of consolidated values or

A new component for managing all requests from different requesters or providers, resp., is introduced. In Figure [4.1](#page-32-0) the overall pattern for requesters is shown in case sender receiver interfaces are used. In Figure [4.2](#page-33-2) the overall pattern for providers is

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different requests or providers. This is realized by different request or provide ports, one per requester or provider, resp. The port interface or at least the application data type is typically the same for all of these requesters

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

Arbitration between several different providers or requesters.

**Classification** Design Pattern

<span id="page-31-1"></span>**4.1 Problem**

<span id="page-31-2"></span>**4.2 Applicability**

<span id="page-31-3"></span>**4.3 Solution**

32 of 53

generation time of the arbiter component.

several providers of estimated values.

shown in case sender receiver interfaces are used.

or providers, resp., and the resulting request or arbitrated value.

<span id="page-32-0"></span>**Figure 4.1: Pattern "Arbitration between Several Requesters"**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-33-2"></span>**Figure 4.2: Pattern "Arbitration between Several Providers"**

<span id="page-33-0"></span>**[TR\_AIDPC\_00006] Arbitration of requesters** d An arbitration component is introduced to support several requesters of the same action but not necessarily of the same

<span id="page-33-1"></span>**[TR\_AIDPC\_00007] Arbitration of providers** d An arbitration component is introduced

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

to support several providers of the same signal. c*[\(RS\\_MAIN\\_00060\)](#page-7-8)*

value. c*[\(RS\\_MAIN\\_00060\)](#page-7-8)*

<span id="page-34-0"></span>**4.4 Examples**

35 of 53

<span id="page-34-1"></span>**4.4.1 Several Setpoint Requesters**

In the context of the sensor/actuator pattern (see Chapter [3\)](#page-10-0) there might be several conflicting setpoint requesters. In this case a new component for managing all requests

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different requests. This is realized by different request ports, one per requester. The port interface or at least the application data

<span id="page-34-2"></span>**Figure 4.3: Pattern "Arbitration between Several Set-point Requester"**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

type is typically the same for all of these requesters and the resulting request.

from different setpoint requesters is introduced, see Figure [4.3.](#page-34-2)

In grammar [4.1](#page-35-1) it is described how the provide ports of the requesters as well as the request ports of the arbiter should be named: they all have the suffix "Reqd" for "Required". So terms like "desired", "wished" etc. should not be used to avoid that too many terms with similar meanings are used without being able to distinguish them.

**Listing 4.1: Name Pattern for Ports of Arbiter and Requesters**

Figure [4.4](#page-35-2) shows the pattern in the context of the RTE. The Device Abstraction is designed as one large composition but this is not requested by the Sensor/Actuator

<span id="page-35-2"></span>**Figure 4.4: Arbitration between Several Requesters via RTE**

In the context of the sensor/actuator pattern [\(3\)](#page-10-0) there might be several sensors providing the same physical information. This is, there are several component all providing a

A new component for managing all consolidated values from different providers is in-

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different providers. This is realized by different

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-35-0"></span>**4.4.2 Several Providers of Consolidated Values**

consolidated values for a specific physical signal.

troduced, see Figure [4.5.](#page-36-0)

36 of 53

<span id="page-35-1"></span>**grammar PArbSpReqPortNames**;

: ('keyword')\* ;

: ({**anyName**}){'Reqd'} ;

**portName**

**anyName**

pattern.

request ports, one per provider. The port interface or at least the application data type is typically the same for all of these providers and the resulting consolidated value.

<span id="page-36-0"></span>**Figure 4.5: Pattern "Arbitration between Several Providers of Consolidated Values"**

In grammar [4.2](#page-36-1) it is described how the provide ports of the providers as well as the provide port of the arbiter should be named: they all have the suffix "Consold" for "Consolidated". So terms like "modeled" etc. should not be used to avoid that too many terms with similar meanings are used without being able to distinguish them.

<span id="page-36-1"></span>**Listing 4.2: Name Pattern for Ports of Arbiter and Providers of Consolidated Values**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**grammar PArbrConsoldPortNames**;

: ({**anyName**}){'Consold'} ;

**portName**

**anyName**

38 of 53

: ('keyword')\* ;

<span id="page-37-0"></span>**4.4.3 Several Providers of Estimated Values**

In the context of the sensor/actuator pattern [\(3\)](#page-10-0) there might be several model for calculating an estimation value. However, in the end only one of the estimated values should be input to the sensor/actuator pattern. Therefore, a new component for managing all

When using sender/receiver interfaces the arbitration component, also called "arbiter", needs to have unique names for the different providers. This is realized by different request ports, one per provider. The port interface or at least the application data type

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

is typically the same for all of these providers and the resulting estimated value.

estimated values from different providers is introduced, see Figure [4.6.](#page-38-0)

<span id="page-38-0"></span>**Figure 4.6: Pattern "Arbitration between Several Providers of Estimated Values"**

In grammar [4.3](#page-38-1) it is described how the provide ports of the providers as well as the provide port of the arbiter should be named: they all have the suffix "Estimd" for "Estimated". So terms like "modeled" etc. should not be used to avoid that too many terms

**Listing 4.3: Name Pattern for Ports of Arbiter and Providers of Estimated Values**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-38-1"></span>with similar meanings are used without being able to distinguish them.

**grammar PArbEstimdPortNames**;

: ('keyword')\* ;

: ({**anyName**}){'Estimd'} ;

**portName**

**anyName**

<span id="page-39-0"></span>**4.5 Sample Code and Model**

This pattern is typically applied in the context of usage of the Sensor/Actuator Design

The sensor/actuator pattern is typically combined with the arbitration pattern to allow several set point requesters, several providers of consolidated values or several providers of estimated values. This is, arbitration is not done within

the sensor/actuator pattern but outside the device abstraction.

**Table 4.1: Related Patterns**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

None.

Pattern.

<span id="page-39-1"></span>**4.6 Known Uses**

<span id="page-39-2"></span>**4.7 Related Patterns**

Sensor Actuator Pattern (see

Chapter [3\)](#page-10-0)

40 of 53

Pattern Description

<span id="page-40-0"></span>**A Change History**

<span id="page-40-2"></span>**A.1.1 Added Constraints in R4.3.0**

No constraints were added in this release.

<span id="page-40-3"></span>**A.1.2 Changed Constraints in R4.3.0**

<span id="page-40-4"></span>**A.1.3 Deleted Constraints in R4.3.0**

**Number Heading**

No constraints were deleted in this release.

<span id="page-40-5"></span>**A.1.4 Added Specification Items in R4.3.0**

<span id="page-40-6"></span>**A.1.5 Changed Specification Items in R4.3.0**

<span id="page-40-7"></span>**A.1.6 Deleted Specification Items in R4.3.0**

No specification items were deleted in this release.

<span id="page-40-8"></span>**A.2 Change History AUTOSAR R4.2.2**

<span id="page-40-9"></span>**A.2.1 Added Constraints in R4.2.2**

41 of 53

No constraints were added in this release.

No specification items were changed in this release.

**Table A.1: Added Specification Items in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

[\[TR\\_AIDPC\\_00006\]](#page-33-0) Arbitration of requesters [\[TR\\_AIDPC\\_00007\]](#page-33-1) Arbitration of providers

No constraints were changed in this release.

<span id="page-40-1"></span>**A.1 Change History AUTOSAR R4.3.0**

<span id="page-41-0"></span>**A.2.2 Changed Constraints in R4.2.2**

<span id="page-41-1"></span>**A.2.3 Deleted Constraints in R4.2.2**

**Number Heading**

[\[TR\\_AIDPC\\_00004\]](#page-12-0) Layers of PSnsrAct [\[TR\\_AIDPC\\_00005\]](#page-15-1) Naming within PSnsrAct

No constraints were deleted in this release.

<span id="page-41-2"></span>**A.2.4 Added Specification Items in R4.2.2**

[\[TR\\_AIDPC\\_00001\]](#page-10-4) Access to Hardware by PSnsrAct [\[TR\\_AIDPC\\_00002\]](#page-10-5) Collaboration supported by PSnsrAct

<span id="page-41-3"></span>**A.2.5 Changed Specification Items in R4.2.2**

<span id="page-41-4"></span>**A.2.6 Deleted Specification Items in R4.2.2**

No specification items were deleted in this release.

<span id="page-41-5"></span>**A.3 Change History AUTOSAR R4.2.1**

No constraints were added in this initial release.

<span id="page-41-7"></span>**A.3.2 Added Specification Items in R4.2.1**

No specification items were added in this initial release.

<span id="page-41-6"></span>**A.3.1 Added Constraints in R4.2.1**

42 of 53

No specification items were changed in this release.

[\[TR\\_AIDPC\\_00003\]](#page-11-1) Deployment/Relocation supported by PSnsrAct

**Table A.2: Added Specification Items in 4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

No constraints were changed in this release.

<span id="page-42-0"></span>**B Mentioned Class Tables**

*Class* **ApplicationSwComponentType**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **CompositionSwComponentType**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* The ApplicationSwComponentType is used to represent the application software.

*Base* ARElement, ARObject, AtomicSwComponentType, AtpBlueprint, AtpBlueprintable,

<span id="page-42-2"></span>**Table B.1: ApplicationSwComponentType**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn

SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical structures of

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

are typed by SwComponentTypes) as well as SwConnectors for primarily connecting

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-42-1"></span>**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, [SwComponentType](#page-51-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

**Tags:** atp.recommendedPackage=SwComponentTypes

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

software-components can be created.

Referrable, [SwComponentType](#page-51-0) *Attribute Type Mul. Kind Note*

\* aggr The instantiated components that are part of this composition. The aggregation of

aware: if the conditional existence of

RTE.

SwComponentPrototype is subject to variability with the purpose to support the conditional

SwComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in in that they are not scheduled by the

existence of a SwComponentPrototype. Please be

The aggregation is marked as atpSplitable in order to allow the addition of service components to the

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier for filling the internal structure.

ECU extract during the ECU integration.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

establish a connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType. Details are

The aggregation of SwConnectors is subject to variability with the purpose to support variant data

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with

ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

AssemblySwConnectors between ApplicationSwComponentTypes and

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to

be applied for initValues of PPortComSpecs and

**Tags:** atp.Splitkey=constantValueMapping

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

Point.shortLabel

refined by subclasses.

connector SwConnector \* aggr SwConnectors have the principal ability to

flow.

integration.

Point.shortLabel

RPortComSpec.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

component [SwComponentP](#page-51-1) [rototype](#page-51-1)

constantVa lueMappin

ConstantSpecifi cationMappingS

et

g

\* ref Reference to the DataTypeMapping to be applied for the used ApplicationDataTypes in

> Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the

ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementers mainly because the RTE generator is not concerned about the CompositionSwComponentTypes.

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is

not impacting compatibility.

**Stereotypes:** atpSplitable

\* aggr This allows to define instantiation specific

instance specific scheduling.

Point.shortLabel

**Table B.2: CompositionSwComponentType**

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a

*Base* ARElement, ARObject, AtomicSwComponentType, AtpBlueprint, AtpBlueprintable,

software-component that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

of the used HwElements.

\* ref Reference from the

**Table B.3: EcuAbstractionSwComponentType**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, [SwComponentType](#page-51-0)

**Tags:** atp.Splitkey=dataTypeMapping

properties for RTE Events, in particular for

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortLabel, variation

<span id="page-44-0"></span>vh.latestBindingTime=codeGenerationTime

EcuAbstractionComponentType to the description

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

PortInterfaces.

*Attribute Type Mul. Kind Note*

DataTypeMappi

InstantiationRT EEventProps

*Class* **EcuAbstractionSwComponentType**

Resource Template.

*Attribute Type Mul. Kind Note*

[HwDescriptionE](#page-46-0)

[ntity](#page-46-0)

ngSet

dataTypeM apping

instantiatio nRTEEven tProps

hardwareE lement

*Class* **FlatInstanceDescriptor**

Use cases:

ecuExtract Reference

swDataDef Props

46 of 53

SwDataDefProp

s

name (shortName) to it.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

extract of the system description

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

role [Identifier](#page-48-0) 0..1 attr The role denotes the particular role of the

*Note* Represents exactly one node (e.g. a component instance or data element) of the

<span id="page-45-0"></span>instance tree of a software system. The purpose of this element is to map the various nested representations of this instance to a flat representation and assign a unique

• Specify a unique name for an instance of a component prototype in the ECU

Note that in addition it is possible to assign alias names via AliasNameAssignment.

AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is

an ECU extract.

valid only, if the FlatMap is used in the context of

SwcInternalBehavior, it is not enough to state the

aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the AtomicSoftwareComponentType, which is refered by the particular SwcInternalBehavior.

downstream memory location described by this

It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclarationGroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous mode and

The reference shall be such that it uniquely defines the object instance. For example, if a data

prototype is declared as a role within an

SwcInternalBehavior as context and the

**Tags:** xml.sequenceOffset=40

0..1 aggr The properties of this FlatInstanceDescriptor.

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

FlatInstanceDescriptor.

next mode.

— AUTOSAR CONFIDENTIAL —

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

"upstream" descriptions, wich could be the system or system extract description, the basic software module description or (if a flat map is used in preliminary context) a description of an atomic component or composition. This reference is optional in case the flat map is used in ECU

The reference shall be such that it uniquely defines the object instance in the given context. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular

instance of SwcInternalBehavior.

\* aggr This aggregation represents a particular hardware

**Tags:** vh.latestBindingTime=systemDesignTime

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

*Attribute Type Mul. Kind Note*

AtpFeature 0..1 iref Refers to the instance in the context of an

context.

<span id="page-46-1"></span>**Table B.4: FlatInstanceDescriptor**

*Note* This metaclass represents the ability to declare hardware categories and its particular

*Base* ARElement, ARObject, AtpDefinition, CollectableElement, Identifiable, Multilanguage

<span id="page-46-0"></span>**Table B.5: HwCategory**

— AUTOSAR CONFIDENTIAL —

HwAttributeDef \* aggr This aggregation describes particular hardware attribute definition.

attribute value.

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

**Tags:** atp.recommendedPackage=HwCategorys

Referrable, PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

*Class* **HwDescriptionEntity (abstract)**

HwAttributeValu

*Attribute Type Mul. Kind Note*

*Base* ARObject, Referrable

e

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Note* This meta-class represents the ability to describe a hardware entity.

upstreamR eference

*Class* **HwCategory**

hwAttribute

hwAttribute Value

47 of 53

Def

attributes.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

**Tags:** atp.recommendedPackage=HwElements

defined in HwCategory.

*Attribute Type Mul. Kind Note*

HwElementCon

nector

[HwCategory](#page-46-1) \* ref One of the associations representing one

hwType [HwType](#page-48-1) 0..1 ref This association is used to assign an optional

<span id="page-47-0"></span>**Table B.6: HwDescriptionEntity**

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of hardware are distinguished by the category. This category determines the applicable attributes. The possible categories and attributes are

*Base* ARElement, ARObject, CollectableElement, [HwDescriptionEntity,](#page-46-0) Identifiable, MultilanguageReferrable, PackageableElement, Referrable

particular category of the hardware entity.

HwType which contains the common attribute

HwDescriptionEntity. Note that HwTypes can not be redefined and therefore shall not have a

**Tags:** xml.sequenceOffset=30

values for all occurences of this

\* aggr This represents one particular connection between two hardware elements.

**Stereotypes:** atpVariation

xml.sequenceOffset=110

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=70

xml.sequenceOffset=90

[HwElement](#page-47-0) \* ref This association is used to establish hierarchies of

HwPinGroup \* aggr This aggregation is used to describe the

**Table B.7: HwElement**

— AUTOSAR CONFIDENTIAL —

pingroups.

**Tags:** vh.latestBindingTime=systemDesignTime

connection facilities of a hardware element. Note that hardware element has no pins but only

**Tags:** vh.latestBindingTime=systemDesignTime

hw elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is

**Tags:** vh.latestBindingTime=systemDesignTime

not supported (at any hierarchy level).

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

hwType reference.

hwCategor

*Class* **HwElement**

hwElement Connectio

hwPinGrou

nestedEle ment

48 of 53

n

p

y

*Class* **HwType**

*Primitive* **Identifier**

namePatte

*Class* **Keyword**

rn

49 of 53

<span id="page-48-0"></span>Types

defined in HwCategory.

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Datatype Mul. Kind Note*

naming conventions.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

**Tags:** atp.recommendedPackage=HwTypes

*Note* This represents the ability to describe Hardware types on an abstract level. The

*Base* ARElement, ARObject, CollectableElement, [HwDescriptionEntity,](#page-46-0) Identifiable, MultilanguageReferrable, PackageableElement, Referrable

**Table B.8: HwType**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical programming languages define for their Identifiers.

This datatype represents a string, that can be used as a c-Identifier.

**Tags:** xml.xsd.customType=IDENTIFIER; xml.xsd.maxLength=128;

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*; xml.xsd.type=string

*Package* M2::AUTOSARTemplates::StandardizationTemplate::Keyword

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

Application of keywords is not limited to particular names.

It shall start with a letter, may consist of letters, digits and underscores.

**Table B.9: Identifier**

*Note* This meta-class represents the ability to predefine keywords which may subsequently

— AUTOSAR CONFIDENTIAL —

be used to construct names following a given naming convention, e.g. the AUTOSAR

Note that such names is not only shortName. It could be symbol, or even longName.

String 0..1 attr This attribute represents a pattern which shall be

For more details refer to TPS\_StandardizationTemplate.

**Tags:** xml.attribute=true

used to define the value of the identifier if the identifier in question is part of a blueprint.

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

<span id="page-48-1"></span>particular types of hardware are distinguished by the category. This category determines the applicable attributes. The possible categories and attributes are

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token.

Keyword such as MEAN, ACTION, CONDITION,

AUTOSAR naming conventions.

E.g. it may consist of digits only.

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

INDEX, PREPOSITION

NameToken \* attr This attribute allows to attach classification to the

The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

\* aggr Annotations on this non voilatile data port.

\* aggr Annotations on this parameter port.

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

**Table B.11: PortPrototype**

— AUTOSAR CONFIDENTIAL —

sender/receiver communication.

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

*Attribute Type Mul. Kind Note*

*Class* **PortPrototype (abstract)**

classificati

clientServe rAnnotatio

delegated PortAnnota

ioHwAbstr actionServ erAnnotati

modePortA nnotation

nvDataPort Annotation

parameter PortAnnota

senderRec eiverAnnot ation

triggerPort Annotation

50 of 53

tion

n

tion

on

on

<span id="page-49-0"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

<span id="page-49-1"></span>**Table B.10: Keyword**

*Base* ARObject, AtpBlueprintable, AtpFeature, AtpPrototype, Identifiable, Multilanguage

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

the conditional existence of ports.

Referrable, Referrable *Attribute Type Mul. Kind Note*

ClientServerAnn

DelegatedPortA nnotation

IoHwAbstraction ServerAnnotatio

ModePortAnnot

NvDataPortAnn

ParameterPortA nnotation

SenderReceiver Annotation

TriggerPortAnn

otation

n

ation

otation

otation

*Class* **PortPrototypeBlueprint**

<span id="page-50-0"></span>ProtoypeBlueprint

PortInterfaces.

Referrable

ueprintInitValue

initValue PortPrototypeBl

providedC omSpec

requiredCo mSpec

sensorActu

ator

51 of 53

*Attribute Type Mul. Kind Note*

*Class* **SensorActuatorSwComponentType**

the ECU Resource Template.

*Attribute Type Mul. Kind Note*

[HwDescriptionE](#page-46-0)

[ntity](#page-46-0)

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::Port

**Tags:** atp.recommendedPackage=PortPrototypeBlueprints

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by

*Base* ARElement, ARObject, AtpBlueprint, AtpClassifier, AtpFeature, AtpStructureElement,

interface PortInterface 1 ref This is the interface for which the blueprint is

**Table B.12: PortPrototypeBlueprint**

*Note* The SensorActuatorSwComponentType introduces the possibility to link from the

*Base* ARElement, ARObject, AtomicSwComponentType, AtpBlueprint, AtpBlueprintable,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, [SwComponentType](#page-51-0)

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

PPortComSpec \* aggr Provided communication attributes per interface

RPortComSpec \* aggr Required communication attributes, one for each interface element.

software representation of a sensor/actuator to its hardware description provided by

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

hardware.

**Table B.13: SensorActuatorSwComponentType**

— AUTOSAR CONFIDENTIAL —

1 ref Reference from the Sensor Actuator Software

Component Type to the description of the actual

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

defined. It may be a blueprint itself or a

<span id="page-50-1"></span>element (data element or operation).

standardized PortInterface

referring to a particular PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized

*Class* **SwComponentPrototype**

Referrable

type [SwComponentT](#page-51-0) [ype](#page-51-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

port [PortPrototype](#page-49-1) \* aggr The PortPrototypes through which this

portGroup PortGroup \* aggr A port group being part of this component.

— AUTOSAR CONFIDENTIAL —

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

*Base* ARObject, AtpFeature, AtpPrototype, Identifiable, MultilanguageReferrable,

<span id="page-51-1"></span>1 tref Type of the instance.

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

\* aggr This represents the colelction of

SwComponentType.

Point.shortLabel

Point.shortLabel

0..1 aggr This adds a documentation to the SwComponentType.

**Stereotypes:** atpVariation

variationPoint.shortLabel

xml.sequenceOffset=-10

ConsistencyNeeds owned by the enclosing

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

SwComponentType can communicate.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=swComponentDocumentation,

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of PortPrototypes.

<span id="page-51-0"></span>**Table B.14: SwComponentPrototype**

**Stereotypes:** isOfType

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

*Class* **SwComponentType (abstract)**

Referrable

ds

ConsistencyNee

SwComponentD ocumentation

consistenc yNeeds

swCompon entDocum entation

UnitGroups are relevant in the context of

referencing SwComponentType.

*Attribute Type Mul. Kind Note*

53 of 53

unitGroup UnitGroup \* ref This allows for the specification of which

**Table B.15: SwComponentType**

— AUTOSAR CONFIDENTIAL —

Document ID 672: AUTOSAR\_TR\_AIDesignPatternsCatalogue