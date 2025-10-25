• Added support for I2C External WDG

• Changed ID from [SWS\_Wdg\_00175] to

• Editorial - reshaped "Error classification"

• Reworked items requiring that triggering of the WDG shall be done from interrupt

• Changed Document Status from Final to

• Added ECUC\_Wdg\_00353: WdgEcucPartitionRef

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Removed "E\_NOT\_OK" return code when development error is reported

Configuration

chapter

routine

published

• No content changes

[SWS\_Wdg\_NA\_00175]

**Document Title** Specification of Watchdog Driver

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

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**Document Identification No** 39

• Removed chapter 10.2.1 "Variants"

Wdg\_00158 SWS\_Wdg\_00159

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Adapt specification of extended

• WDG\_E\_INIT\_FAILED added (error code is referenced by SWS\_

• Shift Dem\_ReportErrorStatus from mandatory to optional interfaces

• Removed chapter(s) on change

• Add chapter for production errors

• Added Subchapter 3.x due to SWS

• Reworked according to the new SWS\_

• Reworded SWS\_Wdg\_00018, SWS\_ Wdg\_00019, SWS\_Wdg\_00052 for

• Rename MemMap.h to Wdg\_MemMap.h

production errors.

BSWGeneral)

• Editorial changes

documentation

• Remove GPT usage

General Rollout

BSWGeneral

5

2 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

debugging purpose

• Minor editorial changes

• Removed Chapter "7.8 Debugging"

• In table ECUC\_Wdg\_00073 added row for "Supported Config Variants"

• Debugging support marked as obsolete

including req SWS\_Wdg\_00157, SWS\_

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• DET-Error for Wdg\_GetVersionInfo

• Requirement WDG141/WDG143

• Modifications for windowed watchdog

• Further maintenance for R4.0: see

• Section 5.1.2 the file include structure

• Section 8.6.2 Dem\_ReportErrorStatus

• Rephrased the requirements WDG019, SWS\_Wdg\_00031, SWS\_Wdg\_00034.

• Modified sequence diagrams in chapter

• Document meta information extended

• In chapter 5.1.2 the file include structure has been changed to comply with the SPAL general include structure.

• In chapter WdgDefaultMode has been added as PC variant and WDG003 has been changed to allow passing NULL

• For WDG037 the requirement was changed to allow configuration of

activation code if the H/W allows for the

• For SWS\_Wdg\_00078 the requirement was changed to add reference to SPI/DIO for accessing the external

5

• Small layout adaptations made

added as optional interfaces.

4

added

removed

concept

9.

pointer.

same.

watchdog

5

3 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

• Legal disclaimer revised

Chapter 11

• Legal disclaimer revised

• Legal disclaimer revised

has been changed.

Administration

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

4

• Document structure adapted to common

• Release Notes added

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template

4

Administration • Initial Release

4 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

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

