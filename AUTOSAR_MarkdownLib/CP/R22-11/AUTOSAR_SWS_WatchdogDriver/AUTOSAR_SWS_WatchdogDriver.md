• Changed ID from [SWS\_Wdg\_

• Editorial - reshaped "Error classification" chapter

from interrupt routine

Final to published

• Reworked items requiring that

• Changed Document Status from

• minor corrections / clarifications /

• minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

• Added ECUC\_Wdg\_00353: WdgEcucPartitionRef

triggering of the WDG shall be done

00175] to [SWS\_Wdg\_NA\_00175]

• Removed "E\_NOT\_OK" return code when development error is reported

**Document Title** Specification of Watchdog Driver

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

**Document Identification No** 39

• Removed chapter 10.2.1 "Variants" including req SWS\_Wdg\_00157, SWS\_Wdg\_00158 SWS\_Wdg\_

• Removed Chapter "7.8 Debugging" • In table ECUC\_Wdg\_00073 added row for "Supported Config Variants" • minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

• Debugging support marked as

• minor corrections / clarifications /

• Adapt specification of extended

• WDG\_E\_INIT\_FAILED added (error code is referenced by SWS\_

• Shift Dem\_ReportErrorStatus from mandatory to optional interfaces

• Removed chapter(s) on change

• Add chapter for production errors • Rename MemMap.h to Wdg\_

• Added Subchapter 3.x due to SWS

• Reworded SWS\_Wdg\_00018, SWS\_ Wdg\_00019, SWS\_Wdg\_00052 for

• DET-Error for Wdg\_GetVersionInfo

• Reworked according to the new

production errors.

• Minor editorial changes

BSWGeneral)

• Editorial changes

documentation

MemMap.h

• Remove GPT usage

SWS\_BSWGeneral

debugging purpose

added

2 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

General Rollout

00159

obsolete

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

• Requirement WDG141/WDG143

• Further maintenance for R4.0: see

ReportErrorStatus added as optional

WDG019, SWS\_Wdg\_00031, SWS\_

• Modifications for windowed

watchdog concept

• Section 8.6.2 Dem\_

interfaces.

Wdg\_00034.

chapter 9.

extended

the same.

3 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

include structure.

passing NULL pointer.

• For SWS\_Wdg\_00078 the

the external watchdog • Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

• Legal disclaimer revised

• Section 5.1.2 the file include structure has been changed.

• Rephrased the requirements

• Modified sequence diagrams in

• Small layout adaptations made

• In chapter 5.1.2 the file include structure has been changed to comply with the SPAL general

• In chapter WdgDefaultMode has been added as PC variant and

• For WDG037 the requirement was changed to allow configuration of activation code if the H/W allows for

requirement was changed to add reference to SPI/DIO for accessing

WDG003 has been changed to allow

• Document meta information

removed

Chapter 11

Administration • Legal disclaimer revised

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Administration

Administration

Administration

Administration

• Document structure adapted to

common Release 2.0 SWS Template

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration • Initial Release

4 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-20-0) 21

