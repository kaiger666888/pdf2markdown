of AUTOSAR RunTimeInterface

• Added examples showing static debugging, CAT1 interrupts, and

• Minor corrections and updates

Configuration with ECUC changes

• Introduced chapter Example

• Updated chapter Example

VFB Hooks

• Initial release

Implementations

**Document Title** Explanatory Document for usage

**Document change history Change History**

1 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 896

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Run-Time Interface](#page-5-0) 6

[3 OS](#page-10-0) 11

[4 RTE](#page-16-0) 17

[5 Comparison between ARTI and ORTI](#page-23-0) 24

[6 Example Configurations](#page-26-0) 27

[7 Example Implementations](#page-36-0) 37

[8 Outlook](#page-43-0) 44

[9 Document Information](#page-44-0) 45

3 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

[9.1 Related documentation](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.1.1 Input documents & related standards and norms](#page-44-2) . . . . . . . 45 [9.1.2 Related specification](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . 45

[5.1 Mapping from ORTI to ARTI](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2 Mapping Vendor Specific Objects and Attributes](#page-25-0) . . . . . . . . . . . . . 26

[6.1 Static Debugging](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.2 OS Task Tracing](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[7.1 Example Hook Implementation for Hardware Tracing](#page-36-1) . . . . . . . . . . 37 [7.1.1 OS Instrumentation](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . 37 [7.1.2 RTE Instrumentation](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [7.2 Example for User Provided CAT1 Interrupt](#page-41-0) . . . . . . . . . . . . . . . . 42 [7.2.1 Instrumenting the CAT1 interrupt with ARTI Hooks](#page-41-1) . . . . . . 42 [7.2.2 EcuC representation of CAT1 ARTI Hooks](#page-41-2) . . . . . . . . . . 42

[4.1 ECU Configuration](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 BSW Module Description Template](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18 [4.3 Hooks](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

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

4 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

software stack. This document first describes the motivation and reasoning for the ARTI specifications without going into the technical details. These are added in later

The following two use-cases should provide an idea of what is expected by the

**Static debugging** A typical use-case is the debugging and stepping through the code execution during integration phase of an ECU. For the analysis of a failure in application software code it is always helpful to understand the OS context, meaning in which task

**Dynamic tracing** Continuous testing ECUs on timing of the real time software is not always the standard during software development. Most of the time resource consumption is only measured statically (e.g. memory consumption). But typically some tests, especially affected by stimulating the software with the car environment sporadically fail without no obvious reason. If shifts in the scheduling and misses in timing deadlines are not considered, this source of failure can not be determined. Tracing the dynamic run-time behavior of the software architecture is therefore an important use-case for

5 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

6 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

7 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

8 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

RunTimeInterface AUTOSAR CP R21-11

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

9 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

10 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

in one of the state diagrams for the affected scheduling entity (Task, ISR).

3. **Trace Format (MDF) - ASAM**

the description of the data at the same time.

4. **Timing Parameters (MDF) - ASAM**

approaches can be seen in figure [2.1.](#page-7-1)

trace data.

To achieve a vendor independent interpretation of the run-time behavior of an AUTOSAR ECU, ARTI defines state machines. The transitions between those states signalize the OS scheduling at run-time. In other words the state transitions can be understood as the implementation of the OS Hooks. Each time an OS Task is preempted by an ISR for example, the ARTI Hook macro signalizes the change in the OS Task's state transition. This has two advantages: Software based tracing can be used as well

The OS State Model, described in the SWS OS is supported by ARTI. But for a proper view with a timing tool, additional state information is necessary. Since there is no distinction between a preempted, released and activated task state an enhanced state machine is introduced. Depending on the features provided by the OS vendor, either the standard OS model can be used or the enhanced one for detailed analysis. To distinguish both state diagrams, the hook macro and therefore the available state transitions shall go by a different state machine description (Class Name). The ARTI Class name **AR\_CP\_OS\_TASK** is to be used for the standard OS Task states and

**Figure 3.1: Enhanced Task State Diagram AR\_CP\_OSARTI\_TASK**

11 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<span id="page-10-0"></span>**3 OS**

as data tracing and the result is the same.

**AR\_CP\_OSARTI\_TASK** for the enhanced state machine.

<span id="page-10-1"></span>**3.1 State Model**

**Figure 3.2: Standard Task State Diagram AR\_CP\_OS\_TASK**

The ARTI hook macros are intended to signalize the state transitions of a schedulable entity. By intention, they are designed to be macros rather than functions to be able to minimize the overhead added in computing. The usage of the ARTI Hook can be switched off in the affected BSW Module. For example, all OS ARTI macros are switched on with the define **OS\_USE\_ARTI**, which implements the OS configuration

**Listing 3.1: Enable or disable ARTI with one define**

<sup>4</sup> #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, \_eventName,

The layout of the ARTI Macro is quite generic. The main idea therefore is that users can also define their own macros. However, this approach is currently not fully standardized. For all standardized scheduling state machines, the **\_className** maps the macro to the state machine, while **\_eventName** describes the state transistion. The **\_contextName** should describe whether Interrupts are disabled or not, during the reading of the macro data while execution. Three different modes are possible, **\_USER** which indicates that the hook implementer can not disable interrupts and needs to provide correcting postprocessing in case of an interruption. **\_NOSUSP** indicates that the macro will be executed in an context where interrupts are locked. **\_SPRVSR** indicates that the hook makro can disable the interrupts itself. The **\_instanceName** should give

**Listing 3.2: Preprocessor conversion example for ARTI macros** <sup>1</sup> #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, \_eventName,

<sup>2</sup> ARTI\_TRACE ## \_contextName ## \_ ## \_className ## \_ ## \_instanceName ## \_

12 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

## \_eventName((instanceParameter),(eventParameter))

instanceParameter, eventParameter) ((void)0)

information to which OS (name) the Task belongs to.

instanceParameter, eventParameter) \

<span id="page-11-0"></span>**3.2 Hooks**

<sup>1</sup> #ifdef OS\_USE\_ARTI <sup>2</sup> #include "arti.h"

<sup>3</sup> #else

<sup>5</sup> #endif

parameter OsUseArti as defined in [\[1\]](#page-44-4).

The **instanceParameter** and **eventParameter** are not literals such as all other macro parts **(\_....Name)**. The **instanceParameter** is used to handle the CoreId

**Listing 3.3: ARTI trace macro for OS Task Wait** <sup>1</sup> ARTI\_TRACE(NOSUSP, AR\_CP\_OSARTI\_TASK, OS, OsTask\_Wait, CoreId, TaskId);

At compile time, the preprocessor will replace the generic macro with all specific ARTI macros, if they have been implemented with an tracing vendor specific instrumentation.

**Listing 3.4: ARTI trace macro implementation for OS Task Wait** <sup>1</sup> #define ARTI\_TRACE\_NOSUSP\_AR\_CP\_OSARTI\_TASK\_OS\_OsTask\_Wait(CoreId, TaskId

The following section focuses on the ECUC representation of ARTI for OS tracing usecase. To configure and store the ARTI configuration for the hook based tracing, the following ECUC containers are necessary: ArtiValues and ArtiOs. The Arti-Values container stores the Id mapping for Tasks and ISRs as well as all available OS hook macros (Figure [3.3\)](#page-13-0). The ArtiOs container stores all configured OS Tasks and references all enabled hook macros in the ArtiOsInstance EcucParamConf-

13 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

parameter, while the TaskId can be accessed via the **eventParameter**.

The double underscore should help to parse the macros easier.

) {;}

Container (see Figure [3.4\)](#page-14-0).

<span id="page-12-0"></span>**3.3 ECUC**

+parameter

+parameter

ArtiExpressionString: EcucStringParamDef

ArtiConstantString: EcucStringParamDef

ArtiConstant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

<span id="page-13-0"></span>+subContainer

+subContainer

+subContainer

ArtiExpression: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiHook: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectClassParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectInstanceParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiParameterTypeMap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiStates: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 3.3: ArtiValues Ecuc Module Definition Class Diagram**

14 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiGenericComponentClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from ArtiGeneric)

ArtiOsInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOsClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOsTaskClass: EcucParamConfContainerDef lowerMultiplicity = 0

ArtiOsIsrClass: EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

<span id="page-14-0"></span>+reference

Listing [6.4](#page-30-1) and for the ArtiOs EcucParamConfContainer in Listing [6.5.](#page-34-0)

ArtiConstant This container holds a constant value.

ArtiHook Model representation of the ARTI Hook macros

**ECUC Container Value Note**

+subContainer

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

ArtiOsGenericComponentRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 3.4: ArtiOs Ecuc Module Definition Class Diagram**

Examples for this use-case are available for the Arti EcucParamConfContainer in

**class ArtiValues**

ArtiExpression Contains the OS expression string such as Task State ex-

15 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

upperMultiplicity = 1 ArtiOsTaskInstance:

+subContainer

+subContainer

upperMultiplicity = 1 ArtiOsIsrInstance:

+subContainer

upperMultiplicity = \* ArtiOsAlarmClass:

upperMultiplicity = 1 ArtiOsAlarmInstance:

+subContainer

upperMultiplicity = \* ArtiOsContextClass:

upperMultiplicity = 1 ArtiOsContextInstance:

+subContainer

upperMultiplicity = 1 ArtiOsMessageContainerInstance:

+subContainer

upperMultiplicity = \* ArtiOsResourceClass:

upperMultiplicity = 1 ArtiOsResourceInstance:

+subContainer

upperMultiplicity = \* ArtiOsStackClass:

upperMultiplicity = 1 ArtiOsStackInstance:

+subContainer

+destination

pression. This C like expression can be evaluated by a debugger and is similar to what is already done in ORTI.

upperMultiplicity = \* ArtiOsMessageContainerClass:

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CurrentRunningTask needs to reference the TypeMap to

ARTI object, e.g., of a task to its literatal name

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

16 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

EcuC uses

ArtiOsInstance OS Expressions, such as task state

ArtiOsTaskInstance Instantiates a task with reference to the OS

ArtiOsIsrInstance Instantiates an Isr with reference to the OS

ArtiOsAlarmInstance Instantiates an alarm with reference to the OS

ArtiOsContextInstance Instantiates a context with reference to the OS

source ArtiOsResourceInstance Instantiates a resource with reference to the OS

ArtiOsStackInstance Instantiates a stack with reference to the OS

**ECUC Container Value Use-Case**

ArtiOsClass

evaluate the ID or expression

ARTI uses the VFB Tracing Hooks as an own trace client. A detailled description on how to configure an ARTI compliant RTE specification is available in Chapter 7.4 of [\[2\]](#page-44-5).

The RTE VFB trace client configuration is done in several steps in which the RTE generator and ARTI module are interacting. Configuration parameters are exchanged

ARTI creates a VFB trace client called Arti and provides the configuration for the trace client using RTE's ECU Configuration Container RteVfbTraceClient. Within this container, a 'wishlist' of hook functions to be traced is generated using the EcuC Parameter RteVfbTraceFunction. Thereby, the following use cases can be distin-

• to enable trace of all BswSchedulableEntity hooks, RteVfbTraceFunc-

• to enable trace of all RunnableEntity hooks, RteVfbTraceFunction con-

• to enable trace of all RunnableEntity hooks of a specific component, RteVfbTraceFunction contains Rte\_Arti\_Runnable\_MyComponentType, where MyComponentType is referring to a RteSwComponentType EcuC Container.

• to enable trace hooks of a specific RunnableEntity within a specific component, RteVfbTraceFunction contains Rte\_Arti\_Runnable\_MyComponentType\_MyRunnable, where MyComponentType is referring to a RteSwComponentType EcuC Container and

MyRunnable to a RunnableEntity in the SWComponentTemplate.

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

17 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<SHORT-NAME>**ConsumerComponent**</SHORT-NAME>**

/AUTOSAR/EcucDefs/Rte/RteSwComponentInstance

This example shows how the configuration of trace hook generation for all RunnableEntitys of a specific component looks like. To do so, the EcuC must contain a representation of the SwComponentPrototype that is located on the configured ECU. This is done with the ECU Container RteSwComponentInstance as part of the

**<ECUC-CONTAINER-VALUE UUID=**"cd307f8d-8496-421b-a9e8-571463b08250"**>**

<span id="page-16-0"></span>**4 RTE**

in the EcuC.

guished:

<span id="page-16-2"></span>**Example 4.1**

<span id="page-16-1"></span>**4.1 ECU Configuration**

tion contains Rte\_Arti\_SchM

tains Rte\_Arti\_Runnable

module configuration of the Rte.

**</DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE>**

...

...

The following listing shows, then, the part of the EcuC that enables the trace hook generation of all runnables of ConsumerComponent, the software component instance

> **<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient

/AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient/

Based on the configuration, the RTE generator creates the BswModuleEntrys containing the trace hooks. The functionPrototypeEmitter entry Arti identifies them as ARTI hooks. ARTI generates, then, the final trace client based on the BswMod-

• expansion of the BswInternalBehavior by a BswCalledEntity for each hook and assigning a common memory section to its code object via the refer-

• set of the correct implementation policy (MACRO, INLINE, or STANDARD) for the

• addition of the header file with the function declarations of the hooks as a required

• specification of the ResourceConsumption in the BswImplementation by adding a MemorySection that contains references to all BswCalledEntitys of the hooks as well as a prefix for the memory section's namespace in the code

18 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

uleEntry's for the ARTI trace client. This results in the following changes:

**<VALUE>**Rte\_Arti\_Runnable\_ConsumerComponent**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**

**<ECUC-CONTAINER-VALUE UUID=**"6de0bb4e-c1ff-4c6c-ae19-3a0f536e7e9e"**>**

...

...

...

...

**<SHORT-NAME>**Arti**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

RteVfbTraceFunction

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-17-0"></span>**4.2 BSW Module Description Template**

**</DEFINITION-REF> <PARAMETER-VALUES>**

**</DEFINITION-REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

enced SwAddrMethod

BswModuleEntry of each hook.

via SectionNamePrefix.

<span id="page-17-1"></span>**Example 4.2**

artifact to the BswImplementation

introduced above.

Example [4.1](#page-16-2) started off with the ECU Configuration to enable the trace hook generation of all runnables the software component instance ConsumerComponent. This example continues now and presents in detail the subsequent changes to the BSW Module Description Template. As mentioned above, a BswModuleEntry is created for each trace hook. In this example, the software component instance ConsumerComponent contains a runnable called RE2. ARTI consequently generates a start and return hook for this runnable which assembles to Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER>**

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER>**

Besides the BswModuleEntrys, also BswCalledEntitys are created by ARTI,

and Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return, respectively:

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL> <IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY" **BASE=**"

19 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>**

/AUTOSAR\_MemMap/SwAddrMethods/CODE

Rte\_BSWMD\_BswModuleEntrys"**>**

Rte\_BSWMD\_BswModuleEntrys"**>**

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL>**

**<IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY" **BASE=**"

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

...

...

...

**<BSW-MODULE-ENTRY>**

**</BSW-MODULE-ENTRY> <BSW-MODULE-ENTRY>**

**</BSW-MODULE-ENTRY>**

**<BSW-CALLED-ENTITY>**

**</SW-ADDR-METHOD-REF>**

**</IMPLEMENTED-ENTRY-REF> </BSW-CALLED-ENTITY> <BSW-CALLED-ENTITY>**

**</IMPLEMENTED-ENTRY-REF> </BSW-CALLED-ENTITY>**

**<SHORT-NAME>**

**</SHORT-NAME>**

**<SHORT-NAME>**

**</SHORT-NAME>**

which reflects in the following way:

**<SHORT-NAME>**

**</SHORT-NAME>**

**<SHORT-NAME>**

**</SHORT-NAME>**

...

Next, the generated header file (Rte\_Hook\_Arti.h) with the function declarations of

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<SHORT-NAME>**Rte\_Hook\_Arti.h**</SHORT-NAME>**

**<SHORT-LABEL>**Rte\_Hook\_Arti.h**</SHORT-LABEL>**

Finally, the according memory section for these hooks is defined:

**<SHORT-NAME>**RTE\_Arti\_CODE**</SHORT-NAME>**

Rte\_BSWMD\_BswModuleDescriptions"**>**

Rte\_BSWMD\_BswModuleDescriptions"**>**

Rte\_BSWMD\_BswImplementations"**>**

/AUTOSAR\_MemMap/SwAddrMethods/CODE

**<SW-ADDRMETHOD-REF DEST=**"SW-ADDR-METHOD"**>**

**<PREFIX-REF DEST=**"SECTION-NAME-PREFIX" **BASE=**"

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

20 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

the hooks are added, which looks, then, like this:

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<BSW-IMPLEMENTATION>**

**<REQUIRED-ARTIFACTS>**

**<ARTIFACT-DESCRIPTOR>**

**<USAGE>**COMPILE**</USAGE>**

**</REQUIRED-ARTIFACTS>**

**</BSW-IMPLEMENTATION>**

**<RESOURCE-CONSUMPTION>**

**<EXECUTABLE-ENTITY-REFS>**

Rte/RteInternalBehavior/

**</EXECUTABLE-ENTITY-REF>**

Rte/RteInternalBehavior/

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

Again, the example started with Example [4.1](#page-16-2) and continued in Example [4.2](#page-17-1) is picked up. The following listing shows the header file containing the generated function definitions of the start and return hooks Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start and Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return, respectively for the

**Listing 4.1: Example function declarations of VFB hooks** /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\* \* ---------------------------------------------------------------------

\* ---------------------------------------------------------------------

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

FUNC(void, RTE\_APPL\_CODE) Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start(

21 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

\* Description: Header file containing definitions for VFB tracing

runnable RE2 of the software component instance CustomerComponent.

<span id="page-20-0"></span>**4.3 Hooks**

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

# include "Os.h"

void);

 

\* FILE DESCRIPTION

\* File: Rte\_Hook\_Arti.h

\* Names of available VFB-Trace-Hooks

/\* double include prevention \*/

 \* Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start \* Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

discussed in detail later in Section [7.1.2.](#page-39-0)

FUNC(void, RTE\_APPL\_CODE) Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

All that is left now it to use the ARTI macro within the generated VFB Tracing Hooks. This is examplarily shown in Listing [4.2,](#page-21-0) where the start and return hooks of the

<span id="page-21-0"></span>**Listing 4.2: Example Implementation of VFB Tracing Hooks with ARTI Macros** /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\* \* ---------------------------------------------------------------------

\* ---------------------------------------------------------------------

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

FUNC(void, RTE\_APPL\_CODE) Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start(

ARTI\_TRACE(USER, AR\_CP\_RTE\_RUNNABLE, ct, 0, RteRunnable\_Start, 1)

FUNC(void, RTE\_APPL\_CODE) Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

22 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

ARTI\_TRACE(USER, AR\_CP\_RTE\_RUNNABLE, ct, 0, RteRunnable\_Return,

#if !defined (Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start)

/\* #ID Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start 1\*/

#if !defined (Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return)

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\* Description: Example Implementation of VFB Tracing Hooks with ARTI

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

(void);

\* FILE DESCRIPTION

Macros.

\* INCLUDES

\* File: Rte\_Hook\_Arti.c

 #include "Std\_Types.h" #include "Rte\_Hook\_Arti.h"

\* VFB HOOK IMPLEMENTATIONS

;

1);

#include "arti.h"

void) {

(void) {

#endif /\* \_RTE\_HOOK\_H \*/

\* END OF FILE: Rte\_Hook\_Arti.h

runnable, which is assigned the ID 1, are implemented.

 /\*

\*

 /\*

 /\*

 } #endif

}

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>34</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

23 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

31 <sup>32</sup> /\*

<sup>33</sup> \* END OF FILE: Rte\_Hook\_Arti.c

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

TASK.CURRENTACTIVATIONS

**Class: ARTI-class Instance: ARTI-instance**

OS.RUNNINGTASKPRIORITY

ARTI can be imagined as a successor of ORTI. ARTI may contain all information of an ORTI file. The file format has been changed from the OSEK-based syntax of ORTI to the model-driven ARXML syntax in ARTI. Additionally, ARTI covers new elements such

All the elements in an ORTI file can be mapped to ARTI. The objects in the implementation section of ORTI are mapped to the ARXML sub-containers named \*Class (ARTI classes). The objects in the information section are mapped to ARXML sub-containers named \*Instance (ARTI instances). ARTI classes are only needed if enumerations or mappings are declared. Thus, not all ORTI objects have related ARTI classes. [Table](#page-23-2) [5.1](#page-23-2) shows the mapping of the defined ORTI objects and its attributes to the ARTI

Class: ArtiHardwareCoreClass.ArtiHardwareCoreClassCurrentTaskRef Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceCurrentTaskRef

Class: ArtiHardwareCoreClass.ArtiHardwareCoreClassCurrentIsrRef Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceCurrentIsrRef

Class: ArtiHardwareCoreClass.ArtiHardwareCoreClassLastErrorRef Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceLastErrorRef

Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceValidRef

24 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

Class: ArtiOsTaskClass.ArtiOsTaskClassCurrentTaskStateRef Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceCurrentTaskStateRef

Class: ArtiOsClass.ArtiOsClassServiceTraceRef Instance: ArtiOsInstance.ArtiOsInstanceServiceTraceRef

Class: ArtiOsClass.ArtiOsClassAppModeRef Instance: ArtiOsInstance.ArtiOsInstanceAppModeRef

Instance: ArtiOsInstance.ArtiOsInstanceValidRef

Class: ArtiOsTaskClass.ArtiOsTaskClassPriorityRef Instance: ArtiOsTaskInstance.ArtiOsTaskInstancePriorityRef

Class: ArtiOsTaskClass.ArtiOsTaskClassStackRef Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceStackRef

Class: ArtiHardwareCoreClass.ArtiHardwareCoreClassRunningTaskPriorityRef Instance: ArtiHardwareCoreInstance.ArtiHardwareCoreInstanceRunningTaskPriorityRef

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

Instance: ArtiOsMessageContainerInstance.ArtiOsMessageContainerInstanceFirstElementRef

25 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

Instance: ArtiOsStackInstance.ArtiOsStackInstanceFillPatternRef

Instance: ArtiOsAlarmInstance.ArtiOsAlarmInstanceAlarmTimeRef

Instance: ArtiOsAlarmInstance.ArtiOsAlarmInstanceCycleTimeRef

Class: ArtiOsTaskClass.ArtiOsTaskClassContextRef Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceContextRef

Instance: ArtiOsTaskInstance.ArtiOsTaskInstanceValidRef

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

MESSAGECONTAINER.FIRSTELEMENT

RESOURCE.VALID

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

26 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

the parameter definition EnumTaskType as ArtiParameterTypeMap.

<span id="page-25-0"></span>**5.2 Mapping Vendor Specific Objects and Attributes**

MESSAGECONTAINER.VALID

interrupts, are mapped to ArtiOsIsr\*.

(i.e. reference mapping or enum mapping) is needed.

erence.

<span id="page-26-0"></span>**6 Example Configurations**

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

<span id="page-26-1"></span>**6.1 Static Debugging**

The following two examples are intended to provide an example ARTI ECUC configu-

The ARTI ECU Configuration Parameter Container are intended to be configurable in such way that not all container parameters are necessary to be configured. The follwing listings show a minimal example how the three containers can be configured.

The ArtiValues container stores the available Os variables or expressions to track the

**Listing 6.1: ARTI ECUC Container ARXML Listing for ArtiValues**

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

27 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</SHORT**

**<L-2 L=**"EN"**>**Current Running AUTOSAR Task.**</L-2>**

ArtiObjectClassParameter**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ StaticDebugging\_ARTI\_ECUC/Arti/

AUTOSAR/EcucDefs/Arti/ArtiValues/

AUTOSAR/EcucDefs/Arti/ArtiValues/

EcucDefs/Arti/ArtiValues/ ArtiObjectInstanceParameter/

The ArtiHardware container is necessary to describe all availabe cores for debugging. Additionally each core can reference the core dependend CurrentRunningTask

**Listing 6.2: ARTI ECUC Container ARXML Listing for ArtiHardware**

28 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

29 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

**Listing 6.3: ARTI ECUC Container ARXML Listing for ArtiOs**

/EcucDefs/Arti/ArtiOs**</DEFINITION-REF>**

IdleTask\_C0".**</L-2>**

/IdleTask\_C0**</VALUE-REF>**

30 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR

**<SHORT-NAME>**VendorArtiOsTaskInstance\_IdleTask\_C0**</SHORT-**

**<L-2 L=**"EN"**>**ARTI representation of EcuC Task "

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiOs/ArtiOsTaskInstance**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiOs/ArtiOsTaskInstance/ ArtiOsTaskInstanceEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/ActiveEcuC/Os

<span id="page-30-0"></span>**6.2 OS Task Tracing**

OS Hooks and their layout.

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**ARTI ECUConfiguration Parameters Container Arti**

<span id="page-30-1"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00046.xsd"**>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**REF>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<CONTAINERS>**

The Arti container stores the TypeMaps for TaskId and CoreId, as well as the available

**Listing 6.4: ARTI ECUC Container ARXML Listing for ArtiValues**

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

31 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

32 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

33 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

34 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

<span id="page-34-0"></span>The ArtiOs container in this simple example is just necessary to describe which task should be tracked for OS tracing in this example and references the task in the OS container. This is basically a duplication of information, but used to substitute the ORTI file.

**Listing 6.5: ARTI ECUC Container ARXML Listing for ArtiOs**

/EcucDefs/Arti/ArtiOs**</DEFINITION-REF>**

35 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

36 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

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

<span id="page-36-0"></span>**7 Example Implementations**

scheduling tracing techniques or use-cases.

hardware trace users:

data trace memory.

<span id="page-36-2"></span>**7.1.1 OS Instrumentation**

plementation for tracing vendors and users to lean on.

This chapter contains sample implementations of ARTI hook macros for typical

The ARTI hook macros provide the possibility to add tracing instrumentation to the AUTOSAR project with preserving freedom of implementation for tracing vendors. In addition to that the AUTOSAR Run-Time Interface proposes also an standardized im-

The following ARTI hook implementation focuses on the hardware tracing use-case. Generally, this implementation example is designed to overcome certain obstacles for

<span id="page-36-1"></span>**7.1 Example Hook Implementation for Hardware Tracing**

1. Microcontroller specific limitation on traceable amount of cores

5. Maximum guaranteed freedom of interference to the appication code

The data trace instrumentation is therefore an microcontroller atomic variable in order to guarantee minimum overhead while writing to it without any data stability mechanism being necessary. Each write access to it signalizes a state transition in one of the scheduling objects. It captures therefore the CoreId, scheduling entity Id and the state transition. While the ARTI trace macro ensures the injection at the correct places into the BSW without adding additional runtime overhead. In order to guarantee freedom of interference to the AUTOSAR project it is recommended to link the arti trace variables to a global accessible memory which is intended for measurement techniques such as the Infineon AURIX TriCore OLDA (Online Data Acquistion) memory or instrumentation

The ARTI hook macros can be enabled or disabled by the global parameter **OS\_USE\_ARTI**. This allows to switch off the OS feature also after code generation

The **arti\_os\_trace** variable layout encodes the ThreadId, which is the umbrella term in this case for OS Tasks and Category 2 ISRs, the microcontroller CoreId, as well as the ARTI state transition to which the scheduling entity transits to. With that approach the same tracing variable can be used for Task and ISR scheduling trace

37 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

2. Minimize runtime impact on the AUTOSAR project

3. Minimize impact on the hardware trace interface

without any remaining impact on the AUTOSAR project.

4. Ease hardware tracing setup

events. To ensure that the variable is in use, a validation bit is added. This helps to detect wether memory intialization accesses to the trace variable have triggered trace messages, to be determined as no valid state transition at startup measurements.

To identify the trace event and the respective hook called in the OS, the state transition enumerations for the trace variable are proposed to be kept in the following manor:

> **Enhanced Task State Diagram Standard Task State Diagram Define ARTI\_OSARTITASK\_ACTIVATE ARTI\_OSTASK\_ACTIVATE** 0 **ARTI\_OSARTITASK\_START ARTI\_OSTASK\_START** 1 **ARTI\_OSARTITASK\_WAIT ARTI\_OSTASK\_WAIT** 2 **ARTI\_OSARTITASK\_RELEASE ARTI\_OSTASK\_RELEASE** 3 **ARTI\_OSARTITASK\_PREEMPT ARTI\_OSTASK\_PREEMPT** 4 **ARTI\_OSARTITASK\_TERMINATE ARTI\_OSTASK\_TERMINATE** 5 **ARTI\_OSARTITASK\_RESUME** 6 **ARTI\_OSARTITASK\_CONTINUE** 7

**Task State Transition Defines for the Enhanced and Standard State Model**

**Enhanced Cat2Isr State Diagram Standard Cat2Isr State Diagram Define ARTI\_OSARTICAT2ISR\_START ARTI\_OSCAT2ISR\_START** 16 **ARTI\_OSARTICAT2ISR\_STOP ARTI\_OSCAT2ISR\_STOP** 17 **ARTI\_OSARTICAT2ISR\_ACTIVATE** 18 **ARTI\_OSARTICAT2ISR\_PREEMPT** 19 **ARTI\_OSARTICAT2ISR\_RESUME** 20

**Category 2 ISR State Transition Defines**

Listing [7.1](#page-37-0) below shows an example ARTI header file to be included or implemented by the OS. It lists a subset of all necessary and available hooks to illustrate the instru-

**Listing 7.1: ARTI Macros Example OS Header for Hardware Trace Instrumentation**

<sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<sup>14</sup> # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter) \\

eventParameter))

<sup>15</sup> ARTI\_TRACE\_\_ ## \_contextName ## \_\_ ## \_className ## \_\_ ##

\_instanceName ## \_\_ ## \_eventName((instanceParameter),(

38 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<span id="page-37-0"></span>mentation concept.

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

 # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter) ((void)0)

extern volatile uint32 arti\_os\_trace = 0;

 #define ARTI\_OSARTITASK\_ACTIVATE 0 #define ARTI\_OSARTITASK\_START 1 #define ARTI\_OSARTITASK\_WAIT 2 #define ARTI\_OSARTITASK\_RELEASE 3 #define ARTI\_OSARTITASK\_PREEMPT 4 #define ARTI\_OSARTITASK\_TERMINATE 5 #define ARTI\_OSARTITASK\_RESUME 6 #define ARTI\_OSARTITASK\_CONTINUE 7

 #define ARTI\_OSARTICAT2ISR\_START 16 #define ARTI\_OSARTICAT2ISR\_STOP 17 #define ARTI\_OSARTICAT2ISR\_ACTIVATE 18 #define ARTI\_OSARTICAT2ISR\_PREEMPT 19 #define ARTI\_OSARTICAT2ISR\_RESUME 20

/\*\* AR\_CP\_OSARTI\_CAT2ISR \*\*/

valid write of the OS

CoreId, TaskId) \

TaskId) \

#define ARTI\_VALID\_OS\_SIGNALING 0x80

| \ Bit 16 always written to 1 ("ValidOsWriteFlag)

\* (not by e.g. data init routine of C-startup). \*\*/

ARTI\_OSARTITASK\_PREEMPT<<8) | CoreId ; }

ARTI\_OSARTITASK\_START<<8) | CoreId ; }

/\*\* ARTI OS Hooks example implementations \*\*/

 /\*\* ARTI OS Task/ISR state transitions for AR\_CP\_OSARTI\_TASK \*\*/ /\*\* The state transition for the standard state diagram uses the same

/\*\* Bit 16 of art\_os\_trace is always written to 1 in order to identify a

#define ARTI\_TRACE\_\_NOSUSP\_\_AR\_CP\_OSARTI\_TASK\_\_OsOS\_\_OsTask\_Preempt(

#define ARTI\_TRACE\_\_NOSUSP\_\_AR\_CP\_OSARTI\_TASK\_\_OsOS\_\_OsTask\_Start(CoreId,

39 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

{arti\_os\_trace = (TaskId<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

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

<sup>64</sup> #define ARTI\_TRACE\_\_NOSUSP\_\_AR\_CP\_OSARTI\_TASK\_\_OsOS\_\_OsIsr2\_Stop(CoreId,

The actual implementation C-File in listing [7.2](#page-39-1) is therefore only instanciating the data trace variable. It is important to mention that the variable should be volatile to ensure that it is not going to be removed during compiler optimization since there is no consumer actually reading the variable. Additionally the compiler pragma locating the variable at the project dependend trace memory shall illustrate this step to be consid-

<span id="page-39-1"></span>**Listing 7.2: ARTI Macros Example OS Implementation for Hardware Trace Instrumenta-**

<sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

As mentioned above in Chapter [4,](#page-16-0) ARTI uses the VFB Tracing Hooks as an own trace client. Listing [7.3](#page-39-2) shows an example ARTI header file to be included or implemented by the Rte. It lists a subset of all necessary and available hooks to illustrate the instru-

The arti\_rte\_trace variable (line 16) layout encodes the IDs of the Runnable Entity as well as of the affected processing core. As depicted in line 18 – 28, the lower Byte can be used for the CoreId and the higher Bytes for the identification of the Runnable

**Listing 7.3: ARTI Macros Example Rte Header for Hardware Trace Instrumentation**

<sup>1</sup> /\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

<sup>6</sup> \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

40 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<sup>3</sup> \* AUTOSAR example implementation of ARTI Hooks for H/W trace.

<sup>8</sup> volatile unsigned int arti\_os\_trace \_\_at(TRACE\_MEMORY\_ADDRESS);

<sup>65</sup> {arti\_os\_trace = (Isr2Id<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | (

ARTI\_OSCAT2ISR\_STOP<<8) | CoreId ; }

Isr2Id) \

<sup>67</sup> #endif /\* \_\_ARTI\_H\_\_ \*/

ered for the project's linking phase.

<span id="page-39-0"></span>**7.1.2 RTE Instrumentation**

<sup>8</sup> #if !defined(\_\_ARTI\_H\_\_)

<sup>9</sup> #define \_\_ARTI\_H\_\_

<sup>11</sup> #include "Std\_Types.h

mentation concept.

66

**tion**

<sup>2</sup> \*

<sup>5</sup> \*

<span id="page-39-2"></span>Entity.

<sup>2</sup> \*

<sup>5</sup> \*

7

10

12

<sup>4</sup> \* arti.h

7

<sup>4</sup> \* arti.c

 #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter) \

eventParameter))

/\*\* arti\_rte\_trace endcoding:

 [0:7] : Core ID [8:31] : Runnable ID

 000000 00 ------ -- | |

|

\*\*/

| \ CoreId

) \

RunnableId) \

#endif /\* \_\_ARTI\_H\_\_ \*/

\ RunnableId

extern volatile uint32 arti\_rte\_trace = 0;

/\*\* ARTI RTE runnable transitions \*\*/

#define ARTI\_COMMON\_RUNNABLE\_RETURN\_ID (0x0 << 8)

/\*\* ARTI Rte Hooks example implementations \*\*/

{arti\_rte\_trace = (RunnableId<<8) | CoreId; }

 

**tion**

\*

\*

\* arti.c

ARTI\_TRACE ## \_ ## \_className ## \_ ## \_eventName((instanceParameter), (

#define ARTI\_TRACE\_AR\_CP\_RTE\_RUNNABLE\_RteRunnable\_Start(CtsPtr,RunnableId

The actual implementation C-File in Listing [7.4](#page-40-0) is only instanciating the data trace variable (line 8). The variable must be volatile to ensure that it is not going to be removed during compiler optimization since there is no consumer actually reading it. Additionally, the compiler pragma locating the variable at the project dependend trace memory

<span id="page-40-0"></span>**Listing 7.4: ARTI Macros Example RTE Implementation for Hardware Trace Instrumenta-**

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*

\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

41 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

#define ARTI\_TRACE\_AR\_CP\_RTE\_RUNNABLE\_RteRunnable\_Return(CtsPtr,

{arti\_rte\_trace = ARTI\_COMMON\_RUNNABLE\_RETURN\_ID | CoreId; }

shall illustrate this step to be considered for the project's linking phase.

\* AUTOSAR example implementation of ARTI Hooks for H/W trace.

volatile unsigned int arti\_rte\_trace \_\_at(TRACE\_MEMORY\_ADDRESS);

<span id="page-41-0"></span>**7.2 Example for User Provided CAT1 Interrupt**

that tracing tools can recognize the flow of CAT1 interrupts.

<span id="page-41-1"></span>**7.2.1 Instrumenting the CAT1 interrupt with ARTI Hooks**

<sup>1</sup> void Os\_Cat1\_Interrupt\_TimerIsr (void) \{

• the short name of the OS is "OsOs",

• the core that gets the timer interrupt is core 0, and

• the hardware interrupt level of the timer is 7.

<span id="page-41-2"></span>**7.2.2 EcuC representation of CAT1 ARTI Hooks**

the example code shown above could look like this: **<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**Arti**</SHORT-NAME>**

**<SHORT-NAME>**ArtiOs**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

EcucDefs/Arti/ArtiOs**</DEFINITION-REF>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<CONTAINERS>**

<sup>3</sup> incrementTimers();

In this example code:

<sup>4</sup> kickTimerRelatedCat2Isrs();

could be:

<sup>6</sup> }

Interrupts of category 1 can be modeled and implemented using the standard AUTOSAR tool chain. But it is also possible and explicitly allowed to implement them directly in the application, without modeling them in the system description or EcuC. E.g., timer interrupts are often handled this way. In this case, an ARTI consuming tool would not be able to detect the run times of this CAT1 interrupt. To still allow measuring these interrupts, ARTI allows to manually add the required hooks and EcuC items, so

To trace CAT1 interrupts, the entry and the exit of the interrupt routine should be instrumented with ARTI hooks of class *AR\_CP\_ARTI\_CAT1ISR*. An example implementation

**Listing 7.5: Example Implementation of ARTI Hooks for CAT1 Interrupt**

<sup>2</sup> ARTI\_TRACE(NOSUSP, AR\_CP\_ARTI\_CAT1ISR, OsOs, 0, OsCat1Isr\_Start, 7);

<sup>5</sup> ARTI\_TRACE(NOSUSP, AR\_CP\_ARTI\_CAT1ISR, OsOs, 0, OsCat1Isr\_Stop, 7);

Manually implemented ARTI Hooks of CAT1 Interrupts need to be modeled manually and added to the EcuC description. A model within the EcuC container according to

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti**</**

42 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<SHORT-NAME>**ArtiOsIsrClassCat1**</SHORT-NAME>**

**<SHORT-NAME>**ArtiOsIsrCat1Timer**</SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**CATEGORY\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

• the Isr function name ist "Os\_Cat1\_Interrupt\_TimerIsr", and

43 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

**<VALUE>**7**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

• the Isr category is "CATEGORY\_1"

**</CONTAINERS>**

In this example configuration:

• the Isr ID ist "7".

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiOs/ArtiOsIsrClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiOs/ArtiOsIsrInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Arti/ArtiOs/ArtiOsIsrInstance/ ArtiOsIsrInstanceCategory**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiOs/ArtiOsIsrInstance/ ArtiOsIsrInstanceFunction**</DEFINITION-REF>**

EcucDefs/Arti/ArtiOs/ArtiOsIsrInstance/ ArtiOsIsrInstanceId**</DEFINITION-REF>**

**<VALUE>**Os\_Cat1\_Interrupt\_TimerIsr**</VALUE>**

With ongoing development, ARTI shall provide more and more features for users to understand their AUTOSAR project's run-time behavior. Besides OS and RTE, ARTI is aiming to support in future OS protection Hooks and other fault recognition interfaces.

44 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

Apart from that, Adaptive Platform will also be addressed.

<span id="page-43-0"></span>**8 Outlook**

<span id="page-44-0"></span>**9 Document Information**

• No known limitations yet.

<span id="page-44-1"></span>**9.1 Related documentation**

[1] Specification of Operating System

AUTOSAR\_SWS\_OS

<span id="page-44-3"></span>**9.1.2 Related specification**

SWS OS] and [\[3,](#page-44-6) SWS RTE].

mARTI].

<span id="page-44-6"></span>[3] Specification of RTE Software AUTOSAR\_SWS\_RTE

> AUTOSAR Development Process AUTOSAR\_TR\_TimingAnalysis

<span id="page-44-4"></span><span id="page-44-2"></span>**9.1.1 Input documents & related standards and norms**

which is described in Appendix A of [\[4,](#page-44-7) TR TimingAnalysis].

<span id="page-44-7"></span>[4] Recommended Methods and Practices for Timing Analysis and Design within the

This document should explain the standard addressed in [\[2,](#page-44-5) SWS ClassicPlatfor-

ARTI focuses heavily on scheduling and run-time analysis and therefore affects [\[1,](#page-44-4)

An example implementation of ARTI can be found in the Timing Reference Platform,

45 of 45 Document ID 896: AUTOSAR\_EXP\_ClassicPlatformARTI

<span id="page-44-5"></span>[2] Specification of AUTOSAR Run-Time Interface AUTOSAR\_SWS\_ClassicPlatformARTI

**Known Limitations**