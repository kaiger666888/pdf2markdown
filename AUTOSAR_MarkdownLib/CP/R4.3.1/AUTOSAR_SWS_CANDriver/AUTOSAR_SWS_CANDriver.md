1 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of CAN Driver

 Added new reqirements SWS\_CAN\_00497, SWS\_CAN\_00498, SWS\_CAN\_00499, and

SWS\_CAN\_00496 Modified reqirements ECUC\_Can\_00445, SWS\_CAN\_00487, SWS\_CAN\_00469, SWS\_CAN\_00475, and

SWS\_CAN\_00479 Removed reqirements

SWS\_Can\_00414

Functions'

Editorial changes

documentation

RT to

SWS\_CAN\_00476, and

table(s) of chapter 'Scheduled

Modified range of Can\_IdType and

CAN\_CHANGE\_BAUDRATE\_API

Removed chapter(s) on change

Removed the 'Timing' row from the API

CAN\_CHANGE\_BAUDRATE\_SUPPO

**Date Version Changed by Change Description**

Release Management

Release Management

31.03.2014 4.3.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Classification** Standard

**Document Identification No** 011

**Document Version** 4.3.0 **Document Status** Final **Part of Release** 4.1 **Revision** 3

31.10.2013 4.2.0 AUTOSAR

Added support for Pretended

error classification table Corrected the sequence for

Can\_ChangeBaudrate and

Can\_SetBaudrate API

Added sub container

 Updated description of ECUC\_Can\_00321

> SWS\_Can\_00370 to Can\_Mainfunction\_Mode

 Updated description of SWS\_Can\_00279

CanGeneral

container

parameter

Configurable API

Updated Can\_CheckWakeup as

Can\_CheckBaudrate API are

due to CAN communication Changed Can\_InitController to Can\_ChangeBaudrate Added Can\_CheckBaudrate

CAN\_E\_PARAM\_BAUDRATE to the

EcuM\_SetWakeupEvent in section 7.7

 Added support to have more than one CanMailbox per HRH in order to receive back to back messages

deprecated and will be replaced by

 Added SWS\_Can\_00461 to capture - Detection of Power ON of controller

CanMainFunctionRWPeriods to

Changed Can\_SetControllerMode in

Added CanControllerDefaultBaudrate

SWS\_Can\_00447 to capture Possible

Updated description of CAN321

 Changed "Module Short Name" (MODULENAME) to "Module

 Added SWS\_Can\_00445, SWS\_Can\_00446 and

loss of CAN Wakeup

Abbreviation" (MAB)

Changed CanHardwareObject

Networking Add DET error

2 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

28.02.2013 4.1.0 AUTOSAR

02.11.2011 4.0.0 AUTOSAR

Administration

Administration

 Modified SWS\_Can\_00111 to correct the "Version Checking" information

SWS\_Can\_00435 to SWS\_Can\_00440 to introduce Can\_GeneralTypes.h.

SWS\_Can\_00442 to introduce multiple

optional callback on every reception of

 General improvements of requirements in preparation of CT-development. Can\_MainFunction\_Mode added to

support asynchronous controller state

Limited number of supported message

Description of CAN controller state

- Tables generated from UML-models, - General improvements of requirements in preparation of CT-development. - Functions Can\_MainFunction\_Write,

Can\_MainFunction\_WakeUp changed

Can\_MainFunction\_Read, Can\_MainFunction\_BusOff and

- Cycle Parameters added for new

- Wakeup concept added (Chapter 7.7)

- Document meta information extended

to scheduled functions

and addition of function Can\_Cbk\_CheckWakeup

- Small layout adaptations made

scheduled functions

SWS\_Can\_00444 to provide an

Added new requirements

 Added new requirements SWS\_Can\_00441 and

 Added new requirements SWS\_Can\_00443 and

poll cycles

a LPDU

change

objects removed

transitions improved Debbuging concept added Legal disclaimer revised

Legal disclaimer revised

Table formatting corrected

3 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

15.10.2010 3.1.0 AUTOSAR

30.11.2009 3.0.0 AUTOSAR

23.06.2008 2.2.2 AUTOSAR

24.01.2008 2.2.1 AUTOSAR

30.11.2007 2.2.0 AUTOSAR

Administration

Administration

Administration

Administration

Administration

