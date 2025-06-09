**Document Title** Specification of LIN Transceiver Driver

**Document Change History**

• Clarified multicore support

• Updated [LinTrcv\\_CheckWakeup](#page-29-0)

• Editorial changes

return values

published

• Cleaned error codes

• Cleaned error classification

• MCALMulticoreDistribution (CONC\_639)

• Changed Document Status from Final to

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

LINTRCV\_TRCV\_MODE\_SLEEP

• Restricted initial state to

• Editorial changes

5

1 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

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

**Document Identification No** 257

• minor corrections / editorial changes; For

• Development Error Tracer replaced with

• Standardized the initialization function

• Supports Time service for transceiver

• Added intimation to LinIf for wakeup by

• Modified header file structure and

• Removed [SWS\_LinTrcv\_00160]

• Removed chapter(s) on change

• Removed [SWS\_LinTrcv\_00141] and

\_PARAM\_TRCV\_WAKEUP\_MODE and LINTRCV\_E \_PARAM\_TRCV\_OPMODE removed from [\[SWS\\_LinTrcv\\_00050\]](#page-18-0)

mandatory interfaces

• Editorial changes

documentation

[SWS\_LinTrcv\_00118]

• DET Errors LINTRCV\_E

• LINIF\_TRCV\_WU changed to LINTRCV\_WUMODE for LINIF\_TRCV\_WU\_ENABLE, LINIF\_TRCV\_WU\_DISABLE and

LINIF\_TRCV\_WU\_CLEAR

"ECU"

5

2 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

• Rework of configuration parameter

• Rework of header file structure

LinTrcvDioAccess and changed scope of configuration parameters to "local" or

5

• Change in GetVersionInfo API

details please refer to the ChangeDocumentation

Default Error Tracer

state change waits

• Editorial Changes

transceiver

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

4 • Removal of specification items covered

• Update of wake-up validation (power-up)

• Several minor corrections (typos and

• the imported LIN interface parameters (from LINInterface) are removed, instead

3 local parameters are introduced

• LINIF\_TRCV\_MODE\_NORMAL -> LINTRCV\_TRCV\_MODE\_NORMAL

• LINIF\_TRCV\_MODE\_STANDBY -> LINTRCV\_TRCV\_MODE\_STANDBY

• LINIF\_TRCV\_MODE\_SLEEP -> LINTRCV\_TRCV\_MODE\_SLEEP

by the new SWS BSW General

• Formal rework

wordings)

• Literals changed names:

4

Administration • Initial release

3 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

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

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-20-0) 21

5 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

[8.1 Imported types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 LinTrcv\\_ConfigType](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 LinTrcv\\_TrcvModeType](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.3 LinTrcv\\_TrcvWakeupModeType](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [8.2.4 LinTrcv\\_TrcvWakeupReasonType](#page-21-2) . . . . . . . . . . . . . . . . 22 [8.3 Function definitions](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 LinTrcv\\_Init](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 LIN transceiver driver operation modes](#page-14-1) . . . . . . . . . . . . . . . . . . . 15 [7.2 LIN transceiver hardware operation modes](#page-15-0) . . . . . . . . . . . . . . . . . 16 [7.3 LIN transceiver wakeup types](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 LIN transceiver wakeup modes](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5 Error Classification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.1 Development Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.2 Runtime Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.3 Production Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.4 Extended Production Errors](#page-18-3) . . . . . . . . . . . . . . . . . . . . 19 [7.6 Preconditions for driver initialization](#page-18-4) . . . . . . . . . . . . . . . . . . . . . 19 [7.7 Instance concept](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.8 Wait states](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Naming convention for transceiver driver implementation](#page-10-2) . . . 11 [5.1.2 Code file structure](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.3 Header file structure](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 Goal of LIN transceiver driver](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Explicitly uncovered LIN transceiver functionality](#page-6-2) . . . . . . . . . . . . . 7

**Contents**

[8.3.2 LinTrcv\\_SetOpMode](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.3 LinTrcv\\_GetOpMode](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 LinTrcv\\_GetBusWuReason](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [8.3.5 LinTrcv\\_GetVersionInfo](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.6 LinTrcv\\_CheckWakeup](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.7 LinTrcv\\_SetWakeupMode](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.4 Callback notifications](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5 Scheduled functions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6 Expected interfaces](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.1 Mandatory interfaces](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.2 Optional interfaces](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.3 Configurable interfaces](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34

[9 Sequence diagrams](#page-34-0) 35

[10 Configuration specification](#page-35-0) 36

[A Not applicable requirements](#page-51-0) 52

[B Change history of AUTOSAR traceable items](#page-52-0) 53

6 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

[lease R24-11](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [B.1.1 Added Specification Items in R24-11](#page-52-2) . . . . . . . . . . . . . . . 53 [B.1.2 Changed Specification Items in R24-11](#page-52-3) . . . . . . . . . . . . . 53 [B.1.3 Deleted Specification Items in R24-11](#page-52-4) . . . . . . . . . . . . . . 53

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-52-1)

[10.1 How to read this chapter](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2 Containers and configuration parameters](#page-35-2) . . . . . . . . . . . . . . . . . . 36 [10.2.1 Variants](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2.2 LinTrcv](#page-35-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2.3 LinTrcvGeneral](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2.4 LinTrcvChannel](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2.5 LinTrcvAccess](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2.6 LinTrcvDioAccess](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.7 LinTrcvDioChannelAccess](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [10.2.8 LinTrcvSpiSequence](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.3 Published Information](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51

<span id="page-6-0"></span>**1 Introduction and functional overview**

protocol controller is typically a microcontroller implementation.

vanced watchdogs, LIN transceiver, SPI etc.

<span id="page-6-1"></span>**1.1 Goal of LIN transceiver driver**

*Upstream requirements:* [SRS\\_BSW\\_00162](#page-12-1)

tection capability for diagnostics.

and others are not supported.

<span id="page-6-3"></span>**[SWS\_LinTrcv\_00042]**

to most current LIN transceiver hardware implementations.

by using APIs of MCAL layer to access LIN transceiver hardware.c

<span id="page-6-2"></span>**1.2 Explicitly uncovered LIN transceiver functionality**

This specification specifies functionality, API and configuration of the module LIN transceiver driver. It is responsible to handle the LIN transceiver hardware on an ECU.

A LIN bus transceiver is a hardware device. It is the interface between LIN protocol controller and physical LIN bus. On one hand the transmit data stream of a LIN protocol controller is converted into LIN physical layer compliant bus signals. On the other hand LIN bus data streams are converted into protocol controller input signals. A LIN

Most LIN transceivers support power supply control and wakeup via the bus. A lot of

In addition so called system basis chips (SBC) are available. Beside LIN transceiver functionalities these devices provide additional features, e.g. detection of electrical malfunctions (e.g. short-circuit to dominant level (GND)), power supply control, ad-

The target of this document is to specify interfaces and behaviour, which are applicable

dThe LIN transceiver driver abstracts the applied LIN transceiver hardware and covers hardware independent interfaces to the higher layers. It abstracts also from ECU layout

Some LIN bus transceivers offer additional functionality like ECU self test or error de-

ECU self test and error detection are not defined within AUTOSAR and requiring such functionality in general would lock out most currently used transceiver hardware chips. Therefore, features like "ground shift detection", "selective wakeup", "slope control"

7 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

different wakeup / sleep and power supply concepts are available on the market.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Description:**

Dio/DIO Digital input output, one of the SPAL SW modules

API Application Program Interface

MCAL Micro Controller Abstraction Layer

SPI Serial Peripheral Interface

power control. SPAL Standard Peripheral Abstraction Layer

of SPI driver for more details.

ComM Communication Manager Det Default Error Tracer

EcuM ECU State Manager ECU Electronic Control Unit Frt Free Running Timer Gpt General purpose Timer ICU Interrupt Control Unit ISR Interrupt Service Routine LinTrcv LIN Transceiver Driver

n/a Not applicable PDU Protocol Data Unit

SW Software

sary].

**Abbreviation / Acronym:**

The glossary below includes acronyms and abbreviations relevant to the SWS\_LINTransceiverDriver module that are not included in the [\[1,](#page-8-3) AUTOSAR glos-

Channel A channel is a software exchange medium for data that are defined with the same criteria.

SBC System Basis Chip; a device, which integrates e.g. LIN and / or LIN transceiver, watchdog and

SPI Channel A channel is a software exchange medium for data that are defined with the same criteria:

destination) or location. See specification of SPI driver for more details. SPI Job A job is composed of one or several channels with the same chip select. A job is considered to be

SPI Sequence A sequence is a number of consecutive jobs to be transmitted. A sequence depends on a static configuration. See specification of SPI driver for more details.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

configuration parameters, number of data elements with same size and data pointers (source &

atomic and therefore cannot be interrupted. A job has also an assigned priority. See specification

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-8-6"></span>[4] Requirements on LIN

<span id="page-8-7"></span>[5] Requirements on CAN

AUTOSAR\_CP\_RS\_LIN

AUTOSAR\_CP\_RS\_CAN

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-8-4"></span>[2] General Specification of Basic Software Modules

<span id="page-8-5"></span>[3] General Requirements on Basic Software Modules

General], which is also valid for LIN Transceiver Driver.

quired specification for LIN Transceiver Driver.

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

<span id="page-9-0"></span>**4 Constraints and assumptions**

used together with LIN transceiver driver.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

The used APIs of underlying drivers like DIO or SPI shall be synchronous. Implementations of underlying drivers, which do not support synchronous behavior, cannot be

This driver might be applicable in all car domains using LIN for communication.

10 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

<span id="page-9-1"></span>**4.1 Limitations**

<span id="page-10-0"></span>**5 Dependencies to other modules**

LinIf All LIN transceiver drivers are arranged below LinIf.

single LIN transceiver channel is possible. Det Det gets development error information from LIN transceiver driver.

EcuM EcuM gets wakeup information from LIN transceiver driver via LinIf. Icu Icu module might perform LIN transceiver hardware interrupts.

Dio Dio module is used to access LIN transceiver hardware connected via ports.

Spi Spi module is used to access LIN transceiver hardware connected via Spi.

<span id="page-10-2"></span>**5.1.1 Naming convention for transceiver driver implementation**

For details, refer to the section "Code file structure" of the [\[2\]](#page-8-4).

*Upstream requirements:* [SRS\\_BSW\\_00301,](#page-12-3) [SRS\\_BSW\\_00409](#page-12-4)

ment error detection for the module LinTrcv is enabled.

dThe include file structure shall be as follows:

ComM ComM steers LIN transceiver driver communication modes via LinIf. Independent steering of each

dIn case different LIN transceiver hardware implementations are used in one ECU the function names of the different LIN transceiver drivers must be modified such that no two functions with the same names are generated. The names may be extended with

LinTrcv.c shall include Det.h (needed to notify about development errors) if develop-

11 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

LinTrcv.c shall include Dio.h (DIO APIs needed to access Transceiver pins)

*Module Dependencies*

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-6"></span>**[SWS\_LinTrcv\_00070]**

a vendor ID or a type ID.c

<span id="page-10-3"></span>**5.1.2 Code file structure**

<span id="page-10-4"></span>**5.1.3 Header file structure**

<span id="page-10-5"></span>**[SWS\_LinTrcv\_00067]**

*Upstream requirements:* [SRS\\_BSW\\_00347](#page-12-2)

LinTrcv.c shall include Icu.h (if ICU APIs needed to perform LIN transceiver hardware

LinTrcv.c shall include Spi.h (if the LIN bus transceiver driver use drivers for Spi to

LinTrcv.c shall include Tm.h (needed for wait states for changing transceiver operation

12 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

interrupts)

modes)c

control the LIN bus transceiver hardware)

<span id="page-12-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[3\]](#page-8-5), [\[4\]](#page-8-6), [\[5\]](#page-8-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_LinTrcv\\_00001\]](#page-22-2)

[\[SWS\\_LinTrcv\\_00042\]](#page-6-3)

[\[SWS\\_LinTrcv\\_00067\]](#page-10-5)

[\[SWS\\_LinTrcv\\_00002\]](#page-23-1)

[\[SWS\\_LinTrcv\\_00001\]](#page-22-2)

[\[SWS\\_LinTrcv\\_00012\]](#page-29-2)

[\[SWS\\_LinTrcv\\_00012\]](#page-29-2)

[\[SWS\\_LinTrcv\\_00050\]](#page-18-0)

[\[SWS\\_LinTrcv\\_00008\]](#page-28-1)

[\[SWS\\_LinTrcv\\_00067\]](#page-10-5)

[\[SWS\\_LinTrcv\\_00016\]](#page-19-2)

[\[SWS\\_LinTrcv\\_00173\]](#page-23-2)

[\[SWS\\_LinTrcv\\_00005\]](#page-26-1) [\[SWS\\_LinTrcv\\_00007\]](#page-27-1) [\[SWS\\_LinTrcv\\_00008\]](#page-28-1) [\[SWS\\_LinTrcv\\_00012\]](#page-29-2)

[\[SWS\\_LinTrcv\\_00016\]](#page-19-2) [\[SWS\\_LinTrcv\\_00070\]](#page-10-6)

[\[SWS\\_LinTrcv\\_00002\]](#page-23-1) [\[SWS\\_LinTrcv\\_00005\]](#page-26-1) [\[SWS\\_LinTrcv\\_00007\]](#page-27-1) [\[SWS\\_LinTrcv\\_00008\]](#page-28-1)

[\[SWS\\_LinTrcv\\_00005\]](#page-26-1) [\[SWS\\_LinTrcv\\_00007\]](#page-27-1)

[\[SWS\\_LinTrcv\\_00008\]](#page-28-1) [\[SWS\\_LinTrcv\\_00012\]](#page-29-2)

[\[SWS\\_LinTrcv\\_00001\]](#page-22-2) [\[SWS\\_LinTrcv\\_00172\]](#page-20-4)

requirement this means that this requirement is not fulfilled by this document.

<span id="page-12-10"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_LinTrcv\\_00001\]](#page-22-2) [\[SWS\\_LinTrcv\\_00002\]](#page-23-1)

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

provide a hardware abstraction layer

<span id="page-12-5"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_LinTrcv\\_00050\]](#page-18-0)

instances of BSW drivers shall be in

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

<span id="page-12-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_LinTrcv\\_00050\]](#page-18-0)

<span id="page-12-15"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_LinTrcv\\_00002\]](#page-23-1) [\[SWS\\_LinTrcv\\_00007\]](#page-27-1)

5

13 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

configuration and conditions for

function to read out the version information of a dedicated module

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

instances of BSW modules shall be

configuration structure as single

a module specific types

detecting an error

implementation

<span id="page-12-12"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-1"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

<span id="page-12-3"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-12-2"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-12-13"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-12-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-12-14"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-12-7"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-12-18"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-12-16"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-12-17"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-4"></span>**[SRS\_BSW\_00409]** All production code error ID symbols

<span id="page-12-8"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-12-9"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

[\[SWS\\_LinTrcv\\_00002\]](#page-23-1) [\[SWS\\_LinTrcv\\_00055\]](#page-14-2)

[\[SWS\\_LinTrcv\\_00002\]](#page-23-1) [\[SWS\\_LinTrcv\\_00055\]](#page-14-2)

[\[SWS\\_LinTrcv\\_00074\]](#page-16-2) [\[SWS\\_LinTrcv\\_00075\]](#page-17-2)

4

**Table 6.1: Requirements Tracing**

14 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

[\[SWS\\_LinTrcv\\_00066\]](#page-16-1)

[\[SWS\\_LinTrcv\\_00066\]](#page-16-1)

**Requirement Description Satisfied by**

operation mode if needed

notification for wake-up events

support separate configuration

parameters per bus

upper layer about wake-up events

the LIN hardware to a reduced power

<span id="page-13-2"></span>**[SRS\_Lin\_01514]** The LIN Interface shall inform an

<span id="page-13-1"></span>**[SRS\_Lin\_01524]** The LIN Driver shall be able to put

<span id="page-13-3"></span>**[SRS\_Lin\_01563]** The LIN Driver shall provide a

<span id="page-13-0"></span>**[SRS\_Lin\_01566]** Transition to sleep-mode shall be handled

<span id="page-13-4"></span>**[SRS\_Lin\_01580]** The LIN Transceiver Driver shall

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-2"></span>**[SWS\_LinTrcv\_00055]**

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_STANDBY)

<span id="page-14-1"></span>**7.1 LIN transceiver driver operation modes**

*Upstream requirements:* [SRS\\_Lin\\_01566,](#page-13-0) [SRS\\_Lin\\_01524](#page-13-1)

dThe LIN transceiver driver operation modes are described in the state diagram below.c

The main idea behind this diagram is to support the majority of available LIN bus transceivers in a common model view. Depending on the LIN transceiver hardware, the model may have one or two states more than necessary for a given LIN transceiver hardware, but this will clearly decouple the ComM and EcuM from the used hardware.

Power On Power Off

POWER\_ON NOT\_ACTIVE [Power Off]

ACTIVE

LINTRCV\_TRCV\_MODE\_SLEEP LINTRCV\_TRCV\_MODE\_NORMAL

[LinTrcvSetOpMode

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_SLEEP)

LinTrcvSetOpMode

[Power On]

LinTrcv\_Init()

(LinTRCV\_TRCV\_MODE\_SLEEP)]

(LinTRCV\_TRCV\_MODE\_NORMAL)

LINTRCV\_TRCV\_MODE\_STANDBY

**Figure 7.1: LIN Transceiver Operation Modes**

Hint: There are several optional interfaces that might not be needed for current LIN transceiver hardware. E.g. the mode "LINTRCV\_TRCV\_MODE\_STANDBY" might be only an internal state that is used for internal hardware transitions. Especially if func-

15 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_STANDBY)

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_NORMAL)

tionality of "inhibit pin" is used to control the uC only the states "LINTRCV\_TRCV\_

NOT\_ACTIVE State of LIN transceiver hardware depend on ECU hardware and on Dio and Port

LINTRCV\_TRCV\_MODE\_NORMAL Full bus communication. If LIN transceiver hardware controls MCU power supply,

LINTRCV\_TRCV\_MODE\_STANDBY No communication is possible. If LIN transceiver hardware controls MCU power

If a LIN transceiver driver covers more than one LIN channel, all channels are either in state NOT\_ACTIVE or in state ACTIVE. In state ACTIVE each channel may be in a

The LIN transceiver hardware may support more mode transitions than the software. The dependencies and the recommended implementations behaviour are explained in

It is up to the implementation to decide which LIN transceiver hardware state is covered by which LIN transceiver driver software state. An implementation has to guarantee that whole functionality of described LIN transceiver driver is given by the implementa-

1. MCU is not powered, parts of ECU including LIN transceiver hardware are powered. The considered LIN transceiver hardware is in mode LINTRCV\_TRCV\_ MODE\_SLEEP. A wakeup event on LIN is detected by LIN transceiver hardware. LIN transceiver hardware causes powering of MCU (e.g. via pin "inhibit"). In

2. MCU is in low power mode, parts of ECU including LIN transceiver hardware are powered. Depending on the hardware implementation the considered LIN

16 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

terms of AUTOSAR this is kept as a cold start and not as a wakeup.

Note: This is an optional state. LINTRCV\_TRCV\_MODE\_SLEEP No communication is possible. If LIN transceiver hardware controls MCU power

ACTIVE The function [LinTrcv\\_Init](#page-22-3) was called. It carries LIN transceiver driver to

driver configuration. LIN transceiver driver is not initialized and therefore not

MCU is fully powered. The LIN transceiver driver detects no further wakeup

active state. LIN transceiver driver enters state LINTRCV\_TRCV\_MODE\_SLEEP.

supply, the MCU is still powered. A wakeup by bus or by a local wakeup event is

supply, the MCU is not powered. A wakeup by bus or by a local wakeup event is

MODE\_SLEEP" and "LINTRCV\_TRCV\_MODE\_NORMAL" are of interest.

active.

information.

possible.

possible.

<span id="page-15-0"></span>**7.2 LIN transceiver hardware operation modes**

There are four different scenarios, which are often called wakeup:

<span id="page-15-1"></span>**7.3 LIN transceiver wakeup types**

State Description

different sub state.

this chapter.

tion.

POWER\_ON MCU is fully powered.

transceiver hardware is either in mode LINTRCV\_TRCV\_MODE\_STANDBY or LINTRCV\_TRCV\_MODE\_SLEEP. A wakeup event on LIN is detected by LIN transceiver hardware. LIN transceiver hardware is informing MCU about wakeup. In terms of AUTOSAR this is kept as a wakeup of the LIN channel and of the

3. MCU is in full power mode, at least parts of the ECU including LIN transceiver hardware are powered. Depending on the hardware implementation the considered LIN transceiver hardware is either in mode LINTRCV\_TRCV\_MODE\_ STANDBY or LINTRCV\_TRCV\_MODE\_SLEEP. A wakeup event on LIN is detected by LIN transceiver hardware. LIN transceiver hardware is informing MCU about wakeup or is polled cyclically for wakeup events. In terms of AUTOSAR

4. MCU is in full power mode, at least parts of the ECU including LIN transceiver hardware are powered. Depending on the hardware implementation the considered LIN transceiver hardware is either in mode LINTRCV\_TRCV\_MODE\_ STANDBY or LINTRCV\_TRCV\_MODE\_SLEEP. The MCU is now setting the LIN transceiver hardware to mode LINTRCV\_TRCV\_MODE\_NORMAL and is waking up the LIN channel. In terms of AUTOSAR this is kept as an internal wakeup of a

dWakeup notification must be supported by LIN Transceiver driver, therefore LIN transceiver driver covers 2 wakeup modes, internal wakeup by an upper layer or exter-

1. Internal wakeup: An internal wakeup is initiated by an upper layer, e.g. by calling

2. External wakeup: Wakeup detected by LIN transceiver driver is forwarded to the upper layer through the API [LinTrcv\\_CheckWakeup](#page-29-0) which has to be called by

Hint: WakeUp through ISR is not supported by the LIN Transceiver Driver but is only

dSelection of wakeup mode shall be done by configuration parameter [LinTrcvWake-](#page-40-1)

17 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

this is kept as a wakeup of a LIN channel.

LIN channel (through MCU).

<span id="page-16-1"></span>**[SWS\_LinTrcv\_00066]**

the LinIf.

possible through ICU.

<span id="page-16-2"></span>**[SWS\_LinTrcv\_00074]**

[UpSupport](#page-40-1).c

*Upstream requirements:* [SRS\\_Lin\\_01580](#page-13-4)

nal wakeup by LIN channel.c

<span id="page-16-0"></span>**7.4 LIN transceiver wakeup modes**

*Upstream requirements:* [SRS\\_Lin\\_01514,](#page-13-2) [SRS\\_Lin\\_01563](#page-13-3)

[LinTrcv\\_Init](#page-22-3) or [LinTrcv\\_SetOpMode](#page-23-3).

MCU.

<span id="page-17-2"></span>**[SWS\_LinTrcv\_00075]**

*Upstream requirements:* [SRS\\_Lin\\_01580](#page-13-4)

• Icu\_EnableNotification

• Icu\_DisableNotification

<span id="page-17-0"></span>**7.5 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-17-1"></span>**7.5.1 Development Errors**

BSW modules.

c

dSupport of wakeup shall be switched on and off for each LIN transceiver channel

**[SWS\_LinTrcv\_00161]** dLinTrcv driver shall use the following APIs provided by ICU

**[SWS\_LinTrcv\_00162]** dLinTrcv driver shall enable the ICU channels when the

**[SWS\_LinTrcv\_00163]** dLinTrcv driver shall disable the ICU channels when the

Section "Error Handling" of the document [\[2\]](#page-8-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

18 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

individually by configuration parameter [LinTrcvWakeupByBusUsed](#page-42-0).c

driver, to enable and disable the wakeup event notification:

transceiver transmits to standby mode (LINTRCV\_STANDBY)c

transceiver transmits to Normal mode (LINTRCV\_NORMAL)c

Rationale: LinTrcv driver shall avoid the loss of wakeup events.

<span id="page-18-10"></span><span id="page-18-9"></span><span id="page-18-8"></span><span id="page-18-7"></span>LINTRCV\_E\_TRCV\_NOT\_SLEEP 0x21

<span id="page-18-6"></span>LINTRCV\_E\_TRCV\_NOT\_NORMAL 0x22

<span id="page-18-5"></span>LINTRCV\_E\_INVALID\_TRCV\_OPMODE 0x25

<span id="page-18-0"></span>**[SWS\_LinTrcv\_00050] Definiton of development errors in module LinTrcv**

*Type of error Related error code Error value* API called with wrong parameter for LIN network LINTRCV\_E\_INVALID\_LIN\_NETWORK 0x01 API called with null pointer parameter LINTRCV\_E\_PARAM\_POINTER 0x02 API service used without initialization LINTRCV\_E\_UNINIT 0x11

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-12-5) [SRS\\_BSW\\_00385,](#page-12-6) [SRS\\_BSW\\_00386](#page-12-7)

d

mode

mode

c

API service called in wrong transceiver operation

API service called in wrong transceiver operation

API service called with invalid mode because

optional transition is not enabled

<span id="page-18-1"></span>**7.5.2 Runtime Errors**

There are no runtime errors.

<span id="page-18-2"></span>**7.5.3 Production Errors**

lying drivers.

There are no production errors.

<span id="page-18-3"></span>**7.5.4 Extended Production Errors**

The timing requirements might be that

There are no extended production errors.

<span id="page-18-4"></span>**7.6 Preconditions for driver initialization**

ready to operate before the LIN bus transceiver driver is initialized.c

**[SWS\_LinTrcv\_00099]** dThe LIN bus transceiver driver might use drivers for Dio or Spi to control the LIN bus transceiver hardware. Thus these drivers must be available and

The LIN transceiver driver may have timing requirements for the initialization sequence and the access to the transceiver device, which must be fulfilled by these used under-

19 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

• The call of the LIN bus transceiver driver initialization has to be performed very early after power up to be able to read all necessary information out of the

• The runtime of the used underlying services is very short and synchronous to enable the driver to keep his own timing requirements limited by the used hardware

• The runtime of the driver may be enlarged, as some hardware devices have the need to have the port pin level valid for e.g. 50µs before changing it again to

dFor each LIN transceiver hardware type an ECU has one LIN transceiver driver in-

For changing operation modes, the LIN transceiver hardware may have to perform wait

**[SWS\_LinTrcv\_00171]** dThe LIN Transceiver Driver shall use the Time service Tm\_

20 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

BusyWait1us16bit to realize the wait time for transceiver state changes.c

stance. One instance serves all LIN transceiver hardware of the same type.c

transceiver hardware in time for all other users within the ECU.

device.

<span id="page-19-0"></span>**7.7 Instance concept**

<span id="page-19-2"></span>**[SWS\_LinTrcv\_00016]**

<span id="page-19-1"></span>**7.8 Wait states**

states.

reach a specific state, e.g. sleep.

*Upstream requirements:* [SRS\\_BSW\\_00347,](#page-12-2) [SRS\\_BSW\\_00413](#page-12-8)

<span id="page-20-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

**[SWS\_LinTrcv\_91001] Definition of imported datatypes of module LinTrcv** d

Dio.h Dio\_ChannelGroupType Dio.h Dio\_ChannelType Dio.h Dio\_LevelType Dio.h Dio\_PortLevelType

Dio.h Dio\_PortType

Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType Spi.h Spi\_NumberOfDataType Spi.h Spi\_SequenceType

Spi.h Spi\_StatusType

<span id="page-20-4"></span>**[SWS\_LinTrcv\_00172] Definition of datatype LinTrcv\_ConfigType**

21 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

Std\_Types.h Std\_VersionInfoType

EcuM EcuM.h EcuM\_WakeupSourceType

Icu Icu.h Icu\_ChannelType

Std Std\_Types.h Std\_ReturnType

<span id="page-20-1"></span>**8.1 Imported types**

<span id="page-20-2"></span>**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 LinTrcv\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-9)

<span id="page-20-5"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the LinTrcv module.

*Name* LinTrcv\_ConfigType

*Kind* Structure

*Available via* LinTrcv.h

Dio

Spi

c

d

c

*Elements*

<span id="page-21-3"></span>– Transceiver mode NORMAL

– Transceiver mode STANDBY

<span id="page-21-5"></span>– The notification for wakeup events is enabled on the addressed network.

– The notification for wakeup events is disabled on the addressed network.

– A stored wakeup event is cleared on the addressed network.

detected.

– Transceiver mode SLEEP

<span id="page-21-0"></span>**8.2.2 LinTrcv\_TrcvModeType**

*Name* LinTrcv\_TrcvModeType

*Available via* Lin\_GeneralTypes.h

NORMAL

STANDBY

SLEEP

<span id="page-21-1"></span>**8.2.3 LinTrcv\_TrcvWakeupModeType**

*Name* LinTrcv\_TrcvWakeupModeType

ENABLE

DISABLE

CLEAR

<span id="page-21-2"></span>**8.2.4 LinTrcv\_TrcvWakeupReasonType**

*Name* LinTrcv\_TrcvWakeupReasonType

*Kind* Enumeration

*Available via* Lin\_GeneralTypes.h

LINTRCV\_WUMODE\_

LINTRCV\_WUMODE\_

LINTRCV\_WUMODE\_

*Description* Wake up operating modes of the LIN Transceiver Driver.

*Kind* Enumeration

LINTRCV\_TRCV\_MODE\_

LINTRCV\_TRCV\_MODE\_

LINTRCV\_TRCV\_MODE\_

*Description* Operating modes of the LIN Transceiver Driver

*Kind* Enumeration

*Range*

c

*Range*

c

**[SWS\_LinTrcv\_00168] Definition of datatype LinTrcv\_TrcvModeType** d

**[SWS\_LinTrcv\_00169] Definition of datatype LinTrcv\_TrcvWakeupModeType** d

**[SWS\_LinTrcv\_00170] Definition of datatype LinTrcv\_TrcvWakeupReasonType** d

*Range* LINTRCV\_WU\_ERROR – Due to an error wake up reason was not

<span id="page-21-4"></span>5

22 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

information for the wake up reason.

network has caused the wake up of the ECU.

event at one of the transceiver's pins (not at

network has been woken up by the ECU via a

up is due to an ECU reset after power on.

– The transceiver does not support any

the LIN bus).

– The transceiver has detected, that the

request to NORMAL mode.

up is due to an ECU reset.

– The transceiver has detected, that the wake

4

LINTRCV\_WU\_BY\_BUS – The transceiver has detected, that the

LINTRCV\_WU\_BY\_PIN – The transceiver has detected a wake-up

LINTRCV\_WU\_RESET – The transceiver has detected, that the wake

LINTRCV\_WU\_NOT\_ SUPPORTED

LINTRCV\_WU\_ INTERNALLY

ON

*Available via* Lin\_GeneralTypes.h

<span id="page-22-0"></span>**8.3 Function definitions**

*Service Name* LinTrcv\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinTrcv.h

*Syntax* void LinTrcv\_Init (

<span id="page-22-4"></span>)

<span id="page-22-1"></span>**8.3.1 LinTrcv\_Init**

c

d

c

LINTRCV\_WU\_POWER\_

*Description* This type denotes the wake up reason detected by the LIN transceiver in detail.

<span id="page-22-2"></span>**[SWS\_LinTrcv\_00001] Definition of API function LinTrcv\_Init**

[00101](#page-12-12)

*Description* Initializes the Lin Transceiver Driver module.

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-12-10) [SRS\\_BSW\\_00358,](#page-12-11) [SRS\\_BSW\\_00414,](#page-12-9) [SRS\\_BSW\\_-](#page-12-12)

23 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

<span id="page-22-3"></span>[const LinTrcv\\_ConfigType\\*](#page-20-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-23-2"></span>**[SWS\_LinTrcv\_00173]**

NULL\_PTR value.

usable before.

d

c

<span id="page-23-0"></span>**8.3.2 LinTrcv\_SetOpMode**

*Service Name* LinTrcv\_SetOpMode

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinTrcv.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

Mode.

*Syntax* Std\_ReturnType LinTrcv\_SetOpMode (

<span id="page-23-3"></span>uint8 LinNetwork,

[LinTrcv\\_TrcvModeType](#page-21-3) OpMode

*Parameters (in)* LinNetwork LIN network to wich API call has to be applied

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-9)

hardware to the state LINTRCV\_TRCV\_MODE\_SLEEP.c

dThe Configuration pointer [ConfigPtr](#page-22-4) shall always have a NULL\_PTR valuec

The Configuration pointer [ConfigPtr](#page-22-4) is currently not used and shall therefore be set

**[SWS\_LinTrcv\_00119]** dThe function [LinTrcv\\_Init](#page-22-3) shall set the LIN transceiver

Caveats: The initialization sequence after reset (e.g. power up) is a critical phase for the LIN transceiver driver. The driver will use SPAL functionality (DIO) to access the transceiver hardware. Therefore all necessary BSW drivers must be initialized and

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-12-10) [SRS\\_BSW\\_00357,](#page-12-13) [SRS\\_BSW\\_00369,](#page-12-14) [SRS\\_BSW\\_-](#page-12-15) [00406,](#page-12-15) [SRS\\_Lin\\_01566,](#page-13-0) [SRS\\_Lin\\_01524](#page-13-1)

performed.

to the requested mode.

*Return value* Std\_ReturnType E\_OK: will be returned if the transceiver state has been changed

range. *Description* The internal state of the LIN transceiver driver is switched to mode given in the parameter Op

24 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

<span id="page-23-5"></span><span id="page-23-4"></span>OpMode The parameter says to which operation mode the change shall be

E\_NOT\_OK: will be returned if the transceiver state change is not accepted or has failed or the parameter is out of the allowed

<span id="page-23-1"></span>**[SWS\_LinTrcv\_00002] Definition of API function LinTrcv\_SetOpMode**

**[SWS\_LinTrcv\_00108]** dThe function [LinTrcv\\_SetOpMode](#page-23-3) shall switch the internal state of channel [LinNetwork](#page-23-4) to the value of the parameter [OpMode](#page-23-5) which can be LIN-TRCV\_TRCV\_MODE\_NORMAL, LINTRCV\_TRCV\_MODE\_STANDBY or LINTRCV\_

**[SWS\_LinTrcv\_00109]** dThe function [LinTrcv\\_SetOpMode](#page-23-3) shall switch the internal state of channel [LinNetwork](#page-23-4) to the value of LINTRCV\_TRCV\_MODE\_STANDBY if

a) the channel [LinNetwork](#page-23-4) is in mode LINTRCV\_TRCV\_MODE\_SLEEP and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_STANDBY is enabled.

b) the channel [LinNetwork](#page-23-4) is in mode LINTRCV\_TRCV\_MODE\_NORMAL and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_STANDBY is enabled.c

**[SWS\_LinTrcv\_00110]** dThe function [LinTrcv\\_SetOpMode](#page-23-3) shall switch the internal state of channel [LinNetwork](#page-23-4) to the value of LINTRCV\_TRCV\_MODE\_SLEEP if one

b) the channel [LinNetwork](#page-23-4) is in mode LINTRCV\_TRCV\_MODE\_STANDBY and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_SLEEP is enabled.c

**[SWS\_LinTrcv\_00147]** dThe function [LinTrcv\\_SetOpMode](#page-23-3) shall switch the internal state of channel [LinNetwork](#page-23-4) to the value of LINTRCV\_TRCV\_MODE\_NORMAL if

b) the channel [LinNetwork](#page-23-4) is in mode LINTRCV\_TRCV\_MODE\_STANDBY and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_NORMAL is enabled.c

**[SWS\_LinTrcv\_00111]** dThis API is applicable to each transceiver with each value for parameter [LinTrcv\\_SetOpMode](#page-23-3) regardless of whether the transceiver hardware supports these modes or not. This is to simplify the view of the LinIf to the assigned

**[SWS\_LinTrcv\_00112]** dIf the requested mode is not supported by the underlying transceiver hardware, the function [LinTrcv\\_SetOpMode](#page-23-3) shall return E\_NOT\_OK.c

**[SWS\_LinTrcv\_00113]** dIf there is no / incorrect communication to the transceiver, the

**[SWS\_LinTrcv\_00114]** dIf development error detection for the module LinTrcv is en-

25 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

function [LinTrcv\\_SetOpMode](#page-23-3) shall return E\_NOT\_OK.c

a) the channel [LinNetwork](#page-23-4) is in mode LINTRCV\_TRCV\_MODE\_NORMAL

a) the channel [LinNetwork](#page-23-4) is in mode LINTRCV\_TRCV\_MODE\_SLEEP

TRCV\_MODE\_SLEEP.c

one of the following conditions is fulfilled:

of the following conditions is fulfilled:

one of the following conditions is fulfilled:

bus.c

abled:

If the function [LinTrcv\\_SetOpMode](#page-23-3) is called with [OpMode](#page-23-5) == LINTRCV\_TRCV\_ MODE\_STANDBY and the channel [LinNetwork](#page-23-4) is in mode LINTRCV\_SLEEP but the optional transition from LINTRCV\_SLEEP to LINTRCV\_STANDBY is not enabled, the function [LinTrcv\\_SetOpMode](#page-23-3) shall report the development error [LINTRCV\\_E\\_-](#page-18-5)

**[SWS\_LinTrcv\_00148]** dIf development error detection for the module LinTrcv is en-

If the function [LinTrcv\\_SetOpMode](#page-23-3) is called with [OpMode](#page-23-5) == LINTRCV\_TRCV\_ MODE\_STANDBY and the channel [LinNetwork](#page-23-4) is in mode LINTRCV\_NORMAL but the optional transition from LINTRCV\_NORMAL to LINTRCV\_STANDBY is not enabled, the function [LinTrcv\\_SetOpMode](#page-23-3) shall report the development error [LIN-](#page-18-5)

**[SWS\_LinTrcv\_00115]** dIf development error detection for the module LinTrcv is en-

If optional transition from LINTRCV\_STANDBY to LINTRCV\_SLEEP is not enabled and the function [LinTrcv\\_SetOpMode](#page-23-3) is called with [OpMode](#page-23-5) == LINTRCV\_TRCV\_ MODE\_SLEEP and the channel [LinNetwork](#page-23-4) is not in mode LINTRCV\_TRCV\_ MODE\_NORMAL, the function [LinTrcv\\_SetOpMode](#page-23-3) shall report the development

**[SWS\_LinTrcv\_00149]** dIf development error detection for the module LinTrcv is en-

If optional transition from LINTRCV\_STANDBY to LINTRCV\_NORMAL is not enabled and the function [LinTrcv\\_SetOpMode](#page-23-3) is called with [OpMode](#page-23-5) == LINTRCV\_TRCV\_ MODE\_NORMAL and the channel [LinNetwork](#page-23-4) is not in mode LINTRCV\_TRCV\_ MODE\_SLEEP, the function [LinTrcv\\_SetOpMode](#page-23-3) shall report the development er-

**[SWS\_LinTrcv\_00116]** dIf development error detection for the module LinTrcv is en-

If called before the LinTrcv module has been initialized, the function [LinTrcv\\_SetOp-](#page-23-3)

**[SWS\_LinTrcv\_00117]** dIf development error detection for the module LinTrcv is en-

If called with an invalid network number [LinNetwork](#page-23-4), the function [LinTrcv\\_SetOp-](#page-23-3)[Mode](#page-23-3) shall report the development error [LINTRCV\\_E\\_INVALID\\_LIN\\_NETWORK](#page-18-9).c

26 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

[Mode](#page-23-3) shall report the development error [LINTRCV\\_E\\_UNINIT](#page-18-8).c

[INVALID\\_TRCV\\_OPMODE](#page-18-5).c

[TRCV\\_E\\_INVALID\\_TRCV\\_OPMODE](#page-18-5).c

error [LINTRCV\\_E\\_TRCV\\_NOT\\_NORMAL](#page-18-6).c

ror [LINTRCV\\_E\\_TRCV\\_NOT\\_SLEEP](#page-18-7).c

abled:

abled:

abled:

abled:

abled:

<span id="page-26-3"></span>E\_NOT\_OK: will be returned, if service request is failed due to

operation mode is not detected.

**[SWS\_LinTrcv\_00157]** dA mode request of the current mode is allowed and shall not

<span id="page-26-1"></span>**[SWS\_LinTrcv\_00005] Definition of API function LinTrcv\_GetOpMode** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-12-10) [SRS\\_BSW\\_00369,](#page-12-14) [SRS\\_BSW\\_00377](#page-12-16)

[LinTrcv\\_TrcvModeType\\*](#page-21-3) OpMode

*Parameters (in)* LinNetwork LIN network to which API call has to be applied

*Parameters (out)* OpMode Pointer to operation mode of the bus the API is applied to. *Return value* Std\_ReturnType E\_OK: will be returned if the operation mode is detected

**[SWS\_LinTrcv\_00121]** dThe function [LinTrcv\\_GetOpMode](#page-26-2) shall return the actual

**[SWS\_LinTrcv\_00122]** dIf there is no / incorrect communication to the transceiver, the

**[SWS\_LinTrcv\_00123]** dIf development error detection for the module LinTrcv is en-

If called before the LinTrcv module has been initialized, the function [LinTrcv\\_GetOp-](#page-26-2)

**[SWS\_LinTrcv\_00124]** dIf development error detection for the module LinTrcv is en-

If called with an invalid network number [LinNetwork](#page-26-4), the function [LinTrcv\\_GetOp-](#page-26-2)[Mode](#page-26-2) shall report the development error [LINTRCV\\_E\\_INVALID\\_LIN\\_NETWORK](#page-18-9).c

27 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

lead to an error even if DET is enabled.c

<span id="page-26-0"></span>**8.3.3 LinTrcv\_GetOpMode**

*Service Name* LinTrcv\_GetOpMode

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Available via* LinTrcv.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-26-4"></span>)

*Syntax* Std\_ReturnType LinTrcv\_GetOpMode (

<span id="page-26-2"></span>uint8 LinNetwork,

*Description* API detects the actual software state of LIN transceiver driver.

state of the LIN transceiver driver in the parameter [OpMode](#page-26-3).c

[Mode](#page-26-2) shall report the development error [LINTRCV\\_E\\_UNINIT](#page-18-8).c

function [LinTrcv\\_GetOpMode](#page-26-2) shall return E\_NOT\_OK.c

d

c

abled:

abled:

**[SWS\_LinTrcv\_00125]** dIf development error detection for the module LinTrcv is en-

If called with [OpMode](#page-26-3) == NULL, the function [LinTrcv\\_GetOpMode](#page-26-2) shall report the

Configuration: The number of supported busses is statically set in the configuration

<span id="page-27-1"></span>**[SWS\_LinTrcv\_00007] Definition of API function LinTrcv\_GetBusWuReason**

<span id="page-27-2"></span>[LinTrcv\\_TrcvWakeupReasonType\\*](#page-21-4) Reason

*Parameters (in)* LinNetwork LIN network to which API call has to be applied

*Parameters (out)* Reason Pointer to wakeup reason of the bus the API is applied to. *Return value* Std\_ReturnType E\_OK: will be returned if the wake up reason is detected

*Description* This API provides the reason for the wakeup that the LIN transceiver has detected in the

**[SWS\_LinTrcv\_00126]** dThe function [LinTrcv\\_GetBusWuReason](#page-27-2) shall return the reason for the wake up that the LIN transceiver has detected in the parameter [Rea-](#page-27-3)

**[SWS\_LinTrcv\_00127]** dIf there is no / incorrect communication to the transceiver, the

**[SWS\_LinTrcv\_00128]** dIf development error detection for the module LinTrcv is en-

28 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

function [LinTrcv\\_GetBusWuReason](#page-27-2) shall return E\_NOT\_OK.c

depends strongly on the LIN transceiver hardware.

E\_NOT\_OK: will be returned, if service request is failed due to

wakeup reason is not detected.

<span id="page-27-3"></span>parameter "Reason". The ability to detect and differentiate the possible wakeup reasons

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-12-10) [SRS\\_BSW\\_00369,](#page-12-14) [SRS\\_BSW\\_00377,](#page-12-16) [SRS\\_BSW\\_-](#page-12-15)

development error [LINTRCV\\_E\\_PARAM\\_POINTER](#page-18-10).c

[00406](#page-12-15)

*Syntax* Std\_ReturnType LinTrcv\_GetBusWuReason ( uint8 LinNetwork,

<span id="page-27-0"></span>**8.3.4 LinTrcv\_GetBusWuReason**

*Service Name* LinTrcv\_GetBusWuReason

<span id="page-27-4"></span>)

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* LinTrcv.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

abled:

phase.

d

c

[son](#page-27-3).c

abled:

If called before the LinTrcv module has been initialized, the function [LinTrcv\\_Get-](#page-27-2)

**[SWS\_LinTrcv\_00129]** dIf development error detection for the module LinTrcv is en-

If called with an invalid network number [LinNetwork](#page-27-4), the function [LinTrcv\\_-](#page-27-2) [GetBusWuReason](#page-27-2) shall report development error [LINTRCV\\_E\\_INVALID\\_LIN\\_NET-](#page-18-9)

**[SWS\_LinTrcv\_00130]** dIf development error detection for the module LinTrcv is en-

If called with Reason == NULL, the function [LinTrcv\\_GetBusWuReason](#page-27-2) shall report

Configuration: The number of supported busses is statically set in the configuration

Caveats: Be aware that if more than one bus is available each bus may report a different wakeup reason. E.g. if an ECU has LIN, a wakeup by LIN may occur and the

The LIN transceiver driver has a "per bus" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls

<span id="page-28-1"></span>**[SWS\_LinTrcv\_00008] Definition of API function LinTrcv\_GetVersionInfo**

<span id="page-28-2"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to version information of this module.

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-12-10) [SRS\\_BSW\\_00369,](#page-12-14) [SRS\\_BSW\\_00406,](#page-12-15) [SRS\\_BSW\\_-](#page-12-17)

<span id="page-28-3"></span>5

29 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

[BusWuReason](#page-27-2) shall report development error [LINTRCV\\_E\\_UNINIT](#page-18-8).c

the development error [LINTRCV\\_E\\_PARAM\\_POINTER](#page-18-10).c

incoming data may cause an internal wakeup for another LIN bus.

the power supply and the other is just powered or un-powered.

[00407](#page-12-17)

*Syntax* void LinTrcv\_GetVersionInfo (

)

<span id="page-28-0"></span>**8.3.5 LinTrcv\_GetVersionInfo**

*Service Name* LinTrcv\_GetVersionInfo

*Service ID [hex]* 0x04

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

abled:

[WORK](#page-18-9).c

abled:

phase.

d

4

**[SWS\_LinTrcv\_00131]** dThe function [LinTrcv\\_GetVersionInfo](#page-28-2) shall return the version information of this module. The version information contains all data defined in

**[SWS\_LinTrcv\_00134]** dIf development error detection for the module LinTrcv is en-

If called with [versioninfo](#page-28-3) == NULL, the function [LinTrcv\\_GetVersionInfo](#page-28-2) shall

<span id="page-29-2"></span>**[SWS\_LinTrcv\_00012] Definition of callback function LinTrcv\_CheckWakeup** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-12-10) [SRS\\_BSW\\_00369,](#page-12-14) [SRS\\_BSW\\_00375,](#page-12-18) [SRS\\_BSW\\_-](#page-12-15)

*Parameters (in)* LinNetwork LIN network to which API call has to be applied.

**[SWS\_LinTrcv\_00144]** dIf development error detection for the module LinTrcv is en-

30 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

E\_NOT\_OK: API call has not been accepted

*Return value* Std\_ReturnType E\_OK: API call has been accepted

*Description* Notifies the calling function if a wakeup is detected.

*Description* This service provides the version information of this module through the parameter

*Return value* None

*Available via* LinTrcv.h

<span id="page-29-1"></span>**8.3.6 LinTrcv\_CheckWakeup**

*Service Name* LinTrcv\_CheckWakeup

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinTrcv.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-29-3"></span>)

c

abled:

d

c

abled:

"versioninfo".

Std\_VersionInfoType in "AUTOSAR\_SWS\_StandardTypes".c

report development error [LINTRCV\\_E\\_PARAM\\_POINTER](#page-18-10).c

<span id="page-29-0"></span>[00406](#page-12-15)

*Syntax* Std\_ReturnType LinTrcv\_CheckWakeup ( uint8 LinNetwork

If called before the LinTrcv module has been initialized, the function [LinTrcv\\_Check-](#page-29-0)

**[SWS\_LinTrcv\_00145]** dIf development error detection for the module LinTrcv is en-

If called with an invalid network number [LinNetwork](#page-29-3), the function [LinTrcv\\_Check-](#page-29-0)[Wakeup](#page-29-0) shall report the development error [LINTRCV\\_E\\_INVALID\\_LIN\\_NETWORK](#page-18-9).c

**[SWS\_LinTrcv\_00166]** dThe function [LinTrcv\\_CheckWakeup](#page-29-0) shall evaluate the wakeup on the addressed LIN network. When a wake-up event on the addressed LIN network is detected (e.g. dominant bus state or negative edge at wakeup pin), the function [LinTrcv\\_CheckWakeup](#page-29-0) shall notify the ECU State Manager module immediately via the EcuM\_SetWakeupEvent and LinIf via LinIf\_WakeupConfirmation callback

**[SWS\_LinTrcv\_00167]** dIf development error detection for the module LinTrcv is enabled: If the addressed LIN network is not in mode LINTRCV\_TRCV\_MODE\_SLEEP, the function [LinTrcv\\_CheckWakeup](#page-29-0) shall report the development error [LINTRCV\\_-](#page-18-7)

Configuration: See configuration parameter [LinTrcvWakeUpSupport](#page-40-1).

**[SWS\_LinTrcv\_00009] Definition of API function LinTrcv\_SetWakeupMode** d

<span id="page-30-1"></span>[LinTrcv\\_TrcvWakeupModeType](#page-21-5) TrcvWakupMode

<span id="page-30-3"></span><span id="page-30-2"></span>TrcvWakupMode Requested transceiver wakup reason.

*Return value* Std\_ReturnType E\_OK will be returned if the transceiver state has been changed

5

31 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

to the requested mode.

wakeup mode is not set.

E\_NOT\_OK will be returned, if service request is failed due to

*Parameters (in)* LINNetwork LIN network to which API call has to be applied

[Wakeup](#page-29-0) shall report the development error [LINTRCV\\_E\\_UNINIT](#page-18-8).c

abled:

function.c

[E\\_TRCV\\_NOT\\_SLEEP](#page-18-7).c

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* non Reentrant

<span id="page-30-0"></span>**8.3.7 LinTrcv\_SetWakeupMode**

*Service Name* LinTrcv\_SetWakeupMode

)

*Syntax* Std\_ReturnType LinTrcv\_SetWakeupMode ( uint8 LINNetwork,

4 *Description* This API enables, disables and clears the notification for wakeup events on the addressed

**[SWS\_LinTrcv\_00135]** dEnabled: If the function [LinTrcv\\_SetWakeupMode](#page-30-1) is called with [TrcvWakupMode](#page-30-2) == LINTRCV\_WUMODE\_ENABLE and if the LinTrcv module has a stored wakeup event pending for the addressed bus, the LinTrcv module shall execute the notification within the API call or immediately after (depending on the im-

**[SWS\_LinTrcv\_00136]** dDisabled: If the function [LinTrcv\\_SetWakeupMode](#page-30-1) is called with [TrcvWakupMode](#page-30-2) == LINTRCV\_WUMODE\_DISABLE, then the notifications for wakeup events are disabled on the addressed network. It is required by the transceiver device and the underlying communication driver to detect the wakeup events and store it internally in order to raise the event when the wakeup notification is

**[SWS\_LinTrcv\_00137]** dClear: If the function [LinTrcv\\_SetWakeupMode](#page-30-1) is called with [TrcvWakupMode](#page-30-2) == LINTRCV\_WUMODE\_CLEAR, then a stored wakeup event is cleared on the addressed network. Clearing of wakeup events have to be used when the wake up notification is disabled to clear all stored wake up events under control of

**[SWS\_LinTrcv\_00138]** dIf there is no / incorrect communication to the transceiver, the

**[SWS\_LinTrcv\_00139]** dIf development error detection for the module LinTrcv is en-

If called before the LinTrcv has been initialized, the function [LinTrcv\\_SetWakeup-](#page-30-1)

**[SWS\_LinTrcv\_00140]** dIf development error detection for the module LinTrcv is en-

If called with an invalid network number [LINNetwork](#page-30-3), the function [LinTrcv\\_Set-](#page-30-1)[WakeupMode](#page-30-1) shall report development error [LINTRCV\\_E\\_INVALID\\_LIN\\_NETWORK](#page-18-9).c

32 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

function [LinTrcv\\_SetWakeupMode](#page-30-1) shall return E\_NOT\_OK.c

[Mode](#page-30-1) shall report development error [LINTRCV\\_E\\_UNINIT](#page-18-8).c

There are no callback notifications provided by LIN Transceiver Driver.

network.

*Available via* LinTrcv.h

plementation).c

enabled again.c

the higher layer.c

abled:

abled:

<span id="page-31-0"></span>**8.4 Callback notifications**

c

function to report the wake up source after the successful wakeup detection during CheckWakeup

or after power on by bus.

This chapter lists all functions provided by the LinTrcv module and called directly by the Basic Software Module Scheduler. There are no cyclical called functions provided by

This section defines all interfaces, which are required to fulfill the core functionality of

**[SWS\_LinTrcv\_91002] Definition of mandatory interfaces required by module Lin**

LinIf\_WakeupConfirmation LinIf.h The LIN Driver or LIN Transceiver Driver will call this

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-32-4"></span>**[SWS\_LinTrcv\_91003] Definition of optional interfaces requested by module Lin**

Det\_ReportError Det.h Service to report development errors.

Dio\_WriteChannel Dio.h Service to set a level of a channel.

Dio\_ReadChannel Dio.h Returns the value of the specified DIO channel. Dio\_ReadChannelGroup Dio.h This Service reads a subset of the adjoining bits of a

Dio\_ReadPort Dio.h Returns the level of all channels of that port.

5

33 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

port.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

<span id="page-32-0"></span>**8.5 Scheduled functions**

<span id="page-32-1"></span>**8.6 Expected interfaces**

<span id="page-32-2"></span>**8.6.1 Mandatory interfaces**

<span id="page-32-3"></span>**8.6.2 Optional interfaces**

of the module.

**Trcv** d

the module.

**Trcv** d

c

LIN Transceiver Driver.

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

4

Dio\_WriteChannelGroup Dio.h Service to set a subset of the adjoining bits of a port

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

**[SWS\_LinTrcv\_00165]** dLinTrcv driver shall enable / disable ICU channels only if ref-

34 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

erence is configured for the parameter [LinTrcvIcuChannelRef](#page-43-0).c

There are no configurable interfaces for LIN transceiver driver.

Dio\_WritePort Dio.h Service to set a value of the port.

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

to a specified level.

channel.

module status.

parameter.

*API Function Header File Description*

c

<span id="page-33-0"></span>**8.6.3 Configurable interfaces**

<span id="page-34-0"></span>**9 Sequence diagrams**

Manager.

For all wakeup related sequence diagrams please refer to chapter 9 of ECU State

35 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

<span id="page-35-0"></span>**10 Configuration specification**

<span id="page-35-1"></span>**10.1 How to read this chapter**

LinTrcv.

SWS\_BSWGeneral.

<span id="page-35-3"></span>**10.2.1 Variants**

<span id="page-35-4"></span>**10.2.2 LinTrcv**

<span id="page-35-5"></span>**Module Name** LinTrcv

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-35-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-35-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter "Introduction to configuration specification" in

**[SWS\_LinTrcv\_00174]** dThe LIN Transceiver Driver module shall reject configurations

The following chapters summarize all configuration parameters. The detailed meanings

The following chapters summarize all configuration parameters. The detailed meanings

36 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

with partition mappings which are not supported by the implementation.c

<span id="page-35-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in preceding chapters.

of the parameters describe Chapter [7](#page-14-0) and Chapter [8.](#page-20-0)

**[ECUC\_LinTrcv\_00161] Definition of EcucModuleDef LinTrcv** d

**Description** Configuration of LIN Transceiver Driver module

intend to leave Chapter [10.1](#page-35-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-50-0) specifies published information of the module LinTrcv.

LIN transceiver channel. Any LIN transceiver driver has such LIN

**Included Containers**

LinTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

c

**Container Name Multiplicity Scope / Dependency**

LinTrcvGeneral: EcucParamConfContainerDef

LinTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

+container

LinTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* LinTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+container

[LinTrcvChannel](#page-41-0) 1..\* Container gives LIN transceiver driver information about a single

+parameter

+parameter

+parameter

+parameter

+parameter

[LinTrcvGeneral](#page-37-1) 1 Container gives LIN transceiver driver basic information.

transceiver channels.

LinTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

LinTrcvWakeUpSupport: EcucBooleanParamDef

LinTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

LinTrcvIndex: EcucIntegerParamDef min = 0 max = 255

LinTrcvTimerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> LinTrcvWaitTime: EcucFloatParamDef min = 0 max = 0.000255 lowerMultiplicity = 0 upperMultiplicity = 1

LinTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+destination

+destination

+parameter

+subContainer

**Figure 10.1: Overview about LIN Transceiver Driver configuration containers**

37 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+choice

+choice

AUTOSAR CP R24-11

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinTrcvSpiSequence: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

None: EcucEnumerationLiteralDef

+literal

+literal

Timer\_1us16bit: EcucEnumerationLiteralDef

**[ECUC\_LinTrcv\_00090] Definition of EcucParamConfContainerDef LinTrcvGen-**

<span id="page-37-3"></span>**[ECUC\_LinTrcv\_00001] Definition of EcucBooleanParamDef LinTrcvDevErrorDe-**

<span id="page-37-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

38 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Description** Container gives LIN transceiver driver basic information.

**Parameter Name Multiplicity ECUC ID**

[LinTrcvDevErrorDetect](#page-37-2) 1 [\[ECUC\\_LinTrcv\\_00001\]](#page-37-3) [LinTrcvIndex](#page-38-0) 1 [\[ECUC\\_LinTrcv\\_00153\]](#page-38-1) [LinTrcvTimerType](#page-38-2) 0..1 [\[ECUC\\_LinTrcv\\_00159\]](#page-38-3) [LinTrcvVersionInfoApi](#page-39-0) 1 [\[ECUC\\_LinTrcv\\_00003\]](#page-39-1) [LinTrcvWaitTime](#page-39-2) 0..1 [\[ECUC\\_LinTrcv\\_00160\]](#page-39-3) [LinTrcvWakeUpSupport](#page-40-1) 1 [\[ECUC\\_LinTrcv\\_00107\]](#page-40-2) [LinTrcvEcucPartitionRef](#page-40-3) 0..\* [\[ECUC\\_LinTrcv\\_00162\]](#page-40-4)

<span id="page-37-0"></span>**10.2.3 LinTrcvGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**tect** d

<span id="page-37-1"></span>**Container Name** LinTrcvGeneral **Parent Container** [LinTrcv](#page-35-5)

**Parameter Name** LinTrcvDevErrorDetect **Parent Container** [LinTrcvGeneral](#page-37-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**eral** d

<span id="page-38-1"></span>**[ECUC\_LinTrcv\_00153] Definition of EcucIntegerParamDef LinTrcvIndex** d

**Link time** –

**Post-build time** –

<span id="page-38-3"></span>**[ECUC\_LinTrcv\_00159] Definition of EcucEnumerationParamDef LinTrcvTimer**

<span id="page-38-2"></span>Timer\_1us16bit 16 bit 1us timer

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

39 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-38-0"></span>have the Id 0.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Parameter Name** LinTrcvIndex **Parent Container** [LinTrcvGeneral](#page-37-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Type** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinTrcvTimerType **Parent Container** [LinTrcvGeneral](#page-37-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Type of the Time Service Predefined Timer.

**Range** None None

<span id="page-39-1"></span>**[ECUC\_LinTrcv\_00003] Definition of EcucBooleanParamDef LinTrcvVersionInfo**

**Description** Switches version information API on and off. If switched off, function need not be

**Link time** –

<span id="page-39-2"></span>**Post-build time** –

<span id="page-39-3"></span>**[ECUC\_LinTrcv\_00160] Definition of EcucFloatParamDef LinTrcvWaitTime** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

40 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

**Description** Wait time for transceiver state changes in seconds.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-39-0"></span>present in compiled code. True: Is used False: Is not used

**Api** d

c

c

**Parameter Name** LinTrcvVersionInfoApi **Parent Container** [LinTrcvGeneral](#page-37-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinTrcvWaitTime **Parent Container** [LinTrcvGeneral](#page-37-1)

**Type** EcucFloatParamDef **Range** [0 .. 2.55E-4]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-40-2"></span>**[ECUC\_LinTrcv\_00107] Definition of EcucBooleanParamDef LinTrcvWakeUpSup-**

**Description** Informs whether wake up is supported or not. In case wake up is not supported by LIN

**Pre-compile time** X All Variants

True: Is used False: Is not used

**Link time** –

**Post-build time** –

<span id="page-40-3"></span>dependency: LinTrcvWakeupByBusUsed

**Description** Maps the Lin transceiver driver to zero or multiple ECUC partitions to make the modules API available in this partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_LinTrcv\_00091] Definition of EcucParamConfContainerDef LinTrcvChan-**

41 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

<span id="page-40-4"></span>**[ECUC\_LinTrcv\_00162] Definition of EcucReferenceDef LinTrcvEcucPartitionRef**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-40-1"></span>transceiver hardware the setting shall be false. The wake up ability may be switched on

or off for each channel of one LIN transceiver by LinTrcvWakeupSourceRef.

**port** d

c

d

c

**nel** d

**Parameter Name** LinTrcvWakeUpSupport

**Type** EcucBooleanParamDef

**Parameter Name** LinTrcvEcucPartitionRef **Parent Container** [LinTrcvGeneral](#page-37-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

<span id="page-40-0"></span>**10.2.4 LinTrcvChannel**

**Value Configuration Class**

**Parent Container** [LinTrcvGeneral](#page-37-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Container Name** LinTrcvChannel **Parent Container** [LinTrcv](#page-35-5)

**Parameter Name** LinTrcvChannelId **Parent Container** [LinTrcvChannel](#page-41-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Description** Container gives LIN transceiver driver information about a single LIN transceiver

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Description** Unique identifier of the LIN Transceiver Channel.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

42 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

[LinTrcvChannelId](#page-41-1) 1 [\[ECUC\\_LinTrcv\\_00011\]](#page-41-2) [LinTrcvChannelUsed](#page-42-1) 1 [\[ECUC\\_LinTrcv\\_00004\]](#page-42-2) [LinTrcvWakeupByBusUsed](#page-42-0) 1 [\[ECUC\\_LinTrcv\\_00006\]](#page-42-3) [LinTrcvChannelEcucPartitionRef](#page-42-4) 0..1 [\[ECUC\\_LinTrcv\\_00163\]](#page-42-5) [LinTrcvIcuChannelRef](#page-43-0) 0..1 [\[ECUC\\_LinTrcv\\_00157\]](#page-43-1) [LinTrcvWakeupSourceRef](#page-43-2) 0..1 [\[ECUC\\_LinTrcv\\_00012\]](#page-43-3)

[LinTrcvAccess](#page-46-1) 1 Container gives LIN transceiver driver access about a single LIN

<span id="page-41-2"></span>**[ECUC\_LinTrcv\_00011] Definition of EcucIntegerParamDef LinTrcvChannelId** d

**Pre-compile time** X All Variants

<span id="page-41-1"></span>transceiver channel.

<span id="page-41-0"></span>channel. Any LIN transceiver driver has such LIN transceiver channels.

<span id="page-42-2"></span>**[ECUC\_LinTrcv\_00004] Definition of EcucBooleanParamDef LinTrcvChannel**

**Pre-compile time** X All Variants

**Used** d

c

c

**titionRef** d

**BusUsed** d

**Parameter Name** LinTrcvChannelUsed **Parent Container** [LinTrcvChannel](#page-41-0)

**Type** EcucBooleanParamDef

**Parameter Name** LinTrcvWakeupByBusUsed

**Type** EcucBooleanParamDef

**Parameter Name** LinTrcvChannelEcucPartitionRef

is mapped to.

**Parent Container** [LinTrcvChannel](#page-41-0)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinTrcvChannel](#page-41-0)

**Multiplicity** 0..1

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Shall the related LIN transceiver channel be used?

<span id="page-42-1"></span>True: Is used False Is not used

**Link time** –

**Post-build time** –

<span id="page-42-3"></span>**[ECUC\_LinTrcv\_00006] Definition of EcucBooleanParamDef LinTrcvWakeupBy**

**Description** Is wake up by bus supported? If LIN transceiver hardware does not support wake up by

TRUE = Is used. FALSE = Is not used.

**Link time** –

**Post-build time** –

dependency: LinTrcvWakeUpSupport

<span id="page-42-5"></span>**[ECUC\_LinTrcv\_00163] Definition of EcucReferenceDef LinTrcvChannelEcucPar-**

**Description** Maps one single Lin transceiver channel to zero or one ECUC partitions. The ECUC

<span id="page-42-4"></span>5

43 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

is TRUE or FALSE depending whether it is used or not.

**Pre-compile time** X All Variants

<span id="page-42-0"></span>bus value is always FALSE. If LIN transceiver hardware supports wake up by bus value

partition referenced is a subset of the ECUC partitions where the Lin transceiver driver

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-43-0"></span>**Post-build time** –

**Description** Reference to the IcuChannel to enable/disable the interrupts for wakeups.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-43-3"></span>**[ECUC\_LinTrcv\_00012] Definition of EcucReferenceDef LinTrcvWakeupSource**

<span id="page-43-2"></span>needed if LinTrcvWakeupByBusUsed is true. Implementation Type: reference to EcuM\_

**Description** Reference to a wakeup source in the EcuM configuration. This reference is only

**Link time** –

5

44 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

WakeupSourceType.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Type** Symbolic name reference to EcuMWakeupSource

<span id="page-43-1"></span>**[ECUC\_LinTrcv\_00157] Definition of EcucReferenceDef LinTrcvIcuChannelRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Reference to EcucPartition

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** LinTrcvWakeupSourceRef

**Parent Container** [LinTrcvChannel](#page-41-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** LinTrcvIcuChannelRef **Parent Container** [LinTrcvChannel](#page-41-0)

**Type** Symbolic name reference to IcuChannel

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

4

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: LinTrcvWakeupByBusUsed

**[SWS\_LinTrcv\_00176]** dThe ECUC partitions referenced by [LinTrcvChannelE](#page-42-4)[cucPartitionRef](#page-42-4) shall be a subset of the ECUC partitions referenced by [LinTr-](#page-40-3)

**[SWS\_LinTrcv\_00178]** dIf [LinTrcvEcucPartitionRef](#page-40-3) references one or more ECUC partitions, [LinTrcvChannelEcucPartitionRef](#page-42-4) shall have a multiplicity of

**[SWS\_LinTrcv\_00177]** d[LinTrcvChannel](#page-41-0) and LinChannel of one communication

45 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

one and reference one of these ECUC partitions as well.c

channel shall all reference the same ECUC partition.c

**Value Configuration Class**

[cvEcucPartitionRef](#page-40-3).c

c

**Scope / Dependency** scope: ECU

LinTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> LinTrcvChannelUsed: EcucBooleanParamDef defaultValue = true

min = 0 max = 255 withAuto = true symbolicNameValue = true

LinTrcvChannelId: EcucIntegerParamDef

LinTrcvWakeupByBusUsed: EcucBooleanParamDef defaultValue = false

+parameter

+reference

+parameter

+parameter

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

+destination

LinTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

LinTrcvIcuChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+reference

+reference

<span id="page-45-0"></span>**10.2.5 LinTrcvAccess**

+subContainer

LinTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: LinTrcvChannel configuration container**

**[ECUC\_LinTrcv\_00154] Definition of EcucChoiceContainerDef LinTrcvAccess** d

46 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

LinTrcvWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true AUTOSAR CP R24-11

EcuMWakeupSourceId: EcucIntegerParamDef

symbolicNameValue = true

min = 5 max = 31

IcuChannelId: EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

LinTrcvSpiSequence: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+choice

+destination

<span id="page-46-1"></span>accessing ports and port pins. In addition relation between LIN transceiver hardware pin names and Dio port access information is given. If a LIN transceiver hardware has no Dio interface,

sequence. One SPI sequence used by LIN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. LIN transceiver driver may use one sequence to access n LIN transceiver hardwares chips of the same type or n sequences are used to access one single LIN transceiver hardware chip. If a LIN transceiver hardware has no SPI interface, there is no instance of this container.

> LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

max = 255

+destination

**Figure 10.3: LinTrcvAccess configuration container**

**[ECUC\_LinTrcv\_00094] Definition of EcucParamConfContainerDef LinTrcvDioAc-**

47 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

+parameter

SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true

there is no instance of this container.

+choice

**Choice Container Name** LinTrcvAccess **Parent Container** [LinTrcvChannel](#page-41-0)

**Container Name Multiplicity Scope / Dependency**

LinTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

LinTrcvSpiSequence: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+reference

<span id="page-46-0"></span>**10.2.6 LinTrcvDioAccess**

**cess** d

LinTrcvSpiSequenceName: EcucReferenceDef requiresSymbolicNameValue = true

**No Included Parameters**

**Container Choices**

c

**Description** Container gives LIN transceiver driver access about a single LIN transceiver channel.

[LinTrcvDioAccess](#page-47-1) 0..1 Container gives LIN transceiver driver information about

[LinTrcvSpiSequence](#page-49-1) 0..1 Container gives LIN transceiver driver information about one SPI

**Container Name** LinTrcvDioAccess **Parent Container** [LinTrcvAccess](#page-46-1)

<span id="page-47-0"></span>**10.2.7 LinTrcvDioChannelAccess**

<span id="page-47-2"></span>**Container Name** LinTrcvDioChannelAccess **Parent Container** [LinTrcvDioAccess](#page-47-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**ChannelAccess** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Container gives LIN transceiver driver information about accessing ports and port pins.

[LinTrcvDioChannelAccess](#page-47-2) 1..\* Container gives DIO channel access by single Lin transceiver channel.

**[ECUC\_LinTrcv\_00158] Definition of EcucParamConfContainerDef LinTrcvDio**

48 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

**Description** Container gives DIO channel access by single Lin transceiver channel.

[LinTrcvHardwareInterfaceName](#page-48-0) 1 [\[ECUC\\_LinTrcv\\_00009\]](#page-48-1) [LinTrcvDioSymRefName](#page-48-2) 1 [\[ECUC\\_LinTrcv\\_00102\]](#page-48-3)

**Parameter Name Multiplicity ECUC ID**

instance of this container.

**Container Name Multiplicity Scope / Dependency**

<span id="page-47-1"></span>In addition relation between LIN transceiver hardware pin names and Dio port access information is given. If a LIN transceiver hardware has no Dio interface, there is no

<span id="page-48-1"></span>**[ECUC\_LinTrcv\_00009] Definition of EcucStringParamDef LinTrcvHardwareInter-**

**Description** LIN transceiver hardware interface name. It is typically the name of a pin. From a Dio

<span id="page-48-0"></span>point of view it is either a port, a single channel or a channel group. Depending on this fact either LINTRCV\_DIO\_PORT\_SYMBOLIC\_NAME or LINTRCV\_DIO\_CHANNEL\_ SYMBOLIC\_NAME or LINTRCV\_DIO\_CHANNEL\_GROUP\_SYMBOLIC\_NAME shall reference a Dio configuration. The LIN transceiver driver implementation description

<span id="page-48-2"></span>replaces the LINTRCV\_DIO\_PORT\_SYM\_NAME, LINTRCV\_DIO\_CHANNEL\_SYM\_ NAME and LINTRCV\_DIO\_GROUP\_SYM\_NAME references in the Lin Trcv SWS.

shall list up this name for the appropriate LIN transceiver hardware.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-48-3"></span>**[ECUC\_LinTrcv\_00102] Definition of EcucChoiceReferenceDef LinTrcvDioSym**

**Description** Choice Reference to a DIO Port, DIO Channel or DIO Channel Group. This reference

**Link time** –

**Post-build time** –

49 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

**Pre-compile time** X All Variants

**Type** Choice reference to [ DioChannel, DioChannelGroup, DioPort ]

**faceName** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**RefName** d

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** LinTrcvDioSymRefName **Parent Container** [LinTrcvDioChannelAccess](#page-47-2)

**Parameter Name** LinTrcvHardwareInterfaceName **Parent Container** [LinTrcvDioChannelAccess](#page-47-2)

DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

DioPort: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

+destination

+destination

+destination

+subContainer

+subContainer

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-49-0"></span>**10.2.8 LinTrcvSpiSequence**

**Container Name** LinTrcvSpiSequence **Parent Container** [LinTrcvAccess](#page-46-1)

**quence** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

+reference

+parameter

LinTrcvHardwareInterfaceName: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.4: LinTrcvDioAccess configuration container**

**[ECUC\_LinTrcv\_00155] Definition of EcucParamConfContainerDef LinTrcvSpiSe-**

**Description** Container gives LIN transceiver driver information about one SPI sequence. One SPI

SPI interface, there is no instance of this container.

50 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

**Parameter Name Multiplicity ECUC ID**

[LinTrcvSpiSequenceName](#page-50-1) 1 [\[ECUC\\_LinTrcv\\_00156\]](#page-50-2)

<span id="page-49-1"></span>sequence used by LIN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. LIN transceiver driver may use one sequence to access n LIN transceiver hardwares chips of the same type or n sequences are used to access one single LIN transceiver hardware chip. If a LIN transceiver hardware has no

LinTrcvDioSymRefName: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-50-2"></span>**[ECUC\_LinTrcv\_00156] Definition of EcucReferenceDef LinTrcvSpiSequence**

<span id="page-50-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

For details refer to the chapter "Published Information" in SWS\_BSWGeneral.

51 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

dependency: SpiSequence

**Name** d

c

**Parameter Name** LinTrcvSpiSequenceName **Parent Container** [LinTrcvSpiSequence](#page-49-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-50-0"></span>**10.3 Published Information**

**Description** Reference to a Spi sequence configuration container.

**Type** Symbolic name reference to SpiSequence

<span id="page-51-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00336, SRS\_BSW\_00344, SRS\_BSW\_00383, SRS\_BSW\_-

SRS\_Lin\_01574, SRS\_Lin\_01539, SRS\_Lin\_01544

52 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

dThese requirements are not applicable to this specification.c

00384, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00416, SRS\_BSW\_- 00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_- 00433, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_Lin\_01576, SRS\_Lin\_01504, SRS\_Lin\_01522, SRS\_Lin\_01560, SRS\_Lin\_01577, SRS\_Lin\_01551, SRS\_Lin\_01568, SRS\_Lin\_01569, SRS\_Lin\_01564, SRS\_Lin\_01546, SRS\_Lin\_01549, SRS\_Lin\_01571, SRS\_Lin\_01515, SRS\_Lin\_01502, SRS\_Lin\_01558, SRS\_Lin\_01523, SRS\_Lin\_01553, SRS\_Lin\_01552, SRS\_Lin\_01503, SRS\_Lin\_01555, SRS\_Lin\_01547, SRS\_Lin\_01572, SRS\_Lin\_01556, SRS\_Lin\_01579, SRS\_Lin\_01540, SRS\_Lin\_01545, SRS\_Lin\_01534,

**[SWS\_LinTrcv\_NA\_00999]**

<span id="page-52-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

**TOSAR Release R24-11**

<span id="page-52-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-52-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-52-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**Number Heading**

**Number Heading**

[SWS\_LinTrcv\_00175]

[\[ECUC\\_LinTrcv\\_-](#page-40-4)

[00162\]](#page-40-4)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-52-1"></span>**B.1 Traceable item history of this document according to AU-**

Definition of EcucReferenceDef LinTrcvEcucPartitionRef

**Table B.1: Changed Specification Items in R24-11**

**Table B.2: Deleted Specification Items in R24-11**

53 of 53 Document ID 257: AUTOSAR\_CP\_SWS\_LINTransceiverDriver

[\[SWS\\_LinTrcv\\_91003\]](#page-32-4) Definition of optional interfaces requested by module LinTrcv