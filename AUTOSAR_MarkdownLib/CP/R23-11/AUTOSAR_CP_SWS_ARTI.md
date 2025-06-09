• Extended stopwatch to allow nesting

• Introduced ARTI macro with several

• Introduced ARTI class for tracing RTE

• Splitted "arti.h" in module depending

• Overall review and clarification

• New ARTI API and Errors

one Arti container

• Added ARTI for RTE

valid

5

1 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

• Introduced SWS items into specification

• ARTI introduced as BSW Module "Arti"

• Merged EcuC ArtiXxx containers into

• Changed document status from draft to

• Added imported types

• Corrected Error Classification

• Editorial changes

event parameters

API and BSW API

header files

**Document Title** Specification of AUTOSAR

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 923

Run-Time Interface

• Corrected trace macros and ARTI class

• Changed Document Status from Final to

• Added expression syntax

• Added and extended several configuration parameters

• Corrected SWS item references

names

published

• Initial release

4

2 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 R4.4.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-22-0) 23

4 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

[8.1 Imported types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Type definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3 Symbol definitions](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 ARTI\\_STOPWATCH\\_FLAT, ARTI\\_STOPWATCH\\_NESTED](#page-22-4) . . 23 [8.4 Function definitions](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4.1 Arti\\_Init](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.4.2 Arti\\_GetVersionInfo](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.5 Callback notifications](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.6 Scheduled functions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.7 Expected interfaces](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.7.1 Mandatory interfaces](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.7.1.1 ARTI Tracing Macro](#page-24-4) . . . . . . . . . . . . . . . . . . . 25 [8.7.1.2 ARTI Tracing Macro with Multiple Parameters](#page-27-0) . . . . . 28 [8.7.2 Optional interfaces](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.7.2.1 ARTI Generic Stopwatch](#page-28-1) . . . . . . . . . . . . . . . . . 29 [8.7.2.2 ARTI Generic Dataflow Stopwatch](#page-31-0) . . . . . . . . . . . 32

[7.1 ARTI Module Description](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 ARTI Hook Implementation](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 ARTI OS Implementation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4 ARTI RTE VFB Trace Client](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.1 RTE VFB Trace Client Configuration](#page-16-2) . . . . . . . . . . . . . . . 17 [7.5 Error Classification](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.1 Development Errors](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.2 Runtime Errors](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.3 Transient Faults](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.4 Production Errors](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.5 Extended Production Errors](#page-21-5) . . . . . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.7.2.3 ARTI Generic Datapoint](#page-32-0) . . . . . . . . . . . . . . . . . 33 [8.7.2.4 ARTI Category 1 Interrupts](#page-33-0) . . . . . . . . . . . . . . . 34 [8.7.2.5 ARTI RTE VFB Trace Client](#page-35-0) . . . . . . . . . . . . . . . 36 [8.7.2.6 ARTI BSW Module Interface](#page-41-0) . . . . . . . . . . . . . . . 42 [8.7.3 Configurable interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [8.8 Service Interfaces](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[9 Sequence diagrams](#page-43-0) 44

[10 Configuration specification](#page-44-0) 45

[A Not applicable requirements](#page-81-0) 82

[B Example](#page-82-0) 83

[C Expression Syntax](#page-92-0) 93

[D Change history of AUTOSAR traceable items](#page-93-0) 94

5 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

[lease R22-11](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94

[D.1 Traceable item history of this document according to AUTOSAR Re-](#page-93-1)

[B.1 ARTI Instrumentation](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [B.1.1 ARTI Tool Binding \(Arti.h\)](#page-82-2) . . . . . . . . . . . . . . . . . . . . . 83 [B.1.2 ARTI OS Instrumentation](#page-85-0) . . . . . . . . . . . . . . . . . . . . . 86 [B.1.3 ARTI User Code](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [B.2 ARXML Representation of Instrumentation](#page-87-0) . . . . . . . . . . . . . . . . . 88

[10.1 How to read this chapter](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2 ARTI Parameters](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.3 ARTI Generic Container](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.3.1 ArtiGenericComponentClass](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [10.3.2 ArtiGenericComponentInstance](#page-50-0) . . . . . . . . . . . . . . . . . 51 [10.4 ARTI Hardware Container](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.5 ARTI Os Container](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.6 ARTI Rte Container](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.6.1 ArtiRteRunnableClass](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [10.6.2 ArtiRteRunnableInstance](#page-58-0) . . . . . . . . . . . . . . . . . . . . . 59 [10.6.3 ArtiRteSchedulableClass](#page-60-0) . . . . . . . . . . . . . . . . . . . . . 61 [10.6.4 ArtiRteSchedulableInstance](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [10.6.5 ArtiRteVfbTraceHooks](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [10.7 ARTI Values Container](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.7.1 ArtiConstant](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.7.2 ArtiExpression](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.7.3 ArtiHook](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.7.4 ArtiObjectClassParameter](#page-71-0) . . . . . . . . . . . . . . . . . . . . 72 [10.7.5 ArtiObjectInstanceParameter](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [10.7.6 ArtiParameterTypeMap](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . 75 [10.7.7 ArtiStates](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.8 Published Information](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81

[D.1.1 Added Specification Items in R22-11](#page-93-2) . . . . . . . . . . . . . . . 94 [D.1.2 Changed Specification Items in R22-11](#page-93-3) . . . . . . . . . . . . . 94 [D.1.3 Deleted Specification Items in R22-11](#page-93-4) . . . . . . . . . . . . . . 94

[lease R23-11](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [D.2.1 Added Specification Items in R23-11](#page-94-1) . . . . . . . . . . . . . . . 95 [D.2.2 Changed Specification Items in R23-11](#page-94-2) . . . . . . . . . . . . . 95 [D.2.3 Deleted Specification Items in R23-11](#page-94-3) . . . . . . . . . . . . . . 95

[D.2 Traceable item history of this document according to AUTOSAR Re-](#page-94-0)

6 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<span id="page-6-0"></span>**1 Introduction and functional overview**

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

The data flow of the tools and the interfaces of ARTI are depicted in figure [1.1.](#page-6-1)

<span id="page-6-1"></span>**Figure 1.1: ARTI data flow**

For some important definitions please read also chapter 1 of

7 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

To implement the features, ARTI uses a similar approach that the former OSEK-ORTI had, but extends this to current requirements. The tools that generate AUTOSAR modules (e.g. OS, RTE, etc.) have to extend the ECU configuration with internal information about this module and emit the extended configuration as a separate file ("ARTI file"). The information therein shall allow to debug and trace the behavior of this module. Additional tools will collect all ARTI files of an ECU and allow selecting specific items to trace and create tracing hook files for a specific trace channel (e.g. internal buffer, hardware trace buffers, etc.). The build environment creates the final application, which then can be used in the ECU. Debugging and tracing tools can read in the ARTI files and are "AUTOSAR aware", giving additional debugging and tracing features to the developer. These tools can export a trace file, which in turn can be used in trace analysis

tools for extended timing analysis, time measurements and optimization runs.

for tool communication are post-build and not subject to this specification.

Using the standardized work flow allows interchanging the tools as necessary, and use the tool that fits best for each solution without the need of adapting the work flow.

The work flow of the ARTI file generation and usage is depicted in figure [1.2.](#page-7-0) ARTI shall only define interfaces within the build process of an AUTOSAR application (i.e. the export of the generators, and the hooks within the AUTOSAR modules). The interfaces

<span id="page-7-0"></span>**Figure 1.2: ARTI work flow**

8 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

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

9 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

• possibly with minimum/maximum/average statistics

• possibly calculated out of trace data, repeated snapshots

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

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

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-4"></span>[2] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

<span id="page-9-5"></span>[3] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-9-2"></span>**3.2 Related specification**

<span id="page-9-3"></span>[1] Glossary

Not applicable yet.

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

10 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-1"></span>**4.1 Limitations**

The ARTI concept expects to get an own ARTI module description from each module to be debugged, traced or profiled, e.g. OS and RTE. This allows mixing modules with ARTI support with those without ARTI support. However, as ARTI contains internal

ARTI is supposed to work with debug information created by the compilers. This means each module that supports ARTI needs to be compiled with debug information, and the

ARTI introduces new hooks. In order to use them, they shall be incorporated into the module's C code. Either they are put therein statically, or they are put therein

Tracing internal events is very time critical. ARTI focuses on the solutions with the least impact on timing (in some cases with no timing overhead at all), but this depends on the hardware capabilities of the ECU and the tools. ARTI provides examples that describe the possibilities for tracing, depending on the available hardware and software

11 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

information, the implementers of the modules have to provide the ARTI file.

ARTI file has to use the symbol names created by the compiler.

dynamically by a generator as configured.

capabilities (see Appendix B).

<span id="page-11-0"></span>**5 Dependencies to other modules**

for their purposes.

ARTI depends on OS and RTE module, which refine the ARTI description and hooks

12 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

The following table references the requirements specified in RS\_ClassicPlatformDebugTraceProfile and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that

[\[SWS\\_Arti\\_00017\]](#page-24-5)

[\[SWS\\_Arti\\_91000\]](#page-22-5)

[\[SWS\\_Arti\\_00014\]](#page-36-0)

[\[SWS\\_Arti\\_00015\]](#page-37-0)

[\[SWS\\_Arti\\_00016\]](#page-40-0)

[\[SWS\\_Arti\\_91004\]](#page-23-3)

[\[SWS\\_Arti\\_91006\]](#page-22-6)

[\[SWS\\_Arti\\_00010\]](#page-24-7)

[\[SWS\\_Arti\\_00017\]](#page-24-5)

[\[SWS\\_Arti\\_00009\]](#page-23-4)

[\[SWS\\_Arti\\_91005\]](#page-23-5)

[\[SWS\\_Arti\\_00018\]](#page-24-6) [\[SWS\\_Arti\\_00019\]](#page-27-1)

[\[SWS\\_Arti\\_00001\]](#page-28-2) [\[SWS\\_Arti\\_00002\]](#page-29-0)

[\[SWS\\_Arti\\_00003\]](#page-31-1) [\[SWS\\_Arti\\_00004\]](#page-31-2)

[\[SWS\\_Arti\\_00005\]](#page-32-1) [\[SWS\\_Arti\\_00006\]](#page-32-2)

[\[SWS\\_Arti\\_00007\]](#page-33-1) [\[SWS\\_Arti\\_00008\]](#page-35-1)

[\[SWS\\_Arti\\_00011\]](#page-35-2) [\[SWS\\_Arti\\_00012\]](#page-35-3)

[\[SWS\\_Arti\\_00011\]](#page-35-2) [\[SWS\\_Arti\\_00013\]](#page-36-1)

[\[SWS\\_Arti\\_00020\]](#page-36-2) [\[SWS\\_Arti\\_00021\]](#page-39-0)

[\[SWS\\_Arti\\_00022\]](#page-41-1) [\[SWS\\_Arti\\_00023\]](#page-41-2)

<span id="page-12-0"></span>**6 Requirements Tracing**

this requirement is not fulfilled by this document.

<span id="page-12-9"></span>**[RS\_ARTIFO\_00014]** ARTI Hooks shall be implemented

<span id="page-12-4"></span>**[RS\_Arti\_00035]** AUTOSAR shall support tracing of

<span id="page-12-12"></span>**[RS\_Arti\_00036]** AUTOSAR shall support tracing of

<span id="page-12-13"></span>**[RS\_Arti\_00037]** AUTOSAR shall support tracing of arbitrary values

<span id="page-12-14"></span>**[RS\_Arti\_00038]** AUTOSAR shall support tracing of

<span id="page-12-15"></span>**[RS\_Arti\_00039]** AUTOSAR shall support recording

<span id="page-12-16"></span>**[RS\_Arti\_00040]** AUTOSAR shall support recording

<span id="page-12-1"></span>**[RS\_Arti\_00041]** AUTOSAR shall support recording

<span id="page-12-18"></span>**[RS\_Arti\_00042]** AUTOSAR shall support tracing of

<span id="page-12-17"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

<span id="page-12-5"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-3"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-12-8"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-10"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

<span id="page-12-6"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

implementation

<span id="page-12-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

tracing interface.

<span id="page-12-11"></span>**[RS\_ARTIFO\_00015]** ARTI Hooks shall follow a fixed format

**Requirement Description Satisfied by**

arbitrary intervals between a start

arbitrary intervals between a start and several stop events

timing events of runnable entities.

timing events of schedulable entities.

events from the standardized VFB

entries and exits of BSW modules.

profiling on the target and onboard

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

Modules shall check passed API

instead of functions where source code is used and runtime is critical

function to read out the version information of a dedicated module

<span id="page-12-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Arti\\_00009\]](#page-23-4) [\[SWS\\_Arti\\_91002\]](#page-21-6)

**Table 6.1: RequirementsTracing**

13 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

parameters for validity

with minimal intrusion

and a stop event

category 1 interrupts.

<span id="page-13-0"></span>**7 Functional specification**

ARTI consists of these functional elements:

minimize the impact to the behavior of the system.

malfunction might cause danger to persons or property.

<span id="page-13-1"></span>**7.1 ARTI Module Description**

the value in a convenient way.

• Constants

The "ARTI Module Description" is intended to be emitted as an ARXML file. Additional files, such as the "project ARTI file" or "ARTI trace file" may be stored in another file

ARTI is not a traditional software module that creates code and changes the system behavior. Instead ARTI is explicitly designed to *not* affect the overall system behavior. Especially the generation and export of the ARTI module description is intended to not influence the module that generates the ARTI export; ARTI should export information that is already internally available. The exported information will then be post-processed and used by further debugging and tracing tools. However, it might be necessary to introduce some special variables or functions to be able to generate requested information. While this causes some slight impact to the code, it is again the intention not to change the overall behavior of the module using ARTI. The same applies to the hooks: while the hooks itself may have some slight impact on the code base and while the hook implementation (done by the tools consuming ARTI) may have some impact on the timing and on the program flow, it is the intention of ARTI to change the module behavior as little as possible – ideally not at all. Depending on the hook implementation, the behavior may differ. It is the responsibility of the tool vendor to

ARTI shall be defined in a way that it is applicable on the road. If ARTI hooks are implemented, this obviously comes with high safety requirements regarding the implementation of the hooks since e.g. some of the ARTI hooks will be executed in the

If the implementation of the hooks cannot guarantee safe execution, the ECU must not be used "on the road". "On the road" here refers to situations where the operation or

An "ARTI Module Description" is an ARXML file that contains detailed information

A Constant defines a constant value that is specific to this application or environment. E.g. the number of CPUs used in an ECU could be defined as a constant. Constants are used by a debugger to know about the configuration, or to display

Constants are referred to by an object information (see "Object Information" be-

14 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

context of the OS. Special care has to be taken in a multi-core context.

about a specific module (e.g. OS, RTE, etc.). In particular, this is:

format, whereas this format is beyond AUTOSAR and defined elsewhere.

• ARTI module description

• ARTI hook implementations

low). and are only meaningful in the context of an object.

• Expressions

Expressions.

ter [10.7.2\)](#page-66-0).

• Hook definitions

• Object information

• Generic components

• Arti.h

<span id="page-14-0"></span>**7.2 ARTI Hook Implementation**

A Constant is represented by the container ArtiConstant (see chapter [10.7.1\)](#page-65-0).

An Expression defines how a specific value can be accessed on the target by a debugger to display the current state of the application. Expressions are like C expressions but limited so that they can be evaluated statically. Hence, Expressions allow only accesses to global variables, and only unary, binary and trinary oparators are allowed. Especially accesses to local variables and calls to functions are not allowed. See Appendix [C](#page-92-0) for a full syntax specification of

Expressions are referred to by an object information (see "Object Information"

An Expression is represented by the container ArtiExpression (see chap-

Hook definitions contain information about which hooks are present in the module and how they look like. These hook definitions are used to create the hook

A Hook definition is represented by the container ArtiHook (see chapter [10.7.3\)](#page-67-0).

Objects within a module (e.g. an "OsTask") get an own representation in the ARTI module description. The object information contains references to the original object as well as references to the expressions and hooks used for this object. All objects of a specific kind are collected in a container. The detailed layout of

ARTI is able to define objects that should show up in a debugger or when tracing, even if those are not standard AUTOSAR objects (e.g. user defined, or additional

The ARTI hook implementations are generated by a tool that consumes the ARTI de-

macro implementation may expand to a module dependent macro.

This file contains the ARTI\_TRACE macro implementation. The ARTI\_TRACE

• <Mip>\_Arti.h This file contains all module dependent macros that are used in the modules supporting ARTI to instrument certain events. It may also contain the implementation of the macro, or may refer to an implementation in Arti.c. <Mip>\_Arti.h shall include Arti.h in front of any module specific macro definitions.

15 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

below) and are used to define the evaluation of parameter values therein.

implementation and to trace the information defined by the hook.

an object within a specific module is defined in the according SWS.

OS features like semaphores). See chapter [10.3.](#page-45-0)

scription files. They are mainly represented by these files:

This file contains the implementation of the API (see chapter [8\)](#page-22-0) and the actual implementation of each macro, if it is not empty or not implemented in the

All events that are not active will be mapped to an empty macro definition. All events that are active will be expanded to the implementation of the instrumentation. The actual implementation depends on the hardware and software capabilities of the tracing tool. Thus, it depends on the used tracing tool, how the macros are implemented.

The OS source code will include the Os\_Arti.h file and use the ARTI\_TRACE macro.

<sup>2</sup> ARTI\_TRACE(NOSUSP, AR\_CP\_OS, Os, GetCoreId(), OsTask\_Activate,

**Listing 7.1: Example: Os\_Source.c**

The Os\_Arti.h file (created by the tool vendor) will include Arti.h and implement the

<sup>3</sup> #define ARTI\_TRACE\_AR\_CP\_OS\_TASK\_OsTask\_Activate(CoreId, TaskId) \ <sup>4</sup> arti\_os\_trace = (TaskId<<16) | (ARTI\_VALID\_OS\_SIGNALING<<8) | \

**Listing 7.2: Example: Os\_Arti.h**

<sup>1</sup> #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, \ <sup>2</sup> instanceParameter, \_eventName, eventParameter) \

**Listing 7.3: Example: Arti.h**

**Listing 7.4: Example: Arti.c**

16 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

The Arti.c file will implement the Arti API (Arti\_Init() and Arti\_GetVersionInfo())

<sup>4</sup> \_eventName((instanceParameter), (eventParameter))

The Arti.h file (created by the tool vendor) will implement the ARTI\_TRACE macro and

• Arti.c

<Mip>\_Arti.h file.

Example for the OS module:

<sup>1</sup> #include "Os\_Arti.h"

module specific macro.

<sup>1</sup> #include "Arti.h"

GetTaskId(MyTask));

expand it to the module specific macro.

<sup>2</sup> extern volatile uint32\_t arti\_os\_trace;

<sup>5</sup> (ARTI\_OSTASK\_ACTIVATE<<8) | CoreId ;

<sup>3</sup> ARTI\_TRACE ## \_ ## \_className ## \_ ## \

and any further code necessary to implement the tracing.

<sup>1</sup> volatile uint32\_t arti\_os\_trace;

<sup>2</sup> void Arti\_Init (void) { <sup>3</sup> arti\_os\_trace = 0;

<sup>4</sup> }

ARTI support for OS is specified in [\[2,](#page-9-4) SWS OS, chapter 7.16 "ARTI Debug Information"] and [\[2,](#page-9-4) SWS OS, chapter 7.17 "ARTI Hook Macros"]. It is related to the applica-

The ARTI RTE VFB trace client is designed to adapt the VFB tracing mechanism to the ARTI trace. The VFB tracing mechanism provides hooks including parameters for tracing while ARTI trace focuses on minimal intrusive trace using the ARTI\_TRACE

The ARTI basic software module implements a trace client of the VFB tracing (see

It configures the RTE to generate the hooks for the trace client. These hooks will be mapped to the ARTI\_TRACE macro with dedicated ARTI trace classes and events.

**Restriction:** ARTI supports only a subset of the RTE VFB trace client hooks. Thus the [\[RS\\_Arti\\_00041\]](#page-12-1) "AUTOSAR shall support recording events from the standardized VFB tracing interface" is not completely fulfilled and specified. ARTI only supports

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Start

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Return

The RTE VFB trace client configuration is done in several steps where RTE generator and ARTI module are interacting. Configuration parameters are exchanged in the

1. RTE configuration provides /AUTOSAR/EcucDefs/Rte/RteSwComponentIn-

2. ARTI creates an own VFB trace client called "Arti" and provides the configuration for the trace client using its own /AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient. Within this container all the /AUTOSAR/EcucDefs/Rte/RteGenera-

17 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

tion note described in [\[2,](#page-9-4) SWS OS, chapter 12.8 , "Debug support"].

AUTOSAR\_SWS\_RTE chapter 5.11, "VFB Tracing Reference").

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return

• Rte\_Arti\_<api>Hook\_<cts>\_<ap>\_Start

• Rte\_Arti\_<api>Hook\_<cts>\_<ap>\_Return

<span id="page-16-2"></span>**7.4.1 RTE VFB Trace Client Configuration**

stance after RTE configuration

<span id="page-16-0"></span>**7.3 ARTI OS Implementation**

<span id="page-16-1"></span>**7.4 ARTI RTE VFB Trace Client**

This mapping is defined in [8.7.2.5.](#page-35-0)

macro.

EcuC.

tion/RteVfbTraceClient/RteVfbTraceFunction (see AUTOSAR\_SWS\_RTE RteVfbTraceFunction) are listed for which the ARTI module requests the hooks to be generated. Here ARTI fills out the value and thus generates a 'wishlist' of tracing

• to enable trace of all runnable hooks of a certain component: Rte\_Arti\_Runnable\_MyComponentType where MyComponentType is taken

• to enable trace of a runnable hooks of a certain runnable within a certain component: Rte\_Arti\_Runnable\_MyComponentType\_MyRunnable where MyRunnable is taken from /AUTOSAR/SoftwareTypes/Component-

Within the RteVfbTraceClient container, add an RteVfbTraceHooksRef with an URI pointing to the [ArtiRteVfbTraceHooks](#page-62-1) container of the ARTI trace client.

3. Based on this configuration the RTE generator creates the source files containing the trace hooks. The generated hooks are BSW-MODULE-ENTRY where the

4. ARTI generator creates the final trace client based on the BSW-MODULE-

RunnableId mapping (see [8.7.2.5,](#page-35-0) idOf(<reName>)).

• updates the the RTE's BSWMD with the missing information:

tion marked with SW-ADDR-METHOD-REF CODE.

• generates the header file for the mapping of the VFB trace hooks to ARTI\_TRACE macro. All unused generated hooks are mappend to (void). As part of the mapping, the ARTI module needs to provide a Runnable to

**–** extends the BswInternalBehavior of the RTE with each arti hook as func-

**–** extends the BSW-MODULE-ENTRY of each hook with the correct SW-

**–** add the REQUIRED-ARTIFACTS that implement the hooks to the BSW-

**–** specify the RESOURCE-CONSUMPTION by adding ARTI MEMORY-SECTION that holds the EXECUTABLE-ENTITY-REFS of all hooks and

SERVICE-IMPL-POLICY (MACRO, INLINE or STANDARD).

add the SECTION-NAME-PREFIX for the required artifacts.

18 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

1. RTE provides /AUTOSAR/EcucDefs/Rte/RteSwComponentInstance

Types/<ApplicationSwComponentType>/<SwcInternalBehavior>/<RunnableEntity>

• to enable trace of all schedulable entity hooks: Rte\_Arti\_SchM

• to enable trace of all runnable hooks: Rte\_Arti\_Runnable

from /AUTOSAR/EcucDefs/Rte/RteSwComponentType

a certain hook function. Examples are

FUNCTION-PROTOTYPE-EMITTER is "Arti".

ENTRY's for the ARTI trace client. It

IMPLEMENTATION.

5. Compile RTE

**Example 7.1**

**<ECUC-CONTAINER-VALUE UUID=**"cd307f8d-8496-421b-a9e8-571463b08250

**<ECUC-CONTAINER-VALUE UUID=**"6de0bb4e-c1ff-4c6c-ae19-3a0f536e7e9e

/AUTOSAR/EcucDefs/Rte/RteGeneration/RteVfbTraceClient

**<DEFINITION-REF DEST=**"ECUC-FUNCTION-NAME-DEF"**>** /AUTOSAR/EcucDefs/Rte/RteGeneration/ RteVfbTraceClient/RteVfbTraceFunction

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER**

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-EMITTER**

**<VALUE>**Rte\_Arti\_Runnable\_ConsumerComponent**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/Rte/RteSwComponentInstance

**<SHORT-NAME>**ConsumerComponent**</SHORT-NAME>**

...

...

...

...

...

"**>**

...

2. ARTI creates VFB trace client

"**>**

**</DEFINITION-REF>**

**</ECUC-CONTAINER-VALUE>**

**</DEFINITION-REF> <PARAMETER-VALUES>**

...

**<BSW-MODULE-ENTRY> <SHORT-NAME>**

**>**

**>**

**</BSW-MODULE-ENTRY>**

**</BSW-MODULE-ENTRY> <BSW-MODULE-ENTRY> <SHORT-NAME>**

**</SHORT-NAME>**

**</SHORT-NAME>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**Arti**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

3. Based on this configuration the RTE generator creates the source

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

4. ARTI generator updates the RTE's BSWMD with the missing information

• extends the BswInternalBehavior of the RTE with each arti hook

19 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**BASE=**"Rte\_BSWMD\_BswModuleEntrys"**>**

**BASE=**"Rte\_BSWMD\_BswModuleEntrys"**>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-**

**<SW-SERVICE-IMPL-POLICY>**INLINE**</SW-SERVICE-IMPL-POLICY>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

**<FUNCTION-PROTOTYPE-EMITTER>**Arti**</FUNCTION-PROTOTYPE-**

**<SW-SERVICE-IMPL-POLICY>**INLINE**</SW-SERVICE-IMPL-POLICY>**

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

20 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<MINIMUM-START-INTERVAL>**0.0**</MINIMUM-START-INTERVAL>**

**<IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY"

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>** /AUTOSAR\_MemMap/SwAddrMethods/CODE

**<IMPLEMENTED-ENTRY-REF DEST=**"BSW-MODULE-ENTRY"

...

**<BSW-CALLED-ENTITY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-CALLED-ENTITY> <BSW-CALLED-ENTITY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-CALLED-ENTITY>**

• extends the BSW-MODULE-ENTRY

**<BSW-MODULE-ENTRY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-MODULE-ENTRY> <BSW-MODULE-ENTRY> <SHORT-NAME>**

**</SHORT-NAME>**

**</BSW-MODULE-ENTRY>**

**<BSW-IMPLEMENTATION>**

**<REQUIRED-ARTIFACTS>**

• add the REQUIRED-ARTIFACTS

**EMITTER>**

**EMITTER>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<CALL-TYPE>**CALLBACK**</CALL-TYPE>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

...

...

...

...

**</SW-ADDR-METHOD-REF>**

**</IMPLEMENTED-ENTRY-REF>**

**</IMPLEMENTED-ENTRY-REF>**

**<SHORT-NAME>**Rte\_Hook\_Arti.h**</SHORT-NAME>**

**<CATEGORY>**SWHDR**</CATEGORY>**

**<USAGE>**COMPILE**</USAGE>**

**<SHORT-NAME>**RTE\_Arti\_CODE**</SHORT-NAME>**

Rte/RteInternalBehavior/

Rte/RteInternalBehavior/

**<PREFIX-REF DEST=**"SECTION-NAME-PREFIX"

**<SW-ADDRMETHOD-REF DEST=**"SW-ADDR-METHOD"**>** /AUTOSAR\_MemMap/SwAddrMethods/CODE

Rte/ResConsumption/RTE\_Arti

21 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**</EXECUTABLE-ENTITY-REF>**

**</EXECUTABLE-ENTITY-REF>**

**</EXECUTABLE-ENTITY-REFS>**

**</PREFIX-REF>**

**</MEMORY-SECTION>**

**</RESOURCE-CONSUMPTION>**

...

...

**</SW-ADDRMETHOD-REF> <SYMBOL>**CODE**</SYMBOL>**

**<SHORT-LABEL>**Rte\_Hook\_Arti.h**</SHORT-LABEL>**

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"Rte\_BSWMD\_BswModuleDescriptions"**>**

**<EXECUTABLE-ENTITY-REF DEST=**"BSW-CALLED-ENTITY" **BASE=**"Rte\_BSWMD\_BswModuleDescriptions"**>**

**BASE=**"Rte\_BSWMD\_BswImplementations"**>**

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Return

Rte\_Arti\_Runnable\_ConsumerComponent\_RE2\_Start

...

...

...

...

...

...

**<DEPENDENCY-ON-ARTIFACT>**

**<USAGES>**

**</USAGES>**

**</REQUIRED-ARTIFACTS>**

**</BSW-IMPLEMENTATION>**

• specify the RESOURCE-CONSUMPTION

**<RESOURCE-CONSUMPTION>**

**<MEMORY-SECTION>**

**<CATEGORY>**MEMMAP**</CATEGORY>**

**<ARTIFACT-DESCRIPTOR>**

**</ARTIFACT-DESCRIPTOR>**

**</DEPENDENCY-ON-ARTIFACT>**

**<EXECUTABLE-ENTITY-REFS>**

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* Initialization of ARTI module failed ARTI\_E\_INIT\_FAILED 0x01 API parameter checking: invalid pointer ARTI\_E\_PARAM\_POINTER 0x02

22 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<span id="page-21-6"></span>**[SWS\_Arti\_91002] Definiton of development errors in module Arti** d

<span id="page-21-0"></span>**7.5 Error Classification**

the respective subsections below.

<span id="page-21-1"></span>**7.5.1 Development Errors**

c*[\(SRS\\_BSW\\_00337\)](#page-12-2)*

<span id="page-21-2"></span>**7.5.2 Runtime Errors**

<span id="page-21-3"></span>**7.5.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-21-4"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-21-5"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

BSW modules.

<span id="page-22-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

<span id="page-22-4"></span>**8.3.1 ARTI\_STOPWATCH\_FLAT, ARTI\_STOPWATCH\_NESTED**

*Name* ARTI\_STOPWATCH\_FLAT, ARTI\_STOPWATCH\_NESTED

ARTI\_STOPWATCH\_

NESTED

follows:

<span id="page-22-5"></span>**[SWS\_Arti\_91000] Definition of datatype ARTI\_STOPWATCH\_FLAT, ARTI\_STOP-**

23 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

0x01u The stopwatch considers nesting.

The symbols ARTI\_STOPWATCH\_FLAT and ARTI\_STOPWATCH\_NESTED shall be defined as

*Range* ARTI\_STOPWATCH\_FLAT 0x00u The stopwatch ignores nesting.

*Description* This value defines how the start and stop event of a stopwatch is evaluated.

1. define ARTI\_STOPWATCH\_FLAT 0x00u

2. define ARTI\_STOPWATCH\_NESTED 0x01u

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

<span id="page-22-6"></span>**[SWS\_Arti\_91006] Definition of imported datatypes of module Arti** d

<span id="page-22-1"></span>**8.1 Imported types**

c*[\(SRS\\_BSW\\_00301\)](#page-12-3)*

<span id="page-22-2"></span>**8.2 Type definitions**

<span id="page-22-3"></span>**8.3 Symbol definitions**

*Kind* Enumeration

*Available via* Arti.h

c*[\(RS\\_Arti\\_00035\)](#page-12-4)*

**WATCH\_NESTED** d

ARTI does not add any type definitions.

<span id="page-23-0"></span>**8.4 Function definitions**

*Service Name* Arti\_Init

*Service ID [hex]* 0x00

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Arti.h

c*[\(SRS\\_BSW\\_00101\)](#page-12-5)*

[\[SWS\\_Arti\\_91002\]](#page-21-6).

<span id="page-23-2"></span>**8.4.2 Arti\_GetVersionInfo**

*Service ID [hex]* 0x01

*Return value* None

*Available via* Arti.h

c*[\(SRS\\_BSW\\_00407\)](#page-12-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Arti\_GetVersionInfo

*Syntax* void Arti\_GetVersionInfo (

*Description* Returns the version information of this module.

)

ARTI hooks.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Arti\_Init (

<span id="page-23-3"></span>**[SWS\_Arti\_91004] Definition of API function Arti\_Init** d

void )

*Description* Service to initialize the ARTI module

The implementation of Arti\_Init shall be provided by the tool vendor, that implements

<span id="page-23-4"></span>**[SWS\_Arti\_00009]** dIf the initialization fails, the function Arti\_Init shall raise the error ARTI\_E\_INIT\_FAILED.c*[\(SRS\\_BSW\\_00337,](#page-12-2) [SRS\\_BSW\\_00339\)](#page-12-6)* See

<span id="page-23-5"></span>**[SWS\_Arti\_91005] Definition of API function Arti\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module

24 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<span id="page-23-1"></span>**8.4.1 Arti\_Init**

The implementation of Arti\_GetVersionInfo shall be provided by the tool vendor,

<span id="page-24-7"></span>**[SWS\_Arti\_00010]** dIf the parameter VersionInfoPtr is a null pointer, the function Arti\_GetVersionInfo shall raise the error ARTI\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_-](#page-12-8)*

ARTI does not have any functions directly called by Basic Software Scheduler.

<span id="page-24-5"></span>**[SWS\_Arti\_00017] ARTI Tracing Macro Parameters** dARTI tracing macros shall accept a set of parameters that define the semantics of the macros.c*[\(RS\\_ARTIFO\\_-](#page-12-9)*

The ARTI tracing macros are used by all modules with ARTI trace capabilities, therefore

<span id="page-24-6"></span>**[SWS\_Arti\_00018] ARTI Tracing Macro Format (single event)** dIf the event to trace accepts one single event parameter, then ARTI shall use a single event parameter

If there are more event parameters specified, then use the multiple event parameter

Note: While MISRA-C rules may advise to not to use function-like macros, the usage of a macro is intentionally specified here to improve runtime behavior. See also [\[SRS\\_-](#page-12-10)

25 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

In this chapter all interfaces required from other modules are listed.

ARTI based instrumentation can easily be disabled on a global level.

ARTI\_TRACE(\_contextName, \_className, \_instanceName,

instanceParameter, \_eventName, eventParameter)

that implements ARTI hooks.

*[00323\)](#page-12-8)* See [\[SWS\\_Arti\\_91002\]](#page-21-6).

<span id="page-24-0"></span>**8.5 Callback notifications**

<span id="page-24-1"></span>**8.6 Scheduled functions**

<span id="page-24-2"></span>**8.7 Expected interfaces**

<span id="page-24-3"></span>**8.7.1 Mandatory interfaces**

<span id="page-24-4"></span>**8.7.1.1 ARTI Tracing Macro**

*[00014,](#page-12-9) [SRS\\_BSW\\_00330\)](#page-12-10)*

version.c*[\(RS\\_ARTIFO\\_00015\)](#page-12-11)*

version specified in chapter [8.7.1.2.](#page-27-0)

[BSW\\_00330\]](#page-12-10).

ARTI does not provide any callback notifications.

Note: The ARTI tracing macros should not contain any BSW module API as parameter within the macro invocation, as the macro expansion does not guarantee a proper evaluation of API calls. Within the implementation of an ARTI macro, special care shall

Some of the parameters come as tokens (literal text) rather than as symbolic identifiers. This allows a macro definition to concatenate these parameters to more specific and efficient macros. Passing and evaluating all parameters as symbolic identifiers at run-

be taken about nesting and possible recursions if it calls BSW module APIs.

time would be very costly especially by means of run-time consumption.

<sup>3</sup> ARTI\_TRACE ## \_ ## \_className ## \_ ## \_instanceName \ <sup>4</sup> ## \_ ## \_eventName ## \_ ## \_contextName \ <sup>5</sup> ( (instanceParameter), (eventParameter) )

**\_contextName** Token, literal text, name of the context. One of the following:

Disabling Interrupts can influence the runtime behavior.

can influence the runtime behavior.

<sup>1</sup> #define ARTI\_TRACE( \_contextName, \_className, \_instanceName, \

<sup>2</sup> instanceParameter, \_eventName, eventParameter) \

Such an implementation will generate one hook for all the possible combinations of \_contextName, \_className, \_instanceName and \_eventName and pass parameters instanceParameter and eventParameter at run-time only. The parameters' mean-

**NOSUSP** indicating that the hook gets called in a context where interrupts are

**SPRVSR** indicating that the called hook may disable interrupts during this call. The OS functions must not be used for disabling interrupts. Disabling Interrupts

**USER** indicating the called hook cannot disable interrupts by itself. If it is necessary to disable interrupts, the appropriate OS functions have to be used.

the predefined classes (e.g. AR\_CP\_OS\_TASK) or user defined. The predefined classes are specified in the SWS of the according BSW module (e.g. SWS\_OS).

\_className and \_instanceName, the index should start with 0 and be consecu-

**\_className** Token, literal text, name of the class of macros. Classes can be one of

**instanceParameter** Index [uint32] 0..4294967295 of the instance of a particular

**\_eventName** Token, literal text, name of the event as defined for a particular class (e.g.

**eventParameter** A [uint32] 0..4294967295 value as an argument to an event (e.g.

26 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

Here is a possible implementation of the generic ARTI\_TRACE macro:

ings are described in the following.

**\_instanceName** Name of an instance

tive per \_instanceName.

OsTask\_Start).

Task Index).

disabled

All modules which shall support ARTI tracing shall add calls to this macro with the

These parameters are meant to be subject of *token concatenation* by the C preprocessor or the trace tool provider (provider of *<Mip>\_Arti.h* and *Arti.h*) chooses to map

Examples for \_className AR\_CP\_OS\_TASK where \_instanceParameter specifies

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

27 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

these tokens to symbols within *<Mip>\_Arti.h* depending on the trace tool.

The parameters that are marked as *token, literal text* can't be:

Core ID and \_eventParameter specifies Task ID:

same physical CPU core (e.g. Hypervisor)

physical CPU cores.

module specific parameters.

• C macros

• variables

• constants

Examples:

cores.

• enumerations

**2 OSs, 2 virtual cores each and 3 physical cores** the OS short names are *OsA* and

three physical CPU cores).

apply, except the following items.

rameter version.c*[\(RS\\_ARTIFO\\_00015\)](#page-12-11)*

the eventParameterList.

ARTI\_TRACE\_N macro:

BswModuleEntry (see chapter [10.7.3\)](#page-67-0).

<sup>6</sup> \_\_VA\_ARGS\_\_ )

*OsB* each OS manages two virtual CPU cores (e.g. Hypervisor manages the

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 0, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsA, 1, OsTask\_Start, 0); /\* OS OsA start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 0, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 0 \*/

• ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OsB, 1, OsTask\_Start, 0); /\* OS OsB start of Task with index 0 on it's own Core 1 \*/

• ARTI\_TRACE(SPRVSR, AMODULE, AModule1, 0, Thing\_Start, 123);

If an events accepts more than one parameter, all the specifications in chapter [8.7.1.1](#page-24-4)

<span id="page-27-1"></span>**[SWS\_Arti\_00019] ARTI Tracing Macro Format (multiple events)** dIf the event to trace accepts more than one parameters, then ARTI shall use the multiple event pa-

**numEventParameters** An integer value that defines how many paremters are given in

**...(ellipsis)** A comma separated list of event parameters. The event parameters are

The macro layout allows a macro definition to concatenate the macro parameters to more specific and efficient macros. Here is a possible implementation of the generic

<sup>4</sup> ARTI\_TRACE\_ ## \_enventParameterCount( \_contextName, \_className, \ <sup>5</sup> \_instanceName, instanceParameter, \_eventName, \

28 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<sup>1</sup> #define ARTI\_TRACE\_N( \_contextName, \_className, \_instanceName, \

<sup>7</sup> #define ARTI\_TRACE\_2( \_contextName, \_className, \_instanceName, \

<sup>2</sup> instanceParameter, \_eventName, \ <sup>3</sup> \_enventParameterCount, ...) \

specified in the ArtiHook configuration container by referencing to an appropriate

**AMODULE, a user defined class** with a single instance called AModule1.

<span id="page-27-0"></span>**8.7.1.2 ARTI Tracing Macro with Multiple Parameters**

ARTI\_TRACE\_N(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, numEventParameters, ...)

The event parameters' meaning are described in the following.

 instanceParameter, \_eventName, \ eventParameter1, eventParameter2) \ ARTI\_TRACE ## \_ ## \_className ## \_ ## \_instanceName \ ## \_ ## \_eventName ## \_2 (instanceParameter, \

<sup>1</sup> #define ARTI\_TRACE\_AR\_CP\_RTE\_API\_SoAd\_IfTransmit\_Start\_2 \

<sup>3</sup> arti\_rteapi\_trace = (portId << 16) | (1 << 8) | coreId; <sup>4</sup> #define ARTI\_TRACE\_AR\_CP\_RTE\_API\_SoAd\_IfTransmit\_Return\_2 \

<sup>6</sup> arti\_rteapi\_trace = (portId << 16) | (2 << 8) | coreId;

<sup>8</sup> void Rte\_ReadHook\_SoAd\_Port1\_IfTransmit\_Start(int data) {

<sup>12</sup> void Rte\_ReadHook\_SoAd\_Port2\_IfTransmit\_Return(int data) {

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-28-2"></span>**[SWS\_Arti\_00001] Define USER\_STOPWATCH** dARTI shall define a trace class for tracing of arbitrary intervals between a start and a stop event called USER\_STOPWATCH.c

A stopwatch can be used to time between two user defined points in an application. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_STOPWATCH anywhere in the code. An arbitrary number of stopwatches are supported by using different instance names (\_instanceName). Please note that the trace

The generic stopwatch provides a flat tracing (ignoring recurrent start/stop events and the task context) and a nested tracing (considering nested start/stop events and the

A trace tool tracing a stopwatch shall consider nesting, if the instanceParameter is set to ARTI\_STOPWATCH\_NESTED. Timing shall be measured between Start and Stop events belonging to the same nesting level and the same task that emits this event.

29 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<sup>9</sup> ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, SoAd, coreId,

<sup>13</sup> ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, SoAd, coreId,

tool provider might put limits on the number of active stopwatches.

<sup>12</sup> eventParameter1, eventParameter2)

Examples using the above macro expansion:

7

<sup>11</sup> }

<sup>15</sup> }

of the module.

*[\(RS\\_Arti\\_00035\)](#page-12-4)*

task context).

**Nested Stopwatch:**

<span id="page-28-0"></span>**8.7.2 Optional interfaces**

<span id="page-28-1"></span>**8.7.2.1 ARTI Generic Stopwatch**

<sup>2</sup> ( coreId, portId, data ) \

<sup>5</sup> ( coreId, portId, data ) \

<sup>10</sup> IfTransmit\_Start, 2, 1, data);

<sup>14</sup> IfTransmit\_Return, 2, 1, data);

The task context shall be derived by tracing the OS tasks and Cat2Isrs as defined in the chapter "ARTI Hook Macros" in the SWS\_OS. Please note that a started nested

A trace tool shall ignore nesting, if the iinstanceParameter is set to ARTI\_STOPWATCH\_FLAT. The trace tool shall at least consider the time between the first Start event and the first Stop event in a given sequence and doesn't need to consider

Only events in **bold** are considered, time is calculated between *1 and 3* and *5 and 6*.

Note: It is not defined if a stopwatch considers cores. It is implementation dependent,

<span id="page-29-0"></span>**[SWS\_Arti\_00002] Macro USER\_STOPWATCH** dARTI macros of the class

30 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

USER\_STOPWATCH shall compile one of the following templates:c*[\(RS\\_Arti\\_00035\)](#page-12-4)*

stopwatch *cannot* be stopped in another task.

nested Start and Stop events. E.g.

2. Start (ignored, already started)

4. Stop (ignored, no matching START)

**Flat Stopwatch:**

1. **Start**

3. **Stop**

5. **Start**

6. **Stop**

A typical use case of a nested stopwatch is a function trace.

if a stopwatch can cross cores or is bound to a specific core.

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter);

ARTI\_TRACE\_N(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, numEventParameters, ...);

ARTI\_STOPWATCH\_NESTED, if nesting is

*Parameter Type Description* \_contextName Token, literal text see [8.7.1.1](#page-24-4)

eventParameter or

tributes of the ArtiHook container.

Start, 0);

<sup>1</sup> static int myFunction (int par1)

, 0);

"..."

**Example 8.1**

**Example 8.2**

<sup>2</sup> {

<sup>12</sup> }

nested stopwatch

<sup>3</sup> int ret;

<sup>5</sup> do\_something\_1();

<sup>9</sup> do\_something\_3();

<sup>11</sup> return ret;

<sup>7</sup> ret = do\_something\_2();

flat stopwatch

\_className Token, literal text USER\_STOPWATCH

\_instanceName Token, literal text value that identifies the instance of the

numEventParameter uint32 number of given event parameters

stopwatch

considered.

of Start or Stop

- arbitrary event parameters

instanceParameter uint32 ARTI\_STOPWATCH\_FLAT, if nesting is ignored.

\_eventName Token, literal text value that identifies the event of the timer, one

A generic stopwatch can be associated with a C function by providing the function name and file name in the ArtiHookAssociatedFunction and ArtiHookFileName at-

<sup>1</sup> ARTI\_TRACE(USER, USER\_STOPWATCH, myStopwatch, ARTI\_STOPWATCH\_FLAT,

<sup>4</sup> ARTI\_TRACE\_N (USER, USER\_STOPWATCH, myArbFunction1, ARTI\_STOPWATCH\_NESTED, Start, 1, par1);

<sup>6</sup> ARTI\_TRACE\_N (USER, USER\_STOPWATCH, myArbStopWatch1, ARTI\_STOPWATCH\_NESTED, Start, 1, myVar);

<sup>8</sup> ARTI\_TRACE\_N (USER, USER\_STOPWATCH, myArbStopWatch1, ARTI\_STOPWATCH\_NESTED, Stop, 1, myVar);

<sup>10</sup> ARTI\_TRACE\_N (USER, USER\_STOPWATCH, myArbFunction1, ARTI\_STOPWATCH\_NESTED, Stop, 1, ret);

31 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<sup>2</sup> ARTI\_TRACE(USER, USER\_STOPWATCH, myStopwatch, ARTI\_STOPWATCH\_FLAT, Stop

<span id="page-31-0"></span>**8.7.2.2 ARTI Generic Dataflow Stopwatch**

1. Write (ignored as it gets overwritten in 2)

6. Read (ignored, if only consider min and max)

ter, \_eventName, eventParameter);

4 and 7 yields the **max** data age time for the second sequence.

*[Arti\\_00036\)](#page-12-12)*

stopwatches.

2. **Write**

3. **Read**

4. **Write**

*[00036\)](#page-12-12)*

5. **Read** (min)

7. **Read** (max)

Write and Read events. E.g.

<span id="page-31-1"></span>**[SWS\_Arti\_00003] Define USER\_DATAFLOW\_STOPWATCH** dARTI shall define a trace class for tracing of arbitrary intervals between a start and several stop events, with the aim to provide insides to a dataflow, called USER\_DATAFLOW\_STOPWATCH.c*[\(RS\\_-](#page-12-12)*

A dataflow stopwatch can be used to time between *write* and *read* accesses to a given variable. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_DATAFLOW\_STOPWATCH anywhere in the code. An arbitrary number of dataflow stopwatches are supported by using different instance names (\_instanceName). Please note that the trace tool provider might put limits on the number of active dataflow

The trace tool shall at least consider the time between the last Write event, the first Read and the last Read event in a given sequence and doesn't need to consider nested

Only events in **bold** are considered, time is calculated between *2 and 3* and *4 and 5/7*. The time between 4 and the 5 yields the **min** data age time, likewise the time between

<span id="page-31-2"></span>**[SWS\_Arti\_00004] Macro USER\_DATAFLOW\_STOPWATCH** dARTI macros of the class USER\_DATAFLOW\_STOPWATCH shall compile the following template:c*[\(RS\\_Arti\\_-](#page-12-12)*

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParame-

32 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

*Parameter Type Description* \_contextName Token, literal text see [8.7.1.1](#page-24-4)

**Example 8.3**

<sup>3</sup> ...

, 0); <sup>2</sup> myVariable = 1;

0);

<sup>4</sup> uint32 temp = myVariable;

<span id="page-32-0"></span>**8.7.2.3 ARTI Generic Datapoint**

trace tool for optimized storage and visualization.

ter, \_eventName, eventParameter);

\_className Token, literal text USER\_DATAFLOW\_STOPWATCH

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

\_instanceName Token, literal text value that identifies the instance of the

\_eventName Token, literal text value that identifies the event of the timer, one

<sup>1</sup> ARTI\_TRACE(USER, USER\_DATAFLOW\_STOPWATCH, myDataflowStopwatch, 0, Write

<sup>5</sup> ARTI\_TRACE(USER, USER\_DATAFLOW\_STOPWATCH, myDataFlowStopwatch, 0, Read,

<span id="page-32-1"></span>**[SWS\_Arti\_00005] Define USER\_DATAPOINT** dARTI shall define a trace class for

A *datapoint* provides the possibility to record different values at user defined locations in the code. The user can put the corresponding ARTI\_TRACE macro calls of the class USER\_DATAPOINT anywhere in the code. An arbitrary number of data points are supported by using different instance names (\_instanceName). Please note that the trace tool provider might put limits on the number of active data points. There are predefined event names (\_eventName) for different data types as defined by AUTOSAR (see AUTOSAR\_SWS\_PlatformTypes, e.g. UINT32) this information might be used by the

<span id="page-32-2"></span>**[SWS\_Arti\_00006] Macro USER\_DATAPOINT** dARTI macros of the class

33 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParame-

USER\_DATAPOINT shall compile the following template:c*[\(RS\\_Arti\\_00037\)](#page-12-13)*

tracing of arbitrary values, called USER\_DATAPOINT.c*[\(RS\\_Arti\\_00037\)](#page-12-13)*

dataflow stopwatch

of Write or Read

The type is a hint for the tool vendor how to interpret the eventParameter, which is always 32bit wide. Shall be one of the following:

*Parameter Type Description* \_contextName Token, literal text see [8.7.1.1](#page-24-4)

**Example 8.4**

<span id="page-33-0"></span>**8.7.2.4 ARTI Category 1 Interrupts**

\_className Token, literal text USER\_DATAPOINT

instanceParameter uint32 Not used, should be set to 0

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

32-bits)

eventParameter uint32 Value that shall be recorded by the event (up to

<sup>1</sup> ARTI\_TRACE(USER, USER\_DATAPOINT, myDatapoint0, 0, UINT32, 2ul); <sup>2</sup> ARTI\_TRACE(USER, USER\_DATAPOINT, myDatapoint1, 0, SINT8, s8\_Data);

<span id="page-33-1"></span>**[SWS\_Arti\_00007] Define AR\_CP\_ARTI\_CAT1ISR** dARTI shall define a trace class for tracing of category 1 interrupts, called AR\_CP\_ARTI\_CAT1ISR.c*[\(RS\\_Arti\\_00038\)](#page-12-14)*

ARTI needs to trace all states of category 1 interrupts and all its state transitions. For some timing parameters (e.g. the interrupt pending time), the simple interrupt start/stop is not enough. Tools evaluating the timings need to reconstruct a more complex state diagram by calculating the transitions from history. To be compatible to standard software, AR\_CP\_ARTI\_CAT1ISR refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS

34 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated (limited trace buffers). This state diagram is then handled with the class AR\_CP\_ARTIEXT\_CAT1ISR. If possible, the second state machine is to be preferred.

The class AR\_CP\_ARTI\_CAT1ISR contains events allowing the tracing of catecory

**Figure 8.1: ARTI CAT1ISR state machine**

The class AR\_CP\_ARTIEXT\_CAT1ISR contains events allowing the tracing of cate-

**Figure 8.2: ARTI EXT CAT1ISR state machine**

35 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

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

plate:c*[\(RS\\_Arti\\_00038\)](#page-12-14)*

Cat1Isr is scheduled on.

*[00039\)](#page-12-15)*

<span id="page-35-0"></span>**8.7.2.5 ARTI RTE VFB Trace Client**

Transitions used by ARTI for class AR\_CP\_ARTIEXT\_CAT1ISR:

Start Activated -> Running OsCat1Isr\_Start Preempt Running -> Preempted OsCat1Isr\_Preempt Resume Preempted -> Running OsCat1Isr\_Resume Stop Running -> Inactive OsCat1Isr\_Stop

Index>, <Event Name>, <Cat1Isr Index>)

Index>, <Event Name>, <Cat1Isr Index>)

The <Event Name> should follow the transition table above.

RTE, chapter 5.11.5.6].c*[\(RS\\_Arti\\_00039,](#page-12-15) [RS\\_Arti\\_00040\)](#page-12-16)*

The <Cat1Isr Index> shall be a numeric identifier of the Cat1Isr.

Cat1Isr\_Activate

<span id="page-35-1"></span>**[SWS\_Arti\_00008] Macro AR\_CP\_ARTI\_CAT1ISR** dARTI macros of the classes AR\_CP\_ARTI\_CAT1ISR and AR\_CP\_ARTIEXT\_CAT1ISR shall compile the following tem-

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_ARTI\_CAT1ISR, <OS Short Name>, <Core

<sup>2</sup> ARTI\_TRACE(\_contextName, AR\_CP\_ARTIEXT\_CAT1ISR, <OS Short Name>, <Core

The <Core Index> for any event shall represent the core index where the corresponding

<span id="page-35-2"></span>**[SWS\_Arti\_00011] Generate RTE VFB Trace Client** dThe ARTI module shall generate an RTE VFB trace client that implements the Runnable Entity Trace Events [\[3,](#page-9-5) SWS RTE, chapter 5.11.5.5] and BSW Schedulable Entities Trace Events [\[3,](#page-9-5) SWS

<span id="page-35-3"></span>**[SWS\_Arti\_00012] Define AR\_CP\_RTE\_RUNNABLE** dThe Runnable Entity Trace Events shall be mapped to the ARTI Trace Class AR\_CP\_RTE\_RUNNABLE.c*[\(RS\\_Arti\\_-](#page-12-15)*

36 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

*Name Transition Event Name*

Activate Inactive -> Activated Os-

<span id="page-36-2"></span>**[SWS\_Arti\_00020] Define AR\_CP\_RTE\_API** dThe RTE API Trace Events shall be

<span id="page-36-1"></span>**[SWS\_Arti\_00013] Define AR\_CP\_SCHM\_SCHEDULABLE** dThe BSW Schedulable Entity Trace Events shall be mapped to the ARTI Trace Class

mapped to the ARTI Trace Class AR\_CP\_RTE\_API.c*[\(RS\\_Arti\\_00041\)](#page-12-1)*

**Runnable Entity Trace Events:** AR\_CP\_RTE\_RUNNABLE

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start

• Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return

• Rte\_Arti\_<api>Hook\_<cts>\_<ap>\_Start

• Rte\_Arti\_<api>Hook\_<cts>\_<ap>\_Return

**8.7.2.5.1 Trace Class – AR\_CP\_RTE\_RUNNABLE**

<sup>2</sup> [const\_Rte\_CDS\_<cts>\_ptr]) \ <sup>3</sup> ARTI\_TRACE( \_contextName, \

<sup>2</sup> [const\_Rte\_CDS\_<cts>\_ptr]) \ <sup>3</sup> ARTI\_TRACE( \_contextName, \

<sup>4</sup> AR\_CP\_RTE\_RUNNABLE, \ <sup>5</sup> shortNameOf(<cts>), \

<sup>4</sup> AR\_CP\_RTE\_RUNNABLE, \ <sup>5</sup> shortNameOf(<cts>), \

**Runnable Entity** Invocation

**Runnable Entity** Termination

type the mapping is created.

**BSW Schedulable Entities Trace Events:** AR\_CP\_SCHM\_SCHEDULABLE

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Start

• SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>\_Return

<span id="page-36-0"></span>**[SWS\_Arti\_00014] Macro AR\_CP\_RTE\_RUNNABLE** dARTI macros of the class

AR\_CP\_RTE\_RUNNABLE shall compile the following template:c*[\(RS\\_Arti\\_00039\)](#page-12-15)*

<sup>1</sup> #define Rte\_Arti\_Runnable\_<cts>\_<reName>\_Start( \

<sup>6</sup> [const\_Rte\_CDS\_<cts>\_ptr]|0, \ <sup>7</sup> RteRunnable\_Start, idOf(<reName>) )

<sup>6</sup> [const\_Rte\_CDS\_<cts>\_ptr]|0, \

<sup>7</sup> RteRunnable\_Return, idOf(<reName>) )

**<cts>** Specifies the component type that is emitted by the RTE. For each component

**<reName>** is the name of the runnable entity. For each name the mapping is created.

37 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<sup>1</sup> #define Rte\_Arti\_Runnable\_<cts>\_<reName>\_Return( \

AR\_CP\_SCHM\_SCHEDULABLE.c*[\(RS\\_Arti\\_00040\)](#page-12-16)*

**RTE API Trace Events:** AR\_CP\_RTE\_API

component type symbol of the AtomicSwComponentType

Runnable Entitiy

ARTI module.

• RteRunnable\_Start

• RteRunnable\_Return

case the instance handle as specified in the RTE VFB trace client is used. If single instanciation is used this parameter is 0.

the runnable entity which is generated by the

**shortNameOf()** is a hint of the ARTI module the extract use the short name of the

**idOf()** is a function of the ARTI module to create an 32-bit ID out of an element. This

**[** ] are optional parameters issued by the RTE. If they do exist then they have to be used. If they do not exist they will be replaced by 0 in the ARTI\_TRACE macro.

\_contextName Token, literal text see [8.7.1.1,](#page-24-4) usually this is USER for runnables.

instanceParameter uint32 Is used in case of multiple instanciation. In this

\_eventName Token, literal text value that identifies the event type of the

eventParameter uint32 represents the ID of the <reName>, the ID of

<span id="page-37-0"></span>**[SWS\_Arti\_00015] Macro AR\_CP\_SCHM\_SCHEDULABLE** dARTI macros of the class AR\_CP\_SCHM\_SCHEDULABLE shall compile the following template:c*[\(RS\\_Arti\\_-](#page-12-16)*

<sup>1</sup> #define SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>

38 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

mapping will also be stored in a type map within ArtiValues and will be referenced

element in question.

by the hook descriptions.

*Parameter Type Description*

**8.7.2.5.2 Trace Class – AR\_CP\_SCHM\_SCHEDULABLE**

**BSW Schedulable Entities** Invocation

\_Start() \

**BSW Schedulable Entities** Termination

<sup>2</sup> ARTI\_TRACE( \_contextName, \

<sup>4</sup> <bsnp>, \

<sup>3</sup> AR\_CP\_SCHM\_SCHEDULABLE, \

<sup>5</sup> idOf([<vi>\_<ai>])|0, \ <sup>6</sup> SchMSchedulable\_Start, \ <sup>7</sup> idOf(<entityName>) )

*[00040\)](#page-12-16)*

\_className Token, literal text AR\_CP\_RTE\_RUNNABLE

\_instanceName Token, literal text Is the short name of the <cts>, the

<sup>1</sup> #define SchM\_Arti\_Schedulable\_<bsnp>\_[<vi>\_<ai>\_]<entityName>

\_Return() \

As defined in the RTE specification:

by the hook descriptions.

<sup>4</sup> <bsnp>, \

**<bsnp>** specifies the Basic Software Name Prefix

**<vi>** is the Vendor ID of the basic software module

**<ai>** is the Vendor API infix of the basic software module

*Parameter Type Description*

**<entityName>** is the name of the BSW Schedulable Entity or Callable Entity

**idOf()** is a function of the ARTI module to create an 32-bit ID out of an element. This

**[** ] are optional parameters issued by the RTE. If they do exist then they have to be used. If they do not exist they will be replaced by 0 in the ARTI\_TRACE macro.

\_instanceName Token, literal text The <bsnp>, the BSW Scheduler Name Prefix

instanceParameter uint32 Is used when vendorId and vendorApiInfix of

\_eventName Token, literal text value that identifies the event type of the

eventParameter uint32 represents the ID of the <entityName>, the

39 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

\_contextName Token, literal text see [8.7.1.1](#page-24-4) usually this is NOSUSP for

\_className Token, literal text AR\_CP\_SCHM\_SCHEDULABLE

mapping will also be stored in a type map within ArtiValues and will be referenced

schedulables.

Schedulable Entitiy

by the ARTI module.

• SchmSchedulable\_Start

• SchmSchedulable\_Return

of the basic software module.

the BSW module are specified. In this case the ARTI module generated an ID for the used pair of vendorIp and vendorApiInfix. If vendorId and vendorApiInfix is not given this parameter is 0.

ID of the schedulable entity which is generated

<sup>2</sup> ARTI\_TRACE( \_contextName, \

<sup>3</sup> AR\_CP\_SCHM\_SCHEDULABLE, \

<sup>5</sup> idOf([<vi>\_<ai>])|0, \ <sup>6</sup> SchMSchedulable\_Return, \ <sup>7</sup> idOf(<entityName>) )

**8.7.2.5.3 Trace Class – AR\_CP\_RTE\_API**

<sup>3</sup> ARTI\_TRACE\_N( USER, \

 AR\_CP\_RTE\_API, \ shortNameOf(<cts>), \ <instance\_ptr|0>, \ <api>\_Start, \

<sup>9</sup> idOf(<ap>), \ <sup>10</sup> <param...> )

<sup>3</sup> ARTI\_TRACE\_N( USER, \

 AR\_CP\_RTE\_API, \ shortNameOf(<cts>), \ <instance\_ptr|0>, \ <api>\_Return, \

<sup>9</sup> idOf(<ap>), \ <sup>10</sup> <param...> )

As defined in the RTE specification:

exclusive area name, etc.).

by the hook descriptions.

by 0 in the ARTI\_TRACE macro.

element in question.

**RTE API** Start

**RTE API** Return

<span id="page-39-0"></span>**[SWS\_Arti\_00021] Macro AR\_CP\_RTE\_API** dARTI macros of the class

AR\_CP\_RTE\_API shall compile the following template:c*[\(RS\\_Arti\\_00041\)](#page-12-1)*

<sup>1</sup> #define Rte\_Arti\_<api>Hook\_<cts>\_<ap>\_Start( \

<sup>8</sup> numberOf( param... ) + 1, \

<sup>1</sup> #define Rte\_Arti\_<api>Hook\_<cts>\_<ap>\_Return( \

<sup>8</sup> numberOf( param... ) + 1, \

**<api>** Specifies the name of the function this hook relates to.

<sup>2</sup> [const\_Rte\_CDS\_<cts> \* instance\_ptr], param...) \

**<cts>** Specifies the component type symbol of the AtomicSwComponentType.

**<ap>** Specifies the access point name (e.g. port and data element or operation name,

**shortNameOf()** is a hint of the ARTI module the extract use the short name of the

**idOf()** is a function of the ARTI module to create an 32-bit ID out of an element. This

**numberOf( params... )** is the number of parameters of the related RTE trace hook. This number can be determined by the referenced BswModuleEntry.arguments.

**[** ] are parameters issued by the RTE as defined by BswModuleEntry.arguments. If

40 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

they do exist then they have to be used. If they do not exist they will be replaced

mapping will also be stored in a type map within ArtiValues and will be referenced

<sup>2</sup> [const\_Rte\_CDS\_<cts> \* instance\_ptr], param...) \

component type symbol of the AtomicSwComponentType

case the instance handle as specified in the RTE VFB trace client is used. If single instanciation is used this parameter is 0.

ID of the access port which is generated by the ARTI module. Additional arguments are the

parameters of the related RTE hook.

*Parameter Type Description*

**8.7.2.5.4 Trace Class – AR\_CP\_VOID**

in no code at all.

AR\_CP\_VOID that compiles to nothing.c*[\(RS\\_Main\\_01026\)](#page-12-17)*

*Parameter Type Description*

\_className Token, literal text AR\_CP\_VOID \_instanceName Token, literal text Not used, set to ""

\_eventName Token, literal text Not used, set to ""

\_className Token, literal text AR\_CP\_RTE\_API

\_contextName Token, literal text see [8.7.1.1](#page-24-4) usually this is USER.

\_instanceName Token, literal text Is the short name of the <cts>, the

instanceParameter uint32 Is used in case of multiple instanciation. In this

\_eventName Token, literal text value that identifies the event type of the API

numEventParameter uint32 the number of parameters plus one for the ID

...(ellipsis) First argument is uint32 which represents the

<span id="page-40-0"></span>**[SWS\_Arti\_00016] Macro AR\_CP\_VOID** dARTI shall provide a macro of the class

AR\_CP\_VOID is used to map VFB tracing hooks that are not used by ARTI. Expanding ARTI\_TRACE with trace class AR\_CP\_VOID should result in empty statement that results

41 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

AR\_CP\_VOID.

\_contextName Token, literal text see [8.7.1.1](#page-24-4) this should be USER for

instanceParameter uint32 Not used, should be set to 0

eventParameter uint32 Not used, should be set to 0

• <api>\_Start

• <api>\_Return

of the access port

<span id="page-41-1"></span>**[SWS\_Arti\_00022] Define AR\_CP\_BSW\_API** dARTI shall define a trace class for tracing entries and exits of BSW modules, called AR\_CP\_BSW\_API.c*[\(RS\\_Arti\\_00042\)](#page-12-18)*

To allow tracing of BSW modules, the entry and exit points of BSW modules should be

<span id="page-41-2"></span>**[SWS\_Arti\_00023] Macro AR\_CP\_BSW\_API** dARTI macros of the class

**<moduleImplementationPrefix>** represents a module, formed as specified in

**numberOf( params... )** specifies the number of parameters following in the paran-

**idOf(<service)** represents the service ID as specified in the function definition of the

**<param...>** is a comma separated list of parameters that are passed to the service

\_instanceName Token, literal text Is the module implementation prefix of the

\_eventName Token, literal text value that identifies the event type of the API

numEventParameter uint32 the number of parameters plus one for the ID

...(ellipsis) First argument is uint32 which represents the

42 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

module beeing called

• Bsw\_Start

of the service

ID of the service. Additional arguments are the

parameters of the related BSW hook.

• Bsw\_Return

(in/inout) or returned by the service (return/out/inout) as defined by BswMod-

theses. This number can be determinded by the referenced BswModuleEn-

AR\_CP\_BSW\_API shall compile the following template:c*[\(RS\\_Arti\\_00042\)](#page-12-18)*

SWS\_BSWGeneral chapter 5.1.1 [SWS\_BSW\_00102].

*Parameter Type Description* \_contextName Token, literal text see [8.7.1.1.](#page-24-4)

\_className Token, literal text AR\_CP\_BSW\_API

instanceParameter uint32 Reserved. Set to 0.

<span id="page-41-0"></span>**8.7.2.6 ARTI BSW Module Interface**

populated with ARTI\_TRACE macros.

<sup>1</sup> ARTI\_TRACE\_N( \_contextName, \ <sup>2</sup> AR\_CP\_BSW\_API, \

<sup>5</sup> Bsw\_<Start|Return>, \

<sup>7</sup> idOf(<service>), \

<sup>8</sup> <param...> )

try.arguments.

BSW module.

uleEntry.arguments.

<sup>4</sup> 0, \

<sup>3</sup> <moduleImplementationPrefix>, \

<sup>6</sup> numberOf( param... ) + 1, \

<sup>1</sup> Std\_ReturnType SoAd\_IfTransmit(PduIdType TxPduId, const PduInfoType\*

<sup>4</sup> ARTI\_TRACE\_N(USER, AR\_CP\_BSW\_API, SoAd\_42\_ArbitraryApiInfix, 0,

<sup>6</sup> ARTI\_TRACE\_N(USER, AR\_CP\_BSW\_API, SoAd\_42\_ArbitraryApiInfix, 0,

The BSW Module has to provide an BswModuleEntry description defining the arguments and return value of the BSW API. The generated ArtiHook description shall

43 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

Bsw\_Start, 3, 0x49, TxPduId, PduInfoPtr);

For example:

<sup>2</sup> {

<sup>8</sup> }

PduInfoPtr)

<sup>7</sup> return ret;

<span id="page-42-0"></span>**8.7.3 Configurable interfaces**

<span id="page-42-1"></span>**8.8 Service Interfaces**

<sup>3</sup> Std\_ReturnType ret = E\_OK;

<sup>5</sup> // do SoAd\_IfTransmit actions

ARTI does not define configurable interfaces.

ARTI does not provide any service interfaces.

Bsw\_Return, 2, 0x49, ret);

refer to this BswModuleEntry. (See chapter [10.7.3](#page-67-0) "ArtiHook").

44 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<span id="page-43-0"></span>**9 Sequence diagrams**

Not applicable yet.

<span id="page-44-0"></span>**10 Configuration specification**

<span id="page-44-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral.

<span id="page-44-2"></span>**10.2 ARTI Parameters**

This chapter defines configuration parameters and their clustering into containers.

SWS\_OS, chapter "Containers and configuration parameters for ARTI".

Arti: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_Arti\_00001]**

**Module Name** Arti

**Post-Build Variant Support** true

Containers and parameters that are related to the OS module are specified in

For details refer to the chapter 10.1 "Introduction to configuration specification" in

+container

+container

+container

<span id="page-44-3"></span>+container

**Figure 10.1: Arti Ecuc Module Definition Class Diagram**

**Description** The Arti Module serves as a superordinate container collecting all information and parameters concerning ARTI.

45 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

+container

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiGeneric: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiHardware: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRte: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

objects, i.e. not belonging to a standard AUTOSAR module.

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

ArtiGeneric: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name Multiplicity Scope / Dependency**

Examplary Values of the ArtiGeneric Container

<span id="page-45-0"></span>**10.3 ARTI Generic Container**

**SWS Item [ECUC\_Arti\_00042]**

**Container Name** ArtiGeneric **Parent Container** [Arti](#page-44-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Example 10.1**

**<AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

[ArtiGeneric](#page-45-1) 0..1 The ArtiGeneric container contains definitions for generic

ArtiHardware 0..1 The ArtiHardware container contains ARTI extensions to the

ArtiOs 0..1 The ArtiOs container contains ARTI extensions to the EcucDefs/ Os module. [ArtiRte](#page-56-1) 0..1 The ArtiRte Container contains all parameters for ARTI that are

[ArtiValues](#page-63-1) 0..\* The ArtiValues container collects all parameter values for ARTI

+subContainer

+subContainer

**Figure 10.2: ArtiGeneric Ecuc Module Definition Class Diagram**

**Description** The ArtiGeneric container contains definitions for generic objects, i.e. not belonging to

[ArtiGenericComponentClass](#page-47-1) 0..\* The class definition describes the layout of the object (similar to

[ArtiGenericComponentInstance](#page-50-1) 0..\* The instance definition describes a specific instantiated object.

46 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Pre-compile time** X All Variants

a "class" definition in C++).

<span id="page-45-1"></span>a standard AUTOSAR module.

**Link time** –

**Post-build time** –

EcucHardware module.

filled by the generators RTE.

that are filled by the generators (OS, RTE, ...)

ArtiGenericComponentClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiGenericComponentInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**<SHORT-NAME>**Vendor1**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**<...>**

**>**

**<...>**

**>**

**<...>**

**>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**<...>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

ArtiGeneric**</DEFINITION-REF>**

**<SHORT-NAME>**Vendor1ArtiGeneric**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass**</**

**<SHORT-NAME>**ArtiGenericComponentClass\_RteWiperSwc**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass**</**

**<SHORT-NAME>**ArtiGenericComponentClass\_Vendor1Task**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass**</**

**<SHORT-NAME>**ArtiGenericComponentInstance\_AModule1**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance**</**

**<SHORT-NAME>**ArtiGenericComponentInstance\_TaskHighPriority**</**

**<SHORT-NAME>**ArtiGenericComponentInstance\_Wiper**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance**</**

47 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR /EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance**</**

**<ELEMENTS>**

<span id="page-47-0"></span>**10.3.1 ArtiGenericComponentClass**

**SWS Item [ECUC\_Arti\_00043] Container Name** ArtiGenericComponentClass

**SWS Item [ECUC\_Arti\_00044]**

**Description** Name of the class.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00045]**

**SWS Item [ECUC\_Arti\_00046]**

**Description** Name of the parameter.

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

**Parent Container** [ArtiGenericComponentClass](#page-47-1) **Description** Parameter definition of a class.

**Parameter Name** ArtiGenericComponentClassName **Parent Container** [ArtiGenericComponentClass](#page-47-1)

**Container Name Multiplicity Scope / Dependency**

**Container Name** ArtiGenericComponentClassParameter

**Parameter Name** ArtiGenericComponentClassParameterName **Parent Container** [ArtiGenericComponentClassParameter](#page-47-2)

<span id="page-47-1"></span>C++).

**Description** The class definition describes the layout of the object (similar to a "class" definition in

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-47-2"></span>0..\* Parameter definition of a class.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

48 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Parent Container** [ArtiGeneric](#page-45-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

[Parameter](#page-47-2)

[ArtiGenericComponentClass](#page-47-2)

**Configuration Parameters**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**<SHORT-NAME>**ArtiGenericComponentClass\_AMODULE**</SHORT-NAME>**

/ArtiGeneric/ArtiGenericComponentClass/

**<SHORT-NAME>**AMODULE\_RUNNINGTHING**</SHORT-NAME>**

ArtiGenericComponentClassName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

49 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**Parameter Name** ArtiGenericComponentClassParameterTypeMapRef

Examplary Value of an ArtiGenericComponentClass Container

**Description** Refers to a parameter type to interpret the parameter value.

**Parent Container** [ArtiGenericComponentClassParameter](#page-47-2)

**Type** Reference to [ArtiParameterTypeMap](#page-74-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AMODULE**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Example 10.2**

**SWS Item [ECUC\_Arti\_00053]**

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterDescription**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterDescription**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterTypeMapRef**</DEFINITION-REF**

Arti/ArtiGeneric/ArtiGenericComponentClass/

Arti/ArtiGeneric/ArtiGenericComponentClass/

Arti/ArtiGeneric/ArtiGenericComponentClass/

ArtiParameterTypeMap\_RunningThing**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentClass/

Arti/ArtiGeneric/ArtiGenericComponentClass/

Arti/ArtiGeneric/ArtiGenericComponentClass/

50 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

**<SHORT-NAME>**AMOULE\_THINGSTART**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Running Thing**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**RUNNINGTHING**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**REF>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Thing start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**THING\_START**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

ArtiGenericComponentClassParameterTypeMapRef**</DEFINITION-REF**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

<span id="page-50-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ArtiParameterTypeMap\_ThingStart**</VALUE-REF>**

**>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-50-0"></span>**10.3.2 ArtiGenericComponentInstance**

**SWS Item [ECUC\_Arti\_00049]**

**SWS Item [ECUC\_Arti\_00050]**

**Description** Name of the instance.

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00048]**

**Parameter Name** ArtiGenericComponentInstanceClassRef

**Type** Reference to [ArtiGenericComponentClass](#page-47-1)

**Parent Container** [ArtiGenericComponentInstance](#page-50-1)

**Parameter Name** ArtiGenericComponentInstanceName **Parent Container** [ArtiGenericComponentInstance](#page-50-1)

**Parent Container** [ArtiGeneric](#page-45-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Value Configuration Class**

**Configuration Parameters**

**Container Name** ArtiGenericComponentInstance

**Description** The instance definition describes a specific instantiated object.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

51 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Description** Refers to a ArtGenericClass of which this object is instantiated.

**</ECUC-REFERENCE-VALUE>**

<span id="page-51-0"></span>4

0..\* Parameter definition of an instance.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClassParameter that defines this parameter.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Refers to an ArtiConstant that represents the value of this parameter.

**Link time** –

**Post-build time** –

**Link time** –

5

52 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Parameter Name** ArtiGenericComponentInstanceParameterClassParameterRef

**Type** Reference to [ArtiGenericComponentClassParameter](#page-47-2)

**Parameter Name** ArtiGenericComponentInstanceParameterConstantRef

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [ArtiGenericComponentInstanceParameter](#page-51-0)

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00051]**

**SWS Item [ECUC\_Arti\_00047]**

**SWS Item [ECUC\_Arti\_00040]**

**Type** Reference to [ArtiConstant](#page-65-1)

**Container Name Multiplicity Scope / Dependency**

**Container Name** ArtiGenericComponentInstanceParameter

**Parent Container** [ArtiGenericComponentInstanceParameter](#page-51-0)

**Parent Container** [ArtiGenericComponentInstance](#page-50-1) **Description** Parameter definition of an instance.

**Included Containers**

[Parameter](#page-51-0)

[ArtiGenericComponentInstance](#page-51-0)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Description** Refers to an ArtiExpression that evaluates the value of this parameter.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**<SHORT-NAME>**ArtiGenericComponentInstance\_AModule1**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiGeneric/ArtiGenericComponentInstance**</DEFINITION-REF>**

53 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

Examplary Value of an ArtiGenericComponentInstance Container

**Parameter Name** ArtiGenericComponentInstanceParameterExpressionRef

**Parameter Name** ArtiGenericComponentInstanceParameterHookRef

**Parent Container** [ArtiGenericComponentInstanceParameter](#page-51-0) **Description** Refers to a hook that records this parameter.

**Parent Container** [ArtiGenericComponentInstanceParameter](#page-51-0)

**Scope / Dependency**

**SWS Item [ECUC\_Arti\_00041]**

**Type** Reference to [ArtiExpression](#page-66-1)

**SWS Item [ECUC\_Arti\_00052]**

**Type** Reference to [ArtiHook](#page-67-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Example 10.3**

**No Included Containers**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1ArtiGeneric/

ArtiGenericComponentInstanceClassRef**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentInstance/

Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

AMODULE\_RUNNINGTHING**</VALUE-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

54 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentInstanceParameterExpressionRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

Vendor1ArtiGeneric/ArtiGenericComponentClass\_AMODULE/

ArtiGenericComponentInstanceParameterClassParameterRef**</**

ArtiExpression\_ArtiGeneric\_AModule1\_RunningThing**</VALUE-REF>**

/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGeneric/ArtiGenericComponentInstance/

**<SHORT-NAME>**AModule1\_RUNNINGTHING**</SHORT-NAME>**

ArtiGenericComponentClass\_AMODULE**</VALUE-REF>**

**<VALUE>**AModule1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

ArtiGenericComponentInstanceName**</DEFINITION-REF>**

ArtiHardwareCoreClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

**Figure 10.3: ArtiHardware Ecuc Module Definition Class Diagram**

55 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

ArtiHardwareCoreInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-54-0"></span>**10.4 ARTI Hardware Container**

ArtiHardware: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

The ArtiHardware container is specified in SWS\_OS.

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

+subContainer

+reference

The ArtiOs container is specified in SWS\_OS.

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

ArtiOsGenericComponentRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: ArtiOs Ecuc Module Definition Class Diagram**

56 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

upperMultiplicity = 1 ArtiOsTaskInstance:

+subContainer

+subContainer

upperMultiplicity = 1 ArtiOsIsrInstance:

upperMultiplicity = \* ArtiOsAlarmClass:

upperMultiplicity = 1 ArtiOsAlarmInstance:

+subContainer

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

<span id="page-55-0"></span>**10.5 ARTI Os Container**

ArtiOs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiGenericComponentClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from ArtiGeneric)

ArtiOsInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

ArtiRteHookRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = \*

ArtiRteRunnableClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

+subContainer

+subContainer

+subContainer

<span id="page-56-1"></span>RTE.

**Description** Refers to an arti hook which is called by the RTE.

**SWS Item [ECUC\_Arti\_00158]**

**SWS Item [ECUC\_Arti\_00159] Parameter Name** ArtiRteHookRef **Parent Container** [ArtiRte](#page-56-1)

**Type** Reference to [ArtiHook](#page-67-1)

**Container Name** ArtiRte **Parent Container** [Arti](#page-44-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

ArtiRteRunnableInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRteSchedulableClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRteSchedulableInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRteVfbTraceHooks: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.5: ArtiRte Ecuc Module Definition Class Diagram**

**Description** The ArtiRte Container contains all parameters for ARTI that are filled by the generators

5

57 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-56-0"></span>**10.6 ARTI Rte Container**

Arti: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

ArtiRte: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

AUTOSAR CP R23-11

ArtiHook: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

**Post-build time** –

**Post-build time** –

[ArtiRteRunnableClass](#page-57-1) 0..1 Contains the layout of an ArtiRteRunnable object.

[ArtiRteSchedulableClass](#page-60-1) 0..1 Contains the layout of an ArtiRteSchedulable object. [ArtiRteSchedulableInstance](#page-61-1) 0..1 Represents an instance of an ArtiRteSchedulable object,

[ArtiRteRunnableInstance](#page-58-1) 0..1 Represents an instance of an ArtiRteRunnable object, extending

[ArtiRteVfbTraceHooks](#page-62-1) 1 This container defines the parent container to which all trace

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiRteRunnableClass.

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

58 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Container Name Multiplicity Scope / Dependency**

**Description** Contains the layout of an ArtiRteRunnable object.

**Parameter Name** ArtiRteRunnableClassGenericComponentClassRef

**Type** Reference to [ArtiGenericComponentClass](#page-47-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

the BswM RunnableEntity.

hook containers are added.

<span id="page-57-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

extending the Rte Schedulable Entity.

**Post-Build Variant Value** false

<span id="page-57-0"></span>**10.6.1 ArtiRteRunnableClass**

**Parent Container** [ArtiRte](#page-56-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00160] Container Name** ArtiRteRunnableClass

**SWS Item [ECUC\_Arti\_00164]**

**Parent Container** [ArtiRteRunnableClass](#page-57-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

4

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiRteRunnableId

**Post-build time** –

**Description** Represents an instance of an ArtiRteRunnable object, extending the BswM Runnable

**Post-build time** –

**Post-build time** –

5

59 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Description** Specifies the symbol / function name that implements the runnable.

Ref in ArtiRteRunnableEntityInstances. This attribute specifies the idOf(reName)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Scope / Dependency**

**SWS Item [ECUC\_Arti\_00165] Parameter Name** ArtiRteRunnableIdRef **Parent Container** [ArtiRteRunnableClass](#page-57-1)

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Post-Build Variant Value** false

<span id="page-58-0"></span>**10.6.2 ArtiRteRunnableInstance**

**Parent Container** [ArtiRte](#page-56-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00161] Container Name** ArtiRteRunnableInstance

**SWS Item [ECUC\_Arti\_00166]**

**Type** EcucStringParamDef

**Parameter Name** ArtiRteRunnableInstanceSymbol **Parent Container** [ArtiRteRunnableInstance](#page-58-1)

<span id="page-58-1"></span>Entity.

mapping.

**Type** Reference to [ArtiObjectClassParameter](#page-71-1)

4

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiRteRunnable

**Post-build time** –

**Post-build time** –

60 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Parameter Name** ArtiRteRunnableInstanceGenericComponentInstanceRef

Instance.

**Type** Reference to [ArtiGenericComponentInstance](#page-50-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**SWS Item [ECUC\_Arti\_00168]**

**Parent Container** [ArtiRteRunnableInstance](#page-58-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00167]**

**Parameter Name** ArtiRteRunnableInstanceBswRef **Parent Container** [ArtiRteRunnableInstance](#page-58-1)

**Description** Refers to an Rte Runnable that is beeing extended.

**Type** Foreign reference to RUNNABLE-ENTITY

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-60-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Ref in ArtiRteSchedulableInstances. This attribute specifies the idOf(entityName)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-60-0"></span>**10.6.3 ArtiRteSchedulableClass**

**Parent Container** [ArtiRte](#page-56-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00162] Container Name** ArtiRteSchedulableClass

**SWS Item [ECUC\_Arti\_00169]**

**SWS Item [ECUC\_Arti\_00170] Parameter Name** ArtiRteSchedulableIdRef **Parent Container** [ArtiRteSchedulableClass](#page-60-1)

**Parent Container** [ArtiRteSchedulableClass](#page-60-1)

**Description** Contains the layout of an ArtiRteSchedulable object.

**Parameter Name** ArtiRteSchedulableClassGenericComponentClassRef

**Type** Reference to [ArtiGenericComponentClass](#page-47-1)

mapping.

**Type** Reference to [ArtiObjectClassParameter](#page-71-1)

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiRteSchedulableClass.

**Post-build time** –

**Post-build time** –

**Post-build time** –

61 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiRteSchmEntityId

<span id="page-61-0"></span>**10.6.4 ArtiRteSchedulableInstance**

**Parent Container** [ArtiRte](#page-56-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00172]**

**Parameter Name** ArtiRteSchedulableInstanceBswRef **Parent Container** [ArtiRteSchedulableInstance](#page-61-1)

**Description** Refers to an Rte Schedulable that is beeing extended.

**Type** Foreign reference to BSW-SCHEDULABLE-ENITIY

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00163] Container Name** ArtiRteSchedulableInstance

**SWS Item [ECUC\_Arti\_00171]**

**Type** EcucStringParamDef

**Parameter Name** ArtiRteSchedulableInstanceSymbol **Parent Container** [ArtiRteSchedulableInstance](#page-61-1)

**Description** Represents an instance of an ArtiRteSchedulable object, extending the Rte

**Post-build time** –

**Description** Specifies the symbol / function name that implements the schedulable.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

62 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-61-1"></span>Schedulable Entity.

**SWS Item [ECUC\_Arti\_00173]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

<span id="page-62-0"></span>**10.6.5 ArtiRteVfbTraceHooks**

**Parent Container** [ArtiRte](#page-56-1)

**SWS Item [ECUC\_Arti\_00177] Container Name** ArtiRteVfbTraceHooks

<span id="page-62-1"></span>added.

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**Parent Container** [ArtiRteSchedulableInstance](#page-61-1)

**Parameter Name** ArtiRteSchedulableInstanceGenericComponentInstanceRef

Instance.

**Type** Reference to [ArtiGenericComponentInstance](#page-50-1)

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiRteSchedulable

**Post-build time** –

**Post-build time** –

**Description** This container defines the parent container to which all trace hook containers are

RteVfbTraceHook 0..\* This container represents a specific VFB Trace hook. Its Short

63 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

Name equals the hook function's C symbol.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

+parameter

+parameter

ArtiConstant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiExpression: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiHook: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectClassParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiObjectInstanceParameter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

<span id="page-63-1"></span>generators (OS, RTE, ...)

[ArtiConstant](#page-65-1) 0..\* This container holds a constant value.

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Arti\_00002]**

**Container Name** ArtiValues **Parent Container** [Arti](#page-44-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

+subContainer

+subContainer

+subContainer

ArtiParameterTypeMap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ArtiStates: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.6: ArtiValues Ecuc Module Definition Class Diagram**

**Description** The ArtiValues container collects all parameter values for ARTI that are filled by the

**Link time** –

**Post-build time** –

[ArtiExpression](#page-66-1) 0..\* This container holds a C like expression that a debugger can

[ArtiHook](#page-67-1) 0..\* This container represents an ARTI hook that is present in the module. 5

64 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Pre-compile time** X All Variants

evaluate. This is similar to what is already done in ORTI.

<span id="page-63-0"></span>**10.7 ARTI Values Container**

ArtiValues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R23-11

ArtiExpressionString: EcucStringParamDef

ArtiConstantString: EcucStringParamDef

4

[ArtiObjectClassParameter](#page-71-1) 0..\* This container represents a parameter of an Arti object class definition. [ArtiObjectInstanceParameter](#page-72-1) 0..\* This container represents a parameter of an Arti object instance. [ArtiParameterTypeMap](#page-74-1) 0..\* A map of key/value pairs to map a parameter value to a display

[ArtiStates](#page-78-1) 0..\* This container contains all states of tasks, isrs... that the EcuC uses.

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiConstant**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiExpression**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

65 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<SHORT-NAME>**ArtiObjectClassParameter\_ArtiHwCore\_CurrentApplication**<**

EcucDefs/Arti/ArtiValues/ArtiObjectClassParameter**</DEFINITION-**

**<SHORT-NAME>**ArtiObjectInstanceParameter\_CurrentApplicationOnCore0**</**

EcucDefs/Arti/ArtiValues/ArtiObjectInstanceParameter**</DEFINITION**

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

string and/or an Arti or EcuC object.

**Container Name Multiplicity Scope / Dependency**

Examplary Values of the ArtiValues Container

**<SHORT-NAME>**Vendor1Arti**</SHORT-NAME>**

ArtiValues**</DEFINITION-REF>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**/SHORT-NAME>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**SHORT-NAME>**

**REF>**

**-REF>**

**NAME>**

**Included Containers**

**Example 10.4**

**<CONTAINERS>**

**<...>**

**<...>**

**<...>**

**<...>**

**<...>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**SWS Item [ECUC\_Arti\_00006] Container Name** ArtiConstant **Parent Container** [ArtiValues](#page-63-1)

**SWS Item [ECUC\_Arti\_00008] Parameter Name** ArtiConstantString **Parent Container** [ArtiConstant](#page-65-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

Examplary Value of an ArtiConstant Container

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Example 10.5**

**Configuration Parameters**

**Description** This container holds a constant value.

**Description** This is the constant value for a specific parameter.

**<...>**

**</CONTAINERS>**

<span id="page-65-0"></span>**10.7.1 ArtiConstant**

**<...>**

**<SHORT-NAME>**ArtiParameterTypeMap\_Core**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

<span id="page-65-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**<SHORT-NAME>**ArtiConstant\_ArtiSwc\_WiperLocation\_Front**</SHORT-NAME>**

Arti/ArtiValues/ArtiConstant**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

66 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti /ArtiValues/ArtiConstant/ArtiConstantString**</DEFINITION-REF>**

**Description** This container holds a C like expression that a debugger can evaluate. This is similar to

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<SHORT-NAME>**ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

67 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

Arti/ArtiValues/ArtiExpression**</DEFINITION-REF>**

<span id="page-66-1"></span>what is already done in ORTI.

**Link time** –

**Post-build time** –

**Description** This string represents a C like expression that a debugger can evaluate.

**Link time** –

**Post-build time** –

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Front**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**SWS Item [ECUC\_Arti\_00009] Container Name** ArtiExpression **Parent Container** [ArtiValues](#page-63-1)

**SWS Item [ECUC\_Arti\_00011] Parameter Name** ArtiExpressionString **Parent Container** [ArtiExpression](#page-66-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

Examplary Value of an ArtiExpression Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Example 10.6**

**Configuration Parameters**

<span id="page-66-0"></span>**10.7.2 ArtiExpression**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti /ArtiValues/ArtiExpression/ArtiExpressionString**</DEFINITION-REF>**

<span id="page-67-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Name of the (schedule) class of macros. Classes can be one of the predefined classes

5

68 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<VALUE>**Os\_ControlledCoreInfo[0U].RunningTask**</VALUE>**

**Description** This container represents an ARTI hook that is present in the module.

**Description** Name of the C function that is associated with this hook.

or user defined.

**Link time** –

**Post-build time** –

**</ECUC-TEXTUAL-PARAM-VALUE>**

**SWS Item [ECUC\_Arti\_00012]**

**SWS Item [ECUC\_Arti\_00180] Parameter Name** ArtiHookAssociatedFunction

**Type** EcucFunctionNameDef

**Parent Container** [ArtiHook](#page-67-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Regular Expression** –

**SWS Item [ECUC\_Arti\_00013] Parameter Name** ArtiHookClass **Parent Container** [ArtiHook](#page-67-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Container Name** ArtiHook **Parent Container** [ArtiValues](#page-63-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-67-0"></span>**10.7.3 ArtiHook**

4

**Link time** –

**Post-build time** –

**Description** Name of the execution context. One of NOSUSP, SPRVSR, or USER. See also chapter "ARTI Tracing Macro".

**Link time** –

**Post-build time** –

**Description** The name of the event as defined for a particular class, or an arbitrary name for

**Link time** –

**Post-build time** –

**Description** File name (possibly with path) where this ArtiHook is implemented.

**Multiplicity Configuration Class Pre-compile time** X All Variants

5

69 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

generic classes.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00014] Parameter Name** ArtiHookContext **Parent Container** [ArtiHook](#page-67-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-67-1)

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00015] Parameter Name** ArtiHookEventName

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-67-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Arti\_00181] Parameter Name** ArtiHookFileName

**Type** EcucStringParamDef

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the BswModuleEntry that describes the parameters of this hook.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

5

70 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Description** Refers to a parameter type to interpret the hook event number.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00017] Parameter Name** ArtiHookInstance **Parent Container** [ArtiHook](#page-67-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-67-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ArtiHook](#page-67-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Arti\_00016]**

**Parameter Name** ArtiHookEventParameterTypeRef

**Type** Reference to [ArtiParameterTypeMap](#page-74-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00179] Parameter Name** ArtiHookEntryRef

**Description** Name of an instance of the (schedule) class.

**Type** Foreign reference to BSW-MODULE-ENTRY

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

/ArtiValues/ArtiHook/ArtiHookContext**</DEFINITION-REF>**

71 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti /ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

**Description** Refers to a parameter type to interpret the hook instance number.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHook](#page-67-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

Examplary Value of an ArtiHook Container

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**NOSUSP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Example 10.7**

**SWS Item [ECUC\_Arti\_00018]**

**Parameter Name** ArtiHookInstanceParameterTypeRef

**Type** Reference to [ArtiParameterTypeMap](#page-74-1)

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/ ArtiValues/ArtiHook/ArtiHookEventParameterTypeRef**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

<span id="page-71-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ArtiValues/ArtiHook/ArtiHookInstanceParameterTypeRef**</DEFINITION**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiParameterTypeMap\_TaskId**</VALUE-REF>**

ArtiParameterTypeMap\_Core**</VALUE-REF>**

**Description** This container represents a parameter of an Arti object class definition.

**Link time** –

**Post-build time** –

**Description** Refers to a parameter type to interpret the instance parameter value.

**Link time** –

**Post-build time** –

5

72 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Value Configuration Class Pre-compile time** X All Variants

/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

**<VALUE>**Vendor1OsCore**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**REF>**

**-REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

<span id="page-71-0"></span>**10.7.4 ArtiObjectClassParameter**

**Parent Container** [ArtiValues](#page-63-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00020] Container Name** ArtiObjectClassParameter

**SWS Item [ECUC\_Arti\_00028]**

**Parent Container** [ArtiObjectClassParameter](#page-71-1)

**Parameter Name** ArtiObjectClassParameterTypeMapRef

**Type** Reference to [ArtiParameterTypeMap](#page-74-1)

4

**<SHORT-NAME>**ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

<span id="page-72-1"></span>**Pre-compile time** X All Variants

Arti/ArtiValues/ArtiObjectClassParameter**</DEFINITION-REF>**

ArtiObjectClassParameterDescription**</DEFINITION-REF>**

ArtiObjectClassParameterTypeMapRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**Link time** – **Post-build time** –

Examplary Value of an ArtiObjectClassParameter Container

/ArtiValues/ArtiObjectClassParameter/

**<VALUE>**Current Running AUTOSAR Task**</VALUE>**

ArtiValues/ArtiObjectClassParameter/

ArtiParameterTypeMap\_TaskExpr**</VALUE-REF>**

**Description** This container represents a parameter of an Arti object instance.

**Link time** –

**Post-build time** –

73 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

<span id="page-72-0"></span>**10.7.5 ArtiObjectInstanceParameter**

**SWS Item [ECUC\_Arti\_00021]**

**Parent Container** [ArtiValues](#page-63-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** ArtiObjectInstanceParameter

**No Included Containers**

**>**

**Example 10.8**

**SWS Item [ECUC\_Arti\_00007]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00019]**

**Type** Reference to [ArtiHook](#page-67-1)

**Parameter Name** ArtiObjectInstanceParameterHookRef

**Description** Refers to a hook that records this parameter.

**Parent Container** [ArtiObjectInstanceParameter](#page-72-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00010]**

**Parent Container** [ArtiObjectInstanceParameter](#page-72-1)

**Type** Reference to [ArtiExpression](#page-66-1)

**Parameter Name** ArtiObjectInstanceParameterExpressionRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiObjectInstanceParameter](#page-72-1)

**Type** Reference to [ArtiConstant](#page-65-1)

**Parameter Name** ArtiObjectInstanceParameterConstantRef

**Description** Refers to a constant representing the value of this parameter.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

74 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Description** Refers to an expression that evaluates the value of this parameter.

**No Included Containers**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-74-0"></span>**10.7.6 ArtiParameterTypeMap**

**Parent Container** [ArtiValues](#page-63-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**SWS Item [ECUC\_Arti\_00022] Container Name** ArtiParameterTypeMap

**SWS Item [ECUC\_Arti\_00023] Container Name** ArtiParameterTypeMapPair **Parent Container** [ArtiParameterTypeMap](#page-74-1)

**Post-Build Variant Multiplicity** false

<span id="page-74-1"></span>EcuC object.

**Container Name Multiplicity Scope / Dependency**

object.

Examplary Value of an ArtiObjectInstanceParameter Container

ArtiValues/ArtiObjectInstanceParameter/

**<SHORT-NAME>**ArtiObjectInstanceParameter\_CurrentTaskOnCore0**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiValues/ArtiObjectInstanceParameter**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

ArtiObjectInstanceParameterExpressionRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiExpression\_ArtiHwCore\_CurrentTaskOnCore0**</VALUE-REF>**

**Description** A map of key/value pairs to map a parameter value to a display string and/or an Arti or

**Link time** –

**Post-build time** –

[ArtiParameterTypeMapPair](#page-74-2) 1..\* A key/value pair to map a parameter value to a display string

**Description** A key/value pair to map a parameter value to a display string and/or an Arti or EcuC

5

75 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Pre-compile time** X All Variants

<span id="page-74-2"></span>and/or an Arti or EcuC object.

**Example 10.9**

4

the "eventParameter" of the ARTI\_TRACE macro.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

76 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00026]**

**Type** EcucStringParamDef

**Parameter Name** ArtiParameterTypeMapPairOutput **Parent Container** [ArtiParameterTypeMapPair](#page-74-2)

**Description** The string to display for the Input value.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00024]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** ArtiParameterTypeMapPairInput **Parent Container** [ArtiParameterTypeMapPair](#page-74-2)

**Description** The numerical value given by a parameter to translate.

limited to the range of 0..65535.

**Configuration Parameters**

**Pre-compile time** X All Variants

When used with ArtiHooks, this parameter is mandatory (multiplicity 1) and its value is

This parameter may be used to map the values given by "instanceParameter" and/or

**SWS Item [ECUC\_Arti\_00025]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Example 10.10**

**SWS Item [ECUC\_Arti\_00027]**

**Parent Container** [ArtiParameterTypeMapPair](#page-74-2)

**Parameter Name** ArtiParameterTypeMapPairOutputRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiParameterTypeMapPair](#page-74-2)

**Type** Reference to [ArtiExpression](#page-66-1)

**Parameter Name** ArtiParameterTypeMapPairInputExpressionRef

**Description** Refers to an expression that evaluates to a numerical value to translate.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Choice Reference to ArtiOsTaskInstance, ArtiOsIsrInstance, ArtiStatesTaskState, Os

**Type** Choice reference to [ ArtiOsContextInstance, ArtiOsIsrInstance, ArtiOsStackInstance, ArtiOsTaskInstance, [ArtiStatesTaskState,](#page-79-0) OsAppMode ]

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Examplary Values of an ArtiParameterTypeMap Containers

**<SHORT-NAME>**TaskHighPrio**</SHORT-NAME>**

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskId**</SHORT-NAME>**

Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

AppMode, ArtiOsContextInstance, or ArtiOsStackInstance.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

77 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

78 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

/Arti/ArtiValues/ArtiParameterTypeMap/

Arti/ArtiValues/ArtiParameterTypeMap/

**<SHORT-NAME>**ArtiParameterTypeMap\_OsAppMode**</SHORT-NAME>**

**<SHORT-NAME>**AppModeDefault**</SHORT-NAME>**

Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

/Arti/ArtiValues/ArtiParameterTypeMap/

Arti/ArtiValues/ArtiParameterTypeMap/

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

/Arti/ArtiValues/ArtiParameterTypeMap/

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**HighPriority**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OSDEFAULTAPPMODE**</VALUE>**

**<SHORT-NAME>**AppModeNone**</SHORT-NAME>**

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairInput**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiParameterTypeMapPair/ArtiParameterTypeMapPairOutput**</**

Arti/ArtiValues/ArtiParameterTypeMap/

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**Task\_1**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**&Task\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**Task\_1**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OS\_APPMODE\_NONE**</VALUE>**

**<SHORT-NAME>**ArtiParameterTypeMap\_TaskExpr**</SHORT-NAME>**

Arti/ArtiValues/ArtiParameterTypeMap**</DEFINITION-REF>**

EcucDefs/Arti/ArtiValues/ArtiParameterTypeMap/ ArtiParameterTypeMapPair**</DEFINITION-REF>**

/Arti/ArtiValues/ArtiParameterTypeMap/

Arti/ArtiValues/ArtiParameterTypeMap/

<span id="page-78-1"></span>5

79 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<VALUE>**0**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**SWS Item [ECUC\_Arti\_00029]**

**Container Name** ArtiStates **Parent Container** [ArtiValues](#page-63-1)

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

<span id="page-78-0"></span>**10.7.7 ArtiStates**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-79-0"></span>State Parameter with a choice of the states.

**Description** This container contains all states of tasks, isrs... that the EcuC uses.

**Link time** –

**Post-build time** –

**Description** Set to true, if the OS provides an "enhanced" state model with "READY" split to "Activated", "Preempted", "Released".

**Link time** –

**Post-build time** –

[ArtiStatesTaskState](#page-79-0) 0..\* Each state used by the OS has to be listed as ArtiStatesTask

**Description** Each state used by the OS has to be listed as ArtiStatesTaskState Parameter with a

**Link time** –

**Post-build time** –

ArtiTaskStateActivated activated ArtiTaskStatePreempted preempted ArtiTaskStateReady ready

ArtiTaskStateReleased released 5

80 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Arti\_00032] Parameter Name** ArtiStatesTaskEnhanced

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

choice of the states.

**Parent Container** [ArtiStates](#page-78-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Arti\_00030] Container Name** ArtiStatesTaskState

**SWS Item [ECUC\_Arti\_00033] Parameter Name** ArtiStatesTaskStateEnum **Parent Container** [ArtiStatesTaskState](#page-79-0)

**Type** EcucEnumerationParamDef

**Description** ArtiStatesTaskState choice of the states.

**Parent Container** [ArtiStates](#page-78-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

4 ArtiTaskStateRunning running ArtiTaskStateSuspended suspended ArtiTaskStateWaiting waiting

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

81 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-80-0"></span>**10.8 Published Information**

**Value Configuration Class**

**No Included Containers**

<span id="page-81-0"></span>**A Not applicable requirements**

82 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

No content.

The example provided in this chapter demonstrates how to apply ARTI to an operating system. It also shows how the generic ARTI\_TRACE macro can be mapped to different tracing implementations. In the example, these first tracing implementations is provided

The C code of the example compiles but is not functional. The operating system is boiled down to three functions: SuspendAllInterrupts, ResumeAllInterrupts and StartOS. The application code defined the main function and two tasks:

Section [B.1](#page-82-1) holds all the C code demonstrating the ARTI instrumentation and section

<sup>8</sup> # define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

<sup>13</sup> # define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

<sup>17</sup> # define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, event\_value) (void)0

**Listing B.1: Example for Arti.h**

83 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<sup>14</sup> (void)TraceImpl ## \_ ## \_className ## \_ ## \_contextName( (

\_instanceName), (instanceParameter), (\_eventName), (

<sup>9</sup> (void)TraceImpl ## \_ ## \_className ## \_ ## \_eventName ## \_ ##

\_instanceName ## \_ ## \_contextName( (instanceParameter), (

instanceParameter, \_eventName, event\_value) \

instanceParameter, \_eventName, event\_value) \

event\_value) )

event\_value) )

<span id="page-82-0"></span>**B Example**

by VENDOR\_A the second by VENDOR\_B.

Task\_Cylinder0 and Task\_Cylinder1.

<span id="page-82-1"></span>**B.1 ARTI Instrumentation**

<span id="page-82-2"></span>**B.1.1 ARTI Tool Binding (Arti.h)**

<sup>1</sup> #ifndef \_ARTI\_H\_ <sup>2</sup> #define \_ARTI\_H\_

<sup>4</sup> #include <stdint.h>

<sup>6</sup> #if defined VENDOR\_A <sup>7</sup> /\* ARTI Trace Macro \*/

<sup>11</sup> #elif defined VENDOR\_B <sup>12</sup> /\* ARTI Trace Macro \*/

<sup>21</sup> #endif /\* \_ARTI\_H\_ \*/

<sup>1</sup> #ifndef \_OS\_ARTI\_H\_

3

5

10

15

19 20

<sup>16</sup> #else

<sup>18</sup> #endif

[B.2](#page-87-0) contains the corresponding ARXML code.

#define \_OS\_ARTI\_H\_

 #include "stdint.h" #include "Arti.h"

#if defined VENDOR\_A

#elif defined VENDOR\_B

#endif /\* \_OS\_ARTI\_H\_ \*/

 /\* Stubs for intrinsics \*/ #define \_\_disable() ((void)(0)) #define \_\_enable() ((void)(0))

#include <stdint.h>

#if defined VENDOR\_A

\_\_disable();

 #include "Os.h" #include "Arti.h" #include "Os\_Arti.h"

/\* Prototypes for AR\_CP\_OS\_TASK \*/

/\* Prototypes for AR\_CP\_OS\_TASK \*/

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

 void TraceImpl\_AR\_CP\_OS\_TASK\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

instanceParameter, uint32\_t eventName, uint32\_t event\_value); void TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value);

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

84 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

instanceParameter, uint32\_t event\_value)

void TraceImpl\_AR\_CP\_OS\_TASK\_USER(uint32\_t instanceName, uint32\_t

**Listing B.2: Example for Os\_Arti.h**

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

instanceParameter, uint32\_t event\_value);

{

#endif

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(

TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(

(void)instanceParameter; // avoid warning "unused parameter"

(void)instanceParameter; // avoid warning "unused parameter"

 void TraceImpl\_AR\_CP\_OS\_TASK\_SPRVSR(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

85 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

(void)event\_value; // avoid warning "unused parameter"

(void)event\_value; // avoid warning "unused parameter"

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_SPRVSR(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_USER(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Start\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

void TraceImpl\_AR\_CP\_OS\_TASK\_OsTask\_Stop\_OS\_SHORT\_NAME\_NOSUSP(uint32\_t

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

instanceParameter, uint32\_t event\_value)

instanceParameter, event\_value);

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

#elif defined VENDOR\_B

\_\_disable();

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

TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_AR\_CP\_OS\_TASK\_USER(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(instanceName, instanceParameter,

 void TraceImpl\_AR\_CP\_OS\_TASK\_NOSUSP(uint32\_t instanceName, uint32\_t instanceParameter, uint32\_t eventName, uint32\_t event\_value)

**Listing B.3: Example for Arti.c**

#define TASK(\_taskname) void OS\_TASK ## \_ ## \_taskname(void)

**Listing B.4: Example for OS instrumentation header**

86 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

 (void)instanceName; // avoid warning "unused parameter" (void)instanceParameter; // avoid warning "unused parameter"

 (void)eventName; // avoid warning "unused parameter" (void)event\_value; // avoid warning "unused parameter"

eventName, event\_value);

eventName, event\_value);

// actual tracing code goes here

\_\_enable();

SuspendAllInterrupts();

ResumeAllInterrupts();

<span id="page-85-0"></span>**B.1.2 ARTI OS Instrumentation**

 void SuspendAllInterrupts(void); void ResumeAllInterrupts(void);

void SuspendAllInterrupts(void)

 #ifndef \_OS\_H\_ #define \_OS\_H\_

void StartOS(void);

 #include "user\_main.h" #include "Arti.h"

 } 

{

 } 

{

{

 } 

// ...

#endif

#else

#endif

void ResumeAllInterrupts(void)

const int myCoreId = 0;

OS\_TASK\_Task\_Cylinder0();

const int OS\_TASK\_Task\_Cylinder0\_ID = 2;

// for testing the ARTI interface, we call the task UserTask1 here

directly (rather than implementing an OS) ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OS\_SHORT\_NAME, myCoreId, OsTask\_Start, OS\_TASK\_Task\_Cylinder0\_ID);

 ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_TASK, OS\_SHORT\_NAME, myCoreId, OsTask\_Stop, OS\_TASK\_Task\_Cylinder0\_ID);

**Listing B.5: Example for OS instrumentation source**

**Listing B.6: Example for user code header**

87 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

{

 } 

{

}

{

 } 

{

 } 

{

#endif

// ...

void StartOS(void)

<span id="page-86-0"></span>**B.1.3 ARTI User Code**

#include "os.h"

#include <stdlib.h>

TASK(Task\_Cylinder0)

TASK(Task\_Cylinder1)

exit(EXIT\_SUCCESS);

#include "os.h"

// inject

// inject

int main(void)

StartOS();

return -1;

 #ifndef \_USER\_MAIN\_H\_ #define \_USER\_MAIN\_H\_

 extern TASK(Task\_Cylinder0); extern TASK(Task\_Cylinder1);

**Listing B.7: Example for user code source**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti /ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/ ArtiValues/ArtiHook/ArtiHookEventParameterTypeRef**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

ArtiValues/ArtiHook/ArtiHookInstanceParameterTypeRef**</DEFINITION**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

88 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

ArtiParameterTypeMap\_TaskCylinderId**</VALUE-REF>**

ArtiParameterTypeMap\_Core**</VALUE-REF>**

Examplary value of the ArtiOsInstance container using the hooks

/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

<span id="page-87-0"></span>**B.2 ARXML Representation of Instrumentation**

Examplary value of the ArtiHook container for OsTask\_Start

**<SHORT-NAME>**ArtiHook\_ArtiOs\_TaskStart**</SHORT-NAME>**

Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

<sup>22</sup> }

**Example B.1**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**REF>**

**-REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**Example B.2**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**AR\_CP\_OS\_TASK**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OsTask\_Start**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**OS\_SHORT\_NAME**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**Example B.4**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Ignition\_Control**</VALUE>**

**<VALUE>**IgnitionStart**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**Cylinder0**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**Example B.3**

Vendor1Os**</VALUE-REF>**

**<SHORT-NAME>**ArtiOsInstance\_Conf**</SHORT-NAME>**

Arti/ArtiOs/ArtiOsInstance**</DEFINITION-REF>**

ArtiHook\_ArtiOs\_TaskStart**</VALUE-REF>**

ArtiHook\_ArtiOs\_TaskStop**</VALUE-REF>**

Examplary value of the ArtiHook container for arbitrary use

Arti/ArtiValues/ArtiHook**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<SHORT-NAME>**ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/

/ArtiValues/ArtiHook/ArtiHookClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti /ArtiValues/ArtiHook/ArtiHookEventName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

/ArtiValues/ArtiHook/ArtiHookInstance**</DEFINITION-REF>**

89 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

Examplary value of an ArtiGenericComponentClass container with parameters holding

**<SHORT-NAME>**ArtiGenericComponentClass\_IgnitionControl**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiGeneric/ArtiGenericComponentClass**</DEFINITION-REF>**

/ArtiGeneric/ArtiGenericComponentClass/

ArtiGenericComponentClassName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentClass/

Arti/ArtiGeneric/ArtiGenericComponentClass/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentClass/ ArtiGenericComponentClassParameter**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentClass/

90 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

ArtiGenericComponentClassParameter/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterDescription**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterDescription**</DEFINITION-**

hooks

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**ADIFFERENT**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE UUID=**""**>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**<SHORT-NAME>**IgnitionStart**</SHORT-NAME>**

**<VALUE>**Ignition Start**</VALUE>**

**<VALUE>**IGNITION\_START**</VALUE>**

**<SHORT-NAME>**IgnitionStop**</SHORT-NAME>**

**<VALUE>**Ignition Stop**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentClassParameterName**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentClass/

Examplary value of an ArtiGenericComponentInstance container using the hooks

**<SHORT-NAME>**ArtiGenericComponentInstance\_IgnitionCyl0**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/ Arti/ArtiGeneric/ArtiGenericComponentInstance**</DEFINITION-REF>**

/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGeneric/ArtiGenericComponentInstance/

**<SHORT-NAME>**IgnitionCyl0Start**</SHORT-NAME>**

/IgnitionStart**</VALUE-REF>**

ArtiGenericComponentInstanceName**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Arti

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1ArtiGeneric/

ArtiGenericComponentInstanceClassRef**</DEFINITION-REF>**

ArtiGenericComponentClass\_IgnitionControl**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentInstance/

ArtiGenericComponentInstanceParameter/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

91 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

ArtiGenericComponentInstanceParameterClassParameterRef**</**

Vendor1ArtiGeneric/ArtiGenericComponentClass\_IgnitionControl

ArtiGenericComponentClassParameter/

**<VALUE>**IGNITION\_STOP**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**<VALUE>**Ignition Cylinder 0**</VALUE>**

**Example B.5**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStart**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiHook\_IgnitionControl\_Cyl0\_IgnitionStop**</VALUE-REF>**

ArtiGenericComponentInstanceParameterClassParameterRef**</**

Vendor1ArtiGeneric/ArtiGenericComponentClass\_IgnitionControl

ArtiGenericComponentInstanceParameterHookRef**</DEFINITION-REF**

ArtiGenericComponentInstanceParameterHookRef**</DEFINITION-REF**

Arti/ArtiGeneric/ArtiGenericComponentInstance/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/ EcucDefs/Arti/ArtiGeneric/ArtiGenericComponentInstance/ ArtiGenericComponentInstanceParameter**</DEFINITION-REF>**

Arti/ArtiGeneric/ArtiGenericComponentInstance/

Arti/ArtiGeneric/ArtiGenericComponentInstance/

92 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

ArtiGenericComponentInstanceParameter/

ArtiGenericComponentInstanceParameter/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/

ArtiGenericComponentInstanceParameter/

**>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**IgnitionCyl0Stop**</SHORT-NAME>**

/IgnitionStop**</VALUE-REF>**

This section describes the grammar of Expressions using the Extended Backus-Naur

unary\_expression = postfix\_expression | unary\_operator cast\_expression | 'sizeof' unary\_expression | 'sizeof' '(' type\_name ')' ;

type\_specifier = 'void' | 'char' | 'short' | 'int' | 'long' | 'float' | 'double' | 'signed' | 'unsigned' | type\_def\_name ;

integer\_constant represents an integer number, where the standard C convention

character\_constant follows the C definition for a character, including the support of

appl\_identifier represents any C identifier and represents application symbols.

floating\_constant follows the C definition for a floating point number. enumeration\_constant follows the C definition for an "enum" constant.

address-operator (&).

93 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

• Whitespace (blank, TAB) between terminals is ignored.

• All keywords and identifiers are case-sensitive.

is used for decimal, hexadecimal and octal notation.

all standard escape sequences, such as '\n', '\t' etc.

exception to this constraint is when using the unary

These symbols rely on symbolic information retrieved from the debug information of the application and must have 'external linkage' scope (e.g. global C variables). The symbol value is only valid after the application has executed its initialization phase (typically this is the system startup code before reaching the applications entry point, which is main() in C). The only

<span id="page-92-0"></span>**C Expression Syntax**

expression = logical\_OR\_expression { '?' expression ':' expression } ; logical\_OR\_expression = logical\_AND\_expression { '||' logical\_AND\_expression } ; logical\_AND\_expression = inclusive\_OR\_expression { '&&' inclusive\_OR\_expression } ; inclusive\_OR\_expression = exclusive\_OR\_expression { '|' exclusive\_OR\_expression } ;

multiplicative\_expression = cast\_expression { ( '\*' | '/' | '%' ) cast\_expression } ;

primary\_expression = appl\_identifier | constant | '(' expression ')' ;

type\_name = type\_specifier { type\_specifier } [ '\*' ] ;

equality\_expression = relational\_expression { ( '==' | '!=' ) relational\_expression } ; relational\_expression = shift\_expression { ( '<' | '>' | '<=' | '>=' ) shift\_expression } ; shift\_expression = additive\_expression { ( '<<' | '>>' ) additive\_expression } ; additive\_expression = multiplicative\_expression { ( '+' | '-' ) multiplicative\_expression } ;

postfix\_expression = primary\_expression { '[' expression ']' | ( '.' | '->' ) appl\_identifier } ;

constant = integer\_constant | character\_constant | floating\_constant | enumeration\_constant ;

exclusive\_OR\_expression = AND\_expression { '^' AND\_expression } ; AND\_expression = equality\_expression { '&' equality\_expression } ;

cast\_expression = { '(' type\_name ')' } unary\_expression ;

unary\_operator = '&' | '\*' | '+' | '-' | '~' | '!' ;

type\_def\_name = appl\_identifier;

Form.

Where:

Further rules:

<span id="page-93-0"></span>**D Change history of AUTOSAR traceable items**

**AUTOSAR Release R22-11**

<span id="page-93-2"></span>**D.1.1 Added Specification Items in R22-11**

[\[SWS\\_Arti\\_00011\]](#page-35-2) Generate RTE VFB Trace Client [\[SWS\\_Arti\\_00012\]](#page-35-3) Define AR\_CP\_RTE\_RUNNABLE

[\[SWS\\_Arti\\_00014\]](#page-36-0) Macro AR\_CP\_RTE\_RUNNABLE

[\[SWS\\_Arti\\_00017\]](#page-24-5) ARTI Tracing Macro Parameters

[\[SWS\\_Arti\\_00016\]](#page-40-0) Macro AR\_CP\_VOID

[\[SWS\\_Arti\\_00020\]](#page-36-2) Define AR\_CP\_RTE\_API [\[SWS\\_Arti\\_00021\]](#page-39-0) Macro AR\_CP\_RTE\_API [\[SWS\\_Arti\\_00022\]](#page-41-1) Define AR\_CP\_BSW\_API [\[SWS\\_Arti\\_00023\]](#page-41-2) Macro AR\_CP\_BSW\_API

<span id="page-93-3"></span>**D.1.2 Changed Specification Items in R22-11**

<span id="page-93-4"></span>**D.1.3 Deleted Specification Items in R22-11**

**Number Heading**

[\[SWS\\_Arti\\_00009\]](#page-23-4) [\[SWS\\_Arti\\_00010\]](#page-24-7) [\[SWS\\_Arti\\_91002\]](#page-21-6) [\[SWS\\_Arti\\_91004\]](#page-23-3) [\[SWS\\_Arti\\_91005\]](#page-23-5)

none

[\[SWS\\_Arti\\_00013\]](#page-36-1) Define AR\_CP\_SCHM\_SCHEDULABLE

[\[SWS\\_Arti\\_00015\]](#page-37-0) Macro AR\_CP\_SCHM\_SCHEDULABLE

[\[SWS\\_Arti\\_00018\]](#page-24-6) ARTI Tracing Macro Format (single event) [\[SWS\\_Arti\\_00019\]](#page-27-1) ARTI Tracing Macro Format (multiple events)

**Number Heading**

<span id="page-93-1"></span>**D.1 Traceable item history of this document according to**

**Table D.1: Added Specification Items in R22-11**

**Table D.2: Changed Specification Items in R22-11**

94 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

<span id="page-94-0"></span>**D.2 Traceable item history of this document according to**

**Table D.3: Added Specification Items in R23-11**

**Table D.4: Changed Specification Items in R23-11**

95 of 95 Document ID 923: AUTOSAR\_CP\_SWS\_ARTI

Definition of datatype ARTI\_STOPWATCH\_FLAT, ARTI\_STOPWATCH\_

**AUTOSAR Release R23-11**

<span id="page-94-1"></span>**D.2.1 Added Specification Items in R23-11**

NESTED

<span id="page-94-2"></span>**D.2.2 Changed Specification Items in R23-11**

[\[SWS\\_Arti\\_00002\]](#page-29-0) Macro USER\_STOPWATCH

<span id="page-94-3"></span>**D.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_Arti\\_91006\]](#page-22-6) Definition of imported datatypes of module Arti

**Number Heading**

**Number Heading**

[\[SWS\\_Arti\\_91000\]](#page-22-5)

none