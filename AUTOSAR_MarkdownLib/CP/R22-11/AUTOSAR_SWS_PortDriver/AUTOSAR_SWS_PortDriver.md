**Document Title** Specification of Port Driver

**Document Change History**

• Proper implementation of TPS\_STDT\_00042

[SWS\_Port\_00073] and corresponding notes

• Added Enum values for

• Editorial changes

Final to published

DEM

1 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

• Removed [SWS\_Port\_00072] and

[Port\\_PinDirectionType](#page-24-0)

• MCAL Multicore Distribution • Changed Document Status from

• MCAL Multicore Distribution (Draft)

• minor corrections / clarifications /

• Removed remaining references to

• Removed section "Variants"

editorial changes; For details please refer to the ChangeDocumentation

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

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 40

• Rephrased [\[SWS\\_Port\\_00077\]](#page-22-0),

• Editorial changes on Chapter 7 • Remove [SWS\_Port\_0105]

by PORT\_E\_INIT\_FAILED

• Removed chapter(s) on change

• PORT\_E\_UNINIT removed from

• Header file structure: MemMap.h changed to Port\_MemMap.h and

• Changed scope of configuration

• Removal of specification items covered by the new SWS BSW

• Removed Port132 and updated

[\[SWS\\_Port\\_00075\]](#page-20-0) • Removed Port210 • Added Chapter 12

• Rephrased [SWS\_Port\_00114] and

• A lot of requirements are changed to make them atomic or /and more clear. No technical content changes. Look Chapter 14 for the complete

• Debugging Concept Inserted. • Insertion of the new configuration parameter to enable or disable the mode of the port pins at run time. • Checking of Port\_GetVersionInfo.

• Legal disclaimer revised

parameters from "module" to "local"

Port\_GetVersionInfo API

• Editorial changes

• Editorial changes

documentation

EcuM.h removed

General • Formal rework

Figure 1

list.

2 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

• Replace PORT\_E\_PARAM\_CONFIG

[\[SWS\\_Port\\_00087\]](#page-22-1), [\[SWS\\_Port\\_00087\]](#page-22-1), [\[SWS\\_Port\\_00223\]](#page-29-0)

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

• Updated document to new SWS macros and updated links to

• Update to Chapter 10 configuration.

• Development errors and error codes

• Rewording of requirements (as part

• Renaming of configuration parameter (PORT\_PIN\_DIRECTION\_CHANG

PORT\_SEP\_PIN\_DIRECTION\_API)

wording improvements, alignment of

of the SWS Improvements)

• Technical Office Improvements:

• Document meta information

• Small layout adaptations made

ES\_ALLOWED ->

API description.

extended

3 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

• Inclusion of Port Container • Inclusion of new SRS general

• Removal of redundant function: Dem\_ReportErrorEvent()

generated content

Administration • Legal disclaimer revised

Administration • Table formatting corrected

added

requirements

2009-02-04 3.1.2 AUTOSAR CM

2009-07-24 3.1.3 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

Administration

• New API introduced: [Port\\_SetPinMode](#page-29-1)

• New Module type definition: [Port\\_PinModeType](#page-24-1)

• Rewording of requirement [SWS\_Port\_00105].

requirements matrix. • Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

Template.

partly

Administration • Initial Release

4 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

PORT119 and PORT026 in

• Document structure adapted to common Release 2.0 SWS

• Major changes in chapter 10 • Structure of document changed

• Other changes see chapter 11

new file structure information • Inclusion of new pre-processor switch PortSetPinModeApi • New configurable parameter introduced: PortPinInitialMode

• Updated to section 5.1.2: Inclusion of

• Removal of redundant requirements

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements traceability](#page-13-0) 14

[7 Functional specification](#page-19-0) 20

[7.1 General Behaviour](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.1 Background & Rationale](#page-19-2) . . . . . . . . . . . . . . . . . . . . 20 [7.1.2 Requirements](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.2.1 Configuration of Port Pin Properties](#page-19-4) . . . . . . . . . 20 [7.1.2.2 Switch port pin direction](#page-20-1) . . . . . . . . . . . . . . . . 21 [7.1.2.3 Refresh port direction](#page-20-2) . . . . . . . . . . . . . . . . . 21 [7.1.2.4 Configuration of unused Ports and Port Pins](#page-20-3) . . . . . 21 [7.1.2.5 Configuration of symbolic names](#page-20-4) . . . . . . . . . . . 21 [7.1.2.6 Atomicity of port access](#page-20-5) . . . . . . . . . . . . . . . . 21 [7.1.3 Version Check](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3.1 Background and Rationale](#page-21-1) . . . . . . . . . . . . . . . 22 [7.1.3.2 Requirements](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . 22

[7.2 Error classification](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.1 Runtime Errors](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.2 Transient Faults](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.3 Production Errors](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.4 Extended Production Errors](#page-22-4) . . . . . . . . . . . . . . . . . . . 23 [7.3 API Parameter checking](#page-22-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[8 API specification](#page-23-0) 24

6 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

[8.1 Imported types](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2 Type definitions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.1 Port\\_ConfigType](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.2 Port\\_PinType](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.3 Port\\_PinDirectionType](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . 25

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Related standards and norms](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Related specification](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.2.4 Port\\_PinModeType](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3 Function definitions](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.1 Port\\_Init](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.2 Port\\_SetPinDirection](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.3 Port\\_RefreshPortDirection](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [8.3.4 Port\\_GetVersionInfo](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.5 Port\\_SetPinMode](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4 Call-back notifications](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.5 Scheduled functions](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.6 Expected Interfaces](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.6.1 Mandatory Interfaces](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [8.6.2 Optional Interfaces](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.6.3 Configurable Interfaces](#page-30-3) . . . . . . . . . . . . . . . . . . . . . 31

[9 Sequence diagrams](#page-31-0) 32

[10 Configuration specification](#page-33-0) 34

[A Not applicable requirements](#page-43-0) 44

7 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

[10.1 How to read this chapter](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.2 Containers and configuration parameters](#page-33-2) . . . . . . . . . . . . . . . . . 34 [10.2.1 Port](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.2.2 PortContainer](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [10.2.3 PortGeneral](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2.4 PortPin](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.3 Constraints](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.4 Published Information](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[9.1 Overall Configuration of Ports](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . 32 [9.2 Set the direction of a Port Pin](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . 32 [9.3 Refresh the direction of all Port Pins](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [9.4 Change the mode of a Port Pin](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . 33

<span id="page-7-0"></span>**1 Introduction and functional overview**

This driver specification is applicable for on-chip ports and port pins.

Basic Software module PORT Driver.

• General purpose I/O

e.g.

• ADC

• SPI

• SCI

• PWM

• CAN

• LIN

• etc

dependent.

This specification specifies the functionality, API and the configuration of the AUTOSAR

This module shall provide the service for initializing the whole PORT structure of the microcontroller. Many ports and port pins can be assigned to various functionalities,

For this reason, there shall be an overall configuration and initialization of this port structure. The configuration and mode of these port pins is microcontroller and ECU

This PORT driver module shall complete the overall configuration and initialisation of the port structure which is used in the DIO driver module. Therefore, the DIO driver

The PORT driver shall be initialised prior to use of the DIO functions. Otherwise DIO

The diagram below identifies the PORT driver functions, and the structure of the PORT

8 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

**Adjacent pins on one port:**

**Name for a whole port:**

Port initialisation data shall be written to each port as efficiently as possible.

works on pins and ports which are configured by the PORT driver.

driver and DIO driver within the MCAL software layer [\[1\]](#page-10-4).

**Driver: Name for a Port Pin: Name for Subset of**

DIO Driver Channel Channel Group Port PORT Driver Port pin – Port

functions will exhibit undefined behaviour.

**Figure 1.1**

9 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

DEM Diagnostic Event Manager [\[2\]](#page-10-5) DET Default Error Tracer [\[3\]](#page-10-6) MCU MicroController Unit

Physical Level (Input) Two states are possible: LOW/HIGH Physical Level (Output) Two states are possible: LOW/HIGH

**Abbreviation / Acronym: Description:**

The following table summarizes the expressions used within the PORT driver.

Port Pin Represents a single configurable input or output pin on an MCU device.

**Table 2.1: Acronyms and abbreviations**

10 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

Port Represents a whole configurable port on an MCU device.

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-4"></span>[1] Layered Software Architecture

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-10-7"></span>[4] General Specification of Basic Software Modules

<span id="page-10-8"></span>[5] General Requirements on Basic Software Modules

<span id="page-10-5"></span>[2] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-10-6"></span>[3] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-10-9"></span>[6] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral

<span id="page-10-10"></span>[7] Requirements on Port Driver AUTOSAR\_SRS\_PortDriver

<span id="page-10-11"></span>[8] Specification of MCU Driver

<span id="page-10-3"></span>**3.3 Related specification**

quired specification for Port Driver.

AUTOSAR\_SWS\_MCUDriver

<span id="page-10-2"></span>**3.2 Related standards and norms**

General], which is also valid for Port Driver.

1. EC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

<span id="page-10-1"></span>**3.1 Input documents**

<span id="page-11-0"></span>**4 Constraints and assumptions**

Limitations for the PORT driver are specified as followed:

configuring different pins on the same port.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

• It is the user's responsibility to ensure that the same Port/Port pin is not being accessed in parallel by different entities in the same system, e.g. by two tasks configuring the same port or two tasks configuring the same pin, or two tasks

12 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions

<span id="page-12-0"></span>**5 Dependencies to other modules**

For details refer to the chapter 5.1.6 "Code file structure" in [\[4\]](#page-10-7).

ality.

<span id="page-12-1"></span>**5.1 File structure**

<span id="page-12-2"></span>**5.1.1 Code file structure**

Other driver modules may be dependent on the PORT driver depending on the available functionality of individual port pins on an MCU. For example, an MCU pin may be configurable as a DIO or SPI pin. Therefore, the DIO and/or the SPI driver modules may be dependent on the PORT module to configure the pin for the desired function-

13 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

<span id="page-13-0"></span>**6 Requirements traceability**

<span id="page-13-3"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-13-4"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-13-5"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-13-6"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-13-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-2"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-13-7"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-13-8"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-13-9"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

modules

<span id="page-13-12"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

<span id="page-13-13"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

the Basis-SW

plausibility checks

<span id="page-13-10"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-13-11"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

for human beings

This chapter refers to the input requirements specified in the SRS documents (Software Requirements Specifications [\[5\]](#page-10-8), [\[6\]](#page-10-9), [\[7\]](#page-10-10)) that are applicable for this software module.

The table below lists the specification items of the PORT driver SWS document that

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00004\]](#page-19-6)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00001\]](#page-19-5) [\[SWS\\_Port\\_00002\]](#page-26-0) [\[SWS\\_Port\\_00041\]](#page-25-2) [\[SWS\\_Port\\_00042\]](#page-25-3)

satisfy the input requirements. Only functional requirements are referenced.

**Requirement Description Satisfied by**

horizontal interfaces

compiler dependent.

C 2012 Standard.

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA

SW Modules shall be documented for a defined configuration for all supported platforms.

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Basic SW module shall be readable

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

5

14 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

4

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00087\]](#page-22-1)

**Requirement Description Satisfied by**

used in the system

inside the Basic Software Modules shall be compatible with the strategy

<span id="page-14-4"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API

routines and functions that are running in interrupt context shall be

<span id="page-14-0"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Port\\_00051\]](#page-21-5)

Modules shall avoid the duplication of

instead of functions where source code is used and runtime is critical

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

<span id="page-14-14"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

<span id="page-14-1"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Port\\_00051\]](#page-21-5)

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be preferably in physical time

5

15 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

all needed informations

parameters for validity

<span id="page-14-3"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-14-5"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-14-7"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-14-6"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-14-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-8"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-14-9"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-14-10"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

<span id="page-14-11"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-14-13"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-14-15"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-14-16"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

even mixed

<span id="page-14-18"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

<span id="page-14-19"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

unit

<span id="page-14-17"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

information

context or not

meta data

<span id="page-14-12"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

kept short

4

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00041\]](#page-25-2)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00121\]](#page-26-1)

[\[SWS\\_Port\\_00051\]](#page-21-5) [\[SWS\\_Port\\_00087\]](#page-22-1)

[\[SWS\\_Port\\_00140\]](#page-25-4)

**Requirement Description Satisfied by**

instances of BSW drivers shall be in

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

<span id="page-15-18"></span>**[SRS\_BSW\_00371]** No description [\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-15-5"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-15-6"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-15-2"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-15-7"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

possible

<span id="page-15-8"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-15-17"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-15-16"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-15-15"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-15-14"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-15-13"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-15-12"></span>**[SRS\_BSW\_00398]** The link-time configuration is

<span id="page-15-3"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

linking

<span id="page-15-1"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-15-11"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-15-10"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-15-9"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-15-4"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a module specific types

specifications shall list all configuration parameter dependencies

post-build configuration

<span id="page-15-0"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Port\\_00051\]](#page-21-5)

achieved on object code basis in the stage after compiling and before

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

instances of BSW modules shall be

configuration structure as single

initialized shall be configurable

SW-C shall report error events only after the Dem is fully operational.

5

16 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

have parameters

4

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00005\]](#page-20-6)

[\[SWS\\_Port\\_00006\]](#page-20-7)

[\[SWS\\_Port\\_00138\]](#page-20-8)

[\[SWS\\_Port\\_00004\]](#page-19-6) [\[SWS\\_Port\\_00079\]](#page-19-7)

[\[SWS\\_Port\\_00063\]](#page-27-1) [\[SWS\\_Port\\_00086\]](#page-27-2)

[\[SWS\\_Port\\_00060\]](#page-28-2) [\[SWS\\_Port\\_00061\]](#page-28-3)

**Requirement Description Satisfied by**

parameter is implemented as const it should be placed into a separate

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to enter

template shall provide means to model the defined trigger conditions

consistency of data which is shared

documented in the BSW module

processing function(s) has to be executed in a specific order or

<span id="page-16-10"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

processing functions for read/receive and write/transmit data path

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

configuration of the following options

configuration of the port pin names

service for setting the direction of port

service to refresh the direction of all

5

17 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

shall be set to a defined state

of schedulable objects

between BSW modules

description template

<span id="page-16-17"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-16-16"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

<span id="page-16-15"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-16-14"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-16-13"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-16-12"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-16-11"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-16-9"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-16-8"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-16-7"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-16-5"></span>**[SRS\_BSW\_00440]** The callback function invocation by

<span id="page-16-0"></span>**[SRS\_Port\_12001]** The Port driver shall allow the static

<span id="page-16-2"></span>**[SRS\_Port\_12300]** Ports and port pins that are not used

<span id="page-16-3"></span>**[SRS\_Port\_12302]** The port driver shall allow the static

<span id="page-16-1"></span>**[SRS\_Port\_12405]** The Port driver shall provide a

<span id="page-16-4"></span>**[SRS\_Port\_12406]** The Port driver shall provide a

for each port

pins during runtime

configured ports

<span id="page-16-6"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

a wait state

4

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00043\]](#page-26-2)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00003\]](#page-26-3)

[\[SWS\\_Port\\_00041\]](#page-25-2)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_00077\]](#page-22-0)

[\[SWS\\_Port\\_00041\]](#page-25-2) [\[SWS\\_Port\\_00042\]](#page-25-3)

[\[SWS\\_Port\\_00041\]](#page-25-2) [\[SWS\\_Port\\_00042\]](#page-25-3)

**Requirement Description Satisfied by**

drivers and handlers

interface for initialization

selected operation mode

the wake-up reason

blocking implementation

its handler or manager

the configured resources

resetting the interrupt flags and calling the according notification

interface for de-initialization

different operation modes shall provide a service for mode selection

modules shall allow the configuration of specific module parameter types at

MCAL drivers and/or the MCU driver

specific behavior after a development

5

18 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

if the change of the operation mode leads to degradation of running

wake-up conditions depending on the

initialized in a defined sequence

capabilities shall use application

that is most efficient in terms of memory and runtime resources

from a wake-up interrupt shall report

<span id="page-17-15"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-17-19"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

mechanism

<span id="page-17-2"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-17-13"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-17-10"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

<span id="page-17-9"></span>**[SRS\_SPAL\_12067]** All driver modules shall set their

<span id="page-17-17"></span>**[SRS\_SPAL\_12068]** The modules of the MCAL shall be

<span id="page-17-16"></span>**[SRS\_SPAL\_12069]** All drivers of the SPAL that wake up

<span id="page-17-12"></span>**[SRS\_SPAL\_12075]** All drivers with random streaming

buffers

<span id="page-17-7"></span>**[SRS\_SPAL\_12078]** The drivers shall be coded in a way

<span id="page-17-6"></span>**[SRS\_SPAL\_12092]** The driver's API shall be accessed by

<span id="page-17-3"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

function

<span id="page-17-4"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

<span id="page-17-14"></span>**[SRS\_SPAL\_12169]** All driver modules that provide

<span id="page-17-1"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-17-5"></span>**[SRS\_SPAL\_12265]** Configuration data shall be kept constant

<span id="page-17-0"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

link time

<span id="page-17-18"></span>**[SRS\_SPAL\_12267]** Wakeup sources shall be initialized by

error detection

<span id="page-17-11"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

<span id="page-17-8"></span>**[SRS\_SPAL\_12077]** All drivers shall provide a non

[\[SWS\\_Port\\_00113\]](#page-25-5) [\[SWS\\_Port\\_00214\]](#page-26-4) [\[SWS\\_Port\\_00215\]](#page-26-5) [\[SWS\\_Port\\_00217\]](#page-26-6)

[\[SWS\\_Port\\_00218\]](#page-26-7)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

[\[SWS\\_Port\\_NA\\_00227\]](#page-43-1)

4

**Table 6.1: RequirementsTracing**

19 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

**Requirement Description Satisfied by**

driver implementations

shall be published

of controller registers shall apply to all

shall be combined and forwarded

<span id="page-18-0"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-18-2"></span>**[SRS\_SPAL\_12462]** The register initialization settings

<span id="page-18-1"></span>**[SRS\_SPAL\_12463]** The register initialization settings

<span id="page-19-0"></span>**7 Functional specification**

of the microcontroller.c*[\(SRS\\_BSW\\_00101\)](#page-13-1)*

<span id="page-19-4"></span>**7.1.2.1 Configuration of Port Pin Properties**

• Pin direction changeable during runtime (yes/no).

• Port mode changeable during runtime.

• Pin driven mode (push-pull / open drain).

<span id="page-19-5"></span>**[SWS\_Port\_00001]** dThe PORT Driver module shall initialize the whole port structure

Note: Defining the order in which the ports and port pins are configured is the task of

<span id="page-19-6"></span>**[SWS\_Port\_00004]** dThe PORT Driver module shall allow the configuration of different functionality for each port and port pin, e.g. ADC, SPI, DIO etc.c*[\(SRS\\_BSW\\_00159,](#page-13-2)*

The configuration of the port (i.e. whole port or single port pin) is microcontroller de-

<span id="page-19-7"></span>**[SWS\_Port\_00079]** dThe PORT Driver module shall provide additional configurations

**[SWS\_Port\_00081]** dThe PORT Driver module shall provide a number of optional con-

20 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

figurations for the MCU ports and port pins (if supported by hardware):

• Type of Readback support (pin level, output register value).

<span id="page-19-1"></span>**7.1 General Behaviour**

the configuration tool.

<span id="page-19-3"></span>**7.1.2 Requirements**

*[SRS\\_Port\\_12001\)](#page-16-0)*

for the MCU port/port pins:

• Pin level initial value

c*[\(SRS\\_Port\\_12001\)](#page-16-0)*

• Slew rate control

• Input Thresholds

c*()*

• Activation of internal pull-ups

• Pin direction (input/output)

pendent.

<span id="page-19-2"></span>**7.1.1 Background & Rationale**

**[SWS\_Port\_00082]** dThe PORT Driver module shall not provide the facility to configure

**[SWS\_Port\_00137]** dFor the port pins configured as changeable using the configuration tool, the PORT driver shall allow the user to change the direction of port pins during

<span id="page-20-8"></span>**[SWS\_Port\_00138]** dIf the MCU port control hardware provides an output latch for setting the output level on a port pin, switching the port pin direction shall not alter the

**[SWS\_Port\_00066]** dFor refreshing of the port on the microcontroller, the PORT driver shall allow the user to refresh the direction of those port pins whose direction is set by

<span id="page-20-6"></span>**[SWS\_Port\_00005]** dThe PORT Driver module shall configure all ports and port pins that are not used (neither as GPIO nor special purpose IO) to be set to a defined state

<span id="page-20-7"></span>**[SWS\_Port\_00006]** dThe user of the PORT Driver module shall configure the symbolic

**[SWS\_Port\_00207]** dThese symbolic names for the individual port pins (e.g. PORT\_

**[SWS\_Port\_00208]** dThe PORT Driver module's implementer shall publish the sym-

<span id="page-20-0"></span>**[SWS\_Port\_00075]** dThe PORT Driver module shall provide atomic access to all ports

21 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

pin level inversion. The default value shall be set (i.e. not inverted).c*()*

Note: The IO Hardware Abstraction layer shall carry out level inversion.

<span id="page-20-1"></span>**7.1.2.2 Switch port pin direction**

<span id="page-20-2"></span>**7.1.2.3 Refresh port direction**

level set in this output latch.c*[\(SRS\\_Port\\_12405\)](#page-16-1)*

configuration and cannot be changed dynamically.c*()*

<span id="page-20-4"></span>**7.1.2.5 Configuration of symbolic names**

bolic names through the file Port.hc*()*

<span id="page-20-5"></span>**7.1.2.6 Atomicity of port access**

and port pins.c*()*

<span id="page-20-3"></span>**7.1.2.4 Configuration of unused Ports and Port Pins**

names of the port pins of the MCU.c*[\(SRS\\_Port\\_12302\)](#page-16-3)*

A\_PIN\_0) shall be defined in the configuration tool.c*()*

by the PORT Driver module configuration.c*[\(SRS\\_Port\\_12300\)](#page-16-2)*

runtime.c*()*

An atomic access is a non interruptible access to Microcontroller registers by the use of either atomic instructions or the usage of an exclusive area (interrupt disabling for

The integration of incompatible files shall be avoided. Minimum implementation is the version check of the header file inside the .c file (version numbers of .c and .h files shall

The Port module shall avoid the integration of incompatible files by the following pre-

For details refer to the chapter 5.1.8 "Version Check" in [\[4,](#page-10-7) SWS BSW General].

*Type of error Related error code Error value* Invalid Port Pin ID requested PORT\_E\_PARAM\_PIN 0x0A Port Pin not configured as changeable PORT\_E\_DIRECTION\_UNCHANGEABLE 0x0B API Port\_Init service called with wrong parameter PORT\_E\_INIT\_FAILED 0x0C

API service called without module initialization PORT\_E\_UNINIT 0x0F APIs called with a Null Pointer PORT\_E\_PARAM\_POINTER 0x10

c*[\(SRS\\_BSW\\_00327,](#page-14-0) [SRS\\_BSW\\_00337,](#page-14-1) [SRS\\_BSW\\_00385,](#page-15-0) [SRS\\_BSW\\_00406\)](#page-15-1)*

22 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

<span id="page-21-9"></span><span id="page-21-8"></span><span id="page-21-7"></span><span id="page-21-6"></span>PORT\_E\_PARAM\_INVALID\_MODE 0x0D

<span id="page-21-12"></span><span id="page-21-11"></span><span id="page-21-10"></span>PORT\_E\_MODE\_UNCHANGEABLE 0x0E

example) provided by the basic software scheduler module.

Note:

<span id="page-21-0"></span>**7.1.3 Version Check**

<span id="page-21-2"></span>**7.1.3.2 Requirements**

<span id="page-21-3"></span>**7.2 Error classification**

API Port\_SetPinMode service called when mode

API Port\_SetPinMode service called when mode

processor checks:

<span id="page-21-5"></span>**[SWS\_Port\_00051]** d

is unchangeable.

is unchangeable.

<span id="page-21-4"></span>**7.2.1 Runtime Errors**

There are no runtime errors.

be identical).

<span id="page-21-1"></span>**7.1.3.1 Background and Rationale**

<span id="page-22-2"></span>**7.2.2 Transient Faults**

There are no transcient faults.

<span id="page-22-3"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-22-4"></span>**7.2.4 Extended Production Errors**

<span id="page-22-5"></span>**7.3 API Parameter checking**

*[\(SRS\\_SPAL\\_12448\)](#page-17-0)*

*[00406\)](#page-15-1)*

[Port\\_SetPinMode](#page-29-1)

[SetPinDirection](#page-27-3), [Port\\_SetPinMode](#page-29-1) [Port\\_RefreshPort-](#page-28-4)

[GetVersionInfo](#page-28-5)

[Port\\_-](#page-27-3)

[Direction](#page-28-4)

[Port\\_-](#page-28-5)

There are no extended production errors.

further parameter checking if one check fails.

<span id="page-22-0"></span>**[SWS\_Port\_00077]** dIf development error detection is enabled the Port Driver module shall check the function parameters in the order in which they are passed and skip

Example: For the function [Port\\_SetPinDirection](#page-27-3), the first parameter to be passed is the pin ID. This parameter shall identify the relevant port pin of the MCU's port. The second parameter passed corresponds to the direction to change on the port pin.c

<span id="page-22-1"></span>**[SWS\_Port\_00087]** dIf development error detection is enabled and the Port Driver module has detected an error, the desired functionality shall be skipped and the requested service shall return without any action.c*[\(SRS\\_BSW\\_00323,](#page-14-2) [SRS\\_BSW\\_-](#page-15-1)*

[SetPinDirection](#page-27-3) Port Pin not configured as changeable [PORT\\_E\\_DIRECTION\\_UNCHANGEABLE](#page-21-7)

Incorrect Port Pin ID passed [PORT\\_E\\_PARAM\\_PIN](#page-21-6)

API service called prior to module initialization [PORT\\_E\\_UNINIT](#page-21-11)

Api called with a NULL Pointer Parameter [PORT\\_E\\_PARAM\\_POINTER](#page-21-12)

23 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

Port Pin Mode passed not valid [PORT\\_E\\_PARAM\\_INVALID\\_MODE](#page-21-9)

[PORT\\_E\\_MODE\\_UNCHANGEABLE](#page-21-10)

See table below for a list of the Det errors reported by each function.

**Function: Error Condition: Realted error value:** [Port\\_-](#page-27-3) Incorrect Port Pin ID passed [PORT\\_E\\_PARAM\\_PIN](#page-21-6)

[Port\\_Init](#page-25-6) Port\_Init service called with wrong parameter. [PORT\\_E\\_INIT\\_FAILED](#page-21-8)

Port\_SetPinMode service called when the

mode is unchangeable

The type should be chosen for the specific MCU platform (best

performance).

<span id="page-23-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

Std\_Types.h Std\_VersionInfoType

*Comment* The contents of the initialization data structure are specific to the

microcontroller.

*Range* 0 - <number of port pins:> – Shall cover all available port pins.

24 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

*Description* Type of the external data structure containing the initialization data for this module.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

> <span id="page-23-6"></span>Hardware Dependent Structure *Type* –

<span id="page-23-1"></span>**8.1 Imported types**

<span id="page-23-2"></span>**8.2 Type definitions**

<span id="page-23-3"></span>**8.2.1 Port\_ConfigType**

*Name* Port\_ConfigType *Kind* Structure

**[SWS\_Port\_00228]** d

*Available via* Port.h

<span id="page-23-4"></span>**8.2.2 Port\_PinType**

**[SWS\_Port\_00229]** d

*Kind* Type *Derived from* uint

*Available via* Port.h

<span id="page-23-5"></span>*Name* Port\_PinType

*Description* Data type for the symbolic name of a port pin.

*Elements*

c*()*

c*()*

**[SWS\_Port\_00129]** d

c*()*

be configurable on one pin, the range shall be determined by the

implementation.

**[SWS\_Port\_00013]** dThe type [Port\\_PinType](#page-23-5) shall be used for the symbolic name of

**[SWS\_Port\_00219]** dThe type [Port\\_PinType](#page-23-5) shall be uint8, uint16 or uint32

<span id="page-24-5"></span><span id="page-24-4"></span><span id="page-24-0"></span>PORT\_PIN\_OUT 0x01 Sets port pin as output.

**[SWS\_Port\_00046]** dThe type [Port\\_PinDirectionType](#page-24-0) is a type for defining the

**[SWS\_Port\_00220]** dThe type [Port\\_PinDirectionType](#page-24-0) shall be of enumeration

*Range* Implementation specific – As several port pin modes shall

**[SWS\_Port\_00124]** dA port pin shall be configurable with a number of port pin modes

**[SWS\_Port\_00212]** dThe type [Port\\_PinModeType](#page-24-1) shall be used with the function

25 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

Note: The user shall use the symbolic names provided by the configuration tool.

*Range* PORT\_PIN\_IN 0x00 Sets port pin as input.

type having range as [PORT\\_PIN\\_IN](#page-24-4) and [PORT\\_PIN\\_OUT](#page-24-5).c*()*

a Port Pin.c*()*

based on the specific MCU platform.c*()*

<span id="page-24-2"></span>**8.2.3 Port\_PinDirectionType**

*Name* Port\_PinDirectionType

*Description* Possible directions of a port pin.

*Kind* Enumeration

*Available via* Port.h

direction of a Port Pin.c*()*

<span id="page-24-3"></span>**8.2.4 Port\_PinModeType**

<span id="page-24-1"></span>*Name* Port\_PinModeType

*Description* Different port pin modes.

(type [Port\\_PinModeType](#page-24-1)).c*()*

call [Port\\_SetPinMode](#page-29-1).c*()*

**[SWS\_Port\_00231]** d

*Kind* Type *Derived from* uint

*Available via* Port.h

c*()*

c*()*

**[SWS\_Port\_00230]** d

**[SWS\_Port\_00221]** dThe type [Port\\_PinModeType](#page-24-1) shall be uint8, uint16 or

uint32.c*()*

<span id="page-25-1"></span>**8.3.1 Port\_Init**

<span id="page-25-4"></span>**[SWS\_Port\_00140]** d

*Service Name* Port\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Port.h

c*[\(SRS\\_BSW\\_00358\)](#page-15-2)*

*[12125\)](#page-17-3)*

troller registers.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Port\_Init (

<span id="page-25-7"></span>)

*Description* Initializes the Port Driver module.

<span id="page-25-0"></span>**8.3 Function definitions**

This is a list of functions provided for upper layer modules.

*Parameters (in)* ConfigPtr Pointer to configuration set.

[Port\\_Init](#page-25-6) first in order to initialize the port for use.c*()*

occur on the MCU ports and port pins.c*()*

register.c*[\(SRS\\_SPAL\\_12461\)](#page-18-0)*

<span id="page-25-6"></span>[const Port\\_ConfigType\\*](#page-23-6) ConfigPtr

<span id="page-25-2"></span>**[SWS\_Port\_00041]** dThe function [Port\\_Init](#page-25-6) shall initialize ALL ports and port pins with the configuration set pointed to by the parameter [ConfigPtr](#page-25-7).c*[\(SRS\\_BSW\\_-](#page-13-1) [00101,](#page-13-1) [SRS\\_BSW\\_00404,](#page-15-3) [SRS\\_SPAL\\_12263,](#page-17-1) [SRS\\_SPAL\\_12057,](#page-17-2) [SRS\\_SPAL\\_-](#page-17-3)*

**[SWS\_Port\_00078]** dThe Port Driver module's environment shall call the function

**[SWS\_Port\_00213]** dIf [Port\\_Init](#page-25-6) function is not called first, then no operation can

<span id="page-25-3"></span>**[SWS\_Port\_00042]** dThe function [Port\\_Init](#page-25-6) shall initialize all configured re-

The function [Port\\_Init](#page-25-6) shall apply the following rules regarding initialisation of con-

26 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

<span id="page-25-5"></span>• **[SWS\_Port\_00113]** dIf the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for initializing the

sources.c*[\(SRS\\_BSW\\_00101,](#page-13-1) [SRS\\_SPAL\\_12057,](#page-17-2) [SRS\\_SPAL\\_12125\)](#page-17-3)*

<span id="page-26-4"></span>• **[SWS\_Port\_00214]** dIf the register can affect several hardware modules and if it is an I/O register it shall be initialised by this PORT driver.c*[\(SRS\\_SPAL\\_12461\)](#page-18-0)*

<span id="page-26-5"></span>• **[SWS\_Port\_00215]** dIf the register can affect several hardware modules and if it is not an I/O register, it shall be initialised by the MCU driver [\[8\]](#page-10-11).c*[\(SRS\\_SPAL\\_-](#page-18-0)*

<span id="page-26-6"></span>• **[SWS\_Port\_00217]** dOne-time writable registers that require initialisation directly

<span id="page-26-7"></span>• **[SWS\_Port\_00218]** dAll the other registers not mentioned before, shall be ini-

<span id="page-26-2"></span>**[SWS\_Port\_00043]** dThe function [Port\\_Init](#page-25-6) shall avoid glitches and spikes on the

**[SWS\_Port\_00071]** dThe Port Driver module's environment shall call the function [Port\\_Init](#page-25-6) after a reset in order to reconfigure the ports and port pins of the MCU.c*()*

<span id="page-26-0"></span>**[SWS\_Port\_00002]** dThe function [Port\\_Init](#page-25-6) shall initialize all variables used by the

<span id="page-26-3"></span>**[SWS\_Port\_00003]** dThe Port Driver module's environment may also uses the function [Port\\_Init](#page-25-6) to initialize the driver software and reinitialize the ports and port pins to another configured state depending on the configuration set passed to this function.c

Note: In some cases, MCU port control hardware provides an output latch for setting

<span id="page-26-8"></span>**[SWS\_Port\_00055]** dThe function [Port\\_Init](#page-25-6) shall set the port pin output latch to a default level (defined during configuration) before setting the port pin direction to

Requirement [\[SWS\\_Port\\_00055\]](#page-26-8) ensures that the default level is immediately output

Example: On some MCU's, after a power-on-reset, a DIO configurable port pin will be configured as an input pin. If the required configuration of the port pin is an output pin, then the function [Port\\_Init](#page-25-6) shall ensure that the default level is set before switching

<span id="page-26-1"></span>**[SWS\_Port\_00121]** dThe function [Port\\_Init](#page-25-6) shall always have a pointer as a parameter, even though for the configuration variant VARIANT-PRE-COMPILE, no configuration set shall be given. In this case, the Port Driver module's environment shall

The Port Driver module's environment shall not call the function [Port\\_Init](#page-25-6) during a running operation. This shall only apply if there is more than one caller of the PORT

27 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

pass a NULL pointer to the function [Port\\_Init](#page-25-6).c*[\(SRS\\_BSW\\_00414\)](#page-15-4)*

after reset shall be initialised by the startup code.c*[\(SRS\\_SPAL\\_12461\)](#page-18-0)*

tialised by the start-up code.c*[\(SRS\\_SPAL\\_12461\)](#page-18-0)*

PORT driver module to an initial state.c*[\(SRS\\_BSW\\_00101\)](#page-13-1)*

the output level on a port pin that may be used as a DIO port pin.

on the port pin when it is set to an output port pin.

the functionality of the port pin from input to output.

affected port pins.c*[\(SRS\\_SPAL\\_12057\)](#page-17-2)*

*[12461\)](#page-18-0)*

*[\(SRS\\_SPAL\\_12163\)](#page-17-4)*

output.c*()*

module.

Configuration of [Port\\_Init](#page-25-6): All port pins and their functions, and alternate functions

shall be configured by the configuration tool.

*Syntax* void Port\_SetPinDirection (

)

*Description* Sets the port pin direction

rection during runtime.c*[\(SRS\\_Port\\_12405\)](#page-16-1)*

by the configuration tool. See PORT117.

cessing different pins independent of a port.c*()*

<span id="page-27-3"></span>[Port\\_PinType](#page-23-5) Pin,

*Parameters (in)* Pin Port Pin ID number

[Port\\_PinDirectionType](#page-24-0) Direction

Direction Port Pin Direction

<span id="page-27-1"></span>**[SWS\_Port\_00063]** dThe function [Port\\_SetPinDirection](#page-27-3) shall set the port pin di-

**[SWS\_Port\_00054]** dThe function [Port\\_SetPinDirection](#page-27-3) shall be re-entrant if ac-

<span id="page-27-2"></span>**[SWS\_Port\_00086]** dThe function [Port\\_SetPinDirection](#page-27-3) shall only be available to the user if the pre-compile parameter [PortSetPinDirectionApi](#page-36-0) is set to TRUE. If set to FALSE, the function [Port\\_SetPinDirection](#page-27-3) is not available.c*[\(SRS\\_Port\\_-](#page-16-1)*

Configuration of [Port\\_SetPinDirection](#page-27-3): All ports and port pins shall be configured

28 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

<span id="page-27-0"></span>**8.3.2 Port\_SetPinDirection**

*Service Name* Port\_SetPinDirection

**[SWS\_Port\_00141]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Port.h

c*()*

*[12405\)](#page-16-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-28-0"></span>**8.3.3 Port\_RefreshPortDirection**

<span id="page-28-4"></span>*Service Name* Port\_RefreshPortDirection

*Description* Refreshes port direction.

*Syntax* void Port\_RefreshPortDirection ( void )

<span id="page-28-2"></span>**[SWS\_Port\_00060]** dThe function [Port\\_RefreshPortDirection](#page-28-4) shall refresh the direction of all configured ports to the configured direction ([PortPinDirection](#page-38-0)).c

<span id="page-28-3"></span>**[SWS\_Port\_00061]** dThe function [Port\\_RefreshPortDirection](#page-28-4) shall exclude those port pins from refreshing that are configured as 'pin direction changeable dur-

The configuration tool shall provide names for each configured port pin.

<span id="page-28-5"></span>Std\_VersionInfoType\* versioninfo

**[SWS\_Port\_00225]** dif Det is enabled, the parameter versioninfo shall be

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

29 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

**[SWS\_Port\_00142]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Port.h

ing runtime'.c*[\(SRS\\_Port\\_12406\)](#page-16-4)*

<span id="page-28-1"></span>**8.3.4 Port\_GetVersionInfo**

*Service Name* Port\_GetVersionInfo

*Syntax* void Port\_GetVersionInfo (

*Description* Returns the version information of this module.

)

**[SWS\_Port\_00143]** d

*Service ID [hex]* 0x03

*Return value* None

*Available via* Port.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*[\(SRS\\_Port\\_12406\)](#page-16-4)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

checked for being NULL. The error [PORT\\_E\\_PARAM\\_POINTER](#page-21-12) shall be reported in

Mode New Port Pin mode to be set on port pin.

**[SWS\_Port\_00125]** dThe function [Port\\_SetPinMode](#page-29-1) shall set the port pin mode of

**[SWS\_Port\_00128]** dThe function [Port\\_SetPinMode](#page-29-1) shall be re-entrant if accessing

<span id="page-29-0"></span>**[SWS\_Port\_00223]** dIf Det is enabled, the function [Port\\_SetPinMode](#page-29-1) shall report

[PORT\\_E\\_MODE\\_UNCHANGEABLE](#page-21-10) error and return without any other action, if the pa-

Configuration of [Port\\_SetPinMode](#page-29-1): All ports and port pins shall be configured by the

There are no callback notifications from the PORT driver. The callback notifications are

30 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

implemented in another module (ICU Driver and/or complex drivers).

There are no scheduled functions within the PORT Driver.

case the value is a NULL pointer.c*()*

*Service Name* Port\_SetPinMode

*Syntax* void Port\_SetPinMode (

)

<span id="page-29-1"></span>[Port\\_PinType](#page-23-5) Pin, [Port\\_PinModeType](#page-24-1) Mode

*Parameters (in)* Pin Port Pin ID number

rameter [PortPinModeChangeable](#page-40-0) is set to FALSE.c*()*

<span id="page-29-2"></span>**8.3.5 Port\_SetPinMode**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Port.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Description* Sets the port pin mode.

the referenced pin during runtime.c*()*

different pins, independent of a port.c*()*

configuration tool. See PORT117.

<span id="page-29-3"></span>**8.4 Call-back notifications**

<span id="page-29-4"></span>**8.5 Scheduled functions**

**[SWS\_Port\_00145]** d

<span id="page-30-0"></span>**8.6 Expected Interfaces**

<span id="page-30-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-30-2"></span>**8.6.2 Optional Interfaces**

<span id="page-30-3"></span>**8.6.3 Configurable Interfaces**

None

c*()*

None

of the module.

**[SWS\_Port\_00146]** d

In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

This chapter defines all interfaces which are required to fulfill an optional functionality

31 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

Det\_ReportError Det.h Service to report development errors.

Port

--

Port

-

 

 

 

 -

 

<span id="page-31-0"></span>**9 Sequence diagrams**

<span id="page-31-1"></span>**9.1 Overall Configuration of Ports**

<span id="page-31-2"></span>**9.2 Set the direction of a Port Pin**

Port\_SetPinDirection(Port\_PinType,

Port\_PinDirectionType)

User «module»

Port\_Init()

**Figure 9.1: Overall Configuration of Ports**

User «module»

Port\_SetPinDirection()

**Figure 9.2: Set the direction of a Port Pin**

32 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

Port\_Init(const Port\_ConfigType\*)

Port

-

 

-

 

 

 

<span id="page-32-0"></span>**9.3 Refresh the direction of all Port Pins**

<span id="page-32-1"></span>**9.4 Change the mode of a Port Pin**

User «module»

Port\_RefreshPortDirection()

Port\_RefreshPortDirection()

**Figure 9.3: Refresh the direction of all Port Pins**

**Figure 9.4: Change the mode of a Port Pin**

33 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

<span id="page-33-0"></span>**10 Configuration specification**

<span id="page-33-1"></span>**10.1 How to read this chapter**

PORT

<span id="page-33-3"></span>**10.2.1 Port**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-33-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-33-2) specifies the structure (containers) and the parameters of the module

For details refer to the Chapter 10.1 "Introduction to configuration specification" in [\[4\]](#page-10-7).

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Port\_00232]** dThe PORT module shall reject configurations with partition map-

PortConfigSet 1 This container contains the configuration parameters and sub

34 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

[PortGeneral](#page-35-1) 1 Module wide configuration parameters of the PORT driver.

<span id="page-33-4"></span>containers of the AUTOSAR Port module.

intend to leave Chapter [10.1](#page-33-1) in the specification to guarantee comprehension.

Section [10.3](#page-41-0) specifies published information of the module PORT.

<span id="page-33-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapters [7](#page-19-0) and Chapter [8.](#page-23-0)

pings which are not supported by the implementation.c*()*

**SWS Item [ECUC\_Port\_00135]**

**Description** Configuration of the Port module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Module Name** Port

**Post-Build Variant Support** true

PortGeneral: EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 1

+container

<span id="page-34-1"></span>**Figure 10.1: Port Configuration Overview**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

35 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

+container PortConfigSet: EcucParamConfContainerDef

Port: EcucModuleDef

**SWS Item [ECUC\_Port\_00122] Container Name** PortContainer **Parent Container** PortConfigSet

**SWS Item [ECUC\_Port\_00124] Parameter Name** PortNumberOfPortPins

**Type** EcucIntegerParamDef

**Parent Container** [PortContainer](#page-34-1)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

**Description** Container collecting the PortPins.

**Description** The number of specified PortPins in this PortContainer.

**Container Name Multiplicity Scope / Dependency**

[PortPin](#page-37-1) 1..\* Configuration of the individual port pins.

upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-34-0"></span>**10.2.2 PortContainer**

**Configuration Parameters**

PORT\_PIN\_MODE\_DIO: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_DIO\_GPT: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_DIO\_WDG: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_ADC: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_MEM: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_PWM: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_SPI: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_ICU: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_CAN: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_LIN: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_FLEXRAY: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

PortPinMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.2: PortContainer Parameters Overview**

-

PortPin: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

PortContainer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

+subContainer

+subContainer

<span id="page-35-0"></span>**10.2.3 PortGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

PortConfigSet: EcucParamConfContainerDef

-

 

 - - 

**SWS Item [ECUC\_Port\_00117]**

**SWS Item [ECUC\_Port\_00123] Parameter Name** PortDevErrorDetect **Parent Container** [PortGeneral](#page-35-1)

**Type** EcucBooleanParamDef

**Container Name** PortGeneral **Parent Container** [Port](#page-33-4)

 
-

-

 

**Description** Module wide configuration parameters of the PORT driver.

**Description** Switches the development error detection and notification on or off.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-35-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

36 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

+parameter

<span id="page-36-0"></span>4

**Description** Pre-processor switch to enable / disable the use of the function Port\_SetPinDirection().

Function Port\_SetPinDirection() is not available.

**Link time** –

**Post-build time** –

**Description** Pre-processor switch to enable / disable the use of the function Port\_SetPinMode().

Port\_SetPinMode() is not available.

**Link time** –

**Post-build time** –

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

37 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TRUE: Enabled - Function Port\_SetPinDirection() is available. FALSE: Disabled -

true: Enabled - Function Port\_SetPinMode() is available. false: Disabled - Function

information. true: Version info API enabled. false: Version info API disabled.

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [PortGeneral](#page-35-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Port\_00132] Parameter Name** PortSetPinModeApi **Parent Container** [PortGeneral](#page-35-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Port\_00133] Parameter Name** PortVersionInfoApi **Parent Container** [PortGeneral](#page-35-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Port\_00131] Parameter Name** PortSetPinDirectionApi

**Type** EcucBooleanParamDef

PortDevErrorDetect: EcucBooleanParamDef

PortSetPinDirectionApi: EcucBooleanParamDef

PortVersionInfoApi: EcucBooleanParamDef

PortSetPinModeApi: EcucBooleanParamDef

defaultValue = false

+destination

+parameter

+parameter

+parameter

+parameter

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false

**SWS Item [ECUC\_Port\_00136] Parameter Name** PortEcucPartitionRef **Parent Container** [PortGeneral](#page-35-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**SWS Item [ECUC\_Port\_00118]**

**Description** Configuration of the individual port pins.

**Container Name** PortPin **Parent Container** [PortContainer](#page-34-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-37-0"></span>**10.2.4 PortPin**

**Configuration Parameters**

ration.

**Description** Maps the Port driver to zero a multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

PortGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

PortEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-37-1"></span>**Figure 10.3: PortGeneral Parameters Overview**

38 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

+reference

+container

The top level Port Driver container holds parameters that apply to the PORT configu-

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-37-2"></span>available in this partition.

**SWS Item [ECUC\_Port\_00125] Parameter Name** PortPinDirection **Parent Container** [PortPin](#page-37-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [PortPin](#page-37-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** PortPinId **Parent Container** [PortPin](#page-37-1)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Port\_00127]**

**Value Configuration Class**

**SWS Item [ECUC\_Port\_00126] Parameter Name** PortPinDirectionChangeable

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Description** The initial direction of the pin (IN or OUT). If the direction is not changeable, the value

Implementation Type: Port\_PinDirectionType

The direction must match the pin mode. E.g. a pin used for an ADC must be configured

PORT\_PIN\_OUT Port Pin direction set as output

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Port Pin direction changeable enabled. false: Port Pin direction changeable disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-38-0"></span>configured here is fixed.

**Range** PORT\_PIN\_IN Port Pin direction set as input

**Link time** –

**Description** Parameter to indicate if the direction is changeable on a port pin during runtime. true:

**Link time** –

**Description** Pin Id of the port pin. This value will be assigned to the symbolic name derived from

**Pre-compile time** X All Variants

the port pin container short name.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

39 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

to be an in port.

**SWS Item [ECUC\_Port\_00128] Parameter Name** PortPinInitialMode

**Type** EcucEnumerationParamDef

**Description** Port pin mode from mode list for use with Port\_Init() function.

PORT\_PIN\_MODE\_ADC Port Pin used by ADC PORT\_PIN\_MODE\_CAN Port Pin used for CAN

PORT\_PIN\_MODE\_FLEXRAY Port Pin used for FlexRay PORT\_PIN\_MODE\_ICU Port Pin used by ICU PORT\_PIN\_MODE\_LIN Port Pin used for LIN

PORT\_PIN\_MODE\_PWM Port Pin used by PWM

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

PORT\_PIN\_MODE\_SPI Port Pin used by SPI

PORT\_PIN\_LEVEL\_LOW Port Pin level is LOW

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

That way it is e.g. possible to combine DIO with another mode such as ICU.

**Link time** –

**Link time** –

**Description** Port pin mode from mode list. Note that more than one mode is allowed by default.

5

40 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

PORT\_PIN\_MODE\_DIO Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_DIO\_GPT Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_DIO\_WDG Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_MEM Port Pin used for external memory under control of a memory driver.

under control of the DIO driver.

under control of the watchdog driver.

under control of the general purpose timer driver.

**Parent Container** [PortPin](#page-37-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [PortPin](#page-37-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1..\*

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Port\_00130] Parameter Name** PortPinMode **Parent Container** [PortPin](#page-37-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Port\_00129] Parameter Name** PortPinLevelValue

**Description** Port Pin Level value from Port pin list.

**Range** PORT\_PIN\_LEVEL\_HIGH Port Pin level is High

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

4

**Range**

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [PortPin](#page-37-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [PortPin](#page-37-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Port\_00137] Parameter Name** PortPinEcucPartitionRef

**Type** Reference to EcucPartition

**Value Configuration Class**

**SWS Item [ECUC\_Port\_00134] Parameter Name** PortPinModeChangeable

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

PORT\_PIN\_MODE\_ADC Port Pin used by ADC PORT\_PIN\_MODE\_CAN Port Pin used for CAN

PORT\_PIN\_MODE\_FLEXRAY Port Pin used for FlexRay PORT\_PIN\_MODE\_ICU Port Pin used by ICU PORT\_PIN\_MODE\_LIN Port Pin used for LIN

PORT\_PIN\_MODE\_PWM Port Pin used by PWM

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-40-0"></span>Port Pin mode changeable allowed. False: Port Pin mode changeable not permitted.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-40-1"></span>are a subset of the ECUC partitions where the Port driver is mapped to.

PORT\_PIN\_MODE\_SPI Port Pin used by SPI

**Link time** –

**Link time** –

**Description** Parameter to indicate if the mode is changeable on a port pin during runtime. True:

**Link time** –

**Description** Maps the Port pin to zero a multiple ECUC partitions. The ECUC partitions referenced

5

41 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

PORT\_PIN\_MODE\_DIO Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_DIO\_GPT Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_DIO\_WDG Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_MEM Port Pin used for external memory under control of a memory driver.

under control of the DIO driver.

under control of the watchdog driver.

under control of the general purpose timer driver.

4

+parameter

+parameter

+parameter

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

PortConfigSet: EcucParamConfContainerDef

PortPin: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

PortContainer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

+container

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-41-0"></span>**10.3 Constraints**

[PartitionRef](#page-37-2).c*()*

**Value Configuration Class**

**No Included Containers**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

PortPinMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

PortPinInitialMode: EcucEnumerationParamDef

PortPinModeChangeable: EcucBooleanParamDef

PortPinEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

**Figure 10.4: PortPin Parameters Overview**

**[SWS\_Port\_CONSTR\_00233]** dThe ECUC partitions referenced by [PortPinEcuc-](#page-40-1)[PartitionRef](#page-40-1) shall be a subset of the ECUC partitions referenced by [PortEcuc-](#page-37-2)

42 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

+parameter

+parameter

+parameter

+parameter

+parameter

PORT\_PIN\_IN: EcucEnumerationLiteralDef

+literal

+literal

+destination

+literal

+literal

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PORT\_PIN\_OUT: EcucEnumerationLiteralDef

PORT\_PIN\_LEVEL\_LOW: EcucEnumerationLiteralDef

PORT\_PIN\_LEVEL\_HIGH: EcucEnumerationLiteralDef

PortPinDirection: EcucEnumerationParamDef

PortPinLevelValue: EcucEnumerationParamDef

PortPinDirectionChangeable: EcucBooleanParamDef

PortPinId: EcucIntegerParamDef min = 1

PortNumberOfPortPins: EcucIntegerParamDef min = 1 max = 65535

symbolicNameValue = true max = 65535

**[SWS\_Port\_CONSTR\_00234]** dIf [PortEcucPartitionRef](#page-37-2) references one or more ECUC partitions, [PortPinEcucPartitionRef](#page-40-1) shall have a multiplicity of greater

43 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver

than zero and reference one or several of these ECUC partitions as well.c*()*

For details refer to the Chapter 10.3 "Published Information" in [\[4\]](#page-10-7).

<span id="page-42-0"></span>**10.4 Published Information**

<span id="page-43-0"></span>**A Not applicable requirements**

<span id="page-43-1"></span>**[SWS\_Port\_NA\_00227]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00005,](#page-13-3) [SRS\\_BSW\\_00006,](#page-13-4) [SRS\\_BSW\\_00007,](#page-13-5) [SRS\\_BSW\\_00010,](#page-13-6) [SRS\\_BSW\\_00160,](#page-13-7) [SRS\\_BSW\\_00161,](#page-13-8) [SRS\\_BSW\\_00162,](#page-13-9) [SRS\\_BSW\\_00164,](#page-13-10) [SRS\\_-](#page-13-11) [BSW\\_00167,](#page-13-11) [SRS\\_BSW\\_00168,](#page-13-12) [SRS\\_BSW\\_00170,](#page-13-13) [SRS\\_BSW\\_00172,](#page-14-3) [SRS\\_-](#page-14-4) [BSW\\_00307,](#page-14-4) [SRS\\_BSW\\_00308,](#page-14-5) [SRS\\_BSW\\_00309,](#page-14-6) [SRS\\_BSW\\_00321,](#page-14-7) [SRS\\_-](#page-14-8) [BSW\\_00325,](#page-14-8) [SRS\\_BSW\\_00328,](#page-14-9) [SRS\\_BSW\\_00330,](#page-14-10) [SRS\\_BSW\\_00331,](#page-14-11) [SRS\\_-](#page-14-12) [BSW\\_00333,](#page-14-12) [SRS\\_BSW\\_00334,](#page-14-13) [SRS\\_BSW\\_00335,](#page-14-14) [SRS\\_BSW\\_00336,](#page-14-15) [SRS\\_-](#page-14-16) [BSW\\_00341,](#page-14-16) [SRS\\_BSW\\_00342,](#page-14-17) [SRS\\_BSW\\_00343,](#page-14-18) [SRS\\_BSW\\_00344,](#page-14-19) [SRS\\_-](#page-15-5) [BSW\\_00347,](#page-15-5) [SRS\\_BSW\\_00357,](#page-15-6) [SRS\\_BSW\\_00359,](#page-15-7) [SRS\\_BSW\\_00360,](#page-15-8) [SRS\\_-](#page-18-1) [SPAL\\_12463,](#page-18-1) [SRS\\_SPAL\\_12462,](#page-18-2) [SRS\\_SPAL\\_12265,](#page-17-5) [SRS\\_SPAL\\_12092,](#page-17-6) [SRS\\_-](#page-17-7) [SPAL\\_12078,](#page-17-7) [SRS\\_SPAL\\_12077,](#page-17-8) [SRS\\_SPAL\\_12067,](#page-17-9) [SRS\\_SPAL\\_12064,](#page-17-10) [SRS\\_-](#page-17-11) [SPAL\\_12129,](#page-17-11) [SRS\\_SPAL\\_12075,](#page-17-12) [SRS\\_SPAL\\_12063,](#page-17-13) [SRS\\_SPAL\\_12169,](#page-17-14) [SRS\\_-](#page-17-15) [SPAL\\_00157,](#page-17-15) [SRS\\_SPAL\\_12069,](#page-17-16) [SRS\\_SPAL\\_12068,](#page-17-17) [SRS\\_SPAL\\_12267,](#page-17-18) [SRS\\_-](#page-17-19) [SPAL\\_12056,](#page-17-19) [SRS\\_BSW\\_00440,](#page-16-5) [SRS\\_BSW\\_00439,](#page-16-6) [SRS\\_BSW\\_00437,](#page-16-7) [SRS\\_-](#page-16-8) [BSW\\_00433,](#page-16-8) [SRS\\_BSW\\_00432,](#page-16-9) [SRS\\_BSW\\_00429,](#page-16-10) [SRS\\_BSW\\_00428,](#page-16-11) [SRS\\_-](#page-16-12) [BSW\\_00427,](#page-16-12) [SRS\\_BSW\\_00426,](#page-16-13) [SRS\\_BSW\\_00425,](#page-16-14) [SRS\\_BSW\\_00424,](#page-16-15) [SRS\\_-](#page-16-16) [BSW\\_00423,](#page-16-16) [SRS\\_BSW\\_00419,](#page-16-17) [SRS\\_BSW\\_00417,](#page-15-9) [SRS\\_BSW\\_00416,](#page-15-10) [SRS\\_-](#page-15-11) [BSW\\_00413,](#page-15-11) [SRS\\_BSW\\_00398,](#page-15-12) [SRS\\_BSW\\_00395,](#page-15-13) [SRS\\_BSW\\_00378,](#page-15-14) [SRS\\_-](#page-15-15)*

*[BSW\\_00377,](#page-15-15) [SRS\\_BSW\\_00375,](#page-15-16) [SRS\\_BSW\\_00373,](#page-15-17) [SRS\\_BSW\\_00371\)](#page-15-18)*

44 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver