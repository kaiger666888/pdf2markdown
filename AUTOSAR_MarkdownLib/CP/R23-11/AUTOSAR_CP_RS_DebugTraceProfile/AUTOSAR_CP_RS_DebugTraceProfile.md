Requirements on Debugging,

AUTOSAR Components

• No content changes

Tracing

valid

published

• Initial release

1 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

requirements

• No content changes

• Added requirements for tracing

• Added functional requirements on

• Adjusted spec items to module name

• Changed document status from draft to

• Changed Document Status from Final to

• Removed some superfluous

runnables, schedulables, VFB tracing hooks and BSW module entries/exits.

**Document Change History**

Tracing and Profiling support of

**Document Title**

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 916

support of AUTOSAR Components

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

support of AUTOSAR Components

[1 Scope of Document](#page-3-0) 4

[2 Conventions used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-21-0) 22

[6 References](#page-22-0) 23

[A Change history of AUTOSAR traceable items](#page-23-0) 24

[lease R22-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.1.1 Added Requirements in R22-11](#page-23-2) . . . . . . . . . . . . . . . . . 24 [A.1.2 Changed Requirements in R22-11](#page-23-3) . . . . . . . . . . . . . . . . 24 [A.1.3 Deleted Requirements in R22-11](#page-23-4) . . . . . . . . . . . . . . . . . 24

[lease R23-11](#page-23-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.2.1 Added Requirements in R23-11](#page-23-6) . . . . . . . . . . . . . . . . . 24 [A.2.2 Changed Requirements in R23-11](#page-23-7) . . . . . . . . . . . . . . . . 24 [A.2.3 Deleted Requirements in R23-11](#page-23-8) . . . . . . . . . . . . . . . . . 24

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-23-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-23-5)

3 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements on Tracing](#page-6-2) . . . . . . . . . . . . . . . . . . . . 7 [4.3 Functional Requirements on ARTI Template](#page-10-0) . . . . . . . . . . . . . . . . 11 [4.4 Functional Requirements on ARTI Description](#page-13-0) . . . . . . . . . . . . . . . 14 [4.5 Functional Requirements regarding locating](#page-15-0) . . . . . . . . . . . . . . . . 16 [4.6 Default Error Tracer \(DET\)](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17

**Contents**

support of AUTOSAR Components

This document refines the requirements specified in Foundation [\[1\]](#page-22-1). It focuses on requirements special to the Classic Platform of AUTOSAR. See also chapter "Scope

4 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-3-0"></span>**1 Scope of Document**

of Document" of [\[1\]](#page-22-1).

support of AUTOSAR Components

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[2\]](#page-22-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[2\]](#page-22-2), chapter Support

5 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-4-0"></span>**2 Conventions used**

Traceability.

for Traceability.

support of AUTOSAR Components

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[3\]](#page-22-3).

ARTI AUTOSAR Run Time Interface

**Abbreviation / Acronym: Description:**

OS Operating System SWC Software Component

The glossary below includes acronyms and abbreviations relevant to this document

**Table 3.1: Acronyms and Abbreviations**

6 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

support of AUTOSAR Components

<span id="page-6-0"></span>**4 Requirements Specification**

<span id="page-6-2"></span>**4.2 Functional Requirements on Tracing**

in Classic Platform.

tional Overview" of [\[1\]](#page-22-1).

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Supporting Material:*

-

-

*Supporting Material:*

**states** d

<span id="page-6-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define the ARTI extensions

This document refines the requirements specified in the Foundation [\[1\]](#page-22-1). It focuses on requirements special to the Classic Platform of AUTOSAR. See also chapter "Func-

<span id="page-6-3"></span>**[RS\_Arti\_00029] AUTOSAR shall support recording timing events of application**

*Description:* AUTOSAR shall support the recording and tracing of application state changes. *Rationale:* Provide a standardized way to trace timing events on application state changes to ensure tool compatibility and compatibility to TIMEX.

<span id="page-6-4"></span>**[RS\_Arti\_00030] AUTOSAR shall support recording timing events of tasks** d

*Description:* AUTOSAR shall support the recording and tracing of task state changes. *Rationale:* Provide a standardized way to trace timing events on task state changes to ensure tool compatibility and compatibility to TIMEX.

7 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Use Case:* Add a trace instrumentation to application state changes.

*Use Case:* Add a trace instrumentation to task state changes.

support of AUTOSAR Components

<span id="page-7-0"></span>**[RS\_Arti\_00031] AUTOSAR shall support recording timing events of category 2**

*Description:* AUTOSAR shall support the recording and tracing of category 2 interrupt state

*Rationale:* Provide a standardized way to trace timing events on category 2 interrupt state changes to ensure tool compatibility and compatibility to TIMEX.

<span id="page-7-1"></span>**[RS\_Arti\_00032] AUTOSAR shall support recording timing events of service calls**

*Description:* AUTOSAR shall support the recording and tracing of service call entries and

*Rationale:* Provide a standardized way to trace timing events on service call entries and exits to ensure tool compatibility and compatibility to TIMEX.

<span id="page-7-2"></span>**[RS\_Arti\_00033] AUTOSAR shall support recording timing events of spinlock**

*Description:* AUTOSAR shall support the recording and tracing of spinlock state changes. *Rationale:* Provide a standardized way to trace timing events on spinlock state changes to ensure tool compatibility and compatibility to TIMEX.

<span id="page-7-3"></span>**[RS\_Arti\_00034] AUTOSAR shall support recording timing events of protection**

5

8 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Description:* AUTOSAR shall support the recording and tracing of protection hooks. *Rationale:* Provide a standardized way to trace timing events on protection hooks to

*Use Case:* Add a trace instrumentation to category 2 interrupt state changes.

**interrupt states** d

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Supporting Material:*

**hooks** d

*Supporting Material:*

**states** d

*Supporting Material:*

d

changes.

-

exits.

-

-

*Use Case:* Add a trace instrumentation to service calls.

*Use Case:* Add a trace instrumentation to spinlock state changes.

ensure tool compatibility.

support of AUTOSAR Components

4

<span id="page-8-1"></span>**[RS\_Arti\_00035] AUTOSAR shall support tracing of arbitrary intervals between a**

<span id="page-8-2"></span>**[RS\_Arti\_00036] AUTOSAR shall support tracing of arbitrary intervals between a**

*Description:* The tracing of arbitrary intervals between a start and several stop events shall be supported, with the aim to provide insides to a dataflow.

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

<span id="page-8-0"></span>**[RS\_Arti\_00037] AUTOSAR shall support tracing of arbitrary values** d

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

9 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Use Case:* Add user defined instrumentation to software components.

*Description:* The tracing of arbitrary values shall be supported.

*Use Case:* Add user defined instrumentation to software components.

*Description:* The tracing of arbitrary intervals between a start and a stop event shall be

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

*Use Case:* Add user defined instrumentation to software components.

*Use Case:* Add a trace instrumentation to protection hooks.

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**start and a stop event** d

-

supported.

-

**start and several stop events** d

-

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

*Supporting Material:*

support of AUTOSAR Components

<span id="page-9-1"></span>**[RS\_Arti\_00038] AUTOSAR shall support tracing of category 1 interrupts.** d

*Description:* AUTOSAR shall support the recording and tracing of category 1 interrupts. *Rationale:* Provide a standardized way to trace timing events on category 1 interrupts to ensure tool compatibility and compatibility to TIMEX.

<span id="page-9-2"></span>**[RS\_Arti\_00039] AUTOSAR shall support recording timing events of runnable**

*Description:* AUTOSAR shall support recording and tracing of runnable entities state

*Rationale:* Provide standardized way to trace timing events on runnable entities state

*Use Case:* Add a trace instrumentation to runnable entities state changes.

changes to ensure tool compatibility and compatibility with TIMEX.

<span id="page-9-3"></span>**[RS\_Arti\_00040] AUTOSAR shall support recording timing events of schedulable**

*Description:* AUTOSAR shall support recording and tracing of schedulable entities state

*Rationale:* Provide standardized way to trace timing events on schedulable entities state

<span id="page-9-0"></span>**[RS\_Arti\_00041] AUTOSAR shall support recording events from the standardized**

*Description:* AUTOSAR shall support recording events from the standardized VFB tracing

5

10 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Rationale:* Provide a standarized way to support the VFB tracing interface with ARTI.

*Use Case:* Add a trace instrumentation to schedulable entities state changes.

changes to ensure tool compatibility and compatibility with TIMEX.

*Use Case:* Add a trace instrumentation to category 1 interrupts.

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

**VFB tracing interface.** d

*Supporting Material:*

*Supporting Material:*

**entities.** d

-

changes.

changes.

interface.

*Dependencies:* [SRS\_Rte\_00045]

-

-

*Supporting Material:*

**entities.** d

support of AUTOSAR Components

4

<span id="page-10-2"></span>**[RS\_Arti\_00042] AUTOSAR shall support tracing of entries and exits of BSW**

*Description:* AUTOSAR shall support recording and tracing of entry and exit events of BSW

*Rationale:* Provide a standardized way to trace timing events on BSW entries and exits to

<span id="page-10-1"></span>**[RS\_Arti\_00001] The ARTI template shall support core specific ARTI additions** d

*Use Case:* Debuggers and Tracing tools need specific core related information to display

11 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

ARTI needs core specific evaluations. The Template shall define a "class" to define additional parameters to cores as well as an "instance" to define values of specific cores. The core instance shall include a reference to the core

*Description:* The ARTI template shall define a mechanism to allow core specific ARTI

*Use Case:* Add ARTI trace instrumentation to VFB tracing events.

*Supporting Material:*

**modules.** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

-

c*[\(RS\\_Main\\_00340,](#page-21-3) [RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* [SRS\_Rte\_00045]

-

modules.

ensure tool compatibility.

*Use Case:* Add a trace instrumentation to BSW module API functions.

<span id="page-10-0"></span>**4.3 Functional Requirements on ARTI Template**

This chapter defines the requirements on the ARTI template.

definition in the EcuC description.

and trace the core activity.

parameters.

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

support of AUTOSAR Components

<span id="page-11-0"></span>**[RS\_Arti\_00002] The ARTI template shall support a parameter for the current**

*Description:* The ARTI template shall define a parameter that contains the evaluation for the "current application" that is running on a specific core. *Rationale:* ARTI needs to know which application is running at a core at a specific time.

*Use Case:* Debuggers and Tracing tools need to know the current application to display

<span id="page-11-1"></span>**[RS\_Arti\_00003] The ARTI template shall support a parameter for the current**

*Description:* The ARTI template shall define a parameter that contains the evaluation for the

*Use Case:* Debuggers and Tracing tools need to know the current task to display and trace

<span id="page-11-2"></span>**[RS\_Arti\_00004] The ARTI template shall support a parameter for the last error** d

*Description:* The ARTI template shall define a parameter that contains the evaluation for the

*Use Case:* Debuggers and Tracing tools need to know the last error to display and trace

12 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

"last error" that happened on a specific core.

*Rationale:* ARTI needs to know which error happened at a core at a specific time.

"current task" that is running on a specific core. *Rationale:* ARTI needs to know which task is running at a core at a specific time.

and trace the core activity.

**application** d

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**task** d

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-10-1)

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-10-1)

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-10-1)

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

the core activity.

the core activity.

support of AUTOSAR Components

<span id="page-12-0"></span>**[RS\_Arti\_00005] The ARTI template shall support OS specific ARTI additions** d

*Use Case:* Debuggers and Tracing tools need specific OS related information to display

<span id="page-12-1"></span>**[RS\_Arti\_00007] The ARTI template shall support task specific ARTI additions** d

*Use Case:* Debuggers and Tracing tools need specific task related information to display

<span id="page-12-2"></span>**[RS\_Arti\_00008] The ARTI template shall support SWC specific ARTI additions** d

*Use Case:* Debuggers and Tracing tools need specific SWC related information to display

13 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Description:* The ARTI template shall define a mechanism to allow SWC specific ARTI

SWC definition in the EcuC description.

and trace the SWC activity.

*Description:* The ARTI template shall define a mechanism to allow task specific ARTI

ARTI needs OS specific evaluations. The Template shall define a "class" to define additional parameters to an OS as well as an "instance" to define values of the OS. The OS instance shall include a reference to the OS definition in the

ARTI needs task specific evaluations. The Template shall define a "class" to define additional parameters to a task as well as an "instance" to define values of the task. The task instance shall include a reference to the task definition in

ARTI needs SWC specific evaluations. The Template shall define an "instance" to define values of an SWC. The SWC instance shall include a reference to the

*Description:* The ARTI template shall define a mechanism to allow OS specific ARTI

parameters.

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

parameters.

parameters.

the EcuC description.

and trace the task activity.

EcuC description.

and trace the OS activity.

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

support of AUTOSAR Components

<span id="page-13-0"></span>**4.4 Functional Requirements on ARTI Description**

<span id="page-13-1"></span>**[RS\_Arti\_00009] The ARTI description shall include a core class definition.** d

*Description:* Additional parameters to a core are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of a core class used by this

<span id="page-13-2"></span>**[RS\_Arti\_00011] The ARTI description for a core class shall include a "current**

*Description:* A core class shall include a reference to a parameter definition that defines how

<span id="page-13-3"></span>**[RS\_Arti\_00012] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to a core are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

14 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

of a specific core used by this implementation.

*Use Case:* Evaluating the parameter values of a core for debugging and tracing.

*Rationale:* An ARTI consuming tool needs to know how to interpret the values for a

"current task", used by this implementation.

a specific value of the "current task" parameter should be interpreted.

This chapter defines the requirements on the ARTI description.

ARTI Template.

implementation.

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* [\[RS\\_Arti\\_00009\]](#page-13-1)

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* [\[RS\\_Arti\\_00009\]](#page-13-1)

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

*Use Case:* Evaluating the form of display for cores.

**task" reference to the interpret the parameter value** d

*Use Case:* Defining the display for "current task".

following the ARTI Template.

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**cores of the ECU.** d

support of AUTOSAR Components

<span id="page-14-2"></span>**[RS\_Arti\_00014] The ARTI description for a core instance shall include a "current**

*Description:* A core instance shall include a reference to a parameter value that defines how

to evaluate value of the "current task" parameter.

"current task", used by this implementation.

*Use Case:* Evaluating the parameter value of "current task" of a specific core.

*Rationale:* An ARTI consuming tool needs to know how to evaluate the values for a

<span id="page-14-0"></span>**[RS\_Arti\_00016] The ARTI description shall include an OS class definition.** d

*Description:* Additional parameters to an OS are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of an OS class used by this

<span id="page-14-3"></span>**[RS\_Arti\_00018] The ARTI description shall include an instance definition for the**

*Description:* Additional parameter values to an OS are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

of a specific OS used by this implementation.

*Use Case:* Evaluating the parameter values of an OS for debugging and tracing.

<span id="page-14-1"></span>**[RS\_Arti\_00022] The ARTI description shall include a task class definition.** d

*Description:* Additional parameters to a task are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of a task class used by this

5

15 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

**task" reference to evaluate the parameter value** d

*Dependencies:* [\[RS\\_Arti\\_00011\]](#page-13-2), [\[RS\\_Arti\\_00012\]](#page-13-3)

ARTI Template.

implementation.

*Use Case:* Evaluating the form of display for cores.

following the ARTI Template.

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* [\[RS\\_Arti\\_00016\]](#page-14-0)

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

ARTI Template.

implementation.

*Supporting Material:*

*Dependencies:* –

**OS of the ECU.** d

*Supporting Material:*

*Supporting Material:*

support of AUTOSAR Components

4

<span id="page-15-1"></span>**[RS\_Arti\_00023] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to a task are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-15-2"></span>**[RS\_Arti\_00025] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to an SWC are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

The requirements in this section are related to how code is located in the ECU memory.

16 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

of a specific SWC used by this implementation.

*Use Case:* Evaluating the parameter values of an SWC for debugging and tracing.

of a specific task used by this implementation.

*Use Case:* Evaluating the parameter values of a task for debugging and tracing.

*Dependencies:* –

**tasks of the ECU.** d

*Supporting Material:*

*Supporting Material:*

**SWCs of the ECU.** d

*Dependencies:* -

*Supporting Material:*

*Use Case:* Evaluating the form of display for task.

following the ARTI Template.

following the ARTI Template.

<span id="page-15-0"></span>**4.5 Functional Requirements regarding locating**

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

*Dependencies:* [\[RS\\_Arti\\_00022\]](#page-14-1)

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

-

c*[\(RS\\_Main\\_01025,](#page-21-2) [RS\\_Main\\_01026\)](#page-21-1)*

support of AUTOSAR Components

<span id="page-16-3"></span>**[RS\_Arti\_00028]**{DRAFT} **The locating process shall allow grouping of "trace-**

non-intrusive tracing would be supported.

*Use Case:* Highly efficient tracing of tasks, runnables, functions belonging to dedicated

<span id="page-16-2"></span>**[RS\_Arti\_04090] A configurable list of error report receivers shall be provided** d

*Description:* The Default Error Tracer shall support a configurable list of functions for fan-out

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-16-1"></span>**[RS\_Arti\_04086] Report errors shall contain a dedicated set of information** d

which the error has been detected and the error ID itself. 5

17 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

Error reports, which the Default Error Tracer receives, shall consist of the ID of the reporting module, the ID of reporting instance, the ID of the API service in

of received error reports. This list can be empty. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298).

Many processors support instruction tracing ("flow-tracing") which consumes high band-width and also special versions of the processor (cf. Infineon AURIX

instruction traces provide far more details than necessary. So for tracing tasks, runnables, etc. instruction tracing is not the right method. More and more processors allow efficient tracing (without any software instrumentation) on a function level as long as the functions to trace are located in the same memory region (in which no other function must be located). Runnables and typically also tasks are implemented as functions so when AUTOSAR offered a way to group all tasks and runnables into memory regions of their own, such efficient

Processors which support non-intrusive high-level tracing need objects to trace ("traceables") such as tasks, runnables, etc. to be located "together" in a

emulation device). When looking at e.g. the level of tasks or runnables,

**ables" into separate memory regions.** d

memory-region.

SW-Cs etc.

-

<span id="page-16-0"></span>**4.6 Default Error Tracer (DET)**

–

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-21-1)*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-21-4)*

*Supporting Material:*

*Description:*

support of AUTOSAR Components

4 *Rationale:* For optimal support of the error tracing some tracing information is necessary.

<span id="page-17-0"></span>**[RS\_Arti\_04087] The Default Error Tracer shall provide a development error re-**

*Rationale:* It shall be possible to perform error tracing during development of applications.

<span id="page-17-1"></span>**[RS\_Arti\_04089] The DET module shall support fan-out of received error reports**

*Description:* The Default Error Tracer shall forward each received error report by calling each element of a configurable list of functions. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298)

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

18 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

During software development phase a applictaion has received an unexpected response by a BSW module. By generating a development error and reporting

*Description:* The Default Error Tracer shall be accessible by applications to report

it to the DET, configuration errors can be detected.

location of the error source will be supported.

During software development phase a BSW module has been called using wrong parameters. Due to communication of some tracing information the

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

d

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-21-4)*

**port reception service** d

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-21-4)*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-21-4)*

*Supporting Material:*

–

–

–

development error.

support of AUTOSAR Components

<span id="page-18-0"></span>**[RS\_Arti\_04085] The Default Error Tracer shall provide an interface to receive**

*Description:* The Default Error Tracer shall provide an interface to get a development error

During software development phase a BSW module has been called using wrong parameters. By generating a development error and reporting it to the

The DET receives trace events from errors from the BSW and application during debugging time. If a DLT module exists, these events should be forwarded to the DLT to collect logs and traces only in one instance.

• A debugging scenario, an application or BSW Module uses the DET

• The DLT turns these events in the DLT format and sends it over the debugging interface, together with all the other logs and traces

<span id="page-18-2"></span>**[RS\_Arti\_04143] The Default Error Tracer shall provide an interface to receive**

5

19 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

to allow continuation of intended program flow.

continue appropriate in a deterministic manner.

The Default Error Tracer shall provide an interface to get a runtime error report, issued by BSW modules. The Default Error Tracer returns to the caller in order

An interface will be needed to enable handling of runtime errors, caused by seldom occurring systematic faults. The caller will handle the error and

To have an overview of all log, trace and error messages and to set all of them in the correct context, it is important to have all these messages and events in one list (context). Also it is not practicable to use more than one mechanism to report errors, logs and traces to a debugging interface. So all these sources

*Rationale:* An interface will be needed to enable handling of development errors

<span id="page-18-1"></span>**[RS\_Arti\_04101] The DET module shall forward its trace events to the DLT** d

• This error is forwarded by the DET to the DLT

DET, configuration errors can be detected.

should be routed to the DLT.

interface to trace an error

**error reports** d

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-21-4)*

**runtime error reports** d

–

*AppliesTo:* CP *Dependencies:* –

report.

–

c*[\(RS\\_Main\\_00011,](#page-21-4) [RS\\_Main\\_00100\)](#page-21-5)*

support of AUTOSAR Components

4 *Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-19-0"></span>**[RS\_Arti\_04144] The Default Error Tracer shall provide an interface to receive**

to allow continuation of intended program flow.

seldom occurring transient hardware faults.

*Rationale:* An interface will be needed to enable handling of transient faults, caused by

• CAN controller goes offline due to bit-flip in its control register

<span id="page-19-1"></span>**[RS\_Arti\_04145] The Default Error Tracer shall forward received runtime error**

order to allow continuation of intended program flow. *Rationale:* Integrator shall be able to recognize runtime errors and to handle in an

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

20 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

• Peripheral action lasts accidentally longer than expected (and specified)

The Default Error Tracer shall propagate all received runtime error reports using configurable callout. The received callout return value shall be returned to the reporter of the runtime error. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in

The Default Error Tracer shall provide an interface to get a transient fault report, issued by BSW modules. The Default Error Tracer returns to the caller in order

*AppliesTo:* CP *Dependencies:* –

**transient fault reports** d

–

c*[\(RS\\_Main\\_00011,](#page-21-4) [RS\\_Main\\_00100\)](#page-21-5)*

–

c*[\(RS\\_Main\\_00011,](#page-21-4) [RS\\_Main\\_00100\)](#page-21-5)*

–

c*[\(RS\\_Main\\_00011,](#page-21-4) [RS\\_Main\\_00100\)](#page-21-5)*

**reports to configured integrator code** d

appropriate manner.

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

*AppliesTo:* CP *Dependencies:* –

support of AUTOSAR Components

<span id="page-20-0"></span>**[RS\_Arti\_04146] The Default Error Tracer shall forward received transient fault**

allow continuation of intended program flow.

*Rationale:* Integrator shall be able to recognize transient faults and to handle in an appropriate manner and to advice the reporter.

21 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

The Default Error Tracer shall propagate all received transient fault report using configurable callout. The received callout return value shall be returned to the reporter of the transient fault. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in order to

• CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall re-initialize the CAN controller. • CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall treat offline state of CAN controller as

**reports to configured integrator code** d

intended.

–

c*[\(RS\\_Main\\_00011,](#page-21-4) [RS\\_Main\\_00100\)](#page-21-5)*

*Description:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

support of AUTOSAR Components

The following table references the features specified in [\[4\]](#page-22-4) and links to the fulfillments

<span id="page-21-4"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_Arti\\_04085\]](#page-18-0) [\[RS\\_Arti\\_04086\]](#page-16-1) [\[RS\\_Arti\\_04087\]](#page-17-0)

**Table 5.1: RequirementsTracing**

22 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-21-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

continuous timing requirement

of software on the target and onboard

profiling on the target and onboard

<span id="page-21-5"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

analysis

<span id="page-21-2"></span>**[RS\_Main\_01025]** AUTOSAR shall support debugging

<span id="page-21-1"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

<span id="page-21-3"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

of these.

support of AUTOSAR Components

[\[RS\\_Arti\\_04089\]](#page-17-1) [\[RS\\_Arti\\_04090\]](#page-16-2) [\[RS\\_Arti\\_04101\]](#page-18-1) [\[RS\\_Arti\\_04143\]](#page-18-2) [\[RS\\_Arti\\_04144\]](#page-19-0) [\[RS\\_Arti\\_04145\]](#page-19-1)

[\[RS\\_Arti\\_04085\]](#page-18-0) [\[RS\\_Arti\\_04143\]](#page-18-2) [\[RS\\_Arti\\_04144\]](#page-19-0)

[\[RS\\_Arti\\_00001\]](#page-10-1) [\[RS\\_Arti\\_00002\]](#page-11-0) [\[RS\\_Arti\\_00003\]](#page-11-1) [\[RS\\_Arti\\_00004\]](#page-11-2) [\[RS\\_Arti\\_00005\]](#page-12-0) [\[RS\\_Arti\\_00007\]](#page-12-1) [\[RS\\_Arti\\_00008\]](#page-12-2) [\[RS\\_Arti\\_00009\]](#page-13-1) [\[RS\\_Arti\\_00011\]](#page-13-2) [\[RS\\_Arti\\_00012\]](#page-13-3) [\[RS\\_Arti\\_00014\]](#page-14-2) [\[RS\\_Arti\\_00016\]](#page-14-0) [\[RS\\_Arti\\_00018\]](#page-14-3) [\[RS\\_Arti\\_00022\]](#page-14-1) [\[RS\\_Arti\\_00023\]](#page-15-1)

[\[RS\\_Arti\\_00001\]](#page-10-1) [\[RS\\_Arti\\_00002\]](#page-11-0) [\[RS\\_Arti\\_00003\]](#page-11-1) [\[RS\\_Arti\\_00004\]](#page-11-2) [\[RS\\_Arti\\_00005\]](#page-12-0) [\[RS\\_Arti\\_00007\]](#page-12-1) [\[RS\\_Arti\\_00008\]](#page-12-2) [\[RS\\_Arti\\_00009\]](#page-13-1) [\[RS\\_Arti\\_00011\]](#page-13-2) [\[RS\\_Arti\\_00012\]](#page-13-3) [\[RS\\_Arti\\_00014\]](#page-14-2) [\[RS\\_Arti\\_00016\]](#page-14-0) [\[RS\\_Arti\\_00018\]](#page-14-3) [\[RS\\_Arti\\_00022\]](#page-14-1) [\[RS\\_Arti\\_00023\]](#page-15-1) [\[RS\\_Arti\\_00025\]](#page-15-2) [\[RS\\_Arti\\_00028\]](#page-16-3) [\[RS\\_Arti\\_00029\]](#page-6-3) [\[RS\\_Arti\\_00030\]](#page-6-4) [\[RS\\_Arti\\_00031\]](#page-7-0) [\[RS\\_Arti\\_00032\]](#page-7-1) [\[RS\\_Arti\\_00033\]](#page-7-2) [\[RS\\_Arti\\_00034\]](#page-7-3) [\[RS\\_Arti\\_00035\]](#page-8-1) [\[RS\\_Arti\\_00036\]](#page-8-2) [\[RS\\_Arti\\_00037\]](#page-8-0) [\[RS\\_Arti\\_00038\]](#page-9-1) [\[RS\\_Arti\\_00039\]](#page-9-2) [\[RS\\_Arti\\_00040\]](#page-9-3) [\[RS\\_Arti\\_00041\]](#page-9-0)

[\[RS\\_Arti\\_04145\]](#page-19-1) [\[RS\\_Arti\\_04146\]](#page-20-0)

[\[RS\\_Arti\\_00025\]](#page-15-2) [\[RS\\_Arti\\_00037\]](#page-8-0)

[\[RS\\_Arti\\_04146\]](#page-20-0)

[\[RS\\_Arti\\_00041\]](#page-9-0)

[\[RS\\_Arti\\_00042\]](#page-10-2)

<span id="page-22-1"></span>[1] Requirements on Debugging, Tracing and Profiling support of AUTOSAR Compo-

23 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-22-0"></span>**6 References**

<span id="page-22-2"></span>[2] Standardization Template

<span id="page-22-4"></span>[4] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_RS\_DebugTraceProfile

AUTOSAR\_FO\_TPS\_StandardizationTemplate

nents

<span id="page-22-3"></span>[3] Glossary

support of AUTOSAR Components

<span id="page-23-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R22-11**

interface.

<span id="page-23-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-23-4"></span>**A.1.3 Deleted Requirements in R22-11**

**AUTOSAR Release R23-11**

<span id="page-23-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-23-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-23-8"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-23-2"></span>**A.1.1 Added Requirements in R22-11**

**Number Heading**

[\[RS\\_Arti\\_00041\]](#page-9-0)

none

none

none

none

none

<span id="page-23-1"></span>**A.1 Traceable item history of this document according to**

[\[RS\\_Arti\\_00039\]](#page-9-2) AUTOSAR shall support recording timing events of runnable entities. [\[RS\\_Arti\\_00040\]](#page-9-3) AUTOSAR shall support recording timing events of schedulable entities.

[\[RS\\_Arti\\_00042\]](#page-10-2) AUTOSAR shall support tracing of entries and exits of BSW modules.

**Table A.1: Added Requirements in R22-11**

<span id="page-23-5"></span>**A.2 Traceable item history of this document according to**

24 of 24 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

AUTOSAR shall support recording events from the standardized VFB tracing

support of AUTOSAR Components