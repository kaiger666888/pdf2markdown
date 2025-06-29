Requirements on Debugging,

AUTOSAR Components

• Editorial changes

items

glossary

• Editorial changes

• No content changes

published

• Initial release

1 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

valid

• Corrected "Dependencies" of some

• Changed ARTI information and ARTI hook items to be more generic

• Shifted internal glossary to AUTOSAR

• Changed document status from draft to

• Changed Document Status from Final to

**Document Change History**

Tracing and Profiling support of

**Document Title**

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 915

support of AUTOSAR Components

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

support of AUTOSAR Components

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-14-0) 15

[6 References](#page-15-0) 16

[A Change history of AUTOSAR traceable items](#page-16-0) 17

[lease R22-11](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.1.1 Added Requirements in R22-11](#page-16-2) . . . . . . . . . . . . . . . . . 17 [A.1.2 Changed Requirements in R22-11](#page-16-3) . . . . . . . . . . . . . . . . 17 [A.1.3 Deleted Requirements in R22-11](#page-16-4) . . . . . . . . . . . . . . . . . 17

[lease R23-11](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.2.1 Added Requirements in R23-11](#page-16-6) . . . . . . . . . . . . . . . . . 17 [A.2.2 Changed Requirements in R23-11](#page-17-0) . . . . . . . . . . . . . . . . 18 [A.2.3 Deleted Requirements in R23-11](#page-17-1) . . . . . . . . . . . . . . . . . 18

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-16-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-16-5)

3 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements on ARTI Template](#page-6-2) . . . . . . . . . . . . . . . . 7 [4.3 Functional Requirements on ARTI Description](#page-9-0) . . . . . . . . . . . . . . . 10 [4.4 Functional Requirements on ARTI Hooks](#page-11-0) . . . . . . . . . . . . . . . . . . 12 [4.5 Non-Functional Requirements \(Qualities\)](#page-13-0) . . . . . . . . . . . . . . . . . . 14

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Requirements Guidelines](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.1 Requirements quality](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.2 Requirements identification](#page-4-4) . . . . . . . . . . . . . . . . . . . . 5 [2.2.3 Requirements status](#page-4-5) . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

support of AUTOSAR Components

Debugging and tracing enables efficient development, integration, optimization and verification of ECU software. For analyzing several aspects - especially timing aspects - it becomes essential to link the debugging and tracing data to the scheduling of an ECU. Knowledge about tasks, interrupts and runnables, in other words: awareness of the

A good interaction of the tool chain provides complete round-trip engineering from model down to hardware and back - covering several software levels and several

The objective of ARTI ("AUTOSAR Run-Time Interface") is an interface description, that allows debugging and tracing of AUTOSAR systems with a flexible awareness supporting different views, such as OS, BSW, RTE, model, user-data and user-defined.

The main focus of this requirements document is the format of the ARTI hooks and the

4 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

<span id="page-3-0"></span>**1 Scope of Document**

phases of the V-model.

• Debugging

• Timing Measurement

exported ARTI description.

• Tracing

• Profiling

operating system ("OS awareness"), is required.

In particular, the interface shall enable tools to perform:

support of AUTOSAR Components

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

<span id="page-4-0"></span>**2 Conventions to be used**

<span id="page-4-1"></span>**2.1 Document Conventions**

<span id="page-4-2"></span>**2.2 Requirements Guidelines**

Not applicable yet, including subchapters

<span id="page-4-3"></span>**2.2.1 Requirements quality**

<span id="page-4-5"></span>**2.2.3 Requirements status**

<span id="page-4-4"></span>**2.2.2 Requirements identification**

([\[1\]](#page-15-1)).

Traceability ([\[1\]](#page-15-1)).

support of AUTOSAR Components

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

ARTI AUTOSAR Run Time Interface

not included in the AUTOSAR Glossary [\[2\]](#page-15-2).

**Abbreviation / Acronym: Description:**

OS Operating System

The glossary below includes acronyms and abbreviations relevant to RS\_ARTI that are

**Table 3.1: Acronyms and Abbreviations**

6 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

support of AUTOSAR Components

<span id="page-6-0"></span>**4 Requirements Specification**

debugging and tracing features to the developer.

ARTI consists of these functional elements:

• ARTI module description

• ARTI hook implementations

ARTI Template.

<span id="page-6-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define ARTI.

The tools that generate AUTOSAR modules (e.g. OS, RTE, etc.) have to emit internal information about this module. The information shall allow to debug and trace the behavior of this module. Additional tools will collect all ARTI information of an ECU and allow selecting specific items to trace and create tracing hook files for a specific trace channel (e.g. internal buffer, hardware trace buffers, etc.). The build environment creates the final application, which then can be used in the ECU. Debugging and tracing tools can read in the ARTI information and are "AUTOSAR" aware, giving additional

ARTI is supposed to work with debug information created by the compilers. This means each module that supports ARTI needs to be compiled with debug information, and the

ARTI introduces hooks. In order to use them, they shall be incorporated into the mod-

The "ARTI Module Description" is emitted as an ARXML file, standardized by the

The ARTI hooks are implemented within the AUTOSAR module's source code.

The requirements in this section all concern how the ARTI template shall be defined.

7 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

ARTI information has to use the symbol names created by the compiler.

<span id="page-6-2"></span>**4.2 Functional Requirements on ARTI Template**

ule's code. Either they are put therein statically, or they have to be configured.

support of AUTOSAR Components

<span id="page-7-0"></span>**[RS\_ARTIFO\_00001] The ARTI Description shall be the root for the whole ARTI**

*Description:* The ARTI Template shall be the backbone for all information regarding ARTI of

*Dependencies:* ARTI tools need to be able to read other templates (esp. ECU), too, if these are

<span id="page-7-1"></span>**[RS\_ARTIFO\_00002] The ARTI Description shall support generic objects** d

*Use Case:* The generic object definition defines how an arbitrary object should show up in

<span id="page-7-2"></span>**[RS\_ARTIFO\_00003] The ARTI Description shall support a class definition of a**

*Description:* The class definition of a generic object defines the layout of an arbitrary object.

*Use Case:* The generic object definition defines how an arbitrary object should show up in

8 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

templates and components to be able to use this information, too.

referenced by the ARTI description.

To access Run-Time information of an ECU, a tool needs to have one reference to look for the information. All further detailed information can be found by following the contents of this reference. Note that this requirement does not imply that all relevant information is copied into the template. References to elements in other templates may be included to avoid redundant elements in

The ARTI Template includes specifications on how to model generic classes and instances, without changing the template, allowing to specify the access to any arbitrary object of the ECU. The template includes references to other

A generic object is any arbitrary object that is not part of another module. The definition shall be able to define the layout of an object ("class") as well as the

An object that is not part of another AUTOSAR module has to be defined to an ARTI consuming tool. The ARTI Template shall provide a mechanism to define

the object layout ("class") with its name, description, and parameters.

**information of an ECU** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**generic object** d

*Dependencies:* -

*Rationale:*

*Supporting Material:*

*Dependencies:* -

a particular ECU.

the model.

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

*Description:* Generic objects define arbitrary objects.

values of a specific instance.

a debugger or when tracing.

a debugger or when tracing.

support of AUTOSAR Components

<span id="page-8-0"></span>**[RS\_ARTIFO\_00004] The ARTI Description shall support an instance definition**

*Description:* The instance definition of a generic object defines the values of an arbitrary

*Rationale:* The ARTI Template shall define, how an ARTI consuming tool can evaluate the

<span id="page-8-1"></span>**[RS\_ARTIFO\_00005] The ARTI Description shall support expressions to evaluate**

*Description:* Expressions define how a specific value of a parameter can be accessed on

*Use Case:* Expressions and values are used by a debugger to display a current state of

<span id="page-8-2"></span>**[RS\_ARTIFO\_00006] The ARTI Description shall support constants used by ob-**

*Rationale:* Object parameters may be constant. This definition shall supply the container

*Use Case:* Object parameters may refer to expressions or constants. This is the definition

<span id="page-8-3"></span>**[RS\_ARTIFO\_00007] The ARTI Description shall support parameter maps** d

*Description:* Parameter maps translate the value of a parameter to a string to display.

5

9 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

parameter map allows to translate the value to a (human readable) string.

*Rationale:* A parameter value may refer to a specific meaning (e.g. "state"). The

**of a generic object** d

*Dependencies:* - *Use Case:* -

**a parameter value** d

*Dependencies:* -

c*[\(RS\\_Main\\_01025\)](#page-14-1)*

**ject parameters** d

*Dependencies:* -

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

object instance.

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

-

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

the target.

the application.

for the constant.

parameters of an object instance.

*Rationale:* Expressions are typically represented as C expression.

*Description:* Constants define the value of an object parameter.

for constant parameters.

support of AUTOSAR Components

4

*Use Case:* Parameter maps are used by an ARTI consuming tool to display a parameter

The requirements in this section all concern how the ARTI description shall be defined.

<span id="page-9-1"></span>**[RS\_ARTIFO\_00008] The ARTI description shall follow the ARTI Template.** d

*Description:* All information concerning ARTI shall be collected in the ARTI description,

necessary information without further user interaction. *Dependencies:* ARTI tools need to be able to read and understand the ARTI Template and

*Use Case:* Using the ARTI description, an ARTI tool is able to detect, visualize and

<span id="page-9-2"></span>**[RS\_ARTIFO\_00009] The ARTI description shall include all class definitions of**

*Description:* All generic (arbitrary) objects that should be processed by an ARTI consuming

*Rationale:* An ARTI consuming tool needs to know the layout of all generic objects used by

10 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

tool shall be defined in a class definition, following the ARTI Template.

To access Run-Time information of an ECU, a tool needs to know how to read the information. By strictly following the template, the tool is able to extract all

value in a meaningful way.

<span id="page-9-0"></span>**4.3 Functional Requirements on ARTI Description**

following the ARTI Template.

possibly other templates (e.g. ECU).

measure arbitrary objects of an ECU.

*Dependencies:* -

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

the module.

*Use Case:* Evaluating the form of display for generic objects.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**generic objects.** d

*Dependencies:* -

*Supporting Material:*

support of AUTOSAR Components

<span id="page-10-0"></span>**[RS\_ARTIFO\_00010] The ARTI description shall include all instance definitions**

*Rationale:* An ARTI consuming tool needs to know how to get the values of parameters of

<span id="page-10-1"></span>**[RS\_ARTIFO\_00011] The ARTI description shall include all expression definitions**

*Description:* All expressions used to evaluate parameter values shall be defined, following

*Rationale:* An ARTI consuming tool needs to know how to read the values of parameters

<span id="page-10-2"></span>**[RS\_ARTIFO\_00012] The ARTI description shall include all constant definitions**

*Description:* All constants used by parameters shall be defined, following the ARTI Template.

11 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

*Rationale:* Object parameters may be constant. An ARTI consuming tool needs to know which parameter is constant and which value to show.

from the target. Expressions are typically represented as C expression.

All generic (arbitrary) instances of objects that should be processed by an ARTI consuming tool shall be defined in an instance definition, following the ARTI

**of generic objects.** d

*Dependencies:* -

*Dependencies:* -

c*[\(RS\\_Main\\_01025\)](#page-14-1)*

*Dependencies:* -

*Supporting Material:*

**used by parameters.** d

*Supporting Material:*

Template.

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

-

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

**to evaluate parameter values.** d

generic objects.

the ARTI Template.

*Use Case:* Evaluating the values to display for generic objects.

*Use Case:* Evaluating the values to display for object parameters.

*Use Case:* Evaluating the values to display for object parameters.

*Description:*

*Supporting Material:*

support of AUTOSAR Components

<span id="page-11-1"></span>**[RS\_ARTIFO\_00013] The ARTI description shall include all parameter maps used**

*Description:* All parameter maps used by parameters shall be defined, following the ARTI

*Rationale:* A parameter value may refer to a specific meaning (e.g. "state"). The parameter

*Use Case:* Parameter maps are used by an ARTI consuming tool to display a parameter

The requirements in this section all concern how ARTI hooks shall be used and defined.

<span id="page-11-2"></span>**[RS\_ARTIFO\_00014] ARTI Hooks shall be implemented with minimal intrusion** d

*Description:* ARTI Hooks shall be implemented in source code with as minimal intrusion as

*Rationale:* To allow an ARTI consuming tool to expand the ARTI Hooks it is beneficially if

5

12 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

ARTI Hooks will be extended by an ARTI consuming tool, possibly adding extra code that affects the run-time of the application. This intrusion should be kept as minimal as possible, e.g. by using "C" macros for implementation of the

Hooks may be implemented as "C" macros. This allows easily to expand the macros to "nothing", causing no intrusion or side effects at all. An ARTI consuming tool may choose to extend the macro to supply information to this

map translates the value of a specific parameter to a (human readable) string.

**by parameters.** d

*Dependencies:* -

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_01026\)](#page-14-2)*

*AppliesTo:* CP

*AppliesTo:* CP *Dependencies:* –

Template.

-

c*[\(RS\\_Main\\_01025,](#page-14-1) [RS\\_Main\\_01026\)](#page-14-2)*

possible.

ARTI Hooks.

tool.

-

*Dependencies:* RS\_ARTIFO\_00014

value in a meaningful way.

<span id="page-11-0"></span>**4.4 Functional Requirements on ARTI Hooks**

<span id="page-11-3"></span>**[RS\_ARTIFO\_00015] ARTI Hooks shall follow a fixed format** d

these follow a common format.

*Description:* ARTI Hooks shall follow a fixed format.

support of AUTOSAR Components

4

<span id="page-12-0"></span>**[RS\_ARTIFO\_00016] ARTI Hooks shall provide information about the calling con-**

*Rationale:* To ensure that the ARTI Hook implementation creates as little over head as

possible ARTI consuming tool needs to know the calling context.

<span id="page-12-1"></span>**[RS\_ARTIFO\_00017] ARTI Hooks shall provide the name of the class they belong**

*Rationale:* Hooks shall be grouped into classes belonging to a similar functionality (events)

To provide better modularity of the hooks and an ARTI consuming tool, the events shall be grouped into classes (e.g. scheduler or communication events). The particular class names are specified in the according platform document.

events. The event names are specified in the according platform document.

An ARTI consuming tool may choose to extend the macro to supply information to this tool in the current context. This mainly concerns the privilege level and

*Description:* ARTI Hooks shall provide information about the calling context.

whether interrupts are looked or not.

*Description:* ARTI Hooks shall provide the name of the class they belong to.

<span id="page-12-2"></span>**[RS\_ARTIFO\_00018] ARTI Hooks shall provide the name of the event** d

grouped into classes.

*Description:* ARTI Hooks shall provide the name of the event. These events should be

*Use Case:* The event names are used by an ARTI consuming tool to identify specific

5

13 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

Hooks may be implemented as "C" macros. This allows easily to expand the macros to "nothing", causing no intrusion or side effects at all. An ARTI consuming tool may choose to extend the macro to supply information to this

*Use Case:*

*Supporting Material:*

**text** d

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

c*[\(RS\\_Main\\_01026\)](#page-14-2)*

**to** d

c*[\(RS\\_Main\\_01026\)](#page-14-2)*

c*[\(RS\\_Main\\_01026\)](#page-14-2)*

tool.

-

*Dependencies:* RS\_ARTIFO\_00014

-

*Dependencies:* RS\_ARTIFO\_00014

-

*Dependencies:* RS\_ARTIFO\_00014

support of AUTOSAR Components

4

*Description:* ARTI Hooks shall provide parameters for the event. The number of parameters

*Use Case:* ARTI consuming tools may need extra parameters to identify a specific object

14 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

that belongs to an event (e.g. scheduler entity, sender/receiver id).

<span id="page-13-1"></span>**[RS\_ARTIFO\_00019] ARTI Hooks shall provide parameters for the event** d

is specified by the appropriate event specification.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

No content.

c*[\(RS\\_Main\\_01026\)](#page-14-2)*

c*[\(RS\\_Main\\_01026\)](#page-14-2)*

-

*Dependencies:* RS\_ARTIFO\_00014

-

<span id="page-13-0"></span>**4.5 Non-Functional Requirements (Qualities)**

support of AUTOSAR Components

[\[RS\\_ARTIFO\\_00001\]](#page-7-0) [\[RS\\_ARTIFO\\_00002\]](#page-7-1) [\[RS\\_ARTIFO\\_00003\]](#page-7-2) [\[RS\\_ARTIFO\\_00004\]](#page-8-0) [\[RS\\_ARTIFO\\_00005\]](#page-8-1) [\[RS\\_ARTIFO\\_00006\]](#page-8-2) [\[RS\\_ARTIFO\\_00007\]](#page-8-3) [\[RS\\_ARTIFO\\_00008\]](#page-9-1) [\[RS\\_ARTIFO\\_00009\]](#page-9-2) [\[RS\\_ARTIFO\\_00010\]](#page-10-0) [\[RS\\_ARTIFO\\_00011\]](#page-10-1) [\[RS\\_ARTIFO\\_00012\]](#page-10-2)

[\[RS\\_ARTIFO\\_00001\]](#page-7-0) [\[RS\\_ARTIFO\\_00002\]](#page-7-1) [\[RS\\_ARTIFO\\_00003\]](#page-7-2) [\[RS\\_ARTIFO\\_00004\]](#page-8-0) [\[RS\\_ARTIFO\\_00006\]](#page-8-2) [\[RS\\_ARTIFO\\_00007\]](#page-8-3) [\[RS\\_ARTIFO\\_00008\]](#page-9-1) [\[RS\\_ARTIFO\\_00009\]](#page-9-2) [\[RS\\_ARTIFO\\_00010\]](#page-10-0) [\[RS\\_ARTIFO\\_00012\]](#page-10-2) [\[RS\\_ARTIFO\\_00013\]](#page-11-1) [\[RS\\_ARTIFO\\_00014\]](#page-11-2) [\[RS\\_ARTIFO\\_00015\]](#page-11-3) [\[RS\\_ARTIFO\\_00016\]](#page-12-0) [\[RS\\_ARTIFO\\_00017\]](#page-12-1) [\[RS\\_ARTIFO\\_00018\]](#page-12-2)

[\[RS\\_ARTIFO\\_00013\]](#page-11-1)

[\[RS\\_ARTIFO\\_00019\]](#page-13-1)

The following table references the requirements specified in [\[3\]](#page-15-3) and links to the fulfill-

**Table 5.1: RequirementsTracing**

15 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

<span id="page-14-0"></span>**5 Requirements Tracing**

<span id="page-14-1"></span>**[RS\_Main\_01025]** AUTOSAR shall support debugging

<span id="page-14-2"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

**Requirement Description Satisfied by**

of software on the target and onboard

profiling on the target and onboard

ments of these.

support of AUTOSAR Components

<span id="page-15-0"></span>**6 References**

<span id="page-15-2"></span>[2] Glossary

<span id="page-15-1"></span>[1] Standardization Template

<span id="page-15-3"></span>[3] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

16 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

support of AUTOSAR Components

<span id="page-16-0"></span>**A Change history of AUTOSAR traceable items**

[\[RS\\_ARTIFO\\_00014\]](#page-11-2) ARTI Hooks shall be implemented with minimal intrusion

[\[RS\\_ARTIFO\\_00016\]](#page-12-0) ARTI Hooks shall provide information about the calling context [\[RS\\_ARTIFO\\_00017\]](#page-12-1) ARTI Hooks shall provide the name of the class they belong to

**Table A.1: Changed Requirements in R22-11**

<span id="page-16-5"></span>**A.2 Traceable item history of this document according to**

17 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

[\[RS\\_ARTIFO\\_00015\]](#page-11-3) ARTI Hooks shall follow a fixed format

[\[RS\\_ARTIFO\\_00018\]](#page-12-2) ARTI Hooks shall provide the name of the event [\[RS\\_ARTIFO\\_00019\]](#page-13-1) ARTI Hooks shall provide parameters for the event

**AUTOSAR Release R22-11**

<span id="page-16-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-16-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-16-4"></span>**A.1.3 Deleted Requirements in R22-11**

**AUTOSAR Release R23-11**

<span id="page-16-6"></span>**A.2.1 Added Requirements in R23-11**

**Number Heading**

none

none

none

<span id="page-16-1"></span>**A.1 Traceable item history of this document according to**

support of AUTOSAR Components

<span id="page-17-0"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-17-1"></span>**A.2.3 Deleted Requirements in R23-11**

none

[\[RS\\_ARTIFO\\_00014\]](#page-11-2) ARTI Hooks shall be implemented with minimal intrusion

[\[RS\\_ARTIFO\\_00016\]](#page-12-0) ARTI Hooks shall provide information about the calling context [\[RS\\_ARTIFO\\_00017\]](#page-12-1) ARTI Hooks shall provide the name of the class they belong to

**Table A.2: Changed Requirements in R23-11**

18 of 18 Document ID 915: AUTOSAR\_FO\_RS\_DebugTraceProfile

[\[RS\\_ARTIFO\\_00015\]](#page-11-3) ARTI Hooks shall follow a fixed format

[\[RS\\_ARTIFO\\_00018\]](#page-12-2) ARTI Hooks shall provide the name of the event [\[RS\\_ARTIFO\\_00019\]](#page-13-1) ARTI Hooks shall provide parameters for the event

**Number Heading**

support of AUTOSAR Components