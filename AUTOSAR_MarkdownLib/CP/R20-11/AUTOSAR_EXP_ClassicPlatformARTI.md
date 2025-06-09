of AUTOSAR RunTimeInterface

• Introduced chapter Example

• Updated chapter Example

Configuration with ECUC changes

Implementations

• Initial release

**Document Title** Explanatory Document for usage

**Document change history Change History**

1 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 896

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Run-Time Interface](#page-5-0) 6

[3 OS](#page-10-0) 11

[4 RTE](#page-15-0) 16

[5 Example Configurations](#page-16-0) 17

[6 Example Implementations](#page-26-0) 27

[7 Outlook](#page-30-0) 31

[8 Document Information](#page-31-0) 32

3 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

[8.1 Related documentation](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.1 Input documents & related standards and norms](#page-31-2) . . . . . . . 32 [8.1.2 Related specification](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . 32

[5.1 Static Debugging](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 OS Task Tracing](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[6.1 Standard Hook Implementation for Hardware Tracing](#page-26-1) . . . . . . . . . . 27 [6.1.1 OS Instrumentation](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . 27 [6.1.2 RTE Instrumentation](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30

[3.1 State Model](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Hooks](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 ECUC](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[2.1 Trace Techniques](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.1 Hardware Tracing](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.2 Software Tracing](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Static Debugging](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.3 OS Awareness](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.4 ARTI at a glance](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Who should read this document?](#page-3-1) . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Objectives](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.3 Summary of use-cases](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-2"></span>**1.2 Objectives**

purely automotive systems.

debugger is available.

promote competition and innovation.

system, such as the inter-task messages and their values.

tion.

**tracing**.

<span id="page-3-1"></span>**1.1 Who should read this document?**

This EXPlanatory document is intended to describe the steps which are necessary for OS Vendors, RTE Vendors, Debugger Vendors and Timing Tool Vendors to implement the necessary parts to support the AUTOSAR Run-Time Interface Software Specifica-

ARTI is a set of standards for debugging and tracing the run-time behavior of embedded systems. Its origin is in the automotive sector, specifically as a concept document developed for the AUTOSAR development partnership, but its scope is not limited to

ARTI aims to make it possible for tools from multiple different vendors to collect and exchange runtime data from embedded systems in a standardized way, and hence

ARTI describes interfaces needed to support (a) **static debugging** and (b) **dynamic**

**Static debugging** typically involves having an in-circuit debugger connected to the embedded system. Whenever the debugger halts the execution of the system, you can inspect the system's state (registers, stack and data). Decoding the meaning of the state is not necessarily straightforward in any medium or large scale system. ARTI allows the software be described in terms of its architectural concepts and components, so that the debugger can display a much more meaningful representation of the system state. One example is that the debugger could show a list of the tasks in the system along with their state, priority and execution time. It could also show other parts of the

**Dynamic tracing** on the other hand operates with the embedded system running at normal speed and without interruption. The system records the points in time at which specific events occur and passes this information on to some analysis tool or viewer. As before, ARTI allows these system events to be described so that the analysis tool - viewer can interpret them in terms of architectural concepts and components. Views can be constructed showing the execution pattern of tasks, and statistics based on response times and execution times can be calculated. Dynamic tracing can be achieved with minimal or zero instrumentation of the code where an ARTI compatible in-circuit

The name ARTI was chosen as a nod to a previous automotive standard called ORTI. Whereas ORTI was specified focusing just on debugging embedded operating system, ARTI is intended to be capable of bringing debugging and tracing to all layers of the

4 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

software stack. This document first describes the motivation and reasoning for the ARTI specifications without going into the technical details. These are added in later

The following two use-cases should provide an idea of what is expected by the

**Static debugging** A typical use-case is the debugging and stepping through the code execution during integration phase of an ECU. For the analysis of a failure in application software code it is always helpful to understand the OS context, meaning in which task

**Dynamic tracing** Continuous testing ECUs on timing of the real time software is not always the standard during software development. Most of the time resource consumption is only measured statically (e.g. memory consumption). But typically some tests, especially affected by stimulating the software with the car environment sporadically fail without no obvious reason. If shifts in the scheduling and misses in timing deadlines are not considered, this source of failure can not be determined. Tracing the dynamic run-time behavior of the software architecture is therefore an important use-case for

5 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

AUTOSAR Run-Time Interface to enable AUTOSAR aware debugging.

sections.

<span id="page-4-0"></span>**1.3 Summary of use-cases**

the AUTOSAR AutosarRunTimeInterface.

has the error occurred.

Capturing the software architecture's dynamic run-time behavior in the field is not easy. The effort to be spend to evaluate simple performance characteristics like CPU load or timing metrics can be tremendously high, depending on the project. There are usually many parts in the tool chain involved which need to work togehter very well in order to

In order to explain how the AUTOSAR Run-Time Interface is trying to overcome those generally described problems it is necessary to have a look at the techniques which

For tools to capture the software's behavior at run-time, there are many ways to do so. Each one of them has its advantages and disadvantages. But basically to capture for a longer period the software's dynamic aspects, resources are necessary. Either ECU resources such as processing time or silicon resources such as trace interface and processor pins or even bus resources. The following sub chapters should provide a brief insight into the different trace techniques and therefore an understanding, why

In hardware tracing the main challenge is to lift the information from hardware to system level. Meaning to interpret assembly and low level instructions as execution of an OS Task or any other configuration and software architecture relevant artifacts. There are generally speaking two ways of tracing techniques with some minor silicon vendor and implementation specific differences. Program Flow Tracing (Instruction Trace) and Data

Program Flow Tracing: with this approach assembly instructions such as jump, branch or other (vendor dependent) set of instructions create an trace event which is multiplexed and stored on the on-chip buffer or directly streamed off the target. This technique provides a fine granular insight in the code executed on the target. This comes of course at the cost of high bandwidth interfaces or limited measurement time in the on chip case. Important for the ARTI approach is to know: with instruction trace the OS internal state variables can not be seen to the trace unit and therefore the states of

Data Tracing: with the data trace approach data read and write access to most of the memory areas can create a trace event message and export the operation without run-time overhead to the on chip trace buffer or output stream. If the OS internal variables are known, with this approach Task and ISR states can be exported. In a modern AUTOSAR systems there is no state variable or other tracking mechanisms for

6 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<span id="page-5-0"></span>**2 Run-Time Interface**

provide meaningful and correct results.

<span id="page-5-1"></span>**2.1 Trace Techniques**

<span id="page-5-2"></span>**2.1.1 Hardware Tracing**

Tasks and ISRs can not be derived.

Tracing.

need to be used to get to the intended result.

ARTI is approached in the way it is introduced later on.

Runnables. Therefore, observing Runnables by means of data tracing write accesses to global data object is not natively supported by the RTE. Adding manually a variable to be used in the VFB Hooks for example, only for means of data tracing is often referred to as instrumentation. With this approach trace events are created only by scheduling

Hardware tracing requires that the microcontroller is equipped with an on-chip trace unit/logic. With software based tracing the events can be captured and stored on target in the on-chip memory. Usually in CPU idle, the data can be send off the ECU via the connected bus interfaces, like CAN or Ethernet. The approach is therefore quite similar to data tracing with instrumentation with the difference, that the interface to send the

One very important use-case for ECU development and integration is the debugging of the embedded software. For users to debug the software, information about the current running Task or ISR can be pretty helpful. Therefore, the ARTI file provides information

One already successful attempt to standardize the access for tracing tools to the OS internals for the OSEK platform is represented by the ORTI (OSEK Run-Time Interface) standard. Information about the Task Stack, Current Running Task, Current Running ISR and the knowledge to decode the Task State from the OS internals was stored in an .ORTI file. For AUTOSAR and especially multi-core projects the standard is not fitting anymore. With the merge from single-core OS to multi-core OS the tracking of Task and ISR states became more complex. Expressions, Pointer handling and so on are difficult to trace during the code execution. Additionally the ORTI standard is not aware about RTE features. But most importantly: Software based tracing is not

The objective of ARTI is to extend this OS awarenss and make the debug, trace and other run-time tools aware of additional AUTOSAR modules such as RTE and SchM.

7 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

information off the chip is most probably a bus instead of a debug interface.

to the debugger about the relevant OS internal state variables.

behavior at run-time.

<span id="page-6-0"></span>**2.1.2 Software Tracing**

<span id="page-6-1"></span>**2.2 Static Debugging**

<span id="page-6-2"></span>**2.3 OS Awareness**

standardized within ORTI.

The general idea of ARTI is more than to achieve easy "OS Awareness" for debuggers. Starting from a common understanding about scheduling state machines, with a common exchange format for debug and trace configuration. Additionally, exchanging runtime measurements up to their interpretation affects the range of the AUTOSAR/ASAM Run-Time Interface. One of the ARTI goals is to achieve a standard to configure, gather and process as well as to evaluate vendor independent AUTOSAR projects run-time behavior. To achieve this workflow and standardization aims, also a trace exchange format has to be standardized as well as common timing parameters. The Timing

The following list describes the necessary steps to be taken for an ARTI workflow and

*ASAM-ARTI*

ARTI EcuC Containers ARTI EcuC Containers

Parameters and the trace format is covered by the ARTI ASAM standard.

**ARTI Dataflow with ASAM**

ARTI Description ARTI Description

**1.**

*AUTOSAR-ARTI*

Arti.c/h Arti.c/h

*AUTOSAR ASAM*

<span id="page-7-1"></span>**Figure 2.1: ARTI Dataflow**

8 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

provides

Hook-Generator (by tool provider) (pre-compile)

Build process ELF ELF creates

creates

macros/ callouts

ARTI OS Description ARTI OS Description

**1. 2.**

<span id="page-7-0"></span>**2.4 ARTI at a glance**

their artifact files.

creates

OS.c OS.c

AUTOSAR OS Generator

configures

OS ARXML OS ARXML

RunTimeInterface AUTOSAR CP R20-11

MDF Trace + Profiling Data MDF Trace + Profiling Data

**3. + 4**

exports

Trace/Timing Analysis Tool

ECU

Debugging/Tracing Tool accesses

The ARTI ECU Configuration Parameters containers fulfill rather two purposes. For once they store the Trace/Debug Configuration of the AUTOSAR project. Aside of that, the gathering of all ARTI containers replaces the informa-

Currently there are four ARTI ECU Configuration Parameter Containers available within the ARTI ECUC Module Definition: ArtiValues, ArtiGeneric, ArtiHardware and ArtiOs. Depending on the use-case a different set of Parameter Container

**ArtiValues** The ARTI ECUC Container takes care about storing all actual trace and debug information. It is necessary for all ARTI use-cases. It collects the names of all ARTI relevant variables, f.e. the layout of the OS Hooks with a TypeMap to map Task and ISR Ids to the names, or the task state expressions for static debugging, which are referenced from ArtiHardware.

**ArtiOs** The ARTI OS container stores basically the OS configuration with a view for tracing and debug tools. It describes mainly all available Tasks and ISRs. Additionally it defines which debug or trace feature is enabled for the referenced OS configuration, while the ARTI container sums up which ARTI

**ArtiHardware** The ARTI Hardware container stores all references for the currently running Task and ISR OS variables for each core, while the actual variable is stored in the ARTI component. This container is only necessary for static debugging and establishes the connection between CurrentRun-

**ArtiGeneric** The ARTI Generic container provides the possibility for ARTI OS and RTE vendors to add additional information to the ARTI files, which is not standardized. It can be used to store the start address of an Task for example. The ArtiGeneric container is not mandatory to be used in any

After configuration of the AUTOSAR project, the tracing tool vendor specific hook implementations needs to be generated. Intentionally the trace tool reads therefore the used ARTI ECUC files (split ECUC or merged) and generates out of them the C-code implementation of the ARTI hooks. After adding them to the build process the project is able to be compiled. Background of that workflow is mainly, that the hook macros can be expanded to void and therefore

9 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

hooks, variables and so on are available in the project in total.

ningTask, CurrentRunningIsr and the ECU core.

1. **ECU Configuration (ARXML) - AUTOSAR**

tion provided by an ORTI file.

needs to be configured.

use-case.

2. **Hook Generator - AUTOSAR**

be switched on and off after configuration.

After compilation of the whole project the AUTOSAR Run-Time Interface part of standardization basically ends. The customer is now able to debug or trace the project with a view on OS run-time parameters. During the recording of the Task and ISR transitions signalized by the OS hooks, the tracing vendor stores the timestamp and scheduling event which has taken place. The set of scheduling transitions is defined by the OS hooks and signalize a state transition

The trace exchange format basically stores the scheduling events with a timestamp and additionally stores the information which scheduling entity is affected and which state diagram is to be used to calculate the possible timing parameters. As exchange format itself the well known ASAM MDF (Measurement Data Format) is used for many reasons: First of all, it can store huge data amounts efficiently, it is well known in the industry as well as it stores data and

After the tracing data is available, the information of interest can be derived. The ASAM Run-Time Interface is therefore focusing on the topic of how interpret the data a set of metrics. With such an workflow the standardization approach should help to cover finding run-time issues in AUTOSAR projects. The timing parameters are intended to be storable in the MDF file, along with the

The artifact files and the dataflow for one ARTI aware project with both standardization

10 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

in one of the state diagrams for the affected scheduling entity (Task, ISR).

3. **Trace Format (MDF) - ASAM**

the description of the data at the same time.

4. **Timing Parameters (MDF) - ASAM**

approaches can be seen in figure [2.1.](#page-7-1)

trace data.

To achieve a vendor independent interpretation of the run-time behavior of an AUTOSAR ECU, ARTI defines state machines. The transitions between those states signalize the OS scheduling at run-time. In other words the state transitions can be understood as the implementation of the OS Hooks. Each time an OS Task is preempted by an ISR for example, the ARTI Hook macro signalizes the change in the OS Task's state transition. This has two advantages: Software based tracing can be used as well

The OS State Model, described in the SWS OS is supported by ARTI. But for a proper view with a timing tool, additional state information is necessary. Since there is no distinction between a preempted, released and activated task state an enhanced state machine is introduced. Depending on the features provided by the OS vendor, either the standard OS model can be used or the enhanced one for detailed analysis. To distinguish both state diagrams, the hook macro and therefore the available state transitions shall go by a different state machine description (Class Name). The ARTI Class name **AR\_CP\_OS\_TASK** is to be used for the standard OS Task states and

> <span id="page-10-2"></span>**Figure 3.1: Enhanced Task State Diagram AR\_CP\_OSARTI\_TASK**

11 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<span id="page-10-0"></span>**3 OS**

as data tracing and the result is the same.

**AR\_CP\_OSARTI\_TASK** for the enhanced state machine.

<span id="page-10-1"></span>**3.1 State Model**

<span id="page-11-1"></span>**Figure 3.2: Standard Task State Diagram AR\_CP\_OS\_TASK**

The ARTI hook macros are intended to signalize the state transitions of an schedulable entity. By intention they are designed to be macros, rather than functions to be able to minimize the overhead added in computing. The usage of the ARTI Hook can be switched off in the affected BSW Module. For example all OS ARTI macros are switched on with the define **OS\_USE\_ARTI**. With AUTOSAR release 4.4 the ARTI OS

**Listing 3.1: Enable or disable ARTI with one define**

<sup>4</sup> #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, \_eventName,

The layout of the ARTI Macro is quite generic. The main idea therefore is that users can also define their own macros. However, this approach is currently not fully standardized. For all standardized scheduling state machines, the **\_className** maps the macro to the state machine, while **\_eventName** describes the state transistion. The **\_contextName** should describe whether Interrupts are disabled or not, during the reading of the macro data while execution. Three different modes are possible, **\_USER** which indicates that the hook implementer can not disable interrupts and needs to provide correcting postprocessing in case of an interruption. **\_NOSUSP** indicates that the macro will be executed in an context where interrupts are locked. **\_SPRVSR** indicates that the hook makro can disable the interrupts itself. The **\_instanceName** should give

**Listing 3.2: Preprocessor conversion example for ARTI macros** <sup>1</sup> #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, \_eventName,

<sup>2</sup> ARTI\_TRACE\_\_ ## \_contextName ## \_\_ ## \_className ## \_\_ ## \_instanceName ## \_\_ ## \_eventName((instanceParameter),(eventParameter))

12 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

switch is not implemented yet, but will follow with 19-11.

information to which OS (name) the Task belongs to.

instanceParameter, eventParameter) \

instanceParameter, eventParameter) ((void)0)

<span id="page-11-0"></span>**3.2 Hooks**

<sup>1</sup> #ifdef OS\_USE\_ARTI <sup>2</sup> #include "arti.h"

<sup>3</sup> #else

<sup>5</sup> #endif

The **instanceParameter** and **eventParameter** are not literals such as all other macro parts **(\_....Name)**. The **instanceParameter** is used to handle the CoreId

**Listing 3.3: ARTI trace macro for OS Task Wait** <sup>1</sup> ARTI\_TRACE(NOSUSP, AR\_CP\_OSARTI\_TASK, OS, OsTask\_Wait, CoreId, TaskId);

At compile time, the preprocessor will replace the generic macro with all specific ARTI macros, if they have been implemented with an tracing vendor specific instrumentation.

**Listing 3.4: ARTI trace macro implementation for OS Task Wait** <sup>1</sup> #define ARTI\_TRACE\_\_NOSUSP\_\_AR\_CP\_OSARTI\_TASK\_\_OS\_\_OsTask\_Wait(CoreId,

The following section focuses on the ECUC representation of ARTI for OS tracing use-case. To configure and store the ARTI configuration for the hook based tracing the following ECUC containers are necessary: ARTI and ArtiOs. The ARTI container stores the Id mapping for Tasks and Cores as well as all available OS hook macros (figure [3.3\)](#page-12-1). The ArtiOs container stores all configured OS Tasks and references in the ArtiOsInstance EcucParamConfContainer all enabled hook macros, see therefore

+container

+container

+container

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiGeneric: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiHardware: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

<span id="page-12-1"></span>**Figure 3.3: Arti Ecuc Module Definition Class Diagram**

13 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

parameter, while the TaskId can be accessed via the **eventParameter**.

The double underscore should help to parse the macros easier.

Arti: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

TaskId) {;}

<span id="page-12-0"></span>**3.3 ECUC**

figure [3.4.](#page-13-0)

ArtiOsClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+container

+container

<span id="page-13-0"></span>**Figure 3.4: ArtiOs EcucParamConfContainer Class Diagram**

Examples for this use-case are available for the Arti EcucParamConfContainer in listing

**class ArtiValues**

**ArtiParameterTypeMap** TypeMap for translating Task Ids to Task Names for example

**ArtiValues Class ECUC Container Values**

**class ArtiOs**

**ArtiOs Class ECUC Container Values**

14 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**ArtiOsInstance** OS Expressions, such as Task State **ArtiOsTaskClass** Model representation of the ARTI Hook macros **ArtiOsTaskInstance** Instantiates a Task, with reference to the OS

[5.4,](#page-20-1) as well as for the ArtiOs EcucParamConfContainer in listing [5.5.](#page-24-0)

**ArtiExpression** Contains the OS expression string,

**ArtiObjectInstanceParameter** Instantiates an ArtiObject,

**ECUC Container Value Use-Case**

**ArtiHook** Model representation of the ARTI Hook macros **ArtiObjectClassParameter** Describes the properties of an ArtiObject,

**ECUC Container Value Note**

**ArtiConstant**

**ArtiOsClass**

+container

+container

ArtiOsTaskClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOsInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOsTaskInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiOsIsrClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

such as Task State expression

such as the CurrentRunningTask needs to references the TypeMap to evaluate the Id or Expression

like CurrentRunningTask variable for Core 0

ArtiOs: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

The ECUC Container description will change with AUTOSAR Release 19-11. With the class diagrams here AUTOSAR version 4.4 is described. In this version there are still some shortcomings which are not modeled. There is currently no ARTI representation

15 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**Current Limitations**

of an ISR.

An ARTI compliant RTE specification is currently in development. Most probably ARTI will use the VFB Tracing Hooks as an own trace client. The release of such an approach

16 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<span id="page-15-0"></span>**4 RTE**

is planned for AUTOSAR release 20-11.

<span id="page-16-0"></span>**5 Example Configurations**

**ARTI ECUConfiguration Parameters Container Arti**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00046.xsd"**>**

**DEFINITION-REF>**

**<SUB-CONTAINERS>**

**<CONTAINERS>**

ration for two use-cases.

task states.

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

<span id="page-16-1"></span>**5.1 Static Debugging**

The following two examples are intended to provide an example ARTI ECUC configu-

The ARTI ECU Configuration Parameter Container are intended to be configurable in such way that not all container parameters are necessary to be configured. The follwing listings show a minimal example how the three containers can be configured.

The ArtiValues container stores the available Os variables or expressions to track the

**Listing 5.1: ARTI ECUC Container ARXML Listing for ArtiValues**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti**</**

/EcucDefs/Arti/ArtiValues**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**ArtiExpression\_Core0\_CurrentTask**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiExpression**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiValues/ArtiExpression/ ArtiExpressionString**</DEFINITION-REF> <VALUE>**OsCfg\_Trace\_OsCore\_Core0\_Dyn.CurrentTask**</**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**StaticDebugging\_ARTI\_ECUC**</SHORT-NAME>**

**<SHORT-NAME>**ArtiValues**</SHORT-NAME>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**Arti**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE S=**""**>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**VALUE>**

**</PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

17 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</SHORT**

**<L-2 L=**"EN"**>**Current Running AUTOSAR Task.**</L-2>**

ArtiObjectClassParameter**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ StaticDebugging\_ARTI\_ECUC/Arti/

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

EcucDefs/Arti/ArtiValues/ ArtiObjectInstanceParameter/

The ArtiHardware container is necessary to describe all availabe cores for debugging. Additionally each core can reference the core dependend CurrentRunningTask

**Listing 5.2: ARTI ECUC Container ARXML Listing for ArtiHardware**

18 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

ArtiParameterTypeMap\_TaskExpr**</VALUE-REF>**

**<SHORT-NAME>**ArtiObjectInstanceParameter\_Core0\_CurrentTask

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

ArtiObjectInstanceParameterExpressionRef**</**

StaticDebugging\_ARTI\_ECUC/Arti/ArtiValues/ ArtiExpression\_Core0\_CurrentTask**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

ArtiObjectInstanceParameter**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

EcucDefs/Arti/ArtiValues/ArtiObjectClassParameter/ ArtiObjectClassParameterTypeMapRef**</DEFINITION-REF**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**ARTI ECUConfiguration Parameters Container ArtiHardware**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

variable.

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**

**-NAME>**

**<DESC>**

**</DESC>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<DESC>**

**</DESC>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**-REF>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**>**

**</SUB-CONTAINERS>**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**ArtiHardware**</SHORT-NAME>**

**<L-2>**Description**</L-2>**

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**VectorArtiHardwareCoreClass**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiHardware/ArtiHardwareCoreClass/ ArtiHardwareCoreClassCurrentTaskRef**</DEFINITION-**

StaticDebugging\_ARTI\_ECUC/Arti/ArtiValues/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

StaticDebugging\_ARTI\_ECUC/Arti/ArtiValues/ ArtiObjectInstanceParameter\_Core0\_CurrentTask**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ActiveEcuC/

ArtiHardwareCoreInstanceEcucCoreRef**</DEFINITION-**

EcuC/EcucHardware/EcucCoreDefinition\_C0**</VALUE-REF**

ArtiHardwareCoreInstanceCurrentTaskRef**</DEFINITION**

ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</**

/EcucDefs/Arti/ArtiHardware**</DEFINITION-REF>**

AUTOSAR/EcucDefs/Arti/ArtiHardware/ ArtiHardwareCoreClass**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**<SHORT-NAME>**VectorArtiHwCore\_0**</SHORT-NAME>**

AUTOSAR/EcucDefs/Arti/ArtiHardware/

EcucDefs/Arti/ArtiHardware/ ArtiHardwareCoreInstance/

EcucDefs/Arti/ArtiHardware/ ArtiHardwareCoreInstance/

19 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

ArtiHardwareCoreInstance**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**</ECUC-CONTAINER-VALUE>**

**ARTI ECUConfiguration Parameters Container ArtiOs**

**<ECUC-CONTAINER-VALUE S=**""**>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**<SUB-CONTAINERS>**

**<DESC>**

**</DESC>**

**NAME>**

**<SHORT-NAME>**ArtiOs**</SHORT-NAME>**

ORTI file.

The ArtiOs container in this simple example is just necessary to describe which task should be tracked for Os debugging in this example and references the task in the Os container. This is basically a duplication of information, but used to substitute the

**Listing 5.3: ARTI ECUC Container ARXML Listing for ArtiOs**

/EcucDefs/Arti/ArtiOs**</DEFINITION-REF>**

IdleTask\_C0".**</L-2>**

/IdleTask\_C0**</VALUE-REF>**

20 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**VendorArtiOsTaskInstance\_IdleTask\_C0**</SHORT-**

**<L-2 L=**"EN"**>**ARTI representation of EcuC Task "

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiOs/ArtiOsTaskInstance**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiOs/ArtiOsTaskInstance/ ArtiOsTaskInstanceEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ActiveEcuC/Os

<span id="page-20-0"></span>**5.2 OS Task Tracing**

OS Hooks and their layout.

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**ARTI ECUConfiguration Parameters Container Arti**

<span id="page-20-1"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00046.xsd"**>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**REF>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<CONTAINERS>**

The Arti container stores the TypeMaps for TaskId and CoreId, as well as the available

**Listing 5.4: ARTI ECUC Container ARXML Listing for ArtiValues**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti**</**

/EcucDefs/Arti/ArtiValues**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskRelease**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiValues/ArtiHook/ArtiHookContext

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiValues/ArtiHook/ArtiHookClass**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**OsTaskTracing\_ARTI\_ECUC**</SHORT-NAME>**

**<SHORT-NAME>**ArtiValues**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF> <VALUE>**NOSUSP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Release**</VALUE>**

21 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<VALUE>**AR\_CP\_OS\_TASKSCHEDULER**</VALUE>**

/EcucDefs/Arti/ArtiValues/ArtiHook/ ArtiHookEventName**</DEFINITION-REF>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**Arti**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskRelease**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/

ArtiHookEventName**</DEFINITION-REF>**

ArtiHookInstance**</DEFINITION-REF>**

ArtiHookContext**</DEFINITION-REF>**

ArtiHookClass**</DEFINITION-REF> <VALUE>**AR\_CP\_OS\_TASKSCHEDULER**</VALUE>**

ArtiHookInstanceParameterTypeRef**</DEFINITION-REF>**

ArtiHookEventParameterTypeRef**</DEFINITION-REF>**

/EcucDefs/Arti/ArtiValues/ArtiHook/ ArtiHookInstance**</DEFINITION-REF>**

EcucDefs/Arti/ArtiValues/ArtiHook/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

EcucDefs/Arti/ArtiValues/ArtiHook/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

OsTaskTracing\_ARTI\_ECUC/Arti/ArtiValues/ ArtiParameterTypeMap\_TaskId**</VALUE-REF>**

OsTaskTracing\_ARTI\_ECUC/Arti/ArtiValues/ ArtiParameterTypeMap\_CoreId**</VALUE-REF>**

**<VALUE>**VectorOsOs**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**NOSUSP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**VectorOsOs**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

22 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**</PARAMETER-VALUES>**

**<VALUE>**OsTask\_Release**</VALUE>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**<SHORT-NAME>**ArtiParameterTypeMap\_CoreId**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

/AUTOSAR/EcucDefs/Arti/ArtiValues/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/ ArtiHookEventParameterTypeRef**</DEFINITION-REF>**

OsTaskTracing\_ARTI\_ECUC/Arti/ArtiValues/ ArtiParameterTypeMap\_TaskId**</VALUE-REF>**

AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/ ArtiHookInstanceParameterTypeRef**</DEFINITION-**

OsTaskTracing\_ARTI\_ECUC/Arti/ArtiValues/ ArtiParameterTypeMap\_CoreId**</VALUE-REF>**

AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**<**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskId**</SHORT-NAME>**

**<REFERENCE-VALUES>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**/DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<VALUE>**0**</VALUE>**

**>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**Core0**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsCore\_Core0**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

23 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<SHORT-NAME>**INVALID\_TASK**</SHORT-NAME>**

/AUTOSAR/EcucDefs/Arti/ArtiValues/

**/DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<VALUE>**22**</VALUE>**

**>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<VALUE>**10**</VALUE>**

**>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**IdleTask\_C0**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

24 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**INVALID\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**IdleTask\_C0**</SHORT-NAME>**

/AUTOSAR/EcucDefs/Arti/ArtiValues/

**<SUB-CONTAINERS>**

AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**<**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/

AUTOSAR/EcucDefs/Arti/ArtiOs/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

ArtiOsTaskInstance/ArtiOsTaskInstanceEcucRef**</**

VendorArtiOsTaskInstance\_IdleTask\_C0**</VALUE-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ OsTaskTracing\_ARTI\_ECUC/Arti/ArtiOs/

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**notask**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**0xff**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**NO\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-24-0"></span>The ArtiOs container in this simple example is just necessary to describe which task should be tracked for OS tracing in this example and references the task in the OS container. This is basically a duplication of information, but used to substitute the ORTI file.

**Listing 5.5: ARTI ECUC Container ARXML Listing for ArtiOs**

/EcucDefs/Arti/ArtiOs**</DEFINITION-REF>**

25 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**ARTI ECUConfiguration Parameters Container ArtiOs**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<SHORT-NAME>**ArtiOs**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

/AUTOSAR/EcucDefs/Arti/ArtiValues/

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<SHORT-NAME>**VendorArtiOsInstance**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Actual values of the Vector OS**</L-2>**

EcucDefs/Arti/ArtiOs/ArtiOsInstance/ ArtiOsInstanceEcucRef**</DEFINITION-REF>**

EcucDefs/Arti/ArtiOs/ArtiOsInstance/ ArtiOsInstanceHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

OsTaskTracing\_ARTI\_ECUC/Arti/ArtiValues/ ArtiHook\_ArtiOs\_TaskRelease**</VALUE-REF>**

**<SHORT-NAME>**VendorArtiOsTaskInstance\_IdleTask\_C0**</SHORT-**

**<L-2 L=**"EN"**>**ARTI representation of EcuC Task "

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiOs/ArtiOsTaskInstance**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiOs/ArtiOsTaskInstance/ ArtiOsTaskInstanceEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ActiveEcuC/Os

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiOs/ArtiOsInstance**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ActiveEcuC/Os

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<DESC>**

**</DESC>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

/OsOS**</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

IdleTask\_C0".**</L-2>**

/IdleTask\_C0**</VALUE-REF>**

26 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**NAME>**

**<DESC>**

**</DESC>**

<span id="page-26-0"></span>**6 Example Implementations**

scheduling tracing techniques or use-cases.

users:

plementation for tracing vendors and users to lean on.

This chapter contains sample implementations of ARTI hook macros for typical

The ARTI hook macros provide the possibility to add tracing instrumentation to the AUTOSAR project with preserving freedom of implementation for tracing vendors. In addition to that the AUTOSAR Run-Time Interface proposes also an standardized im-

The following ARTI hook implementation focuses on the hardware tracing use-case. This way, an AUTOSAR stack vendor can provide the possibility to generate the complete executable, including ARTI macros and implementations, without the need of incorporating ARTI implementations of tracing vendors manually. Generally this implementation example is designed to overcome certain obstacles for hardware trace

<span id="page-26-1"></span>**6.1 Standard Hook Implementation for Hardware Tracing**

1. Microcontroller specific limitation on traceable amount of cores

5. Maximum guaranteed freedom of interference to the appication code

The data trace instrumentation is therefore an microcontroller atomic variable in order to guarantee minimum overhead while writing to it without any data stability mechanism being necessary. Each write access to it signalizes a state transition in one of the scheduling objects. It captures therefore the CoreId, scheduling entity Id and the state transition. While the ARTI trace macro ensures the injection at the correct places into the BSW without adding additional runtime overhead. In order to guarantee freedom of interference to the AUTOSAR project it is recommended to link the arti trace variables to a global accessible memory which is intended for measurement techniques such as the Infineon AURIX TriCore OLDA (Online Data Acquistion) memory or instrumentation

The ARTI hook macros can be enabled or disabled by the global parameter **OS\_USE\_ARTI**. This allows to switch off the OS feature also after code generation

27 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

2. Minimize runtime impact on the AUTOSAR project

3. Minimize impact on the hardware trace interface

without any remaining impact on the AUTOSAR project.

4. Ease hardware tracing setup

data trace memory.

<span id="page-26-2"></span>**6.1.1 OS Instrumentation**

The **arti\_os\_trace** variable layout encodes the ThreadId, which is the umbrella term in this case for OS Tasks and Category 2 ISRs, the microcontroller CoreId, as well as the ARTI state transition to which the scheduling entity transits to. With that approach the same tracing variable can be used for Task and ISR scheduling trace events. To ensure that the variable is in use, a validation bit is added. This helps to detect wether memory intialization accesses to the trace variable have triggered trace messages, to be determined as no valid state transition at startup measurements.

To identify the trace event and the respective hook called in the OS, the state transition enumerations for the trace variable are proposed to be kept in the following manor:

> **Enhanced Task State Diagram Standard Task State Diagram Define ARTI\_OSARTITASK\_ACTIVATE ARTI\_OSTASK\_ACTIVATE** 0 **ARTI\_OSARTITASK\_START ARTI\_OSTASK\_START** 1 **ARTI\_OSARTITASK\_WAIT ARTI\_OSTASK\_WAIT** 2 **ARTI\_OSARTITASK\_RELEASE ARTI\_OSTASK\_RELEASE** 3 **ARTI\_OSARTITASK\_PREEMPT ARTI\_OSTASK\_PREEMPT** 4 **ARTI\_OSARTITASK\_TERMINATE ARTI\_OSTASK\_TERMINATE** 5 **ARTI\_OSARTITASK\_RESUME** 6 **ARTI\_OSARTITASK\_CONTINUE** 7

**Task State Transition Defines for the Enhanced (Figure [3.1\)](#page-10-2) and Standard State Model**

**Enhanced Cat2Isr State Diagram Standard Cat2Isr State Diagram Define ARTI\_OSARTICAT2ISR\_START ARTI\_OSCAT2ISR\_START** 16 **ARTI\_OSARTICAT2ISR\_STOP ARTI\_OSCAT2ISR\_STOP** 17 **ARTI\_OSARTICAT2ISR\_ACTIVATE** 18 **ARTI\_OSARTICAT2ISR\_PREEMPT** 19 **ARTI\_OSARTICAT2ISR\_RESUME** 20

**Category 2 ISR State Transition Defines**

Listing [6.1](#page-27-0) below shows an example ARTI header file to be included or implemented by the OS. It lists a subset of all necessary and available hooks to illustrate the instru-

**Listing 6.1: ARTI Macros Example OS Header for Hardware Trace Instrumentation**

<sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

28 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

**(Figure [3.2\)](#page-11-1)**

<span id="page-27-0"></span>mentation concept.

<sup>8</sup> #if !defined(\_\_ARTI\_H\_\_)

<sup>9</sup> #define \_\_ARTI\_H\_\_

<sup>13</sup> #ifdef OS\_USE\_ARTI

<sup>11</sup> #include "Std\_Types.h

<sup>2</sup> \*

<sup>5</sup> \*

7

10

12

<sup>4</sup> \* arti.h

 # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter) \\

 # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter) ((void)0)

eventParameter))

extern volatile uint32 arti\_os\_trace = 0;

 #define ARTI\_OSARTITASK\_ACTIVATE 0 #define ARTI\_OSARTITASK\_START 1 #define ARTI\_OSARTITASK\_WAIT 2 #define ARTI\_OSARTITASK\_RELEASE 3 #define ARTI\_OSARTITASK\_PREEMPT 4 #define ARTI\_OSARTITASK\_TERMINATE 5 #define ARTI\_OSARTITASK\_RESUME 6 #define ARTI\_OSARTITASK\_CONTINUE 7

 #define ARTI\_OSARTICAT2ISR\_START 16 #define ARTI\_OSARTICAT2ISR\_STOP 17 #define ARTI\_OSARTICAT2ISR\_ACTIVATE 18 #define ARTI\_OSARTICAT2ISR\_PREEMPT 19 #define ARTI\_OSARTICAT2ISR\_RESUME 20

/\*\* AR\_CP\_OSARTI\_CAT2ISR \*\*/

valid write of the OS

CoreId, TaskId) \

#define ARTI\_VALID\_OS\_SIGNALING 0x80

| \ Bit 16 always written to 1 ("ValidOsWriteFlag)

\* (not by e.g. data init routine of C-startup). \*\*/

ARTI\_OSARTITASK\_PREEMPT<<8) | CoreId ; }

/\*\* ARTI OS Hooks example implementations \*\*/

 /\*\* ARTI OS Task/ISR state transitions for AR\_CP\_OSARTI\_TASK \*\*/ /\*\* The state transition for the standard state diagram uses the same

/\*\* Bit 16 of art\_os\_trace is always written to 1 in order to identify a

#define ARTI\_TRACE\_\_NOSUSP\_\_AR\_CP\_OSARTI\_TASK\_\_OsOS\_\_OsTask\_Preempt(

29 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

{arti\_os\_trace = (TaskId<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

/\*\* arti\_os\_trace encoding:

#else

#endif

 0000 80 00 ---- -- -- | || |

| ||

 \*\*/ 

 

| || \ CoreId

| |\ StateId

\ ThreadId (16-bit)

defines \*\*/ /\*\* AR\_CP\_OSARTI\_TASK \*\*/

ARTI\_TRACE\_\_ ## \_contextName ## \_\_ ## \_className ## \_\_ ##

\_instanceName ## \_\_ ## \_eventName((instanceParameter),(

<sup>61</sup> #define ARTI\_TRACE\_\_NOSUSP\_\_AR\_CP\_OSARTI\_TASK\_\_OsOS\_\_OsTask\_Start(CoreId,

<sup>64</sup> #define ARTI\_TRACE\_\_NOSUSP\_\_AR\_CP\_OSARTI\_TASK\_\_OsOS\_\_OsIsr2\_Stop(CoreId,

The actual implementation C-File in listing [6.2](#page-29-1) is therefore only instanciating the data trace variable. It is important to mention that the variable should be volatile to ensure that it is not going to be removed during compiler optimization since there is no consumer actually reading the variable. Additionally the compiler pragma locating the variable at the project dependend trace memory shall illustrate this step to be consid-

<span id="page-29-1"></span>**Listing 6.2: ARTI Macros Example OS Implementation for Hardware Trace Instrumenta-**

<sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

An ARTI compliant RTE specification is currently in development. Most probably ARTI will use the VFB Tracing Hooks as an own trace client. The release of such an approach

30 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<sup>8</sup> volatile unsigned int arti\_os\_trace \_\_at(TRACE\_MEMORY\_ADDRESS);

<sup>62</sup> {arti\_os\_trace = (TaskId<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

<sup>65</sup> {arti\_os\_trace = (Isr2Id<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

ARTI\_OSARTITASK\_START<<8) | CoreId ; }

ARTI\_OSCAT2ISR\_STOP<<8) | CoreId ; }

TaskId) \

Isr2Id) \

<sup>67</sup> #endif /\* \_\_ARTI\_H\_\_ \*/

ered for the project's linking phase.

<span id="page-29-0"></span>**6.1.2 RTE Instrumentation**

is planned for AUTOSAR release 20-11.

63

66

**tion**

<sup>2</sup> \*

<sup>5</sup> \*

7

<sup>4</sup> \* arti.c

With ongoing development, ARTI shall provide more and more features for users to understand their AUTOSAR project's run-time behavior. Besides OS and RTE, ARTI is aiming to support in future OS protection Hooks and other fault recognition interfaces.

31 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

Apart from that, Adaptive Platform will also be addressed.

<span id="page-30-0"></span>**7 Outlook**

<span id="page-31-0"></span>**8 Document Information**

<span id="page-31-1"></span>**8.1 Related documentation**

<span id="page-31-5"></span>[2] Specification of Operating System

AUTOSAR\_SWS\_OS

<span id="page-31-3"></span>**8.1.2 Related specification**

<span id="page-31-6"></span>[3] Specification of RTE Software AUTOSAR\_SWS\_RTE

fects [\[2,](#page-31-5) SWS OS] and [\[3,](#page-31-6) SWS RTE].

• Initial Version, no known limitations yet.

<span id="page-31-4"></span><span id="page-31-2"></span>**8.1.1 Input documents & related standards and norms**

This document should explain the standard addressed in [\[1,](#page-31-4) SWS ClassicPlatformARTI]. ARTI focuses heavily on scheduling and run-time analysis and therefore af-

32 of 32 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

[1] Specification of AUTOSAR Run-Time Interface AUTOSAR\_SWS\_ClassicPlatformARTI

**Known Limitations**