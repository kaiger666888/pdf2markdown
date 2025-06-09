• Merged EcuC ArtiXxx containers into

• Changed document status from draft

• Corrected trace macros and ARTI

one Arti container • Added ARTI for RTE

• Added expression syntax

• Added and extended several configuration parameters • Corrected SWS item references • Changed Document Status from

to valid

class names

Final to published

• Initial release

1 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Document Title** Specification of AUTOSAR

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 R4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 923

Run-Time Interface

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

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

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-8-1) 9

[7 Functional specification](#page-8-2) 9

[8 API specification](#page-16-0) 17

3 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[8.1 Imported types](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2 Type definitions](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3 Function definitions](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.4 Callback notifications](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.5 Scheduled functions](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.6 Expected interfaces](#page-16-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.6.1 Mandatory interfaces](#page-16-7) . . . . . . . . . . . . . . . . . . . . . . 17 [8.6.1.1 ARTI Tracing Macro](#page-16-8) . . . . . . . . . . . . . . . . . . 17 [8.6.2 Optional interfaces](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.6.2.1 ARTI Generic Stopwatch](#page-19-1) . . . . . . . . . . . . . . . . 20 [8.6.2.2 ARTI Generic Dataflow Stopwatch](#page-20-0) . . . . . . . . . . 21 [8.6.2.3 ARTI Generic Datapoint](#page-21-0) . . . . . . . . . . . . . . . . 22 [8.6.2.4 ARTI Category 1 Interrupts](#page-22-0) . . . . . . . . . . . . . . 23 [8.6.2.5 ARTI RTE VFB Trace Client](#page-24-0) . . . . . . . . . . . . . . 25 [8.6.3 Configurable interfaces](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28

[7.1 ARTI Module Description](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.2 ARTI Hook Implementation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.3 ARTI OS Implementation](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4 ARTI RTE VFB Trace Client](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4.1 RTE VFB Trace Client Configuration](#page-11-0) . . . . . . . . . . . . . . 12 [7.5 Error Classification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.1 Development Errors](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.2 Runtime Errors](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.3 Transient Faults](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.4 Production Errors](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.5 Extended Production Errors](#page-15-5) . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-5) . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

[8.7 Service Interfaces](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[9 Sequence diagrams](#page-27-2) 28

[10 Configuration specification](#page-27-3) 28

[A Not applicable requirements](#page-67-0) 68

[B Example](#page-67-1) 68

[C Expression Syntax](#page-78-0) 79

4 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[B.1 ARTI Instrumentation](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [B.1.1 ARTI Tool Binding \(ARTI.h\)](#page-67-3) . . . . . . . . . . . . . . . . . . . 68 [B.1.2 ARTI OS Instrumentation](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [B.1.3 ARTI Arbitrary Instrumentation](#page-72-1) . . . . . . . . . . . . . . . . . 73 [B.2 ARXML Representation of Instrumentation](#page-73-0) . . . . . . . . . . . . . . . . 74

[10.1 How to read this chapter](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [10.2 ARTI Parameters](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [10.3 ARTI Generic Container](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [10.3.1 ArtiGenericComponentClass](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [10.3.2 ArtiGenericComponentInstance](#page-34-0) . . . . . . . . . . . . . . . . 35 [10.4 ARTI Hardware Container](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.5 ARTI Os Container](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.6 ARTI Rte Container](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.6.1 ArtiRteRunnableClass](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [10.6.2 ArtiRteRunnableInstance](#page-44-0) . . . . . . . . . . . . . . . . . . . . 45 [10.6.3 ArtiRteSchedulableClass](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47 [10.6.4 ArtiRteSchedulableInstance](#page-47-0) . . . . . . . . . . . . . . . . . . 48 [10.7 ARTI Values Container](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.7.1 ArtiConstant](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.7.2 ArtiExpression](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.7.3 ArtiHook](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.7.4 ArtiObjectClassParameter](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [10.7.5 ArtiObjectInstanceParameter](#page-58-0) . . . . . . . . . . . . . . . . . . 59 [10.7.6 ArtiParameterTypeMap](#page-60-0) . . . . . . . . . . . . . . . . . . . . . 61 [10.7.7 ArtiStates](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.8 Published Information](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67

<span id="page-4-0"></span>**1 Introduction and functional overview**

behavior as well as round-trip engineering.

operating system ("OS awareness"), is required.

• Support of distributes systems and multi-core

phases of the V-model.

threads etc.

• Support of TIMEX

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

For some important definitions please read also chapter 1 of RS\_FoundationARTI\_915.

5 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

To implement the features, ARTI uses a similar approach that the former OSEK-ORTI had, but extends this to current requirements. The tools that generate AUTOSAR modules (e.g. OS, RTE, etc.) have to extend the ECU configuration with internal information about this module and emit the extended configuration as a separate file ("ARTI file"). The information therein shall allow to debug and trace the behavior of this module. Additional tools will collect all ARTI files of an ECU and allow selecting specific items to trace and create tracing hook files for a specific trace channel (e.g. internal buffer, hardware trace buffers, etc.). The build environment creates the final application, which then can be used in the ECU. Debugging and tracing tools can read in the ARTI files and are "AUTOSAR aware", giving additional debugging and tracing features to the developer. These tools can export a trace file, which in turn can be used in trace analysis

tools for extended timing analysis, time measurements and optimization runs.

for tool communication are post-build and not subject to this specification.

Using the standardized work flow allows interchanging the tools as necessary, and use the tool that fits best for each solution without the need of adapting the work flow.

The work flow of the ARTI file generation and usage is depicted in figure [1.2.](#page-5-0) ARTI shall only define interfaces within the build process of an AUTOSAR application (i.e. the export of the generators, and the hooks within the AUTOSAR modules). The interfaces

<span id="page-5-0"></span>**Figure 1.2: ARTI work flow**

6 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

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

7 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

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

implementers of the modules have to provide the ARTI file.

ARTI file has to use the symbol names created by the compiler.

ARTI is explicitly designed to be applicable to any car domain.

<span id="page-7-5"></span>**4.2 Applicability to car domains**

<span id="page-7-6"></span>[1] Glossary

Not applicable yet.

<span id="page-7-4"></span>**4.1 Limitations**

capabilities.

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

The ARTI concept expects to get an own ARTI module description from each module to be debugged, e.g. OS and RTE. This allows mixing modules with ARTI support with those without ARTI support. However, as ARTI contains internal information, the

ARTI is supposed to work with debug information created by the compilers. This means each module that supports ARTI needs to be compiled with debug information, and the

ARTI introduces new hooks. In order to use them, they shall be incorporated into the module's C code. Either they are put therein statically, or they have to be configured.

Tracing internal events is very time critical. ARTI focuses on the solutions with the least impact on timing (in some cases with no timing overhead at all), but this depends on the hardware capabilities of the ECU and the tools. ARTI provides examples that describe the possibilities for tracing, depending on the available hardware and software

8 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-8-0"></span>**5 Dependencies to other modules**

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

As shown in figure [1.1,](#page-4-1) ARTI consists of these functional elements:

format, whereas this format is beyond AUTOSAR and defined elsewhere.

the module behavior as little as possible – ideally not at all.

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

The "ARTI Module Description" is intended to be emitted as an ARXML file. Additional files, such as the "project ARTI file" or "ARTI trace file" may be stored in another file

ARTI is not a traditional software module that creates code and changes the system behavior. Instead ARTI is explicitly designed to *not* affect the overall system behavior. Especially the generation and export of the ARTI module description is intended to not influence the module that generates the ARTI export; ARTI should export information that is already internally available. The exported information will then be post-processed and used by further debugging and tracing tools. However, it might be necessary to introduce some special variables or functions to be able to generate requested information. While this causes some slight impact to the code, it is again the intention not to change the overall behavior of the module using ARTI. The same applies to the hooks: while the hooks itself may have some slight impact on the code base and while the hook implementation (done by the tools consuming ARTI) may have some impact on the timing and on the program flow, it is the intention of ARTI to change

ARTI must be applicable "on the road" – this obviously comes with high safety requirements regarding the implementation of the hooks since e.g. some of the ARTI hooks will be executed in the context of the OS. Special care has to be taken in a multi-core

9 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-8-1"></span>**6 Requirements Tracing**

<span id="page-8-2"></span>**7 Functional specification**

• ARTI module description

context.

• ARTI hook implementations

...

If the implementation of the hooks cannot guarantee safe execution, the ECU must not be used "on the road". "On the road" here refers to situations where the operation or

An "ARTI Module Description" is an ARXML file that contains detailed information

A Constant defines a constant value that is specific to this application or environment. E.g. the number of CPUs used in an ECU could be defined as a constant. Constants are used by a debugger to know about the configuration, or to display

Constants are referred to by an object information (see "Object Information" in

An Expression defines how a specific value can be accessed on the target by a debugger to display the current state of the application. Expressions are like C expressions but limited so that they can be evaluated statically. Hence only accesses to global variables are allowed, and only unary, binary and trinary oparators are allowed. Especially accesses to local variables and calls to functions are

Expressions are referred to by an object information (see "Object Information" in chapter [7.1\)](#page-9-0) and are used to define the evaluation of parameter values therein. An Expression is represented by the container ArtiExpression (see chap-

Hook definitions contain information about which hooks are present in the module and how they look like. These hook definitions are used to create the hook

A Hook definition is represented by the container ArtiHook (see chapter [10.7.3\)](#page-53-0).

Objects within a module (e.g. an "OsTask") get an own representation in the ARTI module description. The object information contains references to the original object as well as references to the expressions and hooks used for this object. All objects of a specific kind are collected in a container. The detailed layout of

ARTI is able to define objects that should show up in a debugger or when tracing, even if those are not standard AUTOSAR objects (e.g. user defined, or additional

10 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

implementation and to trace the information defined by the hook.

an object within a specific module is defined in the according SWS.

OS features like semaphores). See chapter [10.3.](#page-29-0)

not allowed. See Appendix [C](#page-78-0) for a full syntax specification of Expressions.

A Constant is represented by the container ArtiConstant (see chapter [10.7.1\)](#page-51-0).

chapter [7.1\)](#page-9-0) and are only meaningful in the context of an object.

malfunction might cause danger to persons or property.

about a specific module (e.g. OS, RTE, etc.). In particular, this is:

<span id="page-9-0"></span>**7.1 ARTI Module Description**

the value in a convenient way.

• Constants

• Expressions

ter [10.7.2\)](#page-52-0).

• Hook definitions

• Object information

• Generic components

The ARTI hook implementations are generated by a tool that consumes the ARTI de-

This file contains all macros that are used in the modules supporting ARTI to instrument certain events. It may also contain the implementation of the macro,

This file contains the actual implementation of each macro, if it is not empty or

All events that are not active will be mapped to an empty macro definition. All events that are active will be expanded to the implementation of the instrumentation. The actual implementation depends on the hardware and software capabilities of the tracing tool. Thus, it depends on the used tracing tool, how the macros are implemented. ARTI

ARTI support for OS is specified in [\[2,](#page-7-7) SWS OS, chapter 7.16 "ARTI Debug Information"] and [\[2,](#page-7-7) SWS OS, chapter 7.17 "ARTI Hook Macros"]. It is related to the applica-

The ARTI RTE VFB trace client is designed to adapt the VFB tracing mechanism to the ARTI trace. The VFB tracing mechanism provides hooks including parameters for tracing while ARTI trace focuses on minimal intrusive trace using the ARTI\_TRACE

The ARTI basic software module implements a trace client of the VFB tracing (see

It configures the RTE to generate the hooks for the trace client. These hooks will be mapped to the ARTI\_TRACE macro with dedicated ARTI trace classes and events.

This mapping is defined in [8.6.2.5.](#page-24-0) Arti supports only a subset of the RTE VFB trace

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Start

11 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

shall provide examples for standard ways of tracing in hardware or software.

tion note described in [\[2,](#page-7-7) SWS OS, chapter 12.8 , "Debug support"].

AUTOSAR\_SWS\_RTE chapter 5.11, "VFB Tracing Reference").

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return

<span id="page-10-0"></span>**7.2 ARTI Hook Implementation**

• ARTI.h

• ARTI.c

macro.

scription files. They are mainly represented by two files:

or may refer to an implementation in ARTI.c.

not implemented in the ARTI.h file.

<span id="page-10-1"></span>**7.3 ARTI OS Implementation**

<span id="page-10-2"></span>**7.4 ARTI RTE VFB Trace Client**

client hooks. So Arti only supports

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Return

The RTE VFB trace client configuration is done in several steps where RTE generator and ARTI module are interacting. Configuration parameters are exchanged in the

1. RTE configuration provides /AUTOSAR/EcucDefs/Rte/RteSwComponentIn-

2. ARTI creates an own VFB trace client called "Arti" and provides the configuration for the trace client using its own /AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient. Within this container all the /AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient/RteVfbTraceFunction (see AUTOSAR\_SWS\_RTE RteVfbTraceFunction) are listed for which the ARTI module requests the hooks to be generated. Here ARTI fills out the value and thus generates a 'wishlist' of tracing

• to enable trace of all schedulable entity hooks: Rte\_Arti\_SchM

• to enable trace of all runnable hooks of a certain component: Rte\_Arti\_Runnable\_MyComponentType where MyComponentType is taken

• to enable trace of a runnable hooks of a certain runnable within a certain component: Rte\_Arti\_Runnable\_MyComponentType\_MyRunnable where MyRunnable is taken from /AUTOSAR/SoftwareTypes/Component-

3. Based on this configuration the RTE generator creates the source files containing the trace hooks. The generated hooks are BSW-MODULE-ENTRY where the

4. ARTI generator creates the final trace client based on the BSW-MODULE-

• generates the header file for the mapping of the VFB trace hooks to ARTI\_TRACE macro. All unused generated hooks are mappend to (void). As part of the mapping, the ARTI module needs to provide a Runnable to

**–** extends the RteInternalBehavior with each arti hook as function marked

Types/<ApplicationSwComponentType>/<SwcInternalBehavior>/<RunnableEntity>

• to enable trace of all runnable hooks: Rte\_Arti\_Runnable

from /AUTOSAR/EcucDefs/Rte/RteSwComponentType

RunnableId mapping (see [8.6.2.5,](#page-24-0) idOf(<reName>)).

with SW-ADDR-METHOD-REF CODE.

• updates the the RTE's BSWMD with the missing information:

12 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-11-0"></span>**7.4.1 RTE VFB Trace Client Configuration**

stance after RTE configuration

a certain hook function. Examples are

FUNCTION-PROTOTYPE-EMITTER is "Arti".

ENTRY's for the ARTI trace client. It

EcuC.

**–** extends the BSW-MODULE-ENTRY of each hook with the correct SW-

**–** add the REQUIRED-ARTIFACTS that implement the hooks to the BSW-

**–** specify the RESOURCE-CONSUMPTION by adding ARTI MEMORY-SECTION that holds the EXECUTABLE-ENTITY-REFS of all hooks and

**<ECUC-CONTAINER-VALUE UUID=**"cd307f8d-8496-421b-a9e8-571463b08250

**<ECUC-CONTAINER-VALUE UUID=**"6de0bb4e-c1ff-4c6c-ae19-3a0f536e7e9e

/AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>** /AUTOSAR/EcucDefs/Rte/RteGeneration/ RteVfbTraceClient/RteVfbTraceFunction

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

13 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER**

**<VALUE>**Rte\_Arti\_Runnable\_ConsumerComponent**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/Rte/RteSwComponentInstance

SERVICE-IMPL-POLICY (MACRO, INLINE or STANDARD).

add the SECTION-NAME-PREFIX for the required artifacts.

1. RTE provides /AUTOSAR/EcucDefs/Rte/RteSwComponentInstance

**<SHORT-NAME>**ConsumerComponent**</SHORT-NAME>**

IMPLEMENTATION.

**</DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE>**

**</DEFINITION-REF> <PARAMETER-VALUES>**

...

**<BSW-MODULE-ENTRY> <SHORT-NAME>**

**>**

**</SHORT-NAME>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**Arti**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

3. Based on this configuration the RTE generator creates the source

5. Compile RTE

...

...

...

...

"**>**

...

"**>**

2. ARTI creates VFB trace client

**Example 7.1**

**BASE=**"Rte\_BSWMD\_BswModuleEntrys"**>**

**BASE=**"Rte\_BSWMD\_BswModuleEntrys"**>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

• extends the RteInternalBehavior with each arti hook

**</SW-ADDR-METHOD-REF>**

**</IMPLEMENTED-ENTRY-REF>**

**</IMPLEMENTED-ENTRY-REF>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

14 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

4. ARTI generator updates the the RTE's BSWMD with the missing information

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-**

**<SW-SERVICE-IMPL-POLICY>**INLINE**</SW-SERVICE-IMPL-POLICY>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL>**

**<IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY"

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>** /AUTOSAR\_MemMap/SwAddrMethods/CODE

**<IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY"

**</BSW-MODULE-ENTRY> <BSW-MODULE-ENTRY> <SHORT-NAME>**

**</SHORT-NAME>**

**>**

...

...

**</BSW-MODULE-ENTRY>**

**<BSW-CALLED-ENTITY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-CALLED-ENTITY> <BSW-CALLED-ENTITY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-CALLED-ENTITY>**

• extends the BSW-MODULE-ENTRY

**<BSW-MODULE-ENTRY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-MODULE-ENTRY> <BSW-MODULE-ENTRY> <SHORT-NAME>**

**EMITTER>**

...

...

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-**

**<SW-SERVICE-IMPL-POLICY>**INLINE**</SW-SERVICE-IMPL-POLICY>**

**<SHORT-NAME>**Rte\_Hook\_Arti.h**</SHORT-NAME>**

**<CATEGORY>**SWHDR**</CATEGORY>**

**<USAGE>**COMPILE**</USAGE>**

**<SHORT-NAME>**RTE\_Arti\_CODE**</SHORT-NAME>**

Rte/RteInternalBehavior/

Rte/RteInternalBehavior/

**<PREFIX-REF DEST=**"SECTION-NAME-PREFIX"

**</EXECUTABLE-ENTITY-REF>**

**</EXECUTABLE-ENTITY-REF>**

15 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**</EXECUTABLE-ENTITY-REFS>**

**<SHORT-LABEL>**Rte\_Hook\_Arti.h**</SHORT-LABEL>**

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"Rte\_BSWMD\_BswModuleDescriptions"**>**

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"Rte\_BSWMD\_BswModuleDescriptions"**>**

**BASE=**"Rte\_BSWMD\_BswImplementations"**>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<CATEGORY>**MEMMAP**</CATEGORY>**

**<ARTIFACT-DESCRIPTOR>**

**</ARTIFACT-DESCRIPTOR>**

**</DEPENDENCY-ON-ARTIFACT>**

**<EXECUTABLE-ENTITY-REFS>**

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

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<DEPENDENCY-ON-ARTIFACT>**

Rte/ResConsumption/RTE\_Arti

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

16 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<SW-ADDRMETHOD-REF DEST=**"SW-ADDR-METHOD"**>** /AUTOSAR\_MemMap/SwAddrMethods/CODE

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

<span id="page-15-3"></span>**7.5.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-15-4"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-15-5"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

BSW modules.

**</SW-ADDRMETHOD-REF> <SYMBOL>**CODE**</SYMBOL>**

This section lists all imported types used by the API. Even if ARTI does not require new types, some RTE or Component types can be used within the configuration of the hook functions. Therefore ARTI also has the standardized include structure (see

ARTI does not have any functions directly called by Basic Software Scheduler.

There is only one ARTI macro with a set of parameters which define the semantic of the macro. This macro is used by all modules with ARTI trace capabilities, therefore

17 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

In this chapter all interfaces required from other modules are listed.

ARTI based instrumentation can easily be disabled on a global level.

<span id="page-16-0"></span>**8 API specification**

SRS\_BSW\_00447) for modules with service interfaces.

<span id="page-16-1"></span>**8.1 Imported types**

<span id="page-16-2"></span>**8.2 Type definitions**

ARTI does not add any type definitions.

<span id="page-16-3"></span>**8.3 Function definitions**

ARTI does not add any functions.

<span id="page-16-4"></span>**8.4 Callback notifications**

<span id="page-16-5"></span>**8.5 Scheduled functions**

<span id="page-16-6"></span>**8.6 Expected interfaces**

<span id="page-16-7"></span>**8.6.1 Mandatory interfaces**

<span id="page-16-8"></span>**8.6.1.1 ARTI Tracing Macro**

ARTI does not provide any callback functions.

ARTI\_TRACE(\_contextName, \_className, \_instanceName,

time would be very costly especially by means of run-time consumption.

<sup>3</sup> ARTI\_TRACE ## \_ ## \_className ## \_ ## \_instanceName \ <sup>4</sup> ## \_ ## \_eventName ## \_ ## \_contextName \ <sup>5</sup> ( (instanceParameter), (eventParameter) )

**\_contextName** Token, literal text, name of the context. One of the following:

**SPRVSR** indicating that the called hook may disable interrupts

**USER** indicating the called hook cannot disable interrupts

The parameters that are marked as *token, literal text* can't be:

<sup>1</sup> #define ARTI\_TRACE( \_contextName, \_className, \_instanceName, \

<sup>2</sup> instanceParameter, \_eventName, eventParameter) \

Such an implementation will generate one hook for all the possible combinations of \_contextName, \_className, \_instanceName and \_eventName and pass parameters instanceParameter and eventParameter at run-time only. The parameters' mean-

**NOSUSP** indicating that the hook gets called in a context where interrupts are

**\_className** Token, literal text, name of the class of macros. Classes can be one of

**instanceParameter** Index [uint32] 0..4294967295 of the instance of a particular

**\_eventName** Token, literal text, name of the event as defined for a particular class (e.g.

**eventParameter** A [uint32] 0..4294967295 value as an argument to an event (e.g.

All modules which shall support ARTI tracing shall add calls to this macro with the

18 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

the predefined classes (e.g. AR\_CP\_OS\_TASK) or user defined. The predefined classes are specified in the SWS of the according BSW module (e.g. SWS\_OS).

\_className and \_instanceName, the index should start with 0 and be consecu-

Here is a possible implementation of the generic ARTI\_TRACE macro:

Some of the parameters come as tokens (literal text) rather than as symbolic identifiers. This allows a macro definition to concatenate these parameters to more specific and efficient macros. Passing and evaluating all parameters as symbolic identifiers at run-

instanceParameter, \_eventName, eventParameter)

ings are described in the following.

**\_instanceName** Name of an instance

tive.

OsTask\_Start).

module specific parameters.

Task Index).

• C macros

• variables

disabled

These parameters are meant to be subject of *token concatenation* by the C preprocessor or the trace tool provider (provider of *ARTI.h*) chooses to map these tokens to

**1 OS on 2 cores** the OS short name is *OsA*, the OS manages three physical CPU

**2 OSs on 1 physical core** the OS short names are *OsA* and *OsB*, both run on the

**2 OSs on 4 cores** the OS short names are *OsA* and *OsB* each OS manages two

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 1, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 1 \*/

*OsB* each OS manages two virtual CPU cores (e.g. Hypervisor manages the

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1 \*/

19 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**2 OSs, 2 virtual cores each and 3 physical cores** the OS short names are *OsA* and

• constants

Examples:

cores.

• enumerations

symbols within *ARTI.h* depending on the trace tool.

same physical CPU core (e.g. Hypervisor)

physical CPU cores.

three physical CPU cores).

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 1, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(SPRVSR, AMODULE, AModule1, 0, Thing\_Start, 123);

This section defines all interfaces, which are required to fulfill an optional functionality

A stopwatch can be used to time between two user defined points in an application. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_STOPWATCH anywhere in the code. An arbitrary number of stopwatches are supported by using different instance names (\_instanceName). Please note that the trace

The trace tool shall at least consider the time between the first Start event and the first Stop event in a given sequence and doesn't need to consider nested Start and

Only events in **bold** are considered, time is calculated between *1 and 3* and *5 and 6*.

20 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

tool provider might put limits on the number of active stopwatches.

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter);

**AMODULE, a user defined class** with a single instance called AModule1.

<span id="page-19-0"></span>**8.6.2 Optional interfaces**

<span id="page-19-1"></span>**8.6.2.1 ARTI Generic Stopwatch**

2. Start (ignored, already started)

4. Stop (ignored, no matching START)

of the module.

Stop events. E.g.

1. **Start**

3. **Stop**

5. **Start**

6. **Stop**

**ARTI\_TRACE Parameters**

*Parameter Type Description*

<span id="page-20-0"></span>**8.6.2.2 ARTI Generic Dataflow Stopwatch**

1. Write (ignored as it gets overwritten in 2)

6. Read (ignored, if only consider min and max)

4 and 7 yields the **max** data age time for the second sequence.

**Example 8.1**

stopwatches.

2. **Write**

3. **Read**

4. **Write**

5. **Read** (min)

7. **Read** (max)

Write and Read events. E.g.

\_className Token, literal text USER\_STOPWATCH

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro"

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

<sup>1</sup> ARTI\_TRACE(USER, USER\_STOPWATCH, myStopwatch, 0, Start, 0); <sup>2</sup> ARTI\_TRACE(USER, USER\_STOPWATCH, myStopwatch, 0, Stop, 0);

A dataflow stopwatch can be used to time between *write* and *read* accesses to a given variable. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_DATAFLOW\_STOPWATCH anywhere in the code. An arbitrary number of dataflow stopwatches are supported by using different instance names (\_instanceName). Please note that the trace tool provider might put limits on the number of active dataflow

The trace tool shall at least consider the time between the last Write event, the first Read and the last Read event in a given sequence and doesn't need to consider nested

Only events in **bold** are considered, time is calculated between *2 and 3* and *4 and 5/7*. The time between 4 and the 5 yields the **min** data age time, likewise the time between

21 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

\_instanceName Token, literal text value that identifies the instance of the

\_eventName Token, literal text value that identifies the event of the timer, one

stopwatch

of Start or Stop

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParame-

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro" \_className Token, literal text USER\_DATAFLOW\_STOPWATCH

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

\_instanceName Token, literal text value that identifies the instance of the

\_eventName Token, literal text value that identifies the event of the timer, one

<sup>1</sup> ARTI\_TRACE(USER, USER\_DATAFLOW\_STOPWATCH, myDataflowStopwatch, 0, Write

<sup>5</sup> ARTI\_TRACE(USER, USER\_DATAFLOW\_STOPWATCH, myDataFlowStopwatch, 0, Read,

A *datapoint* provides the possibility to record different values at user defined locations in the code. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_DATAPOINT anywhere in the code. An arbitrary number of data points are supported by using different instance names (\_instanceName). Please note that the trace tool provider might put limits on the number of active data points. There are predefined event names (\_eventName) for different data types as defined by AUTOSAR (see AUTOSAR\_SWS\_PlatformTypes, e.g. UINT32) this information might be used by the

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParame-

22 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

dataflow stopwatch

of Write or Read

**ARTI\_TRACE Parameters**

**Example 8.2**

<sup>3</sup> ...

, 0); <sup>2</sup> myVariable = 1;

0);

**ARTI\_TRACE Parameters**

<sup>4</sup> uint32 temp = myVariable;

<span id="page-21-0"></span>**8.6.2.3 ARTI Generic Datapoint**

trace tool for optimized storage and visualization.

ter, \_eventName, eventParameter);

ter, \_eventName, eventParameter);

*Parameter Type Description*

shall be one of the following:

• BOOLEAN

• UINT8

• UINT16

• UINT32

• SINT8

• SINT16

• SINT32

• FLOAT32

*Parameter Type Description*

**Example 8.3**

<span id="page-22-0"></span>**8.6.2.4 ARTI Category 1 Interrupts**

\_className Token, literal text USER\_DATAPOINT

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro"

instanceParameter uint32 Not used, should be set to 0

\_instanceName Token, literal text value that identifies the instance of the data

\_eventName Token, literal text value that identifies the event of the data point,

eventParameter uint32 Value that shall be recorded by the event (up to

<sup>1</sup> ARTI\_TRACE(USER, USER\_DATAPOINT, myDatapoint0, 0, UINT32, 2ul); <sup>2</sup> ARTI\_TRACE(USER, USER\_DATAPOINT, myDatapoint1, 0, SINT8, s8\_Data);

ARTI needs to trace all states of category 1 interrupts and all its state transitions. For some timing parameters (e.g. the interrupt pending time), the simple interrupt start/stop is not enough. Tools evaluating the timings need to reconstruct a more complex state diagram by calculating the transitions from history. To be compatible to standard software, AR\_CP\_ARTI\_CAT1ISR refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated (limited trace buffers). This state diagram is then handled with the class AR\_CP\_ARTIEXT\_CAT1ISR. If possible, the second state machine is to be preferred.

23 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

32-bits)

point

The class AR\_CP\_ARTI\_CAT1ISR contains events allowing the tracing of catecory

**Figure 8.1: ARTI CAT1ISR state machine**

*Name Transition Event Name*

Start Inactive -> Running OsCat1Isr\_Start Stop Running -> Inactive OsCat1Isr\_Stop

The class AR\_CP\_ARTIEXT\_CAT1ISR contains events allowing the tracing of cate-

**Figure 8.2: ARTI EXT CAT1ISR state machine**

*ARTI OS* Inactive Inactive Activated Inactive Running Running Preempted Running

24 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

The following state diagram shows the state machine as used by ARTI:

The following state diagram shows the states and transitions:

**AR\_CP\_ARTI\_CAT1ISR** :

Transitions used by ARTI:

**AR\_CP\_ARTIEXT\_CAT1ISR** :

States used by ARTI:

cory 1 interrupts with an enhanced state model.

1 interrupts.

Cat1Isr\_Activate

*Name Transition Event Name*

ARTI macros of the classes AR\_CP\_ARTI\_CAT1ISR and AR\_CP\_ARTIEXT\_CAT1ISR do

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_ARTI\_CAT1ISR, <OS Short Name>, <Core

<sup>2</sup> ARTI\_TRACE(\_contextName, AR\_CP\_ARTIEXT\_CAT1ISR, <OS Short Name>, <Core

The <Core Index> for any event shall represent the core index where the corresponding

The RTE Trace events are mapped to the following ARTI\_TRACE classes. This mapping

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Start

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Return

Index>, <Event Name>, <Cat1Isr Index>)

Index>, <Event Name>, <Cat1Isr Index>)

The <Event Name> should follow the transition table above.

**Runnable Entity Trace Events:** AR\_CP\_RTE\_RUNNABLE

**8.6.2.5.1 Trace Class – AR\_CP\_RTE\_RUNNABLE**

<sup>2</sup> [const\_Rte\_CDS\_<cts>\_ptr]) \\

<sup>3</sup> ARTI\_TRACE( NOSUSP, \\

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return

**BSW Schedulable Entities Trace Events:** AR\_CP\_SCHM\_SCHEDULABLE

<sup>1</sup> #define Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start( \\

25 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

The <Cat1Isr Index> shall be a numeric identifier of the Cat1Isr.

Start Activated -> Running OsCat1Isr\_Start Preempt Running -> Preempted OsCat1Isr\_Preempt Resume Preempted -> Running OsCat1Isr\_Resume Stop Running -> Inactive OsCat1Isr\_Stop

Activate Inactive -> Activated Os-

Transitions used by ARTI:

compile the following template:

Cat1Isr is scheduled on.

<span id="page-24-0"></span>**8.6.2.5 ARTI RTE VFB Trace Client**

will be generated by the ARTI module.

**Runnable Entity** Invocation

<sup>4</sup> AR\_CP\_RTE\_RUNNABLE, \\ <sup>5</sup> shortNameOf(<cts>), \\

<sup>2</sup> [const\_Rte\_CDS\_<cts>\_ptr]) \\

*Parameter Type Description*

\_className Token, literal text AR\_CP\_RTE\_RUNNABLE

\_instanceName Token, literal text Is the short name of the <cts>, the

<sup>4</sup> AR\_CP\_RTE\_RUNNABLE, \\ <sup>5</sup> shortNameOf(<cts>), \\

<sup>3</sup> ARTI\_TRACE( NOSUSP, \\

type the mapping is created.

element in question.

by the hook descriptions.

**Runnable Entity** Termination

<sup>6</sup> [const\_Rte\_CDS\_<cts>\_ptr]|0, \\ <sup>7</sup> RteRunnable\_Start, idOf(<reName>) )

<sup>6</sup> [const\_Rte\_CDS\_<cts>\_ptr]|0, \\ <sup>7</sup> RteRunnable\_Return, idOf(<reName>) )

**<cts>** Specifies the component type that is emitted by the RTE. For each component

**<reName>** is the name of the runnable entity. For each name the mapping is created.

**shortNameOf()** is a hint of the ARTI module the extract use the short name of the

**idOf()** is a function of the ARTI module to create an 32-bit ID out of an element. This

**[** ] are optional parameters issued by the RTE. If they do exist then they have to be used. If they do not exist they will be replaced by 0 in the ARTI\_TRACE macro.

\_contextName Token, literal text see [8.6.1.1](#page-16-8) usually this is USER for runnables.

instanceParameter uint32 Is used in case of multiple instanciation. In this

\_eventName Token, literal text value that identifies the event type of the

eventParameter uint32 represents the ID of the <reName>, the ID of

26 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

component type symbol of the AtomicSwComponentType

• RteRunnable\_Start

• RteRunnable\_Return

Runnable Entitiy

ARTI module.

case the instance handle as specified in the RTE VFB trace client is used. If single instanciation is used this parameter is 0.

the runnable entity which is generated by the

mapping will also be stored in a type map within ArtiValues and will be referenced

<sup>1</sup> #define Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return( \\

**8.6.2.5.2 Trace Class – AR\_CP\_SCHM\_SCHEDULABLE**

<sup>3</sup> AR\_CP\_SCHM\_SCHEDULABLE, \\

<sup>3</sup> AR\_CP\_SCHM\_SCHEDULABLE, \\

<sup>5</sup> idOf([<vi>\_<ai>])|0, \\ <sup>6</sup> SchMSchedulable\_Return, \\

<sup>7</sup> idOf(<entityName>) )

*Parameter Type Description*

<sup>5</sup> idOf([<vi>\_<ai>])|0, \\ <sup>6</sup> SchMSchedulable\_Start, \\ <sup>7</sup> idOf(<entityName>) )

<sup>1</sup> #define SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>

<sup>1</sup> #define SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>

**idOf()** is a function of the ARTI module to create an 32-bit ID out of an element. This

**[** ] are optional parameters issued by the RTE. If they do exist then they have to be used. If they do not exist they will be replaced by 0 in the ARTI\_TRACE macro.

\_instanceName Token, literal text The <bsnp>, the BSW Scheduler Name Prefix

instanceParameter uint32 Is used when vendorId and vendorApiInfix of

\_eventName Token, literal text value that identifies the event type of the

eventParameter uint32 represents the ID of the <entityName>, the

27 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

\_contextName Token, literal text see [8.6.1.1](#page-16-8) usually this is NOSUSP for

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

**BSW Schedulable Entities** Invocation

\_Start() \\

**BSW Schedulable Entities** Termination

\_Return() \\ <sup>2</sup> ARTI\_TRACE( NOSUSP, \\

by the hook descriptions.

<sup>4</sup> <bsnp>, \\

<sup>2</sup> ARTI\_TRACE( NOSUSP, \\

<sup>4</sup> <bsnp>, \\

AR\_CP\_VOID is used to map VFB tracing hooks that are not used by ARTI. Expanding ARTI\_TRACE with trace class AR\_CP\_VOID should result in empty statement that results

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-28-0) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-28-1) specifies the structure (containers) and the parameters used by the ARTI containers defined in chapters [10.3](#page-29-0) and in the SWS documents of other modules.

Chapter [10.3](#page-29-0) specifies the structure (containers) and the parameters of generic (i.e.

28 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

intend to leave Chapter [10.1](#page-28-0) in the specification to guarantee comprehension.

AR\_CP\_VOID.

\_contextName Token, literal text see [8.6.1.1](#page-16-8) this should be USER for

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

**8.6.2.5.3 Trace Class – AR\_CP\_VOID**

<span id="page-27-0"></span>**8.6.3 Configurable interfaces**

<span id="page-27-1"></span>**8.7 Service Interfaces**

Not applicable yet.

<span id="page-27-2"></span>**9 Sequence diagrams**

vendor or user specific) ARTI objects.

ARTI does not define configurable interfaces.

ARTI does not provide any service interfaces.

<span id="page-27-3"></span>**10 Configuration specification**

*Parameter Type Description*

\_className Token, literal text AR\_CP\_VOID \_instanceName Token, literal text Not used, set to ""

\_eventName Token, literal text Not used, set to ""

in no code at all.

Chapter [10.8](#page-66-0) specifies published information of ARTI.

Arti: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-28-0"></span>**10.1 How to read this chapter**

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

SWS\_BSWGeneral.

<span id="page-28-1"></span>**10.2 ARTI Parameters**

Containers and parameters that are related to the OS module are specified in

For details refer to the chapter 10.1 "Introduction to configuration specification" in

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiGeneric: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiHardware: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+container

**Figure 10.1: Arti Ecuc Module Definition Class Diagram**

**Module Description** The Arti Module serves as a superordinate container collecting all

[ArtiGeneric](#page-29-1) 0..1 The ArtiGeneric container contains definitions for

ArtiHardware 0..1 The ArtiHardware container contains ARTI extensions

29 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-28-2"></span>information and parameters concerning ARTI.

AUTOSAR module.

to the EcucHardware module.

+container

+container

+container

ArtiRte: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

generic objects, i.e. not belonging to a standard

SWS\_OS, chapter "Containers and configuration parameters for ARTI".

for ARTI that are filled by the generators (OS, RTE, ...)

ARTI that are filled by the generators RTE.

ArtiGenericComponentClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiGenericComponentInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

0..\* The class definition describes the layout of the object

0..\* The instance definition describes a specific instantiated

(similar to a "class" definition in C).

**Container Name Multiplicity Scope / Dependency**

ArtiGeneric: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-29-0"></span>**10.3 ARTI Generic Container**

**SWS Item** [ECUC\_Arti\_00042]

false

**Container Name Multiplicity Scope / Dependency**

Examplary Values of the ArtiGeneric Container

**Container Name** ArtiGeneric

**Parent Container** [Arti](#page-28-2)

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[ArtiGenericComponent](#page-31-1)

[ArtiGenericComponent](#page-34-1)

**<AUTOSAR>**

**<AR-PACKAGES>**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

[Class](#page-31-1)

[Instance](#page-34-1)

**Example 10.1**

ArtiOs 0..1 The ArtiOs container contains ARTI extensions to the

[ArtiRte](#page-41-1) 0..1 The ArtiRte Container contains all parameters for

**Tags:**

[ArtiValues](#page-49-1) 0..\* The ArtiValues container collects all parameter values

<span id="page-29-1"></span>+subContainer

**Figure 10.2: ArtiGeneric Ecuc Module Definition Class Diagram**

**Description** The ArtiGeneric container contains definitions for generic objects, i.e. not belonging to a standard AUTOSAR module.

> **Link time** – **Post-build time** –

> > object.

30 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X All Variants

+subContainer

atp.Status=draft

EcucDefs/Os module.

**<AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**Vendor1**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**NAME>**

**NAME>**

**NAME>**

**NAME>**

**>**

**<...>**

**<...>**

**<...>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

/ArtiGeneric**</DEFINITION-REF>**

**<SHORT-NAME>**Vendor1ArtiGeneric**</SHORT-NAME>**

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

AUTOSAR/EcucDefs/Arti/ArtiGeneric/

31 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME**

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

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

ArtiGenericComponentClass**</DEFINITION-REF>**

ArtiGenericComponentClass**</DEFINITION-REF>**

ArtiGenericComponentClass**</DEFINITION-REF>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

<span id="page-31-1"></span>"class" definition in C).

**Description** The class definition describes the layout of the object (similar to a

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentClassName [ECUC\_Arti\_00044]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-31-2"></span>0..\* Parameter definition of a class.

32 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**<...>**

<span id="page-31-0"></span>**10.3.1 ArtiGenericComponentClass**

**Parent Container** [ArtiGeneric](#page-29-1)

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

**Included Containers**

[ArtiGenericComponent](#page-31-2) [ClassParameter](#page-31-2)

**Post-Build Variant**

**Multiplicity**

**SWS Item** [ECUC\_Arti\_00043]

**Container Name** ArtiGenericComponentClass

false

**Parent Container** [ArtiGenericComponentClass](#page-31-1)

false

**Container Name Multiplicity Scope / Dependency**

**Container Name** ArtiGenericComponentClassParameter

**Description** Name of the class.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Arti\_00045]

**Parent Container** [ArtiGenericComponentClass](#page-31-1) **Description** Parameter definition of a class.

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

33 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Description** Refers to a parameter type to interpret the parameter value.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

Examplary Value of an ArtiGenericComponentClass Container

**Name** ArtiGenericComponentClassParameterTypeMapRef [ECUC\_Arti\_00053]

**Parent Container** [ArtiGenericComponentClassParameter](#page-31-2)

**Type** Reference to ArtiParameterTypeMap

false

false

**Link time** – **Post-build time** –

**Parent Container** [ArtiGenericComponentClassParameter](#page-31-2)

false

**Description** Name of the parameter.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Example 10.2**

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** ArtiGenericComponentClassParameterName [ECUC\_Arti\_00046]

**Multiplicity**

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

> Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassName**</DEFINITION-REF>**

**<SHORT-NAME>**AMODULE\_RUNNINGTHING**</SHORT-NAME>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

34 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<SHORT-NAME>**AMOULE\_THINGSTART**</SHORT-NAME>**

EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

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

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AMODULE**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**<VALUE>**Running Thing**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**RUNNINGTHING**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti

/Arti/ArtiGeneric/ArtiGenericComponentClass/

/ArtiParameterTypeMap\_ThingStart**</VALUE-REF>**

ArtiGenericComponentClassParameterTypeMapRef**</**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

**Description** The instance definition describes a specific instantiated object.

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentInstanceName [ECUC\_Arti\_00050]

**Pre-compile time** X All Variants

35 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**DEFINITION-REF> <VALUE>**Thing start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**THING\_START**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-34-0"></span>**10.3.2 ArtiGenericComponentInstance**

**SWS Item** [ECUC\_Arti\_00049]

**Parent Container** [ArtiGeneric](#page-29-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value**

**Container Name** ArtiGenericComponentInstance

<span id="page-34-1"></span>false

**Parent Container** [ArtiGenericComponentInstance](#page-34-1)

**Description** Name of the instance.

**Type** EcucStringParamDef

**Regular Expression Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Arti\_00051]

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[ArtiGenericComponent](#page-35-0) [InstanceParameter](#page-35-0)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

false

**Parent Container** [ArtiGenericComponentInstance](#page-34-1)

false

**Container Name Multiplicity Scope / Dependency**

**Container Name** ArtiGenericComponentInstanceParameter

**Parent Container** [ArtiGenericComponentInstance](#page-34-1) **Description** Parameter definition of an instance.

false

**Type** Reference to ArtiGenericComponentClass

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-35-0"></span>0..\* Parameter definition of an instance.

**Pre-compile time** X All Variants

36 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentInstanceClassRef [ECUC\_Arti\_00048]

**Description** Refers to a ArtGenericClass of which this object is instantiated.

**Link time** – **Post-build time** –

**Value**

**Class**

**Name** ArtiGenericComponentInstanceParameterClassParameterRef

**Description** Refers to an ArtiGenericComponentClassParameter that defines this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Refers to an ArtiConstant that represents the value of this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Refers to an ArtiExpression that evaluates the value of this parameter.

37 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentInstanceParameterExpressionRef

[ECUC\_Arti\_00041] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-35-0)

**Type** Reference to ArtiExpression

false

[ECUC\_Arti\_00047] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-35-0)

**Type** Reference to ArtiGenericComponentClassParameter

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentInstanceParameterConstantRef [ECUC\_Arti\_00040] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-35-0)

parameter.

false

false

**Multiplicity** 0..\*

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

**Post-Build Variant**

**Multiplicity**

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 0..1

**Type** Reference to ArtiConstant

false

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Example 10.3**

**No Included Containers**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AModule1**</VALUE>**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 0..1

**Type** Reference to ArtiHook

false

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiGenericComponentInstance\_AModule1**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance**</**

> Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceName**</DEFINITION-REF>**

38 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

Examplary Value of an ArtiGenericComponentInstance Container

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentInstanceParameterHookRef [ECUC\_Arti\_00052] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-35-0) **Description** Refers to a hook that records this parameter.

**Value**

**Class**

**Multiplicity**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentInstanceClassRef**</DEFINITION-REF>**

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE**</VALUE**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterExpressionRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiExpression\_ArtiGeneric\_AModule1\_RunningThing**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterClassParameterRef**<**

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE/

Arti/ArtiGeneric/ArtiGenericComponentInstance/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<SHORT-NAME>**AModule1\_RUNNINGTHING**</SHORT-NAME>**

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

AMODULE\_RUNNINGTHING**</VALUE-REF>**

39 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**/DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**-REF>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

ArtiHardwareCoreClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiHardwareCoreInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Figure 10.3: ArtiHardware Ecuc Module Definition Class Diagram**

40 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

+subContainer

<span id="page-39-0"></span>**10.4 ARTI Hardware Container**

ArtiHardware: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

The ArtiHardware container is specified in SWS\_OS.

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiOsInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOsClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

ArtiOsTaskClass: EcucParamConfContainerDef lowerMultiplicity = 0

ArtiOsIsrClass: EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

+subContainer

+subContainer

The ArtiOs container is specified in SWS\_OS.

+subContainer

+subContainer

+subContainer

EcucParamConfContainerDef lowerMultiplicity = 0

**Figure 10.4: ArtiOs Ecuc Module Definition Class Diagram**

41 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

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

upperMultiplicity = \* ArtiOsMessageContainerClass:

<span id="page-40-0"></span>**10.5 ARTI Os Container**

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiHook: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-41-0"></span>**10.6 ARTI Rte Container**

Arti: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRte: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

ArtiRteHookRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = \*

ArtiRteRunnableClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRteRunnableInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRteSchedulableClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+reference

+subContainer

**Tags:**

false

**SWS Item** [ECUC\_Arti\_00158]

**Container Name** ArtiRte **Parent Container** [Arti](#page-28-2)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-41-1"></span>ArtiRteSchedulableInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.5: ArtiRte Ecuc Module Definition Class Diagram**

**Description** The ArtiRte Container contains all parameters for ARTI that are filled

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

by the generators RTE.

**Post-build time** –

42 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

extending the BswM RunnableEntity.

0..1 Represents an instance of an ArtiRteSchedulable object, extending the Rte Schedulable Entity.

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Post-build time** –

[ArtiRteRunnableClass](#page-42-1) 0..1 Contains the layout of an ArtiRteRunnable object.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

[ArtiRteSchedulableClass](#page-46-1) 0..1 Contains the layout of an ArtiRteSchedulable object.

atp.Status=draft [ArtiRteRunnableInstance](#page-44-1) 0..1 Represents an instance of an ArtiRteRunnable object,

atp.Status=draft

atp.Status=draft

<span id="page-42-1"></span>atp.Status=draft

43 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Name** ArtiRteHookRef [ECUC\_Arti\_00159]

**Tags:**

false

false

**Container Name Multiplicity Scope / Dependency**

**Type** Reference to ArtiHook

**Description** Refers to an arti hook which is called by the RTE.

atp.Status=draft

**Parent Container** [ArtiRte](#page-41-1)

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Included Containers**

[ArtiRteSchedulable](#page-47-1)

<span id="page-42-0"></span>**10.6.1 ArtiRteRunnableClass**

**Parent Container** [ArtiRte](#page-41-1)

**SWS Item** [ECUC\_Arti\_00160] **Container Name** ArtiRteRunnableClass

[Instance](#page-47-1)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

ArtiRteRunnableIdRef in ArtiRteRunnableEntityInstances. This

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Description** Contains the layout of an ArtiRteRunnable object.

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiRteRunnableClass.

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectClassParameter that declares the attribute

attribute specifies the idOf(reName) mapping.

44 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Name** ArtiRteRunnableClassGenericComponentClassRef [ECUC\_Arti\_00164]

atp.Status=draft

**Tags:**

false

**Parent Container** [ArtiRteRunnableClass](#page-42-1)

**Tags:**

false

false

atp.Status=draft

**Type** Reference to ArtiGenericComponentClass

**Name** ArtiRteRunnableIdRef [ECUC\_Arti\_00165]

atp.Status=draft

**Type** Reference to ArtiObjectClassParameter

**Tags:**

false

**Parent Container** [ArtiRteRunnableClass](#page-42-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Description** Represents an instance of an ArtiRteRunnable object, extending the

<span id="page-44-1"></span>BswM RunnableEntity.

**Post-build time** –

**Post-build time** –

45 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Description** Specifies the symbol / function name that implements the runnable.

**Name** ArtiRteRunnableInstanceSymbol [ECUC\_Arti\_00166]

atp.Status=draft

**Tags:**

false

**Parent Container** [ArtiRteRunnableInstance](#page-44-1)

**Type** EcucStringParamDef

**Tags:**

false

false

atp.Status=draft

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

<span id="page-44-0"></span>**10.6.2 ArtiRteRunnableInstance**

**Parent Container** [ArtiRte](#page-41-1)

**SWS Item** [ECUC\_Arti\_00161] **Container Name** ArtiRteRunnableInstance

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

**Post-build time** –

**Post-build time** –

**Name** ArtiRteRunnableInstanceGenericComponentInstanceRef

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiRteRunnableInstance.

**Post-build time** –

**Post-build time** –

46 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[ECUC\_Arti\_00168]

atp.Status=draft

**Type** Reference to ArtiGenericComponentInstance

**Name** ArtiRteRunnableInstanceBswRef [ECUC\_Arti\_00167]

**Description** Refers to an Rte Runnable that is beeing extended.

atp.Status=draft

**Type** Foreign reference to RUNNABLE-ENTITY

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiRteRunnableInstance](#page-44-1)

**Tags:**

false

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiRteRunnableInstance](#page-44-1)

**Tags:**

false

false

**Class**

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

<span id="page-46-0"></span>**10.6.3 ArtiRteSchedulableClass**

**Parent Container** [ArtiRte](#page-41-1)

**SWS Item** [ECUC\_Arti\_00162] **Container Name** ArtiRteSchedulableClass

**Description** Contains the layout of an ArtiRteSchedulable object.

**Post-build time** –

**Name** ArtiRteSchedulableClassGenericComponentClassRef [ECUC\_Arti\_00169]

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiRteSchedulableClass.

**Post-build time** –

**Post-build time** –

47 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

atp.Status=draft

<span id="page-46-1"></span>**Tags:**

false

**Parent Container** [ArtiRteSchedulableClass](#page-46-1)

**Tags:**

false

false

atp.Status=draft

**Type** Reference to ArtiGenericComponentClass

ArtiRteSchmEntityIdRef in ArtiRteSchedulableInstances. This attribute

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Name** ArtiRteSchedulableIdRef [ECUC\_Arti\_00170]

atp.Status=draft

**Type** Reference to ArtiObjectClassParameter

**Description** Refers to the ArtiObjectClassParameter that declares the attribute

**Post-build time** –

**Description** Represents an instance of an ArtiRteSchedulable object, extending the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

<span id="page-47-1"></span>Rte Schedulable Entity.

**Post-build time** –

**Name** ArtiRteSchedulableInstanceSymbol [ECUC\_Arti\_00171]

**Description** Specifies the symbol / function name that implements the schedulable.

48 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

atp.Status=draft

specifies the idOf(entityName) mapping.

**Parent Container** [ArtiRteSchedulableClass](#page-46-1)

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

**No Included Containers**

<span id="page-47-0"></span>**10.6.4 ArtiRteSchedulableInstance**

**Parent Container** [ArtiRte](#page-41-1)

**SWS Item** [ECUC\_Arti\_00163]

**Container Name** ArtiRteSchedulableInstance

**Tags:**

false

**Parent Container** [ArtiRteSchedulableInstance](#page-47-1)

**Type** EcucStringParamDef

**Tags:**

atp.Status=draft

**Value**

**Class**

**Tags:**

false

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Post-build time** –

**Name** ArtiRteSchedulableInstanceBswRef [ECUC\_Arti\_00172]

**Description** Refers to an Rte Schedulable that is beeing extended.

**Type** Foreign reference to BSW-SCHEDULABLE-ENITIY

**Post-build time** –

**Post-build time** –

**Name** ArtiRteSchedulableInstanceGenericComponentInstanceRef

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiRteSchedulableInstance.

49 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[ECUC\_Arti\_00173]

atp.Status=draft

**Type** Reference to ArtiGenericComponentInstance

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

**Parent Container** [ArtiRteSchedulableInstance](#page-47-1)

**Tags:**

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiRteSchedulableInstance](#page-47-1)

**Tags:**

false

false

atp.Status=draft

false

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

ArtiExpressionString: EcucStringParamDef

+parameter

+parameter

ArtiConstantString: EcucStringParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

ArtiConstant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiExpression: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiHook: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectClassParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectInstanceParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiParameterTypeMap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-49-1"></span>ArtiStates: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.6: ArtiValues Ecuc Module Definition Class Diagram**

50 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Post-build time** –

**Post-build time** –

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

**SWS Item** [ECUC\_Arti\_00002]

**Container Name** ArtiValues

**Parent Container** [Arti](#page-28-2)

+subContainer

+subContainer

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

<span id="page-49-0"></span>**10.7 ARTI Values Container**

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

false

**Value**

**Class**

**Multiplicity**

can evaluate. This is similar to what is already done in

0..\* This container represents a parameter of an Arti object

0..\* This container represents a parameter of an Arti object

display string and/or an Arti or EcuC object.

**Description** The ArtiValues container collects all parameter values for ARTI that are filled by the generators (OS, RTE, ...)

**Pre-compile time** X All Variants

[ArtiExpression](#page-52-1) 0..\* This container holds a C like expression that a debugger

class definition.

instance. [ArtiParameterTypeMap](#page-60-1) 0..\* A map of key/value pairs to map a parameter value to a

[ArtiStates](#page-65-1) 0..\* This container contains all states of tasks, isrs... that the EcuC uses.

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiConstant**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</SHORT**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiExpression**</DEFINITION-REF>**

51 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ORTI. [ArtiHook](#page-53-1) 0..\* This container represents an ARTI hook that is present in the module.

**Link time** – **Post-build time** –

[ArtiConstant](#page-51-1) 0..\* This container holds a constant value.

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

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[ArtiObjectClass](#page-57-1) [Parameter](#page-57-1)

[Parameter](#page-58-1)

**Example 10.4**

[ArtiObjectInstance](#page-58-1)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

**<...>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**<...>**

<span id="page-51-0"></span>**10.7.1 ArtiConstant**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**REF>**

**SWS Item** [ECUC\_Arti\_00006]

**Container Name** ArtiConstant **Parent Container** [ArtiValues](#page-49-1)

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

<span id="page-51-1"></span>false

**<SHORT-NAME>**

**<SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

ArtiObjectClassParameter\_ArtiHwCore\_CurrentApplication**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiObjectClassParameter**</**

ArtiObjectInstanceParameter\_CurrentApplicationOnCore0**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiObjectInstanceParameter**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-**

**<SHORT-NAME>**ArtiParameterTypeMap\_Core**</SHORT-NAME>**

**Pre-compile time** X All Variants

52 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Name** ArtiConstantString [ECUC\_Arti\_00008]

false

**Description** This is the constant value for a specific parameter.

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiConstant**</DEFINITION-REF>**

**Description** This container holds a C like expression that a debugger can evaluate. This is similar to what is already done in ORTI.

**Pre-compile time** X All Variants

53 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiConstant/ArtiConstantString**</DEFINITION**

**Link time** – **Post-build time** –

**Parent Container** [ArtiConstant](#page-51-1)

**Scope / Dependency** scope: ECU

Examplary Value of an ArtiConstant Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Front**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**-REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00009] **Container Name** ArtiExpression **Parent Container** [ArtiValues](#page-49-1)

<span id="page-52-1"></span>false

<span id="page-52-0"></span>**10.7.2 ArtiExpression**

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

<span id="page-53-1"></span>false

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00012]

**Container Name** ArtiHook **Parent Container** [ArtiValues](#page-49-1)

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

54 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Parent Container** [ArtiExpression](#page-52-1)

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

<span id="page-53-0"></span>**10.7.3 ArtiHook**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Parent Container** [ArtiHook](#page-53-1)

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-53-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-53-1)

**Type** EcucStringParamDef

false

**Multiplicity** 1

**Default Value**

**Value**

**Regular Expression Post-Build Variant**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Type** EcucStringParamDef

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

55 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

name for generic classes.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Refers to a parameter type to interpret the hook event number.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiHookInstanceParameterTypeRef [ECUC\_Arti\_00018]

**Description** Refers to a parameter type to interpret the hook instance number.

56 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Name** ArtiHookEventParameterTypeRef [ECUC\_Arti\_00016]

**Link time** – **Post-build time** –

**Name** ArtiHookInstance [ECUC\_Arti\_00017]

false

**Type** Reference to ArtiParameterTypeMap

false

false

**Type** Reference to ArtiParameterTypeMap

false

**Description** Name of an instance of the (schedule) class.

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-53-1)

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-53-1)

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-53-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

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

**Class**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Example 10.7**

**Scope / Dependency** scope: ECU

Examplary Value of an ArtiHook Container

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**NOSUSP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Vendor1OsCore**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookContext**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventParameterTypeRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiParameterTypeMap\_TaskId**</VALUE-REF>**

57 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Value**

**Class**

**Multiplicity**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiParameterTypeMap\_Core**</VALUE-REF>**

**Description** This container represents a parameter of an Arti object class definition.

**Link time** – **Post-build time** –

**Name** ArtiObjectClassParameterTypeMapRef [ECUC\_Arti\_00028]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Refers to a parameter type to interpret the instance parameter value.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

58 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X All Variants

Arti/ArtiValues/ArtiHook/ArtiHookInstanceParameterTypeRef**</**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-57-0"></span>**10.7.4 ArtiObjectClassParameter**

**Parent Container** [ArtiValues](#page-49-1)

**Post-Build Variant**

**Configuration Class**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Example 10.8**

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_Arti\_00020] **Container Name** ArtiObjectClassParameter

<span id="page-57-1"></span>false

**Parent Container** [ArtiObjectClassParameter](#page-57-1)

**Type** Reference to ArtiParameterTypeMap

false

false

Examplary Value of an ArtiObjectClassParameter Container

**<SHORT-NAME>**ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</SHORT-**

EcucDefs/Arti/ArtiValues/ArtiObjectClassParameter**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiObjectClassParameterDescription**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiObjectClassParameterTypeMapRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Arti/ArtiValues/ArtiObjectClassParameter/

Arti/ArtiValues/ArtiObjectClassParameter/

ArtiParameterTypeMap\_TaskExpr**</VALUE-REF>**

**Description** This container represents a parameter of an Arti object instance.

**Link time** – **Post-build time** –

**Name** ArtiObjectInstanceParameterConstantRef [ECUC\_Arti\_00007]

**Description** Refers to a constant representing the value of this parameter.

59 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X All Variants

**<VALUE>**Current Running AUTOSAR Task**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-58-0"></span>**10.7.5 ArtiObjectInstanceParameter**

**Parent Container** [ArtiValues](#page-49-1)

**Post-Build Variant**

**Configuration Class**

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_Arti\_00021]

**Container Name** ArtiObjectInstanceParameter

**Parent Container** [ArtiObjectInstanceParameter](#page-58-1)

**Type** Reference to ArtiConstant

false

false

<span id="page-58-1"></span>false

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**NAME>**

**REF>**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiObjectInstanceParameterExpressionRef [ECUC\_Arti\_00010]

**Description** Refers to an expression that evaluates the value of this parameter.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiObjectInstanceParameterHookRef [ECUC\_Arti\_00019]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Refers to a hook that records this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

60 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiObjectInstanceParameter](#page-58-1)

**Type** Reference to ArtiExpression

false

false

**Parent Container** [ArtiObjectInstanceParameter](#page-58-1)

false

false

**Type** Reference to ArtiHook

**No Included Containers**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00022] **Container Name** ArtiParameterTypeMap

false

**Container Name Multiplicity Scope / Dependency**

Arti or EcuC object.

**SWS Item** [ECUC\_Arti\_00023]

**Container Name** ArtiParameterTypeMapPair **Parent Container** [ArtiParameterTypeMap](#page-60-1)

<span id="page-60-0"></span>**10.7.6 ArtiParameterTypeMap**

**Parent Container** [ArtiValues](#page-49-1)

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[ArtiParameterTypeMap](#page-60-2)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

[Pair](#page-60-2)

**NAME>**

Examplary Value of an ArtiObjectInstanceParameter Container

**<SHORT-NAME>**ArtiObjectInstanceParameter\_CurrentTaskOnCore0**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiObjectInstanceParameterExpressionRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiObjectInstanceParameter**</**

Arti/ArtiValues/ArtiObjectInstanceParameter/

**Description** A map of key/value pairs to map a parameter value to a display string

**Pre-compile time** X All Variants

**Description** A key/value pair to map a parameter value to a display string and/or an

61 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

1..\* A key/value pair to map a parameter value to a display

<span id="page-60-2"></span>string and/or an Arti or EcuC object.

<span id="page-60-1"></span>and/or an Arti or EcuC object.

**Link time** – **Post-build time** –

**Example 10.9**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Value**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Parent Container** [ArtiParameterTypeMapPair](#page-60-2)

**Type** EcucStringParamDef

**Description** The string to display for the Input value.

false

false

false

**Parent Container** [ArtiParameterTypeMapPair](#page-60-2)

**Type** EcucIntegerParamDef

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

62 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairOutput [ECUC\_Arti\_00026]

When used with Hooks (ArtiHooks), this parameter is mandatory (multiplicity 1) and its value is limited to the range of 0..65535.

When used with Hooks, this parameter may be used to map the values given by "instanceParameter" and/or the "eventParameter" of the

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairInput [ECUC\_Arti\_00024]

**Description** The numerical value given by a parameter to translate.

ARTI\_TRACE macro.

**Multiplicity**

**Multiplicity**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairInputExpressionRef [ECUC\_Arti\_00025]

**Description** Refers to an expression that evaluates to a numerical value to translate.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

63 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiStatesTaskState, OsAppMode, ArtiOsContextInstance, or

stance,ArtiOsIsrInstance,ArtiOsStackInstance,ArtiOsTaskInstance,ArtiStatesTaskState,OsAppMode]

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairOutputRef [ECUC\_Arti\_00027]

**Description** Choice Reference to ArtiOsTaskInstance, ArtiOsIsrInstance,

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

ArtiOsStackInstance.

**Type** Choice reference to [ArtiOsContextIn-

false

false

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiParameterTypeMapPair](#page-60-2)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiParameterTypeMapPair](#page-60-2)

**Type** Reference to ArtiExpression

false

false

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

Examplary Values of an ArtiParameterTypeMap Containers

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskId**</SHORT-NAME>**

**<SHORT-NAME>**TaskHighPrio**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF> <VALUE>**HighPriority**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**ArtiParameterTypeMap\_OsAppMode**</SHORT-NAME>**

**<SHORT-NAME>**AppModeDefault**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

64 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

**No Included Containers**

**Example 10.10**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**Task\_1**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF> <VALUE>**&Task\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OS\_APPMODE\_NONE**</VALUE>**

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskExpr**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

65 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

**<VALUE>**0**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<VALUE>**OSDEFAULTAPPMODE**</VALUE>**

**<SHORT-NAME>**AppModeNone**</SHORT-NAME>**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

ArtiStatesTaskState Parameter with a choice of the

**</DEFINITION-REF> <VALUE>**Task\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**Description** This container contains all states of tasks, isrs... that the EcuC uses.

**Link time** – **Post-build time** –

[ArtiStatesTaskState](#page-65-2) 0..\* Each state used by the OS has to be listed as

<span id="page-65-2"></span>states.

**Description** Each state used by the OS has to be listed as ArtiStatesTaskState Parameter with a choice of the states.

> **Link time** – **Post-build time** –

**Pre-compile time** X All Variants

66 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X All Variants

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00029]

**SWS Item** [ECUC\_Arti\_00030] **Container Name** ArtiStatesTaskState

**Parent Container** [ArtiStates](#page-65-1)

<span id="page-65-1"></span>false

**Container Name Multiplicity Scope / Dependency**

false

**Container Name** ArtiStates **Parent Container** [ArtiValues](#page-49-1)

<span id="page-65-0"></span>**10.7.7 ArtiStates**

**Post-Build Variant**

**Configuration Class**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Name** ArtiStatesTaskStateEnhanced [ECUC\_Arti\_00032]

**Description** Set to true, if the OS provides an "enhanced" state model with

**Link time** – **Post-build time** –

**Name** ArtiStatesTaskStateEnum [ECUC\_Arti\_00033]

**Description** ArtiStatesTaskState choice of the states.

**Range** ArtiTaskStateActivated activated

false

"READY" split to "Activated", "Preempted", "Released".

**Pre-compile time** X All Variants

ArtiTaskStatePreempted preempted ArtiTaskStateReady ready ArtiTaskStateReleased released ArtiTaskStateRunning running ArtiTaskStateSuspended suspended ArtiTaskStateWaiting waiting

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

67 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Parent Container** [ArtiStatesTaskState](#page-65-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [ArtiStatesTaskState](#page-65-2)

**Type** EcucEnumerationParamDef

false

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-66-0"></span>**10.8 Published Information**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

<span id="page-67-0"></span>**A Not applicable requirements**

by VENDOR\_A the second by VENDOR\_B.

Task\_Cylinder0 and Task\_Cylinder1.

<span id="page-67-2"></span>**B.1 ARTI Instrumentation**

<span id="page-67-3"></span>**B.1.1 ARTI Tool Binding (ARTI.h)**

<sup>4</sup> #include <stdint.h>

<sup>6</sup> #if defined VENDOR\_A <sup>7</sup> /\* ARTI Trace Macro \*/

3

5

10

14

17

<sup>1</sup> #ifndef \_TOOL\_VENDOR\_BINDING\_H\_ <sup>2</sup> #define \_TOOL\_VENDOR\_BINDING\_H\_

event\_value) )

<sup>11</sup> /\* Prototypes for AR\_CP\_OS\_TASK \*/

tion [B.1.3](#page-72-1) contains the corresponding ARXML code.

The example provided in this chapter demonstrates how to apply ARTI to an operating system and also how to use ARTI from within the application to trace some user-defined data. It also shows how the generic ARTI\_TRACE macro can be mapped to different tracing implementations. In the example, these first tracing implementations is provided

The C code of the example compiles but is not functional. The operating system is boiled down to three functions: SuspendAllInterrupts, ResumeAllInterrupts and StartOS. The application code defined the main function and two tasks:

Section [B.1](#page-67-2) holds all the C code demonstrating the ARTI instrumentation and sec-

**Listing B.1: Example for ARTI.h**

<sup>8</sup> # define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

<sup>9</sup> (void)TraceImpl ## \_ ## \_className ## \_ ## \_eventName ## \_ ##

<sup>12</sup> void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

<sup>13</sup> void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

<sup>15</sup> void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(uint32\_t

<sup>16</sup> void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(uint32\_t

<sup>18</sup> void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

68 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

\_instanceName ## \_ ## \_contextName( (instanceParameter), (

instanceParameter, \_eventName, event\_value) \

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

<span id="page-67-1"></span>**B Example**

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder1\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder1\_USER(uint32\_t

# define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

(void)TraceImpl ## \_ ## \_className ## \_ ## \_contextName( (

 void TraceImpl\_AR\_CP\_OS\_TASK\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

 void TraceImpl\_Ingnition\_Control\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_Ingnition\_Control\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_Ingnition\_Control\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

void TraceImpl\_AR\_CP\_OS\_TASK\_USER(uint32\_t instanceName, uint32\_t

 # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, event\_value) (void)0

69 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

\_instanceName), (instanceParameter), (\_eventName), (

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, \_eventName, event\_value) \

/\* Prototypes for Ingnition\_Control \*/

event\_value) )

/\* Defines for AR\_CP\_OS\_TASK \*/

/\* Defines for Ingnition\_Control \*/

/\* Prototypes for AR\_CP\_OS\_TASK \*/

/\* Prototypes for Ingnition\_Control \*/

#else

 #elif defined VENDOR\_B /\* ARTI Trace Macro \*/

 /\* Instance Names \*/ #define OS\_SHORT\_NAME (0)

 /\* Instance Names \*/ #define Cylinder0 (0) #define Cylinder1 (1)

/\* Event Names \*/

 #define OsTask\_Start (0) #define OsTask\_Stop (1)

 #define IgnitionStart (0) #define IgnitionStop (1)

/\* Event Names \*/

**Listing B.2: Example for ARTI.c**

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

70 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

#endif

#endif

#include <stdint.h>

#if defined VENDOR\_A

\_\_disable();

\_\_enable();

\_\_disable();

\_\_enable();

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

#include "tool-vendor\_binding.h"

 /\* Stubs for intrinsics \*/ #define \_\_disable() ((void)(0)) #define \_\_enable() ((void)(0))

#include "os.h"

 

{

 } 

{

 } 

{

 } 

{

 } 

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder1\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder1\_USER(uint32\_t

71 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

(void)instanceParameter; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

instanceParameter, uint32\_t event\_value)

instanceParameter, uint32\_t event\_value)

instanceParameter, uint32\_t event\_value)

instanceParameter, uint32\_t event\_value)

instanceParameter, uint32\_t event\_value)

// actual tracing code goes here

// actual tracing code goes here

// actual tracing code goes here

// actual tracing code goes here

// actual tracing code goes here

// actual tracing code goes here

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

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

 } 

 void TraceImpl\_AR\_CP\_OS\_TASK\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_AR\_CP\_OS\_TASK\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

 void TraceImpl\_Ingnition\_Control\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_Ingnition\_Control\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_Ingnition\_Control\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_Ingnition\_Control\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_Ingnition\_Control\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

72 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

 (void)instanceName; // avoid warning "unused parameter" (void)instanceParameter; // avoid warning "unused parameter"

 (void)eventName; // avoid warning "unused parameter" (void)event\_value; // avoid warning "unused parameter"

 (void)instanceName; // avoid warning "unused parameter" (void)instanceParameter; // avoid warning "unused parameter"

 (void)eventName; // avoid warning "unused parameter" (void)event\_value; // avoid warning "unused parameter"

#elif defined VENDOR\_B

SuspendAllInterrupts();

ResumeAllInterrupts();

eventName, event\_value);

eventName, event\_value);

// actual tracing code goes here

eventName, event\_value);

eventName, event\_value);

\_\_disable();

\_\_enable();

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

\_\_disable();

\_\_enable();

SuspendAllInterrupts();

ResumeAllInterrupts();

{

 } 

{

 } 

{

}

// ...

// ...

void StartOS(void)

#endif

 } 

#else

#endif

// actual tracing code goes here

**Listing B.3: Example for OS instrumentation header**

**Listing B.4: Example for OS instrumentation source**

// for testing the ARTI interface, we call the task UserTask1 here

73 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

directly (rather than implementing an OS) ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OS\_SHORT\_NAME, myCoreId, OsTask\_Start, OS\_TASK\_Task\_Cylinder0\_ID);

 ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OS\_SHORT\_NAME, myCoreId, OsTask\_Stop, OS\_TASK\_Task\_Cylinder0\_ID);

#define TASK(\_taskname) void OS\_TASK ## \_ ## \_taskname(void)

<span id="page-72-0"></span>**B.1.2 ARTI OS Instrumentation**

 void SuspendAllInterrupts(void); void ResumeAllInterrupts(void);

#include "tool-vendor\_binding.h"

void SuspendAllInterrupts(void)

void ResumeAllInterrupts(void)

const int myCoreId = 0;

OS\_TASK\_Task\_Cylinder0();

<span id="page-72-1"></span>**B.1.3 ARTI Arbitrary Instrumentation**

const int OS\_TASK\_Task\_Cylinder0\_ID = 2;

 #ifndef \_OS\_H\_ #define \_OS\_H\_

void StartOS(void);

#include "user\_main.h"

**Listing B.5: Example for arbitrary (user code) instrumentation header**

**Listing B.6: Example for arbitrary (user code) instrumentation source**

ARTI\_TRACE(USER, Ingnition\_Control, Cylinder0, 0, IgnitionStart,

ARTI\_TRACE(USER, Ingnition\_Control, Cylinder1, 0, IgnitionStart,

ARTI\_TRACE(USER, Ingnition\_Control, Cylinder1, 0, IgnitionStop, 77)

ARTI\_TRACE(USER, Ingnition\_Control, Cylinder0, 0, IgnitionStop, 53)

 #ifndef \_USER\_MAIN\_H\_ #define \_USER\_MAIN\_H\_

 extern TASK(Task\_Cylinder0); extern TASK(Task\_Cylinder1);

#include "tool-vendor\_binding.h"

#include "os.h"

#include <stdlib.h>

TASK(Task\_Cylinder0)

53);

;

TASK(Task\_Cylinder1)

77);

exit(EXIT\_SUCCESS);

**<ECUC-CONTAINER-VALUE>**

<span id="page-73-0"></span>**B.2 ARXML Representation of Instrumentation**

Examplary value of the ArtiHook container for OsTask\_Start

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

74 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

;

#include "os.h"

// inject

// inject

int main(void)

StartOS();

return -1;

{

 } 

{

 } 

{

}

**Example B.1**

#endif

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventParameterTypeRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

Arti/ArtiValues/ArtiHook/ArtiHookInstanceParameterTypeRef**</**

ArtiParameterTypeMap\_TaskCylinderId**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiOs/ArtiOsInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiOs/ArtiOsInstance/ArtiOsInstanceEcucRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</**

75 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiParameterTypeMap\_Core**</VALUE-REF>**

Examplary value of the ArtiOsInstance container using the hooks

**<SHORT-NAME>**ArtiOsInstance\_Conf**</SHORT-NAME>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

Vendor1Os**</VALUE-REF>**

**Example B.2**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OS\_SHORT\_NAME**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<SHORT-NAME>**ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

Examplary value of an ArtiGenericComponentClass container with parameters holding

76 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<SHORT-NAME>**ArtiGenericComponentClass\_IgnitionControl**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

ArtiHook\_ArtiOs\_TaskStart**</VALUE-REF>**

ArtiHook\_ArtiOs\_TaskStop**</VALUE-REF>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

Examplary value of the ArtiHook container for arbitrary use

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Ignition\_Control**</VALUE>**

**<VALUE>**IgnitionStart**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Cylinder0**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**-REF>**

**>**

**Example B.3**

**Example B.4**

hooks

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassName**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

77 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<VALUE>**ADIFFERENT**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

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

**<VALUE>**Ignition Start**</VALUE>**

**<VALUE>**IGNITION\_START**</VALUE>**

**<SHORT-NAME>**IgnitionStop**</SHORT-NAME>**

**<PARAMETER-VALUES>**

**<SHORT-NAME>**IgnitionStart**</SHORT-NAME>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

Examplary value of an ArtiGenericComponentInstance container using the hooks

**<SHORT-NAME>**ArtiGenericComponentInstance\_IgnitionCyl0**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance**</**

> Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceName**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

78 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<SHORT-NAME>**IgnitionCyl0Start**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentInstanceClassRef**</DEFINITION-REF>**

ArtiGenericComponentClass\_IgnitionControl**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterClassParameterRef**<**

ArtiGenericComponentClass\_IgnitionControl/IgnitionStart

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</VALUE-REF**

ArtiGenericComponentInstanceParameterHookRef**</**

**Example B.5**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

Vendor1ArtiGeneric/

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**/DEFINITION-REF>**

**</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**>**

Vendor1ArtiGeneric/

**<VALUE>**Ignition Cylinder 0**</VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**/VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

 expression = logical\_OR\_expression { '?' expression ':' expression } ; logical\_OR\_expression = logical\_AND\_expression { '||' logical\_AND\_expression } ; logical\_AND\_expression = inclusive\_OR\_expression { '&&' inclusive\_OR\_expression } ; inclusive\_OR\_expression = exclusive\_OR\_expression { '|' exclusive\_OR\_expression } ;

11 multiplicative\_expression = cast\_expression { ( '\*' | '/' | '%' ) cast\_expression } ;

16 primary\_expression = appl\_identifier | constant | '(' expression ')' ;

18 type\_name = type\_specifier { type\_specifier } [ '\*' ] ;

 equality\_expression = relational\_expression { ( '==' | '!=' ) relational\_expression } ; relational\_expression = shift\_expression { ( '<' | '>' | '<=' | '>=' ) shift\_expression } ; shift\_expression = additive\_expression { ( '<<' | '>>' ) additive\_expression } ; additive\_expression = multiplicative\_expression { ( '+' | '-' ) multiplicative\_expression } ;

5 exclusive\_OR\_expression = AND\_expression { '^' AND\_expression } ; 6 AND\_expression = equality\_expression { '&' equality\_expression } ;

12 cast\_expression = { '(' type\_name ')' } unary\_expression ;

14 unary\_operator = '&' | '\*' | '+' | '-' | '~' | '!' ;

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-78-0"></span>**C Expression Syntax**

'(' type\_name ')' ;

20 type\_def\_name = appl\_identifier;

type\_def\_name ;

Form.

Where:

**/DEFINITION-REF>**

Vendor1ArtiGeneric/

**<SHORT-NAME>**IgnitionCyl0Stop**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

This section describes the grammar of Expressions using the Extended Backus-Naur

13 unary\_expression = postfix\_expression | unary\_operator cast\_expression | 'sizeof' unary\_expression | 'sizeof'

19 type\_specifier = 'void' | 'char' | 'short' | 'int' | 'long' | 'float' | 'double' | 'signed' | 'unsigned' |

79 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

15 postfix\_expression = primary\_expression { '[' expression ']' | ( '.' | '->' ) appl\_identifier } ;

17 constant = integer\_constant | character\_constant | floating\_constant | enumeration\_constant ;

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameterClassParameterRef**<**

ArtiGenericComponentClass\_IgnitionControl/IgnitionStop**<**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs /Arti/ArtiGeneric/ArtiGenericComponentInstance/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStop**</VALUE-REF>**

ArtiGenericComponentInstanceParameterHookRef**</**

integer\_constant represents an integer number, where the standard C convention

character\_constant follows the C definition for a character, including the support of

appl\_identifier represents any C identifier and represents application symbols.

floating\_constant follows the C definition for a floating point number. enumeration\_constant follows the C definition for an "enum" constant.

address-operator (&).

80 of 80 Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

• Whitespace (blank, TAB) between terminals is ignored.

• All keywords and identifiers are case-sensitive.

Further rules:

is used for decimal, hexadecimal and octal notation.

all standard escape sequences, such as '\n', '\t' etc.

exception to this constraint is when using the unary

These symbols rely on symbolic information retrieved from the debug information of the application and must have 'external linkage' scope (e.g. global C variables). The symbol value is only valid after the application has executed its initialization phase (typically this is the system startup code before reaching the applications entry point, which is main() in C). The only