**Document Title** Specification of FlexRay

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

**Document Identification No** 74

Transceiver Driver

**Document Change History**

5

1 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

• editorial cleanup.

definition table

• No content changes

• Header file cleanup

configuration parameters.

• Editorial update of main function

• Modeling of Development Errors, Runtime Errors, and Transient Faults

• Improve the structure of the 'error sections' of the SWS documents

• withAuto tag set to true for Index and ID

• Incorporation of validation results for

• Fix inconsistent renaming of general

• Bus-independent solution regarding channel states upon initialization

• Periodic Error Detection in Bus Driver

• Changed Document Status from Final to

• Incorporation of concept 639

FRTRCV\_E\_UNINIT

MCALMulticoreDistribution (Draft)

• Renaming of initialization error to

• Introduction of Default Error Tracer

the ISR that indicates a wakeup

• Clarification in configuration of SPI

• Correction of mainfunction period

• Added a (dummy) configuration

• Removed chapter(s) on change

errors according to the new

• Supports multiple branch ids per

• Supports new busy wait time service

documentation

transceiver

5

2 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

SWS\_BSWGeneral

• Redesigned extended production error chapter, updated to default error tracer

parameter to the initialization interface

• Debugging support marked as obsolete

• Reworked development and production

• Icu APIs are used to activate/de-activate

• Introduction of runtime errors

4

CONC\_639

types headers

introduced

added

published

sequence

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

• Adapted requirement identifier prefixes

• Simplified schedule to pre compile fixed

• Reduced run time configuration checks

• Removed chapter(s) on change

• Reworked according to the new

• Improved interrupt support by ICU

• Improved production error concept

• Timing based on OS timer references

• Support of error handling by Complex

FrTrcv\_EnableTransceiverWakeup and FrTrcv\_DisableTransceiverWakeup

• b) Active stars can now be accessed as a single FlexRay transceiver by the FlexRay state manager via the FlexRay

• c) Configuration support of of branches

• d) Active stars can now be accessed as a single FlexRay transceiver by the 5

• Fixed constraints of configuration

• Active star support added:

• a) Provided three new APIs: FrTrcv\_GetTransceiverError(), FrTrcv\_DisableTransceiverBranch(), FrTrcv\_EnableTransceiverBranch()

• Deleted some redundant software

specification items

• Editorial changes

documentation

Drivers

parameters

• Removed APIs

interface.

5

3 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

of active stars by

FrTrcvBranchIdContainer

SWS\_BSWGeneral

• Support of local wake up

cyclic

4

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

4 FlexRay state manager via the FlexRay

FrTrcv\_Cbk\_WakeupByTransceiver to FrTrcv\_CheckWakeupByTransceiver

• Chapter 9 regenerated from BSW UML

• Converted FrTrcv999 into SWS items

• Resolve improvement ambiguities

• Small layout adaptations made

• Added header file includes: MemMap\_<ModuleId>.h and

SchM\_<ModuleId>.h

• Renamed error codes

transceiver driver

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

• Tables generated in Chapter 8 and 10

• Document meta information extended

• Support of wake up interrupt sharing (callback only if wake up occurred)

• FrTrcv API is only called via FrIf FlexRay Interface, which is transparent to the

4

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration

Administration

Administration

Administration • Initial release

4 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

interface.

Model

• Renamed API

• Legal disclaimer revised

• Legal disclaimer revised

• Wakeup consolidation

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-19-0) 20

