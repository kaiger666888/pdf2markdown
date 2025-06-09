• Added expression syntax

• Added and extended several configuration parameters • Corrected SWS item references • Changed Document Status from

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

class names

Final to published

• Initial release

• Corrected trace macros and ARTI

**Document Title** Specification of AUTOSAR

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 R4.4.0

1 of 61

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 923

Run-Time Interface

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 61

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-7-3) 8

[5 Dependencies to other modules](#page-8-2) 9

[6 Requirements Tracing](#page-8-3) 9

[7 Functional specification](#page-9-0) 10

[8 API specification](#page-11-0) 12

[9 Sequence diagrams](#page-18-0) 19

[10 Configuration specification](#page-18-1) 19

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[10.1 How to read this chapter](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [10.2 ARTI Parameters](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [10.2.1 ArtiConstant](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [10.2.2 ArtiExpression](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [10.2.3 ArtiHook](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [10.2.4 ArtiObjectClassParameter](#page-27-0) . . . . . . . . . . . . . . . . . . . 28

[7.1 ARTI Module Description](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.2 ARTI Hook Implementation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11

[8.1 Imported types](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.2 Type definitions](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.3 Function definitions](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.4 Callback notifications](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.5 Scheduled functions](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.6 Expected interfaces](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.6.1 Mandatory interfaces](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [8.6.1.1 ARTI Tracing Macro](#page-12-1) . . . . . . . . . . . . . . . . . . 13 [8.6.2 Optional interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.6.2.1 ARTI Generic Stopwatch](#page-14-1) . . . . . . . . . . . . . . . . 15 [8.6.2.2 ARTI Generic Dataflow Stopwatch](#page-15-0) . . . . . . . . . . 16 [8.6.2.3 ARTI Generic Datapoint](#page-16-0) . . . . . . . . . . . . . . . . 17 [8.6.3 Configurable interfaces](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [8.7 Service Interfaces](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 61

[10.2.5 ArtiObjectInstanceParameter](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [10.2.6 ArtiParameterTypeMap](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [10.2.7 ArtiStates](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.3 ARTI Generic Container](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.3.1 ArtiGenericComponentClass](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [10.3.2 ArtiGenericComponentInstance](#page-42-0) . . . . . . . . . . . . . . . . 43 [10.4 Published Information](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[A Not applicable requirements](#page-47-1) 48

[B Example](#page-47-2) 48

[C Expression Syntax](#page-59-0) 60

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

4 of 61

[B.1 ARTI Instrumentation](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [B.1.1 ARTI Tool Binding \(ARTI.h\)](#page-47-4) . . . . . . . . . . . . . . . . . . . 48 [B.1.2 ARTI OS Instrumentation](#page-52-0) . . . . . . . . . . . . . . . . . . . . 53 [B.1.3 ARTI Arbitrary Instrumentation](#page-53-0) . . . . . . . . . . . . . . . . . 54 [B.2 ARXML Representation of Instrumentation](#page-54-0) . . . . . . . . . . . . . . . . 55

<span id="page-4-0"></span>**1 Introduction and functional overview**

Currently, the specification is in state "draft".

behavior as well as round-trip engineering.

operating system ("OS awareness"), is required.

• Support of distributes systems and multi-core

phases of the V-model.

threads etc.

• Support of TIMEX

5 of 61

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

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

For some important definitions please read also chapter 1 of RS\_FoundationARTI\_915.

To implement the features, ARTI uses a similar approach that the former OSEK-ORTI had, but extends this to current requirements. The tools that generate AUTOSAR modules (e.g. OS, RTE, etc.) have to extend the ECU configuration with internal information about this module and emit the extended configuration as a separate file ("ARTI file"). The information therein shall allow to debug and trace the behavior of this module. Additional tools will collect all ARTI files of an ECU and allow selecting specific items to trace and create tracing hook files for a specific trace channel (e.g. internal buffer, hardware trace buffers, etc.). The build environment creates the final application, which then can be used in the ECU. Debugging and tracing tools can read in the ARTI files and are "AUTOSAR aware", giving additional debugging and tracing features to the developer. These tools can export a trace file, which in turn can be used in trace analysis

tools for extended timing analysis, time measurements and optimization runs.

for tool communication are post-build and not subject to this specification.

6 of 61

Using the standardized work flow allows interchanging the tools as necessary, and use the tool that fits best for each solution without the need of adapting the work flow.

The work flow of the ARTI file generation and usage is depicted in figure [1.2.](#page-6-1) ARTI shall only define interfaces within the build process of an AUTOSAR application (i.e. the export of the generators, and the hooks within the AUTOSAR modules). The interfaces

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-6-1"></span>**Figure 1.2: ARTI work flow**

The glossary below includes acronyms and abbreviations relevant to the ARTI module

ORTI "OSEK Run Time Interface", an OSEK specification (in its version

Debugging "Debugging" refers to halting a system, either as a whole or in parts, for the purpose of

— AUTOSAR CONFIDENTIAL —

in C or Assembly code

information.

2.2) that defines how debuggers can access OSEK OS internal

• inspecting the contents of the system in a frozen state • single stepping, setting breakpoints, starting and stopping

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-7-4) AUTOSAR glossary].

**Abbreviation / Acronym: Description:**

**Terms: Description:**

7 of 61

• either as a pure software solution, or with hardware assis-

• may include processor instruction trace, OS scheduling

• by instrumentation, e.g. via Pre-/PostTaskHooks or other

• by dedicated hardware support, e.g. hardware perfor-

• including time-stamping for further timing analysis

• of functions, tasks, runnables, modules etc.

• possibly with worst case analysis

or Timing Measurement

The ARTI concept expects to get an own ARTI module description from each module to be debugged, e.g. OS and RTE. This allows mixing modules with ARTI support

— AUTOSAR CONFIDENTIAL —

• possibly with minimum/maximum/average statistics

• possibly calculated out of trace data, repeated snapshots

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Terms: Description:**

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-7-2"></span>**3.2 Related specification**

<span id="page-7-3"></span>**4 Constraints and assumptions**

<span id="page-7-4"></span>[1] Glossary

Not applicable yet.

8 of 61

Tracing "Tracing" refers to collecting run-time information over a certain

Timing Measurement "Timing Measurement" refers to capturing of timing information

hooks or callouts or

• does not stop execution

mance counters

Profiling "Profiling" refers to the process of gaining timing parameters/tim-

ing statistics

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

trace, and/or pure data trace

period of time

tance

with those without ARTI support. However, as ARTI contains internal information, the

ARTI is supposed to work with debug information created by the compilers. This means each module that supports ARTI needs to be compiled with debug information, and the

ARTI introduces new hooks. In order to use them, they shall be incorporated into the module's C code. Either they are put therein statically, or they have to be configured.

Tracing internal events is very time critical. ARTI focuses on the solutions with the least impact on timing (in some cases with no timing overhead at all), but this depends on the hardware capabilities of the ECU and the tools. ARTI provides examples that describe the possibilities for tracing, depending on the available hardware and software

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

implementers of the modules have to provide the ARTI file.

ARTI file has to use the symbol names created by the compiler.

ARTI is explicitly designed to be applicable to any car domain.

<span id="page-8-2"></span>**5 Dependencies to other modules**

that this requirement is not fulfilled by this document.

<span id="page-8-7"></span><span id="page-8-6"></span><span id="page-8-5"></span><span id="page-8-4"></span>**Requirement Description Satisfied by [Req\_Id\_0]** No description [\[SWS\\_XYZ\\_00002\]](#page-11-7) **[Req\_Id\_1]** No description [\[SWS\\_XYZ\\_00999\]](#page-47-5) **[Req\_Id\_2]** No description [\[SWS\\_XYZ\\_00999\]](#page-47-5) **[Req\_Id\_3]** No description [\[SWS\\_XYZ\\_00999\]](#page-47-5)

<span id="page-8-1"></span>**4.2 Applicability to car domains**

<span id="page-8-3"></span>**6 Requirements Tracing**

<span id="page-8-0"></span>**4.1 Limitations**

capabilities.

...

9 of 61

<span id="page-9-0"></span>**7 Functional specification**

• ARTI module description

context.

• Constants

10 of 61

• ARTI hook implementations

As shown in figure [1.1,](#page-4-1) ARTI consists of these functional elements:

format, whereas this format is beyond AUTOSAR and defined elsewhere.

the module behavior as little as possible – ideally not at all.

malfunction might cause danger to persons or property.

about a specific module (e.g. OS, RTE, etc.). In particular, this is:

<span id="page-9-1"></span>**7.1 ARTI Module Description**

the value in a convenient way.

The "ARTI Module Description" is intended to be emitted as an ARXML file. Additional files, such as the "project ARTI file" or "ARTI trace file" may be stored in another file

ARTI is not a traditional software module that creates code and changes the system behavior. Instead ARTI is explicitly designed to *not* affect the overall system behavior. Especially the generation and export of the ARTI module description is intended to not influence the module that generates the ARTI export; ARTI should export information that is already internally available. The exported information will then be post-processed and used by further debugging and tracing tools. However, it might be necessary to introduce some special variables or functions to be able to generate requested information. While this causes some slight impact to the code, it is again the intention not to change the overall behavior of the module using ARTI. The same applies to the hooks: while the hooks itself may have some slight impact on the code base and while the hook implementation (done by the tools consuming ARTI) may have some impact on the timing and on the program flow, it is the intention of ARTI to change

ARTI must be applicable "on the road" – this obviously comes with high safety requirements regarding the implementation of the hooks since e.g. some of the ARTI hooks will be executed in the context of the OS. Special care has to be taken in a multi-core

If the implementation of the hooks cannot guarantee safe execution, the ECU must not be used "on the road". "On the road" here refers to situations where the operation or

An "ARTI Module Description" is an ARXML file that contains detailed information

A Constant defines a constant value that is specific to this application or environment. E.g. the number of CPUs used in an ECU could be defined as a constant. Constants are used by a debugger to know about the configuration, or to display

Constants are referred to by an object information (see "Object Information" in

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

A Constant is represented by the container ArtiConstant (see chapter [10.2.1\)](#page-20-0).

— AUTOSAR CONFIDENTIAL —

chapter [7.1\)](#page-9-1) and are only meaningful in the context of an object.

An Expression defines how a specific value can be accessed on the target by a debugger to display the current state of the application. Expressions are like C expressions but limited so that they can be evaluated statically. Hence only accesses to global variables are allowed, and only unary, binary and trinary oparators are allowed. Especially accesses to local variables and calls to functions are

Expressions are referred to by an object information (see "Object Information" in chapter [7.1\)](#page-9-1) and are used to define the evaluation of parameter values therein. An Expression is represented by the container ArtiExpression (see chap-

Hook definitions contain information about which hooks are present in the module and how they look like. These hook definitions are used to create the hook

A Hook definition is represented by the container ArtiHook (see chapter [10.2.3\)](#page-23-0).

Objects within a module (e.g. an "OsTask") get an own representation in the ARTI module description. The object information contains references to the original object as well as references to the expressions and hooks used for this object. All objects of a specific kind are collected in a container. The detailed layout of

ARTI is able to define objects that should show up in a debugger or when tracing, even if those are not standard AUTOSAR objects (e.g. user defined, or additional

The ARTI hook implementations are generated by a tool that consumes the ARTI de-

This file contains all macros that are used in the modules supporting ARTI to instrument certain events. It may also contain the implementation of the macro,

This file contains the actual implementation of each macro, if it is not empty or

All events that are not active will be mapped to an empty macro definition. All events that are active will be expanded to the implementation of the instrumentation. The actual implementation depends on the hardware and software capabilities of the tracing

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

implementation and to trace the information defined by the hook.

an object within a specific module is defined in the according SWS.

OS features like semaphores). See chapter [10.3.](#page-37-0)

scription files. They are mainly represented by two files:

or may refer to an implementation in ARTI.c.

not implemented in the ARTI.h file.

not allowed. See Appendix [C](#page-59-0) for a full syntax specification of Expressions.

• Expressions

ter [10.2.2\)](#page-22-0).

• Hook definitions

• Object information

• Generic components

• ARTI.h

• ARTI.c

11 of 61

<span id="page-10-0"></span>**7.2 ARTI Hook Implementation**

tool. Thus, it depends on the used tracing tool, how the macros are implemented. ARTI

This section lists all imported types used by the API. Even if ARTI does not require new types, some RTE or Component types can be used within the configuration of the hook functions. Therefore ARTI also has the standardized include structure (see

ARTI does not have any functions directly called by Basic Software Scheduler.

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

In this chapter all interfaces required from other modules are listed.

shall provide examples for standard ways of tracing in hardware or software.

<span id="page-11-0"></span>**8 API specification**

**[SWS\_XYZ\_00002]** dc*[\(Req\\_Id\\_0\)](#page-8-4)*

ARTI does not add any type definitions.

<span id="page-11-3"></span>**8.3 Function definitions**

ARTI does not add any functions.

<span id="page-11-4"></span>**8.4 Callback notifications**

<span id="page-11-5"></span>**8.5 Scheduled functions**

<span id="page-11-6"></span>**8.6 Expected interfaces**

12 of 61

ARTI does not provide any callback functions.

<span id="page-11-2"></span>**8.2 Type definitions**

<span id="page-11-7"></span>SRS\_BSW\_00447) for modules with service interfaces.

<span id="page-11-1"></span>**8.1 Imported types**

There is only one ARTI macro with a set of parameters which define the semantic of the macro. This macro is used by all modules with ARTI trace capabilities, therefore

Some of the parameters come as tokens (literal text) rather than as symbolic identifiers. This allows a macro definition to concatenate these parameters to more specific and efficient macros. Passing and evaluating all parameters as symbolic identifiers at run-

ARTI based instrumentation can easily be disabled on a global level.

time would be very costly especially by means of run-time consumption.

<sup>3</sup> ARTI\_TRACE ## \_ ## \_className ## \_ ## \_instanceName \ <sup>4</sup> ## \_ ## \_eventName ## \_ ## \_contextName \ <sup>5</sup> ( (instanceParameter), (eventParameter) )

**\_contextName** Token, literal text, name of the context. One of the following:

**SPRVSR** indicating that the called hook may disable interrupts

**USER** indicating the called hook cannot disable interrupts

<sup>1</sup> #define ARTI\_TRACE( \_contextName, \_className, \_instanceName, \

<sup>2</sup> instanceParameter, \_eventName, eventParameter) \

Such an implementation will generate one hook for all the possible combinations of \_contextName, \_className, \_instanceName and \_eventName and pass parameters instanceParameter and eventParameter at run-time only. The parameters' mean-

**NOSUSP** indicating that the hook gets called in a context where interrupts are

**\_className** Token, literal text, name of the class of macros. Classes can be one of

**instanceParameter** Index [uint32] 0..4294967295 of the instance of a particular

**\_eventName** Token, literal text, name of the event as defined for a particular class (e.g.

**eventParameter** A [uint32] 0..4294967295 value as an argument to an event (e.g.

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

the predefined classes (e.g. AR\_CP\_OS\_TASK) or user defined. The predefined classes are specified in the SWS of the according BSW module (e.g. SWS\_OS).

\_className and \_instanceName, the index should start with 0 and be consecu-

Here is a possible implementation of the generic ARTI\_TRACE macro:

ARTI\_TRACE(\_contextName, \_className, \_instanceName,

instanceParameter, \_eventName, eventParameter)

<span id="page-12-0"></span>**8.6.1 Mandatory interfaces**

<span id="page-12-1"></span>**8.6.1.1 ARTI Tracing Macro**

ings are described in the following.

**\_instanceName** Name of an instance

tive.

13 of 61

OsTask\_Start).

Task Index).

disabled

All modules which shall support ARTI tracing shall add calls to this macro with the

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

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**2 OSs, 2 virtual cores each and 3 physical cores** the OS short names are *OsA* and

— AUTOSAR CONFIDENTIAL —

The parameters that are marked as *token, literal text* can't be:

symbols within *ARTI.h* depending on the trace tool.

same physical CPU core (e.g. Hypervisor)

physical CPU cores.

three physical CPU cores).

14 of 61

module specific parameters.

• C macros

• variables

• constants

Examples:

cores.

• enumerations

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 1, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(SPRVSR, AMODULE, AModule1, 0, Thing\_Start, 123);

This section defines all interfaces, which are required to fulfill an optional functionality

A stopwatch can be used to time between two user defined points in an application. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_STOPWATCH anywhere in the code. An arbitrary number of stopwatches are supported by using different instance names (\_instanceName). Please note that the trace

The trace tool shall at least consider the time between the first START event and the first STOP event in a given sequence and doesn't need to consider nested START and

Only events in **bold** are considered, time is calculated between *1 and 3* and *5 and 6*.

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

tool provider might put limits on the number of active stopwatches.

**AMODULE, a user defined class** with a single instance called AModule1.

<span id="page-14-0"></span>**8.6.2 Optional interfaces**

<span id="page-14-1"></span>**8.6.2.1 ARTI Generic Stopwatch**

2. START (ignored, already started)

4. STOP (ignored, no matching START)

of the module.

STOP events. E.g.

1. **START**

3. **STOP**

5. **START**

6. **STOP**

15 of 61

**ARTI\_TRACE Parameters**

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter); *Parameter Type Description*

\_className Token, literal text USER\_STOPWATCH

**Example 8.1**

stopwatches.

2. **WRITE**

3. **READ**

4. **WRITE**

16 of 61

5. **READ** (min)

7. **READ** (max)

WRITE and READ events. E.g.

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro"

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

<sup>1</sup> ARTI\_TRACE(USER, USER\_STOPWATCH, myStopwatch, 0, START, 0); <sup>2</sup> ARTI\_TRACE(USER, USER\_STOPWATCH, myStopwatch, 0, STOP, 0);

A dataflow stopwatch can be used to time between *write* and *read* accesses to a given variable. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_DATAFLOW\_STOPWATCH anywhere in the code. An arbitrary number of dataflow stopwatches are supported by using different instance names (\_instanceName). Please note that the trace tool provider might put limits on the number of active dataflow

The trace tool shall at least consider the time between the last WRITE event, the first READ and the last READ event in a given sequence and doesn't need to consider nested

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-15-0"></span>**8.6.2.2 ARTI Generic Dataflow Stopwatch**

1. WRITE (ignored as it gets overwritten in 2)

6. READ (ignored, if only consider min and max)

\_instanceName Token, literal text value that identifies the instance of the

\_eventName Token, literal text value that identifies the event of the timer, one

stopwatch

of START or STOP

Only events in **bold** are considered, time is calculated between *2 and 3* and *4 and 5/7*. The time between 4 and the 5 yields the **min** data age time, likewise the time between

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParame-

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro" \_className Token, literal text USER\_DATAFLOW\_STOPWATCH

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

\_instanceName Token, literal text value that identifies the instance of the

\_eventName Token, literal text value that identifies the event of the timer, one

<sup>1</sup> ARTI\_TRACE(USER, USER\_DATAFLOW\_STOPWATCH, myDataflowStopwatch, 0, WRITE

<sup>5</sup> ARTI\_TRACE(USER, USER\_DATAFLOW\_STOPWATCH, myDataFlowStopwatch, 0, READ,

A *datapoint* provides the possibility to record different values at user defined locations in the code. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_DATAPOINT anywhere in the code. An arbitrary number of data points are supported by using different instance names (\_instanceName). Please note that the trace tool provider might put limits on the number of active data points. There are predefined event names (\_eventName) for different data types as defined by AUTOSAR (see AUTOSAR\_SWS\_PlatformTypes, e.g. UINT32) this information might be used by the

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParame-

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

dataflow stopwatch

of WRITE or READ

4 and 7 yields the **max** data age time for the second sequence.

*Parameter Type Description*

**ARTI\_TRACE Parameters**

**Example 8.2**

<sup>3</sup> ...

, 0); <sup>2</sup> myVariable = 1;

0);

**ARTI\_TRACE Parameters**

17 of 61

<sup>4</sup> uint32 temp = myVariable;

<span id="page-16-0"></span>**8.6.2.3 ARTI Generic Datapoint**

trace tool for optimized storage and visualization.

ter, \_eventName, eventParameter);

ter, \_eventName, eventParameter);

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

18 of 61

<span id="page-17-0"></span>**8.6.3 Configurable interfaces**

<span id="page-17-1"></span>**8.7 Service Interfaces**

ARTI does not define configurable interfaces.

ARTI does not provide any service interfaces.

\_className Token, literal text USER\_DATAPOINT

\_contextName Token, literal text see "8.6.1.1 ARTI Tracing Macro"

instanceParameter uint32 Not used, should be set to 0

\_instanceName Token, literal text value that identifies the instance of the data

\_eventName Token, literal text value that identifies the event of the data point,

eventParameter uint32 Value that shall be recorded by the event (up to

<sup>1</sup> ARTI\_TRACE(USER, USER\_DATAPOINT, myDatapoint0, 0, UINT32, 2ul); <sup>2</sup> ARTI\_TRACE(USER, USER\_DATAPOINT, myDatapoint1, 0, SINT8, s8\_Data);

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

32-bits)

point

<span id="page-18-0"></span>**9 Sequence diagrams**

vendor or user specific) ARTI objects.

<span id="page-18-2"></span>**10.1 How to read this chapter**

**Module SWS Item** ECUC\_Arti\_00001

<span id="page-18-4"></span>true

**Container Name Multiplicity Scope / Dependency**

SWS\_BSWGeneral.

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

19 of 61

<span id="page-18-3"></span>**10.2 ARTI Parameters**

**Module Name** Arti

Chapter [10.4](#page-47-0) specifies published information of ARTI.

SWS\_RTE, chapter "Configuration of ARTI Information".

<span id="page-18-1"></span>**10 Configuration specification**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-18-2) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-18-3) specifies the structure (containers) and the parameters used by the ARTI containers defined in chapters [10.3](#page-37-0) and in the SWS documents of other modules.

Chapter [10.3](#page-37-0) specifies the structure (containers) and the parameters of generic (i.e.

Containers and parameters that are related to the OS module are specified in

Containers and parameters that are related to the RTE module are specified in

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**Module Description** The Arti Module contains all parameters for ARTI that are filled by the generators (OS, RTE, ...).

— AUTOSAR CONFIDENTIAL —

VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

SWS\_OS, chapter "Containers and configuration parameters for ARTI".

intend to leave Chapter [10.1](#page-18-2) in the specification to guarantee comprehension.

Not applicable yet.

debugger can evaluate. This is similar to what is

0..\* This container represents a parameter of an Arti object

a display string and/or an Arti or EcuC object.

[ArtiConstant](#page-20-1) 0..\* This container holds a constant value.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

instance.

**Tags:**

[ArtiParameterTypeMap](#page-30-1) 0..\* A map of key/value pairs to map a parameter value to

**Tags:**

[ArtiStates](#page-35-1) 0..\* This container contains all states of tasks, isrs... that

**Tags:**

[ArtiObjectInstance](#page-28-1)

[Parameter](#page-28-1)

**Example 10.1**

20 of 61

**<AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

Examplary Values of the Arti Container

**<SHORT-NAME>**Vendor1**</SHORT-NAME>**

**</DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**SHORT-NAME>**

**<CONTAINERS>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<SHORT-NAME>**Vendor1Arti**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

[ArtiExpression](#page-22-1) 0..\* This container holds a C like expression that a

atp.Status=draft

atp.Status=draft [ArtiHook](#page-23-1) 0..\* This container represents an ARTI hook that is present in the module.

atp.Status=draft [ArtiObjectClassParameter](#page-27-1) 0..\* This container represents a parameter of an Arti object class definition.

atp.Status=draft

atp.Status=draft

atp.Status=draft

the EcuC uses.

atp.Status=draft

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/ArtiDefs/Arti

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

already done in ORTI.

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiConstant**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**<**

AUTOSAR/ArtiDefs/Arti/ArtiExpression**</DEFINITION-REF>**

ArtiObjectClassParameter\_ArtiHwCore\_CurrentApplication

ArtiObjectInstanceParameter\_CurrentApplicationOnCore0

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiObjectClassParameter**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiObjectInstanceParameter**</**

**<SHORT-NAME>**ArtiParameterTypeMap\_Core**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiParameterTypeMap**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiHook**</DEFINITION-REF>**

**<...>**

**<...>**

**<...>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**SWS Item** [ECUC\_Arti\_00002]

**Container Name** ArtiConstant

**Parent Container** [Arti](#page-18-4)

**<...>**

<span id="page-20-0"></span>**10.2.1 ArtiConstant**

21 of 61

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**/SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

— AUTOSAR CONFIDENTIAL —

<span id="page-20-1"></span>Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**</ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**

**<SHORT-NAME>**

**Description** This container holds a constant value.

**Name** ArtiConstantString [ECUC\_Arti\_00008]

**Tags:**

false

**Description** This is the constant value for a specific parameter.

atp.Status=draft

atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/ Arti/ArtiConstant/ArtiConstantString**</DEFINITION-REF>**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

ArtiDefs/Arti/ArtiConstant**</DEFINITION-REF>**

**Link time** – **Post-build time** –

**Tags:**

false

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Example 10.2**

22 of 61

**Parent Container** [ArtiConstant](#page-20-1)

**Scope / Dependency** scope: ECU

Examplary Value of an ArtiConstant Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Front**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**Type** EcucStringParamDef

**Multiplicity**

**Multiplicity**

<span id="page-22-0"></span>**10.2.2 ArtiExpression**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Example 10.3**

23 of 61

**Regular Expression Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Parent Container** [ArtiExpression](#page-22-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Parent Container** [Arti](#page-18-4)

**SWS Item** [ECUC\_Arti\_00003] **Container Name** ArtiExpression

<span id="page-22-1"></span>**Tags:**

false

atp.Status=draft

**Name** ArtiExpressionString [ECUC\_Arti\_00009]

atp.Status=draft

evaluate.

**Tags:**

true

Examplary Value of an ArtiExpression Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**NAME>**

**Description** This container holds a C like expression that a debugger can evaluate. This is similar to what is already done in ORTI.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</SHORT-**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

— AUTOSAR CONFIDENTIAL —

ArtiDefs/Arti/ArtiExpression**</DEFINITION-REF>**

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This string represents a C like expression that a debugger can

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/ Arti/ArtiExpression/ArtiExpressionString**</DEFINITION-REF>**

**<VALUE>**Os\_ControlledCoreInfo[0U].RunningTask**</VALUE>**

**Description** This container represents an ARTI hook that is present in the module.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Name of the (schedule) class of macros. Classes can be one of the predefined classes or user defined.

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**</ECUC-TEXTUAL-PARAM-VALUE>**

<span id="page-23-1"></span>**Tags:**

false

**Name** ArtiHookClass [ECUC\_Arti\_00010]

**Tags:**

false

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

atp.Status=draft

atp.Status=draft

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00004]

**Container Name** ArtiHook **Parent Container** [Arti](#page-18-4)

<span id="page-23-0"></span>**10.2.3 ArtiHook**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

24 of 61

**Regular Expression Post-Build Variant**

**Value Configuration**

**Parent Container** [ArtiHook](#page-23-1)

**Multiplicity**

**Multiplicity**

**Name** ArtiHookContext [ECUC\_Arti\_00023]

**Tags:**

false

**Name** ArtiHookEventName [ECUC\_Arti\_00011]

atp.Status=draft

**Tags:**

false

**Name** ArtiHookInstance [ECUC\_Arti\_00013]

**Tags:**

**Type** EcucStringParamDef

**Description** Name of an instance of the (schedule) class.

atp.Status=draft

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-23-1)

**Multiplicity** 1

**Default Value**

25 of 61

**Regular Expression**

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-23-1)

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

atp.Status=draft

**Description** Name of the execution context. One of NOSUSP, SPRVSR, or USER.

See also chapter "ARTI Tracing Macro".

**Pre-compile time** X All Variants

**Description** The name of the event as defined for a particular class, or an arbitrary

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

name for generic classes.

**Parent Container** [ArtiHook](#page-23-1)

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-23-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-23-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

26 of 61

**Multiplicity**

**Multiplicity**

**Value**

**Class**

false

**Tags:**

**Type** Reference to ArtiParameterTypeMap

false

false

**Tags:**

**Type** Reference to ArtiParameterTypeMap

false

false

atp.Status=draft

atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Refers to a parameter type to interpret the hook event number.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiHookInstanceParameterTypeRef [ECUC\_Arti\_00014]

**Description** Refers to a parameter type to interpret the hook instance number.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiHookEventParameterTypeRef [ECUC\_Arti\_00012]

**Value**

**Class**

**Scope / Dependency** scope: ECU

Examplary Value of an ArtiHook Container

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

EcucDefs/Arti/ArtiHook**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Arti/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookContext**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiParameterTypeMap\_TaskId**</VALUE-REF>**

ArtiParameterTypeMap\_Core**</VALUE-REF>**

— AUTOSAR CONFIDENTIAL —

Arti/ArtiHook/ArtiHookEventParameterTypeRef**</DEFINITION-REF**

Arti/ArtiHook/ArtiHookInstanceParameterTypeRef**</DEFINITION-**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

27 of 61

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**NOSUSP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Vendor1OsCore**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**No Included Containers**

**Example 10.4**

<span id="page-27-0"></span>**10.2.4 ArtiObjectClassParameter**

**Parent Container** [Arti](#page-18-4)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**NAME>**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Example 10.5**

28 of 61

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_Arti\_00005] **Container Name** ArtiObjectClassParameter

<span id="page-27-1"></span>**Tags:**

false

**Parent Container** [ArtiObjectClassParameter](#page-27-1)

**Tags:**

**Type** Reference to ArtiParameterTypeMap

false

false

Examplary Value of an ArtiObjectClassParameter Container

atp.Status=draft

**Name** ArtiParameterTypeMapRef [ECUC\_Arti\_00016]

atp.Status=draft

**Description** This container represents a parameter of an Arti object class definition.

**Pre-compile time** X All Variants

**Description** Refers to a parameter type to interpret the instance parameter value.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</SHORT-**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/Arti/ArtiObjectClassParameter**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

ArtiObjectClassParameterDescription**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ Arti/ArtiObjectClassParameter/ArtiParameterTypeMapRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-28-0"></span>**10.2.5 ArtiObjectInstanceParameter**

**Parent Container** [Arti](#page-18-4)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

29 of 61

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_Arti\_00006]

**Container Name** ArtiObjectInstanceParameter

<span id="page-28-1"></span>**Tags:**

false

**Name** ArtiConstantRef [ECUC\_Arti\_00017]

**Tags:**

false

false

atp.Status=draft

**Parent Container** [ArtiObjectInstanceParameter](#page-28-1)

**Type** Reference to ArtiConstant

atp.Status=draft

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

Arti/ArtiObjectClassParameter/

**<VALUE>**Current Running AUTOSAR Task**</VALUE>**

ArtiParameterTypeMap\_TaskExpr**</VALUE-REF>**

**Description** This container represents a parameter of an Arti object instance.

**Link time** – **Post-build time** –

**Description** Refers to a constant representing the value of this parameter.

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Refers to an expression that evaluates the value of this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiExpressionRef [ECUC\_Arti\_00018]

**Parent Container** [ArtiObjectInstanceParameter](#page-28-1)

**Type** Reference to ArtiExpression

**Tags:**

false

false

**Name** ArtiHookRef [ECUC\_Arti\_00019] **Parent Container** [ArtiObjectInstanceParameter](#page-28-1)

**Tags:**

false

false

**Type** Reference to ArtiHook

**Description** Refers to a hook that records this parameter.

atp.Status=draft

atp.Status=draft

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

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

**Multiplicity**

**Multiplicity**

**Value**

30 of 61

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiObjectInstanceParameter\_CurrentTaskOnCore0**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ Arti/ArtiObjectInstanceParameter/ArtiExpressionRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/Arti/ArtiObjectInstanceParameter**</DEFINITION-REF>**

**Description** A map of key/value pairs to map a parameter value to a display string

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<span id="page-30-1"></span>and/or an Arti or EcuC object.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

Examplary Value of an ArtiObjectInstanceParameter Container

**Value Configuration**

**No Included Containers**

**Example 10.6**

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00007] **Container Name** ArtiParameterTypeMap

**Tags:**

false

atp.Status=draft

<span id="page-30-0"></span>**10.2.6 ArtiParameterTypeMap**

**Parent Container** [Arti](#page-18-4)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

31 of 61

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**NAME>**

**Class**

1..\* A key/value pair to map a parameter value to a display

string and/or an Arti or EcuC object.

**Included Containers**

[ArtiParameterTypeMap](#page-31-0)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

32 of 61

**Range** 0 .. 65535

**Multiplicity**

**Multiplicity**

[Pair](#page-31-0)

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Arti\_00020]

**Container Name** ArtiParameterTypeMapPair **Parent Container** [ArtiParameterTypeMap](#page-30-1)

**Tags:**

false

**Parent Container** [ArtiParameterTypeMapPair](#page-31-0)

**Tags:**

<span id="page-31-0"></span>atp.Status=draft

**Description** A key/value pair to map a parameter value to a display string and/or an

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

When used with Hooks (ArtiHooks), this parameter is mandatory (multiplicity 1) and its value is limited to the range of 0..65535.

When used with Hooks, this parameter may be used to map the values given by "instanceParameter" and/or the "eventParameter" of the

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairInput [ECUC\_Arti\_00021]

**Description** The numerical value given by a parameter to translate.

ARTI\_TRACE macro.

atp.Status=draft

**Tags:**

false

false

**Type** EcucIntegerParamDef

Arti or EcuC object.

atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairInputExpressionRef [ECUC\_Arti\_00024]

**Description** Refers to an expression that evaluates to a numerical value to translate.

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairOutput [ECUC\_Arti\_00022]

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

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

33 of 61

**Parent Container** [ArtiParameterTypeMapPair](#page-31-0)

**Type** Reference to ArtiExpression

**Tags:**

false

false

atp.Status=draft

**Parent Container** [ArtiParameterTypeMapPair](#page-31-0)

**Type** EcucStringParamDef

**Description** The string to display for the Input value.

atp.Status=draft

**Tags:**

false

false

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskId**</SHORT-NAME>**

**<SHORT-NAME>**TaskHighPrio**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiParameterTypeMap**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiParameterTypeMap/ArtiParameterTypeMapPair

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[ArtiOsIsrInstance,ArtiOsTaskInstance,ArtiTaskState,OsAppMode]

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapPairOutputRef [ECUC\_Arti\_00025]

**Description** Choice Reference to ArtiOsTaskInstance, ArtiOsIsrInstance or ArtiTaskState or OsAppMode.

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Example 10.7**

34 of 61

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [ArtiParameterTypeMapPair](#page-31-0)

**Type** Choice reference to

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</DEFINITION-REF>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**Tags:**

false

false

Examplary Values of an ArtiParameterTypeMap Containers

atp.Status=draft

**Class**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

EcucDefs/Arti/ArtiParameterTypeMap/

EcucDefs/Arti/ArtiParameterTypeMap/

**<SHORT-NAME>**ArtiParameterTypeMap\_OsAppMode**</SHORT-NAME>**

EcucDefs/Arti/ArtiParameterTypeMap/

EcucDefs/Arti/ArtiParameterTypeMap/

EcucDefs/Arti/ArtiParameterTypeMap/

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>**AppModeDefault**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiParameterTypeMap**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiParameterTypeMap/ArtiParameterTypeMapPair

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiParameterTypeMap/ArtiParameterTypeMapPair

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

**/DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF> <VALUE>**HighPriority**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</DEFINITION-REF>**

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</DEFINITION-REF>**

**<VALUE>**0**</VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF>**

**<PARAMETER-VALUES>**

35 of 61

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OSDEFAULTAPPMODE**</VALUE>**

**<SHORT-NAME>**AppModeNone**</SHORT-NAME>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

EcucDefs/Arti/ArtiParameterTypeMap/

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskExpr**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiParameterTypeMap**</DEFINITION-REF>**

EcucDefs/Arti/ArtiParameterTypeMap/

EcucDefs/Arti/ArtiParameterTypeMap/

**Description** This container contains all states of tasks, isrs... that the EcuC uses.

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiParameterTypeMap/ArtiParameterTypeMapPair

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**<**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**Task\_1**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**/DEFINITION-REF> <VALUE>**&Task\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF> <VALUE>**Task\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_Arti\_00026]

<span id="page-35-1"></span>**Tags:**

atp.Status=draft

**Container Name** ArtiStates **Parent Container** [Arti](#page-18-4)

<span id="page-35-0"></span>**10.2.7 ArtiStates**

36 of 61

**</DEFINITION-REF>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<VALUE>**OS\_APPMODE\_NONE**</VALUE>**

ArtiTaskState Parameter with a choice of the states.

**Post-Build Variant**

**Configuration Class**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Parent Container** [ArtiTaskState](#page-36-0)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

false

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

37 of 61

**Configuration Parameters**

false

**Container Name Multiplicity Scope / Dependency**

**Tags:**

false

atp.Status=draft

**Name** ArtiTaskStateEnhanced [ECUC\_Arti\_00028]

**SWS Item** [ECUC\_Arti\_00027] **Container Name** ArtiTaskState **Parent Container** [ArtiStates](#page-35-1)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

[ArtiTaskState](#page-36-0) 0..\* Each state used by the OS has to be listed as

**Tags:**

<span id="page-36-0"></span>atp.Status=draft

**Description** Each state used by the OS has to be listed as ArtiTaskState Parameter

**Pre-compile time** X All Variants

"READY" split to "Activated", "Preempted", "Released".

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

with a choice of the states.

**Link time** – **Post-build time** –

**Description** Set to true, if the OS provides an "enhanced" state model with

**Link time** – **Post-build time** –

**Multiplicity**

**Multiplicity**

**Name** ArtiTaskStateEnum [ECUC\_Arti\_00029]

**Range** ArtiTaskStateActivated activated

ArtiTaskStatePreempted preempted ArtiTaskStateReady ready ArtiTaskStateReleased released ArtiTaskStateRunning running ArtiTaskStateSuspended suspended ArtiTaskStateWaiting waiting

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Module Description** The ArtiGeneric contains definitions for generic objects, i.e. not

**Tags:**

**Tags:**

— AUTOSAR CONFIDENTIAL —

atp.Status=draft

atp.Status=draft

instantiated object.

<span id="page-37-1"></span>belonging to a standard AUTOSAR module.

VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

0..\* The class definition describes the layout of the object

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

(similar to a "class" definition in C).

0..\* The instance definition describes a specific

**Description** ArtiTaskState choice of the states.

false

**Type** EcucEnumerationParamDef

**Parent Container** [ArtiTaskState](#page-36-0)

**Scope / Dependency** scope: local

<span id="page-37-0"></span>**10.3 ARTI Generic Container**

**Module Name** ArtiGeneric

**Module SWS Item** ECUC\_ArtiGeneric\_00001

Examplary Values of the ArtiGeneric Container

false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Supported Config**

**Included Containers**

[ArtiGenericComponent](#page-39-1)

[ArtiGenericComponent](#page-42-1)

**Support**

**Variants**

[Class](#page-39-1)

[Instance](#page-42-1)

**Example 10.8**

38 of 61

**Value**

**Class**

**<AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**Vendor1**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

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

39 of 61

**<ECUC-MODULE-CONFIGURATION-VALUES>**

ArtiGeneric**</DEFINITION-REF>**

**<SHORT-NAME>**Vendor1ArtiGeneric**</SHORT-NAME>**

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/ArtiDefs/

ArtiGenericComponentClass**</DEFINITION-REF>**

ArtiGenericComponentClass**</DEFINITION-REF>**

ArtiGenericComponentClass**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME**

**<SHORT-NAME>**ArtiGenericComponentClass\_RteWiperSwc**</SHORT-**

**<SHORT-NAME>**ArtiGenericComponentClass\_Vendor1Task**</SHORT-**

**<SHORT-NAME>**ArtiGenericComponentInstance\_AModule1**</SHORT-**

**<SHORT-NAME>**ArtiGenericComponentInstance\_TaskHighPriority

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<SHORT-NAME>**ArtiGenericComponentInstance\_Wiper**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiGenericComponentInstance**</DEFINITION-REF>**

ArtiGenericComponentInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

ArtiGenericComponentInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

<span id="page-39-1"></span>"class" definition in C).

atp.Status=draft

**Description** The class definition describes the layout of the object (similar to a

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentClassName [ECUC\_ArtiGeneric\_00004]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

0..\* Parameter definition of a class.

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

atp.Status=draft

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Tags:**

**</CONTAINERS>**

**SWS Item** [ECUC\_ArtiGeneric\_00002] **Container Name** ArtiGenericComponentClass

**Tags:**

false

**Parent Container** [ArtiGenericComponentClass](#page-39-1)

**Tags:**

false

**Container Name Multiplicity Scope / Dependency**

atp.Status=draft

**Description** Name of the class.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**<...>**

<span id="page-39-0"></span>**10.3.1 ArtiGenericComponentClass**

**Parent Container** [ArtiGeneric](#page-37-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

40 of 61

**Regular Expression Post-Build Variant**

**Value Configuration**

**Included Containers**

[ArtiGenericComponent](#page-40-0) [ClassParameter](#page-40-0)

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_ArtiGeneric\_00006]

**Parent Container** [ArtiGenericComponentClass](#page-39-1) **Description** Parameter definition of a class.

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Multiplicity**

**Multiplicity**

<span id="page-40-0"></span>**Tags:**

false

**Container Name** ArtiGenericComponentClassParameter

atp.Status=draft

**Name** ArtiGenericComponentClassParameterName

atp.Status=draft

**Parent Container** [ArtiGenericComponentClassParameter](#page-40-0)

**Tags:**

false

**Description** Name of the parameter.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

41 of 61

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Name** ArtiParameterTypeMapRef [ECUC\_ArtiGeneric\_00009]

**Description** Refers to a parameter type to interpret the parameter value.

**Link time** – **Post-build time** –

**Parent Container** [ArtiGenericComponentClassParameter](#page-40-0)

atp.Status=draft

**Tags:**

**Type** Reference to ArtiParameterTypeMap

false

false

**Link time** – **Post-build time** –

[ECUC\_ArtiGeneric\_00007]

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

ArtiGenericComponentClassName**</DEFINITION-REF>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter/ ArtiParameterTypeMapRef**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

ArtiGeneric/ArtiGenericComponentClass/

**<SHORT-NAME>**AMODULE\_RUNNINGTHING**</SHORT-NAME>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

Examplary Value of an ArtiGenericComponentClass Container

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AMODULE**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**<VALUE>**Running Thing**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**RUNNINGTHING**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**Class**

**Example 10.9**

42 of 61

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti

/ArtiParameterTypeMap\_RunningThing**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter/ ArtiParameterTypeMapRef**</DEFINITION-REF>**

**Description** The instance definition describes a specific instantiated object.

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

/ArtiParameterTypeMap\_ThingStart**</VALUE-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**Thing start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**THING\_START**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**AMOULE\_THINGSTART**</SHORT-NAME>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item** [ECUC\_ArtiGeneric\_00003] **Container Name** ArtiGenericComponentInstance

<span id="page-42-1"></span>**Tags:**

false

atp.Status=draft

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-42-0"></span>**10.3.2 ArtiGenericComponentInstance**

**Parent Container** [ArtiGeneric](#page-37-1)

**Post-Build Variant**

**Multiplicity**

43 of 61

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

0..\* Parameter definition of an instance.

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentClassRef [ECUC\_ArtiGeneric\_00012]

**Description** Refers to a ArtGenericClass of which this object is instantiated.

**Link time** – **Post-build time** –

**Tags:**

<span id="page-43-0"></span>atp.Status=draft

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Parent Container** [ArtiGenericComponentInstance](#page-42-1)

**Tags:**

false

**Parent Container** [ArtiGenericComponentInstance](#page-42-1)

**Tags:**

false

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_ArtiGeneric\_00013]

atp.Status=draft

**Type** Reference to ArtiGenericComponentClass

atp.Status=draft

**Description** Name of the instance.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[ArtiGenericComponent](#page-43-0) [InstanceParameter](#page-43-0)

**Value**

**Class**

44 of 61

**Name** ArtiGenericComponentInstanceName [ECUC\_ArtiGeneric\_00010]

**Multiplicity**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Container Name** ArtiGenericComponentInstanceParameter

atp.Status=draft

**Name** ArtiConstantRef [ECUC\_ArtiGeneric\_00014] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-43-0)

atp.Status=draft

**Tags:**

false

false

**Type** Reference to ArtiConstant

**Pre-compile time** X All Variants

**Description** Refers to an ArtiConstant that represents the value of this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Refers to an ArtiExpression that evaluates the value of this parameter.

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** ArtiExpressionRef [ECUC\_ArtiGeneric\_00015] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-43-0)

atp.Status=draft

**Tags:**

false

false

**Type** Reference to ArtiExpression

**Link time** – **Post-build time** –

**Parent Container** [ArtiGenericComponentInstance](#page-42-1) **Description** Parameter definition of an instance.

**Tags:**

false

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

45 of 61

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

[ECUC\_ArtiGeneric\_00016]

**Description** Refers to an ArtiGenericComponentClassParameter that defines this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**Link time** – **Post-build time** –

**Name** ArtiGenericComponentClassParameterRef

**Parent Container** [ArtiGenericComponentInstanceParameter](#page-43-0)

atp.Status=draft

**Type** Reference to ArtiGenericComponentClassParameter

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

parameter.

**Tags:**

false

false

**Name** ArtiHookRef [ECUC\_ArtiGeneric\_00017] **Parent Container** [ArtiGenericComponentInstanceParameter](#page-43-0) **Description** Refers to a hook that records this parameter.

atp.Status=draft

**Tags:**

false

false

**Type** Reference to ArtiHook

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

46 of 61

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiGenericComponentInstance\_AModule1**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

ArtiGenericComponentInstanceName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE**</VALUE**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

/ArtiGeneric/ArtiGenericComponentInstance/

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiExpression\_ArtiGeneric\_AModule1\_RunningThing**</**

ArtiGenericComponentInstanceParameter/ArtiExpressionRef

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiGeneric/ArtiGenericComponentInstance/

ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentClassRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<SHORT-NAME>**AModule1\_RUNNINGTHING**</SHORT-NAME>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentInstance**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**Link time** – **Post-build time** –

Examplary Value of an ArtiGenericComponentInstance Container

**Value Configuration**

**Scope / Dependency**

**Example 10.10**

47 of 61

**No Included Containers**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**-REF>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AModule1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</DEFINITION-REF>**

**REF>**

**Class**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

ArtiGenericComponentClassParameterRef**</DEFINITION-REF>**

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE/

/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

AMODULE\_RUNNINGTHING**</VALUE-REF>**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-47-5"></span>**[SWS\_XYZ\_00999]** dThese requirements are not applicable to this specification.c

The example provided in this chapter demonstrates how to apply ARTI to an operating system and also how to use ARTI from within the application to trace some user-defined data. It also shows how the generic ARTI\_TRACE macro can be mapped to different tracing implementations. In the example, these first tracing implementations is provided

The C code of the example compiles but is not functional. The operating system is boiled down to three functions: SuspendAllInterrupts, ResumeAllInterrupts and StartOS. The application code defined the main function and two tasks:

Section [B.1](#page-47-3) holds all the C code demonstrating the ARTI instrumentation and sec-

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-47-1"></span>**A Not applicable requirements**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-47-0"></span>**10.4 Published Information**

*[\(Req\\_Id\\_1,](#page-8-5) [Req\\_Id\\_2,](#page-8-6) [Req\\_Id\\_3\)](#page-8-7)*

by VENDOR\_A the second by VENDOR\_B.

Task\_Cylinder0 and Task\_Cylinder1.

<span id="page-47-3"></span>**B.1 ARTI Instrumentation**

<span id="page-47-4"></span>**B.1.1 ARTI Tool Binding (ARTI.h)**

48 of 61

tion [B.1.3](#page-53-0) contains the corresponding ARXML code.

<span id="page-47-2"></span>**B Example**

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

— AUTOSAR CONFIDENTIAL —

\_instanceName), (instanceParameter), (\_eventName), (

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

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

 #ifndef \_TOOL\_VENDOR\_BINDING\_H\_ #define \_TOOL\_VENDOR\_BINDING\_H\_

event\_value) )

/\* Prototypes for AR\_CP\_OS\_TASK \*/

#include <stdint.h>

 #if defined VENDOR\_A /\* ARTI Trace Macro \*/

49 of 61

 #elif defined VENDOR\_B /\* ARTI Trace Macro \*/

 /\* Instance Names \*/ #define OS\_SHORT\_NAME (0)

 #define OsTask\_Start (0) #define OsTask\_Stop (1)

/\* Event Names \*/

 

{

 } 

50 of 61

#else

#endif

#endif

#include <stdint.h>

#if defined VENDOR\_A

\_\_disable();

\_\_enable();

#include "tool-vendor\_binding.h"

 /\* Stubs for intrinsics \*/ #define \_\_disable() ((void)(0)) #define \_\_enable() ((void)(0))

#include "os.h"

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

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

 /\* Instance Names \*/ #define Cylinder0 (0) #define Cylinder1 (1)

 #define IgnitionStart (0) #define IgnitionStop (1)

/\* Event Names \*/

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder0\_USER(uint32\_t

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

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

51 of 61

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

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder1\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder1\_USER(uint32\_t

(void)instanceParameter; // avoid warning "unused parameter"

 void TraceImpl\_AR\_CP\_OS\_TASK\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_AR\_CP\_OS\_TASK\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

 (void)instanceName; // avoid warning "unused parameter" (void)instanceParameter; // avoid warning "unused parameter"

(void)eventName; // avoid warning "unused parameter"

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

52 of 61

(void)event\_value; // avoid warning "unused parameter"

 void TraceImpl\_Ingnition\_Control\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_Ingnition\_Control\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_Ingnition\_Control\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_Ingnition\_Control\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_Ingnition\_Control\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

**Listing B.3: Example for OS instrumentation header**

**Listing B.4: Example for OS instrumentation source**

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

#define TASK(\_taskname) void OS\_TASK ## \_ ## \_taskname(void)

 (void)instanceName; // avoid warning "unused parameter" (void)instanceParameter; // avoid warning "unused parameter"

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

53 of 61

#endif

 } 

#else

#endif

\_\_disable();

\_\_enable();

SuspendAllInterrupts();

ResumeAllInterrupts();

<span id="page-52-0"></span>**B.1.2 ARTI OS Instrumentation**

 void SuspendAllInterrupts(void); void ResumeAllInterrupts(void);

 #ifndef \_OS\_H\_ #define \_OS\_H\_

void StartOS(void);

#include "user\_main.h"

{

 } 

{

 } 

{

}

{

 } 

54 of 61

#endif

// ...

// ...

void StartOS(void)

#include "tool-vendor\_binding.h"

void SuspendAllInterrupts(void)

void ResumeAllInterrupts(void)

const int myCoreId = 0;

OS\_TASK\_Task\_Cylinder0();

<span id="page-53-0"></span>**B.1.3 ARTI Arbitrary Instrumentation**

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

// for testing the ARTI interface, we call the task UserTask1 here

**Listing B.5: Example for arbitrary (user code) instrumentation header**

**Listing B.6: Example for arbitrary (user code) instrumentation source**

ARTI\_TRACE(USER, Ingnition\_Control, Cylinder0, 0, IgnitionStart,

ARTI\_TRACE(USER, Ingnition\_Control, Cylinder0, 0, IgnitionStop, 53)

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

directly (rather than implementing an OS) ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OS\_SHORT\_NAME, myCoreId, OsTask\_Start, OS\_TASK\_Task\_Cylinder0\_ID);

 ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OS\_SHORT\_NAME, myCoreId, OsTask\_Stop, OS\_TASK\_Task\_Cylinder0\_ID);

<sup>15</sup> ARTI\_TRACE(USER, Ingnition\_Control, Cylinder1, 0, IgnitionStart,

<sup>17</sup> ARTI\_TRACE(USER, Ingnition\_Control, Cylinder1, 0, IgnitionStop, 77)

<sup>13</sup> TASK(Task\_Cylinder1)

77);

<sup>24</sup> exit(EXIT\_SUCCESS);

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**>**

55 of 61

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

<span id="page-54-0"></span>**B.2 ARXML Representation of Instrumentation**

Examplary value of the ArtiHook container for OsTask\_Start

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OS\_SHORT\_NAME**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

ArtiDefs/Arti/ArtiHook**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Arti/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiParameterTypeMap\_TaskCylinderId**</VALUE-REF>**

— AUTOSAR CONFIDENTIAL —

Arti/ArtiHook/ArtiHookEventParameterTypeRef**</DEFINITION-REF**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

;

<sup>16</sup> // inject

<sup>20</sup> int main(void)

<sup>22</sup> StartOS();

<sup>26</sup> return -1;

<sup>14</sup> {

<sup>18</sup> } 19

<sup>21</sup> {

23

25

<sup>27</sup> }

**Example B.1**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ ArtiOs/ArtiOsInstance/ArtiOsEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ ArtiOs/ArtiOsInstance/ArtiOsTaskHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ ArtiOs/ArtiOsInstance/ArtiOsTaskHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<SHORT-NAME>**ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Arti/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

ArtiDefs/ArtiOs/ArtiOsInstance**</DEFINITION-REF>**

ArtiHook\_ArtiOs\_TaskStart**</VALUE-REF>**

ArtiHook\_ArtiOs\_TaskStop**</VALUE-REF>**

ArtiParameterTypeMap\_Core**</VALUE-REF>**

Examplary value of the ArtiOsInstance container using the hooks

**<SHORT-NAME>**ArtiOsInstance\_Conf**</SHORT-NAME>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

Examplary value of the ArtiHook container for arbitrary use

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

ArtiDefs/Arti/ArtiHook**</DEFINITION-REF>**

**<VALUE>**Ignition\_Control**</VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**>**

Vendor1Os**</VALUE-REF>**

**Example B.2**

**Example B.3**

56 of 61

**</ECUC-REFERENCE-VALUE>**

Arti/ArtiHook/ArtiHookInstanceParameterTypeRef**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

Arti/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

Examplary value of an ArtiGenericComponentClass container with parameters holding

ArtiGeneric/ArtiGenericComponentClass/

**<SHORT-NAME>**IgnitionStart**</SHORT-NAME>**

ArtiGenericComponentClassName**</DEFINITION-REF>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>**ArtiGenericComponentClass\_IgnitionControl**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<ECUC-TEXTUAL-PARAM-VALUE>**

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

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<VALUE>**Ignition Start**</VALUE>**

**<VALUE>**IGNITION\_START**</VALUE>**

**<PARAMETER-VALUES>**

**Example B.4**

hooks

57 of 61

**<SHORT-NAME>**IgnitionStop**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**<VALUE>**Ignition Stop**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**IGNITION\_STOP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

Vendor1ArtiGeneric/

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<VALUE>**Ignition Cylinder 0**</VALUE>**

**REF>**

**Example B.5**

58 of 61

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

Examplary value of an ArtiGenericComponentInstance container using the hooks

ArtiGeneric/ArtiGenericComponentInstance/

ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentClassRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<SHORT-NAME>**IgnitionCyl0Start**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>**ArtiGenericComponentInstance\_IgnitionCyl0**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

ArtiGenericComponentInstanceName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

ArtiGenericComponentClass\_IgnitionControl**</VALUE-REF>**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiDefs/ArtiGeneric/ArtiGenericComponentInstance**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

> /ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

/ArtiGeneric/ArtiGenericComponentInstance/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

ArtiGenericComponentClassParameterRef**</DEFINITION-REF>**

ArtiGenericComponentClass\_IgnitionControl/IgnitionStart

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

ArtiGenericComponentInstanceParameter/ArtiHookRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</VALUE-REF**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

> /ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

/ArtiGeneric/ArtiGenericComponentInstance/

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

ArtiGenericComponentClassParameterRef**</DEFINITION-REF>**

ArtiGenericComponentClass\_IgnitionControl/IgnitionStop**<**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

ArtiGenericComponentInstanceParameter/ArtiHookRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStop**</VALUE-REF>**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**/VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

59 of 61

Vendor1ArtiGeneric/

**<SHORT-NAME>**IgnitionCyl0Stop**</SHORT-NAME>**

**>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

Vendor1ArtiGeneric/

| 'sizeof' unary\_expression | 'sizeof' '(' type\_name ')' ;

This section describes the grammar of Expressions using the Extended Backus-Naur

AND\_expression = equality\_expression { '&' equality\_expression } ;

relational\_expression = shift\_expression { ( '<' | '>' | '<=' | '>=' ) shift\_expression } ;

cast\_expression } ;

appl\_identifier } ; primary\_expression = appl\_identifier | constant | '(' expression ')' ;

— AUTOSAR CONFIDENTIAL —

relational\_expression } ;

additive\_expression } ;

unary\_expression = postfix\_expression | unary\_operator cast\_expression

multiplicative\_expression } ;

postfix\_expression = primary\_expression { '[' expression ']' | ( '.' | '->' )

type\_specifier = 'void' | 'char' | 'short' | 'int' | 'long' | 'float' |

floating\_constant | enumeration\_constant ;

'double' | 'signed' | 'unsigned' | type\_def\_name ;

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

exclusive\_OR\_expression = AND\_expression { '^' AND\_expression } ;

equality\_expression = relational\_expression { ( '==' | '!=' )

shift\_expression = additive\_expression { ( '<<' | '>>' )

multiplicative\_expression = cast\_expression { ( '\*' | '/' | '%' )

unary\_operator = '&' | '\*' | '+' | '-' | '~' | '!' ;

type\_def\_name = appl\_identifier;

additive\_expression = multiplicative\_expression { ( '+' | '-' )

cast\_expression = { '(' type\_name ')' } unary\_expression ;

constant = integer\_constant | character\_constant |

type\_name = type\_specifier { type\_specifier } [ '\*' ] ;

expression = logical\_OR\_expression { '?' expression ':' expression } ; logical\_OR\_expression = logical\_AND\_expression { '||' logical\_AND\_expression } ; logical\_AND\_expression = inclusive\_OR\_expression { '&&' inclusive\_OR\_expression } ; inclusive\_OR\_expression = exclusive\_OR\_expression { '|' exclusive\_OR\_expression } ;

<span id="page-59-0"></span>**C Expression Syntax**

Form.

60 of 61

integer\_constant represents an integer number, where the standard C convention

character\_constant follows the C definition for a character, including the support of

appl\_identifier represents any C identifier and represents application symbols.

floating\_constant follows the C definition for a floating point number. enumeration\_constant follows the C definition for an "enum" constant.

address-operator (&).

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

• Whitespace (blank, TAB) between terminals is ignored.

• All keywords and identifiers are case-sensitive.

is used for decimal, hexadecimal and octal notation.

all standard escape sequences, such as '\n', '\t' etc.

exception to this constraint is when using the unary

These symbols rely on symbolic information retrieved from the debug information of the application and must have 'external linkage' scope (e.g. global C variables). The symbol value is only valid after the application has executed its initialization 5 4 phase (typically this is the system startup code before reaching the applications entry point, which is main() in C). The only

Where:

Further rules:

61 of 61