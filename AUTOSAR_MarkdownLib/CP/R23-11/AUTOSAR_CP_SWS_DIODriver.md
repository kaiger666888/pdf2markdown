**Document Title** Specification of DIO Driver

**Document Change History**

• Editorial changes

editorial changes

• Cleaned return codes

published

• Cleaned error classification

• MCALMulticoreDistribution (CONC\_639)

• Changed Document Status from Final to

• Introduced MaskedWritePort API

• Removed unused artifacts

• Editorial changes

5

1 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

• Minor corrections / clarifications /

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

**Document Identification No** 20

• Removed [SWS\_Dio\_00065]

• Removed the definition of the

• DET Renaming and Extension

precompile configuration

• DIO: ReadChannelGroup /

• Changed DioChannelId, DioPortId

Incorporation

removed.

Interfaces

• Editorial changes

documentation

• Changed 'MemMap.h' to 'Dio\_MemMap.h'

• Added Subchapter 3.x

• Removed Dem.h from

• Replaced content of "7.6.2 Runtime

• Replaced content of "7.6.3 Transient Faults" by "There are no transient faults

"configuration variants" from 10.1.1

• Changed Figure 2: Include File Structure

WriteChannelGroup pointer parameters. Provided support for Link time only.

• The generation of link-time parameters aggregated by a postBuildChangeable

container may not be possible. Reference to SWS\_BSW\_00380 is

• Formalization of Service Interfaces

• Revised return values of Service

• Removed chapter(s) on change

• Updated chapter 10 for 'Scope' values

• Requirement IDs changed to new format

