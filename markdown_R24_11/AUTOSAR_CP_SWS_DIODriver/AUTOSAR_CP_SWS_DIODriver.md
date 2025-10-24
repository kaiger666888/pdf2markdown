**Document Title** Specification of DIO Driver

**Document Change History**

• Editorial changes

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

1 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

• Minor corrections / clarifications /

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

[SWS\_Dio\_00171] and added new requirement [\[SWS\\_Dio\\_00194\]](#page-13-0)

Errors" by "There are no runtime errors."

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

5

2 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Added a new API "Dio\_LevelType

• Removed requirement DIO174 and rephrased [SWS\_Dio\_00106].

[Dio\\_GetVersionInfo](#page-34-2).

• Legal disclaimer revised

• Legal disclaimer revised

DIO\_PORT\_OFFSET

modules

• Clarification of [\[SWS\\_Dio\\_00014\]](#page-22-0)

• DioVersionInfoApi added to DIO071

• Clean up of configuration parameters and header file inclusion structure

• Harmonized initialization with MCAL

• Added explanation on dependency between DIO\_PORT\_MASK and

• Document meta information extended

• Small layout adaptations made

• Optional inclusion of the DEM header file

• Added requirements [SWS\_DIO\_00188] and [\[SWS\\_Dio\\_00189\]](#page-34-1), to report DET error DIO\_E\_PARAM\_POINTER from

[Dio\\_FlipChannel](#page-34-0)(Dio\_ChannelType ChannelId)" to flip (change from 1 to 0 or from 0 to 1) the level of a channel and return the level of the channel after flip.

4

Administration

Administration

Administration

Administration

5

3 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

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

4 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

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

5 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-1) 14

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-16-0) 17

[7.1 General Behaviour](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 Background & Rationale](#page-16-2) . . . . . . . . . . . . . . . . . . . . . 17 [7.1.2 Requirements](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Initialization](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Background & Rationale](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Requirements](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Runtime Reconfiguration](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.1 Background & Rationale](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 Requirements](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 DIO Write Service](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.1 Background & Rationale](#page-19-4) . . . . . . . . . . . . . . . . . . . . . 20 [7.4.2 Requirements](#page-19-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.2.1 DIO Channel Write Service](#page-20-0) . . . . . . . . . . . . . . . 21 [7.4.2.2 DIO Port Write Service](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [7.4.2.3 DIO Channel Group Write Service](#page-20-2) . . . . . . . . . . . 21 [7.4.2.4 DIO Masked Port Write Service](#page-21-0) . . . . . . . . . . . . . 22

[7.5 DIO Read Service](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.1 Background & Rationale](#page-21-2) . . . . . . . . . . . . . . . . . . . . . 22 [7.5.2 Requirements](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.2.1 DIO Channel Read Service](#page-21-4) . . . . . . . . . . . . . . . 22 [7.5.2.2 DIO Port Read Service](#page-22-1) . . . . . . . . . . . . . . . . . . 23 [7.5.2.3 DIO Channel Group Read Service](#page-22-2) . . . . . . . . . . . 23 [7.5.2.4 DIO Readback of Output Pins](#page-22-3) . . . . . . . . . . . . . . 23

[7.6 Error Classification](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6.1 Development Errors](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.2 Runtime Errors](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

6 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Port Driver Module](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Default Error Tracer](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.6.3 Production Errors](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.4 Extended Production Errors](#page-23-3) . . . . . . . . . . . . . . . . . . . . 24 [7.7 Security Events](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[8 API specification](#page-24-0) 25

[9 Sequence diagrams](#page-38-0) 39

[10 Configuration specification](#page-39-0) 40

[A Not applicable requirements](#page-51-0) 52

[B Change history of AUTOSAR traceable items](#page-52-0) 53

7 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[9.1 Read a value from a digital I/O](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [9.2 Write a value to a digital I/O](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . 39

[10.1 Containers and configuration parameters](#page-39-1) . . . . . . . . . . . . . . . . . . 40 [10.1.1 Variants](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.1.2 Dio](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.1.3 DioGeneral](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.1.4 DioPort](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.1.5 DioChannel](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.1.6 DioChannelGroup](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.1.7 DioConfig](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2 Published Information](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51

[8.1 Imported types](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2 Type definitions](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.1 Dio\\_ChannelType](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.2 Dio\\_PortType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.3 Dio\\_ChannelGroupType](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.4 Dio\\_LevelType](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.5 Dio\\_PortLevelType](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3 Function definitions](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.1 Dio\\_ReadChannel](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.2 Dio\\_WriteChannel](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.3 Dio\\_ReadPort](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.4 Dio\\_WritePort](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.5 Dio\\_ReadChannelGroup](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [8.3.6 Dio\\_WriteChannelGroup](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [8.3.7 Dio\\_GetVersionInfo](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.8 Dio\\_FlipChannel](#page-34-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.9 Dio\\_MaskedWritePort](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4 Callback notifications](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.5 Scheduled functions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6 Expected interfaces](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6.1 Mandatory Interfaces](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6.2 Optional Interfaces](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . 38

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-52-1)

8 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[lease R24-11](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [B.1.1 Added Specification Items in R24-11](#page-52-2) . . . . . . . . . . . . . . . 53 [B.1.2 Changed Specification Items in R24-11](#page-52-3) . . . . . . . . . . . . . 53 [B.1.3 Deleted Specification Items in R24-11](#page-52-4) . . . . . . . . . . . . . . 53

<span id="page-8-0"></span>**1 Introduction and functional overview**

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

9 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

This specification is applicable to drivers only for on chip DIO pins and ports.

**Figure 1.1: DIO Driver Structure and Integration**

10 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

LSB Least Significant Bit MSB Most Significant Bit DIO Digital Input Output

ADC Analog to Digital Converter SPI Serial Peripheral Interface PWM Pulse Width Modulation ICU Input Capture Unit DET Default Error Tracer DEM Diagnostic Event Manager

ID Identifier

module that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

DIO channel Represents a single general-purpose digital input / output pin

represents a HIGH.

represents a HIGH.

DIO port Represents several DIO channels that are grouped by hardware (typically controlled by one hardware register). Example: Port A (8 bit) of Freescale HC08

DIO channel group Represents several adjoining DIO channels represented by a logical group. A

Physical Level (Input) Two states possible: LOW / HIGH. A bit value '0' represents a LOW, a bit value '1'

Physical Level (Output) Two states possible: LOW / HIGH. A bit value '0' represents a LOW, a bit value '1'

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

11 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

DIO channel group shall belong to one DIO port.

Example: Port pins 2..6 of an 8 bit port addressing a multiplexer

The glossary below includes acronyms and abbreviations relevant to the DIO Driver

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-2"></span>**3.2 Related specification**

quired specification for DIO Driver.

AUTOSAR\_CP\_SWS\_BSWGeneral

General], which is also valid for DIO Driver.

<span id="page-11-4"></span>[2] General Specification of Basic Software Modules

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-11-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-12-0"></span>**4 Constraints and assumptions**

<span id="page-12-2"></span>**4.2 Applicability to car domains**

13 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-12-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-13-1"></span>**5 Dependencies to other modules**

Many ports and port pins are assigned by the PORT Driver Module to various function-

**[SWS\_Dio\_00061]** dThe Dio module shall not provide APIs for overall configuration and initialization of the port structure which is used in the Dio module. These actions

**[SWS\_Dio\_00063]** dThe Dio module shall adapt its configuration and usage to the

**[SWS\_Dio\_00102]** dThe Dio module's user shall only use the Dio functions after the Port Driver has been initialized. Otherwise the Dio module will exhibit undefined be-

dDio.c shall include Det.h if detection of development error (DET) is enabled.c

14 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-13-2"></span>**5.1 Port Driver Module**

• General purpose I/O

are done by the PORT Driver Module.c

microcontroller and ECU.c

<span id="page-13-3"></span>**5.2 Default Error Tracer**

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-14-1)

<span id="page-13-0"></span>**[SWS\_Dio\_00194]**

alities as for example:

• ADC

• SPI

havior.c

• PWM

[\[SWS\\_Dio\\_00074\]](#page-28-1) [\[SWS\\_Dio\\_00075\]](#page-30-1) [\[SWS\\_Dio\\_00114\]](#page-32-1) [\[SWS\\_Dio\\_00189\]](#page-34-1)

[\[SWS\\_Dio\\_00001\]](#page-18-3) [\[SWS\\_Dio\\_00002\]](#page-19-6)

[\[SWS\\_Dio\\_00004\]](#page-20-3) [\[SWS\\_Dio\\_00007\]](#page-20-4) [\[SWS\\_Dio\\_00034\]](#page-31-1) [\[SWS\\_Dio\\_00035\]](#page-31-2) [\[SWS\\_Dio\\_00051\]](#page-16-4) [\[SWS\\_Dio\\_00053\]](#page-17-0) [\[SWS\\_Dio\\_00089\]](#page-16-5) [\[SWS\\_Dio\\_00105\]](#page-31-3) [\[SWS\\_Dio\\_00108\]](#page-31-4) [\[SWS\\_Dio\\_00200\]](#page-21-5) [\[SWS\\_Dio\\_00201\]](#page-21-6) [\[SWS\\_Dio\\_00202\]](#page-36-2) [\[SWS\\_Dio\\_00203\]](#page-36-3) [\[SWS\\_Dio\\_00204\]](#page-36-4)

[\[SWS\\_Dio\\_00008\]](#page-20-5) [\[SWS\\_Dio\\_00021\]](#page-26-2) [\[SWS\\_Dio\\_00039\]](#page-33-1) [\[SWS\\_Dio\\_00040\]](#page-33-2) [\[SWS\\_Dio\\_00051\]](#page-16-4) [\[SWS\\_Dio\\_00056\]](#page-17-1) [\[SWS\\_Dio\\_00089\]](#page-16-5) [\[SWS\\_Dio\\_00090\]](#page-33-3)

[\[SWS\\_Dio\\_00006\]](#page-20-6) [\[SWS\\_Dio\\_00028\]](#page-29-1) [\[SWS\\_Dio\\_00029\]](#page-29-2) [\[SWS\\_Dio\\_00051\]](#page-16-4) [\[SWS\\_Dio\\_00079\]](#page-29-3) [\[SWS\\_Dio\\_00089\]](#page-16-5) [\[SWS\\_Dio\\_00127\]](#page-17-2) [\[SWS\\_Dio\\_00128\]](#page-16-6)

[\[SWS\\_Dio\\_00013\]](#page-22-5) [\[SWS\\_Dio\\_00031\]](#page-30-2) [\[SWS\\_Dio\\_00051\]](#page-16-4) [\[SWS\\_Dio\\_00053\]](#page-17-0) [\[SWS\\_Dio\\_00089\]](#page-16-5) [\[SWS\\_Dio\\_00104\]](#page-30-3)

[\[SWS\\_Dio\\_00014\]](#page-22-0) [\[SWS\\_Dio\\_00021\]](#page-26-2) [\[SWS\\_Dio\\_00037\]](#page-32-2) [\[SWS\\_Dio\\_00051\]](#page-16-4) [\[SWS\\_Dio\\_00056\]](#page-17-1) [\[SWS\\_Dio\\_00089\]](#page-16-5) [\[SWS\\_Dio\\_00092\]](#page-32-3) [\[SWS\\_Dio\\_00093\]](#page-32-4)

[\[SWS\\_Dio\\_00011\]](#page-21-7) [\[SWS\\_Dio\\_00027\]](#page-28-2) [\[SWS\\_Dio\\_00051\]](#page-16-4) [\[SWS\\_Dio\\_00089\]](#page-16-5) [\[SWS\\_Dio\\_00127\]](#page-17-2) [\[SWS\\_Dio\\_00128\]](#page-16-6)

[\[SWS\\_Dio\\_00012\]](#page-21-8) [\[SWS\\_Dio\\_00064\]](#page-19-7) [\[SWS\\_Dio\\_00070\]](#page-19-8) [\[SWS\\_Dio\\_00083\]](#page-22-6) [\[SWS\\_Dio\\_00084\]](#page-22-7) [\[SWS\\_Dio\\_00109\]](#page-19-9)

[\[SWS\\_Dio\\_00022\]](#page-26-3) [\[SWS\\_Dio\\_00026\]](#page-18-4)

[\[SWS\\_Dio\\_00194\]](#page-13-0)

[\[SWS\\_Dio\\_00129\]](#page-39-3)

[\[SWS\\_Dio\\_00139\]](#page-34-5)

[\[SWS\\_Dio\\_00091\]](#page-33-4)

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-11"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-1"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-14-13"></span>**[SRS\_BSW\_00396]** The Basic Software Module

<span id="page-14-12"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-14-2"></span>**[SRS\_Dio\_12003]** The DIO Driver shall provide a

<span id="page-14-3"></span>**[SRS\_Dio\_12004]** The DIO Driver shall provide a

<span id="page-14-4"></span>**[SRS\_Dio\_12005]** The DIO Driver shall provide a

<span id="page-14-5"></span>**[SRS\_Dio\_12006]** The DIO Driver shall provide a

<span id="page-14-6"></span>**[SRS\_Dio\_12007]** The DIO Driver shall provide a

<span id="page-14-7"></span>**[SRS\_Dio\_12008]** The DIO Driver shall provide a

<span id="page-14-10"></span>**[SRS\_Dio\_12352]** The DIO driver shall allow reading

channels

the API

assigned DIO port

<span id="page-14-9"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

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

<span id="page-14-8"></span>**[SRS\_Dio\_12355]** Symbolic names shall be configured [\[SWS\\_Dio\\_00017\]](#page-25-1) [\[SWS\\_Dio\\_00020\]](#page-25-2)

5

15 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

the assigned DIO port

each parameter/container

[\[SWS\\_Dio\\_00191\]](#page-35-0) [\[SWS\\_Dio\\_00192\]](#page-35-1)

[\[SWS\\_Dio\\_00001\]](#page-18-3) [\[SWS\\_Dio\\_00002\]](#page-19-6)

[\[SWS\\_Dio\\_00017\]](#page-25-1) [\[SWS\\_Dio\\_00020\]](#page-25-2)

[\[SWS\\_Dio\\_00074\]](#page-28-1) [\[SWS\\_Dio\\_00075\]](#page-30-1) [\[SWS\\_Dio\\_00114\]](#page-32-1) [\[SWS\\_Dio\\_00119\]](#page-20-7)

[\[SWS\\_Dio\\_00001\]](#page-18-3) [\[SWS\\_Dio\\_00002\]](#page-19-6)

[\[SWS\\_Dio\\_00001\]](#page-18-3) [\[SWS\\_Dio\\_00002\]](#page-19-6)

[\[SWS\\_Dio\\_00001\]](#page-18-3) [\[SWS\\_Dio\\_00002\]](#page-19-6)

[\[SWS\\_Dio\\_00193\]](#page-35-2)

[\[SWS\\_Dio\\_00022\]](#page-26-3)

4

**Table 6.1: Requirements Tracing**

16 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-15-0"></span>**[SRS\_Dio\_12424]** Provide atomicity of DIO access [\[SWS\\_Dio\\_00005\]](#page-16-7) [\[SWS\\_Dio\\_00060\]](#page-18-5)

**Requirement Description Satisfied by**

if the change of the operation mode leads to degradation of running

modules shall allow the configuration of specific module parameter types at

specific behavior after a development

of controller registers shall apply to all

shall be combined and forwarded

<span id="page-15-7"></span>**[SRS\_Dio\_12900]** The DIO Driver shall provide a

<span id="page-15-6"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-15-5"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

service to flip

<span id="page-15-1"></span>**[SRS\_SPAL\_12064]** All driver modules shall raise an error

operations

link time

<span id="page-15-2"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-15-3"></span>**[SRS\_SPAL\_12462]** The register initialization settings

<span id="page-15-4"></span>**[SRS\_SPAL\_12463]** The register initialization settings

error detection

driver implementations

shall be published

<span id="page-16-0"></span>**7 Functional specification**

more, it allows the grouping of those pins.

The Dio SWS shall define functions allowing

The DIO Driver abstracts the access to the microcontroller's hardware pins. Further-

*Upstream requirements:* [SRS\\_Dio\\_12003,](#page-14-2) [SRS\\_Dio\\_12004,](#page-14-3) [SRS\\_Dio\\_12005,](#page-14-4) [SRS\\_Dio\\_12006,](#page-14-5)

dThe Dio module's read and write services shall ensure for all services, that the data

*Upstream requirements:* [SRS\\_Dio\\_12003,](#page-14-2) [SRS\\_Dio\\_12004,](#page-14-3) [SRS\\_Dio\\_12005,](#page-14-4) [SRS\\_Dio\\_12006,](#page-14-5)

dValues used by the DIO Driver for the software level of Channels are either STD\_HIGH

17 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

-based read and write access to the internal general purpose I/O ports.

[SRS\\_Dio\\_12007,](#page-14-6) [SRS\\_Dio\\_12008](#page-14-7)

is consistent (Interruptible read-modify-write sequences are not allowed).c

[SRS\\_Dio\\_12007,](#page-14-6) [SRS\\_Dio\\_12008](#page-14-7)

The Dio SWS shall define synchronous read / write services.c

*Upstream requirements:* [SRS\\_Dio\\_12005,](#page-14-4) [SRS\\_Dio\\_12008](#page-14-7)

dA general-purpose digital IO pin represents a DIO channel.c

dThe Dio module shall not buffer data when providing read and write services.

<span id="page-16-1"></span>**7.1 General Behaviour**

<span id="page-16-3"></span>**7.1.2 Requirements**

• Port-

• Channel-

<span id="page-16-4"></span>**[SWS\_Dio\_00051]**

<span id="page-16-7"></span>**[SWS\_Dio\_00005]**

<span id="page-16-5"></span>**[SWS\_Dio\_00089]**

or STD\_LOW.c

<span id="page-16-6"></span>**[SWS\_Dio\_00128]**

*Upstream requirements:* [SRS\\_Dio\\_12424](#page-15-0)

• Channel-group -

<span id="page-16-2"></span>**7.1.1 Background & Rationale**

<span id="page-17-2"></span>**[SWS\_Dio\_00127]**

<span id="page-17-0"></span>**[SWS\_Dio\_00053]**

<span id="page-17-1"></span>**[SWS\_Dio\_00056]**

within a DIO port.c

and [\[SWS\\_Dio\\_00002\]](#page-19-6)).c

*Upstream requirements:* [SRS\\_Dio\\_12005,](#page-14-4) [SRS\\_Dio\\_12008](#page-14-7)

*Upstream requirements:* [SRS\\_Dio\\_12003,](#page-14-2) [SRS\\_Dio\\_12006](#page-14-5)

value, depending on their position inside the port.

The DIO Driver provides the following services:

*Upstream requirements:* [SRS\\_Dio\\_12004,](#page-14-3) [SRS\\_Dio\\_12007](#page-14-6)

dThe Port module shall configure a DIO channel as input or output ([\[SWS\\_Dio\\_00001\]](#page-18-3)

dIn the DIO Driver, it shall be possible to group several DIO channels by hardware

Note: The single DIO channel levels inside a DIO port represent a bit in the DIO port

dA channel group is a formal logical combination of several adjoining DIO channels

**Figure 7.1: Schematic description of a ChannelGroup**

18 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

(typically controlled by one hardware register) to represent a DIO port.c

• The Dio SWS shall define functions to modify the levels of output channels indi-

• The Dio SWS shall define functions to read the level of input and output (see [\[SWS\\_Dio\\_00083\]](#page-22-6)) channels individually, for a port or for a channel group.

**Figure 7.2: DIO Services**

Reason: The DIO Driver may be accessed by different upper layer handlers or drivers.

dThe configuration process for Dio module shall provide symbolic names for each con-

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-14-9) [SRS\\_SPAL\\_12064,](#page-15-1) [SRS\\_SPAL\\_12461,](#page-15-2) [SRS\\_-](#page-15-3)

dThe Dio module shall not provide an interface for initialization of the hardware. The

19 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[SPAL\\_12462,](#page-15-3) [SRS\\_SPAL\\_12463](#page-15-4)

dAll read and write functions of the Dio module shall be re-entrant.

These upper layer modules may access the driver concurrently.c

Initialization of the hardware is done by the PORT Driver.

vidually, for a port or for a channel group.

<span id="page-18-5"></span>**[SWS\_Dio\_00060]**

<span id="page-18-4"></span>**[SWS\_Dio\_00026]**

<span id="page-18-0"></span>**7.2 Initialization**

<span id="page-18-2"></span>**7.2.2 Requirements**

Port Driver performs this.c

<span id="page-18-3"></span>**[SWS\_Dio\_00001]**

*Upstream requirements:* [SRS\\_Dio\\_12424](#page-15-0)

*Upstream requirements:* [SRS\\_Dio\\_12355](#page-14-8)

figured DIO channel, port and group.c

<span id="page-18-1"></span>**7.2.1 Background & Rationale**

<span id="page-19-0"></span>**7.3 Runtime Reconfiguration**

Runtime reconfiguration is provided by the PORT Driver.

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-14-9) [SRS\\_SPAL\\_12064,](#page-15-1) [SRS\\_SPAL\\_12461,](#page-15-2) [SRS\\_-](#page-15-3)

dThe PORT driver shall provide the reconfiguration of the port pin direction during

[SPAL\\_12462,](#page-15-3) [SRS\\_SPAL\\_12463](#page-15-4)

The DIO Driver provides services to transfer data to the microcontroller's pins.

dThe Dio module's write functions shall work on input and output channels.c

dIf a Dio write function is used on an input channel, it shall have no effect on the

dIf supported by hardware, the Dio module shall set / clear the output data latch of an input channel so that the required level is output from the pin when the port driver

20 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-19-1"></span>**7.3.1 Background & Rationale**

<span id="page-19-2"></span>**7.3.2 Requirements**

<span id="page-19-3"></span>**7.4 DIO Write Service**

<span id="page-19-5"></span>**7.4.2 Requirements**

<span id="page-19-7"></span>**[SWS\_Dio\_00064]**

<span id="page-19-8"></span>**[SWS\_Dio\_00070]**

physical output level.c

<span id="page-19-9"></span>**[SWS\_Dio\_00109]**

<span id="page-19-4"></span>**7.4.1 Background & Rationale**

*Upstream requirements:* [SRS\\_Dio\\_12352](#page-14-10)

*Upstream requirements:* [SRS\\_Dio\\_12352](#page-14-10)

*Upstream requirements:* [SRS\\_Dio\\_12352](#page-14-10)

configures the pin as a DIO output pin.c

<span id="page-19-6"></span>**[SWS\_Dio\_00002]**

runtime.c

<span id="page-20-7"></span>**[SWS\_Dio\_00119]**

<span id="page-20-6"></span>**[SWS\_Dio\_00006]**

<span id="page-20-4"></span>**[SWS\_Dio\_00007]**

<span id="page-20-3"></span>**[SWS\_Dio\_00004]**

<span id="page-20-5"></span>**[SWS\_Dio\_00008]**

STD\_HIGH.c

of that port is not affected.c

STD\_HIGH or STD\_LOW.c

<span id="page-20-1"></span>**7.4.2.2 DIO Port Write Service**

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

<span id="page-20-2"></span>**7.4.2.3 DIO Channel Group Write Service**

*Upstream requirements:* [SRS\\_Dio\\_12004](#page-14-3)

'1' sets the corresponding channel to physical STD\_HIGH.c

*Upstream requirements:* [SRS\\_SPAL\\_12448](#page-15-5)

<span id="page-20-0"></span>**7.4.2.1 DIO Channel Write Service**

*Upstream requirements:* [SRS\\_Dio\\_12005](#page-14-4)

tions shall NOT process the write command.c

dIf development errors are enabled and an error occurred, the Dio module's write func-

dThe [Dio\\_WriteChannel](#page-29-4) function shall set the level of a single DIO channel to

dThe [Dio\\_WritePort](#page-31-5) function shall simultaneously set the levels of all output channels. A bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value

dThe [Dio\\_WritePort](#page-31-5) function shall ensure that the functionality of the input channels

dThe [Dio\\_WriteChannelGroup](#page-33-5) function shall simultaneously set an adjoining subset of DIO channels (channel group). A bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding channel to physical

21 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-21-0"></span>**7.4.2.4 DIO Masked Port Write Service**

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

channels of that port is not affected.c

<span id="page-21-1"></span>**7.5 DIO Read Service**

<span id="page-21-3"></span>**7.5.2 Requirements**

<span id="page-21-8"></span>**[SWS\_Dio\_00012]**

<span id="page-21-7"></span>**[SWS\_Dio\_00011]**

<span id="page-21-2"></span>**7.5.1 Background & Rationale**

*Upstream requirements:* [SRS\\_Dio\\_12352](#page-14-10)

<span id="page-21-4"></span>**7.5.2.1 DIO Channel Read Service**

*Upstream requirements:* [SRS\\_Dio\\_12008](#page-14-7)

dThe [Dio\\_MaskedWritePort](#page-36-5) function shall simultaneously set the levels of the se-

Mask argument specifies which bits are selected: a bit value '0' means the corresponding channel is not selected, a bit value '1' means the corresponding channel is

Level argument specifies the physical levels: a bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding channel to physi-

dThe [Dio\\_MaskedWritePort](#page-36-5) function shall ensure that the functionality of the input

The DIO Driver provides services to transfer data from the microcontroller's pins.

dThe Dio module's read functions shall work on input and output channels.c

dThe [Dio\\_ReadChannel](#page-28-3) function shall read the level of a single DIO channel.c

22 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-21-5"></span>**[SWS\_Dio\_00200]**

selected.

cal STD\_HIGH.c

<span id="page-21-6"></span>**[SWS\_Dio\_00201]**

lected output channels.

<span id="page-22-1"></span>**7.5.2.2 DIO Port Read Service**

*Upstream requirements:* [SRS\\_Dio\\_12006](#page-14-5)

<span id="page-22-2"></span>**7.5.2.3 DIO Channel Group Read Service**

*Upstream requirements:* [SRS\\_Dio\\_12007](#page-14-6)

<span id="page-22-3"></span>**7.5.2.4 DIO Readback of Output Pins**

*Upstream requirements:* [SRS\\_Dio\\_12352](#page-14-10)

is configured as an output channel.c

*Upstream requirements:* [SRS\\_Dio\\_12352](#page-14-10)

<span id="page-22-4"></span>**7.6 Error Classification**

dThe [Dio\\_ReadPort](#page-30-4) function shall read the levels of all channels of one port. A bit value '0' indicates that the corresponding channel is physical STD\_LOW, a bit value '1'

dThe [Dio\\_ReadChannelGroup](#page-32-5) function shall read the levels of a DIO channel group. A bit value '0' indicates that the corresponding channel is physical STD\_LOW, a bit

dIf the microcontroller supports the direct read-back of a pin value, the Dio module's read functions shall provide the real pin level, when they are used on a channel which

dIf the microcontroller does not support the direct read-back of a pin value, the Dio module's read functions shall provide the value of the output register, when they are

Section "Error Handling" of the document [\[2\]](#page-11-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it

23 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

used on a channel which is configured as an output channel.c

value '1' indicates that the corresponding channel is physical STD\_HIGH.c

indicates that the corresponding channel is physical STD\_HIGH.c

<span id="page-22-5"></span>**[SWS\_Dio\_00013]**

<span id="page-22-0"></span>**[SWS\_Dio\_00014]**

<span id="page-22-6"></span>**[SWS\_Dio\_00083]**

<span id="page-22-7"></span>**[SWS\_Dio\_00084]**

constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-23-8"></span><span id="page-23-7"></span><span id="page-23-6"></span><span id="page-23-5"></span>*Type of error Related error code Error value* Invalid channel requested DIO\_E\_PARAM\_INVALID\_CHANNEL\_ID 0x0A Invalid port requested DIO\_E\_PARAM\_INVALID\_PORT\_ID 0x14 Invalid channel group requested DIO\_E\_PARAM\_INVALID\_GROUP 0x1F API service called with a NULL pointer DIO\_E\_PARAM\_POINTER 0x20

24 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**[SWS\_Dio\_91001] Definiton of development errors in module Dio** d

BSW modules.

c

the respective subsections below.

<span id="page-23-0"></span>**7.6.1 Development Errors**

<span id="page-23-1"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

<span id="page-23-2"></span>**7.6.3 Production Errors**

<span id="page-23-4"></span>**7.7 Security Events**

There are no production errors.

<span id="page-23-3"></span>**7.6.4 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

<span id="page-24-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

**[SWS\_Dio\_00131] Definition of imported datatypes of module Dio** d

Std\_Types.h Std\_VersionInfoType

**[SWS\_Dio\_00182] Definition of datatype Dio\_ChannelType** d

specific but not all values may be valid within the type.

<span id="page-24-5"></span>**[SWS\_Dio\_00103]** dThe port width within the types defined for the DIO Driver shall be the size of the largest port on the MCU which may be accessed by the DIO Driver.c

**[SWS\_Dio\_00015]** dParameters of type [Dio\\_ChannelType](#page-24-4) contain the numeric ID

**[SWS\_Dio\_00180]** dThe mapping of the ID is implementation specific but not config-

25 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-24-4"></span>– Shall cover all available DIO

channels

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-24-1"></span>**8.1 Imported types**

<span id="page-24-2"></span>**8.2 Type definitions**

<span id="page-24-3"></span>**8.2.1 Dio\_ChannelType**

*Kind* Type *Derived from* uint

*Available via* Dio.h

of a DIO channel.c

c

urable.c

*Name* Dio\_ChannelType

*Range* This is implementation

*Description* Numeric ID of a DIO channel.

c

<span id="page-25-1"></span>**[SWS\_Dio\_00017]**

<span id="page-25-0"></span>**8.2.2 Dio\_PortType**

<span id="page-25-3"></span>*Name* Dio\_PortType

*Description* Numeric ID of a DIO port.

*Kind* Type *Derived from* uint

*Available via* Dio.h

c

DIO port.c

urable.c

<span id="page-25-2"></span>**[SWS\_Dio\_00020]**

*Upstream requirements:* [SRS\\_SPAL\\_12263,](#page-15-6) [SRS\\_Dio\\_12355](#page-14-8)

bolic names provided by the configuration description.

**[SWS\_Dio\_00183] Definition of datatype Dio\_PortType** d

*Upstream requirements:* [SRS\\_SPAL\\_12263,](#page-15-6) [SRS\\_Dio\\_12355](#page-14-8)

provided by the configuration description.

dFor parameter values of type [Dio\\_ChannelType](#page-24-4), the Dio's user shall use the sym-

*Range* 0..<number of ports> – Shall cover all available DIO Ports.

**[SWS\_Dio\_00018]** dParameters of type [Dio\\_PortType](#page-25-3) contain the numeric ID of a

**[SWS\_Dio\_00181]** dThe mapping of ID is implementation specific but not config-

dFor parameter values of type [Dio\\_PortType](#page-25-3), the user shall use the symbolic names

26 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

Furthermore, [\[SWS\\_Dio\\_00103\]](#page-24-5) applies to the type [Dio\\_PortType](#page-25-3).c

Furthermore, [\[SWS\\_Dio\\_00103\]](#page-24-5) applies to the type [Dio\\_ChannelType](#page-24-4).c

<span id="page-26-0"></span>**8.2.3 Dio\_ChannelGroupType**

*Name* Dio\_ChannelGroupType

<span id="page-26-4"></span>mask

offset

port

port.

*Upstream requirements:* [SRS\\_Dio\\_12004,](#page-14-3) [SRS\\_Dio\\_12007](#page-14-6)

consists of several adjoining channels within a port.c

*Upstream requirements:* [SRS\\_SPAL\\_12263,](#page-15-6) [SRS\\_Dio\\_12355](#page-14-8)

bolic names provided by the configuration description.

**[SWS\_Dio\_00185] Definition of datatype Dio\_LevelType** d

*Kind* Structure

*Available via* Dio.h

<span id="page-26-2"></span>**[SWS\_Dio\_00021]**

<span id="page-26-3"></span>**[SWS\_Dio\_00022]**

<span id="page-26-1"></span>**8.2.4 Dio\_LevelType**

*Kind* Type *Derived from* uint8

*Name* Dio\_LevelType

*Elements*

c

**[SWS\_Dio\_00184] Definition of datatype Dio\_ChannelGroupType** d

*Comment* This element mask which defines the positions of the channel group.

*Comment* This element shall be the position of the Channel Group on the port,

*Comment* This shall be the port on which the Channel group is defined.

counted from the LSB.

*Description* Type for the definition of a channel group, which consists of several adjoining channels within a

d[Dio\\_ChannelGroupType](#page-26-4) is the type for the definition of a channel group, which

dFor parameter values of type [Dio\\_ChannelGroupType](#page-26-4), the user shall use the sym-

<span id="page-26-5"></span>5

27 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

Furthermore, [\[SWS\\_Dio\\_00056\]](#page-17-1) applies to the type [Dio\\_ChannelGroupType](#page-26-4).c

*Type* uint8/16/32

*Type* [Dio\\_PortType](#page-25-3)

*Type* uint8

port widths (e.g. 4, 8,16...Bit) Dio\_ PortLevelType inherits the size of

the largest port

4

**[SWS\_Dio\_00023]** d[Dio\\_LevelType](#page-26-5) is the type for the possible levels that a DIO

*Range* 0...xxx – If the µC owns ports of different

*Description* If the µC owns ports of different port widths (e.g. 4, 8,16...Bit) Dio\_PortLevelType inherits the size

**[SWS\_Dio\_00024]** d[Dio\\_PortLevelType](#page-27-2) is the type for the value of a DIO port.

28 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

Furthermore, [\[SWS\\_Dio\\_00103\]](#page-24-5) applies to the type [Dio\\_PortLevelType](#page-27-2).c

<span id="page-27-4"></span><span id="page-27-3"></span>STD\_HIGH 0x01 Physical state 5V or 3.3V

*Range* STD\_LOW 0x00 Physical state 0V

*Description* These are the possible levels a DIO channel can have (input or output)

**[SWS\_Dio\_00186] Definition of datatype Dio\_PortLevelType** d

*Available via* Dio.h

channel can have (input or output).c

<span id="page-27-0"></span>**8.2.5 Dio\_PortLevelType**

*Kind* Type *Derived from* uint

*Available via* Dio.h

*Name* Dio\_PortLevelType

<span id="page-27-1"></span>**8.3 Function definitions**

<span id="page-27-2"></span>of the largest port.

This is a list of functions provided for upper layer modules.

c

c

<span id="page-28-0"></span>**8.3.1 Dio\_ReadChannel**

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dio.h

*Upstream requirements:* [SRS\\_Dio\\_12008](#page-14-7)

ble to the [Dio\\_ReadChannel](#page-28-3) function.c

<span id="page-28-2"></span>**[SWS\_Dio\_00027]**

<span id="page-28-1"></span>**[SWS\_Dio\_00074]**

DET.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_ReadChannel

*Syntax* [Dio\\_LevelType](#page-26-5) Dio\_ReadChannel (

*Parameters (in)* ChannelId ID of DIO channel

*Description* Returns the value of the specified DIO channel.

[\[SWS\\_Dio\\_00083\]](#page-22-6) and [\[SWS\\_Dio\\_00084\]](#page-22-7) are applicable.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-11) [SRS\\_SPAL\\_12448](#page-15-5)

)

**[SWS\_Dio\_00133] Definition of API function Dio\_ReadChannel** d

<span id="page-28-3"></span>[Dio\\_ChannelType](#page-24-4) ChannelId

*Return value* [Dio\\_LevelType](#page-26-5) [STD\\_HIGH](#page-27-3) The physical level of the corresponding Pin is

[STD\\_HIGH](#page-27-3)

dThe [Dio\\_ReadChannel](#page-28-3) function shall return the value of the specified DIO channel.

Regarding the return value of the [Dio\\_ReadChannel](#page-28-3) function, the requirements

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-16-7) and [\[SWS\\_Dio\\_00026\]](#page-18-4) are applica-

dIf development error detection is enabled, the services [Dio\\_ReadChannel](#page-28-3), [Dio\\_-](#page-29-4) [WriteChannel](#page-29-4) and [Dio\\_FlipChannel](#page-34-0) shall check the "ChannelId" parameter to be valid within the current configuration. If the "ChannelId" parameter is invalid, the functions shall report the error code [DIO\\_E\\_PARAM\\_INVALID\\_CHANNEL\\_ID](#page-23-5) to the

29 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[STD\\_LOW](#page-27-4) The physical level of the corresponding Pin is [STD\\_LOW](#page-27-4)

<span id="page-29-0"></span>**8.3.2 Dio\_WriteChannel**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dio.h

<span id="page-29-1"></span>**[SWS\_Dio\_00028]**

<span id="page-29-2"></span>**[SWS\_Dio\_00029]**

<span id="page-29-3"></span>**[SWS\_Dio\_00079]**

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_WriteChannel

*Syntax* void Dio\_WriteChannel (

)

*Description* Service to set a level of a channel.

*Upstream requirements:* [SRS\\_Dio\\_12005](#page-14-4)

*Upstream requirements:* [SRS\\_Dio\\_12005](#page-14-4)

*Upstream requirements:* [SRS\\_Dio\\_12005](#page-14-4)

*Parameters (in)* ChannelId ID of DIO channel

function shall set the specified Level for the specified channel.c

function shall have no influence on the physical output.c

**[SWS\_Dio\_00134] Definition of API function Dio\_WriteChannel** d

<span id="page-29-4"></span>[Dio\\_ChannelType](#page-24-4) ChannelId, [Dio\\_LevelType](#page-26-5) Level

Level Value to be written

dIf the specified channel is configured as an output channel, the [Dio\\_WriteChannel](#page-29-4)

dIf the specified channel is configured as an input channel, the [Dio\\_WriteChannel](#page-29-4)

dIf the specified channel is configured as an input channel, the [Dio\\_WriteChannel](#page-29-4)

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-16-7), [\[SWS\\_Dio\\_00119\]](#page-20-7) and

30 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

function shall have no influence on the result of the next Read-Service.

[\[SWS\\_Dio\\_00026\]](#page-18-4) are applicable to the [Dio\\_WriteChannel](#page-29-4) function.c

<span id="page-30-0"></span>**8.3.3 Dio\_ReadPort**

*Service Name* Dio\_ReadPort

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dio.h

*Upstream requirements:* [SRS\\_Dio\\_12006](#page-14-5)

*Upstream requirements:* [SRS\\_Dio\\_12006](#page-14-5)

sponding to undefined port pins to 0.

ble to the [Dio\\_ReadPort](#page-30-4) function.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-11) [SRS\\_SPAL\\_12448](#page-15-5)

<span id="page-30-2"></span>**[SWS\_Dio\_00031]**

<span id="page-30-3"></span>**[SWS\_Dio\_00104]**

<span id="page-30-1"></span>**[SWS\_Dio\_00075]**

c

**[SWS\_Dio\_00135] Definition of API function Dio\_ReadPort** d

<span id="page-30-4"></span>[Dio\\_PortType](#page-25-3) PortId

*Return value* [Dio\\_PortLevelType](#page-27-2) Level of all channels of that port

dThe [Dio\\_ReadPort](#page-30-4) function shall return the level of all channels of that port.c

dWhen reading a port which is smaller than the [Dio\\_PortLevelType](#page-27-2) using the [Dio\\_ReadPort](#page-30-4) function (see [\[SWS\\_Dio\\_00103\]](#page-24-5)), the function shall set the bits corre-

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-16-7) and [\[SWS\\_Dio\\_00026\]](#page-18-4) are applica-

dIf development error detection is enabled, the functions [Dio\\_ReadPort](#page-30-4), [Dio\\_-](#page-31-5) [WritePort](#page-31-5) and [Dio\\_MaskedWritePort](#page-36-5) shall check the "PortId" parameter to be valid within the current configuration. If the "PortId" parameter is invalid, the functions

31 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

shall report the error code [DIO\\_E\\_PARAM\\_INVALID\\_PORT\\_ID](#page-23-6) to the DET.c

*Syntax* [Dio\\_PortLevelType](#page-27-2) Dio\_ReadPort (

*Parameters (in)* PortId ID of DIO Port

*Description* Returns the level of all channels of that port.

)

<span id="page-31-0"></span>**8.3.4 Dio\_WritePort**

*Service Name* Dio\_WritePort

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dio.h

<span id="page-31-1"></span>**[SWS\_Dio\_00034]**

<span id="page-31-2"></span>**[SWS\_Dio\_00035]**

<span id="page-31-3"></span>**[SWS\_Dio\_00105]**

<span id="page-31-4"></span>**[SWS\_Dio\_00108]**

c

*Syntax* void Dio\_WritePort (

)

*Description* Service to set a value of the port.

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

are configured as input channels.

input shall remain unchanged.c

*Parameters (in)* PortId ID of DIO Port

**[SWS\_Dio\_00136] Definition of API function Dio\_WritePort** d

<span id="page-31-5"></span>[Dio\\_PortType](#page-25-3) PortId, [Dio\\_PortLevelType](#page-27-2) Level

Level Value to be written

dThe [Dio\\_WritePort](#page-31-5) function shall set the specified value for the specified port.c

dWhen the [Dio\\_WritePort](#page-31-5) function is called, DIO Channels that are configured as

dWhen writing a port which is smaller than the [Dio\\_PortLevelType](#page-27-2) using the [Dio\\_-](#page-31-5) [WritePort](#page-31-5) function (see [\[SWS\\_Dio\\_00103\]](#page-24-5)), the function shall ignore the MSB.c

dThe [Dio\\_WritePort](#page-31-5) function shall have no effect on channels within this port which

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-16-7), [\[SWS\\_Dio\\_00119\]](#page-20-7) and

32 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[\[SWS\\_Dio\\_00026\]](#page-18-4) are applicable to the [Dio\\_WritePort](#page-31-5) function.c

<span id="page-32-0"></span>**8.3.5 Dio\_ReadChannelGroup**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Dio.h

<span id="page-32-2"></span>**[SWS\_Dio\_00037]**

port (channel group).c

<span id="page-32-3"></span>**[SWS\_Dio\_00092]**

<span id="page-32-4"></span>**[SWS\_Dio\_00093]**

<span id="page-32-1"></span>**[SWS\_Dio\_00114]**

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_ReadChannelGroup

*Upstream requirements:* [SRS\\_Dio\\_12007](#page-14-6)

*Upstream requirements:* [SRS\\_Dio\\_12007](#page-14-6)

*Upstream requirements:* [SRS\\_Dio\\_12007](#page-14-6)

by the function are aligned to the LSB.

the [Dio\\_ReadChannelGroup](#page-32-5) function.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-11) [SRS\\_SPAL\\_12448](#page-15-5)

)

**[SWS\_Dio\_00137] Definition of API function Dio\_ReadChannelGroup** d

*Return value* [Dio\\_PortLevelType](#page-27-2) Level of a subset of the adjoining bits of a port

<span id="page-32-5"></span>[const Dio\\_ChannelGroupType\\*](#page-26-4) ChannelGroupIdPtr

dThe [Dio\\_ReadChannelGroup](#page-32-5) function shall read a subset of the adjoining bits of a

dThe [Dio\\_ReadChannelGroup](#page-32-5) function shall do the masking of the channel group.c

dThe [Dio\\_ReadChannelGroup](#page-32-5) function shall do the shifting so that the values read

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-16-7), [\[SWS\\_Dio\\_00056\]](#page-17-1), [\[SWS\\_Dio\\_00083\]](#page-22-6), [\[SWS\\_Dio\\_00084\]](#page-22-7) and [\[SWS\\_Dio\\_00026\]](#page-18-4) are applicable to

dIf development error detection is enabled, the functions [Dio\\_ReadChannelGroup](#page-32-5) and [Dio\\_WriteChannelGroup](#page-33-5) shall check the "ChannelGroupIdPtr" parameter to be valid within the current configuration. If the "ChannelGroupIdPtr" parameter is invalid, the functions shall report the error code [DIO\\_E\\_PARAM\\_INVALID\\_GROUP](#page-23-7) to the DET.c

33 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

*Syntax* [Dio\\_PortLevelType](#page-27-2) Dio\_ReadChannelGroup (

*Parameters (in)* ChannelGroupIdPtr Pointer to ChannelGroup

*Description* This Service reads a subset of the adjoining bits of a port.

<span id="page-33-0"></span>**8.3.6 Dio\_WriteChannelGroup**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dio.h

*Upstream requirements:* [SRS\\_Dio\\_12004](#page-14-3)

port (channel group) to a specified level.c

*Upstream requirements:* [SRS\\_Dio\\_12004](#page-14-3)

*Upstream requirements:* [SRS\\_Dio\\_12004](#page-14-3)

*Upstream requirements:* [SRS\\_Dio\\_12004](#page-14-3)

ten by the function are aligned to the LSB.

and channels which are configured as input.c

<span id="page-33-1"></span>**[SWS\_Dio\_00039]**

<span id="page-33-2"></span>**[SWS\_Dio\_00040]**

<span id="page-33-3"></span>**[SWS\_Dio\_00090]**

<span id="page-33-4"></span>**[SWS\_Dio\_00091]**

[nelGroup](#page-33-5) function.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_WriteChannelGroup

*Syntax* void Dio\_WriteChannelGroup (

)

**[SWS\_Dio\_00138] Definition of API function Dio\_WriteChannelGroup** d

Level Value to be written

*Description* Service to set a subset of the adjoining bits of a port to a specified level.

[Dio\\_PortLevelType](#page-27-2) Level

*Parameters (in)* ChannelGroupIdPtr Pointer to ChannelGroup

<span id="page-33-5"></span>[const Dio\\_ChannelGroupType\\*](#page-26-4) ChannelGroupIdPtr,

dThe [Dio\\_WriteChannelGroup](#page-33-5) function shall set a subset of the adjoining bits of a

dThe [Dio\\_WriteChannelGroup](#page-33-5) shall not change the remaining channels of the port

dThe [Dio\\_WriteChannelGroup](#page-33-5) function shall do the masking of the channel group.c

dThe function [Dio\\_WriteChannelGroup](#page-33-5) shall do the shifting so that the values writ-

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-16-7), [\[SWS\\_Dio\\_00056\]](#page-17-1), [\[SWS\\_Dio\\_00119\]](#page-20-7) and [\[SWS\\_Dio\\_00026\]](#page-18-4) are applicable for the [Dio\\_WriteChan-](#page-33-5)

34 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-34-3"></span>**8.3.7 Dio\_GetVersionInfo**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00411](#page-14-12)

*Syntax* void Dio\_GetVersionInfo (

*Description* Service to get the version information of this module.

**[SWS\_Dio\_00190] Definition of API function Dio\_FlipChannel** d

<span id="page-34-0"></span>[Dio\\_ChannelType](#page-24-4) ChannelId

)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-14-11)

*Service Name* Dio\_GetVersionInfo

*Service ID [hex]* 0x12

*Return value* None

*Available via* Dio.h

<span id="page-34-1"></span>**[SWS\_Dio\_00189]**

out any action.c

<span id="page-34-4"></span>**8.3.8 Dio\_FlipChannel**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_FlipChannel

*Syntax* [Dio\\_LevelType](#page-26-5) Dio\_FlipChannel (

*Parameters (in)* ChannelId ID of DIO channel

)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-34-5"></span>**[SWS\_Dio\_00139] Definition of API function Dio\_GetVersionInfo**

<span id="page-34-2"></span>Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

dIf DET is enabled for the DIO Driver module, the function [Dio\\_GetVersionInfo](#page-34-2) shall raise [DIO\\_E\\_PARAM\\_POINTER](#page-23-8), if the argument is NULL pointer and return with-

5

35 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

4

[STD\\_HIGH](#page-27-3).

[STD\\_LOW](#page-27-4). *Description* Service to flip (change from 1 to 0 or from 0 to 1) the level of a channel and return the level of

dIf the specified channel is configured as an output channel, the [Dio\\_FlipChan](#page-34-0)[nel](#page-34-0) function shall read level of the channel (requirements [\[SWS\\_Dio\\_00083\]](#page-22-6) and [\[SWS\\_Dio\\_00084\]](#page-22-7) are applicable) and invert it, then write the inverted level to the

dIf the specified channel is configured as an input channel, the [Dio\\_FlipChannel](#page-34-0)

dIf the specified channel is configured as an input channel, the [Dio\\_FlipChannel](#page-34-0)

Furthermore, the requirements [\[SWS\\_Dio\\_00005\]](#page-16-7), [\[SWS\\_Dio\\_00119\]](#page-20-7) and

36 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

function shall have no influence on the result of the next Read-Service.

[\[SWS\\_Dio\\_00026\]](#page-18-4) are applicable to the [Dio\\_FlipChannel](#page-34-0) function.c

channel. The return value shall be the inverted level of the specified channel.c

[STD\\_LOW](#page-27-4): The physical level of the corresponding Pin is

*Return value* [Dio\\_LevelType](#page-26-5) [STD\\_HIGH](#page-27-3): The physical level of the corresponding Pin is

the channel after flip.

*Available via* Dio.h

*Upstream requirements:* [SRS\\_Dio\\_12900](#page-15-7)

*Upstream requirements:* [SRS\\_Dio\\_12900](#page-15-7)

*Upstream requirements:* [SRS\\_Dio\\_12900](#page-15-7)

function shall have no influence on the physical output.

The return value shall be the level of the specified channel.c

<span id="page-35-0"></span>**[SWS\_Dio\_00191]**

<span id="page-35-1"></span>**[SWS\_Dio\_00192]**

<span id="page-35-2"></span>**[SWS\_Dio\_00193]**

c

<span id="page-36-0"></span>**8.3.9 Dio\_MaskedWritePort**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Dio.h

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

ured as input shall remain unchanged.c

*Upstream requirements:* [SRS\\_Dio\\_12003](#page-14-2)

<span id="page-36-1"></span>**8.4 Callback notifications**

<span id="page-36-2"></span>**[SWS\_Dio\_00202]**

<span id="page-36-3"></span>**[SWS\_Dio\_00203]**

<span id="page-36-4"></span>**[SWS\_Dio\_00204]**

MSB.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Dio\_MaskedWritePort

*Syntax* void Dio\_MaskedWritePort (

)

**[SWS\_Dio\_00300] Definition of API function Dio\_MaskedWritePort** d

PortId ID of DIO Port Level Value to be written

Mask Channels to be masked in the port

dThe [Dio\\_MaskedWritePort](#page-36-5) function shall set the specified value for the channels

dWhen the [Dio\\_MaskedWritePort](#page-36-5) function is called, DIO Channels that are config-

dWhen writing a port which is smaller than the [Dio\\_PortLevelType](#page-27-2) using the [Dio\\_-](#page-36-5) [MaskedWritePort](#page-36-5) function (see [\[SWS\\_Dio\\_00103\]](#page-24-5)), the function shall ignore the

37 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

This chapter lists all functions provided by the Dio module to lower layers.

<span id="page-36-5"></span>[Dio\\_PortType](#page-25-3) PortId, [Dio\\_PortLevelType](#page-27-2) Level, [Dio\\_PortLevelType](#page-27-2) Mask

*Description* Service to set the value of a given port with required mask.

in the specified port if the corresponding bit in Mask is '1'.c

The Dio module does not provide any callback notifications. Callbacks related to the functionality of the Dio module are implemented in another module (ICU Driver and /

This chapter lists all functions called directly by the Basic Software Module Scheduler.

This chapter defines all interfaces which are required to fulfill an optional functionality

**[SWS\_Dio\_00140] Definition of optional interfaces requested by module Dio** d

38 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

This chapter lists all functions the Dio module requires from other modules.

or complex drivers).

<span id="page-37-0"></span>**8.5 Scheduled functions**

<span id="page-37-1"></span>**8.6 Expected interfaces**

<span id="page-37-2"></span>**8.6.1 Mandatory Interfaces**

<span id="page-37-3"></span>**8.6.2 Optional Interfaces**

None

c

of the module.

The Dio module has no scheduled functions.

> «Peripheral» Dio Hardware

> > «Peripheral» Dio Hardware

<span id="page-38-0"></span>**9 Sequence diagrams**

<span id="page-38-1"></span>**9.1 Read a value from a digital I/O**

<span id="page-38-2"></span>**9.2 Write a value to a digital I/O**

Dio\_LevelType)

User «module»

Dio\_ReadChannel(Dio\_LevelType, Dio\_ChannelType)

Dio\_ReadChannel=STD\_HIGH or STD\_LOW()

User «module»

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType,

The diagrams below show the sequences when calling the [Dio\\_ReadChannel](#page-28-3) and [Dio\\_WriteChannel](#page-29-4) service, they show normal operation mode. Since all other services which are defined in Chapter [8.3](#page-27-1) have exactly the same synchronous behavior concerning, there are intentionally no further sequence diagrams in this document.

**Figure 9.1: Read Service Sequence Chart (normal operation mode)**

**Figure 9.2: Write Service Sequence Chart (normal operation mode)**

39 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

Dio

Dio

Level()

Level()

Request()

<span id="page-39-0"></span>**10 Configuration specification**

<span id="page-39-1"></span>**10.1 Containers and configuration parameters**

pings which are not supported by the implementation.c

<span id="page-39-2"></span>**10.1.1 Variants**

<span id="page-39-3"></span>**[SWS\_Dio\_00129]**

*Upstream requirements:* [SRS\\_BSW\\_00396](#page-14-13)

VARIANT-PRE-COMPILE, VARIANT-LINK-TIME.c

The following chapters summarize all configuration parameters.

This chapter defines configuration parameters and their clustering into containers.

**[SWS\_Dio\_00205]** dThe DIO module shall reject configurations with partition map-

dAt least one of the following variants has to be supported by implementation:

40 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DioPort: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

**[ECUC\_Dio\_00154] Definition of EcucModuleDef Dio** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Dio (Digital IO) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

**Module Name** Dio

**Post-Build Variant Support** false

DioConfig: EcucParamConfContainerDef

+container

+container

DioGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

Dio: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-40-0"></span>**10.1.2 Dio**

**Included Containers**

c

DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-40-1"></span>containers of the AUTOSAR DIO module.

DioChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

DioDevErrorDetect: EcucBooleanParamDef defaultValue = false DioVersionInfoApi: EcucBooleanParamDef defaultValue = false

DioFlipChannelApi: EcucBooleanParamDef

DioMaskedWritePortApi: EcucBooleanParamDef defaultValue = false

+parameter

+reference

+parameter

+parameter

+parameter

+subContainer

**Figure 10.1: DIO Module Configuration**

[DioConfig](#page-49-1) 1 This container contains the configuration parameters and sub

41 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[DioGeneral](#page-41-1) 1 General DIO module configuration parameters.

+subContainer

DioEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-41-0"></span>**10.1.3 DioGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-41-1"></span>**Container Name** DioGeneral **Parent Container** [Dio](#page-40-1)

**Parameter Name** DioDevErrorDetect **Parent Container** [DioGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DioFlipChannelApi **Parent Container** [DioGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Description** General DIO module configuration parameters.

**Parameter Name Multiplicity ECUC ID**

[DioDevErrorDetect](#page-41-2) 1 [\[ECUC\\_Dio\\_00142\]](#page-41-3) [DioFlipChannelApi](#page-41-4) 1 [\[ECUC\\_Dio\\_00153\]](#page-41-5) [DioMaskedWritePortApi](#page-42-0) 1 [\[ECUC\\_Dio\\_00155\]](#page-42-1) [DioVersionInfoApi](#page-42-2) 1 [\[ECUC\\_Dio\\_00143\]](#page-42-3) [DioEcucPartitionRef](#page-43-1) 0..\* [\[ECUC\\_Dio\\_00156\]](#page-43-2)

<span id="page-41-3"></span>**[ECUC\_Dio\_00142] Definition of EcucBooleanParamDef DioDevErrorDetect** d

<span id="page-41-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-41-5"></span>**[ECUC\_Dio\_00153] Definition of EcucBooleanParamDef DioFlipChannelApi** d

<span id="page-41-4"></span>5

42 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**Description** Adds / removes the service Dio\_FlipChannel() from the code.

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**[ECUC\_Dio\_00141] Definition of EcucParamConfContainerDef DioGeneral** d

4

<span id="page-42-1"></span>**[ECUC\_Dio\_00155] Definition of EcucBooleanParamDef DioMaskedWritePortApi**

<span id="page-42-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Adds / removes the service Dio\_MaskedWritePort() from the code.

**Link time** –

<span id="page-42-2"></span>**Post-build time** –

<span id="page-42-3"></span>**[ECUC\_Dio\_00143] Definition of EcucBooleanParamDef DioVersionInfoApi** d

**Link time** –

**Post-build time** –

43 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**Description** Adds / removes the service Dio\_ GetVersionInfo() from the code.

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [DioGeneral](#page-41-1)

**Scope / Dependency** scope: local

**Parameter Name** DioVersionInfoApi **Parent Container** [DioGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Parameter Name** DioMaskedWritePortApi

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

d

c

c

<span id="page-43-2"></span>**[ECUC\_Dio\_00156] Definition of EcucReferenceDef DioEcucPartitionRef** d

**Description** Maps the DIO driver to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

DioConfig: EcucParamConfContainerDef

+subContainer

DioPort: EcucParamConfContainerDef

DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

DioChannelId: EcucIntegerParamDef

symbolicNameValue = true max = 4294967295

+destination

+reference

EcucPartition: EcucParamConfContainerDef

DioChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

DioPortEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 0

**Figure 10.2: DioPort Configuration Container**

44 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

+parameter

DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

DioPortMask: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

DioChannelGroupEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**[ECUC\_Dio\_00144] Definition of EcucParamConfContainerDef DioPort** d

+reference

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-43-1"></span>available in this partition.

**Parameter Name** DioEcucPartitionRef **Parent Container** [DioGeneral](#page-41-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

upperMultiplicity = \* lowerMultiplicity = 1

Dio: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

DioPortId: EcucIntegerParamDef

symbolicNameValue = true max = 4294967295

DioChannelGroupIdentification: EcucStringParamDef symbolicNameValue = true

+parameter

min = 0 max = 31

<span id="page-43-0"></span>**10.1.4 DioPort**

DioPortOffset: EcucIntegerParamDef

+subContainer +parameter

+parameter

min = 0

c

**Container Name** DioPort **Parent Container** [DioConfig](#page-49-1)

**Parameter Name** DioPortId **Parent Container** [DioPort](#page-44-2)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Description** Configuration of individual DIO ports, consisting of channels and possible channel

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DioPortId](#page-44-0) 1 [\[ECUC\\_Dio\\_00145\]](#page-44-1) [DioPortEcucPartitionRef](#page-45-1) 0..\* [\[ECUC\\_Dio\\_00157\]](#page-45-2)

[DioChannel](#page-45-3) 0..\* Configuration of an individual DIO channel.

<span id="page-44-1"></span>**[ECUC\_Dio\_00145] Definition of EcucIntegerParamDef DioPortId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

45 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

[DioChannelGroup](#page-47-1) 0..\* Definition and configuration of DIO channel groups. A channel

**Description** Numeric identifier of the DIO port. Not all MCU ports may be used for DIO, thus there

name (i.e. the SHORT-NAME of the DioPort container).

**Pre-compile time** X All Variants

<span id="page-44-0"></span>may be "gaps" in the list of all IDs. This value will be assigned to the DIO port symbolic

Description to specify the symbolic name of the port.

<span id="page-44-2"></span>groups. Note that this container definition does not explicitly define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration

> group represents several adjoining DIO channels represented by a logical group. Note that this container definition does not explicitly define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic name of the channel group.

<span id="page-45-2"></span>**[ECUC\_Dio\_00157] Definition of EcucReferenceDef DioPortEcucPartitionRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-45-1"></span>referenced are a subset of the ECUC partitions where the DIO driver is mapped to.

**Description** Maps the DIO ports to zero or multiple ECUC partitions. The ECUC partitions

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Dio\_00206]** dThe ECUC partitions referenced by [DioPortEcucPartition-](#page-45-1)[Ref](#page-45-1) shall be a subset of the ECUC partitions referenced by [DioEcucPartition-](#page-43-1)

**[SWS\_Dio\_00209]** dIf [DioEcucPartitionRef](#page-43-1) references one or more ECUC partitions, [DioPortEcucPartitionRef](#page-45-1) shall have a multiplicity of greater than zero and

**[ECUC\_Dio\_00146] Definition of EcucParamConfContainerDef DioChannel** d

reference one or several of these ECUC partitions as well.c

**Description** Configuration of an individual DIO channel.

**Parameter Name Multiplicity ECUC ID**

[DioChannelId](#page-46-0) 1 [\[ECUC\\_Dio\\_00147\]](#page-46-1) [DioChannelEcucPartitionRef](#page-46-2) 0..\* [\[ECUC\\_Dio\\_00158\]](#page-46-3)

46 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**Parameter Name** DioPortEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [DioPort](#page-44-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-45-0"></span>**10.1.5 DioChannel**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-45-3"></span>**Container Name** DioChannel **Parent Container** [DioPort](#page-44-2)

c

[Ref](#page-43-1).c

<span id="page-46-1"></span>**[ECUC\_Dio\_00147] Definition of EcucIntegerParamDef DioChannelId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-46-3"></span>**[ECUC\_Dio\_00158] Definition of EcucReferenceDef DioChannelEcucPartitionRef**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-46-2"></span>referenced are a subset of the ECUC partitions where the related DIO port is mapped

**Description** Maps a DIO channel to zero or multiple ECUC partitions. The ECUC partitions

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Dio\_00207]** dThe ECUC partitions referenced by [DioChannelEcucParti](#page-46-2)[tionRef](#page-46-2) shall be a subset of the ECUC partitions referenced by [DioPortEcucPar-](#page-45-1)

**[SWS\_Dio\_00210]** dIf [DioEcucPartitionRef](#page-43-1) references one or more ECUC partitions, [DioChannelEcucPartitionRef](#page-46-2) shall have a multiplicity of greater than zero

47 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

and reference one or several of these ECUC partitions as well.c

**Description** Channel Id of the DIO channel. This value will be assigned to the symbolic names.

<span id="page-46-0"></span>**Pre-compile time** X All Variants

**Parameter Name** DioChannelId **Parent Container** [DioChannel](#page-45-3)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Parent Container** [DioChannel](#page-45-3)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

[titionRef](#page-45-1).c

**Parameter Name** DioChannelEcucPartitionRef

**Type** Reference to EcucPartition

to.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

d

c

<span id="page-47-0"></span>**10.1.6 DioChannelGroup**

**Container Name** DioChannelGroup

**Parameter Name** DioChannelGroupIdentification

**Parent Container** [DioChannelGroup](#page-47-1)

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [DioPort](#page-44-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

d

c

c

**cation** d

**[ECUC\_Dio\_00148] Definition of EcucParamConfContainerDef DioChannelGroup**

**Description** Definition and configuration of DIO channel groups. A channel group represents

name of the channel group.

[DioChannelGroupIdentification](#page-47-2) 1 [\[ECUC\\_Dio\\_00149\]](#page-47-3) [DioPortMask](#page-48-0) 1 [\[ECUC\\_Dio\\_00150\]](#page-48-1) [DioPortOffset](#page-48-2) 1 [\[ECUC\\_Dio\\_00151\]](#page-48-3) [DioChannelGroupEcucPartitionRef](#page-48-4) 0..\* [\[ECUC\\_Dio\\_00159\]](#page-48-5)

<span id="page-47-3"></span>**[ECUC\_Dio\_00149] Definition of EcucStringParamDef DioChannelGroupIdentifi-**

**Description** The DIO channel group is identified in DIO API by a pointer to a data structure (of type

**Pre-compile time** X All Variants

**Type** EcucStringParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

48 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

**Parameter Name Multiplicity ECUC ID**

<span id="page-47-1"></span>several adjoining DIO channels represented by a logical group. Note that this container definition does not explicitly define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic

<span id="page-47-2"></span>Dio\_ChannelGroupType). That data structure contains the channel group information. This parameter contains the code fragment that has to be inserted in the API call of the calling module to get the address of the variable in memory which holds the channel group information. Example values are "&MyDioGroup1" or "&MyDioGroupArray[0]"

<span id="page-48-1"></span>**[ECUC\_Dio\_00150] Definition of EcucIntegerParamDef DioPortMask** d

width.

**Description** This shall be the mask which defines the positions of the channel group. The channels

**Post-build time** –

<span id="page-48-3"></span>**[ECUC\_Dio\_00151] Definition of EcucIntegerParamDef DioPortOffset** d

<span id="page-48-2"></span>be derived from DioPortMask.

from LSB

**Description** The position of the Channel Group on the port, counted from the LSB. This value can

**Post-build time** –

<span id="page-48-5"></span>**[ECUC\_Dio\_00159] Definition of EcucReferenceDef DioChannelGroupEcucParti-**

**Description** Maps a DIO channel group to zero or multiple ECUC partitions. The ECUC partitions

<span id="page-48-4"></span>5

49 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-48-0"></span>shall consist of adjoining bits in the same port. The data type depends on the port

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

calculationFormula = Position of the first bit of DioPortMask which is set to '1' counted

referenced are a subset of the ECUC partitions where the related DIO port is mapped

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** DioPortMask **Parent Container** [DioChannelGroup](#page-47-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DioPortOffset **Parent Container** [DioChannelGroup](#page-47-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DioChannelGroupEcucPartitionRef

to.

**Parent Container** [DioChannelGroup](#page-47-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Value Configuration Class**

c

c

**tionRef** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Dio\_00208]** dThe ECUC partitions referenced by [DioChannelGroupEcuc-](#page-48-4)[PartitionRef](#page-48-4) shall be a subset of the ECUC partitions referenced by [DioPortE-](#page-45-1)

**[SWS\_Dio\_00211]** dIf [DioPortEcucPartitionRef](#page-45-1) references one or more ECUC partitions, [DioChannelGroupEcucPartitionRef](#page-48-4) shall have a multiplicity of greater

than zero and reference one or several of these ECUC partitions as well.c

**[ECUC\_Dio\_00152] Definition of EcucParamConfContainerDef DioConfig** d

**Description** This container contains the configuration parameters and sub containers of the

[DioPort](#page-44-2) 1..\* Configuration of individual DIO ports, consisting of channels and

50 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

possible channel groups. Note that this container definition does not explicitly define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic name of the port.

<span id="page-49-1"></span>AUTOSAR DIO module.

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

[cucPartitionRef](#page-45-1).c

<span id="page-49-0"></span>**10.1.7 DioConfig**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Container Name** DioConfig **Parent Container** [Dio](#page-40-1)

c

<span id="page-50-0"></span>**10.2 Published Information**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

51 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

<span id="page-51-0"></span>**A Not applicable requirements**

SPAL\_12267

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00101, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_-

52 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver

00170, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00369, SRS\_BSW\_00375, SRS\_BSW\_00384, SRS\_BSW\_00399, SRS\_BSW\_- 00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_- 00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_- 00432, SRS\_BSW\_00433, SRS\_SPAL\_00157, SRS\_SPAL\_12057, SRS\_SPAL\_12063, SRS\_SPAL\_12067, SRS\_SPAL\_12068, SRS\_- SPAL\_12069, SRS\_SPAL\_12075, SRS\_SPAL\_12077, SRS\_SPAL\_- 12078, SRS\_SPAL\_12092, SRS\_SPAL\_12125, SRS\_SPAL\_12129, SRS\_SPAL\_12163, SRS\_SPAL\_12169, SRS\_SPAL\_12265, SRS\_-

**[SWS\_Dio\_NA\_00195]**

<span id="page-52-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-52-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-52-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-52-4"></span>**B.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-52-1"></span>**B.1 Traceable item history of this document according to AU-**

53 of 53 Document ID 20: AUTOSAR\_CP\_SWS\_DIODriver