[8 API specification](#page-26-0) 27

6 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

[8.1 Imported types](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2 Type definitions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.1 Wdg\\_ConfigType](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3 Function definitions](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.1 Wdg\\_Init](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.2 Wdg\\_SetMode](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.3 Wdg\\_SetTriggerCondition](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [8.3.4 Wdg\\_GetVersionInfo](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [8.4 Callback notifications](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5 Scheduled functions](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[7.1 General design rules](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2 External watchdog driver](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3 Internal watchdog driver](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4 Triggering concept to support windowed watchdogs](#page-21-1) . . . . . . . . . . . 22 [7.5 Error Classification](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.1 Development Errors](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.2 Runtime Errors](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5.3 Transient Faults](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5.4 Production Errors](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5.5 Extended Production Errors](#page-24-3) . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header file structure](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.3 Version check](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 System clock](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 Onboard communication handlers](#page-12-2) . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.6 Expected interfaces](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6.1 Mandatory interfaces](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . 32 [8.6.2 Optional interfaces](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.3 Configurable interfaces](#page-32-1) . . . . . . . . . . . . . . . . . . . . . 33

[9 Sequence diagrams](#page-33-0) 34

[10 Configuration specification](#page-35-0) 36

[A Not applicable requirements](#page-43-0) 44

7 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

[9.1 Watchdog initialization, setting trigger condition and mode.](#page-33-1) . . . . . . . 34 [9.2 Data exchange between watchdog driver and hardware](#page-33-2) . . . . . . . . 34

[10.1 How to read this chapter](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2 Containers and configuration parameters](#page-35-2) . . . . . . . . . . . . . . . . . 36 [10.2.1 Wdg](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2.2 WdgSettingsFast](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.3 Published Information](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.3.1 WdgPublishedInformation](#page-42-1) . . . . . . . . . . . . . . . . . . . . 43

<span id="page-7-0"></span>**1 Introduction and functional overview**

Basic Software module watchdog driver (Wdg).

ting the trigger condition (timeout).

cess the microcontroller hardware.

This document specifies the functionality, API and the configuration of the AUTOSAR

This module provides services for initialization, changing the operation mode and set-

The functional requirements and the functional scope are the same for both internal

An internal watchdog driver belongs to the Microcontroller Abstraction Layer (MCAL), whereas an external watchdog driver belongs to the Onboard Device Abstraction Layer. Therefore, an external watchdog driver needs other drivers (in MCAL) in order to ac-

8 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

and external watchdog drivers. Hence the API is semantically identical.

This might be necessary in order to shut down the complete ECU and not get cyclic resets from a still running external

This mode might not be allowed for safety critical systems. In this case, the Wdg module has to be configured to prevent

This mode can e.g. be used during normal operations of the ECU. E.g. the watchdog hardware is configured for window mode (triggering the watchdog has to occur within certain minimum / maximum boundaries within the timeout period)

This mode can e.g. be used during system startup / initialization phase. E.g. the watchdog hardware is configured for toggle mode (no constraints on the point in time at which the triggering is done) and a timeout period of

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym: Description: DIP Digital Input/Output DET Default Error Tracer

Definitions needed for understanding of the concepts

Definition: Description:

Driver module that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

SPI Serial Peripheral Interface WDG Watchdog (module specific prefix)

The glossary below includes acronyms and abbreviations relevant to the Watchdog

DEM Diagnostic Event Manager - module to handle diagnostic

Off-Mode The watchdog hardware is disabled / shut down.

Slow-Mode Triggering the watchdog hardware can be done with a long

Fast-Mode Triggering the watchdog hardware has to be done with a

9 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

relevant events.

watchdog.

switching to this mode.

timeout period.

20 milliseconds.

short timeout period.

and a timeout period of 5 milliseconds.

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-9-5"></span>[3] Layered Software Architecture

AUTOSAR\_SWS\_BSWGeneral

<span id="page-9-6"></span>[4] Requirements on Watchdog Driver AUTOSAR\_SRS\_WatchdogDriver

AUTOSAR\_SRS\_BSWGeneral

General], which is also valid for Watchdog Driver.

quired specification for Watchdog Driver.

<span id="page-9-8"></span>[6] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral

<span id="page-9-2"></span>**3.2 Related specification**

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-9-7"></span>[5] General Requirements on Basic Software Modules

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

11 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

<span id="page-10-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-11-0"></span>**5 Dependencies to other modules**

Abstraction Layer (see [\[3\]](#page-9-5)).

<span id="page-11-1"></span>**5.1 File structure**

Wdg\_00169):

<span id="page-11-2"></span>**5.1.1 Code file structure**

<span id="page-11-3"></span>**5.1.2 Header file structure**

*[00347\)](#page-15-1)*

Note:

ware directly and is located in the Microcontroller Abstraction layer.

source code that is independent of the microcontroller platform.c*()*

• Wdg\_Lcfg.c - for link time configurable parameters

• Wdg\_PBcfg.c - for post build time configurable parameters

structure shall include Wdg\_Irq.c for holding the interrupt frames.

*[\(SRS\\_BSW\\_00346,](#page-15-0) [SRS\\_BSW\\_00314,](#page-14-0) [SRS\\_SPAL\\_12263\)](#page-18-0)*

A Wdg module for an internal (on-chip) watchdog accesses the microcontroller hard-

A Wdg module for an external watchdog uses other modules (e.g. SPI) to access the external watchdog device. Such a Wdg module is located in the Onboard Device

**[SWS\_Wdg\_00055]** dThe Wdg module for an external watchdog driver shall have

<span id="page-11-4"></span>**[SWS\_Wdg\_00079]** dThe code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include the following files (as far as required; for name expansion see SWS\_

In case an internal watchdog servicing is implemented as interrupt routine, code-file

These files shall contain all link time and post-build time configurable parameters.c

<span id="page-11-5"></span>**[SWS\_Wdg\_00169]** dIf more than one watchdog driver instance exists on an ECU (namely an external and an internal one) the implementer shall provide unique code file names by expanding the names according to SRS\_BSW\_00347.c*[\(SRS\\_BSW\\_00347\)](#page-15-1)*

<span id="page-11-6"></span>**[SWS\_Wdg\_00170]** dIf more than one watchdog driver instance exists on an ECU (namely an external and an internal one) the implementer shall provide unique header file names by expanding the names according to SRS\_BSW\_00347.c*[\(SRS\\_BSW\\_-](#page-15-1)*

12 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

Note: These names are required by SRS\_BSW\_00314 and SRS\_BSW\_00346

In case of multiple watchdog driver instances, the Event Id symbols for production errors defined in this specification (see SWS\_Wdg\_00010 and ECUC\_Wdg\_00148) might be expanded in the configuration of the DEM in order to make them unique.

If the hardware of the internal watchdog depends on the system clock, changes to the system clock (e.g. PLL on PLL off) may also affect the clock settings of the watchdog

A Wdg module for an external watchdog device depends on the API and capabilities of

13 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

the used onboard communication handlers or drivers (e.g. SPI handler).

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

<span id="page-12-0"></span>**5.1.3 Version check**

<span id="page-12-1"></span>**5.2 System clock**

<span id="page-12-2"></span>**5.3 Onboard communication handlers**

hardware.

[\[SWS\\_Wdg\\_00086\]](#page-20-3)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00001\]](#page-27-2)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00086\]](#page-20-3)

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-2"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall

include files

dependent.

<span id="page-13-9"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in

<span id="page-13-11"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

<span id="page-13-12"></span>**[SRS\_BSW\_00010]** The memory consumption of all

platforms.

<span id="page-13-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-13-6"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-13-7"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-13-1"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

checks

<span id="page-13-5"></span>**[SRS\_BSW\_00168]** SW components shall be tested

<span id="page-13-4"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-13-8"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-13-10"></span>**[SRS\_BSW\_00006]** The source code of software

The following tables reference the requirements specified in [\[4\]](#page-9-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

perform a pre-processor check of the versions of all imported

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

hardware in a separate initialization function

shall provide a hardware

Modules shall provide configuration rules and

by a function defined in a common API in the Basis-SW

constraints to enable plausibility

shall provide information about their dependency from faults, signal qualities, driver demands

14 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

abstraction layer

common standard.

modules above the µC

**Requirement Description Satisfied by**

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00079\]](#page-11-4)

[\[SWS\\_Wdg\\_00092\]](#page-29-2)

[\[SWS\\_Wdg\\_00183\]](#page-25-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00183\]](#page-25-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00025\]](#page-27-3) [\[SWS\\_Wdg\\_00026\]](#page-29-0) [\[SWS\\_Wdg\\_00090\]](#page-28-1) [\[SWS\\_Wdg\\_00091\]](#page-29-1)

[\[SWS\\_Wdg\\_00181\]](#page-24-5) [\[SWS\\_Wdg\\_00182\]](#page-25-0)

[\[SWS\\_Wdg\\_00010\]](#page-23-2) [\[SWS\\_Wdg\\_00180\]](#page-24-4) [\[SWS\\_Wdg\\_00181\]](#page-24-5) [\[SWS\\_Wdg\\_00182\]](#page-25-0)

**Requirement Description Satisfied by**

Modules shall only export information needed by other

Modules shall use only

native C data types

platform independent

AUTOSAR data types instead of

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

parameters for validity

Modules shall avoid the duplication of code

instead of functions where source code is used and runtime

strictly separate error and status

Modules shall check passed API

<span id="page-14-1"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Wdg\\_00010\]](#page-23-2) [\[SWS\\_Wdg\\_00180\]](#page-24-4)

15 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

<span id="page-14-7"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

built inside the Basic Software Modules shall be compatible with the strategy used in the

<span id="page-14-13"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-14-5"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

modules

<span id="page-14-8"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-14-9"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software

<span id="page-14-4"></span>**[SRS\_BSW\_00307]** Global variables naming

<span id="page-14-10"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software

convention

the C file

keyword

<span id="page-14-0"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

routine

<span id="page-14-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-6"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

<span id="page-14-12"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

is critical

<span id="page-14-2"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

<span id="page-14-14"></span>**[SRS\_BSW\_00321]** The version numbers of

<span id="page-14-11"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

[\[SWS\\_Wdg\\_00017\]](#page-29-3) [\[SWS\\_Wdg\\_00018\]](#page-29-4)

[\[SWS\\_Wdg\\_00010\]](#page-23-2) [\[SWS\\_Wdg\\_00035\]](#page-22-0)

[\[SWS\\_Wdg\\_00169\]](#page-11-5) [\[SWS\\_Wdg\\_00170\]](#page-11-6)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00019\]](#page-28-2)

[\[SWS\\_Wdg\\_00031\]](#page-20-4)

[\[SWS\\_Wdg\\_00052\]](#page-23-3)

[\[SWS\\_Wdg\\_00155\]](#page-30-1)

[\[SWS\\_Wdg\\_00079\]](#page-11-4)

[\[SWS\\_Wdg\\_00172\]](#page-26-4)

[\[SWS\\_Wdg\\_00010\]](#page-23-2)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00106\]](#page-27-4)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

**Requirement Description Satisfied by**

shall be specified if it is called from interrupt context or not

provide an XML file that contains

contains all needed informations

and configuration of Basic SW modules shall be preferably in

Modules shall provide at least a

instances of BSW drivers shall

and constants shall be placed and organized in a standard type

<span id="page-15-14"></span>**[SRS\_BSW\_00333]** For each callback function it

<span id="page-15-6"></span>**[SRS\_BSW\_00335]** Status values naming

<span id="page-15-16"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

the meta data

convention

<span id="page-15-2"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-15-3"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-15-15"></span>**[SRS\_BSW\_00341]** Module documentation shall

<span id="page-15-8"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-15-0"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-15-1"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

header file

<span id="page-15-10"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types

<span id="page-15-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

header

void

<span id="page-15-13"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software

<span id="page-15-12"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

void if possible

<span id="page-15-5"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-15-11"></span>**[SRS\_BSW\_00353]** All integer type definitions of

<span id="page-15-9"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-15-7"></span>**[SRS\_BSW\_00343]** The unit of time for specification

physical time unit

link-time configuration

basic set of module files

Modules shall allow the enabling/disabling of detection and reporting of development

target and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be

Modules callback functions shall avoid return types other than

Modules callback functions are allowed to have parameters

16 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00183\]](#page-25-1)

[\[SWS\\_Wdg\\_00001\]](#page-27-2)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00106\]](#page-27-4) [\[SWS\\_Wdg\\_00171\]](#page-26-5)

[\[SWS\\_Wdg\\_00019\]](#page-28-2)

[\[SWS\\_Wdg\\_00181\]](#page-24-5) [\[SWS\\_Wdg\\_00182\]](#page-25-0)

**Requirement Description Satisfied by**

Module shall be named according the defined

report wake-up reasons

return a module specific types

specifications shall specify which other configuration files from other modules they use at

from multiple sets of parameters after code has been loaded and

instances of configuration parameters shall be available

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

instances of BSW modules shall

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

17 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

<span id="page-16-0"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Wdg\\_00010\]](#page-23-2) [\[SWS\\_Wdg\\_00180\]](#page-24-4)

least in the description

each AUTOSAR Basic Software

<span id="page-16-12"></span>**[SRS\_BSW\_00373]** The main processing function of

convention

boolean type

<span id="page-16-7"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-16-14"></span>**[SRS\_BSW\_00377]** A Basic Software Module can

<span id="page-16-15"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-16-6"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-16-2"></span>**[SRS\_BSW\_00400]** Parameter shall be selected

started

<span id="page-16-16"></span>**[SRS\_BSW\_00401]** Documentation of multiple

<span id="page-16-4"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-16-5"></span>**[SRS\_BSW\_00405]** BSW Modules shall support

<span id="page-16-3"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-16-13"></span>**[SRS\_BSW\_00410]** Compiler switches shall have

<span id="page-16-11"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

<span id="page-16-10"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-16-1"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

<span id="page-16-8"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-16-9"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

module is called

defined values

single parameter

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00040\]](#page-20-5)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

**Requirement Description Satisfied by**

configuration parameter is implemented as const it should be placed into a separate c-file

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared between BSW modules

main processing function(s) has to be executed in a specific

<span id="page-17-1"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Wdg\\_00040\]](#page-20-5)

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

the possibility to define RAM segments which are not to be initialized during startup

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

<span id="page-17-2"></span>**[SRS\_BSW\_00419]** If a pre-compile time

<span id="page-17-10"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

Dem

<span id="page-17-4"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

Template

enter a wait state

<span id="page-17-5"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-17-6"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

<span id="page-17-7"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its

<span id="page-17-8"></span>**[SRS\_BSW\_00432]** Modules should have separate

data path

BSW Scheduler

macro and function

structure of BSW Modules Implementing Autosar Service

Autosar Application Software shall return a Std\_ReturnType

18 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

<span id="page-17-9"></span>**[SRS\_BSW\_00433]** Main processing functions are

<span id="page-17-3"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide

<span id="page-17-14"></span>**[SRS\_BSW\_00440]** The callback function invocation

API

<span id="page-17-11"></span>**[SRS\_BSW\_00441]** Naming convention for type,

<span id="page-17-12"></span>**[SRS\_BSW\_00447]** Standardizing Include file

<span id="page-17-13"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by

order or sequence

<span id="page-17-0"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

[\[SWS\\_Wdg\\_00180\]](#page-24-4) [\[SWS\\_Wdg\\_00181\]](#page-24-5) [\[SWS\\_Wdg\\_00182\]](#page-25-0) [\[SWS\\_Wdg\\_00183\]](#page-25-1)

[\[SWS\\_Wdg\\_00100\]](#page-27-5) [\[SWS\\_Wdg\\_00101\]](#page-27-6)

[\[SWS\\_Wdg\\_00016\]](#page-29-5) [\[SWS\\_Wdg\\_00017\]](#page-29-3)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00100\]](#page-27-5) [\[SWS\\_Wdg\\_00101\]](#page-27-6)

[\[SWS\\_Wdg\\_00025\]](#page-27-3) [\[SWS\\_Wdg\\_00026\]](#page-29-0)

[\[SWS\\_Wdg\\_00076\]](#page-20-6)

[\[SWS\\_Wdg\\_00031\]](#page-20-4)

[\[SWS\\_Wdg\\_00079\]](#page-11-4)

**Requirement Description Satisfied by**

immediately

handlers

mechanism

initialization

operations

sequence

resources

manager

resources

de-initialization

production errors

implement notification mechanisms of drivers and

All driver modules shall implement an interface for

All driver modules shall only support raw value mode

All driver modules shall raise an error if the change of the operation mode leads to degradation of running

All driver modules shall set their wake-up conditions depending on the selected operation mode

The modules of the MCAL shall be initialized in a defined

All drivers of the SPAL that wake up from a wake-up interrupt shall report the wake-up reason

streaming capabilities shall use

All drivers shall provide a non blocking implementation

The drivers shall be coded in a way that is most efficient in terms of memory and runtime

The driver's API shall be accessed by its handler or

All driver modules shall implement an interface for

modules shall allow the

All driver modules shall only initialize the configured

The implementation of all driver

configuration of specific module parameter types at link time

19 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

All drivers with random

application buffers

un-initialized module shall return

All drivers and handlers of the AUTOSAR Basic Software shall

All driver modules shall allow the static configuration of notification

<span id="page-18-7"></span>**[SRS\_BSW\_00450]** A Main function of a

<span id="page-18-11"></span>**[SRS\_SPAL\_-**

<span id="page-18-8"></span>**[SRS\_SPAL\_-**

<span id="page-18-4"></span>**[SRS\_SPAL\_-**

<span id="page-18-12"></span>**[SRS\_SPAL\_-**

<span id="page-18-6"></span>**[SRS\_SPAL\_-**

<span id="page-18-14"></span>**[SRS\_SPAL\_-**

<span id="page-18-9"></span>**[SRS\_SPAL\_-**

<span id="page-18-10"></span>**[SRS\_SPAL\_-**

<span id="page-18-13"></span>**[SRS\_SPAL\_-**

<span id="page-18-15"></span>**[SRS\_SPAL\_-**

<span id="page-18-16"></span>**[SRS\_SPAL\_-**

<span id="page-18-2"></span>**[SRS\_SPAL\_-**

<span id="page-18-5"></span>**[SRS\_SPAL\_-**

<span id="page-18-1"></span>**[SRS\_SPAL\_-**

<span id="page-18-0"></span>**[SRS\_SPAL\_-**

**00157]**

**12056]**

**12057]**

**12063]**

**12064]**

**12067]**

**12068]**

**12069]**

**12075]**

**12077]**

**12078]**

**12092]**

**12125]**

**12163]**

**12263]**

<span id="page-18-3"></span>**[SRS\_BSW\_00466]** Classification of extended

[\[SWS\\_Wdg\\_00017\]](#page-29-3) [\[SWS\\_Wdg\\_00090\]](#page-28-1) [\[SWS\\_Wdg\\_00091\]](#page-29-1) [\[SWS\\_Wdg\\_00092\]](#page-29-2)

[\[SWS\\_Wdg\\_00100\]](#page-27-5) [\[SWS\\_Wdg\\_00101\]](#page-27-6)

[\[SWS\\_Wdg\\_00051\]](#page-29-6) [\[SWS\\_Wdg\\_00160\]](#page-28-3)

[\[SWS\\_Wdg\\_00093\]](#page-22-1) [\[SWS\\_Wdg\\_00094\]](#page-22-2) [\[SWS\\_Wdg\\_00095\]](#page-22-3) [\[SWS\\_Wdg\\_00134\]](#page-22-4) [\[SWS\\_Wdg\\_00135\]](#page-22-5) [\[SWS\\_Wdg\\_00144\]](#page-22-6)

[\[SWS\\_Wdg\\_00001\]](#page-27-2) [\[SWS\\_Wdg\\_00100\]](#page-27-5)

[\[SWS\\_Wdg\\_00025\]](#page-27-3) [\[SWS\\_Wdg\\_00026\]](#page-29-0)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_00160\]](#page-28-3)

[\[SWS\\_Wdg\\_00101\]](#page-27-6)

[\[SWS\\_Wdg\\_00077\]](#page-21-2)

[\[SWS\\_Wdg\\_00078\]](#page-21-3)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

[\[SWS\\_Wdg\\_NA\\_00175\]](#page-43-1)

**Requirement Description Satisfied by**

Wakeup sources shall be initialized by MCAL drivers and/

Specific rules regarding initialization of controller

or the MCU driver

implementations

shall be published

watchdog modes

the watchdog mode

watchdog modes

watchdog driver

watchdog driver

microcontroller

parameters

shall not be possible

forwarded

<span id="page-19-7"></span>**[SRS\_Wdg\_12015]** The watchdog driver shall allow

<span id="page-19-8"></span>**[SRS\_Wdg\_12018]** The watchdog driver shall

<span id="page-19-2"></span>**[SRS\_Wdg\_12019]** The watchdog driver shall

<span id="page-19-3"></span>**[SRS\_Wdg\_12105]** The watchdog driver shall

routine.

<span id="page-19-5"></span>**[SRS\_Wdg\_12106]** The disabling of the watchdog

<span id="page-19-0"></span>**[SRS\_Wdg\_12165]** For an external watchdog driver

<span id="page-19-1"></span>**[SRS\_Wdg\_12166]** A driver for an external SPI

<span id="page-19-13"></span>**[SRS\_Wdg\_12167]** The external watchdog driver

<span id="page-19-14"></span>**[SRS\_Wdg\_12168]** The source code of the external

shall be combined and

the static configuration of

provide a service for selecting

provide an initialization service that allows the selection of one of the statically configured

the same requirements shall apply like for an internal

watchdog shall allow the static configuration of the required SPI

shall have a semantically identical API as an internal

watchdog driver shall be

independent from the underlying

20 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

provide a watchdog trigger

constant

Configuration data shall be kept

All driver modules shall have a specific behavior after a development error detection

registers shall apply to all driver

The register initialization settings

The register initialization settings

<span id="page-19-12"></span>**[SRS\_SPAL\_-**

<span id="page-19-9"></span>**[SRS\_SPAL\_-**

<span id="page-19-6"></span>**[SRS\_SPAL\_-**

<span id="page-19-4"></span>**[SRS\_SPAL\_-**

<span id="page-19-10"></span>**[SRS\_SPAL\_-**

<span id="page-19-11"></span>**[SRS\_SPAL\_-**

**12265]**

**12267]**

**12448]**

**12461]**

**12462]**

**12463]**

<span id="page-20-0"></span>**7 Functional specification**

<span id="page-20-3"></span>**[SWS\_Wdg\_00086]** dThe Wdg module shall statically check the configuration parameters (at the latest during compile time) for correctness.c*[\(SRS\\_BSW\\_00167,](#page-13-1) [SRS\\_-](#page-13-2)*

<span id="page-20-4"></span>**[SWS\_Wdg\_00031]** dThe Wdg module shall not implement an interface for deinitialization/shutdown. If the watchdog supports a de-initialization/shutdown and the environment allows the usage of this feature, the de-initialization/shutdown shall be achieved by calling the Wdg\_SetMode routine with OFF mode parameter.c*[\(SRS\\_-](#page-15-2)*

Rationale: Some watchdogs do not support the de-initialization/shutdown functionality and in some environments this feature must not be used (e.g. in safety critical sys-

<span id="page-20-5"></span>**[SWS\_Wdg\_00040]** dIf interrupts have to be disabled in order to ensure data consistency or correct functionality of this module (e.g. while switching the watchdog mode or during the watchdog trigger routine), this shall be done by using the corresponding BSW Scheduler functionality if possible (this means definition of an exclusive area). The internal watchdog driver (because it belongs to MCAL) may also directly disable

**[SWS\_Wdg\_00168]** dDepending on a static configuration (see ECUC\_Wdg\_00147),

Motivation: For certain use cases, e.g. for flash programming in bootloader mode, the

Hint: This is more a requirement for the build environment than for the watchdog module itself. However, since it might also influence the implementation of the code, it is

<span id="page-20-6"></span>**[SWS\_Wdg\_00076]** dTo access the external watchdog hardware, the corresponding Wdg module instance shall use the functionality and API of the corresponding handler

The routine servicing an external watchdog may be implemented by usage of an own internal hardware timer to be independent from other peripherals or by using a GPT

21 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

interrupts - see SRS\_BSW\_00429.c*[\(SRS\\_BSW\\_00426,](#page-17-0) [SRS\\_BSW\\_00429\)](#page-17-1)*

the code of the Wdg module is executed either from ROM or from RAM.c*()*

watchdog module has to be part of an executable which runs in RAM.

stated here and a corresponding configuration parameter is given.

or driver, e.g. the SPI handler or DIO driver.c*[\(SRS\\_SPAL\\_12092\)](#page-18-2)*

<span id="page-20-1"></span>**7.1 General design rules**

*[BSW\\_00336,](#page-15-2) [SRS\\_SPAL\\_12163\)](#page-18-1)*

<span id="page-20-2"></span>**7.2 External watchdog driver**

*[BSW\\_00004\)](#page-13-2)*

tems).

Note:

driver callback.

Hint: An external watchdog driver is part of the Onboard Device Abstraction Layer (see

<span id="page-21-2"></span>**[SWS\_Wdg\_00077]** dA Wdg module for an external watchdog shall satisfy the same functional requirements and offer the same functional scope as a Wdg module for an internal watchdog. Hence their respective APIs are semantically identical.c*[\(SRS\\_-](#page-19-0)*

<span id="page-21-3"></span>**[SWS\_Wdg\_00078]** dThe Wdg module shall add all parameters required for accessing the external watchdog hardware, e.g. the used SPI channel or DIO port, to the module's published parameters and to the module's configuration parameters.c*[\(SRS\\_-](#page-19-1)*

**[SWS\_Wdg\_00161]** dTo access the internal watchdog hardware, the corresponding Wdg module instance shall access the hardware for watchdog servicing directly.c*()*

Hint: An internal watchdog driver is part of the Microcontroller Abstraction Layer (see

The routine servicing an internal watchdog may be implemented by usage of an internal hardware timer to be independent from other peripherals or by using a GPT driver

If the watchdog servicing routine is implemented as an interrupt routine (i.e. as a cat1 or cat2 interrupt routine and not via the GPT), it shall be described in the Basic Software Module Description and the implementation shall follow the requirements for interrupt handling as given by [\[5\]](#page-9-7) and [\[6\]](#page-9-8) (SRS\_BSW\_00427, SRS\_BSW\_00325, SRS\_

In former versions of this specification, the watchdog servicing routine was called from an upper layer of the software which made it difficult to guarantee timing constraints namely for windowed watchdog conditions. This concept has been changed leading to

The basic idea of this concept is to decouple the timing for servicing the watchdog

22 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

BSW\_00439, SRS\_BSW\_00314, SRS\_BSW\_00429, SRS\_SPAL\_12129).

<span id="page-21-1"></span>**7.4 Triggering concept to support windowed watchdogs**

This architectural discrepancy will be resolved in an upcoming release.

[\[3\]](#page-9-5)), which excludes direct hardware access.

<span id="page-21-0"></span>**7.3 Internal watchdog driver**

[\[3\]](#page-9-5)), which allows direct hardware access.

the requirements explained in this chapter.

hardware from the logical control.

*[Wdg\\_12165\)](#page-19-0)*

*[Wdg\\_12166\)](#page-19-1)*

Note:

callback."

The time base for triggering the watchdog may be provided by means of hardware. This ensures minimum timing jitter. Servicing of the watchdog hardware directly from

These two conditions - minimum jitter and latencies - ensure that the time window of a

The Wdg Driver expects, that the logical control of the watchdog (whether the watchdog shall be triggered or not) shall be the responsibility of the environment, e.g. the Wdg Manager, so that the basic concepts of the Wdg Manager (alive supervision) shall

<span id="page-22-6"></span>**[SWS\_Wdg\_00144]** dThe Wdg Manager (or other entities) shall control the watchdog driver via a so called trigger condition: as long as the trigger condition is valid the Wdg Driver services the watchdog hardware, if the trigger condition becomes invalid the

The semantics of the trigger condition can be interpreted as a "permission to service the watchdog for the next n milliseconds". Within this time frame the trigger condition

Handover of the watchdog control logic is simply done by shared usage of the trigger

<span id="page-22-4"></span>**[SWS\_Wdg\_00134]** dIf the trigger counter is greater than zero, the watchdog servicing routine shall decrement the trigger counter and trigger the hardware watchdog.c*[\(SRS\\_-](#page-19-2)*

<span id="page-22-5"></span>**[SWS\_Wdg\_00135]** dIf the trigger counter has reached zero, the watchdog servicing routine shall do nothing (i.e. the watchdog is not triggered and will therefore expire).c

<span id="page-22-1"></span>**[SWS\_Wdg\_00093]** dIf the watchdog hardware requires an activation code which can be configured or changed, the Wdg Driver shall handle the activation code internally. In this case, the Wdg Driver shall pass the correct activation code to the watchdog hardware and the watchdog hardware in turn shall update the Wdg module's internal

<span id="page-22-2"></span>**[SWS\_Wdg\_00094]** dIf the watchdog hardware requires an activation code which can be configured or changed, the trigger cycle of the Wdg Driver shall be defined with a value so that updating the activation code by the watchdog hardware can be guaran-

<span id="page-22-3"></span>**[SWS\_Wdg\_00095]** dIf the watchdog hardware requires an activation code which can be configured or changed and the initial activation code can be configured, the activation code shall be provided in the Wdg Driver's configuration set. If the activation code is fixed for a particular hardware the above requirement can be ignored.c*[\(SRS\\_Wdg\\_-](#page-19-2)*

<span id="page-22-0"></span>**[SWS\_Wdg\_00035]** dWhen development error detection is enabled for the Wdg Driver module: the watchdog servicing routine shall check whether the Wdg module's state is

23 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

variable where the next expected access code is stored.c*[\(SRS\\_Wdg\\_12019\)](#page-19-2)*

has to be updated by the controlling entity else the watchdog will expire.

condition (e.g. during startup / shutdown).c*[\(SRS\\_Wdg\\_12019\)](#page-19-2)*

a timer ISR ensures minimum latencies."

Wdg Driver stops triggering and the watchdog expires.

windowed watchdog can be met.

remain unchanged.

*[Wdg\\_12019\)](#page-19-2)*

*[12019\)](#page-19-2)*

*[\(SRS\\_Wdg\\_12019\)](#page-19-2)*

teed (see Figure 2).c*[\(SRS\\_Wdg\\_12019\)](#page-19-2)*

WDG\_IDLE (meaning the watchdog driver and hardware are initialized and the watchdog is currently not being triggered or switched). If this is not the case, the function shall not trigger the watchdog hardware but raise the development error WDG\_E\_DRIVER\_

<span id="page-23-3"></span>**[SWS\_Wdg\_00052]** dWhen development error detection is enabled for the Wdg Driver module: the watchdog servicing routine shall set the Wdg module's state to WDG\_ BUSY during its execution (indicating, that the module is busy) and shall reset the module's state to WDG\_IDLE (indicating, that the module is initialized and not busy) as

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_BUSY only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing the

Hint for the integration: The Wdg module's environment shall make sure that the Wdg

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

Invalid configuration set selection WDG\_E\_INIT\_FAILED 0x15

c*[\(SRS\\_BSW\\_00337,](#page-15-3) [SRS\\_BSW\\_00350,](#page-15-4) [SRS\\_BSW\\_00385,](#page-16-0) [SRS\\_BSW\\_00327,](#page-14-1)*

24 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

WDG\_E\_DRIVER\_STATE 0x10

WDG\_E\_PARAM\_MODE 0x11

WDG\_E\_PARAM\_CONFIG 0x12

WDG\_E\_PARAM\_TIMEOUT 0x13

WDG\_E\_PARAM\_POINTER 0x14

Driver module has been initialized before watchdog servicing routine is called.

STATE.c*[\(SRS\\_BSW\\_00337\)](#page-15-3)*

<span id="page-23-0"></span>**7.5 Error Classification**

the respective subsections below.

API service used in wrong context (e.g. module

API service called with wrong / inconsistent

API service called with wrong / inconsistent

The passed timeout value is higher than the

API is called with wrong pointer value (e.g. NULL

<span id="page-23-1"></span>**7.5.1 Development Errors**

<span id="page-23-2"></span>**[SWS\_Wdg\_00010]** d

not initialized).

parameter(s)

parameter(s)

pointer)

maximum timeout value

*[SRS\\_BSW\\_00331\)](#page-14-2)*

BSW modules.

last operation before it returns.c*[\(SRS\\_BSW\\_00337\)](#page-15-3)*

data type for the status variable is up to the implementation.

<span id="page-24-0"></span>**7.5.2 Runtime Errors**

<span id="page-24-1"></span>**7.5.3 Transient Faults**

There are no runtime errors.

There are no transient errors.

<span id="page-24-2"></span>**7.5.4 Production Errors**

**[SWS\_Wdg\_00178]** d

**[SWS\_Wdg\_00179]** d

Detection Criteria:

c*()*

There are no production errors.

<span id="page-24-3"></span>**7.5.5 Extended Production Errors**

Secondary Parameters: N/A Time Required: N/A

Error Name: WDG\_E\_MODE\_FAILED Short Description: Setting watchdog mode failed

Monitor Frequency Depends on upper layer

*[SRS\\_BSW\\_00331,](#page-14-2) [SRS\\_BSW\\_00466,](#page-18-3) [SRS\\_BSW\\_00385\)](#page-16-0)*

Error Name: WDG\_E\_DISABLE\_REJECTED Short Description: Disabling watchdog mode failed

*[00327,](#page-14-1) [SRS\\_BSW\\_00331,](#page-14-2) [SRS\\_BSW\\_00466,](#page-18-3) [SRS\\_BSW\\_00385\)](#page-16-0)*

Long Description: Setting a watchdog mode failed (during initialization or mode switch).

<span id="page-24-4"></span>**[SWS\_Wdg\_00180]** dThe extended production error WDG\_E\_MODE\_FAILED shall be reported with FAILED when setting of the watchdog mode failed.c*[\(SRS\\_BSW\\_00327,](#page-14-1)*

<span id="page-24-5"></span>**[SWS\_Wdg\_00181]** dThe extended production error WDG\_E\_MODE\_FAILED shall be reported with PASSED when setting of the watchdog mode not failed.c*[\(SRS\\_BSW\\_-](#page-14-1)*

Long Description: Initialization or watchdog mode switch failed because it would disable the

5

25 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

watchdog though this is not allowed in this configuration

Fail Setting watchdog mode failed (see

Pass Setting watchdog mode not failed (see

SWS\_Wdg\_00180)

SWS\_Wdg\_00181)

SWS\_Wdg\_00182)

(see SWS\_Wdg\_00183)

4

<span id="page-25-0"></span>**[SWS\_Wdg\_00182]** dThe extended production error WDG\_E\_DISABLE\_REJECTED shall be reported with FAILED when disabling of the watchdog mode failed.c*[\(SRS\\_-](#page-14-1)*

<span id="page-25-1"></span>**[SWS\_Wdg\_00183]** dThe extended production error WDG\_E\_DISABLE\_REJECTED shall be reported with PASSED when disabling of the watchdog mode not failed.c

26 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

*[\(SRS\\_BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331,](#page-14-2) [SRS\\_BSW\\_00466,](#page-18-3) [SRS\\_BSW\\_00385\)](#page-16-0)*

*[BSW\\_00327,](#page-14-1) [SRS\\_BSW\\_00331,](#page-14-2) [SRS\\_BSW\\_00466,](#page-18-3) [SRS\\_BSW\\_00385\)](#page-16-0)*

Detection Criteria:

c*()*

Secondary Parameters: N/A Time Required: N/A

Monitor Frequency Depends on upper layer

Fail Disabling watchdog mode failed (see

Pass Disabling watchdog mode not failed

<span id="page-26-0"></span>**8 API specification**

BSW\_00347.c*[\(SRS\\_BSW\\_00347\)](#page-15-1)*

<span id="page-26-1"></span>**8.1 Imported types**

<span id="page-26-2"></span>**8.2 Type definitions**

<span id="page-26-3"></span>**8.2.1 Wdg\_ConfigType**

*Name* Wdg\_ConfigType *Kind* Structure

<span id="page-26-5"></span>**[SWS\_Wdg\_00171]** d

*Available via* Wdg.h

c*[\(SRS\\_BSW\\_00414\)](#page-16-1)*

*Elements*

**[SWS\_Wdg\_00105]** d

c*()*

<span id="page-26-4"></span>**[SWS\_Wdg\_00172]** dIf more than one watchdog driver instance exits on an ECU (namely an external and an internal one) the API names and instance specific type names specified in this chapter shall be made unique by expansion according to SRS\_

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

*Comment* Structure to hold the watchdog driver configuration set.

*Description* Used for pointers to structures holding configuration data provided to the Wdg module initialization routine for configuration of the module and watchdog hardware.

27 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

WdgIf WdgIf.h WdgIf\_ModeType

<span id="page-26-6"></span>Hardware dependent structure *Type* –

<span id="page-27-0"></span>**8.3 Function definitions**

<span id="page-27-1"></span>**8.3.1 Wdg\_Init**

<span id="page-27-4"></span>**[SWS\_Wdg\_00106]** d

*Service Name* Wdg\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Wdg.h

*[Wdg\\_12105\)](#page-19-3)*

*[Wdg\\_12105\)](#page-19-3)*

SRS\_BSW\_00314).

Note:

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Wdg\_Init (

*Description* Initializes the module.

pend on other (hardware) modules.

c*[\(SRS\\_BSW\\_00358,](#page-15-5) [SRS\\_BSW\\_00414\)](#page-16-1)*

)

[const Wdg\\_ConfigType\\*](#page-26-6) ConfigPtr

<span id="page-27-2"></span>**[SWS\_Wdg\_00001]** dThe Wdg\_Init function shall initialize the Wdg module and the watchdog hardware, i.e. it shall set the default watchdog mode and timeout period as provided in the configuration set.c*[\(SRS\\_BSW\\_00400,](#page-16-2) [SRS\\_BSW\\_00101,](#page-13-3) [SRS\\_-](#page-19-3)*

Via post-build configuration, the user can choose the configuration set to be used with the Wdg\_Init function from a limited number of statically configured sets (see also

<span id="page-27-5"></span>**[SWS\_Wdg\_00100]** dThe Wdg\_Init function shall initialize all global variables of the Wdg module and set the default watchdog mode and initial timeout periodc*[\(SRS\\_-](#page-18-4)*

<span id="page-27-6"></span>**[SWS\_Wdg\_00101]** dThe Wdg\_Init function shall initialize those controller registers that are needed for controlling the watchdog hardware and that do not influence/de-

Registers that can influence or depend on other modules are initialized by a common system module.c*[\(SRS\\_SPAL\\_12057,](#page-18-4) [SRS\\_SPAL\\_12125,](#page-18-5) [SRS\\_SPAL\\_12461,](#page-19-4) [SRS\\_-](#page-19-3)*

<span id="page-27-3"></span>**[SWS\_Wdg\_00025]** dIf disabling the watchdog is not allowed (because pre-compile configuration parameter WdgDisableAllowed==OFF) and if the default mode given in the provided configuration set disables the watchdog, the Wdg\_Init function shall not execute the initialization but raise the extended production error WDG\_E\_DISABLE\_

28 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

*[SPAL\\_12057,](#page-18-4) [SRS\\_SPAL\\_12125,](#page-18-5) [SRS\\_SPAL\\_12461,](#page-19-4) [SRS\\_Wdg\\_12105\)](#page-19-3)*

REJECTED.c*[\(SRS\\_BSW\\_00323,](#page-14-3) [SRS\\_SPAL\\_12163,](#page-18-1) [SRS\\_Wdg\\_12106\)](#page-19-5)*

*Parameters (in)* ConfigPtr Pointer to configuration set.

**[SWS\_Wdg\_00173]** dIf switching the Wdg module and the watchdog hardware into the default mode is not possible, e.g. because of inconsistent mode settings or because some timing constraints have not been met, the Wdg\_Init function shall raise the

<span id="page-28-1"></span>**[SWS\_Wdg\_00090]** dWhen development error detection is enabled for the Wdg module: The Wdg\_Init function shall check that the (hardware specific) contents of the given configuration set is within the allowed boundaries. If this error is detected, the function Wdg\_Init shall not execute the initialization but raise the extended error WDG\_

<span id="page-28-2"></span>**[SWS\_Wdg\_00019]** dWhen development error detection is enabled for the Wdg module: The Wdg\_Init function shall set the Wdg module's internal state from WDG\_ UNINIT (the default state indicating a non-initialized module) to WDG\_IDLE if the ini-

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_UNINIT only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing the

*Parameters (in)* Mode One of the following statically configured modes: 1. WDGIF\_

<span id="page-28-3"></span>**[SWS\_Wdg\_00160]** dThe function Wdg\_SetMode shall switch the watchdog driver from the current watchdog mode into the mode given by the argument Mode. This means: By choosing one of a limited number of statically configured settings (e.g. toggle or window watchdog, different timeout periods) the Wdg module and the watchdog

29 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

hardware are switched to one of the following three different modes:

OFF\_MODE 2. WDGIF\_SLOW\_MODE 3. WDGIF\_FAST\_MODE

extended production error WDG\_E\_MODE\_FAILED.c*()*

E\_PARAM\_CONFIG.c*[\(SRS\\_BSW\\_00323,](#page-14-3) [SRS\\_SPAL\\_12448\)](#page-19-6)*

tialization was successful.c*[\(SRS\\_BSW\\_00406,](#page-16-3) [SRS\\_BSW\\_00335\)](#page-15-6)*

data type for the status variable is up to the implementation.

WdgIf\_ModeType Mode

<span id="page-28-0"></span>**8.3.2 Wdg\_SetMode**

**[SWS\_Wdg\_00107]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Wdg.h

• WDGIF\_OFF\_MODE

• WDGIF\_SLOW\_MODE

c*()*

*Service Name* Wdg\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Wdg\_SetMode (

*Return value* Std\_ReturnType Std\_ReturnType. *Description* Switches the watchdog into the mode Mode.

)

• WDGIF\_FAST\_MODE

FAILED.c*[\(SRS\\_SPAL\\_12064\)](#page-18-6)*

*[12448\)](#page-19-6)*

*[SRS\\_SPAL\\_12163,](#page-18-1) [SRS\\_Wdg\\_12106\)](#page-19-5)*

c*[\(SRS\\_Wdg\\_12015,](#page-19-7) [SRS\\_Wdg\\_12018\)](#page-19-8)*

watchdog modes.c*[\(SRS\\_Wdg\\_12015\)](#page-19-7)*

recalculated based on a changed trigger period.c*()*

and the watchdog hardware have been set to the new valuesc*()*

PARAM\_MODE.c*[\(SRS\\_BSW\\_00323,](#page-14-3) [SRS\\_SPAL\\_12448\)](#page-19-6)*

STATE.c*[\(SRS\\_BSW\\_00335,](#page-15-6) [SRS\\_SPAL\\_12064,](#page-18-6) [SRS\\_SPAL\\_12448\)](#page-19-6)*

<span id="page-29-6"></span>**[SWS\_Wdg\_00051]** dThe configuration set provided to the Wdg module's initialization routine shall contain the hardware / driver specific parameters to be used in the different

**[SWS\_Wdg\_00145]** dThe Wdg\_SetMode function shall reset the watchdog timeout counter based on the new watchdog mode i.e. the timeout frame remaining shall be

**[SWS\_Wdg\_00103]** dThe Wdg\_SetMode function shall return E\_OK if the mode switch has been executed completely and successfully, i.e. all parameters of the Wdg module

<span id="page-29-5"></span>**[SWS\_Wdg\_00016]** dIf switching the Wdg module and the watchdog hardware into the requested mode is not possible, e.g. because of inconsistent mode settings or because some timing constraints have not been met, the Wdg\_SetMode function shall return the value E\_NOT\_OK and raise the extended production error WDG\_E\_MODE\_

<span id="page-29-0"></span>**[SWS\_Wdg\_00026]** dIf disabling the watchdog is not allowed (e.g. in safety relevant systems, seeECUC\_Wdg\_00115) the Wdg\_SetMode function shall check whether the settings for the requested mode would disable the watchdog. In this case, the function shall not execute the mode switch but raise the extended production error WDG\_ E\_DISABLE\_REJECTED and return with the value E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323,](#page-14-3)*

<span id="page-29-1"></span>**[SWS\_Wdg\_00091]** dWhen development error detection is enabled for the Wdg module: The Wdg\_SetMode function shall check that the parameter Mode is within the allowed range. If this is not the case, the function shall not execute the mode switch but raise development error WDG\_E\_PARAM\_MODE.c*[\(SRS\\_BSW\\_00323,](#page-14-3) [SRS\\_SPAL\\_-](#page-19-6)*

<span id="page-29-2"></span>**[SWS\_Wdg\_00092]** dWhen development error detection is enabled for the Wdg module: The Wdg\_SetMode function shall check that the (hardware specific) settings for the requested mode are within the allowed boundaries. If this is not the case, the function shall not execute the mode switch but raise the development error WDG\_E\_

<span id="page-29-3"></span>**[SWS\_Wdg\_00017]** dWhen development error detection is enabled for the Wdg module: The Wdg\_SetMode function shall check that the Wdg module's state is WDG\_IDLE (meaning the Wdg module and the watchdog hardware are initialized and the watchdog is currently not being triggered or switched). If this is not the case, the function shall not execute the mode switch but raise the development error WDG\_E\_DRIVER\_

<span id="page-29-4"></span>**[SWS\_Wdg\_00018]** dWhen development error detection is enabled for the Wdg module: The function Wdg\_SetMode shall set the Wdg module's state to WDG\_BUSY during its execution (indicating, that the module is busy) and shall reset the Wdg mod-

30 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

ule's state to WDG\_IDLE as last operation before it returns to the caller.c*[\(SRS\\_BSW\\_-](#page-15-6)*

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_BUSY only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing the

*Parameters (in)* timeout Timeout value (milliseconds) for setting the trigger counter.

**[SWS\_Wdg\_00136]** dThe function Wdg\_SetTriggerCondition shall reset the watchdog

**[SWS\_Wdg\_00138]** dThe timeout value passed shall be interpreted as 'milliseconds'. The conversion from milliseconds to the corresponding counter value shall be done

**[SWS\_Wdg\_00139]** dThe current watchdog mode shall be taken into account when

**[SWS\_Wdg\_00140]** dThis function shall also allow to set "0" as the time frame for triggering which will result in an (almost) immediate stop of the watchdog triggering and an (almost) instantaneous watchdog reset of the ECU. In case the counter value stored inside watchdog has the value "0", the service Wdg\_SetTriggerCondition shall do nothing, which means it shall ignore the counter passed by the parameter to Wdg\_

**[SWS\_Wdg\_00146]** dWhen development error detection is enabled for the module: The function Wdg\_SetTriggerCondition shall check that the timeout parameter given is less or equal to the maximum timeout value (WdgMaxTimeout). If this is not the case the function shall not reload the timeout counter but raise the development error WDG\_

31 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

data type for the status variable is up to the implementation.

<span id="page-30-0"></span>**8.3.3 Wdg\_SetTriggerCondition**

*Service Name* Wdg\_SetTriggerCondition

)

*Syntax* void Wdg\_SetTriggerCondition (

*Description* Sets the timeout value for the trigger counter.

timeout counter according to the timeout value passed.c*()*

calculating the counter value from the timeout parameter.c*()*

E\_PARAM\_TIMEOUT and return to the caller.c*()*

uint16 timeout

<span id="page-30-1"></span>**[SWS\_Wdg\_00155]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Wdg.h

internally by the Wdg module.c*()*

c*[\(SRS\\_BSW\\_00343\)](#page-15-7)*

SetTriggerCondition.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*[00335\)](#page-15-6)*

<span id="page-31-0"></span>**8.3.4 Wdg\_GetVersionInfo**

*Service Name* Wdg\_GetVersionInfo

*Syntax* void Wdg\_GetVersionInfo (

*Description* Returns the version information of the module.

the argument is a NULL pointer and return without any action.c*()*

)

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Wdg\_00174]** dIf development error detection is enabled for the Wdg Driver module, the function Wdg\_GetVersionInfo shall raise WDG\_E\_PARAM\_POINTER, if

This chapter lists all functions provided by the Wdg module to lower layer modules.

This chapter lists all functions provided by the Wdg module and called directly by the

This chapter lists all functions that the Wdg module requires from other modules.

32 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

**[SWS\_Wdg\_00109]** d

*Service ID [hex]* 0x04

*Return value* None

*Available via* Wdg.h

<span id="page-31-1"></span>**8.4 Callback notifications**

<span id="page-31-2"></span>**8.5 Scheduled functions**

Basic Software Module Scheduler.

<span id="page-31-3"></span>**8.6 Expected interfaces**

<span id="page-31-4"></span>**8.6.1 Mandatory interfaces**

The Wdg module has no call back notifications

The Wdg module has no scheduled functions.

This module does not require any mandatory interfaces.

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

This chapter lists all interfaces which are required to fulfill an optional functionality of

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

c*()* In addition to the functions listed above, further functions might be used to access

33 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

This module does not require any configurable interfaces.

<span id="page-32-0"></span>**8.6.2 Optional interfaces**

the external watchdog over Dio or Spi.

<span id="page-32-1"></span>**8.6.3 Configurable interfaces**

**[SWS\_Wdg\_00111]** d

the module.

<span id="page-33-0"></span>**9 Sequence diagrams**

«module» EcuM

«module» WdgM

dition.

**switching.**

layer, like SPI or DIO.

<span id="page-33-1"></span>**9.1 Watchdog initialization, setting trigger condition and mode.**

The diagram shows the sequence to initialize the Wdg module, to set the trigger condition and to change the watchdog mode. Note that this is only an example. Especially, another "client" module than the Watchdog Manager (WdgM) could set the trigger con-

Wdg\_Init()

Wdg\_Init(const Wdg\_ConfigType\*)

WdgIf\_SetTriggerCondition(uint8,

WdgIf\_SetTriggerCondition()

WdgIf\_SetMode()

<span id="page-33-2"></span>**9.2 Data exchange between watchdog driver and hardware**

**Figure 9.1: Sequence of watchdog initialization, setting trigger condition and mode**

The diagram shows the sequence to trigger the watchdog hardware when the WDG servicing routine is implemented as an interrupt routine. Note that this is only an example and the triggering routine is implementation specific. For an external watchdog, the watchdog hardware cannot be accessed directly, but only via drivers of the MCAL

34 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

WdgIf\_SetMode(Std\_ReturnType, uint8,

uint16)

«module» WdgIf

WdgIf\_ModeType) Wdg\_SetMode(Std\_ReturnType,

Wdg\_SetMode()

WdgIf\_ModeType)

Wdg\_SetTriggerCondition(uint16)

Wdg\_SetTriggerCondition()

AUTOSAR CP R22-11

«module» Wdg

- 

- 

update activation code()

trigger WDG hardware()

update activation code()

trigger WDG hardware()

update activation code()

trigger WDG hardware()

«module» Wdg

Wdg\_SetTriggerCondition(uint16)

Wdg\_SetTriggerCondition()

Wdg\_SetTriggerCondition()

**Figure 9.2: Data exchange between watchdog driver and hardware**

35 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

Wdg\_SetTriggerCondition(uint16)

Timer Hardware

interrupt()

interrupt()

interrupt()

«module» WdgM

uint16)

uint16)

«module» WdgIf

WdgIf\_SetTriggerCondition()

WdgIf\_SetTriggerCondition(uint8,

WdgIf\_SetTriggerCondition(uint8,

WdgIf\_SetTriggerCondition()

AUTOSAR CP R22-11

 -

 

«Peripheral» Watchdog Hardware

 - 
- 

<span id="page-35-0"></span>**10 Configuration specification**

<span id="page-35-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral.

<span id="page-35-3"></span>**10.2.1 Wdg**

Wdg.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-35-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-35-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**Description** Configuration items for the different watchdog settings, including those for external

ImplementationType: WdgIf\_ModeType

5

36 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

**Range** WDGIF\_FAST\_MODE Default watchdog mode is "fast"

Note: All postbuild parameters are handled via this container.

WDGIF\_OFF\_MODE Default watchdog mode is "off"

<span id="page-35-4"></span>watchdog hardware.

**Description** Default mode for watchdog driver initialization.

intend to leave Chapter [10.1](#page-35-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-42-0) specifies published information of the module Wdg.

<span id="page-35-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-20-0) and Chapter [8.](#page-26-0)

**SWS Item [ECUC\_Wdg\_00082] Container Name** WdgSettingsConfig

**SWS Item [ECUC\_Wdg\_00120] Parameter Name** WdgDefaultMode **Parent Container** [WdgSettingsConfig](#page-35-4)

**Type** EcucEnumerationParamDef

**Parent Container** [Wdg](#page-40-1)

**Multiplicity** 1

**Configuration Parameters**

4

[WdgExternalConfiguration](#page-40-2) 0..1 Configuration items for an external watchdog hardware [WdgSettingsFast](#page-41-0) 1 Hardware dependent settings for the watchdog driver's "fast" mode. [WdgSettingsOff](#page-41-1) 1 Hardware dependent settings for the watchdog driver's "off" mode. [WdgSettingsSlow](#page-41-2) 1 Hardware dependent settings for the watchdog driver's "slow" mode.

**Description** All general parameters of the watchdog driver are collected here.

**Description** Switches the development error detection and notification on or off.

<span id="page-36-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

True: Disabling the watchdog driver at runtime is allowed. False: Disabling the

**Link time** –

**Post-build time** –

**Description** Compile switch to allow / forbid disabling the watchdog driver during runtime.

watchdog driver at runtime is not allowed.

5

37 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Wdg\_00114]**

**SWS Item [ECUC\_Wdg\_00115] Parameter Name** WdgDevErrorDetect **Parent Container** [WdgGeneral](#page-36-0)

**Type** EcucBooleanParamDef

**Container Name** WdgGeneral **Parent Container** [Wdg](#page-40-1)

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Wdg\_00116] Parameter Name** WdgDisableAllowed **Parent Container** [WdgGeneral](#page-36-0)

**Type** EcucBooleanParamDef

WDGIF\_SLOW\_MODE Default watchdog mode is "slow"

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: "Off" mode only possible if disabling the watchdog driver is allowed.

4

corresponding settings for the watchdog manager.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

dependency: Safety relevant compile switch, this has to be in accordance with the

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WdgIndex **Parent Container** [WdgGeneral](#page-36-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Wdg\_00131] Parameter Name** WdgMaxTimeout **Parent Container** [WdgGeneral](#page-36-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**SWS Item [ECUC\_Wdg\_00130] Parameter Name** WdgInitialTimeout **Parent Container** [WdgGeneral](#page-36-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**SWS Item [ECUC\_Wdg\_00117]**

have the Id 0.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** The initial timeout (sec) for the trigger condition to be initialized during Init function. It shall be not larger than WdgMaxTimeout.

**Link time** –

**Post-build time** –

**Description** The maximum timeout (sec) to which the watchdog trigger condition can be initialized.

5

38 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

**Pre-compile time** X All Variants

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Description** Represents the watchdog driver execution area is either from ROM(Flash) or RAM as required with the particular microcontroller.

**Range** RAM Watchdog driver to be executed out of RAM area

**Link time** –

**Post-build time** –

**Description** Compile switch to enable / disable the version information API • True: API enabled • False: API disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Maps the Wdg driver to zero or one ECUC partitions to make the modules API

**Link time** –

5

39 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

available in this partition.

**Multiplicity Configuration Class Pre-compile time** X All Variants

ROM Watchdog driver to be executed out of ROM area

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WdgGeneral](#page-36-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Wdg\_00353] Parameter Name** WdgEcucPartitionRef

**Type** Reference to EcucPartition

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Wdg\_00119] Parameter Name** WdgVersionInfoApi **Parent Container** [WdgGeneral](#page-36-0)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Wdg\_00147] Parameter Name** WdgRunArea **Parent Container** [WdgGeneral](#page-36-0)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

**Description** Reference to the DemEventParameter which shall be issued when the error

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "Setting a

**Link time** –

**Post-build time** –

5

40 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

**Pre-compile time** X All Variants

watchdog mode failed (during initialization or mode switch)" has occurred.

<span id="page-39-0"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

"Initialization or mode switch failed because it would disable the watchdog" has

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Scope / Dependency** scope: ECU

**Parent Container** [Wdg](#page-40-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Wdg\_00149] Parameter Name** WDG\_E\_MODE\_FAILED **Parent Container** [WdgDemEventParameterRefs](#page-39-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Wdg\_00148]**

**SWS Item [ECUC\_Wdg\_00150]**

**Parameter Name** WDG\_E\_DISABLE\_REJECTED **Parent Container** [WdgDemEventParameterRefs](#page-39-0)

occurred.

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

**Container Name** WdgDemEventParameterRefs

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

Note: All postbuild parameters are handled via this container.

can be extended by vendor-specific error references.

those for external watchdog hardware.

4

**Link time** –

<span id="page-40-1"></span>**Post-build time** –

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[WdgDemEventParameterRefs](#page-39-0) 0..1 Container for the references to DemEventParameter elements

[WdgGeneral](#page-36-0) 1 All general parameters of the watchdog driver are collected here.

The three modes are provided as containers for the reason that they might be referred by other modules and hence no parameters are needed. However those containers might be extended by the vendor (resp. hardware) specific configuration parameters,

<span id="page-40-2"></span>5

41 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

parameters [WdgSettingsConfig](#page-35-4) 1 Configuration items for the different watchdog settings, including

[WdgPublishedInformation](#page-42-2) 1 Container holding all Wdg specific published information

**Description** Configuration of the Wdg (Watchdog driver) module.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**No Included Containers**

**Included Containers**

**Scope / Dependency** scope: local

**Module Name** Wdg

**Post-Build Variant Support** true

but these could not be standardized.

**SWS Item [ECUC\_Wdg\_00112] Container Name** WdgExternalConfiguration **Parent Container** [WdgSettingsConfig](#page-35-4)

**SWS Item [ECUC\_Wdg\_00113] Parameter Name** WdgExternalContainerRef **Parent Container** [WdgExternalConfiguration](#page-40-2)

**Description** Configuration items for an external watchdog hardware

<span id="page-40-0"></span>**10.2.2 WdgSettingsFast**

**Configuration Parameters**

**SWS Item [ECUC\_Wdg\_00073]**

**Pre-compile time** X All Variants

• a DioChannelGroup container in case the hardware watchdog is connected via

• an SpiSequenceConfiguration container in case the watchdog hardware is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

DIO pins

**Type** Choice reference to [ DioChannelGroup, SpiSequence ]

accessed via SPI

<span id="page-41-2"></span><span id="page-41-1"></span>dependency: See DIO resp. SPI SWS

**Description** Hardware dependent settings for the watchdog driver's "off" mode.

**Description** Hardware dependent settings for the watchdog driver's "slow" mode.

**Description** Hardware dependent settings for the watchdog driver's "fast" mode.

42 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

**Description** Reference to either

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Wdg\_00122] Container Name** WdgSettingsOff **Parent Container** [WdgSettingsConfig](#page-35-4)

**SWS Item [ECUC\_Wdg\_00123] Container Name** WdgSettingsSlow **Parent Container** [WdgSettingsConfig](#page-35-4)

<span id="page-41-0"></span>**SWS Item [ECUC\_Wdg\_00121] Container Name** WdgSettingsFast **Parent Container** [WdgSettingsConfig](#page-35-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**No Included Containers**

**Configuration Parameters**

**No Included Containers**

**Configuration Parameters**

**No Included Containers**

<span id="page-42-0"></span>**10.3 Published Information**

<span id="page-42-1"></span>**10.3.1 WdgPublishedInformation**

**Parent Container** [Wdg](#page-40-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**No Included Containers**

**Scope / Dependency** scope: local

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_Wdg\_00074] Container Name** WdgPublishedInformation

**SWS Item [ECUC\_Wdg\_00127] Parameter Name** WdgTriggerMode

**Parent Container** [WdgPublishedInformation](#page-42-2)

**Type** EcucEnumerationParamDef

**Description** Watchdog trigger mode (toggle/window/both)

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

**Description** Container holding all Wdg specific published information parameters

<span id="page-42-2"></span>WDG\_BOTH – WDG\_TOGGLE –

WDG\_WINDOW –

WdgTriggerMode is only published for information purposes; this parameter is not used

43 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver

to configure the Watchdog Driver or the modules using the Watchdog Driver.

**Value Configuration Class Published Information** X All Variants

<span id="page-43-0"></span>**A Not applicable requirements**

*[SPAL\\_12265,](#page-19-12) [SRS\\_Wdg\\_12167,](#page-19-13) [SRS\\_Wdg\\_12168\)](#page-19-14)*

<span id="page-43-1"></span>**[SWS\_Wdg\_NA\_00175]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00344,](#page-15-8) [SRS\\_BSW\\_00404,](#page-16-4) [SRS\\_BSW\\_00405,](#page-16-5) [SRS\\_BSW\\_00170,](#page-13-4) [SRS\\_BSW\\_00419,](#page-17-2) [SRS\\_BSW\\_00383,](#page-16-6) [SRS\\_BSW\\_00375,](#page-16-7) [SRS\\_BSW\\_00416,](#page-16-8) [SRS\\_-](#page-17-3) [BSW\\_00437,](#page-17-3) [SRS\\_BSW\\_00168,](#page-13-5) [SRS\\_BSW\\_00423,](#page-17-4) [SRS\\_BSW\\_00424,](#page-17-5) [SRS\\_-](#page-17-6) [BSW\\_00425,](#page-17-6) [SRS\\_BSW\\_00428,](#page-17-7) [SRS\\_BSW\\_00432,](#page-17-8) [SRS\\_BSW\\_00433,](#page-17-9) [SRS\\_-](#page-18-7) [BSW\\_00450,](#page-18-7) [SRS\\_BSW\\_00339,](#page-15-9) [SRS\\_BSW\\_00422,](#page-17-10) [SRS\\_BSW\\_00417,](#page-16-9) [SRS\\_-](#page-13-6) [BSW\\_00161,](#page-13-6) [SRS\\_BSW\\_00162,](#page-13-7) [SRS\\_BSW\\_00005,](#page-13-8) [SRS\\_BSW\\_00415,](#page-16-10) [SRS\\_-](#page-13-9) [BSW\\_00007,](#page-13-9) [SRS\\_BSW\\_00413,](#page-16-11) [SRS\\_BSW\\_00441,](#page-17-11) [SRS\\_BSW\\_00307,](#page-14-4) [SRS\\_-](#page-16-12) [BSW\\_00373,](#page-16-12) [SRS\\_BSW\\_00410,](#page-16-13) [SRS\\_BSW\\_00447,](#page-17-12) [SRS\\_BSW\\_00348,](#page-15-10) [SRS\\_-](#page-15-11) [BSW\\_00353,](#page-15-11) [SRS\\_BSW\\_00302,](#page-14-5) [SRS\\_BSW\\_00328,](#page-14-6) [SRS\\_BSW\\_00312,](#page-14-7) [SRS\\_-](#page-13-10) [BSW\\_00006,](#page-13-10) [SRS\\_BSW\\_00449,](#page-17-13) [SRS\\_BSW\\_00377,](#page-16-14) [SRS\\_BSW\\_00304,](#page-14-8) [SRS\\_-](#page-16-15) [BSW\\_00378,](#page-16-15) [SRS\\_BSW\\_00306,](#page-14-9) [SRS\\_BSW\\_00308,](#page-14-10) [SRS\\_BSW\\_00309,](#page-14-11) [SRS\\_-](#page-15-12) [BSW\\_00359,](#page-15-12) [SRS\\_BSW\\_00360,](#page-15-13) [SRS\\_BSW\\_00440,](#page-17-14) [SRS\\_BSW\\_00330,](#page-14-12) [SRS\\_-](#page-13-11) [BSW\\_00009,](#page-13-11) [SRS\\_BSW\\_00401,](#page-16-16) [SRS\\_BSW\\_00172,](#page-14-13) [SRS\\_BSW\\_00010,](#page-13-12) [SRS\\_-](#page-15-14) [BSW\\_00333,](#page-15-14) [SRS\\_BSW\\_00321,](#page-14-14) [SRS\\_BSW\\_00341,](#page-15-15) [SRS\\_BSW\\_00334,](#page-15-16) [SRS\\_-](#page-18-8) [SPAL\\_12056,](#page-18-8) [SRS\\_SPAL\\_12267,](#page-19-9) [SRS\\_SPAL\\_12462,](#page-19-10) [SRS\\_SPAL\\_12463,](#page-19-11) [SRS\\_-](#page-18-9) [SPAL\\_12068,](#page-18-9) [SRS\\_SPAL\\_12069,](#page-18-10) [SRS\\_SPAL\\_00157,](#page-18-11) [SRS\\_SPAL\\_12063,](#page-18-12) [SRS\\_-](#page-18-13) [SPAL\\_12075,](#page-18-13) [SRS\\_SPAL\\_12067,](#page-18-14) [SRS\\_SPAL\\_12077,](#page-18-15) [SRS\\_SPAL\\_12078,](#page-18-16) [SRS\\_-](#page-19-12)*

44 of 44 Document ID 39: AUTOSAR\_SWS\_WatchdogDriver