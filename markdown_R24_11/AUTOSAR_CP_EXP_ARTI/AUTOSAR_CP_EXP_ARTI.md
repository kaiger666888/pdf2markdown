of AUTOSAR RunTimeInterface

• Editorial changes

Hooks

• Updated ARTI macro example code

• Updated ARXML examples

• Minor corrections and updates

• Minor corrections and updates

• Added examples showing static

• Minor corrections and updates

• Introduced chapter Example

Implementations

• Initial release

1 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

with ECUC changes

debugging, CAT1 interrupts, and VFB

• Updated chapter Example Configuration

• Deprecated compiler abstraction

**Document Title** Explanatory Document for usage

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 896

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Run-Time Interface](#page-6-0) 7

[3 OS](#page-11-0) 12

[4 RTE](#page-17-0) 18

[5 Comparison between ARTI and ORTI](#page-23-0) 24

[6 Example Configurations](#page-26-0) 27

[7 Example Implementations](#page-36-0) 37

[8 Outlook](#page-49-0) 50

[9 Document Information](#page-50-0) 51

3 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

[9.1 Related documentation](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.1.1 Input documents & related standards and norms](#page-50-2) . . . . . . . . 51

[5.1 Mapping from ORTI to ARTI](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2 Mapping Vendor Specific Objects and Attributes](#page-25-0) . . . . . . . . . . . . . . 26

[6.1 Static Debugging](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.2 OS Task Tracing](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[7.1 Example Hook Implementation for Hardware Tracing](#page-36-1) . . . . . . . . . . . 37 [7.1.1 Common ARTI Header File](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [7.1.2 OS Instrumentation](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.1.3 RTE Instrumentation](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.2 Example for User Provided CAT1 Interrupt](#page-45-0) . . . . . . . . . . . . . . . . . 46 [7.2.1 Instrumenting the CAT1 interrupt with ARTI Hooks](#page-46-0) . . . . . . . 47 [7.2.2 EcuC representation of CAT1 ARTI Hooks](#page-47-0) . . . . . . . . . . . 48

[4.1 ECU Configuration](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 BSW Module Description Template](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [4.3 Hooks](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[3.1 State Model](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.2 Hooks](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.3 ECUC](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[2.1 Trace Techniques](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.1.1 Hardware Tracing](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.1.2 Software Tracing](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Static Debugging](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.3 OS Awareness](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.4 ARTI at a glance](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Who should read this document?](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Objectives](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Summary of use-cases](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

[9.1.2 Related specification](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . 51

4 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

<span id="page-4-0"></span>**1 Introduction**

<span id="page-4-2"></span>**1.2 Objectives**

purely automotive systems.

debugger is available.

promote competition and innovation.

system, such as the inter-task messages and their values.

tion.

**tracing**.

<span id="page-4-1"></span>**1.1 Who should read this document?**

This EXPlanatory document is intended to describe the steps which are necessary for OS Vendors, RTE Vendors, Debugger Vendors and Timing Tool Vendors to implement the necessary parts to support the AUTOSAR Run-Time Interface Software Specifica-

ARTI is a set of standards for debugging and tracing the run-time behavior of embedded systems. Its origin is in the automotive sector, specifically as a concept document developed for the AUTOSAR development partnership, but its scope is not limited to

ARTI aims to make it possible for tools from multiple different vendors to collect and exchange runtime data from embedded systems in a standardized way, and hence

ARTI describes interfaces needed to support (a) **static debugging** and (b) **dynamic**

**Static debugging** typically involves having an in-circuit debugger connected to the embedded system. Whenever the debugger halts the execution of the system, you can inspect the system's state (registers, stack and data). Decoding the meaning of the state is not necessarily straightforward in any medium or large scale system. ARTI allows the software be described in terms of its architectural concepts and components, so that the debugger can display a much more meaningful representation of the system state. One example is that the debugger could show a list of the tasks in the system along with their state, priority and execution time. It could also show other parts of the

**Dynamic tracing** on the other hand operates with the embedded system running at normal speed and without interruption. The system records the points in time at which specific events occur and passes this information on to some analysis tool or viewer. As before, ARTI allows these system events to be described so that the analysis tool - viewer can interpret them in terms of architectural concepts and components. Views can be constructed showing the execution pattern of tasks, and statistics based on response times and execution times can be calculated. Dynamic tracing can be achieved with minimal or zero instrumentation of the code where an ARTI compatible in-circuit

The name ARTI was chosen as a nod to a previous automotive standard called ORTI. Whereas ORTI was specified focusing just on debugging embedded operating system, ARTI is intended to be capable of bringing debugging and tracing to all layers of the

5 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

software stack. This document first describes the motivation and reasoning for the ARTI specifications without going into the technical details. These are added in later

The following two use-cases should provide an idea of what is expected by the

**Static debugging** A typical use-case is the debugging and stepping through the code execution during integration phase of an ECU. For the analysis of a failure in application software code it is always helpful to understand the OS context, meaning in which task

**Dynamic tracing** Continuous testing ECUs on timing of the real time software is not always the standard during software development. Most of the time resource consumption is only measured statically (e.g. memory consumption). But typically some tests, especially affected by stimulating the software with the car environment sporadically fail without no obvious reason. If shifts in the scheduling and misses in timing deadlines are not considered, this source of failure can not be determined. Tracing the dynamic run-time behavior of the software architecture is therefore an important use-case for

6 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

AUTOSAR Run-Time Interface to enable AUTOSAR aware debugging.

sections.

<span id="page-5-0"></span>**1.3 Summary of use-cases**

the AUTOSAR AutosarRunTimeInterface.

has the error occurred.

Capturing the software architecture's dynamic run-time behavior in the field is not easy. The effort to be spend to evaluate simple performance characteristics like CPU load or timing metrics can be tremendously high, depending on the project. There are usually many parts in the tool chain involved which need to work togehter very well in order to

In order to explain how the AUTOSAR Run-Time Interface is trying to overcome those generally described problems it is necessary to have a look at the techniques which

For tools to capture the software's behavior at run-time, there are many ways to do so. Each one of them has its advantages and disadvantages. But basically to capture for a longer period the software's dynamic aspects, resources are necessary. Either ECU resources such as processing time or silicon resources such as trace interface and processor pins or even bus resources. The following sub chapters should provide a brief insight into the different trace techniques and therefore an understanding, why

In hardware tracing the main challenge is to lift the information from hardware to system level. Meaning to interpret assembly and low level instructions as execution of an OS Task or any other configuration and software architecture relevant artifacts. There are generally speaking two ways of tracing techniques with some minor silicon vendor and implementation specific differences. Program Flow Tracing (Instruction Trace) and Data

Program Flow Tracing: with this approach assembly instructions such as jump, branch or other (vendor dependent) set of instructions create an trace event which is multiplexed and stored on the on-chip buffer or directly streamed off the target. This technique provides a fine granular insight in the code executed on the target. This comes of course at the cost of high bandwidth interfaces or limited measurement time in the on chip case. Important for the ARTI approach is to know: with instruction trace the OS internal state variables can not be seen to the trace unit and therefore the states of

Data Tracing: with the data trace approach data read and write access to most of the memory areas can create a trace event message and export the operation without run-time overhead to the on chip trace buffer or output stream. If the OS internal variables are known, with this approach Task and ISR states can be exported. In a modern AUTOSAR systems there is no state variable or other tracking mechanisms for

7 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

<span id="page-6-0"></span>**2 Run-Time Interface**

provide meaningful and correct results.

<span id="page-6-1"></span>**2.1 Trace Techniques**

<span id="page-6-2"></span>**2.1.1 Hardware Tracing**

Tasks and ISRs can not be derived.

Tracing.

need to be used to get to the intended result.

ARTI is approached in the way it is introduced later on.

Runnables. Therefore, observing Runnables by means of data tracing write accesses to global data object is not natively supported by the RTE. Adding manually a variable to be used in the VFB Hooks for example, only for means of data tracing is often referred to as instrumentation. With this approach trace events are created only by scheduling

Hardware tracing requires that the microcontroller is equipped with an on-chip trace unit/logic. With software based tracing the events can be captured and stored on target in the on-chip memory. Usually in CPU idle, the data can be send off the ECU via the connected bus interfaces, like CAN or Ethernet. The approach is therefore quite similar to data tracing with instrumentation with the difference, that the interface to send the

One very important use-case for ECU development and integration is the debugging of the embedded software. For users to debug the software, information about the current running Task or ISR can be pretty helpful. Therefore, the ARTI file provides information

One already successful attempt to standardize the access for tracing tools to the OS internals for the OSEK platform is represented by the ORTI (OSEK Run-Time Interface) standard. Information about the Task Stack, Current Running Task, Current Running ISR and the knowledge to decode the Task State from the OS internals was stored in an .ORTI file. For AUTOSAR and especially multi-core projects the standard is not fitting anymore. With the merge from single-core OS to multi-core OS the tracking of Task and ISR states became more complex. Expressions, Pointer handling and so on are difficult to trace during the code execution. Additionally the ORTI standard is not aware about RTE features. But most importantly: Software based tracing is not

The objective of ARTI is to extend this OS awarenss and make the debug, trace and other run-time tools aware of additional AUTOSAR modules such as RTE and SchM.

8 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

information off the chip is most probably a bus instead of a debug interface.

to the debugger about the relevant OS internal state variables.

behavior at run-time.

<span id="page-7-0"></span>**2.1.2 Software Tracing**

<span id="page-7-1"></span>**2.2 Static Debugging**

<span id="page-7-2"></span>**2.3 OS Awareness**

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

<span id="page-8-1"></span>**Figure 2.1: ARTI Dataflow**

9 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

provides

Hook-Generator (by tool provider) (pre-compile)

Build process ELF ELF creates

creates

macros/ callouts

ARTI OS Description ARTI OS Description

**1. 2.**

<span id="page-8-0"></span>**2.4 ARTI at a glance**

their artifact files.

creates

OS.c OS.c

AUTOSAR OS Generator

configures

OS ARXML OS ARXML

RunTimeInterface AUTOSAR CP R24-11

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

10 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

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

11 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

in one of the state diagrams for the affected scheduling entity (Task, ISR).

3. **Trace Format (MDF) - ASAM**

the description of the data at the same time.

4. **Timing Parameters (MDF) - ASAM**

approaches can be seen in figure [2.1.](#page-8-1)

trace data.

To achieve a vendor independent interpretation of the run-time behavior of an AUTOSAR ECU, ARTI defines state machines. The transitions between those states signalize the OS scheduling at run-time. In other words the state transitions can be understood as the implementation of the OS Hooks. Each time an OS Task is preempted by an ISR for example, the ARTI Hook macro signalizes the change in the OS Task's state transition. This has two advantages: Software based tracing can be used as well

The OS State Model, described in the SWS OS is supported by ARTI. But for a proper view with a timing tool, additional state information is necessary. Since there is no distinction between a preempted, released and activated task state an enhanced state machine is introduced. Depending on the features provided by the OS vendor, either the standard OS model can be used or the enhanced one for detailed analysis. To distinguish both state diagrams, the hook macro and therefore the available state transitions shall go by a different state machine description (Class Name). The ARTI Class name **AR\_CP\_OS\_TASK** is to be used for the standard OS Task states and

**Figure 3.1: Enhanced Task State Diagram AR\_CP\_OSARTI\_TASK**

12 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

<span id="page-11-0"></span>**3 OS**

as data tracing and the result is the same.

**AR\_CP\_OSARTI\_TASK** for the enhanced state machine.

<span id="page-11-1"></span>**3.1 State Model**

**Figure 3.2: Standard Task State Diagram AR\_CP\_OS\_TASK**

The ARTI hook macros are intended to signalize the state transitions of a schedulable entity. By intention, they are designed to be macros rather than functions to be able to minimize the overhead added in computing. The usage of the ARTI Hook can be switched off in the affected BSW Module. For example, all OS ARTI macros are switched on with the define **OS\_USE\_ARTI**, which implements the OS configuration

**Listing 3.1: Enable or disable ARTI with one define**

The layout of the ARTI Macro is quite generic. The main idea therefore is that users can also define their own macros. However, this approach is currently not fully standardized. For all standardized scheduling state machines, the **\_className** maps the macro to the state machine, while **\_eventName** describes the state transistion. The **\_contextName** should describe whether Interrupts are disabled or not, during the reading of the macro data while execution. Three different modes are possible, **\_USER** which indicates that the hook implementer can not disable interrupts and needs to provide correcting postprocessing in case of an interruption. **\_NOSUSP** indicates that the macro will be executed in an context where interrupts are locked. **\_SPRVSR** indicates that the hook makro can disable the interrupts itself. The **\_instanceName** should give

<sup>1</sup> #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, \_eventName,

<sup>2</sup> ARTI\_TRACE ## \_contextName ## \_ ## \_className ## \_ ## \_instanceName ## \_

**Listing 3.2: Preprocessor conversion example for ARTI macros**

13 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

## \_eventName((instanceParameter),(eventParameter))

<sup>4</sup> # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, \_eventName, instanceParameter, eventParameter) ((void)0)

<span id="page-12-0"></span>**3.2 Hooks**

<sup>1</sup> #ifdef OS\_USE\_ARTI <sup>2</sup> # include "Os\_Arti.h"

<sup>3</sup> #else

<sup>5</sup> #endif

parameter OsUseArti as defined in [\[1\]](#page-50-4).

information to which OS (name) the Task belongs to.

instanceParameter, eventParameter) \

The **instanceParameter** and **eventParameter** are not literals such as all other macro parts **(\_....Name)**. The **instanceParameter** is used to handle the CoreId

<sup>1</sup> ARTI\_TRACE(NOSUSP, AR\_CP\_OSARTI\_TASK, OS, OsTask\_Wait, CoreId, TaskId); **Listing 3.3: ARTI trace macro for OS Task Wait**

At compile time, the preprocessor will replace the generic macro with all specific ARTI macros, if they have been implemented with an tracing vendor specific instrumentation.

<sup>1</sup> #define ARTI\_TRACE\_NOSUSP\_AR\_CP\_OSARTI\_TASK\_OS\_OsTask\_Wait(CoreId, TaskId

**Listing 3.4: ARTI trace macro implementation for OS Task Wait**

The following section focuses on the ECUC representation of ARTI for OS tracing usecase. To configure and store the ARTI configuration for the hook based tracing, the following ECUC containers are necessary: ArtiValues and ArtiOs. The Arti-Values container stores the Id mapping for Tasks and ISRs as well as all available OS hook macros (Figure [3.3\)](#page-14-0). The ArtiOs container stores all configured OS Tasks and references all enabled hook macros in the ArtiOsInstance EcucParamConf-

14 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

parameter, while the TaskId can be accessed via the **eventParameter**.

The double underscore should help to parse the macros easier.

) {;}

<span id="page-13-0"></span>**3.3 ECUC**

Container (see Figure [3.4\)](#page-15-0).

+parameter

+parameter

ArtiExpressionString: EcucStringParamDef

ArtiConstantString: EcucStringParamDef

ArtiConstant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiExpression: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiHook: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

<span id="page-14-0"></span>+subContainer

+subContainer

+subContainer

ArtiObjectClassParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectInstanceParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiParameterTypeMap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiStates: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 3.3: ArtiValues Ecuc Module Definition Class Diagram**

15 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

ArtiGenericComponentClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from ArtiGeneric)

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiOsSpinlockInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiOsInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 ArtiOsTaskInstance:

upperMultiplicity = 1 ArtiOsIsrInstance:

ArtiOsAlarmClass: upperMultiplicity = \*

upperMultiplicity = 1 ArtiOsAlarmInstance:

+subContainer

+subContainer

+subContainer

+subContainer

ArtiOsContextClass: upperMultiplicity = \*

upperMultiplicity = 1 ArtiOsContextInstance:

+subContainer

upperMultiplicity = 1 ArtiOsMessageContainerInstance:

+subContainer

ArtiOsResourceClass: upperMultiplicity = \*

upperMultiplicity = 1 ArtiOsResourceInstance:

+subContainer

ArtiOsStackClass: upperMultiplicity = \*

upperMultiplicity = 1 ArtiOsStackInstance:

upperMultiplicity = 1 ArtiOsScheduleTableInstance:

+destination

+subContainer

+subContainer

+subContainer

upperMultiplicity = \* ArtiOsGenericComponentRef:

ArtiOsMessageContainerClass: upperMultiplicity = \*

ArtiOsClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOsTaskClass: EcucParamConfContainerDef lowerMultiplicity = 0

ArtiOsIsrClass: EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

+subContainer

+subContainer

+reference

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiOsScheduleTableClass: EcucParamConfContainerDef lowerMultiplicity = 0

ArtiOsSpinlockClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-15-0"></span>**Figure 3.4: ArtiOs Ecuc Module Definition Class Diagram**

Examples for this use-case are available for the Arti EcucParamConfContainer in

16 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

Listing [6.4](#page-30-1) and for the ArtiOs EcucParamConfContainer in Listing [6.5.](#page-34-0)

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

pression. This C like expression can be evaluated by a debugger and is similar to what is already done in ORTI.

CurrentRunningTask needs to reference the TypeMap to

ARTI object, e.g., of a task to its literatal name

**class ArtiValues**

ArtiExpression Contains the OS expression string such as Task State ex-

ArtiObjectClassParameter Describes the properties of an ARTI object, such as the

ArtiObjectInstanceParameter Instantiates an ARTI object, like CurrentRunningTask variable for Core 0 ArtiParameterTypeMap Contains a mapping for translating the numerical ID of an

ArtiStates This container contains all states of tasks, isrs... that the

**Table 3.1: ArtiValues Class ECUC Container Values**

**class ArtiOs**

ArtiOsTaskClass Model representation of the ARTI Hook macro for a task

ArtiOsIsrClass Model representation of an ARTI Hook macro for an Isr

ArtiOsAlarmClass Model representation of the ARTI Hook macro for an alarm

ArtiOsContextClass Model representation of the ARTI Hook macro for a context

ArtiOsMessageContainerClass Model representation of the ARTI Hook macro for a message container ArtiOsMessageContainerInstance Instantiates a message container with reference to the OS ArtiOsResourceClass Model representation of the ARTI Hook macro for a re-

ArtiOsStackClass Model representation of the ARTI Hook macro for a stack

**Table 3.2: ArtiOs Class ECUC Container Values**

17 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

EcuC uses

ArtiOsInstance OS Expressions, such as task state

ArtiOsTaskInstance Instantiates a task with reference to the OS

ArtiOsIsrInstance Instantiates an Isr with reference to the OS

ArtiOsAlarmInstance Instantiates an alarm with reference to the OS

ArtiOsContextInstance Instantiates a context with reference to the OS

source ArtiOsResourceInstance Instantiates a resource with reference to the OS

ArtiOsStackInstance Instantiates a stack with reference to the OS

evaluate the ID or expression

ArtiConstant This container holds a constant value.

ArtiHook Model representation of the ARTI Hook macros

**ECUC Container Value Note**

**ECUC Container Value Use-Case**

ArtiOsClass

ARTI uses the VFB Tracing Hooks as an own trace client. A detailed description on how to configure an ARTI compliant RTE specification is available in Chapter 7.4 of [\[2,](#page-50-5)

The RTE VFB trace client configuration is done in several steps in which the RTE generator and ARTI module are interacting. Configuration parameters are exchanged

ARTI creates a VFB trace client called Arti and provides the configuration for the trace client using RTE's ECU Configuration Container RteVfbTraceClient. Within this container, a *wish* list of hook functions to be traced is generated using the EcuC Parameter RteVfbTraceFunction. Thereby, the following use cases can be distin-

• to enable trace of all BswSchedulableEntity hooks, RteVfbTraceFunc-

• to enable trace of all RunnableEntity hooks, RteVfbTraceFunction con-

• to enable trace of all RunnableEntity hooks of a specific component, RteVfbTraceFunction contains Rte\_Arti\_Runnable\_MyComponentType, where MyComponentType is referring to a RteSwComponentType EcuC Container.

• to enable trace hooks of a specific RunnableEntity within a specific component, RteVfbTraceFunction contains Rte\_Arti\_Runnable\_MyComponentType\_MyRunnable, where MyComponentType is referring to a RteSwComponentType EcuC Container and

MyRunnable to a RunnableEntity in the SWComponentTemplate.

This example shows how the configuration of trace hook generation for all RunnableEntitys of a specific component looks like. To do so, the EcuC must contain a representation of the SwComponentPrototype that is located on the configured ECU. This is done with the ECU Container RteSwComponentInstance as part of the

**<ECUC-CONTAINER-VALUE UUID=**"cd307f8d-8496-421b-a9e8-571463b08250"**>**

18 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

<span id="page-17-0"></span>**4 RTE**

SWS ARTI].

in the EcuC.

guished:

<span id="page-17-2"></span>**Example 4.1**

...

...

<span id="page-17-1"></span>**4.1 ECU Configuration**

tion contains Rte\_Arti\_SchM

tains Rte\_Arti\_Runnable

module configuration of the Rte.

**</DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**ConsumerComponent**</SHORT-NAME>**

/AUTOSAR/EcucDefs/Rte/RteSwComponentInstance

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

The following listing shows, then, the part of the EcuC that enables the trace hook generation of all runnables of ConsumerComponent, the software component instance

**<ECUC-CONTAINER-VALUE UUID=**"6de0bb4e-c1ff-4c6c-ae19-3a0f536e7e9e"**>**

Based on the configuration, the RTE generator creates the BswModuleEntrys containing the trace hooks. The functionPrototypeEmitter entry Arti identifies them as ARTI hooks. ARTI generates, then, the final trace client based on the BswMod-

• expansion of the BswInternalBehavior by a BswCalledEntity for each hook and assigning a common memory section to its code object via the refer-

• set of the correct implementation policy (MACRO, INLINE, or STANDARD) for the

• addition of the header file with the function declarations of the hooks as a required

• specification of the ResourceConsumption in the BswImplementation by adding a MemorySection that contains references to all BswCalledEntitys of the hooks as well as a prefix for the memory section's namespace in the code

19 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

uleEntry's for the ARTI trace client. This results in the following changes:

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient

/AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient/

**<VALUE>**Rte\_Arti\_Runnable\_ConsumerComponent**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**

...

...

...

...

introduced above.

**<SHORT-NAME>**Arti**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

RteVfbTraceFunction

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-18-0"></span>**4.2 BSW Module Description Template**

**</DEFINITION-REF> <PARAMETER-VALUES>**

**</DEFINITION-REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

enced SwAddrMethod

BswModuleEntry of each hook.

via SectionNamePrefix.

artifact to the BswImplementation

Example [4.1](#page-17-2) started off with the ECU Configuration to enable the trace hook generation of all runnables the software component instance ConsumerComponent. This example continues now and presents in detail the subsequent changes to the BSW Module Description Template. As mentioned above, a BswModuleEntry is created for each trace hook. In this example, the software component instance ConsumerComponent contains a runnable called RE2. ARTI consequently generates a start and return hook for this runnable which assembles to Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

and Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return, respectively:

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER>**

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER>**

Besides the BswModuleEntrys, also BswCalledEntitys are created by ARTI,

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL> <IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY" **BASE=**"

20 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>**

/AUTOSAR\_MemMap/SwAddrMethods/CODE

Rte\_BSWMD\_BswModuleEntrys"**>**

Rte\_BSWMD\_BswModuleEntrys"**>**

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL>**

**<IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY" **BASE=**"

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

<span id="page-19-0"></span>**Example 4.2**

...

...

...

**<BSW-MODULE-ENTRY>**

**</BSW-MODULE-ENTRY> <BSW-MODULE-ENTRY>**

**</BSW-MODULE-ENTRY>**

which reflects in the following way:

**<BSW-CALLED-ENTITY>**

**</SW-ADDR-METHOD-REF>**

**</IMPLEMENTED-ENTRY-REF> </BSW-CALLED-ENTITY> <BSW-CALLED-ENTITY>**

**</IMPLEMENTED-ENTRY-REF> </BSW-CALLED-ENTITY>**

**<SHORT-NAME>**

**</SHORT-NAME>**

**<SHORT-NAME>**

**</SHORT-NAME>**

...

**<SHORT-NAME>**

**</SHORT-NAME>**

**<SHORT-NAME>**

**</SHORT-NAME>**

Next, the generated header file (Rte\_Hook\_Arti.h) with the function declarations of

the hooks are added, which looks, then, like this:

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<SHORT-NAME>**Rte\_Hook\_Arti.h**</SHORT-NAME>**

**<SHORT-LABEL>**Rte\_Hook\_Arti.h**</SHORT-LABEL>**

Finally, the according memory section for these hooks is defined:

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"

Rte/RteInternalBehavior/Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte/RteInternalBehavior/Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

21 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<SHORT-NAME>**RTE\_Arti\_CODE**</SHORT-NAME>**

Rte\_BSWMD\_BswModuleDescriptions"**>**

Rte\_BSWMD\_BswModuleDescriptions"**>**

Rte\_BSWMD\_BswImplementations"**>**

/AUTOSAR\_MemMap/SwAddrMethods/CODE

**<SW-ADDRMETHOD-REF DEST=**"SW-ADDR-METHOD"**>**

**<PREFIX-REF DEST=**"SECTION-NAME-PREFIX" **BASE=**"

**<BSW-IMPLEMENTATION>**

**<REQUIRED-ARTIFACTS>**

**<ARTIFACT-DESCRIPTOR>**

**<USAGE>**COMPILE**</USAGE>**

**</REQUIRED-ARTIFACTS>**

**</BSW-IMPLEMENTATION>**

**<RESOURCE-CONSUMPTION>**

**<EXECUTABLE-ENTITY-REFS>**

**</EXECUTABLE-ENTITY-REF>**

**</EXECUTABLE-ENTITY-REF> </EXECUTABLE-ENTITY-REFS>**

Rte/ResConsumption/RTE\_Arti

**</PREFIX-REF>**

...

...

**</SW-ADDRMETHOD-REF> <SYMBOL>**CODE**</SYMBOL> </MEMORY-SECTION>**

**</RESOURCE-CONSUMPTION>**

**<MEMORY-SECTION>**

**</DEPENDENCY-ON-ARTIFACT>**

**<DEPENDENCY-ON-ARTIFACT>**

**<CATEGORY>**MEMMAP**</CATEGORY>**

**<CATEGORY>**SWHDR**</CATEGORY> </ARTIFACT-DESCRIPTOR>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

...

...

**<USAGES>**

**</USAGES>**

...

...

...

...

...

As already mentioned above, ARTI also generates the header file containing definitions for VFB tracing. These functions are, then, used for mapping the VFB trace hooks to the ARTI\_TRACE macro. A possible implementation of the ARTI\_TRACE macro will be

Again, the example started with Example [4.1](#page-17-2) and continued in Example [4.2](#page-19-0) is picked up. The following listing shows the header file containing the generated function definitions of the start and return hooks Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start and Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return, respectively for the

 /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\* \* ---------------------------------------------------------------------

\* ---------------------------------------------------------------------

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

22 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

\* Description: Header file containing definitions for VFB tracing

runnable RE2 of the software component instance CustomerComponent.

<span id="page-21-0"></span>**4.3 Hooks**

**Example 4.3**

\*

\*

\*

\*

 \* \*

\* Configured:

\* Not configured:

 #ifndef \_RTE\_HOOK\_H # define \_RTE\_HOOK\_H

 # include "Rte\_Type.h" # include "Rte\_Cfg.h"

#endif /\* \_RTE\_HOOK\_H \*/

# include "Os.h"

 

\* FILE DESCRIPTION

\* File: Rte\_Hook\_Arti.h

\* Names of available VFB-Trace-Hooks

/\* double include prevention \*/

 \* Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start \* Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

void Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start(void);

void Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return(void);

discussed in detail later in Section [7.1.3.](#page-43-0)

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

 \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/ **Listing 4.1: Example function declarations of VFB hooks**

All that is left now it to use the ARTI macro within the generated VFB Tracing Hooks. This is examplarily shown in Listing [4.2,](#page-22-0) where the start and return hooks of the

<span id="page-22-0"></span> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\* \* ---------------------------------------------------------------------

\* ---------------------------------------------------------------------

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

ARTI\_TRACE(USER, AR\_CP\_RTE\_RUNNABLE, ct, 0, RteRunnable\_Start, 1);

ARTI\_TRACE(USER, AR\_CP\_RTE\_RUNNABLE, ct, 0, RteRunnable\_Return, 1);

 \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/ **Listing 4.2: Example Implementation of VFB Tracing Hooks with ARTI Macros**

23 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

 #if !defined (Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start) void Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start(void) { /\* #ID Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start 1\*/

 #if !defined (Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return) void Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return(void) {

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\* Description: Example Implementation of VFB Tracing Hooks with ARTI

/\*

\*

 /\*

 /\*

 } #endif

 } /\*

\* END OF FILE: Rte\_Hook\_Arti.h

\* FILE DESCRIPTION

Macros.

 #include "Std\_Types.h" #include "Rte\_Hook\_Arti.h" #include "Rte\_Arti.h"

\* VFB HOOK IMPLEMENTATIONS

\* END OF FILE: Rte\_Hook\_Arti.c

\* INCLUDES

\* File: Rte\_Hook\_Arti.c

runnable, which is assigned the ID 1, are implemented.

<span id="page-23-0"></span>**5 Comparison between ARTI and ORTI**

as event-based tracing with hooks and multi-core aspects.

<span id="page-23-1"></span>**5.1 Mapping from ORTI to ARTI**

elements.

<span id="page-23-2"></span>**ORTI-attribute**

OS.RUNNINGTASK

OS.RUNNINGISR2

OS.SERVICETRACE

OS.CURRENTAPPMODE

OS.LASTERROR

OS.VALID

TASK.PRIORITY

TASK.STATE

TASK.STACK

**Class: ARTI-class Instance: ARTI-instance**

OS.RUNNINGTASKPRIORITY

ARTI can be imagined as a successor of ORTI. ARTI may contain all information of an ORTI file. The file format has been changed from the OSEK-based syntax of ORTI to the model-driven ARXML syntax in ARTI. Additionally, ARTI covers new elements such

All the elements in an ORTI file can be mapped to ARTI. The objects in the implementation section of ORTI are mapped to the ARXML sub-containers named \*Class (ARTI classes). The objects in the information section are mapped to ARXML sub-containers named \*Instance (ARTI instances). ARTI classes are only needed if enumerations or mappings are declared. Thus, not all ORTI objects have related ARTI classes. [Table](#page-23-2) [5.1](#page-23-2) shows the mapping of the defined ORTI objects and its attributes to the ARTI

Class: ArtiHardwareCoreClass.ArtiHardwareCoreClassCurrentTaskRef Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceCurrentTaskRef

Class: ArtiHardwareCoreClass.ArtiHardwareCoreClassCurrentIsrRef Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceCurrentIsrRef

Class: ArtiHardwareCoreClass.ArtiHardwareCoreClassLastErrorRef Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceLastErrorRef

Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceValidRef

24 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

Class: ArtiOsTaskClass.ArtiOsTaskClassCurrentTaskStateRef Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceCurrentTaskStateRef

Class: ArtiOsClass.ArtiOsClassServiceTraceRef Instance: ArtiOsInstance.ArtiOsInstanceServiceTraceRef

Class: ArtiOsClass.ArtiOsClassAppModeRef Instance: ArtiOsInstance.ArtiOsInstanceAppModeRef

Class: ArtiOsInstance.ArtiOsInstanceValidRef

Class: ArtiOsTaskClass.ArtiOsTaskClassPriorityRef Instance: ArtiOsTaskInstance.ArtiOsTaskInstancePriorityRef

Class: ArtiOsTaskClass.ArtiOsTaskClassStackRef Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceStackRef

Class: ArtiHardwareCoreClass.ArtiHardwareCoreClassRunningTaskPriorityRef Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceRunningTaskPriorityRef

TASK.CURRENTACTIVATIONS

TASK.CONTEXT

CONTEXT.ADDRESS

STACK.BASEADDRESS

STACK.FILLPATTERN

ALARM.ALARMTIME

ALARM.CYCLETIME

STACK.STACKDIRECTION

TASK.VALID

CONTEXT.SIZE

CONTEXT.VALID

STACK.SIZE

STACK.VALID

ALARM.STATE

ALARM.ACTION

ALARM.VALID

ALARM.COUNTER

RESOURCE.STATE

RESOURCE.LOCKER

RESOURCE.PRIORITY

MESSAGECONTAINER.MSGNAME

MESSAGECONTAINER.MSGTYPE

MESSAGECONTAINER.QUEUESIZE

MESSAGECONTAINER.QUEUECOUNT

RESOURCE.VALID

Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceCurrentActivationsRef

Instance: ArtiOsContextInstance.ArtiOsContextInstanceAddressRef

Instance: ArtiOsContextInstance.ArtiOsContextInstanceSizeRef

Instance: ArtiOsContextInstance.ArtiOsContextInstanceValidRef

Instance: ArtiOsStackInstance.ArtiOsStackInstanceBaseAddressRef

Instance: ArtiOsStackInstance.ArtiOsStackInstanceSizeRef

Instance: ArtiOsStackInstance.ArtiOsStackInstanceSDirection

Instance: ArtiOsStackInstance.ArtiOsStackInstanceValidRef

Class: ArtiOsAlarmClass.ArtiOsAlarmClassStateRef Instance: ArtiOsAlarmInstance.ArtiOsAlarmInstanceStateRef

Instance: ArtiOsAlarmInstance.ArtiOsAlarmInstanceAction

Instance: ArtiOsAlarmInstance.ArtiOsAlarmInstanceCounter

Instance: ArtiOsAlarmInstance.ArtiOsAlarmInstanceValidRef

Class: ArtiOsResourceClass.ArtiOsResourceClassStateRef Instance: ArtiOsResourceInstance.ArtiOsResourceInstanceStateRef

Class: ArtiOsResourceClass.ArtiOsResourceClassLockerRef Instance: ArtiOsResourceInstance.ArtiOsResourceInstanceLockerRef

Instance: ArtiOsResourceInstance.ArtiOsResourceInstancePriority

Instance: ArtiOsResourceInstance.ArtiOsResourceInstanceValidRef

Instance: ArtiOsMessageContainerInstance.ArtiOsMessageContainerInstanceMsgName

Instance: ArtiOsMessageContainerInstance.ArtiOsMessageContainerInstanceMstType

Instance: ArtiOsMessageContainerInstance.ArtiOsMessageContainerInstanceQueueSizeRef

Instance: ArtiOsMessageContainerInstance.ArtiOsMessageContainerInstanceQueueCountRef

25 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

Instance: ArtiOsStackInstance.ArtiOsStackInstanceFillPatternRef

Instance: ArtiOsAlarmInstance.ArtiOsAlarmInstanceAlarmTimeRef

Instance: ArtiOsAlarmInstance.ArtiOsAlarmInstanceCycleTimeRef

Class: ArtiOsTaskClass.ArtiOsTaskClassContextRef Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceContextRef

Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceValidRef

Instance: ArtiOsMessageContainerInstance.ArtiOsMessageContainerInstanceFirstElementRef

Instance: ArtiOsMessageContainerInstance.ArtiOsMessageContainerInstanceValidRef

**Table 5.1: ORTI-object to ARTI-mapping**

All the ARTI attributes are references to the parameters that are finally stored in ArtiValues sub-container. The ARTI instance parameters are ArtiConstants or ArtiExpressions. The ARTI class parameters are ArtiParamterTypeMaps which declare the mapping from a value or an expression to the final displayable text or ref-

Vendor-specific objects are mapped to ArtiGenericComponentClass and ArtiGenericComponentInstance. These classes and instances are placed in the ARTI sub-container ArtiGeneric. Currently, there is only one exception namely that of modelled interrupts. In ARTI there is already an ArtiOsIsrClass and ArtiOsIsrInstance defined. So, vendor-specific objects in ORTI that are describing

In contrast to ORTI, vendor-specific attributes cannot just be added to the related elements in ARTI. In ARTI, additional steps are necessary. At first, ArtiGenericComponents needs to be defined. These components contain all the vendor-specific attributes. Finally, these additional components have to be referred by the related ARTI instance and ARTI class. So, in case a vendor-specific enum attribute like vs\_Enum\_Task\_Type has to be added to the ArtiOsTask\*-object, then

• an ArtiGenericComponentClass has to be created. This class has to contain

• an ArtiGenericComponentIntance referring the created ArtiGenericComponentClass has to be created. The instance fills the parameter EnumTaskType.

• the ArtiOsTaskClass has to refer the created ArtiGenericComponentClass

• the ArtiOsTaskInstance has to refer the ArtiGenericComponentInstance.

Constant attributes do not need to be modeled in the ARTI class. For such attributes, it is enough to define that parameter in the ARTI-instance. This is possible if no mapping

26 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

the parameter definition EnumTaskType as ArtiParameterTypeMap.

<span id="page-25-0"></span>**5.2 Mapping Vendor Specific Objects and Attributes**

MESSAGECONTAINER.FIRSTELEMENT

interrupts, are mapped to ArtiOsIsr\*.

(i.e. reference mapping or enum mapping) is needed.

MESSAGECONTAINER.VALID

erence.

<span id="page-26-0"></span>**6 Example Configurations**

**ARTI ECUConfiguration Parameters Container Arti**

**<ECUC-CONTAINER-VALUE S=**""**>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**

**-NAME>**

**<DESC>**

**</DESC>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SUB-CONTAINERS>**

**<SHORT-NAME>**ArtiValues**</SHORT-NAME>**

ration for two use-cases.

task states.

<span id="page-26-1"></span>**6.1 Static Debugging**

The following two examples are intended to provide an example ARTI ECUC configu-

The ARTI ECU Configuration Parameter Container are intended to be configurable in such way that not all container parameters are necessary to be configured. The following listings show a minimal example how the three containers can be configured.

The ArtiValues container stores the available Os variables or expressions to track the

/EcucDefs/Arti/ArtiValues**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**ArtiExpression\_Core0\_CurrentTask**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiExpression**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiValues/ArtiExpression/ ArtiExpressionString**</DEFINITION-REF> <VALUE>**OsCfg\_Trace\_OsCore\_Core0\_Dyn.CurrentTask**</**

ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</SHORT**

**<L-2 L=**"EN"**>**Current Running AUTOSAR Task.**</L-2>**

ArtiObjectClassParameter**</DEFINITION-REF>**

AUTOSAR/EcucDefs/Arti/ArtiValues/

27 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

StaticDebugging\_ARTI\_ECUC/Arti/ArtiValues/ ArtiParameterTypeMap\_TaskExpr**</VALUE-REF>**

**<SHORT-NAME>**ArtiObjectInstanceParameter\_Core0\_CurrentTask

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

ArtiObjectInstanceParameterExpressionRef**</**

StaticDebugging\_ARTI\_ECUC/Arti/ArtiValues/ ArtiExpression\_Core0\_CurrentTask**</VALUE-REF>**

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskExpr**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**<**

**<SHORT-NAME>**ArtiParameterTypeMapPair\_IdleTask\_C0**</**

**<DEFINITION-REF DEST=**"ECUC-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

ArtiObjectInstanceParameter**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

AUTOSAR/EcucDefs/Arti/ArtiValues/

EcucDefs/Arti/ArtiValues/ ArtiObjectInstanceParameter/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**/DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**SHORT-NAME>**

**<PARAMETER-VALUES>**

**>**

**<VALUE>**0**</VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**IdleTask\_C0**</VALUE>**

28 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<SUB-CONTAINERS>**

**</ECUC-REFERENCE-VALUE>**

EcucDefs/Arti/ArtiValues/ArtiObjectClassParameter/ ArtiObjectClassParameterTypeMapRef**</DEFINITION-REF**

**<DEFINITION-REF DEST=**"ECUC-CHOICE-REFERENCE-DEF"**>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutputRef**</DEFINITION-**

VendorArtiOsTaskInstance\_IdleTask\_C0**</VALUE-**

/AUTOSAR/EcucDefs/Arti/ArtiValues/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ StaticDebugging\_ARTI\_ECUC/Arti/ArtiOs/

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**Listing 6.1: ARTI ECUC Container ARXML Listing for ArtiValues**

The ArtiHardware container is necessary to describe all available cores for debugging. Additionally each core can reference the core depended CurrentRunningTask variable.

/EcucDefs/Arti/ArtiHardware**</DEFINITION-REF>**

AUTOSAR/EcucDefs/Arti/ArtiHardware/ ArtiHardwareCoreClass**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

29 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**VendorArtiHardwareCoreClass**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiHardware/ArtiHardwareCoreClass/ ArtiHardwareCoreClassCurrentTaskRef**</DEFINITION-**

StaticDebugging\_ARTI\_ECUC/Arti/ArtiValues/

ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**REF>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**ARTI ECUConfiguration Parameters Container ArtiHardware**

**<SHORT-NAME>**ArtiHardware**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Description**</L-2>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<DESC>**

**</DESC>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**REF>**

**</REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**-REF>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**>**

**ARTI ECUConfiguration Parameters Container ArtiOs**

**<ECUC-CONTAINER-VALUE S=**""**>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<DESC>**

**NAME>**

**<SHORT-NAME>**ArtiOs**</SHORT-NAME>**

ORTI file.

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**VendorArtiHwCore\_0**</SHORT-NAME>**

AUTOSAR/EcucDefs/Arti/ArtiHardware/

EcucDefs/Arti/ArtiHardware/ ArtiHardwareCoreInstance/

EcucDefs/Arti/ArtiHardware/ ArtiHardwareCoreInstance/

**Listing 6.2: ARTI ECUC Container ARXML Listing for ArtiHardware**

The ArtiOs container in this simple example is just necessary to describe which task should be tracked for Os debugging in this example and references the task in the Os container. This is basically a duplication of information, but used to substitute the

/EcucDefs/Arti/ArtiOs**</DEFINITION-REF>**

30 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**VendorArtiOsTaskInstance\_IdleTask\_C0**</SHORT-**

ArtiHardwareCoreInstance**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

StaticDebugging\_ARTI\_ECUC/Arti/ArtiValues/ ArtiObjectInstanceParameter\_Core0\_CurrentTask**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ActiveEcuC/

ArtiHardwareCoreInstanceEcucCoreRef**</DEFINITION-**

EcuC/EcucHardware/EcucCoreDefinition\_C0**</VALUE-REF**

ArtiHardwareCoreInstanceCurrentTaskRef**</DEFINITION**

**<L-2 L=**"EN"**>**ARTI representation of EcuC Task "

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiOs/ArtiOsTaskInstance**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiOs/ArtiOsTaskInstance/ ArtiOsTaskInstanceEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ActiveEcuC/Os

IdleTask\_C0".**</L-2>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**ArtiValues**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF> <VALUE>**NOSUSP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASKSCHEDULER**</VALUE>**

31 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**ARTI ECUConfiguration Parameters Container Arti**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**REF>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

<span id="page-30-0"></span>**6.2 OS Task Tracing**

<span id="page-30-1"></span>OS Hooks and their layout.

/IdleTask\_C0**</VALUE-REF>**

**Listing 6.3: ARTI ECUC Container ARXML Listing for ArtiOs**

The Arti container stores the TypeMaps for TaskId and CoreId, as well as the available

/EcucDefs/Arti/ArtiValues**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskRelease**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiValues/ArtiHook/ArtiHookContext

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiValues/ArtiHook/ArtiHookClass**</**

**</DESC>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskRelease**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/

ArtiHookEventName**</DEFINITION-REF>**

ArtiHookContext**</DEFINITION-REF>**

ArtiHookClass**</DEFINITION-REF> <VALUE>**AR\_CP\_OS\_TASKSCHEDULER**</VALUE>**

ArtiHookInstanceParameterTypeRef**</DEFINITION-REF>**

ArtiHookEventParameterTypeRef**</DEFINITION-REF>**

/EcucDefs/Arti/ArtiValues/ArtiHook/ ArtiHookEventName**</DEFINITION-REF>**

/EcucDefs/Arti/ArtiValues/ArtiHook/ ArtiHookInstance**</DEFINITION-REF>**

EcucDefs/Arti/ArtiValues/ArtiHook/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

EcucDefs/Arti/ArtiValues/ArtiHook/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

OsTaskTracing\_ARTI\_ECUC/Arti/ArtiValues/ ArtiParameterTypeMap\_TaskId**</VALUE-REF>**

OsTaskTracing\_ARTI\_ECUC/Arti/ArtiValues/ ArtiParameterTypeMap\_CoreId**</VALUE-REF>**

**<VALUE>**OsTask\_Release**</VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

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

32 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<VALUE>**OsTask\_Release**</VALUE>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiHook/

ArtiHookInstance**</DEFINITION-REF>**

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

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

**<VALUE>**VectorOsOs**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**/DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<VALUE>**0**</VALUE>**

**>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**Core0**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsCore\_Core0**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

33 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskId**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<SHORT-NAME>**INVALID\_TASK**</SHORT-NAME>**

/AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**<**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**/DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<VALUE>**22**</VALUE>**

**>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<VALUE>**10**</VALUE>**

**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**IdleTask\_C0**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

34 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**INVALID\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**IdleTask\_C0**</SHORT-NAME>**

/AUTOSAR/EcucDefs/Arti/ArtiValues/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ OsTaskTracing\_ARTI\_ECUC/Arti/ArtiOs/

ArtiOsTaskInstance/ArtiOsTaskInstanceEcucRef**</**

VendorArtiOsTaskInstance\_IdleTask\_C0**</VALUE-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairInput**</DEFINITION-REF>**

ArtiParameterTypeMap/ArtiParameterTypeMapPair/ ArtiParameterTypeMapPairOutput**</DEFINITION-REF**

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiOs/

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**notask**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**0xff**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**NO\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**Listing 6.4: ARTI ECUC Container ARXML Listing for ArtiValues**

The ArtiOs container in this simple example is just necessary to describe which task should be tracked for OS tracing in this example and references the task in the OS container. This is basically a duplication of information, but used to substitute the ORTI file.

<span id="page-34-0"></span>35 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**ARTI ECUConfiguration Parameters Container ArtiOs**

**<ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**ArtiOs**</SHORT-NAME>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

/AUTOSAR/EcucDefs/Arti/ArtiValues/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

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

/EcucDefs/Arti/ArtiOs**</DEFINITION-REF>**

**<SHORT-NAME>**VendorArtiOsInstance**</SHORT-NAME>**

**<SUB-CONTAINERS>**

**<DESC>**

**</DESC>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

/OsOS**</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

IdleTask\_C0".**</L-2>**

/IdleTask\_C0**</VALUE-REF>**

**Listing 6.5: ARTI ECUC Container ARXML Listing for ArtiOs**

36 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**NAME>**

**<DESC>**

**</DESC>**

<span id="page-36-0"></span>**7 Example Implementations**

scheduling tracing techniques or use-cases.

hardware trace users:

plementation for tracing vendors and users to lean on.

This chapter contains sample implementations of ARTI hook macros for typical

The ARTI hook macros provide the possibility to add tracing instrumentation to the AUTOSAR project with preserving freedom of implementation for tracing vendors. In addition to that the AUTOSAR Run-Time Interface proposes also an standardized im-

The following ARTI hook implementation focuses on the hardware tracing use-case. Generally, this implementation example is designed to overcome certain obstacles for

The data trace instrumentation is therefore an microcontroller atomic variable in order to guarantee minimum overhead while writing to it without any data stability mechanism being necessary. Each write access to it signalizes a state transition in one of the scheduling objects. It captures therefore the CoreId, scheduling entity Id and the state transition. While the ARTI trace macro ensures the injection at the correct places into the BSW without adding additional runtime overhead. In order to guarantee freedom from interference to the AUTOSAR project it is recommended to link the ARTI trace variables to a global accessible memory which is intended for measurement techniques such as the Infineon AURIX TriCore OLDA (Online Data Acquisition) memory

37 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

<span id="page-36-1"></span>**7.1 Example Hook Implementation for Hardware Tracing**

1. Microcontroller specific limitation on traceable amount of cores

2. Minimize runtime impact on the AUTOSAR project

5. Freedom from interference to the application code

3. Minimize impact on the hardware trace interface

4. Ease hardware tracing setup

or instrumentation data trace memory.

The following two examples do use a common ARTI header file, in which the top-level ARTI\_TRACE( ) macro is defined and expanded to module / *class* specific macros.

<span id="page-37-1"></span>/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

\* - takes the parameter \p \_className to create a new module specific

 \* - \param[in] \_instanceName Passed to new module specific macro \* - \param[in] instanceParameter Passed to new module specific macro \* - \param[in] \_eventName Passed to new module specific macro \* - \param[in] eventParameter Passed to new module specific macro

**Listing 7.1: Common ARTI Example Header File**

38 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

\* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<span id="page-37-0"></span>**7.1.1 Common ARTI Header File**

\* \brief Common ARTI trace macro

 #define ARTI\_TRACE( \_contextName, \ \_className, \ \_instanceName, \ instanceParameter, \

 \_eventName, \ eventParameter \

ARTI\_TRACE\_ ## \_className ( \

(instanceParameter), \

 \* This macro acts as a top level macro that \* - discards the parameter \p \_contextName

 \* - \param[in] \_contextName Discarded \* - \param[in] \_className Used as token

\*

\*

 /\*\*

\*

\*

\*/

)

#endif

\* Arti.h

 #ifndef ARTI\_H #define ARTI\_H

macro

\* Macro parameters:

) \

 \_eventName, \ (eventParameter) \

\_instanceName, \

Listing [7.1](#page-37-1) shows the code of the common ARTI header file.

The ARTI hook macros can be enabled or disabled by the global parameter **OS\_USE\_ARTI**. This allows to switch off the OS feature also after code generation

The **arti\_os\_trace** variable layout encodes the ThreadId, which is the umbrella term in this case for OS Tasks and Category 2 ISRs, the microcontroller CoreId, as well as the ARTI state transition to which the scheduling entity transits to. With that approach the same tracing variable can be used for Task and ISR scheduling trace events. To ensure that the variable is in use, a validation bit is added. This helps to detect whether memory initialization accesses to the trace variable have triggered trace messages, to

To identify the trace event and the respective hook called in the OS, the state transition enumerations for the trace variable are proposed to be kept in the following manor:

> **Enhanced Task State Diagram Standard Task State Diagram Define ARTI\_OSARTITASK\_ACTIVATE ARTI\_OSTASK\_ACTIVATE** 0 **ARTI\_OSARTITASK\_START ARTI\_OSTASK\_START** 1 **ARTI\_OSARTITASK\_WAIT ARTI\_OSTASK\_WAIT** 2 **ARTI\_OSARTITASK\_RELEASE ARTI\_OSTASK\_RELEASE** 3 **ARTI\_OSARTITASK\_PREEMPT ARTI\_OSTASK\_PREEMPT** 4 **ARTI\_OSARTITASK\_TERMINATE ARTI\_OSTASK\_TERMINATE** 5 **ARTI\_OSARTITASK\_RESUME** 6 **ARTI\_OSARTITASK\_CONTINUE** 7

**Table 7.1: Task State Transition Defines for the Enhanced and Standard State Model**

**Enhanced Cat2Isr State Diagram Standard Cat2Isr State Diagram Define ARTI\_OSARTICAT2ISR\_START ARTI\_OSCAT2ISR\_START** 16 **ARTI\_OSARTICAT2ISR\_STOP ARTI\_OSCAT2ISR\_STOP** 17 **ARTI\_OSARTICAT2ISR\_ACTIVATE** 18 **ARTI\_OSARTICAT2ISR\_PREEMPT** 19 **ARTI\_OSARTICAT2ISR\_RESUME** 20

**Table 7.2: Category 2 ISR State Transition Defines**

Listing [7.2](#page-38-1) below shows an example ARTI header file to be included or implemented by the OS. It lists a subset of all necessary and available hooks to illustrate the instru-

<span id="page-38-1"></span><sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

39 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<span id="page-38-0"></span>**7.1.2 OS Instrumentation**

mentation concept.

<sup>4</sup> \* Os\_Arti.h

<sup>8</sup> #ifndef OS\_ARTI\_H <sup>9</sup> #define OS\_ARTI\_H

<sup>2</sup> \*

<sup>5</sup> \*

7

10

without any remaining impact on the AUTOSAR project.

be determined as no valid state transition at startup measurements.

#include "Platform\_Types.h"

 \_instanceName, \ instanceParameter, \

 \_instanceName, \ instanceParameter, \

 \_instanceName, \ instanceParameter, \

 \_instanceName, \ instanceParameter, \

 \_instanceName, \ instanceParameter, \

 \_eventName, \ eventParameter \

 \_eventName, \ eventParameter \

 \_eventName, \ eventParameter \

 \_eventName, \ eventParameter \

 (instanceParameter), \ (eventParameter) \

 (instanceParameter), \ (eventParameter) \

 (instanceParameter), \ (eventParameter) \

# define ARTI\_TRACE\_AR\_CP\_OS\_TASK( \

 (void)instanceParameter; \ (void)eventParameter; \

(void)instanceParameter; \

# define ARTI\_TRACE\_AR\_CP\_OS\_CAT2ISR( \

40 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

 \_eventName, \ eventParameter \

# define ARTI\_TRACE\_AR\_CP\_OS\_TASK( \

ARTI\_TRACE\_AR\_CP\_OS\_TASK\_ ## \_eventName( \

ARTI\_TRACE\_AR\_CP\_OS\_CAT2ISR\_ ## \_eventName( \

ARTI\_TRACE\_AR\_CP\_ARTI\_CAT1ISR\_ ## \_eventName( \

# define ARTI\_TRACE\_AR\_CP\_ARTI\_CAT1ISR( \

# define ARTI\_TRACE\_AR\_CP\_OS\_CAT2ISR( \

#include "Arti.h"

#ifdef OS\_USE\_ARTI

) \

)

) \

)

) \

 ) #else

 ) \ do{ \

 ) \ do{ \

}while(0)

(void)eventParameter; \

 (void)instanceParameter; \ (void)eventParameter; \

extern volatile uint32 arti\_os\_trace;

| \ Bit 16 always written to 1 ("ValidOsWriteFlag)

 #define ARTI\_OSARTITASK\_ACTIVATE (0x00u) #define ARTI\_OSARTITASK\_START (0x01u) #define ARTI\_OSARTITASK\_WAIT (0x02u) #define ARTI\_OSARTITASK\_RELEASE (0x03u) #define ARTI\_OSARTITASK\_PREEMPT (0x04u) #define ARTI\_OSARTITASK\_TERMINATE (0x05u) #define ARTI\_OSARTITASK\_RESUME (0x06u) #define ARTI\_OSARTITASK\_CONTINUE (0x07u)

 #define ARTI\_OSARTICAT2ISR\_START (0x10u) #define ARTI\_OSARTICAT2ISR\_STOP (0x11u) #define ARTI\_OSARTICAT2ISR\_ACTIVATE (0x12u) #define ARTI\_OSARTICAT2ISR\_PREEMPT (0x13u) #define ARTI\_OSARTICAT2ISR\_RESUME (0x14u)

 #define ARTI\_OSARTICAT1ISR\_START (0x20u) #define ARTI\_OSARTICAT1ISR\_STOP (0x21u)

#define ARTI\_VALID\_OS\_SIGNALING (0x80u)

\* (not by e.g. data init routine of C-startup). \*\*/

 /\*\* ARTI OS Task/ISR state transitions for AR\_CP\_OSARTI\_TASK \*\*/ /\*\* The state transition for the standard state diagram uses the same

/\*\* Bit 16 of art\_os\_trace is always written to 1 in order to identify a

41 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

/\*\* arti\_os\_trace encoding:

 \_instanceName, \ instanceParameter, \

 \_eventName, \ eventParameter \

# define ARTI\_TRACE\_AR\_CP\_ARTI\_CAT1ISR( \

}while(0)

}while(0)

 0000 80 00 ---- -- -- | || |

| ||

 \*\*/ 

| || \ CoreId

| |\ StateId

\ ThreadId (16-bit)

defines \*\*/ /\*\* AR\_CP\_OS\_TASK \*\*/

/\*\* AR\_CP\_OS\_CAT2ISR \*\*/

/\*\* AR\_CP\_ARTI\_CAT1ISR \*\*/

valid write of the OS

 ) \ do{ \

#endif

 /\*\*

\*

\*

\*

\*/

 /\*\*

\*

\*

\*

\*/

 /\*\*

\*

\*

do{ \

}while(0)

/\*\* ARTI OS Hooks example implementations \*\*/

\* State transition: Running -> Ready

\* - \_contextName = Unused

 \* - \_instanceName = Unused \* - instanceParameter = CoreId

\* - eventParameter = TaskId

\* State transition: Ready -> Running

\* - \_contextName = Unused

 \* - \_instanceName = Unused \* - instanceParameter = CoreId

\* - eventParameter = TaskId

\* - \_className = AR\_CP\_OS\_TASK

\* - \_eventName = OsTask\_Start

\* - \param TaskId ID of the starting task

\* State transition: Running -> Inactive

\* - \_className = AR\_CP\_OS\_CAT2ISR

\* - \_eventName = OsCat2Isr\_Stop

\* - \_contextName = Unused

 \* - \_instanceName = Unused \* - instanceParameter = CoreId

\* ARTI\_TRACE() arguments:

\* ARTI\_TRACE() arguments:

\* - \_className = AR\_CP\_OS\_TASK

\* - \_eventName = OsTask\_Preempt

\* - \param TaskId ID of the preempted task

ARTI\_OSARTITASK\_PREEMPT<<8) | (CoreId); }

\* \brief Expanded ARTI macro for OS task start event.

\* ARTI\_TRACE() arguments:

\* \brief Expanded ARTI macro for OS task preemption event.

\* - \param CoreId ID of the core that the macro is executed on

 #define ARTI\_TRACE\_AR\_CP\_OS\_TASK\_OsTask\_Preempt(CoreId, TaskId) \ { arti\_os\_trace = ((TaskId)<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

\* - \param CoreId ID of the core that the macro is executed on

#define ARTI\_TRACE\_AR\_CP\_OS\_TASK\_OsTask\_Start(CoreId, TaskId) \

ARTI\_OSARTITASK\_START<<8) | (CoreId); \

\* \brief Expanded ARTI macro for OS ISR2 stop event.

arti\_os\_trace = ((TaskId)<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

42 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

\* - eventParameter = Isr2Id

\* - \param Isr2Id ID of the stopping CAT2 ISR

\* \brief Expanded ARTI macro for ISR1 stop event.

\* - \_className = AR\_CP\_ARTI\_CAT1ISR

\* - \_eventName = OsCat1Isr\_Start

\* - \param Isr1Id ID of the stopping CAT1 ISR

\* \brief Expanded ARTI macro for ISR1 stop event.

\* - \_className = AR\_CP\_ARTI\_CAT1ISR

\* - \_eventName = OsCat1Isr\_Stop

\* - \param Isr1Id ID of the stopping CAT1 ISR

\* State transition: Running -> Inactive

\* - \_contextName = Unused

 \* - \_instanceName = Unused \* - instanceParameter = CoreId

\* - eventParameter = Isr1Id

\* ARTI\_TRACE() arguments:

\* State transition: Inactive -> Running

\* - \_contextName = Unused

 \* - \_instanceName = Unused \* - instanceParameter = CoreId

\* - eventParameter = Isr1Id

\* ARTI\_TRACE() arguments:

\* - \param CoreId ID of the core that the macro is executed on

#define ARTI\_TRACE\_AR\_CP\_OS\_CAT2ISR\_OsCat2Isr\_Stop(CoreId, Isr2Id) \

ARTI\_OSARTICAT2ISR\_STOP<<8) | (CoreId); \

\* - \param CoreId ID of the core that the macro is executed on

\* - \param CoreId ID of the core that the macro is executed on

#define ARTI\_TRACE\_AR\_CP\_ARTI\_CAT1ISR\_OsCat1Isr\_Stop(CoreId, Isr1Id) \

ARTI\_OSARTICAT1ISR\_STOP<<8) | (CoreId); \

arti\_os\_trace = ((Isr1Id)<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

43 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

#define ARTI\_TRACE\_AR\_CP\_ARTI\_CAT1ISR\_OsCat1Isr\_Start(CoreId, Isr1Id) \

 arti\_os\_trace = ((Isr1Id)<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | ( ARTI\_OSARTICAT1ISR\_START<<8) | (CoreId); \

arti\_os\_trace = ((Isr2Id)<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

\*

\*/

 /\*\*

\*

\*

\*

\*/

 /\*\*

\*

\*

\*

\*/

do{ \

}while(0)

do{ \

}while(0)

do{ \

}while(0)

**Listing 7.2: ARTI Macros Example OS Header for Hardware Trace Instrumentation**

The actual implementation C-File in listing [7.3](#page-43-1) is therefore only instantiating the data trace variable. It is important to mention that the variable should be volatile to ensure that it is not going to be removed during compiler optimization since there is no consumer actually reading the variable. Additionally the compiler pragma locating the variable at the project dependent trace memory shall illustrate this step to be consid-

<span id="page-43-1"></span><sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

**Listing 7.3: ARTI Macros Example OS Implementation for Hardware Trace**

As mentioned above in Chapter [4,](#page-17-0) ARTI uses the VFB Tracing Hooks as an own trace client. Listing [7.4](#page-43-2) shows an example ARTI header file to be included or implemented by the Rte. It lists a subset of all necessary and available hooks to illustrate the instru-

The arti\_rte\_trace variable (line 16) layout encodes the IDs of the Runnable Entity as well as of the affected processing core. As depicted in line 18 – 28, the lower Byte can be used for the CoreId and the higher Bytes for the identification of the Runnable

<span id="page-43-2"></span><sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

44 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<sup>15</sup> \* \brief ARTI trace macro for class 'AR\_CP\_RTE\_RUNNABLE'

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<sup>10</sup> volatile uint32 arti\_os\_trace \_\_at(TRACE\_MEMORY\_ADDRESS);

<sup>227</sup> #endif /\* OS\_ARTI\_H \*/

ered for the project's linking phase.

<sup>8</sup> #include "Platform\_Types.h"

<span id="page-43-0"></span>**7.1.3 RTE Instrumentation**

<sup>2</sup> \*

<sup>5</sup> \*

7

9

<sup>4</sup> \* Os\_Arti.c

**Instrumentation**

mentation concept.

<sup>4</sup> \* Rte\_Arti.h

<sup>8</sup> #ifndef RTE\_ARTI\_H <sup>9</sup> #define RTE\_ARTI\_H

<sup>12</sup> #include "Arti.h"

<sup>11</sup> #include "Platform\_Types.h"

Entity.

<sup>2</sup> \*

<sup>5</sup> \*

7

10

13 <sup>14</sup> /\*\*

\* This macro takes the parameter \p \_eventName to create an event

\* - \param[in] instanceParameter [const\_Rte\_CDS\_<cts>\_ptr]|0 ->

\*

\*

 \* \*/

) \

)

 

 /\*\*

\*

\*/

 /\*\* '

}while(0)

do{ \

specific macro for

\* - \param[in] \_instanceName Discarded

#define ARTI\_TRACE\_AR\_CP\_RTE\_RUNNABLE( \

extern volatile uint32 arti\_rte\_trace;

/\*\* ARTI RTE runnable transitions \*\*/

#define ARTI\_COMMON\_RUNNABLE\_RETURN\_ID (0x0 << 8)

 uint32 const CoreId = (uint32)GetCoreId( ); \ arti\_rte\_trace = ((RunnableId) << 8) | CoreId; \

\* \brief Expanded ARTI macro for RTE VFB tracing Runnable started event

\* \param RunnableId ID of the Runnable to be written to 'arti\_rte\_trace

45 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

#define ARTI\_TRACE\_AR\_CP\_RTE\_RUNNABLE\_RteRunnable\_Start(RunnableId) \

/\*\* ARTI Rte Hooks example implementations \*\*/

\* - \param[in] \_eventName Used as token

ARTI\_TRACE\_AR\_CP\_RTE\_RUNNABLE\_ ## \_eventName( \

\* - \param[in] eventParameter Passed to new macro

\* VFB tracing.

\* Macro parameters:

Discarded

 \_instanceName, \ instanceParameter, \

(eventParameter) \

/\*\* arti\_rte\_trace encoding:

 [0:7] : Core ID [8:31] : Runnable ID

| \ CoreId

\ RunnableId

 000000 00 ------ -- | |

|

\*\*/

 \_eventName, \ eventParameter \

<sup>69</sup> \* \brief Expanded ARTI macro for RTE VFB tracing Runnable returned

<sup>73</sup> #define ARTI\_TRACE\_AR\_CP\_RTE\_RUNNABLE\_RteRunnable\_Return(RunnableId) \

<sup>77</sup> arti\_rte\_trace = ARTI\_COMMON\_RUNNABLE\_RETURN\_ID | CoreId; \

shall illustrate this step to be considered for the project's linking phase.

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<sup>10</sup> volatile uint32 arti\_rte\_trace \_\_at(TRACE\_MEMORY\_ADDRESS);

<span id="page-45-0"></span>**7.2 Example for User Provided CAT1 Interrupt**

that tracing tools can recognize the flow of CAT1 interrupts.

<span id="page-45-1"></span><sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

**Listing 7.5: ARTI Macros Example RTE Implementation for Hardware Trace**

Interrupts of category 1 can be modeled and implemented using the standard AUTOSAR tool chain. But it is also possible and explicitly allowed to implement them directly in the application, without modeling them in the system description or EcuC. E.g., timer interrupts are often handled this way. In this case, an ARTI consuming tool would not be able to detect the run times of this CAT1 interrupt. To still allow measuring these interrupts, ARTI allows to manually add the required hooks and EcuC items, so

46 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**Listing 7.4: ARTI Macros Example Rte Header for Hardware Trace Instrumentation**

The actual implementation C-File in Listing [7.5](#page-45-1) is only instantiating the data trace variable (line 8). The variable must be volatile to ensure that it is not going to be removed during compiler optimization since there is no consumer actually reading it. Additionally, the compiler pragma locating the variable at the project dependent trace memory

<sup>75</sup> uint32 const CoreId = (uint32)GetCoreId( ); \

event

<sup>71</sup> \* - \param RunnableId Not used

<sup>76</sup> (void)RunnableId; \

<sup>80</sup> #endif /\* RTE\_ARTI\_H \*/

<sup>70</sup> \*

<sup>72</sup> \*/

79

<sup>2</sup> \*

<sup>5</sup> \*

7

9

<sup>4</sup> \* Rte\_Arti.c

**Instrumentation**

<sup>8</sup> #include "Platform\_Types.h"

<sup>74</sup> do{ \

<sup>78</sup> }while(0)

<span id="page-46-0"></span>**7.2.1 Instrumenting the CAT1 interrupt with ARTI Hooks**

could be:

{

);

 ); }

#define OS\_USE\_ARTI

#include "Os\_Arti.h"

OsOs, /\* OS Short Name \*/

/\* Enable interrupts \*/

kickTimerRelatedCat2Isrs( );

OsOs, /\* OS Short Name \*/

 OsCat1Isr\_Stop, /\* Event name \*/ 7uL /\* Trace ID of this ISR \*/

• the short name of the OS is *OsOs*,

in this example (\_\_interrupt( 7 )).

incrementTimers( );

 OsCat1Isr\_Start, /\* Event name \*/ 7uL /\* Trace ID of this ISR \*/

ARTI\_TRACE(

\_\_enable( );

ARTI\_TRACE(

In this example code:

To trace CAT1 interrupts, the entry and the exit of the interrupt routine should be instrumented with ARTI hooks of class *AR\_CP\_ARTI\_CAT1ISR*. An example implementation

 NOSUSP, /\* Indicates that interrupts are locked at this point \*/ AR\_CP\_ARTI\_CAT1ISR, /\* ARTI trace class name for CAT1 ISRs \*/

void \_\_interrupt( 7 ) \_\_vector\_table( 0 ) Cat1\_TimerIsr (void)

SPRVSR, /\* Indicates that interrupts are enabled, but the

AR\_CP\_ARTI\_CAT1ISR, /\* ARTI trace class name for CAT1 ISRs \*/

**Listing 7.6: Example Implementation of ARTI Hooks for CAT1 Interrupt**

• the core that gets the timer interrupt is core 0 (\_\_vector\_table( 0 )), and

47 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

• the trace index for the CAT1 ISR, which is equal to the hardware interrupt vector

execution context has sufficient rights to disable them \*/

0uL, /\* Index of the core this code runs on \*/

0uL, /\* Index of the core this code runs on \*/

<span id="page-47-0"></span>**7.2.2 EcuC representation of CAT1 ARTI Hooks**

the example code shown above could look like this:

**<SHORT-NAME>**ArtiOs**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**CATEGORY\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**7**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</CONTAINERS>**

EcucDefs/Arti/ArtiOs**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiOsIsrClassCat1**</SHORT-NAME>**

**<SHORT-NAME>**ArtiOsIsrCat1Timer**</SHORT-NAME>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**Arti**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**-REF> <CONTAINERS>**

Manually implemented ARTI Hooks of CAT1 Interrupts need to be modeled manually and added to the EcuC description. A model within the EcuC container according to

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti**</DEFINITION**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiOs/ArtiOsIsrInstance/ ArtiOsIsrInstanceCategory**</DEFINITION-REF>**

EcucDefs/Arti/ArtiOs/ArtiOsIsrInstance/ ArtiOsIsrInstanceFunction**</DEFINITION-REF>**

48 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

**<VALUE>**Os\_Cat1\_Interrupt\_TimerIsr**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiOs/ArtiOsIsrClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiOs/ArtiOsIsrInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiOs/ArtiOsIsrInstance/ArtiOsIsrInstanceId

In this example configuration:

• the ISR IDX is "7".

• the ISR category is "CATEGORY\_1"

• the ISR function name ist "Os\_Cat1\_Interrupt\_TimerIsr", and

49 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

With ongoing development, ARTI shall provide more and more features for users to understand their AUTOSAR project's run-time behavior. Besides OS and RTE, ARTI is aiming to support in future OS protection Hooks and other fault recognition interfaces.

50 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

Apart from that, Adaptive Platform will also be addressed.

<span id="page-49-0"></span>**8 Outlook**

<span id="page-50-0"></span>**9 Document Information**

• No known limitations yet.

<span id="page-50-1"></span>**9.1 Related documentation**

[1] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

AUTOSAR\_CP\_SWS\_ARTI

<span id="page-50-6"></span>[3] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-50-7"></span>[4] Timing Analysis and Design

<span id="page-50-3"></span>**9.1.2 Related specification**

SWS OS] and [\[3,](#page-50-6) SWS RTE].

AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-50-4"></span><span id="page-50-2"></span>**9.1.1 Input documents & related standards and norms**

This document should explain the standard addressed in [\[2,](#page-50-5) SWS ARTI].

which is described in Appendix A of [\[4,](#page-50-7) TR TimingAnalysis].

ARTI focuses heavily on scheduling and run-time analysis and therefore affects [\[1,](#page-50-4)

An example implementation of ARTI can be found in the Timing Reference Platform,

51 of 51 Document ID 896: AUTOSAR\_CP\_EXP\_ARTI

<span id="page-50-5"></span>[2] Specification of AUTOSAR Run-Time Interface

**Known Limitations**