- File structure reworked (chapter [5.5\)](#page-17-0) - Removed return value CAN\_WAKEUP in function Can\_SetControllerMode

- Renamed CanIf\_ControllerWakeup to

- Reworked development errors (chapter

- Removed implementation specific

- Changed timing of cyclic functions to

- Reworked "Scope" for all configuration

Document structure adapted to common

 clarified development and production error handling and function abortion

multiplexed transmission and TX

configuration description according

individual main functions for RX TX

- Replaced by CAN\_NOT\_OK

CanIf\_SetWakeupEvent

description in Can\_Write

variables (chapter [10.2\)](#page-82-0) - Legal disclaimer revised - Release notes added - "Advice for users" revised - "Revision Information" added

Release 2.0 SWS Template

cancellation version check

template

and status

Initial release

"fixed cyclic"

[0\)](#page-54-0)

4 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

31.01.2007 2.1.0 AUTOSAR

21.04.2006 2.0.0 AUTOSAR

31.05.2005 1.0.0 AUTOSAR

Administration

Administration

Administration

5 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

This specification and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed

The material contained in this specification is protected by copyright and other types of Intellectual Property Rights. The commercial exploitation of the material contained

This specification may be utilized or reproduced without any modification, in any form

For any other purpose, no part of the specification may be utilized or reproduced, in

The AUTOSAR specifications have been developed for automotive applications only.

AUTOSAR specifications may contain exemplary items (exemplary reference models, "use cases", and/or references to exemplary technical solutions, devices,

Any such exemplary items are contained in the specifications for illustration purposes only, and they themselves are not part of the AUTOSAR Standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR conformance of products actually implementing such exemplary items, imply that intellectual property rights covering such exemplary items are licensed under the

in this specification requires a license to such Intellectual Property Rights.

any form or by any means, without permission in writing from the publisher.

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

They have neither been developed, nor tested for non-automotive applications.

to it shall not be liable for any use of the specification.

or by any means, for informational purposes only.

same rules as applicable to the AUTOSAR Standard.

**Disclaimer**

**Advice for users** 

processes or software).

9 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**1 Introduction and functional overview**

controllers that are belonging to the same CAN Hardware Unit.

a hardware independent API to the upper layer.

belong to the same CAN Hardware Unit.

Acronyms and abbreviations and a diagram in [\[5\].](#page-13-2)

document).

also SRS\_SPAL\_12092).

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module CAN Driver (called "Can module" in this

The Can module is part of the lowest layer, performs the hardware access and offers

The only upper layer that has access to the Can module is the CanIf module (see

The Can module provides services for initiating transmissions and calls the callback functions of the CanIf module for notifying events, independently from the hardware. Furthermore, it provides services to control the behavior and state of the CAN

Several CAN controllers can be controlled by a single Can module as long as they

For a closer description of CAN controller and CAN Hardware Unit see chapter

10 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Description:*

(SDU). (see [\[19\]\)](#page-14-2)

PDU. (see [\[19\]\)](#page-14-2)

ISR Interrupt Service Routine

MCAL Microcontroller Abstraction Layer

behavior.

SPAL Standard Peripheral Abstraction Layer ICOM Intelligent Communication Controller

CAN controller A CAN controller serves exactly one physical channel.

represented by one CAN driver.

CAN L-PDU Data Link Layer Protocol Data Unit. Consists of Identifier, DLC and Data

CAN L-SDU Data Link Layer Service Data Unit. Data that is transported inside the L-

Hardware Object A CAN hardware object is defined as a PDU buffer inside the CAN RAM

DLC Data Length Code (part of L-PDU that describes the SDU length)

HRH can be used to optimize software filtering.

L-PDU Handle The L-PDU handle is defined and placed inside the CanIf module layer.

Physical Channel A physical channel represents an interface from a CAN controller to the

Priority The Priority of a CAN L-PDU is represented by the CAN Identifier. The

SFR Special Function Register. Hardware register that controls the controller

with information for Tx/Rx processing.

priority L-PDU already won the arbitration.

access different networks.

A CAN Hardware Unit may consists of one or multiple CAN controllers of the same type and one or multiple CAN RAM areas. The CAN Hardware Unit is either on-chip, or an external device. The CAN Hardware Unit is

of the CAN hardware unit / CAN controller. A Hardware Object is defined

as L-PDU buffer inside the CAN RAM of the CAN Hardware Unit.

objects that are configured as hardware transmit buffer pool.

pending low-priority L-PDU in the same transmit hardware object.

A time gap occurs between two consecutive transmit L-PDUs. In this case a lower priority L-PDU from another node can prevent sending the own higher priority L-PDU. Here the higher priority L-PDU cannot participate in arbitration during network access because the lower

The Hardware Receive Handle (HRH) is defined and provided by the CAN Driver. Each HRH typically represents just one hardware object. The

The Hardware Transmit Handle (HTH) is defined and provided by the CAN Driver. Each HTH typically represents just one or multiple hardware

Transmission of a high-priority L-PDU is prevented by the presence of a

Typically each handle represents an L-PDU, which is a constant structure

CAN Network. Different physical channels of the CAN hardware unit may

lower the numerical value of the identifier, the higher the priority.

*Abbreviation / Acronym:*

CAN Hardware

Unit

Hardware Receive Handle

Hardware

Transmit Handle

Inner Priority Inversion

Outer Priority Inversion

(HRH)

(HTH)

11 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

"If only a single transmit buffer is used inner priority inversion may occur. Because of low priority a message stored in the buffer waits until the "traffic on the bus calms down". During the waiting time this message could prevent a message of higher priority generated by the same microcontroller from being transmitted over the bus."

<span id="page-10-0"></span>**2.1 Priority Inversion**

 1

Picture and text by CiA (CAN in Automation)

V4.3.0 R4.1 Rev 3

1

12 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The CAN Hardware Unit combines one or several CAN controllers, which may be located on-chip or as external standalone devices of the same type, with common or

to avoid the outer priority inversion under all the scenarios mentioned."<sup>2</sup>

<span id="page-11-0"></span>**2.2 CAN Hardware Unit**

separate Hardware Objects.

Text and image by CiA (CAN in Automation)

 2

"The problem of outer priority inversion may occur in some CAN implementations. Let us assume that a CAN node wishes to transmit a package of consecutive messages with high priority, which are stored in different message buffers. If the interframe space between these messages on the CAN network is longer than the minimum space defined by the CAN standard, a second node is able to start the transmission of a lower priority message. The minimum interframe space is determined by the Intermission field, which consists of 3 recessive bits. A message, pending during the transmission of another message, is started during the Bus Idle period, at the earliest in the bit following the Intermission field. The exception is that a node with a waiting transmission message will interpret a dominant bit at the third bit of Intermission as Start-of-Frame bit and starts transmission with the first identifier bit without first transmitting an SOF bit. The internal processing time of a CAN module has to be short enough to send out consecutive messages with the minimum interframe space

Physical Channel A

Physical Channel B

13 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Following figure shows a CAN Hardware Unit consisting of two CAN controllers

CAN Transceiver A

CAN Bus A

CAN Bus B

CAN Transceiver B

Tx A Rx A

Tx B Rx B

CAN Hardware Unit CAN Controllers with Mailboxes

connected to two Physical Channels:

Message Object Mailbox A

CAN Controller A

CAN Controller B

Message Object Mailbox B

14 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SWS\_CANInterface.pdf

<span id="page-13-4"></span>[7] Specification of ECU State Manager

AUTOSAR\_SWS\_MCUDriver.pdf

[10] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-13-5"></span>[12] Specification of SPI Handler/Driver

[13] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[14] Specification of BSW Scheduler AUTOSAR\_SWS\_BSW\_Scheduler.pdf

<span id="page-13-9"></span>[11] Specification of C Implementation Rules AUTOSAR\_TR\_CImplementationRules.pdf

AUTOSAR\_SWS\_SPIHandlerDriver.doc.pdf

[15] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[9] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

<span id="page-13-3"></span>[8] Specification of MCU Driver

[6] Specification of Development Error Tracer

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_DevelopmentErrorTracer.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture..pdf

<span id="page-13-6"></span>[2] General Requirements on Basic Software Modules

<span id="page-13-1"></span>**3.1 Input documents** 

<span id="page-13-8"></span>[4] Requirements on CAN

[1] Layered Software Architecture

<span id="page-13-7"></span>[3] General Requirements on SPAL

AUTOSAR\_SRS\_CAN.pdf

<span id="page-13-2"></span>[5] Specification of CAN Interface

15 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

[16] List of Basis Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-14-3"></span>[17] General Specification of Basic Software Modules

<span id="page-14-2"></span>[19] ISO-IEC 7498-1 – OSI Basic Reference Model

<span id="page-14-1"></span>[20] HIS – Joint Subset of the MISRA C Guidelines

BSW General), which is also valid for CAN Driver.

[18] ISO11898 – Road vehicles - Controller area network (CAN)

AUTOSAR provides a General Specification on Basic Software modules [\[17\]](#page-14-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-14-0"></span>**3.2 Related standards and norms**

**3.3 Related specification**

required specification for CAN Driver.

16 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-15-0"></span>**4 Constraints and assumptions**

The Can module does not support CAN remote frames.

remote transmission requests.⌋(SRS\_Can\_01147)

<span id="page-15-2"></span>remote transmission requests.⌋(SRS\_Can\_01147)

**4.2 Applicability to car domains**

concerned CAN controllers separately.

A CAN controller always corresponds to one physical channel. It is allowed to connect physical channels on bus side. Regardless the CanIf module will treat the

A few CAN hardware units support the possibility to combine several CAN controllers by using the CAN RAM, to extend the number of message objects for one CAN controller. These combined CAN controller are handled as one controller by the Can

<span id="page-15-4"></span>**[SWS\_Can\_00237]** ⌈The Can module shall not transmit messages triggered by

<span id="page-15-3"></span>**[SWS\_Can\_00236]** ⌈The Can module shall initialize the CAN HW to ignore any

The Can module can be used for any application, where the CAN protocol is used.

<span id="page-15-1"></span>**4.1 Limitations**

module.

, the Can module shall use

17 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

In this case the CAN driver is not any more part of the µC abstraction layer but put part of the ECU abstraction layer. Therefore it is (theoretically) allowed to use any µC abstraction layer driver it needs.

<span id="page-16-0"></span>**5 Dependencies to other modules**

any service of other drivers.⌋(SRS\_BSW\_00005)

**[SWS\_Can\_00242]** ⌈If an off-chip CAN controller is used<sup>3</sup>

services of other MCAL drivers (e.g. SPI).⌋(SRS\_BSW\_00005)

The sequence of initialization of different drivers is partly specified in [\[7\].](#page-13-4)

The configuration elements described in chapter 10 can be referenced by other BSW

**[SWS\_Can\_00238]** ⌈If the CAN controller is on-chip, the Can module shall not use

**[SWS\_Can\_00239]** ⌈The function Can\_Init shall initialize all on-chip hardware resources that are used by the CAN controller. The only exception to this is the digital I/O pin configuration (of pins used by CAN), which is done by the port

**[SWS\_Can\_00240]** ⌈The Mcu module (SPAL see [\[8\]\)](#page-13-3) shall configure register settings

Implementation hint: The Mcu module shall be initialized before initializing the Can

Implementation hint: If the Can module uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the

<span id="page-16-4"></span>**[SWS\_Can\_00244]** ⌈The Can module shall use the synchronous APIs of the underlying MCAL drivers and shall not provide callback functions that can be called

Thus the type of connection between µC and CAN Hardware Unit has only impact on

**[SWS\_Can\_00280]** ⌈In special hardware cases, the Can module shall poll for events

**[SWS\_Can\_00281]** ⌈The Can module shall use the free running timer provided by the system service for timeout detection in case the hardware does not react in the

expected time (hardware malfunction) to prevent endless loops.⌋()

<span id="page-16-1"></span>**5.1 Static Configuration**

<span id="page-16-2"></span>modules for their configuration.

**5.2 Driver Services**

driver.⌋(SRS\_BSW\_00377)

module.

Can module.

by the MCAL drivers.⌋()

**5.3 System Services**

of the hardware.⌋()

 3

<span id="page-16-3"></span>implementation and not on the API.

that are 'shared' with other modules.⌋()

18 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Implementation hint: The blocking time of the Can module function that is waiting for hardware reaction shall be shorter than the CAN main function (i.e. Can\_MainFunction\_Read) trigger period, because the CAN main functions can't be

<span id="page-17-4"></span>**[SWS\_Can\_00058]** ⌈The Can module interacts among other modules (eg. Diagnostic Event Manager (DEM), Development Error Tracer (DET), Ecu State Manager (ECUM)) with the CanIf module in a direct way. This document never specifies the actual origin of a request or the actual destination of a notification. The

<span id="page-17-0"></span>driver only sees the CanIf module as origin and destination.⌋(SRS\_SPAL\_12092)

<span id="page-17-1"></span>used for that purpose.

**5.5 File structure**

<span id="page-17-3"></span>**[SWS\_Can\_00034]** ⌈

<span id="page-17-2"></span>**5.5.1 Header file structure**

**5.4 Can module Users**

19 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Figure 5-1: File structure for the Can module**⌋(SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00346, SRS\_BSW\_00158, SRS\_BSW\_00435, SRS\_BSW\_00436,

**[SWS\_Can\_00436]** ⌈Can\_GeneralTypes.h shall contain all types and constants that

**[SWS\_Can\_00388]** ⌈The header file Can.h shall include the header file

**[SWS\_Can\_00435]** ⌈The Can.h file shall include Can\_GeneralTypes.h.⌋()

are shared among the AUTOSAR CAN modules Can, CanIf and CanTrcv.⌋()

SRS\_BSW\_00348, SRS\_BSW\_00301)

<span id="page-18-0"></span>ComStack\_Types.h.⌋()

20 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The Can module does not provide callback functions (no Can\_Cbk.h, see also

**[SWS\_Can\_00390]** ⌈The Can module shall include the header file EcuM\_Cbk.h, in which the callback functions called by the Can module at the Ecu State Manager

**[SWS\_Can\_00391]** ⌈Can module implementations for off-chip CAN controllers shall include the header file Spi.h. By this inclusion, the APIs to access an external CAN

**[SWS\_Can\_00397]** ⌈The Can module shall include the header file Os.h file. By this inclusion, the API to read a free running timer value (GetCounterValue) provided by

**[SWS\_Can\_00035]** ⌈

[SWS\\_Can\\_00244\)](#page-16-4) ⌋()

module are declared.⌋()

controller by the SPI module [\[12\]](#page-13-5) are included.⌋()

the system service shall be included.⌋()

21 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-20-0"></span>**6 Requirements traceability**

**Requirement Description Satisfied by**

- - SWS\_Can\_00035 - - SWS\_Can\_00056 - - SWS\_Can\_00109 - - SWS\_Can\_00174 - - SWS\_Can\_00175 - - SWS\_Can\_00177 - - SWS\_Can\_00178 - - SWS\_Can\_00179 - - SWS\_Can\_00180 - - SWS\_Can\_00181 - - SWS\_Can\_00183 - - SWS\_Can\_00184 - - SWS\_Can\_00185 - - SWS\_Can\_00186 - - SWS\_Can\_00196 - - SWS\_Can\_00197 - - SWS\_Can\_00198 - - SWS\_Can\_00199 - - SWS\_Can\_00200 - - SWS\_Can\_00202 - - SWS\_Can\_00204 - - SWS\_Can\_00205 - - SWS\_Can\_00206 - - SWS\_Can\_00208 - - SWS\_Can\_00209 - - SWS\_Can\_00210 - - SWS\_Can\_00215 - - SWS\_Can\_00216 - - SWS\_Can\_00217 - - SWS\_Can\_00218 - - SWS\_Can\_00219 - - SWS\_Can\_00220 - - SWS\_Can\_00221 - - SWS\_Can\_00222 - - SWS\_Can\_00224 - - SWS\_Can\_00225

22 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

- - SWS\_Can\_00226 - - SWS\_Can\_00227 - - SWS\_Can\_00228 - - SWS\_Can\_00230 - - SWS\_Can\_00240 - - SWS\_Can\_00244 - - SWS\_Can\_00255 - - SWS\_Can\_00256 - - SWS\_Can\_00258 - - SWS\_Can\_00259 - - SWS\_Can\_00260 - - SWS\_Can\_00261 - - SWS\_Can\_00262 - - SWS\_Can\_00263 - - SWS\_Can\_00264 - - SWS\_Can\_00265 - - SWS\_Can\_00266 - - SWS\_Can\_00267 - - SWS\_Can\_00268 - - SWS\_Can\_00269 - - SWS\_Can\_00270 - - SWS\_Can\_00275 - - SWS\_Can\_00276 - - SWS\_Can\_00280 - - SWS\_Can\_00281 - - SWS\_Can\_00282 - - SWS\_Can\_00283 - - SWS\_Can\_00284 - - SWS\_Can\_00290 - - SWS\_Can\_00294 - - SWS\_Can\_00299 - - SWS\_Can\_00300 - - SWS\_Can\_00360 - - SWS\_Can\_00361 - - SWS\_Can\_00362 - - SWS\_Can\_00363 - - SWS\_Can\_00368 - - SWS\_Can\_00369 - - SWS\_Can\_00370

23 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

- - SWS\_Can\_00373 - - SWS\_Can\_00379 - - SWS\_Can\_00384 - - SWS\_Can\_00385 - - SWS\_Can\_00386 - - SWS\_Can\_00388 - - SWS\_Can\_00390 - - SWS\_Can\_00391 - - SWS\_Can\_00395 - - SWS\_Can\_00397 - - SWS\_Can\_00398 - - SWS\_Can\_00404 - - SWS\_Can\_00405 - - SWS\_Can\_00408 - - SWS\_Can\_00409 - - SWS\_Can\_00410 - - SWS\_Can\_00411 - - SWS\_Can\_00412 - - SWS\_Can\_00413 - - SWS\_Can\_00415 - - SWS\_Can\_00416 - - SWS\_Can\_00417 - - SWS\_Can\_00419 - - SWS\_Can\_00420 - - SWS\_Can\_00422 - - SWS\_Can\_00423 - - SWS\_Can\_00425 - - SWS\_Can\_00426 - - SWS\_Can\_00427 - - SWS\_Can\_00429 - - SWS\_Can\_00432 - - SWS\_Can\_00433 - - SWS\_Can\_00434 - - SWS\_Can\_00435 - - SWS\_Can\_00436 - - SWS\_Can\_00439 - - SWS\_Can\_00440 - - SWS\_Can\_00441 - - SWS\_Can\_00442

24 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

- - SWS\_Can\_00443 - - SWS\_Can\_00444 - - SWS\_Can\_00445 - - SWS\_Can\_00446 - - SWS\_Can\_00447 - - SWS\_Can\_00449 - - SWS\_Can\_00450 - - SWS\_Can\_00451 - - SWS\_Can\_00452 - - SWS\_Can\_00453 - - SWS\_Can\_00454 - - SWS\_Can\_00455 - - SWS\_Can\_00456 - - SWS\_Can\_00457 - - SWS\_Can\_00458 - - SWS\_Can\_00459 - - SWS\_Can\_00460 - - SWS\_Can\_00461 - - SWS\_CAN\_00462 - - SWS\_CAN\_00463 - - SWS\_CAN\_00464 - - SWS\_CAN\_00465 - - SWS\_CAN\_00466 - - SWS\_CAN\_00467 - - SWS\_CAN\_00468 - - SWS\_CAN\_00469 - - SWS\_CAN\_00470 - - SWS\_CAN\_00471 - - SWS\_CAN\_00472 - - SWS\_CAN\_00473 - - SWS\_CAN\_00474 - - SWS\_CAN\_00475 - - SWS\_CAN\_00477 - - SWS\_CAN\_00478 - - SWS\_CAN\_00479 - - SWS\_CAN\_00480 - - SWS\_CAN\_00481 - - SWS\_CAN\_00482 - - SWS\_CAN\_00483

SWS\_Can\_00238, SWS\_Can\_00242

SWS\_Can\_00079

SWS\_Can\_00250

SWS\_Can\_00034

SWS\_Can\_00022

SWS\_Can\_00999

SWS\_Can\_00033

SWS\_Can\_00024

SWS\_Can\_00999

25 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

- - SWS\_CAN\_00484 - - SWS\_CAN\_00485 - - SWS\_CAN\_00486 - - SWS\_CAN\_00487 - - SWS\_CAN\_00489 - - SWS\_CAN\_00490 - - SWS\_CAN\_00491 - - SWS\_CAN\_00492 - - SWS\_CAN\_00493 - - SWS\_CAN\_00494 - - SWS\_CAN\_00495 - - SWS\_CAN\_00496 - - SWS\_CAN\_00497 - - SWS\_CAN\_00498 - - SWS\_CAN\_00499 BSW00443 - SWS\_Can\_00999 BSW00444 - SWS\_Can\_00999 BSW00445 - SWS\_Can\_00999 BSW00446 - SWS\_Can\_00999

SRS\_BSW\_00005 Modules of the æC Abstraction Layer

SRS\_BSW\_00007 All Basic SW Modules written in C

2004 Standard.

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00158 All modules of the AUTOSAR Basic

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00168 SW components shall be tested by a

Basis-SW

configuration

horizontal interfaces

(MCAL) may not have hard coded

language shall conform to the MISRA C

able to initialize variables and hardware in a separate initialization function

Software shall strictly separate configuration from implementation

Software shall support a tool based

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

function defined in a common API in the

routines shall be done by the Operating System, complex drivers or modules

SWS\_Can\_00999

SWS\_Can\_00034

SWS\_Can\_00079

SWS\_Can\_00079

SWS\_Can\_00079

SWS\_Can\_00026

SWS\_Can\_00999

SWS\_Can\_00079

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00021

SWS\_Can\_00034

SWS\_Can\_00077

SWS\_Can\_00034

SWS\_Can\_00232, SWS\_Can\_00233

SWS\_Can\_00039, SWS\_Can\_00104

26 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SRS\_BSW\_00337 Classification of development errors SWS\_Can\_00026, SWS\_Can\_00104

SRS\_BSW\_00170 The AUTOSAR SW Components shall

driver demands

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00325 The runtime of interrupt service routines

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules

module files

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

place

const keyword

validity

independent

information

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

provide information about their

shall only import the necessary

shall be compiler and platform

SRS\_BSW\_00307 Global variables naming convention SWS\_Can\_00999

shall not define global data in their header files, but in the C file

shall indicate all global data with readonly purposes by explicitly assigning the

shall check passed API parameters for

SRS\_BSW\_00326 - SWS\_Can\_00999

instead of functions where source code

separate error and status information

AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

shall provide at least a basic set of

instances of BSW drivers shall be in

in a standard type header file

constants shall be placed and organized

and functions that are running in interrupt context shall be kept short

is used and runtime is critical

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Can\_00214, SWS\_Can\_00231,

dependency from faults, signal qualities,

SWS\_Can\_00999

SWS\_Can\_00223

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00089

SWS\_Can\_00031

SWS\_Can\_00239

SWS\_Can\_00034

SWS\_Can\_00999

SWS\_Can\_00089

SWS\_Can\_00234

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00271, SWS\_Can\_00364

27 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

SRS\_BSW\_00381 The pre-compile time parameters shall

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an error

parameter dependencies

compile time are fixed before

compiling and before linking

SRS\_BSW\_00397 The configuration parameters in pre-

compilation starts

SRS\_BSW\_00398 The link-time configuration is achieved

header file

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00387 The Basic Software Module

SRS\_BSW\_00395 The Basic Software Module

convention

error codes via the API

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00361 All mappings of not standardized

header

compiler specific scope shall be placed and organized in a single type header

implemented by AUTOSAR Basic Software Modules shall be void

callback functions shall avoid return types other than void if possible

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

shall not return specific development

AUTOSAR Basic Software Module shall

SRS\_BSW\_00376 - SWS\_Can\_00031

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Can\_00999

be placed into a separate configuration

specifications shall specify which other configuration files from other modules they use at least in the description

SRS\_BSW\_00385 List possible error notifications SWS\_Can\_00104

specifications shall specify how the callback function is to be implemented

specifications shall list all configuration

on object code basis in the stage after

SRS\_BSW\_00399 Parameter-sets shall be located in a SWS\_Can\_00999

be named according the defined

SWS\_Can\_00999

SWS\_Can\_00021

SWS\_Can\_00021

SWS\_Can\_00103

SWS\_Can\_00999

SWS\_Can\_00034

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00110

28 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

separate segment and shall be loaded

multiple sets of parameters after code

BSW module is initialized shall be initialized with value 0 before any APIs

parameters shall be placed into a

instances of BSW modules shall be

exclusively for one module shall be separated into a dedicated header file

shall report error events only after the

information is done within the DEM

means of the SW-C Template

shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared

documented in the BSW module

processing function(s) has to be executed in a specific order or

interfaces shall be describable with the

shall not be allowed to enter a wait state

SRS\_BSW\_00414 The init function may have parameters SWS\_Can\_00223

defined by the Dem module and shall be retrieved by the other BSW modules

of the BSW module is called

has been loaded and started

after the code SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00412 References to c-configuration

separate h-file

SRS\_BSW\_00413 An index-based accessing of the

done

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

objects

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template

between BSW modules

description template

SRS\_BSW\_00428 A BSW module shall state if its main

sequence

DEM is fully operational.

SRS\_BSW\_00409 All production code error ID symbols are

from Dem configuration

SWS\_Can\_00031, SWS\_Can\_00108,

SWS\_Can\_00999

SWS\_Can\_00112

SWS\_Can\_00999

SWS\_Can\_00291

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00062

SWS\_Can\_00214

SWS\_Can\_00016

SWS\_Can\_00017

SWS\_Can\_00364

SWS\_Can\_00245, SWS\_Can\_00246

SWS\_Can\_00049, SWS\_Can\_00050

SWS\_Can\_00279, SWS\_Can\_00396

SWS\_Can\_00212, SWS\_Can\_00213,

SWS\_Can\_00235, SWS\_Can\_00271,

SWS\_Can\_00020, SWS\_Can\_00234

SWS\_Can\_00011, SWS\_Can\_00012

29 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SRS\_BSW\_00429 BSW modules shall be only allowed to

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00438 Configuration data shall be defined in a

SRS\_BSW\_00440 The callback function invocation by the

structure

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

Rte\_Call API

Service

SRS\_BSW\_00447 Standardizing Include file structure of

SRS\_BSW\_00449 BSW Service APIs used by Autosar

Std\_ReturnType

SRS\_Can\_01041 The CAN Driver shall implement an

SRS\_Can\_01042 The CAN Driver shall support dynamic

SRS\_Can\_01043 The CAN Driver shall provide a service

SRS\_Can\_01045 The CAN Driver shall offer a reception indication service.

SRS\_Can\_01049 The CAN Driver shall provide a dynamic

SRS\_Can\_01053 The CAN Driver shall provide a service

transmission request service

notification for bus-off state

consistency of received L-PDUs

transmission confirmation service

to change the CAN controller mode.

notification for controller wake-up events

Controller.

SRS\_Can\_01051 The CAN Driver shall provide a

SRS\_Can\_01054 The CAN Driver shall provide a

SRS\_Can\_01055 The CAN Driver shall provide a

SRS\_Can\_01059 The CAN Driver shall guarantee data

interface for initialization

selection of configuration sets

services

use OS objects and/or related OS

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

SRS\_BSW\_00435 - SWS\_Can\_00034 SRS\_BSW\_00436 - SWS\_Can\_00034

> BSW module shall follow the signature provided by RTE to invoke servers via

BSW Modules Implementing Autosar

Application Software shall return a

SRS\_BSW\_00453 BSW Modules shall be harmonized SWS\_Can\_00999 SRS\_BSW\_00455 - SWS\_Can\_00999

to enable/disable interrupts of the CAN

and write/transmit data path

SWS\_Can\_00272, SWS\_Can\_00273,

SWS\_Can\_00278, SWS\_Can\_00285, SWS\_Can\_00286, SWS\_Can\_00287, SWS\_Can\_00288, SWS\_Can\_00399,

SWS\_Can\_00277, SWS\_Can\_00401, SWS\_Can\_00402, SWS\_Can\_00403

SWS\_Can\_00236, SWS\_Can\_00237

SWS\_Can\_00026, SWS\_Can\_00031, SWS\_Can\_00108, SWS\_Can\_00112

SWS\_Can\_00245, SWS\_Can\_00246

SWS\_Can\_00059, SWS\_Can\_00060

SWS\_Can\_00271, SWS\_Can\_00364

SWS\_Can\_00274

SWS\_Can\_00007

SWS\_Can\_00048

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00099

SWS\_Can\_00400

SWS\_Can\_00100

SWS\_Can\_00062

SWS\_Can\_00235

SWS\_Can\_00999

SWS\_Can\_00257

SWS\_Can\_00999

30 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SRS\_Can\_01060 The CAN driver shall not recover from bus-off automatically

SRS\_Can\_01062 Each event for each CAN Controller

SRS\_Can\_01122 The CAN driver shall support the

polling or by an interrupt

standby/sleep is in progress

messages in receive direction

notification events message object specific by CAN-Interrupt and polling

SRS\_Can\_01125 The CAN stack shall ensure not to lose

SRS\_Can\_01126 The CAN stack shall be able to produce 100% bus load

SRS\_Can\_01132 The CAN driver shall be able to detect

SRS\_Can\_01133 The CAN driver shall support the HW Transmit Cancellation

SRS\_Can\_01135 It shall be possible to configure one or

SRS\_Can\_01139 The CAN Interface and Driver shall offer

drivers and handlers

SRS\_SPAL\_12056 All driver modules shall allow the static

SRS\_SPAL\_12057 All driver modules shall implement an

value mode

SRS\_SPAL\_12063 All driver modules shall only support raw

SRS\_SPAL\_12064 All driver modules shall raise an error if

SRS\_SPAL\_12067 All driver modules shall set their wake-

operation mode

SRS\_SPAL\_12068 The modules of the MCAL shall be

SRS\_SPAL\_12069 All drivers of the SPAL that wake up

wake-up reason

interface for initialization

multiplexed transmission

several TX Hardware Objects

AUTOSAR Basic Software shall implement notification mechanisms of

configuration of notification mechanism

the change of the operation mode leads to degradation of running operations

up conditions depending on the selected

from a wake-up interrupt shall report the

initialized in a defined sequence

a CAN Controller specific interface for

SRS\_Can\_01134 The CAN Driver shall support

initialization

SRS\_Can\_01147 The CAN Driver shall not support remote frames

SRS\_SPAL\_00157 All drivers and handlers of the

shall be configurable to be detected by

situation where a wakeup by bus occurs during the same time the transition to

SWS\_Can\_00371, SWS\_Can\_00372

SWS\_Can\_00011

SWS\_Can\_00058

SWS\_Can\_00053

SWS\_Can\_00033

SWS\_Can\_00999

SWS\_Can\_00017

SWS\_Can\_00021

SWS\_Can\_00021

SWS\_Can\_00407

SWS\_Can\_00999

SWS\_Can\_00024

[ECUC\\_Can\\_00064,](#page-91-2) [ECUC\\_Can\\_00095,](#page-93-0)

(doesn't concern this document)

[SWS\\_Can\\_00021](#page-47-0)

[SWS\\_Can\\_00021](#page-47-0)

[SWS\\_Can\\_00021](#page-47-0)

[ECUC\\_Can\\_00069](#page-91-3)

SWS\_Can\_00078

SWS\_Can\_00078

not applicable

SWS\_Can\_00089, SWS\_Can\_00091

31 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SRS\_SPAL\_12075 All drivers with random streaming

SRS\_SPAL\_12077 All drivers shall provide a non blocking implementation

SRS\_SPAL\_12092 The driver's API shall be accessed by its handler or manager

SRS\_SPAL\_12125 All driver modules shall only initialize the configured resources

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12163 All driver modules shall implement an

SRS\_SPAL\_12169 All driver modules that provide different

for mode selection

SRS\_SPAL\_12448 All driver modules shall have a specific

SRS\_SPAL\_12461 Specific rules regarding initialization of

SRS\_SPAL\_12462 The register initialization settings shall be published

SRS\_SPAL\_12463 The register initialization settings shall

driver implementations

be combined and forwarded

[SRS\_BSW\_00345] Pre-Build Configuration SWS\_Can\_00389 [SRS\_BSW\_00159] Tool-based configuration [SWS\\_Can\\_00022](#page-82-4)

[SRS\_BSW\_00167] Static configuration checking SWS\_Can\_00023, [SWS\\_Can\\_00024](#page-82-5)

Document: General requirements on Basic Software [\[2\]](#page-13-6) *Requirement Satisfied by*

SRS\_SPAL\_12263 The implementation of all driver

SRS\_SPAL\_12265 Configuration data shall be kept constant

detection

[SRS\_BSW\_00344] Reference to link-time

[SRS\_BSW\_00405] Reference to multiple

[SRS\_BSW\_00171] Configurability of optional

[SRS\_BSW\_00170] Data for reconfiguration of

[SRS\_BSW\_00380] C-Files for configuration

[SRS\_BSW\_00419] Separate C-Files for pre-

[SRS\_BSW\_00404] Reference to post build time

configuration

configuration

functionality

parameters

SW-components

compile time configuration

configuration sets

time

interface for de-initialization

capabilities shall use application buffers

resetting the interrupt flags and calling the according notification function

operation modes shall provide a service

modules shall allow the configuration of specific module parameter types at link

behavior after a development error

controller registers shall apply to all

[SWS\\_Can\\_00034](#page-17-3)

[SWS\\_Can\\_00034](#page-17-3)

[SWS\\_Can\\_00234](#page-78-3)

Chapter [10.2](#page-82-0)

Chapter [10.2](#page-82-0)

Chapter [10.2](#page-82-0)

Chapter [10.2](#page-82-0)

definition of term.

definition of term.

definition of term.

definition of term.

[SWS\\_Can\\_00291](#page-47-1)

not applicable

the BSW module)

CAN\_E\_UNINIT

not applicable

not applicable

interface)

module)

[SRS\_BSW\_00397] Pre-compile-time parameters Not applicable: this is not a requirement but a

[SRS\_BSW\_00398] Link-time parameters Not applicable: this is not a requirement but a

(implementation specific documentation)

(the parameters are defined in a way that their values are independent from other settings. The

Not applicable: this is not a requirement but a

Not applicable: this is not a requirement but a

(requirement for the diagnostic services, not for

(this is a general software integration requirement)

[SWS\\_Can\\_00271,](#page-46-1) [SWS\\_Can\\_00364](#page-53-2)

SWS\_Can\_00105, [ECUC\\_Can\\_00106](#page-94-0)

(this module does not provide an AUTOSAR

(requirement on system design, not on a single

dependency is in the code generation (implementation) not in the configuration description -> hardware abstraction)

not applicable

Chapter [5](#page-16-0)

32 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

[SRS\_BSW\_00406] Check module initialization [SWS\\_Can\\_00103,](#page-39-1) defined development error

[SRS\_BSW\_00381] Separate configuration header file for pre-compile time parameters

[SRS\_BSW\_00412] Separate H-File for

[SRS\_BSW\_00383] List dependencies of

[SRS\_BSW\_00384] List dependencies to other

[SRS\_BSW\_00387] Specify the configuration

[SRS\_BSW\_00390] Parameter content shall be

[SRS\_BSW\_00393] Parameters shall have a

[SRS\_BSW\_00394] Specify the scope of the

[SRS\_BSW\_00399] Loadable Post-build time

[SRS\_BSW\_00400] Selectable Post-build time

[SRS\_BSW\_00375] Notification of wake-up

[SRS\_BSW\_00407] Function to read out

[SRS\_BSW\_00424] BSW main processing

[SRS\_BSW\_00423] Usage of SW-C template to describe BSW modules with AUTOSAR Interfaces

[SRS\_BSW\_00168] Diagnostic Interface of SW

[SRS\_BSW\_00438] Post Build Configuration Data

[SRS\_BSW\_00391] Parameter shall have unique

[SRS\_BSW\_00388] Introduce containers Chapter [10.2](#page-82-0) [SRS\_BSW\_00389] Containers shall have names Chapter [10.2](#page-82-0)

[SRS\_BSW\_00392] Parameters shall have a type Chapter [10.2](#page-82-0)

[SRS\_BSW\_00395] List the required parameters not applicable

[SRS\_BSW\_00396] Configuration classes Chapter [10.2](#page-82-0)

[SRS\_BSW\_00402] Published information Chapter [10.2.2](#page-91-0)

[SRS\_BSW\_00101] Initialization interface [SWS\\_Can\\_00250](#page-46-2)

[SRS\_BSW\_00416] Sequence of Initialization not applicable

[SRS\_BSW\_00437] NoInit—Area in RAM not applicable

configuration parameters

class of callback function

unique within the module

configuration files

modules

names

range

parameters

parameters

parameters

Structure

reason

components

published parameters

function task allocation

(trigger conditions are system configuration

(no ISR's defined for this module, usage of interrupts is implementation specific)

(requirement on the implementation, not for the

(requirement on system design, not on a single

(no production errors codes used by Can module)

[SWS\\_Can\\_00031,](#page-75-4) [SWS\\_Can\\_00108,](#page-76-1) [SWS\\_Can\\_00109,](#page-77-2) [SWS\\_Can\\_00112](#page-77-3)

SWS\_Can\_00365, SWS\_Can\_00366,

SWS\_Can\_00028, [SWS\\_Can\\_00104](#page-57-2)

SWS\_Can\_00028, SWS\_Can\_00027

not applicable

not applicable

not applicable

not applicable

specification)

not applicable

SWS\_Can\_00431

SWS\_Can\_00367

[SWS\\_Can\\_00089](#page-58-4)

[ECUC\\_Can\\_00113](#page-94-1)

(requirement on the DEM)

(this is a BSW module)

not applicable

not applicable

not applicable

[SWS\\_Can\\_00104](#page-57-2)

[SWS\\_Can\\_00089](#page-58-4)

(done in CanIf module)

[SWS\\_Can\\_00033](#page-38-2)

not applicable

SWS\_Can\_00238, SWS\_Can\_00242

(The runtime is not under control of the Can module, because callback functions are called.)

(only one user for this module)

not applicable

module)

[SWS\\_Can\\_00110](#page-75-3)

(no exclusive areas defined)

specific.)

33 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

[SRS\_BSW\_00425] Trigger conditions for

[SRS\_BSW\_00426] Exclusive areas in BSW

[SRS\_BSW\_00427] ISR description for BSW

[SRS\_BSW\_00428] Execution order dependencies of main processing functions

[SRS\_BSW\_00429] Restricted BSW OS

[SRS\_BSW\_00432] Modules should have separate main processing functions for read/receive and write/transmit data path

[SRS\_BSW\_00442] Debugging Support in

[SRS\_BSW\_00433] Calling of main processing

[SRS\_BSW\_00450] Main Function Processing for

[SRS\_BSW\_00338] Detection and Reporting of

[SRS\_BSW\_00369] Do not return development

[SRS\_BSW\_00339] Reporting of production

[SRS\_BSW\_00422] Debouncing of production

[SRS\_BSW\_00417] Reporting of Error Events by

[SRS\_BSW\_00409] Header files for production

[SRS\_BSW\_00386] Configuration for detecting an

[SRS\_BSW\_00455] Implementation Conformance

[SRS\_BSW\_00161] Microcontroller abstraction Chapter [1](#page-8-0) [SRS\_BSW\_00162] ECU layout abstraction not applicable

[SRS\_BSW\_00415] User dependent include files not applicable

[SRS\_BSW\_00385] List possible error

Class 1 and 2 (ICC1 and ICC2) Guidelines

[SRS\_BSW\_00005] No hard coded horizontal

[SRS\_BSW\_00164] Implementation of interrupt

[SRS\_BSW\_00325] Runtime of interrupt service

[SRS\_BSW\_00336] Shutdown interface not applicable

[SRS\_BSW\_00323] API parameter checking [SWS\\_Can\\_00026](#page-58-3) [SRS\_BSW\_00004] Version check SWS\_Can\_00111

[SRS\_BSW\_00337] Classification of errors [SWS\\_Can\\_00026,](#page-58-3) SWS\_Can\_00027,

schedulable objects

functionality access

Un-Initialized Modules

development errors

error codes via API

relevant error status

Non-Basic Software

interfaces within MCAL

service routines

routines

code error IDs

notifications

error

relevant errors and exceptions

modules

modules

functions

Modules

When the transition from ISR to OS task is done

(this requirement is fulfilled by the CanIf module

(because no global variables are specified for Can

error names have been selected accordingly

will be defined in COM Stack SWS

(Only source code delivery is supported)

[ECUC\\_Can\\_00113,](#page-94-1) [ECUC\\_Can\\_00355,](#page-92-0) [ECUC\\_Can\\_00356,](#page-106-2) [ECUC\\_Can\\_00357,](#page-93-1) [ECUC\\_Can\\_00358,](#page-106-3) [ECUC\\_Can\\_00376](#page-93-2)

not applicable.

not applicable

SWS\_Can\_00047

not applicable, yet

not applicable

specification)

not applicable

[SWS\\_Can\\_00031](#page-75-4)

[ECUC\\_Can\\_00064](#page-91-2)

Chapter [7.11.1](#page-58-0)

Chapter [7.2](#page-39-0)

Chapter [10.2](#page-82-0)

Chapter [10.2](#page-82-0)

[SWS\\_Can\\_00034](#page-17-3)

[SWS\\_Can\\_00035](#page-18-0)

SWS\_Can\_00036

not applicable

not applicable

[SWS\\_Can\\_00034,](#page-17-3) SWS\_Can\_00406

[SWS\\_Can\\_00034,](#page-17-3) SWS\_Can\_00394

(automatically included with Standard types)

module)

Chapter [8.2.6,](#page-62-1) Chapter [8.2.7](#page-62-2)

is fulfilled by state description

is fulfilled, see type definitions in [8.2](#page-60-2)

34 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

[SRS\_BSW\_00326] Transition from ISRs to OS

[SRS\_BSW\_00342] Usage of source code and

[SRS\_BSW\_00343] Specification and

[SRS\_BSW\_00160] Human-readable

[SRS\_BSW\_00453] Harmonization of BSW

[SRS\_BSW\_00413] Accessing instances of BSW

[SRS\_BSW\_00441] Enumeration literals and

[SRS\_BSW\_00305] Self-defined data types

[SRS\_BSW\_00307] Global variables naming

[SRS\_BSW\_00373] Main processing function

[SRS\_BSW\_00327] Error values naming

[SRS\_BSW\_00335] Status values naming

[SRS\_BSW\_00350] Development error detection

[SRS\_BSW\_00410] Compiler switches shall have

[SRS\_BSW\_00158] Separation of configuration

[SRS\_BSW\_00370] Separation of callback

for the Basic Software Memory Mapping

for the Basic Software Scheduler

[SRS\_BSW\_00314] Separation of interrupt frames

[SRS\_BSW\_00435] Module Header File Structure

[SRS\_BSW\_00436] Module Header File Structure

[SRS\_BSW\_00447] Standardizing Include file structure of BSW Modules Implementing Autosar

[SRS\_BSW\_00361] Compiler specific language

[SRS\_BSW\_00411] Get version info keyword [ECUC\\_Can\\_00106](#page-94-0) [SRS\_BSW\_00346] Basic set of module files [SWS\\_Can\\_00034](#page-17-3)

[SRS\_BSW\_00348] Standard type header [SWS\\_Can\\_00034](#page-17-3) [SRS\_BSW\_00353] Platform specific type header not applicable

[SRS\_BSW\_00301] Limit imported information [SWS\\_Can\\_00034](#page-17-3)

[SRS\_BSW\_00408] Configuration parameter

#define naming convention

naming convention

naming convention

naming convention

from implementation

and service routines

interface from API

extension header

Service

defined values

convention

convention

convention

keyword

[SRS\_BSW\_00007] HIS MISRA C [SWS\\_Can\\_00079](#page-38-3)

[SRS\_BSW\_00347] Naming separation of drivers [SWS\\_Can\\_00077](#page-38-4)

[SRS\_BSW\_00300] Module naming convention is fulfilled, see function definitions in [0](#page-63-3)

[SRS\_BSW\_00310] API naming convention is fulfilled, see function definitions in [0](#page-63-3)

tasks

object code

Modules

modules

configuration of time

configuration data

Fulfilled e.g. by defining one Can module that

All chapters of this document containing SWS

[SWS\\_Can\\_00214,](#page-73-0) [SWS\\_Can\\_00231,](#page-69-1) [SWS\\_Can\\_00232,](#page-70-1) [SWS\\_Can\\_00233](#page-72-2)

controls multiple channels

not applicable

not applicable

[SWS\\_Can\\_00039](#page-62-3)

[SWS\\_Can\\_00079](#page-38-3)

[SWS\\_Can\\_00079](#page-38-3)

(function definitions)

[SWS\\_Can\\_00031](#page-75-4)

not applicable

not applicable

[SWS\\_Can\\_00079](#page-38-3)

not applicable

not applicable

not applicable

not applicable

No generic interface used.

module)

(not used)

Chapter [0](#page-63-3)

no redefined integer types in [8.2](#page-60-2)

(no callback functions implemented in Can

no callbacks implemented in Can module

[SWS\\_Can\\_00104,](#page-57-2) [SWS\\_Can\\_00039](#page-62-3)

Still content of functions might be configuration dependent. Scope of function is always defined

items

35 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

[SRS\_BSW\_00302] Limit exported information SWS\_Can\_00037

[SRS\_BSW\_00006] Platform independency Chapter [1](#page-8-0)

[SRS\_BSW\_00357] Standard API return type not used

[SRS\_BSW\_00378] AUTOSAR boolean type not applicable

[SRS\_BSW\_00308] Definition of global data [SWS\\_Can\\_00079](#page-38-3)

[SRS\_BSW\_00358] Return type of init() functions [SWS\\_Can\\_00223](#page-63-4) [SRS\_BSW\_00414] Parameter of init function [SWS\\_Can\\_00223](#page-63-4)

[SRS\_BSW\_00312] Shared code shall be

[SRS\_BSW\_00439] Declaration of interrupt

[SRS\_BSW\_00448] Module SWS shall not contain requirements from Other Modules

[SRS\_BSW\_00449] BSW Service APIs used by Autosar Application Software shall return a

[SRS\_BSW\_00377] Module Specific API return

[SRS\_BSW\_00355] Do not redefine AUTOSAR

[SRS\_BSW\_00306] Avoid direct use of compiler

[SRS\_BSW\_00309] Global data with read-only

[SRS\_BSW\_00371] Do not pass function pointers

[SRS\_BSW\_00376] Return type and parameters

[SRS\_BSW\_00359] Return type of callback

[SRS\_BSW\_00360] Parameters of callback

[SRS\_BSW\_00440] Function prototype for callback functions of AUTOSAR Services

[SRS\_BSW\_00329] Avoidance of generic

[BSW00443] Enabling / disabling defensive

[BSW00444] Error reporting and logging for

[BSW00445] Protection against untimely call of

[BSW00446] Protection against untimely call of

[SRS\_BSW\_00330] Usage of macros instead of

[SRS\_BSW\_00331] Separation of error and status

reentrant

handlers and ISRs

Std\_ReturnType

integer data types

constraint

via API

functions

functions

interfaces

functions

behavior of BSW

BSW initialization

BSW de-initialization

defensive behavior of BSW

values

and platform specific keywords

of main processing functions

type

[SRS\_BSW\_00328] Avoid duplication of code Implementation requirement

[SRS\_BSW\_00304] AUTOSAR integer data types standard integer data types are used

Software Documentation Requirements are not

(decision in JointMM Meeting: no de-initialization for drivers that don't need to store non volatile

(Software Documentation Requirements are not

covered in the CAN Driver SWS)

(requirement on ECU state manager)

SWS\_Can\_00271, [SWS\\_Can\\_00364](#page-53-2)

[SWS\\_Can\\_00026,](#page-58-3) SWS\_Can\_00028, [SWS\\_Can\\_00031,](#page-75-4) [SWS\\_Can\\_00108,](#page-76-1) [SWS\\_Can\\_00109,](#page-77-2) [SWS\\_Can\\_00112](#page-77-3)

[SWS\\_Can\\_00091,](#page-58-5) [SWS\\_Can\\_00089](#page-58-4)

[SWS\\_Can\\_00021](#page-47-0) (stored in ROM -> implicitly

covered in the CAN Driver SWS

Document: AUTOSAR requirements on Basic Software, cluster SPAL (general SPAL

[SRS\_SPAL\_12057] Driver module initialization [SWS\\_Can\\_00245,](#page-39-2) [SWS\\_Can\\_00246](#page-39-3)

[SWS\\_Can\\_00021](#page-47-0)

[SWS\\_Can\\_00235](#page-79-4)

[ECUC\\_Can\\_00330](#page-97-0)

[SWS\\_Can\\_00053](#page-47-2)

[SWS\\_Can\\_00407](#page-47-3)

[SWS\\_Can\\_00024](#page-82-5)

not applicable

information)

not applicable

not applicable

[SWS\\_Can\\_00257](#page-41-1)

constant)

Chapter [10](#page-82-1)

no effect on API definition implementation requirement

36 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Document: AUTOSAR requirements on Basic Software, cluster CAN Driver [\[4\]](#page-13-8)

[SRS\_BSW\_00009], [SRS\_BSW\_00401], [SRS\_BSW\_00172], [SRS\_BSW\_00010], [SRS\_BSW\_00333], [SRS\_BSW\_00374], [SRS\_BSW\_00379], [SRS\_BSW\_00003], [SRS\_BSW\_00318], [SRS\_BSW\_00321], [SRS\_BSW\_00341], [SRS\_BSW\_00334]

[SRS\_SPAL\_12263] Object code compatible

[SRS\_SPAL\_12056] Configuration of notification

[SRS\_SPAL\_12267] Configuration of wake-up

[SRS\_SPAL\_12125] Initialization of hardware

[SRS\_SPAL\_12461] Responsibility for register

[SRS\_SPAL\_12463] Combine and forward

settings for register initialization

[SRS\_SPAL\_12462] Provide settings for register

[SRS\_SPAL\_12069] Wake-up notification of ECU

[SRS\_SPAL\_00157] Notification mechanisms of

[SRS\_SPAL\_12064] Change of operation mode

[SRS\_SPAL\_12448] Behavior after development

[SRS\_SPAL\_12067] Setting of wake-up

[SRS\_SPAL\_12078] Runtime and memory

[SRS\_SPAL\_12265] Configuration data shall be

[SRS\_SPAL\_12264] Specification of configuration

[SRS\_SPAL\_12068] MCAL initialization sequence not applicable

[SRS\_SPAL\_12169] Control of operation mode [SWS\\_Can\\_00017](#page-68-1)

[SRS\_SPAL\_12075] Use of application buffers [SWS\\_Can\\_00011](#page-51-4) [SRS\_SPAL\_12129] Resetting of interrupt flags [SWS\\_Can\\_00033](#page-38-2)

[SRS\_SPAL\_12092] Access to drivers [SWS\\_Can\\_00058](#page-17-4)

*Requirement Satisfied by*

[SRS\_SPAL\_12063] Raw value mode [SWS\\_Can\\_00059,](#page-48-1) [SWS\\_Can\\_00060](#page-51-3)

[SRS\_SPAL\_12077] Non-blocking implementation [SWS\\_Can\\_00371,](#page-43-1) [SWS\\_Can\\_00372](#page-43-2)

[SRS\_SPAL\_12163] Driver module de-

*Requirement Satisfied by*

requirements) [\[3\]](#page-13-7)

configuration concept

mechanisms

sources

resources

initialization

initialization

initialization

State Manager

error detection

conditions

efficiency

items

kept constant

drivers and handlers

during running operation

(requirement affects complete COM stack and will not be broken down for the individual layers)

(requirement affects complete COM stack and will not be broken down for the individual layers)

[SWS\\_Can\\_00062](#page-47-4)

[ECUC\\_Can\\_00065](#page-102-0)

[ECUC\\_Can\\_00324](#page-101-1)

[ECUC\\_Can\\_00069](#page-91-3)

[ECUC\\_Can\\_00095](#page-93-0)

[ECUC\\_Can\\_00319,](#page-96-2)

[SWS\\_Can\\_00100](#page-48-2)

[SWS\\_Can\\_00062](#page-47-4)

[SWS\\_Can\\_00214](#page-73-0)

[SWS\\_Can\\_00364](#page-53-2)

[SWS\\_Can\\_00099](#page-53-3)

[SWS\\_Can\\_00400](#page-50-6)

[SWS\\_Can\\_00403](#page-49-5)

[SWS\\_Can\\_00274](#page-46-6)

[SWS\\_Can\\_00048](#page-46-7)

[ECUC\\_Can\\_00074,](#page-99-0) [ECUC\\_Can\\_00075](#page-99-1)

[ECUC\\_Can\\_00317,](#page-96-0) [ECUC\\_Can\\_00318,](#page-96-1)

[SWS\\_Can\\_00245,](#page-39-2) [SWS\\_Can\\_00246](#page-39-3)

[SWS\\_Can\\_00212,](#page-73-1) [SWS\\_Can\\_00213,](#page-73-2)

[SWS\\_Can\\_00285,](#page-50-1) [SWS\\_Can\\_00286,](#page-50-2) [SWS\\_Can\\_00287,](#page-50-3) [SWS\\_Can\\_00288,](#page-51-7) [SWS\\_Can\\_00278,](#page-50-4) [SWS\\_Can\\_00399,](#page-50-5)

[SWS\\_Can\\_00401,](#page-49-3) [SWS\\_Can\\_00402,](#page-49-4)

see table above

Chapter [1](#page-8-0)

Chapter [1](#page-8-0)

[SRS\_Can\_01037] Hardware Filter Configuration ECUC\_Can\_00066, [ECUC\\_Can\\_00325](#page-102-1) [SRS\_Can\_01038] Bit Timing Configuration [ECUC\\_Can\\_00005,](#page-98-1) [ECUC\\_Can\\_00073,](#page-98-2)

[SRS\_Can\_01062] Configuration of polling mode [SWS\\_Can\\_00007,](#page-54-3) [ECUC\\_Can\\_00314,](#page-95-1)

[SRS\_Can\_01043] Enable/disable Interrupts [SWS\\_Can\\_00049,](#page-69-2) [SWS\\_Can\\_00050](#page-71-1) [SRS\_Can\_01059] Data Consistency [SWS\\_Can\\_00011,](#page-51-4) [SWS\\_Can\\_00012](#page-52-0) [SRS\_Can\_01045] Reception Indication Service [SWS\\_Can\\_00279,](#page-51-5) [SWS\\_Can\\_00396](#page-51-6)

[SRS\_Can\_01054] Wake-up Notification [SWS\\_Can\\_00235,](#page-79-4) [SWS\\_Can\\_00271,](#page-46-1)

[SRS\_Can\_01134] Multiplexed Transmission SWS\_Can\_00076, [SWS\\_Can\\_00277,](#page-49-2)

[SRS\_Can\_01055] Bus-off Notification [SWS\\_Can\\_00020,](#page-46-3) [SWS\\_Can\\_00234](#page-78-3) [SRS\_Can\_01060] no automatic bus-off recovery [SWS\\_Can\\_00272,](#page-46-4) [SWS\\_Can\\_00273,](#page-46-5)

[SRS\_Can\_01147] No Remote Frame Support [SWS\\_Can\\_00236,](#page-15-3) [SWS\\_Can\\_00237](#page-15-4)

37 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

[SRS\_Can\_01125] Data throughput read direction not applicable

[SRS\_Can\_01126] Data throughput write direction not applicable

[SRS\_Can\_01139] CAN controller specific

[SRS\_Can\_01033] Basic Software Modules

[SRS\_Can\_01034] Hardware independent

[SRS\_Can\_01035] Multiple CAN controller

[SRS\_Can\_01036] CAN Identifier Length

[SRS\_Can\_01039] CAN Hardware Object Handle

[SRS\_Can\_01040] HW Transmit Cancellation

[SRS\_Can\_01058] Configuration of multiplexed

[SRS\_Can\_01135] Configuration of multiple TX

[SRS\_Can\_01049] Dynamic transmission request

[SRS\_Can\_01132] Mixed mode for notification

[SRS\_Can\_01133] HW Transmit Cancellation

[SRS\_Can\_01122] Support for wakeup during

[SRS\_Can\_01051] Transmit Confirmation [SWS\\_Can\\_00016](#page-48-3) [SRS\_Can\_01053] CAN controller mode select [SWS\\_Can\\_00017](#page-68-1)

[SRS\_Can\_01041] Can module Module

[SRS\_Can\_01042] Selection of static

initialization

Requirements

implementation

Configuration

definitions

configuration

transmission

Initialization

service

Support

sleep transition

Hardware Objects

configuration sets

detection on CAN HW

support

38 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

39 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<Can module name>\_<vendorID>\_<Vendor specific API name><driver

<span id="page-38-0"></span>**7 Functional specification**

ID, DLC and pointer to L-SDU as parameter.

specified in AUTOSAR\_SRS\_SPAL (see [\[3\]\)](#page-13-7).

ISR (if not done automatically by hardware). ⌋()

<span id="page-38-1"></span>SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330)

modules shall be implemented. ⌋(SRS\_BSW\_00347)

SRS\_BSW\_00347 specifies the naming convention.

SRS\_SPAL\_12129)

the vector table entry.

**7.1 Driver scope**

several CAN controllers.

are generated.⌋()

abbreviation>()

The naming convention is as follows:

controller.⌋()

See chapter [7.5](#page-48-0) for closer description of L-PDU transmission.

See chapter [7.6](#page-51-1) for closer description of L-PDU reception.

inside the CAN controller hardware.

On L-PDU transmission, the Can module writes the L-PDU in an appropriate buffer

On L-PDU reception, the Can module calls the RX indication callback function with

The Can module provides an interface that serves as periodical processing function,

Furthermore, the Can module provides services to control the state of the CAN controllers. Bus-off and Wake-up events are notified by means of callback functions. The Can module is a Basic Software Module that accesses hardware resources. Therefore, it is designed to fulfill the requirements for Basic Software Modules

<span id="page-38-2"></span>**[SWS\_Can\_00033]** ⌈The Can module shall implement the interrupt service routines

for all CAN Hardware Unit interrupts that are needed. ⌋(SRS\_BSW\_00164,

**[SWS\_Can\_00419]** ⌈The Can module shall disable all unused interrupts in the CAN

**[SWS\_Can\_00420]** ⌈The Can module shall reset the interrupt flag at the end of the

Implementation hint: The Can module shall not set the configuration (i.e. priority) of

<span id="page-38-3"></span>**[SWS\_Can\_00079]** ⌈The Can module shall fulfill all design and implementation

guidelines described in [\[11\].](#page-13-9)⌋(SRS\_BSW\_00007, SRS\_BSW\_00306,

One Can module provides access to one CAN Hardware Unit that may consist of

<span id="page-38-4"></span>**[SWS\_Can\_00077]** ⌈For CAN Hardware Units of different type, different Can

<span id="page-38-5"></span>**[SWS\_Can\_00284]** ⌈In case several CAN Hardware Units (of same or different vendor) are implemented in one ECU the function names, and global variables of the Can modules shall be implemented such that no two functions with the same name

and which must be called by the Basic Software Scheduler module periodically.

40 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00385]** ⌈The naming conventions shall be used only in that case, if

**[SWS\_Can\_00386]** ⌈If only one controller type is used, the original naming

The Can module has a very simple state machine, with the two states CAN\_UNINIT

<span id="page-39-1"></span>**[SWS\_Can\_00103]** ⌈After power-up/reset, the Can module shall be in the state

<span id="page-39-3"></span>Figure 7-1 **[SWS\_Can\_00246]** ⌈The function Can\_Init shall change the module state to CAN\_READY, after initializing all controllers inside the HW

<span id="page-39-2"></span>**[SWS\_Can\_00245]** ⌈The function Can\_Init shall initialize all CAN controllers

Each CAN controller must then be started separately by calling the function

Hardware register settings that have impact on all CAN controllers inside the HW

The ECU State Manager module shall call Can\_Init at most once during runtime.

according to their configuration.⌋(SRS\_SPAL\_12057, SRS\_Can\_01041)

conventions without any <driver abbreviation> extensions are sufficient.⌋() See [\[5\]](#page-13-2) for description how several Can modules are handled by the CanIf module.

multiple different CAN controller types on one ECU have to be supported. ⌋()

<span id="page-39-0"></span>**7.2 Driver State Machine**

CAN\_UNINIT. ⌋(SRS\_BSW\_00406)

Unit.⌋(SRS\_SPAL\_12057, SRS\_Can\_01041)

Can\_SetControllerMode(CAN\_T\_START).

Unit can only be set in the function Can\_Init.

Implementation hint:

Implementation hint:

and CAN\_READY. Figure 7.1 shows the state machine.

41 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The CAN controller is not initialized. All registers belonging to the CAN module are in reset state, CAN interrupts are disabled. The CAN Controller is not participating on

<span id="page-40-0"></span>**7.3 CAN Controller State Machine**

memorize the state changes.

 Bus-off event HW wakeup event

raises callbacks.

the CAN bus.

description: UNINIT, STOPPED, STARTED and SLEEP.

differ from the hardware state of the CAN controller.

cause the required change of the hardware CAN controller state.

Can\_MainFunction\_BusOff or Can\_MainFunction\_Wakeup.

software state is then changed inside this callback function.

<span id="page-40-1"></span>The Can module does not provide a notification for this case.

behavior (i.e. no hardware recovery in case of bus off).

development error CAN\_E\_TRANSITION.

**7.3.1 CAN Controller State Description**

Please refer to [\[5\]](#page-13-2) for the state diagram.

**CAN controller state UNINIT**

There are two possibilities for triggering state changes by external events:

Each CAN controller has complex state machines implemented in hardware. For simplification, the number of states is reduced to the following four basic states in this

For each CAN controller a corresponding 'software' state machine is implemented in the CanIf module [\[5\]](#page-13-2) with the following states: CANIF\_CS\_UNINIT, CANIF\_CS\_STOPPED, CANIF\_CS\_STARTED and CANIF\_CS\_SLEEP. [\[5\]](#page-13-2) shows the implementation of the software state machine. Any CAN hardware access is encapsulated by functions of the Can module, but the Can module does not

During a transition phase, the software controller state inside the CanIf module may

The Can module offers the services Can\_Init, Can\_SetBaudrate and Can\_SetControllerMode. These services perform the necessary register settings that

These events are indicated either by an interrupt or by a status bit that is polled in the

The Can module does the register settings that are necessary to fulfill the required

Then it notifies the CanIf module with the corresponding callback function. The

The Can module does not check for validity of state changes. It is the task of upper layer modules to trigger only transitions that are allowed in the current state. In case development errors are enabled, the Can module checks the transition. In case of wrong implementation by the upper layer module, the Can module raises the

The Can module does not check the actual state before it performs Can\_Write or

During a transition phase - where the software controller state inside the CanIf module differs from the hardware state of the CAN controller – transmit might fail or be delayed because the hardware CAN controller is not yet participating on the bus.

This chapter describes the required hardware behavior for the different SW states. The software state machine itself is implemented and described in the CanIf module.

42 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

In this state the CAN Controller is initialized but does not participate on the bus. In

(Example: For many controllers entering an 'initialization'-mode causes the controller

The controller is in a normal operation mode with complete functionality, which means it participates in the network. For many controllers leaving the 'initialization'-

The hardware settings only differ from state STOPPED for CAN hardware that support a sleep mode (wake-up over CAN bus directly supported by CAN hardware).

<span id="page-41-1"></span>**[SWS\_Can\_00257]** ⌈When the CAN hardware supports sleep mode and is triggered to transition into SLEEP state, the Can module shall set the controller to the SLEEP

**[SWS\_Can\_00258]** ⌈When the CAN hardware does not support sleep mode and is triggered to transition into SLEEP state, the Can module shall emulate a logical SLEEP state from which it returns only, when it is triggered by software to transition

**[SWS\_Can\_00404]** ⌈The CAN hardware shall remain in state STOPPED, while the

A state transition is triggered by software with the function Can\_SetControllerMode with the required transition as parameter. A successful state transition triggered by software is notified by the callback function (CanIf\_ControllerModeIndication). The monitoring whether the requested state is achieved is part of an upper layer module

Some transitions are triggered by events on the bus (hardware). These transitions cause a notification by means of a callback function (CanIf\_ControllerBusOff,

Plausibility checks for state transitions are only performed with development error detection switched on. The behavior for invalid transitions in production code is

state from which the hardware can be woken over CAN Bus.⌋(SRS\_SPAL\_12067)

addition, error frames and acknowledges must not be sent.

**CAN controller state STOPPED**

**CAN controller state STARTED**

**CAN controller state SLEEP**

into STOPPED state.⌋()

<span id="page-41-0"></span>logical SLEEP state is active.⌋()

and is not part of the Can module.

EcuM\_CheckWakeup).

**7.3.2 CAN Controller State Transitions**

undefined. [Figure 7-2](#page-42-2) shows all valid state transitions.

mode causes the controller to be started.

to be stopped.)

43 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Figure 7-2

<span id="page-42-3"></span>**[SWS\_Can\_00259]** ⌈The function Can\_Init shall set all CAN controllers in the state

When the function Can\_Init is entered and the Can module is not in state CAN\_UNINIT or the CAN controllers are not in state UNINIT, it shall raise the error

<span id="page-42-1"></span>CAN\_E\_TRANSITION (Compare to [SWS\\_Can\\_00174](#page-63-5) and [SWS\\_Can\\_00408\)](#page-63-6).

- STOPPED -> STOPPED; SLEEP -> SLEEP; STARTED -> STARTED

<span id="page-42-2"></span><span id="page-42-0"></span>**7.3.3 State transition caused by function Can\_Init**

 UNINIT STOPPED (for all controllers in HW unit) software triggered by the function call Can\_Init

STOPPED.⌋()

 does configuration for all CAN controllers inside HW Unit All control registers are set according to the static configuration.

**7.3.4 State transition caused by function Can\_SetBaudrate**

- software triggered by the function call Can\_SetBaudrate

CAN controller registers are set according to the static configurations.

- changes the CAN controller configuration

44 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**State transition caused by function Can\_SetControllerMode(CAN\_T\_START)**

<span id="page-43-3"></span>**[SWS\_Can\_00256]** ⌈If the call of Can\_SetBaudrate will cause a re-initialization of the CAN Controller: The function Can\_SetBaudrate shall return E\_NOT\_OK if the controller is not in state STOPPED and raise the error CAN\_E\_TRANSITION if

**[SWS\_Can\_00260**] ⌈If re-initialization is necessary the function Can\_SetBaudrate

**[SWS\_Can\_00422]** ⌈If re-initialization is necessary the function Can\_SetBaudrate

shall ensure that any settings that will cause the CAN controller to participate in the

The software can trigger a CAN controller state transition with the function Can\_SetControllerMode. Depending on the CAN hardware, a change of a register setting to transition to a new CAN controller state may take over only after a delay. The Can module notifies the upper layer (CanIf\_ControllerModeIndication) after a successful state transition about the new state. The monitoring whether the requested state is achieved is part of an upper layer module and is not part of the

**[SWS\_Can\_00370]** ⌈The function Can\_Mainfunction\_Mode shall poll a flag of the CAN status register until the flag signals that the change takes effect and notify the upper layer with function CanIf\_ControllerModeIndication about a successful state

<span id="page-43-1"></span>**[SWS\_Can\_00371]** ⌈This polling shall take the maximum time of CanTimeoutDuration for blocking function and thus the polling time is

**[SWS\_Can\_00398]** ⌈The function Can\_SetControllerMode shall use the system

<span id="page-43-2"></span>**[SWS\_Can\_00372]** ⌈In case the flag signals that the change takes no effect and the maximum time CanTimeoutDuration is elapsed, the function Can\_SetControllerMode shall be left and the function Can\_Mainfunction\_Mode shall

**[SWS\_Can\_00373]** ⌈The function Can\_Mainfunction\_Mode shall call the function CanIf\_ControllerModeIndication to notify the upper layer about a successful state transition of the CAN controller, in case the state transition was triggered by function

service GetCounterValue for timeout monitoring to avoid blocking functions.⌋()

**7.3.5 State transition caused by function Can\_SetControllerMode**

<span id="page-43-4"></span>development error detection for the Can module is enabled.⌋()

shall maintain the CAN controller in the state STOPPED.⌋()

<span id="page-43-0"></span>network are not set.⌋()

Can module.

transition.⌋()

limited.⌋(SRS\_SPAL\_12077)

Can\_SetControllerMode.⌋()

STOPPED STARTED

continue to poll the flag.⌋(SRS\_SPAL\_12077)

45 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**State transition caused by function Can\_SetControllerMode(CAN\_T\_SLEEP)**

**[SWS\_Can\_00261]** ⌈The function Can\_SetControllerMode(CAN\_T\_START) shall set the hardware registers in a way that makes the CAN controller participating on the

**[SWS\_Can\_00262]** ⌈The function Can\_SetControllerMode(CAN\_T\_START) shall wait for limited time until the CAN controller is fully operational. Compare to

Transmit requests that are initiated before the CAN controller is operational get lost. The only indicator for operability is the reception of TX confirmations or RX indications. The sending entities might get a confirmation timeout and need to be

**[SWS\_Can\_00409]** ⌈When the function Can\_SetControllerMode(CAN\_T\_START) is entered and the CAN controller is not in state STOPPED it shall detect a invalid state

**State transition caused by function Can\_SetControllerMode(CAN\_T\_STOP)**

**[SWS\_Can\_00263]** ⌈The function Can\_SetControllerMode(CAN\_T\_STOP) shall set the bits inside the CAN hardware such that the CAN controller stops participating on

**[SWS\_Can\_00264]** ⌈The function Can\_SetControllerMode(CAN\_T\_STOP) shall wait for a limited time until the CAN controller is really switched off. Compare to

**[SWS\_Can\_00282]** ⌈The function Can\_SetControllerMode(CAN\_T\_STOP) shall

**[SWS\_Can\_00283]** ⌈The function Can\_SetControllerMode(CAN\_T\_STOP) shall not

Hint: Even if pending messages are cancelled by the function Can\_SetControllerMode(CAN\_T\_STOP), there are hardware restrictions and racing problems. So it cannot be guaranteed if the cancelled messages are still processed

**[SWS\_Can\_00410]** ⌈When the function Can\_SetControllerMode(CAN\_T\_STOP) is entered and the CAN controller is neither in state STARTED nor in state STOPPED,

it shall detect a invalid state transition (Compare to [SWS\\_Can\\_00200\)](#page-69-3).⌋()

software triggered

network.⌋()

[SWS\\_Can\\_00371.](#page-43-1)⌋()

able to cope with that.

transition (Compare to [SWS\\_Can\\_00200\)](#page-69-3).⌋()

STARTED STOPPED

software triggered

the network.⌋()

[SWS\\_Can\\_00371.](#page-43-1)⌋()

by the hardware or not.

cancel pending messages. ⌋()

call a cancellation notification.⌋()

46 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**State transition caused by Hardware Wakeup (triggered by wake-up event from** 

**[SWS\_Can\_00265]** ⌈The function Can\_SetControllerMode(CAN\_T\_SLEEP) shall set

**[SWS\_Can\_00266]** ⌈If the CAN HW does support a sleep mode, the function Can\_SetControllerMode(CAN\_T\_SLEEP) shall wait for a limited time until the CAN controller is in SLEEP state and it is assured that the CAN hardware is wake able.

**[SWS\_Can\_00290]** ⌈If the CAN HW does not support a sleep mode, the function Can\_SetControllerMode(CAN\_T\_SLEEP) shall set the CAN controller to the logical

**[SWS\_Can\_00405]** ⌈This logical sleep mode shall left only, if function

**[SWS\_Can\_00411]** ⌈When the function Can\_SetControllerMode(CAN\_T\_SLEEP) is entered and the CAN controller is neither in state STOPPED nor in state SLEEP, it

**State transition caused by function Can\_SetControllerMode(CAN\_T\_WAKEUP)**

**[SWS\_Can\_00267]** ⌈If the CAN HW does not support a sleep mode, the function Can\_SetControllerMode(CAN\_T\_WAKEUP) shall return from the logical sleep mode, but have no effect to the CAN controller state (as the controller is already in stopped

**[SWS\_Can\_00268]** ⌈The function Can\_SetControllerMode(CAN\_T\_WAKEUP) shall wait for a limited time until the CAN controller is in STOPPED state. Compare to

**[SWS\_Can\_00412]** ⌈When the function Can\_SetControllerMode(CAN\_T\_WAKEUP) is entered and the CAN controller is neither in state SLEEP nor in state STOPPED, it

<span id="page-45-0"></span>shall detect a invalid state transition (Compare to [SWS\\_Can\\_00200\)](#page-69-3).⌋()

**7.3.6 State transition caused by Hardware Events**

shall detect a invalid state transition (Compare to [SWS\\_Can\\_00200\)](#page-69-3).⌋()

 STOPPED SLEEP software triggered

the controller into sleep mode.⌋()

Compare to [SWS\\_Can\\_00371.](#page-43-1)⌋()

 SLEEP STOPPED software triggered

Can\_SetControllerMode(CAN\_T\_WAKEUP) is called.⌋()

sleep mode.⌋()

state).⌋()

**CAN bus)**

[SWS\\_Can\\_00371.](#page-43-1)⌋()

SLEEP STOPPED

47 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

triggered by incoming L-PDUs

EcuM\_CheckWakeup

SRS\_SPAL\_12069, SRS\_Can\_01054)

CAN\_NOT\_OK.⌋(SRS\_Can\_01122)

STARTED STOPPED

<span id="page-46-0"></span>recovery.⌋(SRS\_Can\_01060)

caused a wake-up.⌋()

<span id="page-46-3"></span>**[SWS\_Can\_00020]** ⌈

**controller)**

The ECU Statemanager module is notified with the function

bus), the CAN controller shall transition into the state STOPPED.⌋()

This state transition will only occur when sleep mode is supported by hardware.

**[SWS\_Can\_00270]** ⌈On hardware wakeup (triggered by a wake-up event from CAN

<span id="page-46-1"></span>**[SWS\_Can\_00271]** ⌈On hardware wakeup (triggered by a wake-up event from CAN bus), the Can module shall call the function EcuM\_CheckWakeup either in interrupt context or in the context of Can\_MainFunction\_Wakeup.⌋(SRS\_BSW\_00375,

**[SWS\_Can\_00269]** ⌈The Can module shall not further process the L-PDU that

<span id="page-46-7"></span>**[SWS\_Can\_00048]** ⌈In case of a CAN bus wake-up during sleep transition, the function Can\_SetControllerMode(CAN\_T\_WAKEUP) shall return

**State transition caused by Bus-Off (triggered by state change of CAN** 

The CanIf module is notified with the function CanIf\_ControllerBusOff after

<span id="page-46-4"></span>**[SWS\_Can\_00272]** ⌈After bus-off detection, the CAN controller shall transition to the state STOPPED and the Can module shall ensure that the CAN controller doesn't

<span id="page-46-5"></span>**[SWS\_Can\_00273]** ⌈After bus-off detection, the Can module shall cancel still

<span id="page-46-6"></span>**[SWS\_Can\_00274]** ⌈The Can module shall disable or suppress automatic bus-off

The ECU State Manager module shall initialize the Can module during startup phase by calling the function Can\_Init before using any other functions of the Can module.

pending messages without raising a cancellation notification. ⌋(SRS\_Can\_01060)

triggered by hardware if the CAN controller reaches bus-off state

STOPPED state is reached.⌋(SRS\_Can\_01055)

participate on the network anymore. ⌋(SRS\_Can\_01060)

**7.4 Can module/Controller Initialization**

static variables, including flags,

<span id="page-46-2"></span>**[SWS\_Can\_00250]** ⌈The function Can\_Init shall initialize:

Common setting for the complete CAN HW unit

48 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CAN controller specific settings for each CAN controller⌋(SRS\_BSW\_00101)

<span id="page-47-2"></span>**[SWS\_Can\_00053]** ⌈Can\_Init shall not change registers of CAN controller Hardware

The Can module shall apply the following rules regarding initialization of controller

 **[SWS\_Can\_00407]** ⌈If the hardware allows for only one usage of the register, the Can module implementing that functionality is responsible initializing the

If the register can affect several hardware modules and if it is an I/O register it

One-time writable registers that require initialization directly after reset shall be

All other registers shall be initialized by the startup code.⌋(SRS\_SPAL\_12461)

**[SWS\_Can\_00056]** ⌈Post-Build configuration elements that are marked as 'multiple' ('M' or 'x') in chapter [10](#page-82-1) can be selected by passing the pointer 'Config' to the init

<span id="page-47-4"></span>**[SWS\_Can\_00062]** ⌈If re-initialization is necessary the function Can\_SetBaudrate shall re-initialize the CAN controller and the controller specific

**[SWS\_Can\_00255]** ⌈The function Can\_SetBaudrate shall only affect register areas

<span id="page-47-0"></span>**[SWS\_Can\_00021]** ⌈The desired CAN controller configuration can be selected with

the parameter Config. ⌋(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405,

<span id="page-47-1"></span>**[SWS\_Can\_00291]** ⌈Config is a pointer into an array of implementation specific data structure stored in ROM. The different controller configuration sets are located as

The possible values for Config are provided by the configuration description (see

The Can module configuration defines the global CAN HW Unit settings and

If re-initialization is necessary the CanIf module must first set the CAN controller in STOPPED state before Can\_SetBaudrate can be invoked.

that contain specific configuration for a single CAN controller. ⌋()

If the register can affect several hardware modules and if it is not an I/O

resources that are not used. ⌋(SRS\_SPAL\_12125)

shall be initialized by the PORT driver.

initialized by the startup code.

settings.⌋(SRS\_Can\_01139, SRS\_Can\_01042)

SRS\_SPAL\_12263, SRS\_SPAL\_12265)

chapter [10\)](#page-82-1).

data structures in ROM.⌋(SRS\_BSW\_00438)

references to the default CAN controller configuration sets.

register it shall be initialized by the MCU driver.

<span id="page-47-3"></span>registers:

register.

function of the module. ⌋()

49 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-48-4"></span>**Figure 7-3: Example of assignment of HTHs and HRHs to the Hardware Objects. The numbering of HTHs and HRHs are implementation specific. The chosen numbering is only an example.**

<span id="page-48-5"></span>**[SWS\_Can\_00276]** ⌈The function Can\_Write shall store the swPduHandle that is given inside the parameter PduInfo until the Can module calls the CanIf\_TxConfirmation for this request where the swPduHandle is given as

The feature of [SWS\\_Can\\_00276](#page-48-5) is used to reduce time for searching in the CanIf

<span id="page-48-3"></span>**[SWS\_Can\_00016]** ⌈The Can module shall call CanIf\_TxConfirmation to indicate a successful transmission. It shall either called by the TX-interrupt service routine of the corresponding HW resource or inside the Can\_MainFunction\_Write in case of

On L-PDU transmission, the Can module converts the L-PDU contents ID and DLC

<span id="page-48-1"></span>**[SWS\_Can\_00059]** ⌈Data mapping by CAN to memory is defined in a way that the CAN data byte which is sent out first is array element 0, the CAN data byte which is

**[SWS\_Can\_00427]** ⌈If the presentation inside the CAN Hardware buffer differs from AUTOSAR definition, the Can module must provide an adapted SDU-Buffer for the

<span id="page-48-2"></span>**[SWS\_Can\_00100]** ⌈Several TX hardware objects with unique HTHs may be configured. The CanIf module provides the HTH as parameter of the TX request. See

> ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU

Message Objects of CAN Hardware

to a hardware specific format (if necessary) and triggers the transmission.

sent out last is array element 7.⌋(SRS\_SPAL\_12063)

[Figure 7-3](#page-48-4) for a possible configuration.⌋(SRS\_Can\_01135)

<span id="page-48-0"></span>**7.5 L-PDU transmission**

upper layers.⌋()

HRH = 0 HRH = 1 unused HRH = 2 HRH = 3 unused HTH = 4 HTH = 5

parameter. ⌋()

module implementation.

polling mode.⌋(SRS\_Can\_01051)

50 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Figure 7-4: Example of assignment of HTHs and HRHs to the Hardware Objects with multiplexed transmission. The numbering of HTHs and HRHs are implementation specific. The chosen numbering is only an example.**

To prevent priority inversion two mechanisms are necessary: multiplexed

<span id="page-49-2"></span>**[SWS\_Can\_00277]** ⌈The Can module shall allow that the functionality "Multiplexed Transmission" is statically configurable (ON | OFF) at pre-compile

<span id="page-49-4"></span>**[SWS\_Can\_00402]** ⌈The Can module shall support multiplexed transmission

 Multiple transmit hardware objects, which are grouped to a transmit entity can be filled over the same register set, and the microcontroller stores the L-PDU into a

The Hardware provides registers or functions to identify a free transmit hardware

<span id="page-49-5"></span>**[SWS\_Can\_00403]** ⌈The Can module shall support multiplexed transmission for

devices, which send L-PDUs in order of L-PDU priority.⌋(SRS\_Can\_01134)

Note: Software emulation of priority handling should be avoided, because the

overhead would void the advantage of the multiplexed transmission.

"CanHwObjectCount") shall be assigned by one HTH to represent one transmit

<span id="page-49-1"></span>transmission and hardware cancellation (see chapter [2.1\)](#page-10-0).

object within a transmit entity.⌋(SRS\_Can\_01134)

<span id="page-49-3"></span>**[SWS\_Can\_00401]** ⌈Several transmit hardware objects (defined by

<span id="page-49-0"></span>**7.5.1 Priority Inversion**

**7.5.1.1 Multiplexed Transmission**

entity to the upper layer.⌋(SRS\_Can\_01134)

mechanisms for devices where either

free buffer autonomously,

or

time.⌋(SRS\_Can\_01134)

51 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

For some applications, it is required to transmit always the newest data on the bus. L-PDUs which are pending in the transmit buffer from the previous transmit cycle must be replaced by an L-PDU of current transmit cycle. This requirement is supported by cancellation of pending L-PDUs with identical priority. However, cancellation and replacement of an L-PDU with identical priority can lead to priority inversion, which is in conflict with the requirement to prevent priority inversion. To satisfy both requirements, the configuration parameter *CanIdenticalIdCancellation*

<span id="page-50-4"></span>**[SWS\_Can\_00278]** ⌈The Can module shall allow that the functionality "Transmit Cancellation" is statically configurable (ON | OFF) at pre-compile

**[SWS\_Can\_00432]** ⌈The Can module shall allow that the cancellation of pending L-PDUs with identical priority is statically configurable at pre-compile time by parameter

<span id="page-50-1"></span>**[SWS\_Can\_00285]** ⌈Transmit cancellation may only be used when transmit buffers

<span id="page-50-2"></span>**[SWS\_Can\_00286]** ⌈The Can module shall initiate a cancellation, when the hardware transmit object assigned by a HTH is busy and an L-PDU with higher

**[SWS\_Can\_00433]** ⌈The Can module shall initiate a cancellation, when the hardware transmit object assigned by a HTH is busy, an L-PDU with identical priority

The following two items are valid, in case multiplexed transmission functionality is

<span id="page-50-5"></span>**[SWS\_Can\_00399]** ⌈The Can module shall initiate a cancellation of the L-PDU with the lowest priority, when all hardware transmit objects assigned by the HTH are busy and an L-PDU with a higher priority is requested to be

<span id="page-50-6"></span>**[SWS\_Can\_00400]** ⌈The Can module shall initiate a cancellation, when one of the hardware transmit objects assigned by the HTH is busy, an L-PDU with identical priority is requested to be transmitted and *CanIdenticalIdCancellation* is

The incoming request is also rejected because the cancellation is asynchronous.

<span id="page-50-3"></span>**[SWS\_Can\_00287]** ⌈The Can module shall raise a notification when the cancellation was successful by calling the function

is requested to be transmitted and *CanIdenticalIdCancellation* is enabled.⌋()

enabled and several hardware transmit objects are assigned by one HTH:

enables/disables the cancellation of L-PDUs with identical priority.

⌋()

are enabled inside the CanIf module.⌋(SRS\_Can\_01133)

priority is requested to be transmitted.⌋(SRS\_Can\_01133)

The complete cancellation sequence is described in the CanIf module [\[5\].](#page-13-2)

<span id="page-50-0"></span>**7.5.1.2 Transmit Cancellation**

time.⌋(SRS\_Can\_01133)

*CanIdenticalIdCancellation.*

transmitted.⌋(SRS\_Can\_01133)

enabled.⌋(SRS\_Can\_01133)

CanIf\_CancelTxConfirmation.⌋(SRS\_Can\_01133)

52 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

To prevent loss of received messages, some controllers support a FIFO built from a set of hardware objects, while on other controllers it is possible to

<span id="page-51-7"></span>**[SWS\_Can\_00288]** ⌈The TX request for the new L-PDU shall be repeated by the CanIf module, inside the notification function CanIf\_CancelTxConfirmation.

For sequence relevant streams the sender must assure that the next transmit request

<span id="page-51-4"></span>**[SWS\_Can\_00011]** ⌈The Can module shall directly copy the data from the upper layer buffers. It is the responsibility of the upper layer to keep the buffer consistent

<span id="page-51-5"></span>**[SWS\_Can\_00279]** ⌈On L-PDU reception, the Can module shall call the RX indication callback function CanIf\_RxIndication with ID, Hoh, ControllerId in parameter Mailbox, and the DLC and pointer to the L-SDU buffer in parameter

**[SWS\_Can\_00423]** ⌈In case of an Extended CAN frame, the Can module shall convert the ID to a standardized format since the Upper layer (CANIF) does not know whether the received CAN frame is a Standard CAN frame or Extended CAN frame. In case of an Extended CAN frame, MSB of a received CAN frame ID needs to be

**Note:** CanDrv does not indicate whether the received message is a conventional

<span id="page-51-6"></span>**[SWS\_Can\_00396]** ⌈The RX-interrupt service routine of the corresponding HW resource or the function Can\_MainFunction\_Read in case of polling mode shall call

<span id="page-51-3"></span>**[SWS\_Can\_00060]** ⌈Data mapping by CAN to memory is defined in a way that the CAN data byte which is received first is array element 0, the CAN data byte which is

If the presentation inside the CAN Hardware buffer differs from AUTOSAR definition, the Can module must provide an adapted SDU-Buffer for the upper

made as '1' to mark the received CAN frame as Extended.⌋()

the callback function CanIf\_RxIndication.⌋(SRS\_Can\_01045)

<span id="page-51-1"></span>until return of function call (Can\_Write).⌋(SRS\_SPAL\_12075, SRS\_Can\_01059)

<span id="page-51-0"></span>for the same CAN ID is only initiated after the last request was confirmed.

⌋(SRS\_Can\_01133) Implementation note:

**7.6 L-PDU reception**

PduInfoPtr.⌋(SRS\_Can\_01045)

CAN frame or a CAN FD frame.

received last is array element 7.

**7.6.1 Receive Data Consistency**

<span id="page-51-2"></span>layers.⌋(SRS\_SPAL\_12063)

**7.5.2 Transmit Data Consistency**

53 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

If the CAN hardware cannot be configured to lock the RX hardware object after reception (hardware feature), it could happen that the hardware buffer is overwritten

exactly one function that is never interrupted by itself.⌋(SRS\_Can\_01059)

**Figure 7-5: Example of assignment of same HRHs to multiple Hardware Objects The chosen numbering is only an example.**

**[SWS\_Can\_00299]** ⌈The Can module shall copy the L-SDU in a shadow buffer after reception, if the RX buffer cannot be protected (locked) by CAN Hardware against

**[SWS\_Can\_00300]** ⌈The Can module shall copy the L-SDU in a shadow buffer, if the

The complete RX processing (including copying to destination layer, e.g. COM) is done in the context of the RX interrupt or in the context of the

<span id="page-52-0"></span>**[SWS\_Can\_00012]** ⌈The Can module shall guarantee that neither the ISRs nor the function Can\_MainFunction\_Read can be interrupted by itself. The CAN hardware (or shadow) buffer is always consistent, because it is written and read in sequence in

configure another hardware object with the same properties that works as a

[**SWS\_CAN\_00489**]⌈ The CAN driver shall support controllers which implement a

[**SWS\_CAN\_00490**]⌈ Controllers that do not support a hardware FIFO often provide

hardware objects take over when the primary hardware object is busy. The number

hardware FIFO. The size of the FIFO is configured via "CanHwObjectCount".

the capabilities to implement a shadow buffer mechanism, where additional

shadow buffer and steps in when the main object is busy.

of hardware objects is configured via "CanHwObjectCount".⌋()

overwriting by a newly received message.⌋()

CAN Hardware is not globally accessible.⌋()

Can\_MainFunction\_Read.

⌋()

54 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

by a newly arrived message. In this case, the CAN controller detects an "overwrite"

If the CAN hardware can be configured to lock the RX hardware object after reception, it could happen that the newly arrived message cannot be stored to the hardware buffer. In this case, the CAN controller detects an "overrun" event, if

**[SWS\_Can\_00395]** ⌈If the development error detection for the Can module is enabled, the Can module shall raise the error CAN\_E\_DATALOST in case of

The system designer shall assure that the runtime for message reception (interrupt

The Can module handles wakeups that can be detected by the Can controller itself and not via the Can transceiver. There are two possible scenarios: wakeup by

For wakeup by interrupt, an ISR of the Can module is called when the hardware

<span id="page-53-2"></span>**[SWS\_Can\_00364]** ⌈If the ISR for wakeup events is called, it shall call EcuM\_CheckWakeup in turn. The parameter passed to EcuM\_CheckWakeup shall be the ID of the wakeup source referenced by the CanWakeupSourceRef configuration parameter.⌋(SRS\_BSW\_00375, SRS\_SPAL\_12069, SRS\_Can\_01054) The ECU State Manager will then set up the MCU and call the Can module back via

When wakeup events are detected by polling, the ECU State Manager will cyclically call Can\_CheckWakeup via the Can Interface as before. In both cases, Can\_CheckWakeup will check if there was a wakeup detected by a Can controller and return the result. The CAN driver will then inform the ECU State Manager of the

The wakeup validation to prevent false wakeup events, will be done by the ECU State Manager and the Can Interface afterwards and without any help from the Can

For a general description of the wakeup mechanisms and wakeup sequence

The Can module offers only an event triggered notification interface to the CanIf

<span id="page-53-3"></span>**[SWS\_Can\_00099]** ⌈The hardware events may be detected by an interrupt or by polling status flags of the hardware objects. The configuration possibilities regarding polling is hardware dependent (i.e. which events can be polled, which events need to

the Can Interface, resulting in a call to Can\_CheckWakeup.

<span id="page-53-1"></span>diagrams refer to Specification of ECU State Manager [\[7\].](#page-13-4)

module. Each notification is represented by a callback function.

be polled), and not restricted by this standard. ⌋(SRS\_Can\_01132)

wakeup event via EcuM\_SetWakeupEvent.

**7.8 Notification concept**

<span id="page-53-0"></span>driven or polling) correlates with the fasted possible reception in the system.

event, if supported by hardware.

"overwrite" or "overrun" event detection.⌋()

supported by hardware.

Implementation Hint:

detects the wakeup.

module.

**7.7 Wakeup concept**

interrupt and wakeup by polling.

55 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-54-3"></span>**[SWS\_Can\_00007]** ⌈It shall be possible to configure the driver such that no

The configuration of what is and is not polled by the Can module is internal to the driver, and not visible outside the module. The polling is done inside the CAN main functions (Can\_MainFunction\_xxx). Also the polled events are notified by the appropriate callback function. Then the call context is not the ISR but the CAN main function. The implementation of all callback functions shall be done as if the call

For further details see also description of the CAN main functions Can\_MainFunction\_Read, Can\_MainFunction\_Write, Can\_MainFunction\_BusOff and

It uses all shared variables in an atomic way, unless each is allocated to a

Transmit requests are simply forwarded by the CanIf module inside the function

The function CanIf\_Transmit is re-entrant. Therefore the function Can\_Write needs to

Further (preemptive) calls will return with CAN\_BUSY when the write can't be performed re-entrant. (example: write to different hardware TX Handles allowed,

In case of CAN\_BUSY the CanIf module queues that request. (same behavior as if

Can\_EnableCanInterrupts and Can\_DisableCanInterrupts may be called inside re-

The CAN main functions (i.e. Can\_MainFunction\_Read) shall not be interrupted by

Optimizing energy efficiency is becoming increasingly important in all automotive domains since energy consumption has direct impact on fuel consumption, CO2 emissions, and range of hybrid or all electric vehicles. The concept of *Pretended* 

interrupts at all are used (complete polling). ⌋(SRS\_Can\_01062)

A routine must satisfy the following conditions to be reentrant:

It does not use the hardware in a non-atomic way.

be implemented thread-safe (for example by using mutexes):

entrant functions. Therefore these functions also need to be reentrant. All other services don't need to be implemented as reentrant functions.

<span id="page-54-0"></span>themselves. Therefore these CAN main functions are not reentrant.

*Networking* has a high potential for energy reduction on ECU level.

specific instance of the function. It does not call non-reentrant functions.

write to same TX Handles not allowed)

all hardware objects are busy).

<span id="page-54-2"></span>**7.10Pretended Networking**

context was the ISR.

CanIf\_Transmit.

<span id="page-54-1"></span>Can\_MainFunction\_Wakeup.

**7.9 Reentrancy issues**

(c) ICOM is a separate hardware

component with its own Communication Controller

56 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

(b) ICOM is a functional hardware

Figure 7-6: Possible ICOM implementations

The use of *Intelligent Communication Controllers* (ICOM) is planned to support those features (no specific hardware implementation mandatory). If some or all of the functionality of an ECU is temporarily not required, e.g., based on the vehicle state, the ECU can enter a "Pretended Networking" mode. In this mode, the MCU and/or peripherals are switched into a low-power mode. Only the ICOM and the connected transceivers stay active. The ICOM generates a wakeup event, caused by, e.g. a received bus message or local event, when the ECU needs to resume operation. Depending on the ICOM implementation, message ID and payload of received messages may either be evaluated and filtered completely in hardware, require a callback mechanism in software, or be a combination of both. As shown in Figure 7- 5, the ECU implementation can be divided into three possible variants - a software approach with re-use of state-of-the-art communication controllers (a). Approach (b) depicts a functional hardware extension of state-of-the-art communication controller and approach (c) shows a hardware variant with a 2nd extended communication controller for wakeup handling. All variants and ICOM implementations shall be

Depending on the hardware implementation, the ICOM is also able to send messages. By using the ICOM to continue to send, e.g., status messages, other nodes that rely on that message are not affected by an ECU in Pretended

Furthermore, Pretended Networking aims at reducing wakeup response time, i.e., the time between a wakeup event and valid behavior of an ECU. By using the ICOM to save relevant messages during activated Pretended Networking mode, the application has access to the last valid signal values directly after resuming operation. Therefore, the ECU can immediately respond to a user request after wakeup and does not have to wait until the according message is received again.

extension of the existing Communication Controller

(a) ICOM Software implementation: ICOM features are exclusively implemented in software, reusing the existing Communication

supported by Pretended Networking.

Networking mode.

Controller

57 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-56-0"></span>**7.10.1 Support Pretended Networking mode handling**

Can\_SetIcomConfiguration with a configuration ID greater 0. ⌋**()**

driver shall store the information that ICOM is activated. ⌋**()**

if a new configuration shall be applied for CAN controller and ICOM. ⌋**()**

initialization of the CAN controller.⌋()

controller (incl. ICOM). ⌋**()**

ICOM\_SWITCH\_E\_FAILED. ⌋**()**

driver shall disable all receive interrupts. ⌋**()**

disable interrupts for tx messages. ⌋**()**

**Activation of Pretended Networking:**

Pretended Networking was successful. ⌋**()**

**[SWS\_CAN\_00497]** ⌈The CAN driver shall deactivate Pretended Networking after

**[SWS\_CAN\_00462]**⌈ Pretended Networking shall be activated by calling

**[SWS\_CAN\_00463]**⌈CAN driver is responsible to check the configuration parameters

[SWS\_CAN\_00464]⌈CAN driver is responsible to perform reconfiguration of the CAN

[SWS\_CAN\_00465]⌈CAN driver is responsible to notify CAN interface if activation of

[SWS\_CAN\_00466]⌈If activation of Pretended Networking was successful the CAN

[SWS\_CAN\_00467]⌈If activation was successful then CanIf\_CurrentIcomConfiguration shall be called with the parameter Error set to ICOM\_SWITCH\_E\_OK. If activation was not successful then CanIf\_CurrentIcomConfiguration shall be called with the parameter Error set to

 [SWS\_CAN\_00468]⌈If Pretended Networking is activated without having hardware support (software implementation – variant a) the CAN driver shall disable receive interrupts for messages, which are not relevant for wakeup (only messages which

[SWS\_CAN\_00469]⌈ If Pretended Networking is activated with CanIcomVariant set to CAN\_ICOM\_VARIANT\_HW (implementation variant b + c in Figure 7-6) the CAN

[SWS\_CAN\_00470]⌈If Pretended Networking is activated the CAN driver shall

**[SWS\_CAN\_00498]**⌈ The CAN driver shall deactivate Pretended Networking before

are configured as wakeup causes shall generate wakeup interrupts). ⌋**()**

the CAN Controller is started by SetControllerMode(CAN\_T\_START)⌋()

58 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-57-2"></span>**[SWS\_Can\_00104]** ⌈The Can module shall be able to detect the following errors and exceptions depending on its configuration

**Deactivation of Pretended Networking:**

enable interrupts for tx messages. ⌋**()**

ICOM\_SWITCH\_E\_FAILED otherwise.⌋**()**

messages in Pretended Networking mode. ⌋**()**

Pretended Networking Mode to CanIf.⌋**()**

<span id="page-57-1"></span>**7.11Error classification**

configuration. ⌋**()**

CanIcomVariant). ⌋**()**

Can\_SetIcomConfiguration with a configuration ID = 0. ⌋**()**

[SWS\_CAN\_00471]⌈Pretended Networking shall be deactivated by calling

[SWS\_CAN\_00472]⌈If Pretended Networking is deactivated the CAN driver shall enable interrupts for all receive messages which are configured in the normal

[SWS\_CAN\_00473]⌈If Pretended Networking is deactivated the CAN driver shall

[SWS\_CAN\_00474]⌈ CAN driver shall inform CanIf about a configuration switch by calling CanIf\_CurrentIcomConfiguration. The error parameter is set to ICOM\_SWITCH\_E\_OK if deactivation is successful and to

[SWS\_CAN\_00475]⌈ If development error detection for the Can module is enabled, then function Can\_SetIcomConfiguration shall report the development error

**[SWS\_CAN\_00499]**⌈ The CAN driver shall deactivate Pretended Networking before

[SWS\_CAN\_00477]⌈Autonomous sending of messages in Pretended Networking mode shall be supported only if additional ICOM hardware is available. A configuration parameter defines if there is hardware support on not (Refer to

[SWS\_CAN\_00478]⌈If the ICOM is implemented in software it must not send

[SWS\_CAN\_00479]⌈ CanDriver shall forward all received messages received during

CAN\_E\_ICOM\_CONFIG\_INVALID if it is called with an invalid ConfigurationId. ⌋**()**

<span id="page-57-0"></span>the CAN Controller is stopped by SetControllerMode(CAN\_T\_STOP).⌋**()**

**7.10.2 Support autonomous sending and receiving of messages**

*[hex]*

0x01 0x02 0x03 0x04

59 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

(development/production)⌋(SRS\_BSW\_00337, SRS\_BSW\_00385,

Development CAN\_E\_PARAM\_POINTER

<span id="page-58-3"></span>**[SWS\_Can\_00026]** ⌈The Can module shall indicate errors that are caused by erroneous usage of the Can module API. This covers API parameter checks and call

<span id="page-58-5"></span>**[SWS\_Can\_00091]** ⌈After return of the DET the Can module's function that raised

<span id="page-58-4"></span>**[SWS\_Can\_00089]** ⌈The Can module's environment shall indicate development errors only in the return values of a function of the Can module when DET is switched on and the function provides a return value. The returned value is

The Can module does not call the Diagnostic Event Manager, because there is no

CAN\_BUSY is reported via return value of the function Can\_Write. The CanIf module reacts according the sequence diagrams specified for the CanIf module.CAN\_NOT\_OK is reported via return value in case of a wakeup during transition to sleep mode.Bus-off and Wake-up events are forwarded via notification

sequence errors. ⌋(SRS\_BSW\_00337, SRS\_BSW\_00323, SRS\_SPAL\_00157)

CAN\_NOT\_OK. ⌋(SRS\_BSW\_00369, SRS\_BSW\_00386, SRS\_SPAL\_12448)

the development error shall return immediately.⌋(SRS\_SPAL\_12448)

CAN\_E\_PARAM\_HANDLE CAN\_E\_PARAM\_DLC

CAN\_E\_PARAM\_CONTROLLER

Development CAN\_E\_UNINIT 0x05

Development CAN\_E\_TRANSITION 0x06

Development CAN\_E\_DATALOST 0x07

Development CAN\_E\_PARAM\_BAUDRATE 0x08

Development CAN\_E\_ICOM\_CONFIG\_INVALID 0x09

*Type or error Relevance Related error code Value* 

SRS\_BSW\_00331)

API Service called with

API Service used without

Invalid transition for the

Received CAN message

Parameter Baudrate has

Invalid ICOM

**7.11.1 Development Errors**

<span id="page-58-1"></span>**7.11.2 Production Errors**

**7.11.3 Return Values**

callback functions.

<span id="page-58-2"></span>production error code defined for the Can module.

wrong parameter

initialization

current mode

an invalid value

<span id="page-58-0"></span>Configuration Id

is lost

60 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

For performance reasons some CAN controllers allow to use a Flexible Data-Rate feature called CAN FD (see "CAN with Flexible Data-Rate" specification). Indicated during the arbitration phase it is possible to switch to a higher baud rate during payload and CRC. This second baud rate has to be configured by extending CanControllerBaudrateConfig with CanControllerFdBaudrateConfig. If a baud rate is active which has a CAN FD configuration (see CanControllerFdBaudrateConfig) the CAN FD feature is enabled for this controller. The specified second baud rate is needed to support reception of CAN FD frames with bit rate switch (BRS). Whether the second baudrate is used for transmission or not depends on configuration parameter CanControllerTxBitRateSwitch (see CanControllerFdBaudrateConfig).

However, there may be cases where conventional CAN 2.0 messages need to betransmitted in networks supporting CAN-FD messages for example to facilitate CAN selective wakeup. In these cases it is necessary to support transmitting interleaved conventional CAN messages with CAN-FD messages. This can be achieved on frame level by using the two most significant bits of the CanId (see Can\_IdType, SWS\_Can\_00416) passed during Can\_Write to indicate which kind of frame shall be used. Additionally, it is possible to switch to a non CAN FD baud rate using Can\_SetBaudrate() which forces CanDrv to ignore the CAN FD flag in the

<span id="page-59-0"></span>**7.12CAN FD Support**

CanId parameter.

61 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_CAN\_00487]**⌈ The types specified in Can\_GeneralTypes shall be declared in

**[SWS\_Can\_00439]**⌈The content of Can\_GeneralTypes.h shall be protected by a

**[SWS\_Can\_00440]**⌈If different CAN drivers are used, only one instance of this file has to be included in the source tree. For implementation all Can\_GeneralTypes.h

related types in the documents mentioned before shall be considered.⌋()

The prefix of the function names may be changed in an implementation with several

<span id="page-60-0"></span>**8 API specification**

**8.1 Imported types** 

**[SWS\_Can\_00222]** ⌈

*Module Imported Type*

ComStack\_Types IcomConfigIdType

Dem Dem\_EventIdType

Icu Icu\_ChannelType Os CounterType

Std\_Types Std\_ReturnType

**8.2 Type definitions**

Can\_GeneralTypes.h ⌋()

CAN\_GENERAL\_TYPES define. ⌋()

<span id="page-60-2"></span>⌋()

CanIf CanIf\_ControllerModeType Can\_GeneralTypes Can\_HwHandleType

Can\_ReturnType

Can\_HwType Can\_PduType

PduIdType PduInfoType

EcuM EcuM\_WakeupSourceType

StatusType TickRefType

Can\_StateTransitionType

IcomSwitch\_ErrorType

Dem\_EventStatusType

Std\_VersionInfoType

<span id="page-60-1"></span>Can modules as described in [SWS\\_Can\\_00284.](#page-38-5)

In this chapter all types included from the following files are listed:

62 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description:* This is the type of the external data structure containing the overall initialization

initialization data structure are CAN hardware specific.

data for the CAN driver and SFR settings affecting all controllers. Furthermore it contains pointers to controller configuration structures. The contents of the

<span id="page-61-0"></span>**8.2.1 Can\_ConfigType**

**8.2.2 Can\_PduType**

*Name:* Can\_PduType *Type:* Structure

*Element:* PduIdType swPduHandle --

*Range:* Standard16Bit -- 0..0x47FF

frame type:

uint8 length -- Can\_IdType id - uint8\* sdu --

Standard32Bit -- 0..0x400007FF Extended32Bit -- 0..0xDFFFFFFF

00 CAN message with Standard CAN ID 01 CAN FD frame with Standard CAN ID 10 CAN message with Extended CAN ID 11 CAN FD frame with Extended CAN ID

*Description:* Represents the Identifier of an L-PDU. The two most significant bits specify the

*Description:* This type is used to provide ID, DLC and SDU from CAN interface to CAN driver.

**[SWS\_Can\_00415]** ⌈

**8.2.3 Can\_IdType**

*Name:* Can\_IdType *Type:* uint16, uint32

**8.2.4 Can\_HwHandleType**

*Name:* Can\_HwHandleType

**[SWS\_Can\_00429]** ⌈

**[SWS\_Can\_00416]** ⌈

*Name:* Can\_ConfigType *Type:* Structure

*Range:* Implementation specific.

**[SWS\_Can\_00413]** ⌈

<span id="page-61-1"></span>⌋()

<span id="page-61-2"></span>⌋()

<span id="page-61-3"></span>⌋()

63 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

object was available

transition

CAN\_NOT\_OK error occurred or wakeup event occurred during sleep

CAN\_BUSY transmit request could not be processed because no transmit

*Type:* uint8, uint16

**8.2.5 Can\_HwType**

*Name:* Can\_HwType *Type:* Structure

**[SWS\_CAN\_00496]**⌈

**[SWS\_Can\_00417]** ⌈

*Type:* Enumeration

**8.2.7 Can\_ReturnType**

*Name:* Can\_ReturnType *Type:* Enumeration

*Range:* CAN\_OK success

*Description:* Return values of CAN driver API .

[SWS\_Can\_00039] ⌈

<span id="page-62-0"></span>⌋()

<span id="page-62-1"></span>⌋()

<span id="page-62-2"></span>⌋()

*Range:* Standard -- 0..0x0FF

as the specific CanId.

**8.2.6 Can\_StateTransitionType**

*Name:* Can\_StateTransitionType

Extended -- 0..0xFFFF

*Description:* Represents the hardware object handles of a CAN hardware unit. For CAN

*Element:* Can\_IdType CanId Standard/Extended CAN ID of CAN L-

*Description:* This type defines a data structure which clearly provides an Hardware Object

*Range:* CAN\_T\_START CAN controller transition value to request state STARTED.

<span id="page-62-3"></span>from state SLEEP.

*Description:* State transitions that are used by the function CAN\_SetControllerMode

PDU

Object Range

identify the corresponding controller

Can\_HwHandleType Hoh ID of the corresponding Hardware

uint8 ControllerId ControllerId provided by CanIf clearly

Handle including its corresponding CAN Controller and therefore CanDrv as well

CAN\_T\_STOP CAN controller transition value to request state STOPPED. CAN\_T\_SLEEP CAN controller transition value to request state SLEEP. CAN\_T\_WAKEUP CAN controller transition value to request state STOPPED

hardware units with more than 255 HW objects use extended range.

64 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

⌋**(SRS\_BSW\_00358, SRS\_BSW\_00414)**

Symbolic names of the available configuration sets are provided by the configuration

<span id="page-63-5"></span>**[SWS\_Can\_00174]** ⌈If development error detection for the Can module is enabled: The function Can\_Init shall raise the error CAN\_E\_TRANSITION if the driver is not in

<span id="page-63-6"></span>**[SWS\_Can\_00408]** ⌈If development error detection for the Can module is enabled: The function Can\_Init shall raise the error CAN\_E\_TRANSITION if the CAN

**[SWS\_Can\_00175]** ⌈If development error detection for the Can module is enabled: The function Can\_Init shall raise the error CAN\_E\_PARAM\_POINTER if a NULL

description of the Can module. See chapter [10](#page-82-1) about configuration description.

<span id="page-63-3"></span><span id="page-63-0"></span>⌋(SRS\_BSW\_00331)

<span id="page-63-2"></span>**8.3.1.1 Can\_Init**

<span id="page-63-4"></span>**[SWS\_Can\_00223]** ⌈

*Service name:* Can\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

state CAN\_UNINIT.⌋()

controllers are not in state UNINIT.⌋()

pointer was given as config parameter.⌋()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void Can\_Init(

)

None

*Description:* This function initializes the module.

**8.3 Function definitions**

<span id="page-63-1"></span>This is a list of functions provided for upper layer modules.

**8.3.1 Services affecting the complete hardware unit**

const Can\_ConfigType\* Config

*Parameters (in):* Config Pointer to driver configuration.

65 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

reasons. In the next major release this API will be deleted.

baudrate Baudrate Baudrate to check in kbps

controller *Description:* This service shall check, if a certain CAN controller supports a requested baudrate

Controller CAN Controller to check for the support of a certain

Std\_ReturnType E\_OK: Baudrate supported by the CAN Controller

Please note that this API is deprecated and is kept only for backward compatibility

E\_NOT\_OK: Baudrate not supported / invalid CAN

<span id="page-64-0"></span>**8.3.1.2 Can\_GetVersionInfo**

*Service name:* Can\_GetVersionInfo

)

None

the parameter versionInfo is a null pointer.⌋()

*Syntax:* Std\_ReturnType Can\_CheckBaudrate( uint8 Controller, const uint16 Baudrate

<span id="page-64-1"></span>**8.3.1.3 Can\_CheckBaudrate**

*Service name:* Can\_CheckBaudrate

)

None

**[SWS\_Can\_00454]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void Can\_GetVersionInfo(

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Can\_00177]** ⌈If development error detection for the Can module is enabled: The function Can\_GetVersionInfo shall raise the error CAN\_E\_PARAM\_POINTER if

*Description:* This function returns the version information of this module.

**[SWS\_Can\_00224]** ⌈

*Service ID[hex]:* 0x07

*Return value:* None

*Parameters (inout):*

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

66 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Parameters (in):* Controller CAN Controller, whose baudrate shall be changed Baudrate Requested baudrate in kbps

**[SWS\_Can\_00455]** ⌈The service Can\_CheckBaudrate(Controller, Baudrate)

**[SWS\_Can\_00456]** ⌈If the CAN Driver module was not initialized before calling Can\_CheckBaudrate(Controller, Baudrate) and if development error detection is enabled (i.e. CAN\_DEV\_ERROR\_DETECT equals ON), then the Can shall report development error code CAN\_E\_UNINIT to the Det\_ReportError service of the DET

**[SWS\_Can\_00457]** ⌈If parameter Controller of Can\_CheckBaudrate(Controller, Baudrate)has an invalid value and if development error detection is enabled (i.e. CAN\_DEV\_ERROR\_DETECT equals ON), then the Can shall report development error code CAN\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET module.⌋()

**[SWS\_Can\_00458]** ⌈If parameter Baudrate of Can\_CheckBaudrate(Controller, Baudrate)has an invalid value and if development error detection is enabled (i.e. CAN\_DEV\_ERROR\_DETECT equals ON), then the Can shall report development error

code CAN\_E\_PARAM\_BAUDRATE to the Det\_ReportError service of the DET module.⌋()

**[SWS\_Can\_00459]** ⌈Caveats of Can\_CheckBaudrate(Controller, Baudrate):

**[SWS\_Can\_00460]** ⌈Configuration of Can\_CheckBaudrate(Controller, Baudrate): If Can supports changing of the baudrate and thus this service, shall be configurable

 The call context is on task level (polling mode). The Can must be initialized after Power ON.⌋()

**8.3.2 Services affecting one single CAN Controller**

*Syntax:* Std\_ReturnType Can\_ChangeBaudrate( uint8 Controller, const uint16 Baudrate

<span id="page-65-0"></span>via CAN\_CHANGE\_BAUDRATE\_API⌋()

<span id="page-65-1"></span>**8.3.2.1 Can\_ChangeBaudrate**

*Service name:* Can\_ChangeBaudrate

)

**[SWS\_Can\_00449]** ⌈

*Service ID[hex]:* 0x0d

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

shall be called by CanIf\_CheckBaudrate() for the requested CAN controller. ⌋()

⌋()

module.⌋()

Std\_ReturnType E\_OK: Service request accepted, baudrate change

Please note that this API is deprecated and is kept only for backward compatibility reasons. Can\_SetBaudrate API shall be used instead to change the baud rate

E\_NOT\_OK: Service request not accepted

started

configuration. In the next major release this API will be deleted.

The function Can\_ChangeBaudrate re-initializes the CAN controller and the controller

Different sets of static configuration may have been configured. The parameter \*Config points to the hardware specific structure that describes the configuration (see

Global CAN Hardware Unit settings must not be changed. Only a subset of parameters may be changed during runtime (see chapter [10\)](#page-82-1). For further

The CAN controller must be in state STOPPED when this function is called (see

The CAN controller is in state STOPPED after (re-)initialization (see

**[SWS\_Can\_00450]** ⌈If development error detection for the Can module is enabled: The function Can\_ChangeBaudrate shall raise the error CAN\_E\_UNINIT if the

**[SWS\_Can\_00451]** ⌈If development error detection for the Can module is enabled: The function Can\_ChangeBaudrate shall raise the error

**[SWS\_Can\_00452]** ⌈If development error detection for the Can module is enabled: The function Can\_ChangeBaudrate shall raise the error

**[SWS\_Can\_00453]** ⌈If development error detection for the Can module is enabled: if the controller is not in state STOPPED, the function Can\_ChangeBaudrate shall raise

**[SWS\_Can\_00461]** ⌈If hardware supports wake-up (i.e. CanWakeupSupport == true), it shall be checked during controller initialization if there was a wake-up event on the specific CAN controller. If a wake-up event has been detected, the wake-up shall directly be reported to the EcuM via EcuM\_SetWakeupEvent call-back

CAN\_E\_PARAM\_BAUDRATE if the parameter Baudrate has an invalid value.⌋()

CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋()

*Description:* This service shall change the baudrate of the CAN controller.

67 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Parameters (inout):*

*Return value:*

⌋()

*Parameters (out):* None

[SWS\\_Can\\_00291\)](#page-47-1).

[SWS\\_Can\\_00259\)](#page-42-3).

None

specific settings (see [SWS\\_Can\\_00062\)](#page-47-4).

[SWS\\_Can\\_00256](#page-43-3) and [SWS\\_Can\\_00260\)](#page-43-4).

explanation, see also chapter [7.4](#page-46-0)

driver is not yet initialized.⌋()

the error CAN\_E\_TRANSITION.⌋()

function.⌋()

68 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-67-0"></span>**8.3.2.2 Can\_SetBaudrate**

*Service name:* Can\_SetBaudrate

)

None

*Syntax:* Std\_ReturnType Can\_SetBaudrate( uint8 Controller,

uint16 BaudRateConfigID

*Reentrancy:* Reentrant for different Controllers. Non reentrant for the same Controller.

started

There might be several baud rate configurations available. The function Can\_SetBaudrate can be used to switch between different configurations. Depending on the old and new baud rate configuration only a subset of

If the call of Can\_SetBaudrate will cause a re-initialization of the CAN

The CAN controller is in state STOPPED after (re-)initialization (see

called (see SWS\_Can\_00256 and SWS\_Can\_00260).

E\_NOT\_OK if the driver is not yet initialized.⌋()

parameters may be changed during runtime and a re-initialization of the CAN

Controller the CAN controller must be in state STOPPED when this function is

**[SWS\_CAN\_00492]**⌈ If development error detection for the Can module is enabled:

**[SWS\_CAN\_00493]**⌈ If development error detection for the Can module is enabled: The function Can\_SetBaudrate shall raise the error CAN\_E\_PARAM\_BAUDRATE and return E\_NOT\_OK if the parameter BaudRateConfigID has an invalid value.⌋()

**[SWS\_CAN\_00494]**⌈ If development error detection for the Can module is enabled the function Can\_SetBaudrate shall raise the error CAN\_E\_PARAM\_CONTROLLER

and return E\_NOT\_OK if the parameter Controller is out of range.⌋()

The function Can\_SetBaudrate shall raise the error CAN\_E\_UNINIT and return

*Description:* This service shall set the baud rate configuration of the CAN controller. Depending

on necessary baud rate modifications the controller might have to reset.

Controller CAN controller, whose baud rate shall be set BaudRateConfigID references a baud rate configuration by ID (see

CanControllerBaudRateConfigID)

Std\_ReturnType E\_OK: Service request accepted, setting of (new) baud rate

E\_NOT\_OK: Service request not accepted

[SWS\_CAN\_00491]⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

Controller might be avoidable.

SWS\_Can\_00259).

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋()

*Sync/Async:* Synchronous

69 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-68-0"></span>**8.3.2.3 Can\_SetControllerMode**

*Service name:* Can\_SetControllerMode

)

None

State machine.

used by functions Can\_SetBaudrate or Can\_Init.⌋()

interrupt, while checking the wake-up status. ⌋()

that are needed in the new state. ⌋()

that are not allowed in the new state. ⌋()

[SRS\_SPAL\_12169]⌋(SRS\_SPAL\_12169, SRS\_Can\_01053)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* Can\_ReturnType Can\_SetControllerMode( uint8 Controller,

Can\_StateTransitionType Transition

*Parameters (in):* Controller CAN controller for which the status shall be changed

Can\_ReturnType CAN\_OK: request accepted

occurred

*Description:* This function performs software triggered state transitions of the CAN controller

<span id="page-68-1"></span>**[SWS\_Can\_00017]** ⌈The function Can\_SetControllerMode shall perform software triggered state transitions of the CAN controller State machine. See also

**[SWS\_Can\_00384]** ⌈Each time the CAN controller state machine is triggered with the state transition value CAN\_T\_START, the function Can\_SetControllerMode shall re-initialize the CAN controller with the same controller configuration set previously

Refer to [SWS\\_Can\\_00048](#page-46-7) for the case of a wakeup event from CAN bus occurred

**[SWS\_Can\_00294]** ⌈The function Can\_SetControllerMode shall disable the wake-up

**[SWS\_Can\_00196]** ⌈The function Can\_SetControllerMode shall enable interrupts

**[SWS\_Can\_00425]** ⌈Enabling of CAN interrupts shall not be executed, when CAN

**[SWS\_Can\_00197]** ⌈The function Can\_SetControllerMode shall disable interrupts

**[SWS\_Can\_00426]** ⌈Disabling of CAN interrupts shall not be executed, when CAN

interrupts have been disabled by function Can\_DisableControllerInterrupts.⌋()

interrupts have been disabled by function Can\_DisableControllerInterrupts.⌋()

Transition Transition value to request new CAN controller state

CAN\_NOT\_OK: request not accepted, a development error

**[SWS\_Can\_00230]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

during sleep transition.

Caveat:

*Parameters (inout):*

*Return value:*

⌋()

70 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

⌋**(SRS\_BSW\_00312)**

<span id="page-69-2"></span>**[SWS\_Can\_00049]** ⌈ The function Can\_DisableControllerInterrupts shall access the CAN controller registers to disable all interrupts for that CAN controller only, if

The behavior of the transmit operation is undefined when the 'software' state in the CanIf module is already CANIF\_CS\_STARTED, but the CAN controller is not yet in

The CanIf module must ensure that the function is not called before the previous call

**[SWS\_Can\_00198]** ⌈If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_SetControllerMode shall raise

**[SWS\_Can\_00199]** ⌈If development error detection for the Can module is enabled: if the parameter Controller is out of range, the function Can\_SetControllerMode shall raise development error CAN\_E\_PARAM\_CONTROLLER and return

<span id="page-69-3"></span>**[SWS\_Can\_00200]** ⌈If development error detection for the Can module is enabled: if an invalid transition has been requested, the function Can\_SetControllerMode shall

The CanIf module is responsible not to initiate invalid transitions.

development error CAN\_E\_UNINIT and return CAN\_NOT\_OK.⌋()

raise the error CAN\_E\_TRANSITION and return CAN\_NOT\_OK.⌋()

operational mode.

CAN\_NOT\_OK.⌋()

<span id="page-69-1"></span>**[SWS\_Can\_00231]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

of Can\_SetControllerMode returned.

<span id="page-69-0"></span>**8.3.2.4 Can\_DisableControllerInterrupts**

*Service name:* Can\_DisableControllerInterrupts

)

None

*Syntax:* void Can\_DisableControllerInterrupts( uint8 Controller

*Parameters (in):* Controller CAN controller for which interrupts shall be disabled.

*Description:* This function disables all interrupts for this CAN controller.

interrupts for that CAN Controller are enabled.⌋ (SRS\_Can\_01043)

71 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Parameters (in):* Controller CAN controller for which interrupts shall be re-enabled

<span id="page-70-2"></span>**[SWS\_Can\_00202]** ⌈When Can\_DisableControllerInterrupts has been called several times, Can\_EnableControllerInterrupts must be called as many times before the

The function Can\_DisableControllerInterrupts can increase a counter on every execution that indicates how many Can\_EnableControllerInterrupts need to be called

**[SWS\_Can\_00204]** ⌈The Can module shall track all individual enabling and disabling of interrupts in other functions (i.e. Can\_SetControllerMode) , so that the correct

• in 'interrupts enabled mode': For each interrupt state change does not only

• Can\_DisableControllerInterrupts and Can\_EnableControllerInterrupts do not

• Can\_EnableControllerInterrupts reads the software flags to re-enable the

**[SWS\_Can\_00205]** ⌈If development error detection for the Can module is enabled: The function Can\_DisableControllerInterrupts shall raise the error CAN\_E\_UNINIT if

**[SWS\_Can\_00206]** ⌈If development error detection for the Can module is enabled: The function Can\_DisableControllerInterrupts shall raise the error

<span id="page-70-0"></span>CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋()

before the interrupts will be enabled (incremental disable).

modify the interrupt enable bit, but also a software flag.

• in 'interrupts disabled mode': only the software flag is modified.

interrupts are re-enabled.⌋()

Implementation example:

modify the software flags.

the driver not yet initialized.⌋()

<span id="page-70-1"></span>**[SWS\_Can\_00232]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.2.5 Can\_EnableControllerInterrupts**

*Service name:* Can\_EnableControllerInterrupts

)

None

*Syntax:* void Can\_EnableControllerInterrupts( uint8 Controller

*Description:* This function enables all allowed interrupts.

correct interrupts.

interrupt enable state can be restored.⌋()

Implementation note:

72 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00361]** ⌈The function Can\_CheckWakeup shall check if the requested CAN controller has detected a wakeup. If a wakeup event was successfully detected since the last go to SLEEP, the function shall return CAN\_OK, otherwise

Can\_ReturnType CAN\_OK: A wakeup was detected for the given controller.

CAN\_NOT\_OK: No wakeup was detected for the given

⌋**(SRS\_BSW\_00312)**

<span id="page-71-1"></span>**[SWS\_Can\_00050]** ⌈The function Can\_EnableControllerInterrupts shall enable all interrupts that must be enabled according the current software

**[SWS\_Can\_00208]** ⌈The function Can\_EnableControllerInterrupts shall perform no

**[SWS\_Can\_00209]** ⌈If development error detection for the Can module is enabled: The function Can\_EnableControllerInterrupts shall raise the error CAN\_E\_UNINIT if

**[SWS\_Can\_00210]** ⌈If development error detection for the Can module is enabled: The function Can\_EnableControllerInterrupts shall raise the error

CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋()

action when Can\_DisableControllerInterrupts has not been called before.⌋()

See also implementation example for Can\_DisableControllerInterrupts.

status.⌋(SRS\_Can\_01043)

the driver not yet initialized.⌋()

<span id="page-71-0"></span>**8.3.2.6 Can\_CheckWakeup**

*Service name:* Can\_CheckWakeup

)

None

*Syntax:* Can\_ReturnType Can\_CheckWakeup( uint8 Controller

*Parameters (in):* Controller Controller to be checked for a wakeup.

controller. *Description:* This function checks if a wakeup has occurred for the given controller.

**[SWS\_Can\_00360]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

CAN\_NOT\_OK.⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

[SWS\\_Can\\_00202](#page-70-2) applies to this function.

73 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description:* This function is called by CanIf to pass a CAN message to CanDrv for

Hth information which HW-transmit handle shall be used for transmit.

CAN\_NOT\_OK: development error occurred

of Can\_Write that can't be implemented re-entrant

PduInfo Pointer to SDU user memory, DLC and Identifier.

Can\_ReturnType CAN\_OK: Write command has been accepted

Implicitly this is also the information about the controller to use because the Hth numbers are unique inside one hardware unit.

CAN\_BUSY: No TX hardware buffer available or pre-emptive call

[SWS\_CAN\_00484] ⌈The function Can\_CheckWakeup shall check if a wakeup capable CAN controller is the source for a wakeup event and call

[SWS\_CAN\_00485]⌈ The function Can\_CheckWakeup shall be pre compile time

configurable On/Off by the configuration parameter: CanWakeupFunctionalityAPI ⌋()

**[SWS\_Can\_00362]** ⌈If development error detection for the Can module is enabled: The function Can\_CheckWakeup shall raise the error CAN\_E\_UNINIT if the driver is

**[SWS\_Can\_00363]** ⌈If development error detection for the Can module is enabled: The function Can\_CheckWakeup shall raise the error

<span id="page-72-0"></span>CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋()

EcuM\_SetWakeupEvent to indicate the ECU State Manager. ⌋()

**8.3.3 Services affecting a Hardware Handle**

*Syntax:* Can\_ReturnType Can\_Write(

)

*Reentrancy:* Reentrant (thread-safe)

None

transmission.

 Can\_HwHandleType Hth, const Can\_PduType\* PduInfo

not yet initialized.⌋()

<span id="page-72-1"></span>**8.3.3.1 Can\_Write**

<span id="page-72-2"></span>[SWS\_Can\_00233] ⌈

*Service name:* Can\_Write

*Sync/Async:* Synchronous

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋**(SRS\_BSW\_00312)**

74 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The function Can\_Write first checks if the hardware transmit object that is identified

<span id="page-73-1"></span>**[SWS\_Can\_00212]** ⌈The function Can\_Write shall perform following actions if the

necessary) and copied in the appropriate hardware registers/buffers.

<span id="page-73-2"></span>**[SWS\_Can\_00213]** ⌈The function Can\_Write shall perform no actions if the hardware transmit object is busy with another transmit request for an L-PDU that has **higher**

1. The transmission of the L-PDU with higher priority shall not be cancelled and

**[SWS\_Can\_00215]** ⌈The function Can\_Write shall perform following actions if the hardware transmit object is busy with another transmit request for an L-PDU that has

3. The transmission of the L-PDU with lower priority shall be cancelled (asynchronously) in case transmit cancellation functionality is enabled. Compare

**[SWS\_Can\_00434]** ⌈The function Can\_Write shall perform following actions if the hardware transmit object is busy with another transmit request for an L-PDU that has

5. The transmission of the L-PDU with identical priority shall be cancelled (asynchronously) in case *CanIdenticalIdCancellation* is enabled. Compare to

6. The transmission of the L-PDU with identical priority shall not be cancelled in case *CanIdenticalIdCancellation* is disabled and the function Can\_Write is left

<span id="page-73-0"></span>**[SWS\_Can\_00214]** ⌈The function Can\_Write shall return CAN\_BUSY if a preemptive call of Can\_Write has been issued, that could not be handled reentrant (i.e. a call

the ID, DLC and SDU are put in a format appropriate for the hardware (if

by the HTH is free and if another Can\_Write is ongoing for the same HTH.

All necessary control operations to initiate the transmit are done

2. The function Can\_Write shall return CAN\_BUSY⌋(SRS\_Can\_01049)

The function returns with CAN\_OK⌋(SRS\_Can\_01049)

the function Can\_Write is left without any actions.

4. The function Can\_Write shall return CAN\_BUSY⌋()

7. The function Can\_Write shall return CAN\_BUSY⌋()

with the same HTH).⌋(SRS\_BSW\_00312, SRS\_Can\_01049)

**[SWS\_Can\_00275]** ⌈The function Can\_Write shall be non-blocking.⌋()

hardware transmit object is free:

The mutex for that HTH is set to 'signaled'

The mutex for that HTH is released

priority than that for the current request:

**lower** priority than that for the current request:

**identical** priority than that for the current request:

to chapter [7.5.1.2.](#page-50-0)

chapter [7.5.1.2.](#page-50-0)

without any actions.

75 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

where <LPDU\_CalloutName> has to be substituted with the concrete L-PDU callout

**[SWS\_Can\_00216]** ⌈If development error detection for the Can module is enabled: The function Can\_Write shall raise the error CAN\_E\_UNINIT and shall return

**[SWS\_Can\_00217]** ⌈If development error detection for the Can module is enabled: The function Can\_Write shall raise the error CAN\_E\_PARAM\_HANDLE and shall return CAN\_NOT\_OK if the parameter Hth is not a configured Hardware Transmit

**[SWS\_Can\_00218]** ⌈If development error detection for the Can module is enabled: The function Can\_Write shall raise the error CAN\_E\_PARAM\_DLC and shall return

**[SWS\_Can\_00219]** ⌈If development error detection for the Can module is enabled: The function Can\_Write shall raise the error CAN\_E\_PARAM\_POINTER and shall return CAN\_NOT\_OK if the parameter PduInfo or the SDU pointer inside PduInfo is

This chapter lists all functions provided by the Can module to lower layer modules. The lower layer module of Can module is the SPI module. The SPI module, which is part of the MCAL, may used to exchange data between the microcontroller and an

The Can module does not provide callback functions. Only synchronous MCAL API

The AUTOSAR CAN module supports optional L-PDU callouts on every reception of a

**[SWS\_Can\_00443]** ⌈The L-PDU-Callout API shall be defined as: FUNC(boolean, COM\_APPL\_CODE) <LPDU\_CalloutName>

name which is configurable, see SWS\_Can\_00434\_Conf.

**[SWS\_CAN\_00486]**⌈ The CAN Frame has to be sent according to the two most significant bits of Can\_PduType->id. The CAN FD frame bit is only evaluated if

CAN\_NOT\_OK if the driver is not yet initialized.⌋()

CAN\_NOT\_OK if the length is more than 8 byte.⌋()

Handle.⌋()

a null-pointer.⌋()

<span id="page-74-0"></span>FD baud rate is active.⌋()

external CAN controller.

L-PDU.

uint8 Hrh, Can\_IdType CanId, uint8 CanDlc, const uint8 \*CanSduPtr

(

) ⌋()

**8.4.1 Call-out function**

**8.4 Call-back notifications**

<span id="page-74-1"></span>may used to access external CAN controllers.

76 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description:* This function performs the polling of TX confirmation and TX cancellation

confirmation when CAN\_TX\_PROCESSING is set to POLLING.

<span id="page-75-4"></span>**[SWS\_Can\_00031]** ⌈The function Can\_MainFunction\_Write shall perform the polling of TX confirmation and TX cancellation confirmation when CanTxProcessing is set to POLLING.⌋(SRS\_BSW\_00432, SRS\_BSW\_00373, SRS\_BSW\_00376,

**[SWS\_Can\_00444]** ⌈If the L-PDU callout returns false, the L-PDU shall not be

**[SWS\_Can\_00445]** ⌈Can driver shall use the following APIs provided by Icu driver, to

**[SWS\_Can\_00446]** ⌈Icu\_EnableNotification shall be called when "external" Can

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

<span id="page-75-3"></span>**[SWS\_Can\_00110]** ⌈There is no requirement regarding the execution order of the

**[SWS\_Can\_00447]** ⌈Icu\_DisableNotification "external" Can controllers have been

controllers have been transitioned to SLEEP state (CANIF\_CS\_SLEEP).⌋()

<span id="page-75-1"></span>transitioned to STOPPED state (CANIF\_CS\_STOPPED).⌋()

<span id="page-75-2"></span>CAN main processing functions.⌋(SRS\_BSW\_00428)

**8.4.2 Enabling/Disabling wakeup notification**

enable and disable the wakeup event notification:

Icu\_DisableNotification⌋()

<span id="page-75-0"></span>processed any further. ⌋()

Icu\_EnableNotification

**8.5 Scheduled functions**

**8.5.1.1 Can\_MainFunction\_Write**

*Service name:* Can\_MainFunction\_Write

)

*Syntax:* void Can\_MainFunction\_Write( void

**[SWS\_Can\_00225]** ⌈

*Service ID[hex]:* 0x01

SRS\_SPAL\_00157)

⌋()

reentrant.

77 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00178]** ⌈The Can module may implement the function

**[SWS\_Can\_00179]** ⌈If development error detection for the module Can is enabled: The function Can\_MainFunction\_Write shall raise the error CAN\_E\_UNINIT if the

**[SWS\_Can\_00441]** ⌈The API name of Can\_MainFunction\_Write() shall obey the

... and so on, if more than one period (see ECUC\_Can\_00356) is supported.⌋()

Can\_MainFunction\_Write as empty define in case no polling at all is used.⌋()

driver is not yet initialized.⌋()

 Can\_MainFunction\_Wrtte\_0() Can\_MainFunction\_Write\_1() Can\_MainFunction\_Write\_2() Can\_MainFunction\_Write\_3()

<span id="page-76-0"></span>**8.5.1.2 Can\_MainFunction\_Read**

*Service name:* Can\_MainFunction\_Read

)

*Syntax:* void Can\_MainFunction\_Read( void

*Description:* This function performs the polling of RX indications when

CAN\_RX\_PROCESSING is set to POLLING.

<span id="page-76-1"></span>**[SWS\_Can\_00108]** ⌈The function Can\_MainFunction\_Read shall perform the polling

of RX indications when CanRxProcessing is set to POLLING.⌋(SRS\_BSW\_00432,

**[SWS\_Can\_00180]** ⌈The Can module may implement the function

**[SWS\_Can\_00181]** ⌈If development error detection for the Can module is enabled: The function Can\_MainFunction\_Read shall raise the error CAN\_E\_UNINIT if the

**[SWS\_Can\_00442]** ⌈The API name of Can\_MainFunction\_Read() shall obey the

Can\_MainFunction\_Read as empty define in case no polling at all is used.⌋()

**[SWS\_Can\_00226]** ⌈

*Service ID[hex]:* 0x08

SRS\_SPAL\_00157)

following pattern:

driver is not yet initialized.⌋()

• Can\_MainFunction\_Read\_0() • Can\_MainFunction\_Read\_1() • Can\_MainFunction\_Read\_2() • Can\_MainFunction\_Read\_3()

⌋()

following pattern:

78 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description:* This function performs the polling of wake-up events that are configured statically

<span id="page-77-3"></span>**[SWS\_Can\_00112]** ⌈The function Can\_MainFunction\_Wakeup shall perform the polling of wake-up events that are configured statically as 'to be

• ... and so on, if more than one period (see ECUC\_Can\_00358) is

*Description:* This function performs the polling of bus-off events that are configured statically as

<span id="page-77-2"></span>**[SWS\_Can\_00109]** ⌈The function Can\_MainFunction\_BusOff shall perform the

polling of bus-off events that are configured statically as 'to be polled'.⌋()

**[SWS\_Can\_00183]** ⌈The Can module may implement the function

**[SWS\_Can\_00184]** ⌈If development error detection for the Can module is enabled: The function Can\_MainFunction\_BusOff shall raise the error CAN\_E\_UNINIT if the

Can\_MainFunction\_BusOff as empty define in case no polling at all is used.⌋()

<span id="page-77-0"></span>supported.⌋()

**[SWS\_Can\_00227]** ⌈

*Service ID[hex]:* 0x09

⌋()

**8.5.1.3 Can\_MainFunction\_BusOff**

*Service name:* Can\_MainFunction\_BusOff

(SRS\_BSW\_00432, SRS\_SPAL\_00157)

<span id="page-77-1"></span>driver is not yet initialized.⌋()

**[SWS\_Can\_00228]** ⌈

*Service ID[hex]:* 0x0a

⌋()

**8.5.1.4 Can\_MainFunction\_Wakeup**

*Service name:* Can\_MainFunction\_Wakeup

)

void

*Syntax:* void Can\_MainFunction\_Wakeup(

as 'to be polled'.

polled'.⌋(SRS\_BSW\_00432, SRS\_SPAL\_00157)

)

void

'to be polled'.

*Syntax:* void Can\_MainFunction\_BusOff(

79 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanIf\_RxIndication This service indicates a successful reception of a received CAN Rx L-

CanIf\_ControllerBusOff This service indicates a Controller BusOff event referring to the corresponding CAN Controller. CanIf\_ControllerModeIndication This service indicates a controller state transition referring to the corresponding CAN controller.

**[SWS\_Can\_00185]** ⌈The Can module may implement the function

**[SWS\_Can\_00186]** ⌈If development error detection for the Can module is enabled: The function Can\_MainFunction\_Wakeup shall raise the error CAN\_E\_UNINIT if the

Can\_MainFunction\_Wakeup as empty define in case no polling at all is used.⌋()

*Description:* This function performs the polling of CAN controller mode transitions.

<span id="page-78-2"></span>In this chapter all interfaces required from other modules are listed.

in the CanIf module. These callback functions are not configurable.

**[SWS\_Can\_00369]** ⌈The function Can\_MainFunction\_Mode shall implement the polling of CAN status register flags to detect transition of CAN Controller state.

**[SWS\_Can\_00379]** ⌈If development error detection for the Can module is enabled: The function Can\_MainFunction\_Mode shall raise the error CAN\_E\_UNINIT if the

This chapter defines all interfaces which are required to fulfill the core functionality of the module. All callback functions that are called by the Can module are implemented

<span id="page-78-0"></span>driver is not yet initialized.⌋()

**[SWS\_Can\_00368]** ⌈

*Service ID[hex]:* 0x0c

Compare to chapter [7.3.2.](#page-41-0)⌋()

<span id="page-78-1"></span>driver is not yet initialized.⌋()

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API function Description*

<span id="page-78-3"></span>**[SWS\_Can\_00234]** ⌈

⌋()

**8.5.1.5 Can\_MainFunction\_Mode**

*Service name:* Can\_MainFunction\_Mode

)

*Syntax:* void Can\_MainFunction\_Mode( void

PDU to the CanIf after passing all filters and validation checks.

the hardware timer ticks if counter is driven by hardware or the

TxBuffer from CAN hardware object to avoid priority inversion.

by BSW modules). The interface has an asynchronous behavior, because the processing of the event is done within the Dem main

OBD Events Suppression shall be ignored for this computation.

be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same interrupt.

CanIf\_TxConfirmation This service confirms a previously successfully processed transmission

GetCounterValue This service reads the current count value of a counter (returning either

software ticks when user drives counter).

⌋**(SRS\_BSW\_00387, SRS\_Can\_01055)**

This chapter defines all interfaces that are required to fulfill an optional functionality of

CanIf\_CancelTxConfirmation This service informs CanIf that a L-PDU shall be buffered in CanIf

of a CAN controller.

Icu\_DisableNotification This function disables the notification of a channel.

Icu\_EnableNotification This function enables the notification on the given channel.

function.

Det\_ReportError Service to report development errors.

EcuM\_SetWakeupEvent Sets the wakeup event.

**8.7 API supporting Pretended Networking**

*Syntax:* Std\_ReturnType Can\_SetIcomConfiguration(

<span id="page-79-1"></span>**8.6.3 Configurable interfaces**

<span id="page-79-3"></span>**8.7.1.1 Can\_SetIcomConfiguration**

*Service name:* Can\_SetIcomConfiguration

<span id="page-79-2"></span>to CanIf module.

CanIf\_CurrentIcomConfiguration This service shall inform about the change of the Icom Configuration

Dem\_ReportErrorStatus Queues the reported events from the BSW modules (API is only used

EcuM\_CheckWakeup This callout is called by the EcuM to poll a wakeup source. It shall also

⌋**(SRS\_SPAL\_12056, SRS\_Can\_01054)**

There is no configurable target for the Can module. The Can module always reports

of a CAN TxPDU.

<span id="page-79-0"></span>**8.6.2 Optional Interfaces**

*API function Description*

the module.

<span id="page-79-4"></span>**[SWS\_Can\_00235]** ⌈

80 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

81 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

uint8 Controller,

*Reentrancy:* Reentrant only for different controller Ids

requested one.

or disabled, if this is supported by the controller.⌋()

must be activated or deactivated.⌋**()**

CAN\_PUBLIC\_ICOM\_SUPPORT.⌋()

)

None

*Sync/Async:* Asynchronous

*Service ID[hex]:* 0xf

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

controller.⌋()

IcomConfigIdType ConfigurationId

*Parameters (in):* Controller CAN controller for which the status shall be changed. ConfigurationId Requested Configuration

valid Configuration id.

**[SWS\_CAN\_00480]**⌈ The interface Can\_SetIcomConfiguration shall activate Pretended Networking and load the requested ICOM configuration for a given

**[SWS\_CAN\_00481]**⌈ The function Can\_SetIcomConfiguration shall reconfigure the

controller with the ICOM configuration parameters specified by the ConfigurationId.⌋()

**[SWS\_CAN\_00482]**⌈ The rx and tx interrupts for message objects must be enabled

**[SWS\_CAN\_00483]**⌈ If the ICOM is implemented in hardware, the ICOM hardware

**[SWS\_CAN\_00495]**⌈Can\_SetIcomConfiguration() shall be pre compile time configurable ON/OFF by the configuration parameter

Configuration id. *Description:* This service shall change the Icom Configuration of a CAN controller to the

Std\_ReturnType E\_OK: CAN driver succeeded in setting a configuration with a

E\_NOT\_OK: CAN driver failed to set a configuration with a valid

82 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-81-0"></span>**9 Sequence diagrams**

**9.2 Wakeup sequence**

<span id="page-81-1"></span>**9.1 Interaction between Can and CanIf module**

For sequence diagrams see the CanIf module Specification [\[5\].](#page-13-2)

<span id="page-81-2"></span>There are described the sequences for Transmission, Reception and Error Handling.

For Wakeup sequence diagrams refer to Specification of ECU State Manager [\[7\].](#page-13-4)

83 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00220]** ⌈VARIANT-PRE-COMPILE: Only pre-compile configuration

**[SWS\_Can\_00221]** ⌈VARIANT-POST-BUILD: Mix of pre compile- and post build

<span id="page-82-1"></span>**10 Configuration specification**

**10.1How to read this chapter**

module.

*SWS\_BSWGeneral*

**10.2.1 Variants**

time configuration parameters.⌋()

parameters.⌋()

This chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee comprehension.

Chapter 10.2 specifies the structure (containers) and the parameters of the Can

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

<span id="page-82-4"></span>**[SWS\_Can\_00022]** ⌈The code configuration of the Can module is CAN controller specific. If the CAN controller is sited on-chip, the code generation tool for the Can module is µController specific. If the CAN controller is an external device, the

<span id="page-82-5"></span>**[SWS\_Can\_00024]** ⌈The valid values that can be configured are hardware dependent. Therefore the rules and constraints can't be given in the standard. The configuration tool is responsible to do a static configuration checking, also regarding dependencies between modules (i.e. Port driver, MCU driver

<span id="page-82-2"></span>Chapter 10.3 specifies published information of the Can module.

<span id="page-82-0"></span>**10.2Containers and configuration parameters**

<span id="page-82-3"></span>etc.)⌋(SRS\_BSW\_00167, SRS\_SPAL\_12463)

The Can module provides two variants of configuration sets:

meanings of the parameters describe Chapters [7](#page-38-0) and Chapter [8.](#page-60-0) The described parameters are input for the Can module configurator.

generation tool must not be µController specific.⌋(SRS\_BSW\_00159)

CanHardwareObject : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanIcom : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > INTERRUPT : EcucEnumerationLiteralDef

> > > +literal

+literal

+literal +literal

+literal

+literal

+literal

+literal

McuClockReferencePoint : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from MCU)*

EcuMWakeupSource : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from EcuM)*

> POLLING : EcucEnumerationLiteralDef

CanFilterMaskRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+subContainer +subContainer

CanControllerRef : EcucReferenceDef

+destination +reference

+destination

CanFilterMask : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CanControllerDefaultBaudrate : EcucReferenceDef

+destination

CanCpuClockRef : EcucReferenceDef

+reference +destination

CanControllerBaudrateConfig : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanWakeupSourceRef : EcucSymbolicNameReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+reference +destination

CanRxProcessing : EcucEnumerationParamDef

CanWakeupProcessing : EcucEnumerationParamDef

CanBusoffProcessing : EcucEnumerationParamDef

CanTxProcessing : EcucEnumerationParamDef

CanConfigSet :EcucParamConfContainerDef

84 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

+parameter

+parameter

+parameter

+subContainer

+reference

+parameter

Can :EcucModuleDef

+container

CanFilterMask : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

Figure 10-1: Can Module Configuration Layout

+subContainer +container

CanController : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanController : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+parameter +subContainer

CanConfigSet :EcucParamConfContainerDef multipleConfigurationContainer = true

multipleConfigurationContainer = true

+subContainer

CanControllerBaudrateConfig : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+container

+parameter

+parameter

upperMultiplicity = \* lowerMultiplicity = 0

CanGeneral : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanControllerActivation : EcucBooleanParamDef

CanControllerBaseAddress : EcucIntegerParamDef

CanWakeupSupport : EcucBooleanParamDef

CanWakeupFunctionalityAPI : EcucBooleanParamDef defaultValue = false

+parameter

+parameter

min = 0 max = 4294967295

CanControllerId : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true min = 0 max = 255

Can :EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

CanControllerSeg2 : EcucIntegerParamDef

CanControllerSyncJumpWidth : EcucIntegerParamDef

CanControllerBaudRateConfigID : EcucIntegerParamDef

CanControllerFdBaudrateConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CanControllerSeg1 : EcucIntegerParamDef

CanControllerPropSeg : EcucIntegerParamDef

CanControllerBaudRate : EcucIntegerParamDef

min = 0 max = 255

min = 0 max = 255

min = 0 max = 65535 defaultValue = 0

+subContainer

Figure 10-3: Can Controller Baud Rate Configuration Layout

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255

min = 0 max = 255

min = 0 max = 2000

85 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Figure 10-2: Can Controller Configuration Layout

CanControllerBaudrateConfig : EcucParamConfContainerDef

> upperMultiplicity = \* lowerMultiplicity = 1

86 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanGeneral : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

CanTimeoutDuration : EcucFloatParamDef

CanMainFunctionWakeupPeriod : EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0.001 max = 65.535 CanMainFunctionModePeriod : EcucFloatParamDef min = 0.001 max = 65.535

CanMainFunctionBusoffPeriod : EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0.001 max = 65.535

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanChangeBaudrateApi : EcucBooleanParamDef defaultValue = False lowerMultiplicity = 0 upperMultiplicity = 1

CanSetBaudrateApi : EcucBooleanParamDef defaultValue = False lowerMultiplicity = 0 upperMultiplicity = 1

CanIdenticalIdCancellation : EcucBooleanParamDef

CanMultiplexedTransmission : EcucBooleanParamDef

CanDevErrorDetection : EcucBooleanParamDef

+parameter

+parameter

+parameter

min = 0.001 max = 65.535 CanHardwareCancellation : EcucBooleanParamDef

CanIndex :EcucIntegerParamDef

min = 0 max = 255

+parameter

+parameter

+subContainer

+parameter

+parameter

+subContainer

Figure 10-4: Can General Configuration Layout

CanVersionInfoApi : EcucBooleanParamDef

CanMainFunctionRWPeriods : EcucParamConfContainerDef

CanCounterRef :

+reference +destination

CanLPduReceiveCalloutFunction : EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIcomGeneral : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucReferenceDef OsCounter :

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from OS)*

+parameter

+parameter

Can :EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

V4.3.0 R4.1 Rev 3

CanMainFunctionReadPeriod : EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = \* min = 0.001 max = 65.535 CanMainFunctionWritePeriod : EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = \* min = 0.001 max = 65.535

CanControllerTxBitRateSwitch : EcucBooleanParamDef

defaultValue = true

CanControllerSeg1 : EcucIntegerParamDef

CanControllerSyncJumpWidth : EcucIntegerParamDef

min = 0 max = 255

min = 0 max = 255

CanControllerFdBaudRate : EcucIntegerParamDef

CanControllerPropSeg : EcucIntegerParamDef

CanControllerSeg2 : EcucIntegerParamDef

CanControllerTrcvDelayCompensationOffset : EcucIntegerParamDef

+parameter

+parameter

+parameter

min = 0 max = 16000

min = 0 max = 255

min = 0 max = 255

min = 0 max = 400 lowerMultiplicity = 0 upperMultiplicity = 1

Figure 10-5: CanControllerFdBaudrateConfig

+parameter

+parameter

+parameter

+parameter

87 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanControllerFdBaudrateConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

88 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanFilterMask : EcucParamConfContainerDef

CanController : EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

CanFilterMaskValue : EcucIntegerParamDef

Figure 10-6: Can Filter Mask Configuration Layout

max = 4294967295

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+parameter

min = 0

CanObjectType : EcucEnumerationParamDef

RECEIVE : EcucEnumerationLiteralDef

+literal

TRANSMIT : EcucEnumerationLiteralDef

+literal

CanObjectId : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

min = 0 max = 65535

+parameter

CanControllerRef : EcucReferenceDef

CanController : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+subContainer +parameter

CanHwFilterMask : EcucIntegerParamDef min = 0 max = 4294967295

Figure 10-7: Can Hardware Object Configuration Layout

CanIcomConfig : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

CanHwObjectCount : EcucIntegerParamDef defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

CanIdType :EcucEnumerationParamDef

+parameter

+parameter

EXTENDED : EcucEnumerationLiteralDef

+literal

CanIcomConfigId : EcucIntegerParamDef

CanIcomWakeOnBusOff : EcucBooleanParamDef

defaultValue = true

CanIcomWakeupCauses : EcucParamConfContainerDef

min = 1 max = 255

MIXED : EcucEnumerationLiteralDef

+literal

STANDARD : EcucEnumerationLiteralDef

+literal

89 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Figure 10-8: CanICOM Layout

CanHardwareObject :EcucParamConfContainerDef

+reference

CanHwFilter : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

CanHwFilterCode : EcucIntegerParamDef min = 0 max = 4294967295

+parameter

+subContainer

CanConfigSet :EcucParamConfContainerDef multipleConfigurationContainer = true

+container

Can :EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 1

CanHandleType : EcucEnumerationParamDef

+literal

BASIC : EcucEnumerationLiteralDef

+literal

+parameter

CanFilterMaskRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+reference

FULL : EcucEnumerationLiteralDef

> CanFilterMask : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

CanIdValue : EcucIntegerParamDef min = 0 max = 4294967295

+parameter

CanMainFunctionRWPeriodRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

CanMainFunctionRWPeriods : EcucParamConfContainerDef

CanIcom : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+destination

CAN\_ICOM\_LEVEL\_ONE : EcucEnumerationLiteralDef

CAN\_ICOM\_LEVEL\_TWO : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

CanIcomSignalMaskIndex : EcucIntegerParamDef

CanIcomSignalMaskValue : EcucIntegerParamDef

+literal

+literal

+literal

min = 0 max = 7

min = 0 max = 255

AND : EcucEnumerationLiteralDef

XOR : EcucEnumerationLiteralDef

SMALLER : EcucEnumerationLiteralDef

ComSignal : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* postBuildChangeable = true *(from Com)*

> CanIcomSignalValueIndex : EcucIntegerParamDef

CanIcomSignalValueValue : EcucIntegerParamDef

min = 0 max = 7

min = 0 max = 255 CAN\_ICOM\_VARIANT\_NONE : EcucEnumerationLiteralDef

CAN\_ICOM\_VARIANT\_SW : EcucEnumerationLiteralDef

CAN\_ICOM\_VARIANT\_HW : EcucEnumerationLiteralDef

> OR : EcucEnumerationLiteralDef

> GREATER : EcucEnumerationLiteralDef

> EQUAL : EcucEnumerationLiteralDef

90 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

+destination

+literal

+parameter

+parameter

+literal

+literal

+parameter

+parameter

CanIcomLevel :EcucEnumerationParamDef defaultValue = CAN\_ICOM\_LEVEL\_ONE

CanIcomVariant :EcucEnumerationParamDef defaultValue = CAN\_ICOM\_VARIANT\_NONE

**Figure 10-**9**: CanICOM General Configuration Layout**

CanIcomSignalMask : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 8

CanIcomSignalOperation : EcucEnumerationParamDef

> CanIcomSignalRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+reference

+parameter

+subContainer

CanIcomSignalValue : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 8

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

CanIcomGeneral : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIcomRxMessageSignalConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIcomMessageId : EcucIntegerParamDef

CanIcomMessageIdMask : EcucIntegerParamDef

min = 0 max = 536870912 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 536870912 lowerMultiplicity = 0 upperMultiplicity = 1

CanIcomCounterValue : EcucIntegerParamDef

CanIcomMissingMessageTimerValue : EcucFloatParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

CanIcomPayloadLengthError : EcucBooleanParamDef defaultValue = false

CanIcomRxMessageSignalConfig : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 65536 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

91 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Figure 10-11: CanIcomWakeupCauses Configuration Layout

**Figure 10-**10**: CanIcomRxMessageSignal Configuration Layout**

CanIcomRxMessage : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanIcomWakeupCauses : EcucParamConfContainerDef

92 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Name* CanHardwareCancellation {CAN\_HW\_TRANSMIT\_CANCELLATION} *Description* Specifies if hardware cancellation shall be supported.ON or OFF

<span id="page-91-0"></span>**10.2.2 Can**

*Included Containers* 

<span id="page-91-1"></span>**10.2.3 CanGeneral**

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* false

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00328 :** 

*Module Name Can*

*Module Description* This container holds the configuration of a single CAN Driver.

CanConfigSet 1 This is the multiple configuration set container for CAN Driver CanGeneral 1 This container contains the parameters related each CAN Driver Unit.

*Description* This container contains the parameters related each CAN Driver Unit.

supported. Otherwise the API is not supported.

deprecated and will be removed in future.

*Description* Switches the Development Error Detection and Notification ON or OFF.

If this parameter is set to true the Can\_ChangeBaudrate API shall be

Please note that the Can\_ChangeBaudrate API and this parameter are

*Name* CanChangeBaudrateApi {CAN\_CHANGE\_BAUDRATE\_API} *Description* The support of the Can\_ChangeBaudrate API is optional.

atp.StatusRevisionBegin=4.1.1

<span id="page-91-2"></span>*Link time* -- *Post-build time* --

<span id="page-91-3"></span>*Link time* -- *Post-build time* --

*Name* CanDevErrorDetection {CAN\_DEV\_ERROR\_DETECT}

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CanGeneral{CanDriverGeneralConfiguration}

*SWS Item* **ECUC\_Can\_00436 : (Obsolete)** 

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00064 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00069 :** 

atp.Status=obsolete

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

93 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-92-0"></span>Can\_MainFunction\_Busoff. Unit is seconds.

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00378 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00320 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00434 :** 

*Type* EcucFunctionNameDef

*Name* CanLPduReceiveCalloutFunction

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

that is called after a successful

*Link time* -- *Post-build time* --

callout shall take place.

*ConfigurationClass Pre-compile time* X All Variants

*Description* This parameter describes the period for cyclic call to

*Name* CanIdenticalIdCancellation {CAN\_IDENTICAL\_ID\_CANCELLATION} *Description* Enables/disables cancellation of pending PDUs with identical ID.

*Description* Specifies the InstanceId of this module instance. If only one instance is

*Description* This parameter defines the existence and the name of a callout function

reception of a received CAN Rx L-PDU. If this parameter is omitted no

dependency: CanIf module is configured to support hardware cancellation

*Default value* --

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Name* CanIndex

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Can\_00355 :** 

*Type* EcucFloatParamDef *Range* 0.001 .. 65.535

*Name* CanMainFunctionBusoffPeriod

94 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Default value* --

*Multiplicity* 1

*Default value* --

*Multiplicity* 0..1

*Default value* --

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Default value* false

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*Scope / Dependency* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Can\_00376 :** 

*Type* EcucFloatParamDef *Range* 0.001 .. 65.535

*SWS Item* **ECUC\_Can\_00357 :** 

*Type* EcucFloatParamDef *Range* 0.001 .. 65.535

*SWS Item* **ECUC\_Can\_00095 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00483 :** 

*Type* EcucBooleanParamDef

*Name* CanMainFunctionWakeupPeriod

*Name* CanMainFunctionModePeriod

*Scope / Dependency* 

*ConfigurationClass Pre-compile time* X All Variants

*Description* This parameter describes the period for cyclic call to

*ConfigurationClass Pre-compile time* X All Variants

*Description* This parameter describes the period for cyclic call to

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-93-0"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CanPublicIcomSupport {CAN\_PUBLIC\_ICOM\_SUPPORT} *Description* Selects support of Pretended Network features in Can driver. True: Enabled False: Disabled

> *Link time* -- *Post-build time* --

*Name* CanMultiplexedTransmission {CAN\_MULTIPLEXED\_TRANSMISSION} *Description* Specifies if multiplexed transmission shall be supported.ON or OFF

dependency: CAN Hardware Unit supports multiplexed transmission

<span id="page-93-2"></span>Can\_MainFunction\_Mode. Unit is seconds.

<span id="page-93-1"></span>Can\_MainFunction\_Wakeup. Unit is seconds.

95 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The CanIfSupportTTCAN parameter defines whether TTCAN is supported.

*Description* The parameter refers to CanIfSupportTTCAN parameter in the CAN

Interface Module configuration.

*SWS Item* **ECUC\_Can\_00482 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00113 :** 

*Type* EcucFloatParamDef *Range* 1E-6 .. 65.535

*SWS Item* **ECUC\_Can\_00106 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00431 :**  *Name* CanCounterRef

*Type* Reference to [ OsCounter ]

*Multiplicity* 0..1

*Default value* false

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Multiplicity* 1

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00430 :**  *Name* CanSupportTTCANRef

*Type* Reference to [ CanIfPrivateCfg ]

*Name* CanSetBaudrateApi {CAN\_SET\_BAUDRATE\_API} *Description* The support of the Can\_SetBaudrate API is optional.

*ConfigurationClass Pre-compile time* X All Variants

*Name* CanTimeoutDuration {CAN\_TIMEOUT\_DURATION}

*ConfigurationClass Pre-compile time* X All Variants

*Name* CanVersionInfoApi {CAN\_VERSION\_INFO\_API} *Description* Switches the Can\_GetVersionInfo() API ON or OFF.

*ConfigurationClass Pre-compile time* X All Variants

CAN driver.

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

<span id="page-94-1"></span>detected. Unit is seconds.

*Link time* -- *Post-build time* --

*Description* Specifies the maximum time for blocking function until a timeout is

<span id="page-94-0"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter contains a reference to the counter, which is used by the

If this parameter is set to true the Can\_SetBaudrate API shall be

supported. Otherwise the API is not supported.

96 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

CanIcomGeneral 0..1 This container contains the general configuration parameters of the ICOM Configuration.

*Description* This container contains the configuration parameters of the CAN

*Range* INTERRUPT Interrupt Mode of operation.

*Link time* -- *Post-build time* --

*Name* CanControllerActivation {CAN\_CONTROLLER\_ACTIVATION}

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CanControllerBaseAddress {CAN\_CONTROLLER\_BASE\_ADDRESS}

*Description* Defines if a CAN controller is used in the configuration.

*ConfigurationClass Pre-compile time* X All Variants

*Description* Specifies the CAN controller base address.

*ConfigurationClass Pre-compile time* X All Variants

*Description* Enables / disables API Can\_MainFunction\_BusOff() for handling busoff events

POLLING Polling Mode of operation.

*Scope / Dependency* scope: ECU

<span id="page-95-0"></span>CanMainFunctionRWPeriods 1 --

*SWS Item* **ECUC\_Can\_00354 :** 

*SWS Item* **ECUC\_Can\_00314 :** 

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Can\_00315 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00382 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Container Name* CanController{CanController}

<span id="page-95-1"></span>in polling mode.

controller(s).

*Name* CanBusoffProcessing {CAN\_BUSOFF\_PROCESSING}

*ConfigurationClass Pre-compile time* X All Variants

**10.2.4 CanController**

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Default value* --

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Container Name Multiplicity Scope / Dependency* 

*Included Containers* 

97 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_Can\_00316 :** 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00319 :** 

*SWS Item* **ECUC\_Can\_00318 :** 

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Can\_00466 :** 

*Type* EcucBooleanParamDef

*Name* CanWakeupFunctionalityAPI

be used.

*ConfigurationClass Pre-compile time* X All Variants

<span id="page-96-2"></span>parameter.

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00317 :** 

*Type* EcucEnumerationParamDef

gaps.

*Name* CanControllerId {CAN\_DRIVER\_CONTROLLER\_ID}

*ConfigurationClass Pre-compile time* X All Variants

*Name* CanRxProcessing {CAN\_RX\_PROCESSING}

<span id="page-96-0"></span>events in polling mode.

*Name* CanTxProcessing {CAN\_TX\_PROCESSING}

*Description* This parameter provides the controller ID which is unique in a given CAN

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Enables / disables API Can\_MainFunction\_Read() for handling PDU reception

POLLING Polling Mode of operation.

POLLING Polling Mode of operation.

True: Can\_CheckWakeup can be used. False: Can\_CheckWakeup cannot

dependency: H/W should support the wakeup functionality to enable this

*Link time* -- *Post-build time* --

*Range* INTERRUPT Interrupt Mode of operation.

*Link time* -- *Post-build time* --

*Description* Enables / disables API Can\_MainFunction\_Write() for handling PDU

*Range* INTERRUPT Interrupt Mode of operation.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Can\_CheckWakeup() from the code.

*Link time* -- *Post-build time* --

<span id="page-96-1"></span>transmission events in polling mode.

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

Driver. The value for this parameter starts with 0 and continue without any

98 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Name* CanWakeupProcessing {CAN\_WAKEUP\_PROCESSING}

*ConfigurationClass Pre-compile time* X All Variants

*Name* CanWakeupSupport {CAN\_WAKEUP\_SUPPORT} *Description* CAN driver support for wakeup over CAN Bus.

*ConfigurationClass Pre-compile time* X All Variants

events in polling mode.

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Can\_00330 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00435 :** 

*Name* CanControllerDefaultBaudrate

Controller.

*Type* Reference to [ CanControllerBaudrateConfig ]

configuration

*Type* Reference to [ McuClockReferencePoint ] *ConfigurationClass Pre-compile time* X All Variants

*Multiplicity* 1

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00359 :**  *Name* CanWakeupSourceRef

*SWS Item* **ECUC\_Can\_00313 :** 

*Scope / Dependency* 

*Description* Enables / disables API Can\_MainFunction\_Wakeup() for handling wakeup

POLLING Polling Mode of operation.

*Range* INTERRUPT Interrupt Mode of operation.

<span id="page-97-0"></span>*Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

{CAN\_CONTROLLER\_DEFAULT\_BAUDRATE}

*Post-build time* X VARIANT-POST-BUILD

*Description* Reference to baudrate configuration container configured for the Can

*Description* Reference to the CPU clock configuration, which is set in the MCU driver

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanCpuClockRef {CAN\_CPU\_CLOCK\_REFERENCE}

*Link time* -- *Post-build time* --

*Description* This parameter contains a reference to the Wakeup Source for this

*Type* Symbolic name reference to [ EcuMWakeupSource ] *ConfigurationClass Pre-compile time* X All Variants

> *Link time* -- *Post-build time* --

controller as defined in the ECU State Manager.

Implementation Type: reference to EcuM\_WakeupSourceType

1..\* This container contains bit timing related configuration

This container is set to obsolete. It is replaced by

This container contains the configuration (parameters) of the

CanTTController is specified in the SWS TTCAN and contains the configuration parameters of the TTCAN controller(s) (which are needed in addition to the configuration parameters of the

This container is only included and valid if TTCAN is supported

by the controller, enabled (see CanSupportTTCANRef,

parameters of the CAN controller(s).

CAN Filter Mask(s).

CanHwFilterMask

CAN controller(s)).

*Description* This container contains bit timing related configuration parameters of the

*Container Name* CanControllerBaudrateConfig{CanControllerBaudrateConfig}

*Name* CanControllerBaudRate {CAN\_CONTROLLER\_BAUD\_RATE}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<span id="page-98-2"></span>dependency: CanSetBaudrateApi

<span id="page-98-1"></span>CAN controller(s).

*Description* Specifies the baudrate of the controller in kbps.

SetBaudrate API.

ECUC\_Can\_00430), and used.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

{CAN\_CONTROLLER\_BAUD\_RATE\_CONFIG\_ID}

*Description* Uniquely identifies a specific baud rate configuration. This ID is used by

99 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Scope / Dependency* scope: local

CanFilterMask 0..\*

CanTTController 0..1

<span id="page-98-0"></span>**10.2.5 CanControllerBaudrateConfig**

*SWS Item* **ECUC\_Can\_00387 :** 

*SWS Item* **ECUC\_Can\_00005 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00471 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00073 :** 

*Name* CanControllerBaudRateConfigID

*Container Name Multiplicity Scope / Dependency* 

*Included Containers* 

g

CanControllerBaudrateConfi

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Default value* 0

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Range* 0 .. 2000

*Scope / Dependency* scope: local

100 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Name* CanControllerPropSeg {CAN\_CONTROLLER\_PROP\_SEG}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerSeg1 {CAN\_CONTROLLER\_PHASE\_SEG1}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerSeg2 {CAN\_CONTROLLER\_PHASE\_SEG2}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerSyncJumpWidth {CAN\_CONTROLLER\_SJW}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Specifies the synchronization jump width for the controller in time quantas.

<span id="page-99-0"></span>*Post-build time* X VARIANT-POST-BUILD

<span id="page-99-1"></span>*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

This optional container contains bit timing related configuration parameters of the CAN controller(s) for payload and CRC of a CAN FD frame. If this container

exists the controller supports CAN FD frames.

*Description* Specifies propagation delay in time quantas.

*Description* Specifies phase segment 1 in time quantas.

*Description* Specifies phase segment 2 in time quantas.

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

g

CanControllerFdBaudrateConfi

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00074 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00075 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00383 :** 

*Type* EcucIntegerParamDef

*Container Name Multiplicity Scope / Dependency* 

0..1

This optional container contains bit timing related configuration parameters of the CAN controller(s) for payload and CRC of a CAN FD frame. If this

container exists the controller supports CAN FD frames.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Name* CanControllerFdBaudRate {CAN\_CONTROLLER\_BAUD\_RATE} *Description* Specifies the data segment baud rate of the controller in kbps.

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerPropSeg {CAN\_CONTROLLER\_PROP\_SEG}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerSeg1 {CAN\_CONTROLLER\_PHASE\_SEG1}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerSeg2 {CAN\_CONTROLLER\_PHASE\_SEG2}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Specifies propagation delay in time quantas.

*Description* Specifies phase segment 1 in time quantas.

*Description* Specifies phase segment 2 in time quantas.

101 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-100-0"></span>**10.2.6 CanControllerFdBaudrateConfig**

*Container Name* CanControllerFdBaudrateConfig

*SWS Item* **ECUC\_Can\_00473 :** 

*SWS Item* **ECUC\_Can\_00481 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00476 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00477 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00478 :** 

*Type* EcucIntegerParamDef

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Range* 0 .. 16000

*Scope / Dependency* scope: local

102 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* Specifies the type (Full-CAN or Basic-CAN) of a hardware object.

*Description* This container contains the configuration (parameters) of CAN Hardware

*SWS Item* **ECUC\_Can\_00479 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00480 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00475 :** 

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* true

*Scope / Dependency* scope: local

<span id="page-101-0"></span>**10.2.7 CanHardwareObject**

*SWS Item* **ECUC\_Can\_00324 :** 

*SWS Item* **ECUC\_Can\_00323 :** 

*Container Name* CanHardwareObject{CanHardwareObject}

<span id="page-101-1"></span>Objects.

*Name* CanHandleType {CAN\_HANDLE\_TYPE}

*Range* 0 .. 400 *Default value* --

*Scope / Dependency* scope: local

*Name* CanControllerSyncJumpWidth {CAN\_CONTROLLER\_SJW}

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

{CAN\_CONTROLLER\_TDC\_OFFSET} *Description* Specifies the Transceiver Delay Compensation Offset in ns. If not specified Transceiver Delay Compensation is disabled.

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerTxBitRateSwitch {CAN\_CONTROLLER\_TX\_BRS} *Description* Specifies if the bit rate switching shall be used for transmissions.

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerTrcvDelayCompensationOffset

*Description* Specifies the synchronization jump width for the controller in time quantas.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

If FALSE: CAN FD frames shall be sent without bit rate switching.

*Post-build time* X VARIANT-POST-BUILD

hardware object

handled by the hardware object

103 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* Specifies (together with the filter mask) the identifiers range that passes

*Range* EXTENDED All the CANIDs are of type extended

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*SWS Item* **ECUC\_Can\_00325 : (Obsolete. Use CanHwFilterCode instead.)** 

*Type* EcucEnumerationParamDef

and identifier.

*SWS Item* **ECUC\_Can\_00467 :**  *Name* CanHwObjectCount

*Type* EcucIntegerParamDef

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* 1

*Multiplicity* 1

*Scope / Dependency* scope: ECU

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00065 :** 

*Name* CanIdType {CAN\_ID\_TYPE}

*Type* EcucEnumerationParamDef

*Name* CanIdValue {CAN\_ID\_VALUE}

<span id="page-102-1"></span>the hardware filter.

*Description* Specifies whether the IdValue is of type - standard identifier

*Range* BASIC For several L-PDUs are hadled by the

*Description* Number of hardware objects used to implement one HOH. In case of a

used by a FullCAN HTH.

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

> - extended identifier - mixed mode

ImplementationType: Can\_IdType

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

FULL For only one L-PDU (identifier) is

dependency: This configuration element is used as information for the CAN Interface only. The relevant CAN driver configuration is done with the filter mask

HRH this parameter defines the number of elements in the hardware FIFO or the number of shadow buffers, in case of a HTH it defines the number of hardware objects used for multiplexed transmission or for a hardware FIFO

only (29 bit).

only (11bit).

This parameter is set to obsolete and will be replaced by CanHwFilterCode

Standard or Extended.

MIXED The type of CANIDs can be both

*Post-build time* X VARIANT-POST-BUILD

STANDARD All the CANIDs are of type standard

*Post-build time* X VARIANT-POST-BUILD

<span id="page-102-0"></span>*Post-build time* X VARIANT-POST-BUILD

atp.StatusComment=This parameter is replaced by CanHwFilterCode

in a given CAN Driver, and it should start with 0 and continue without any

*Post-build time* X VARIANT-POST-BUILD

*Description* Holds the handle ID of HRH or HTH. The value of this parameter is unique

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Specifies if the HardwareObject is used as Transmit or as Receive object

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* CanControllerRef {CAN\_CONTROLLER\_REFERENCE}

*Name* CanFilterMaskRef {CAN\_MASK\_REFERENCE}

the CAN\_ID\_VALUE.

*Description* Reference to CAN Controller to which the HOH is associated to.

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

TRANSMIT Transmit HOH

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

The HRH and HTH Ids share a common ID range. Example: HRH0-0, HRH1-1, HTH0-2, HTH1-3

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Different CanHardwareObjects with different CanIdTypes (STANDARD,

104 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* Reference to the filter mask that is used for hardware filtering together with

*SWS Item* **ECUC\_Can\_00321 : (Obsolete. Use CanHwFilterMask instead.)** 

**Tags:**

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Can\_00326 :** 

*Multiplicity* 0..1

*Default value* --

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Multiplicity* 1

*SWS Item* **ECUC\_Can\_00327 :** 

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Can\_00322 :** 

*Type* Reference to [ CanController ]

*Scope / Dependency* scope: ECU

atp.Status=obsolete

*Name* CanObjectId {CAN\_OBJECT\_HANDLE\_ID}

gaps.

*Name* CanObjectType {CAN\_OBJECT\_TYPE}

*Range* RECEIVE Receive HOH

atp.StatusRevisionBegin=4.1.1

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

MIXED, EXTENDED) can share the same CanFilterMask (i.e., the

The CanFilterMaskRef is omitted for 1) CanHardwareObjects with CanObjectType set to TRANSMIT 2) CanHardwareObjects with

CanObjectType set to RECEIVE if only a single Can ID

supported by the configuration generators.

match with CanIdValue)

atp.Status=obsolete

*Description* Reference to CanMainFunctionReadPeriod and

*Type* Reference to [ CanMainFunctionRWPeriods ]

*Container Name Multiplicity Scope / Dependency* 

0..\*

atp.StatusRevisionBegin=4.1.1

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

CanMainFunctionWritePeriod

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

CanHwFilter 0..\* This container is only valid for HRHs and contains the

*Name* CanMainFunctionRWPeriodRef {CAN\_CONTROLLER\_REFERENCE}

*Type* Reference to [ CanFilterMask ]

*Multiplicity* 0..1

*Multiplicity* 0..1

*Included Containers* 

r

CanTTHardwareObjectTrigge

<span id="page-104-0"></span>**10.2.8 CanHwFilter**

*Configuration Parameters*

*SWS Item* **ECUC\_Can\_00468 :** 

*Container Name* CanHwFilter

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00438 :** 

**Tags:**

CanFilterMaskRef parameters of these CanHardwareObjects reference the very same CanFilterMask container). This shall be allowed and must be

shall be received via this CanHardwareObjects (i.e., exact

This parameter is set to obsolete and is replaced by CanHwFilterMask

atp.StatusComment=This reference is replaced by CanHwFilterMask

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

configuration (parameters) of one hardware filter.

CanTTHardwareObjectTrigger is specified in the SWS TTCAN and contains the configuration (parameters) of TTCAN triggers for Hardware Objects, which are additional to the configuration (parameters) of CAN Hardware Objects. This container is only included and valid if TTCAN is supported by the controller and, enabled (see

CanSupportTTCANRef, ECUC\_Can\_00430), and used.

105 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* This container is only valid for HRHs and contains the configuration (parameters) of one hardware filter.

106 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanController 1..\* This container contains the configuration parameters of the CAN controller(s). CanHardwareObject 1..\* This container contains the configuration (parameters) of CAN Hardware Objects.

pretended networking

CanIcom 0..1 This container contains the parameters for configuring

*SWS Item* **ECUC\_Can\_00469 :**  *Name* CanHwFilterCode

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Can\_00470 :**  *Name* CanHwFilterMask

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Can\_00343 :** 

*Container Name* CanConfigSet [Multi Config Container]

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Default value* --

<span id="page-105-0"></span>*No Included Containers* 

**10.2.9 CanConfigSet**

*Configuration Parameters* 

*Included Containers* 

*Scope / Dependency* 

*Description* Specifies (together with the filter mask) the identifiers range that passes

*Description* Describes a mask for hardware-based filtering of CAN identifiers. The CAN

STANDARD a 11 bit mask shall be build

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This is the multiple configuration set container for CAN Driver

*Scope / Dependency* dependency: The filter mask settings must be known by the CanIf

configuration for optimization of the SW filters.

the message's identifier in the respective bit position.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

identifiers of incoming messages are masked with the appropriate

CanFilterMaskValue. Bits holding a 0 mean don't care, i.e. do not compare

The mask shall be build by filling with leading 0. In case of CanIdType EXTENDED or MIXED a 29 bit mask shall be build. In case of CanIdType

*ConfigurationClass Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

the hardware filter.

107 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanIcomConfig 1..\* This container contains the configuration parameters of the ICOM Configuration.

<span id="page-106-0"></span>**10.2.10 CanMainFunctionRWPeriods**

*Container Name* CanMainFunctionRWPeriods{CAN\_MAIN\_FUNCTION\_RWPERIODS}

<span id="page-106-2"></span>Can\_MainFunction\_Read. Unit is seconds. Different poll-cycles will be configurable if more than one CanMainFunctionReadPeriod is configured. In this case multiple Can\_MainFunction\_Read() will be provided by the

<span id="page-106-3"></span>Can\_MainFunction\_Write. Unit is seconds. Different poll-cycles will be configurable if more than one CanMainFunctionWritePeriod is configured. In this case multiple Can\_MainFunction\_Write() will be provided by the

This container contains the parameters for configuring pretended

*SWS Item* **ECUC\_Can\_00437 :** 

*SWS Item* **ECUC\_Can\_00356 :** 

*Type* EcucFloatParamDef *Range* 0.001 .. 65.535

*SWS Item* **ECUC\_Can\_00358 :** 

*Type* EcucFloatParamDef *Range* 0.001 .. 65.535

*SWS Item* **ECUC\_Can\_00440 :** 

*Name* CanMainFunctionWritePeriod

*Name* CanMainFunctionReadPeriod

*Description* This parameter describes the period for cyclic call to

CAN Driver module.

*ConfigurationClass Pre-compile time* X All Variants

*Description* This parameter describes the period for cyclic call to

CAN Driver module.

*ConfigurationClass Pre-compile time* X All Variants

networking

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* -- *Configuration Parameters* 

*Multiplicity* 0..\*

*Default value* --

*Multiplicity* 0..\*

*Default value* --

<span id="page-106-1"></span>*No Included Containers* 

**10.2.11 CanIcom**

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Scope / Dependency* scope: local

*Container Name* CanIcom

*Scope / Dependency* scope: local

108 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-107-0"></span>**10.2.12 CanIcomConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Default value* true

*Scope / Dependency* scope: ECU

<span id="page-107-1"></span>**10.2.13 CanIcomGeneral**

*Configuration Parameters* 

*Multiplicity* 0..1

*SWS Item* **ECUC\_Can\_00444 :** 

*SWS Item* **ECUC\_Can\_00445 :** 

*Name* CanIcomLevel {CAN\_ICOM\_LEVEL} *Description* Defines the level of Pretended Networking.

level 2).

*Type* EcucEnumerationParamDef

*Range* 1 .. 255 *Default value* --

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00459 :** 

*SWS Item* **ECUC\_Can\_00441 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00442 :** 

*Type* EcucBooleanParamDef

or not.

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CanIcomGeneral{CAN\_ICOM\_GENERAL}

Configuration.

*Range* CAN\_ICOM\_LEVEL\_ONE --

*Container Name* CanIcomConfig{CAN\_ICOM\_CONFIG}

Configuration.

*Name* CanIcomConfigId {CAN\_ICOM\_CONFIG\_ID}

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

*Description* This container contains the configuration parameters of the ICOM

*Description* This parameter identifies the ID of the ICOM configuration.

*Link time* -- *Post-build time* --

*Name* CanIcomWakeOnBusOff {CAN\_ICOM\_WAKE\_ON\_BUS\_OFF}

*Link time* -- *Post-build time* --

*Description* This parameter defines that the MCU shall wake if the bus off is detected

CanIcomWakeupCauses 1 This container contains the configuration parameters of the

*Description* This container contains the general configuration parameters of the ICOM

wakeup causes to leave the power saving mode.

This parameter is reserved for future implementations (Pretended Networking

(default)

(default)

This container contains the configuration parameters for the wakeup causes for matching received messages. It has to be configured as often

constraint: For all CanIcomRxMessage instances the Message IDs which are defined in CanIcomMessageId and in CanIcomRxMessageRange shall never overlap. Also the ranges of CanIcomRxMessageRange shall not

as received messages are defined as wakeup cause.

*Description* This parameter defines that the MCU shall wake if the message with the ID is received n times on the communication channel.

109 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanIcomRxMessage are configured for. In addition a mask can be defined,CanIcomMessageIdMask) in that case it is possible to define a

*Description* This parameter defines the message ID the wakeup causes of this

CAN\_ICOM\_LEVEL\_TWO --

*Link time* -- *Post-build time* --

CAN\_ICOM\_VARIANT\_NONE --

CAN\_ICOM\_VARIANT\_SW --

*Link time* -- *Post-build time* --

*ConfigurationClass Pre-compile time* X All Variants

*Description* Defines the variant, which is supported by this CanController

*ConfigurationClass Pre-compile time* X All Variants

*Container Name* CanIcomRxMessage{CAN\_ICOM\_RX\_MESSAGE}

overlap each other.

*ConfigurationClass Pre-compile time* X All Variants

*Name* CanIcomMessageId {CAN\_ICOM\_MESSAGE\_ID}

*Name* CanIcomCounterValue {CAN\_ICOM\_COUNTER\_VALUE}

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

<span id="page-108-0"></span>**10.2.14 CanIcomRxMessage**

*SWS Item* **ECUC\_Can\_00447 :** 

*SWS Item* **ECUC\_Can\_00448 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00449 :** 

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Range* 1 .. 65536

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*SWS Item* **ECUC\_Can\_00446 :** 

*Type* EcucEnumerationParamDef

*Name* CanIcomVariant {CAN\_ICOM\_VARIANT}

*Range* CAN\_ICOM\_VARIANT\_HW --

range of rx messages,which can create and wakeup.

not exist both within one CanIcomRxMessage instance.

incoming messages are masked with the appropriate

not exist both within one CanIcomRxMessage instance.

{CAN\_ICOM\_MISSING\_MESSAGE\_TIMER\_VALUE}

*Description* This parameter defines that the MCU shall wake if the message with the ID

*Name* CanIcomPayloadLengthError {CAN\_ICOM\_PAYLOAD\_LENGTH\_ERROR} *Description* This parameter defines that the MCU shall wake if a payload error occurs

dependency: CanIcomMessageId and CanIcomRxMessageRange shall

CanIcomMessagIdMask. Bits holding a 0 mean don't care, i.e. do not compare the message's identifier in the respective bit position. The mask

dependency: CanIcomMessageId and CanIcomRxMessageRange shall

is not received for a specific time in ms on the communication channel.

*Multiplicity* 0..1

*Default value* --

*Multiplicity* 0..1

*Default value* --

*Multiplicity* 0..1

*Default value* --

*Multiplicity* 1

*Included Containers* 

*Default value* false

*Scope / Dependency* scope: ECU

*Range* -INF .. INF

*Scope / Dependency* scope: ECU

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00465 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00450 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Can\_00451 :** 

*Type* EcucBooleanParamDef

*Range* 0 .. 536870912

*Scope / Dependency* scope: ECU

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

*Name* CanIcomMissingMessageTimerValue

*ConfigurationClass Pre-compile time* X All Variants

*ConfigurationClass Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CanIcomMessageIdMask {CAN\_ICOM\_MESSAGE\_ID}

*Description* Describes a mask for filtering of CAN identifiers. The CAN identifiers of

shall be build by filling with leading 0.

*Link time* -- *Post-build time* --

*Range* 0 .. 536870912

*Scope / Dependency* scope: ECU

110 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

This container contains the configuration parameters for

It has to be configured as often as a signal is defined as wakeup cause. If at least one the Signal conditions

evaluate to true, the whole wakeup condition is considered to be true. All instances of this container refer to the same

the wakeup causes for matching signals.

111 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* This parameter defines a reference to the signal which shall be checked

*Container Name Multiplicity Scope / Dependency* 

<span id="page-110-0"></span>**10.2.15 CanIcomRxMessageSignalConfig**

0..\*

frame/pdu

*Container Name* CanIcomRxMessageSignalConfig{CAN\_ICOM\_RX\_MESSAGE\_SIGNAL\_CONFIG}

*Description* This parameter defines the operation, which shall be used to verify the payload

*Name* CanIcomSignalOperation {CAN\_ICOM\_SIGNAL\_OPERATION}

and EQUAL is taken for the logical operation.

EQUAL -- GREATER -- OR -- SMALLER -- XOR --

*Link time* -- *Post-build time* --

additional to the message id.

*ConfigurationClass Pre-compile time* X All Variants

*Name* CanIcomSignalRef {CAN\_ICOM\_SIGNAL\_REF}

This container contains the configuration parameters for the wakeup causes for matching signals. It has to be configured as often as a signal is defined as wakeup cause. If at least one the Signal conditions evaluate to true, the whole wakeup condition is considered to be true. All instances of this container refer to the same

AND: The masked payload via CanIcomSignalMask AND CanIcomSignalValue must be TRUE (logical AND) OR: The masked payload via CanIcomSignalMask

OR CanIcomSignalValue must be TRUE (logical OR) XOR: The masked payload via CanIcomSignalMask XOR CanIcomSignalValue must be TRUE (logical XOR) SMALLER: The masked payload via CanIcomSignalMask must be strictly smaller than CanIcomSignalValue EQUAL: The masked payload via CanIcomSignalMask must beequal to CanIcomSignalValue GREATER: The masked payload via CanIcomSignalMask must be strictly greater than

GREATER and SMALLER can only be applied to unsigned integer values. It is known that AND and EQUAL can be considered the same, but for

clarification reason both are kept to show that AND is taken for the arithmetical

This reference is used for documentation to define which ComSignal originates this filter setting. All signals being refered by this reference shall

CanIcomRxMessageSignalConfi

*SWS Item* **ECUC\_Can\_00452 :** 

frame/pdu

data.

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Can\_00456 :** 

CanIcomSignalValue

*Range* AND --

*SWS Item* **ECUC\_Can\_00462 :** 

g

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* scope: ECU

This container defines the configuration for the signal mask to extract the signal out of the payload of the received message. The mask shall be logical ANDed with the received payload. The result shall be used with the CanIcomSignalOperation with

This container defines the configuration for the signal value which shall be used to compare with the signal in the received

the specified parameters in CanIcomSignalValue

This container defines the configuration for the signal mask to extract the signal out of the payload of the received message. The mask shall be logical ANDed with the received payload. The result shall be used with the

signal. The signal can be at least one bit and in maximum 8 bits. If the signal is greater than 8 bits more than one CanIcomSignalMaskIndex must

The mask is logical AND with the payload. The result will be used in combination of the operations defined in CanIcomSignalOperation with the

The CanIcomSignalMaskIndex works in combination with the

CanIcomSignalOperation with the specified parameters in

112 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

point to the same PDU.

*Link time* -- *Post-build time* --

message.

*Container Name* CanIcomSignalMask{CAN\_ICOM\_SIGNAL\_MASK}

CanIcomSignalValue

be defined.

*ConfigurationClass Pre-compile time* X All Variants

message.

CanIcomSignalValue.

*Name* CanIcomSignalMaskIndex {CAN\_ICOM\_SIGNAL\_MASK\_INDEX}

CanIcomSignalMaskValue.

*Link time* -- *Post-build time* --

*Name* CanIcomSignalMaskValue {CAN\_ICOM\_SIGNAL\_MASK\_VALUE} *Description* This parameter shall be used to mask a signal in the payload of a CAN

*Description* This parameter defines the byte number of the payload data to identifiy the

*ConfigurationClass Pre-compile time* X All Variants

*Multiplicity* 0..1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 7 *Default value* --

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

CanIcomSignalMask 1..8

CanIcomSignalValue 1..8

<span id="page-111-0"></span>**10.2.16 CanIcomSignalMask**

*SWS Item* **ECUC\_Can\_00460 :** 

*SWS Item* **ECUC\_Can\_00461 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00463 :** 

*Type* Reference to [ ComSignal ]

*Container Name MultiplicityScope / Dependency* 

113 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef

*ConfigurationClass Pre-compile time* X All Variants

*Container Name* CanIcomSignalValue{CAN\_ICOM\_SIGNAL\_VALUE}

*Description* This container defines the configuration for the signal value which shall be

CanIcomSignalValueIndex must be defined.

*Name* CanIcomSignalValueIndex {CAN\_ICOM\_SIGNAL\_VALUE\_INDEX} *Description* This parameter defines the byte number of the value, which shall be used

CanIcomSignalValueValue.

*Link time* -- *Post-build time* --

*Name* CanIcomSignalValueValue {CAN\_ICOM\_SIGNAL\_VALUE\_VALUE} *Description* This parameter shall be used to define a signal which shall be used in

*ConfigurationClass Pre-compile time* X All Variants

CanIcomSignalMask.

*ConfigurationClass Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

used to compare with the signal in the received message.

to compare with the received signal in combination with the CanIcomSignalOperation.The signal can be at least one bit and in maximum 8 bits. If the signal is greater than 8 bits more than one

The CanIcomSignalValueIndex works in combination with the

combination with the received signal in the payload of a CAN message. The parameter will be used in combination of the operations defined in

CanIcomSignalOperation with the result of the payload and the

*Link time* -- *Post-build time* --

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

**10.2.17 CanIcomSignalValue**

*SWS Item* **ECUC\_Can\_00457 :** 

*SWS Item* **ECUC\_Can\_00458 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00464 :** 

*Type* EcucIntegerParamDef

<span id="page-112-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Range* 0 .. 7 *Default value* --

*Scope / Dependency* scope: ECU

114 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

115 of 115 Document ID 011: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-114-0"></span>**11 Not applicable requirements**

SRS\_Can\_01126)

**[SWS\_Can\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00170, SRS\_BSW\_00383, SRS\_BSW\_00395, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00455, SRS\_BSW\_00162, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_00326, SRS\_BSW\_00342, SRS\_BSW\_00453, SRS\_BSW\_00413, SRS\_BSW\_00307, SRS\_BSW\_00447, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00439, SRS\_BSW\_00449, SRS\_BSW\_00378, SRS\_BSW\_00359, SRS\_BSW\_00440, BSW00443, BSW00444, BSW00445, BSW00446, SRS\_SPAL\_12163, SRS\_SPAL\_12462, SRS\_SPAL\_12068, SRS\_SPAL\_12064, SRS\_Can\_01125,