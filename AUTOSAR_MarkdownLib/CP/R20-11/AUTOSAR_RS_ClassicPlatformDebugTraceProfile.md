• Changed document status from draft

• Changed Document Status from

Requirements on Debugging, Tracing and Profiling support of

AUTOSAR Components

**Document Change History**

1 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

to valid

• No content changes

Final to published

• Initial release

**Document Title**

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 916

support of AUTOSAR Components

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

support of AUTOSAR Components

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-6) 4

[4 Requirements Specification](#page-4-0) 5

[5 Requirements Tracing](#page-18-0) 19

[6 References](#page-20-0) 21

3 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

[4.1 Functional Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Functional Requirements on ARTI Template](#page-4-2) . . . . . . . . . . . . . . . 5 [4.3 Functional Requirements on ARTI Description](#page-7-0) . . . . . . . . . . . . . . 8 [4.4 Functional Requirements regarding locating](#page-13-0) . . . . . . . . . . . . . . . 14 [4.5 Default Error Tracer \(DET\)](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1 Requirements Guidelines](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.1.1 Requirements quality](#page-3-3) . . . . . . . . . . . . . . . . . . . . . . 4 [2.1.2 Requirements identification](#page-3-4) . . . . . . . . . . . . . . . . . . . 4 [2.1.3 Requirements status](#page-3-5) . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

support of AUTOSAR Components

This document refines the requirements specified in RS\_ARTI\_915. See chapter Scope of RS\_ARTI\_915. It focuses on special requirements for the Classic Platform of

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-20-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-20-1), chapter Support

The glossary below includes acronyms and abbreviations relevant to RS\_ARTI that are

**Table 3.1: Acronyms and Abbreviations**

4 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

<span id="page-3-0"></span>**1 Scope of Document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**2.1 Requirements Guidelines**

<span id="page-3-3"></span>**2.1.1 Requirements quality**

<span id="page-3-5"></span>**2.1.3 Requirements status**

<span id="page-3-4"></span>**2.1.2 Requirements identification**

<span id="page-3-6"></span>**3 Acronyms and abbreviations**

ARTI AUTOSAR Run Time Interface

not included in the AUTOSAR Glossary [\[2\]](#page-20-2).

**Abbreviation / Acronym: Description:**

OS Operating System SWC Software Component

AUTOSAR.

Traceability.

for Traceability.

Not applicable yet.

support of AUTOSAR Components

<span id="page-4-0"></span>**4 Requirements Specification**

in Classic Platform.

Platform of AUTOSAR.

*Type:* Valid

*Dependencies:* –

*Type:* Valid

parameters.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

EcucCoreDefinition.

and trace the core activity.

form.

*Rationale:*

*Supporting Material:*

<span id="page-4-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define the ARTI extensions

This document refines the requirements specified in RS\_ARTI\_915. See chapter Functional Overview of RS\_ARTI\_915. It focuses on special requirements for the Classic

The requirements in this section all concern how the ARTI template shall be defined. This chapter refines the requirements of RS\_ARTI\_915 specifically for Classic Plat-

*Description:* The ARTI template shall define a mechanism to allow core specific ARTI

*Use Case:* Debuggers and Tracing tools need specific core related information to display

<span id="page-4-4"></span>**[RS\_ARTICP\_00002] Support for core specific current application parameter** d

*Description:* The ARTI template shall define a parameter that contains the evaluation for the "current application" that is running on a specific core. *Rationale:* ARTI needs to know which application is running at a core at a specific time. 5

5 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

ARTI needs core specific evaluations. The Template shall define a "class" to define additional parameters to cores as well as an "instance" to define values

of specific cores. The core instance shall include a reference to the

<span id="page-4-2"></span>**4.2 Functional Requirements on ARTI Template**

<span id="page-4-3"></span>**[RS\_ARTICP\_00001] Support for core specific ARTI additions** d

support of AUTOSAR Components

4

*Use Case:* Debuggers and Tracing tools need to know the current application to display

<span id="page-5-0"></span>**[RS\_ARTICP\_00003] Support for core specific current task parameter** d

"current task" that is running on a specific core. *Rationale:* ARTI needs to know which task is running at a core at a specific time.

<span id="page-5-1"></span>**[RS\_ARTICP\_00004] Support for core specific last error parameter** d

"last error" that happened on a specific core.

<span id="page-5-2"></span>**[RS\_ARTICP\_00005] Support for OS specific ARTI additions** d

*Rationale:* ARTI needs to know which error happened at a core at a specific time.

*Description:* The ARTI template shall define a mechanism to allow OS specific ARTI

5

6 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Description:* The ARTI template shall define a parameter that contains the evaluation for the

*Use Case:* Debuggers and Tracing tools need to know the current task to display and trace

*Description:* The ARTI template shall define a parameter that contains the evaluation for the

*Use Case:* Debuggers and Tracing tools need to know the last error to display and trace

*Dependencies:* Support for core specific ARTI additions

*Dependencies:* Support for core specific ARTI additions

*Dependencies:* Support for core specific ARTI additions

the core activity.

parameters.

the core activity.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

*Type:* Valid

*Type:* Valid

*Type:* Valid

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

and trace the core activity.

support of AUTOSAR Components

4

of the OS. The OS instance shall include a reference to the

*Use Case:* Debuggers and Tracing tools need specific OS related information to display

<span id="page-6-0"></span>**[RS\_ARTICP\_00006] Support for OS specific application mode parameter** d

"application mode" of this OS. It shall include a reference to

*Use Case:* Debuggers and Tracing tools need to know the application mode to display and

*Rationale:* ARTI needs to know which application mode the OS is running at a specific

EcucDefs/Os/OsOS.

and trace the OS activity.

EcucDefs/Os/OsAppMode.

<span id="page-6-1"></span>**[RS\_ARTICP\_00007] Support for task specific ARTI additions** d

*Description:* The ARTI template shall define a mechanism to allow task specific ARTI

of the task. The task instance shall include a reference to the

*Use Case:* Debuggers and Tracing tools need specific task related information to display

7 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Dependencies:* Support for OS specific ARTI additions

trace the OS activity.

ARTI needs OS specific evaluations. The Template shall define a "class" to define additional parameters to an OS as well as an "instance" to define values

The ARTI template shall define a parameter that contains the evaluation for the

ARTI needs task specific evaluations. The Template shall define a "class" to define additional parameters to a task as well as an "instance" to define values

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Type:* Valid

*Type:* Valid

*Dependencies:* –

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

time.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

parameters.

EcucDefs/Os/OsTask.

and trace the task activity.

<span id="page-6-2"></span>**[RS\_ARTICP\_00008] Support for SWC specific ARTI additions** d

support of AUTOSAR Components

*Description:* The ARTI template shall define a mechanism to allow SWC specific ARTI

*Use Case:* Debuggers and Tracing tools need specific SWC related information to display

The requirements in this section all concern how the ARTI description shall be defined. This chapter refines the requirements of RS\_ARTI\_915 specifically for Classic

<span id="page-7-1"></span>**[RS\_ARTICP\_00009] The ARTI description shall include a core class definition.** d

*Description:* Additional parameters to a core are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of a core class used by this

<span id="page-7-2"></span>**[RS\_ARTICP\_00010] The ARTI description for a core class shall include a "cur-**

*Description:* A core class shall include a reference to a parameter definition that defines how

5

8 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

a specific value of "current application" parameter should be interpreted.

**rent application" reference to the interpret the parameter value** d

EcucDefs/Rte/RteSwComponentInstance.

and trace the SWC activity.

<span id="page-7-0"></span>**4.3 Functional Requirements on ARTI Description**

ARTI needs SWC specific evaluations. The Template shall define an "instance" to define values of an SWC. The SWC instance shall include a reference to the

*Type:* Valid

*Dependencies:* –

*Rationale:*

*Supporting Material:*

Platform.

*Type:* Valid

*Dependencies:* –

*Type:* Valid

*Supporting Material:*

parameters.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

ARTI Template.

implementation.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

*Use Case:* Evaluating the form of display for cores.

support of AUTOSAR Components

4

<span id="page-8-0"></span>**[RS\_ARTICP\_00011] The ARTI description for a core class shall include a "cur-**

*Description:* A core class shall include a reference to a parameter definition that defines how

<span id="page-8-1"></span>**[RS\_ARTICP\_00012] The ARTI description shall include instance definitions for**

*Description:* Additional parameter values to a core are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-8-2"></span>**[RS\_ARTICP\_00013] The ARTI description for a core instance shall include a**

9 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

of a specific core used by this implementation.

*Use Case:* Evaluating the parameter values of a core for debugging and tracing.

*Dependencies:* The ARTI description shall include a core class definition

**"current application" reference to evaluate the parameter value** d

*Rationale:* An ARTI consuming tool needs to know how to interpret the values for a

"current task", used by this implementation.

*Dependencies:* The ARTI description shall include a core class definition

following the ARTI Template.

*Use Case:* Defining the display for "current task".

a specific value of the "current task" parameter should be interpreted.

*Rationale:* An ARTI consuming tool needs to know how to interpret the values for a "current application", used by this implementation.

*Dependencies:* The ARTI description shall include a core class definition

*Use Case:* Defining the display for "current application".

**rent task" reference to the interpret the parameter value** d

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

*Type:* Valid

**all cores of the ECU.** d

*Type:* Valid

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

support of AUTOSAR Components

*Description:* A core instance shall include a reference to a parameter value that defines how to evaluate value of the "current application" parameter.

<span id="page-9-0"></span>**[RS\_ARTICP\_00014] The ARTI description for a core instance shall include a**

*Description:* A core instance shall include a reference to a parameter value that defines how

<span id="page-9-1"></span>**[RS\_ARTICP\_00015] The ARTI description for a core instance shall include a**

*Description:* A core instance shall include a reference to the definition of the core in Ecuc. *Rationale:* An ARTI consuming tool may need to evaluate the configuration of the core in

<span id="page-9-2"></span>**[RS\_ARTICP\_00016] The ARTI description shall include an OS class definition.** d

10 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

to evaluate value of the "current task" parameter.

"current task", used by this implementation.

*Use Case:* Evaluating the parameter value of "current task" of a specific core.

*Dependencies:* The ARTI description shall include a core class definition

*Dependencies:* The ARTI description shall include a core class definition

*Rationale:* An ARTI consuming tool needs to know how to evaluate the values for a

*Rationale:* An ARTI consuming tool needs to know how to evaluate the values for a "current application", used by this implementation.

*Use Case:* Evaluating the parameter value of "current application" of a specific core.

*Dependencies:* The ARTI description shall include a core class definition

**"current task" reference to evaluate the parameter value** d

*Type:* Valid

*Type:* Valid

*Type:* Valid

*Use Case:* -

*Supporting Material:*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

**reference to an Ecuc core definition** d

EcuC.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

*Supporting Material:*

*Supporting Material:*

support of AUTOSAR Components

*Description:* Additional parameters to an OS are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of an OS class used by this

<span id="page-10-0"></span>**[RS\_ARTICP\_00017] The ARTI description for an OS class shall include an appli-**

*Description:* An OS class shall include a reference to a parameter definition that defines

*Rationale:* An ARTI consuming tool needs to know how to interpret the values for the application mode, used by this implementation.

<span id="page-10-1"></span>**[RS\_ARTICP\_00018] The ARTI description shall include an instance definitions**

*Description:* Additional parameter values to an OS are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-10-2"></span>**[RS\_ARTICP\_00019] The ARTI description for an OS instance shall include an**

11 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

of a specific OS used by this implementation.

*Use Case:* Evaluating the parameter values of an OS for debugging and tracing.

*Dependencies:* The ARTI description shall include an OS class definition

**application mode reference to evaluate the parameter value** d

how a specific value of the application mode parameter should be interpreted.

*Type:* Valid

*Dependencies:* –

*Type:* Valid

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

ARTI Template.

implementation.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

**for the OS of the ECU.** d

*Type:* Valid

*Use Case:* Evaluating the form of display for cores.

**cation mode reference to the interpret the parameter value** d

*Dependencies:* The ARTI description shall include an OS class definition

*Use Case:* Defining the display for "application mode".

following the ARTI Template.

support of AUTOSAR Components

*Description:* An OS instance shall include a reference to a parameter value that defines how to evaluate value of the application mode parameter. *Rationale:* An ARTI consuming tool needs to know how to evaluate the values for the application mode, used by this implementation.

<span id="page-11-0"></span>**[RS\_ARTICP\_00020] The ARTI description for an OS instance shall include a ref-**

*Description:* An OS instance shall include a reference to the definition of the AppMode in

<span id="page-11-1"></span>**[RS\_ARTICP\_00021] The ARTI description for an OS instance shall include a ref-**

*Description:* An OS instance shall include a reference to the definition of the OS in Ecuc. *Rationale:* An ARTI consuming tool may need to evaluate the configuration of the OS in

<span id="page-11-2"></span>**[RS\_ARTICP\_00022] The ARTI description shall include a task class definition.** d

12 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Rationale:* An ARTI consuming tool may need to evaluate the configuration of the

*Dependencies:* The ARTI description shall include an OS class definition

*Dependencies:* The ARTI description shall include an OS class definition

*Use Case:* Evaluating the parameter value of the application mode of a specific OS.

*Dependencies:* The ARTI description shall include an OS class definition

*Type:* Valid

*Type:* Valid

*Use Case:* -

*Type:* Valid

*Use Case:* -

*Supporting Material:*

*Supporting Material:*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

**erence to an Ecuc AppMode definition** d

Ecuc.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

**erence to an Ecuc OS definition** d

EcuC.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

AppMode in EcuC.

*Supporting Material:*

support of AUTOSAR Components

*Description:* Additional parameters to a task are collected in a class definition, following the

*Rationale:* An ARTI consuming tool needs to know the layout of a task class used by this

<span id="page-12-0"></span>**[RS\_ARTICP\_00023] The ARTI description shall include instance definitions for**

*Description:* Additional parameter values to a task are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-12-1"></span>**[RS\_ARTICP\_00024] The ARTI description for a task instance shall include a ref-**

*Description:* A task instance shall include a reference to the definition of the task in Ecuc. *Rationale:* An ARTI consuming tool may need to evaluate the configuration of the task in

<span id="page-12-2"></span>**[RS\_ARTICP\_00025] The ARTI description shall include instance definitions for**

13 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

of a specific task used by this implementation.

*Use Case:* Evaluating the parameter values of a task for debugging and tracing.

*Dependencies:* The ARTI description shall include a task class definition

*Dependencies:* The ARTI description shall include a task class definition

*Type:* Valid

*Dependencies:* –

**all tasks of the ECU.** d

*Type:* Valid

*Supporting Material:*

*Supporting Material:*

ARTI Template.

implementation.

*Use Case:* Evaluating the form of display for task.

following the ARTI Template.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

**erence to an Ecuc task definition** d

EcuC.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

*Type:* Valid

*Use Case:* -

**all SWCs of the ECU.** d

*Supporting Material:*

support of AUTOSAR Components

*Description:* Additional parameter values to an SWC are collected in an instance definition,

*Rationale:* An ARTI consuming tool needs to know how to evaluate the parameter values

<span id="page-13-1"></span>**[RS\_ARTICP\_00026] The ARTI description for an SWC instance shall include a**

*Description:* An SWC instance shall include a reference to the definition of the core in Ecuc

*Rationale:* An ARTI consuming tool may need to evaluate the configuration of the core in

<span id="page-13-2"></span>**[RS\_ARTICP\_00027]**{DRAFT} **The ARTI description for an SWC instance shall**

*Description:* An SWC instance shall include a reference to the definition of the SwcInstance

The requirements in this section are related to how code is located in the ECU memory.

14 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Rationale:* An ARTI consuming tool may need to evaluate the configuration of the

of a specific SWC used by this implementation.

*Use Case:* Evaluating the parameter values of an SWC for debugging and tracing.

following the ARTI Template.

*Type:* Valid

*Dependencies:* -

*Type:* Valid

*Dependencies:* - *Use Case:* -

*Type:* draft

*Dependencies:* - *Use Case:* -

*Supporting Material:*

*Supporting Material:*

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

**reference to an Ecuc core definition** d

EcuC.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

in Ecuc.

-

c*[\(RS\\_Main\\_01025,](#page-19-0) [RS\\_Main\\_01026\)](#page-20-3)*

that runs this SWC.

**include a reference to an Ecuc SwcInstance definition** d

SwcInstance in EcuC.

<span id="page-13-0"></span>**4.4 Functional Requirements regarding locating**

*Supporting Material:*

support of AUTOSAR Components

<span id="page-14-3"></span>**[RS\_ARTICP\_00028]**{DRAFT} **The locating process shall allow grouping of**

non-intrusive tracing would be supported.

*Use Case:* Highly efficient tracing of tasks, runnables, functions belonging to dedicated

<span id="page-14-2"></span>**[RS\_ARTICP\_04090] A configurable list of error report receivers shall be pro-**

*Description:* The Default Error Tracer shall support a configurable list of functions for fan-out

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

<span id="page-14-1"></span>**[RS\_ARTICP\_04086] Report errors shall contain a dedicated set of information** d

15 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

of received error reports. This list can be empty. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298).

Many processors support instruction tracing ("flow-tracing") which consumes high band-width and also special versions of the processor (cf. Infineon AURIX

instruction traces provide far more details than necessary. So for tracing tasks, runnables, etc. instruction tracing is not the right method. More and more processors allow efficient tracing (without any software instrumentation) on a function level as long as the functions to trace are located in the same memory region (in which no other function must be located). Runnables and typically also tasks are implemented as functions so when AUTOSAR offered a way to group all tasks and runnables into memory regions of their own, such efficient

Processors which support non-intrusive high-level tracing need objects to trace ("traceables") such as tasks, runnables, etc. to be located "together" in a

emulation device). When looking at e.g. the level of tasks or runnables,

**"traceables" into separate memory regions.** d

memory-region.

SW-Cs etc.

-

<span id="page-14-0"></span>**4.5 Default Error Tracer (DET)**

–

*Type:* draft

*Description:*

*Rationale:*

*Supporting Material:*

**vided** d

*Dependencies:* –

c*[\(RS\\_Main\\_01026\)](#page-20-3)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-19-1)*

*Supporting Material:*

support of AUTOSAR Components

Error reports, which the Default Error Tracer receives, shall consist of the ID of the reporting module, the ID of reporting instance, the ID of the API service in

During software development phase a BSW module has been called using wrong parameters. Due to communication of some tracing information the

which the error has been detected and the error ID itself. *Rationale:* For optimal support of the error tracing some tracing information is necessary.

<span id="page-15-0"></span>**[RS\_ARTICP\_04087] The Default Error Tracer shall provide a development error**

*Rationale:* It shall be possible to perform error tracing during development of applications.

<span id="page-15-1"></span>**[RS\_ARTICP\_04089] The DET module shall support fan-out of received error re-**

*Description:* The Default Error Tracer shall forward each received error report by calling each element of a configurable list of functions. *Rationale:* This implements the debugging concept in R4.0 (DocumentId 298)

*Use Case:* Even development errors shall be captured by the Log and Trace functionality. Error Handling shall be enabled to react on development errors

5

16 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

During software development phase a applictaion has received an unexpected response by a BSW module. By generating a development error and reporting

*Description:* The Default Error Tracer shall be accessible by applications to report

it to the DET, configuration errors can be detected.

location of the error source will be supported.

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-19-1)*

**report reception service** d

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-19-1)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

–

–

development error.

*Description:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

**ports** d

support of AUTOSAR Components

4

<span id="page-16-0"></span>**[RS\_ARTICP\_04085] The Default Error Tracer shall provide an interface to receive**

*Description:* The Default Error Tracer shall provide an interface to get a development error

<span id="page-16-1"></span>**[RS\_ARTICP\_04101] The DET module shall forward its trace events to the DLT** d

• This error is forwarded by the DET to the DLT

17 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

During software development phase a BSW module has been called using wrong parameters. By generating a development error and reporting it to the

The DET receives trace events from errors from the BSW and application during debugging time. If a DLT module exists, these events should be forwarded to the DLT to collect logs and traces only in one instance.

To have an overview of all log, trace and error messages and to set all of them in the correct context, it is important to have all these messages and events in one list (context). Also it is not practicable to use more than one mechanism to report errors, logs and traces to a debugging interface. So all these sources

• A debugging scenario, an application or BSW Module uses the DET

• The DLT turns these events in the DLT format and sends it over the debugging interface, together with all the other logs and traces

*Rationale:* An interface will be needed to enable handling of development errors

DET, configuration errors can be detected.

should be routed to the DLT.

interface to trace an error

*Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-19-1)*

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

*Type:* Valid

**error reports** d

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP *Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-19-1)*

–

–

report.

–

c*[\(RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00100\)](#page-19-2)*

support of AUTOSAR Components

<span id="page-17-0"></span>**[RS\_ARTICP\_04143] The Default Error Tracer shall provide an interface to receive**

to allow continuation of intended program flow.

continue appropriate in a deterministic manner.

to allow continuation of intended program flow.

seldom occurring transient hardware faults.

*Rationale:* An interface will be needed to enable handling of transient faults, caused by

<span id="page-17-2"></span>**[RS\_ARTICP\_04145] The Default Error Tracer shall forward received runtime er-**

5

18 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-17-1"></span>**[RS\_ARTICP\_04144] The Default Error Tracer shall provide an interface to receive**

The Default Error Tracer shall provide an interface to get a runtime error report, issued by BSW modules. The Default Error Tracer returns to the caller in order

The Default Error Tracer shall provide an interface to get a transient fault report, issued by BSW modules. The Default Error Tracer returns to the caller in order

• Peripheral action lasts accidentally longer than expected (and specified)

• CAN controller goes offline due to bit-flip in its control register

An interface will be needed to enable handling of runtime errors, caused by seldom occurring systematic faults. The caller will handle the error and

**runtime error reports** d

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

**transient fault reports** d

*Type:* Valid

*AppliesTo:* CP *Dependencies:* –

*Type:* Valid

–

c*[\(RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00100\)](#page-19-2)*

–

c*[\(RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00100\)](#page-19-2)*

**ror reports to configured integrator code** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

support of AUTOSAR Components

4

order to allow continuation of intended program flow. *Rationale:* Integrator shall be able to recognize runtime errors and to handle in an

*Use Case:* CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

<span id="page-18-1"></span>**[RS\_ARTICP\_04146] The Default Error Tracer shall forward received transient**

allow continuation of intended program flow.

controller as intended.

*Rationale:* Integrator shall be able to recognize transient faults and to handle in an appropriate manner and to advice the reporter.

The following table references the features specified in [\[3\]](#page-20-4) and links to the fulfillments

19 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

**Feature Description Satisfied by**

The Default Error Tracer shall propagate all received transient fault report using configurable callout. The received callout return value shall be returned to the reporter of the transient fault. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in order to

• CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall re-initialize the CAN controller. • CAN controller goes offline due to bit-flip in its control register. Integrator decides that reporting CAN driver shall treat offline state of CAN

appropriate manner.

The Default Error Tracer shall propagate all received runtime error reports using configurable callout. The received callout return value shall be returned to the reporter of the runtime error. If no callout has been configured, a default return value shall be provided. The Default Error Tracer returns to the caller in

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

of these.

*AppliesTo:* CP *Dependencies:* –

–

c*[\(RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00100\)](#page-19-2)*

<span id="page-18-0"></span>**5 Requirements Tracing**

*AppliesTo:* CP *Dependencies:* –

*Type:* Valid

–

c*[\(RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00100\)](#page-19-2)*

**fault reports to configured integrator code** d

support of AUTOSAR Components

<span id="page-19-1"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-19-2"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic

<span id="page-19-0"></span>**[RS\_Main\_01025]** AUTOSAR shall support debugging of software on the target and onboard

20 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

Software

support of AUTOSAR Components

AUTOSAR CP R20-11

[\[RS\\_ARTICP\\_04085\]](#page-16-0) [\[RS\\_ARTICP\\_04086\]](#page-14-1) [\[RS\\_ARTICP\\_04087\]](#page-15-0) [\[RS\\_ARTICP\\_04089\]](#page-15-1) [\[RS\\_ARTICP\\_04090\]](#page-14-2) [\[RS\\_ARTICP\\_04101\]](#page-16-1) [\[RS\\_ARTICP\\_04143\]](#page-17-0) [\[RS\\_ARTICP\\_04144\]](#page-17-1) [\[RS\\_ARTICP\\_04145\]](#page-17-2) [\[RS\\_ARTICP\\_04146\]](#page-18-1)

[\[RS\\_ARTICP\\_04085\]](#page-16-0) [\[RS\\_ARTICP\\_04143\]](#page-17-0) [\[RS\\_ARTICP\\_04144\]](#page-17-1) [\[RS\\_ARTICP\\_04145\]](#page-17-2) [\[RS\\_ARTICP\\_04146\]](#page-18-1)

[\[RS\\_ARTICP\\_00001\]](#page-4-3) [\[RS\\_ARTICP\\_00002\]](#page-4-4) [\[RS\\_ARTICP\\_00003\]](#page-5-0) [\[RS\\_ARTICP\\_00004\]](#page-5-1) [\[RS\\_ARTICP\\_00005\]](#page-5-2) [\[RS\\_ARTICP\\_00006\]](#page-6-0) [\[RS\\_ARTICP\\_00007\]](#page-6-1) [\[RS\\_ARTICP\\_00008\]](#page-6-2) [\[RS\\_ARTICP\\_00009\]](#page-7-1) [\[RS\\_ARTICP\\_00010\]](#page-7-2) [\[RS\\_ARTICP\\_00011\]](#page-8-0) [\[RS\\_ARTICP\\_00012\]](#page-8-1) [\[RS\\_ARTICP\\_00013\]](#page-8-2) [\[RS\\_ARTICP\\_00014\]](#page-9-0) [\[RS\\_ARTICP\\_00015\]](#page-9-1) [\[RS\\_ARTICP\\_00016\]](#page-9-2) [\[RS\\_ARTICP\\_00017\]](#page-10-0) [\[RS\\_ARTICP\\_00018\]](#page-10-1) [\[RS\\_ARTICP\\_00019\]](#page-10-2) [\[RS\\_ARTICP\\_00020\]](#page-11-0) [\[RS\\_ARTICP\\_00021\]](#page-11-1) [\[RS\\_ARTICP\\_00022\]](#page-11-2) [\[RS\\_ARTICP\\_00023\]](#page-12-0) [\[RS\\_ARTICP\\_00024\]](#page-12-1) [\[RS\\_ARTICP\\_00025\]](#page-12-2) [\[RS\\_ARTICP\\_00026\]](#page-13-1) [\[RS\\_ARTICP\\_00027\]](#page-13-2)

<span id="page-20-3"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and profiling on the target and onboard

<span id="page-20-0"></span>**6 References**

<span id="page-20-1"></span>[1] System Template

<span id="page-20-4"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-20-2"></span>[2] Glossary

AUTOSAR\_TPS\_SystemTemplate

21 of 21 Document ID 916: AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile

AUTOSAR\_TR\_Glossary

support of AUTOSAR Components

AUTOSAR CP R20-11

[\[RS\\_ARTICP\\_00001\]](#page-4-3) [\[RS\\_ARTICP\\_00002\]](#page-4-4) [\[RS\\_ARTICP\\_00003\]](#page-5-0) [\[RS\\_ARTICP\\_00004\]](#page-5-1) [\[RS\\_ARTICP\\_00005\]](#page-5-2) [\[RS\\_ARTICP\\_00006\]](#page-6-0) [\[RS\\_ARTICP\\_00007\]](#page-6-1) [\[RS\\_ARTICP\\_00008\]](#page-6-2) [\[RS\\_ARTICP\\_00009\]](#page-7-1) [\[RS\\_ARTICP\\_00010\]](#page-7-2) [\[RS\\_ARTICP\\_00011\]](#page-8-0) [\[RS\\_ARTICP\\_00012\]](#page-8-1) [\[RS\\_ARTICP\\_00013\]](#page-8-2) [\[RS\\_ARTICP\\_00014\]](#page-9-0) [\[RS\\_ARTICP\\_00015\]](#page-9-1) [\[RS\\_ARTICP\\_00016\]](#page-9-2) [\[RS\\_ARTICP\\_00017\]](#page-10-0) [\[RS\\_ARTICP\\_00018\]](#page-10-1) [\[RS\\_ARTICP\\_00019\]](#page-10-2) [\[RS\\_ARTICP\\_00020\]](#page-11-0) [\[RS\\_ARTICP\\_00021\]](#page-11-1) [\[RS\\_ARTICP\\_00022\]](#page-11-2) [\[RS\\_ARTICP\\_00023\]](#page-12-0) [\[RS\\_ARTICP\\_00024\]](#page-12-1) [\[RS\\_ARTICP\\_00025\]](#page-12-2) [\[RS\\_ARTICP\\_00026\]](#page-13-1) [\[RS\\_ARTICP\\_00027\]](#page-13-2) [\[RS\\_ARTICP\\_00028\]](#page-14-3)