[7.1 AUTOSAR FlexRay Transceiver Operation Mode Model](#page-19-1) . . . . . . . . . 20 [7.2 FlexRay transceiver hardware operation modes](#page-21-0) . . . . . . . . . . . . . . 22 [7.2.1 Temporary "Go-To-Sleep" Mode](#page-21-1) . . . . . . . . . . . . . . . . . 22 [7.2.2 "Active Star" Mode](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 Enabling/Disabling wakeup notification](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [7.4 Error Classification](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4.1 Development Errors](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4.2 Runtime Errors](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.3 Transient Faults](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.4 Production Errors](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.5 Extended Production Errors](#page-23-3) . . . . . . . . . . . . . . . . . . . . 24 [7.4.5.1 FRTRCV\\_E\\_FR\\_ERRN\\_TRCV\\_<TrcvIdx>](#page-23-4) . . . . . . . 24 [7.4.5.2 FRTRCV\\_E\\_FR\\_BUSERROR\\_TRCV\\_<TrcvIdx>](#page-24-0) . . . 25

[7.5 Preconditions for driver initialization](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [7.6 Instance concept](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7 Wake Up Support](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.7.1 Power-on:](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.7.2 Active wakeup:](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.7.3 Passive wakeup:](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.8 Version checking](#page-28-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.9 Security Events](#page-28-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

6 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 File structure](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Naming convention for transceiver driver implementation](#page-14-1) . . . 15 [5.1.2 Code file structure](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.3 Header file structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16

[1.1 Goal of FlexRay transceiver driver](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . 9 [1.2 Explicitly uncovered FlexRay Transceiver Functionality](#page-8-1) . . . . . . . . . . 9 [1.3 Active Stars](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[8 API specification](#page-29-0) 30

[9 Sequence diagrams](#page-53-0) 54

[10 Configuration specification](#page-54-0) 55

7 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

[10.1 How to read this chapter](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2 Containers and configuration parameters](#page-54-2) . . . . . . . . . . . . . . . . . . 55 [10.2.1 General configuration requirements](#page-54-3) . . . . . . . . . . . . . . . 55 [10.2.2 FrTrcv](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.3 FrTrcvGeneral](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.4 FrTrcvChannel](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.2.5 FrTrcvChannelDemEventParameterRefs](#page-67-0) . . . . . . . . . . . . 68 [10.2.6 FrTrcvBranchIdContainer](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69 [10.2.7 FrTrcvAccess](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.8 FrTrcvDioAccess](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.2.9 FrTrcvDioChannelAccess](#page-69-1) . . . . . . . . . . . . . . . . . . . . . 70 [10.2.10 FrTrcvSpiSequence](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 [10.3 Published Information](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

[8.1 Imported types](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2 Type definitions](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.1 FrTrcv\\_ConfigType](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.2 FrTrcv\\_TrcvModeType](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.3 FrTrcv\\_TrcvWUReasonType](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [8.3 Function definitions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.1 FrTrcv\\_Init](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.2 FrTrcv\\_SetTransceiverMode](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [8.3.3 FrTrcv\\_GetTransceiverMode](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [8.3.4 FrTrcv\\_GetTransceiverWUReason](#page-38-0) . . . . . . . . . . . . . . . . 39 [8.3.5 FrTrcv\\_GetVersionInfo](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.6 FrTrcv\\_ClearTransceiverWakeup](#page-40-0) . . . . . . . . . . . . . . . . . 41 [8.3.7 FrTrcv\\_CheckWakeupByTransceiver](#page-41-0) . . . . . . . . . . . . . . . 42 [8.3.8 FrTrcv\\_GetTransceiverError](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [8.3.9 FrTrcv\\_DisableTransceiverBranch](#page-45-0) . . . . . . . . . . . . . . . . 46 [8.3.10 FrTrcv\\_EnableTransceiverBranch](#page-46-0) . . . . . . . . . . . . . . . . . 47 [8.4 Callback notifications](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.5 Scheduled functions](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.5.1 FrTrcv\\_MainFunction](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . 49 [8.6 Expected interfaces](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6.1 Mandatory interfaces](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6.2 Optional interfaces](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6.3 Configurable interfaces](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [8.7 Service Interfaces](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

<span id="page-7-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module FlexRay Transceiver Driver.

see a lot of different wakeup/sleep and power supply concepts.

This specification describes the functionality, API and the configuration for the AU-

The FlexRay Transceiver is a hardware device, which mainly transforms the logical 1/0 signals of the µC ports to the bus compliant electrical levels, currents and timings.

Within an automotive environment, there is currently only one single physical layer specification for FlexRay. In addition, the transceivers could be able to detect electrical malfunctions like a break in the cable harness, ground offsets (a certain ground shift is tolerated), or bus collisions. Depending on the interface, they flag the detected error summarized by a single port pin or very detailed via SPI. The FlexRay Transceiver Driver has the capability of wake up via bus and the usage is optional. Some transceivers also support power supply control. Future markets will probably

**Figure 1.1: Description of the basic structure of the FlexRay Stack**

One FlexRay Interface accesses several FlexRay Transceivers (FlexRay Transceiver Type X .. Z) using one or several FlexRay Transceiver Driver(s) (FrTrcv Driver Vendor

A zero based index (FrTrcv\_TrcvIdx) identifies the transceiver within the context of the transceiver driver. E.g., FlexRay transceiver A of FlexRay transceiver type Z is addressed by the index 0, FlexRay transceiver B by the index 1 in the example in the

8 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

A...C) from different vendors.

Figure above. A zero based index (FrTrcv\_BranchIdx) identifies the branch within the

This document specifies interfaces and sequence models, which apply to current and future FlexRay transceiver hardware devices. The FlexRay transceiver driver abstracts the usage of FlexRay transceiver hardware chips. It offers a hardware independent interface to the higher layers. The FlexRay Transceiver Driver abstracts from the ECU layout by using the APIs of the MCAL layer to access FlexRay Transceiver hardware.

The FlexRay Transceiver Driver software specification supports all transceivers confor-

The FlexRay Transceiver driver supports active star topologies. The host disables and enables branches of active stars. Configuration defines the timing of active stars

9 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

according to [\[1,](#page-11-3) FlexRay EPL] and provides topology information of branches.

<span id="page-8-1"></span>**1.2 Explicitly uncovered FlexRay Transceiver Functionality**

context of the transceiver.

mant to [\[1,](#page-11-3) FlexRay EPL].

<span id="page-8-2"></span>**1.3 Active Stars**

<span id="page-8-0"></span>**1.1 Goal of FlexRay transceiver driver**

rebroadcast(s) all transmissions received from a branch to all other branches on

All peripheral nodes may thus communicate with all others by transmitting to, and receiving from, the central node(s) if they are located on another branch. On detection of the failure of a branch the active star will isolate its peripheral

The failure of a branch will result in the isolation of its peripheral nodes by the

nodes from all other branches resulting in fault confinement

the same transmitter and receiver circuit on the physical layer.

active star from all other branches resulting in fault confinement.

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

API Application Programming Interface AUTOSAR Automotive Open System Architecture

**Abbreviation / Acronym: Description:** µC Microcontroller

BD Bus Driver

BSW Basic Software

CC Communication Controller

DEM/Dem Diagnostic Event Manager DET/Det Default Error Tracer

ECU Electronic Control Unit

EPL Electrical Physical Layer

GPIO General Purpose Input Output

ISR Interrupt Service Routine

MCAL Micro controller Abstraction Layer MCG Module Configuration Generator

Port Port, one of the SPAL SW modules

RAM Random Access Memory

MISRA Motor Industry Software Reliability Association

FrIf FlexRay Interface FrTrcv FlexRay Transceiver

I/O Input/Output

ID/Id Identifier

n/a Not applicable OS Operating System

ComM Communication Manager, See [\[3\]](#page-11-5) for details

EcuM ECU State Manager, see [\[4\]](#page-11-6) for details

ERRN ERRor output signal, Negated i.e. active LOW

DIO/Dio Digital input output, one of the SPAL SW modules

The glossary below includes acronyms and abbreviations relevant to the FlexRay Tran-

Active Star (Network) Star topology networks consist of one ore more active central nodes which

Branch Element of an active star network topology sharing (i.e. electrically connected to)

EB Externally buffered channel. Buffers containing data to transfer are outside the

FlexRay Node A logical entity connected to the FlexRay Network that is capable of sending and/or receiving frames.

IB Internally buffered channel. Buffers containing data to transfer are inside the SPI

5

10 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

SPI Handler/Driver.

Handler/Driver.

ceiver Driver module that are not included in the [\[2,](#page-11-4) AUTOSAR glossary].

the network.

same criteria: configuration parameters, number of data elements with same size and data pointers (source & destination) or location. See specification of SPI

considered to be atomic and therefore cannot be interrupted. A job has also an

depends on a static configuration. See specification of SPI driver for more details.

assigned priority. See specification of SPI driver for more details.

4

SBC System Basis Chip; A device, which integrates e.g. CAN and/or FlexRay and/or LIN transceiver, watchdog and power control.

SPI/Spi Channel A channel is a software exchange medium for data that are defined with the

SPI/Spi Sequence A sequence is a number of consecutive jobs to be transmitted. A sequence

SPI/Spi Job A job is composed of one or several channels with the same chip select. A job is

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

11 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

driver for more details.

RxD Receive Data RxEN Receive Enable

SchM Schedule Manager

SW Software

SW-C Software-Component SWS Software Specification XML eXtended Markup Language

SPI/Spi Serial Peripheral Interface.

SPAL Standard Peripheral Abstraction Layer

SRS Software Requirement Specification

<span id="page-11-0"></span>**3 Related documentation**

<http://www.flexray.com/>

<span id="page-11-8"></span>[6] Requirements on FlexRay

<span id="page-11-2"></span>**3.2 Related specification**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-6"></span>[4] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_FlexRay

<span id="page-11-5"></span>[3] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-11-7"></span>[5] General Specification of Basic Software Modules

General], which is also valid for FlexRay Transceiver Driver.

quired specification for FlexRay Transceiver Driver.

<span id="page-11-4"></span>[2] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-3"></span>[1] FlexRay Communications System Protocol Specification V2.1

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-11-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

<span id="page-12-0"></span>**4 Constraints and assumptions**

[7.1](#page-19-1) AUTOSAR FlexRay Transceiver Operation Modes.

ing DIO drivers synchronously.c*[\(SRS\\_Fr\\_05138\)](#page-18-0)*

chronous/Asynchronous) SPI Handler/Driverc*()*

<span id="page-12-2"></span>**4.2 Applicability to car domains**

specific timing requirements internally.c*[\(SRS\\_Fr\\_05152\)](#page-18-1)*

The FlexRay Transceiver must provide functionality and an interface, mapped to the operation mode model assumed for the AUTOSAR FlexRay Transceiver Driver. See

<span id="page-12-3"></span>**[SWS\_FrTrcv\_00231]** dThe FlexRay Transceiver Driver shall use the APIs of underly-

**[SWS\_FrTrcv\_00433]** dThe FlexRay Transceiver Driver should use the APIs of underlying SPI drivers synchronously if possible and asynchronously where required.c*()*

**[SWS\_FrTrcv\_00441]** dThe FlexRay transceiver requires a LEVEL 2, Enhanced (Syn-

<span id="page-12-4"></span>**[SWS\_FrTrcv\_00238]** dThe FlexRay Transceiver Driver shall handle the transceiver-

The communication between the µC and the transceiver is performed via ports or SPI or both. If ports are used, applying values in a predefined sequence and with a given timing to the ports are used to communicate and change the hardware operation modes. These sequences and timings must be handled within the FlexRay Transceiver

This driver shall be applicable in all car domains using FlexRay for communication.

13 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

<span id="page-12-1"></span>**4.1 Limitations**

Driver.

transceivers via the FlexRay Transceiver Driver

Transceiver Driver if supported by hardware.

<span id="page-13-0"></span>**5 Dependencies to other modules**

Module Dependencies

FrIf The FlexRay Interface controls the state of the FlexRay

Det The FlexRay Transceiver Driver informs the Default Error

Dio Dio module is used to access FlexRay transceiver hardware

Spi Spi module is used to access FlexRay transceiver hardware

Please be aware although this documentation of the FlexRay transceiver consumes more of 50 pages of paper, in the end it will still resolve to setting a few bits in RAM and transferring them via SPI or setting a few port pins. This can be VERY small code

If an upper layer wants to call any FlexRay transceiver specific FlexRay API, knowledge which FlexRay transceiver driver it has to call for a specific communication FlexRay transceiver is not required. Only a mapping (=knowledge) generated by configuration

**FrIf** (has cluster knowledge): Cluster C uses CC Y which is connected to Transceiver

(e.g. inline functions) in case post build time configuration is not required.

"Set all transceivers of cluster C (within a single ECU) to state NORMAL"

(Trcv) Xa (FlexRay transceiver A) and Xb (FlexRay transceiver B)

**FrTrcv** (has transceiver driver knowledge, assuming different drivers):

**FlexRay Transceiver Driver** FrTrcv D1 (has Transceiver HW knowledge):

14 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

"Set transceivers Xa and Xb to state NORMAL"

transceiver Xa is the 1st device within driver D1

transceiver Xb is the 3rd device within driver D2

"set Xa to normal via D1(1st device)"

"set Xb to normal via D2(3rd device)"

is required!

**Upper layer:**

Here is an example:

Dem Dem gets production error information from FlexRay

EcuM EcuM gets wake up event information from FlexRay

RTE The FlexRay Transceiver Driver main function may be

Tracer on errors

Transceiver Driver.

connected via ports.

connected via SPI.

scheduled by the by the RTE.

NORMAL for 1st device is achieved by setting Dio signal S1 to HIGH and DIO Signal

**DIO** (has port/pin knowledge) configuration maps C7 to PORTs.PINn and C8 to

<span id="page-14-3"></span>**[SWS\_FrTrcv\_00059]** dA FlexRay Transceiver Driver implementation may support dif-

<span id="page-14-2"></span>**[SWS\_FrTrcv\_00021]** dThe [\[SRS\\_BSW\\_00347\]](#page-16-1) is applied for the naming in a way that

The following naming convention shall be used as mentioned in [\[SRS\\_BSW\\_00347\]](#page-16-1):

Driver modules shall be named according to the following rules (only for implementa-

After that the vendor Id defined in the AUTOSAR vendor list has to be given <Vendor

This naming extension applies to the following externally visible elements of the mod-

15 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

set S1 to HIGH via PORTs.PINn ((Dio\_WriteChannel(S1, Std\_High);)

set S2 to HIGH via PORTt.PINm ((Dio\_WriteChannel(S2, Std\_High);)

<span id="page-14-1"></span>**5.1.1 Naming convention for transceiver driver implementation**

no FlexRay transceiver hardware specific naming extensions are used.

ferent FlexRay Transceiver hardware.c*[\(SRS\\_BSW\\_00347\)](#page-16-1)*

First the module name has to be listed: <Module Abbreviation>

At last a vendor specific name follows <Vendor specific name>

S2 to HIGH

PORTt.PINm

Id>

ule:

• File names

• API names

<span id="page-14-0"></span>**5.1 File structure**

"DIO set S1 and S2 to HIGH"

Signal S1 is mapped to DIO channel C7

Signal S2 is mapped to DIO channel C8

tion, not for the software specification):

All parts shall be separated by underscores "\_"

Published parametersc*[\(SRS\\_BSW\\_00300\)](#page-16-2)*

**ECU Abstraction Layer** (has ECU layout information):

<span id="page-15-0"></span>**5.1.2 Code file structure**

The FrTrcv module consists of the following code files:

<span id="page-15-5"></span>**[SWS\_FrTrcv\_00057] Pre-compile-time configuration** d

Module specific configuration header file naming convention:

Enable the use of different object files.c*[\(SRS\\_BSW\\_00419\)](#page-17-0)*

plicitly needed by other modules.c*[\(SRS\\_BSW\\_00302\)](#page-16-6)*

tain interrupt routines.c*[\(SRS\\_BSW\\_00314\)](#page-16-3)*

uration data to configuration files.

• <Module name>\_Cfg.c

post–build time configuration).

<span id="page-15-1"></span>**5.1.3 Header file structure**

requirements.c*[\(SRS\\_BSW\\_00301\)](#page-16-5)*

**eters** d

<span id="page-15-4"></span>**[SWS\_FrTrcv\_00033]** dFrTrcv.c is the implementation general C file. It does not con-

All modules of the AUTOSAR Basic Software, operating on Pre–compile–time configuration data (not to be modified after compile time), shall group and export the config-

Static configuration is decoupled from implementation. Separation of configuration dependent data at compile time furthermore enhances flexibility, readability and reduces

<span id="page-15-6"></span>**[SWS\_FrTrcv\_00117] Separate C-Files for pre-compile time configuration param-**

Configuration parameters being stored in memory shall be placed into separate c– files (effected parameters are those from link–time configuration as well as those from

<span id="page-15-2"></span>**[SWS\_FrTrcv\_00022]** dAll AUTOSAR Basic Software Modules shall only import the necessary information (i.e. header files) that is required to fulfill the modules functional

<span id="page-15-3"></span>**[SWS\_FrTrcv\_00023]** dLimit exported information: All AUTOSAR Basic Software Modules shall export only that kind of information in their correspondent header–files ex-

16 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

version management as no source code is affected.c*[\(SRS\\_BSW\\_00345\)](#page-16-4)*

[\[SWS\\_FrTrcv\\_00001\]](#page-39-1)

[\[SWS\\_FrTrcv\\_00008\]](#page-32-2)

[\[SWS\\_FrTrcv\\_00010\]](#page-54-4)

[\[SWS\\_FrTrcv\\_00016\]](#page-54-5)

[\[SWS\\_FrTrcv\\_00018\]](#page-54-6)

[\[SWS\\_FrTrcv\\_00019\]](#page-51-1)

[\[SWS\\_FrTrcv\\_00020\]](#page-48-1)

[\[SWS\\_FrTrcv\\_00021\]](#page-14-2)

[\[SWS\\_FrTrcv\\_00022\]](#page-15-2)

[\[SWS\\_FrTrcv\\_00023\]](#page-15-3)

[\[SWS\\_FrTrcv\\_00033\]](#page-15-4)

[\[SWS\\_FrTrcv\\_00045\]](#page-29-3)

[\[SWS\\_FrTrcv\\_00047\]](#page-54-7)

[\[SWS\\_FrTrcv\\_00057\]](#page-15-5)

[\[SWS\\_FrTrcv\\_00059\]](#page-14-3)

[\[SWS\\_FrTrcv\\_00061\]](#page-51-2)

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-11"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-16-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-15"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-16-18"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-16-16"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-16-14"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-16-12"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-16-2"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software

<span id="page-16-5"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-16-6"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

<span id="page-16-3"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-16-8"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-16-17"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-16-4"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-16-1"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-16-13"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

information

meta data

configuration

plausibility checks

pre-compile-time

used in the system

unambiguous name

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

version and identification information

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

shall provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at

inside the Basic Software Modules shall be compatible with the strategy

Modules shall be identified by an

Modules shall only import the necessary information

needed by other modules

from the service routine

Modules shall only export information

separate the interrupt frame definition

<span id="page-16-7"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_FrTrcv\\_00041\]](#page-25-0)

strictly separate error and status

provide an XML file that contains the

<span id="page-16-9"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_FrTrcv\\_00048\]](#page-30-2)

instances of BSW drivers shall be in

Modules shall allow the enabling/ disabling of detection and reporting of

5

17 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

pre-compile configuration

development errors.

[\[SWS\\_FrTrcv\\_00064\]](#page-35-0)

[\[SWS\\_FrTrcv\\_00065\]](#page-34-1)

[\[SWS\\_FrTrcv\\_00069\]](#page-29-4)

[\[SWS\\_FrTrcv\\_00072\]](#page-48-2)

[\[SWS\\_FrTrcv\\_00074\]](#page-31-1)

[\[SWS\\_FrTrcv\\_00076\]](#page-29-5)

[\[SWS\\_FrTrcv\\_00089\]](#page-32-3)

[\[SWS\\_FrTrcv\\_00093\]](#page-32-5)

[\[SWS\\_FrTrcv\\_00094\]](#page-32-6)

[\[SWS\\_FrTrcv\\_00487\]](#page-30-3)

[\[SWS\\_FrTrcv\\_00117\]](#page-15-6)

[\[SWS\\_FrTrcv\\_00122\]](#page-48-3)

[\[SWS\\_FrTrcv\\_00123\]](#page-49-3)

[\[SWS\\_FrTrcv\\_00126\]](#page-48-4)

[\[SWS\\_FrTrcv\\_00225\]](#page-54-9)

[\[SWS\\_FrTrcv\\_00226\]](#page-27-2)

4

**Requirement Description Satisfied by**

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-17-18"></span><span id="page-17-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_FrTrcv\\_00084\]](#page-24-1) **[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_FrTrcv\\_00088\]](#page-54-8)

<span id="page-17-8"></span>**[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_FrTrcv\\_00092\]](#page-32-4)

specifications shall specify the scope of the configuration parameters

<span id="page-17-12"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-17-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-17-3"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-17-13"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-17-6"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-17-4"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-17-7"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique

<span id="page-17-9"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-17-10"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-17-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-17-14"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-17-17"></span>**[SRS\_Fr\_05131]** The transceiver driver package shall

<span id="page-17-2"></span>**[SRS\_Fr\_05132]** The FlexRay Transceiver Driver shall

<span id="page-17-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-17-15"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-17-16"></span>**[SRS\_BSW\_00425]** The BSW module description

a module specific types

specifications shall list all configuration parameter dependencies

configuration structure as single

parameter is implemented as const it should be placed into a separate

functions shall not be allowed to enter

template shall provide means to model the defined trigger conditions

processing function(s) has to be executed in a specific order or

include a description file with the basic information needed to configure the driver for a given bus and the supported notifications.

support the configuration for more than one transceiver type as well as

5

18 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

for more than one Cluster

of schedulable objects

within the module

[\[SWS\\_FrTrcv\\_00228\]](#page-33-0)

[\[SWS\\_FrTrcv\\_00229\]](#page-43-1)

[\[SWS\\_FrTrcv\\_00230\]](#page-33-1)

[\[SWS\\_FrTrcv\\_00231\]](#page-12-3)

[\[SWS\\_FrTrcv\\_00232\]](#page-38-1)

[\[SWS\\_FrTrcv\\_00233\]](#page-41-1)

[\[SWS\\_FrTrcv\\_00234\]](#page-43-2)

[\[SWS\\_FrTrcv\\_00306\]](#page-40-1)

[\[SWS\\_FrTrcv\\_00238\]](#page-12-4)

[\[SWS\\_FrTrcv\\_00247\]](#page-40-2)

[\[SWS\\_FrTrcv\\_00252\]](#page-35-1)

[\[SWS\\_FrTrcv\\_00253\]](#page-37-2)

[\[SWS\\_FrTrcv\\_00391\]](#page-26-0)

[\[SWS\\_FrTrcv\\_00436\]](#page-49-4)

[\[SWS\\_FrTrcv\\_00412\]](#page-44-0)

[\[SWS\\_FrTrcv\\_00415\]](#page-36-0)

[\[SWS\\_FrTrcv\\_00414\]](#page-34-2)

[\[SWS\\_FrTrcv\\_00237\]](#page-25-1) [\[SWS\\_FrTrcv\\_00281\]](#page-37-1)

4

**Requirement Description Satisfied by**

of the AUTOSAR stack.

support the compile time

"wake-up by bus" events.

shall be synchronous.

Reason shall be provided

support the configuration sequence

configuration of one notification to a higher layer for change notification for

provide an API to initialize the driver

support a notification to inform higher layers about the wake-up by bus.

support situations where a wake-up by bus occurs at the same moment the transition to standby/sleep is executed by the driver.

check the control communication to the transceiver and the reaction of the

handle the transceiver-specific timing

transceiver for correctness.

Transceiver shall be cleared if

Transceiver Operation Mode

be indicated (modify according to Monitoring Concept and Concept

initialization function shall check error status in BD to ensure the hardware

provide a method that reinitializes

**Table 6.1: RequirementsTracing**

19 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

Mode shall be provided

requirements internally.

<span id="page-18-4"></span>**[SRS\_Fr\_05134]** The FlexRay Transceiver Driver shall

<span id="page-18-13"></span>**[SRS\_Fr\_05136]** The FlexRay Transceiver Driver shall

<span id="page-18-5"></span>**[SRS\_Fr\_05137]** The FlexRay Transceiver Driver shall

internally.

<span id="page-18-0"></span>**[SRS\_Fr\_05138]** The FlexRay Transceiver Driver API

<span id="page-18-10"></span>**[SRS\_Fr\_05144]** The FlexRay Transceiver Wake-up

<span id="page-18-12"></span>**[SRS\_Fr\_05147]** The FlexRay Transceiver Driver shall

<span id="page-18-14"></span>**[SRS\_Fr\_05148]** The FlexRay Transceiver Driver shall

<span id="page-18-2"></span>**[SRS\_Fr\_05151]** The FlexRay Transceiver Driver shall

<span id="page-18-1"></span>**[SRS\_Fr\_05152]** The FlexRay Transceiver Driver shall

necessary

<span id="page-18-7"></span>**[SRS\_Fr\_05166]** It shall be possible to set the FlexRay

<span id="page-18-9"></span>**[SRS\_Fr\_05167]** The FlexRay Transceiver Operation

<span id="page-18-3"></span>**[SRS\_Fr\_05168]** FlexRay Transceiver Error State shall

Reliability)

shall be available

detected and notified

is working properly

BD's functionality

<span id="page-18-16"></span>**[SRS\_Fr\_05203]** The Error Information in Bus Driver

<span id="page-18-15"></span>**[SRS\_Fr\_05212]** The Errors in Bus Driver shall be

<span id="page-18-8"></span>**[SRS\_Fr\_05213]** The FlexRay Transceiver Driver's

<span id="page-18-6"></span>**[SRS\_Fr\_05214]** FlexRay Transceiver Driver shall

<span id="page-18-11"></span>**[SRS\_Fr\_05161]** Pending Wake-up Events of a

<span id="page-19-0"></span>**7 Functional specification**

**[SWS\_FrTrcv\_00485]** dThe FlexRay Tranceiver Driver shall use the Time service

The FlexRay Transceiver operation modes are described in the state diagram below.

The main idea behind this diagram is to support many currently available FlexRay Transceivers in a common model view. Depending on the transceiver device, the model may have one or two states more than necessary for a given device but this will clearly

**[SWS\_FrTrcv\_00227]** dThe FlexRay Transceiver Driver shall set each FlexRay Transceiver to SLEEP or STANDBY mode during the driver initialization, depending

20 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

Tm\_BusyWait1us16bit to realize the wait time for transceiver state changes.c*()*

<span id="page-19-1"></span>**7.1 AUTOSAR FlexRay Transceiver Operation Mode Model**

decouple the ComM and EcuM from the used hardware.

on the configuration of FrTrcvInitState.c*()*

POWER\_ON

Power On

NOT\_ACTIVE

ACTIVE

FrTrcv\_Init()

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE\_RECEIVEONLY)

-

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE \_NORMAL)

> FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE \_SLEEP)

-

 -

 -

 

 

Power Off

RECEIVEONLY NORMAL

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE\_NORMAL)

STANDBY SLEEP

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE\_SLEEP) FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE\_STANDBY)

**Figure 7.1: FlexRay Transceiver operation modes**

NOT\_ACTIVE State of FlexRay transceiver hardware depends on ECU hardware and on SPAL driver

NORMAL Full bus communication is possible depending on ComM state. If FlexRay transceiver

SLEEP No communication is possible. ECU may be unpowered depending on responsibility to

21 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

Driver detects no further wake up information. STANDBY No communication is possible. ECU is still powered if FlexRay transceiver hardware

state selected by configuration.

supported by hardware.

by hardware. RECEIVEONLY Similar to NORMAL, but only reception is possible.

ACTIVE The function FrTrcv\_Init() was called. This moves FlexRay Transceiver Driver to the active

configuration. FlexRay Transceiver Driver is not initialized and therefore not active.

hardware controls ECU power supply, ECU is fully powered. The FlexRay Transceiver

controls ECU power supply. A wake up by bus or by a local wake up event is possible if

handle power supply. A wake up by bus or by a local wake up event is possible if supported

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE \_STANDBY)

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE \_RECEIVEONLY)

FrTrcv\_SetTransceiverMode

State Description

POWER\_ON ECU is fully powered.

(FRTRCV\_TRCVMODE\_STANDBY)

FrTrcv\_SetTransceiverMode

(FRTRCV\_TRCVMODE\_RECEIVEONLY)

AUTOSAR CP R23-11

FrTrcv\_SetTransceiverMode

FrTrcv\_SetTransceiverMode

(FRTRCV\_TRCVMODE\_NORMAL)

(FRTRCV\_TRCVMODE\_SLEEP)

**[SWS\_FrTrcv\_00291]** dOn initialization, the FrTrcv module shall switch all covered FlexRay transceivers into the state ACTIVE. This is observable, see

Only the states NORMAL and STANDBY are mandatory for FlexRay transceivers; all

If a state is optional according to [\[1,](#page-11-3) FlexRay EPL] and NOT supported by the transceiver and ECU hardware (e.g. SLEEP or RECEIVEONLY), the transceiver driver substitutes an equivalent state (i.e. STANDBY instead of SLEEP; and NORMAL instead of RECEIVEONLY) and returns the state actually supported by the transceiver

The FlexRay transceiver hardware may support more mode transitions than shown in the state diagram above. The dependencies and the recommended implementation

The mode often referred to as "Go-to-sleep" is a temporary mode when switching from NORMAL to (optional) SLEEP. The FlexRay transceiver driver encapsulates such a temporary mode within one of the FlexRay transceiver driver software states. In addition, the FlexRay transceiver driver switches first from NORMAL to STANDBY and then

The transition from NORMAL to STANDBY is not affected and will be performed di-

**[SWS\_FrTrcv\_00352]** dThe FlexRay transceiver driver encapsulates transient or temporary modes within one of the static optional or mandatory FlexRay transceiver driver

**[SWS\_FrTrcv\_00451]** dIf a transceiver supports active star mode, do NOT assume it

22 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

with an additional (optional) API call from STANDBY to (optional) SLEEP.

In state ACTIVE each FlexRay transceiver may be in a different sub state.

hardware by the FrTrcv\_GetTransceiverMode() function.c*()*

<span id="page-21-0"></span>**7.2 FlexRay transceiver hardware operation modes**

[\[SWS\\_FrTrcv\\_00277\]](#page-36-1).

other states are optional.

are explained in this chapter.

rectly.

software states.c*()*

is in node mode.c*()*

<span id="page-21-2"></span>**7.2.2 "Active Star" Mode**

<span id="page-21-1"></span>**7.2.1 Temporary "Go-To-Sleep" Mode**

<span id="page-22-0"></span>**7.3 Enabling/Disabling wakeup notification**

driver, to enable and disable the wakeup event notification:

tions to the Standby mode (FRTRCV\_STANDBY).c*()*

tions to the Normal mode (FRTRCV\_NORMAL).c*()*

• Icu\_EnableNotification

• Icu\_DisableNotification

<span id="page-22-1"></span>**7.4 Error Classification**

which may occur in BSW modules.

the respective subsections below.

API service called with wrong parameter (FlexRay

API service called with wrong parameter (FlexRay

API service called passing a NULL pointer as a

<span id="page-22-2"></span>**7.4.1 Development Errors**

transceiver index out of range)

parameter

c*()*

transceiver branch index out of range)

parameter FrTrcvIcuChannelRef.c*()*

**[SWS\_FrTrcv\_00490]** dFrTrcv driver shall use the following APIs provided by ICU

FrTrcv driver shall enable/disable ICU channels only if reference is configured for the

**[SWS\_FrTrcv\_00491]** dIt shall enable the ICU channels when the transceiver transi-

**[SWS\_FrTrcv\_00492]** dIt shall disable the ICU channels when the transceiver transi-

Section "Error Handling" of the document [\[5,](#page-11-7) SWS BSW General] "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_FrTrcv\_00085] Definiton of development errors in module FrTrcv** d

API Service used without initialization FRTRCV\_E\_UNINIT 0x10

Invalid configuration set selection FRTRCV\_E\_INIT\_FAILED 0x17

23 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

*Type of error Related error code Error value*

FRTRCV\_E\_FR\_INVALID\_TRCVIDX 0x01

FRTRCV\_E\_FR\_INVALID\_BRANCHIDX 0x02

FRTRCV\_E\_PARAM\_POINTER 0x15

FrTrcv driver shall ensure the following to avoid the loss of wakeup events:

FRTRCV\_E\_FR\_TRCV\_NOT\_STANDBY 0x11

FRTRCV\_E\_FR\_TRCV\_NOT\_NORMAL 0x12

FRTRCV\_E\_FR\_TRCV\_NOT\_SLEEP 0x13

FRTRCV\_E\_FR\_TRCV\_NOT\_RECEIVEONLY 0x14

<span id="page-23-0"></span>**7.4.2 Runtime Errors**

mode

mode

mode

mode

c*()*

API service called in wrong transceiver operation

API service called in wrong transceiver operation

API service called in wrong transceiver operation

API service called in wrong transceiver operation

<span id="page-23-1"></span>**7.4.3 Transient Faults**

There are no transient faults.

<span id="page-23-2"></span>**7.4.4 Production Errors**

**[SWS\_FrTrcv\_00489]** d

There are no production errors.

<span id="page-23-3"></span>**7.4.5 Extended Production Errors**

<span id="page-23-4"></span>**7.4.5.1 FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>**

*Error Name:* FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>

*Detection Criteria:* Fail ERRN pin is active low

transceiver index.

*Short Description:* Error Status of Class A (GPIO) transceiver where TrcvIdx is the

Pass ERRN pin is inactive high 5

24 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

controlled) transceiver where TrcvIdx is the transceiver index.

*Long Description:* Error Status of Class A general purpose input ouput port

**[SWS\_FrTrcv\_91001] Definiton of runtime errors in module FrTrcv** d

*Type of error Related error code Error value*

No/incorrect communication to transceiver FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV 0x16

Fail: Unexpected HALT of the FlexRay communication controller.

Pass: NORMAL\_ACTIVE of the FlexRay communication controller (e.g. FRIF\_ONLINE). In case of bus short circuit, non-cold start FlexRay nodes will not transmit, so in this case the pass information from the transceiver driver alone is not

short as one microsecond. Fault detection depends on

hardware design and on frame transmission, refer to [REF] for

On achieving NORMAL\_ACTIVE of the FlexRay communication

Fail Bus error, i.e. if any of bit 1...9 is set for

Pass No Bus error, i.e. all of bit 1...9 are

Pass: NORMAL\_ACTIVE of the FlexRay communication controller (e.g. FRIF\_ONLINE). In case of bus short circuit, non-cold start FlexRay nodes will not transmit, so in this case the pass information from the transceiver driver alone is

detection depends on hardware design and on frame transmission, refer to [REF]

On achieving NORMAL\_ACTIVE of the FlexRay communication controller

not sufficient to ensure there is no short circuit.

*Time Required:* Consider the pipeline delay and schedule of the serial peripheral interface. Fault

<span id="page-24-1"></span>**[SWS\_FrTrcv\_00084]** dProduction code errors and development errors of FlexRay Transceiver Driver are provided in the tables above. This list must be mapped into the code (i.e. the respective function calls to the error notifications must be in the

25 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

transceivers according to class B of [\[1,](#page-11-3)

cleared for transceivers according to class B of [\[1,](#page-11-3) FlexRay EPL], see also

FlexRay EPL], see also SWS\_FrTrcv\_00458

SWS\_FrTrcv\_00458

4

sufficient to ensure there is no short circuit.

*Time Required:* The duration of the low signal level on the ERRN pin can be a

*Monitor Frequency:* On unexpected HALT of the FlexRay communication controller

*Short Description:* Error Status of Class B serial peripheral interface controlled transceiver where TrcvIdx is the transceiver index. *Long Description:* Error Status of Class B serial peripheral interface controlled transceiver where TrcvIdx is the transceiver index.

*Secondary Parameters:* Fail: Unexpected HALT of the FlexRay communication controller.

for details.

*Monitor Frequency:* On unexpected HALT of the FlexRay communication controller

details.

controller

<span id="page-24-0"></span>**7.4.5.2 FRTRCV\_E\_FR\_BUSERROR\_TRCV\_<TrcvIdx>**

*Error Name:* FRTRCV\_E\_FR\_BUSERROR\_TRCV\_<TrcvIdx>

*Secondary Parameters:*

c*()*

c*()*

code).c*[\(SRS\\_BSW\\_00385\)](#page-17-1)*

**[SWS\_FrTrcv\_00488]** d

*Detection Criteria:*

Note: The DEM module is configured to include these symbols, and the MCG of the DEM provides an header file with the symbols, which are then available to the FrTrcv

All AUTOSAR Basic Software Modules shall apply the following naming rules for all

If <ERRORNAME> consists of several words, they shall be separated by underscores

<span id="page-25-1"></span>**[SWS\_FrTrcv\_00237]** dThe FlexRay Transceiver Driver shall check the control communication to the transceiver and the reaction of the transceiver for correctness if sup-

**[SWS\_FrTrcv\_00354]** dIn case of faults of the transceiver hardware, the FlexRay Transceiver Driver shall raise a runtime error FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV.c

Example: Depending on the supported transceiver device, the driver could check the correctness of the executed control communication and the operation mode of the transceiver in order to detect defective or faulty transceiver hardware and/or corrupted

This check only applies to errors within the transceiver or the transceiver control communication (ports or SPI), i.e. errors caused by malfunction of the µC, SW or a defect

**[SWS\_FrTrcv\_00295]** dThe FrTrcv module shall check for bus errors and report them to DEM executing

**[SWS\_FrTrcv\_00472]** dIf a no bus error is detected, the module shall execute Dem\_SetEventStatus(FRTRCV\_E\_FR\_BUSERROR\_TRCV\_<TrcvIdx>,

26 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

Dem\_SetEventStatus(FRTRCV\_E\_FR\_BUSERROR\_TRCV\_<TrcvIdx>,

In the above descriptions, <TrcvIdx> represents the transceiver index.

Note on Host Software / ECU control (derived from [\[6,](#page-11-8) SRS FlexRay])

module by inclusion of Dem.h.

error values:

**Error detection**

SPI communication.

transceiver device.

*()*

<span id="page-25-0"></span>**[SWS\_FrTrcv\_00041]** dError values naming convention

Error values shall have only CAPITAL LETTERS

ported by hardware.c*[\(SRS\\_Fr\\_05151\)](#page-18-2)*

DEM\_EVENT\_STATUS\_PREFAILED).c*()*

DEM\_EVENT\_STATUS\_PREPASSED).c*()*

Naming convention: FRTRCV\_E\_<ERRORNAME>

The error shows to which module it belongs.c*[\(SRS\\_BSW\\_00327\)](#page-16-7)*

The application controller (host) has to ensure that the BD enters NORMAL (or RE-CEIVEONLY) mode, before the CC enters one of its states where the CC starts to listen to the channel (e.g. POC:startup, POC:normal active, POC:normal passive).

In case the BD cannot enter NORMAL (or RECEIVEONLY) due to low voltage conditions, this low voltage will be signaled as error to the host. In this case the host shall force the CC to step back to a non listening state (e.g. POC:default config, POC:config,

The reason for this is that as long as the BD is not in NORMAL (or RECEIVEONLY) mode, no information about the status of the channel is available via the signals RxD

When shutting down the ECU, the host shall command the BD into a low power mode before commanding the CC into a state, where the CC does not evaluate the RxD signal. This is to ensure that the CC does not miss any communication element on the channel. Mind that the BD does not necessarily react on traffic when in a low power mode. For more information see [PS08], especially those sections that deal

<span id="page-26-0"></span>**[SWS\_FrTrcv\_00391]** dIf the configuration parameter FrTrcvErrorCheckDuringCommunication is set to true, the function FrTrcv\_MainFunction shall report periodically the error state of the FlexRay transceiver to the Diagnostic Event Manager.c*[\(SRS\\_Fr\\_-](#page-18-3)*

**[SWS\_FrTrcv\_00384]** dIf an error (e.g. the state of the ERRN pin is active low) is detected the module shall execute Dem\_SetEventStatus( FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>, DEM\_EVENT\_STATUS\_PREFAILED).

**[SWS\_FrTrcv\_00395]** dIf an error is not detected (e.g. the state of the ERRN pin is passive high) the module shall execute Dem\_SetEventStatus( FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>, DEM\_EVENT\_STATUS\_PREPASSED).

Note: It is possible that ERRN status is active only for a short time. There is a possibility that ERRN status has already vanished when the MainFunction is executed. In this case, ERRN could be connected to an interrupt pin in the actual hardware. This way

27 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

In the above description, <TrcvIdx> represents the transceiver index.c*()*

In the above descriptions, <TrcvIdx> represents the transceiver index.c*()*

the transceiver driver would detect any active transitions of the ERRN status.

POC:ready, POC:halt).

with wakeup and startup.

**Error notification**

*[05168\)](#page-18-3)*

and RxEN

<span id="page-27-0"></span>**7.5 Preconditions for driver initialization**

the FlexRay bus transceiver hardware.c*()*

bus transceiver driver is initialized.

power states, e.g. sleep.c*()*

<span id="page-27-1"></span>**7.6 Instance concept**

called.

vices.c*()*

*()*

Driver.

controller.

**[SWS\_FrTrcv\_00296]** dThe FrTrcv module shall use drivers for SPI and Dio to control

Note: The environment of the FrTrcv module ensures that all necessary BSW drivers (used by the FrTrcv module) have been initialized and are usable before FrTrcv\_Init is

Thus, these drivers are assumed available and ready to operate before the FlexRay

**[SWS\_FrTrcv\_00358]** dThe FlexRay bus transceiver driver shall fulfill the FlexRay

**[SWS\_FrTrcv\_00359]** dThe FlexRay transceiver driver initialization shall schedule before other BSW modules (e.g. the FlexRay State manager) access its software ser-

**[SWS\_FrTrcv\_00360]** dThe runtime of the underlying services used shall be short enough and synchronous in order to fulfill the requirements defined by the [\[1,](#page-11-3) FlexRay EPL] and the timing requirements of the hardware device used.[\[SWS\\_FrTrcv\\_00231\]](#page-12-3)c

**[SWS\_FrTrcv\_00361]** dThe FlexRay Transceiver Driver runtime shall support setup and hold times of the FlexRay Transceiver Hardware devices in all states including low

An ECU may contain multiple FlexRay transceivers. These transceivers can be of different types. Each transceiver type is handled by a dedicated FlexRay Transceiver

For your convenience, assume that any API call is not executed directly but is resolved

This issue is already resolved for Flexray Interface FrIf and the FlexRay communication

<span id="page-27-2"></span>**[SWS\_FrTrcv\_00226]** dMultiple FlexRay transceivers of the same type are handled by

FrTrcv supports exactly one transceiver per CC and channel (i.e., it is not permitted

28 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

by configuration to a zero based index into a function pointer table (per driver).

There is no need for multiple instances of this single FlexRay transceiver driver.

a single FlexRay transceiver driver.c*[\(SRS\\_Fr\\_05132\)](#page-17-2)*

that two CCs of one ECU share one FlexRay transceiver)!

Transceiver hardware timing requirements also on initialization.c*()*

From the EcuM point of view, the FrTrcv only needs to detect and report passive wakeups if supported by hardware. An active wakeup or power-on is handled by the EcuM/-

EcuM is started and no wakeup source reports a passive wakeup. So EcuM does a full startup. Applications are started and if they request communication an active wakeup

EcuM wakes up and checks the wakeup sources. If it was a wakeup, the wakeup source reports the wakeup event. Since the wakeup source (here a port pin or similar) is **not** a communication network, EcuM will not inform ComM. Instead, applications are started and if they request communication a startup of the corresponding networks is

EcuM wakes up and checks the wakeup sources. If it was a wakeup, the wakeup source reports the wakeup event. Since the wakeup source (this time bus transceivers and/or controllers) is a communication network, EcuM will inform ComM. ComM will

So, EcuM only needs a wakeup event from FrTrcv in case of a passive wakeup. Allother

For details refer to the chapter 5.1.8 "Version Check" in [\[5,](#page-11-7) SWS BSW General].

29 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

<span id="page-28-0"></span>**7.7 Wake Up Support**

<span id="page-28-1"></span>**7.7.1 Power-on:**

<span id="page-28-2"></span>**7.7.2 Active wakeup:**

performed by ComM.

<span id="page-28-3"></span>**7.7.3 Passive wakeup:**

perform a startup of this network.

<span id="page-28-4"></span>**7.8 Version checking**

<span id="page-28-5"></span>**7.9 Security Events**

cases shall not be reported to EcuM.

The module does not report security events.

ComM anyway and there is no need to ask FrTrcv.

of the corresponding busses is performed by ComM.

<span id="page-29-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

**[SWS\_FrTrcv\_00321] Definition of imported datatypes of module FrTrcv** d

Rte\_Dem\_Type.h Dem\_EventStatusType Dio.h Dio\_ChannelGroupType Dio.h Dio\_ChannelType Dio.h Dio\_LevelType Dio.h Dio\_PortLevelType

Dio.h Dio\_PortType

Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType Spi.h Spi\_NumberOfDataType Spi.h Spi\_SequenceType

Spi.h Spi\_StatusType

to return values and also to internal variables.c*[\(SRS\\_BSW\\_00331\)](#page-16-8)*

define additional return values using #define.

• Define a module specific return value with typedef enum.

Std\_Types.h Std\_VersionInfoType

<span id="page-29-3"></span>**[SWS\_FrTrcv\_00045] Separation of error and status values** dAll Basic Software Modules shall strictly separate error and status information. This requirement applies

<span id="page-29-4"></span>**[SWS\_FrTrcv\_00069] Do not return development error codes via API** dAll AU-TOSAR Basic Software Modules shall not return specific development error codes via the API. In case of a detected development error the error shall only be reported to the DET. If the API– function which detected the error has a return type it shall return

<span id="page-29-5"></span>**[SWS\_FrTrcv\_00076] Module specific API return types** dIf a Basic Software Module

30 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

• Use uint8 as return value, take the standard E\_OK value from Std\_Types.h and

needs module specific return types, it shall use one of the following possibilities:

EcuM EcuM.h EcuM\_WakeupSourceType

Icu Icu.h Icu\_ChannelType

Std Std\_Types.h Std\_ReturnType

<span id="page-29-1"></span>**8.1 Imported types**

Dio

Spi

c*()*

<span id="page-29-2"></span>**8.2 Type definitions**

E\_NOT\_OK.c*[\(SRS\\_BSW\\_00369\)](#page-17-3)*

<span id="page-30-6"></span>– Transceiver is in state NORMAL

– Transceiver is in state STANDBY

– Transceiver is in state RECEIVEONLY

– Transceiver is in state SLEEP

Hint: Within this enum, E\_OK cannot be used (because E\_OK is already #defined

<span id="page-30-3"></span>**[SWS\_FrTrcv\_00487] Definition of datatype FrTrcv\_ConfigType** d

**[SWS\_FrTrcv\_00481] Definition of datatype FrTrcv\_TrcvModeType** d

<span id="page-30-2"></span>**[SWS\_FrTrcv\_00048] Status values naming convention** dThe following naming rules apply for status values that are visible outside of the module: - Status values shall have only CAPITAL LETTERS - Naming convention: FRTRCV\_<STATUSNAME>

If <STATUSNAME> consists of several words, they shall be separated by underscores.c

<span id="page-30-5"></span>**[SWS\_FrTrcv\_00434]** dThe type definition FrTrcv\_TrcvModeType shall be protected by

31 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

• to be shared between different FlexRay Transceiver Drivers

<span id="page-30-4"></span>implementation specific *Type* –

FRTRCV\_TRCVMODE\_

FRTRCV\_TRCVMODE\_

FRTRCV\_TRCVMODE\_

FRTRCV\_TRCVMODE\_ RECEIVEONLY

NORMAL

STANDBY

SLEEP

*Description* Transceiver modes in state ACTIVE.

a FR\_GENERAL\_TYPES define in order:

*Comment* – *Description* Configuration data structure of the FrTrcv module.

in Std\_Types.h and OSEK OS)

c*[\(SRS\\_BSW\\_00377\)](#page-17-4)*

<span id="page-30-0"></span>**8.2.1 FrTrcv\_ConfigType**

*Kind* Structure

*Available via* FrTrcv.h

<span id="page-30-1"></span>**8.2.2 FrTrcv\_TrcvModeType**

*Name* FrTrcv\_TrcvModeType

*Available via* Fr\_GeneralTypes.h

*[\(SRS\\_BSW\\_00335\)](#page-16-9)*

*Kind* Enumeration

c*[\(SRS\\_BSW\\_00414\)](#page-17-5)*

*Elements*

*Range*

c*()*

*Name* FrTrcv\_ConfigType

If different FlexRay Transceiver Drivers are used, only one instance of this file has to

Note: According to [\[1,](#page-11-3) FlexRay EPL] every FlexRay Transceiver has to support two mandatory states: FrTRCV\_TRCVMODE\_STANDBY and

**[SWS\_FrTrcv\_00435]** dThe type definition FrTrcv\_TrcvWUReasonType shall be pro-

If different FlexRay Transceiver Drivers are used, only one instance of this file has to

<span id="page-31-2"></span>– The transceiver does not support any

the FlexRay bus).

– The transceiver has detected that the bus has

up" is due to an ECU reset.

FRTRCV\_WU\_BY\_BUS – The transceiver has detected that the bus has

FRTRCV\_WU\_BY\_PIN – The transceiver has detected a wake-up

FRTRCV\_WU\_RESET – The transceiver has detected that the "wake

FRTRCV\_WU\_POWER\_ON – The transceiver has detected that the "wake

information for the wake up reason.

woken up by the ECU via FrTrcv\_Set TransceiverMode() API call

event at one of the transceiver's pins (not at

up" is due to an ECU reset after power on.

caused the wake up of the ECU.

<span id="page-31-1"></span>**[SWS\_FrTrcv\_00074] Definition of datatype FrTrcv\_TrcvWUReasonType** d

*Description* This type to be used to specify the wake up reason detected by the FR transceiver in detail.

32 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

According to [\[1,](#page-11-3) FlexRay EPL], at least these operation modes are defined:

• to be included into the FrIf

be included in the source treec*()*

• RECEIVEONLY (if supported by hardware)

tected by a FR\_GENERAL\_TYPES define in order:

FRTRCV\_WU\_NOT\_ SUPPORTED

FRTRCV\_WU\_ INTERNALLY

FrTRCV\_TRCVMODE\_NORMAL; all other states are optional.

• to be shared between different FlexRay Transceiver Drivers

• SLEEP (if supported by hardware)

<span id="page-31-0"></span>**8.2.3 FrTrcv\_TrcvWUReasonType**

• to be included into the FrIf

be included in the source tree.c*()*

*Kind* Enumeration

*Available via* Fr\_GeneralTypes.h

c*[\(SRS\\_BSW\\_00375\)](#page-17-6)*

*Range*

*Name* FrTrcv\_TrcvWUReasonType

• NORMAL

• STANDBY

<span id="page-32-3"></span>**[SWS\_FrTrcv\_00089] Parameter content shall be unique within the module** dThe same intention, logical contents or semantic shall be placed in one parameter only (There must not be several parameters with the same intention, logical contents or

<span id="page-32-4"></span>**[SWS\_FrTrcv\_00092] Parameters shall have a range** dEach parameter shall have a list of valid values or the minimum as well as maximum values shall be specified.c

<span id="page-32-5"></span>**[SWS\_FrTrcv\_00093] Specify the scope of the parameters** dA parameter may only be applicable for the module it is defined in. In this case, the parameter is marked as "local". Alternatively, the parameter may be shared with other modules (i.e. exported). In that case, the scope shall list the names of the other modules sharing this parameter. Each parameter shall only be defined once in one module. All other modules sharing the parameter must not define the parameter again. Instead, the parameter is to be imported. This is applicable for c–code as well as for .XML configuration.c*[\(SRS\\_-](#page-17-9)*

<span id="page-32-6"></span>**[SWS\_FrTrcv\_00094] List the required parameters (per parameter)** dThe Basic Software Module specifications must list configuration parameters of this or other modules this parameter relies on. A dependency is for example: the value of another parameter influences or invalidates the setting of this parameter.c*[\(SRS\\_BSW\\_00395\)](#page-17-10)*

**[SWS\_FrTrcv\_00322] Definition of API function FrTrcv\_Init** d

[const FrTrcv\\_ConfigType\\*](#page-30-4) ConfigPtr

<span id="page-32-2"></span>**[SWS\_FrTrcv\_00008] Initialization interface** dThe FlexRay transceiver driver initializes variables and hardware resources in a separate initialization function. This func-

33 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-32-0"></span>**8.3 Function definitions**

semantic ).c*[\(SRS\\_BSW\\_00390\)](#page-17-7)*

*[\(SRS\\_BSW\\_00393\)](#page-17-8)*

*[BSW\\_00394\)](#page-17-9)*

<span id="page-32-1"></span>**8.3.1 FrTrcv\_Init**

*Service Name* FrTrcv\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTrcv.h

tion shall be named FrTrcv\_Init().

c*()*

*Syntax* void FrTrcv\_Init (

)

*Description* This service initializes the FrTrcv.

Note: According to [SWS\_EcuM\_02562]: Drivers which serve wakeup sources must be re-initialized in the restart block. The driver restart shall re-arm the trigger mechanism

<span id="page-33-0"></span>**[SWS\_FrTrcv\_00228] Initialization Sequence for FlexRay Transceiver Driver** dThe FlexRay Transceiver Driver shall support the configuration sequence of the AUTOSAR

To start the ECU from power-up or reset, a fixed sequence of driver and manager initialization is necessary to reach the required startup times and to set the FlexRay stack into working state. The sequence itself depends on many requirements, partly dependent on the FlexRay controller and the power supply conceptc*[\(SRS\\_Fr\\_05134\)](#page-18-4)*

<span id="page-33-1"></span>**[SWS\_FrTrcv\_00230] Initialize the FlexRay Transceiver Driver** dThe FlexRay Transceiver Driver shall provide an API to initialize the driver internally and set then

• The FlexRay Transceiver Driver must be initialized during the power-up/reset se-

• Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the FlexRay Transceiver Driver is

• The wake-up reason has to be detected and stored during the execution of the

<span id="page-33-2"></span>**[SWS\_FrTrcv\_00270]** dThe function FrTrcv\_Init shall set all transceivers in the state defined by the configuration parameter FRTRCV\_INIT\_STATE, i.e. in any state defined

Note that in the time span between power up and the call FrTrcv\_Init the FlexRay transceiver hardware may be in a different state. This depends on hardware and SPAL

The initialization sequence after reset (e.g. power up) is a critical phase for the FlexRay

Note: Before calling FrTrcv\_Init the environment insures that all SPAL drivers used by

**[SWS\_FrTrcv\_00437]** dIn case of a fault during transceiver access, the initialization process shall be restarted from the beginning. It shall be retried until the retry counter exceeds the number specified by FrTrcvRetryCountInInit. If the process doesn't succeed, the function FrTrcv\_Init shall raise a runtime error

**[SWS\_FrTrcv\_00390]** dIf the configuration parameter FrTrcvErrorCheckInInit is set true, the function FrTrcv\_Init shall check state of ERRN to detect hard-

34 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

the FrTrcv module to access the transceiver hardware are initialized and usable.

FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also [\[SWS\\_FrTrcv\\_00237\]](#page-25-1)).c*()*

all attached FlexRay Transceivers in their preselected operation modes.

of the 'wakeup detected' call-back.c*[\(SRS\\_BSW\\_00101\)](#page-16-10)*

stack.

quence of the ECU.

driver initialization, too.

by [\[SWS\\_FrTrcv\\_00434\]](#page-30-5).c*()*

initialized.

c*[\(SRS\\_Fr\\_05137\)](#page-18-5)*

driver configuration.

transceiver driver.

ware failure. If an error is detected, FrTrcv\_Init shall raise a production error

**[SWS\_FrTrcv\_00438]** dThe function FrTrcv\_Init shall check whether there has been a wake up due to transceiver activity if supported by hardware and report this to the

**[SWS\_FrTrcv\_00362]** dThe driver has to notify ECU State Manager by invoking the

**[SWS\_FrTrcv\_00363]** dThe driver has to detect a pending wakeup event during the

<span id="page-34-1"></span>**[SWS\_FrTrcv\_00065]** dThe return type of init() functions implemented by AUTOSAR

**[SWS\_FrTrcv\_00366]** dThe driver restart shall re-arm the trigger mechanism of the 'wakeup detected' call-back i. e. wake up events are enabled at driver initialization if

**[SWS\_FrTrcv\_00367]** dThe FlexRay Transceiver Driver driver shall support a wakeup

<span id="page-34-2"></span>**[SWS\_FrTrcv\_00414] Hardware Resetting Function on Bus Driver** dThe FlexRay Transceiver Driver shall provide a method that reinitializes BD's functionalityc*[\(SRS\\_-](#page-18-6)*

Hint: When trouble occurs in the hardware level, it is likely to fix the cause by resetting the hardware. This function shall be executed when a configurable amount of errors

**[SWS\_FrTrcv\_00455]** dIf a transceiver is in active star mode and one or more branches have been disabled, the FlexRay Transceiver Driver shall re-enable all branches on

**[SWS\_FrTrcv\_00323] Definition of API function FrTrcv\_SetTransceiverMode** d

*Parameters (in)* FrTrcv\_TrcvIdx This zero based index identifies the transceiver within the context

5

35 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

of the transceiver driver to which the API call has to be applied.

[FrTrcv\\_TrcvModeType](#page-30-6) FrTrcv\_TrcvMode

are detected in by the FlexRay modules and have been reported to DEM.

EcuM\_SetWakeupEvent service once only if a wakeup event is detected.c*()*

Basic Software Modules shall be void.c*[\(SRS\\_BSW\\_00358\)](#page-17-11)*

configured accordingly and supported by hardware.c*()*

ISR if supported by hardware.c*()*

<span id="page-34-0"></span>**8.3.2 FrTrcv\_SetTransceiverMode**

*Service Name* FrTrcv\_SetTransceiverMode

)

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType FrTrcv\_SetTransceiverMode ( uint8 FrTrcv\_TrcvIdx,

FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>.c*()*

EcuM via EcuM\_SetWakeupEvent(event).c*()*

initialization.c*()*

*[Fr\\_05214\)](#page-18-6)*

initialization.c*()*

E\_NOT\_OK: will be returned if the transceiver state change has

failed. The previous state has not been changed.

4

*Return value* Std\_ReturnType E\_OK: will be returned if the transceiver state has been changed

<span id="page-35-1"></span>**[SWS\_FrTrcv\_00252] Set FlexRay Transceiver Operation Mode** dThe FlexRay Transceiver Driver shall provide a software interface to set the operation mode of a

**[SWS\_FrTrcv\_00392]** dWhenever FrTrcv\_SetTransceiverMode changes the state to STANDBY, it shall clear error history in transceiver as long as the hardware supports such a function. This modification has the same effect as introducing a new API FrTrcv\_ClearErrorHistory() and adding a call of the function in FrSm's sequence.c*()*

**[SWS\_FrTrcv\_00474]** dA mode request of the current mode is allowed and shall not

<span id="page-35-0"></span>**[SWS\_FrTrcv\_00064] Standard API return type** dThe Std\_ReturnType shall normally be used with value E\_OK or E\_NOT\_OK. If those return values are not sufficient user specific values can be defined by using the 6 least specific bits.c*[\(SRS\\_BSW\\_00357\)](#page-17-12)*

**[SWS\_FrTrcv\_00272]** dThe function FrTrcv\_SetTransceiverMode shall switch the internal state of the transceiver identified by FrTrcv\_TrcvIdx to the state indicated by

**[SWS\_FrTrcv\_00273]** dThe function FrTrcv\_SetTransceiverMode shall return E\_NOT\_OK and doesn't change the current state if a transition not defined in

**[SWS\_FrTrcv\_00274]** dIf an optional state is NOT supported by the transceiver and ECU hardware, the function FrTrcv\_SetTransceiverMode shall switch to an equivalent

**[SWS\_FrTrcv\_00440]** dIf the FlexRay transceiver and ECU hardware does not support

**[SWS\_FrTrcv\_00236]** dIf the FlexRay transceiver and ECU hardware does not support

(EcuM2486: The driver shall provide an explicit service to put the wakeup source to sleep. This service shall put the wakeup source into a energy saving and inert opera-

36 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

a receive only state, FrTRCV\_TRCVMODE\_NORMAL shall be used.c*()*

a sleep state, FrTRCV\_TRCVMODE\_STANDBY shall be used.

tion mode and re-arm the wakeup notification mechanism.)c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrTrcv.h

FrTrcv\_TrcvMode.c*()*

state.c*()*

c*()*

*Description* This service sets the transceiver mode.

specific FlexRay Transceiver device.c*[\(SRS\\_Fr\\_05166\)](#page-18-7)*

lead to an error even if DET is enabled.c*()*

FrTrcv\_TrcvModeType is requested.c*()*

FrTrcv\_TrcvMode Selects the state the transceiver will transit to (transitions to optional states may fail)

to the requested mode.

**[SWS\_FrTrcv\_00278]** dIn case of a fault during transceiver access, the function FrTrcv\_SetTransceiverMode shall raise runtime error

**[SWS\_FrTrcv\_00368]** dThe API function calls to the FlexRay Transceiver Driver shall

**[SWS\_FrTrcv\_00275]** dIf development error detection for the module FrTrcv is enabled: If the parameter FrTrcv\_TrcvIdx is not within the allowed range, the function FrTrcv\_SetTransceiverMode shall raise development error

**[SWS\_FrTrcv\_00276]** dIf the mode transition fails [\[SWS\\_FrTrcv\\_00452\]](#page-36-2), the function

<span id="page-36-2"></span>**[SWS\_FrTrcv\_00452]** dA mode transition fails, if the mode returned by the API service FrTrcv\_GetTransceiverMode() would mismatch the mode requested by the API service

<span id="page-36-1"></span>**[SWS\_FrTrcv\_00277]** dIf development error detection for the module FrTrcv is enabled: if the transceiver has not been initialized, the function FrTrcv\_SetTransceiverMode shall

<span id="page-36-0"></span>**[SWS\_FrTrcv\_00415] Hardware Checking Function on Bus Driver** dThe FlexRay Transceiver Driver's initialization function shall check error status in BD to ensure the

**[SWS\_FrTrcv\_00454]** dIf a transceiver is in active star mode and one or more branches are disabled, the FlexRay Transceiver Driver shall avoid side effects of the API service

37 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also [\[SWS\\_FrTrcv\\_00237\]](#page-25-1)).c*()*

FrTrcv\_SetTransceiverMode shall raise the following runtime error:

Transition to FRTRCV\_TRCVMODE\_STANDBY failed

Transition to FRTRCV\_TRCVMODE\_NORMAL failed

Transition to FRTRCV\_TRCVMODE\_SLEEP failed

Transition to FRTRCV\_TRCVMODE\_RECEIVEONLY failed

This functionality ensures that the hardware is working as expected.

FrTrcv\_SetTransceiverMode() which re-enable any branches.c*()*

• FRTRCV\_E\_FR\_TRCV\_NOT\_RECEIVEONLY:

be synchronuous.c*()*

c*()*

FRTRCV\_E\_FR\_INVALID\_TRCVIDX.c*()*

• FRTRCV\_E\_FR\_TRCV\_NOT\_STANDBY:

• FRTRCV\_E\_FR\_TRCV\_NOT\_NORMAL:

• FRTRCV\_E\_FR\_TRCV\_NOT\_SLEEP:

raise development error FRTRCV\_E\_UNINIT.c*()*

Improvement of hardware reliability.c*[\(SRS\\_Fr\\_05213\)](#page-18-8)*

FrTrcv\_SetTransceiverMode().c*()*

hardware is working properly.

of the transceiver driver to which the API call has to be applied.

transceiver driver will write the transceiver state information there.

E\_NOT\_OK: will be returned if the parameter is out of range.

Output parameters remain unchanged.

<span id="page-37-0"></span>**8.3.3 FrTrcv\_GetTransceiverMode**

*Service Name* FrTrcv\_GetTransceiverMode

)

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* FrTrcv.h

c*()*

*[05151\)](#page-18-2)*

configuration phase.

FRTRCV\_E\_FR\_INVALID\_TRCVIDX.c*()*

opment error detection is enabled.c*()*

raise the development error FRTRCV\_E\_UNINIT.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType FrTrcv\_GetTransceiverMode ( uint8 FrTrcv\_TrcvIdx,

*Description* This function returns the actual state of the transceiver.

of the transceiver identified by FrTrcv\_TrcvIdx.c*[\(SRS\\_Fr\\_05167\)](#page-18-9)*

**[SWS\_FrTrcv\_00324] Definition of API function FrTrcv\_GetTransceiverMode** d

[FrTrcv\\_TrcvModeType\\*](#page-30-6) FrTrcv\_TrcvModePtr

*Parameters (in)* FrTrcv\_TrcvIdx This zero based index identifies the transceiver within the context

*Parameters (out)* FrTrcv\_TrcvModePtr Pointer to structure of current transceiver state; the FlexRay

*Return value* Std\_ReturnType E\_OK: will be returned if the transceiver state has been provided

<span id="page-37-2"></span>**[SWS\_FrTrcv\_00253]** dThe function FrTrcv\_GetTransceiverMode shall return the state

<span id="page-37-1"></span>**[SWS\_FrTrcv\_00281]** dIn case of a fault during transceiver access, the function FrTrcv\_GetTransceiverMode shall raise the runtime error FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also [\[SWS\\_FrTrcv\\_00237\]](#page-25-1)).c*[\(SRS\\_Fr\\_-](#page-18-2)*

See FrTrcv\_Init ([\[SWS\\_FrTrcv\\_00270\]](#page-33-2)) for the provided state after the FlexRay

The number of supported FlexRay transceivers and their type is statically set in the

**[SWS\_FrTrcv\_00279]** dIf development error detection for the module FrTrcv is enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_GetTransceiverMode shall raise the development error

**[SWS\_FrTrcv\_00280]** dIf development error detection for the module FrTrcv is enabled: if the transceiver has not been initialized, the function FrTrcv\_GetTransceiverMode shall

**[SWS\_FrTrcv\_00397]** dWhen the caller provides a NULL pointer as a parameter value to the API FrTrcv\_GetTransceiverMode, the return value shall be E\_NOT\_OK and the development error FRTRCV\_E\_PARAM\_POINTER shall be reported to DET if devel-

38 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

transceiver driver initialization until the first operation mode change request.

of the transceiver driver to which the API call has to be applied.

E\_NOT\_OK: will be returned if the transceiver wakeup reason is not defined in FrTrcv\_TrcvWUReasonType. Output parameters

transceiver driver will write the transceiver wakeup reason

<span id="page-38-0"></span>**8.3.4 FrTrcv\_GetTransceiverWUReason**

*Service Name* FrTrcv\_GetTransceiverWUReason

)

*Description* This function returns the wakeup reason.

on the FlexRay transceiver hardware.c*[\(SRS\\_Fr\\_05144\)](#page-18-10)*

ported first in case of multiple concurrent events.c*()*

has detected if supported by hardware.

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* FrTrcv.h

"FRTRCV\_WU\_RESET".

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType FrTrcv\_GetTransceiverWUReason ( uint8 FrTrcv\_TrcvIdx,

**son** d

c*()*

**[SWS\_FrTrcv\_00325] Definition of API function FrTrcv\_GetTransceiverWURea-**

[FrTrcv\\_TrcvWUReasonType\\*](#page-31-2) FrTrcv\_TrcvWUReasonPtr

*Parameters (in)* FrTrcv\_TrcvIdx This zero based index identifies the transceiver within the context

*Parameters (out)* FrTrcv\_TrcvWUReasonPtr Pointer to structure of least recent wakeup source, the FlexRay

<span id="page-38-1"></span>**[SWS\_FrTrcv\_00232]** dThe function FrTrcv\_GetTransceiverWUReason shall return the reason for the wake up that the FlexRay transceiver identified by FrTrcv\_TrcvIdx

The ability to detect and differentiate the possible wake up reasons depends strongly

**[SWS\_FrTrcv\_00284]** dIn case of a fault during transceiver access, the function FrTrcv\_GetTransceiverWUReason shall raise runtime error

Please be aware, that if more than one bus is available, each bus may report a different wake up reason. E.g. if an ECU has FlexRay, a wake up by FlexRay may occur and

**[SWS\_FrTrcv\_00453]** dThe FlexRay Transceiver Driver shall report the wake up reason in the order defined by [\[SWS\\_FrTrcv\\_00074\]](#page-31-1).Thus, FRTRCV\_WU\_BY\_BUS is re-

The FlexRay bus transceiver driver has a "per bus" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or un-powered. Then one may be able to return "FRTRCV\_WU\_POWER\_ON" whereas the other may state e.g.

39 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also [\[SWS\\_FrTrcv\\_00237\]](#page-25-1)).c*()*

the incoming data may cause an internal wake up for another FlexRay bus.

information. *Return value* Std\_ReturnType E\_OK: will be returned if the transceiver wake up source has been provided

remain unchanged.

It is up to the EcuM and the ComM, to decide what shall happen with that wake up

**[SWS\_FrTrcv\_00282]** dIf development error detection of the module FrTrcv is enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_GetTransceiverWUReason shall raise the development error

**[SWS\_FrTrcv\_00283]** dIf development error detection of the module FrTrcv is enabled: if the transceiver has not been initialized, the function FrTrcv\_GetTransceiverWUReason shall raise the development error

**[SWS\_FrTrcv\_00398]** dWhen the caller provides a NULL pointer as a parameter value to the API FrTrcv\_GetTransceiverWUReason, the development error FRTRCV\_E\_PARAM\_POINTER shall be reported to DET if development error detec-

**[SWS\_FrTrcv\_00326] Definition of API function FrTrcv\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to structure with version information.

<span id="page-39-1"></span>**[SWS\_FrTrcv\_00001] Version identification** dThe FlexRay transceiver driver shall

**[SWS\_FrTrcv\_00285]** dThe function FrTrcv\_GetVersionInfo shall return the version information of the FrTrcv module, NOT the version of the FlexRay transceiver hardware.c

**[SWS\_FrTrcv\_00396]** dWhen a NULL pointer is passed as a parameter value of FrTrcv\_GetVersionInfo, the development error FRTRCV\_E\_PARAM\_POINTER shall be reported to DETshall be reported to DET if development error detection is enabled.c

40 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

*Description* This service returns the version information of this module.

support a version information API.c*[\(SRS\\_BSW\\_00003\)](#page-16-11)*

information.

FRTRCV\_E\_UNINIT.c*()*

<span id="page-39-0"></span>**8.3.5 FrTrcv\_GetVersionInfo**

*Service ID [hex]* 0x07

*Return value* None

*Available via* FrTrcv.h

c*()*

*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* FrTrcv\_GetVersionInfo

*Syntax* void FrTrcv\_GetVersionInfo (

)

tion is enabled.c*()*

FRTRCV\_E\_FR\_INVALID\_TRCVIDX.c*()*

of the transceiver driver to which the API call has to be applied.

E\_NOT\_OK: will be returned if the parameter FrTrcv\_TrcvIdx is out

of range. Wake up state remains unchanged.

<span id="page-40-0"></span>**8.3.6 FrTrcv\_ClearTransceiverWakeup**

*Service Name* FrTrcv\_ClearTransceiverWakeup

)

*Description* This function clears a pending wake up event.

software layers and is out of scope of the transceiver driver.

shall raise the development error code FRTRCV\_E\_UNINIT.c*()*

FRTRCV\_E\_FR\_INVALID\_TRCVIDX.c*()*

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrTrcv.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType FrTrcv\_ClearTransceiverWakeup ( uint8 FrTrcv\_TrcvIdx

d

c*()*

*[05161\)](#page-18-11)*

*[05151\)](#page-18-2)*

**[SWS\_FrTrcv\_00329] Definition of API function FrTrcv\_ClearTransceiverWakeup**

*Parameters (in)* FrTrcv\_TrcvIdx This zero based index identifies the transceiver within the context

*Return value* Std\_ReturnType E\_OK: will be returned if the transceiver wake up source has been cleared

<span id="page-40-2"></span>**[SWS\_FrTrcv\_00247]** dThe function FrTrcv\_ClearTransceiverWakeup shall clear a pending wake up event on the transceiver identified by FrTrcv\_TrcvIdx.c*[\(SRS\\_Fr\\_-](#page-18-11)*

**[SWS\_FrTrcv\_00371]** dThe API shall clear all pending wake up events under control

In order to keep the transceiver driver simple, this API refers to all kinds of wake up. Further differentiation of wakeup sources requires knowledge available only to higher

<span id="page-40-1"></span>**[SWS\_FrTrcv\_00306]** dIn case of a fault during transceiver access, the function FrTrcv\_ClearTransceiverWakeup shall raise the runtime error FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also [\[SWS\\_FrTrcv\\_00237\]](#page-25-1)).c*[\(SRS\\_Fr\\_-](#page-18-2)*

**[SWS\_FrTrcv\_00304]** dIf development error detection is enabled for the module FrTrcv: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_ClearTransceiverWakeup shall raise the development error code

**[SWS\_FrTrcv\_00305]** dIf development error detection is enabled for the module FrTrcv: if the transceiver has not been initialized, the function FrTrcv\_ClearTransceiverWakeup

41 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

of the higher layer. It may even be used if the wake up notification is disabled.c*()*

of the transceiver driver to which the API call has to be applied

<span id="page-41-0"></span>**8.3.7 FrTrcv\_CheckWakeupByTransceiver**

*Service Name* FrTrcv\_CheckWakeupByTransceiver

)

*Syntax* void FrTrcv\_CheckWakeupByTransceiver (

uint8 FrTrcv\_TrcvIdx

triggered by the API call FrTrcv\_CheckWakeupByTransceiver.c*()*

Rationale: Support wake-up by FlexRay Transceiver devices.

**Transceiver** d

c*()*

layer.

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None *Return value* None *Description* – *Available via* FrTrcv.h

a wake-up by bus.

may be too slow.

this to the µC via e.g. a port pin.

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_FrTrcv\_00331] Definition of callback function FrTrcv\_CheckWakeupBy**

*Parameters (in)* FrTrcv\_TrcvIdx This zero based index identifies the transceiver within the context

**[SWS\_FrTrcv\_00364]** dThe driver shall notify ECU State Manager of wakeup events if

<span id="page-41-1"></span>**[SWS\_FrTrcv\_00233] Notification for Wake-up by Bus** dThe FlexRay Transceiver Driver shall support a notification to inform higher layers about the wake-up by bus. It must be possible to support more than one bus within the ECU with this notification.

The FlexRay Transceiver Driver shall call this notification when the transceiver detects

The FlexRay Transceiver Driver is notified by a notification from the underlying SPI or DIO driver in that case. The notification is executed in the context of the caller (may be interrupt context!). Because the delay from wake-up detection until the start of the necessary actions has a large influence on the startup time of an ECU, this event shall be processed internally and transferred immediately via this notification to the next

The call context and the reaction time depend on the call context of the lower layer DIO or SPI. In case of interrupt it is very fast but data consistency issues must be covered in all layers. In case of polling data consistency issues are reduced but reaction time

Use Case: The FlexRay Transceiver detects a wake-up condition on the bus and shows

Further handling depends on current ECU state. Assuming the ECU is halted, the change on the port may terminate the "HALT" statement and let the processor continue its work. The assigned port interrupt will be executed and this handler is called. Now,

42 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

the FlexRay Transceiver Driver will store the wake-up reason and give the call via this notification to e.g. the NM to let the NM decide how to handle the event.c*[\(SRS\\_Fr\\_-](#page-18-12)*

**[SWS\_FrTrcv\_00262]** dEcuM2483: The driver has to notify ECU State Manager by invoking the EcuM\_SetWakeupEvent service once when a wakeup event is detected. The same service should also be invoked during initialization of the driver if a pending wakeup event is detected during the initialization. Preferably, the invocation is done from a callout or function stub of the caller, to decouple driver modules and ECU State

**[SWS\_FrTrcv\_00311]** dThe function FrTrcv\_CheckWakeupByTransceiver() shall call the API service EcuM\_SetWakeupEvent with the parameter value ECUM\_WKSOURCE\_FRTRCV\_FR of EcuM\_WakeupSourceType only in case a valid wakeup originated from the transceiver identified by FrTrcv\_TrcvIdx. Thus, shared interrupts are easily de-multiplexed: Drivers just return doing nothing if they did not

**[SWS\_FrTrcv\_00374]** dThe function FrTrcv\_CheckWakeupByTransceiver() shall clear a pending wake up event on the transceiver identified by FrTrcv\_TrcvIdx after the last call of EcuM (EcuM\_SetWakeupEvent). Wake up by bus is always asynchronous to the transition to sleep and standby. In worst case wake up occurs during transition to

**[SWS\_FrTrcv\_00375]** dThe FlexRay Transceiver Driver shall check for wake up events immediately after the API call FrTrcv\_SetTransceiverMode if supported by hardware.c

**[SWS\_FrTrcv\_00378]** dIf no wake up by bus is used this function need not be present in compiled code. See configuration parameters FrTrcvWakeupByBusUsed

**[SWS\_FrTrcv\_00379]** dCalling FrTrcv\_CheckWakeupByTransceiver in an interrupt context shall be supported. Hint: This has to be documented according to [SRS\_-

Hint: While the ECU is in SLEEP, the main function () is not scheduled yet, but the wake up reason has to be identified by the FlexRay Transceiver Driver in the context of

**[SWS\_FrTrcv\_00380]** dCalling FrTrcv\_CheckWakeupByTransceiver by a polling pro-

**[SWS\_FrTrcv\_00312]** dIf development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_CheckWakeupByTransceiver shall raise development error

**[SWS\_FrTrcv\_00313]** dIf development error detection of module FrTrcv is enabled: if the FrTrcv module is not initialized, the function FrTrcv\_CheckWakeupByTransceiver

43 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

*[05147\)](#page-18-12)*

Manager.c*()*

sleep.c*()*

BSW\_00333]).

the wake up interrupt.c*()*

*()*

trigger the interrupt.c*()*

[\[ECUC\\_FrTrcv\\_00350\]](#page-63-0) for more details.c*()*

cess in sleep mode shall be supported.c*()*

FRTRCV\_E\_FR\_INVALID\_TRCVIDX.c*()*

shall raise development error FRTRCV\_E\_UNINIT.c*()*

<span id="page-43-1"></span>**[SWS\_FrTrcv\_00229] Configuration "Notification for Wake-up by Bus"** dThe FlexRay Transceiver Driver shall support the compile time configuration of one noti-

If a transceiver device does not support "wake-up by bus", this notification is never

Efficient coupling between FlexRay Transceiver Driver and higher layer.c*[\(SRS\\_Fr\\_-](#page-18-13)*

<span id="page-43-2"></span>**[SWS\_FrTrcv\_00234] Support for Wake-up During Sleep Transition** dThe FlexRay Transceiver Driver shall support situations where a wake-up by bus occurs at the same

In worst case, the wake-up occurs during the transition to sleep. This situation must be covered by the design and explicitly tested for each ECU. The driver shall create a wake-up notification by bus immediately after the API to enter the standby/sleep mode

The calling/controlling component (NM or ECU state manager) must be capable to

<span id="page-43-3"></span>**[SWS\_FrTrcv\_00419] Definition of API function FrTrcv\_GetTransceiverError** d

5

44 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

FrTrcv\_TrcvIdx This zero based index identifies the transceiver within the context

FrTrcv\_BranchIdx This zero based index identifies the branch of the (active star)

of the transceiver driver to which the API call has to be applied.

transceiver to which the API call has to be applied.

fication to a higher layer for change notification for "wake-up by bus" events.

One wake-up by bus event notification shall be supported to one higher layer.

moment the transition to standby/sleep is executed by the driver.

handle the wake-up immediately after requesting the standby/sleep.

All busses with a wake-up by bus are affected.c*[\(SRS\\_Fr\\_05148\)](#page-18-14)*

*Syntax* Std\_ReturnType FrTrcv\_GetTransceiverError ( uint8 FrTrcv\_TrcvIdx, uint8 FrTrcv\_BranchIdx, uint32\* FrTrcv\_BusErrorState

Wake-up by bus is always asynchronous to the internal transition to sleep.

called for this bus.

*[05136\)](#page-18-13)*

has finished.

Safe wake-up and sleep handling.

<span id="page-43-0"></span>**8.3.8 FrTrcv\_GetTransceiverError**

*Service Name* FrTrcv\_GetTransceiverError

)

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

The transceiver driver will write the current transceiver error state information according to FrTrcv420 there, if the transceiver

E\_NOT\_OK: will be returned if the parameter FrTrcv\_TrcvIdx or Fr Trcv\_BranchIdx is out of range or the transceiver error state is not

available. Output parameters remain unchanged.

table, please see [\[SWS\\_FrTrcv\\_00457\]](#page-45-1),

ground according to [\[1,](#page-11-3) FlexRay EPL]

power supply according to [\[1,](#page-11-3) FlexRay

and power supply according to [\[1,](#page-11-3) FlexRay

and ground according to [\[1,](#page-11-3) FlexRay EPL]

EPL], which cannot be resolved according

enabled according to [\[1,](#page-11-3) FlexRay EPL]

to the description of bit 1...5

according to [\[1,](#page-11-3) FlexRay EPL]

to [\[1,](#page-11-3) FlexRay EPL]

[\[SWS\\_FrTrcv\\_00458\]](#page-45-2)

to [\[1,](#page-11-3) FlexRay EPL]

EPL]

EPL]

4

• Parameter is reference to variable:

supports this information.

transceiver hardware can be accessed via this API:In addition to errors on the physical layer

*Parameters (out)* FrTrcv\_BusErrorState Pointer to structure of detailed transceiver error state;

*Return value* Std\_ReturnType E\_OK: will be returned if the transceiver error state has been provided

*Description* All mandatory errors defined by the FlexRay EPL [5] which are supported by the FlexRay

*Available via* FrTrcv.h

tifies the application level.

EPL], if supported by hardware.

*[\(SRS\\_Fr\\_05212\)](#page-18-15)*

c*()*

and local to the ECU hardware, a global error flag is provided.

<span id="page-44-0"></span>**[SWS\_FrTrcv\_00412] Detect Error Information in Bus Driver** dThe FlexRay Transceiver Driver shall provide an API that detects errors in the bus driver and no-

The FlexRay modules should provide information that only the modules can detect.c

<span id="page-44-1"></span>**[SWS\_FrTrcv\_00420] FlexRay Transceiver Driver mandatory errors** d

Mandatory on the bus (i. e. external to the ECU): Short circuit between bus lines according

Mandatory on the bus (i. e. external to the ECU): Short circuit between positive bus line and

Mandatory on the bus (i. e. external to the ECU): Short circuit between positive bus line and

Mandatory on the bus (i. e. external to the ECU): Short circuit between negative bus line

Mandatory on the bus (i. e. external to the ECU): Short circuit between negative bus line

Mandatory on the bus (i. e. external to the ECU): Any bus fault according to [\[1,](#page-11-3) FlexRay

Mandatory Local error FlexRay transceiver is permanently

Mandatory Local error Under voltage of transceiver power supply

Mandatory Local error Over temperature of transceiver according

The FlexRay Transceiver Driver shall support all mandatory errors defined by the [\[1,](#page-11-3) FlexRay

45 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

Availability Topology Description Bit Mandatory Global error Any of the mandatory errors defined in this

AUTOSAR CP R23-11

0

1

2

3

4

5

6

7

8

9

**[SWS\_FrTrcv\_00421]** dAdditional transceiver errors, which are supported by hardware

**[SWS\_FrTrcv\_00439]** dWhen the caller provides a NULL pointer as a parameter value to the API FrTrcv\_GetTransceiverError the return value shall be E\_NOT\_OK and the development error FRTRCV\_E\_PARAM\_POINTER shall be reported to DET if devel-

**[SWS\_FrTrcv\_00444]** dThe FlexRay Transceiver Driver shall identify bus faults per

**[SWS\_FrTrcv\_00449]** dThe FlexRay Transceiver Driver shall ignore the parameter

<span id="page-45-1"></span>**[SWS\_FrTrcv\_00457]** dThe FlexRay Transceiver Driver shall set bit 0 of FrTrcv\_BusErrorState if the state of ERRN is active low for transceivers according to

<span id="page-45-2"></span>**[SWS\_FrTrcv\_00458]** dThe FlexRay Transceiver Driver shall set bit 0 of FrTrcv\_BusErrorState if any of bit 1...9 is set for transceivers according to class B of [\[1,](#page-11-3)

**[SWS\_FrTrcv\_00459]** dIf development error detection of module FrTrcv is enabled: if the FrTrcv module is not initialized, the function FrTrcv\_GetTransceiverError shall raise

**[SWS\_FrTrcv\_00460]** dIf development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_GetTransceiverError

**[SWS\_FrTrcv\_00461]** dIf development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_BranchIdx is out of range ([\[ECUC\\_FrTrcv\\_00357\]](#page-68-2)), the function FrTrcv\_GetTransceiverError shall raise development error

The FlexRay Transceiver Driver shall disable the faulty branches of active stars

46 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

FrTrcv\_BranchIdx in case the transceiver is not an active star device.c*()*

shall raise development error FRTRCV\_E\_FR\_INVALID\_TRCVIDX.c*()*

shall be appended to the table in [\[SWS\\_FrTrcv\\_00420\]](#page-44-1).c*()*

opment error detection is enabled.c*()*

branch on active star transceivers.c*()*

development error FRTRCV\_E\_UNINIT.c*()*

FRTRCV\_E\_FR\_INVALID\_BRANCHIDX.c*()*

<span id="page-45-0"></span>**8.3.9 FrTrcv\_DisableTransceiverBranch**

class A of [\[1,](#page-11-3) FlexRay EPL]c*()*

FlexRay EPL]c*()*

c*()*

<span id="page-46-1"></span>**[SWS\_FrTrcv\_00442] Definition of API function FrTrcv\_DisableTransceiver**

*Return value* Std\_ReturnType E\_OK: will be returned if the transceiver branch has been disabled

**[SWS\_FrTrcv\_00462]** dIf development error detection of module FrTrcv is enabled: if the FrTrcv module is not initialized, the function FrTrcv\_DisableTransceiverBranch shall

**[SWS\_FrTrcv\_00463]** dIf development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_DisableTransceiverBranch shall raise development error

**[SWS\_FrTrcv\_00464]** dIf development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_BranchIdx is out of range ([\[ECUC\\_FrTrcv\\_00357\]](#page-68-2)), the function FrTrcv\_DisableTransceiverBranch shall raise development error

The FlexRay Transceiver Driver shall enable the branches of active stars synchronously

47 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

*Description* This function disables the specified branch on the addressed (active star) transceiver.

FrTrcv\_TrcvIdx This zero based index identifies the transceiver within the context

FrTrcv\_BranchIdx This zero based index identifies the branch of the (active star)

of the transceiver driver to which the API call has to be applied.

E\_NOT\_OK: will be returned if the parameter FrTrcv\_TrcvIdx or Fr Trcv\_BranchIdx is out of range. Branch state remains unchanged.

transceiver to which the API call has to be applied.

**Branch** d

*Parameters (in)*

c*()*

*Service Name* FrTrcv\_DisableTransceiverBranch

)

raise development error FRTRCV\_E\_UNINIT.c*()*

FRTRCV\_E\_FR\_INVALID\_TRCVIDX.c*()*

FRTRCV\_E\_FR\_INVALID\_BRANCHIDX.c*()*

<span id="page-46-0"></span>**8.3.10 FrTrcv\_EnableTransceiverBranch**

to the FlexRay bus schedule

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrTrcv.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType FrTrcv\_DisableTransceiverBranch ( uint8 FrTrcv\_TrcvIdx, uint8 FrTrcv\_BranchIdx

<span id="page-47-2"></span>**[SWS\_FrTrcv\_00443] Definition of API function FrTrcv\_EnableTransceiverBranch**

*Return value* Std\_ReturnType E\_OK: will be returned if the transceiver branch has been enabled

**[SWS\_FrTrcv\_00465]** dIf development error detection of module FrTrcv is enabled: if the FrTrcv module is not initialized, the function FrTrcv\_EnableTransceiverBranch shall

**[SWS\_FrTrcv\_00466]** dIf development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_EnableTransceiverBranch shall raise development error

**[SWS\_FrTrcv\_00467]** dIf development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_BranchIdx is out of range ([\[ECUC\\_FrTrcv\\_00357\]](#page-68-2)), the function FrTrcv\_EnableTransceiverBranch shall raise development error

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

48 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

*Description* This function enables the specified branch on the addressed (active star) transceiver.

FrTrcv\_TrcvIdx This zero based index identifies the transceiver within the context

FrTrcv\_BranchIdx This zero based index identifies the branch of the (active star)

of the transceiver driver to which the API call has to be applied.

E\_NOT\_OK: will be returned if the parameter FrTrcv\_TrcvIdx or Fr Trcv\_BranchIdx is out of range. Branch state remains unchanged.

transceiver to which the API call has to be applied.

*Service Name* FrTrcv\_EnableTransceiverBranch

)

raise development error FRTRCV\_E\_UNINIT.c*()*

FRTRCV\_E\_FR\_INVALID\_TRCVIDX.c*()*

FRTRCV\_E\_FR\_INVALID\_BRANCHIDX.c*()*

<span id="page-47-0"></span>**8.4 Callback notifications**

<span id="page-47-1"></span>**8.5 Scheduled functions**

No functions provided for other modules.

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrTrcv.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType FrTrcv\_EnableTransceiverBranch ( uint8 FrTrcv\_TrcvIdx, uint8 FrTrcv\_BranchIdx

d

c*()*

<span id="page-48-0"></span>**8.5.1 FrTrcv\_MainFunction**

*Service ID [hex]* 0x0d

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None *Description* –

c*()*

*[00172\)](#page-16-12)*

*[00428\)](#page-17-14)*

details.c*()*

*[BSW\\_00373\)](#page-17-13)*

*[\(SRS\\_BSW\\_00424\)](#page-17-15)*

[\[ECUC\\_FrTrcv\\_00343\]](#page-57-0) for more details.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* SchM\_FrTrcv.h

*Service Name* FrTrcv\_MainFunction

*Syntax* void FrTrcv\_MainFunction ( void )

**[SWS\_FrTrcv\_00330] Definition of API function FrTrcv\_MainFunction** d

<span id="page-48-1"></span>**[SWS\_FrTrcv\_00020]** dCompatibility and documentation of scheduling strategy: The FlexRay bus transceiver driver may have cyclic jobs like polling for wake up events (if configured). The period of the main function is defined by configuration.c*[\(SRS\\_BSW\\_-](#page-16-12)*

<span id="page-48-2"></span>**[SWS\_FrTrcv\_00072]** dMain processing function naming convention: The main function of the FlexRay transceiver driver shall be named FrTrcv\_MainFunction.c*[\(SRS\\_-](#page-17-13)*

<span id="page-48-4"></span>**[SWS\_FrTrcv\_00126]** dExecution order dependencies of main processing functions: The main processing function of the FlexRay transceiver driver shall be independent of the FlexRay bus schedule i. e. it may be scheduled either synchronous to the FlexRay bus schedule as well as asynchronous to the FlexRay bus schedule.c*[\(SRS\\_BSW\\_-](#page-17-14)*

**[SWS\_FrTrcv\_00340]** dThe function FrTrcv\_MainFunction shall scan all busses in

<span id="page-48-3"></span>**[SWS\_FrTrcv\_00122]** dThe function FrTrcv\_MainFunction shall be implemented in such a way that it can run inside a basic task (scheduled by the AUTOSAR RTE).c

**[SWS\_FrTrcv\_00372]** dThe Basic Software Scheduler shall execute FrTrcv\_MainFunction with a period configured by the parameter FRTRCV\_MAIN\_FUNCTION\_CYCLE\_TIME. See [\[ECUC\\_FrTrcv\\_00343\]](#page-57-0) for more

**[SWS\_FrTrcv\_00373]** dIf no cycle time is configured for the FrTrcv\_MainFunction (multiplicity of FrTrcvMainFunctionCycleTime is 0) this function is not executed by the Basic Software Scheduler and need not be present in compiled code. See

49 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

STANDBY and SLEEP for wake up events and store them internally.c*()*

been configured then this callout shall be called.

<span id="page-49-3"></span>**[SWS\_FrTrcv\_00123] Trigger conditions for schedulable objects** dThe BSW module description template shall provide means to model the following trigger conditions

<span id="page-49-4"></span>**[SWS\_FrTrcv\_00436]** dThe FrTrcv\_MainFunction shall call FrTrcv\_GetTransceiverError () periodically to detect error information in BD if

Note: The FlexRay modules should provide information that only the modules can

Applications could take actions to recover the failure cause like resetting the modules

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_FrTrcv\_00493] Definition of mandatory interfaces in module FrTrcv** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This section defines all interfaces, which are required to fulfill an optional functionality

50 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

• Cyclic timings (fixed and selectable during runtime)

FrTrcvErrorCheckDuringCommunication is enabled.c*[\(SRS\\_Fr\\_05203\)](#page-18-16)*

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

The FlexRay Transceiver Driver uses these optional Interfaces:

of schedulable objects:

• Sporadic events

when they receive this error information.

<span id="page-49-0"></span>**8.6 Expected interfaces**

<span id="page-49-1"></span>**8.6.1 Mandatory interfaces**

<span id="page-49-2"></span>**8.6.2 Optional interfaces**

of the module.

ality of the module.

c*()*

c*[\(SRS\\_BSW\\_00425\)](#page-17-16)*

detect.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

**[SWS\_FrTrcv\_00334] Definition of optional interfaces in module FrTrcv** d

Det\_ReportError Det.h Service to report development errors.

Dio\_WriteChannel Dio.h Service to set a level of a channel.

Dio\_WritePort Dio.h Service to set a value of the port.

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

c*()*

hardware

Dio\_ReadChannel Dio.h Returns the value of the specified DIO channel. Dio\_ReadChannelGroup Dio.h This Service reads a subset of the adjoining bits of a

Dio\_ReadPort Dio.h Returns the level of all channels of that port.

Dio\_WriteChannelGroup Dio.h Service to set a subset of the adjoining bits of a port

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

Tm\_BusyWait1us16bit Tm.h Performs busy waiting by polling with a guaranteed

Configuration of the container FrTrcvChannelDemEventParameterRefs [\[ECUC\\_FrTrcv\\_00450\]](#page-67-1) enables extended production error report to the DEM module.

Configuration of the container FrTrcvDioAccess [\[ECUC\\_FrTrcv\\_00145\]](#page-69-2) enables the

Configuration of the container FrTrcvSpiSequence [\[ECUC\\_FrTrcv\\_00144\]](#page-70-1) enables the

ATTENTION: Either SPI or DIO must be supported depending on FlexRay Transceiver

51 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

FlexRay Transceiver Driver to use the API of the DIO module.

FlexRay Transceiver Driver to use the API of the SPI module.

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

port.

channel.

module status.

minimum waiting time.

parameter.

to a specified level.

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

*API Function Header File Description*

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true

> > EcucParamConfContainerDef

DioPort: EcucParamConfContainerDef

DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

max = 255

+destination

+destination

+destination

+destination

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

FrTrcvSpiSequenceName: EcucReferenceDef requiresSymbolicNameValue = true

FrTrcvHardwareInterfaceName: EcucStringParamDef

+parameter

+reference

+reference

FrTrcvDioSymNameRef: EcucChoiceReferenceDef

**Figure 8.1: Dio/SPI configration of FlexRay Transceiver**

<span id="page-51-2"></span>**[SWS\_FrTrcv\_00061]** dIf FRTRCV\_DEV\_ERROR\_DETECT is configured, the FlexRay Transceiver Driver uses the API of the DET module.c*[\(SRS\\_BSW\\_00350\)](#page-16-13)*

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**[SWS\_FrTrcv\_00475]** dIf the optional configuration parameter FrTrcvDemReportErrorStatusConfiguration is provided in the global FlexRay Transceiver Driver configuration, the function defined by this configuration parameter shall be called instead of

E.g. FrTrcv\_ReportErrorStatus() could be configured and would be called instead of

<span id="page-51-1"></span>**[SWS\_FrTrcv\_00019]** dConfigurability of optional functionality. Optional functionality of a Basic–SW component that is not required in the ECU shall be configurable at

If branches of active stars using [\[ECUC\\_FrTrcv\\_00357\]](#page-68-2) are configured, these additional

52 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

upperMultiplicity = \* DioChannelGroup:

FrTrcvSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1

FrTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-51-0"></span>**8.6.3 Configurable interfaces**

Dem\_SetEventStatus()

pre–compile–time (on/off).

APIs shall be available:

are not fixed because they are configurable.

Dem\_SetEventStatus with the same signature.c*()*

• The API to enable branches [\[SWS\\_FrTrcv\\_00443\]](#page-47-2)

• The API to disable branches [\[SWS\\_FrTrcv\\_00442\]](#page-46-1)

+subContainer

• The API to detect errors of branches [\[SWS\\_FrTrcv\\_00419\]](#page-43-3)

53 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

c*[\(SRS\\_BSW\\_00171\)](#page-16-14)*

<span id="page-52-0"></span>**8.7 Service Interfaces**

No service interfaces provided.

«mod... Icu

set/reset HW ports()

set/reset HW ports()

set/reset HW ports()

set/reset HW ports()

«module» Dio

«module» FrTrcv

Dio\_WriteChannel(Dio\_ChannelType,

Dio\_WriteChannel(Dio\_ChannelType,

FrTrcv\_SetTransceiverMode(Std\_ReturnType, uint8,

Dio\_WriteChannel()

Dio\_WriteChannel()

**Figure 9.1: Transition to standby and sleep**

ATTENTION: These sequence charts are application examples only. They focus on interaction between the FlexRay transceiver driver (FrTrcv), FlexRay Interface (FrIf) and BSW module Dio. Depending on FlexRay transceiver hardware one or more calls

54 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

For details on FlexRay Transceiver wakeup please refer to chapter 9 of [\[4\]](#page-11-6).

Dio\_WriteChannel(Dio\_ChannelType,

Dio\_WriteChannel()

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType,

FrTrcv\_SetTransceiverMode(Std\_ReturnType, uint8,

Dio\_LevelType)

FrTrcv\_SetTransceiverMode()

FrTrcv\_SetTransceiverMode()

Dio\_LevelType)

FrTrcv\_TrcvModeType)

Dio\_LevelType)

Dio\_LevelType)

FrTrcv\_TrcvModeType)

<span id="page-53-0"></span>**9 Sequence diagrams**

«module» FrIf

«module» EcuM

opt SLEEP optional

" #-#-

-

to Dio\_WriteChannels may be necessary.

AUTOSAR CP R23-11

«Peripheral» FlexRay Transceiver Hardware

> -

 

-

-

-

 

-

-

 

!

 

 

<span id="page-54-0"></span>**10 Configuration specification**

Flex Ray Transceiver Driver.

SWS BSW General].

is part of files FrTrcv.h.

*[\(SRS\\_BSW\\_00170\)](#page-16-16)*

*[\(SRS\\_BSW\\_00334\)](#page-16-17)*

<span id="page-54-1"></span>**10.1 How to read this chapter**

<span id="page-54-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-19-0) and Chapter [8.](#page-29-0)

<span id="page-54-3"></span>**10.2.1 General configuration requirements**

and code if any.c*[\(SRS\\_BSW\\_00159\)](#page-16-15)*

Driver.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-54-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-54-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-71-0) specifies published information of the module Flex Ray Transceiver

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[5,](#page-11-7)

The following chapters summarize all configuration parameters. The detailed meanings

All following configuration is provided by a configuration tool. Configuration information

<span id="page-54-4"></span>**[SWS\_FrTrcv\_00010]** dA configuration tool is used to generate the configuration data

<span id="page-54-6"></span>**[SWS\_FrTrcv\_00018]** dData for reconfiguration of AUTOSAR SW-Componentsc

<span id="page-54-7"></span>**[SWS\_FrTrcv\_00047]** dAll Basic Software Modules shall provide an XML file that contains the meta data which is required for the SW configuration and integration process.c

<span id="page-54-9"></span>**[SWS\_FrTrcv\_00225]** dConfiguration Data for FlexRay Transceiverc*[\(SRS\\_Fr\\_05131\)](#page-17-17)*

<span id="page-54-5"></span>**[SWS\_FrTrcv\_00016]** dThe configuration tool has to check the validity of the provided

<span id="page-54-8"></span>**[SWS\_FrTrcv\_00088] Containers shall have names** dThe configuration of the

55 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

input data and the usability in the project context.c*[\(SRS\\_BSW\\_00167\)](#page-16-18)*

transceiver is assembled in a containerc*[\(SRS\\_BSW\\_00389\)](#page-17-18)*

intend to leave Chapter [10.1](#page-54-1) in the specification to guarantee comprehension.

**[SWS\_FrTrcv\_00497]** dThe Flexray Transceiver Driver module shall reject configura-

tions with partition mappings which are not supported by the implementation.c*()*

FrTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> FRTRCV\_E\_FR\_ERRN\_TRCV: EcucReferenceDef

FRTRCV\_E\_FR\_BUSERROR\_TRCV: EcucReferenceDef

**Figure 10.1: FlexRay Transceiver configuration structure**

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Description** Configuration of the FrTrcv (FlexRay Transceiver driver) module.

[FrTrcvChannel](#page-62-1) 1..\* Container gives FlexRay transceiver driver information about a

[FrTrcvGeneral](#page-56-0) 1 Container gives FlexRay transceiver driver basic information.

**[SWS\_FrTrcv\_00494]** dThe module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called in.c*()*

56 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

FrTrcvGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+reference

+reference

**SWS Item [ECUC\_FrTrcv\_00459]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** FrTrcv

**Post-Build Variant Support** false

FrTrcv: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

+container

FrTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+container

FrTrcvChannelDemEventParameterRefs: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-55-0"></span>**10.2.2 FrTrcv**

**Included Containers**

<span id="page-55-1"></span>**10.2.3 FrTrcvGeneral**

AUTOSAR CP R23-11

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

<span id="page-55-2"></span>single FlexRay transceiver channel. Any FlexRay transceiver

driver has such FlexRay transceiver channels.

+destination

symbolicNameValue = true

+parameter

DemEventId: EcucIntegerParamDef max = 65535 min = 1

**SWS Item [ECUC\_FrTrcv\_00055]**

**SWS Item [ECUC\_FrTrcv\_00455]**

**Type** EcucFunctionNameDef

**Parameter Name** FrTrcvDemReportErrorStatusConfiguration

**Description** Container gives FlexRay transceiver driver basic information.

**Description** Name of a C function which substitutes Dem\_SetEventStatus.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Enable a functionality to check transceiver's state during communication.

5

57 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

<span id="page-56-0"></span>**Container Name** FrTrcvGeneral **Parent Container** [FrTrcv](#page-55-2)

**Parent Container** [FrTrcvGeneral](#page-56-0)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTrcvGeneral](#page-56-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_FrTrcv\_00341] Parameter Name** FrTrcvDevErrorDetect **Parent Container** [FrTrcvGeneral](#page-56-0)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FrTrcv\_00447]**

**Type** EcucBooleanParamDef

**Parameter Name** FrTrcvErrorCheckDuringCommunication

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

4

**Description** Enable a functionality to check transceiver's state while initialization process of FrTrcv.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Cyclic call time for function FrTrcvMainFunction in seconds. A multiplicity of 0 indicates

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

58 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

no calls for this function. In this case function need not be present in compiled code.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTrcvIndex **Parent Container** [FrTrcvGeneral](#page-56-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTrcvGeneral](#page-56-0)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTrcv\_00343] Parameter Name** FrTrcvMainFunctionCycleTime

**Value Configuration Class**

**SWS Item [ECUC\_FrTrcv\_00446] Parameter Name** FrTrcvErrorCheckInInit **Parent Container** [FrTrcvGeneral](#page-56-0)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FrTrcv\_00268]**

**Type** EcucIntegerParamDef

have the Id 0.

<span id="page-57-0"></span>withAuto = true

**Pre-compile time** X All Variants

**SWS Item [ECUC\_FrTrcv\_00445] Parameter Name** FrTrcvRetryCountInInit

**Type** EcucIntegerParamDef

Trcv.

**Description** Type of the Time Service Predefined Timer.

**Range** None None

**Description** Specifies the number of retry count when error occurs while initialization process of Fr

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

Timer\_1us16bit 16 bit 1us timer

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches version information API on and off. If switched off, function need not be

**Link time** –

**Post-build time** –

59 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

present in compiled code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [FrTrcvGeneral](#page-56-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTrcv\_00342] Parameter Name** FrTrcvVersionInfoApi **Parent Container** [FrTrcvGeneral](#page-56-0)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_FrTrcv\_00457] Parameter Name** FrTrcvTimerType **Parent Container** [FrTrcvGeneral](#page-56-0)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_FrTrcv\_00458] Parameter Name** FrTrcvWaitTime **Parent Container** [FrTrcvGeneral](#page-56-0)

**Type** EcucFloatParamDef **Range** [0 .. 2.55E-4]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTrcvGeneral](#page-56-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTrcv\_00472] Parameter Name** FrTrcvEcucPartitionRef **Parent Container** [FrTrcvGeneral](#page-56-0)

**Type** Reference to EcucPartition

**Value Configuration Class**

**SWS Item [ECUC\_FrTrcv\_00352] Parameter Name** FrTrcvWakeUpSupport

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Wait time for transceiver state changes in seconds.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Informs whether wake up is supported by polling or whether it is not supported. In case

independently by FrTrcvWakeupByBusUsed.

**Pre-compile time** X All Variants

FRTRCV\_WAKEUP\_BY\_

FRTRCV\_WAKEUP\_NOT\_

**Link time** –

**Post-build time** –

dependency: FrTrcvWakeupByBusUsed

**Description** Maps the Flexray transceiver driver to zero or multiple ECUC partitions to make the

independent instance in each of the partitions.

5

60 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

POLLING **Range** Wake up by polling

SUPPORTED

no wake up is supported by FlexRay transceiver hardware setting has to be always NO. Only in case wake up is supported by polling main function FlexRayTrcv\_main has to be present in source code. In case of support for wake up either by polling wake up ability may be switched on or off for each channel of one FlexRay transceiver channel

modules API available in this partition. The Flexray transceiver driver will operate as an

Wake up is not supported

4

61 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

FRTRCV\_WAKEUP\_BY\_POLLING: EcucEnumerationLiteralDef

FRTRCV\_WAKEUP\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

None: EcucEnumerationLiteralDef

Timer\_1us16bit: EcucEnumerationLiteralDef

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+literal

+literal

FrTrcvGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false FrTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

FrTrcvWakeUpSupport: EcucEnumerationParamDef

FrTrcvRetryCountInInit: EcucIntegerParamDef

FrTrcvErrorCheckInInit: EcucBooleanParamDef

FrTrcvErrorCheckDuringCommunication: EcucBooleanParamDef

FrTrcvMainFunctionCycleTime: EcucFloatParamDef

FrTrcvDemReportErrorStatusConfiguration: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1 FrTrcvTimerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrTrcvWaitTime: EcucFloatParamDef min = 0 max = 0.000255 lowerMultiplicity = 0 upperMultiplicity = 1

FrTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.2: FlexRay Transceiver General configuration structure**

62 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

max = 255

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

FrTrcvIndex: EcucIntegerParamDef

max = 255 withAuto = true

<span id="page-62-0"></span>**10.2.4 FrTrcvChannel**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTrcvChannel](#page-62-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_FrTrcv\_00355] Parameter Name** FrTrcvChannelUsed **Parent Container** [FrTrcvChannel](#page-62-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FrTrcv\_00346] Parameter Name** FrTrcvControlsPowerSupply

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FrTrcv\_00091]**

**SWS Item [ECUC\_FrTrcv\_00349] Parameter Name** FrTrcvChannelId **Parent Container** [FrTrcvChannel](#page-62-1)

channels.

**Description** Unique identifier of the FlexRay Transceiver Channel.

withAuto = true

**Description** Shall the related FlexRay transceiver channel be used?

**Description** Is ECU power supply controlled by this transceiver?

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

63 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Container gives FlexRay transceiver driver information about a single FlexRay

<span id="page-62-1"></span>transceiver channel. Any FlexRay transceiver driver has such FlexRay transceiver

**Container Name** FrTrcvChannel **Parent Container** [FrTrcv](#page-55-2)

Standby operation mode

shall be configured by configuration tool based on FRTRCV\_HARDWARE\_NAME and

up by node value is always FALSE. If FlexRay transceiver hardware supports wake up

by node value is TRUE or FALSE depending whether it is used or not.

**Pre-compile time** X All Variants

4

ImplementationType: FrTrcv\_TrcvModeType

**Link time** –

**Post-build time** –

**Description** Max baudrate for transceiver hardware type. Only used for validation purposes. Value

FR\_10M 10.0 MBaud FR\_2M5 2.5 MBaud

FR\_5M0 5.0 MBaud

**Description** Is wake up by node supported? If FlexRay transceiver hardware does not support wake

**Link time** –

<span id="page-63-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

5

64 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

**Pre-compile time** X All Variants

internal information about ability of this hardware typel.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** FrTrcvInitState **Parent Container** [FrTrcvChannel](#page-62-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTrcvChannel](#page-62-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_FrTrcv\_00350] Parameter Name** FrTrcvWakeupByBusUsed

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTrcv\_00348] Parameter Name** FrTrcvMaxBaudrate **Parent Container** [FrTrcvChannel](#page-62-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_FrTrcv\_00347]**

**Type** EcucEnumerationParamDef

**Description** State of FlexRay transceiver after power on.

STANDBY

**Range** FRTRCV\_TRCVMODE\_SLEEP Sleep operation mode FRTRCV\_TRCVMODE\_

4

dependency: FRTRCV\_WAKEUP\_POLLING

**Description** Maps one single Flexray transceiver channel to zero or one ECUC partitions. The

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the IcuChannel to enable/disable the interrupts for wakeups.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a wakeup source in the EcuM configuration. If FrTrcvWakeUpSupport is

5

65 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

Implementation Type: reference to EcuM\_WakeupSourceType

configured as FRTRCV\_WAKEUP\_NOT\_SUPPORTED the FrTrcvWakeupSourceRef is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

transceiver driver is mapped to.

ECUC partition referenced is a subset of the ECUC partitions where the Flexray

**Scope / Dependency** scope: local

**Parent Container** [FrTrcvChannel](#page-62-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [FrTrcvChannel](#page-62-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_FrTrcv\_00269] Parameter Name** FrTrcvWakeupSourceRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_FrTrcv\_00384] Parameter Name** FrTrcvIcuChannelRef **Parent Container** [FrTrcvChannel](#page-62-1)

**Type** Symbolic name reference to IcuChannel

not needed.

**Type** Symbolic name reference to EcuMWakeupSource

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_FrTrcv\_00473] Parameter Name** FrTrcvChannelEcucPartitionRef

**Type** Reference to EcucPartition

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: FrTrcvWakeUpSupport

[FrTrcvBranchIdContainer](#page-68-4) 1..\* Only one SymbolicNameValue can be defined per container.

66 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

[FrTrcvAccess](#page-68-3) 1 –

**Value Configuration Class**

**Included Containers**

[FrTrcvChannelDemEvent](#page-67-2) [ParameterRefs](#page-67-2)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Therefore this container is necessary.

0..1 Container for the references to DemEventParameter elements

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

FrTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrTrcvChannelId: EcucIntegerParamDef

FrTrcvInitState: EcucEnumerationParamDef

FrTrcvChannelUsed: EcucBooleanParamDef

FrTrcvWakeupByBusUsed: EcucBooleanParamDef

**Figure 10.3: FlexRay Transceiver Channel configuration structure**

67 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

FrTrcvWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

FrTrcvIcuChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

FrTrcvControlsPowerSupply: EcucBooleanParamDef defaultValue = false

FrTrcvBranchIdContainer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer +parameter

FrTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+parameter

+reference

+reference

+parameter

+reference

+parameter

FrTrcvMaxBaudrate: EcucEnumerationParamDef

FrTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

A

max = 255 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

defaultValue = true

AUTOSAR CP R23-11

FRTRCV\_TRCVMODE\_SLEEP: EcucEnumerationLiteralDef

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrTrcvBranchId: EcucIntegerParamDef

IcuChannelId: EcucIntegerParamDef

FR\_2M5: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FR\_5M0: EcucEnumerationLiteralDef

FR\_10M: EcucEnumerationLiteralDef

max = 255 withAuto = true symbolicNameValue = true

+literal

+literal

+destination

+literal

+literal

+literal

+destination

+destination

min = 0 max = 65535 symbolicNameValue = true

+parameter

EcuMWakeupSourceId: EcucIntegerParamDef

symbolicNameValue = true

min = 5 max = 31

+parameter

FRTRCV\_TRCVMODE\_STANDBY: EcucEnumerationLiteralDef

<span id="page-67-0"></span>**10.2.5 FrTrcvChannelDemEventParameterRefs**

**Container Name** FrTrcvChannelDemEventParameterRefs

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Description** Reference to configured DEM event to report "Error Status of Class B (SPI) transceiver bus errors where TrcvIdx is the transceiver index"

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to configured DEM event to report "Error Status of Class A (GPIO)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

68 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

vendor-specific error references.

<span id="page-67-2"></span><span id="page-67-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**SWS Item [ECUC\_FrTrcv\_00450]**

**SWS Item [ECUC\_FrTrcv\_00453]**

**Parameter Name** FRTRCV\_E\_FR\_BUSERROR\_TRCV **Parent Container** [FrTrcvChannelDemEventParameterRefs](#page-67-2)

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

**Parent Container** [FrTrcvChannel](#page-62-1)

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_FrTrcv\_00452] Parameter Name** FRTRCV\_E\_FR\_ERRN\_TRCV

**Parent Container** [FrTrcvChannelDemEventParameterRefs](#page-67-2)

transceiver"

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-68-3"></span>accessing ports and port pins. If a FR transceiver hardware has no Dio interface, there is no instance of this container.

<span id="page-68-0"></span>**10.2.6 FrTrcvBranchIdContainer**

**Parent Container** [FrTrcvChannel](#page-62-1)

**Parameter Name** FrTrcvBranchId

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTrcv\_00454]**

**Container Name Multiplicity Scope / Dependency**

**Choice Container Name** FrTrcvAccess **Parent Container** [FrTrcvChannel](#page-62-1)

**Description** –

**Container Choices**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

<span id="page-68-1"></span>**10.2.7 FrTrcvAccess**

**SWS Item [ECUC\_FrTrcv\_00357] Container Name** FrTrcvBranchIdContainer

**SWS Item [ECUC\_FrTrcv\_00356]**

**Parent Container** [FrTrcvBranchIdContainer](#page-68-4)

<span id="page-68-4"></span><span id="page-68-2"></span>necessary.

**Description** Unique branch id. It is used by CDDs and internally.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

[FrTrcvDioAccess](#page-69-3) 0..1 Container gives FR transceiver driver information about

5

69 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

**Description** Only one SymbolicNameValue can be defined per container. Therefore this container is

**Pre-compile time** X All Variants

SPI sequence. One SPI sequence used by FlexRay transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. FlexRay transceiver driver may use one sequence to access n FlexRay transceiver hardwares chips of the same type or n sequences are used to access one single FlexRay transceiver hardware chip. If a FlexRay transceiver hardware has no SPI interface, there is no instance of this

Note: as ChannelIDs and JobIDs are hardlinked to the SequenceID through the SPI configuration, if the SPI configuration is modified (in particular the ChannelIDs associated to the SPI sequence FrTrcvSpiSequence refers to), FrTrcv must be compiled again to reflect the latest changes.

<span id="page-69-3"></span><span id="page-69-2"></span>If a FR transceiver hardware has no Dio interface, there is no instance of this container.

pin names and Dio port access information is given.

4

[FrTrcvSpiSequence](#page-70-2) 0..1 Container gives FlexRay transceiver driver information about one

container.

**Description** Container gives FR transceiver driver information about accessing ports and port pins.

[FrTrcvDioChannelAccess](#page-69-4) 1..\* In this Container the relation between FR transceiver hardware

**Description** In this Container the relation between FR transceiver hardware pin names and Dio port

5

70 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

<span id="page-69-4"></span>access information is given.

**Container Name Multiplicity Scope / Dependency**

**Container Choices**

<span id="page-69-0"></span>**10.2.8 FrTrcvDioAccess**

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_FrTrcv\_00145] Container Name** FrTrcvDioAccess **Parent Container** [FrTrcvAccess](#page-68-3)

<span id="page-69-1"></span>**10.2.9 FrTrcvDioChannelAccess**

**SWS Item [ECUC\_FrTrcv\_00471] Container Name** FrTrcvDioChannelAccess **Parent Container** [FrTrcvDioAccess](#page-69-3)

**SWS Item [ECUC\_FrTrcv\_00150] Parameter Name** FrTrcvHardwareInterfaceName **Parent Container** [FrTrcvDioChannelAccess](#page-69-4)

**Container Name Multiplicity Scope / Dependency**

point of view it is either a port, a single channel or a channel group. Depending on this fact either FRTRCV\_DIO\_PORT\_SYMBOLIC\_NAME or FRTRCV\_DIO\_CHANNEL\_ SYMBOLIC\_NAME or FRTRCV\_DIO\_CHANNEL\_GROUP\_SYMBOLIC\_NAME shall reference a Dio configuration. The FR transceiver driver implementation description

replaces the FRTRCV\_DIO\_PORT\_SYM\_NAME, FRTRCV\_DIO\_CHANNEL\_SYM\_ NAME and FRTRCV\_DIO\_GROUP\_SYM\_NAME references in the Fr Trcv SWS.

<span id="page-70-2"></span><span id="page-70-1"></span>SPI sequence used by FlexRay transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. FlexRay transceiver driver may use one sequence to access n FlexRay transceiver hardwares chips of the same type or n sequences are used to access one single FlexRay transceiver hardware chip. If a Flex Ray transceiver hardware has no SPI interface, there is no instance of this container. Note: as ChannelIDs and JobIDs are hardlinked to the SequenceID through the SPI configuration, if the SPI configuration is modified (in particular the ChannelIDs associated to the SPI sequence FrTrcvSpiSequence refers to), FrTrcv must be

shall list up this name for the appropriate FR transceiver hardware.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Choice Reference to a DIO Port, DIO Channel or DIO Channel Group. This reference

**Link time** –

**Post-build time** –

**Description** Container gives FlexRay transceiver driver information about one SPI sequence. One

compiled again to reflect the latest changes.

71 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

**Pre-compile time** X All Variants

**Type** Choice reference to [ DioChannel, DioChannelGroup, DioPort ]

4 **Description** FR transceiver hardware interface name. It is typically the name of a pin. From a Dio

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Post-Build Variant Value** false

<span id="page-70-0"></span>**10.2.10 FrTrcvSpiSequence**

**SWS Item [ECUC\_FrTrcv\_00144] Container Name** FrTrcvSpiSequence **Parent Container** [FrTrcvAccess](#page-68-3)

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTrcv\_00149] Parameter Name** FrTrcvDioSymNameRef **Parent Container** [FrTrcvDioChannelAccess](#page-69-4)

FrTrcvHardwareInterfaceName: EcucStringParamDef

+parameter

+reference

+reference

FrTrcvSpiSequenceName: EcucReferenceDef requiresSymbolicNameValue = true

> FrTrcvDioSymNameRef: EcucChoiceReferenceDef

**SWS Item [ECUC\_FrTrcv\_00151] Parameter Name** FrTrcvSpiSequenceName **Parent Container** [FrTrcvSpiSequence](#page-70-2)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

FrTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-71-0"></span>**10.3 Published Information**

+choice

FrTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

**Description** Reference to a Spi sequence configuration container.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

FrTrcvSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.4: FlexRay Transceiver Dio Access configuration structure**

For details refer to the chapter 10.3 "Published Information" in [\[5,](#page-11-7) SWS BSW General].

72 of 72 Document ID 74: AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

dependency: SpiSequence

+subContainer

+choice

**Type** Symbolic name reference to SpiSequence