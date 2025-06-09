**Document Title** Specification of Watchdog

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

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

• No content changes

• Editorial changes

• Editorial changes

error sections

• Corrected error codes

• Corrected uptrace of [\[SWS\\_WdgIf\\_00046\]](#page-18-0)

• Header File cleanup

• Editorial changes

published

5

1 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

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

development errors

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

4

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

2 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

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

3 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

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

[8.3 Function definitions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 8.3.1 [WdgIf\\_SetMode](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 8.3.2 [WdgIf\\_SetTriggerCondition](#page-17-0) . . . . . . . . . . . . . . . . 18 8.3.3 [WdgIf\\_GetVersionInfo](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19

[8.4 Callback notifications](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.5 Scheduled functions](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.6 Expected interfaces](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.6.1 Mandatory interfaces](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . 19 [8.6.2 Optional interfaces](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.6.3 Configurable interfaces](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . 20

[9 Sequence diagrams](#page-20-0) 21

5 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

[7.1 General behavior](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Error Classification](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.1 Development Errors](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.2 Runtime Errors](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.3 Transient Faults](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.4 Production Errors](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.5 Extended Production Errors](#page-14-3) . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Version check](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[10 Configuration specification](#page-21-0) 22

[10.1 How to read this chapter](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [10.2 Containers and configuration parameters](#page-21-2) . . . . . . . . . . . . . . . . . . 22 10.2.1 [WdgIf](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 10.2.2 [WdgIfGeneral](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 10.2.3 [WdgIfDevice](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[10.3 Published Information](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[A Not applicable requirements](#page-25-0) 26

6 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-6-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module Watchdog Interface.

and functionality of the underlying driver.

This specification describes the functionality, API and the configuration of the AU-

In case of more than one watchdog device and watchdog driver (e.g. both an internal software watchdog and an external hardware watchdog) being used on an ECU, this module allows the watchdog manager (or any other client of the watchdog) to select the correct watchdog driver – and thus the watchdog device – while retaining the API

<span id="page-6-1"></span>**[SWS\_WdgIf\_00026]** dThe Watchdog Interface provides uniform access to services of the underlying watchdog drivers like mode switching and setting trigger conditionsc

7 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

The Watchdog Interface is part of the Onboard Device Abstraction Layer [\[1\]](#page-8-3).

*[\(SRS\\_Wdg\\_12165,](#page-12-0) [SRS\\_Wdg\\_12167,](#page-12-1) [SRS\\_MemHwAb\\_14019\)](#page-11-1)*

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

Note: For this module there are no local acronyms and abbreviations. All used

8 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

acronyms and abbreviations should be contained in the [\[2,](#page-8-4) TR-Glossary].

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-3"></span>[1] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-8"></span>[6] General Requirements on SPAL

<span id="page-8-9"></span>[7] Specification of Watchdog Driver

<span id="page-8-2"></span>**3.2 Related specification**

also valid for Watchdog Interface.

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SRS\_SPALGeneral

required specification for Watchdog Interface.

AUTOSAR\_CP\_SWS\_WatchdogDriver

<span id="page-8-4"></span>[2] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-8-5"></span>[3] General Specification of Basic Software Modules

<span id="page-8-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-8-7"></span>[5] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-8-5), which is

Thus, the specification [\[3,](#page-8-5) SWS BSW General] shall be considered as additional and

9 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

10 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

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

11 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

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

<span id="page-11-5"></span><span id="page-11-2"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_WdgIf\\_00006\]](#page-13-6) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_WdgIf\\_00006\]](#page-13-6)

> Modules shall allow the enabling/ disabling of detection and reporting of

standard return type shall be defined

specifications shall specify at least in the description which other modules

<span id="page-11-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_WdgIf\\_00006\]](#page-13-6)

configuration and conditions for

configuration structure as single

The Memory Abstraction Interface shall provide uniform access to the API services of the underlying memory abstraction modules

The Memory Abstraction Interface shall allow the selection of an underlying memory abstraction module by using a device index

The Memory Abstraction Interface shall allow the pre-compile time configuration of the number of underlying memory abstraction

5

12 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

parameters for validity

development errors.

this document.

The following tables reference the requirements specified in [\[4,](#page-8-6) General Specification of Basic Software Modules], [\[5,](#page-8-7) Memory Hardware Abstraction Layer], [\[6,](#page-8-8) Requirements on SPAL] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by

[\[SWS\\_WdgIf\\_00041\]](#page-15-4)

[\[SWS\\_WdgIf\\_00013\]](#page-16-2)

[\[SWS\\_WdgIf\\_00028\]](#page-13-5)

[\[SWS\\_WdgIf\\_00028\]](#page-13-5)

[\[SWS\\_WdgIf\\_00046\]](#page-18-0)

[\[SWS\\_WdgIf\\_00006\]](#page-13-6)

[\[SWS\\_WdgIf\\_00006\]](#page-13-6)

[\[SWS\\_WdgIf\\_00006\]](#page-13-6)

[\[SWS\\_WdgIf\\_00018\]](#page-16-4)

[\[SWS\\_WdgIf\\_00047\]](#page-19-2) [\[SWS\\_WdgIf\\_00048\]](#page-19-3)

[\[SWS\\_WdgIf\\_00017\]](#page-16-3) [\[SWS\\_WdgIf\\_00026\]](#page-6-1)

[\[SWS\\_WdgIf\\_00019\]](#page-16-5) [\[SWS\\_WdgIf\\_00020\]](#page-16-6)

4

[\[SWS\\_WdgIf\\_00003\]](#page-13-7)

[\[SWS\\_WdgIf\\_00028\]](#page-13-5)

[\[SWS\\_WdgIf\\_00003\]](#page-13-7)

[\[SWS\\_WdgIf\\_00028\]](#page-13-5)

[\[SWS\\_WdgIf\\_00044\]](#page-17-2)

[\[SWS\\_WdgIf\\_00016\]](#page-15-5) [\[SWS\\_WdgIf\\_00042\]](#page-16-7) [\[SWS\\_WdgIf\\_00057\]](#page-17-1) [\[SWS\\_WdgIf\\_00061\]](#page-15-6)

[\[SWS\\_WdgIf\\_00017\]](#page-16-3) [\[SWS\\_WdgIf\\_00026\]](#page-6-1)

[\[SWS\\_WdgIf\\_00017\]](#page-16-3) [\[SWS\\_WdgIf\\_00026\]](#page-6-1)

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

<span id="page-12-4"></span>**[SWS\_BSW\_00212]** NULL pointer checking [\[SWS\\_WdgIf\\_00006\]](#page-13-6)

**Table 6.1: RequirementsTracing**

13 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

modules and their APIs

error detection

<span id="page-12-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-3"></span>**[SRS\_MemHwAb\_-**

**14022]**

**14023]**

**14024]**

<span id="page-13-1"></span>**7 Functional specification**

<span id="page-13-7"></span>**[SWS\_WdgIf\_00003]** dThe Watchdog Interface shall not add functionality to the watchdog drivers. Also the Watchdog Interface does not abstract from watchdog properties like toggle or window mode, timeout periods etc. that is it does not hide any features of the underlying watchdog driver and watchdog hardware.c*[\(SRS\\_MemHwAb\\_14022,](#page-12-2)*

Section "Error Handling" of the document [\[4,](#page-8-6) General Specification of Basic Software Modules] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-13-6"></span><span id="page-13-0"></span>**[SWS\_WdgIf\_00006] Definiton of development errors in module WdgIf** d

NULL pointer checking WDGIF\_E\_PARAM\_POINTER 0x03

*[SRS\\_BSW\\_00414,](#page-11-6) [SRS\\_BSW\\_00480,](#page-11-7) [SWS\\_BSW\\_00212\)](#page-12-4)*

*[SRS\\_BSW\\_00350,](#page-11-9) [SRS\\_SPAL\\_12448,](#page-12-5) [SRS\\_MemHwAb\\_14023\)](#page-12-6)*

*Type of error Related error code Error value*

c*[\(SRS\\_BSW\\_00337,](#page-11-2) [SRS\\_BSW\\_00385,](#page-11-3) [SRS\\_BSW\\_00386,](#page-11-4) [SRS\\_BSW\\_00327,](#page-11-5)*

<span id="page-13-5"></span>**[SWS\_WdgIf\_00028]** dIf more than one watchdog driver is configured and the development error detection is enabled for this module, the parameter [DeviceIndex](#page-17-3) shall be checked for being an existing device within the module's services. Detected errors shall be reported to the Default Error Tracer (DET) with the error code [WDGIF\\_-](#page-13-8) [E\\_PARAM\\_DEVICE](#page-13-8) and the called service shall not be executed.c*[\(SRS\\_BSW\\_00323,](#page-11-8)*

14 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

WDGIF\_E\_PARAM\_DEVICE 0x01

<span id="page-13-2"></span>**7.1 General behavior**

*[SRS\\_MemHwAb\\_14024\)](#page-12-3)*

BSW modules.

parameter

<span id="page-13-3"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-13-8"></span><span id="page-13-4"></span>**7.2.1 Development Errors**

API service called with wrong device index

<span id="page-14-0"></span>**7.2.2 Runtime Errors**

<span id="page-14-1"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-14-2"></span>**7.2.4 Production Errors**

There are no production errors.

<span id="page-14-3"></span>**7.2.5 Extended Production Errors**

There are no extended production errors.

15 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-15-0"></span>**8 API specification**

<span id="page-15-8"></span><span id="page-15-7"></span>In this chapter all types included from the following modules are listed:

*Module Header File Imported Type* Std Std\_Types.h [Std\\_ReturnType](#page-15-7)

<span id="page-15-4"></span>**[SWS\_WdgIf\_00041] Definition of imported datatypes of module WdgIf** d

Std\_Types.h [Std\\_VersionInfoType](#page-15-8)

Note: The implementer of the Watchdog Interface shall not change or extend the type

<span id="page-15-5"></span>**[SWS\_WdgIf\_00016]** dThe [WdgIf\\_ModeType](#page-15-9) values shall be passed as parameters to the watchdog drivers mode switching function ([Wdg\\_SetMode](#page-18-6)).c*[\(SRS\\_Wdg\\_12018\)](#page-12-7)*

Note: The hardware specific settings behind these modes are given in the watchdog

16 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-15-9"></span>WDGIF\_OFF\_MODE – In this mode, the watchdog driver is disabled

WDGIF\_SLOW\_MODE – In this mode, the watchdog driver is set up for

WDGIF\_FAST\_MODE – In this mode, the watchdog driver is set up for

(switched off).

a long timeout period (slow triggering).

a short timeout period (fast triggering).

definitions of the Watchdog Interface for a specific watchdog device or platform.

<span id="page-15-6"></span>**[SWS\_WdgIf\_00061] Definition of datatype WdgIf\_ModeType** d

<span id="page-15-1"></span>**8.1 Imported types**

c*[\(SRS\\_BSW\\_00301\)](#page-11-10)*

<span id="page-15-2"></span>**8.2 Type definitions**

<span id="page-15-3"></span>**8.2.1 [WdgIf\\_ModeType](#page-15-9)**

*Available via* WdgIf.h

drivers configuration set.

c*[\(SRS\\_Wdg\\_12018\)](#page-12-7)*

*Range*

*Name* WdgIf\_ModeType *Kind* Enumeration

*Description* Mode type of the WdgIf module

<span id="page-16-0"></span>**8.3 Function definitions**

*[wAb\\_14019\)](#page-11-1)*

<span id="page-16-3"></span>**[SWS\_WdgIf\_00017]** dThe Watchdog Interface shall map the APIs specified in this chapter to the API of the underlying drivers. For functional behavior refer to the specification of the watchdog driverc*[\(SRS\\_Wdg\\_12165,](#page-12-0) [SRS\\_Wdg\\_12167,](#page-12-1) [SRS\\_MemH-](#page-11-1)*

<span id="page-16-4"></span>**[SWS\_WdgIf\_00018]** dThe Watchdog Interface shall use the parameter [DeviceIn](#page-17-3)[dex](#page-17-3) for selection of watchdog drivers. If only one watchdog driver is configured, the

<span id="page-16-2"></span>**[SWS\_WdgIf\_00013]** dThe data type for the watchdog device index shall be uint8. [DeviceIndex](#page-17-3) shall provide a zero-based consecutive index.c*[\(SRS\\_BSW\\_00304\)](#page-11-12)*

<span id="page-16-5"></span>**[SWS\_WdgIf\_00019]** dIf only one watchdog driver is configured, the Watchdog Interface shall cause no runtime overhead when mapping the Watchdog Interface API to

<span id="page-16-6"></span>**[SWS\_WdgIf\_00020]** dIf more than one watchdog driver is configured, the Watchdog Interface shall use efficient mechanisms to map the API calls to the appropriate watch-

Implementation hint: One solution is to use tables of pointers to functions where the

Note: The service IDs are related to the service IDs of the watchdog driver specification

5

17 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

parameter [DeviceIndex](#page-17-3) shall be ignored.c*[\(SRS\\_MemHwAb\\_14020\)](#page-11-11)*

the API of the corresponding Watchdog Driver.c*[\(SRS\\_MemHwAb\\_14021\)](#page-11-13)*

Implementation hint: This could be done by using macros as for example

#define WdgIf\_SetMode(DeviceIndex, WdgMode) \

#define WdgIf\_SetMode(DeviceIndex, WdgMode) \

[\[7\]](#page-8-9). For that reason, they may not start with 0.

*Syntax* [Std\\_ReturnType](#page-15-7) WdgIf\_SetMode (

)

<span id="page-16-1"></span>**8.3.1 [WdgIf\\_SetMode](#page-16-8)**

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WdgIf\_SetMode

parameter DeviceIndex is used as array index, for example

<span id="page-16-7"></span>**[SWS\_WdgIf\_00042] Definition of API function WdgIf\_SetMode** d

<span id="page-16-8"></span>uint8 DeviceIndex, [WdgIf\\_ModeType](#page-15-9) WdgMode

SetModeFctPtr[DeviceIndex](WdgMode)

Wdg\_SetMode(WdgMode)

dog driver.c*[\(SRS\\_MemHwAb\\_14021\)](#page-11-13)*

4

*Description* Map the service WdgIf\_SetMode to the service Wdg\_SetMode of the corresponding Watchdog

<span id="page-17-1"></span>**[SWS\_WdgIf\_00057]** d[WdgIf\\_SetMode](#page-16-8) shall return the value which it gets from the service [Wdg\\_SetMode](#page-18-6) of the corresponding Watchdog Driver.c*[\(SRS\\_Wdg\\_12018\)](#page-12-7)*

Possible content of the return value is specified by the Watchdog Driver, see [\[7\]](#page-8-9).

<span id="page-17-2"></span>**[SWS\_WdgIf\_00044] Definition of API function WdgIf\_SetTriggerCondition** d

*Description* Map the service WdgIf\_SetTriggerCondition to the service Wdg\_SetTriggerCondition of the

18 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

Timeout Timeout value (milliseconds) for setting the trigger counter.

<span id="page-17-3"></span>WdgMode The watchdog driver mode (see Watchdog Driver).

*Parameters (in)* DeviceIndex Identifies the Watchdog Driver instance.

*Parameters (inout)* None *Parameters (out)* None

*Available via* WdgIf.h

c*[\(SRS\\_Wdg\\_12018\)](#page-12-7)*

*Return value* [Std\\_ReturnType](#page-15-7) –

<span id="page-17-0"></span>**8.3.2 [WdgIf\\_SetTriggerCondition](#page-17-4)**

*Service Name* WdgIf\_SetTriggerCondition

)

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WdgIf.h

c*[\(SRS\\_Wdg\\_13500\)](#page-12-8)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void WdgIf\_SetTriggerCondition (

<span id="page-17-4"></span>uint8 DeviceIndex, uint16 Timeout

*Parameters (in)* DeviceIndex Identifies the Watchdog Driver instance.

corresponding Watchdog Driver.

Driver.

<span id="page-18-1"></span>**8.3.3 [WdgIf\\_GetVersionInfo](#page-18-7)**

*Service Name* WdgIf\_GetVersionInfo

*Service ID [hex]* 0x03

*Return value* None

*Available via* WdgIf.h

<span id="page-18-2"></span>**8.4 Callback notifications**

<span id="page-18-3"></span>**8.5 Scheduled functions**

<span id="page-18-4"></span>**8.6 Expected interfaces**

<span id="page-18-5"></span>**8.6.1 Mandatory interfaces**

<span id="page-18-8"></span><span id="page-18-6"></span>the module.

c*[\(SRS\\_BSW\\_00357\)](#page-11-14)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void WdgIf\_GetVersionInfo (

)

*Description* Returns the version information.

This module does not provide any callback functions.

This module does not need any scheduled functions.

In this chapter all interfaces required from other modules are listed.

This chapter defines all interfaces which are required to fulfill the core functionality of

19 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-18-0"></span>**[SWS\_WdgIf\_00046] Definition of API function WdgIf\_GetVersionInfo** d

<span id="page-18-7"></span>[Std\\_VersionInfoType\\*](#page-15-8) VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

<span id="page-19-2"></span>**[SWS\_WdgIf\_00047] Definition of mandatory interfaces in module WdgIf** d

[Wdg\\_SetMode](#page-18-6) Wdg.h Switches the watchdog into the mode Mode. [Wdg\\_SetTriggerCondition](#page-18-8) Wdg.h Sets the timeout value for the trigger counter.

This chapter defines all interfaces which are required to fulfill an optional functionality

20 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

<span id="page-19-3"></span>**[SWS\_WdgIf\_00048] Definition of optional interfaces in module WdgIf** d

[Det\\_ReportError](#page-19-4) Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

There are no configurable interfaces for this module.

c*[\(SRS\\_BSW\\_00384\)](#page-11-15)*

c*[\(SRS\\_BSW\\_00384\)](#page-11-15)*

<span id="page-19-1"></span>**8.6.3 Configurable interfaces**

<span id="page-19-4"></span>of the module.

<span id="page-19-0"></span>**8.6.2 Optional interfaces**

<span id="page-20-0"></span>**9 Sequence diagrams**

Refer to specification of watchdog driver [\[7\]](#page-8-9).

21 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

WdgIfDevErrorDetect: EcucBooleanParamDef defaultValue = false

WdgIfDeviceIndex: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 255

+destination

+parameter

+parameter

+parameter

+reference

+parameter

WdgIfDriverRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgGeneral: EcucParamConfContainerDef

WdgIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

<span id="page-21-0"></span>**10 Configuration specification**

<span id="page-21-1"></span>**10.1 How to read this chapter**

SWS BSW General].

WdgIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

WdgIf.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-21-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-21-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3,](#page-8-5)

The following chapters summarize all configuration parameters. The detailed meanings

WdgIfGeneral: EcucParamConfContainerDef

WdgIfDevice: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> WdgIndex: EcucIntegerParamDef symbolicNameValue = true

**Figure 10.1: Watchdog Interface configuration**

22 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

min = 0 max = 255

intend to leave Chapter [10.1](#page-21-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-24-0) specifies published information of the module WdgIf.

<span id="page-21-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-13-1) and Chapter [8.](#page-15-0)

+container

+container

<span id="page-22-2"></span>Watchdog device in case multiple Watchdog drivers are

<span id="page-22-0"></span>**10.2.1 [WdgIf](#page-22-2)**

**Included Containers**

<span id="page-22-1"></span>**10.2.2 [WdgIfGeneral](#page-22-3)**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WdgIf\_00033]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**SWS Item [ECUC\_WdgIf\_00001]**

**SWS Item [ECUC\_WdgIf\_00005] Parameter Name** WdgIfDevErrorDetect **Parent Container** [WdgIfGeneral](#page-22-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WdgIf\_00003] Parameter Name** WdgIfVersionInfoApi **Parent Container** [WdgIfGeneral](#page-22-3)

**Container Name** WdgIfGeneral **Parent Container** [WdgIf](#page-22-2)

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the WdgIf (Watchdog Interface) module.

[WdgIfDevice](#page-23-1) 1..\* It contains the information for the selection of a particular

[WdgIfGeneral](#page-22-3) 1 This container collects all generic watchdog interface

**Description** This container collects all generic watchdog interface parameters.

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Pre-processor switch to enable / disable the service returning the version information.

5

23 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

true: Version information service enabled false: Version information service disabled

**Pre-compile time** X All Variants

connected.

<span id="page-22-3"></span>parameters.

**Module Name** WdgIf

**Post-Build Variant Support** false

4

**Link time** –

**Post-build time** –

**Description** It contains the information for the selection of a particular Watchdog device in case multiple Watchdog drivers are connected.

**Description** Represents the watchdog interface ID so that it can be referenced by the watchdog

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the watchdog drivers that are controlled by the watchdog interface.

**Link time** –

**Post-build time** –

5

24 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WdgIf\_00002]**

**SWS Item [ECUC\_WdgIf\_00006] Parameter Name** WdgIfDeviceIndex **Parent Container** [WdgIfDevice](#page-23-1)

<span id="page-23-1"></span>manager.

**Container Name** WdgIfDevice **Parent Container** [WdgIf](#page-22-2)

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

<span id="page-23-0"></span>**10.2.3 [WdgIfDevice](#page-23-1)**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**SWS Item [ECUC\_WdgIf\_00007] Parameter Name** WdgIfDriverRef **Parent Container** [WdgIfDevice](#page-23-1)

**Type** Symbolic name reference to WdgGeneral

4

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-8-5) SWS BSW General].

25 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface

**Scope / Dependency** scope: local

<span id="page-24-0"></span>**10.3 Published Information**

**No Included Containers**

<span id="page-25-0"></span>**A Not applicable requirements**

*BSW\_00493, SRS\_BSW\_00494)*

**[SWS\_WdgIf\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00003, SRS\_BSW\_00004, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00101, SRS\_- BSW\_00159, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_- BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_- BSW\_00171, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00302, SRS\_- BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_- BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_- BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_- BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_- BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_- BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00345, SRS\_- BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00351, SRS\_- BSW\_00353, SRS\_BSW\_00358, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_- BSW\_00369, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_- BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_- BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_- BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_- BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_- BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_- BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00407, SRS\_- BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_- BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_- BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_- BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_- BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_- BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_- BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_- BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_- BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_- BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_- BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_- BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_- BSW\_00473, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_- BSW\_00481, SRS\_BSW\_00482, SRS\_BSW\_00483, SRS\_BSW\_00484, SRS\_- BSW\_00485, SRS\_BSW\_00486, SRS\_BSW\_00487, SRS\_BSW\_00488, SRS\_- BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_BSW\_00492, SRS\_-*

26 of 26 Document ID 41: AUTOSAR\_CP\_SWS\_WatchdogInterface