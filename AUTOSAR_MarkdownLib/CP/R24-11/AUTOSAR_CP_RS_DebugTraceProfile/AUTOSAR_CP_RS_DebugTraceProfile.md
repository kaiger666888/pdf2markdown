Requirements on Debugging,

AUTOSAR Components

**Document Change History**

Tracing and Profiling support of

• Removal of "transient faults"

• Added requirements for tracing

• Added functional requirements on

• Adjusted spec items to module name

• Changed document status from draft to

• Changed Document Status from Final to

• Removed some superfluous

runnables, schedulables, VFB tracing hooks and BSW module entries/exits.

• No content changes

Tracing

valid

published

• Initial release

1 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

requirements

• No content changes

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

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

2 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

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

[5 Requirements Tracing](#page-23-0) 24

[6 References](#page-24-0) 25

[A Change history of AUTOSAR traceable items](#page-25-0) 26

[lease R22-11](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.1.1 Added Requirements in R22-11](#page-25-2) . . . . . . . . . . . . . . . . . 26 [A.1.2 Changed Requirements in R22-11](#page-25-3) . . . . . . . . . . . . . . . . 26 [A.1.3 Deleted Requirements in R22-11](#page-25-4) . . . . . . . . . . . . . . . . . 26

[lease R23-11](#page-25-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.2.1 Added Requirements in R23-11](#page-25-6) . . . . . . . . . . . . . . . . . 26 [A.2.2 Changed Requirements in R23-11](#page-25-7) . . . . . . . . . . . . . . . . 26 [A.2.3 Deleted Requirements in R23-11](#page-25-8) . . . . . . . . . . . . . . . . . 26

[lease R24-11](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.3.1 Added Requirements in R24-11](#page-26-1) . . . . . . . . . . . . . . . . . 27 [A.3.2 Changed Requirements in R24-11](#page-26-2) . . . . . . . . . . . . . . . . 27 [A.3.3 Deleted Requirements in R24-11](#page-26-3) . . . . . . . . . . . . . . . . . 27

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-25-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-25-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-26-0)

3 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements on Tracing](#page-6-2) . . . . . . . . . . . . . . . . . . . . 7 [4.3 Functional Requirements on ARTI Template](#page-11-0) . . . . . . . . . . . . . . . . 12 [4.4 Functional Requirements on ARTI Description](#page-14-0) . . . . . . . . . . . . . . . 15 [4.5 Functional Requirements regarding locating](#page-18-0) . . . . . . . . . . . . . . . . 19 [4.6 Default Error Tracer \(DET\)](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

support of AUTOSAR Components

This document refines the requirements specified in Foundation [\[1\]](#page-24-1). It focuses on requirements special to the Classic Platform of AUTOSAR. See also chapter "Scope

4 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-3-0"></span>**1 Scope of Document**

of Document" of [\[1\]](#page-24-1).

support of AUTOSAR Components

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-4-0"></span>**2 Conventions used**

([\[2\]](#page-24-2)).

Traceability ([\[2\]](#page-24-2)).

support of AUTOSAR Components

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[3\]](#page-24-3).

ARTI AUTOSAR Run Time Interface

**Abbreviation / Acronym: Description:**

OS Operating System SWC Software Component

The glossary below includes acronyms and abbreviations relevant to this document

**Table 3.1: Acronyms and Abbreviations**

6 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

support of AUTOSAR Components

<span id="page-6-0"></span>**4 Requirements Specification**

<span id="page-6-2"></span>**4.2 Functional Requirements on Tracing**

in Classic Platform.

tional Overview" of [\[1\]](#page-24-1).

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**states**

d

c

d

c

<span id="page-6-1"></span>**4.1 Functional Overview**

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

This chapter describes all requirements driving the work to define the ARTI extensions

This document refines the requirements specified in the Foundation [\[1\]](#page-24-1). It focuses on requirements special to the Classic Platform of AUTOSAR. See also chapter "Func-

<span id="page-6-3"></span>**[RS\_Arti\_00029] AUTOSAR shall support recording timing events of application**

*Description:* AUTOSAR shall support the recording and tracing of application state changes. *Rationale:* Provide a standardized way to trace timing events on application state changes to ensure tool compatibility and compatibility to TIMEX.

<span id="page-6-4"></span>**[RS\_Arti\_00030] AUTOSAR shall support recording timing events of tasks**

*Description:* AUTOSAR shall support the recording and tracing of task state changes. *Rationale:* Provide a standardized way to trace timing events on task state changes to ensure tool compatibility and compatibility to TIMEX.

7 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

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

8 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Use Case:* Add a trace instrumentation to spinlock state changes.

*Use Case:* Add a trace instrumentation to category 2 interrupt state changes.

**interrupt states**

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

d

c

d

c

d

c

**states**

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

exits.

-

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

*Use Case:* Add a trace instrumentation to service calls.

changes.

support of AUTOSAR Components

<span id="page-8-0"></span>**[RS\_Arti\_00034] AUTOSAR shall support recording timing events of protection**

<span id="page-8-1"></span>**[RS\_Arti\_00035] AUTOSAR shall support tracing of arbitrary intervals between a**

*Description:* The tracing of arbitrary intervals between a start and a stop event shall be

<span id="page-8-2"></span>**[RS\_Arti\_00036] AUTOSAR shall support tracing of arbitrary intervals between a**

*Description:* The tracing of arbitrary intervals between a start and several stop events shall be supported, with the aim to provide insides to a dataflow.

9 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

*Use Case:* Add user defined instrumentation to software components.

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

*Use Case:* Add user defined instrumentation to software components.

*Description:* AUTOSAR shall support the recording and tracing of protection hooks. *Rationale:* Provide a standardized way to trace timing events on protection hooks to

ensure tool compatibility.

*Use Case:* Add a trace instrumentation to protection hooks.

**hooks**

*Dependencies:* –

**start and a stop event**

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

d

c

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

**start and several stop events**

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

supported.

support of AUTOSAR Components

<span id="page-9-0"></span>**[RS\_Arti\_00037] AUTOSAR shall support tracing of arbitrary values**

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

<span id="page-9-1"></span>**[RS\_Arti\_00038] AUTOSAR shall support tracing of category 1 interrupts.**

*Description:* AUTOSAR shall support the recording and tracing of category 1 interrupts. *Rationale:* Provide a standardized way to trace timing events on category 1 interrupts to ensure tool compatibility and compatibility to TIMEX.

<span id="page-9-2"></span>**[RS\_Arti\_00039] AUTOSAR shall support recording timing events of runnable**

*Description:* AUTOSAR shall support recording and tracing of runnable entities state

*Rationale:* Provide standardized way to trace timing events on runnable entities state

*Use Case:* Add a trace instrumentation to runnable entities state changes.

changes to ensure tool compatibility and compatibility with TIMEX.

10 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

*Description:* The tracing of arbitrary values shall be supported.

*Use Case:* Add user defined instrumentation to software components.

*Use Case:* Add a trace instrumentation to category 1 interrupts.

d

c

d

c

d

c

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**entities.**

-

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

changes.

*Supporting Material:*

support of AUTOSAR Components

<span id="page-10-1"></span>**[RS\_Arti\_00040] AUTOSAR shall support recording timing events of schedulable**

*Description:* AUTOSAR shall support recording and tracing of schedulable entities state

*Rationale:* Provide standardized way to trace timing events on schedulable entities state

<span id="page-10-0"></span>**[RS\_Arti\_00041] AUTOSAR shall support recording events from the standardized**

*Description:* AUTOSAR shall support recording events from the standardized VFB tracing

<span id="page-10-2"></span>**[RS\_Arti\_00042] AUTOSAR shall support tracing of entries and exits of BSW**

*Description:* AUTOSAR shall support recording and tracing of entry and exit events of BSW

*Rationale:* Provide a standardized way to trace timing events on BSW entries and exits to

5

11 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Rationale:* Provide a standarized way to support the VFB tracing interface with ARTI.

*Use Case:* Add a trace instrumentation to schedulable entities state changes.

changes to ensure tool compatibility and compatibility with TIMEX.

**entities.**

*Dependencies:* –

**VFB tracing interface.**

*Supporting Material:*

*Supporting Material:*

**modules.**

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

-

changes.

*Upstream requirements:* [RS\\_Main\\_00340,](#page-23-3) [RS\\_Main\\_01026](#page-23-1)

*Use Case:* Add ARTI trace instrumentation to VFB tracing events.

interface.

*Dependencies:* [SRS\_Rte\_00045]

-

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

*Dependencies:* [SRS\_Rte\_00045]

modules.

ensure tool compatibility.

*Use Case:* Add a trace instrumentation to BSW module API functions.

support of AUTOSAR Components

4

<span id="page-11-1"></span>**[RS\_Arti\_00001] The ARTI template shall support core specific ARTI additions**

*Description:* The ARTI template shall define a mechanism to allow core specific ARTI

*Use Case:* Debuggers and Tracing tools need specific core related information to display

<span id="page-11-2"></span>**[RS\_Arti\_00002] The ARTI template shall support a parameter for the current**

*Description:* The ARTI template shall define a parameter that contains the evaluation for the "current application" that is running on a specific core. *Rationale:* ARTI needs to know which application is running at a core at a specific time.

*Use Case:* Debuggers and Tracing tools need to know the current application to display

5

12 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

ARTI needs core specific evaluations. The Template shall define a "class" to define additional parameters to cores as well as an "instance" to define values of specific cores. The core instance shall include a reference to the core

<span id="page-11-0"></span>**4.3 Functional Requirements on ARTI Template**

This chapter defines the requirements on the ARTI template.

definition in the EcuC description.

and trace the core activity.

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

and trace the core activity.

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

parameters.

-

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-11-1)

*Supporting Material:*

c

d

c

d

*Rationale:*

*Supporting Material:*

**application**

*Dependencies:* –

-

support of AUTOSAR Components

4

<span id="page-12-0"></span>**[RS\_Arti\_00003] The ARTI template shall support a parameter for the current**

*Description:* The ARTI template shall define a parameter that contains the evaluation for the

*Use Case:* Debuggers and Tracing tools need to know the current task to display and trace

<span id="page-12-1"></span>**[RS\_Arti\_00004] The ARTI template shall support a parameter for the last error**

*Description:* The ARTI template shall define a parameter that contains the evaluation for the

*Use Case:* Debuggers and Tracing tools need to know the last error to display and trace

13 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

"last error" that happened on a specific core.

*Rationale:* ARTI needs to know which error happened at a core at a specific time.

"current task" that is running on a specific core. *Rationale:* ARTI needs to know which task is running at a core at a specific time.

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

**task**

d

c

d

c

-

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-11-1)

-

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-11-1)

-

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

the core activity.

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

the core activity.

support of AUTOSAR Components

<span id="page-13-0"></span>**[RS\_Arti\_00005] The ARTI template shall support OS specific ARTI additions**

*Description:* The ARTI template shall define a mechanism to allow OS specific ARTI

*Use Case:* Debuggers and Tracing tools need specific OS related information to display

<span id="page-13-1"></span>**[RS\_Arti\_00007] The ARTI template shall support task specific ARTI additions**

*Description:* The ARTI template shall define a mechanism to allow task specific ARTI

*Use Case:* Debuggers and Tracing tools need specific task related information to display

14 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

ARTI needs OS specific evaluations. The Template shall define a "class" to define additional parameters to an OS as well as an "instance" to define values of the OS. The OS instance shall include a reference to the OS definition in the

ARTI needs task specific evaluations. The Template shall define a "class" to define additional parameters to a task as well as an "instance" to define values of the task. The task instance shall include a reference to the task definition in

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

parameters.

-

EcuC description.

and trace the OS activity.

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

the EcuC description.

and trace the task activity.

parameters.

-

d

c

d

c

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

support of AUTOSAR Components

<span id="page-14-2"></span>**[RS\_Arti\_00008] The ARTI template shall support SWC specific ARTI additions**

*Description:* The ARTI template shall define a mechanism to allow SWC specific ARTI

*Use Case:* Debuggers and Tracing tools need specific SWC related information to display

<span id="page-14-1"></span>**[RS\_Arti\_00009] The ARTI description shall include a core class definition.**

*Description:* Additional parameters to a core are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of a core class used by this

15 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

SWC definition in the EcuC description.

<span id="page-14-0"></span>**4.4 Functional Requirements on ARTI Description**

This chapter defines the requirements on the ARTI description.

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

ARTI Template.

implementation.

-

*Use Case:* Evaluating the form of display for cores.

and trace the SWC activity.

ARTI needs SWC specific evaluations. The Template shall define an "instance" to define values of an SWC. The SWC instance shall include a reference to the

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

parameters.

-

d

c

d

c

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

support of AUTOSAR Components

<span id="page-15-0"></span>**[RS\_Arti\_00011] The ARTI description for a core class shall include a "current**

*Description:* A core class shall include a reference to a parameter definition that defines how

<span id="page-15-1"></span>**[RS\_Arti\_00012] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to a core are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-15-2"></span>**[RS\_Arti\_00014] The ARTI description for a core instance shall include a "current**

*Description:* A core instance shall include a reference to a parameter value that defines how

5

16 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

to evaluate value of the "current task" parameter.

"current task", used by this implementation.

*Use Case:* Evaluating the parameter value of "current task" of a specific core.

*Rationale:* An ARTI consuming tool needs to know how to evaluate the values for a

of a specific core used by this implementation.

*Use Case:* Evaluating the parameter values of a core for debugging and tracing.

*Rationale:* An ARTI consuming tool needs to know how to interpret the values for a

"current task", used by this implementation.

a specific value of the "current task" parameter should be interpreted.

**task" reference to the interpret the parameter value** *Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

*Use Case:* Defining the display for "current task".

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

**task" reference to evaluate the parameter value** *Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

*Dependencies:* [\[RS\\_Arti\\_00011\]](#page-15-0), [\[RS\\_Arti\\_00012\]](#page-15-1)

following the ARTI Template.

*Dependencies:* [\[RS\\_Arti\\_00009\]](#page-14-1)

*Dependencies:* [\[RS\\_Arti\\_00009\]](#page-14-1)

-

-

d

c

d

c

d

*Supporting Material:*

**cores of the ECU.**

*Supporting Material:*

support of AUTOSAR Components

4

<span id="page-16-0"></span>**[RS\_Arti\_00016] The ARTI description shall include an OS class definition.**

*Description:* Additional parameters to an OS are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of an OS class used by this

<span id="page-16-1"></span>**[RS\_Arti\_00018] The ARTI description shall include an instance definition for the**

*Description:* Additional parameter values to an OS are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

17 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

of a specific OS used by this implementation.

*Use Case:* Evaluating the parameter values of an OS for debugging and tracing.

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

**OS of the ECU.**

*Supporting Material:*

c

d

c

d

c

-

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

ARTI Template.

implementation.

-

*Dependencies:* [\[RS\\_Arti\\_00016\]](#page-16-0)

-

*Use Case:* Evaluating the form of display for cores.

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

following the ARTI Template.

support of AUTOSAR Components

<span id="page-17-0"></span>**[RS\_Arti\_00022] The ARTI description shall include a task class definition.**

*Description:* Additional parameters to a task are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of a task class used by this

<span id="page-17-1"></span>**[RS\_Arti\_00023] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to a task are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-17-2"></span>**[RS\_Arti\_00025] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to an SWC are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

5

18 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

of a specific SWC used by this implementation.

*Use Case:* Evaluating the parameter values of an SWC for debugging and tracing.

of a specific task used by this implementation.

*Use Case:* Evaluating the parameter values of a task for debugging and tracing.

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

ARTI Template.

implementation.

*Use Case:* Evaluating the form of display for task.

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

*Upstream requirements:* [RS\\_Main\\_01025,](#page-23-2) [RS\\_Main\\_01026](#page-23-1)

following the ARTI Template.

following the ARTI Template.

-

*Dependencies:* [\[RS\\_Arti\\_00022\]](#page-17-0)

-

d

c

d

c

d

*Dependencies:* –

**tasks of the ECU.**

*Supporting Material:*

**SWCs of the ECU.**

*Dependencies:* -

*Supporting Material:*

support of AUTOSAR Components

4

The requirements in this section are related to how code is located in the ECU memory.

*Description:* The locating process shall allow grouping of traceable functions to be located in

19 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

Many processors support instruction tracing ("program flow trace") without any software instrumentation. Tracing everything consumes high band-width and trace memory, whereas the user usually only is interested in a subset of functions. Most processors allow efficient tracing on a function level as long as the functions to trace are located in the same memory region (in which no other function must be located). Runnables and task bodies are implemented as functions, so by offering a way to group all functions of interest into memory regions of their own, AUTOSAR supports such efficient non-intrusive tracing.

<span id="page-18-0"></span>**4.5 Functional Requirements regarding locating**

the same memory region.

*Supporting Material:*

c

d

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

-

<span id="page-18-1"></span>**[RS\_Arti\_00028] Grouping of Traceables**

*Upstream requirements:* [RS\\_Main\\_01026](#page-23-1)

–

support of AUTOSAR Components

<span id="page-19-2"></span>**[RS\_Arti\_04090] A configurable list of error report receivers shall be provided**

*Description:* The Default Error Tracer shall support a configurable list of functions for fan-out

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-19-1"></span>**[RS\_Arti\_04086] Report errors shall contain a dedicated set of information**

which the error has been detected and the error ID itself. *Rationale:* For optimal support of the error tracing some tracing information is necessary.

20 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

location of the error source will be supported.

Error reports, which the Default Error Tracer receives, shall consist of the ID of the reporting module, the ID of reporting instance, the ID of the API service in

During software development phase a BSW module has been called using wrong parameters. Due to communication of some tracing information the

of received error reports. This list can be empty. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298).

<span id="page-19-0"></span>**4.6 Default Error Tracer (DET)**

*Upstream requirements:* [RS\\_Main\\_00011](#page-23-4)

–

*Upstream requirements:* [RS\\_Main\\_00011](#page-23-4)

–

*AppliesTo:* CP *Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP *Dependencies:* –

d

c

d

support of AUTOSAR Components

<span id="page-20-1"></span>**[RS\_Arti\_04087] The Default Error Tracer shall provide a development error re-**

*Rationale:* It shall be possible to perform error tracing during development of applications.

<span id="page-20-2"></span>**[RS\_Arti\_04089] The DET module shall support fan-out of received error reports**

*Description:* The Default Error Tracer shall forward each received error report by calling each element of a configurable list of functions. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298)

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-20-0"></span>**[RS\_Arti\_04085] The Default Error Tracer shall provide an interface to receive**

*Description:* The Default Error Tracer shall provide an interface to get a development error

5

21 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

*Rationale:* An interface will be needed to enable handling of development errors

During software development phase a applictaion has received an unexpected response by a BSW module. By generating a development error and reporting

*Description:* The Default Error Tracer shall be accessible by applications to report

it to the DET, configuration errors can be detected.

**port reception service**

d

c

d

c

d

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

*AppliesTo:* CP *Dependencies:* –

*Supporting Material:*

**error reports**

*Upstream requirements:* [RS\\_Main\\_00011](#page-23-4)

–

*Upstream requirements:* [RS\\_Main\\_00011](#page-23-4)

–

*Upstream requirements:* [RS\\_Main\\_00011,](#page-23-4) [RS\\_Main\\_00100](#page-23-5)

report.

development error.

support of AUTOSAR Components

4

DET, configuration errors can be detected.

<span id="page-21-0"></span>**[RS\_Arti\_04101] The DET module shall forward its trace events to the DLT**

During software development phase a BSW module has been called using wrong parameters. By generating a development error and reporting it to the

The DET receives trace events from errors from the BSW and application during debugging time. If a DLT module exists, these events should be forwarded to the DLT to collect logs and traces only in one instance.

• A debugging scenario, an application or BSW Module uses the DET

• The DLT turns these events in the DLT format and sends it over the debugging interface, together with all the other logs and traces

<span id="page-21-1"></span>**[RS\_Arti\_04143] The Default Error Tracer shall provide an interface to receive**

5

22 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

to allow continuation of intended program flow.

The Default Error Tracer shall provide an interface to get a runtime error report, issued by BSW modules. The Default Error Tracer returns to the caller in order

To have an overview of all log, trace and error messages and to set all of them in the correct context, it is important to have all these messages and events in one list (context). Also it is not practicable to use more than one mechanism to report errors, logs and traces to a debugging interface. So all these sources

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*AppliesTo:* CP *Dependencies:* –

**runtime error reports**

–

c

d

*AppliesTo:* CP *Dependencies:* –

–

*Upstream requirements:* [RS\\_Main\\_00011](#page-23-4)

should be routed to the DLT.

interface to trace an error

*Upstream requirements:* [RS\\_Main\\_00011,](#page-23-4) [RS\\_Main\\_00100](#page-23-5)

• This error is forwarded by the DET to the DLT

support of AUTOSAR Components

4

continue appropriate in a deterministic manner.

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-22-0"></span>**[RS\_Arti\_04145] The Default Error Tracer shall forward received runtime error**

order to allow continuation of intended program flow. *Rationale:* Integrator shall be able to recognize runtime errors and to handle in an

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

23 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

The Default Error Tracer shall propagate all received runtime error reports using configurable callout. The received callout return value shall be returned to the reporter of the runtime error. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in

An interface will be needed to enable handling of runtime errors, caused by seldom occurring systematic faults. The caller will handle the error and

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*AppliesTo:* CP *Dependencies:* –

–

c

d

*AppliesTo:* CP *Dependencies:* –

–

**reports to configured integrator code**

*Upstream requirements:* [RS\\_Main\\_00011,](#page-23-4) [RS\\_Main\\_00100](#page-23-5)

appropriate manner.

support of AUTOSAR Components

The following table references the features specified in [\[4\]](#page-24-4) and links to the fulfillments

<span id="page-23-4"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_Arti\\_04085\]](#page-20-0) [\[RS\\_Arti\\_04086\]](#page-19-1) [\[RS\\_Arti\\_04087\]](#page-20-1)

**Table 5.1: Requirements Tracing**

24 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-23-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

continuous timing requirement

of software on the target and onboard

profiling on the target and onboard

<span id="page-23-5"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

analysis

<span id="page-23-2"></span>**[RS\_Main\_01025]** AUTOSAR shall support debugging

<span id="page-23-1"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

<span id="page-23-3"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

of these.

support of AUTOSAR Components

[\[RS\\_Arti\\_04089\]](#page-20-2) [\[RS\\_Arti\\_04090\]](#page-19-2) [\[RS\\_Arti\\_04101\]](#page-21-0)

[\[RS\\_Arti\\_04085\]](#page-20-0) [\[RS\\_Arti\\_04143\]](#page-21-1) [\[RS\\_Arti\\_04145\]](#page-22-0)

[\[RS\\_Arti\\_00001\]](#page-11-1) [\[RS\\_Arti\\_00002\]](#page-11-2) [\[RS\\_Arti\\_00003\]](#page-12-0) [\[RS\\_Arti\\_00004\]](#page-12-1) [\[RS\\_Arti\\_00005\]](#page-13-0) [\[RS\\_Arti\\_00007\]](#page-13-1) [\[RS\\_Arti\\_00008\]](#page-14-2) [\[RS\\_Arti\\_00009\]](#page-14-1) [\[RS\\_Arti\\_00011\]](#page-15-0) [\[RS\\_Arti\\_00012\]](#page-15-1) [\[RS\\_Arti\\_00014\]](#page-15-2) [\[RS\\_Arti\\_00016\]](#page-16-0) [\[RS\\_Arti\\_00018\]](#page-16-1) [\[RS\\_Arti\\_00022\]](#page-17-0) [\[RS\\_Arti\\_00023\]](#page-17-1)

[\[RS\\_Arti\\_00001\]](#page-11-1) [\[RS\\_Arti\\_00002\]](#page-11-2) [\[RS\\_Arti\\_00003\]](#page-12-0) [\[RS\\_Arti\\_00004\]](#page-12-1) [\[RS\\_Arti\\_00005\]](#page-13-0) [\[RS\\_Arti\\_00007\]](#page-13-1) [\[RS\\_Arti\\_00008\]](#page-14-2) [\[RS\\_Arti\\_00009\]](#page-14-1) [\[RS\\_Arti\\_00011\]](#page-15-0) [\[RS\\_Arti\\_00012\]](#page-15-1) [\[RS\\_Arti\\_00014\]](#page-15-2) [\[RS\\_Arti\\_00016\]](#page-16-0) [\[RS\\_Arti\\_00018\]](#page-16-1) [\[RS\\_Arti\\_00022\]](#page-17-0) [\[RS\\_Arti\\_00023\]](#page-17-1) [\[RS\\_Arti\\_00025\]](#page-17-2) [\[RS\\_Arti\\_00028\]](#page-18-1) [\[RS\\_Arti\\_00029\]](#page-6-3) [\[RS\\_Arti\\_00030\]](#page-6-4) [\[RS\\_Arti\\_00031\]](#page-7-0) [\[RS\\_Arti\\_00032\]](#page-7-1) [\[RS\\_Arti\\_00033\]](#page-7-2) [\[RS\\_Arti\\_00034\]](#page-8-0) [\[RS\\_Arti\\_00035\]](#page-8-1) [\[RS\\_Arti\\_00036\]](#page-8-2) [\[RS\\_Arti\\_00037\]](#page-9-0) [\[RS\\_Arti\\_00038\]](#page-9-1) [\[RS\\_Arti\\_00039\]](#page-9-2) [\[RS\\_Arti\\_00040\]](#page-10-1) [\[RS\\_Arti\\_00041\]](#page-10-0)

[\[RS\\_Arti\\_04143\]](#page-21-1) [\[RS\\_Arti\\_04145\]](#page-22-0)

[\[RS\\_Arti\\_00025\]](#page-17-2) [\[RS\\_Arti\\_00037\]](#page-9-0)

[\[RS\\_Arti\\_00041\]](#page-10-0)

[\[RS\\_Arti\\_00042\]](#page-10-2)

<span id="page-24-1"></span>[1] Requirements on Debugging, Tracing and Profiling support of AUTOSAR Compo-

25 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-24-0"></span>**6 References**

<span id="page-24-2"></span>[2] Standardization Template

<span id="page-24-4"></span>[4] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_RS\_DebugTraceProfile

AUTOSAR\_FO\_TPS\_StandardizationTemplate

nents

<span id="page-24-3"></span>[3] Glossary

support of AUTOSAR Components

<span id="page-25-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R22-11**

interface.

<span id="page-25-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-25-4"></span>**A.1.3 Deleted Requirements in R22-11**

**AUTOSAR Release R23-11**

<span id="page-25-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-25-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-25-8"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-25-2"></span>**A.1.1 Added Requirements in R22-11**

**Number Heading**

[\[RS\\_Arti\\_00041\]](#page-10-0)

none

none

none

none

none

<span id="page-25-1"></span>**A.1 Traceable item history of this document according to**

[\[RS\\_Arti\\_00039\]](#page-9-2) AUTOSAR shall support recording timing events of runnable entities. [\[RS\\_Arti\\_00040\]](#page-10-1) AUTOSAR shall support recording timing events of schedulable entities.

[\[RS\\_Arti\\_00042\]](#page-10-2) AUTOSAR shall support tracing of entries and exits of BSW modules.

**Table A.1: Added Requirements in R22-11**

<span id="page-25-5"></span>**A.2 Traceable item history of this document according to**

26 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

AUTOSAR shall support recording events from the standardized VFB tracing

support of AUTOSAR Components

<span id="page-26-0"></span>**A.3 Traceable item history of this document according to**

**Table A.2: Changed Requirements in R24-11**

[RS\_Arti\_04144] The Default Error Tracer shall provide an interface to receive transient fault

**Table A.3: Deleted Requirements in R24-11**

27 of 27 Document ID 916: AUTOSAR\_CP\_RS\_DebugTraceProfile

[RS\_Arti\_04146] The Default Error Tracer shall forward received transient fault reports to

configured integrator code

**AUTOSAR Release R24-11**

<span id="page-26-1"></span>**A.3.1 Added Requirements in R24-11**

<span id="page-26-2"></span>**A.3.2 Changed Requirements in R24-11**

[\[RS\\_Arti\\_00028\]](#page-18-1) Grouping of Traceables

<span id="page-26-3"></span>**A.3.3 Deleted Requirements in R24-11**

reports

**Number Heading**

**Number Heading**

none

support of AUTOSAR Components