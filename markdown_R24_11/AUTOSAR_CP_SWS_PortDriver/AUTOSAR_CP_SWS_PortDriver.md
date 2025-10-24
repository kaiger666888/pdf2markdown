**Document Title** Specification of Port Driver

**Document Change History**

• Editorial changes

• Removed uptrace from [\[SWS\\_Port\\_NA\\_00227\]](#page-44-0) to

• Removed uptrace from [\[SWS\\_Port\\_NA\\_00227\]](#page-44-0) to

• Proper implementation of TPS\_STDT\_00042

• Added Enum values for

• Editorial changes

published

5

1 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

[Port\\_PinDirectionType](#page-21-0)

• MCAL Multicore Distribution

• Removed [SWS\_Port\_00072] and

[SWS\_Port\_00073] and corresponding

• Changed Document Status from Final to

• MCAL Multicore Distribution (Draft)

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

SRS\_BSW\_00371

notes

SRS\_BSW\_00334

• Editorial changes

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

**Document Identification No** 40

• Removed remaining references to DEM

[\[SWS\\_Port\\_00087\]](#page-19-1), [\[SWS\\_Port\\_00087\]](#page-19-1),

• Replace PORT\_E\_PARAM\_CONFIG by

• Removed section "Variants"

[\[SWS\\_Port\\_00223\]](#page-28-0)

• Rephrased [\[SWS\\_Port\\_00077\]](#page-19-0),

• Editorial changes on Chapter 7

• Removed chapter(s) on change

• PORT\_E\_UNINIT removed from Port\_GetVersionInfo API

• Header file structure: MemMap.h changed to Port\_MemMap.h and

• Changed scope of configuration parameters from "module" to "local"

by the new SWS BSW General

• Removal of specification items covered

• Removed Port132 and updated Figure 1

• Rephrased [SWS\_Port\_00114] and

• Remove [SWS\_Port\_0105]

PORT\_E\_INIT\_FAILED

• Editorial changes

• Editorial changes

documentation

EcuM.h removed

• Formal rework

[\[SWS\\_Port\\_00075\]](#page-17-0)

• Removed Port210

• Added Chapter 12

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

5

2 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• A lot of requirements are changed to make them atomic or /and more clear. No technical content changes. Look Chapter 14 for the complete list.

• Debugging Concept Inserted.

of the port pins at run time.

• Legal disclaimer revised

• Legal disclaimer revised

• Inclusion of Port Container

requirements

added

• Inclusion of new SRS general

• Removal of redundant function: Dem\_ReportErrorEvent()

the SWS Improvements)

ES\_ALLOWED ->

description.

5

3 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

• Development errors and error codes

• Rewording of requirements (as part of

• Renaming of configuration parameter (PORT\_PIN\_DIRECTION\_CHANG

PORT\_SEP\_PIN\_DIRECTION\_API)

• Document meta information extended

improvements, alignment of API

• Small layout adaptations made

• Technical Office Improvements: wording

• Insertion of the new configuration

• Checking of Port\_GetVersionInfo.

parameter to enable or disable the mode

and updated links to generated content

• Update to Chapter 10 configuration.

4

2009-02-04 3.1.2 AUTOSAR CM • Updated document to new SWS macros

Administration • Table formatting corrected

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2009-07-24 3.1.3 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

4

• New API introduced: [Port\\_SetPinMode](#page-28-1)

PortSetPinModeApi

PortPinInitialMode

• Rewording of requirement [SWS\_Port\_00105].

PORT119 and PORT026 in

requirements matrix.

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template.

• Major changes in chapter 10

• Other changes see chapter 11

• Document structure adapted to common

• Structure of document changed partly

• Release Notes added

• New Module type definition: [Port\\_PinModeType](#page-22-0)

new file structure information

• Updated to section 5.1.2: Inclusion of

• Inclusion of new pre-processor switch

• New configurable parameter introduced:

• Removal of redundant requirements

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration • Initial Release

4 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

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

[7 Functional specification](#page-15-0) 16

[7.1 General Behaviour](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Background & Rationale](#page-15-2) . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2 Requirements](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2.1 Configuration of Port Pin Properties](#page-15-4) . . . . . . . . . . 16 [7.1.2.2 Switch port pin direction](#page-16-0) . . . . . . . . . . . . . . . . . 17 [7.1.2.3 Refresh port direction](#page-16-1) . . . . . . . . . . . . . . . . . . 17 [7.1.2.4 Configuration of unused Ports and Port Pins](#page-17-1) . . . . . . 18 [7.1.2.5 Configuration of symbolic names](#page-17-2) . . . . . . . . . . . . 18 [7.1.2.6 Atomicity of port access](#page-17-3) . . . . . . . . . . . . . . . . . 18 [7.1.3 Version Check](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3.1 Background and Rationale](#page-18-1) . . . . . . . . . . . . . . . . 19 [7.1.3.2 Requirements](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19

[7.2 Error classification](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Runtime Errors](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Production Errors](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.3 Extended Production Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . 20 [7.3 API Parameter checking](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[8 API specification](#page-20-0) 21

6 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

[8.1 Imported types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 Port\\_ConfigType](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 Port\\_PinType](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.3 Port\\_PinDirectionType](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.4 Port\\_PinModeType](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . 23

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2 Related standards and norms](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Related specification](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.3 Function definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 Port\\_Init](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.2 Port\\_SetPinDirection](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.3 Port\\_RefreshPortDirection](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 Port\\_GetVersionInfo](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.5 Port\\_SetPinMode](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4 Call-back notifications](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.5 Scheduled functions](#page-28-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6 Expected Interfaces](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.6.1 Mandatory Interfaces](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.6.2 Optional Interfaces](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.6.3 Configurable Interfaces](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . 30

[9 Sequence diagrams](#page-30-0) 31

[10 Configuration specification](#page-32-0) 33

[A Not applicable requirements](#page-44-1) 45

[B Change history of AUTOSAR traceable items](#page-45-0) 46

7 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

[lease R23-11](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [B.1.1 Added Specification Items in R23-11](#page-45-2) . . . . . . . . . . . . . . . 46 [B.1.2 Changed Specification Items in R23-11](#page-45-3) . . . . . . . . . . . . . 46 [B.1.3 Deleted Specification Items in R23-11](#page-45-4) . . . . . . . . . . . . . . 46 [B.1.4 Added Constraints in R23-11](#page-45-5) . . . . . . . . . . . . . . . . . . . 46 [B.1.5 Changed Constraints in R23-11](#page-45-6) . . . . . . . . . . . . . . . . . 46 [B.1.6 Deleted Constraints in R23-11](#page-45-7) . . . . . . . . . . . . . . . . . . 46 [B.1.7 Added Constraints in R24-11](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [B.1.8 Changed Constraints in R24-11](#page-46-1) . . . . . . . . . . . . . . . . . 47 [B.1.9 Deleted Constraints in R24-11](#page-46-2) . . . . . . . . . . . . . . . . . . 47 [B.1.10 Added Specification Items in R24-11](#page-46-3) . . . . . . . . . . . . . . . 47 [B.1.11 Changed Specification Items in R24-11](#page-46-4) . . . . . . . . . . . . . 47 [B.1.12 Deleted Specification Items in R24-11](#page-46-5) . . . . . . . . . . . . . . 47

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-45-1)

[10.1 How to read this chapter](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [10.2 Containers and configuration parameters](#page-32-2) . . . . . . . . . . . . . . . . . . 33 [10.2.1 PortConfigSet](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [10.2.2 Port](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.2.3 PortContainer](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.2.4 PortGeneral](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2.5 PortPin](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.3 Constraints](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.4 Published Information](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[9.1 Overall Configuration of Ports](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [9.2 Set the direction of a Port Pin](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31 [9.3 Refresh the direction of all Port Pins](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [9.4 Change the mode of a Port Pin](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . 32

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

8 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

**Adjacent pins on one port:**

**Name for a whole port:**

Port initialisation data shall be written to each port as efficiently as possible.

works on pins and ports which are configured by the PORT driver.

driver and DIO driver within the MCAL software layer [\[1\]](#page-10-4).

**Driver: Name for a Port Pin: Name for Subset of**

DIO Driver Channel Channel Group Port PORT Driver Port pin – Port

functions will exhibit undefined behaviour.

**Figure 1.1**

9 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

DEM Diagnostic Event Manager [\[2\]](#page-10-5) DET Default Error Tracer [\[3\]](#page-10-6) MCU MicroController Unit

Physical Level (Input) Two states are possible: LOW/HIGH Physical Level (Output) Two states are possible: LOW/HIGH

**Abbreviation / Acronym: Description:**

The following table summarizes the expressions used within the PORT driver.

Port Pin Represents a single configurable input or output pin on an MCU device.

**Table 2.1: Acronyms and abbreviations**

10 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

Port Represents a whole configurable port on an MCU device.

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-4"></span>[1] Layered Software Architecture

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

<span id="page-10-5"></span>[2] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-10-7"></span>[4] General Specification of Basic Software Modules

<span id="page-10-8"></span>[5] General Requirements on Basic Software Modules

<span id="page-10-6"></span>[3] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

AUTOSAR\_CP\_RS\_PortDriver

AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-10-2"></span>**3.2 Related standards and norms**

General], which is also valid for Port Driver.

1. EC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-10-9"></span>[6] General Requirements on SPAL

<span id="page-10-10"></span>[7] Requirements on Port Driver

<span id="page-10-11"></span>[8] Specification of MCU Driver

<span id="page-10-3"></span>**3.3 Related specification**

quired specification for Port Driver.

<span id="page-10-1"></span>**3.1 Input documents**

<span id="page-11-0"></span>**4 Constraints and assumptions**

Limitations for the PORT driver are specified as followed:

configuring different pins on the same port.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

• It is the user's responsibility to ensure that the same Port/Port pin is not being accessed in parallel by different entities in the same system, e.g. by two tasks configuring the same port or two tasks configuring the same pin, or two tasks

12 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions

<span id="page-12-0"></span>**5 Dependencies to other modules**

For details refer to the chapter 5.1.6 "Code file structure" in [\[4\]](#page-10-7).

ality.

<span id="page-12-1"></span>**5.1 File structure**

<span id="page-12-2"></span>**5.1.1 Code file structure**

Other driver modules may be dependent on the PORT driver depending on the available functionality of individual port pins on an MCU. For example, an MCU pin may be configurable as a DIO or SPI pin. Therefore, the DIO and/or the SPI driver modules may be dependent on the PORT module to configure the pin for the desired function-

13 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

[\[SWS\\_Port\\_00001\]](#page-15-5) [\[SWS\\_Port\\_00002\]](#page-24-0) [\[SWS\\_Port\\_00041\]](#page-23-0) [\[SWS\\_Port\\_00042\]](#page-23-1)

[\[SWS\\_Port\\_00004\]](#page-15-6)

[\[SWS\\_Port\\_00087\]](#page-19-1)

[\[SWS\\_Port\\_00140\]](#page-22-4)

[\[SWS\\_Port\\_00041\]](#page-23-0)

[\[SWS\\_Port\\_00121\]](#page-25-1)

[\[SWS\\_Port\\_00005\]](#page-17-4)

[\[SWS\\_Port\\_00006\]](#page-17-5)

[\[SWS\\_Port\\_00138\]](#page-16-2)

[\[SWS\\_Port\\_00043\]](#page-24-1)

[\[SWS\\_Port\\_00003\]](#page-24-2)

[\[SWS\\_Port\\_00041\]](#page-23-0)

[\[SWS\\_Port\\_00004\]](#page-15-6) [\[SWS\\_Port\\_00079\]](#page-15-7)

[\[SWS\\_Port\\_00063\]](#page-26-1) [\[SWS\\_Port\\_00086\]](#page-26-2)

[\[SWS\\_Port\\_00060\]](#page-27-1) [\[SWS\\_Port\\_00061\]](#page-27-2)

[\[SWS\\_Port\\_00041\]](#page-23-0) [\[SWS\\_Port\\_00042\]](#page-23-1)

[\[SWS\\_Port\\_00041\]](#page-23-0) [\[SWS\\_Port\\_00042\]](#page-23-1)

<span id="page-13-0"></span>**6 Requirements traceability**

<span id="page-13-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-2"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-13-11"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-12"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-13-13"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-13-18"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

for each port

pins during runtime

configured ports

interface for initialization

the configured resources

interface for de-initialization

modules shall allow the configuration of specific module parameter types at

5

14 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-13-15"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-13-16"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

<span id="page-13-17"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

link time

<span id="page-13-14"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-13-3"></span>**[SRS\_Port\_12001]** The Port driver shall allow the static

<span id="page-13-5"></span>**[SRS\_Port\_12300]** Ports and port pins that are not used

<span id="page-13-6"></span>**[SRS\_Port\_12302]** The port driver shall allow the static

<span id="page-13-4"></span>**[SRS\_Port\_12405]** The Port driver shall provide a

<span id="page-13-19"></span>**[SRS\_Port\_12406]** The Port driver shall provide a

configuration

This chapter refers to the input requirements specified in the SRS documents (Software Requirements Specifications [\[5\]](#page-10-8), [\[6\]](#page-10-9), [\[7\]](#page-10-10)) that are applicable for this software module.

The table below lists the specification items of the PORT driver SWS document that

satisfy the input requirements. Only functional requirements are referenced.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Modules shall check passed API

<span id="page-13-8"></span><span id="page-13-7"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Port\\_00051\]](#page-18-6) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Port\\_00051\]](#page-18-6)

> implemented by AUTOSAR Basic Software Modules shall be void

<span id="page-13-9"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Port\\_00051\]](#page-18-6)

configuration structure as single

shall be set to a defined state

configuration of the following options

configuration of the port pin names

service for setting the direction of port

service to refresh the direction of all

<span id="page-13-10"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Port\\_00051\]](#page-18-6) [\[SWS\\_Port\\_00087\]](#page-19-1)

post-build configuration

parameters for validity

4

**Table 6.1: Requirements Tracing**

15 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

[\[SWS\\_Port\\_00077\]](#page-19-0)

[\[SWS\\_Port\\_00218\]](#page-24-5)

[\[SWS\\_Port\\_00113\]](#page-23-2) [\[SWS\\_Port\\_00214\]](#page-23-3) [\[SWS\\_Port\\_00215\]](#page-24-3) [\[SWS\\_Port\\_00217\]](#page-24-4)

**Requirement Description Satisfied by**

driver implementations

specific behavior after a development

of controller registers shall apply to all

<span id="page-14-0"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

error detection

<span id="page-14-1"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-1"></span>**7.1 General Behaviour**

<span id="page-15-5"></span>**[SWS\_Port\_00001]**

the configuration tool.

<span id="page-15-3"></span>**7.1.2 Requirements**

<span id="page-15-6"></span>**[SWS\_Port\_00004]**

<span id="page-15-7"></span>**[SWS\_Port\_00079]**

pendent.

pins:

c

troller.c

<span id="page-15-2"></span>**7.1.1 Background & Rationale**

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-13-1)

<span id="page-15-4"></span>**7.1.2.1 Configuration of Port Pin Properties**

each port and port pin, e.g. ADC, SPI, DIO etc.c

*Upstream requirements:* [SRS\\_Port\\_12001](#page-13-3)

• Pin direction (input/output)

• Pin level initial value

*Upstream requirements:* [SRS\\_BSW\\_00159,](#page-13-2) [SRS\\_Port\\_12001](#page-13-3)

• Pin direction changeable during runtime (yes/no).

• Port mode changeable during runtime.

dThe PORT Driver module shall initialize the whole port structure of the microcon-

Note: Defining the order in which the ports and port pins are configured is the task of

dThe PORT Driver module shall allow the configuration of different functionality for

The configuration of the port (i.e. whole port or single port pin) is microcontroller de-

dThe PORT Driver module shall provide additional configurations for the MCU port/port

16 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

**[SWS\_Port\_00081]** dThe PORT Driver module shall provide a number of optional con-

**[SWS\_Port\_00082]** dThe PORT Driver module shall not provide the facility to configure

**[SWS\_Port\_00137]** dFor the port pins configured as changeable using the configuration tool, the PORT driver shall allow the user to change the direction of port pins

dIf the MCU port control hardware provides an output latch for setting the output level on a port pin, switching the port pin direction shall not alter the level set in this output

**[SWS\_Port\_00066]** dFor refreshing of the port on the microcontroller, the PORT driver shall allow the user to refresh the direction of those port pins whose direction is set by

17 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

figurations for the MCU ports and port pins (if supported by hardware):

• Type of Readback support (pin level, output register value).

pin level inversion. The default value shall be set (i.e. not inverted).c

Note: The IO Hardware Abstraction layer shall carry out level inversion.

• Slew rate control

• Input Thresholds

c

• Activation of internal pull-ups

<span id="page-16-0"></span>**7.1.2.2 Switch port pin direction**

*Upstream requirements:* [SRS\\_Port\\_12405](#page-13-4)

<span id="page-16-1"></span>**7.1.2.3 Refresh port direction**

configuration and cannot be changed dynamically.c

during runtime.c

latch.c

<span id="page-16-2"></span>**[SWS\_Port\_00138]**

• Pin driven mode (push-pull / open drain).

<span id="page-17-1"></span>**7.1.2.4 Configuration of unused Ports and Port Pins**

dThe PORT Driver module shall configure all ports and port pins that are not used (neither as GPIO nor special purpose IO) to be set to a defined state by the PORT

dThe user of the PORT Driver module shall configure the symbolic names of the port

**[SWS\_Port\_00207]** dThese symbolic names for the individual port pins (e.g. PORT\_

**[SWS\_Port\_00208]** dThe PORT Driver module's implementer shall publish the sym-

<span id="page-17-0"></span>**[SWS\_Port\_00075]** dThe PORT Driver module shall provide atomic access to all ports

An atomic access is a non interruptible access to Microcontroller registers by the use of either atomic instructions or the usage of an exclusive area (interrupt disabling for

18 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-17-4"></span>**[SWS\_Port\_00005]**

<span id="page-17-5"></span>**[SWS\_Port\_00006]**

pins of the MCU.c

and port pins.c

Note:

*Upstream requirements:* [SRS\\_Port\\_12300](#page-13-5)

<span id="page-17-2"></span>**7.1.2.5 Configuration of symbolic names**

A\_PIN\_0) shall be defined in the configuration tool.c

example) provided by the basic software scheduler module.

*Upstream requirements:* [SRS\\_Port\\_12302](#page-13-6)

bolic names through the file Port.hc

<span id="page-17-3"></span>**7.1.2.6 Atomicity of port access**

Driver module configuration.c

<span id="page-18-0"></span>**7.1.3 Version Check**

<span id="page-18-2"></span>**7.1.3.2 Requirements**

<span id="page-18-3"></span>**7.2 Error classification**

API Port\_SetPinMode service called when mode

API Port\_SetPinMode service called when mode

processor checks:

d

c

is unchangeable.

is unchangeable.

<span id="page-18-4"></span>**7.2.1 Runtime Errors**

There are no runtime errors.

<span id="page-18-5"></span>**7.2.2 Production Errors**

There are no production errors.

be identical).

<span id="page-18-1"></span>**7.1.3.1 Background and Rationale**

The integration of incompatible files shall be avoided. Minimum implementation is the version check of the header file inside the .c file (version numbers of .c and .h files shall

The Port module shall avoid the integration of incompatible files by the following pre-

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-13-7) [SRS\\_BSW\\_00337,](#page-13-8) [SRS\\_BSW\\_00385,](#page-13-9) [SRS\\_BSW\\_-](#page-13-10)

*Type of error Related error code Error value* Invalid Port Pin ID requested PORT\_E\_PARAM\_PIN 0x0A Port Pin not configured as changeable PORT\_E\_DIRECTION\_UNCHANGEABLE 0x0B API Port\_Init service called with wrong parameter PORT\_E\_INIT\_FAILED 0x0C

API service called without module initialization PORT\_E\_UNINIT 0x0F APIs called with a Null Pointer PORT\_E\_PARAM\_POINTER 0x10

19 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-18-10"></span><span id="page-18-9"></span><span id="page-18-8"></span><span id="page-18-7"></span>PORT\_E\_PARAM\_INVALID\_MODE 0x0D

<span id="page-18-13"></span><span id="page-18-12"></span><span id="page-18-11"></span>PORT\_E\_MODE\_UNCHANGEABLE 0x0E

For details refer to the chapter 5.1.8 "Version Check" in [\[4,](#page-10-7) SWS BSW General].

<span id="page-18-6"></span>**[SWS\_Port\_00051] Definiton of development errors in module Port**

[00406](#page-13-10)

<span id="page-19-2"></span>**7.2.3 Extended Production Errors**

<span id="page-19-3"></span>**7.3 API Parameter checking**

*Upstream requirements:* [SRS\\_SPAL\\_12448](#page-14-0)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-11) [SRS\\_BSW\\_00406](#page-13-10)

See table below for a list of the Det errors reported by each function.

**Function: Error Condition: Realted error value:** [Port\\_-](#page-25-2) Incorrect Port Pin ID passed [PORT\\_E\\_PARAM\\_PIN](#page-18-7)

[Port\\_Init](#page-22-5) Port\_Init service called with wrong parameter. [PORT\\_E\\_INIT\\_FAILED](#page-18-9)

Port\_SetPinMode service called when the

mode is unchangeable

dIf development error detection is enabled the Port Driver module shall check the function parameters in the order in which they are passed and skip further parameter check-

Example: For the function [Port\\_SetPinDirection](#page-25-2), the first parameter to be passed is the pin ID. This parameter shall identify the relevant port pin of the MCU's port. The second parameter passed corresponds to the direction to change on the port pin.c

dIf development error detection is enabled and the Port Driver module has detected an error, the desired functionality shall be skipped and the requested service shall return

[SetPinDirection](#page-25-2) Port Pin not configured as changeable [PORT\\_E\\_DIRECTION\\_UNCHANGEABLE](#page-18-8)

Incorrect Port Pin ID passed [PORT\\_E\\_PARAM\\_PIN](#page-18-7)

API service called prior to module initialization [PORT\\_E\\_UNINIT](#page-18-12)

Api called with a NULL Pointer Parameter [PORT\\_E\\_PARAM\\_POINTER](#page-18-13)

20 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

Port Pin Mode passed not valid [PORT\\_E\\_PARAM\\_INVALID\\_MODE](#page-18-10)

[PORT\\_E\\_MODE\\_UNCHANGEABLE](#page-18-11)

<span id="page-19-0"></span>**[SWS\_Port\_00077]**

ing if one check fails.

<span id="page-19-1"></span>**[SWS\_Port\_00087]**

without any action.c

[Port\\_SetPinMode](#page-28-1)

[SetPinDirection](#page-25-2), [Port\\_SetPinMode](#page-28-1) [Port\\_RefreshPort-](#page-26-3)

[GetVersionInfo](#page-27-3)

[Port\\_-](#page-25-2)

[Direction](#page-26-3)

[Port\\_-](#page-27-3)

There are no extended production errors.

<span id="page-20-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-20-7"></span>**[SWS\_Port\_00129] Definition of imported datatypes of module Port** d

Std\_Types.h Std\_VersionInfoType

<span id="page-20-8"></span>**[SWS\_Port\_00228] Definition of datatype Port\_ConfigType** d

*Comment* The contents of the initialization data structure are specific to the

microcontroller.

<span id="page-20-5"></span>5

21 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

*Description* Type of the external data structure containing the initialization data for this module.

<span id="page-20-6"></span>Hardware Dependent Structure *Type* –

<span id="page-20-9"></span>**[SWS\_Port\_00229] Definition of datatype Port\_PinType** d

<span id="page-20-1"></span>**8.1 Imported types**

<span id="page-20-2"></span>**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 Port\_ConfigType**

*Available via* Port.h

<span id="page-20-4"></span>**8.2.2 Port\_PinType**

*Name* Port\_PinType

*Kind* Type *Derived from* uint

*Name* Port\_ConfigType *Kind* Structure

c

*Elements*

c

The type should be chosen for the specific MCU platform (best

performance).

4 *Range* 0 - <number of port pins:> – Shall cover all available port pins.

**[SWS\_Port\_00013]** dThe type [Port\\_PinType](#page-20-5) shall be used for the symbolic name

**[SWS\_Port\_00219]** dThe type [Port\\_PinType](#page-20-5) shall be uint8, uint16 or uint32

<span id="page-21-3"></span><span id="page-21-2"></span><span id="page-21-0"></span>PORT\_PIN\_OUT 0x01 Sets port pin as output.

**[SWS\_Port\_00046]** dThe type [Port\\_PinDirectionType](#page-21-0) is a type for defining the

**[SWS\_Port\_00220]** dThe type [Port\\_PinDirectionType](#page-21-0) shall be of enumeration

22 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

Note: The user shall use the symbolic names provided by the configuration tool.

**[SWS\_Port\_00230] Definition of datatype Port\_PinDirectionType** d

*Range* PORT\_PIN\_IN 0x00 Sets port pin as input.

type having range as [PORT\\_PIN\\_IN](#page-21-2) and [PORT\\_PIN\\_OUT](#page-21-3).c

*Description* Data type for the symbolic name of a port pin.

*Available via* Port.h

based on the specific MCU platform.c

<span id="page-21-1"></span>**8.2.3 Port\_PinDirectionType**

*Name* Port\_PinDirectionType

*Description* Possible directions of a port pin.

*Kind* Enumeration

*Available via* Port.h

direction of a Port Pin.c

c

of a Port Pin.c

c

be configurable on one pin, the range shall be determined by the

implementation.

<span id="page-22-1"></span>**8.2.4 Port\_PinModeType**

*Kind* Type *Derived from* uint

*Available via* Port.h

(type [Port\\_PinModeType](#page-22-0)).c

<span id="page-22-2"></span>**8.3 Function definitions**

*Upstream requirements:* [SRS\\_BSW\\_00358](#page-13-12)

*Syntax* void Port\_Init (

)

*Service Name* Port\_Init

*Service ID [hex]* 0x00

This is a list of functions provided for upper layer modules.

<span id="page-22-4"></span>**[SWS\_Port\_00140] Definition of API function Port\_Init**

<span id="page-22-5"></span>[const Port\\_ConfigType\\*](#page-20-6) ConfigPtr

5

23 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

call [Port\\_SetPinMode](#page-28-1).c

c

uint32.c

<span id="page-22-3"></span>**8.3.1 Port\_Init**

d

<span id="page-22-0"></span>*Name* Port\_PinModeType

*Description* Different port pin modes.

<span id="page-22-6"></span>**[SWS\_Port\_00231] Definition of datatype Port\_PinModeType** d

*Range* Implementation specific – As several port pin modes shall

**[SWS\_Port\_00124]** dA port pin shall be configurable with a number of port pin modes

**[SWS\_Port\_00212]** dThe type [Port\\_PinModeType](#page-22-0) shall be used with the function

**[SWS\_Port\_00221]** dThe type [Port\\_PinModeType](#page-22-0) shall be uint8, uint16 or

<span id="page-23-4"></span>4

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-13-1) [SRS\\_BSW\\_00404,](#page-13-13) [SRS\\_SPAL\\_12263,](#page-13-14) [SRS\\_SPAL\\_-](#page-13-15)

dThe function [Port\\_Init](#page-22-5) shall initialize ALL ports and port pins with the configuration

**[SWS\_Port\_00078]** dThe Port Driver module's environment shall call the function

**[SWS\_Port\_00213]** dIf [Port\\_Init](#page-22-5) function is not called first, then no operation can

The function [Port\\_Init](#page-22-5) shall apply the following rules regarding initialisation of con-

dIf the hardware allows for only one usage of the register, the driver module

dIf the register can affect several hardware modules and if it is an I/O register it

24 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

implementing that functionality is responsible for initializing the register.c

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-13-1) [SRS\\_SPAL\\_12057,](#page-13-15) [SRS\\_SPAL\\_12125](#page-13-16)

dThe function [Port\\_Init](#page-22-5) shall initialize all configured resources.c

[12057,](#page-13-15) [SRS\\_SPAL\\_12125](#page-13-16)

*Parameters (in)* ConfigPtr Pointer to configuration set.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Initializes the Port Driver module.

set pointed to by the parameter [ConfigPtr](#page-23-4).c

occur on the MCU ports and port pins.c

[Port\\_Init](#page-22-5) first in order to initialize the port for use.c

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-14-1)

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-14-1)

shall be initialised by this PORT driver.c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Port.h

<span id="page-23-0"></span>**[SWS\_Port\_00041]**

<span id="page-23-1"></span>**[SWS\_Port\_00042]**

troller registers.

<span id="page-23-2"></span>• **[SWS\_Port\_00113]**

<span id="page-23-3"></span>• **[SWS\_Port\_00214]**

c

<span id="page-24-3"></span>• **[SWS\_Port\_00215]**

<span id="page-24-4"></span>• **[SWS\_Port\_00217]**

<span id="page-24-5"></span>• **[SWS\_Port\_00218]**

code.c

<span id="page-24-1"></span>**[SWS\_Port\_00043]**

<span id="page-24-0"></span>**[SWS\_Port\_00002]**

to an initial state.c

<span id="page-24-2"></span>**[SWS\_Port\_00003]**

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-14-1)

it shall be initialised by the MCU driver [\[8\]](#page-10-11).c

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-14-1)

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-14-1)

initialised by the startup code.c

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-13-15)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-13-1)

*Upstream requirements:* [SRS\\_SPAL\\_12163](#page-13-17)

dIf the register can affect several hardware modules and if it is not an I/O register,

dOne-time writable registers that require initialisation directly after reset shall be

dAll the other registers not mentioned before, shall be initialised by the start-up

dThe function [Port\\_Init](#page-22-5) shall avoid glitches and spikes on the affected port pins.c

**[SWS\_Port\_00071]** dThe Port Driver module's environment shall call the function [Port\\_Init](#page-22-5) after a reset in order to reconfigure the ports and port pins of the MCU.c

dThe function [Port\\_Init](#page-22-5) shall initialize all variables used by the PORT driver module

dThe Port Driver module's environment may also uses the function [Port\\_Init](#page-22-5) to initialize the driver software and reinitialize the ports and port pins to another configured

Note: In some cases, MCU port control hardware provides an output latch for setting

25 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

state depending on the configuration set passed to this function.c

the output level on a port pin that may be used as a DIO port pin.

<span id="page-25-3"></span>**[SWS\_Port\_00055]** dThe function [Port\\_Init](#page-22-5) shall set the port pin output latch to a default level (defined during configuration) before setting the port pin direction to

Requirement [\[SWS\\_Port\\_00055\]](#page-25-3) ensures that the default level is immediately output

Example: On some MCU's, after a power-on-reset, a DIO configurable port pin will be configured as an input pin. If the required configuration of the port pin is an output pin, then the function [Port\\_Init](#page-22-5) shall ensure that the default level is set before switching

dThe function [Port\\_Init](#page-22-5) shall always have a pointer as a parameter, even though for the configuration variant VARIANT-PRE-COMPILE, no configuration set shall be given. In this case, the Port Driver module's environment shall pass a NULL pointer to the

The Port Driver module's environment shall not call the function [Port\\_Init](#page-22-5) during a running operation. This shall only apply if there is more than one caller of the PORT

Configuration of [Port\\_Init](#page-22-5): All port pins and their functions, and alternate functions

**[SWS\_Port\_00141] Definition of API function Port\_SetPinDirection** d

[Port\\_PinDirectionType](#page-21-0) Direction

Direction Port Pin Direction

5

26 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

on the port pin when it is set to an output port pin.

the functionality of the port pin from input to output.

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-13-18)

shall be configured by the configuration tool.

<span id="page-25-0"></span>**8.3.2 Port\_SetPinDirection**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Port\_SetPinDirection

*Syntax* void Port\_SetPinDirection (

)

*Description* Sets the port pin direction

<span id="page-25-2"></span>[Port\\_PinType](#page-20-5) Pin,

*Parameters (in)* Pin Port Pin ID number

output.c

<span id="page-25-1"></span>**[SWS\_Port\_00121]**

function [Port\\_Init](#page-22-5).c

module.

4

dThe function [Port\\_SetPinDirection](#page-25-2) shall set the port pin direction during run-

**[SWS\_Port\_00054]** dThe function [Port\\_SetPinDirection](#page-25-2) shall be re-entrant if ac-

dThe function [Port\\_SetPinDirection](#page-25-2) shall only be available to the user if the precompile parameter [PortSetPinDirectionApi](#page-36-0) is set to TRUE. If set to FALSE, the

Configuration of [Port\\_SetPinDirection](#page-25-2): All ports and port pins shall be configured

**[SWS\_Port\_00142] Definition of API function Port\_RefreshPortDirection** d

27 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

*Available via* Port.h

*Upstream requirements:* [SRS\\_Port\\_12405](#page-13-4)

cessing different pins independent of a port.c

function [Port\\_SetPinDirection](#page-25-2) is not available.c

*Upstream requirements:* [SRS\\_Port\\_12405](#page-13-4)

by the configuration tool. See PORT117.

<span id="page-26-0"></span>**8.3.3 Port\_RefreshPortDirection**

<span id="page-26-3"></span>*Service Name* Port\_RefreshPortDirection

*Description* Refreshes port direction.

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Port.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Port\_RefreshPortDirection ( void )

<span id="page-26-1"></span>**[SWS\_Port\_00063]**

<span id="page-26-2"></span>**[SWS\_Port\_00086]**

c

time.c

<span id="page-27-1"></span>**[SWS\_Port\_00060]**

<span id="page-27-2"></span>**[SWS\_Port\_00061]**

<span id="page-27-0"></span>**8.3.4 Port\_GetVersionInfo**

*Service ID [hex]* 0x03

*Return value* None

*Available via* Port.h

case the value is a NULL pointer.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Port\_GetVersionInfo

*Syntax* void Port\_GetVersionInfo (

*Description* Returns the version information of this module.

)

*Upstream requirements:* [SRS\\_Port\\_12406](#page-13-19)

*Upstream requirements:* [SRS\\_Port\\_12406](#page-13-19)

dThe function [Port\\_RefreshPortDirection](#page-26-3) shall refresh the direction of all con-

dThe function [Port\\_RefreshPortDirection](#page-26-3) shall exclude those port pins from re-

freshing that are configured as 'pin direction changeable during runtime'.c

The configuration tool shall provide names for each configured port pin.

**[SWS\_Port\_00143] Definition of API function Port\_GetVersionInfo** d

<span id="page-27-3"></span>Std\_VersionInfoType\* versioninfo

**[SWS\_Port\_00225]** dif Det is enabled, the parameter versioninfo shall be

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

checked for being NULL. The error [PORT\\_E\\_PARAM\\_POINTER](#page-18-13) shall be reported in

28 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

figured ports to the configured direction ([PortPinDirection](#page-38-1)).c

<span id="page-28-2"></span>**8.3.5 Port\_SetPinMode**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Port.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Description* Sets the port pin mode.

the referenced pin during runtime.c

different pins, independent of a port.c

configuration tool. See PORT117.

<span id="page-28-3"></span>**8.4 Call-back notifications**

<span id="page-28-4"></span>**8.5 Scheduled functions**

*Service Name* Port\_SetPinMode

*Syntax* void Port\_SetPinMode (

)

**[SWS\_Port\_00145] Definition of API function Port\_SetPinMode** d

Mode New Port Pin mode to be set on port pin.

**[SWS\_Port\_00125]** dThe function [Port\\_SetPinMode](#page-28-1) shall set the port pin mode of

**[SWS\_Port\_00128]** dThe function [Port\\_SetPinMode](#page-28-1) shall be re-entrant if accessing

<span id="page-28-0"></span>**[SWS\_Port\_00223]** dIf Det is enabled, the function [Port\\_SetPinMode](#page-28-1) shall report

[PORT\\_E\\_MODE\\_UNCHANGEABLE](#page-18-11) error and return without any other action, if the pa-

Configuration of [Port\\_SetPinMode](#page-28-1): All ports and port pins shall be configured by the

There are no callback notifications from the PORT driver. The callback notifications are

29 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

implemented in another module (ICU Driver and/or complex drivers).

There are no scheduled functions within the PORT Driver.

<span id="page-28-1"></span>[Port\\_PinType](#page-20-5) Pin, [Port\\_PinModeType](#page-22-0) Mode

*Parameters (in)* Pin Port Pin ID number

rameter [PortPinModeChangeable](#page-41-0) is set to FALSE.c

<span id="page-29-0"></span>**8.6 Expected Interfaces**

<span id="page-29-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-29-2"></span>**8.6.2 Optional Interfaces**

<span id="page-29-3"></span>**8.6.3 Configurable Interfaces**

None

c

None

of the module.

In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-29-4"></span>**[SWS\_Port\_00146] Definition of optional interfaces requested by module Port** d

30 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

Det\_ReportError Det.h Service to report development errors.

Port

--

Port

-

 

 

 

 -

 

<span id="page-30-0"></span>**9 Sequence diagrams**

<span id="page-30-1"></span>**9.1 Overall Configuration of Ports**

<span id="page-30-2"></span>**9.2 Set the direction of a Port Pin**

Port\_SetPinDirection(Port\_PinType,

Port\_PinDirectionType)

User «module»

Port\_Init()

**Figure 9.1: Overall Configuration of Ports**

User «module»

Port\_SetPinDirection()

**Figure 9.2: Set the direction of a Port Pin**

31 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

Port\_Init(const Port\_ConfigType\*)

Port

-

 

-

 

 

 

«module» Port

<span id="page-31-0"></span>**9.3 Refresh the direction of all Port Pins**

<span id="page-31-1"></span>**9.4 Change the mode of a Port Pin**

User

User «module»

Port\_RefreshPortDirection()

**Figure 9.3: Refresh the direction of all Port Pins**

Port\_SetPinMode(Port\_PinType, Port\_PinModeType)

Port\_SetPinMode()

**Figure 9.4: Change the mode of a Port Pin**

32 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

-

 

 

Port\_RefreshPortDirection()

<span id="page-32-0"></span>**10 Configuration specification**

<span id="page-32-1"></span>**10.1 How to read this chapter**

<span id="page-32-3"></span>**10.2.1 PortConfigSet**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Container Name** PortConfigSet

**Parent Container** [Port](#page-33-2)

PORT

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-32-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-32-2) specifies the structure (containers) and the parameters of the module

For details refer to the Chapter 10.1 "Introduction to configuration specification" in [\[4\]](#page-10-7).

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Port\_00232]** dThe PORT module shall reject configurations with partition map-

**[ECUC\_Port\_00121] Definition of EcucParamConfContainerDef PortConfigSet** d

33 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-32-4"></span>AUTOSAR Port module.

**Container Name Multiplicity Scope / Dependency**

[PortContainer](#page-33-3) 1..\* Container collecting the PortPins.

intend to leave Chapter [10.1](#page-32-1) in the specification to guarantee comprehension.

Section [10.3](#page-43-0) specifies published information of the module PORT.

<span id="page-32-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapters [7](#page-15-0) and Chapter [8.](#page-20-0)

pings which are not supported by the implementation.c

<span id="page-33-0"></span>**10.2.2 Port**

**Included Containers**

c

**Module Name** Port

**Post-Build Variant Support** true

Port: EcucModuleDef

upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-33-1"></span>**10.2.3 PortContainer**

**Configuration Parameters**

**Included Parameters**

**Container Name** PortContainer **Parent Container** [PortConfigSet](#page-32-4)

**Description** Container collecting the PortPins.

**Parameter Name Multiplicity ECUC ID**

[PortNumberOfPortPins](#page-34-0) 1 [\[ECUC\\_Port\\_00124\]](#page-34-1)

**[ECUC\_Port\_00135] Definition of EcucModuleDef Port** d

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[PortConfigSet](#page-32-4) 1 This container contains the configuration parameters and sub

[PortGeneral](#page-35-1) 1 Module wide configuration parameters of the PORT driver.

+container

+container

<span id="page-33-3"></span>**Figure 10.1: Port Configuration Overview**

**[ECUC\_Port\_00122] Definition of EcucParamConfContainerDef PortContainer** d

34 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-33-2"></span>containers of the AUTOSAR Port module.

PortGeneral: EcucParamConfContainerDef

> PortConfigSet: EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 1

**Description** Configuration of the Port module.

**Container Name Multiplicity Scope / Dependency**

PORT\_PIN\_MODE\_DIO: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_DIO\_GPT: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_DIO\_WDG: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_ADC: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_MEM: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_PWM: EcucEnumerationLiteralDef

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

PORT\_PIN\_MODE\_SPI: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_ICU: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_CAN: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_LIN: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_FLEXRAY: EcucEnumerationLiteralDef

**Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** PortNumberOfPortPins

**Type** EcucIntegerParamDef

**Parent Container** [PortContainer](#page-33-3)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

PortConfigSet: EcucParamConfContainerDef

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

-

PortPin: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

PortContainer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

+container

-

 

 - - 

 
-

-

 

+parameter

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

[PortPin](#page-38-2) 1..\* Configuration of the individual port pins.

**Description** The number of specified PortPins in this PortContainer.

<span id="page-34-1"></span>**[ECUC\_Port\_00124] Definition of EcucIntegerParamDef PortNumberOfPortPins** d

<span id="page-34-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

PortPinMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.2: PortContainer Parameters Overview**

35 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-35-0"></span>**10.2.4 PortGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-35-1"></span>**Container Name** PortGeneral **Parent Container** [Port](#page-33-2)

**Parameter Name** PortDevErrorDetect **Parent Container** [PortGeneral](#page-35-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**[ECUC\_Port\_00117] Definition of EcucParamConfContainerDef PortGeneral** d

<span id="page-35-3"></span>**[ECUC\_Port\_00123] Definition of EcucBooleanParamDef PortDevErrorDetect** d

<span id="page-35-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

36 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Description** Module wide configuration parameters of the PORT driver.

**Parameter Name Multiplicity ECUC ID**

[PortDevErrorDetect](#page-35-2) 1 [\[ECUC\\_Port\\_00123\]](#page-35-3) [PortSetPinDirectionApi](#page-36-0) 1 [\[ECUC\\_Port\\_00131\]](#page-36-1) [PortSetPinModeApi](#page-36-2) 1 [\[ECUC\\_Port\\_00132\]](#page-36-3) [PortVersionInfoApi](#page-36-4) 1 [\[ECUC\\_Port\\_00133\]](#page-36-5) [PortEcucPartitionRef](#page-37-0) 0..\* [\[ECUC\\_Port\\_00136\]](#page-37-1)

<span id="page-36-1"></span>**[ECUC\_Port\_00131] Definition of EcucBooleanParamDef PortSetPinDirectionApi**

**Description** Pre-processor switch to enable / disable the use of the function Port\_SetPinDirection().

Function Port\_SetPinDirection() is not available.

**Link time** –

**Post-build time** –

<span id="page-36-3"></span>**[ECUC\_Port\_00132] Definition of EcucBooleanParamDef PortSetPinModeApi** d

**Description** Pre-processor switch to enable / disable the use of the function Port\_SetPinMode().

**Pre-compile time** X All Variants

Port\_SetPinMode() is not available.

**Link time** –

**Post-build time** –

<span id="page-36-5"></span>**[ECUC\_Port\_00133] Definition of EcucBooleanParamDef PortVersionInfoApi** d

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

5

37 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-36-0"></span>TRUE: Enabled - Function Port\_SetPinDirection() is available. FALSE: Disabled -

<span id="page-36-2"></span>true: Enabled - Function Port\_SetPinMode() is available. false: Disabled - Function

<span id="page-36-4"></span>information. true: Version info API enabled. false: Version info API disabled.

d

c

c

**Parameter Name** PortSetPinDirectionApi

**Type** EcucBooleanParamDef

**Parent Container** [PortGeneral](#page-35-1)

**Scope / Dependency** scope: local

**Parameter Name** PortSetPinModeApi **Parent Container** [PortGeneral](#page-35-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** PortVersionInfoApi **Parent Container** [PortGeneral](#page-35-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Value Configuration Class**

> PortDevErrorDetect: EcucBooleanParamDef

PortSetPinDirectionApi: EcucBooleanParamDef

PortVersionInfoApi: EcucBooleanParamDef

PortSetPinModeApi: EcucBooleanParamDef

defaultValue = false

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false

+parameter

+parameter

+destination

+parameter

+parameter

4

**Post-build time** –

<span id="page-37-1"></span>**[ECUC\_Port\_00136] Definition of EcucReferenceDef PortEcucPartitionRef** d

**Description** Maps the Port driver to zero a multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

PortGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

PortEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.3: PortGeneral Parameters Overview**

38 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

+reference

+container

The top level Port Driver container holds parameters that apply to the PORT configu-

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-37-0"></span>available in this partition.

**Scope / Dependency** scope: local

**Parameter Name** PortEcucPartitionRef **Parent Container** [PortGeneral](#page-35-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

ration.

<span id="page-38-0"></span>**10.2.5 PortPin**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** PortPinDirection **Parent Container** [PortPin](#page-38-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

<span id="page-38-2"></span>**Container Name** PortPin **Parent Container** [PortContainer](#page-33-3)

**Description** Configuration of the individual port pins.

**Parameter Name Multiplicity ECUC ID**

[PortPinDirection](#page-38-1) 1 [\[ECUC\\_Port\\_00125\]](#page-38-3) [PortPinDirectionChangeable](#page-39-0) 1 [\[ECUC\\_Port\\_00126\]](#page-39-1) [PortPinId](#page-39-2) 1 [\[ECUC\\_Port\\_00127\]](#page-39-3) [PortPinInitialMode](#page-39-4) 1 [\[ECUC\\_Port\\_00128\]](#page-39-5) [PortPinLevelValue](#page-40-0) 1 [\[ECUC\\_Port\\_00129\]](#page-40-1) [PortPinMode](#page-40-2) 1..\* [\[ECUC\\_Port\\_00130\]](#page-40-3) [PortPinModeChangeable](#page-41-0) 1 [\[ECUC\\_Port\\_00134\]](#page-41-1) [PortPinEcucPartitionRef](#page-42-0) 0..\* [\[ECUC\\_Port\\_00137\]](#page-42-1)

<span id="page-38-3"></span>**[ECUC\_Port\_00125] Definition of EcucEnumerationParamDef PortPinDirection** d

**Description** The initial direction of the pin (IN or OUT). If the direction is not changeable, the value

Implementation Type: Port\_PinDirectionType

The direction must match the pin mode. E.g. a pin used for an ADC must be configured

PORT\_PIN\_OUT Port Pin direction set as output

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-38-1"></span>configured here is fixed.

**Range** PORT\_PIN\_IN Port Pin direction set as input

**Link time** –

39 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

to be an in port.

**[ECUC\_Port\_00118] Definition of EcucParamConfContainerDef PortPin** d

<span id="page-39-1"></span>**[ECUC\_Port\_00126] Definition of EcucBooleanParamDef PortPinDirection**

**Description** Parameter to indicate if the direction is changeable on a port pin during runtime. true:

**Link time** –

**Description** Pin Id of the port pin. This value will be assigned to the symbolic name derived from

**Pre-compile time** X All Variants

<span id="page-39-3"></span>**[ECUC\_Port\_00127] Definition of EcucIntegerParamDef PortPinId** d

<span id="page-39-2"></span>the port pin container short name.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Port pin mode from mode list for use with Port\_Init() function.

**Range** PORT\_PIN\_MODE\_ADC Port Pin used by ADC

<span id="page-39-5"></span>**[ECUC\_Port\_00128] Definition of EcucEnumerationParamDef PortPinInitialMode**

PORT\_PIN\_MODE\_CAN Port Pin used for CAN

<span id="page-39-4"></span>5

40 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-39-0"></span>Port Pin direction changeable enabled. false: Port Pin direction changeable disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Changeable** d

**Parameter Name** PortPinDirectionChangeable

**Type** EcucBooleanParamDef

**Parent Container** [PortPin](#page-38-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** PortPinId **Parent Container** [PortPin](#page-38-2)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** PortPinInitialMode

**Type** EcucEnumerationParamDef

**Parent Container** [PortPin](#page-38-2)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

c

c

d

4

PORT\_PIN\_MODE\_DIO Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_DIO\_GPT Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_DIO\_WDG Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_MEM Port Pin used for external memory under control of a memory driver.

PORT\_PIN\_MODE\_FLEXRAY Port Pin used for FlexRay PORT\_PIN\_MODE\_ICU Port Pin used by ICU PORT\_PIN\_MODE\_LIN Port Pin used for LIN

PORT\_PIN\_MODE\_PWM Port Pin used by PWM PORT\_PIN\_MODE\_SPI Port Pin used by SPI

**Link time** –

<span id="page-40-1"></span>**[ECUC\_Port\_00129] Definition of EcucEnumerationParamDef PortPinLevelValue**

<span id="page-40-0"></span>PORT\_PIN\_LEVEL\_LOW Port Pin level is LOW

**Link time** –

<span id="page-40-3"></span>**[ECUC\_Port\_00130] Definition of EcucEnumerationParamDef PortPinMode** d

**Description** Port pin mode from mode list. Note that more than one mode is allowed by default.

5

41 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-40-2"></span>That way it is e.g. possible to combine DIO with another mode such as ICU.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** PortPinLevelValue

**Description** Port Pin Level value from Port pin list.

**Range** PORT\_PIN\_LEVEL\_HIGH Port Pin level is High

**Type** EcucEnumerationParamDef

**Parent Container** [PortPin](#page-38-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** PortPinMode **Parent Container** [PortPin](#page-38-2)

**Multiplicity** 1..\*

**Value Configuration Class**

**Value Configuration Class**

c

d

c

under control of the DIO driver.

under control of the watchdog driver.

under control of the general purpose timer driver.

4

PORT\_PIN\_MODE\_ADC Port Pin used by ADC PORT\_PIN\_MODE\_CAN Port Pin used for CAN

PORT\_PIN\_MODE\_FLEXRAY Port Pin used for FlexRay PORT\_PIN\_MODE\_ICU Port Pin used by ICU PORT\_PIN\_MODE\_LIN Port Pin used for LIN

PORT\_PIN\_MODE\_PWM Port Pin used by PWM

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-41-0"></span>Port Pin mode changeable allowed. False: Port Pin mode changeable not permitted.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

PORT\_PIN\_MODE\_SPI Port Pin used by SPI

**Link time** –

**Link time** –

<span id="page-41-1"></span>**[ECUC\_Port\_00134] Definition of EcucBooleanParamDef PortPinModeChange-**

**Description** Parameter to indicate if the mode is changeable on a port pin during runtime. True:

**Link time** –

42 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

PORT\_PIN\_MODE\_DIO Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_DIO\_GPT Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_DIO\_WDG Port Pin configured for DIO. It shall be used

PORT\_PIN\_MODE\_MEM Port Pin used for external memory under control of a memory driver.

under control of the DIO driver.

under control of the watchdog driver.

under control of the general purpose timer driver.

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [PortPin](#page-38-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** PortPinModeChangeable

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**able** d

**Range**

<span id="page-42-1"></span>**[ECUC\_Port\_00137] Definition of EcucReferenceDef PortPinEcucPartitionRef** d

**Description** Maps the Port pin to zero a multiple ECUC partitions. The ECUC partitions referenced

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

PortConfigSet: EcucParamConfContainerDef

PortPin: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

PortContainer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-42-0"></span>are a subset of the ECUC partitions where the Port driver is mapped to.

PortPinMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.4: PortPin Parameters Overview**

43 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

PortPinInitialMode: EcucEnumerationParamDef

PortPinModeChangeable: EcucBooleanParamDef

PortPinEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination +reference

PORT\_PIN\_IN: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PORT\_PIN\_OUT: EcucEnumerationLiteralDef

PORT\_PIN\_LEVEL\_LOW: EcucEnumerationLiteralDef

PORT\_PIN\_LEVEL\_HIGH: EcucEnumerationLiteralDef

PortPinDirection: EcucEnumerationParamDef

PortPinLevelValue: EcucEnumerationParamDef

PortPinDirectionChangeable: EcucBooleanParamDef

symbolicNameValue = true max = 65535

PortPinId: EcucIntegerParamDef min = 1

PortNumberOfPortPins: EcucIntegerParamDef min = 1 max = 65535

**Parameter Name** PortPinEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [PortPin](#page-38-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

+container

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-43-0"></span>**10.3 Constraints**

[PartitionRef](#page-37-0).c

<span id="page-43-1"></span>**10.4 Published Information**

**[SWS\_Port\_CONSTR\_00233]** dThe ECUC partitions referenced by [PortPinEcuc-](#page-42-0)[PartitionRef](#page-42-0) shall be a subset of the ECUC partitions referenced by [PortEcuc-](#page-37-0)

**[SWS\_Port\_CONSTR\_00234]** dIf [PortEcucPartitionRef](#page-37-0) references one or more ECUC partitions, [PortPinEcucPartitionRef](#page-42-0) shall have a multiplicity of greater

44 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

than zero and reference one or several of these ECUC partitions as well.c

For details refer to the Chapter 10.3 "Published Information" in [\[4\]](#page-10-7).

<span id="page-44-1"></span>**A Not applicable requirements**

00373

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_-

45 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_- 00170, SRS\_BSW\_00172, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_- 00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_- 00342, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00347, SRS\_BSW\_00357, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_SPAL\_- 12463, SRS\_SPAL\_12462, SRS\_SPAL\_12265, SRS\_SPAL\_12092, SRS\_SPAL\_12078, SRS\_SPAL\_12077, SRS\_SPAL\_12067, SRS\_- SPAL\_12064, SRS\_SPAL\_12129, SRS\_SPAL\_12075, SRS\_SPAL\_- 12063, SRS\_SPAL\_12169, SRS\_SPAL\_00157, SRS\_SPAL\_12069, SRS\_SPAL\_12068, SRS\_SPAL\_12267, SRS\_SPAL\_12056, SRS\_- BSW\_00440, SRS\_BSW\_00439, SRS\_BSW\_00437, SRS\_BSW\_00433, SRS\_BSW\_00432, SRS\_BSW\_00429, SRS\_BSW\_00428, SRS\_BSW\_- 00427, SRS\_BSW\_00426, SRS\_BSW\_00425, SRS\_BSW\_00424, SRS\_BSW\_00423, SRS\_BSW\_00419, SRS\_BSW\_00417, SRS\_BSW\_- 00416, SRS\_BSW\_00413, SRS\_BSW\_00398, SRS\_BSW\_00395, SRS\_BSW\_00378, SRS\_BSW\_00377, SRS\_BSW\_00375, SRS\_BSW\_-

<span id="page-44-0"></span>**[SWS\_Port\_NA\_00227]**

<span id="page-45-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R23-11**

none

<span id="page-45-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-45-3"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_Port\\_00129\]](#page-20-7) Definition of imported datatypes of module Port [\[SWS\\_Port\\_00146\]](#page-29-4) Definition of optional interfaces in module Port

[\[SWS\\_Port\\_00228\]](#page-20-8) Definition of datatype Port\_ConfigType [\[SWS\\_Port\\_00229\]](#page-20-9) Definition of datatype Port\_PinType

[\[SWS\\_Port\\_00231\]](#page-22-6) Definition of datatype Port\_PinModeType

<span id="page-45-4"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-45-5"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-45-6"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-45-7"></span>**B.1.6 Deleted Constraints in R23-11**

**Number Heading**

[\[SWS\\_Port\\_NA\\_-](#page-44-0)

[00227\]](#page-44-0)

none

none

none

none

<span id="page-45-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Changed Specification Items in R23-11**

46 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

<span id="page-46-0"></span>**B.1.7 Added Constraints in R24-11**

<span id="page-46-1"></span>**B.1.8 Changed Constraints in R24-11**

<span id="page-46-2"></span>**B.1.9 Deleted Constraints in R24-11**

<span id="page-46-3"></span>**B.1.10 Added Specification Items in R24-11**

<span id="page-46-4"></span>**B.1.11 Changed Specification Items in R24-11**

<span id="page-46-5"></span>**B.1.12 Deleted Specification Items in R24-11**

47 of 47 Document ID 40: AUTOSAR\_CP\_SWS\_PortDriver

none

none

none

none

none

none