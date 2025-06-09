**Document Title** Specification of Watchdog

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

**Document Identification No** 41

Interface

**Document Change History**

• Editorial changes

• No content changes

• Editorial changes

• Editorial changes

error sections

• Corrected error codes

• Corrected uptrace of [\[SWS\\_WdgIf\\_00046\]](#page-18-0)

published

5

1 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

• Removed the error code [WDGIF\\_E\\_INV\\_POINTER](#page-13-0)

• Updated the structure and tables of the

• Cleanup of diagrams in chapter 10

• Changed Document Status from Final to

• Renaming – dafeault errors changed to

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Removed chapter(s) on change

• Removed chapter(s) on change

• Reworked according to the new

• Modification in DeviceIndex

• new template with requirements

• Update of module version check,

and checking for null pointer

• Further maintenance for R4.0

• Legal disclaimer revised

• Legal disclaimer revised

• New indexing scheme for requirements

addition of invalid pointer as error code

• Modifications for windowed watchdog

4

• Header File cleanup

development errors

• Editorial changes

• Minor fixes

• Editorial changes

• Editorial changes

documentation

• Minor corrections

• Editorial changes

documentation

• Artifact path fixed

traceability

concept

SWS\_BSWGeneral

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

5

2 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

• The main bullets summarizing the

• Tables of chapter 8 has been replaced

• Contents generated from AUTOSAR

• Document meta information extended

• In chapter 5.1.2 the file include structure has been changed to comply with the SPAL general include structure.

• Document structure adapted to common

• Small layout adaptations made

• Legal disclaimer added

• Release Notes added

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template

changes are

BSW model

with

4

Administration

Administration

Administration

Administration • Initial Release

3 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-13-1) 14

[8 API specification](#page-15-0) 16

[8.1 Imported types](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2 Type definitions](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 8.2.1 [WdgIf\\_ModeType](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . 16

[8.3 Function definitions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 8.3.1 [WdgIf\\_SetMode](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 8.3.2 [WdgIf\\_SetTriggerCondition](#page-18-1) . . . . . . . . . . . . . . . . 19 8.3.3 [WdgIf\\_GetVersionInfo](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19

[8.4 Callback notifications](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.5 Scheduled functions](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.6 Expected interfaces](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.6.1 Mandatory interfaces](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . 20 [8.6.2 Optional interfaces](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.6.3 Configurable interfaces](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21

[9 Sequence diagrams](#page-21-0) 22

[10 Configuration specification](#page-22-0) 23

5 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

[7.1 General behavior](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Error Classification](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.1 Development Errors](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.2 Runtime Errors](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.3 Production Errors](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.4 Extended Production Errors](#page-14-2) . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Version check](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[10.1 How to read this chapter](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [10.2 Containers and configuration parameters](#page-22-2) . . . . . . . . . . . . . . . . . . 23 10.2.1 [WdgIf](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 10.2.2 [WdgIfGeneral](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 10.2.3 [WdgIfDevice](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[10.3 Published Information](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[A Not applicable requirements](#page-26-0) 27

[B Change history of AUTOSAR traceable items](#page-27-0) 28

6 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

[lease R24-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [B.1.1 Added Specification Items in R24-11](#page-27-2) . . . . . . . . . . . . . . . 28 [B.1.2 Changed Specification Items in R24-11](#page-27-3) . . . . . . . . . . . . . 28 [B.1.3 Deleted Specification Items in R24-11](#page-27-4) . . . . . . . . . . . . . . 28

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-27-1)

<span id="page-6-0"></span>**1 Introduction and functional overview**

dog drivers like mode switching and setting trigger conditionsc

TOSAR Basic Software module Watchdog Interface.

and functionality of the underlying driver.

<span id="page-6-1"></span>**[SWS\_WdgIf\_00026]**

This specification describes the functionality, API and the configuration of the AU-

In case of more than one watchdog device and watchdog driver (e.g. both an internal software watchdog and an external hardware watchdog) being used on an ECU, this module allows the watchdog manager (or any other client of the watchdog) to select the correct watchdog driver – and thus the watchdog device – while retaining the API

The Watchdog Interface is part of the Onboard Device Abstraction Layer [\[1\]](#page-8-3).

*Upstream requirements:* [SRS\\_Wdg\\_12165,](#page-12-0) [SRS\\_Wdg\\_12167,](#page-12-1) [SRS\\_MemHwAb\\_14019](#page-11-1)

dThe Watchdog Interface provides uniform access to services of the underlying watch-

7 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

Note: For this module there are no local acronyms and abbreviations. All used

8 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

acronyms and abbreviations should be contained in the [\[2,](#page-8-4) TR-Glossary].

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-3"></span>[1] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

AUTOSAR\_CP\_SWS\_WatchdogDriver

required specification for Watchdog Interface.

<span id="page-8-8"></span>[6] General Requirements on SPAL

<span id="page-8-9"></span>[7] Specification of Watchdog Driver

<span id="page-8-2"></span>**3.2 Related specification**

also valid for Watchdog Interface.

<span id="page-8-4"></span>[2] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-8-5"></span>[3] General Specification of Basic Software Modules

<span id="page-8-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-8-7"></span>[5] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_RS\_MemoryHWAbstractionLayer

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-8-5), which is

Thus, the specification [\[3,](#page-8-5) SWS BSW General] shall be considered as additional and

9 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

10 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-10-0"></span>**5 Dependencies to other modules**

watchdog drivers below.

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-3"></span>**5.1.2 Version check**

<span id="page-10-2"></span>**5.1.1 Code file structure**

The Watchdog Interface is part of the ECU Abstraction Layer. It allows the upper layer, especially the watchdog manager, to uniformly access one or more watchdog drivers. The implementation of the Watchdog Interface therefore depends on the number of

For details refer to the chapter 5.1.6 "Code file structure" in [\[3,](#page-8-5) SWS BSW General].

For details refer to the chapter 5.1.8 "Version Check" in [\[3,](#page-8-5) SWS BSW General].

11 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-10"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-11-12"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-11-8"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-11-9"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-11-15"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-11-4"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-11-14"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

they require

<span id="page-11-6"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

modules

<span id="page-11-7"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-11-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-11"></span>**[SRS\_MemHwAb\_-**

<span id="page-11-13"></span>**[SRS\_MemHwAb\_-**

**14019]**

**14020]**

**14021]**

detecting an error

types

**Requirement Description Satisfied by**

Modules shall only import the necessary information

Modules shall use only AUTOSAR data types instead of native C data

Modules shall check passed API

<span id="page-11-5"></span><span id="page-11-2"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_WdgIf\\_00006\]](#page-13-5) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_WdgIf\\_00006\]](#page-13-5)

> Modules shall allow the enabling/ disabling of detection and reporting of

standard return type shall be defined

specifications shall specify at least in the description which other modules

<span id="page-11-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_WdgIf\\_00006\]](#page-13-5)

configuration and conditions for

configuration structure as single

The Memory Abstraction Interface shall provide uniform access to the API services of the underlying memory abstraction modules

The Memory Abstraction Interface shall allow the selection of an underlying memory abstraction module by using a device index

The Memory Abstraction Interface shall allow the pre-compile time configuration of the number of underlying memory abstraction

5

12 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

parameters for validity

development errors.

this document.

The following tables reference the requirements specified in [\[4,](#page-8-6) General Specification of Basic Software Modules], [\[5,](#page-8-7) Memory Hardware Abstraction Layer], [\[6,](#page-8-8) Requirements on SPAL] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by

[\[SWS\\_WdgIf\\_00041\]](#page-15-4)

[\[SWS\\_WdgIf\\_00013\]](#page-16-1)

[\[SWS\\_WdgIf\\_00028\]](#page-14-3)

[\[SWS\\_WdgIf\\_00028\]](#page-14-3)

[\[SWS\\_WdgIf\\_00046\]](#page-18-0)

[\[SWS\\_WdgIf\\_00006\]](#page-13-5)

[\[SWS\\_WdgIf\\_00006\]](#page-13-5)

[\[SWS\\_WdgIf\\_00006\]](#page-13-5)

[\[SWS\\_WdgIf\\_00018\]](#page-16-3)

[\[SWS\\_WdgIf\\_00047\]](#page-19-4) [\[SWS\\_WdgIf\\_00048\]](#page-20-2)

[\[SWS\\_WdgIf\\_00017\]](#page-16-2) [\[SWS\\_WdgIf\\_00026\]](#page-6-1)

[\[SWS\\_WdgIf\\_00019\]](#page-16-4) [\[SWS\\_WdgIf\\_00020\]](#page-17-1)

4

[\[SWS\\_WdgIf\\_00003\]](#page-13-6)

[\[SWS\\_WdgIf\\_00028\]](#page-14-3)

[\[SWS\\_WdgIf\\_00003\]](#page-13-6)

[\[SWS\\_WdgIf\\_00028\]](#page-14-3)

[\[SWS\\_WdgIf\\_00044\]](#page-18-3)

[\[SWS\\_WdgIf\\_00016\]](#page-16-5) [\[SWS\\_WdgIf\\_00042\]](#page-17-2) [\[SWS\\_WdgIf\\_00057\]](#page-17-3) [\[SWS\\_WdgIf\\_00061\]](#page-15-5)

[\[SWS\\_WdgIf\\_00017\]](#page-16-2) [\[SWS\\_WdgIf\\_00026\]](#page-6-1)

[\[SWS\\_WdgIf\\_00017\]](#page-16-2) [\[SWS\\_WdgIf\\_00026\]](#page-6-1)

**Requirement Description Satisfied by**

module

<span id="page-12-5"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

<span id="page-12-7"></span>**[SRS\_Wdg\_12018]** The watchdog driver shall provide a

mode

<span id="page-12-0"></span>**[SRS\_Wdg\_12165]** For an external watchdog driver the

<span id="page-12-1"></span>**[SRS\_Wdg\_12167]** The external watchdog driver shall

<span id="page-12-8"></span>**[SRS\_Wdg\_13500]** The watchdog driver shall provide a

condition

The Memory Abstraction Interface shall preserve the functionality of the underlying memory abstraction

The Memory Abstraction Interface shall only check those parameters that are used within the interface itself

The Memory Abstraction Interface shall preserve the timing behavior of the underlying memory abstraction

specific behavior after a development

service for selecting the watchdog

same requirements shall apply like for an internal watchdog driver

have a semantically identical API as an internal watchdog driver

service to set the watchdog trigger

<span id="page-12-4"></span>**[SWS\_BSW\_00212]** NULL pointer checking [\[SWS\\_WdgIf\\_00006\]](#page-13-5)

**Table 6.1: Requirements Tracing**

13 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

modules and their APIs

error detection

<span id="page-12-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-3"></span>**[SRS\_MemHwAb\_-**

**14022]**

**14023]**

**14024]**

<span id="page-13-1"></span>**7 Functional specification**

watchdog driver and watchdog hardware.c

<span id="page-13-3"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-13-7"></span><span id="page-13-4"></span>**7.2.1 Development Errors**

API service called with wrong device index

BSW modules.

d

c

parameter

*Upstream requirements:* [SRS\\_MemHwAb\\_14022,](#page-12-2) [SRS\\_MemHwAb\\_14024](#page-12-3)

dThe Watchdog Interface shall not add functionality to the watchdog drivers. Also the Watchdog Interface does not abstract from watchdog properties like toggle or window mode, timeout periods etc. that is it does not hide any features of the underlying

Section "Error Handling" of the document [\[4,](#page-8-6) General Specification of Basic Software Modules] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-13-5"></span><span id="page-13-0"></span>**[SWS\_WdgIf\_00006] Definiton of development errors in module WdgIf**

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-11-2) [SRS\\_BSW\\_00385,](#page-11-3) [SRS\\_BSW\\_00386,](#page-11-4) [SRS\\_BSW\\_-](#page-11-5)

*Type of error Related error code Error value*

14 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

NULL pointer checking WDGIF\_E\_PARAM\_POINTER 0x03

[00327,](#page-11-5) [SRS\\_BSW\\_00414,](#page-11-6) [SRS\\_BSW\\_00480,](#page-11-7) [SWS\\_BSW\\_00212](#page-12-4)

WDGIF\_E\_PARAM\_DEVICE 0x01

<span id="page-13-2"></span>**7.1 General behavior**

<span id="page-13-6"></span>**[SWS\_WdgIf\_00003]**

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-11-8) [SRS\\_BSW\\_00350,](#page-11-9) [SRS\\_SPAL\\_12448,](#page-12-5) [SRS\\_MemH-](#page-12-6)

dIf more than one watchdog driver is configured and the development error detection is enabled for this module, the parameter [DeviceIndex](#page-17-4) shall be checked for being an existing device within the module's services. Detected errors shall be reported to the Default Error Tracer (DET) with the error code [WDGIF\\_E\\_PARAM\\_DEVICE](#page-13-7) and the

15 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

[wAb\\_14023](#page-12-6)

<span id="page-14-3"></span>**[SWS\_WdgIf\_00028]**

<span id="page-14-0"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-14-1"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-14-2"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

called service shall not be executed.c

<span id="page-15-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-11-10)

*Module Header File Imported Type* Std Std\_Types.h [Std\\_ReturnType](#page-15-6)

<span id="page-15-7"></span><span id="page-15-6"></span>In this chapter all types included from the following modules are listed:

<span id="page-15-4"></span>**[SWS\_WdgIf\_00041] Definition of imported datatypes of module WdgIf**

Std\_Types.h [Std\\_VersionInfoType](#page-15-7)

Note: The implementer of the Watchdog Interface shall not change or extend the type

<span id="page-15-8"></span>WDGIF\_OFF\_MODE – In this mode, the watchdog driver is disabled

WDGIF\_SLOW\_MODE – In this mode, the watchdog driver is set up for

WDGIF\_FAST\_MODE – In this mode, the watchdog driver is set up for

16 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

(switched off).

a long timeout period (slow triggering).

a short timeout period (fast triggering).

definitions of the Watchdog Interface for a specific watchdog device or platform.

<span id="page-15-5"></span>**[SWS\_WdgIf\_00061] Definition of datatype WdgIf\_ModeType**

<span id="page-15-1"></span>**8.1 Imported types**

<span id="page-15-2"></span>**8.2 Type definitions**

<span id="page-15-3"></span>**8.2.1 [WdgIf\\_ModeType](#page-15-8)**

*Upstream requirements:* [SRS\\_Wdg\\_12018](#page-12-7)

*Description* Mode type of the WdgIf module

*Name* WdgIf\_ModeType *Kind* Enumeration

*Available via* WdgIf.h

d

c

d

c

*Range*

<span id="page-16-5"></span>**[SWS\_WdgIf\_00016]**

drivers configuration set.

<span id="page-16-2"></span>**[SWS\_WdgIf\_00017]**

<span id="page-16-3"></span>**[SWS\_WdgIf\_00018]**

<span id="page-16-1"></span>**[SWS\_WdgIf\_00013]**

<span id="page-16-4"></span>**[SWS\_WdgIf\_00019]**

sponding Watchdog Driver.c

[ceIndex](#page-17-4) shall be ignored.c

driverc

<span id="page-16-0"></span>**8.3 Function definitions**

*Upstream requirements:* [SRS\\_Wdg\\_12018](#page-12-7)

mode switching function ([Wdg\\_SetMode](#page-19-5)).c

*Upstream requirements:* [SRS\\_MemHwAb\\_14020](#page-11-11)

*Upstream requirements:* [SRS\\_BSW\\_00304](#page-11-12)

provide a zero-based consecutive index.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14021](#page-11-13)

#define WdgIf\_SetMode(DeviceIndex, WdgMode) \

Wdg\_SetMode(WdgMode)

dThe [WdgIf\\_ModeType](#page-15-8) values shall be passed as parameters to the watchdog drivers

Note: The hardware specific settings behind these modes are given in the watchdog

*Upstream requirements:* [SRS\\_Wdg\\_12165,](#page-12-0) [SRS\\_Wdg\\_12167,](#page-12-1) [SRS\\_MemHwAb\\_14019](#page-11-1)

dThe Watchdog Interface shall map the APIs specified in this chapter to the API of the underlying drivers. For functional behavior refer to the specification of the watchdog

dThe Watchdog Interface shall use the parameter [DeviceIndex](#page-17-4) for selection of watchdog drivers. If only one watchdog driver is configured, the parameter [Devi-](#page-17-4)

dThe data type for the watchdog device index shall be uint8. [DeviceIndex](#page-17-4) shall

dIf only one watchdog driver is configured, the Watchdog Interface shall cause no runtime overhead when mapping the Watchdog Interface API to the API of the corre-

17 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

Implementation hint: This could be done by using macros as for example

<span id="page-17-1"></span>**[SWS\_WdgIf\_00020]**

<span id="page-17-0"></span>**8.3.1 [WdgIf\\_SetMode](#page-17-5)**

d

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14021](#page-11-13)

dIf more than one watchdog driver is configured, the Watchdog Interface shall use

Implementation hint: One solution is to use tables of pointers to functions where the

Note: The service IDs are related to the service IDs of the watchdog driver specification

efficient mechanisms to map the API calls to the appropriate watchdog driver.c

parameter DeviceIndex is used as array index, for example

<span id="page-17-2"></span>**[SWS\_WdgIf\_00042] Definition of API function WdgIf\_SetMode**

<span id="page-17-5"></span>uint8 DeviceIndex, [WdgIf\\_ModeType](#page-15-8) WdgMode

*Parameters (in)* DeviceIndex Identifies the Watchdog Driver instance.

<span id="page-17-4"></span>WdgMode The watchdog driver mode (see Watchdog Driver).

*Description* Map the service WdgIf\_SetMode to the service Wdg\_SetMode of the corresponding Watchdog

d[WdgIf\\_SetMode](#page-17-5) shall return the value which it gets from the service [Wdg\\_SetMode](#page-19-5)

18 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

SetModeFctPtr[DeviceIndex](WdgMode)

#define WdgIf\_SetMode(DeviceIndex, WdgMode) \

[\[7\]](#page-8-9). For that reason, they may not start with 0.

*Upstream requirements:* [SRS\\_Wdg\\_12018](#page-12-7)

*Syntax* [Std\\_ReturnType](#page-15-6) WdgIf\_SetMode (

)

*Return value* [Std\\_ReturnType](#page-15-6) –

*Upstream requirements:* [SRS\\_Wdg\\_12018](#page-12-7)

of the corresponding Watchdog Driver.c

Driver.

*Service Name* WdgIf\_SetMode

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* WdgIf.h

<span id="page-17-3"></span>**[SWS\_WdgIf\_00057]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

Possible content of the return value is specified by the Watchdog Driver, see [\[7\]](#page-8-9).

<span id="page-18-3"></span>**[SWS\_WdgIf\_00044] Definition of API function WdgIf\_SetTriggerCondition**

<span id="page-18-1"></span>**8.3.2 [WdgIf\\_SetTriggerCondition](#page-18-4)**

*Upstream requirements:* [SRS\\_Wdg\\_13500](#page-12-8)

*Service Name* WdgIf\_SetTriggerCondition

)

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WdgIf.h

<span id="page-18-2"></span>**8.3.3 [WdgIf\\_GetVersionInfo](#page-18-5)**

*Upstream requirements:* [SRS\\_BSW\\_00357](#page-11-14)

*Syntax* void WdgIf\_GetVersionInfo (

)

*Service Name* WdgIf\_GetVersionInfo

*Service ID [hex]* 0x03

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void WdgIf\_SetTriggerCondition (

<span id="page-18-4"></span>uint8 DeviceIndex, uint16 Timeout

*Parameters (in)* DeviceIndex Identifies the Watchdog Driver instance.

corresponding Watchdog Driver.

*Description* Map the service WdgIf\_SetTriggerCondition to the service Wdg\_SetTriggerCondition of the

<span id="page-18-0"></span>**[SWS\_WdgIf\_00046] Definition of API function WdgIf\_GetVersionInfo**

<span id="page-18-5"></span>[Std\\_VersionInfoType\\*](#page-15-7) VersionInfoPtr

5

19 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

Timeout Timeout value (milliseconds) for setting the trigger counter.

d

c

d

4 *Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

*Return value* None

*Available via* WdgIf.h

<span id="page-19-0"></span>**8.4 Callback notifications**

<span id="page-19-1"></span>**8.5 Scheduled functions**

<span id="page-19-2"></span>**8.6 Expected interfaces**

<span id="page-19-3"></span>**8.6.1 Mandatory interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-11-15)

*API Function Header File Description*

<span id="page-19-6"></span><span id="page-19-5"></span>the module.

**If**

d

c

c

*Description* Returns the version information.

This module does not provide any callback functions.

This module does not need any scheduled functions.

In this chapter all interfaces required from other modules are listed.

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-19-4"></span>**[SWS\_WdgIf\_00047] Definition of mandatory interfaces required by module Wdg**

[Wdg\\_SetMode](#page-19-5) Wdg.h Switches the watchdog into the mode Mode. [Wdg\\_SetTriggerCondition](#page-19-6) Wdg.h Sets the timeout value for the trigger counter.

20 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-20-2"></span>**[SWS\_WdgIf\_00048] Definition of optional interfaces requested by module Wdg**

21 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

[Det\\_ReportError](#page-20-3) Det.h Service to report development errors.

<span id="page-20-0"></span>**8.6.2 Optional interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-11-15)

<span id="page-20-1"></span>**8.6.3 Configurable interfaces**

*API Function Header File Description*

There are no configurable interfaces for this module.

<span id="page-20-3"></span>of the module.

**If**

d

c

<span id="page-21-0"></span>**9 Sequence diagrams**

Refer to specification of watchdog driver [\[7\]](#page-8-9).

22 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

WdgIfDevErrorDetect: EcucBooleanParamDef defaultValue = false

WdgIfDeviceIndex: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 255

+destination

+parameter

+reference

+parameter

+parameter

+parameter

WdgIfDriverRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgGeneral: EcucParamConfContainerDef

WdgIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

<span id="page-22-0"></span>**10 Configuration specification**

<span id="page-22-1"></span>**10.1 How to read this chapter**

SWS BSW General].

WdgIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

WdgIf.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-22-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-22-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3,](#page-8-5)

The following chapters summarize all configuration parameters. The detailed meanings

WdgIfGeneral: EcucParamConfContainerDef

WdgIfDevice: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> WdgIndex: EcucIntegerParamDef symbolicNameValue = true

**Figure 10.1: Watchdog Interface configuration**

23 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

min = 0 max = 255

intend to leave Chapter [10.1](#page-22-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-25-0) specifies published information of the module WdgIf.

<span id="page-22-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-13-1) and Chapter [8.](#page-15-0)

+container

+container

<span id="page-23-2"></span>Watchdog device in case multiple Watchdog drivers are

<span id="page-23-0"></span>**10.2.1 [WdgIf](#page-23-2)**

**Included Containers**

<span id="page-23-1"></span>**10.2.2 [WdgIfGeneral](#page-23-3)**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** WdgIfGeneral **Parent Container** [WdgIf](#page-23-2)

c

**Module Name** WdgIf

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**[ECUC\_WdgIf\_00033] Definition of EcucModuleDef WdgIf** d

**Description** Configuration of the WdgIf (Watchdog Interface) module.

[WdgIfDevice](#page-24-1) 1..\* It contains the information for the selection of a particular

[WdgIfGeneral](#page-23-3) 1 This container collects all generic watchdog interface

connected.

<span id="page-23-3"></span>parameters.

**[ECUC\_WdgIf\_00001] Definition of EcucParamConfContainerDef WdgIfGeneral** d

24 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

**Description** This container collects all generic watchdog interface parameters.

[WdgIfDevErrorDetect](#page-24-2) 1 [\[ECUC\\_WdgIf\\_00005\]](#page-24-3) [WdgIfVersionInfoApi](#page-24-4) 1 [\[ECUC\\_WdgIf\\_00003\]](#page-24-5)

**Parameter Name Multiplicity ECUC ID**

<span id="page-24-3"></span>**[ECUC\_WdgIf\_00005] Definition of EcucBooleanParamDef WdgIfDevErrorDetect**

<span id="page-24-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-24-5"></span>**[ECUC\_WdgIf\_00003] Definition of EcucBooleanParamDef WdgIfVersionInfoApi**

**Description** Pre-processor switch to enable / disable the service returning the version information.

**Link time** –

<span id="page-24-1"></span>**Post-build time** –

**[ECUC\_WdgIf\_00002] Definition of EcucParamConfContainerDef WdgIfDevice** d

**Description** It contains the information for the selection of a particular Watchdog device in case multiple Watchdog drivers are connected.

25 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

**Pre-compile time** X All Variants

<span id="page-24-4"></span>true: Version information service enabled false: Version information service disabled

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

d

c

d

c

**Parameter Name** WdgIfDevErrorDetect **Parent Container** [WdgIfGeneral](#page-23-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WdgIfVersionInfoApi **Parent Container** [WdgIfGeneral](#page-23-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-24-0"></span>**10.2.3 [WdgIfDevice](#page-24-1)**

**Configuration Parameters**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** WdgIfDevice **Parent Container** [WdgIf](#page-23-2)

**Included Parameters**

**No Included Containers**

**Parameter Name** WdgIfDeviceIndex **Parent Container** [WdgIfDevice](#page-24-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** WdgIfDriverRef **Parent Container** [WdgIfDevice](#page-24-1)

**Type** Symbolic name reference to WdgGeneral

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-25-0"></span>**10.3 Published Information**

c

c

c

**Parameter Name Multiplicity ECUC ID**

<span id="page-25-1"></span>manager.

[WdgIfDeviceIndex](#page-25-1) 1 [\[ECUC\\_WdgIf\\_00006\]](#page-25-2) [WdgIfDriverRef](#page-25-3) 1 [\[ECUC\\_WdgIf\\_00007\]](#page-25-4)

<span id="page-25-2"></span>**[ECUC\_WdgIf\_00006] Definition of EcucIntegerParamDef WdgIfDeviceIndex** d

**Description** Represents the watchdog interface ID so that it can be referenced by the watchdog

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-25-4"></span>**[ECUC\_WdgIf\_00007] Definition of EcucReferenceDef WdgIfDriverRef** d

**Description** Reference to the watchdog drivers that are controlled by the watchdog interface.

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-8-5) SWS BSW General].

26 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-25-3"></span>**Pre-compile time** X All Variants

<span id="page-26-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00004, SRS\_BSW\_00101, SRS\_BSW\_00159, SRS\_BSW\_-

27 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

00492, SRS\_BSW\_00493

dThese requirements are not applicable to this specification.c

00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00344, SRS\_BSW\_- 00345, SRS\_BSW\_00369, SRS\_BSW\_00375, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_- 00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_- 00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_- 00406, SRS\_BSW\_00407, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_- 00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_- 00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00450, SRS\_BSW\_00451, SRS\_BSW\_- 00452, SRS\_BSW\_00458, SRS\_BSW\_00461, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_- 00471, SRS\_BSW\_00472, SRS\_BSW\_00478, SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_BSW\_-

**[SWS\_WdgIf\_NA\_00999]**

<span id="page-27-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-27-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-27-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-27-4"></span>**B.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-27-1"></span>**B.1 Traceable item history of this document according to AU-**

28 of 28 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface