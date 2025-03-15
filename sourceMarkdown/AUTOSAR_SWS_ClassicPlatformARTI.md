**Document Title** Specification of AUTOSAR

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 923

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 R4.4.0

1 of 52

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

2 of 52

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-7-3) 8

[5 Dependencies to other modules](#page-8-2) 9

[6 Requirements Tracing](#page-8-3) 9

[7 Functional specification](#page-9-0) 10

[8 API specification](#page-11-0) 12

[9 Sequence diagrams](#page-14-3) 15

[10 Configuration specification](#page-15-0) 16

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

[10.1 How to read this chapter](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [10.2 ARTI Parameters](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [10.2.1 ArtiConstant](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [10.2.2 ArtiExpression](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [10.2.3 ArtiHook](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [10.2.4 ArtiObjectClassParameter](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [10.2.5 ArtiObjectInstanceParameter](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [10.2.6 ArtiParameterTypeMap](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [10.3 ARTI Generic Container](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[7.1 ARTI Module Description](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.2 ARTI Hook Implementation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11

[8.1 Imported types](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.2 Type definitions](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.3 Function definitions](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.4 Callback notifications](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.5 Scheduled functions](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.6 Expected interfaces](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.6.1 Mandatory interfaces](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [8.6.1.1 ARTI Tracing Macro](#page-12-1) . . . . . . . . . . . . . . . . . . 13 [8.6.2 Optional interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.6.3 Configurable interfaces](#page-14-1) . . . . . . . . . . . . . . . . . . . . . 15 [8.7 Service Interfaces](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 52

[10.3.1 ArtiGenericComponentClass](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [10.3.2 ArtiGenericComponentInstance](#page-35-0) . . . . . . . . . . . . . . . . 36 [10.4 Published Information](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[A Not applicable requirements](#page-39-1) 40

[B Example](#page-39-2) 40

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

4 of 52

[B.1 ARTI Instrumentation](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [B.1.1 ARTI Tool Binding \(ARTI.h\)](#page-40-1) . . . . . . . . . . . . . . . . . . . 41 [B.1.2 ARTI OS Instrumentation](#page-44-0) . . . . . . . . . . . . . . . . . . . . 45 [B.1.3 ARTI Arbitrary Instrumentation](#page-45-0) . . . . . . . . . . . . . . . . . 46 [B.2 ARXML Representation of Instrumentation](#page-46-0) . . . . . . . . . . . . . . . . 47

<span id="page-4-0"></span>**1 Introduction and functional overview**

Currently, the specification is in state "draft".

behavior as well as round-trip engineering.

operating system ("OS awareness"), is required.

• Support of distributes systems and multi-core

phases of the V-model.

threads etc.

• Support of TIMEX

5 of 52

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

6 of 52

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

7 of 52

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

8 of 52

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

<span id="page-8-7"></span><span id="page-8-6"></span><span id="page-8-5"></span><span id="page-8-4"></span>**Requirement Description Satisfied by [Req\_Id\_0]** No description [\[SWS\\_XYZ\\_00002\]](#page-11-7) **[Req\_Id\_1]** No description [\[SWS\\_XYZ\\_00999\]](#page-39-3) **[Req\_Id\_2]** No description [\[SWS\\_XYZ\\_00999\]](#page-39-3) **[Req\_Id\_3]** No description [\[SWS\\_XYZ\\_00999\]](#page-39-3)

<span id="page-8-1"></span>**4.2 Applicability to car domains**

<span id="page-8-3"></span>**6 Requirements Tracing**

<span id="page-8-0"></span>**4.1 Limitations**

capabilities.

...

9 of 52

<span id="page-9-0"></span>**7 Functional specification**

• ARTI module description

context.

• Constants

10 of 52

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

A Constant is represented by the container ArtiConstant (see chapter [10.2.1\)](#page-17-0).

— AUTOSAR CONFIDENTIAL —

chapter [7.1\)](#page-9-1) and are only meaningful in the context of an object.

An Expression defines how a specific value can be accessed on the target by a debugger to display a current state of the application. Expressions are like C expression but limited so that they can be evaluated statically. Hence only accesses to global variables are allowed, and only unary, binary and trinary oparators are allowed. Especially accesses to local variables and calls to functions are not al-

Expressions are referred to by an object information (see "Object Information" in chapter [7.1\)](#page-9-1) and are used to define the evaluation of parameters values therein. An Expression is represented by the container ArtiExpression (see chap-

Hook definitions contain information about which hooks are present in the module and how they look like. These hook definitions are used to create the hook

A Hook definition is represented by the container ArtiHook (see chapter [10.2.3\)](#page-19-0).

Objects within a module (e.g. an "OsTask") get an own representation in the ARTI module description. The object information contains references to the original object as well as references to the expressions and hooks used for this object. All objects of a specific kind are collected in a container. The detailed layout of

ARTI is able to define objects that should show up in a debugger or when tracing, even if those are not standard AUTOSAR objects (e.g. user defined, or additional

The ARTI hook implementations are generated by a tool that consumes the ARTI de-

This file contains all macros that are used in the modules supporting ARTI to instrument certain events. It may also contain the implementation of the macro,

This file contains the actual implementation of each macro, if it is not empty or

All events that are not active will be mapped to an empty macro definition. All events that are active will be expanded to the implementation of the instrumentation. The

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

implementation and to trace the information defined by the hook.

an object within a specific module is defined in the according SWS.

OS features like semaphores). See chapter [10.3.](#page-29-0)

scription files. They are mainly represented by two files:

or may refer to an implementation in ARTI.c.

not implemented in the ARTI.h file.

This is similar to what is already done in ORTI.

• Expressions

lowed.

ter [10.2.2\)](#page-18-0).

• Hook definitions

• Object information

• Generic components

• ARTI.h

• ARTI.c

11 of 52

<span id="page-10-0"></span>**7.2 ARTI Hook Implementation**

actual implementation depends on the hardware and software capabilities of the tracing tool. Thus, it depends on the used tracing tool, how the macros are implemented. ARTI

This section lists all imported types used by the API. Even if ARTI does not require new types, some RTE or Component types can be used within the configuration of the hook functions. Therefore ARTI also has the standardized include structure (see

ARTI does not have any functions directly called by Basic Software Scheduler.

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

In this chapter all interfaces required from other modules are listed.

shall provide examples for standard ways of tracing in hardware or software.

<span id="page-11-0"></span>**8 API specification**

**[SWS\_XYZ\_00002]** d c*[\(Req\\_Id\\_0\)](#page-8-4)*

ARTI does not add any type definitions.

<span id="page-11-3"></span>**8.3 Function definitions**

ARTI does not add any functions.

<span id="page-11-4"></span>**8.4 Callback notifications**

<span id="page-11-5"></span>**8.5 Scheduled functions**

<span id="page-11-6"></span>**8.6 Expected interfaces**

12 of 52

ARTI does not provide any callback functions.

<span id="page-11-2"></span>**8.2 Type definitions**

<span id="page-11-7"></span>SRS\_BSW\_00447) for modules with service interfaces.

<span id="page-11-1"></span>**8.1 Imported types**

There is only one ARTI macro with a set of parameters which define the semantic of the macro. This macro is used by all modules with ARTI trace capabilities, therefore

Some of the parameters come as tokens (literal text) rather than as symbolic identifiers. This allows a macro definition to concatenate these parameters to more specific and efficient macros. Passing and evaluating all parameters as symbolic identifiers at run-

Such an implementation will generate one hook for all the possible combinations of \_className, \_eventName, \_instanceName and \_contextName and pass parameters instance\_id and event\_value at run-time only. The parameters' meanings are de-

**NOSUSP** indicating that the hook gets called in a context where interrupts are

**\_className** Token, literal text, name of the class of macros. Classes can be one of

**instanceParameter** Index [uint32] 0..4294967295 of the instance of a particular

**\_eventName** Token, literal text, name of the event as defined for a particular class (e.g.

**eventParameter** A [uint32] 0..4294967295 value as an argument to an event (e.g.

All modules which shall support ARTI tracing shall add calls to this macro with the

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

\_className and \_instanceName, the index should start with 0 and be consecu-

the predefined classes (e.g. AR\_OS) in this document or user defined.

ARTI based instrumentation can easily be disabled on a global level.

time would be very costly especially by means of run-time consumption.

<sup>2</sup> instance\_id, \_eventName, event\_value) \ <sup>3</sup> ARTI\_TRACE ## \_ ## \_className ## \_ ## \_eventName \ <sup>4</sup> ## \_ ## \_contextName ( (instance\_id), (event\_value) )

**\_contextName** Token, literal text, name of the context. One of the following:

**SPRVSR** indicating that the called hook may disable interrupts

**USER** indicating the called hook cannot disable interrupts

Here is a possible implementation of the generic ARTI\_TRACE macro:

<sup>1</sup> #define ARTI\_TRACE( \_contextName, \_className, \

ARTI\_TRACE(\_contextName, \_className, \_instanceName,

instanceParameter, \_eventName, eventParameter)

<span id="page-12-0"></span>**8.6.1 Mandatory interfaces**

<span id="page-12-1"></span>**8.6.1.1 ARTI Tracing Macro**

scribed in the following.

tive.

13 of 52

OsTask\_Start).

module specific parameters.

Task Index).

disabled

**\_instanceName** Name of an instance

The parameters that are marked as *token, literal text* can't be:

symbols within *ARTI.h* depending on the trace tool.

same physical CPU core (e.g. Hypervisor)

These parameters are meant to be subject of *token concatenation* by the C preprocessor or the trace tool provider (provider of *ARTI.h*) chooses to map these tokens to

**1 OS on 2 cores** the OS short name is *OsA*, the OS manages three physical CPU

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

— AUTOSAR CONFIDENTIAL —

**2 OSs on 4 cores** the OS short names are *OsA* and *OsB* each OS manages two

**2 OSs on 1 physical core** the OS short names are *OsA* and *OsB*, both run on the

• C macros

• variables

• constants

Examples:

cores.

\*/

\*/

\*/

\*/

\*/

\*/

\*/

14 of 52

physical CPU cores.

• enumerations

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsB, 1, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 1

*OsB* each OS manages two virtual CPU cores (e.g. Hypervisor manages the

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0

• ARTI\_TRACE(NOSUSP, AR\_TASK\_SCHEDULER, OsB, 1, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 1

• ARTI\_TRACE(SPRVSR, AMODULE, AModule1, 0, Thing\_Start, 123);

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**AMODULE, a defined class** with a single instance called AModule1.

**2 OSs, 2 virtual cores each and 3 physical cores** the OS short names are *OsA* and

\*/

\*/

\*/

\*/

\*/

<span id="page-14-0"></span>**8.6.2 Optional interfaces**

<span id="page-14-1"></span>**8.6.3 Configurable interfaces**

<span id="page-14-2"></span>**8.7 Service Interfaces**

Not applicable yet.

15 of 52

<span id="page-14-3"></span>**9 Sequence diagrams**

ARTI does not define optional interfaces.

ARTI does not define configurable interfaces.

ARTI does not provide any service interfaces.

three physical CPU cores).

<span id="page-15-0"></span>**10 Configuration specification**

vendor or user specific) ARTI objects.

<span id="page-15-1"></span>**10.1 How to read this chapter**

*Module SWS Item* **ARTI\_Arti\_xxxx**

SWS\_BSWGeneral.

<span id="page-15-2"></span>**10.2 ARTI Parameters**

*Module Name* Arti

*Post-Build Variant Support* true

*Included Containers*

16 of 52

Chapter [10.4](#page-39-0) specifies published information of ARTI.

SWS\_RTE, chapter "Configuration of ARTI Information".

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-15-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-15-2) specifies the structure (containers) and the parameters used by the ARTI containers defined in chapters [10.3](#page-29-0) and in the SWS documents of other modules.

Chapter [10.3](#page-29-0) specifies the structure (containers) and the parameters of generic (i.e.

Containers and parameters that are related to the OS module are specified in

Containers and parameters that are related to the RTE module are specified in

For details refer to the chapter 10.1 "Introduction to configuration specification" in

*Module Description* The "Arti" module specifies all configuration parameters used by the ARTI containers

other modules.

*Supported Config Variangs* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

— AUTOSAR CONFIDENTIAL —

"ArtiGenericComponentClass" and

"ArtiGenericComponentInstance" and SWS documents of

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

SWS\_OS, chapter "Containers and configuration parameters for ARTI".

intend to leave Chapter [10.1](#page-15-1) in the specification to guarantee comprehension.

debugger can evaluate. This is similar to what

pairs to map a parameter value to a display

is already done in ORTI.

present in the module.

Arti object instance.

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/ArtiDefs/Arti

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiConstant**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**<**

AUTOSAR/ArtiDefs/Arti/ArtiExpression**</DEFINITION-REF>**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiHook**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

Arti object class definition.

*Included Containers*

**Example 10.1**

17 of 52

**<AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

Examplary Values of the Arti Container

**<SHORT-NAME>**Vendor1**</SHORT-NAME>**

**</DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**/SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<CONTAINERS>**

**<...>**

**<...>**

**<...>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<SHORT-NAME>**Vendor1Arti**</SHORT-NAME>**

*Container Name Multiplicity Scope / Dependency*

ArtiConstant 0..\* This container holds a constant value.

ArtiExpression 0..\* This container holds a C like expression that a

ArtiHook 0..\* This container represents an ARTI hook that is

ArtiObjectClassParameter 0..\* This container represents a parameter of an

ArtiObjectInstanceParameter 0..\* This container represents a parameter of an

ArtiParameterTypeMap 0..\* This container represents a map of key/value

string.

ArtiObjectClassParameter\_ArtiHwCore\_CurrentApplication

ArtiObjectInstanceParameter\_CurrentApplicationOnCore0

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiObjectClassParameter**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiObjectInstanceParameter**</**

**<SHORT-NAME>**ArtiParameterTypeMap\_Core**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/ArtiDefs/Arti/ArtiParameterTypeMap**</**

"Constants" in chapter "Functional specification".

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

False

*Description* The ArtiConstant container holds a constant value. See

*Description* This is the constant value for a specific parameter

5

— AUTOSAR CONFIDENTIAL —

**</ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**

**<SHORT-NAME>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

*SWS Item* **ARTI\_Arti\_xxxx** *Container Name* ArtiConstant

*Name* ArtiConstantString

*Type* EcucStringParamDef

**<...>**

<span id="page-17-0"></span>**10.2.1 ArtiConstant**

*Post-Build Variant*

*Configuration Parameters*

*Multiplicity*

18 of 52

4

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/ Arti/ArtiConstant/ArtiConstantString**</DEFINITION-REF>**

can evaluate. See "Expressions" in chapter "Functional

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

False

Pre-Compile

ArtiDefs/Arti/ArtiConstant**</DEFINITION-REF>**

*Description* This container holds a C like expression that a debugger

— AUTOSAR CONFIDENTIAL —

specification".

False

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

Examplary Value of an ArtiConstant Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Front**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

*SWS Item* **ARTI\_Arti\_xxxx** *Container Name* ArtiExpression

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-18-0"></span>**10.2.2 ArtiExpression**

*Post-Build Variant*

*Configuration Parameters*

*Multiplicity*

19 of 52

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

**Example 10.2**

*Class*

*Name* ArtiExpressionString

*Type* EcucStringParamDef

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

Examplary Value of an ArtiExpression Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

*SWS Item* **ARTI\_Arti\_xxxx**

*Container Name* ArtiHook

**NAME>**

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

**Example 10.3**

<span id="page-19-0"></span>**10.2.3 ArtiHook**

20 of 52

*Class*

*Description* This string represents a C like expresion that a debugger

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/ Arti/ArtiExpression/ArtiExpressionString**</DEFINITION-REF>**

the module. See "Hook definitions" in chapter "Functional

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<VALUE>**Os\_ControlledCoreInfo[0U].RunningTask**</VALUE>**

*Description* This container represents an ARTI hook that is present in

5

— AUTOSAR CONFIDENTIAL —

specification".

ArtiDefs/Arti/ArtiExpression**</DEFINITION-REF>**

can evaluate.

Pre-Compile

False

4

*Description* Name of the (schedule) class of macros. Classes can be

*Description* The name of the event as defined for a particular class, or

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

an arbitrary name for generic classes.

one of the predefined classes or user defined.

False

False

Pre-Compile

*Post-Build Variant*

*Post-Build Variant*

*Multiplicity*

*Class*

*Configuration Parameters*

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

21 of 52

*Value Configuration Class* Pre-Compile

*Name* ArtiHookEventName

*Type* EcucStringParamDef

False

Pre-Compile

*Multiplicity Configuration*

*Name* ArtiHookClass

*Type* EcucStringParamDef

*Multiplicity*

*Name* ArtiHookEventParameterTypeRef

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant*

*Multiplicity*

22 of 52

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

*Value Configuration Class* Pre-Compile

*Name* ArtiHookInstance

*Type* EcucStringParamDef

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

number. *Type* Reference to ArtiParameterTypeMap

False

Pre-Compile

*Description* Name of an instance of the (schedule) class.

Pre-Compile

False

*Name* ArtiHookInstanceParameterTypeRef

number. *Type* Reference to ArtiParameterTypeMap

False

*Description* Refers to a parameter type to interpret the hook instance

5

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

*Description* Refers to a parameter type to interpret the hook event

4

Pre-Compile

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

ArtiDefs/Arti/ArtiHook**</DEFINITION-REF>**

**<VALUE>**AR\_TASK\_SCHEDULER**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Arti/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiParameterTypeMap\_TaskId**</VALUE-REF>**

ArtiParameterTypeMap\_Core**</VALUE-REF>**

— AUTOSAR CONFIDENTIAL —

Arti/ArtiHook/ArtiHookEventParameterTypeRef**</DEFINITION-REF**

Arti/ArtiHook/ArtiHookInstanceParameterTypeRef**</DEFINITION-**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

Examplary Value of an ArtiHook Container

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

23 of 52

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Vendor1OsCore**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

*Multiplicity Configuration*

*Class*

**Example 10.4**

<span id="page-23-0"></span>**10.2.4 ArtiObjectClassParameter**

*Post-Build Variant*

*Post-Build Variant*

*Multiplicity*

*Class*

*Configuration Parameters*

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

**Example 10.5**

24 of 52

*Class*

*Value Configuration Class* Pre-Compile

*Name* ArtiParameterTypeMapRef

*Type* Reference to ArtiParameterTypeMap

False

Examplary Value of an ArtiObjectClassParameter Container

Pre-Compile

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

*Multiplicity Configuration*

*Multiplicity*

*SWS Item* **ARTI\_Arti\_xxxx**

*Container Name* ArtiObjectClassParameter

*Description* Represents a parameter of an Arti object class.

False

*Name* ArtiObjectClassParameterDescription

False

Pre-Compile

*Description* Refers to a parameter type to interpret the instance parameter value.

*Description* Description of the Parameter.

*Type* EcucStringParamDef

**<SHORT-NAME>**ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

ArtiObjectClassParameterDescription**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ Arti/ArtiObjectClassParameter/ArtiParameterTypeMapRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/Arti/ArtiObjectClassParameter**</DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-24-0"></span>**10.2.5 ArtiObjectInstanceParameter**

*Post-Build Variant*

*Post-Build Variant*

*Multiplicity*

25 of 52

*Configuration Parameters*

*Unit* – *Range* –

*Post-Build Variant Value* False

*Multiplicity*

*SWS Item* **ARTI\_Arti\_xxxx**

*Name* ArtiConstantRef

*Type* Reference to ArtiConstant

*Container Name* ArtiObjectInstanceParameter

False

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

Arti/ArtiObjectClassParameter/

**<VALUE>**Current Running AUTOSAR Task**</VALUE>**

ArtiParameterTypeMap\_TaskExpr**</VALUE-REF>**

*Description* Represents a parameter of an Arti object instance.

*Description* Refers to a constant representing the value of this

5

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

parameter.

False

**NAME>**

4

*Description* Refers to an expression that evaluates the value of this

Pre-Compile

parameter.

False

Pre-Compile

*Description* Refers to a hook that records this parameter.

Pre-Compile

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

False

Examplary Value of an ArtiObjectInstanceParameter Container

*Multiplicity Configuration*

*Value Configuration Class* Pre-Compile

*Name* ArtiExpressionRef

*Type* Reference to ArtiExpression

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

**<ECUC-CONTAINER-VALUE>**

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

**Example 10.6**

26 of 52

*Class*

*Value Configuration Class* Pre-Compile

*Name* ArtiHookRef

*Type* Reference to ArtiHook

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

*Class*

**<SHORT-NAME>**ArtiObjectInstanceParameter\_CurrentTaskOnCore0**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ Arti/ArtiObjectInstanceParameter/ArtiExpressionRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/Arti/ArtiObjectInstanceParameter**</DEFINITION-REF>**

*Description* A map of key/value pairs to map a parameter value to a

ArtiParameterTypeMapPair 1..\* A key/value pair to map a parameter value to a

*Description* A key/value pair to map a parameter value to a display

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

display string.

display string.

False

*Container Name Multiplicity Scope / Dependency*

string.

False

**NAME>**

**<REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-26-0"></span>**10.2.6 ArtiParameterTypeMap**

*Post-Build Variant*

*Included Containers*

*Included Containers*

*Post-Build Variant*

*Configuration Parameters*

*Multiplicity*

27 of 52

*Multiplicity*

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

*SWS Item* **ARTI\_Arti\_xxxx**

*SWS Item* **ARTI\_Arti\_xxxx**

*Container Name* ArtiParameterTypeMapPair

*Container Name* ArtiParameterTypeMap

*Name* Input

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Name* Output

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**</DEFINITION-REF>**

*Value Configuration Class* Pre-Compile

Examplary Value of an ArtiParameterTypeMap Container

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

**Example 10.7**

28 of 52

*Class*

*Type* EcucStringParamDef

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

*Type* EcucStringParamDef

*Description* The value given by a parameter to translate.

Pre-Compile

*Description* The string to display for the Input value.

False

Pre-Compile

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskId**</SHORT-NAME>**

**<SHORT-NAME>**TaskHighPrio**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/Arti/ArtiParameterTypeMap**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/Arti/ArtiParameterTypeMap/ArtiParameterTypeMapPair

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

False

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/Input**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/Output**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/Arti/ArtiParameterTypeMap/ArtiParameterTypeMapPair

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/Input**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/Output**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/Arti/ArtiParameterTypeMap/ArtiParameterTypeMapPair

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/Input**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/

ArtiParameterTypeMapPair/Output**</DEFINITION-REF>**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiDefs/Arti/ArtiParameterTypeMap/

ArtiDefs/Arti/ArtiParameterTypeMap/

ArtiDefs/Arti/ArtiParameterTypeMap/

ArtiDefs/Arti/ArtiParameterTypeMap/

ArtiDefs/Arti/ArtiParameterTypeMap/

ArtiDefs/Arti/ArtiParameterTypeMap/

— AUTOSAR CONFIDENTIAL —

**<PARAMETER-VALUES>**

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</DEFINITION-REF>**

**<VALUE>**2**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**LowPriority**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**idle**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**<VALUE>**0**</VALUE>**

**<VALUE>**idle**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS>**

29 of 52

**<PARAMETER-VALUES>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**HighPriority**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**TaskLowPrio**</SHORT-NAME>**

the object (similar to a "class" definition in C).

**</ECUC-CONTAINER-VALUE>**

<span id="page-29-0"></span>**10.3 ARTI Generic Container**

*Post-Build Variant*

*Included Containers*

*Included Containers*

*Multiplicity*

**Example 10.8**

30 of 52

**<AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

*Container Name* ArtiGeneric

Examplary Values of the ArtiGeneric Container

**<SHORT-NAME>**Vendor1**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**NAME>**

**>**

**<...>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

ArtiGeneric**</DEFINITION-REF>**

**<SHORT-NAME>**Vendor1ArtiGeneric**</SHORT-NAME>**

AUTOSAR/ArtiDefs/ArtiGeneric/

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/ArtiDefs/

ArtiGenericComponentClass**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME**

**<SHORT-NAME>**ArtiGenericComponentClass\_RteWiperSwc**</SHORT-**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

*SWS Item* **ARTI\_ArtiGeneric\_xxxx**

module.

False

*Container Name Multiplicity Scope / Dependency*

*Description* The "ArtiGeneric" container contains definitions for generic

ArtiGenericComponentClass 0..\* The "class" definition describes the layout of

ArtiGenericComponentInstance 0..\* The "instance" definition describes a specific

objects, i.e. not belonging to a standard AUTOSAR

instantiated object.

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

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

ArtiGenericComponentClass**</DEFINITION-REF>**

ArtiGenericComponentClass**</DEFINITION-REF>**

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

AUTOSAR/ArtiDefs/ArtiGeneric/

*Description* The "class" definition describes the layout of the object

5

— AUTOSAR CONFIDENTIAL —

(similar to a "class" definition in C).

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<...>**

**<...>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**<...>**

31 of 52

<span id="page-30-0"></span>**10.3.1 ArtiGenericComponentClass**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**NAME>**

*SWS Item* **ARTI\_ArtiGeneric\_xxxx** *Container Name* ArtiGenericComponentClass

**NAME>**

**NAME>**

4

False

*Name* ArtiGenericComponentClassDescription

False

*Name* ArtiGenericComponentClassName

False

*Container Name Multiplicity Scope / Dependency*

ArtiGenericComponentClassParameter 0..\* Parameter definition of a class.

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

Pre-Compile

Pre-Compile

*Description* Description of the class. *Type* EcucStringParamDef

*Post-Build Variant*

*Post-Build Variant*

*Multiplicity*

*Class*

*Configuration Parameters*

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Included Containers*

*Post-Build Variant*

*Multiplicity*

*Class*

32 of 52

*Value Configuration Class* Pre-Compile

*Description* Name of the class. *Type* EcucStringParamDef

*Multiplicity Configuration*

*Multiplicity*

*SWS Item* **ARTI\_ArtiGeneric\_xxxx**

*Post-Build Variant*

*Post-Build Variant*

*Multiplicity*

*Class*

*Configuration Parameters*

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

33 of 52

*Value Configuration Class* Pre-Compile

*Description* Name of the parameter *Type* EcucStringParamDef

*Multiplicity Configuration*

*Multiplicity*

*Description* Parameter definition of a class.

*Description* Description of the parameter

*Type* EcucStringParamDef

*Container Name* ArtiGenericComponentClassParameter

False

False

Pre-Compile

*Name* ArtiGenericComponentClassParameterName

False

Pre-Compile

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

*Name* ArtiGenericComponentClassParameterDescription

*Name* ArtiParameterTypeMapRef

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AMODULE**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**<VALUE>**Running Thing**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

**Example 10.9**

34 of 52

*Class*

value. *Type* Reference to ArtiParameterTypeMap

False

Examplary Value of an ArtiGenericComponentClass Container

Pre-Compile

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

ArtiGenericComponentClassName**</DEFINITION-REF>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

— AUTOSAR CONFIDENTIAL —

ArtiGeneric/ArtiGenericComponentClass/

**<SHORT-NAME>**AMODULE\_RUNNINGTHING**</SHORT-NAME>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

*Description* Refers to a parameter type to interpret the parameter

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti

/ArtiParameterTypeMap\_RunningThing**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiGenericComponentClassParameter/

/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter/ ArtiParameterTypeMapRef**</DEFINITION-REF>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter/ ArtiParameterTypeMapRef**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

/ArtiParameterTypeMap\_ThingStart**</VALUE-REF>**

**<VALUE>**RUNNINGTHING**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

35 of 52

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**Thing start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**THING\_START**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**AMOULE\_THINGSTART**</SHORT-NAME>**

<span id="page-35-0"></span>**10.3.2 ArtiGenericComponentInstance**

*Post-Build Variant*

*Post-Build Variant*

*Multiplicity*

*Class*

*Configuration Parameters*

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

36 of 52

*Value Configuration Class* Pre-Compile

*Description* Name of the instance. *Type* EcucStringParamDef

*Multiplicity Configuration*

*Multiplicity*

*SWS Item* **ARTI\_ArtiGeneric\_xxxx**

*Description* Description of the instance.

*Type* EcucStringParamDef

*Container Name* ArtiGenericComponentInstance

object.

False

*Name* ArtiGenericComponentInstanceDescription

False

*Name* ArtiGenericComponentInstanceName

False

Pre-Compile

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

Pre-Compile

*Description* The "instance" definition describes a specific instantiated

*Name* ArtiGenericComponentClassRef

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Included Containers*

*Post-Build Variant*

*Post-Build Variant*

*Multiplicity*

*Class*

37 of 52

*Configuration Parameters*

*Unit* – *Range* –

*Post-Build Variant Value* False

*Multiplicity Configuration*

*Multiplicity*

*Post-Build Variant*

*Multiplicity*

*Class*

*Description* Refers to a ArtiGenericComponentClass of which this object is instantiated.

*Type* Reference to ArtiGenericComponentClass

Pre-Compile

False

*Container Name Multiplicity Scope / Dependency*

*Container Name* ArtiGenericComponentInstanceParameter

parameter.

False

Pre-Compile

*Description* Parameter definition of an instance.

False

*SWS Item* **ARTI\_ArtiGeneric\_xxxx**

*Name* ArtiConstantRef

*Type* Reference to ArtiConstant

ArtiGenericComponentInstanceParameter 0..\* Parameter definition of an instance.

*Description* Refers to an ArtiConstant that represents the value of this

5

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

4

*Description* Refers to an ArtiExpression that evaluates the value of this

parameter.

False

Pre-Compile

*Name* ArtiGenericComponentClassParameterRef

False

Pre-Compile

*Description* Refers to an ArtiGenericComponentClassParameter that defines this parameter. *Type* Reference to ArtiGenericComponentClassParameter

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

*Value Configuration Class* Pre-Compile

*Name* ArtiExpressionRef

*Type* Reference to ArtiExpression

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

38 of 52

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

*Class*

*Name* ArtiHookRef

*Unit* – *Range* –

*Post-Build Variant Value* False

*Scope* ECU *Dependency* –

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

**REF>**

*Value Configuration Class* Pre-Compile

*Multiplicity Configuration*

*Post-Build Variant*

*Multiplicity*

**Example 10.10**

39 of 52

*Class*

*Type* Reference to ArtiHook

*Description* Refers to a hook that records this parameter.

Pre-Compile

False

Examplary Value of an ArtiGenericComponentInstance Container

**<SHORT-NAME>**ArtiGenericComponentInstance\_AModule1**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

ArtiGenericComponentInstanceName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE**</VALUE**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiGeneric/ArtiGenericComponentInstance/

ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentClassRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<SHORT-NAME>**AModule1\_RUNNINGTHING**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

ArtiDefs/ArtiGeneric/ArtiGenericComponentInstance**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiExpression\_ArtiGeneric\_AModule1\_RunningThing**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

ArtiGenericComponentClassParameterRef**</DEFINITION-REF>**

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE/

ArtiGenericComponentInstanceParameter/ArtiExpressionRef

/ArtiGeneric/ArtiGenericComponentInstance/

/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

AMODULE\_RUNNINGTHING**</VALUE-REF>**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-39-3"></span>**[SWS\_XYZ\_00999]** d These requirements are not applicable to this specification. c

The example provided in this chapter demonstrates how to apply ARTI to an operating system and also how to use ARTI from within the application to trace some user-defined data. It also shows how the generic ARTI\_TRACE macro can be mapped to different tracing implementations. In the example, these first tracing implementations is provided

The C code of the example compiles but is not functional. The operating system is boiled down to three functions: SuspendAllInterrupts, ResumeAllInterrupts and StartOS. The application code defined the main function and two tasks:

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-39-1"></span>**A Not applicable requirements**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-39-0"></span>**10.4 Published Information**

*[\(Req\\_Id\\_1,](#page-8-5) [Req\\_Id\\_2,](#page-8-6) [Req\\_Id\\_3\)](#page-8-7)*

by VENDOR\_A the second by VENDOR\_B.

Task\_Cylinder0 and Task\_Cylinder1.

<span id="page-39-2"></span>**B Example**

40 of 52

**</DEFINITION-REF>**

Section [B.1](#page-40-0) holds all the C code demonstrating the ARTI instrumentation and sec-

**Listing B.1: Example for ARTI.h**

<sup>8</sup> # define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

(uint32\_t instanceParameter, uint32\_t event\_value);

uint32\_t instanceParameter, uint32\_t event\_value);

uint32\_t instanceParameter, uint32\_t event\_value);

uint32\_t instanceParameter, uint32\_t event\_value);

(uint32\_t instanceParameter, uint32\_t event\_value);

uint32\_t instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, \_eventName, event\_value) \

<sup>9</sup> (void)TraceImpl ## \_ ## \_className ## \_ ## \_eventName ## \_ ##

<sup>12</sup> void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Start\_OS\_SHORT\_NAME\_SPRVSR

<sup>13</sup> void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(

<sup>15</sup> void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(

<sup>16</sup> void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(

<sup>18</sup> void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP

<sup>19</sup> void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

<sup>22</sup> void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder0\_USER(uint32\_t

<sup>23</sup> void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder0\_USER(uint32\_t

<sup>25</sup> void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder1\_USER(uint32\_t

<sup>26</sup> void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder1\_USER(uint32\_t

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

<sup>30</sup> # define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

\_instanceName ## \_ ## \_contextName( (instanceParameter), (

instanceParameter, \_eventName, event\_value) \

tion [B.1.3](#page-45-0) contains the corresponding ARXML code.

<span id="page-40-0"></span>**B.1 ARTI Instrumentation**

<span id="page-40-1"></span>**B.1.1 ARTI Tool Binding (ARTI.h)**

<sup>4</sup> #include <stdint.h>

<sup>6</sup> #if defined VENDOR\_A <sup>7</sup> /\* ARTI Trace Macro \*/

3

5

10

14

17

20

24

27

41 of 52

<sup>28</sup> #elif defined VENDOR\_B <sup>29</sup> /\* ARTI Trace Macro \*/

<sup>1</sup> #ifndef \_TOOL\_VENDOR\_BINDING\_H\_ <sup>2</sup> #define \_TOOL\_VENDOR\_BINDING\_H\_

event\_value) )

<sup>21</sup> /\* Prototypes for Ingnition\_Control \*/

<sup>11</sup> /\* Prototypes for AR\_CP\_OS\_TASKSCHEDULER \*/

(void)TraceImpl ## \_ ## \_className ## \_ ## \_contextName( (

 void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t

 void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t

 void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t

 void TraceImpl\_Ingnition\_Control\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_Ingnition\_Control\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_Ingnition\_Control\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

 # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, event\_value) (void)0

**Listing B.2: Example for ARTI.c**

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

event\_value) )

/\* Defines for AR\_CP\_OS\_TASKSCHEDULER \*/

/\* Defines for Ingnition\_Control \*/

/\* Prototypes for AR\_CP\_OS\_TASKSCHEDULER \*/

/\* Prototypes for Ingnition\_Control \*/

 /\* Instance Names \*/ #define OS\_SHORT\_NAME (0)

 /\* Instance Names \*/ #define Cylinder0 (0) #define Cylinder1 (1)

/\* Event Names \*/

 #define OsTask\_Start (0) #define OsTask\_Stop (1)

 #define IgnitionStart (0) #define IgnitionStop (1)

event\_value);

event\_value);

event\_value);

/\* Event Names \*/

 

42 of 52

#else

#endif

#endif

#include <stdint.h>

#include "tool-vendor\_binding.h"

 /\* Stubs for intrinsics \*/ #define \_\_disable() ((void)(0)) #define \_\_enable() ((void)(0))

#include "os.h"

\_instanceName), (instanceParameter), (\_eventName), (

void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Start\_OS\_SHORT\_NAME\_SPRVSR

TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(

TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(

TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(

TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP

void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

(uint32\_t instanceParameter, uint32\_t event\_value)

uint32\_t instanceParameter, uint32\_t event\_value)

uint32\_t instanceParameter, uint32\_t event\_value)

uint32\_t instanceParameter, uint32\_t event\_value)

(uint32\_t instanceParameter, uint32\_t event\_value)

(void)event\_value; // avoid warning "unused parameter"

uint32\_t instanceParameter, uint32\_t event\_value)

(void)event\_value; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

instanceParameter, event\_value);

instanceParameter, event\_value);

instanceParameter, event\_value);

instanceParameter, event\_value);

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

43 of 52

#if defined VENDOR\_A

\_\_disable();

\_\_enable();

\_\_disable();

\_\_enable();

SuspendAllInterrupts();

ResumeAllInterrupts();

SuspendAllInterrupts();

ResumeAllInterrupts();

// actual tracing code goes here

// actual tracing code goes here

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder0\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStart\_Cylinder1\_USER(uint32\_t

void TraceImpl\_Ingnition\_Control\_IgnitionStop\_Cylinder1\_USER(uint32\_t

(void)instanceParameter; // avoid warning "unused parameter"

 void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t

 void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

(void)event\_value; // avoid warning "unused parameter"

 TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_NOSUSP(instanceName, instanceParameter, eventName, event\_value);

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

instanceParameter, uint32\_t event\_value)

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

event\_value)

event\_value)

\_\_disable();

\_\_enable();

// actual tracing code goes here

// actual tracing code goes here

// actual tracing code goes here

// actual tracing code goes here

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

44 of 52

{

 } 

{

 } 

{

 } 

{

 } 

{

45 of 52

 } 

#else

#endif

\_\_disable();

\_\_enable();

SuspendAllInterrupts();

ResumeAllInterrupts();

<span id="page-44-0"></span>**B.1.2 ARTI OS Instrumentation**

SuspendAllInterrupts();

ResumeAllInterrupts();

event\_value)

// actual tracing code goes here

eventName, event\_value);

eventName, event\_value);

// actual tracing code goes here

 TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_NOSUSP(instanceName, instanceParameter, eventName, event\_value);

 (void)instanceName; // avoid warning "unused parameter" (void)instanceParameter; // avoid warning "unused parameter"

 (void)eventName; // avoid warning "unused parameter" (void)event\_value; // avoid warning "unused parameter"

 void TraceImpl\_AR\_CP\_OS\_TASKSCHEDULER\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t

 void TraceImpl\_Ingnition\_Control\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_Ingnition\_Control\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_Ingnition\_Control\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_Ingnition\_Control\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_Ingnition\_Control\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

**Listing B.3: Example for OS instrumentation header**

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

 (void)instanceName; // avoid warning "unused parameter" (void)instanceParameter; // avoid warning "unused parameter"

 (void)eventName; // avoid warning "unused parameter" (void)event\_value; // avoid warning "unused parameter"

#define TASK(\_taskname) void OS\_TASK ## \_ ## \_taskname(void)

**Listing B.4: Example for OS instrumentation source**

// for testing the ARTI interface, we call the task UserTask1 here

ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASKSCHEDULER, OS\_SHORT\_NAME, myCoreId,

ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASKSCHEDULER, OS\_SHORT\_NAME, myCoreId,

**Listing B.5: Example for arbitrary (user code) instrumentation header**

**Listing B.6: Example for arbitrary (user code) instrumentation source**

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

directly (rather than implementing an OS)

OsTask\_Start, OS\_TASK\_Task\_Cylinder0\_ID);

OsTask\_Stop, OS\_TASK\_Task\_Cylinder0\_ID);

 #ifndef \_OS\_H\_ #define \_OS\_H\_

void StartOS(void);

#include "user\_main.h"

 void SuspendAllInterrupts(void); void ResumeAllInterrupts(void);

#include "tool-vendor\_binding.h"

void SuspendAllInterrupts(void)

void ResumeAllInterrupts(void)

const int myCoreId = 0;

OS\_TASK\_Task\_Cylinder0();

<span id="page-45-0"></span>**B.1.3 ARTI Arbitrary Instrumentation**

 extern TASK(Task\_Cylinder0); extern TASK(Task\_Cylinder1);

 #ifndef \_USER\_MAIN\_H\_ #define \_USER\_MAIN\_H\_

#include "os.h"

#include <stdlib.h>

const int OS\_TASK\_Task\_Cylinder0\_ID = 2;

{

 } 

{

 } 

{

}

46 of 52

#endif

// ...

// ...

void StartOS(void)

#endif

2

5

<sup>7</sup> {

<sup>11</sup> } 12

<sup>14</sup> {

<sup>18</sup> } 19

<sup>21</sup> {

23

25

<sup>27</sup> }

**Example B.1**

47 of 52

<sup>3</sup> #include "os.h"

<sup>9</sup> // inject

<sup>16</sup> // inject

<sup>20</sup> int main(void)

<sup>22</sup> StartOS();

<sup>26</sup> return -1;

<sup>6</sup> TASK(Task\_Cylinder0)

53);

;

<sup>13</sup> TASK(Task\_Cylinder1)

77);

<sup>24</sup> exit(EXIT\_SUCCESS);

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

<span id="page-46-0"></span>**B.2 ARXML Representation of Instrumentation**

Examplary value of the ArtiHook container for OsTask\_Start

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

ArtiDefs/Arti/ArtiHook**</DEFINITION-REF>**

**<VALUE>**AR\_CP\_OS\_TASKSCHEDULER**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Arti/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

;

<sup>4</sup> #include "tool-vendor\_binding.h"

<sup>8</sup> ARTI\_TRACE(USER, Ingnition\_Control, Cylinder0, 0, IgnitionStart,

<sup>15</sup> ARTI\_TRACE(USER, Ingnition\_Control, Cylinder1, 0, IgnitionStart,

<sup>17</sup> ARTI\_TRACE(USER, Ingnition\_Control, Cylinder1, 0, IgnitionStop, 77)

<sup>10</sup> ARTI\_TRACE(USER, Ingnition\_Control, Cylinder0, 0, IgnitionStop, 53)

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiParameterTypeMap\_TaskCylinderId**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ ArtiOs/ArtiOsInstance/ArtiOsEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ ArtiOs/ArtiOsInstance/ArtiOsTaskHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/ ArtiOs/ArtiOsInstance/ArtiOsTaskHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiDefs/ArtiOs/ArtiOsInstance**</DEFINITION-REF>**

ArtiHook\_ArtiOs\_TaskStart**</VALUE-REF>**

ArtiHook\_ArtiOs\_TaskStop**</VALUE-REF>**

— AUTOSAR CONFIDENTIAL —

ArtiParameterTypeMap\_Core**</VALUE-REF>**

Examplary value of the ArtiOsInstance container using the hooks

**<SHORT-NAME>**ArtiOsInstance\_Conf**</SHORT-NAME>**

Arti/ArtiHook/ArtiHookEventParameterTypeRef**</DEFINITION-REF**

Arti/ArtiHook/ArtiHookInstanceParameterTypeRef**</DEFINITION-**

Arti/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<VALUE>**OS\_SHORT\_NAME**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

Vendor1Os**</VALUE-REF>**

**Example B.2**

**Example B.3**

48 of 52

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Arti/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

Arti/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

Examplary value of an ArtiGenericComponentClass container with parameters holding

ArtiGeneric/ArtiGenericComponentClass/

**<SHORT-NAME>**IgnitionStart**</SHORT-NAME>**

ArtiGenericComponentClassName**</DEFINITION-REF>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>**ArtiGenericComponentClass\_IgnitionControl**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

Examplary value of the ArtiHook container for arbitrary use

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

ArtiDefs/Arti/ArtiHook**</DEFINITION-REF>**

**<VALUE>**Ignition\_Control**</VALUE>**

**<VALUE>**IgnitionStart**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Cylinder0**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**ADIFFERENT**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<PARAMETER-VALUES>**

**Example B.4**

hooks

49 of 52

**>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterDescription**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

ArtiDefs/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

Examplary value of an ArtiGenericComponentInstance container using the hooks

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>**ArtiGenericComponentInstance\_IgnitionCyl0**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

ArtiDefs/ArtiGeneric/ArtiGenericComponentInstance**</DEFINITION-**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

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

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**REF>**

**Example B.5**

50 of 52

**<VALUE>**Ignition Start**</VALUE>**

**<VALUE>**IGNITION\_START**</VALUE>**

**<SHORT-NAME>**IgnitionStop**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/ArtiDefs/

ArtiGeneric/ArtiGenericComponentInstance/

ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentClassRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

**<SHORT-NAME>**IgnitionCyl0Start**</SHORT-NAME>**

**<VALUE>**Ignition Cylinder 0**</VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

Vendor1ArtiGeneric/

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**IgnitionCyl0Stop**</SHORT-NAME>**

**>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

51 of 52

Vendor1ArtiGeneric/

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

ArtiGenericComponentInstanceName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs/

ArtiGenericComponentClass\_IgnitionControl**</VALUE-REF>**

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

> > — AUTOSAR CONFIDENTIAL —

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

ArtiGenericComponentClassParameterRef**</DEFINITION-REF>**

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

/ArtiGeneric/ArtiGenericComponentInstance/

— AUTOSAR CONFIDENTIAL —

Document ID 923: AUTOSAR\_SWS\_ClassicPlatformARTI

ArtiGenericComponentClass\_IgnitionControl/IgnitionStop**<**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/ArtiDefs

ArtiGenericComponentInstanceParameter/ArtiHookRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti /ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStop**</VALUE-REF>**

Vendor1ArtiGeneric/

**/VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

52 of 52