[7 Functional specification](#page-16-0) 17

[8 API specification](#page-23-0) 24

6 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

[8.1 Imported types](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2 Type definitions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.1 Wdg\\_ConfigType](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3 Function definitions](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.1 Wdg\\_Init](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.2 Wdg\\_SetMode](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.3 Wdg\\_SetTriggerCondition](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.4 Wdg\\_GetVersionInfo](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4 Callback notifications](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.5 Scheduled functions](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.6 Expected interfaces](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[7.1 General design rules](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 External watchdog driver](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Internal watchdog driver](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 Triggering concept to support windowed watchdogs](#page-18-0) . . . . . . . . . . . . 19 [7.5 Error Classification](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.1 Development Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.2 Runtime Errors](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.3 Production Errors](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.4 Extended Production Errors](#page-21-2) . . . . . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header file structure](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Version check](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 System clock](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 Onboard communication handlers](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.6.1 Mandatory interfaces](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.6.2 Optional interfaces](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.6.3 Configurable interfaces](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32

[9 Sequence diagrams](#page-32-0) 33

[10 Configuration specification](#page-34-0) 35

[A Not applicable requirements](#page-45-0) 46

[B Change history of AUTOSAR traceable items](#page-46-0) 47

[lease R24-11](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [B.1.1 Added Specification Items in R24-11](#page-46-2) . . . . . . . . . . . . . . . 47 [B.1.2 Changed Specification Items in R24-11](#page-46-3) . . . . . . . . . . . . . 47 [B.1.3 Deleted Specification Items in R24-11](#page-46-4) . . . . . . . . . . . . . . 47

[lease R23-11](#page-46-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [B.2.1 Added Specification Items in R22-11](#page-46-6) . . . . . . . . . . . . . . . 47 [B.2.2 Changed Specification Items in R22-11](#page-47-0) . . . . . . . . . . . . . 48 [B.2.3 Deleted Specification Items in R22-11](#page-47-1) . . . . . . . . . . . . . . 48 [B.2.4 Added Specification Items in R23-11](#page-47-2) . . . . . . . . . . . . . . . 48 [B.2.5 Changed Specification Items in R23-11](#page-47-3) . . . . . . . . . . . . . 48 [B.2.6 Deleted Specification Items in R23-11](#page-47-4) . . . . . . . . . . . . . . 48

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-46-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-46-5)

7 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

[9.1 Watchdog initialization, setting trigger condition and mode.](#page-32-1) . . . . . . . . 33 [9.2 Data exchange between watchdog driver and hardware](#page-32-2) . . . . . . . . . 33

[10.1 How to read this chapter](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [10.2 Containers and configuration parameters](#page-34-2) . . . . . . . . . . . . . . . . . . 35 [10.2.1 Wdg](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [10.2.2 WdgSettingsFast](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.3 Published Information](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.3.1 WdgPublishedInformation](#page-43-1) . . . . . . . . . . . . . . . . . . . . . 44

<span id="page-7-0"></span>**1 Introduction and functional overview**

Basic Software module watchdog driver (Wdg).

ting the trigger condition (timeout).

cess the microcontroller hardware.

This document specifies the functionality, API and the configuration of the AUTOSAR

This module provides services for initialization, changing the operation mode and set-

The functional requirements and the functional scope are the same for both internal

An internal watchdog driver belongs to the Microcontroller Abstraction Layer (MCAL), whereas an external watchdog driver belongs to the Onboard Device Abstraction Layer. Therefore, an external watchdog driver needs other drivers (in MCAL) in order to ac-

8 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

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

9 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

relevant events.

watchdog.

switching to this mode.

timeout period.

20 milliseconds.

short timeout period.

and a timeout period of 5 milliseconds.

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-5"></span>[3] Layered Software Architecture

<span id="page-9-6"></span>[4] Requirements on Watchdog Driver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_WatchdogDriver

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

General], which is also valid for Watchdog Driver.

quired specification for Watchdog Driver.

<span id="page-9-8"></span>[6] General Requirements on SPAL

<span id="page-9-2"></span>**3.2 Related specification**

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-9-7"></span>[5] General Requirements on Basic Software Modules

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

11 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

<span id="page-10-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-11-0"></span>**5 Dependencies to other modules**

Abstraction Layer (see [\[3\]](#page-9-5)).

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-3"></span>**[SWS\_Wdg\_00079]**

<span id="page-11-4"></span>**[SWS\_Wdg\_00169]**

*Upstream requirements:* [SRS\\_BSW\\_00347](#page-13-3)

the names according to SRS\_BSW\_00347.c

<span id="page-11-2"></span>**5.1.1 Code file structure**

ware directly and is located in the Microcontroller Abstraction layer.

source code that is independent of the microcontroller platform.c

*Upstream requirements:* [SRS\\_BSW\\_00346,](#page-13-1) [SRS\\_BSW\\_00314,](#page-13-2) [SRS\\_SPAL\\_12263](#page-14-0)

(as far as required; for name expansion see SWS\_Wdg\_00169):

• Wdg\_PBcfg.c - for post build time configurable parameters

structure shall include Wdg\_Irq.c for holding the interrupt frames.

• Wdg\_Lcfg.c - for link time configurable parameters

dThe code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include the following files

In case an internal watchdog servicing is implemented as interrupt routine, code-file

dIf more than one watchdog driver instance exists on an ECU (namely an external and an internal one) the implementer shall provide unique code file names by expanding

12 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

These files shall contain all link time and post-build time configurable parameters.c

Note: These names are required by SRS\_BSW\_00314 and SRS\_BSW\_00346

A Wdg module for an internal (on-chip) watchdog accesses the microcontroller hard-

A Wdg module for an external watchdog uses other modules (e.g. SPI) to access the external watchdog device. Such a Wdg module is located in the Onboard Device

**[SWS\_Wdg\_00055]** dThe Wdg module for an external watchdog driver shall have

<span id="page-12-0"></span>**5.1.2 Header file structure**

*Upstream requirements:* [SRS\\_BSW\\_00347](#page-13-3)

the names according to SRS\_BSW\_00347.c

<span id="page-12-3"></span>**5.3 Onboard communication handlers**

dIf more than one watchdog driver instance exists on an ECU (namely an external and an internal one) the implementer shall provide unique header file names by expanding

In case of multiple watchdog driver instances, the Event Id symbols for production errors defined in this specification (see SWS\_Wdg\_00010 and ECUC\_Wdg\_00148) might be expanded in the configuration of the DEM in order to make them unique.

If the hardware of the internal watchdog depends on the system clock, changes to the system clock (e.g. PLL on PLL off) may also affect the clock settings of the watchdog

A Wdg module for an external watchdog device depends on the API and capabilities of

13 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

the used onboard communication handlers or drivers (e.g. SPI handler).

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

<span id="page-12-4"></span>**[SWS\_Wdg\_00170]**

<span id="page-12-1"></span>**5.1.3 Version check**

<span id="page-12-2"></span>**5.2 System clock**

hardware.

Note:

<span id="page-13-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[4\]](#page-9-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

[\[SWS\\_Wdg\\_00086\]](#page-16-2)

[\[SWS\\_Wdg\\_00001\]](#page-24-2)

[\[SWS\\_Wdg\\_00086\]](#page-16-2)

[\[SWS\\_Wdg\\_00079\]](#page-11-3)

[\[SWS\\_Wdg\\_00092\]](#page-27-2)

[\[SWS\\_Wdg\\_00183\]](#page-22-2)

[\[SWS\\_Wdg\\_00183\]](#page-22-2)

[\[SWS\\_Wdg\\_00019\]](#page-25-2)

[\[SWS\\_Wdg\\_00031\]](#page-16-3)

[\[SWS\\_Wdg\\_00052\]](#page-20-3)

[\[SWS\\_Wdg\\_00155\]](#page-28-2)

[\[SWS\\_Wdg\\_00079\]](#page-11-3)

[\[SWS\\_Wdg\\_00172\]](#page-23-4)

[\[SWS\\_Wdg\\_00010\]](#page-20-2)

[\[SWS\\_Wdg\\_00106\]](#page-24-3)

[\[SWS\\_Wdg\\_00183\]](#page-22-2)

[\[SWS\\_Wdg\\_00025\]](#page-25-0) [\[SWS\\_Wdg\\_00026\]](#page-27-0) [\[SWS\\_Wdg\\_00090\]](#page-25-1) [\[SWS\\_Wdg\\_00091\]](#page-27-1)

[\[SWS\\_Wdg\\_00181\]](#page-22-0) [\[SWS\\_Wdg\\_00182\]](#page-22-1)

[\[SWS\\_Wdg\\_00010\]](#page-20-2) [\[SWS\\_Wdg\\_00180\]](#page-21-3) [\[SWS\\_Wdg\\_00181\]](#page-22-0) [\[SWS\\_Wdg\\_00182\]](#page-22-1)

[\[SWS\\_Wdg\\_00169\]](#page-11-4) [\[SWS\\_Wdg\\_00170\]](#page-12-4)

[\[SWS\\_Wdg\\_00181\]](#page-22-0) [\[SWS\\_Wdg\\_00182\]](#page-22-1)

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

pre-processor check of the versions of all imported include files

Modules shall provide configuration rules and constraints to enable

separate the interrupt frame definition

<span id="page-13-10"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Wdg\\_00010\]](#page-20-2) [\[SWS\\_Wdg\\_00180\]](#page-21-3)

<span id="page-13-15"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_Wdg\\_00017\]](#page-27-3) [\[SWS\\_Wdg\\_00018\]](#page-28-1)

<span id="page-13-7"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Wdg\\_00010\]](#page-20-2) [\[SWS\\_Wdg\\_00035\]](#page-19-0)

Modules shall check passed API

strictly separate error and status

configuration of Basic SW modules shall be preferably in physical time

Modules shall provide at least a basic

instances of BSW drivers shall be in

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

<span id="page-13-9"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Wdg\\_00010\]](#page-20-2) [\[SWS\\_Wdg\\_00180\]](#page-21-3)

5

14 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

able to initialize variables and hardware in a separate initialization

<span id="page-13-5"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-13-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

from the service routine

parameters for validity

<span id="page-13-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-13-2"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-13-14"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-11"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-13-6"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-13-16"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

set of module files

development errors.

unit

<span id="page-13-3"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-13-12"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-13-8"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-13-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

information

4

[\[SWS\\_Wdg\\_00001\]](#page-24-2)

[\[SWS\\_Wdg\\_00040\]](#page-16-4)

[\[SWS\\_Wdg\\_00076\]](#page-17-2)

[\[SWS\\_Wdg\\_00031\]](#page-16-3)

[\[SWS\\_Wdg\\_00079\]](#page-11-3)

[\[SWS\\_Wdg\\_00160\]](#page-26-2)

[\[SWS\\_Wdg\\_00101\]](#page-25-4)

[\[SWS\\_Wdg\\_00077\]](#page-17-3)

[\[SWS\\_Wdg\\_00106\]](#page-24-3) [\[SWS\\_Wdg\\_00171\]](#page-23-5)

[\[SWS\\_Wdg\\_00180\]](#page-21-3) [\[SWS\\_Wdg\\_00181\]](#page-22-0) [\[SWS\\_Wdg\\_00182\]](#page-22-1) [\[SWS\\_Wdg\\_00183\]](#page-22-2)

[\[SWS\\_Wdg\\_00100\]](#page-25-3) [\[SWS\\_Wdg\\_00101\]](#page-25-4)

[\[SWS\\_Wdg\\_00016\]](#page-27-4) [\[SWS\\_Wdg\\_00017\]](#page-27-3)

[\[SWS\\_Wdg\\_00100\]](#page-25-3) [\[SWS\\_Wdg\\_00101\]](#page-25-4)

[\[SWS\\_Wdg\\_00025\]](#page-25-0) [\[SWS\\_Wdg\\_00026\]](#page-27-0)

[\[SWS\\_Wdg\\_00017\]](#page-27-3) [\[SWS\\_Wdg\\_00090\]](#page-25-1) [\[SWS\\_Wdg\\_00091\]](#page-27-1) [\[SWS\\_Wdg\\_00092\]](#page-27-2)

[\[SWS\\_Wdg\\_00100\]](#page-25-3) [\[SWS\\_Wdg\\_00101\]](#page-25-4)

[\[SWS\\_Wdg\\_00051\]](#page-26-1) [\[SWS\\_Wdg\\_00160\]](#page-26-2)

[\[SWS\\_Wdg\\_00093\]](#page-19-1) [\[SWS\\_Wdg\\_00094\]](#page-19-2) [\[SWS\\_Wdg\\_00095\]](#page-19-3) [\[SWS\\_Wdg\\_00134\]](#page-19-4) [\[SWS\\_Wdg\\_00135\]](#page-19-5) [\[SWS\\_Wdg\\_00144\]](#page-18-1)

[\[SWS\\_Wdg\\_00001\]](#page-24-2) [\[SWS\\_Wdg\\_00100\]](#page-25-3)

[\[SWS\\_Wdg\\_00025\]](#page-25-0) [\[SWS\\_Wdg\\_00026\]](#page-27-0)

**Requirement Description Satisfied by**

multiple sets of parameters after code has been loaded and started

<span id="page-14-16"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Wdg\\_00019\]](#page-25-2)

configuration structure as single

consistency of data which is shared

if the change of the operation mode leads to degradation of running

<span id="page-14-3"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Wdg\\_00040\]](#page-16-4)

between BSW modules

interface for initialization

its handler or manager

the configured resources

interface for de-initialization

modules shall allow the configuration of specific module parameter types at

specific behavior after a development

of controller registers shall apply to all

static configuration of watchdog

service for selecting the watchdog

initialization service that allows the selection of one of the statically configured watchdog modes

same requirements shall apply like for an internal watchdog driver

5

15 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

<span id="page-14-9"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-14-8"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-14-7"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

<span id="page-14-11"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-14-19"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

<span id="page-14-4"></span>**[SRS\_SPAL\_12092]** The driver's API shall be accessed by

<span id="page-14-12"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

<span id="page-14-1"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

link time

<span id="page-14-13"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-14-17"></span>**[SRS\_Wdg\_12015]** The watchdog driver shall allow the

modes

<span id="page-14-18"></span>**[SRS\_Wdg\_12018]** The watchdog driver shall provide a

mode

<span id="page-14-6"></span>**[SRS\_Wdg\_12019]** The watchdog driver shall provide a

<span id="page-14-10"></span>**[SRS\_Wdg\_12105]** The watchdog driver shall provide an

<span id="page-14-14"></span>**[SRS\_Wdg\_12106]** The disabling of the watchdog shall not be possible

<span id="page-14-5"></span>**[SRS\_Wdg\_12165]** For an external watchdog driver the

error detection

driver implementations

watchdog trigger routine.

<span id="page-14-0"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-14-15"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

<span id="page-14-2"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

4

**Table 6.1: Requirements Tracing**

16 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

[\[SWS\\_Wdg\\_00078\]](#page-17-4)

**Requirement Description Satisfied by**

shall allow the static configuration of the required SPI parameters

<span id="page-15-0"></span>**[SRS\_Wdg\_12166]** A driver for an external SPI watchdog

<span id="page-16-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_BSW\\_00167,](#page-13-4) [SRS\\_BSW\\_00004](#page-13-5)

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-13-6) [SRS\\_SPAL\\_12163](#page-14-1)

*Upstream requirements:* [SRS\\_BSW\\_00426,](#page-14-2) [SRS\\_BSW\\_00429](#page-14-3)

dThe Wdg module shall statically check the configuration parameters (at the latest

dThe Wdg module shall not implement an interface for de-initialization/shutdown. If the watchdog supports a de-initialization/shutdown and the environment allows the usage of this feature, the de-initialization/shutdown shall be achieved by calling the Wdg\_Set

Rationale: Some watchdogs do not support the de-initialization/shutdown functionality and in some environments this feature must not be used (e.g. in safety critical sys-

dIf interrupts have to be disabled in order to ensure data consistency or correct functionality of this module (e.g. while switching the watchdog mode or during the watchdog trigger routine), this shall be done by using the corresponding BSW Scheduler functionality if possible (this means definition of an exclusive area). The internal watchdog driver (because it belongs to MCAL) may also directly disable interrupts - see SRS\_

**[SWS\_Wdg\_00168]** dDepending on a static configuration (see ECUC\_Wdg\_00147),

Motivation: For certain use cases, e.g. for flash programming in bootloader mode, the

Hint: This is more a requirement for the build environment than for the watchdog module itself. However, since it might also influence the implementation of the code, it is

17 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

the code of the Wdg module is executed either from ROM or from RAM.c

watchdog module has to be part of an executable which runs in RAM.

stated here and a corresponding configuration parameter is given.

<span id="page-16-1"></span>**7.1 General design rules**

during compile time) for correctness.c

Mode routine with OFF mode parameter.c

<span id="page-16-2"></span>**[SWS\_Wdg\_00086]**

<span id="page-16-3"></span>**[SWS\_Wdg\_00031]**

<span id="page-16-4"></span>**[SWS\_Wdg\_00040]**

BSW\_00429.c

tems).

<span id="page-17-0"></span>**7.2 External watchdog driver**

*Upstream requirements:* [SRS\\_SPAL\\_12092](#page-14-4)

[\[3\]](#page-9-5)), which excludes direct hardware access.

*Upstream requirements:* [SRS\\_Wdg\\_12165](#page-14-5)

*Upstream requirements:* [SRS\\_Wdg\\_12166](#page-15-0)

<span id="page-17-1"></span>**7.3 Internal watchdog driver**

[\[3\]](#page-9-5)), which allows direct hardware access.

Hence their respective APIs are semantically identical.c

rameters and to the module's configuration parameters.c

dTo access the external watchdog hardware, the corresponding Wdg module instance shall use the functionality and API of the corresponding handler or driver, e.g. the SPI

The routine servicing an external watchdog may be implemented by usage of an own internal hardware timer to be independent from other peripherals or by using a GPT

Hint: An external watchdog driver is part of the Onboard Device Abstraction Layer (see

dA Wdg module for an external watchdog shall satisfy the same functional requirements and offer the same functional scope as a Wdg module for an internal watchdog.

dThe Wdg module shall add all parameters required for accessing the external watchdog hardware, e.g. the used SPI channel or DIO port, to the module's published pa-

**[SWS\_Wdg\_00161]** dTo access the internal watchdog hardware, the corresponding Wdg module instance shall access the hardware for watchdog servicing directly.c

Hint: An internal watchdog driver is part of the Microcontroller Abstraction Layer (see

18 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

This architectural discrepancy will be resolved in an upcoming release.

<span id="page-17-2"></span>**[SWS\_Wdg\_00076]**

handler or DIO driver.c

Note:

driver callback.

<span id="page-17-3"></span>**[SWS\_Wdg\_00077]**

<span id="page-17-4"></span>**[SWS\_Wdg\_00078]**

Note:

The routine servicing an internal watchdog may be implemented by usage of an internal hardware timer to be independent from other peripherals or by using a GPT driver

If the watchdog servicing routine is implemented as an interrupt routine (i.e. as a cat1 or cat2 interrupt routine and not via the GPT), it shall be described in the Basic Software Module Description and the implementation shall follow the requirements for interrupt handling as given by [\[5\]](#page-9-7) and [\[6\]](#page-9-8) (SRS\_BSW\_00427, SRS\_BSW\_00325, SRS\_

In former versions of this specification, the watchdog servicing routine was called from an upper layer of the software which made it difficult to guarantee timing constraints namely for windowed watchdog conditions. This concept has been changed leading to

The basic idea of this concept is to decouple the timing for servicing the watchdog

The time base for triggering the watchdog may be provided by means of hardware. This ensures minimum timing jitter. Servicing of the watchdog hardware directly from

These two conditions - minimum jitter and latencies - ensure that the time window of a

The Wdg Driver expects, that the logical control of the watchdog (whether the watchdog shall be triggered or not) shall be the responsibility of the environment, e.g. the Wdg Manager, so that the basic concepts of the Wdg Manager (alive supervision) shall

dThe Wdg Manager (or other entities) shall control the watchdog driver via a so called trigger condition: as long as the trigger condition is valid the Wdg Driver services the watchdog hardware, if the trigger condition becomes invalid the Wdg Driver stops trig-

The semantics of the trigger condition can be interpreted as a "permission to service the watchdog for the next n milliseconds". Within this time frame the trigger condition

Handover of the watchdog control logic is simply done by shared usage of the trigger

19 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

has to be updated by the controlling entity else the watchdog will expire.

BSW\_00439, SRS\_BSW\_00314, SRS\_BSW\_00429, SRS\_SPAL\_12129).

<span id="page-18-0"></span>**7.4 Triggering concept to support windowed watchdogs**

the requirements explained in this chapter.

a timer ISR ensures minimum latencies."

*Upstream requirements:* [SRS\\_Wdg\\_12019](#page-14-6)

condition (e.g. during startup / shutdown).c

gering and the watchdog expires.

hardware from the logical control.

windowed watchdog can be met.

remain unchanged.

<span id="page-18-1"></span>**[SWS\_Wdg\_00144]**

callback."

<span id="page-19-4"></span>**[SWS\_Wdg\_00134]**

<span id="page-19-5"></span>**[SWS\_Wdg\_00135]**

<span id="page-19-1"></span>**[SWS\_Wdg\_00093]**

<span id="page-19-2"></span>**[SWS\_Wdg\_00094]**

<span id="page-19-3"></span>**[SWS\_Wdg\_00095]**

<span id="page-19-0"></span>**[SWS\_Wdg\_00035]**

STATE.c

2).c

*Upstream requirements:* [SRS\\_Wdg\\_12019](#page-14-6)

*Upstream requirements:* [SRS\\_Wdg\\_12019](#page-14-6)

*Upstream requirements:* [SRS\\_Wdg\\_12019](#page-14-6)

next expected access code is stored.c

*Upstream requirements:* [SRS\\_Wdg\\_12019](#page-14-6)

*Upstream requirements:* [SRS\\_Wdg\\_12019](#page-14-6)

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-13-7)

particular hardware the above requirement can be ignored.c

ment the trigger counter and trigger the hardware watchdog.c

ing (i.e. the watchdog is not triggered and will therefore expire).c

dIf the trigger counter is greater than zero, the watchdog servicing routine shall decre-

dIf the trigger counter has reached zero, the watchdog servicing routine shall do noth-

dIf the watchdog hardware requires an activation code which can be configured or changed, the Wdg Driver shall handle the activation code internally. In this case, the Wdg Driver shall pass the correct activation code to the watchdog hardware and the watchdog hardware in turn shall update the Wdg module's internal variable where the

dIf the watchdog hardware requires an activation code which can be configured or changed, the trigger cycle of the Wdg Driver shall be defined with a value so that updating the activation code by the watchdog hardware can be guaranteed (see Figure

dIf the watchdog hardware requires an activation code which can be configured or changed and the initial activation code can be configured, the activation code shall be provided in the Wdg Driver's configuration set. If the activation code is fixed for a

dWhen development error detection is enabled for the Wdg Driver module: the watchdog servicing routine shall check whether the Wdg module's state is WDG\_IDLE (meaning the watchdog driver and hardware are initialized and the watchdog is currently not being triggered or switched). If this is not the case, the function shall not trigger the watchdog hardware but raise the development error WDG\_E\_DRIVER\_

20 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

<span id="page-20-3"></span>**[SWS\_Wdg\_00052]**

returns.c

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-13-7)

<span id="page-20-0"></span>**7.5 Error Classification**

the respective subsections below.

API service used in wrong context (e.g. module

API service called with wrong / inconsistent

API service called with wrong / inconsistent

The passed timeout value is higher than the

<span id="page-20-1"></span>**7.5.1 Development Errors**

BSW modules.

d

not initialized).

parameter(s)

parameter(s)

maximum timeout value

dWhen development error detection is enabled for the Wdg Driver module: the watchdog servicing routine shall set the Wdg module's state to WDG\_BUSY during its execution (indicating, that the module is busy) and shall reset the module's state to WDG\_ IDLE (indicating, that the module is initialized and not busy) as last operation before it

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_BUSY only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing the

Hint for the integration: The Wdg module's environment shall make sure that the Wdg

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-7) [SRS\\_BSW\\_00350,](#page-13-8) [SRS\\_BSW\\_00385,](#page-13-9) [SRS\\_BSW\\_-](#page-13-10)

*Type of error Related error code Error value*

5

21 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

WDG\_E\_DRIVER\_STATE 0x10

WDG\_E\_PARAM\_MODE 0x11

WDG\_E\_PARAM\_CONFIG 0x12

WDG\_E\_PARAM\_TIMEOUT 0x13

<span id="page-20-2"></span>**[SWS\_Wdg\_00010] Definiton of development errors in module Wdg**

[00327,](#page-13-10) [SRS\\_BSW\\_00331](#page-13-11)

Driver module has been initialized before watchdog servicing routine is called.

data type for the status variable is up to the implementation.

4 *Type of error Related error code Error value*

Invalid configuration set selection WDG\_E\_INIT\_FAILED 0x15

Long Description: Setting a watchdog mode failed (during initialization or mode switch).

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-13-10) [SRS\\_BSW\\_00331,](#page-13-11) [SRS\\_BSW\\_00466,](#page-14-7) [SRS\\_BSW\\_-](#page-13-9)

dThe extended production error WDG\_E\_MODE\_FAILED shall be reported with

22 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

WDG\_E\_PARAM\_POINTER 0x14

Fail Setting watchdog mode failed (see

Pass Setting watchdog mode not failed (see

SWS\_Wdg\_00180)

SWS\_Wdg\_00181)

API is called with wrong pointer value (e.g. NULL

<span id="page-21-0"></span>**7.5.2 Runtime Errors**

There are no runtime errors.

<span id="page-21-1"></span>**7.5.3 Production Errors**

**[SWS\_Wdg\_00178]** d

Detection Criteria:

<span id="page-21-3"></span>**[SWS\_Wdg\_00180]**

c

There are no production errors.

<span id="page-21-2"></span>**7.5.4 Extended Production Errors**

Secondary Parameters: N/A Time Required: N/A

Error Name: WDG\_E\_MODE\_FAILED Short Description: Setting watchdog mode failed

Monitor Frequency Depends on upper layer

[00385](#page-13-9)

FAILED when setting of the watchdog mode failed.c

pointer)

c

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-13-10) [SRS\\_BSW\\_00331,](#page-13-11) [SRS\\_BSW\\_00466,](#page-14-7) [SRS\\_BSW\\_-](#page-13-9)

dThe extended production error WDG\_E\_MODE\_FAILED shall be reported with

Long Description: Initialization or watchdog mode switch failed because it would disable the

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-13-10) [SRS\\_BSW\\_00331,](#page-13-11) [SRS\\_BSW\\_00466,](#page-14-7) [SRS\\_BSW\\_-](#page-13-9)

dThe extended production error WDG\_E\_DISABLE\_REJECTED shall be reported with

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-13-10) [SRS\\_BSW\\_00331,](#page-13-11) [SRS\\_BSW\\_00466,](#page-14-7) [SRS\\_BSW\\_-](#page-13-9)

dThe extended production error WDG\_E\_DISABLE\_REJECTED shall be reported with

23 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

watchdog though this is not allowed in this configuration

Fail Disabling watchdog mode failed (see

Pass Disabling watchdog mode not failed

SWS\_Wdg\_00182)

(see SWS\_Wdg\_00183)

<span id="page-22-0"></span>**[SWS\_Wdg\_00181]**

**[SWS\_Wdg\_00179]** d

Secondary Parameters: N/A Time Required: N/A

Detection Criteria:

<span id="page-22-1"></span>**[SWS\_Wdg\_00182]**

<span id="page-22-2"></span>**[SWS\_Wdg\_00183]**

c

[00385](#page-13-9)

Error Name: WDG\_E\_DISABLE\_REJECTED Short Description: Disabling watchdog mode failed

Monitor Frequency Depends on upper layer

[00385](#page-13-9)

[00385](#page-13-9)

PASSED when disabling of the watchdog mode not failed.c

FAILED when disabling of the watchdog mode failed.c

PASSED when setting of the watchdog mode not failed.c

<span id="page-23-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00347](#page-13-3)

dIf more than one watchdog driver instance exits on an ECU (namely an external and an internal one) the API names and instance specific type names specified in this

chapter shall be made unique by expansion according to SRS\_BSW\_00347.c

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

WdgIf WdgIf.h WdgIf\_ModeType

<span id="page-23-5"></span>**[SWS\_Wdg\_00171] Definition of datatype Wdg\_ConfigType**

<span id="page-23-6"></span>Hardware dependent structure *Type* –

*Comment* Structure to hold the watchdog driver configuration set.

5

24 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

<span id="page-23-7"></span>**[SWS\_Wdg\_00105] Definition of imported datatypes of module Wdg** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-23-4"></span>**[SWS\_Wdg\_00172]**

<span id="page-23-1"></span>**8.1 Imported types**

<span id="page-23-2"></span>**8.2 Type definitions**

<span id="page-23-3"></span>**8.2.1 Wdg\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-14-8)

*Name* Wdg\_ConfigType *Kind* Structure

c

d

*Elements*

4 *Description* Used for pointers to structures holding configuration data provided to the Wdg module initialization routine for configuration of the module and watchdog hardware.

*Available via* Wdg.h

<span id="page-24-1"></span>**8.3.1 Wdg\_Init**

<span id="page-24-0"></span>**8.3 Function definitions**

*Service Name* Wdg\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Wdg.h

<span id="page-24-2"></span>**[SWS\_Wdg\_00001]**

SRS\_BSW\_00314).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Wdg\_Init (

*Description* Initializes the module.

)

<span id="page-24-3"></span>**[SWS\_Wdg\_00106] Definition of API function Wdg\_Init** *Upstream requirements:* [SRS\\_BSW\\_00358,](#page-13-12) [SRS\\_BSW\\_00414](#page-14-8)

*Parameters (in)* ConfigPtr Pointer to configuration set.

[const Wdg\\_ConfigType\\*](#page-23-6) ConfigPtr

*Upstream requirements:* [SRS\\_BSW\\_00400,](#page-14-9) [SRS\\_BSW\\_00101,](#page-13-13) [SRS\\_Wdg\\_12105](#page-14-10)

dThe Wdg\_Init function shall initialize the Wdg module and the watchdog hardware, i.e. it shall set the default watchdog mode and timeout period as provided in the configura-

Via post-build configuration, the user can choose the configuration set to be used with the Wdg\_Init function from a limited number of statically configured sets (see also

25 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

c

d

c

tion set.c

Note:

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-14-11) [SRS\\_SPAL\\_12125,](#page-14-12) [SRS\\_SPAL\\_12461,](#page-14-13) [SRS\\_Wdg\\_-](#page-14-10)

dThe Wdg\_Init function shall initialize all global variables of the Wdg module and set

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-14-11) [SRS\\_SPAL\\_12125,](#page-14-12) [SRS\\_SPAL\\_12461,](#page-14-13) [SRS\\_Wdg\\_-](#page-14-10)

dThe Wdg\_Init function shall initialize those controller registers that are needed for controlling the watchdog hardware and that do not influence/depend on other (hardware)

Registers that can influence or depend on other modules are initialized by a common

dIf disabling the watchdog is not allowed (because pre-compile configuration parameter WdgDisableAllowed==OFF) and if the default mode given in the provided configuration set disables the watchdog, the Wdg\_Init function shall not execute the initialization but

**[SWS\_Wdg\_00173]** dIf switching the Wdg module and the watchdog hardware into the default mode is not possible, e.g. because of inconsistent mode settings or because some timing constraints have not been met, the Wdg\_Init function shall raise the

dWhen development error detection is enabled for the Wdg module: The Wdg\_Init function shall check that the (hardware specific) contents of the given configuration set is within the allowed boundaries. If this error is detected, the function Wdg\_Init shall not execute the initialization but raise the extended error WDG\_E\_PARAM\_CONFIG.c

dWhen development error detection is enabled for the Wdg module: The Wdg\_Init function shall set the Wdg module's internal state from WDG\_UNINIT (the default state indicating a non-initialized module) to WDG\_IDLE if the initialization was successful.c

26 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-14) [SRS\\_SPAL\\_12163,](#page-14-1) [SRS\\_Wdg\\_12106](#page-14-14)

raise the extended production error WDG\_E\_DISABLE\_REJECTED.c

extended production error WDG\_E\_MODE\_FAILED.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-14) [SRS\\_SPAL\\_12448](#page-14-15)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-14-16) [SRS\\_BSW\\_00335](#page-13-15)

<span id="page-25-3"></span>**[SWS\_Wdg\_00100]**

<span id="page-25-4"></span>**[SWS\_Wdg\_00101]**

modules.

system module.c

<span id="page-25-0"></span>**[SWS\_Wdg\_00025]**

<span id="page-25-1"></span>**[SWS\_Wdg\_00090]**

<span id="page-25-2"></span>**[SWS\_Wdg\_00019]**

[12105](#page-14-10)

the default watchdog mode and initial timeout periodc

[12105](#page-14-10)

OFF\_MODE 2. WDGIF\_SLOW\_MODE 3. WDGIF\_FAST\_MODE

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_UNINIT only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing the

*Parameters (in)* Mode One of the following statically configured modes: 1. WDGIF\_

dThe function Wdg\_SetMode shall switch the watchdog driver from the current watchdog mode into the mode given by the argument Mode. This means: By choosing one of a limited number of statically configured settings (e.g. toggle or window watchdog, different timeout periods) the Wdg module and the watchdog hardware are switched to

dThe configuration set provided to the Wdg module's initialization routine shall contain the hardware / driver specific parameters to be used in the different watchdog modes.c

27 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

data type for the status variable is up to the implementation.

<span id="page-26-3"></span>**[SWS\_Wdg\_00107] Definition of API function Wdg\_SetMode** d

WdgIf\_ModeType Mode

<span id="page-26-0"></span>**8.3.2 Wdg\_SetMode**

*Service Name* Wdg\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Wdg.h

<span id="page-26-2"></span>**[SWS\_Wdg\_00160]**

c

c

*Syntax* Std\_ReturnType Wdg\_SetMode (

*Return value* Std\_ReturnType Std\_ReturnType. *Description* Switches the watchdog into the mode Mode.

*Upstream requirements:* [SRS\\_Wdg\\_12015,](#page-14-17) [SRS\\_Wdg\\_12018](#page-14-18)

one of the following three different modes:

*Upstream requirements:* [SRS\\_Wdg\\_12015](#page-14-17)

• WDGIF\_OFF\_MODE

• WDGIF\_SLOW\_MODE

• WDGIF\_FAST\_MODE

<span id="page-26-1"></span>**[SWS\_Wdg\_00051]**

)

**[SWS\_Wdg\_00145]** dThe Wdg\_SetMode function shall reset the watchdog timeout counter based on the new watchdog mode i.e. the timeout frame remaining shall be

**[SWS\_Wdg\_00103]** dThe Wdg\_SetMode function shall return E\_OK if the mode switch has been executed completely and successfully, i.e. all parameters of the Wdg

dIf switching the Wdg module and the watchdog hardware into the requested mode is not possible, e.g. because of inconsistent mode settings or because some timing constraints have not been met, the Wdg\_SetMode function shall return the value E\_

dIf disabling the watchdog is not allowed (e.g. in safety relevant systems, seeECUC\_ Wdg\_00115) the Wdg\_SetMode function shall check whether the settings for the requested mode would disable the watchdog. In this case, the function shall not execute the mode switch but raise the extended production error WDG\_E\_DISABLE\_

dWhen development error detection is enabled for the Wdg module: The Wdg\_Set Mode function shall check that the parameter Mode is within the allowed range. If this is not the case, the function shall not execute the mode switch but raise development

dWhen development error detection is enabled for the Wdg module: The Wdg\_Set Mode function shall check that the (hardware specific) settings for the requested mode are within the allowed boundaries. If this is not the case, the function shall not execute

dWhen development error detection is enabled for the Wdg module: The Wdg\_Set Mode function shall check that the Wdg module's state is WDG\_IDLE (meaning the

28 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

the mode switch but raise the development error WDG\_E\_PARAM\_MODE.c

*Upstream requirements:* [SRS\\_BSW\\_00335,](#page-13-15) [SRS\\_SPAL\\_12064,](#page-14-19) [SRS\\_SPAL\\_12448](#page-14-15)

NOT\_OK and raise the extended production error WDG\_E\_MODE\_FAILED.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-14) [SRS\\_SPAL\\_12163,](#page-14-1) [SRS\\_Wdg\\_12106](#page-14-14)

module and the watchdog hardware have been set to the new valuesc

recalculated based on a changed trigger period.c

*Upstream requirements:* [SRS\\_SPAL\\_12064](#page-14-19)

REJECTED and return with the value E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-14) [SRS\\_SPAL\\_12448](#page-14-15)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-14) [SRS\\_SPAL\\_12448](#page-14-15)

<span id="page-27-4"></span>**[SWS\_Wdg\_00016]**

<span id="page-27-0"></span>**[SWS\_Wdg\_00026]**

<span id="page-27-1"></span>**[SWS\_Wdg\_00091]**

<span id="page-27-2"></span>**[SWS\_Wdg\_00092]**

<span id="page-27-3"></span>**[SWS\_Wdg\_00017]**

error WDG\_E\_PARAM\_MODE.c

Wdg module and the watchdog hardware are initialized and the watchdog is currently not being triggered or switched). If this is not the case, the function shall not execute

dWhen development error detection is enabled for the Wdg module: The function Wdg\_ SetMode shall set the Wdg module's state to WDG\_BUSY during its execution (indicating, that the module is busy) and shall reset the Wdg module's state to WDG\_IDLE

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_BUSY only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing the

<span id="page-28-2"></span>**[SWS\_Wdg\_00155] Definition of API function Wdg\_SetTriggerCondition**

*Parameters (in)* timeout Timeout value (milliseconds) for setting the trigger counter.

**[SWS\_Wdg\_00136]** dThe function Wdg\_SetTriggerCondition shall reset the watchdog

**[SWS\_Wdg\_00138]** dThe timeout value passed shall be interpreted as 'milliseconds'. The conversion from milliseconds to the corresponding counter value shall be done

29 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

the mode switch but raise the development error WDG\_E\_DRIVER\_STATE.c

<span id="page-28-1"></span>**[SWS\_Wdg\_00018]**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00335](#page-13-15)

<span id="page-28-0"></span>**8.3.3 Wdg\_SetTriggerCondition**

*Upstream requirements:* [SRS\\_BSW\\_00343](#page-13-16)

*Service Name* Wdg\_SetTriggerCondition

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Wdg.h

internally by the Wdg module.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* void Wdg\_SetTriggerCondition (

*Description* Sets the timeout value for the trigger counter.

timeout counter according to the timeout value passed.c

uint16 timeout

as last operation before it returns to the caller.c

data type for the status variable is up to the implementation.

**[SWS\_Wdg\_00139]** dThe current watchdog mode shall be taken into account when

**[SWS\_Wdg\_00140]** dThis function shall also allow to set "0" as the time frame for triggering which will result in an (almost) immediate stop of the watchdog triggering and an (almost) instantaneous watchdog reset of the ECU. In case the counter value stored inside watchdog has the value "0", the service Wdg\_SetTriggerCondition shall do nothing, which means it shall ignore the counter passed by the parameter to Wdg\_

**[SWS\_Wdg\_00146]** dWhen development error detection is enabled for the module: The function Wdg\_SetTriggerCondition shall check that the timeout parameter given is less or equal to the maximum timeout value (WdgMaxTimeout). If this is not the case the function shall not reload the timeout counter but raise the development error WDG\_

<span id="page-29-1"></span>**[SWS\_Wdg\_00109] Definition of API function Wdg\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Wdg\_00174]** dIf development error detection is enabled for the Wdg Driver module, the function Wdg\_GetVersionInfo shall raise WDG\_E\_PARAM\_POINTER, if

30 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

calculating the counter value from the timeout parameter.c

E\_PARAM\_TIMEOUT and return to the caller.c

SetTriggerCondition.c

<span id="page-29-0"></span>**8.3.4 Wdg\_GetVersionInfo**

*Service ID [hex]* 0x04

*Return value* None

*Available via* Wdg.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Wdg\_GetVersionInfo

*Syntax* void Wdg\_GetVersionInfo (

*Description* Returns the version information of the module.

the argument is a NULL pointer and return without any action.c

)

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

<span id="page-30-0"></span>**8.4 Callback notifications**

<span id="page-30-1"></span>**8.5 Scheduled functions**

Basic Software Module Scheduler.

<span id="page-30-2"></span>**8.6 Expected interfaces**

<span id="page-30-3"></span>**8.6.1 Mandatory interfaces**

<span id="page-30-4"></span>**8.6.2 Optional interfaces**

external watchdog over Dio or Spi.

the module.

c

The Wdg module has no call back notifications

The Wdg module has no scheduled functions.

This module does not require any mandatory interfaces.

*API Function Header File Description*

This chapter lists all functions provided by the Wdg module to lower layer modules.

This chapter lists all functions provided by the Wdg module and called directly by the

This chapter lists all functions that the Wdg module requires from other modules.

This chapter lists all interfaces which are required to fulfill an optional functionality of

<span id="page-30-5"></span>**[SWS\_Wdg\_00111] Definition of optional interfaces requested by module Wdg** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

In addition to the functions listed above, further functions might be used to access the

31 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

Det\_ReportError Det.h Service to report development errors.

<span id="page-31-0"></span>**8.6.3 Configurable interfaces**

This module does not require any configurable interfaces.

32 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

<span id="page-32-0"></span>**9 Sequence diagrams**

«module» EcuM

«module» WdgM

dition.

**switching.**

layer, like SPI or DIO.

<span id="page-32-1"></span>**9.1 Watchdog initialization, setting trigger condition and mode.**

Wdg\_Init(const Wdg\_ConfigType\*) Wdg\_Init()

WdgIf\_SetMode()

<span id="page-32-2"></span>**9.2 Data exchange between watchdog driver and hardware**

**Figure 9.1: Sequence of watchdog initialization, setting trigger condition and mode**

The diagram shows the sequence to trigger the watchdog hardware when the WDG servicing routine is implemented as an interrupt routine. Note that this is only an example and the triggering routine is implementation specific. For an external watchdog, the watchdog hardware cannot be accessed directly, but only via drivers of the MCAL

33 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

WdgIf\_SetMode(Std\_ReturnType, uint8,

WdgIf\_SetTriggerCondition(uint8,

uint16)

WdgIf\_ModeType)

The diagram shows the sequence to initialize the Wdg module, to set the trigger condition and to change the watchdog mode. Note that this is only an example. Especially, another "client" module than the Watchdog Manager (WdgM) could set the trigger con-

> «module» WdgIf

WdgIf\_SetTriggerCondition() Wdg\_SetTriggerCondition()

Wdg\_SetTriggerCondition(uint16)

Wdg\_SetMode(Std\_ReturnType, WdgIf\_ModeType)

Wdg\_SetMode()

AUTOSAR CP R24-11

«module» Wdg

- 

- 

trigger WDG hardware()

update activation code()

update activation code() trigger WDG hardware()

trigger WDG hardware()

update activation code()

«module» Wdg

Wdg\_SetTriggerCondition()

Wdg\_SetTriggerCondition() Wdg\_SetTriggerCondition(uint16)

**Figure 9.2: Data exchange between watchdog driver and hardware**

34 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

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

WdgIf\_SetTriggerCondition()

WdgIf\_SetTriggerCondition(uint8,

WdgIf\_SetTriggerCondition(uint8,

AUTOSAR CP R24-11

 -

 

«Peripheral» Watchdog Hardware

 - 
- 

<span id="page-34-0"></span>**10 Configuration specification**

<span id="page-34-1"></span>**10.1 How to read this chapter**

**Container Name** WdgSettingsConfig

**Parent Container** [Wdg](#page-40-0)

**Configuration Parameters**

**Included Parameters**

SWS\_BSWGeneral.

<span id="page-34-3"></span>**10.2.1 Wdg**

**Config** d

Wdg.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-34-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-34-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[ECUC\_Wdg\_00082] Definition of EcucParamConfContainerDef WdgSettings**

**Description** Configuration items for the different watchdog settings, including those for external

35 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

Note: All postbuild parameters are handled via this container.

<span id="page-34-4"></span>watchdog hardware.

**Parameter Name Multiplicity ECUC ID**

[WdgDefaultMode](#page-35-0) 1 [\[ECUC\\_Wdg\\_00120\]](#page-35-1)

intend to leave Chapter [10.1](#page-34-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-43-0) specifies published information of the module Wdg.

<span id="page-34-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-16-0) and Chapter [8.](#page-23-0)

**Included Containers**

c

d

**Range**

c

**Container Name Multiplicity Scope / Dependency**

**Description** Default mode for watchdog driver initialization.

**Parameter Name** WdgDefaultMode **Parent Container** [WdgSettingsConfig](#page-34-4)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** WdgGeneral **Parent Container** [Wdg](#page-40-0)

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

[WdgExternalConfiguration](#page-41-1) 0..1 Configuration items for an external watchdog hardware [WdgSettingsFast](#page-43-2) 1 Hardware dependent settings for the watchdog driver's "fast" mode. [WdgSettingsOff](#page-42-0) 1 Hardware dependent settings for the watchdog driver's "off" mode. [WdgSettingsSlow](#page-42-1) 1 Hardware dependent settings for the watchdog driver's "slow" mode.

<span id="page-35-1"></span>**[ECUC\_Wdg\_00120] Definition of EcucEnumerationParamDef WdgDefaultMode**

WDGIF\_FAST\_MODE Default watchdog mode is "fast" WDGIF\_OFF\_MODE Default watchdog mode is "off"

WDGIF\_SLOW\_MODE Default watchdog mode is "slow"

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-35-2"></span>dependency: "Off" mode only possible if disabling the watchdog driver is allowed.

<span id="page-35-0"></span>ImplementationType: WdgIf\_ModeType

**[ECUC\_Wdg\_00114] Definition of EcucParamConfContainerDef WdgGeneral** d

5

36 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**Description** All general parameters of the watchdog driver are collected here.

[WdgDevErrorDetect](#page-36-0) 1 [\[ECUC\\_Wdg\\_00115\]](#page-36-1) [WdgDisableAllowed](#page-36-2) 1 [\[ECUC\\_Wdg\\_00116\]](#page-36-3) [WdgIndex](#page-37-0) 1 [\[ECUC\\_Wdg\\_00117\]](#page-37-1) [WdgInitialTimeout](#page-37-2) 1 [\[ECUC\\_Wdg\\_00130\]](#page-37-3) [WdgMaxTimeout](#page-37-4) 1 [\[ECUC\\_Wdg\\_00131\]](#page-37-5)

**Parameter Name Multiplicity ECUC ID**

4

<span id="page-36-1"></span>**[ECUC\_Wdg\_00115] Definition of EcucBooleanParamDef WdgDevErrorDetect** d

<span id="page-36-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Compile switch to allow / forbid disabling the watchdog driver during runtime.

watchdog driver at runtime is not allowed.

**Link time** –

**Post-build time** –

corresponding settings for the watchdog manager.

37 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**Pre-compile time** X All Variants

<span id="page-36-3"></span>**[ECUC\_Wdg\_00116] Definition of EcucBooleanParamDef WdgDisableAllowed** d

<span id="page-36-2"></span>True: Disabling the watchdog driver at runtime is allowed. False: Disabling the

dependency: Safety relevant compile switch, this has to be in accordance with the

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

[WdgRunArea](#page-38-0) 1 [\[ECUC\\_Wdg\\_00147\]](#page-38-1) [WdgVersionInfoApi](#page-38-2) 1 [\[ECUC\\_Wdg\\_00119\]](#page-38-3) [WdgEcucPartitionRef](#page-39-0) 0..1 [\[ECUC\\_Wdg\\_00353\]](#page-39-1)

**Description** Switches the development error detection and notification on or off.

**Included Parameters**

**No Included Containers**

**Parameter Name** WdgDevErrorDetect **Parent Container** [WdgGeneral](#page-35-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WdgDisableAllowed **Parent Container** [WdgGeneral](#page-35-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

<span id="page-37-1"></span>**[ECUC\_Wdg\_00117] Definition of EcucIntegerParamDef WdgIndex** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-37-2"></span>**Post-build time** –

<span id="page-37-3"></span>**[ECUC\_Wdg\_00130] Definition of EcucFloatParamDef WdgInitialTimeout** d

**Link time** –

<span id="page-37-4"></span>**Post-build time** –

<span id="page-37-5"></span>**[ECUC\_Wdg\_00131] Definition of EcucFloatParamDef WdgMaxTimeout** d

**Value Configuration Class Pre-compile time** X All Variants

**Description** The maximum timeout (sec) to which the watchdog trigger condition can be initialized.

5

38 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**Description** The initial timeout (sec) for the trigger condition to be initialized during Init function. It shall be not larger than WdgMaxTimeout.

**Pre-compile time** X All Variants

<span id="page-37-0"></span>have the Id 0.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Parameter Name** WdgIndex **Parent Container** [WdgGeneral](#page-35-2)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WdgInitialTimeout **Parent Container** [WdgGeneral](#page-35-2)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WdgMaxTimeout **Parent Container** [WdgGeneral](#page-35-2)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

**Link time** – **Post-build time** –

<span id="page-38-1"></span>**[ECUC\_Wdg\_00147] Definition of EcucEnumerationParamDef WdgRunArea** d

**Description** Represents the watchdog driver execution area is either from ROM(Flash) or RAM as required with the particular microcontroller.

**Range** RAM Watchdog driver to be executed out of RAM area

**Link time** –

<span id="page-38-2"></span>**Post-build time** –

<span id="page-38-3"></span>**[ECUC\_Wdg\_00119] Definition of EcucBooleanParamDef WdgVersionInfoApi** d

**Description** Compile switch to enable / disable the version information API • True: API enabled • False: API disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

39 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

<span id="page-38-0"></span>ROM Watchdog driver to be executed out of ROM area

**Scope / Dependency** scope: local

**Parameter Name** WdgRunArea **Parent Container** [WdgGeneral](#page-35-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WdgVersionInfoApi **Parent Container** [WdgGeneral](#page-35-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

<span id="page-39-1"></span>**[ECUC\_Wdg\_00353] Definition of EcucReferenceDef WdgEcucPartitionRef** d

**Description** Maps the Wdg driver to zero or one ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Wdg\_00148] Definition of EcucParamConfContainerDef WdgDemEvent**

**Description** Container for the references to DemEventParameter elements which shall be invoked

40 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

vendor-specific error references.

[WDG\\_E\\_DISABLE\\_REJECTED](#page-40-1) 0..1 [\[ECUC\\_Wdg\\_00150\]](#page-40-2) [WDG\\_E\\_MODE\\_FAILED](#page-40-3) 0..1 [\[ECUC\\_Wdg\\_00149\]](#page-40-4)

**Parameter Name Multiplicity ECUC ID**

<span id="page-39-2"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-39-0"></span>available in this partition.

**Parameter Name** WdgEcucPartitionRef

**Type** Reference to EcucPartition

**Container Name** WdgDemEventParameterRefs

**Parent Container** [WdgGeneral](#page-35-2)

**Scope / Dependency** scope: ECU

**Parent Container** [Wdg](#page-40-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**ParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-40-2"></span>**[ECUC\_Wdg\_00150] Definition of EcucReferenceDef WDG\_E\_DISABLE\_RE-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-40-1"></span>"Initialization or mode switch failed because it would disable the watchdog" has

**Description** Reference to the DemEventParameter which shall be issued when the error

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-40-4"></span>**[ECUC\_Wdg\_00149] Definition of EcucReferenceDef WDG\_E\_MODE\_FAILED** d

**Description** Reference to the DemEventParameter which shall be issued when the error "Setting a

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-40-0"></span>**Post-build time** –

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

41 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-40-3"></span>watchdog mode failed (during initialization or mode switch)" has occurred.

**Parameter Name** WDG\_E\_DISABLE\_REJECTED **Parent Container** [WdgDemEventParameterRefs](#page-39-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Module Name** Wdg

**Post-Build Variant Support** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** WDG\_E\_MODE\_FAILED **Parent Container** [WdgDemEventParameterRefs](#page-39-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

occurred.

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

**[ECUC\_Wdg\_00073] Definition of EcucModuleDef Wdg** d

**Description** Configuration of the Wdg (Watchdog driver) module.

**JECTED** d

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

Note: All postbuild parameters are handled via this container.

can be extended by vendor-specific error references.

those for external watchdog hardware.

**Included Containers**

but these could not be standardized.

<span id="page-41-1"></span>**Container Name** WdgExternalConfiguration **Parent Container** [WdgSettingsConfig](#page-34-4)

**Description** Configuration items for an external watchdog hardware

**Parameter Name Multiplicity ECUC ID**

[WdgExternalContainerRef](#page-42-2) 0..1 [\[ECUC\\_Wdg\\_00113\]](#page-42-3)

<span id="page-41-0"></span>**10.2.2 WdgSettingsFast**

**Configuration** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

[WdgDemEventParameterRefs](#page-39-2) 0..1 Container for the references to DemEventParameter elements

[WdgGeneral](#page-35-2) 1 All general parameters of the watchdog driver are collected here.

The three modes are provided as containers for the reason that they might be referred by other modules and hence no parameters are needed. However those containers might be extended by the vendor (resp. hardware) specific configuration parameters,

**[ECUC\_Wdg\_00112] Definition of EcucParamConfContainerDef WdgExternal**

42 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

parameters [WdgSettingsConfig](#page-34-4) 1 Configuration items for the different watchdog settings, including

[WdgPublishedInformation](#page-43-3) 1 Container holding all Wdg specific published information

<span id="page-42-3"></span>**[ECUC\_Wdg\_00113] Definition of EcucChoiceReferenceDef WdgExternalCon-**

• a DioChannelGroup container in case the hardware watchdog is connected via DIO

• an SpiSequenceConfiguration container in case the watchdog hardware is accessed

• an I2CSequenceConfiguration container in case the watchdog hardware is accessed

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-42-0"></span>dependency: See DIO resp. SPI SWS resp. I2C SWS

**[ECUC\_Wdg\_00122] Definition of EcucParamConfContainerDef WdgSettingsOff**

**[ECUC\_Wdg\_00123] Definition of EcucParamConfContainerDef WdgSettings**

43 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**Description** Hardware dependent settings for the watchdog driver's "off" mode.

**Description** Hardware dependent settings for the watchdog driver's "slow" mode.

**tainerRef** d

**Parameter Name** WdgExternalContainerRef **Parent Container** [WdgExternalConfiguration](#page-41-1) **Description** Reference to either

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** WdgSettingsOff **Parent Container** [WdgSettingsConfig](#page-34-4)

<span id="page-42-1"></span>**Container Name** WdgSettingsSlow **Parent Container** [WdgSettingsConfig](#page-34-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**Configuration Parameters**

c

d

c

**Slow** d

<span id="page-42-2"></span>pins

via SPI

via I2C

**Type** Choice reference to [ DioChannelGroup, I2cSequence, SpiSequence ]

**[ECUC\_Wdg\_00121] Definition of EcucParamConfContainerDef WdgSettings**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

**[ECUC\_Wdg\_00074] Definition of EcucParamConfContainerDef WdgPublished**

44 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**Description** Container holding all Wdg specific published information parameters

[WdgTriggerMode](#page-44-0) 1 [\[ECUC\\_Wdg\\_00127\]](#page-44-1)

**Parameter Name Multiplicity ECUC ID**

**Description** Hardware dependent settings for the watchdog driver's "fast" mode.

**No Included Parameters**

**No Included Containers**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**Information** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-43-2"></span>**Container Name** WdgSettingsFast **Parent Container** [WdgSettingsConfig](#page-34-4)

<span id="page-43-0"></span>**10.3 Published Information**

<span id="page-43-1"></span>**10.3.1 WdgPublishedInformation**

**Parent Container** [Wdg](#page-40-0)

<span id="page-43-3"></span>**Container Name** WdgPublishedInformation

c

c

**Fast** d

<span id="page-44-1"></span>**[ECUC\_Wdg\_00127] Definition of EcucEnumerationParamDef WdgTriggerMode**

<span id="page-44-0"></span>WDG\_BOTH – WDG\_TOGGLE –

WDG\_WINDOW –

WdgTriggerMode is only published for information purposes; this parameter is not used

45 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

to configure the Watchdog Driver or the modules using the Watchdog Driver.

**Value Configuration Class Published Information** X All Variants

d

**Range**

c

**Parameter Name** WdgTriggerMode

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WdgPublishedInformation](#page-43-3)

**Type** EcucEnumerationParamDef

**Description** Watchdog trigger mode (toggle/window/both)

<span id="page-45-0"></span>**A Not applicable requirements**

12168

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_-

46 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

00170, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_- 00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00450, SRS\_BSW\_- 00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_- 00007, SRS\_BSW\_00413, SRS\_BSW\_00441, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00410, SRS\_BSW\_00447, SRS\_BSW\_- 00348, SRS\_BSW\_00353, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00449, SRS\_BSW\_- 00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_BSW\_- 00360, SRS\_BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_- 00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_SPAL\_12056, SRS\_SPAL\_12267, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_- SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_00157, SRS\_SPAL\_- 12063, SRS\_SPAL\_12075, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12265, SRS\_Wdg\_12167, SRS\_Wdg\_-

<span id="page-45-1"></span>**[SWS\_Wdg\_NA\_00175]**

<span id="page-46-0"></span>**B Change history of AUTOSAR traceable items**

[\[ECUC\\_Wdg\\_00113\]](#page-42-3) Definition of EcucChoiceReferenceDef WdgExternalContainerRef

**Table B.1: Changed Specification Items in R24-11**

<span id="page-46-5"></span>**B.2 Traceable item history of this document according to**

**Table B.2: Added Specification Items in R22-11**

47 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**AUTOSAR Release R24-11**

<span id="page-46-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-46-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-46-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-46-6"></span>**B.2.1 Added Specification Items in R22-11**

**Number Heading**

[\[SWS\\_Wdg\\_NA\\_-](#page-45-1)

[00175\]](#page-45-1)

**Number Heading**

none

none

<span id="page-46-1"></span>**B.1 Traceable item history of this document according to**

<span id="page-47-0"></span>**B.2.2 Changed Specification Items in R22-11**

<span id="page-47-1"></span>**B.2.3 Deleted Specification Items in R22-11**

<span id="page-47-2"></span>**B.2.4 Added Specification Items in R23-11**

<span id="page-47-3"></span>**B.2.5 Changed Specification Items in R23-11**

[\[SWS\\_Wdg\\_00105\]](#page-23-7) Definition of imported datatypes of module Wdg

[\[SWS\\_Wdg\\_00111\]](#page-30-5) Definition of optional interfaces in module Wdg

[\[SWS\\_Wdg\\_00107\]](#page-26-3) Definition of API function Wdg\_SetMode

[\[SWS\\_Wdg\\_00171\]](#page-23-5) Definition of datatype Wdg\_ConfigType

<span id="page-47-4"></span>**B.2.6 Deleted Specification Items in R23-11**

**Table B.3: Changed Specification Items in R22-11**

**Table B.4: Deleted Specification Items in R22-11**

**Table B.5: Changed Specification Items in R23-11**

48 of 48 Document ID 39: AUTOSAR\_CP\_SWS\_WatchdogDriver

**Number Heading**

**Number Heading**

**Number Heading**

[SWS\_Wdg\_00175]

none

none

[\[SWS\\_Wdg\\_00010\]](#page-20-2) [\[SWS\\_Wdg\\_00105\]](#page-23-7) [\[SWS\\_Wdg\\_00106\]](#page-24-3) [\[SWS\\_Wdg\\_00107\]](#page-26-3) [\[SWS\\_Wdg\\_00109\]](#page-29-1) [\[SWS\\_Wdg\\_00111\]](#page-30-5) [\[SWS\\_Wdg\\_00155\]](#page-28-2) [\[SWS\\_Wdg\\_00171\]](#page-23-5)