[SWS\_Dio\_00171] and added new requirement [\[SWS\\_Dio\\_00194\]](#page-12-0)

Errors" by "There are no runtime errors."

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

5

2 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Added a new API "Dio\_LevelType

• Removed requirement DIO174 and rephrased [SWS\_Dio\_00106].

[Dio\\_GetVersionInfo](#page-29-0).

• Legal disclaimer revised

• Legal disclaimer revised

DIO\_PORT\_OFFSET

modules

• Clarification of [\[SWS\\_Dio\\_00014\]](#page-19-0)

• DioVersionInfoApi added to DIO071

• Clean up of configuration parameters and header file inclusion structure

• Harmonized initialization with MCAL

• Added explanation on dependency between DIO\_PORT\_MASK and

• Document meta information extended

• Small layout adaptations made

• Optional inclusion of the DEM header file

• Added requirements [SWS\_DIO\_00188] and [\[SWS\\_Dio\\_00189\]](#page-30-1), to report DET error DIO\_E\_PARAM\_POINTER from

[Dio\\_FlipChannel](#page-30-0)(Dio\_ChannelType ChannelId)" to flip (change from 1 to 0 or from 0 to 1) the level of a channel and return the level of the channel after flip.

4

Administration

Administration

Administration

Administration

5

3 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

4

• File structure update

• Removed BSW00324

"All variants".

• Added Chapter 8.6

SRS\_BSW\_00435 and SRS\_BSW\_00436

• Legal disclaimer revised

• "Advice for users" revised

Driver

Administration • Initial Release

4 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

• "Revision Information" added

• Major changes in chapter 10, Configuration specification

• Structure of document changed partly

• Readback support moved to PORT

• In the configuration where pre-compile and link time is possible the variant for pre-compile is now always "PC" and not

• Changes in referencing symbolic naming

• Updated traceability matrix regarding

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-1) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-15-0) 16

[7.1 General Behaviour](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Background & Rationale](#page-15-2) . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2 Requirements](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Initialization](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Background & Rationale](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Requirements](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Runtime Reconfiguration](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3.1 Background & Rationale](#page-17-4) . . . . . . . . . . . . . . . . . . . . . 18 [7.3.2 Requirements](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 DIO Write Service](#page-17-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4.1 Background & Rationale](#page-17-7) . . . . . . . . . . . . . . . . . . . . . 18 [7.4.2 Requirements](#page-17-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4.2.1 DIO Channel Write Service](#page-18-0) . . . . . . . . . . . . . . . 19 [7.4.2.2 DIO Port Write Service](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [7.4.2.3 DIO Channel Group Write Service](#page-18-2) . . . . . . . . . . . 19 [7.4.2.4 DIO Masked Port Write Service](#page-18-3) . . . . . . . . . . . . . 19

[7.5 DIO Read Service](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.1 Background & Rationale](#page-19-2) . . . . . . . . . . . . . . . . . . . . . 20 [7.5.2 Requirements](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.2.1 DIO Channel Read Service](#page-19-4) . . . . . . . . . . . . . . . 20 [7.5.2.2 DIO Port Read Service](#page-19-5) . . . . . . . . . . . . . . . . . . 20 [7.5.2.3 DIO Channel Group Read Service](#page-19-6) . . . . . . . . . . . 20 [7.5.2.4 DIO Readback of Output Pins](#page-19-7) . . . . . . . . . . . . . . 20

[7.6 Error Classification](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6.1 Development Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6.2 Runtime Errors](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

6 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Port Driver Module](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Default Error Tracer](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[7.6.3 Transient Faults](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6.4 Production Errors](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6.5 Extended Production Errors](#page-20-5) . . . . . . . . . . . . . . . . . . . . 21 [7.7 Security Events](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[8 API specification](#page-22-0) 23

[9 Sequence diagrams](#page-33-0) 34

[10 Configuration specification](#page-34-0) 35

[A Not applicable requirements](#page-43-0) 44

7 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[9.1 Read a value from a digital I/O](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.2 Write a value to a digital I/O](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . 34

[10.1 Containers and configuration parameters](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [10.1.1 Variants](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [10.1.2 Dio](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.1.3 DioGeneral](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.1.4 DioPort](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.1.5 DioChannel](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.1.6 DioChannelGroup](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.1.7 DioConfig](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2 Published Information](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[8.1 Imported types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Type definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.1 Dio\\_ChannelType](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.2 Dio\\_PortType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.3 Dio\\_ChannelGroupType](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.4 Dio\\_LevelType](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.5 Dio\\_PortLevelType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3 Function definitions](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.1 Dio\\_ReadChannel](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.2 Dio\\_WriteChannel](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.3 Dio\\_ReadPort](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 Dio\\_WritePort](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.5 Dio\\_ReadChannelGroup](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.6 Dio\\_WriteChannelGroup](#page-28-1) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.7 Dio\\_GetVersionInfo](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.8 Dio\\_FlipChannel](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.9 Dio\\_MaskedWritePort](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.4 Callback notifications](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5 Scheduled functions](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6 Expected interfaces](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.1 Mandatory Interfaces](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.2 Optional Interfaces](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . 33

<span id="page-7-0"></span>**1 Introduction and functional overview**

The DIO Driver provides services for reading and writing to / from

Basic Software module DIO Driver.

• DIO Channels (Pins)

• DIO Channel Groups

structure in the DIO Driver.

The behaviour of those services is synchronous.

Driver and DIO Driver within the MCAL software layer.

• DIO Ports

This specification specifies the functionality, API and the configuration of the AUTOSAR

This module works on pins and ports which are configured by the PORT driver for this purpose. For this reason, there is no configuration and initialization of this port

The diagram below identifies the DIO Driver functions, and the structure of the PORT

8 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

This specification is applicable to drivers only for on chip DIO pins and ports.

**Figure 1.1: DIO Driver Structure and Integration**

9 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

LSB Least Significant Bit MSB Most Significant Bit DIO Digital Input Output

ADC Analog to Digital Converter SPI Serial Peripheral Interface PWM Pulse Width Modulation ICU Input Capture Unit DET Default Error Tracer DEM Diagnostic Event Manager

ID Identifier

module that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

DIO channel Represents a single general-purpose digital input / output pin

represents a HIGH.

represents a HIGH.

DIO port Represents several DIO channels that are grouped by hardware (typically controlled by one hardware register). Example: Port A (8 bit) of Freescale HC08

DIO channel group Represents several adjoining DIO channels represented by a logical group. A

Physical Level (Input) Two states possible: LOW / HIGH. A bit value '0' represents a LOW, a bit value '1'

Physical Level (Output) Two states possible: LOW / HIGH. A bit value '0' represents a LOW, a bit value '1'

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

10 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

DIO channel group shall belong to one DIO port.

Example: Port pins 2..6 of an 8 bit port addressing a multiplexer

The glossary below includes acronyms and abbreviations relevant to the DIO Driver

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-2"></span>**3.2 Related specification**

quired specification for DIO Driver.

AUTOSAR\_CP\_SWS\_BSWGeneral

General], which is also valid for DIO Driver.

<span id="page-10-4"></span>[2] General Specification of Basic Software Modules

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

12 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-11-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-12-1"></span>**5 Dependencies to other modules**

Many ports and port pins are assigned by the PORT Driver Module to various function-

**[SWS\_Dio\_00061]** dThe Dio module shall not provide APIs for overall configuration and initialization of the port structure which is used in the Dio module. These actions

**[SWS\_Dio\_00063]** dThe Dio module shall adapt its configuration and usage to the

**[SWS\_Dio\_00102]** dThe Dio module's user shall only use the Dio functions after the Port Driver has been initialized. Otherwise the Dio module will exhibit undefined be-

<span id="page-12-0"></span>**[SWS\_Dio\_00194]** dDio.c shall include Det.h if detection of development error (DET)

13 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-12-2"></span>**5.1 Port Driver Module**

• General purpose I/O

microcontroller and ECU.c*()*

<span id="page-12-3"></span>**5.2 Default Error Tracer**

is enabled.c*[\(SRS\\_BSW\\_00350\)](#page-13-1)*

are done by the PORT Driver Module.c*()*

alities as for example:

• ADC

• SPI

havior.c*()*

• PWM

[\[SWS\\_Dio\\_00074\]](#page-25-2) [\[SWS\\_Dio\\_00075\]](#page-27-1) [\[SWS\\_Dio\\_00114\]](#page-28-2) [\[SWS\\_Dio\\_00189\]](#page-30-1)

[\[SWS\\_Dio\\_00001\]](#page-17-9) [\[SWS\\_Dio\\_00002\]](#page-17-10)

[\[SWS\\_Dio\\_00004\]](#page-18-4) [\[SWS\\_Dio\\_00007\]](#page-18-5) [\[SWS\\_Dio\\_00034\]](#page-27-2) [\[SWS\\_Dio\\_00035\]](#page-27-3) [\[SWS\\_Dio\\_00051\]](#page-15-4) [\[SWS\\_Dio\\_00053\]](#page-15-5) [\[SWS\\_Dio\\_00089\]](#page-15-6) [\[SWS\\_Dio\\_00105\]](#page-27-4) [\[SWS\\_Dio\\_00108\]](#page-27-5) [\[SWS\\_Dio\\_00200\]](#page-18-6) [\[SWS\\_Dio\\_00201\]](#page-18-7) [\[SWS\\_Dio\\_00202\]](#page-31-3) [\[SWS\\_Dio\\_00203\]](#page-31-4) [\[SWS\\_Dio\\_00204\]](#page-31-5)

[\[SWS\\_Dio\\_00008\]](#page-18-8) [\[SWS\\_Dio\\_00021\]](#page-23-2) [\[SWS\\_Dio\\_00039\]](#page-29-3) [\[SWS\\_Dio\\_00040\]](#page-29-4) [\[SWS\\_Dio\\_00051\]](#page-15-4) [\[SWS\\_Dio\\_00056\]](#page-15-7) [\[SWS\\_Dio\\_00089\]](#page-15-6) [\[SWS\\_Dio\\_00090\]](#page-29-5)

[\[SWS\\_Dio\\_00006\]](#page-18-9) [\[SWS\\_Dio\\_00028\]](#page-26-1) [\[SWS\\_Dio\\_00029\]](#page-26-2) [\[SWS\\_Dio\\_00051\]](#page-15-4) [\[SWS\\_Dio\\_00079\]](#page-26-3) [\[SWS\\_Dio\\_00089\]](#page-15-6) [\[SWS\\_Dio\\_00127\]](#page-15-8) [\[SWS\\_Dio\\_00128\]](#page-15-9)

[\[SWS\\_Dio\\_00013\]](#page-19-8) [\[SWS\\_Dio\\_00031\]](#page-26-4) [\[SWS\\_Dio\\_00051\]](#page-15-4) [\[SWS\\_Dio\\_00053\]](#page-15-5) [\[SWS\\_Dio\\_00089\]](#page-15-6) [\[SWS\\_Dio\\_00104\]](#page-27-6)

[\[SWS\\_Dio\\_00014\]](#page-19-0) [\[SWS\\_Dio\\_00021\]](#page-23-2) [\[SWS\\_Dio\\_00037\]](#page-28-3) [\[SWS\\_Dio\\_00051\]](#page-15-4) [\[SWS\\_Dio\\_00056\]](#page-15-7) [\[SWS\\_Dio\\_00089\]](#page-15-6) [\[SWS\\_Dio\\_00092\]](#page-28-4) [\[SWS\\_Dio\\_00093\]](#page-28-5)

[\[SWS\\_Dio\\_00011\]](#page-19-9) [\[SWS\\_Dio\\_00027\]](#page-25-3) [\[SWS\\_Dio\\_00051\]](#page-15-4) [\[SWS\\_Dio\\_00089\]](#page-15-6) [\[SWS\\_Dio\\_00127\]](#page-15-8) [\[SWS\\_Dio\\_00128\]](#page-15-9)

[\[SWS\\_Dio\\_00012\]](#page-19-10) [\[SWS\\_Dio\\_00064\]](#page-17-11) [\[SWS\\_Dio\\_00070\]](#page-17-12) [\[SWS\\_Dio\\_00083\]](#page-19-11) [\[SWS\\_Dio\\_00084\]](#page-19-12) [\[SWS\\_Dio\\_00109\]](#page-18-10)

[\[SWS\\_Dio\\_00022\]](#page-24-3) [\[SWS\\_Dio\\_00026\]](#page-16-0)

[\[SWS\\_Dio\\_00194\]](#page-12-0)

[\[SWS\\_Dio\\_00129\]](#page-34-3)

[\[SWS\\_Dio\\_00139\]](#page-29-2)

[\[SWS\\_Dio\\_00091\]](#page-29-6)

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-11"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-1"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-13-13"></span>**[SRS\_BSW\_00396]** The Basic Software Module

<span id="page-13-12"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-13-2"></span>**[SRS\_Dio\_12003]** The DIO Driver shall provide a

<span id="page-13-3"></span>**[SRS\_Dio\_12004]** The DIO Driver shall provide a

<span id="page-13-4"></span>**[SRS\_Dio\_12005]** The DIO Driver shall provide a

<span id="page-13-5"></span>**[SRS\_Dio\_12006]** The DIO Driver shall provide a

<span id="page-13-6"></span>**[SRS\_Dio\_12007]** The DIO Driver shall provide a

<span id="page-13-7"></span>**[SRS\_Dio\_12008]** The DIO Driver shall provide a

<span id="page-13-10"></span>**[SRS\_Dio\_12352]** The DIO driver shall allow reading

channels

the API

assigned DIO port

<span id="page-13-9"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

This chapter refers to input requirements specified in the SRS documents (Software

The table below lists links to specification items of the DIO driver SWS document, that

Requirements Specifications) that are applicable for this software module.

satisfy the input requirements. Only functional requirements are referenced.

**Requirement Description Satisfied by**

parameters for validity

development errors.

Modules shall check passed API

Modules shall allow the enabling/ disabling of detection and reporting of

specifications shall specify the supported configuration classes for changing values and multiplicities for

Modules shall apply a naming rule for enabling/disabling the existence of

service that writes a data word to the

service that writes a selectable number of adjoining bits to an assigned part of a DIO port

service for write access to single DIO

service for reading a data word from

service for reading a selectable number of adjoining bits from an assigned part of a DIO port

service for reading one bit of an assigned DIO channel

from and writing to DIO ports, channel groups and channels

<span id="page-13-8"></span>**[SRS\_Dio\_12355]** Symbolic names shall be configured [\[SWS\\_Dio\\_00017\]](#page-22-4) [\[SWS\\_Dio\\_00020\]](#page-23-3)

5

14 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

the assigned DIO port

each parameter/container

[\[SWS\\_Dio\\_00191\]](#page-30-3) [\[SWS\\_Dio\\_00192\]](#page-30-4)

[\[SWS\\_Dio\\_00001\]](#page-17-9) [\[SWS\\_Dio\\_00002\]](#page-17-10)

[\[SWS\\_Dio\\_00017\]](#page-22-4) [\[SWS\\_Dio\\_00020\]](#page-23-3)

[\[SWS\\_Dio\\_00074\]](#page-25-2) [\[SWS\\_Dio\\_00075\]](#page-27-1) [\[SWS\\_Dio\\_00114\]](#page-28-2) [\[SWS\\_Dio\\_00119\]](#page-18-11)

[\[SWS\\_Dio\\_00001\]](#page-17-9) [\[SWS\\_Dio\\_00002\]](#page-17-10)

[\[SWS\\_Dio\\_00001\]](#page-17-9) [\[SWS\\_Dio\\_00002\]](#page-17-10)

[\[SWS\\_Dio\\_00001\]](#page-17-9) [\[SWS\\_Dio\\_00002\]](#page-17-10)

[\[SWS\\_Dio\\_00193\]](#page-30-5)

[\[SWS\\_Dio\\_00022\]](#page-24-3)

4

**Table 6.1: RequirementsTracing**

15 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-14-0"></span>**[SRS\_Dio\_12424]** Provide atomicity of DIO access [\[SWS\\_Dio\\_00005\]](#page-15-10) [\[SWS\\_Dio\\_00060\]](#page-16-1)

**Requirement Description Satisfied by**

if the change of the operation mode leads to degradation of running

modules shall allow the configuration of specific module parameter types at

specific behavior after a development

of controller registers shall apply to all

shall be combined and forwarded

<span id="page-14-7"></span>**[SRS\_Dio\_12900]** The DIO Driver shall provide a

<span id="page-14-6"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-14-5"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

service to flip

<span id="page-14-1"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

link time

<span id="page-14-2"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-14-3"></span>**[SRS\_SPAL\_12462]** The register initialization settings

<span id="page-14-4"></span>**[SRS\_SPAL\_12463]** The register initialization settings

error detection

driver implementations

shall be published

<span id="page-15-0"></span>**7 Functional specification**

more, it allows the grouping of those pins.

The Dio SWS shall define functions allowing

The DIO Driver abstracts the access to the microcontroller's hardware pins. Further-

<span id="page-15-4"></span>**[SWS\_Dio\_00051]** dThe Dio module shall not buffer data when providing read and

The Dio SWS shall define synchronous read / write services.c*[\(SRS\\_Dio\\_12003,](#page-13-2) [SRS\\_-](#page-13-3) [Dio\\_12004,](#page-13-3) [SRS\\_Dio\\_12005,](#page-13-4) [SRS\\_Dio\\_12006,](#page-13-5) [SRS\\_Dio\\_12007,](#page-13-6) [SRS\\_Dio\\_12008\)](#page-13-7)*

<span id="page-15-10"></span>**[SWS\_Dio\_00005]** dThe Dio module's read and write services shall ensure for all services, that the data is consistent (Interruptible read-modify-write sequences are not

<span id="page-15-6"></span>**[SWS\_Dio\_00089]** dValues used by the DIO Driver for the software level of Channels are either STD\_HIGH or STD\_LOW.c*[\(SRS\\_Dio\\_12003,](#page-13-2) [SRS\\_Dio\\_12004,](#page-13-3) [SRS\\_Dio\\_-](#page-13-4)*

<span id="page-15-9"></span>**[SWS\_Dio\_00128]** dA general-purpose digital IO pin represents a DIO channel.c

<span id="page-15-8"></span>**[SWS\_Dio\_00127]** dThe Port module shall configure a DIO channel as input or output ([\[SWS\\_Dio\\_00001\]](#page-17-9) and [\[SWS\\_Dio\\_00002\]](#page-17-10)).c*[\(SRS\\_Dio\\_12005,](#page-13-4) [SRS\\_Dio\\_12008\)](#page-13-7)*

<span id="page-15-5"></span>**[SWS\_Dio\_00053]** dIn the DIO Driver, it shall be possible to group several DIO channels by hardware (typically controlled by one hardware register) to represent a DIO

Note: The single DIO channel levels inside a DIO port represent a bit in the DIO port

<span id="page-15-7"></span>**[SWS\_Dio\_00056]** dA channel group is a formal logical combination of several adjoin-

16 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

ing DIO channels within a DIO port.c*[\(SRS\\_Dio\\_12004,](#page-13-3) [SRS\\_Dio\\_12007\)](#page-13-6)*

-based read and write access to the internal general purpose I/O ports.

*[12005,](#page-13-4) [SRS\\_Dio\\_12006,](#page-13-5) [SRS\\_Dio\\_12007,](#page-13-6) [SRS\\_Dio\\_12008\)](#page-13-7)*

<span id="page-15-1"></span>**7.1 General Behaviour**

<span id="page-15-3"></span>**7.1.2 Requirements**

• Port-

write services.

• Channel-

• Channel-group -

allowed).c*[\(SRS\\_Dio\\_12424\)](#page-14-0)*

*[\(SRS\\_Dio\\_12005,](#page-13-4) [SRS\\_Dio\\_12008\)](#page-13-7)*

port.c*[\(SRS\\_Dio\\_12003,](#page-13-2) [SRS\\_Dio\\_12006\)](#page-13-5)*

value, depending on their position inside the port.

<span id="page-15-2"></span>**7.1.1 Background & Rationale**

**Figure 7.1: Schematic description of a ChannelGroup**

• The Dio SWS shall define functions to modify the levels of output channels indi-

• The Dio SWS shall define functions to read the level of input and output (see [\[SWS\\_Dio\\_00083\]](#page-19-11)) channels individually, for a port or for a channel group.

**Figure 7.2: DIO Services**

<span id="page-16-1"></span>**[SWS\_Dio\_00060]** dAll read and write functions of the Dio module shall be re-entrant.

Reason: The DIO Driver may be accessed by different upper layer handlers or drivers. These upper layer modules may access the driver concurrently.c*[\(SRS\\_Dio\\_12424\)](#page-14-0)*

<span id="page-16-0"></span>**[SWS\_Dio\_00026]** dThe configuration process for Dio module shall provide symbolic

17 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

names for each configured DIO channel, port and group.c*[\(SRS\\_Dio\\_12355\)](#page-13-8)*

The DIO Driver provides the following services:

vidually, for a port or for a channel group.

<span id="page-17-0"></span>**7.2 Initialization**

<span id="page-17-2"></span>**7.2.2 Requirements**

<span id="page-17-5"></span>**7.3.2 Requirements**

<span id="page-17-1"></span>**7.2.1 Background & Rationale**

<span id="page-17-3"></span>**7.3 Runtime Reconfiguration**

*[SRS\\_SPAL\\_12462,](#page-14-3) [SRS\\_SPAL\\_12463\)](#page-14-4)*

<span id="page-17-6"></span>**7.4 DIO Write Service**

<span id="page-17-8"></span>**7.4.2 Requirements**

channels.c*[\(SRS\\_Dio\\_12352\)](#page-13-10)*

effect on the physical output level.c*[\(SRS\\_Dio\\_12352\)](#page-13-10)*

<span id="page-17-7"></span>**7.4.1 Background & Rationale**

<span id="page-17-4"></span>**7.3.1 Background & Rationale**

Initialization of the hardware is done by the PORT Driver.

*[SRS\\_SPAL\\_12461,](#page-14-2) [SRS\\_SPAL\\_12462,](#page-14-3) [SRS\\_SPAL\\_12463\)](#page-14-4)*

Runtime reconfiguration is provided by the PORT Driver.

<span id="page-17-9"></span>**[SWS\_Dio\_00001]** dThe Dio module shall not provide an interface for initialization of the hardware. The Port Driver performs this.c*[\(SRS\\_BSW\\_00344,](#page-13-9) [SRS\\_SPAL\\_12064,](#page-14-1)*

<span id="page-17-10"></span>**[SWS\_Dio\_00002]** dThe PORT driver shall provide the reconfiguration of the port pin direction during runtime.c*[\(SRS\\_BSW\\_00344,](#page-13-9) [SRS\\_SPAL\\_12064,](#page-14-1) [SRS\\_SPAL\\_12461,](#page-14-2)*

The DIO Driver provides services to transfer data to the microcontroller's pins.

<span id="page-17-11"></span>**[SWS\_Dio\_00064]** dThe Dio module's write functions shall work on input and output

<span id="page-17-12"></span>**[SWS\_Dio\_00070]** dIf a Dio write function is used on an input channel, it shall have no

18 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-18-10"></span>**[SWS\_Dio\_00109]** dIf supported by hardware, the Dio module shall set / clear the output data latch of an input channel so that the required level is output from the pin

<span id="page-18-11"></span>**[SWS\_Dio\_00119]** dIf development errors are enabled and an error occurred, the Dio module's write functions shall NOT process the write command.c*[\(SRS\\_SPAL\\_12448\)](#page-14-5)*

<span id="page-18-9"></span>**[SWS\_Dio\_00006]** dThe [Dio\\_WriteChannel](#page-25-4) function shall set the level of a single

<span id="page-18-5"></span>**[SWS\_Dio\_00007]** dThe [Dio\\_WritePort](#page-27-7) function shall simultaneously set the levels of all output channels. A bit value '0' sets the corresponding channel to physical STD\_- LOW, a bit value '1' sets the corresponding channel to physical STD\_HIGH.c*[\(SRS\\_Dio\\_-](#page-13-2)*

<span id="page-18-4"></span>**[SWS\_Dio\_00004]** dThe [Dio\\_WritePort](#page-27-7) function shall ensure that the functionality

<span id="page-18-8"></span>**[SWS\_Dio\_00008]** dThe [Dio\\_WriteChannelGroup](#page-28-6) function shall simultaneously set an adjoining subset of DIO channels (channel group). A bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding channel

<span id="page-18-6"></span>**[SWS\_Dio\_00200]** dThe [Dio\\_MaskedWritePort](#page-31-6) function shall simultaneously set

Mask argument specifies which bits are selected: a bit value '0' means the corresponding channel is not selected, a bit value '1' means the corresponding channel is

Level argument specifies the physical levels: a bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding channel to physical

<span id="page-18-7"></span>**[SWS\_Dio\_00201]** dThe [Dio\\_MaskedWritePort](#page-31-6) function shall ensure that the func-

19 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

tionality of the input channels of that port is not affected.c*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

when the port driver configures the pin as a DIO output pin.c*[\(SRS\\_Dio\\_12352\)](#page-13-10)*

<span id="page-18-0"></span>**7.4.2.1 DIO Channel Write Service**

<span id="page-18-1"></span>**7.4.2.2 DIO Port Write Service**

<span id="page-18-2"></span>**7.4.2.3 DIO Channel Group Write Service**

to physical STD\_HIGH.c*[\(SRS\\_Dio\\_12004\)](#page-13-3)*

<span id="page-18-3"></span>**7.4.2.4 DIO Masked Port Write Service**

the levels of the selected output channels.

STD\_HIGH.c*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

*[12003\)](#page-13-2)*

selected.

DIO channel to STD\_HIGH or STD\_LOW.c*[\(SRS\\_Dio\\_12005\)](#page-13-4)*

of the input channels of that port is not affected.c*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

<span id="page-19-1"></span>**7.5 DIO Read Service**

<span id="page-19-3"></span>**7.5.2 Requirements**

channels.c*[\(SRS\\_Dio\\_12352\)](#page-13-10)*

<span id="page-19-4"></span>**7.5.2.1 DIO Channel Read Service**

DIO channel.c*[\(SRS\\_Dio\\_12008\)](#page-13-7)*

<span id="page-19-5"></span>**7.5.2.2 DIO Port Read Service**

<span id="page-19-6"></span>**7.5.2.3 DIO Channel Group Read Service**

<span id="page-19-7"></span>**7.5.2.4 DIO Readback of Output Pins**

*[\(SRS\\_Dio\\_12006\)](#page-13-5)*

HIGH.c*[\(SRS\\_Dio\\_12007\)](#page-13-6)*

*[Dio\\_12352\)](#page-13-10)*

<span id="page-19-2"></span>**7.5.1 Background & Rationale**

The DIO Driver provides services to transfer data from the microcontroller's pins.

<span id="page-19-10"></span>**[SWS\_Dio\_00012]** dThe Dio module's read functions shall work on input and output

<span id="page-19-9"></span>**[SWS\_Dio\_00011]** dThe [Dio\\_ReadChannel](#page-25-5) function shall read the level of a single

<span id="page-19-8"></span>**[SWS\_Dio\_00013]** dThe [Dio\\_ReadPort](#page-26-5) function shall read the levels of all channels of one port. A bit value '0' indicates that the corresponding channel is physical STD\_- LOW, a bit value '1' indicates that the corresponding channel is physical STD\_HIGH.c

<span id="page-19-0"></span>**[SWS\_Dio\_00014]** dThe [Dio\\_ReadChannelGroup](#page-28-7) function shall read the levels of a DIO channel group. A bit value '0' indicates that the corresponding channel is physical STD\_LOW, a bit value '1' indicates that the corresponding channel is physical STD\_-

<span id="page-19-11"></span>**[SWS\_Dio\_00083]** dIf the microcontroller supports the direct read-back of a pin value, the Dio module's read functions shall provide the real pin level, when they are used on

<span id="page-19-12"></span>**[SWS\_Dio\_00084]** dIf the microcontroller does not support the direct read-back of a pin value, the Dio module's read functions shall provide the value of the output register, when they are used on a channel which is configured as an output channel.c*[\(SRS\\_-](#page-13-10)*

20 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

a channel which is configured as an output channel.c*[\(SRS\\_Dio\\_12352\)](#page-13-10)*

<span id="page-20-0"></span>**7.6 Error Classification**

the respective subsections below.

<span id="page-20-1"></span>**7.6.1 Development Errors**

<span id="page-20-2"></span>**7.6.2 Runtime Errors**

<span id="page-20-3"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-20-4"></span>**7.6.4 Production Errors**

There are no production errors.

<span id="page-20-5"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

BSW modules.

c*()*

Section "Error Handling" of the document [\[2\]](#page-10-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-20-9"></span><span id="page-20-8"></span><span id="page-20-7"></span><span id="page-20-6"></span>*Type of error Related error code Error value* Invalid channel requested DIO\_E\_PARAM\_INVALID\_CHANNEL\_ID 0x0A Invalid port requested DIO\_E\_PARAM\_INVALID\_PORT\_ID 0x14 Invalid channel group requested DIO\_E\_PARAM\_INVALID\_GROUP 0x1F API service called with a NULL pointer DIO\_E\_PARAM\_POINTER 0x20

21 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**[SWS\_Dio\_91001] Definiton of development errors in module Dio** d

<span id="page-21-0"></span>**7.7 Security Events**

The module does not report security events.

22 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-22-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

**[SWS\_Dio\_00131] Definition of imported datatypes of module Dio** d

Std\_Types.h Std\_VersionInfoType

**[SWS\_Dio\_00182] Definition of datatype Dio\_ChannelType** d

specific but not all values may be valid within the type.

<span id="page-22-6"></span>**[SWS\_Dio\_00103]** dThe port width within the types defined for the DIO Driver shall be the size of the largest port on the MCU which may be accessed by the DIO Driver.c*()*

**[SWS\_Dio\_00015]** dParameters of type [Dio\\_ChannelType](#page-22-5) contain the numeric ID of

**[SWS\_Dio\_00180]** dThe mapping of the ID is implementation specific but not config-

<span id="page-22-4"></span>**[SWS\_Dio\_00017]** dFor parameter values of type [Dio\\_ChannelType](#page-22-5), the Dio's user

Furthermore, [\[SWS\\_Dio\\_00103\]](#page-22-6) applies to the type [Dio\\_ChannelType](#page-22-5).c*[\(SRS\\_-](#page-14-6)*

23 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

shall use the symbolic names provided by the configuration description.

<span id="page-22-5"></span>– Shall cover all available DIO

channels

<span id="page-22-1"></span>**8.1 Imported types**

<span id="page-22-2"></span>**8.2 Type definitions**

<span id="page-22-3"></span>**8.2.1 Dio\_ChannelType**

*Kind* Type *Derived from* uint

*Available via* Dio.h

a DIO channel.c*()*

urable.c*()*

c*()*

*Name* Dio\_ChannelType

*[SPAL\\_12263,](#page-14-6) [SRS\\_Dio\\_12355\)](#page-13-8)*

*Range* This is implementation

*Description* Numeric ID of a DIO channel.

c*()*

<span id="page-23-0"></span>**8.2.2 Dio\_PortType**

*Kind* Type *Derived from* uint

*Available via* Dio.h

*[12263,](#page-14-6) [SRS\\_Dio\\_12355\)](#page-13-8)*

*Kind* Structure

*Available via* Dio.h

*[12004,](#page-13-3) [SRS\\_Dio\\_12007\)](#page-13-6)*

<span id="page-23-1"></span>**8.2.3 Dio\_ChannelGroupType**

*Name* Dio\_ChannelGroupType

<span id="page-23-5"></span>mask

offset

port

port.

c*()*

DIO port.c*()*

urable.c*()*

*Elements*

c*()*

<span id="page-23-4"></span>*Name* Dio\_PortType

*Description* Numeric ID of a DIO port.

**[SWS\_Dio\_00183] Definition of datatype Dio\_PortType** d

the symbolic names provided by the configuration description.

**[SWS\_Dio\_00184] Definition of datatype Dio\_ChannelGroupType** d

*Type* uint8/16/32

*Type* [Dio\\_PortType](#page-23-4)

*Type* uint8

*Range* 0..<number of ports> – Shall cover all available DIO Ports.

**[SWS\_Dio\_00018]** dParameters of type [Dio\\_PortType](#page-23-4) contain the numeric ID of a

**[SWS\_Dio\_00181]** dThe mapping of ID is implementation specific but not config-

<span id="page-23-3"></span>**[SWS\_Dio\_00020]** dFor parameter values of type [Dio\\_PortType](#page-23-4), the user shall use

Furthermore, [\[SWS\\_Dio\\_00103\]](#page-22-6) applies to the type [Dio\\_PortType](#page-23-4).c*[\(SRS\\_SPAL\\_-](#page-14-6)*

*Comment* This element mask which defines the positions of the channel group.

*Comment* This element shall be the position of the Channel Group on the port,

*Comment* This shall be the port on which the Channel group is defined.

counted from the LSB.

*Description* Type for the definition of a channel group, which consists of several adjoining channels within a

<span id="page-23-2"></span>**[SWS\_Dio\_00021]** d[Dio\\_ChannelGroupType](#page-23-5) is the type for the definition of a channel group, which consists of several adjoining channels within a port.c*[\(SRS\\_Dio\\_-](#page-13-3)*

24 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

port widths (e.g. 4, 8,16...Bit) Dio\_ PortLevelType inherits the size of

the largest port

<span id="page-24-3"></span>**[SWS\_Dio\_00022]** dFor parameter values of type [Dio\\_ChannelGroupType](#page-23-5), the user

Furthermore, [\[SWS\\_Dio\\_00056\]](#page-15-7) applies to the type [Dio\\_ChannelGroupType](#page-23-5).c

shall use the symbolic names provided by the configuration description.

*Range* STD\_LOW 0x00 Physical state 0V

*Description* These are the possible levels a DIO channel can have (input or output)

**[SWS\_Dio\_00186] Definition of datatype Dio\_PortLevelType** d

<span id="page-24-7"></span><span id="page-24-6"></span><span id="page-24-4"></span>STD\_HIGH 0x01 Physical state 5V or 3.3V

**[SWS\_Dio\_00023]** d[Dio\\_LevelType](#page-24-4) is the type for the possible levels that a DIO

*Range* 0...xxx – If the µC owns ports of different

*Description* If the µC owns ports of different port widths (e.g. 4, 8,16...Bit) Dio\_PortLevelType inherits the size

**[SWS\_Dio\_00024]** d[Dio\\_PortLevelType](#page-24-5) is the type for the value of a DIO port.

25 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

Furthermore, [\[SWS\\_Dio\\_00103\]](#page-22-6) applies to the type [Dio\\_PortLevelType](#page-24-5).c*()*

**[SWS\_Dio\_00185] Definition of datatype Dio\_LevelType** d

*[\(SRS\\_SPAL\\_12263,](#page-14-6) [SRS\\_Dio\\_12355\)](#page-13-8)*

<span id="page-24-0"></span>**8.2.4 Dio\_LevelType**

*Kind* Type *Derived from* uint8

*Available via* Dio.h

<span id="page-24-1"></span>**8.2.5 Dio\_PortLevelType**

*Kind* Type *Derived from* uint

*Available via* Dio.h

*Name* Dio\_PortLevelType

<span id="page-24-2"></span>**8.3 Function definitions**

<span id="page-24-5"></span>of the largest port.

This is a list of functions provided for upper layer modules.

c*()*

c*()*

*Name* Dio\_LevelType

channel can have (input or output).c*()*

<span id="page-25-0"></span>**8.3.1 Dio\_ReadChannel**

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dio.h

specified DIO channel.

<span id="page-25-1"></span>**8.3.2 Dio\_WriteChannel**

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_WriteChannel

*Syntax* void Dio\_WriteChannel (

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_ReadChannel

*Syntax* [Dio\\_LevelType](#page-24-4) Dio\_ReadChannel (

*Parameters (in)* ChannelId ID of DIO channel

*Description* Returns the value of the specified DIO channel.

[\[SWS\\_Dio\\_00083\]](#page-19-11) and [\[SWS\\_Dio\\_00084\]](#page-19-12) are applicable.

ble to the [Dio\\_ReadChannel](#page-25-5) function.c*[\(SRS\\_Dio\\_12008\)](#page-13-7)*

[CHANNEL\\_ID](#page-20-6) to the DET.c*[\(SRS\\_BSW\\_00323,](#page-13-11) [SRS\\_SPAL\\_12448\)](#page-14-5)*

**[SWS\_Dio\_00134] Definition of API function Dio\_WriteChannel** d

<span id="page-25-4"></span>[Dio\\_ChannelType](#page-22-5) ChannelId, [Dio\\_LevelType](#page-24-4) Level

)

**[SWS\_Dio\_00133] Definition of API function Dio\_ReadChannel** d

<span id="page-25-5"></span>[Dio\\_ChannelType](#page-22-5) ChannelId

*Return value* [Dio\\_LevelType](#page-24-4) [STD\\_HIGH](#page-24-6) The physical level of the corresponding Pin is

[STD\\_HIGH](#page-24-6)

<span id="page-25-3"></span>**[SWS\_Dio\_00027]** dThe [Dio\\_ReadChannel](#page-25-5) function shall return the value of the

Regarding the return value of the [Dio\\_ReadChannel](#page-25-5) function, the requirements

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-15-10) and [\[SWS\\_Dio\\_00026\]](#page-16-0) are applica-

<span id="page-25-2"></span>**[SWS\_Dio\_00074]** dIf development error detection is enabled, the services [Dio\\_-](#page-25-5) [ReadChannel](#page-25-5), [Dio\\_WriteChannel](#page-25-4) and [Dio\\_FlipChannel](#page-30-0) shall check the "ChannelId" parameter to be valid within the current configuration. If the "ChannelId" parameter is invalid, the functions shall report the error code [DIO\\_E\\_PARAM\\_INVALID\\_-](#page-20-6)

5

26 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[STD\\_LOW](#page-24-7) The physical level of the corresponding Pin is [STD\\_LOW](#page-24-7)

4

<span id="page-26-1"></span>**[SWS\_Dio\_00028]** dIf the specified channel is configured as an output channel, the [Dio\\_WriteChannel](#page-25-4) function shall set the specified Level for the specified channel.c

<span id="page-26-2"></span>**[SWS\_Dio\_00029]** dIf the specified channel is configured as an input channel, the [Dio\\_WriteChannel](#page-25-4) function shall have no influence on the physical output.c*[\(SRS\\_-](#page-13-4)*

<span id="page-26-3"></span>**[SWS\_Dio\_00079]** dIf the specified channel is configured as an input channel, the [Dio\\_WriteChannel](#page-25-4) function shall have no influence on the result of the next Read-

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-15-10), [\[SWS\\_Dio\\_00119\]](#page-18-11) and [\[SWS\\_Dio\\_00026\]](#page-16-0) are applicable to the [Dio\\_WriteChannel](#page-25-4) function.c*[\(SRS\\_-](#page-13-4)*

<span id="page-26-4"></span>**[SWS\_Dio\_00031]** dThe [Dio\\_ReadPort](#page-26-5) function shall return the level of all channels

27 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**[SWS\_Dio\_00135] Definition of API function Dio\_ReadPort** d

<span id="page-26-5"></span>[Dio\\_PortType](#page-23-4) PortId

*Return value* [Dio\\_PortLevelType](#page-24-5) Level of all channels of that port

*Syntax* [Dio\\_PortLevelType](#page-24-5) Dio\_ReadPort (

*Parameters (in)* PortId ID of DIO Port

*Description* Returns the level of all channels of that port.

)

Level Value to be written

*Parameters (in)* ChannelId ID of DIO channel

*Description* Service to set a level of a channel.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dio.h

*[\(SRS\\_Dio\\_12005\)](#page-13-4)*

*[Dio\\_12005\)](#page-13-4)*

Service.

*[Dio\\_12005\)](#page-13-4)*

<span id="page-26-0"></span>**8.3.3 Dio\_ReadPort**

*Service Name* Dio\_ReadPort

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dio.h

of that port.c*[\(SRS\\_Dio\\_12006\)](#page-13-5)*

c*()*

c*()*

<span id="page-27-6"></span>**[SWS\_Dio\_00104]** dWhen reading a port which is smaller than the [Dio\\_PortLevel-](#page-24-5)[Type](#page-24-5) using the [Dio\\_ReadPort](#page-26-5) function (see [\[SWS\\_Dio\\_00103\]](#page-22-6)), the function shall

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-15-10) and [\[SWS\\_Dio\\_00026\]](#page-16-0) are applica-

<span id="page-27-1"></span>**[SWS\_Dio\_00075]** dIf development error detection is enabled, the functions [Dio\\_-](#page-26-5) [ReadPort](#page-26-5), [Dio\\_WritePort](#page-27-7) and [Dio\\_MaskedWritePort](#page-31-6) shall check the "PortId" parameter to be valid within the current configuration. If the "PortId" parameter is invalid, the functions shall report the error code [DIO\\_E\\_PARAM\\_INVALID\\_PORT\\_ID](#page-20-7) to

set the bits corresponding to undefined port pins to 0.

ble to the [Dio\\_ReadPort](#page-26-5) function.c*[\(SRS\\_Dio\\_12006\)](#page-13-5)*

the DET.c*[\(SRS\\_BSW\\_00323,](#page-13-11) [SRS\\_SPAL\\_12448\)](#page-14-5)*

**[SWS\_Dio\_00136] Definition of API function Dio\_WritePort** d

<span id="page-27-7"></span>[Dio\\_PortType](#page-23-4) PortId, [Dio\\_PortLevelType](#page-24-5) Level

Level Value to be written

are configured as input shall remain unchanged.c*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

within this port which are configured as input channels.

<span id="page-27-2"></span>**[SWS\_Dio\_00034]** dThe [Dio\\_WritePort](#page-27-7) function shall set the specified value for the

<span id="page-27-3"></span>**[SWS\_Dio\_00035]** dWhen the [Dio\\_WritePort](#page-27-7) function is called, DIO Channels that

<span id="page-27-4"></span>**[SWS\_Dio\_00105]** dWhen writing a port which is smaller than the [Dio\\_PortLevel-](#page-24-5)[Type](#page-24-5) using the [Dio\\_WritePort](#page-27-7) function (see [\[SWS\\_Dio\\_00103\]](#page-22-6)), the function shall

<span id="page-27-5"></span>**[SWS\_Dio\_00108]** dThe [Dio\\_WritePort](#page-27-7) function shall have no effect on channels

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-15-10), [\[SWS\\_Dio\\_00119\]](#page-18-11) and [\[SWS\\_Dio\\_00026\]](#page-16-0) are applicable to the [Dio\\_WritePort](#page-27-7) function.c*[\(SRS\\_Dio\\_-](#page-13-2)*

28 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-27-0"></span>**8.3.4 Dio\_WritePort**

*Service Name* Dio\_WritePort

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dio.h

specified port.c*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

ignore the MSB.c*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

c*()*

*[12003\)](#page-13-2)*

*Syntax* void Dio\_WritePort (

)

*Description* Service to set a value of the port.

*Parameters (in)* PortId ID of DIO Port

<span id="page-28-0"></span>**8.3.5 Dio\_ReadChannelGroup**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dio.h

the channel group.c*[\(SRS\\_Dio\\_12007\)](#page-13-6)*

<span id="page-28-1"></span>**8.3.6 Dio\_WriteChannelGroup**

*Service Name* Dio\_WriteChannelGroup

*Syntax* void Dio\_WriteChannelGroup (

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_ReadChannelGroup

)

**[SWS\_Dio\_00137] Definition of API function Dio\_ReadChannelGroup** d

*Return value* [Dio\\_PortLevelType](#page-24-5) Level of a subset of the adjoining bits of a port

<span id="page-28-7"></span>[const Dio\\_ChannelGroupType\\*](#page-23-5) ChannelGroupIdPtr

<span id="page-28-3"></span>**[SWS\_Dio\_00037]** dThe [Dio\\_ReadChannelGroup](#page-28-7) function shall read a subset of the

<span id="page-28-4"></span>**[SWS\_Dio\_00092]** dThe [Dio\\_ReadChannelGroup](#page-28-7) function shall do the masking of

<span id="page-28-5"></span>**[SWS\_Dio\_00093]** dThe [Dio\\_ReadChannelGroup](#page-28-7) function shall do the shifting so

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-15-10), [\[SWS\\_Dio\\_00056\]](#page-15-7), [\[SWS\\_Dio\\_00083\]](#page-19-11), [\[SWS\\_Dio\\_00084\]](#page-19-12) and [\[SWS\\_Dio\\_00026\]](#page-16-0) are applicable to

<span id="page-28-2"></span>**[SWS\_Dio\_00114]** dIf development error detection is enabled, the functions [Dio\\_-](#page-28-7) [ReadChannelGroup](#page-28-7) and [Dio\\_WriteChannelGroup](#page-28-6) shall check the "Channel GroupIdPtr" parameter to be valid within the current configuration. If the "Channel GroupIdPtr" parameter is invalid, the functions shall report the error code [DIO\\_E\\_-](#page-20-8)

[const Dio\\_ChannelGroupType\\*](#page-23-5) ChannelGroupIdPtr,

<span id="page-28-6"></span>5

29 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[PARAM\\_INVALID\\_GROUP](#page-20-8) to the DET.c*[\(SRS\\_BSW\\_00323,](#page-13-11) [SRS\\_SPAL\\_12448\)](#page-14-5)*

**[SWS\_Dio\_00138] Definition of API function Dio\_WriteChannelGroup** d

[Dio\\_PortLevelType](#page-24-5) Level

*Syntax* [Dio\\_PortLevelType](#page-24-5) Dio\_ReadChannelGroup (

*Parameters (in)* ChannelGroupIdPtr Pointer to ChannelGroup

*Description* This Service reads a subset of the adjoining bits of a port.

adjoining bits of a port (channel group).c*[\(SRS\\_Dio\\_12007\)](#page-13-6)*

that the values read by the function are aligned to the LSB.

the [Dio\\_ReadChannelGroup](#page-28-7) function.c*[\(SRS\\_Dio\\_12007\)](#page-13-6)*

4

<span id="page-29-3"></span>**[SWS\_Dio\_00039]** dThe [Dio\\_WriteChannelGroup](#page-28-6) function shall set a subset of the

<span id="page-29-4"></span>**[SWS\_Dio\_00040]** dThe [Dio\\_WriteChannelGroup](#page-28-6) shall not change the remaining channels of the port and channels which are configured as input.c*[\(SRS\\_Dio\\_12004\)](#page-13-3)*

<span id="page-29-5"></span>**[SWS\_Dio\_00090]** dThe [Dio\\_WriteChannelGroup](#page-28-6) function shall do the masking of

<span id="page-29-6"></span>**[SWS\_Dio\_00091]** dThe function [Dio\\_WriteChannelGroup](#page-28-6) shall do the shifting so

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-15-10), [\[SWS\\_Dio\\_00056\]](#page-15-7), [\[SWS\\_Dio\\_00119\]](#page-18-11) and [\[SWS\\_Dio\\_00026\]](#page-16-0) are applicable for the [Dio\\_WriteChan-](#page-28-6)

adjoining bits of a port (channel group) to a specified level.c*[\(SRS\\_Dio\\_12004\)](#page-13-3)*

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dio.h

the channel group.c*[\(SRS\\_Dio\\_12004\)](#page-13-3)*

[nelGroup](#page-28-6) function.c*[\(SRS\\_Dio\\_12004\)](#page-13-3)*

<span id="page-29-1"></span>**8.3.7 Dio\_GetVersionInfo**

*Service ID [hex]* 0x12

*Return value* None

*Available via* Dio.h

c*[\(SRS\\_BSW\\_00411\)](#page-13-12)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Dio\_GetVersionInfo

*Syntax* void Dio\_GetVersionInfo (

*Description* Service to get the version information of this module.

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (in)* ChannelGroupIdPtr Pointer to ChannelGroup

that the values written by the function are aligned to the LSB.

<span id="page-29-2"></span>**[SWS\_Dio\_00139] Definition of API function Dio\_GetVersionInfo** d

<span id="page-29-0"></span>Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

30 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

Level Value to be written

*Description* Service to set a subset of the adjoining bits of a port to a specified level.

<span id="page-30-1"></span>**[SWS\_Dio\_00189]** dIf DET is enabled for the DIO Driver module, the function [Dio\\_-](#page-29-0) [GetVersionInfo](#page-29-0) shall raise [DIO\\_E\\_PARAM\\_POINTER](#page-20-9), if the argument is NULL

pointer and return without any action.c*[\(SRS\\_BSW\\_00323\)](#page-13-11)*

*Syntax* [Dio\\_LevelType](#page-24-4) Dio\_FlipChannel (

*Parameters (in)* ChannelId ID of DIO channel

the channel after flip.

)

**[SWS\_Dio\_00190] Definition of API function Dio\_FlipChannel** d

<span id="page-30-0"></span>[Dio\\_ChannelType](#page-22-5) ChannelId

*Return value* [Dio\\_LevelType](#page-24-4) [STD\\_HIGH](#page-24-6): The physical level of the corresponding Pin is

[STD\\_HIGH](#page-24-6).

[STD\\_LOW](#page-24-7). *Description* Service to flip (change from 1 to 0 or from 0 to 1) the level of a channel and return the level of

<span id="page-30-3"></span>**[SWS\_Dio\_00191]** dIf the specified channel is configured as an output channel, the [Dio\\_FlipChannel](#page-30-0) function shall read level of the channel (requirements [\[SWS\\_Dio\\_00083\]](#page-19-11) and [\[SWS\\_Dio\\_00084\]](#page-19-12) are applicable) and invert it, then write the inverted level to the channel. The return value shall be the inverted level of the specified

<span id="page-30-4"></span>**[SWS\_Dio\_00192]** dIf the specified channel is configured as an input channel, the

<span id="page-30-5"></span>**[SWS\_Dio\_00193]** dIf the specified channel is configured as an input channel, the [Dio\\_FlipChannel](#page-30-0) function shall have no influence on the result of the next Read-

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-15-10), [\[SWS\\_Dio\\_00119\]](#page-18-11) and [\[SWS\\_Dio\\_00026\]](#page-16-0) are applicable to the [Dio\\_FlipChannel](#page-30-0) function.c*[\(SRS\\_-](#page-14-7)*

31 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[Dio\\_FlipChannel](#page-30-0) function shall have no influence on the physical output.

The return value shall be the level of the specified channel.c*[\(SRS\\_Dio\\_12900\)](#page-14-7)*

[STD\\_LOW](#page-24-7): The physical level of the corresponding Pin is

<span id="page-30-2"></span>**8.3.8 Dio\_FlipChannel**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dio.h

channel.c*[\(SRS\\_Dio\\_12900\)](#page-14-7)*

c*()*

Service.

*[Dio\\_12900\)](#page-14-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_FlipChannel

<span id="page-31-0"></span>**8.3.9 Dio\_MaskedWritePort**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dio.h

*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

or complex drivers).

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_MaskedWritePort

*Syntax* void Dio\_MaskedWritePort (

)

tion shall ignore the MSB.c*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

<span id="page-31-1"></span>**8.4 Callback notifications**

<span id="page-31-2"></span>**8.5 Scheduled functions**

The Dio module has no scheduled functions.

**[SWS\_Dio\_00300] Definition of API function Dio\_MaskedWritePort** d

PortId ID of DIO Port Level Value to be written

Mask Channels to be masked in the port

<span id="page-31-3"></span>**[SWS\_Dio\_00202]** dThe [Dio\\_MaskedWritePort](#page-31-6) function shall set the specified value for the channels in the specified port if the corresponding bit in Mask is '1'.c

<span id="page-31-4"></span>**[SWS\_Dio\_00203]** dWhen the [Dio\\_MaskedWritePort](#page-31-6) function is called, DIO Chan-

<span id="page-31-5"></span>**[SWS\_Dio\_00204]** dWhen writing a port which is smaller than the [Dio\\_PortLevel-](#page-24-5)[Type](#page-24-5) using the [Dio\\_MaskedWritePort](#page-31-6) function (see [\[SWS\\_Dio\\_00103\]](#page-22-6)), the func-

The Dio module does not provide any callback notifications. Callbacks related to the functionality of the Dio module are implemented in another module (ICU Driver and /

This chapter lists all functions called directly by the Basic Software Module Scheduler.

32 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

nels that are configured as input shall remain unchanged.c*[\(SRS\\_Dio\\_12003\)](#page-13-2)*

This chapter lists all functions provided by the Dio module to lower layers.

<span id="page-31-6"></span>[Dio\\_PortType](#page-23-4) PortId, [Dio\\_PortLevelType](#page-24-5) Level, [Dio\\_PortLevelType](#page-24-5) Mask

*Description* Service to set the value of a given port with required mask.

<span id="page-32-0"></span>**8.6 Expected interfaces**

<span id="page-32-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-32-2"></span>**8.6.2 Optional Interfaces**

None

c*()*

of the module.

This chapter lists all functions the Dio module requires from other modules.

This chapter defines all interfaces which are required to fulfill an optional functionality

33 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**[SWS\_Dio\_00140] Definition of optional interfaces in module Dio** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

> «Peripheral» Dio Hardware

> > «Peripheral» Dio Hardware

<span id="page-33-0"></span>**9 Sequence diagrams**

<span id="page-33-1"></span>**9.1 Read a value from a digital I/O**

<span id="page-33-2"></span>**9.2 Write a value to a digital I/O**

Dio\_LevelType)

User «module»

Dio\_ReadChannel(Dio\_LevelType, Dio\_ChannelType)

Dio\_ReadChannel=STD\_HIGH or STD\_LOW()

User «module»

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType,

The diagrams below show the sequences when calling the [Dio\\_ReadChannel](#page-25-5) and [Dio\\_WriteChannel](#page-25-4) service, they show normal operation mode. Since all other services which are defined in Chapter [8.3](#page-24-2) have exactly the same synchronous behavior concerning, there are intentionally no further sequence diagrams in this document.

**Figure 9.1: Read Service Sequence Chart (normal operation mode)**

**Figure 9.2: Write Service Sequence Chart (normal operation mode)**

34 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

Dio

Dio

Level() Request()

Level()

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-34-0"></span>**10 Configuration specification**

<span id="page-34-1"></span>**10.1 Containers and configuration parameters**

pings which are not supported by the implementation.c*()*

<span id="page-34-2"></span>**10.1.1 Variants**

Dio: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

The following chapters summarize all configuration parameters.

DioGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

DioPort: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

DioConfig: EcucParamConfContainerDef

+container

+container

This chapter defines configuration parameters and their clustering into containers.

**[SWS\_Dio\_00205]** dThe DIO module shall reject configurations with partition map-

<span id="page-34-3"></span>**[SWS\_Dio\_00129]** dAt least one of the following variants has to be supported by implementation: VARIANT-PRE-COMPILE, VARIANT-LINK-TIME.c*[\(SRS\\_BSW\\_00396\)](#page-13-13)*

+parameter

+parameter

+parameter

+parameter

+reference

+subContainer

+subContainer

**Figure 10.1: DIO Module Configuration**

35 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

DioDevErrorDetect: EcucBooleanParamDef defaultValue = false DioVersionInfoApi: EcucBooleanParamDef defaultValue = false

DioFlipChannelApi: EcucBooleanParamDef

DioMaskedWritePortApi: EcucBooleanParamDef defaultValue = false

DioEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> DioChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

<span id="page-35-0"></span>**10.1.2 Dio**

**Included Containers**

<span id="page-35-1"></span>**10.1.3 DioGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dio\_00153] Parameter Name** DioFlipChannelApi **Parent Container** [DioGeneral](#page-35-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Dio\_00154]**

**Description** Configuration of the Dio (Digital IO) module.

**Container Name Multiplicity Scope / Dependency**

**Description** General DIO module configuration parameters.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

[DioConfig](#page-42-2) 1 This container contains the configuration parameters and sub

[DioGeneral](#page-35-2) 1 General DIO module configuration parameters.

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

36 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**Description** Adds / removes the service Dio\_FlipChannel() from the code.

**Pre-compile time** X All Variants

<span id="page-35-3"></span><span id="page-35-2"></span>containers of the AUTOSAR DIO module.

**Module Name** Dio

**Post-Build Variant Support** false

**SWS Item [ECUC\_Dio\_00141]**

**SWS Item [ECUC\_Dio\_00142] Parameter Name** DioDevErrorDetect **Parent Container** [DioGeneral](#page-35-2)

**Type** EcucBooleanParamDef

**Container Name** DioGeneral **Parent Container** [Dio](#page-35-3)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the DIO driver to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

37 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-36-0"></span>available in this partition.

**Description** Adds / removes the service Dio\_ GetVersionInfo() from the code.

**Description** Adds / removes the service Dio\_MaskedWritePort() from the code.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [DioGeneral](#page-35-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dio\_00143] Parameter Name** DioVersionInfoApi **Parent Container** [DioGeneral](#page-35-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Dio\_00156] Parameter Name** DioEcucPartitionRef **Parent Container** [DioGeneral](#page-35-2)

**Type** Reference to EcucPartition

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Dio\_00155] Parameter Name** DioMaskedWritePortApi

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

> DioPortEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> > +destination

+reference

EcucPartition: EcucParamConfContainerDef

DioChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

DioPort: EcucParamConfContainerDef

DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

DioChannelId: EcucIntegerParamDef

symbolicNameValue = true max = 4294967295

+destination

<span id="page-37-1"></span>groups. Note that this container definition does not explicitly define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration

may be "gaps" in the list of all IDs. This value will be assigned to the DIO port symbolic

min = 0

**Figure 10.2: DioPort Configuration Container**

**Description** Configuration of individual DIO ports, consisting of channels and possible channel

Description to specify the symbolic name of the port.

**Description** Numeric identifier of the DIO port. Not all MCU ports may be used for DIO, thus there

5

38 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class Pre-compile time** X All Variants

name (i.e. the SHORT-NAME of the DioPort container).

+parameter

DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+parameter +subContainer

+subContainer

+container

+parameter +reference

DioPortMask: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

DioChannelGroupEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

DioConfig: EcucParamConfContainerDef

+subContainer

upperMultiplicity = \* lowerMultiplicity = 1

Dio: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

DioPortId: EcucIntegerParamDef

symbolicNameValue = true max = 4294967295

DioChannelGroupIdentification: EcucStringParamDef symbolicNameValue = true

+parameter

min = 0 max = 31

<span id="page-37-0"></span>**10.1.4 DioPort**

**Configuration Parameters**

DioPortOffset: EcucIntegerParamDef

**SWS Item [ECUC\_Dio\_00144]**

**SWS Item [ECUC\_Dio\_00145]**

**Range** 0 .. 4294967295

**Parameter Name** DioPortId **Parent Container** [DioPort](#page-37-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Container Name** DioPort **Parent Container** [DioConfig](#page-42-2)

min = 0

<span id="page-38-2"></span>4

**Link time** – **Post-build time** –

**Description** Maps the DIO ports to zero or multiple ECUC partitions. The ECUC partitions

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[DioChannelGroup](#page-40-1) 0..\* Definition and configuration of DIO channel groups. A channel

**[SWS\_Dio\_00206]** dThe ECUC partitions referenced by [DioPortEcucPartition-](#page-38-2)[Ref](#page-38-2) shall be a subset of the ECUC partitions referenced by [DioEcucPartitionRef](#page-36-0).c

**[SWS\_Dio\_00209]** dIf [DioEcucPartitionRef](#page-36-0) references one or more ECUC partitions, [DioPortEcucPartitionRef](#page-38-2) shall have a multiplicity of greater than zero and

39 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[DioChannel](#page-38-1) 0..\* Configuration of an individual DIO channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

referenced are a subset of the ECUC partitions where the DIO driver is mapped to.

group represents several adjoining DIO channels represented by a logical group. Note that this container definition does not explicitly define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic name of the channel group.

**Scope / Dependency** scope: ECU

**Parent Container** [DioPort](#page-37-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

<span id="page-38-0"></span>**10.1.5 DioChannel**

**Configuration Parameters**

**SWS Item [ECUC\_Dio\_00146]**

<span id="page-38-1"></span>**Container Name** DioChannel **Parent Container** [DioPort](#page-37-1)

*()*

**SWS Item [ECUC\_Dio\_00157] Parameter Name** DioPortEcucPartitionRef

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

reference one or several of these ECUC partitions as well.c*()*

**Description** Configuration of an individual DIO channel.

**SWS Item [ECUC\_Dio\_00147] Parameter Name** DioChannelId **Parent Container** [DioChannel](#page-38-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Parent Container** [DioChannel](#page-38-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

[titionRef](#page-38-2).c*()*

**SWS Item [ECUC\_Dio\_00158]**

**Parameter Name** DioChannelEcucPartitionRef

**Type** Reference to EcucPartition

to.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Channel Id of the DIO channel. This value will be assigned to the symbolic names.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-39-0"></span>referenced are a subset of the ECUC partitions where the related DIO port is mapped

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Maps a DIO channel to zero or multiple ECUC partitions. The ECUC partitions

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Dio\_00207]** dThe ECUC partitions referenced by [DioChannelEcucParti](#page-39-0)[tionRef](#page-39-0) shall be a subset of the ECUC partitions referenced by [DioPortEcucPar-](#page-38-2)

**[SWS\_Dio\_00210]** dIf [DioEcucPartitionRef](#page-36-0) references one or more ECUC partitions, [DioChannelEcucPartitionRef](#page-39-0) shall have a multiplicity of greater than zero

40 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

and reference one or several of these ECUC partitions as well.c*()*

<span id="page-40-0"></span>**10.1.6 DioChannelGroup**

**Configuration Parameters**

**Parent Container** [DioPort](#page-37-1)

**SWS Item [ECUC\_Dio\_00148] Container Name** DioChannelGroup

**SWS Item [ECUC\_Dio\_00149]**

**Parent Container** [DioChannelGroup](#page-40-1)

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dio\_00151] Parameter Name** DioPortOffset **Parent Container** [DioChannelGroup](#page-40-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Dio\_00150] Parameter Name** DioPortMask **Parent Container** [DioChannelGroup](#page-40-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

width.

**Value Configuration Class**

**Parameter Name** DioChannelGroupIdentification

**Description** Definition and configuration of DIO channel groups. A channel group represents

**Description** The DIO channel group is identified in DIO API by a pointer to a data structure (of type

**Pre-compile time** X All Variants

name of the channel group.

**Type** EcucStringParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Post-build time** –

5

41 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**Description** This shall be the mask which defines the positions of the channel group. The channels

<span id="page-40-1"></span>several adjoining DIO channels represented by a logical group. Note that this container definition does not explicitly define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic

Dio\_ChannelGroupType). That data structure contains the channel group information. This parameter contains the code fragment that has to be inserted in the API call of the calling module to get the address of the variable in memory which holds the channel group information. Example values are "&MyDioGroup1" or "&MyDioGroupArray[0]"

shall consist of adjoining bits in the same port. The data type depends on the port

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4 **Description** The position of the Channel Group on the port, counted from the LSB. This value can

calculationFormula = Position of the first bit of DioPortMask which is set to '1' counted

<span id="page-41-0"></span>referenced are a subset of the ECUC partitions where the related DIO port is mapped

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

be derived from DioPortMask.

**Post-build time** –

**Description** Maps a DIO channel group to zero or multiple ECUC partitions. The ECUC partitions

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Dio\_00208]** dThe ECUC partitions referenced by [DioChannelGroupEcuc-](#page-41-0)[PartitionRef](#page-41-0) shall be a subset of the ECUC partitions referenced by [DioPortE-](#page-38-2)

**[SWS\_Dio\_00211]** dIf [DioPortEcucPartitionRef](#page-38-2) references one or more ECUC partitions, [DioChannelGroupEcucPartitionRef](#page-41-0) shall have a multiplicity of greater

42 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

than zero and reference one or several of these ECUC partitions as well.c*()*

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

from LSB

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Dio\_00159]**

**Parent Container** [DioChannelGroup](#page-40-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

[cucPartitionRef](#page-38-2).c*()*

**Parameter Name** DioChannelGroupEcucPartitionRef

to.

**Type** EcucIntegerParamDef

possible channel groups. Note that this container definition does not explicitly define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic name of the port.

<span id="page-42-0"></span>**10.1.7 DioConfig**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Dio\_00152]**

**Description** This container contains the configuration parameters and sub containers of the

[DioPort](#page-37-1) 1..\* Configuration of individual DIO ports, consisting of channels and

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

43 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-42-2"></span>AUTOSAR DIO module.

**Container Name Multiplicity Scope / Dependency**

**Container Name** DioConfig **Parent Container** [Dio](#page-35-3)

<span id="page-42-1"></span>**10.2 Published Information**

<span id="page-43-0"></span>**A Not applicable requirements**

*SPAL\_12267)*

**[SWS\_Dio\_NA\_00195]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00101, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_- BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_- BSW\_00170, SRS\_BSW\_00172, SRS\_BSW\_00304, SRS\_BSW\_00306, SRS\_- BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00314, SRS\_- BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_- BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_- BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_- BSW\_00343, SRS\_BSW\_00347, SRS\_BSW\_00357, SRS\_BSW\_00359, SRS\_- BSW\_00360, SRS\_BSW\_00369, SRS\_BSW\_00373, SRS\_BSW\_00375, SRS\_- BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00384, SRS\_BSW\_00399, SRS\_- BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_- BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_- BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_- BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_- BSW\_00433, SRS\_SPAL\_00157, SRS\_SPAL\_12057, SRS\_SPAL\_12063, SRS\_- SPAL\_12067, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12075, SRS\_- SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12125, SRS\_- SPAL\_12129, SRS\_SPAL\_12163, SRS\_SPAL\_12169, SRS\_SPAL\_12265, SRS\_-*

44 of 44 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver