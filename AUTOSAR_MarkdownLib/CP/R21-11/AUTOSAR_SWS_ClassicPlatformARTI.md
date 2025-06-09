• Introduced SWS items into

• New ARTI API and Errors

• Added expression syntax

• Added and extended several configuration parameters • Corrected SWS item references • Changed Document Status from

one Arti container • Added ARTI for RTE

• Overall review and clarification • ARTI introduced as BSW Module

• Merged EcuC ArtiXxx containers into

• Changed document status from draft

• Corrected trace macros and ARTI

specification

"Arti"

to valid

class names

Final to published

• Initial release

1 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Document Title** Specification of AUTOSAR

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 R4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 923

Run-Time Interface

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-7-3) 8

[5 Dependencies to other modules](#page-7-5) 8

[6 Requirements Tracing](#page-8-0) 9

[7 Functional specification](#page-8-1) 9

[8 API specification](#page-16-3) 17

3 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[8.1 Imported types](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2 Type definitions](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3 Function definitions](#page-16-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3.1 Arti\\_Init](#page-16-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3.2 Arti\\_GetVersionInfo](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [8.4 Callback notifications](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.5 Scheduled functions](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.6 Expected interfaces](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.6.1 Mandatory interfaces](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . 19 [8.6.1.1 ARTI Tracing Macro](#page-18-3) . . . . . . . . . . . . . . . . . . 19 [8.6.2 Optional interfaces](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.6.2.1 ARTI Generic Stopwatch](#page-20-1) . . . . . . . . . . . . . . . . 21 [8.6.2.2 ARTI Generic Dataflow Stopwatch](#page-21-0) . . . . . . . . . . 22 [8.6.2.3 ARTI Generic Datapoint](#page-23-0) . . . . . . . . . . . . . . . . 24 [8.6.2.4 ARTI Category 1 Interrupts](#page-24-0) . . . . . . . . . . . . . . 25 [8.6.2.5 ARTI RTE VFB Trace Client](#page-26-0) . . . . . . . . . . . . . . 27

[7.1 ARTI Module Description](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.2 ARTI Hook Implementation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.3 ARTI OS Implementation](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4 ARTI RTE VFB Trace Client](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4.1 RTE VFB Trace Client Configuration](#page-11-0) . . . . . . . . . . . . . . 12 [7.5 Error Classification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.1 Development Errors](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.2 Runtime Errors](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.3 Transient Faults](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.4 Production Errors](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.5 Extended Production Errors](#page-16-2) . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

[8.6.3 Configurable interfaces](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.7 Service Interfaces](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[9 Sequence diagrams](#page-30-2) 31

[10 Configuration specification](#page-30-3) 31

[A Not applicable requirements](#page-67-1) 68

[B Example](#page-67-2) 68

[C Expression Syntax](#page-79-0) 80

4 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[B.1 ARTI Instrumentation](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [B.1.1 ARTI Tool Binding \(ARTI.h\)](#page-68-1) . . . . . . . . . . . . . . . . . . . 69 [B.1.2 ARTI OS Instrumentation](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [B.1.3 ARTI Arbitrary Instrumentation](#page-73-0) . . . . . . . . . . . . . . . . . 74 [B.2 ARXML Representation of Instrumentation](#page-74-0) . . . . . . . . . . . . . . . . 75

[10.1 How to read this chapter](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [10.2 ARTI Parameters](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [10.3 ARTI Generic Container](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [10.3.1 ArtiGenericComponentClass](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [10.3.2 ArtiGenericComponentInstance](#page-37-0) . . . . . . . . . . . . . . . . 38 [10.4 ARTI Hardware Container](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.5 ARTI Os Container](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.6 ARTI Rte Container](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.6.1 ArtiRteRunnableClass](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [10.6.2 ArtiRteRunnableInstance](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [10.6.3 ArtiRteSchedulableClass](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [10.6.4 ArtiRteSchedulableInstance](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [10.6.5 ArtiRteVfbTraceHooks](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51 [10.7 ARTI Values Container](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.7.1 ArtiConstant](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.7.2 ArtiExpression](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.7.3 ArtiHook](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.7.4 ArtiObjectClassParameter](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [10.7.5 ArtiObjectInstanceParameter](#page-59-0) . . . . . . . . . . . . . . . . . . 60 [10.7.6 ArtiParameterTypeMap](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [10.7.7 ArtiStates](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.8 Published Information](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68

<span id="page-4-0"></span>**1 Introduction and functional overview**

behavior as well as round-trip engineering.

operating system ("OS awareness"), is required.

• Support of distributes systems and multi-core

phases of the V-model.

threads etc.

• Support of TIMEX

RS\_FoundationDebugTraceProfile.

ARTI shall especially provide

This specification describes the functionality, API and the configuration for the AUTOSAR Run-Time Interface ("ARTI") for debugging and tracing AUTOSAR modules.

ARTI defines an interface between build tools and debugging/tracing tools. The debugging/tracing tools shall then forward tracing information to trace/timing analysis tools. The interface shall ease and speed up the debugging, tracing and verification of system

Debugging and tracing enables efficient development, integration, optimization and verification of ECU software. For analyzing several aspects - especially timing aspects - it becomes essential to link the debugging and tracing data to the scheduling of an ECU. Knowledge about tasks, interrupts and runnables, in other words: awareness of the

A good interaction of the tool chain provides complete round-trip engineering from model down to hardware and back - covering several software levels and several

• Support of "OS Awareness", for example examination of OS specific tasks,

• Support of other AUTOSAR modules (e.g. RTE in CP or ARA in AP)

• Support of instrumentation-based tracing and measurement solutions

The data flow of the tools and the interfaces of ARTI are depicted in figure [1.1.](#page-4-1)

<span id="page-4-1"></span>**Figure 1.1: ARTI data flow**

For some important definitions please read also chapter 1 of

5 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

To implement the features, ARTI uses a similar approach that the former OSEK-ORTI had, but extends this to current requirements. The tools that generate AUTOSAR modules (e.g. OS, RTE, etc.) have to extend the ECU configuration with internal information about this module and emit the extended configuration as a separate file ("ARTI file"). The information therein shall allow to debug and trace the behavior of this module. Additional tools will collect all ARTI files of an ECU and allow selecting specific items to trace and create tracing hook files for a specific trace channel (e.g. internal buffer, hardware trace buffers, etc.). The build environment creates the final application, which then can be used in the ECU. Debugging and tracing tools can read in the ARTI files and are "AUTOSAR aware", giving additional debugging and tracing features to the developer. These tools can export a trace file, which in turn can be used in trace analysis

tools for extended timing analysis, time measurements and optimization runs.

for tool communication are post-build and not subject to this specification.

Using the standardized work flow allows interchanging the tools as necessary, and use the tool that fits best for each solution without the need of adapting the work flow.

The work flow of the ARTI file generation and usage is depicted in figure [1.2.](#page-5-0) ARTI shall only define interfaces within the build process of an AUTOSAR application (i.e. the export of the generators, and the hooks within the AUTOSAR modules). The interfaces

<span id="page-5-0"></span>**Figure 1.2: ARTI work flow**

6 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

2.2) that defines how debuggers can access OSEK OS internal

• inspecting the contents of the system in a frozen state • single stepping, setting breakpoints, starting and stopping

• either as a pure software solution, or with hardware assis-

• may include processor instruction trace, OS scheduling

• by instrumentation, e.g. via Pre-/PostTaskHooks or other

• by dedicated hardware support, e.g. hardware perfor-

• including time-stamping for further timing analysis

• of functions, tasks, runnables, modules etc.

• possibly with worst case analysis

or Timing Measurement

7 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

• possibly with minimum/maximum/average statistics

• possibly calculated out of trace data, repeated snapshots

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-7-6) AUTOSAR glossary].

**Abbreviation / Acronym: Description:**

**Terms: Description:**

The glossary below includes acronyms and abbreviations relevant to the ARTI module

ORTI "OSEK Run Time Interface", an OSEK specification (in its version

Debugging "Debugging" refers to halting a system, either as a whole or in parts, for the purpose of

Tracing "Tracing" refers to collecting run-time information over a certain

Timing Measurement "Timing Measurement" refers to capturing of timing information

hooks or callouts or

• does not stop execution

mance counters

Profiling "Profiling" refers to the process of gaining timing parameters/tim-

ing statistics

in C or Assembly code

trace, and/or pure data trace

information.

period of time

tance

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_OS

<span id="page-7-2"></span>**3.2 Related specification**

<span id="page-7-7"></span>[2] Specification of Operating System

<span id="page-7-3"></span>**4 Constraints and assumptions**

<span id="page-7-6"></span>[1] Glossary

Not applicable yet.

<span id="page-7-4"></span>**4.1 Limitations**

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

The ARTI concept expects to get an own ARTI module description from each module to be debugged, traced or profiled, e.g. OS and RTE. This allows mixing modules with ARTI support with those without ARTI support. However, as ARTI contains internal

ARTI is supposed to work with debug information created by the compilers. This means each module that supports ARTI needs to be compiled with debug information, and the

ARTI introduces new hooks. In order to use them, they shall be incorporated into the module's C code. Either they are put therein statically, or they are put therein

Tracing internal events is very time critical. ARTI focuses on the solutions with the least impact on timing (in some cases with no timing overhead at all), but this depends on the hardware capabilities of the ECU and the tools. ARTI provides examples that describe the possibilities for tracing, depending on the available hardware and software

ARTI depends on OS and RTE module, which refine the ARTI description and hooks

8 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

information, the implementers of the modules have to provide the ARTI file.

ARTI file has to use the symbol names created by the compiler.

<span id="page-7-5"></span>**5 Dependencies to other modules**

dynamically by a generator as configured.

capabilities (see Appendix B).

for their purposes.

[\[SWS\\_Arti\\_00001\]](#page-20-2) [\[SWS\\_Arti\\_00002\]](#page-21-1)

[\[SWS\\_Arti\\_00003\]](#page-21-2) [\[SWS\\_Arti\\_00004\]](#page-22-0)

[\[SWS\\_Arti\\_00005\]](#page-23-1) [\[SWS\\_Arti\\_00006\]](#page-23-2)

[\[SWS\\_Arti\\_00007\]](#page-24-1) [\[SWS\\_Arti\\_00008\]](#page-26-1)

The following table references the requirements specified in RS\_ClassicPlatformDebugTraceProfile and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that

The "ARTI Module Description" is intended to be emitted as an ARXML file. Additional files, such as the "project ARTI file" or "ARTI trace file" may be stored in another file

ARTI is not a traditional software module that creates code and changes the system behavior. Instead ARTI is explicitly designed to *not* affect the overall system behavior. Especially the generation and export of the ARTI module description is intended to not influence the module that generates the ARTI export; ARTI should export information that is already internally available. The exported information will then be post-processed and used by further debugging and tracing tools. However, it might be necessary to introduce some special variables or functions to be able to generate requested information. While this causes some slight impact to the code, it is again the intention not to change the overall behavior of the module using ARTI. The same applies to the hooks: while the hooks itself may have some slight impact on the code base and while the hook implementation (done by the tools consuming ARTI) may have some impact on the timing and on the program flow, it is the intention of ARTI to change the module behavior as little as possible – ideally not at all. Depending on the hook implementation, the behavior may differ. It is the responsibility of the tool vendor to

9 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

format, whereas this format is beyond AUTOSAR and defined elsewhere.

<span id="page-8-0"></span>**6 Requirements Tracing**

this requirement is not fulfilled by this document.

<span id="page-8-2"></span>**[RS\_Arti\_00035]** AUTOSAR shall support tracing

<span id="page-8-3"></span>**[RS\_Arti\_00036]** AUTOSAR shall support tracing

<span id="page-8-4"></span>**[RS\_Arti\_00037]** AUTOSAR shall support tracing

<span id="page-8-5"></span>**[RS\_Arti\_00038]** AUTOSAR shall support tracing

<span id="page-8-1"></span>**7 Functional specification**

ARTI consists of these functional elements:

minimize the impact to the behavior of the system.

• ARTI module description

• ARTI hook implementations

**Requirement Description Satisfied by**

start and a stop event

of arbitrary values

of category 1 interrupts.

of arbitrary intervals between a

of arbitrary intervals between a start and several stop events

ARTI shall be defined in a way that it is applicable on the road. If ARTI hooks are implemented, this obviously comes with high safety requirements regarding the implementation of the hooks since e.g. some of the ARTI hooks will be executed in the

If the implementation of the hooks cannot guarantee safe execution, the ECU must not be used "on the road". "On the road" here refers to situations where the operation or

An "ARTI Module Description" is an ARXML file that contains detailed information

A Constant defines a constant value that is specific to this application or environment. E.g. the number of CPUs used in an ECU could be defined as a constant. Constants are used by a debugger to know about the configuration, or to display

Constants are referred to by an object information (see "Object Information" be-

An Expression defines how a specific value can be accessed on the target by a debugger to display the current state of the application. Expressions are like C expressions but limited so that they can be evaluated statically. Hence, Expressions allow only accesses to global variables, and only unary, binary and trinary oparators are allowed. Especially accesses to local variables and calls to functions are not allowed. See Appendix [C](#page-79-0) for a full syntax specification of

Expressions are referred to by an object information (see "Object Information"

An Expression is represented by the container ArtiExpression (see chap-

Hook definitions contain information about which hooks are present in the module and how they look like. These hook definitions are used to create the hook

A Hook definition is represented by the container ArtiHook (see chapter [10.7.3\)](#page-54-0).

Objects within a module (e.g. an "OsTask") get an own representation in the ARTI module description. The object information contains references to the original object as well as references to the expressions and hooks used for this object.

10 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

below) and are used to define the evaluation of parameter values therein.

implementation and to trace the information defined by the hook.

A Constant is represented by the container ArtiConstant (see chapter [10.7.1\)](#page-52-0).

context of the OS. Special care has to be taken in a multi-core context.

about a specific module (e.g. OS, RTE, etc.). In particular, this is:

low). and are only meaningful in the context of an object.

malfunction might cause danger to persons or property.

<span id="page-9-0"></span>**7.1 ARTI Module Description**

the value in a convenient way.

• Constants

• Expressions

Expressions.

ter [10.7.2\)](#page-53-0).

• Hook definitions

• Object information

All objects of a specific kind are collected in a container. The detailed layout of

ARTI is able to define objects that should show up in a debugger or when tracing, even if those are not standard AUTOSAR objects (e.g. user defined, or additional

The ARTI hook implementations are generated by a tool that consumes the ARTI de-

This file contains all macros that are used in the modules supporting ARTI to instrument certain events. It may also contain the implementation of the macro,

This file contains the actual implementation of each macro, if it is not empty or

All events that are not active will be mapped to an empty macro definition. All events that are active will be expanded to the implementation of the instrumentation. The actual implementation depends on the hardware and software capabilities of the tracing tool. Thus, it depends on the used tracing tool, how the macros are implemented.

ARTI support for OS is specified in [\[2,](#page-7-7) SWS OS, chapter 7.16 "ARTI Debug Information"] and [\[2,](#page-7-7) SWS OS, chapter 7.17 "ARTI Hook Macros"]. It is related to the applica-

The ARTI RTE VFB trace client is designed to adapt the VFB tracing mechanism to the ARTI trace. The VFB tracing mechanism provides hooks including parameters for tracing while ARTI trace focuses on minimal intrusive trace using the ARTI\_TRACE

The ARTI basic software module implements a trace client of the VFB tracing (see

It configures the RTE to generate the hooks for the trace client. These hooks will be mapped to the ARTI\_TRACE macro with dedicated ARTI trace classes and events.

11 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

tion note described in [\[2,](#page-7-7) SWS OS, chapter 12.8 , "Debug support"].

AUTOSAR\_SWS\_RTE chapter 5.11, "VFB Tracing Reference").

an object within a specific module is defined in the according SWS.

OS features like semaphores). See chapter [10.3.](#page-32-0)

scription files. They are mainly represented by two files:

or may refer to an implementation in ARTI.c.

not implemented in the ARTI.h file.

<span id="page-10-1"></span>**7.3 ARTI OS Implementation**

<span id="page-10-2"></span>**7.4 ARTI RTE VFB Trace Client**

• Generic components

• ARTI.h

• ARTI.c

macro.

<span id="page-10-0"></span>**7.2 ARTI Hook Implementation**

This mapping is defined in [8.6.2.5.](#page-26-0) ARTI supports only a subset of the RTE VFB trace

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Start

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Return

The RTE VFB trace client configuration is done in several steps where RTE generator and ARTI module are interacting. Configuration parameters are exchanged in the

1. RTE configuration provides /AUTOSAR/EcucDefs/Rte/RteSwComponentIn-

2. ARTI creates an own VFB trace client called "Arti" and provides the configuration for the trace client using its own /AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient. Within this container all the /AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient/RteVfbTraceFunction (see AUTOSAR\_SWS\_RTE RteVfbTraceFunction) are listed for which the ARTI module requests the hooks to be generated. Here ARTI fills out the value and thus generates a 'wishlist' of tracing

• to enable trace of all schedulable entity hooks: Rte\_Arti\_SchM

• to enable trace of all runnable hooks of a certain component: Rte\_Arti\_Runnable\_MyComponentType where MyComponentType is taken

• to enable trace of a runnable hooks of a certain runnable within a certain component: Rte\_Arti\_Runnable\_MyComponentType\_MyRunnable where MyRunnable is taken from /AUTOSAR/SoftwareTypes/Component-

Within the RteVfbTraceClient container, add an RteVfbTraceHooksRef with an URI pointing to the [ArtiRteVfbTraceHooks](#page-50-2) container of the ARTI trace client.

3. Based on this configuration the RTE generator creates the source files containing the trace hooks. The generated hooks are BSW-MODULE-ENTRY where the

4. ARTI generator creates the final trace client based on the BSW-MODULE-

12 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

Types/<ApplicationSwComponentType>/<SwcInternalBehavior>/<RunnableEntity>

• to enable trace of all runnable hooks: Rte\_Arti\_Runnable

from /AUTOSAR/EcucDefs/Rte/RteSwComponentType

client hooks. So ARTI only supports

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return

<span id="page-11-0"></span>**7.4.1 RTE VFB Trace Client Configuration**

stance after RTE configuration

a certain hook function. Examples are

FUNCTION-PROTOTYPE-EMITTER is "Arti".

ENTRY's for the ARTI trace client. It

EcuC.

• generates the header file for the mapping of the VFB trace hooks to ARTI\_TRACE macro. All unused generated hooks are mappend to (void). As part of the mapping, the ARTI module needs to provide a Runnable to

**–** extends the BswInternalBehavior of the RTE with each arti hook as func-

**–** extends the BSW-MODULE-ENTRY of each hook with the correct SW-

**–** add the REQUIRED-ARTIFACTS that implement the hooks to the BSW-

**–** specify the RESOURCE-CONSUMPTION by adding ARTI MEMORY-SECTION that holds the EXECUTABLE-ENTITY-REFS of all hooks and

**<ECUC-CONTAINER-VALUE UUID=**"cd307f8d-8496-421b-a9e8-571463b08250

**<ECUC-CONTAINER-VALUE UUID=**"6de0bb4e-c1ff-4c6c-ae19-3a0f536e7e9e

/AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>** /AUTOSAR/EcucDefs/Rte/RteGeneration/ RteVfbTraceClient/RteVfbTraceFunction

**<VALUE>**Rte\_Arti\_Runnable\_ConsumerComponent**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

13 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/Rte/RteSwComponentInstance

SERVICE-IMPL-POLICY (MACRO, INLINE or STANDARD).

add the SECTION-NAME-PREFIX for the required artifacts.

1. RTE provides /AUTOSAR/EcucDefs/Rte/RteSwComponentInstance

**<SHORT-NAME>**ConsumerComponent**</SHORT-NAME>**

RunnableId mapping (see [8.6.2.5,](#page-26-0) idOf(<reName>)).

IMPLEMENTATION.

**</DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE>**

**</DEFINITION-REF> <PARAMETER-VALUES>**

...

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**Arti**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

5. Compile RTE

...

...

"**>**

...

"**>**

2. ARTI creates VFB trace client

**Example 7.1**

• updates the the RTE's BSWMD with the missing information:

tion marked with SW-ADDR-METHOD-REF CODE.

...

...

...

**<BSW-MODULE-ENTRY> <SHORT-NAME>**

**>**

**>**

...

**</BSW-MODULE-ENTRY>**

**<BSW-CALLED-ENTITY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-CALLED-ENTITY> <BSW-CALLED-ENTITY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-CALLED-ENTITY>**

• extends the BSW-MODULE-ENTRY

**<BSW-MODULE-ENTRY>**

...

...

**</SW-ADDR-METHOD-REF>**

**</IMPLEMENTED-ENTRY-REF>**

**</IMPLEMENTED-ENTRY-REF>**

**</BSW-MODULE-ENTRY> <BSW-MODULE-ENTRY> <SHORT-NAME>**

**</SHORT-NAME>**

**</SHORT-NAME>**

3. Based on this configuration the RTE generator creates the source

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

4. ARTI generator updates the RTE's BSWMD with the missing information

• extends the BswInternalBehavior of the RTE with each arti hook

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER**

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL>**

**<IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY"

14 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**BASE=**"Rte\_BSWMD\_BswModuleEntrys"**>**

**BASE=**"Rte\_BSWMD\_BswModuleEntrys"**>**

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>** /AUTOSAR\_MemMap/SwAddrMethods/CODE

**<IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY"

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-**

**<SW-SERVICE-IMPL-POLICY>**INLINE**</SW-SERVICE-IMPL-POLICY>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-**

**<SW-SERVICE-IMPL-POLICY>**INLINE**</SW-SERVICE-IMPL-POLICY>**

**<SHORT-NAME>**Rte\_Hook\_Arti.h**</SHORT-NAME>**

**<CATEGORY>**SWHDR**</CATEGORY>**

**<USAGE>**COMPILE**</USAGE>**

**<SHORT-NAME>**RTE\_Arti\_CODE**</SHORT-NAME>**

Rte/RteInternalBehavior/

**<SHORT-LABEL>**Rte\_Hook\_Arti.h**</SHORT-LABEL>**

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"Rte\_BSWMD\_BswModuleDescriptions"**>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<CATEGORY>**MEMMAP**</CATEGORY>**

**<ARTIFACT-DESCRIPTOR>**

**</ARTIFACT-DESCRIPTOR>**

**</DEPENDENCY-ON-ARTIFACT>**

**<EXECUTABLE-ENTITY-REFS>**

15 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-MODULE-ENTRY> <BSW-MODULE-ENTRY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-MODULE-ENTRY>**

**<BSW-IMPLEMENTATION>**

**<REQUIRED-ARTIFACTS>**

**<USAGES>**

**</USAGES>**

**</REQUIRED-ARTIFACTS>**

**</BSW-IMPLEMENTATION>**

• specify the RESOURCE-CONSUMPTION

**<RESOURCE-CONSUMPTION>**

**<MEMORY-SECTION>**

• add the REQUIRED-ARTIFACTS

...

...

...

...

...

...

...

...

**EMITTER>**

**EMITTER>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<DEPENDENCY-ON-ARTIFACT>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"Rte\_BSWMD\_BswModuleDescriptions"**>**

**BASE=**"Rte\_BSWMD\_BswImplementations"**>**

**</EXECUTABLE-ENTITY-REF>**

**</EXECUTABLE-ENTITY-REF>**

**</EXECUTABLE-ENTITY-REFS>**

**</PREFIX-REF>**

**</MEMORY-SECTION>**

**</RESOURCE-CONSUMPTION>**

...

...

<span id="page-15-0"></span>**7.5 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-15-1"></span>**7.5.1 Development Errors**

<span id="page-15-2"></span>**7.5.2 Runtime Errors**

**[SWS\_Arti\_91002]** d

c*()*

BSW modules.

**</SW-ADDRMETHOD-REF> <SYMBOL>**CODE**</SYMBOL>**

Rte/RteInternalBehavior/

**<PREFIX-REF DEST=**"SECTION-NAME-PREFIX"

**<SW-ADDRMETHOD-REF DEST=**"SW-ADDR-METHOD"**>** /AUTOSAR\_MemMap/SwAddrMethods/CODE

Rte/ResConsumption/RTE\_Arti

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* Initialization of ARTI module failed ARTI\_E\_INITIALIZATION 0x01 API parameter checking: invalid pointer ARTI\_E\_PARAM\_POINTER 0x02

16 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-16-0"></span>**7.5.3 Transient Faults**

There are no transient faults.

<span id="page-16-1"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-16-3"></span>**8 API specification**

<span id="page-16-4"></span>**8.1 Imported types**

<span id="page-16-5"></span>**8.2 Type definitions**

ARTI does not add any type definitions.

<span id="page-16-6"></span>**8.3 Function definitions**

<span id="page-16-7"></span>**8.3.1 Arti\_Init**

**[SWS\_Arti\_91004]** d

*Service Name* Arti\_Init

*Service ID [hex]* 0x00

*Sync/Async* Synchronous

*Syntax* void Arti\_Init **(**

void **)**

<span id="page-16-2"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

BSW\_00447]) for modules with service interfaces.

This section lists all imported types used by the API. Even if ARTI does not require new types, some RTE or Component types can be used within the configuration of the hook functions. Therefore ARTI also has the standardized include structure (see [SRS\_-

5

17 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

4

The implementation of Arti\_Init shall be provided by the tool vendor, that implements

**[SWS\_Arti\_00009]** dIf the initialization fails, the function Arti\_Init shall raise the

Std\_VersionInfoType**\*** VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module

The implementation of Arti\_GetVersionInfo shall be provided by the tool vendor,

**[SWS\_Arti\_00010]** dIf the parameter VersionInfoPtr is a null pointer, the function

18 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

Arti\_GetVersionInfo shall raise the error ARTI\_E\_PARAM\_POINTER.c*()*

*Reentrancy* Non Reentrant

error ARTI\_E\_INITIALIZATION.c*()*

*Service Name* Arti\_GetVersionInfo

*Syntax* void Arti\_GetVersionInfo **(**

*Description* Returns the version information of this module.

**)**

<span id="page-17-0"></span>**8.3.2 Arti\_GetVersionInfo**

**[SWS\_Arti\_91005]** d

*Service ID [hex]* 0x01

*Return value* None

*Available via* Arti.h

that implements ARTI hooks.

<span id="page-17-1"></span>**8.4 Callback notifications**

ARTI does not provide any callback notifications.

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Description* Service to initialize the ARTI module

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Arti.h

c*()*

ARTI hooks.

<span id="page-18-0"></span>**8.5 Scheduled functions**

<span id="page-18-1"></span>**8.6 Expected interfaces**

<span id="page-18-2"></span>**8.6.1 Mandatory interfaces**

<span id="page-18-3"></span>**8.6.1.1 ARTI Tracing Macro**

ings are described in the following.

disabled

ARTI does not have any functions directly called by Basic Software Scheduler.

There is only one ARTI macro with a set of parameters which define the semantic of the macro. This macro is used by all modules with ARTI trace capabilities, therefore

Some of the parameters come as tokens (literal text) rather than as symbolic identifiers. This allows a macro definition to concatenate these parameters to more specific and efficient macros. Passing and evaluating all parameters as symbolic identifiers at run-

In this chapter all interfaces required from other modules are listed.

ARTI based instrumentation can easily be disabled on a global level.

time would be very costly especially by means of run-time consumption.

<sup>3</sup> ARTI\_TRACE ## \_ ## \_className ## \_ ## \_instanceName \ <sup>4</sup> ## \_ ## \_eventName ## \_ ## \_contextName \ <sup>5</sup> ( (instanceParameter), (eventParameter) )

**\_contextName** Token, literal text, name of the context. One of the following:

Disabling Interrupts can influence the runtime behavior.

<sup>1</sup> #define ARTI\_TRACE( \_contextName, \_className, \_instanceName, \

<sup>2</sup> instanceParameter, \_eventName, eventParameter) \

Such an implementation will generate one hook for all the possible combinations of \_contextName, \_className, \_instanceName and \_eventName and pass parameters instanceParameter and eventParameter at run-time only. The parameters' mean-

**NOSUSP** indicating that the hook gets called in a context where interrupts are

**SPRVSR** indicating that the called hook may disable interrupts during this call. The OS functions must not be used for disabling interrupts. Disabling Interrupts

**USER** indicating the called hook cannot disable interrupts by itself. If it is necessary to disable interrupts, the appropriate OS functions have to be used.

19 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

Here is a possible implementation of the generic ARTI\_TRACE macro:

ARTI\_TRACE(\_contextName, \_className, \_instanceName,

instanceParameter, \_eventName, eventParameter)

can influence the runtime behavior.

**\_className** Token, literal text, name of the class of macros. Classes can be one of

**instanceParameter** Index [uint32] 0..4294967295 of the instance of a particular

**\_eventName** Token, literal text, name of the event as defined for a particular class (e.g.

**eventParameter** A [uint32] 0..4294967295 value as an argument to an event (e.g.

All modules which shall support ARTI tracing shall add calls to this macro with the

These parameters are meant to be subject of *token concatenation* by the C preprocessor or the trace tool provider (provider of *ARTI.h*) chooses to map these tokens to

Examples for \_className AR\_CP\_OS\_TASK where \_instanceParameter specifies

**1 OS on 2 cores** the OS short name is *OsA*, the OS manages three physical CPU

**2 OSs on 1 physical core** the OS short names are *OsA* and *OsB*, both run on the

20 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0 \*/

The parameters that are marked as *token, literal text* can't be:

symbols within *ARTI.h* depending on the trace tool.

Core ID and \_eventParameter specifies Task ID:

same physical CPU core (e.g. Hypervisor)

**\_instanceName** Name of an instance

tive per \_instanceName.

OsTask\_Start).

module specific parameters.

Task Index).

• C macros

• variables

• constants

Examples:

cores.

• enumerations

the predefined classes (e.g. AR\_CP\_OS\_TASK) or user defined. The predefined classes are specified in the SWS of the according BSW module (e.g. SWS\_OS).

\_className and \_instanceName, the index should start with 0 and be consecu-

**2 OSs on 4 cores** the OS short names are *OsA* and *OsB* each OS manages two

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 1, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 1 \*/

*OsB* each OS manages two virtual CPU cores (e.g. Hypervisor manages the

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 1, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(SPRVSR, AMODULE, AModule1, 0, Thing\_Start, 123);

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-20-2"></span>**[SWS\_Arti\_00001] Define USER\_STOPWATCH** dARTI shall define a trace class for tracing of arbitrary intervals between a start and a stop event called USER\_STOPWATCH.c

A stopwatch can be used to time between two user defined points in an application. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_STOPWATCH anywhere in the code. An arbitrary number of stopwatches are sup-

21 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**AMODULE, a user defined class** with a single instance called AModule1.

**2 OSs, 2 virtual cores each and 3 physical cores** the OS short names are *OsA* and

physical CPU cores.

three physical CPU cores).

<span id="page-20-0"></span>**8.6.2 Optional interfaces**

<span id="page-20-1"></span>**8.6.2.1 ARTI Generic Stopwatch**

of the module.

*[\(RS\\_Arti\\_00035\)](#page-8-2)*

ported by using different instance names (\_instanceName). Please note that the trace

The trace tool shall at least consider the time between the first Start event and the first Stop event in a given sequence and doesn't need to consider nested Start and

Only events in **bold** are considered, time is calculated between *1 and 3* and *5 and 6*.

<span id="page-21-1"></span>**[SWS\_Arti\_00002] Macro USER\_STOPWATCH** dARTI macros of the class

USER\_STOPWATCH shall compile the following template:c*[\(RS\\_Arti\\_00035\)](#page-8-2)*

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro"

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

<sup>1</sup> ARTI\_TRACE(USER, USER\_STOPWATCH, myStopwatch, 0, Start, 0); <sup>2</sup> ARTI\_TRACE(USER, USER\_STOPWATCH, myStopwatch, 0, Stop, 0);

<span id="page-21-2"></span>**[SWS\_Arti\_00003] Define USER\_DATAFLOW\_STOPWATCH** dARTI shall define a trace class for tracing of arbitrary intervals between a start and several stop events,

22 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

\_instanceName Token, literal text value that identifies the instance of the

\_eventName Token, literal text value that identifies the event of the timer, one

stopwatch

of Start or Stop

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter);

\_className Token, literal text USER\_STOPWATCH

*Parameter Type Description*

<span id="page-21-0"></span>**8.6.2.2 ARTI Generic Dataflow Stopwatch**

tool provider might put limits on the number of active stopwatches.

Stop events. E.g.

2. Start (ignored, already started)

4. Stop (ignored, no matching START)

1. **Start**

3. **Stop**

5. **Start**

6. **Stop**

**Example 8.1**

with the aim to provide insides to a dataflow, called USER\_DATAFLOW\_STOPWATCH.c

A dataflow stopwatch can be used to time between *write* and *read* accesses to a given variable. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_DATAFLOW\_STOPWATCH anywhere in the code. An arbitrary number of dataflow stopwatches are supported by using different instance names (\_instanceName). Please note that the trace tool provider might put limits on the number of active dataflow

The trace tool shall at least consider the time between the last Write event, the first Read and the last Read event in a given sequence and doesn't need to consider nested

Only events in **bold** are considered, time is calculated between *2 and 3* and *4 and 5/7*. The time between 4 and the 5 yields the **min** data age time, likewise the time between

<span id="page-22-0"></span>**[SWS\_Arti\_00004] Macro USER\_DATAFLOW\_STOPWATCH** dARTI macros of the class USER\_DATAFLOW\_STOPWATCH shall compile the following template:c*[\(RS\\_Arti\\_-](#page-8-3)*

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParame-

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro" \_className Token, literal text USER\_DATAFLOW\_STOPWATCH

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

\_instanceName Token, literal text value that identifies the instance of the

\_eventName Token, literal text value that identifies the event of the timer, one

23 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

dataflow stopwatch

of Write or Read

*[\(RS\\_Arti\\_00036\)](#page-8-3)*

stopwatches.

2. **Write**

3. **Read**

4. **Write**

*[00036\)](#page-8-3)*

**Example 8.2**

5. **Read** (min)

7. **Read** (max)

Write and Read events. E.g.

1. Write (ignored as it gets overwritten in 2)

6. Read (ignored, if only consider min and max)

ter, \_eventName, eventParameter);

4 and 7 yields the **max** data age time for the second sequence.

*Parameter Type Description*

<sup>1</sup> ARTI\_TRACE(USER, USER\_DATAFLOW\_STOPWATCH, myDataflowStopwatch, 0, Write

<sup>5</sup> ARTI\_TRACE(USER, USER\_DATAFLOW\_STOPWATCH, myDataFlowStopwatch, 0, Read,

<span id="page-23-1"></span>**[SWS\_Arti\_00005] Define USER\_DATAPOINT** dARTI shall define a trace class for

A *datapoint* provides the possibility to record different values at user defined locations in the code. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_DATAPOINT anywhere in the code. An arbitrary number of data points are supported by using different instance names (\_instanceName). Please note that the trace tool provider might put limits on the number of active data points. There are predefined event names (\_eventName) for different data types as defined by AUTOSAR (see AUTOSAR\_SWS\_PlatformTypes, e.g. UINT32) this information might be used by the

<span id="page-23-2"></span>**[SWS\_Arti\_00006] Macro USER\_DATAPOINT** dARTI macros of the class

24 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

USER\_DATAPOINT shall compile the following template:c*[\(RS\\_Arti\\_00037\)](#page-8-4)*

tracing of arbitrary values, called USER\_DATAPOINT.c*[\(RS\\_Arti\\_00037\)](#page-8-4)*

, 0); <sup>2</sup> myVariable = 1;

0);

<sup>4</sup> uint32 temp = myVariable;

<span id="page-23-0"></span>**8.6.2.3 ARTI Generic Datapoint**

trace tool for optimized storage and visualization.

<sup>3</sup> ...

The type is a hint for the tool vendor how to interpret the eventParameter, which is always 32bit wide. Shall be one of the following:

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParame-

\_instanceName Token, literal text value that identifies the instance of the data

\_eventName Token, literal text Value that identifies the type of the datapoint.

point

• BOOLEAN

• UINT8

• UINT16

• UINT32

• SINT8

• SINT16

• SINT32

• FLOAT32

eventParameter uint32 Value that shall be recorded by the event (up to

<sup>1</sup> ARTI\_TRACE(USER, USER\_DATAPOINT, myDatapoint0, 0, UINT32, 2ul); <sup>2</sup> ARTI\_TRACE(USER, USER\_DATAPOINT, myDatapoint1, 0, SINT8, s8\_Data);

<span id="page-24-1"></span>**[SWS\_Arti\_00007] Define AR\_CP\_ARTI\_CAT1ISR** dARTI shall define a trace class for tracing of category 1 interrupts, called AR\_CP\_ARTI\_CAT1ISR.c*[\(RS\\_Arti\\_00038\)](#page-8-5)*

ARTI needs to trace all states of category 1 interrupts and all its state transitions. For some timing parameters (e.g. the interrupt pending time), the simple interrupt start/stop is not enough. Tools evaluating the timings need to reconstruct a more complex state diagram by calculating the transitions from history. To be compatible to

25 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

32-bits)

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro"

instanceParameter uint32 Not used, should be set to 0

ter, \_eventName, eventParameter);

**Example 8.3**

<span id="page-24-0"></span>**8.6.2.4 ARTI Category 1 Interrupts**

*Parameter Type Description*

\_className Token, literal text USER\_DATAPOINT

standard software, AR\_CP\_ARTI\_CAT1ISR refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated (limited trace buffers). This state diagram is then handled with the class AR\_CP\_ARTIEXT\_CAT1ISR. If possible, the second state machine is to be preferred.

The class AR\_CP\_ARTI\_CAT1ISR contains events allowing the tracing of catecory

**Figure 8.1: ARTI CAT1ISR state machine**

The class AR\_CP\_ARTIEXT\_CAT1ISR contains events allowing the tracing of cate-

**Figure 8.2: ARTI EXT CAT1ISR state machine**

26 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

The following state diagram shows the state machine as used by ARTI:

The following state diagram shows the states and transitions:

Transitions used by ARTI for class AR\_CP\_ARTI\_CAT1ISR:

Start Inactive -> Running OsCat1Isr\_Start Stop Running -> Inactive OsCat1Isr\_Stop

cory 1 interrupts with an enhanced state model.

States used by ARTI for class AR\_CP\_ARTIEXT\_CAT1ISR:

*Name Transition Event Name*

**AR\_CP\_ARTIEXT\_CAT1ISR** :

**AR\_CP\_ARTI\_CAT1ISR** :

1 interrupts.

*ARTI OS* Inactive Inactive Activated Inactive Running Running Preempted Running

plate:c*[\(RS\\_Arti\\_00038\)](#page-8-5)*

Cat1Isr is scheduled on.

<span id="page-26-0"></span>**8.6.2.5 ARTI RTE VFB Trace Client**

will be generated by the ARTI module.

Transitions used by ARTI for class AR\_CP\_ARTIEXT\_CAT1ISR:

Start Activated -> Running OsCat1Isr\_Start Preempt Running -> Preempted OsCat1Isr\_Preempt Resume Preempted -> Running OsCat1Isr\_Resume Stop Running -> Inactive OsCat1Isr\_Stop

Index>, <Event Name>, <Cat1Isr Index>)

Index>, <Event Name>, <Cat1Isr Index>)

The <Event Name> should follow the transition table above.

**Runnable Entity Trace Events:** AR\_CP\_RTE\_RUNNABLE

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return

**BSW Schedulable Entities Trace Events:** AR\_CP\_SCHM\_SCHEDULABLE

The <Cat1Isr Index> shall be a numeric identifier of the Cat1Isr.

Cat1Isr\_Activate

<span id="page-26-1"></span>**[SWS\_Arti\_00008] Macro AR\_CP\_ARTI\_CAT1ISR** dARTI macros of the classes AR\_CP\_ARTI\_CAT1ISR and AR\_CP\_ARTIEXT\_CAT1ISR shall compile the following tem-

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_ARTI\_CAT1ISR, <OS Short Name>, <Core

<sup>2</sup> ARTI\_TRACE(\_contextName, AR\_CP\_ARTIEXT\_CAT1ISR, <OS Short Name>, <Core

The <Core Index> for any event shall represent the core index where the corresponding

The RTE Trace events are mapped to the following ARTI\_TRACE classes. This mapping

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Start

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Return

27 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

*Name Transition Event Name*

Activate Inactive -> Activated Os-

**8.6.2.5.1 Trace Class – AR\_CP\_RTE\_RUNNABLE**

<sup>2</sup> [const\_Rte\_CDS\_<cts>\_ptr]) \\

<sup>2</sup> [const\_Rte\_CDS\_<cts>\_ptr]) \\

<sup>4</sup> AR\_CP\_RTE\_RUNNABLE, \\ <sup>5</sup> shortNameOf(<cts>), \\

<sup>3</sup> ARTI\_TRACE( NOSUSP, \\

type the mapping is created.

element in question.

by the hook descriptions.

<sup>4</sup> AR\_CP\_RTE\_RUNNABLE, \\ <sup>5</sup> shortNameOf(<cts>), \\

<sup>3</sup> ARTI\_TRACE( NOSUSP, \\

<sup>1</sup> #define Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start( \\

<sup>6</sup> [const\_Rte\_CDS\_<cts>\_ptr]|0, \\ <sup>7</sup> RteRunnable\_Start, idOf(<reName>) )

<sup>6</sup> [const\_Rte\_CDS\_<cts>\_ptr]|0, \\ <sup>7</sup> RteRunnable\_Return, idOf(<reName>) )

**<cts>** Specifies the component type that is emitted by the RTE. For each component

**<reName>** is the name of the runnable entity. For each name the mapping is created.

**shortNameOf()** is a hint of the ARTI module the extract use the short name of the

**idOf()** is a function of the ARTI module to create an 32-bit ID out of an element. This

**[** ] are optional parameters issued by the RTE. If they do exist then they have to be used. If they do not exist they will be replaced by 0 in the ARTI\_TRACE macro.

28 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

mapping will also be stored in a type map within ArtiValues and will be referenced

<sup>1</sup> #define Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return( \\

**Runnable Entity** Invocation

**Runnable Entity** Termination

component type symbol of the AtomicSwComponentType

• RteRunnable\_Start

• RteRunnable\_Return

Runnable Entitiy

ARTI module.

case the instance handle as specified in the RTE VFB trace client is used. If single instanciation is used this parameter is 0.

the runnable entity which is generated by the

*Parameter Type Description*

**8.6.2.5.2 Trace Class – AR\_CP\_SCHM\_SCHEDULABLE**

<sup>3</sup> AR\_CP\_SCHM\_SCHEDULABLE, \\

<sup>3</sup> AR\_CP\_SCHM\_SCHEDULABLE, \\

<sup>5</sup> idOf([<vi>\_<ai>])|0, \\ <sup>6</sup> SchMSchedulable\_Return, \\

<sup>7</sup> idOf(<entityName>) )

<sup>5</sup> idOf([<vi>\_<ai>])|0, \\ <sup>6</sup> SchMSchedulable\_Start, \\ <sup>7</sup> idOf(<entityName>) )

**BSW Schedulable Entities** Invocation

\_Start() \\

**BSW Schedulable Entities** Termination

\_Return() \\ <sup>2</sup> ARTI\_TRACE( NOSUSP, \\

As defined in the RTE specification:

<sup>4</sup> <bsnp>, \\

**<bsnp>** specifies the Basic Software Name Prefix

**<vi>** is the Vendor ID of the basic software module

<sup>2</sup> ARTI\_TRACE( NOSUSP, \\

<sup>4</sup> <bsnp>, \\

\_className Token, literal text AR\_CP\_RTE\_RUNNABLE

\_instanceName Token, literal text Is the short name of the <cts>, the

\_contextName Token, literal text see [8.6.1.1](#page-18-3) usually this is USER for runnables.

instanceParameter uint32 Is used in case of multiple instanciation. In this

\_eventName Token, literal text value that identifies the event type of the

eventParameter uint32 represents the ID of the <reName>, the ID of

<sup>1</sup> #define SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>

<sup>1</sup> #define SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>

29 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<ai>** is the Vendor API infix of the basic software module

*Parameter Type Description*

by the hook descriptions.

**<entityName>** is the name of the BSW Schedulable Entity or Callable Entity

**idOf()** is a function of the ARTI module to create an 32-bit ID out of an element. This

**[** ] are optional parameters issued by the RTE. If they do exist then they have to be used. If they do not exist they will be replaced by 0 in the ARTI\_TRACE macro.

\_instanceName Token, literal text The <bsnp>, the BSW Scheduler Name Prefix

instanceParameter uint32 Is used when vendorId and vendorApiInfix of

\_eventName Token, literal text value that identifies the event type of the

eventParameter uint32 represents the ID of the <entityName>, the

30 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

\_contextName Token, literal text see [8.6.1.1](#page-18-3) usually this is NOSUSP for

\_className Token, literal text AR\_CP\_SCHM\_SCHEDULABLE

mapping will also be stored in a type map within ArtiValues and will be referenced

schedulables.

Schedulable Entitiy

by the ARTI module.

of the basic software module.

• SchmSchedulable\_Start

• SchmSchedulable\_Return

the BSW module are specified. In this case the ARTI module generated an ID for the used pair of vendorIp and vendorApiInfix. If vendorId and vendorApiInfix is not given this parameter is 0.

ID of the schedulable entity which is generated

AR\_CP\_VOID is used to map VFB tracing hooks that are not used by ARTI. Expanding ARTI\_TRACE with trace class AR\_CP\_VOID should result in empty statement that results

AR\_CP\_VOID.

\_contextName Token, literal text see [8.6.1.1](#page-18-3) this should be USER for

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

**8.6.2.5.3 Trace Class – AR\_CP\_VOID**

<span id="page-30-0"></span>**8.6.3 Configurable interfaces**

<span id="page-30-1"></span>**8.7 Service Interfaces**

Not applicable yet.

SWS\_BSWGeneral.

<span id="page-30-2"></span>**9 Sequence diagrams**

ARTI does not define configurable interfaces.

ARTI does not provide any service interfaces.

<span id="page-30-3"></span>**10 Configuration specification**

<span id="page-30-4"></span>**10.1 How to read this chapter**

This chapter defines configuration parameters and their clustering into containers.

SWS\_OS, chapter "Containers and configuration parameters for ARTI".

Containers and parameters that are related to the OS module are specified in

For details refer to the chapter 10.1 "Introduction to configuration specification" in

31 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

*Parameter Type Description*

\_className Token, literal text AR\_CP\_VOID \_instanceName Token, literal text Not used, set to ""

\_eventName Token, literal text Not used, set to ""

in no code at all.

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

+container

+container

**Figure 10.1: Arti Ecuc Module Definition Class Diagram**

**Module Description** The Arti Module serves as a superordinate container collecting all

[ArtiGeneric](#page-32-1) 0..1 The ArtiGeneric container contains definitions for

ArtiHardware 0..1 The ArtiHardware container contains ARTI extensions

ArtiOs 0..1 The ArtiOs container contains ARTI extensions to the

[ArtiValues](#page-50-3) 0..\* The ArtiValues container collects all parameter values

32 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[ArtiRte](#page-43-1) 0..1 The ArtiRte Container contains all parameters for

<span id="page-31-1"></span>information and parameters concerning ARTI.

AUTOSAR module.

EcucDefs/Os module.

to the EcucHardware module.

+container

ArtiGeneric: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiHardware: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRte: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

generic objects, i.e. not belonging to a standard

ARTI that are filled by the generators RTE.

for ARTI that are filled by the generators (OS, RTE, ...)

<span id="page-31-0"></span>**10.2 ARTI Parameters**

**Module SWS Item** ECUC\_Arti\_00001

true

COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** Arti

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

Arti: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiGenericComponentClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiGenericComponentInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

0..\* The class definition describes the layout of the object (similar to a "class" definition in C++).

0..\* The instance definition describes a specific instantiated

<span id="page-32-1"></span>+subContainer

**Figure 10.2: ArtiGeneric Ecuc Module Definition Class Diagram**

**Description** The ArtiGeneric container contains definitions for generic objects, i.e. not belonging to a standard AUTOSAR module.

> **Link time** – **Post-build time** –

> > object.

**<SHORT-NAME>**Vendor1ArtiGeneric**</SHORT-NAME>**

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

33 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

ArtiGenericComponentClass**</DEFINITION-REF>**

**Pre-compile time** X All Variants

+subContainer

<span id="page-32-0"></span>**10.3 ARTI Generic Container**

**SWS Item** [ECUC\_Arti\_00042]

false

**Container Name Multiplicity Scope / Dependency**

**<SHORT-NAME>**Vendor1**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

/ArtiGeneric**</DEFINITION-REF>**

Examplary Values of the ArtiGeneric Container

**Container Name** ArtiGeneric

**Parent Container** [Arti](#page-31-1)

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[ArtiGenericComponent](#page-33-1)

[ArtiGenericComponent](#page-37-1)

**<AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

[Class](#page-33-1)

[Instance](#page-37-1)

**Example 10.1**

ArtiGeneric: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**<SHORT-NAME>**ArtiGenericComponentClass\_RteWiperSwc**</SHORT-**

**<SHORT-NAME>**ArtiGenericComponentClass\_Vendor1Task**</SHORT-**

**<SHORT-NAME>**ArtiGenericComponentInstance\_AModule1**</SHORT-**

**<SHORT-NAME>**ArtiGenericComponentInstance\_TaskHighPriority

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<SHORT-NAME>**ArtiGenericComponentInstance\_Wiper**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

ArtiGenericComponentInstance**</DEFINITION-REF>**

ArtiGenericComponentInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

ArtiGenericComponentInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

ArtiGenericComponentClass**</DEFINITION-REF>**

ArtiGenericComponentClass**</DEFINITION-REF>**

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

**Description** The class definition describes the layout of the object (similar to a

34 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-33-1"></span>"class" definition in C++).

**<...>**

**<...>**

**<...>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**<...>**

<span id="page-33-0"></span>**10.3.1 ArtiGenericComponentClass**

**Parent Container** [ArtiGeneric](#page-32-1)

**SWS Item** [ECUC\_Arti\_00043]

**Container Name** ArtiGenericComponentClass

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**NAME>**

**NAME>**

**NAME>**

**NAME>**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

false

**Parent Container** [ArtiGenericComponentClass](#page-33-1)

false

**Container Name Multiplicity Scope / Dependency**

**Container Name** ArtiGenericComponentClassParameter

**Parent Container** [ArtiGenericComponentClassParameter](#page-34-0)

**Description** Name of the parameter.

**Type** EcucStringParamDef

**Description** Name of the class.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Arti\_00045]

**Parent Container** [ArtiGenericComponentClass](#page-33-1) **Description** Parameter definition of a class.

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-34-0"></span>0..\* Parameter definition of a class.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentClassParameterName [ECUC\_Arti\_00046]

35 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentClassName [ECUC\_Arti\_00044]

**Multiplicity**

**Multiplicity**

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Included Containers**

[ArtiGenericComponent](#page-34-0) [ClassParameter](#page-34-0)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value**

**Regular Expression**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Example 10.2**

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AMODULE**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**-REF>**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

> Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassName**</DEFINITION-REF>**

**<SHORT-NAME>**AMODULE\_RUNNINGTHING**</SHORT-NAME>**

36 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**Link time** – **Post-build time** –

**Description** Refers to a parameter type to interpret the parameter value.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

Examplary Value of an ArtiGenericComponentClass Container

**Name** ArtiGenericComponentClassParameterTypeMapRef [ECUC\_Arti\_00053]

**Parent Container** [ArtiGenericComponentClassParameter](#page-34-0)

**Type** Reference to ArtiParameterTypeMap

false

false

**Value**

**Class**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti

/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterTypeMapRef**</**

/ArtiParameterTypeMap\_RunningThing**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

37 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<SHORT-NAME>**AMOULE\_THINGSTART**</SHORT-NAME>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**Thing start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**THING\_START**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**<VALUE>**Running Thing**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**RUNNINGTHING**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti

/Arti/ArtiGeneric/ArtiGenericComponentClass/

/ArtiParameterTypeMap\_ThingStart**</VALUE-REF>**

ArtiGenericComponentClassParameterTypeMapRef**</**

ArtiGenericComponentClassParameter/

**Description** The instance definition describes a specific instantiated object.

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentInstanceName [ECUC\_Arti\_00050]

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

38 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-37-0"></span>**10.3.2 ArtiGenericComponentInstance**

**SWS Item** [ECUC\_Arti\_00049]

**Parent Container** [ArtiGeneric](#page-32-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Container Name** ArtiGenericComponentInstance

<span id="page-37-1"></span>false

**Parent Container** [ArtiGenericComponentInstance](#page-37-1)

false

**Description** Name of the instance.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Name** ArtiGenericComponentInstanceClassRef [ECUC\_Arti\_00048]

**Description** Refers to a ArtGenericClass of which this object is instantiated.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

<span id="page-38-0"></span>0..\* Parameter definition of an instance.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentInstanceParameterClassParameterRef

**Description** Refers to an ArtiGenericComponentClassParameter that defines this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

39 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[ECUC\_Arti\_00047] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-38-0)

**Type** Reference to ArtiGenericComponentClassParameter

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

parameter.

false

false

**Parent Container** [ArtiGenericComponentInstance](#page-37-1)

false

**Container Name Multiplicity Scope / Dependency**

**Container Name** ArtiGenericComponentInstanceParameter

**Parent Container** [ArtiGenericComponentInstance](#page-37-1) **Description** Parameter definition of an instance.

false

**Type** Reference to ArtiGenericComponentClass

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Arti\_00051]

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[ArtiGenericComponent](#page-38-0) [InstanceParameter](#page-38-0)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 0..1

**Type** Reference to ArtiConstant

false

false

**Name** ArtiGenericComponentInstanceParameterConstantRef [ECUC\_Arti\_00040] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-38-0)

**Description** Refers to an ArtiConstant that represents the value of this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Refers to an ArtiExpression that evaluates the value of this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

40 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentInstanceParameterExpressionRef

[ECUC\_Arti\_00041] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-38-0)

**Type** Reference to ArtiExpression

false

false

**Name** ArtiGenericComponentInstanceParameterHookRef [ECUC\_Arti\_00052] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-38-0) **Description** Refers to a hook that records this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiGenericComponentInstance\_AModule1**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance**</**

> Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceName**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentInstance/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<SHORT-NAME>**AModule1\_RUNNINGTHING**</SHORT-NAME>**

41 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentInstanceClassRef**</DEFINITION-REF>**

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE**</VALUE**

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

Examplary Value of an ArtiGenericComponentInstance Container

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Example 10.3**

**No Included Containers**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**-REF>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AModule1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Type** Reference to ArtiHook

false

false

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

AMODULE\_RUNNINGTHING**</VALUE-REF>**

+subContainer

**Figure 10.3: ArtiHardware Ecuc Module Definition Class Diagram**

42 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

+subContainer

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterExpressionRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiExpression\_ArtiGeneric\_AModule1\_RunningThing**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterClassParameterRef**<**

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE/

ArtiHardwareCoreClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiHardwareCoreInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**/DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

ArtiHardware: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

The ArtiHardware container is specified in SWS\_OS.

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-41-0"></span>**10.4 ARTI Hardware Container**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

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

+reference

The ArtiOs container is specified in SWS\_OS.

+subContainer

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

ArtiOsGenericComponentRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: ArtiOs Ecuc Module Definition Class Diagram**

43 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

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

upperMultiplicity = \* ArtiOsMessageContainerClass:

<span id="page-42-0"></span>**10.5 ARTI Os Container**

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiHook: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-43-0"></span>**10.6 ARTI Rte Container**

Arti: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRte: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

ArtiRteHookRef: EcucReferenceDef

+reference +destination

lowerMultiplicity = 0 upperMultiplicity = \*

ArtiRteRunnableClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRteRunnableInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRteSchedulableClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRteSchedulableInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-43-1"></span>ArtiRteVfbTraceHooks: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.5: ArtiRte Ecuc Module Definition Class Diagram**

**Description** The ArtiRte Container contains all parameters for ARTI that are filled

44 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

by the generators RTE.

**Post-build time** –

+subContainer

false

**Name** ArtiRteHookRef [ECUC\_Arti\_00159]

false

**Type** Reference to ArtiHook

**Description** Refers to an arti hook which is called by the RTE.

**SWS Item** [ECUC\_Arti\_00158]

**Container Name** ArtiRte **Parent Container** [Arti](#page-31-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Parent Container** [ArtiRte](#page-43-1)

**Multiplicity** 0..\*

**Post-Build Variant**

**Multiplicity**

**Multiplicity**

**Multiplicity**

+subContainer

+subContainer

+subContainer

+subContainer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

extending the BswM RunnableEntity.

0..1 Represents an instance of an ArtiRteSchedulable object, extending the Rte Schedulable Entity.

<span id="page-44-1"></span>trace hook containers are added.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Post-build time** –

[ArtiRteRunnableClass](#page-44-1) 0..1 Contains the layout of an ArtiRteRunnable object. [ArtiRteRunnableInstance](#page-45-1) 0..1 Represents an instance of an ArtiRteRunnable object,

[ArtiRteSchedulableClass](#page-47-1) 0..1 Contains the layout of an ArtiRteSchedulable object.

[ArtiRteVfbTraceHooks](#page-50-2) 1 This container defines the parent container to which all

**Description** Contains the layout of an ArtiRteRunnable object.

**Name** ArtiRteRunnableClassGenericComponentClassRef [ECUC\_Arti\_00164]

**Type** Reference to ArtiGenericComponentClass

false

false

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiRteRunnableClass.

45 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

false

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Included Containers**

[ArtiRteSchedulable](#page-48-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

**Multiplicity**

**Multiplicity**

<span id="page-44-0"></span>**10.6.1 ArtiRteRunnableClass**

**Parent Container** [ArtiRte](#page-43-1)

**SWS Item** [ECUC\_Arti\_00160] **Container Name** ArtiRteRunnableClass

**Parent Container** [ArtiRteRunnableClass](#page-44-1)

[Instance](#page-48-1)

false

**Container Name Multiplicity Scope / Dependency**

**Value**

**Class**

**Multiplicity**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

ArtiRteRunnableIdRef in ArtiRteRunnableEntityInstances. This

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectClassParameter that declares the attribute

**Post-build time** –

**Description** Represents an instance of an ArtiRteRunnable object, extending the

<span id="page-45-1"></span>BswM RunnableEntity.

**Post-build time** –

46 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

false

attribute specifies the idOf(reName) mapping.

**Name** ArtiRteRunnableIdRef [ECUC\_Arti\_00165]

**Type** Reference to ArtiObjectClassParameter

false

**Parent Container** [ArtiRteRunnableClass](#page-44-1)

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**No Included Containers**

<span id="page-45-0"></span>**10.6.2 ArtiRteRunnableInstance**

**Parent Container** [ArtiRte](#page-43-1)

**SWS Item** [ECUC\_Arti\_00161] **Container Name** ArtiRteRunnableInstance

**Value**

**Class**

**Name** ArtiRteRunnableInstanceSymbol [ECUC\_Arti\_00166]

**Description** Specifies the symbol / function name that implements the runnable.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Name** ArtiRteRunnableInstanceGenericComponentInstanceRef

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiRteRunnableInstance.

47 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[ECUC\_Arti\_00168]

**Type** Reference to ArtiGenericComponentInstance

false

**Name** ArtiRteRunnableInstanceBswRef [ECUC\_Arti\_00167]

**Description** Refers to an Rte Runnable that is beeing extended.

**Type** Foreign reference to RUNNABLE-ENTITY

false

false

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Parent Container** [ArtiRteRunnableInstance](#page-45-1)

false

false

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

**Parent Container** [ArtiRteRunnableInstance](#page-45-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiRteRunnableInstance](#page-45-1)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Post-build time** –

**Description** Contains the layout of an ArtiRteSchedulable object.

**Post-build time** –

**Name** ArtiRteSchedulableClassGenericComponentClassRef [ECUC\_Arti\_00169]

**Type** Reference to ArtiGenericComponentClass

false

false

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiRteSchedulableClass.

**Post-build time** –

**Post-build time** –

48 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**No Included Containers**

<span id="page-47-0"></span>**10.6.3 ArtiRteSchedulableClass**

**Parent Container** [ArtiRte](#page-43-1)

**SWS Item** [ECUC\_Arti\_00162] **Container Name** ArtiRteSchedulableClass

<span id="page-47-1"></span>false

**Parent Container** [ArtiRteSchedulableClass](#page-47-1)

false

**Value**

**Class**

**Multiplicity**

ArtiRteSchmEntityIdRef in ArtiRteSchedulableInstances. This attribute

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Name** ArtiRteSchedulableIdRef [ECUC\_Arti\_00170]

**Type** Reference to ArtiObjectClassParameter

false

**Description** Refers to the ArtiObjectClassParameter that declares the attribute

**Post-build time** –

**Description** Represents an instance of an ArtiRteSchedulable object, extending the

**Description** Specifies the symbol / function name that implements the schedulable.

<span id="page-48-1"></span>Rte Schedulable Entity.

**Post-build time** –

**Name** ArtiRteSchedulableInstanceSymbol [ECUC\_Arti\_00171]

**Post-build time** –

49 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

specifies the idOf(entityName) mapping.

**Parent Container** [ArtiRteSchedulableClass](#page-47-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**No Included Containers**

<span id="page-48-0"></span>**10.6.4 ArtiRteSchedulableInstance**

**Parent Container** [ArtiRte](#page-43-1)

**SWS Item** [ECUC\_Arti\_00163]

**Container Name** ArtiRteSchedulableInstance

**Parent Container** [ArtiRteSchedulableInstance](#page-48-1)

false

false

**Type** EcucStringParamDef

false

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Name** ArtiRteSchedulableInstanceBswRef [ECUC\_Arti\_00172]

**Description** Refers to an Rte Schedulable that is beeing extended.

**Post-build time** –

**Post-build time** –

**Name** ArtiRteSchedulableInstanceGenericComponentInstanceRef

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiRteSchedulableInstance.

**Post-build time** –

**Post-build time** –

50 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[ECUC\_Arti\_00173]

**Type** Reference to ArtiGenericComponentInstance

**Type** Foreign reference to BSW-SCHEDULABLE-ENITIY

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiRteSchedulableInstance](#page-48-1)

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiRteSchedulableInstance](#page-48-1)

false

false

**Class**

ShortName equals the hook function's C symbol.

+parameter

+parameter

ArtiExpressionString: EcucStringParamDef

ArtiConstantString: EcucStringParamDef

<span id="page-50-0"></span>**10.6.5 ArtiRteVfbTraceHooks**

**Parent Container** [ArtiRte](#page-43-1)

<span id="page-50-1"></span>**10.7 ARTI Values Container**

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Configuration Parameters**

**Included Containers**

**SWS Item** [ECUC\_Arti\_00177] **Container Name** ArtiRteVfbTraceHooks

**Description** This container defines the parent container to which all trace hook

RteVfbTraceHook 0..\* This container represents a specific VFB Trace hook. Its

ArtiConstant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiExpression: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiHook: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectClassParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectInstanceParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiParameterTypeMap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-50-3"></span>ArtiStates: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.6: ArtiValues Ecuc Module Definition Class Diagram**

**Description** The ArtiValues container collects all parameter values for ARTI that are filled by the generators (OS, RTE, ...)

51 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-50-2"></span>containers are added.

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

**SWS Item** [ECUC\_Arti\_00002]

**Container Name** ArtiValues

**Parent Container** [Arti](#page-31-1)

+subContainer

+subContainer

**Container Name Multiplicity Scope / Dependency**

can evaluate. This is similar to what is already done in

0..\* This container represents a parameter of an Arti object

0..\* This container represents a parameter of an Arti object

display string and/or an Arti or EcuC object.

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[ArtiObjectClass](#page-58-1) [Parameter](#page-58-1)

[Parameter](#page-59-1)

**Example 10.4**

[ArtiObjectInstance](#page-59-1)

**Configuration Parameters**

false

**Container Name Multiplicity Scope / Dependency**

Examplary Values of the ArtiValues Container

**<CONTAINERS>**

**<...>**

**<...>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**NAME>**

**-NAME>**

**<SHORT-NAME>**Vendor1Arti**</SHORT-NAME>**

ArtiValues**</DEFINITION-REF>**

**Pre-compile time** X All Variants

[ArtiExpression](#page-53-1) 0..\* This container holds a C like expression that a debugger

class definition.

instance. [ArtiParameterTypeMap](#page-61-1) 0..\* A map of key/value pairs to map a parameter value to a

[ArtiStates](#page-66-0) 0..\* This container contains all states of tasks, isrs... that the EcuC uses.

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiConstant**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</SHORT**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiExpression**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

52 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ORTI. [ArtiHook](#page-54-1) 0..\* This container represents an ARTI hook that is present in the module.

**Link time** – **Post-build time** –

[ArtiConstant](#page-52-1) 0..\* This container holds a constant value.

**Multiplicity**

**Multiplicity**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

ArtiObjectClassParameter\_ArtiHwCore\_CurrentApplication**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiObjectClassParameter**</**

ArtiObjectInstanceParameter\_CurrentApplicationOnCore0**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiObjectInstanceParameter**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-**

**<SHORT-NAME>**ArtiParameterTypeMap\_Core**</SHORT-NAME>**

**Pre-compile time** X All Variants

53 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**<...>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**<...>**

<span id="page-52-0"></span>**10.7.1 ArtiConstant**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**REF>**

**SWS Item** [ECUC\_Arti\_00006]

**Container Name** ArtiConstant **Parent Container** [ArtiValues](#page-50-3)

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**SHORT-NAME>**

**DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**SHORT-NAME>**

**DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**Description** This container holds a constant value.

<span id="page-52-1"></span>false

**<SHORT-NAME>**

**<SHORT-NAME>**

**Name** ArtiConstantString [ECUC\_Arti\_00008]

false

**Description** This is the constant value for a specific parameter.

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiConstant**</DEFINITION-REF>**

**Description** This container holds a C like expression that a debugger can evaluate. This is similar to what is already done in ORTI.

**Pre-compile time** X All Variants

54 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiConstant/ArtiConstantString**</DEFINITION**

**Link time** – **Post-build time** –

**Parent Container** [ArtiConstant](#page-52-1)

**Scope / Dependency** scope: ECU

Examplary Value of an ArtiConstant Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Front**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**-REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00009] **Container Name** ArtiExpression **Parent Container** [ArtiValues](#page-50-3)

<span id="page-53-1"></span>false

<span id="page-53-0"></span>**10.7.2 ArtiExpression**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Type** EcucStringParamDef

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Example 10.5**

**Name** ArtiExpressionString [ECUC\_Arti\_00011]

evaluate.

true

Examplary Value of an ArtiExpression Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-54-1"></span>false

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00012]

**Container Name** ArtiHook **Parent Container** [ArtiValues](#page-50-3)

**NAME>**

**Description** This string represents a C like expression that a debugger can

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiExpression/ArtiExpressionString**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiExpression**</DEFINITION-REF>**

**<VALUE>**Os\_ControlledCoreInfo[0U].RunningTask**</VALUE>**

**Description** This container represents an ARTI hook that is present in the module.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

55 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Parent Container** [ArtiExpression](#page-53-1)

**Scope / Dependency** scope: ECU

**Type** EcucStringParamDef

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Example 10.6**

<span id="page-54-0"></span>**10.7.3 ArtiHook**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Name** ArtiHookClass [ECUC\_Arti\_00013]

false

**Name** ArtiHookContext [ECUC\_Arti\_00014]

false

**Name** ArtiHookEventName [ECUC\_Arti\_00015]

**Description** Name of the (schedule) class of macros. Classes can be one of the predefined classes or user defined.

**Pre-compile time** X All Variants

**Description** Name of the execution context. One of NOSUSP, SPRVSR, or USER.

See also chapter "ARTI Tracing Macro".

**Pre-compile time** X All Variants

**Description** The name of the event as defined for a particular class, or an arbitrary

**Pre-compile time** X All Variants

56 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

name for generic classes.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Parent Container** [ArtiHook](#page-54-1)

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-54-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-54-1)

**Scope / Dependency** scope: ECU

**Type** EcucStringParamDef

false

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Type** EcucStringParamDef

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Name** ArtiHookInstance [ECUC\_Arti\_00017]

false

**Type** Reference to ArtiParameterTypeMap

false

false

**Type** Reference to ArtiParameterTypeMap

false

false

**Description** Name of an instance of the (schedule) class.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Refers to a parameter type to interpret the hook event number.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiHookInstanceParameterTypeRef [ECUC\_Arti\_00018]

**Description** Refers to a parameter type to interpret the hook instance number.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

57 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Name** ArtiHookEventParameterTypeRef [ECUC\_Arti\_00016]

**Parent Container** [ArtiHook](#page-54-1)

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-54-1)

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-54-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Type** EcucStringParamDef

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookContext**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventParameterTypeRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

Arti/ArtiValues/ArtiHook/ArtiHookInstanceParameterTypeRef**</**

ArtiParameterTypeMap\_TaskId**</VALUE-REF>**

ArtiParameterTypeMap\_Core**</VALUE-REF>**

58 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

Examplary Value of an ArtiHook Container

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**NOSUSP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Vendor1OsCore**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**Class**

**Example 10.7**

**</ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00020] **Container Name** ArtiObjectClassParameter

<span id="page-58-1"></span>false

**Parent Container** [ArtiObjectClassParameter](#page-58-1)

**Type** Reference to ArtiParameterTypeMap

false

false

Examplary Value of an ArtiObjectClassParameter Container

**Description** This container represents a parameter of an Arti object class definition.

**Link time** – **Post-build time** –

**Name** ArtiObjectClassParameterTypeMapRef [ECUC\_Arti\_00028]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Refers to a parameter type to interpret the instance parameter value.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</SHORT-**

EcucDefs/Arti/ArtiValues/ArtiObjectClassParameter**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

59 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X All Variants

<span id="page-58-0"></span>**10.7.4 ArtiObjectClassParameter**

**Parent Container** [ArtiValues](#page-50-3)

**Post-Build Variant**

**Configuration Class**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Example 10.8**

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**NAME>**

**REF>**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiObjectClassParameterDescription**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiObjectClassParameterTypeMapRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

Arti/ArtiValues/ArtiObjectClassParameter/

Arti/ArtiValues/ArtiObjectClassParameter/

ArtiParameterTypeMap\_TaskExpr**</VALUE-REF>**

**Description** This container represents a parameter of an Arti object instance.

**Link time** – **Post-build time** –

**Name** ArtiObjectInstanceParameterConstantRef [ECUC\_Arti\_00007]

**Description** Refers to a constant representing the value of this parameter.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

60 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<VALUE>**Current Running AUTOSAR Task**</VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-59-0"></span>**10.7.5 ArtiObjectInstanceParameter**

**Parent Container** [ArtiValues](#page-50-3)

**Post-Build Variant**

**Configuration Class**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_Arti\_00021]

**Container Name** ArtiObjectInstanceParameter

**Parent Container** [ArtiObjectInstanceParameter](#page-59-1)

**Type** Reference to ArtiConstant

false

false

<span id="page-59-1"></span>false

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**NAME>**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Example 10.9**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiObjectInstanceParameter](#page-59-1)

**Type** Reference to ArtiExpression

false

false

**Parent Container** [ArtiObjectInstanceParameter](#page-59-1)

false

false

**Type** Reference to ArtiHook

**Name** ArtiObjectInstanceParameterExpressionRef [ECUC\_Arti\_00010]

**Description** Refers to an expression that evaluates the value of this parameter.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiObjectInstanceParameterHookRef [ECUC\_Arti\_00019]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

Examplary Value of an ArtiObjectInstanceParameter Container

**Description** Refers to a hook that records this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiObjectInstanceParameter\_CurrentTaskOnCore0**</SHORT-**

61 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiObjectInstanceParameter**</**

Arti/ArtiValues/ArtiObjectInstanceParameter/

**Description** A map of key/value pairs to map a parameter value to a display string

**Pre-compile time** X All Variants

**Description** A key/value pair to map a parameter value to a display string and/or an

**Pre-compile time** X All Variants

62 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

1..\* A key/value pair to map a parameter value to a display

<span id="page-61-2"></span>string and/or an Arti or EcuC object.

<span id="page-61-1"></span>and/or an Arti or EcuC object.

**Link time** – **Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiObjectInstanceParameterExpressionRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</VALUE-REF>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00022] **Container Name** ArtiParameterTypeMap

false

**Container Name Multiplicity Scope / Dependency**

Arti or EcuC object.

**SWS Item** [ECUC\_Arti\_00023]

**Container Name** ArtiParameterTypeMapPair **Parent Container** [ArtiParameterTypeMap](#page-61-1)

false

<span id="page-61-0"></span>**10.7.6 ArtiParameterTypeMap**

**Parent Container** [ArtiValues](#page-50-3)

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[ArtiParameterTypeMap](#page-61-2)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

[Pair](#page-61-2)

When used with ArtiHooks, this parameter is mandatory (multiplicity 1)

"instanceParameter" and/or the "eventParameter" of the ARTI\_TRACE

and its value is limited to the range of 0..65535.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

63 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

This parameter may be used to map the values given by

**Name** ArtiParameterTypeMapPairInput [ECUC\_Arti\_00024]

**Description** The numerical value given by a parameter to translate.

18446744073709551615

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairOutput [ECUC\_Arti\_00026]

**Parent Container** [ArtiParameterTypeMapPair](#page-61-2)

macro.

false

false

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiParameterTypeMapPair](#page-61-2)

**Type** EcucStringParamDef

**Description** The string to display for the Input value.

false

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** ArtiParameterTypeMapPairInputExpressionRef [ECUC\_Arti\_00025]

**Description** Refers to an expression that evaluates to a numerical value to translate.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ArtiStatesTaskState, OsAppMode, ArtiOsContextInstance, or

ArtiOsStackInstance, ArtiOsTaskInstance, ArtiStatesTaskState,

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairOutputRef [ECUC\_Arti\_00027]

**Description** Choice Reference to ArtiOsTaskInstance, ArtiOsIsrInstance,

**Type** Choice reference to [ArtiOsContextInstance, ArtiOsIsrInstance,

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskId**</SHORT-NAME>**

64 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ArtiOsStackInstance.

OsAppMode]

false

false

Examplary Values of an ArtiParameterTypeMap Containers

**Parent Container** [ArtiParameterTypeMapPair](#page-61-2)

**Type** Reference to ArtiExpression

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Example 10.10**

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiParameterTypeMapPair](#page-61-2)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<SHORT-NAME>**TaskHighPrio**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF> <VALUE>**HighPriority**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**ArtiParameterTypeMap\_OsAppMode**</SHORT-NAME>**

**<SHORT-NAME>**AppModeDefault**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OSDEFAULTAPPMODE**</VALUE>**

**<SHORT-NAME>**AppModeNone**</SHORT-NAME>**

65 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**Task\_1**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF> <VALUE>**&Task\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF> <VALUE>**Task\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OS\_APPMODE\_NONE**</VALUE>**

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskExpr**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

66 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

**<VALUE>**0**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-65-0"></span>**10.7.7 ArtiStates**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**SWS Item** [ECUC\_Arti\_00029]

<span id="page-66-0"></span>false

**Description** This container contains all states of tasks, isrs... that the EcuC uses.

**Link time** – **Post-build time** –

**Description** Set to true, if the OS provides an "enhanced" state model with

**Link time** – **Post-build time** –

[ArtiStatesTaskState](#page-66-1) 0..\* Each state used by the OS has to be listed as

<span id="page-66-1"></span>states.

**Description** Each state used by the OS has to be listed as ArtiStatesTaskState Parameter with a choice of the states.

> **Link time** – **Post-build time** –

**Pre-compile time** X All Variants

67 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Name** ArtiStatesTaskEnhanced [ECUC\_Arti\_00032]

**Pre-compile time** X All Variants

"READY" split to "Activated", "Preempted", "Released".

ArtiStatesTaskState Parameter with a choice of the

**Pre-compile time** X All Variants

**Container Name** ArtiStates **Parent Container** [ArtiValues](#page-50-3)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Parent Container** [ArtiStates](#page-66-0)

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Arti\_00030] **Container Name** ArtiStatesTaskState

**Parent Container** [ArtiStates](#page-66-0)

**Type** EcucBooleanParamDef

false

**Container Name Multiplicity Scope / Dependency**

false

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** ArtiStatesTaskStateEnum [ECUC\_Arti\_00033]

ArtiTaskStatePreempted preempted ArtiTaskStateReady ready ArtiTaskStateReleased released ArtiTaskStateRunning running ArtiTaskStateSuspended suspended ArtiTaskStateWaiting waiting

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

The example provided in this chapter demonstrates how to apply ARTI to an operating system and also how to use ARTI from within the application to trace some user-defined data. It also shows how the generic ARTI\_TRACE macro can be mapped to different tracing implementations. In the example, these first tracing implementations is provided

The C code of the example compiles but is not functional. The operating system is boiled down to three functions: SuspendAllInterrupts, ResumeAllInterrupts and StartOS. The application code defined the main function and two tasks:

Section [B.1](#page-68-0) holds all the C code demonstrating the ARTI instrumentation and sec-

68 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Description** ArtiStatesTaskState choice of the states.

**Range** ArtiTaskStateActivated activated

false

**Parent Container** [ArtiStatesTaskState](#page-66-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-67-2"></span>**B Example**

**Scope / Dependency** scope: local

<span id="page-67-0"></span>**10.8 Published Information**

by VENDOR\_A the second by VENDOR\_B.

Task\_Cylinder0 and Task\_Cylinder1.

tion [B.1.3](#page-73-0) contains the corresponding ARXML code.

<span id="page-67-1"></span>**A Not applicable requirements**

**Value**

**Class**

**Listing B.1: Example for ARTI.h**

# define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

(void)TraceImpl ## \_ ## \_className ## \_ ## \_eventName ## \_ ##

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder1\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder1\_USER(uint32\_t

# define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

(void)TraceImpl ## \_ ## \_className ## \_ ## \_contextName( (

69 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

\_instanceName), (instanceParameter), (\_eventName), (

\_instanceName ## \_ ## \_contextName( (instanceParameter), (

instanceParameter, \_eventName, event\_value) \

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, \_eventName, event\_value) \

/\* Prototypes for Ingnition\_Control \*/

event\_value) )

/\* Defines for AR\_CP\_OS\_TASK \*/

<span id="page-68-0"></span>**B.1 ARTI Instrumentation**

<span id="page-68-1"></span>**B.1.1 ARTI Tool Binding (ARTI.h)**

#include <stdint.h>

 #if defined VENDOR\_A /\* ARTI Trace Macro \*/

 #elif defined VENDOR\_B /\* ARTI Trace Macro \*/

/\* Instance Names \*/

 #ifndef \_TOOL\_VENDOR\_BINDING\_H\_ #define \_TOOL\_VENDOR\_BINDING\_H\_

event\_value) )

/\* Prototypes for AR\_CP\_OS\_TASK \*/

#define OS\_SHORT\_NAME (0)

 #define OsTask\_Start (0) #define OsTask\_Stop (1)

 #define IgnitionStart (0) #define IgnitionStop (1)

/\* Defines for Ingnition\_Control \*/

/\* Prototypes for AR\_CP\_OS\_TASK \*/

/\* Prototypes for Ingnition\_Control \*/

 void TraceImpl\_AR\_CP\_OS\_TASK\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

 void TraceImpl\_Ingnition\_Control\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_Ingnition\_Control\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_Ingnition\_Control\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

void TraceImpl\_AR\_CP\_OS\_TASK\_USER(uint32\_t instanceName, uint32\_t

 # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, event\_value) (void)0

**Listing B.2: Example for ARTI.c**

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

70 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

/\* Event Names \*/

 /\* Instance Names \*/ #define Cylinder0 (0) #define Cylinder1 (1)

/\* Event Names \*/

 

{

#else

#endif

#endif

#include <stdint.h>

#if defined VENDOR\_A

\_\_disable();

#include "tool-vendor\_binding.h"

 /\* Stubs for intrinsics \*/ #define \_\_disable() ((void)(0)) #define \_\_enable() ((void)(0))

#include "os.h"

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder0\_USER(uint32\_t

71 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, uint32\_t event\_value)

instanceParameter, uint32\_t event\_value)

\_\_enable();

\_\_disable();

\_\_enable();

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

// actual tracing code goes here

// actual tracing code goes here

// actual tracing code goes here

SuspendAllInterrupts();

ResumeAllInterrupts();

 } 

{

 } 

{

 } 

{

 } 

{

 } 

{

 } 

{

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder1\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder1\_USER(uint32\_t

(void)instanceParameter; // avoid warning "unused parameter"

 void TraceImpl\_AR\_CP\_OS\_TASK\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_AR\_CP\_OS\_TASK\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

72 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

(void)instanceName; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

instanceParameter, uint32\_t event\_value)

instanceParameter, uint32\_t event\_value)

instanceParameter, uint32\_t event\_value)

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

#elif defined VENDOR\_B

\_\_disable();

\_\_enable();

// actual tracing code goes here

// actual tracing code goes here

// actual tracing code goes here

eventName, event\_value);

eventName, event\_value);

 } 

{

 } 

{

 } 

{

 } 

{

 } 

{

 } 

{

(void)instanceParameter; // avoid warning "unused parameter"

 void TraceImpl\_Ingnition\_Control\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_Ingnition\_Control\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_Ingnition\_Control\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_Ingnition\_Control\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_Ingnition\_Control\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

**Listing B.3: Example for OS instrumentation header**

73 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

#define TASK(\_taskname) void OS\_TASK ## \_ ## \_taskname(void)

 (void)instanceName; // avoid warning "unused parameter" (void)instanceParameter; // avoid warning "unused parameter"

 (void)eventName; // avoid warning "unused parameter" (void)event\_value; // avoid warning "unused parameter"

 (void)eventName; // avoid warning "unused parameter" (void)event\_value; // avoid warning "unused parameter"

// actual tracing code goes here

eventName, event\_value);

eventName, event\_value);

// actual tracing code goes here

 } 

{

 } 

{

 } 

{

#endif

 } 

#else

#endif

\_\_disable();

\_\_enable();

SuspendAllInterrupts();

ResumeAllInterrupts();

<span id="page-72-0"></span>**B.1.2 ARTI OS Instrumentation**

 void SuspendAllInterrupts(void); void ResumeAllInterrupts(void);

 #ifndef \_OS\_H\_ #define \_OS\_H\_

void StartOS(void);

**Listing B.4: Example for OS instrumentation source**

// for testing the ARTI interface, we call the task UserTask1 here

**Listing B.5: Example for arbitrary (user code) instrumentation header**

**Listing B.6: Example for arbitrary (user code) instrumentation source**

ARTI\_TRACE(USER, Ingnition\_Control, Cylinder0, 0, IgnitionStart,

ARTI\_TRACE(USER, Ingnition\_Control, Cylinder0, 0, IgnitionStop, 53)

74 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

directly (rather than implementing an OS) ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OS\_SHORT\_NAME, myCoreId, OsTask\_Start, OS\_TASK\_Task\_Cylinder0\_ID);

 ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OS\_SHORT\_NAME, myCoreId, OsTask\_Stop, OS\_TASK\_Task\_Cylinder0\_ID);

#include "user\_main.h"

{

 } 

{

 } 

{

}

{

}

#endif

// ...

// ...

void StartOS(void)

#include "tool-vendor\_binding.h"

void SuspendAllInterrupts(void)

void ResumeAllInterrupts(void)

const int myCoreId = 0;

OS\_TASK\_Task\_Cylinder0();

<span id="page-73-0"></span>**B.1.3 ARTI Arbitrary Instrumentation**

 extern TASK(Task\_Cylinder0); extern TASK(Task\_Cylinder1);

#include "tool-vendor\_binding.h"

 #ifndef \_USER\_MAIN\_H\_ #define \_USER\_MAIN\_H\_

#include "os.h"

#include <stdlib.h>

TASK(Task\_Cylinder0)

53);

;

#include "os.h"

// inject

const int OS\_TASK\_Task\_Cylinder0\_ID = 2;

<sup>15</sup> ARTI\_TRACE(USER, Ingnition\_Control, Cylinder1, 0, IgnitionStart,

<sup>17</sup> ARTI\_TRACE(USER, Ingnition\_Control, Cylinder1, 0, IgnitionStop, 77)

12

<sup>14</sup> {

<sup>18</sup> } 19

<sup>21</sup> {

23

25

<sup>27</sup> }

**Example B.1**

<sup>13</sup> TASK(Task\_Cylinder1)

77);

<sup>24</sup> exit(EXIT\_SUCCESS);

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

<span id="page-74-0"></span>**B.2 ARXML Representation of Instrumentation**

Examplary value of the ArtiHook container for OsTask\_Start

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OS\_SHORT\_NAME**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventParameterTypeRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiParameterTypeMap\_TaskCylinderId**</VALUE-REF>**

75 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

;

<sup>16</sup> // inject

<sup>20</sup> int main(void)

<sup>22</sup> StartOS();

<sup>26</sup> return -1;

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiOs/ArtiOsInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiOs/ArtiOsInstance/ArtiOsInstanceEcucRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<SHORT-NAME>**ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

76 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiHook\_ArtiOs\_TaskStart**</VALUE-REF>**

ArtiHook\_ArtiOs\_TaskStop**</VALUE-REF>**

ArtiParameterTypeMap\_Core**</VALUE-REF>**

Examplary value of the ArtiOsInstance container using the hooks

**<SHORT-NAME>**ArtiOsInstance\_Conf**</SHORT-NAME>**

Arti/ArtiValues/ArtiHook/ArtiHookInstanceParameterTypeRef**</**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**DEFINITION-REF>**

Examplary value of the ArtiHook container for arbitrary use

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

Vendor1Os**</VALUE-REF>**

**Example B.2**

**Example B.3**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

Examplary value of an ArtiGenericComponentClass container with parameters holding

Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassName**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

77 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<SHORT-NAME>**ArtiGenericComponentClass\_IgnitionControl**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<VALUE>**Ignition\_Control**</VALUE>**

**<VALUE>**IgnitionStart**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Cylinder0**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**ADIFFERENT**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Ignition Start**</VALUE>**

**<PARAMETER-VALUES>**

**<SHORT-NAME>**IgnitionStart**</SHORT-NAME>**

**-REF>**

**Example B.4**

hooks

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**IGNITION\_START**</VALUE>**

**<SHORT-NAME>**IgnitionStop**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

Examplary value of an ArtiGenericComponentInstance container using the hooks

**<SHORT-NAME>**ArtiGenericComponentInstance\_IgnitionCyl0**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance**</**

> Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceName**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentInstance/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

78 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentInstanceClassRef**</DEFINITION-REF>**

ArtiGenericComponentClass\_IgnitionControl**</VALUE-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**<VALUE>**Ignition Stop**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**IGNITION\_STOP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

Vendor1ArtiGeneric/

**<ECUC-REFERENCE-VALUE>**

**<VALUE>**Ignition Cylinder 0**</VALUE>**

**Example B.5**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**/DEFINITION-REF>**

**</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**/VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**/DEFINITION-REF>**

Vendor1ArtiGeneric/

**<SHORT-NAME>**IgnitionCyl0Stop**</SHORT-NAME>**

**>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

Vendor1ArtiGeneric/

**<SHORT-NAME>**IgnitionCyl0Start**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

79 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterClassParameterRef**<**

ArtiGenericComponentClass\_IgnitionControl/IgnitionStart

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</VALUE-REF**

ArtiGenericComponentInstanceParameterHookRef**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterClassParameterRef**<**

ArtiGenericComponentClass\_IgnitionControl/IgnitionStop**<**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterHookRef**</**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStop**</VALUE-REF>**

This section describes the grammar of Expressions using the Extended Backus-Naur

13 unary\_expression = postfix\_expression | unary\_operator cast\_expression | 'sizeof' unary\_expression | 'sizeof'

19 type\_specifier = 'void' | 'char' | 'short' | 'int' | 'long' | 'float' | 'double' | 'signed' | 'unsigned' |

integer\_constant represents an integer number, where the standard C convention

character\_constant follows the C definition for a character, including the support of

appl\_identifier represents any C identifier and represents application symbols.

is used for decimal, hexadecimal and octal notation.

all standard escape sequences, such as '\n', '\t' etc.

exception to this constraint is when using the unary

These symbols rely on symbolic information retrieved from the debug information of the application and must have 'external linkage' scope (e.g. global C variables). The symbol value is only valid after the application has executed its initialization phase (typically this is the system startup code before reaching the applications entry point, which is main() in C). The only

15 postfix\_expression = primary\_expression { '[' expression ']' | ( '.' | '->' ) appl\_identifier } ;

floating\_constant follows the C definition for a floating point number. enumeration\_constant follows the C definition for an "enum" constant.

address-operator (&).

80 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

• Whitespace (blank, TAB) between terminals is ignored.

17 constant = integer\_constant | character\_constant | floating\_constant | enumeration\_constant ;

**</ECUC-REFERENCE-VALUE>**

 expression = logical\_OR\_expression { '?' expression ':' expression } ; logical\_OR\_expression = logical\_AND\_expression { '||' logical\_AND\_expression } ; logical\_AND\_expression = inclusive\_OR\_expression { '&&' inclusive\_OR\_expression } ; inclusive\_OR\_expression = exclusive\_OR\_expression { '|' exclusive\_OR\_expression } ;

11 multiplicative\_expression = cast\_expression { ( '\*' | '/' | '%' ) cast\_expression } ;

16 primary\_expression = appl\_identifier | constant | '(' expression ')' ;

18 type\_name = type\_specifier { type\_specifier } [ '\*' ] ;

 equality\_expression = relational\_expression { ( '==' | '!=' ) relational\_expression } ; relational\_expression = shift\_expression { ( '<' | '>' | '<=' | '>=' ) shift\_expression } ; shift\_expression = additive\_expression { ( '<<' | '>>' ) additive\_expression } ; additive\_expression = multiplicative\_expression { ( '+' | '-' ) multiplicative\_expression } ;

5 exclusive\_OR\_expression = AND\_expression { '^' AND\_expression } ; 6 AND\_expression = equality\_expression { '&' equality\_expression } ;

12 cast\_expression = { '(' type\_name ')' } unary\_expression ;

14 unary\_operator = '&' | '\*' | '+' | '-' | '~' | '!' ;

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-79-0"></span>**C Expression Syntax**

'(' type\_name ')' ;

20 type\_def\_name = appl\_identifier;

type\_def\_name ;

Form.

Where:

Further rules:

• All keywords and identifiers are case-sensitive.

81 of 81 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI