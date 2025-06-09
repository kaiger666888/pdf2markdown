• Added functional requirements on

• Adjusted spec items to module name

• Changed document status from draft

• Changed Document Status from

• Removed some superfluous

Requirements on Debugging, Tracing and Profiling support of

AUTOSAR Components

**Document Change History**

1 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

Tracing

to valid

requirements

• No content changes

Final to published

• Initial release

**Document Title**

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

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

2 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

support of AUTOSAR Components

[1 Scope of Document](#page-3-0) 4

[2 Conventions used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-3-3) 4

[5 Requirements Tracing](#page-16-0) 17

[6 References](#page-18-0) 19

3 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

[4.1 Functional Overview](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [4.2 Functional Requirements on Tracing](#page-4-0) . . . . . . . . . . . . . . . . . . . 5 [4.3 Functional Requirements on ARTI Template](#page-7-0) . . . . . . . . . . . . . . . 8 [4.4 Functional Requirements on ARTI Description](#page-9-0) . . . . . . . . . . . . . . 10 [4.5 Functional Requirements regarding locating](#page-12-0) . . . . . . . . . . . . . . . 13 [4.6 Default Error Tracer \(DET\)](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Table of Contents**

support of AUTOSAR Components

This document refines the requirements specified in Foundation [\[1\]](#page-18-1). It focuses on requirements special to the Classic Platform of AUTOSAR. See also chapter "Scope

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[2\]](#page-18-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[2\]](#page-18-2), chapter Support

The glossary below includes acronyms and abbreviations relevant to this document

**Table 3.1: Acronyms and Abbreviations**

This chapter describes all requirements driving the work to define the ARTI extensions

This document refines the requirements specified in the Foundation [\[1\]](#page-18-1). It focuses on requirements special to the Classic Platform of AUTOSAR. See also chapter "Func-

4 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

<span id="page-3-0"></span>**1 Scope of Document**

<span id="page-3-1"></span>**2 Conventions used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[3\]](#page-18-3).

ARTI AUTOSAR Run Time Interface

**Abbreviation / Acronym: Description:**

OS Operating System SWC Software Component

<span id="page-3-3"></span>**4 Requirements Specification**

of Document" of [\[1\]](#page-18-1).

Traceability.

for Traceability.

in Classic Platform.

tional Overview" of [\[1\]](#page-18-1).

<span id="page-3-4"></span>**4.1 Functional Overview**

support of AUTOSAR Components

<span id="page-4-0"></span>**4.2 Functional Requirements on Tracing**

**states** d

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

**interrupt states** d

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

*Supporting Material:*

d

*Supporting Material:*

-

-

changes.

-

*Supporting Material:*

<span id="page-4-1"></span>**[RS\_Arti\_00029] AUTOSAR shall support recording timing events of application**

*Description:* AUTOSAR shall support the recording and tracing of application state changes. *Rationale:* Provide a standardized way to trace timing events on application state changes to ensure tool compatibility and compatibility to TIMEX.

<span id="page-4-2"></span>**[RS\_Arti\_00030] AUTOSAR shall support recording timing events of tasks** d

*Description:* AUTOSAR shall support the recording and tracing of task state changes. *Rationale:* Provide a standardized way to trace timing events on task state changes to ensure tool compatibility and compatibility to TIMEX.

<span id="page-4-3"></span>**[RS\_Arti\_00031] AUTOSAR shall support recording timing events of category 2**

*Description:* AUTOSAR shall support the recording and tracing of category 2 interrupt state

*Rationale:* Provide a standardized way to trace timing events on category 2 interrupt state changes to ensure tool compatibility and compatibility to TIMEX.

<span id="page-4-4"></span>**[RS\_Arti\_00032] AUTOSAR shall support recording timing events of service calls**

5 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Use Case:* Add a trace instrumentation to category 2 interrupt state changes.

*Use Case:* Add a trace instrumentation to application state changes.

*Use Case:* Add a trace instrumentation to task state changes.

support of AUTOSAR Components

*Description:* AUTOSAR shall support the recording and tracing of service call entries and

*Rationale:* Provide a standardized way to trace timing events on service call entries and exits to ensure tool compatibility and compatibility to TIMEX.

<span id="page-5-0"></span>**[RS\_Arti\_00033] AUTOSAR shall support recording timing events of spinlock**

*Description:* AUTOSAR shall support the recording and tracing of spinlock state changes. *Rationale:* Provide a standardized way to trace timing events on spinlock state changes to ensure tool compatibility and compatibility to TIMEX.

<span id="page-5-1"></span>**[RS\_Arti\_00034] AUTOSAR shall support recording timing events of protection**

<span id="page-5-2"></span>**[RS\_Arti\_00035] AUTOSAR shall support tracing of arbitrary intervals between a**

5

6 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Description:* The tracing of arbitrary intervals between a start and a stop event shall be

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

*Description:* AUTOSAR shall support the recording and tracing of protection hooks. *Rationale:* Provide a standardized way to trace timing events on protection hooks to

exits.

-

-

-

supported.

*Use Case:* Add a trace instrumentation to service calls.

*Use Case:* Add a trace instrumentation to spinlock state changes.

ensure tool compatibility.

*Use Case:* Add a trace instrumentation to protection hooks.

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* –

**start and a stop event** d

*Supporting Material:*

*Supporting Material:*

**hooks** d

*Supporting Material:*

**states** d

support of AUTOSAR Components

4

<span id="page-6-1"></span>**[RS\_Arti\_00036] AUTOSAR shall support tracing of arbitrary intervals between a**

*Description:* The tracing of arbitrary intervals between a start and several stop events shall be supported, with the aim to provide insides to a dataflow.

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

<span id="page-6-0"></span>**[RS\_Arti\_00037] AUTOSAR shall support tracing of arbitrary values** d

*Rationale:* Provide a standardized way to define this to ensure tool compatibility.

<span id="page-6-2"></span>**[RS\_Arti\_00038] AUTOSAR shall support tracing of category 1 interrupts.** d

*Description:* AUTOSAR shall support the recording and tracing of category 1 interrupts. *Rationale:* Provide a standardized way to trace timing events on category 1 interrupts to ensure tool compatibility and compatibility to TIMEX.

7 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Description:* The tracing of arbitrary values shall be supported.

*Use Case:* Add user defined instrumentation to software components.

*Use Case:* Add a trace instrumentation to category 1 interrupts.

*Use Case:* Add user defined instrumentation to software components.

*Use Case:* Add user defined instrumentation to software components.

*Supporting Material:*

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

-

**start and several stop events** d

-

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

-

support of AUTOSAR Components

<span id="page-7-0"></span>**4.3 Functional Requirements on ARTI Template**

This chapter defines the requirements on the ARTI template.

definition in the EcuC description.

and trace the core activity.

and trace the core activity.

parameters.

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-7-1)

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-7-1)

-

the core activity.

*Rationale:*

*Supporting Material:*

**application** d

*Supporting Material:*

**task** d

*Supporting Material:*

*Dependencies:* –

<span id="page-7-1"></span>**[RS\_Arti\_00001] The ARTI template shall support core specific ARTI additions** d

*Use Case:* Debuggers and Tracing tools need specific core related information to display

<span id="page-7-2"></span>**[RS\_Arti\_00002] The ARTI template shall support a parameter for the current**

*Description:* The ARTI template shall define a parameter that contains the evaluation for the "current application" that is running on a specific core. *Rationale:* ARTI needs to know which application is running at a core at a specific time.

*Use Case:* Debuggers and Tracing tools need to know the current application to display

<span id="page-7-3"></span>**[RS\_Arti\_00003] The ARTI template shall support a parameter for the current**

*Description:* The ARTI template shall define a parameter that contains the evaluation for the

*Use Case:* Debuggers and Tracing tools need to know the current task to display and trace

8 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

"current task" that is running on a specific core. *Rationale:* ARTI needs to know which task is running at a core at a specific time.

ARTI needs core specific evaluations. The Template shall define a "class" to define additional parameters to cores as well as an "instance" to define values of specific cores. The core instance shall include a reference to the core

*Description:* The ARTI template shall define a mechanism to allow core specific ARTI

support of AUTOSAR Components

<span id="page-8-0"></span>**[RS\_Arti\_00004] The ARTI template shall support a parameter for the last error** d

*Description:* The ARTI template shall define a parameter that contains the evaluation for the

*Use Case:* Debuggers and Tracing tools need to know the last error to display and trace

<span id="page-8-1"></span>**[RS\_Arti\_00005] The ARTI template shall support OS specific ARTI additions** d

*Use Case:* Debuggers and Tracing tools need specific OS related information to display

<span id="page-8-2"></span>**[RS\_Arti\_00007] The ARTI template shall support task specific ARTI additions** d

*Use Case:* Debuggers and Tracing tools need specific task related information to display

<span id="page-8-3"></span>**[RS\_Arti\_00008] The ARTI template shall support SWC specific ARTI additions** d

9 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Description:* The ARTI template shall define a mechanism to allow task specific ARTI

ARTI needs OS specific evaluations. The Template shall define a "class" to define additional parameters to an OS as well as an "instance" to define values of the OS. The OS instance shall include a reference to the OS definition in the

ARTI needs task specific evaluations. The Template shall define a "class" to define additional parameters to a task as well as an "instance" to define values of the task. The task instance shall include a reference to the task definition in

*Description:* The ARTI template shall define a mechanism to allow OS specific ARTI

"last error" that happened on a specific core.

*Rationale:* ARTI needs to know which error happened at a core at a specific time.

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* [\[RS\\_Arti\\_00001\]](#page-7-1)

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

parameters.

the EcuC description.

and trace the task activity.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

the core activity.

parameters.

EcuC description.

and trace the OS activity.

support of AUTOSAR Components

*Description:* The ARTI template shall define a mechanism to allow SWC specific ARTI

*Use Case:* Debuggers and Tracing tools need specific SWC related information to display

<span id="page-9-1"></span>**[RS\_Arti\_00009] The ARTI description shall include a core class definition.** d

*Description:* Additional parameters to a core are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of a core class used by this

<span id="page-9-2"></span>**[RS\_Arti\_00011] The ARTI description for a core class shall include a "current**

*Description:* A core class shall include a reference to a parameter definition that defines how

10 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Rationale:* An ARTI consuming tool needs to know how to interpret the values for a

"current task", used by this implementation.

a specific value of the "current task" parameter should be interpreted.

SWC definition in the EcuC description.

<span id="page-9-0"></span>**4.4 Functional Requirements on ARTI Description**

This chapter defines the requirements on the ARTI description.

ARTI Template.

implementation.

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* [\[RS\\_Arti\\_00009\]](#page-9-1)

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

*Use Case:* Evaluating the form of display for cores.

**task" reference to the interpret the parameter value** d

*Use Case:* Defining the display for "current task".

and trace the SWC activity.

ARTI needs SWC specific evaluations. The Template shall define an "instance" to define values of an SWC. The SWC instance shall include a reference to the

parameters.

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

support of AUTOSAR Components

<span id="page-10-0"></span>**[RS\_Arti\_00012] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to a core are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-10-2"></span>**[RS\_Arti\_00014] The ARTI description for a core instance shall include a "current**

*Description:* A core instance shall include a reference to a parameter value that defines how

to evaluate value of the "current task" parameter.

"current task", used by this implementation.

*Use Case:* Evaluating the parameter value of "current task" of a specific core.

*Rationale:* An ARTI consuming tool needs to know how to evaluate the values for a

<span id="page-10-1"></span>**[RS\_Arti\_00016] The ARTI description shall include an OS class definition.** d

*Description:* Additional parameters to an OS are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of an OS class used by this

<span id="page-10-3"></span>**[RS\_Arti\_00018] The ARTI description shall include an instance definition for the**

11 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

of a specific core used by this implementation.

*Use Case:* Evaluating the parameter values of a core for debugging and tracing.

following the ARTI Template.

**cores of the ECU.** d

*Supporting Material:*

*Supporting Material:*

*Dependencies:* –

**OS of the ECU.** d

*Supporting Material:*

*Dependencies:* [\[RS\\_Arti\\_00009\]](#page-9-1)

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

**task" reference to evaluate the parameter value** d

*Dependencies:* [\[RS\\_Arti\\_00011\]](#page-9-2), [\[RS\\_Arti\\_00012\]](#page-10-0)

ARTI Template.

implementation.

*Use Case:* Evaluating the form of display for cores.

support of AUTOSAR Components

*Description:* Additional parameter values to an OS are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

of a specific OS used by this implementation.

*Use Case:* Evaluating the parameter values of an OS for debugging and tracing.

<span id="page-11-0"></span>**[RS\_Arti\_00022] The ARTI description shall include a task class definition.** d

*Description:* Additional parameters to a task are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of a task class used by this

<span id="page-11-1"></span>**[RS\_Arti\_00023] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to a task are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-11-2"></span>**[RS\_Arti\_00025] The ARTI description shall include instance definitions for all**

*Description:* Additional parameter values to an SWC are collected in an instance definition,

5

12 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

of a specific task used by this implementation.

*Use Case:* Evaluating the parameter values of a task for debugging and tracing.

following the ARTI Template.

*Dependencies:* [\[RS\\_Arti\\_00016\]](#page-10-1)

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

*Dependencies:* [\[RS\\_Arti\\_00022\]](#page-11-0)

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

ARTI Template.

implementation.

*Use Case:* Evaluating the form of display for task.

following the ARTI Template.

following the ARTI Template.

*Supporting Material:*

*Dependencies:* –

**tasks of the ECU.** d

*Supporting Material:*

*Supporting Material:*

**SWCs of the ECU.** d

support of AUTOSAR Components

4

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

The requirements in this section are related to how code is located in the ECU memory.

<span id="page-12-3"></span>**[RS\_Arti\_00028]**{DRAFT} **The locating process shall allow grouping of "trace-**

Many processors support instruction tracing ("flow-tracing") which consumes high band-width and also special versions of the processor (cf. Infineon AURIX

instruction traces provide far more details than necessary. So for tracing tasks, runnables, etc. instruction tracing is not the right method. More and more processors allow efficient tracing (without any software instrumentation) on a function level as long as the functions to trace are located in the same memory region (in which no other function must be located). Runnables and typically also tasks are implemented as functions so when AUTOSAR offered a way to group all tasks and runnables into memory regions of their own, such efficient

Processors which support non-intrusive high-level tracing need objects to trace ("traceables") such as tasks, runnables, etc. to be located "together" in a

emulation device). When looking at e.g. the level of tasks or runnables,

of a specific SWC used by this implementation.

<span id="page-12-0"></span>**4.5 Functional Requirements regarding locating**

non-intrusive tracing would be supported.

*Use Case:* Highly efficient tracing of tasks, runnables, functions belonging to dedicated

<span id="page-12-2"></span>**[RS\_Arti\_04090] A configurable list of error report receivers shall be provided** d

13 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Use Case:* Evaluating the parameter values of an SWC for debugging and tracing.

*Dependencies:* -

-

c*[\(RS\\_Main\\_01025,](#page-17-0) [RS\\_Main\\_01026\)](#page-18-4)*

**ables" into separate memory regions.** d

memory-region.

SW-Cs etc.

-

<span id="page-12-1"></span>**4.6 Default Error Tracer (DET)**

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-18-4)*

support of AUTOSAR Components

*Description:* The Default Error Tracer shall support a configurable list of functions for fan-out

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-13-0"></span>**[RS\_Arti\_04086] Report errors shall contain a dedicated set of information** d

which the error has been detected and the error ID itself. *Rationale:* For optimal support of the error tracing some tracing information is necessary.

<span id="page-13-1"></span>**[RS\_Arti\_04087] The Default Error Tracer shall provide a development error re-**

*Rationale:* It shall be possible to perform error tracing during development of applications.

<span id="page-13-2"></span>**[RS\_Arti\_04089] The DET module shall support fan-out of received error reports**

14 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

During software development phase a applictaion has received an unexpected response by a BSW module. By generating a development error and reporting

*Description:* The Default Error Tracer shall be accessible by applications to report

it to the DET, configuration errors can be detected.

location of the error source will be supported.

Error reports, which the Default Error Tracer receives, shall consist of the ID of the reporting module, the ID of reporting instance, the ID of the API service in

During software development phase a BSW module has been called using wrong parameters. Due to communication of some tracing information the

of received error reports. This list can be empty. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298).

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-17-1)*

–

–

–

development error.

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

d

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-17-1)*

**port reception service** d

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-17-1)*

support of AUTOSAR Components

*Description:* The Default Error Tracer shall forward each received error report by calling each element of a configurable list of functions. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298)

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-14-0"></span>**[RS\_Arti\_04085] The Default Error Tracer shall provide an interface to receive**

*Description:* The Default Error Tracer shall provide an interface to get a development error

During software development phase a BSW module has been called using wrong parameters. By generating a development error and reporting it to the

The DET receives trace events from errors from the BSW and application during debugging time. If a DLT module exists, these events should be forwarded to the DLT to collect logs and traces only in one instance.

To have an overview of all log, trace and error messages and to set all of them in the correct context, it is important to have all these messages and events in one list (context). Also it is not practicable to use more than one mechanism to report errors, logs and traces to a debugging interface. So all these sources

• A debugging scenario, an application or BSW Module uses the DET

• The DLT turns these events in the DLT format and sends it over the debugging interface, together with all the other logs and traces

*Rationale:* An interface will be needed to enable handling of development errors

<span id="page-14-1"></span>**[RS\_Arti\_04101] The DET module shall forward its trace events to the DLT** d

• This error is forwarded by the DET to the DLT

5

15 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

DET, configuration errors can be detected.

should be routed to the DLT.

interface to trace an error

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-17-1)*

**error reports** d

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*AppliesTo:* CP

*AppliesTo:* CP *Dependencies:* –

–

report.

–

c*[\(RS\\_Main\\_00011,](#page-17-1) [RS\\_Main\\_00100\)](#page-17-2)*

*Supporting Material:*

support of AUTOSAR Components

4

<span id="page-15-0"></span>**[RS\_Arti\_04143] The Default Error Tracer shall provide an interface to receive**

to allow continuation of intended program flow.

continue appropriate in a deterministic manner.

to allow continuation of intended program flow.

seldom occurring transient hardware faults.

*Rationale:* An interface will be needed to enable handling of transient faults, caused by

<span id="page-15-2"></span>**[RS\_Arti\_04145] The Default Error Tracer shall forward received runtime error**

16 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-15-1"></span>**[RS\_Arti\_04144] The Default Error Tracer shall provide an interface to receive**

The Default Error Tracer shall provide an interface to get a runtime error report, issued by BSW modules. The Default Error Tracer returns to the caller in order

The Default Error Tracer shall provide an interface to get a transient fault report, issued by BSW modules. The Default Error Tracer returns to the caller in order

• Peripheral action lasts accidentally longer than expected (and specified)

• CAN controller goes offline due to bit-flip in its control register

An interface will be needed to enable handling of runtime errors, caused by seldom occurring systematic faults. The caller will handle the error and

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-17-1)*

**runtime error reports** d

*AppliesTo:* CP *Dependencies:* –

**transient fault reports** d

–

c*[\(RS\\_Main\\_00011,](#page-17-1) [RS\\_Main\\_00100\)](#page-17-2)*

–

c*[\(RS\\_Main\\_00011,](#page-17-1) [RS\\_Main\\_00100\)](#page-17-2)*

**reports to configured integrator code** d

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

support of AUTOSAR Components

The Default Error Tracer shall propagate all received runtime error reports using configurable callout. The received callout return value shall be returned to the reporter of the runtime error. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in

order to allow continuation of intended program flow. *Rationale:* Integrator shall be able to recognize runtime errors and to handle in an

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-16-1"></span>**[RS\_Arti\_04146] The Default Error Tracer shall forward received transient fault**

allow continuation of intended program flow.

controller as intended.

*Rationale:* Integrator shall be able to recognize transient faults and to handle in an appropriate manner and to advice the reporter.

The following table references the features specified in [\[4\]](#page-18-5) and links to the fulfillments

17 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

**Feature Description Satisfied by**

The Default Error Tracer shall propagate all received transient fault report using configurable callout. The received callout return value shall be returned to the reporter of the transient fault. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in order to

• CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall re-initialize the CAN controller. • CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall treat offline state of CAN

appropriate manner.

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

of these.

*AppliesTo:* CP *Dependencies:* –

–

c*[\(RS\\_Main\\_00011,](#page-17-1) [RS\\_Main\\_00100\)](#page-17-2)*

<span id="page-16-0"></span>**5 Requirements Tracing**

*AppliesTo:* CP *Dependencies:* –

–

c*[\(RS\\_Main\\_00011,](#page-17-1) [RS\\_Main\\_00100\)](#page-17-2)*

**reports to configured integrator code** d

support of AUTOSAR Components

<span id="page-17-1"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-17-2"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic

<span id="page-17-0"></span>**[RS\_Main\_01025]** AUTOSAR shall support debugging of software on the target and onboard

18 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

Software

support of AUTOSAR Components

AUTOSAR CP R21-11

[\[RS\\_Arti\\_04085\]](#page-14-0) [\[RS\\_Arti\\_04086\]](#page-13-0) [\[RS\\_Arti\\_04087\]](#page-13-1) [\[RS\\_Arti\\_04089\]](#page-13-2) [\[RS\\_Arti\\_04090\]](#page-12-2) [\[RS\\_Arti\\_04101\]](#page-14-1) [\[RS\\_Arti\\_04143\]](#page-15-0) [\[RS\\_Arti\\_04144\]](#page-15-1) [\[RS\\_Arti\\_04145\]](#page-15-2) [\[RS\\_Arti\\_04146\]](#page-16-1)

[\[RS\\_Arti\\_04085\]](#page-14-0) [\[RS\\_Arti\\_04143\]](#page-15-0) [\[RS\\_Arti\\_04144\]](#page-15-1) [\[RS\\_Arti\\_04145\]](#page-15-2) [\[RS\\_Arti\\_04146\]](#page-16-1)

[\[RS\\_Arti\\_00001\]](#page-7-1) [\[RS\\_Arti\\_00002\]](#page-7-2) [\[RS\\_Arti\\_00003\]](#page-7-3) [\[RS\\_Arti\\_00004\]](#page-8-0) [\[RS\\_Arti\\_00005\]](#page-8-1) [\[RS\\_Arti\\_00007\]](#page-8-2) [\[RS\\_Arti\\_00008\]](#page-8-3) [\[RS\\_Arti\\_00009\]](#page-9-1) [\[RS\\_Arti\\_00011\]](#page-9-2) [\[RS\\_Arti\\_00012\]](#page-10-0) [\[RS\\_Arti\\_00014\]](#page-10-2) [\[RS\\_Arti\\_00016\]](#page-10-1) [\[RS\\_Arti\\_00018\]](#page-10-3) [\[RS\\_Arti\\_00022\]](#page-11-0) [\[RS\\_Arti\\_00023\]](#page-11-1) [\[RS\\_Arti\\_00025\]](#page-11-2) [\[RS\\_Arti\\_00037\]](#page-6-0)

<span id="page-18-4"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and profiling on the target and onboard

<span id="page-18-1"></span>[1] Requirements on Debugging, Tracing and Profiling support of AUTOSAR Compo-

19 of 19 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

AUTOSAR\_RS\_FoundationDebugTraceProfile

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-18-0"></span>**6 References**

<span id="page-18-2"></span>[2] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-18-5"></span>[4] Main Requirements

AUTOSAR\_RS\_Main

nents

<span id="page-18-3"></span>[3] Glossary

support of AUTOSAR Components

AUTOSAR CP R21-11

[\[RS\\_Arti\\_00001\]](#page-7-1) [\[RS\\_Arti\\_00002\]](#page-7-2) [\[RS\\_Arti\\_00003\]](#page-7-3) [\[RS\\_Arti\\_00004\]](#page-8-0) [\[RS\\_Arti\\_00005\]](#page-8-1) [\[RS\\_Arti\\_00007\]](#page-8-2) [\[RS\\_Arti\\_00008\]](#page-8-3) [\[RS\\_Arti\\_00009\]](#page-9-1) [\[RS\\_Arti\\_00011\]](#page-9-2) [\[RS\\_Arti\\_00012\]](#page-10-0) [\[RS\\_Arti\\_00014\]](#page-10-2) [\[RS\\_Arti\\_00016\]](#page-10-1) [\[RS\\_Arti\\_00018\]](#page-10-3) [\[RS\\_Arti\\_00022\]](#page-11-0) [\[RS\\_Arti\\_00023\]](#page-11-1) [\[RS\\_Arti\\_00025\]](#page-11-2) [\[RS\\_Arti\\_00028\]](#page-12-3) [\[RS\\_Arti\\_00029\]](#page-4-1) [\[RS\\_Arti\\_00030\]](#page-4-2) [\[RS\\_Arti\\_00031\]](#page-4-3) [\[RS\\_Arti\\_00032\]](#page-4-4) [\[RS\\_Arti\\_00033\]](#page-5-0) [\[RS\\_Arti\\_00034\]](#page-5-1) [\[RS\\_Arti\\_00035\]](#page-5-2) [\[RS\\_Arti\\_00036\]](#page-6-1) [\[RS\\_Arti\\_00037\]](#page-6-0) [\[RS\\_Arti\\_00038\]](#page-6-2)