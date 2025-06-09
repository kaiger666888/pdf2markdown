CanXL requirements were added Minor corrections / clarifications /

Timestamp requirements were

Removed SWS\_Can\_00485 and

 Changed the scope of CanIndex from local to ECU global

Minor corrections / clarifications /

 Removed Pretended Networking CanDrv\_CONSTR\_00512 was

Updated ECUC\_Can\_00471

CanObjectPayloadLength

 SWS\_Can\_00222 was changed Minor corrections / clarifications /

 Added Reporting of CAN Error Types chapter. Requirement SWS\_Can\_91021 was added. CanEnableSecurityEventReporting

Minor corrections / clarifications /

Changed Document Status from

editorial changes;

ECUC\_Can\_00466

editorial changes

Add new parameter:

 A note was added to SWS\_Can\_00403

editorial changes;

container was added

editorial changes;

Final to published

added

added

descripton

1 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

**Document Title** Specification of CAN Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 11

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

 MCALMulticoreDistribution (CONC\_639) as DRAFT BusMirroring (CONC\_634)

Replaced ChannelId with

[SWS\_Can\_00442])

per Controller

removed

ShortName for multiple main

Minor corrections / clarifications /

Added Support to Tx/RxProcessing

corrected to E\_NOT\_OK and E\_OK

Rephrased from "default error" to

SWS\_Can\_00416 is modified

Incompatible return types are

Can\_StateTransitionType is

Runtime error is added and

"development error" SWS\_CAN\_00504 and

functions ([SWS\_Can\_00441] and

editorial changes; For details please refer to the ChangeDocumentation

Header file cleanup

2 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

3 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

Added API's

Length".

fixes.

fixes

Can\_DeInit,

Can\_GetControllerErrorState

Can\_ControllerStateType, Can\_ErrorStateType and new requirements Can\_91002 to

SWS\_Can\_91018.

WAKEUP related,

for scheduled functions.

Modified minimum range of

Can\_GetControllerMode, Types

MainFunctionPeriod parameters and

Can\_ChangeBaudrate API support, MISRA references, requirements related to module initialization check

Small improvements and minor bug-

 CanHwObjectCount parameter multiplicity is changed to 1 Error Classification has changed Improved 8.4.2 Enabling/Disabling

 DET has been renamed from "Development Error Tracer" to

Small improvements and minor bug-

wakeup notification

"Default Error Tracer

replaced Word "DLC" by "Data

 Removed unresolved BSW SRS references, definition of the "configuration variants", Can\_StateTransitionType,

**Date Release Changed by Change Description**

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Release Management

Full CAN FD Support (incl. Trigger

CanIf\_CancelTxConfirmation Time-out and wake up event

 Added new reqirements SWS\_CAN\_00497, SWS\_CAN\_00498, SWS\_CAN\_00499, and

SWS\_CAN\_00496 Modified reqirements ECUC\_Can\_00445, SWS\_CAN\_00487, SWS\_CAN\_00469, SWS\_CAN\_00475, and

SWS\_CAN\_00479 Removed reqirements

SWS\_Can\_00414

Functions'

PORT to

Editorial changes

documentation

SWS\_CAN\_00476, and

 Removed the 'Timing' row from the API table(s) of chapter 'Scheduled

 Modified range of Can\_IdType and CAN\_CHANGE\_BAUDRATE\_SUP

CAN\_CHANGE\_BAUDRATE\_API

Removed chapter(s) on change

Small improvements and minor bug-

Transmit) Removed

handling

fixes

4 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

Added support for Pretended

the error classification table Corrected the sequence for

Updated Can\_CheckWakeup as

Added support to have more than

receive back to back messages

Can\_CheckBaudrate API are

Can\_ChangeBaudrate and

Can\_SetBaudrate API

one CanMailbox per HRH in order to

deprecated and will be replaced by

Configurable API

CAN\_E\_PARAM\_BAUDRATE to

EcuM\_SetWakeupEvent in section

Networking Add DET error

7.7

5 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

2013-03-15 4.1.1 AUTOSAR

Added SWS\_Can\_00461 to capture

- Detection of Power ON of

Changed Can\_InitController to

CanMainFunctionRWPeriods to

Changed Can\_SetControllerMode in

CanControllerDefaultBaudrate

Updated description of CAN321

SWS\_Can\_00447 to capture Possible loss of CAN Wakeup Changed "Module Short Name" (MODULENAME) to "Module

 Added SWS\_Can\_00445, SWS\_Can\_00446 and

Abbreviation" (MAB)

Changed CanHardwareObject

controller due to CAN

Can\_ChangeBaudrate Added Can\_CheckBaudrate

Added sub container

 Updated description of ECUC\_Can\_00321

> SWS\_Can\_00370 to Can\_Mainfunction\_Mode

 Updated description of SWS\_Can\_00279

CanGeneral

container

Added

parameter

communication

6 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

2011-12-22 4.0.3 AUTOSAR

 Modified SWS\_Can\_00111 to correct the "Version Checking"

SWS\_Can\_00440 to introduce

SWS\_Can\_00442 to introduce

SWS\_Can\_00444 to provide an optional callback on every reception

requirements in preparation of CT-

 Can\_MainFunction\_Mode added to support asynchronous controller

Description of CAN controller state

 Limited number of supported message objects removed

transitions improved Debbuging concept added Legal disclaimer revised

Legal disclaimer revised

Table formatting corrected

 Added new requirements SWS\_Can\_00435 to

Can\_GeneralTypes.h. Added new requirements SWS\_Can\_00441 and

multiple poll cycles Added new requirements SWS\_Can\_00443 and

General improvements of

of a LPDU

development.

state change

information

7 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

Tables generated from UML-

requirements in preparation of CT-

Functions Can\_MainFunction\_Write,

Can\_MainFunction\_BusOff and Can\_MainFunction\_WakeUp changed to scheduled functions Cycle Parameters added for new

 Wakeup concept added (Chapter REF \_Ref395085489 \r \h ) and

Can\_MainFunction\_Read,

scheduled functions

addition of function

extended

Can\_Cbk\_CheckWakeup Document meta information

Small layout adaptations made

General improvements of

models,

development.

8 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

2007-12-21 3.0.1 AUTOSAR

 File structure reworked (chapter REF \_Ref158085666 \r \h )

CAN\_WAKEUP in function Can\_SetControllerMode Replaced by CAN\_NOT\_OK

to CanIf\_SetWakeupEvent Reworked development errors

Renamed CanIf\_ControllerWakeup

(chapter REF \_Ref182101189 \r \h

Removed implementation specific

Changed timing of cyclic functions to

configuration variables (chapter REF \_Ref104709655 \r \h )

description in Can\_Write

Reworked "Scope" for all

 Legal disclaimer revised Release notes added

 "Advice for users" revised "Revision Information" added

clarified development and

function abortion

cancellation version check

template

and status

Initial release

 Document structure adapted to common Release 2.0 SWS

production error handling and

multiplexed transmission and TX

configuration description according

individual main functions for RX TX

"fixed cyclic"

Template

Removed return value

)

9 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

10 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

in writing from the publisher.

work.

**Disclaimer**

14 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-13-0"></span>**1 Introduction and functional overview**

controllers that are belonging to the same CAN Hardware Unit.

a hardware independent API to the upper layer.

belong to the same CAN Hardware Unit.

Acronyms and abbreviations and a diagram in [\[5\].](#page-18-2)

document).

also SRS\_SPAL\_12092).

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module CAN Driver (called "Can module" in this

The Can module is part of the lowest layer, performs the hardware access and offers

The only upper layer that has access to the Can module is the CanIf module (see

Furthermore, it provides services to control the behavior and state of the CAN

For a closer description of CAN controller and CAN Hardware Unit see chapter

The Can module provides services for initiating transmissions and calls the callback functions of the CanIf module for notifying events, independently from the hardware.

Several CAN controllers can be controlled by a single Can module as long as they

15 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-14-0"></span>**2 Acronyms and abbreviations**

*Description:*

PDU. (se[e\[20\]\)](#page-19-2)

ISR Interrupt Service Routine

MCAL Microcontroller Abstraction Layer

behavior.

SPAL Standard Peripheral Abstraction Layer

CAN controller A CAN controller serves exactly one physical channel.

represented by one CAN driver.

and Data (SDU). (se[e\[20\]\)](#page-19-2)

CAN L-PDU Data Link Layer Protocol Data Unit. Consists of Identifier, Data Length

CAN L-SDU Data Link Layer Service Data Unit. Data that is transported inside the L-

DLC Data Length Code (part of CAN message describes the SDU length) Hardware Object A CAN hardware object is defined as a PDU buffer inside the CAN RAM

HRH can be used to optimize software filtering.

A CAN Hardware Unit may consists of one or multiple CAN controllers of the same type and one or multiple CAN RAM areas. The CAN Hardware Unit is either on-chip, or an external device. The CAN Hardware Unit is

of the CAN hardware unit / CAN controller. A Hardware Object is defined

as L-PDU buffer inside the CAN RAM of the CAN Hardware Unit.

objects that are configured as hardware transmit buffer pool.

L-PDU Handle The L-PDU handle is defined and placed inside the CanIf module layer.

Physical Channel A physical channel represents an interface from a CAN controller to the

Priority The Priority of a CAN L-PDU is represented by the CAN Identifier. The

SFR Special Function Register. Hardware register that controls the controller

with information for Tx/Rx processing.

priority L-PDU already won the arbitration.

access different networks.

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

16 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

"If only a single transmit buffer is used inner priority inversion may occur. Because of low priority a message stored in the buffer waits until the "traffic on the bus calms down". During the waiting time this message could prevent a message of higher priority generated by the same microcontroller from being transmitted over the bus."<sup>1</sup>

<span id="page-15-0"></span>**2.1 Priority Inversion**

<sup>1</sup> Picture and text by CiA (CAN in Automation)

17 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

to avoid the outer priority inversion under all the scenarios mentioned."<sup>2</sup>

<sup>2</sup> Text and image by CiA (CAN in Automation)

"The problem of outer priority inversion may occur in some CAN implementations. Let us assume that a CAN node wishes to transmit a package of consecutive messages with high priority, which are stored in different message buffers. If the interframe space between these messages on the CAN network is longer than the minimum space defined by the CAN standard, a second node is able to start the transmission of a lower priority message. The minimum interframe space is determined by the Intermission field, which consists of 3 recessive bits. A message, pending during the transmission of another message, is started during the Bus Idle period, at the earliest in the bit following the Intermission field. The exception is that a node with a waiting transmission message will interpret a dominant bit at the third bit of Intermission as Start-of-Frame bit and starts transmission with the first identifier bit without first transmitting an SOF bit. The internal processing time of a CAN module has to be short enough to send out consecutive messages with the minimum interframe space

Physical Channel A

Physical Channel B

18 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

The CAN Hardware Unit combines one or several CAN controllers, which may be located on-chip or as external standalone devices of the same type, with common or

Following figure shows a CAN Hardware Unit consisting of two CAN controllers

Tx A Rx A

Tx B Rx B

CAN Hardware Unit CAN Controllers with Mailboxes

CAN Transceiver A

CAN Bus A

CAN Bus B

CAN Transceiver B

<span id="page-17-0"></span>**2.2 CAN Hardware Unit**

separate Hardware Objects.

connected to two Physical Channels:

Message Object Mailbox A

CAN Controller A

CAN Controller B

Message Object Mailbox B

19 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-18-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SWS\_CANInterface.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

[6] Specification of Default Error Tracer

<span id="page-18-4"></span>[7] Specification of ECU State Manager

AUTOSAR\_SWS\_MCUDriver.pdf

[10] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[11] Specification of SPI Handler/Driver

[12] Specification of Memory Mapping

[13] Specification of BSW Scheduler

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_BSW\_Scheduler.pdf

[14] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_SWS\_SPIHandlerDriver.doc.pdf

[9] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

<span id="page-18-3"></span>[8] Specification of MCU Driver

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-18-6"></span>[2] General Requirements on Basic Software Modules

<span id="page-18-1"></span>**3.1 Input documents** 

[1] Layered Software Architecture

<span id="page-18-5"></span>[3] General Requirements on SPAL

AUTOSAR\_SRS\_CAN.pdf

<span id="page-18-2"></span>[5] Specification of CAN Interface

[4] Requirements on CAN

20 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

[15] List of Basis Software Modules

<span id="page-19-3"></span>AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-19-0"></span>**3.2 Related standards and norms**

[22] CiA603 – CAN Frame time-stamping

specification

<span id="page-19-5"></span><span id="page-19-4"></span>Specification

**3.3 Related specification**

required specification for CAN Driver.

[16] General Specification of Basic Software Modules

[17] Specification of Time Synchornization over CAN

<span id="page-19-2"></span>[20] ISO/IEC 7498-1 – OSI Basic Reference Model

<span id="page-19-1"></span>[24] CiA 611-1, SDU types, Draft Specification Proposal

BSW General), which is also valid for CAN Driver.

[18] Specification of CAN XL Driver AUTOSAR\_SWS\_CANXLDriver.pdf

[21] CiA601-2 Node and system design Part 2: CAN controller interface

[23] CiA 610-1, Data link layer and physical coding sub-layer requirements, Draft

AUTOSAR provides a General Specification on Basic Software modules [\[15\]](#page-19-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

[19] ISO11898 – Road vehicles - Controller area network (CAN)

<span id="page-19-6"></span>AUTOSAR\_SWS\_TimeSyncOverCAN.pdf

21 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-20-0"></span>**4 Constraints and assumptions**

The Can module does not support CAN remote frames.

remote transmission requests.⌋ (SRS\_Can\_01147)

<span id="page-20-2"></span>remote transmission requests.⌋ (SRS\_Can\_01147)

**4.2 Applicability to car domains**

concerned CAN controllers separately.

A CAN controller always corresponds to one physical channel. It is allowed to connect physical channels on bus side. Regardless the CanIf module will treat the

by using the CAN RAM, to extend the number of message objects for one CAN controller. These combined CAN controller are handled as one controller by the Can

**[SWS\_Can\_00237]** ⌈ The Can module shall not transmit messages triggered by

**[SWS\_Can\_00236]** ⌈ The Can module shall initialize the CAN HW to ignore any

The Can module can be used for any application, where the CAN protocol is used.

A few CAN hardware units support the possibility to combine several CAN controllers

<span id="page-20-1"></span>**4.1 Limitations**

module.

, the Can module shall use

22 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

In this case the CAN driver is not any more part of the µC abstraction layer but put part of the ECU abstraction layer. Therefore it is (theoretically) allowed to use any µC abstraction layer driver it needs.

**[SWS\_Can\_00280]** ⌈ In special hardware cases, the Can module shall poll for events

<span id="page-21-0"></span>**5 Dependencies to other modules**

any service of other drivers.⌋ (SRS\_BSW\_00005)

settings that are 'shared' with other modules.⌋ ()

**[SWS\_Can\_00242]** ⌈ If an off-chip CAN controller is used<sup>3</sup>

services of other MCAL drivers (e.g. SPI).⌋ (SRS\_BSW\_00005)

The configuration elements described in chapter 10 can be referenced by other BSW

**[SWS\_Can\_00238]** ⌈ If the CAN controller is on-chip, the Can module shall not use

resources that are used by the CAN controller. The only exception to this is the digital

**[SWS\_Can\_00239]** ⌈ The function Can\_Init shall initialize all on-chip hardware

I/O pin configuration (of pins used by CAN), which is done by the port driver.⌋

**[SWS\_Can\_00240]** ⌈ The Mcu module (SPAL see [\[8\]\)](#page-18-3) shall configure register

Implementation hint: The Mcu module shall be initialized before initializing the Can

Implementation hint: If the Can module uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the

The sequence of initialization of different drivers is partly specified in [\[7\].](#page-18-4)

**[SWS\_Can\_00244]** ⌈ The Can module shall use the synchronous APIs of the

underlying MCAL drivers and shall not provide callback functions that can be called

Thus the type of connection between µC and CAN Hardware Unit has only impact on

<span id="page-21-1"></span>**5.1 Static Configuration**

<span id="page-21-2"></span>modules for their configuration.

**5.2 Driver Services**

(SRS\_BSW\_00377)

module.

Can module.

by the MCAL drivers.⌋ ()

**5.3 System Services**

of the hardware.⌋ ()

 3

<span id="page-21-3"></span>implementation and not on the API.

23 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00281]** ⌈ The Can module shall use the OsCounter provided by the system service for timeout detection in case the hardware does not react in the

Implementation hint: The blocking time of the Can module function that is waiting for

Can\_MainFunction\_Read) trigger period, because the CAN main functions can't be

**[SWS\_Can\_00058]** ⌈ The Can module interacts among other modules (eg. Default Error Tracer (DET), Ecu State Manager (ECUM)) with the CanIf module in a direct way. This document never specifies the actual origin of a request or the actual destination of a notification. The driver only sees the CanIf module as origin and

expected time (hardware malfunction) to prevent endless loops.⌋ ()

hardware reaction shall be shorter than the CAN main function (i.e.

<span id="page-22-0"></span>used for that purpose.

**5.4 Can module Users**

destination.⌋ (SRS\_SPAL\_12092)

24 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00436]** ⌈ Can\_GeneralTypes.h shall contain all types and constants that

are shared among the AUTOSAR CAN modules Can, CanIf and CanTrcv.⌋ ()

<span id="page-23-0"></span>**5.5 File structure**

25 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-24-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the \mu C Abstraction

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be tested by

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

API in the Basis-SW

platform independent

**Requirement Description Satisfied by**

Layer (MCAL) may not have hard coded horizontal interfaces

language shall conform to the MISRA C 2012 Standard.

be able to initialize variables and

Basic Software shall support a tool

service routines shall be done by the Operating System, complex

configuration rules and constraints to enable plausibility checks

a function defined in a common

shall provide information about their dependency from faults, signal qualities, driver demands

Modules shall be compiler and

Modules shall not define global data in their header files, but in the

Modules shall indicate all global

hardware in a separate initialization function

based configuration

abstraction layer

drivers or modules

Modules shall provide

shall provide a hardware

RS\_Ids\_00810 Basic SW security events SWS\_Can\_91022, SWS\_Can\_91023,

SWS\_Can\_91024

SWS\_Can\_00079

SWS\_Can\_00250

SWS\_Can\_00022

SWS\_Can\_00033

SWS\_Can\_00024

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_00079

SWS\_Can\_00079

SWS\_Can\_00079

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_00238, SWS\_Can\_00242

SWS\_Can\_00232, SWS\_Can\_00233

SWS\_Can\_00026, SWS\_Can\_00513, SWS\_Can\_00514, SWS\_Can\_00518, SWS\_Can\_00519, SWS\_Can\_91006, SWS\_Can\_91007, SWS\_Can\_91017,

SWS\_Can\_00039, SWS\_Can\_00104

SWS\_Can\_00026, SWS\_Can\_00104

SWS\_Can\_91002, SWS\_Can\_NA\_00999

SWS\_Can\_91018

SWS\_Can\_00079

SWS\_Can\_NA\_00999

SWS\_Can\_00021

SWS\_Can\_00077

SWS\_Can\_00506

SWS\_Can\_00223

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

26 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

data with read-only purposes by explicitly assigning the const

Modules shall check passed API

routines and functions that are running in interrupt context shall be

instead of functions where source code is used and runtime is critical

strictly separate error and status

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

instances of BSW drivers shall be

and compiler specific scope shall be placed and organized in a

standard return type shall be

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

parameters for validity

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Can\_00214, SWS\_Can\_00231,

keyword

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

kept short

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

information

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00342 It shall be possible to create an

even mixed

SRS\_BSW\_00344 BSW Modules shall support linktime configuration

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00353 All integer type definitions of target

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software

possible

single type header

in place

defined

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SWS\_Can\_00089, SWS\_Can\_00506, SWS\_Can\_91011, SWS\_Can\_91012

SWS\_Can\_00271, SWS\_Can\_00364

SWS\_Can\_00031

SWS\_Can\_00239

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_00089

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_00021

SWS\_Can\_00021

SWS\_Can\_91016

SWS\_Can\_00103, SWS\_Can\_00512, SWS\_Can\_00517, SWS\_Can\_91005,

27 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

type

SRS\_BSW\_00383 The Basic Software Module

description

detecting an error

dependencies

compilation starts

SRS\_BSW\_00397 The configuration parameters in

SRS\_BSW\_00398 The link-time configuration is

before linking

SRS\_BSW\_00399 Parameter-sets shall be located in

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00404 BSW Modules shall support postbuild configuration

SRS\_BSW\_00406 A static status variable denoting if

SRS\_BSW\_00405 BSW Modules shall support

loaded after the code

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00378 AUTOSAR shall provide a boolean

API

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software Module shall be named according

the defined convention

report wake-up reasons

return a module specific types

specifications shall specify which other configuration files from other modules they use at least in the

SRS\_BSW\_00385 List possible error notifications SWS\_Can\_00104

configuration and conditions for

pre-compile time are fixed before

achieved on object code basis in the stage after compiling and

a separate segment and shall be

multiple sets of parameters after code has been loaded and started

a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is

multiple configuration sets

specifications shall list all configuration parameter

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_00031, SWS\_Can\_00108,

SWS\_Can\_00110

SWS\_Can\_00112

SWS\_Can\_91005, SWS\_Can\_91016

SWS\_Can\_00223

28 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

called SRS\_BSW\_00409 All production code error ID

configuration

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer

single parameter

be done

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its

sequence

SRS\_BSW\_00432 Modules should have separate

data path

description template

enter a wait state

file

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem

instances of BSW modules shall

to a configuration structure as

initialized shall be configurable

exclusively for one module shall be separated into a dedicated header

SW-C shall report error events only after the Dem is fully operational.

information is done within the Dem

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to

template shall provide means to model the defined trigger

conditions of schedulable objects

documented in the BSW module

main processing function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_Can\_NA\_00999

main processing functions for read/receive and write/transmit

consistency of data which is shared between BSW modules

SWS\_Can\_NA\_00999

SWS\_Can\_00291

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_00218

SWS\_Can\_00062

SWS\_Can\_00214

SWS\_Can\_00016

SWS\_Can\_00364

SWS\_Can\_00506, SWS\_Can\_NA\_00999

SWS\_Can\_00245, SWS\_Can\_00246

SWS\_Can\_00049, SWS\_Can\_00050

SWS\_Can\_00279, SWS\_Can\_00396

SWS\_Can\_00212, SWS\_Can\_00213,

SWS\_Can\_00017, SWS\_Can\_91010

SWS\_Can\_00235, SWS\_Can\_00271,

SWS\_Can\_00020, SWS\_Can\_00234

SWS\_Can\_00011, SWS\_Can\_00012

29 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00438 Configuration data shall be defined in a structure

SRS\_BSW\_00440 The callback function invocation by

SRS\_BSW\_00447 Standardizing Include file structure

Autosar Service

SRS\_Can\_01005 The CAN Interface shall perform a

SRS\_Can\_01041 The CAN Driver shall implement

SRS\_Can\_01042 The CAN Driver shall support

SRS\_Can\_01043 The CAN Driver shall provide a

SRS\_Can\_01045 The CAN Driver shall offer a

service

SRS\_Can\_01049 The CAN Driver shall provide a

SRS\_Can\_01051 The CAN Driver shall provide a

SRS\_Can\_01053 The CAN Driver shall provide a

SRS\_Can\_01054 The CAN Driver shall provide a

SRS\_Can\_01055 The CAN Driver shall provide a

SRS\_Can\_01059 The CAN Driver shall guarantee

events

controller mode.

sets

SRS\_BSW\_00449 BSW Service APIs used by

PDUs

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

Scheduler

allowed to be called from task bodies provided by the BSW

the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

of BSW Modules Implementing

Autosar Application Software shall

check for correct DLC of received

dynamic selection of configuration

service to enable/disable interrupts

an interface for initialization

of the CAN Controller.

reception indication service.

dynamic transmission request

transmission confirmation service

notification for controller wake-up

service to change the CAN

notification for bus-off state

data consistency of received L-

SRS\_BSW\_00453 BSW Modules shall be harmonized SWS\_Can\_NA\_00999

return a Std\_ReturnType

SWS\_Can\_00272, SWS\_Can\_00273,

SWS\_Can\_00274

SWS\_Can\_00007

SWS\_Can\_00048

SWS\_Can\_NA\_00999

SWS\_Can\_NA\_00999

SWS\_Can\_00506

SWS\_Can\_00099

SWS\_Can\_00100

SWS\_Can\_00062

SWS\_Can\_00502

SWS\_Can\_00501

SWS\_Can\_91010

SWS\_Can\_91008

SWS\_CAN\_91029

SWS\_Can\_00277, SWS\_Can\_00401, SWS\_Can\_00402, SWS\_Can\_00403

SWS\_Can\_00236, SWS\_Can\_00237

SWS\_Can\_91002, SWS\_Can\_91009,

SWS\_Can\_00515, SWS\_Can\_00520

SWS\_CAN\_91025, SWS\_CAN\_91026, SWS\_CAN\_91027, SWS\_CAN\_91028,

30 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

PDUs

SRS\_Can\_01062 Each event for each CAN

interrupt

progress

SRS\_Can\_01125 The CAN stack shall ensure not to

produce 100% bus load

multiplexed transmission

one or several TX Hardware

offer a CAN Controller specific interface for initialization

classic CAN and CAN FD frames

an interface for de-initialization

function to return the current CAN

function to return the current CAN controller Rx and Tx error counters

ECU shall secure that the first message on the bus is the wakeup

SRS\_Can\_01126 The CAN stack shall be able to

SRS\_Can\_01130 Receive Status Interface of CAN Interface

SRS\_Can\_01132 The CAN driver shall be able to

and polling

SRS\_Can\_01134 The CAN Driver shall support

SRS\_Can\_01135 It shall be possible to configure

SRS\_Can\_01139 The CAN Interface and Driver shall

SRS\_Can\_01147 The CAN Driver shall not support remote frames

SRS\_Can\_01160 Padding of bytes due to discrete CAN FD DLC

SRS\_Can\_01162 The CAN Interface shall support

SRS\_Can\_01166 The CAN Driver shall implement

SRS\_Can\_01167 The CAN Driver shall provide a

SRS\_Can\_01170 The CAN Driver shall provide a

SRS\_Can\_01181 If partial networking is used, the

controller error state

Objects

SRS\_Can\_01122 The CAN driver shall support the

SRS\_Can\_01060 The CAN driver shall not recover

from bus-off automatically

Controller shall be configurable to be detected by polling or by an

situation where a wakeup by bus occurs during the same time the transition to standby/sleep is in

lose messages in receive direction

detect notification events message object specific by CAN-Interrupt

SWS\_Can\_00026, SWS\_Can\_00031, SWS\_Can\_00108, SWS\_Can\_00112

SWS\_Can\_00245, SWS\_Can\_00246

SWS\_Can\_00059, SWS\_Can\_00060

SWS\_Can\_00271, SWS\_Can\_00364

SWS\_Can\_00235

SWS\_Can\_NA\_00999

SWS\_Can\_00257

SWS\_Can\_00011

SWS\_Can\_00372

SWS\_Can\_00058

SWS\_Can\_00053

SWS\_Can\_00033

SWS\_Can\_NA\_00999

SWS\_Can\_00017

SWS\_Can\_00021

SWS\_Can\_NA\_00999

31 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

frame. SRS\_SPAL\_00157 All drivers and handlers of the

> AUTOSAR Basic Software shall implement notification mechanisms

static configuration of notification

error if the change of the operation mode leads to degradation of

wake-up conditions depending on the selected operation mode

initialized in a defined sequence

up from a wake-up interrupt shall report the wake-up reason

capabilities shall use application

initialize the configured resources

resetting the interrupt flags and calling the according notification

an interface for de-initialization

different operation modes shall provide a service for mode

configuration of specific module parameter types at link time

modules shall allow the

blocking implementation

by its handler or manager

an interface for initialization

support raw value mode

of drivers and handlers

SRS\_SPAL\_12056 All driver modules shall allow the

mechanism

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise an

SRS\_SPAL\_12067 All driver modules shall set their

SRS\_SPAL\_12068 The modules of the MCAL shall be

SRS\_SPAL\_12069 All drivers of the SPAL that wake

SRS\_SPAL\_12075 All drivers with random streaming

SRS\_SPAL\_12092 The driver's API shall be accessed

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12163 All driver modules shall implement

SRS\_SPAL\_12169 All driver modules that provide

selection

SRS\_SPAL\_12263 The implementation of all driver

buffers

SRS\_SPAL\_12077 All drivers shall provide a non

SRS\_SPAL\_12125 All driver modules shall only

function

running operations

SRS\_SPAL\_12057 All driver modules shall implement

SWS\_Can\_00021

SWS\_Can\_NA\_00999

SWS\_Can\_00024

SWS\_Can\_00089, SWS\_Can\_00091

32 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12448 All driver modules shall have a

SRS\_SPAL\_12462 The register initialization settings shall be published

SRS\_SPAL\_12463 The register initialization settings

specific behavior after a development error detection

shall be combined and forwarded

33 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-32-0"></span>**7 Functional specification**

See chapter [7.5](#page-43-0) for closer description of L-PDU transmission.

See chapter [7.6](#page-46-1) for closer description of L-PDU reception.

ID, Data Length and pointer to L-SDU as parameter.

specified in AUTOSAR\_SRS\_SPAL (see [\[3\]\)](#page-18-5).

ISR (if not done automatically by hardware). ⌋ ()

SRS\_SPAL\_12129)

the vector table entry.

**7.1 Driver scope**

several CAN controllers.

controller.⌋ ()

inside the CAN controller hardware.

On L-PDU transmission, the Can module writes the L-PDU in an appropriate buffer

On L-PDU reception, the Can module calls the RX indication callback function with

The Can module provides an interface that serves as periodical processing function, and which must be called by the Basic Software Scheduler module periodically. Furthermore, the Can module provides services to control the state of the CAN controllers. Bus-off and Wake-up events are notified by means of callback functions. The Can module is a Basic Software Module that accesses hardware resources. Therefore, it is designed to fulfill the requirements for Basic Software Modules

**[SWS\_Can\_00033]** ⌈ The Can module shall implement the interrupt service routines

**[SWS\_Can\_00419]** ⌈ The Can module shall disable all unused interrupts in the CAN

**[SWS\_Can\_00420]** ⌈ The Can module shall reset the interrupt flag at the end of the

Implementation hint: The Can module shall not set the configuration (i.e. priority) of

**[SWS\_Can\_00079]** ⌈ The Can module shall fulfill all design and implementation

One Can module provides access to one CAN Hardware Unit that may consist of

**[SWS\_Can\_00077]** ⌈ For CAN Hardware Units of different type, different Can

<span id="page-32-2"></span>**[SWS\_Can\_00284]** ⌈ In case several CAN Hardware Units (of same or different vendor) are implemented in one ECU the function names, and global variables of the

guidelines described in [\[2\].](#page-18-6)⌋ (SRS\_BSW\_00007, SRS\_BSW\_00306,

<span id="page-32-1"></span>SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330)

modules shall be implemented. ⌋ (SRS\_BSW\_00347)

for all CAN Hardware Unit interrupts that are needed. ⌋ (SRS\_BSW\_00164,

34 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Can modules shall be implemented such that no two functions with the same name

<Can module name>\_<vendorID>\_<Vendor specific API name><driver

**[SWS\_Can\_00385]** ⌈ The naming conventions shall be used only in that case, if multiple different CAN controller types on one ECU have to be supported. ⌋ ()

conventions without any <driver abbreviation> extensions are sufficient.⌋ () See [\[5\]](#page-18-2) for description how several Can modules are handled by the CanIf module.

The Can module has a very simple state machine, with the two states CAN\_UNINIT

**[SWS\_Can\_00103]** ⌈ After power-up/reset, the Can module shall be in the state

**[SWS\_Can\_00386]** ⌈ If only one controller type is used, the original naming

are generated.⌋ ()

abbreviation>()

The naming convention is as follows:

<span id="page-33-0"></span>**7.2 Driver State Machine**

CAN\_UNINIT. ⌋ (SRS\_BSW\_00406)

SRS\_BSW\_00347 specifies the naming convention.

and CAN\_READY. Figure 7.1 shows the state machine.

CAN\_UNINIT

Initial

CAN\_READY

Can\_Init() Can\_DeInit()

35 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Figure 7-1

**[SWS\_Can\_00246]** ⌈ The function Can\_Init shall change the module state to

**[SWS\_Can\_00245]** ⌈ The function Can\_Init shall initialize all CAN controllers

Hardware register settings that have impact on all CAN controllers inside the HW

The ECU State Manager module shall call Can\_Init at most once during runtime.

**[SWS\_Can\_91009]** ⌈ The function Can\_DeInit shall change the module state to

CAN\_UNINIT before de-initializing all controllers inside the HW unit⌋

according to their configuration.⌋ (SRS\_SPAL\_12057, SRS\_Can\_01041) Each CAN controller must then be started separately by calling the function

CAN\_READY, after initializing all controllers inside the HW Unit.⌋

(SRS\_SPAL\_12057, SRS\_Can\_01041)

Implementation hint:

Implementation hint:

(SRS\_Can\_01166)

Refer to [SWS\_Can\_91010].

Can\_SetControllerMode(CAN\_CS\_STARTED).

Unit can only be set in the function Can\_Init.

36 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

(Example: For many controllers entering an 'initialization'-mode causes the controller

In this state the CAN Controller is initialized but does not participate on the bus. In

<span id="page-35-0"></span>**7.3 CAN Controller State Machine**

 Bus-off event HW wakeup event

CAN\_E\_TRANSITION.

**CAN controller state UNINIT**

**CAN controller state STOPPED**

<span id="page-35-1"></span>raises callbacks.

states.

the CAN bus.

to be stopped.)

description: UNINIT, STOPPED, STARTED and SLEEP.

The Can module offers the services Can\_Init, Can\_SetBaudrate and

There are two possibilities for triggering state changes by external events:

cause the required change of the hardware CAN controller state.

Can\_MainFunction\_BusOff or Can\_MainFunction\_Wakeup.

software state is then changed inside this callback function.

addition, error frames and acknowledges must not be sent.

behavior (i.e. no hardware recovery in case of bus off).

**7.3.1 CAN Controller State Description**

Can module does not memorize the state changes.

Each CAN controller has complex state machines implemented in hardware. For simplification, the number of states is reduced to the following four basic states in this

Any CAN hardware access is encapsulated by functions of the Can module, but the

Can\_SetControllerMode. These services perform the necessary register settings that

These events are indicated either by an interrupt or by a status bit that is polled in the

The Can module does the register settings that are necessary to fulfill the required

Then it notifies the CanIf module with the corresponding callback function. The

The Can module does not check the actual state before it performs Can\_Write or

This chapter describes the required hardware behavior for the different controller

The CAN controller is not initialized. All registers belonging to the CAN module are in reset state, CAN interrupts are disabled. The CAN Controller is not participating on

In case development errors are enabled and there is a not allowed transition requested by the upper layer, the Can module shall rise the development error

37 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**CAN controller state STARTED**

**CAN controller state SLEEP**

into STOPPED state.⌋ ()

<span id="page-36-0"></span>logical SLEEP state is active.⌋ ()

and is not part of the Can module.

all valid state transitions.

**7.3.2 CAN Controller State Transitions**

cause a notification by means of a callback function.

mode causes the controller to be started.

The controller is in a normal operation mode with complete functionality, which means it participates in the network. For many controllers leaving the 'initialization'-

The hardware settings only differ from state STOPPED for CAN hardware that

support a sleep mode (wake-up over CAN bus directly supported by CAN hardware).

**[SWS\_Can\_00257]** ⌈ When the CAN hardware supports sleep mode and is triggered to transition into SLEEP state, the Can module shall set the controller to the SLEEP state from which the hardware can be woken over CAN Bus.⌋ (SRS\_SPAL\_12067)

**[SWS\_Can\_00258]** ⌈ When the CAN hardware does not support sleep mode and is triggered to transition into SLEEP state, the Can module shall emulate a logical SLEEP state from which it returns only, when it is triggered by software to transition

**[SWS\_Can\_00404]** ⌈ The CAN hardware shall remain in state STOPPED, while the

A state transition is triggered by software with the function Can\_SetControllerMode with the required transition as parameter. A successful state transition triggered by software is notified by the callback function (CanIf\_ControllerModeIndication). The monitoring whether the requested state is achieved is part of an upper layer module

Some transitions are triggered by events on the bus (hardware). These transitions

The behavior for invalid transitions in production code is undefined. Figure 7-2 shows

SLEEP

Can\_DeInit()

38 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00259]** ⌈ The function Can\_Init shall set all CAN controllers in the state

UNINIT

PowerOff

STOPPED

Can\_DeInit()

PowerON reset

STARTED

**7.3.3 State transition caused by function Can\_Init**

 UNINIT STOPPED (for all controllers in HW unit) software triggered by the function call Can\_Init

 does configuration for all CAN controllers inside HW Unit All control registers are set according to the static configuration.

<span id="page-37-0"></span>Figure 7-2

STOPPED.⌋ ()

39 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

When the function Can\_Init is entered and the Can module is not in state

<span id="page-38-0"></span>**7.3.4 State transition caused by function Can\_SetBaudrate**

- software triggered by the function call Can\_SetBaudrate

shall maintain the CAN controller in the state STOPPED.⌋ ()

CAN controller registers are set according to the static configurations.

- changes the CAN controller configuration

E\_NOT\_OK.⌋ ()

<span id="page-38-1"></span>network are not set.⌋ ()

Can module.

ControllerId.⌋ ()

CAN\_UNINIT or the CAN controllers are not in state UNINIT, it shall raise the error CAN\_E\_TRANSITION (Compare to [SWS\\_Can\\_00174](#page-62-1) and [SWS\\_Can\\_00408\)](#page-62-2).

- STOPPED -> STOPPED; SLEEP -> SLEEP; STARTED -> STARTED

**[SWS\_Can\_00256]** ⌈ If the call of Can\_SetBaudrate() would cause a re-initialization of the CAN Controller and the CAN Controller is not in state STOPPED, it shall return

**[SWS\_Can\_00260]** ⌈ If re-initialization is necessary the function Can\_SetBaudrate

**[SWS\_Can\_00422]** ⌈ If re-initialization is necessary the function Can\_SetBaudrate shall ensure that any settings that will cause the CAN controller to participate in the

Can\_SetControllerMode. Depending on the CAN hardware, a change of a register setting to transition to a new CAN controller state may take over only after a delay. The Can module notifies the upper layer (CanIf\_ControllerModeIndication) after a

requested state is achieved is part of an upper layer module and is not part of the

**[SWS\_Can\_00370]** ⌈ The function Can\_Mainfunction\_Mode shall poll a flag of the CAN status register until the flag signals that the change takes effect and notify the upper layer with function CanIf\_ControllerModeIndication about a successful state transition referring to the corresponding CAN controller with the abstract CanIf

**[SWS\_Can\_00398]** ⌈ The function Can\_SetControllerMode shall use the system service GetCounterValue for timeout monitoring to avoid blocking functions.⌋ ()

**7.3.5 State transition caused by function Can\_SetControllerMode**

The software can trigger a CAN controller state transition with the function

successful state transition about the new state. The monitoring whether the

40 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00263]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STOPPED) shall set the bits inside the CAN hardware such that the CAN controller stops

**[SWS\_Can\_00372]** ⌈ In case the flag signals that the change takes no effect and the

Can\_SetControllerMode shall be left and the function Can\_Mainfunction\_Mode shall

**[SWS\_Can\_00373]** ⌈ The function Can\_Mainfunction\_Mode shall call the function CanIf\_ControllerModeIndication to notify the upper layer about a successful state transition of the corresponding CAN controller referred by abstract CanIf ControllerId,

in case the state transition was triggered by function Can\_SetControllerMode.⌋ ()

**[SWS\_Can\_00261]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STARTED) shall set the hardware registers in a way that makes the CAN controller participating

**[SWS\_Can\_00262]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STARTED) shall wait for limited time until the CAN controller is fully operational. Compare to

Transmit requests that are initiated before the CAN controller is operational get lost.

(CAN\_CS\_STARTED) is entered and the CAN controller is not in state STOPPED it

indications. The sending entities might get a confirmation timeout and need to be

The only indicator for operability is the reception of TX confirmations or RX

**[SWS\_Can\_00409]** ⌈ When the function Can\_SetControllerMode

**State transition caused by function Can\_SetControllerMode**

shall detect a invalid state transition (Compare to [SWS\\_Can\\_00200\)](#page-67-1).⌋ ()

maximum time CanTimeoutDuration is elapsed, the function

**State transition caused by function Can\_SetControllerMode**

continue to poll the flag.⌋ (SRS\_SPAL\_12077)

**(CAN\_CS\_STARTED)**

on the network.⌋ ()

SWS\_Can\_00398.⌋ ()

able to cope with that.

**(CAN\_CS\_STOPPED)**

 STARTED STOPPED SLEEP STOPPED software triggered

participating on the network.⌋ ()

STOPPED STARTED

software triggered

41 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00411]** ⌈ When the function Can\_SetControllerMode(CAN\_CS\_SLEEP) is entered and the CAN controller is neither in state STOPPED nor in state SLEEP, it

**[SWS\_Can\_00264]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STOPPED) shall wait for a limited time until the CAN controller is really switched off. Compare to

**[SWS\_Can\_00267]** ⌈ If the CAN HW does not support a sleep mode, the transition from SLEEP to STOPPED shall return from the logical sleep mode, but have no effect to the CAN controller state (as the controller is already in stopped state).⌋ ()

**[SWS\_Can\_00268]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STOPPED) shall wait for a limited time until the CAN controller is in STOPPED state. Compare to

**[SWS\_Can\_00282]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STOPPED)

**State transition caused by function Can\_SetControllerMode(CAN\_CS\_SLEEP)**

**[SWS\_Can\_00265]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_SLEEP) shall

Can\_SetControllerMode(CAN\_CS\_SLEEP) shall wait for a limited time until the CAN controller is in SLEEP state and it is assured that the CAN hardware is wake able.

**[SWS\_Can\_00290]** ⌈ If the CAN HW does not support a sleep mode, the function Can\_SetControllerMode(CAN\_CS\_SLEEP) shall set the CAN controller to the logical

**[SWS\_Can\_00405]** ⌈ This logical sleep mode shall left only, if function

shall detect a invalid state transition (Compare to [SWS\\_Can\\_00200\)](#page-67-1).⌋ ()

Can\_SetControllerMode(CAN\_CS\_STOPPED) is called.⌋ ()

**[SWS\_Can\_00266]** ⌈ If the CAN HW does support a sleep mode, the function

SWS\_Can\_00398.⌋ ()

SWS\_Can\_00398.⌋ ()

shall cancel pending messages. ⌋ ()

 STOPPED SLEEP software triggered

set the controller into sleep mode.⌋ ()

Compare to SWS\_Can\_00398.⌋ ()

sleep mode.⌋ ()

42 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-41-0"></span>**7.3.6 State transition caused by Hardware Events**

**CAN bus)**

SLEEP STOPPED

EcuM\_CheckWakeup

SRS\_SPAL\_12069, SRS\_Can\_01054)

caused a wake-up.⌋ ()

(SRS\_Can\_01122)

**[SWS\_Can\_00020]** ⌈

STARTED STOPPED

pending messages. ⌋ (SRS\_Can\_01060)

**controller)**

triggered by incoming L-PDUs

**State transition caused by Hardware Wakeup (triggered by wake-up event from** 

The ECU Statemanager module is notified with the function

bus), the CAN controller shall transition into the state STOPPED.⌋ ()

This state transition will only occur when sleep mode is supported by hardware.

**[SWS\_Can\_00270]** ⌈ On hardware wakeup (triggered by a wake-up event from CAN

**[SWS\_Can\_00271]** ⌈ On hardware wakeup (triggered by a wake-up event from CAN bus), the Can module shall call the function EcuM\_CheckWakeup either in interrupt

context or in the context of Can\_MainFunction\_Wakeup.⌋ (SRS\_BSW\_00375,

**[SWS\_Can\_00269]** ⌈ The Can module shall not further process the L-PDU that

<span id="page-41-1"></span>**[SWS\_Can\_00048]** ⌈ In case of a CAN bus wake-up during sleep transition, the function Can\_SetControllerMode(CAN\_CS\_STOPPED) shall return E\_NOT\_OK.⌋

**State transition caused by Bus-Off (triggered by state change of CAN** 

triggered by hardware if the CAN controller reaches bus-off state

the abstract CanIf ControllerId.⌋ (SRS\_Can\_01055)

participate on the network anymore. ⌋ (SRS\_Can\_01060)

The CanIf module is notified with the function CanIf\_ControllerBusOff after

**[SWS\_Can\_00272]** ⌈ After bus-off detection, the CAN controller shall transition to the state STOPPED and the Can module shall ensure that the CAN controller doesn't

**[SWS\_Can\_00273]** ⌈ After bus-off detection, the Can module shall cancel still

STOPPED state is reached referring to the corresponding CAN controller with

43 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00274]** ⌈ The Can module shall disable or suppress automatic bus-off

- STOPPED -> UNINIT; SLEEP -> UNINIT (for all controllers in HW unit)

**[SWS\_Can\_91010]** ⌈ The function Can\_DeInit shall set all CAN controllers in the

CAN\_READY or any of the CAN controllers is in state STARTED, it shall raise the error CAN\_E\_TRANSITION (Refer to [SWS\_Can\_91011] and [SWS\_Can\_91012]).

The ECU State Manager module shall initialize the Can module during startup phase by calling the function Can\_Init before using any other functions of the Can module.

**[SWS\_Can\_00053]** ⌈ Can\_Init shall not change registers of CAN controller Hardware

 **[SWS\_Can\_00407]** ⌈ If the hardware allows for only one usage of the register, the Can module implementing that functionality is responsible initializing the

If the register can affect several hardware modules and if it is an I/O register it

One-time writable registers that require initialization directly after reset shall be

All other registers shall be initialized by the startup code.⌋ (SRS\_SPAL\_12461)

The Can module shall apply the following rules regarding initialization of controller

If the register can affect several hardware modules and if it is not an I/O

CAN controller specific settings for each CAN controller⌋ (SRS\_BSW\_00101)

When the function Can\_DeInit is entered and the Can module is not in state

- prepares all CAN controllers inside HW Unit to be re-configured

<span id="page-42-0"></span>**7.3.7 State transition caused by function Can\_DeInit** 

- software triggered by the function call Can\_DeInit

state UNINIT⌋ (SRS\_Can\_01166, SRS\_Can\_01053)

<span id="page-42-1"></span>**7.4 Can module/Controller Initialization**

Common setting for the complete CAN HW unit

resources that are not used. ⌋ (SRS\_SPAL\_12125)

shall be initialized by the PORT driver.

initialized by the startup code.

register it shall be initialized by the MCU driver.

static variables, including flags,

registers:

register.

**[SWS\_Can\_00250]** ⌈ The function Can\_Init shall initialize:

recovery.⌋ (SRS\_Can\_01060)

44 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00056]** ⌈ Post-Build configuration elements that are marked as 'multiple' ('M' or 'x') in chapter [10](#page-90-0) can be selected by passing the pointer 'Config' to the init

**[SWS\_Can\_00062]** ⌈ If Can\_SetBaudrate determines that the aimed configuration change requires a re-initialization and the CAN Controller is in STOPPED, the function Can\_SetBaudrate shall re-initialize the CAN controller and the controller

If re-initialization is necessary, the CAN Controller has to be switched to STOPPED before Can\_SetBaudrate() can be executed and the new baud rate configuration can

**[SWS\_Can\_00255]** ⌈ The function Can\_SetBaudrate shall only affect register areas

**[SWS\_Can\_00021]** ⌈ The desired CAN controller configuration can be selected with the parameter Config. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405,

**[SWS\_Can\_00291]** ⌈ Config is a pointer into an array of implementation specific data structure stored in ROM. The different controller configuration sets are located as

The possible values for Config are provided by the configuration description (see

On L-PDU transmission, the Can module converts the L-PDU contents ID and Data Length to a hardware specific format (if necessary) and triggers the transmission.

**[SWS\_Can\_00059]** ⌈ Data mapping by CAN to memory is defined in a way that the CAN data byte which is sent out first is array element 0, the CAN data byte which is

**[SWS\_Can\_00427]** ⌈ If the presentation inside the CAN Hardware buffer differs from AUTOSAR definition, the Can module must provide an adapted SDU-Buffer for the

sent out last is array element 7 or 63 in case of CAN FD.⌋ (SRS\_SPAL\_12063)

The Can module configuration defines the global CAN HW Unit settings and

specific settings.⌋ (SRS\_Can\_01139, SRS\_Can\_01042)

SRS\_SPAL\_12263, SRS\_SPAL\_12265)

**7.5 L-PDU transmission**

data structures in ROM.⌋ (SRS\_BSW\_00438)

<span id="page-43-0"></span>references to the default CAN controller configuration sets.

that contain specific configuration for a single CAN controller. ⌋ ()

function of the module. ⌋ ()

be applied.

chapter [10\)](#page-90-0).

upper layers.⌋ ()

45 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00100]** ⌈ Several TX hardware objects with unique HTHs may be

[Figure 7-3](#page-44-1) for a possible configuration.⌋ (SRS\_Can\_01135)

configured. The CanIf module provides the HTH as parameter of the TX request. See

ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU

Message Objects of CAN Hardware

<span id="page-44-1"></span>**Figure 7-3: Example of assignment of HTHs and HRHs to the Hardware Objects. The numbering of HTHs and HRHs are implementation specific. The chosen numbering is only an example.**

<span id="page-44-2"></span>**[SWS\_Can\_00276]** ⌈ The function Can\_Write shall store the swPduHandle that is

The feature of [SWS\\_Can\\_00276](#page-44-2) is used to reduce time for searching in the CanIf

**[SWS\_Can\_00016]** ⌈ The Can module shall call CanIf\_TxConfirmation to indicate a successful transmission. It shall either called by the TX-interrupt service routine of the corresponding HW resource or inside the Can\_MainFunction\_Write in case of

Multiplexed transmission can be used to avoid outer/inner priority inversion (see

**[SWS\_Can\_00277]** ⌈ The Can module shall allow that the functionality "Multiplexed

Transmission" is statically configurable (ON | OFF) at pre-compile time.⌋

CanIf\_TxConfirmation for this request where the swPduHandle is given as

given inside the parameter PduInfo until the Can module calls the

parameter. ⌋ ()

HRH = 0 HRH = 1 unused HRH = 2 HRH = 3 unused HTH = 4 HTH = 5

module implementation.

**7.5.1 Priority Inversion**

chapter 2.1).

(SRS\_Can\_01134)

<span id="page-44-0"></span>polling mode.⌋ (SRS\_Can\_01051)

46 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Figure 7-4: Example of assignment of HTHs and HRHs to the Hardware Objects with multiplexed transmission. The numbering of HTHs and HRHs are implementation specific. The chosen numbering is only an example.**

**[SWS\_Can\_00401]** ⌈ Several transmit hardware objects (defined by

object within a transmit entity.⌋ (SRS\_Can\_01134)

entity to the upper layer.⌋ (SRS\_Can\_01134)

mechanisms for devices where either

free buffer autonomously,

CAN ID or related priority field.

or

"CanHwObjectCount") shall be assigned by one HTH to represent one transmit

**[SWS\_Can\_00402]** ⌈ The Can module shall support multiplexed transmission

 Multiple transmit hardware objects, which are grouped to a transmit entity can be filled over the same register set, and the microcontroller stores the L-PDU into a

The Hardware provides registers or functions to identify a free transmit hardware

**[SWS\_Can\_00403]** ⌈ The Can module shall support multiplexed transmission for

Note: Ordering of L-PDUs by priority avoids inner priority inversion of the L-PDUs

Another possibility to avoid inner priority inversion is the configuration of all HTHs to be Full-CAN if the CAN hardware is able to prioritize upon transmission using the

devices, which send L-PDUs in order of L-PDU priority.⌋ (SRS\_Can\_01134)

Note: Software emulation of priority handling should be avoided, because the

assigned to a Basic-CAN configured for multiplexed transmission.

overhead would void the advantage of the multiplexed transmission.

47 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-46-0"></span>**7.5.2 Transmit Data Consistency**

<span id="page-46-1"></span>**[SWS\_Can\_00011]** ⌈ The Can module shall directly copy the data from the upper layer buffers. It is the responsibility of the upper layer to keep the buffer consistent until return of function call (Can\_Write).⌋ (SRS\_SPAL\_12075, SRS\_Can\_01059)

48 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00490]** ⌈ Controllers that do not support a hardware FIFO often provide

hardware objects take over when the primary hardware object is busy. The number

the capabilities to implement a shadow buffer mechanism, where additional

<span id="page-47-0"></span>**7.6 L-PDU reception**

(SRS\_SPAL\_12063)

<span id="page-47-1"></span>SRS\_Can\_01162)

⌋ ()

**7.6.1 Receive Data Consistency**

**[SWS\_Can\_00279]** ⌈ On L-PDU reception, the Can module shall call the RX indication callback function CanIf\_RxIndication with ID, Hoh, abstract CanIf

buffer in parameter PduInfoPtr.⌋ (SRS\_Can\_01045)

made as '1' to mark the received CAN frame as Extended.⌋ ()

the callback function CanIf\_RxIndication.⌋ (SRS\_Can\_01045)

received last is array element 7 or 63 in case of CAN FD.

shadow buffer and steps in when the main object is busy.

ControllerId in parameter Mailbox, and the Data Length and pointer to the L-SDU

**[SWS\_Can\_00423]** ⌈ In case of an Extended CAN frame, the Can module shall

**[SWS\_Can\_00396]** ⌈ The RX-interrupt service routine of the corresponding HW resource or the function Can\_MainFunction\_Read in case of polling mode shall call

**[SWS\_Can\_00060]** ⌈ Data mapping by CAN to memory is defined in a way that the CAN data byte which is received first is array element 0, the CAN data byte which is

If the presentation inside the CAN Hardware buffer differs from AUTOSAR definition,

the Can module must provide an adapted SDU-Buffer for the upper layers.⌋

**[SWS\_Can\_00501]** ⌈ CanDrv shall indicate whether the received message is a conventional CAN frame or a CAN FD frame as described in Can\_IdType.⌋ (

To prevent loss of received messages, some controllers support a FIFO built from a set of hardware objects, while on other controllers it is possible to configure another hardware object with the same properties that works as a

**[SWS\_Can\_00489]** ⌈ The CAN driver shall support controllers which implement a hardware FIFO. The size of the FIFO is configured via "CanHwObjectCount".

convert the ID to a standardized format since the Upper layer (CANIF) does not know whether the received CAN frame is a Standard CAN frame or Extended CAN frame. In case of an Extended CAN frame, MSB of a received CAN frame ID needs to be

49 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00395]** ⌈ Can module shall raise the runtime error CAN\_E\_DATALOST

**Figure 7-5: Example of assignment of same HRHs to multiple Hardware Objects The chosen numbering is only an example.**

**[SWS\_Can\_00299]** ⌈ The Can module shall copy the L-SDU in a shadow buffer after reception, if the RX buffer cannot be protected (locked) by CAN Hardware against

**[SWS\_Can\_00300]** ⌈ The Can module shall copy the L-SDU in a shadow buffer, if

The complete RX processing (including copying to destination layer, e.g. COM) is

**[SWS\_Can\_00012]** ⌈ The Can module shall guarantee that neither the ISRs nor the function Can\_MainFunction\_Read can be interrupted by itself. The CAN hardware (or shadow) buffer is always consistent, because it is written and read in sequence in

exactly one function that is never interrupted by itself.⌋ (SRS\_Can\_01059)

If the CAN hardware cannot be configured to lock the RX hardware object after reception (hardware feature), it could happen that the hardware buffer is overwritten by a newly arrived message. In this case, the CAN controller detects an "overwrite"

If the CAN hardware can be configured to lock the RX hardware object after reception, it could happen that the newly arrived message cannot be stored to the hardware buffer. In this case, the CAN controller detects an "overrun" event, if

of hardware objects is configured via "CanHwObjectCount".⌋ ()

overwriting by a newly received message.⌋ ()

the CAN Hardware is not globally accessible.⌋ ()

in case of "overwrite" or "overrun" event detection.⌋ ()

Can\_MainFunction\_Read.

event, if supported by hardware.

supported by hardware.

done in the context of the RX interrupt or in the context of the

50 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

The system designer shall assure that the runtime for message reception (interrupt

The Can module handles wakeups that can be detected by the Can controller itself and not via the Can transceiver. There are two possible scenarios: wakeup by

For wakeup by interrupt, an ISR of the Can module is called when the hardware

EcuM\_CheckWakeup in turn. The parameter passed to EcuM\_CheckWakeup shall

configuration parameter.⌋ (SRS\_BSW\_00375, SRS\_SPAL\_12069, SRS\_Can\_01054)

The ECU State Manager will then set up the MCU and call the Can module back via

When wakeup events are detected by polling, the ECU State Manager will cyclically

Can\_CheckWakeup will check if there was a wakeup detected by a Can controller and return the result. The CAN driver will then inform the ECU State Manager of the

The wakeup validation to prevent false wakeup events, will be done by the ECU State Manager and the Can Interface afterwards and without any help from the Can

The Can module offers only an event triggered notification interface to the CanIf

**[SWS\_Can\_00099]** ⌈ The hardware events may be detected by an interrupt or by polling status flags of the hardware objects. The configuration possibilities regarding polling is hardware dependent (i.e. which events can be polled, which events need to

**[SWS\_Can\_00007]** ⌈ It shall be possible to configure the driver such that no

For a general description of the wakeup mechanisms and wakeup sequence

**[SWS\_Can\_00364]** ⌈ If the ISR for wakeup events is called, it shall call

the Can Interface, resulting in a call to Can\_CheckWakeup.

<span id="page-49-1"></span>diagrams refer to Specification of ECU State Manager [\[7\].](#page-18-4)

module. Each notification is represented by a callback function.

be polled), and not restricted by this standard. ⌋ (SRS\_Can\_01132)

interrupts at all are used (complete polling). ⌋ (SRS\_Can\_01062)

wakeup event via EcuM\_SetWakeupEvent.

**7.8 Notification concept**

be the ID of the wakeup source referenced by the CanWakeupSourceRef

call Can\_CheckWakeup via the Can Interface as before. In both cases,

<span id="page-49-0"></span>driven or polling) correlates with the fasted possible reception in the system.

Implementation Hint:

detects the wakeup.

module.

**7.7 Wakeup concept**

interrupt and wakeup by polling.

51 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

The configuration of what is and is not polled by the Can module is internal to the driver, and not visible outside the module. The polling is done inside the CAN main

appropriate callback function. Then the call context is not the ISR but the CAN main function. The implementation of all callback functions shall be done as if the call

Can\_MainFunction\_Read, Can\_MainFunction\_Write, Can\_MainFunction\_BusOff and

It uses all shared variables in an atomic way, unless each is allocated to a

Transmit requests are simply forwarded by the CanIf module inside the function

Further (preemptive) calls will return with CAN\_BUSY when the write can't be performed re-entrant. (example: write to different hardware TX Handles allowed,

The function CanIf\_Transmit is re-entrant. Therefore the function Can\_Write needs to

In case of CAN\_BUSY the CanIf module queues that request. (same behavior as if

Can\_EnableCanInterrupts and Can\_DisableCanInterrupts may be called inside re-

The CAN main functions (i.e. Can\_MainFunction\_Read) shall not be interrupted by

Hardware-based timestamping, if supported by the CAN controller, can be used e.g. to enhance the precision of a synchronized time-base on CAN. The following CAN driver APIs are provided, if hardware-based timestamping is supported:

entrant functions. Therefore these functions also need to be reentrant. All other services don't need to be implemented as reentrant functions.

<span id="page-50-1"></span>themselves. Therefore these CAN main functions are not reentrant.

functions (Can\_MainFunction\_xxx). Also the polled events are notified by the

For further details see also description of the CAN main functions

A routine must satisfy the following conditions to be reentrant:

It does not use the hardware in a non-atomic way.

be implemented thread-safe (for example by using mutexes):

specific instance of the function. It does not call non-reentrant functions.

write to same TX Handles not allowed)

**7.10 Hardware Timestamping**

Can\_GetCurrentTime

Can\_EnableEgressTimeStamp

 Can\_GetEgressTimeStamp Can\_GetIngressTimeStamp

all hardware objects are busy).

context was the ISR.

CanIf\_Transmit.

<span id="page-50-0"></span>Can\_MainFunction\_Wakeup.

**7.9 Reentrancy issues**

52 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Those APIs need to be enabled by the configuration parameter

provide 32-bit time-stamp registers and a 32-bit counter.

The hardware-based timestamping function of a CAN controller shall provide a free-running counter that is used to take the timestamps of CAN message reception and transmission. A free-running counter is a counter that counts up and overflows to zero after reaching its specified maximum value. It is specified in

the CiA 603 standard that the free-running counter counts clock cycles; the resolution shall be at least 1 µs and at most 1 ns. It is highly recommended to

CAN frame is considered valid. Details are given in the CiA 603 standard.

Section 7.11 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_Can\_00104]** ⌈ The Can module shall be able to detect the following errors and exceptions depending on its configuration (default/production)⌋ (SRS\_BSW\_00337,

*Type of error Related error code Error value*

API Service called with wrong parameter CAN\_E\_PARAM\_POINTER 0x01

API Service called with wrong parameter CAN\_E\_PARAM\_HANDLE 0x02

API Service called with wrong parameter CAN\_E\_PARAM\_DATA\_LENGTH 0x03

API Service called with wrong parameter CAN\_E\_PARAM\_CONTROLLER 0x04

API Service used without initialization CAN\_E\_UNINIT 0x05

Invalid transition for the current mode CAN\_E\_TRANSITION 0x06

Parameter Baudrate has an invalid value CAN\_E\_PARAM\_BAUDRATE 0x07

Invalid configuration set selection CAN\_E\_INIT\_FAILED 0x09

The timestamp for transmitted and received CAN messages is captured when the

CanGlobalTimeSupport.

<span id="page-51-0"></span>**7.11Error classification**

may occur in BSW modules.

**7.11.1 Development Errors**

**[SWS\_Can\_91019]**⌈

the respective subsections below.

<span id="page-51-1"></span>SRS\_BSW\_00385, SRS\_BSW\_00331)

53 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

API service called with invalid PDU ID CAN\_E\_PARAM\_LPDU 0x0A

*Type of error Related error code Error value*

**[SWS\_Can\_00026]** ⌈ The Can module shall indicate errors that are caused by erroneous usage of the Can module API. This covers API parameter checks and call

**[SWS\_Can\_00091]** ⌈ After return of the DET the Can module's function that raised

**[SWS\_Can\_00089]** ⌈ The Can module's environment shall indicate development errors only in the return values of a function of the Can module when DET is switched on and the function provides a return value. The returned value is

sequence errors. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00323, SRS\_SPAL\_00157)

the development error shall return immediately.⌋ (SRS\_SPAL\_12448)

<span id="page-52-1"></span>E\_NOT\_OK. ⌋ (SRS\_BSW\_00369, SRS\_BSW\_00386, SRS\_SPAL\_12448)

Received CAN message is lost CAN\_E\_DATALOST 0x01

<span id="page-52-0"></span>⌋()

⌋()

**7.11.2 Runtime Errors**

**[SWS\_Can\_91020]**⌈

**7.11.3 Transient Faults**

<span id="page-52-2"></span>There are no transient faults.

**7.11.4 Production Errors**

<span id="page-52-3"></span>There are no productions errors.

**7.11.5 Extended Production Errors**

There are no extended production errors.

54 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

CAN\_BUSY is reported via return value of the function Can\_Write. The CanIf module reacts according the sequence diagrams specified for the CanIf module.E\_NOT\_OK is reported via return value in case of a wakeup during transition to sleep mode.Bus-

For performance reasons some CAN controllers allow to use a Flexible Data-Rate feature called CAN FD (see "CAN with Flexible Data-Rate" specification). Indicated during the arbitration phase it is possible to switch to a higher baud rate during payload and CRC. This second baud rate has to be configured by extending CanControllerBaudrateConfig with CanControllerFdBaudrateConfig. If a baud rate is active which has a CAN FD configuration (see CanControllerFdBaudrateConfig) the CAN FD feature is enabled for this controller. The specified second baud rate is needed to support reception of CAN FD frames with bit rate switch (BRS). Whether the second baudrate is used for transmission or not depends on configuration parameter CanControllerTxBitRateSwitch (see CanControllerFdBaudrateConfig).

However, there may be cases where conventional CAN 2.0 messages need to be transmitted in networks supporting CAN-FD messages for example to facilitate CAN selective wakeup. In these cases it is necessary to support transmitting interleaved conventional CAN messages with CAN-FD messages. This can be achieved on frame level by using the two most significant bits of the CanId (see Can\_IdType, SWS\_Can\_00416) passed during Can\_Write to indicate which kind of frame shall be

CAN FD also supports an extended payload which allows the transmission of up to

CanControllerFdBaudrateConfig). Therefore, if the CAN Controller is in CAN FD mode (valid CanControllerFdBaudrateConfig) and the CAN FD flag is set in CanId passed to Can\_Write(), CanDrv supports the transmission of PDUs with a length up to 64 bytes. If there is a request to transmit a CAN FD frame and the CAN Controller is not in CAN FD mode (no CanControllerFdBaudrateConfig) the frame is sent as

CAN/CAN-FD are proven in use, affordable and well distributed communication protocols with the respective communication stacks already specified within

bandwidth to cope with the complexity of modern E/E architectures. Having a

Within the automotive industry there is a constant trend to increase communication

lowcost, robust bus system that also follows this trend is clearly seen as a beneficial addition to the AUTOSAR standard. Therefore, CAN XL is introduced [\(see \[23\],](#page-19-4)[\[24\]\)](#page-19-5).

64 bytes. This feature also depends on the CAN FD configuration (see

<span id="page-53-2"></span>conventional CAN frame as long as the PDU length <= 8 bytes.

<span id="page-53-1"></span>off and Wake-up events are forwarded via notification callback functions.

<span id="page-53-0"></span>**7.11.6 Return Value**

**7.12 CAN FD Support**

**7.13CAN XL Extension**

AUTOSAR.

used.

55 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

The goal is that CAN XL will help bridge the gap between current CAN

addition, a payload up to 2048 bytes is possible.

CAN FD Frames without any changes.

<span id="page-54-0"></span>**7.14Reporting of CAN Error Types**

of new properties.

implementation.

**[SWS\_Can\_91022]**⌈

**[SWS\_Can\_91024]**⌈

**[SWS\_Can\_91023]**⌈

⌋(RS\_Ids\_00810)

⌋(RS\_Ids\_00810)

implementations and current 100 Mbit Ethernet solutions. On the same network segment, both CAN 2.0/FD/XL and Ethernet traffic can coexist. Baudrate is not fixed

CAN XL has a minimal impact on existing AUTOSAR Modules but still brings benefit

Using the newly introduced CAN XL Driver it is still possible to send CAN 2.0 and

As CAN XL Driver is implemented as an extension for the existing CAN Driver (with

The CAN XL Driver is an extension of CAN Driver and introduces an additional API to support CAN XL Frames and Ethernet communication [\(see \[18\]](#page-19-6) for further details).

If the CanEnableSecurityEventReporting=true and CanDrv detects a CanErrorType in the range of 0x1-0xB, then CanDrv shall call CanIf\_ErrorNotification with the

If no of the predefined Can\_ErrorType values matches to the error provided by the

If the CanEnableSecurityEventReporting=true and CanDrv detects a transition to error state passive, then CanDrv shall call CanIf\_ControllerErrorStatePassive with

ControllerId and the CanError as parameters.⌋(RS\_Ids\_00810)

CAN hardware, the CAN driver shall not report the error to the CanIf.

the ControllerId and the values for the Rx and Tx error counters.

new document [\[18\]\)](#page-19-6), non CAN XL hardware will still use basic CAN Driver

to 10 Mbit like at 10BASE-T1S but can be adjusted flexible up to 20 Mbit/s. In

56 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

The prefix of the function names may be changed in an implementation with several

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

Os.h StatusType

Os.h TickRefType

Rte\_Os\_Type.h CounterType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Os.h TickType

ComStack\_Types.h PduLengthType

In this chapter all types included from the following modules are listed:

EcuM EcuM.h EcuM\_WakeupSourceType

Icu Icu.h Icu\_ChannelType

*Module Header File Imported Type*

<span id="page-55-0"></span>**8 API specification**

**8.1 Imported types** 

**[SWS\_Can\_00222]**⌈

ComStack\_Types

Os

Std

⌋()

<span id="page-55-1"></span>Can modules as described in [\[SWS\\_Can\\_00284\]](#page-32-2).

57 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

This is the type of the external data structure containing the overall initialization data for the CAN driver and SFR settings affecting all controllers. Furthermore it contains pointers to controller configuration structures. The contents of the initialization data

<span id="page-56-0"></span>**8.2 Type definitions**

<span id="page-56-1"></span>**8.2.1 Can\_ConfigType**

*Name* Can\_ConfigType

structure are CAN hardware specific.

*Type* PduIdType

*Comment* --

*Type* uint8

*Type* Can\_IdType

*Comment* --

*Comment* --

*Comment* --

*Type* uint8\*

**[SWS\_Can\_00413]**⌈

*Kind* Structure

*via* Can.h

<span id="page-56-2"></span>**8.2.2 Can\_PduType**

**[SWS\_Can\_00415]**⌈

*Kind* Structure

*Name* Can\_PduType

swPduHandle

length

id

sdu

*Description*

*Available* 

*Elements*

58 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Description* This type unites PduId (swPduHandle), SduLength (length), SduData (sdu), and Can

Standard32Bit 0..0x400007FF 0..0x400007FF

Extended32Bit 0..0xDFFFFFFF 0..0xDFFFFFFF

Represents the Identifier of an L-PDU. The two most significant bits specify the frame type: 00 CAN message with Standard CAN ID 01 CAN FD frame with Standard CAN ID 10 CAN message with Extended CAN ID 11 CAN FD frame with Extended CAN ID

Id (id) for any CAN L-SDU.

*via* Can\_GeneralTypes.h

*Available* 

<span id="page-57-0"></span>**8.2.3 Can\_IdType**

**[SWS\_Can\_00416]**⌈

*Kind* Type

*from* uint32

*Derived* 

*Range*

*Description*

*Available* 

<span id="page-57-1"></span>⌋()

*Variation* --

*via* Can\_GeneralTypes.h

**8.2.4 Can\_HwHandleType**

*Name* Can\_HwHandleType

*Basetype Variation*

*Range* Standard 0..0x0FF 0..0x0FF

uint16 --

uint8 --

**[SWS\_Can\_00429]**⌈

*Kind* Type

*Derived from*

*Name* Can\_IdType

59 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

object was available

BUSY 0x02 transmit request could not be processed because no transmit

Extended 0..0xFFFF 0..0xFFFF

*Description* Represents the hardware object handles of a CAN hardware unit. For CAN hardware

units with more than 255 HW objects use extended range.

*Comment* Standard/Extended CAN ID of CAN L-PDU

*Comment* ID of the corresponding Hardware Object Range

*Comment* ControllerId provided by CanIf clearly identify the corresponding

This type defines a data structure which clearly provides an Hardware Object Handle including its corresponding CAN Controller and therefore CanDrv as well as the

*Available* 

*Elements*

*Description*

*Available* 

**[SWS\_Can\_00039]**⌈

*Range* CAN\_

<span id="page-58-1"></span>⌋()

<span id="page-58-0"></span>⌋()

*via* Can\_GeneralTypes.h

**8.2.5 Can\_HwType**

**[SWS\_CAN\_00496]**⌈

*Kind* Structure

*Name* Can\_HwType

CanId

Hoh

ControllerId

specific CanId.

**8.2.6 Extension to Std\_ReturnType**

*via* Can\_GeneralTypes.h

*Type* uint8

*Type* Can\_IdType

*Type* Can\_HwHandleType

controller

60 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Description* States that are used by the several ControllerMode functions.

CAN\_CS\_UNINIT 0x00 CAN controller state UNINIT.

CAN\_CS\_STARTED 0x01 CAN controller state STARTED.

CAN\_CS\_STOPPED 0x02 CAN controller state STOPPED.

CAN\_CS\_SLEEP 0x03 CAN controller state SLEEP.

*Description* Overlayed return value of Std\_ReturnType for CAN driver API Can\_Write()

ACTIVE -- The CAN controller takes fully part in communication.

communication.

does not send active error frames.

The CAN controller does not take part in

The CAN controller takes part in communication, but

*Available* 

*Range*

*Available* 

⌋()

*Range*

*via* Can\_GeneralTypes.h

<span id="page-59-0"></span>**8.2.7 Can\_ErrorStateType**

*Name* Can\_ErrorStateType

CAN\_ERRORSTATE\_

CAN\_ERRORSTATE\_ PASSIVE --

CAN\_ERRORSTATE\_ BUSOFF --

*Description* Error states of a CAN controller.

*via* Can\_GeneralTypes.h

<span id="page-59-1"></span>**8.2.8 Can\_ControllerStateType**

*Kind* Enumeration

*Name* Can\_ControllerStateType

*Available via* Can\_GeneralTypes.h

**[SWS\_Can\_91013]**⌈

⌋(SRS\_BSW\_00331)

**[SWS\_Can\_91003]**⌈

*Kind* Enumeration

61 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

LOCK 0xB Bus lock (Bus is stuck to dominant level)

able to report. That means not all CAN HW will be able to support the complete set.

*Description* The enumeration represents a superset of CAN Error Types which typical CAN HW is

MONITORING1 0x01 A 0 was transmitted and a 1 was read back

MONITORING0 0x02 A 1 was transmitted and a 0 was read back

CHECK\_ACK\_FAILED 0x04 Acknowledgement check failed

ARBITRATION\_LOST 0x06 The sender lost in arbitration.

DELIMITER 0x05 Acknowledgement delimiter check failed

full.

MONITORING0

The HW reports a CAN bit error but cannot report

CAN overload detected via an overload frame. Indicates that the receive buffers of a receiver are

0x08 Violations of the fixed frame format

0x09 Stuffing bits not as expected

distinguish between CAN\_ERROR\_BIT\_ MONITORING1 and CAN\_ERROR\_BIT\_

<span id="page-60-0"></span>⌋()

*Range*

*Available* 

**8.2.9 Can\_ErrorType**

*Name* Can\_ErrorType

CAN\_ERROR\_BIT\_

CAN\_ERROR\_BIT\_

CAN\_ERROR\_

CAN\_ERROR\_

CAN\_ERROR\_

CAN\_ERROR\_ CHECK\_FORM\_

CAN\_ERROR\_ CHECK\_STUFFING\_

CAN\_ERROR\_

CAN\_ERROR\_BUS\_

FAILED

FAILED

*via* Can\_GeneralTypes.h

CAN\_ERROR\_ACK\_

CAN\_ERROR\_BIT 0x03

OVERLOAD 0x07

CHECK\_CRC\_FAILED 0xA CRC failed

*Kind* Enumeration

**[SWS\_Can\_91021]**⌈

62 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-61-0"></span>⌋()

**8.2.10 Can\_TimeStampType**

**[SWS\_CAN\_91029]**{DRAFT} ⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

⌋(SRS\_Can\_01181)

<span id="page-61-3"></span>**8.3.1.1 Can\_Init**

**[SWS\_Can\_00223]**⌈

*Name* Can\_TimeStampType (draft)

nanoseconds

seconds

999.999.999 ns **Tags:** atp.Status=draft

*via* Can\_GeneralTypes.h

<span id="page-61-1"></span>**8.3 Function definitions**

*Service Name* Can\_Init

*Syntax* void Can\_Init (

*Type* uint32

*Type* uint32

<span id="page-61-2"></span>This is a list of functions provided for upper layer modules.

**8.3.1 Services affecting the complete hardware unit**

*Comment* Nanoseconds part of the time

*Comment* Seconds part of the time

Variables of this type are used to express time stamps based on relative time. Value range: \* Seconds: 0 .. 4.294.967.295 s (circa 136 years) \* Nanoseconds: 0 ..

const Can\_ConfigType\* Config

)

*Parameters (in)* Config Pointer to driver configuration.

*Description* This function initializes the module.

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Can.h

state CAN\_UNINIT.⌋ ()

⌋(SRS\_BSW\_00358, SRS\_BSW\_00414)

<span id="page-62-0"></span>controllers are not in state UNINIT.⌋ ()

*Service Name* Can\_GetVersionInfo

)

**8.3.1.2 Can\_GetVersionInfo**

**[SWS\_Can\_00224]**⌈

*Service ID [hex]* 0x07

*Parameters (in)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

63 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Symbolic names of the available configuration sets are provided by the configuration

<span id="page-62-1"></span>**[SWS\_Can\_00174]** ⌈ If development error detection for the Can module is enabled: The function Can\_Init shall raise the error CAN\_E\_TRANSITION if the driver is not in

<span id="page-62-2"></span>**[SWS\_Can\_00408]** ⌈ If development error detection for the Can module is enabled:

The function Can\_Init shall raise the error CAN\_E\_TRANSITION if the CAN

void Can\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

description of the Can module. See chapter [10](#page-90-0) about configuration description.

64 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

⌋**(SRS\_Can\_01166, SRS\_BSW\_00336)**

**Note:** General behavior and constraints on de-initialization functions are specified by [SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232], [SWS\_BSW\_00233]

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Can\_00177]** ⌈ If development error detection for the Can module is enabled: The function Can\_GetVersionInfo shall raise the error CAN\_E\_PARAM\_POINTER if

void Can\_DeInit (

void

)

*Description* This function de-initializes the module.

*Description* This function returns the version information of this module.

*Parameters (inout)* None

*Return value* None

*Available via* Can.h

<span id="page-63-0"></span>**8.3.1.3 Can\_DeInit**

**[SWS\_Can\_91002]**⌈

*Syntax*

the parameter versionInfo is a null pointer.⌋ ()

*Service Name* Can\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x10

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Can.h

65 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Description* This service shall set the baud rate configuration of the CAN controller. Depending on necessary baud rate modifications the controller might have to reset.

**Caveat:** Caller of the Can\_DeInit function has to be sure no CAN controller is in the

**[SWS\_Can\_91011]** ⌈ If development error detection for the Can module is enabled: The function Can\_DeInit shall raise the error CAN\_E\_TRANSITION if the driver is not

**[SWS\_Can\_91012]** ⌈ If development error detection for the Can module is enabled: The function Can\_DeInit shall raise the error CAN\_E\_TRANSITION if any of the CAN

state STARTED

<span id="page-64-1"></span>**8.3.2.1 Can\_SetBaudrate**

*Service Name* Can\_SetBaudrate

)

ID

*Return value* Std\_ReturnType

**[SWS\_CAN\_00491]**⌈

*[hex]* 0x0f

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Can.h

*(in)*

⌋()

in state CAN\_READY.⌋ (SRS\_BSW\_00369)

<span id="page-64-0"></span>controllers is in state STARTED.⌋ (SRS\_BSW\_00369)

**8.3.2 Services affecting one single CAN Controller**

uint8 Controller,

BaudRateConfig

Std\_ReturnType Can\_SetBaudrate (

*Reentrancy* Reentrant for different Controllers. Non reentrant for the same Controller.

started

Controller CAN controller, whose baud rate shall be set

BaudRateConfigID)

references a baud rate configuration by ID (see CanController

E\_OK: Service request accepted, setting of (new) baud rate

E\_NOT\_OK: Service request not accepted

uint16 BaudRateConfigID

66 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Controller CAN controller for which the status shall be changed

Transition Transition value to request new CAN controller state

There might be several baud rate configurations available. The function Can\_SetBaudrate can be used to switch between different configurations. Depending on the old and new baud rate configuration only a subset of

If the call of Can\_SetBaudrate will cause a re-initialization of the CAN

The CAN controller is in state STOPPED after (re-)initialization (see

and return E\_NOT\_OK if the parameter Controller is out of range.⌋ ()

<span id="page-65-0"></span>re-initialization of the CAN Controller E\_NO\_OK shall be returned.⌋ ()

uint8 Controller,

called (see SWS\_Can\_00256 and SWS\_Can\_00260).

E\_NOT\_OK if the driver is not yet initialized.⌋ ()

**8.3.2.2 Can\_SetControllerMode**

*Service Name* Can\_SetControllerMode

)

**[SWS\_Can\_00230]**⌈

*Service ID [hex]* 0x03

*Parameters (in)*

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

Controller might be avoidable.

SWS\_Can\_00259).

parameters may be changed during runtime and a re-initialization of the CAN

Controller the CAN controller must be in state STOPPED when this function is

**[SWS\_Can\_00492]** ⌈ If development error detection for the Can module is enabled: The function Can\_SetBaudrate shall raise the error CAN\_E\_UNINIT and return

**[SWS\_Can\_00493]** ⌈ If development error detection for the Can module is enabled: The function Can\_SetBaudrate shall raise the error CAN\_E\_PARAM\_BAUDRATE and return E\_NOT\_OK if the parameter BaudRateConfigID has an invalid value.⌋ ()

**[SWS\_Can\_00494]** ⌈ If development error detection for the Can module is enabled the function Can\_SetBaudrate shall raise the error CAN\_E\_PARAM\_CONTROLLER

**[SWS\_Can\_00500]** ⌈ If the requested baud rate change can not performed without a

Std\_ReturnType Can\_SetControllerMode (

Can\_ControllerStateType Transition

67 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

E\_OK: request accepted

*Description* This function performs software triggered state transitions of the CAN controller

**[SWS\_Can\_00017]** ⌈ The function Can\_SetControllerMode shall perform software

**[SWS\_Can\_00384]** ⌈ Each time the CAN controller state machine is triggered with the state transition value CAN\_CS\_STARTED, the function Can\_SetControllerMode

Refer to [SWS\\_Can\\_00048](#page-41-1) for the case of a wakeup event from CAN bus occurred

**[SWS\_Can\_00294]** ⌈ The function Can\_SetControllerMode shall disable the wake-up

**[SWS\_Can\_00196]** ⌈ The function Can\_SetControllerMode shall enable interrupts

**[SWS\_Can\_00425]** ⌈ Enabling of CAN interrupts shall not be executed, when CAN interrupts have been disabled by function Can\_DisableControllerInterrupts.⌋ ()

**[SWS\_Can\_00197]** ⌈ The function Can\_SetControllerMode shall disable interrupts

**[SWS\_Can\_00426]** ⌈ Disabling of CAN interrupts shall not be executed, when CAN

**[SWS\_Can\_00198]** ⌈ If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_SetControllerMode shall raise

interrupts have been disabled by function Can\_DisableControllerInterrupts.⌋ ()

development error CAN\_E\_UNINIT and return E\_NOT\_OK.⌋ ()

shall re-initialize the CAN controller with the same controller configuration set

triggered state transitions of the CAN controller State machine. See also

[SRS\_SPAL\_12169]⌋ (SRS\_SPAL\_12169, SRS\_Can\_01053)

previously used by functions Can\_SetBaudrate or Can\_Init.⌋ ()

occurred

E\_NOT\_OK: request not accepted, a development error

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Can.h

during sleep transition.

*Return value* Std\_ReturnType

State machine.

interrupt, while checking the wake-up status. ⌋ ()

that are needed in the new state. ⌋ ()

that are not allowed in the new state. ⌋ ()

68 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-67-2"></span>**[SWS\_Can\_00202]** ⌈ When Can\_DisableControllerInterrupts has been called several times, Can\_EnableControllerInterrupts must be called as many times before the

**[SWS\_Can\_00049]** ⌈ The function Can\_DisableControllerInterrupts shall access the

CAN controller registers to disable all interrupts for that CAN controller only, if

interrupts for that CAN Controller are enabled. ⌋ (SRS\_Can\_01043)

**[SWS\_Can\_00199]** ⌈ If development error detection for the Can module is enabled: if the parameter Controller is out of range, the function Can\_SetControllerMode

<span id="page-67-1"></span>**[SWS\_Can\_00200]** ⌈ If development error detection for the Can module is enabled: if an invalid transition has been requested, the function Can\_SetControllerMode shall

void Can\_DisableControllerInterrupts (

*Parameters (in)* Controller CAN controller for which interrupts shall be disabled.

*Description* This function disables all interrupts for this CAN controller.

shall raise development error CAN\_E\_PARAM\_CONTROLLER and return

raise the error CAN\_E\_TRANSITION and return E\_NOT\_OK.⌋ ()

uint8 Controller

<span id="page-67-0"></span>**8.3.2.3 Can\_DisableControllerInterrupts**

*Service Name* Can\_DisableControllerInterrupts

)

E\_NOT\_OK.⌋ ()

**[SWS\_Can\_00231]**⌈

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Can.h

interrupts are re-enabled.⌋ ()

Implementation note:

⌋**(SRS\_BSW\_00312)**

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

69 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

The function Can\_DisableControllerInterrupts can increase a counter on every

before the interrupts will be enabled (incremental disable).

modify the interrupt enable bit, but also a software flag.

interrupt enable state can be restored.⌋ ()

Implementation example:

modify the software flags.

the driver not yet initialized.⌋ ()

**8.3.2.4 Can\_EnableControllerInterrupts**

*Service Name* Can\_EnableControllerInterrupts

)

correct interrupts.

**[SWS\_Can\_00232]**⌈

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Can.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

execution that indicates how many Can\_EnableControllerInterrupts need to be called

**[SWS\_Can\_00204]** ⌈ The Can module shall track all individual enabling and disabling of interrupts in other functions (i.e. Can\_SetControllerMode) , so that the correct

• in 'interrupts enabled mode': For each interrupt state change does not only

• Can\_DisableControllerInterrupts and Can\_EnableControllerInterrupts do not

**[SWS\_Can\_00205]** ⌈ If development error detection for the Can module is enabled: The function Can\_DisableControllerInterrupts shall raise the error CAN\_E\_UNINIT if

**[SWS\_Can\_00206]** ⌈ If development error detection for the Can module is enabled:

<span id="page-68-0"></span>CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋ ()

void Can\_EnableControllerInterrupts (

*Parameters (in)* Controller CAN controller for which interrupts shall be re-enabled

• Can\_EnableControllerInterrupts reads the software flags to re-enable the

• in 'interrupts disabled mode': only the software flag is modified.

The function Can\_DisableControllerInterrupts shall raise the error

uint8 Controller

*Description* This function enables all allowed interrupts.

70 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Description* This function checks if a wakeup has occurred for the given controller.

E\_NOT\_OK: API call has not been accepted

**[SWS\_Can\_00050]** ⌈ The function Can\_EnableControllerInterrupts shall enable all

**[SWS\_Can\_00208]** ⌈ The function Can\_EnableControllerInterrupts shall perform no

**[SWS\_Can\_00209]** ⌈ If development error detection for the Can module is enabled: The function Can\_EnableControllerInterrupts shall raise the error CAN\_E\_UNINIT if

**[SWS\_Can\_00210]** ⌈ If development error detection for the Can module is enabled:

<span id="page-69-0"></span>CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋ ()

Std\_ReturnType Can\_CheckWakeup (

*Parameters (in)* Controller Controller to be checked for a wakeup.

*Return value* Std\_ReturnType E\_OK: API call has been accepted

action when Can\_DisableControllerInterrupts has not been called before.⌋ () See also implementation example for Can\_DisableControllerInterrupts.

interrupts that must be enabled according the current software status.⌋

The function Can\_EnableControllerInterrupts shall raise the error

uint8 Controller

⌋**(SRS\_BSW\_00312)**

(SRS\_Can\_01043)

[SWS\\_Can\\_00202](#page-67-2) applies to this function.

the driver not yet initialized.⌋ ()

**8.3.2.5 Can\_CheckWakeup**

*Service Name* Can\_CheckWakeup

)

**[SWS\_Can\_00360]**⌈

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Can.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

71 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_91005]** ⌈ If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_GetControllerErrorState shall raise development error CAN\_E\_UNINIT and return E\_NOT\_OK.⌋ (SRS\_BSW\_00406,

**[SWS\_Can\_00361]** ⌈ The function Can\_CheckWakeup shall check if the requested CAN controller has detected a wakeup. If a wakeup event was successfully detected,

**[SWS\_Can\_00362]** ⌈ If development error detection for the Can module is enabled: The function Can\_CheckWakeup shall raise the error CAN\_E\_UNINIT if the driver is

**[SWS\_Can\_00363]** ⌈ If development error detection for the Can module is enabled:

<span id="page-70-0"></span>CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋ ()

Std\_ReturnType Can\_GetControllerErrorState (

Can\_ErrorStateType\* ErrorStatePtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*(out)* ErrorStatePtr Pointer to a memory location, where the error state of the CAN controller will be stored.

*Description* This service obtains the error state of the CAN controller.

controller, which is requested for ErrorState.

E\_OK: Error state request has been accepted.

E\_NOT\_OK: Error state request has not been accepted.

reporting shall be done to EcuM via API EcuM\_SetWakeupEvent.⌋ ()

The function Can\_CheckWakeup shall raise the error

uint8 ControllerId,

*Reentrancy* Non Reentrant for the same ControllerId

**8.3.2.6 Can\_GetControllerErrorState**

*Service Name* Can\_GetControllerErrorState

)

not yet initialized.⌋ ()

**[SWS\_Can\_91004]**⌈

*Service ID [hex]* 0x11

*(inout)* None

*Return value* Std\_Return-

*Available via* Can.h

SRS\_BSW\_00416)

Type

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

72 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Description* This service reports about the current status of the requested CAN controller.

**[SWS\_Can\_91006]** ⌈ If development error detection for the Can module is enabled: if the parameter ControllerId is out of range, the function Can\_GetControllerErrorState

[**SWS\_Can\_91007]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_91008]** ⌈ When the API Can\_GetControllerErrorState() is called with Controller Id as input parameter then Can driver shall read the error state register of Can Controller and shall return the error status to upper layer.⌋ (SRS\_Can\_01167)

Std\_ReturnType Can\_GetControllerMode (

*Parameters (in)* Controller CAN controller for which the status shall be requested.

accepted.

Can\_ControllerStateType\* ControllerModePtr

CAN controller will be stored.

Pointer to a memory location, where the current mode of the

E\_OK: Controller mode request has been accepted. E\_NOT\_OK: Controller mode request has not been

shall raise development error CAN\_E\_PARAM\_CONTROLLER and return

CAN\_E\_PARAM\_POINTER and return E\_NOT\_OK.⌋ (SRS\_BSW\_00323)

the parameter ErrorStatePtr is a null pointer, the function Can\_GetControllerErrorState shall raise development error

uint8 Controller,

E\_NOT\_OK.⌋ (SRS\_BSW\_00323)

<span id="page-71-0"></span>**8.3.2.7 Can\_GetControllerMode**

*Service Name* Can\_GetControllerMode

)

ControllerMode

Ptr

Type

**[SWS\_Can\_91014]**⌈

*Service ID [hex]* 0x12

*(inout)* None

*Return value* Std\_Return-

*Available via* Can.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

73 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Pointer to a memory location, where the current Rx error

E\_NOT\_OK: Wrong ControllerId, or Rx error counter not

counter of the CAN controller will be stored.

E\_OK: Rx error counter available.

[**SWS\_Can\_91015]** ⌈ The service Can\_GetControllerMode shall return the mode of

[**SWS\_Can\_91016]** ⌈ If development error detection for the Can module is enabled: The function Can\_GetControllerMode shall raise the error CAN\_E\_UNINIT and

[**SWS\_Can\_91017]** ⌈ If parameter Controller of Can\_GetControllerMode() has an

[**SWS\_Can\_91018]** ⌈ If parameter ControllerModePtr of Can\_GetControllerMode()

Std\_ReturnType Can\_GetControllerRxErrorCounter (

*(in)* ControllerId CAN controller, whose current Rx error counter shall be

acquired.

available.

CAN\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET. ⌋

the requested CAN controller. ⌋

E\_NOT\_OK if the driver is not yet initialized.⌋ (

**8.3.2.8 Can\_GetControllerRxErrorCounter**

*Name* Can\_GetControllerRxErrorCounter

uint8 ControllerId, uint8\* RxErrorCounterPtr

*Reentrancy* Non Reentrant for the same ControllerId

RxErrorCounter

Ptr

*Return value* Std\_ReturnType

invalid value, the CanDrv shall report development error code

has an null pointer, the CanDrv shall report development error code CAN\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET. ⌋

SRS\_BSW\_00406,SRS\_BSW\_00416)

return

(SRS\_BSW\_00323)

<span id="page-72-0"></span>(SRS\_BSW\_00323)

**[SWS\_Can\_00511]**⌈

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*[hex]* 0x30

Returns the Rx error counter for a CAN controller. This value might not be available

Please note that the value of the counter might not be correct at the moment the API

for all CAN controllers, in which case E\_NOT\_OK would be returned.

**[SWS\_Can\_00512]** ⌈ If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_GetControllerRxErrorCounter shall

**[SWS\_Can\_00513]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_00514]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_00515]** ⌈ When the API Can\_GetControllerRxErrorCounter is called with Controller Id as input parameter then Can driver shall read the Rx error counter register of Can Controller and shall return the Rx error count to upper layer.⌋

CAN\_E\_PARAM\_CONTROLLER and return E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

CAN\_E\_PARAM\_POINTER and return E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

raise development error CAN\_E\_UNINIT and return E\_NOT\_OK. ⌋

Can\_GetControllerRxErrorCounter shall raise development error

the parameter RxErrorCounterPtr is a null pointer, the function Can\_GetControllerRxErrorCounter shall raise development error

the parameter ControllerId is out of range, the function

<span id="page-73-0"></span>**8.3.2.9 Can\_GetControllerTxErrorCounter**

*Name* Can\_GetControllerTxErrorCounter

uint8 ControllerId, uint8\* TxErrorCounterPtr

returns it, because the Rx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus

74 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Std\_ReturnType Can\_GetControllerTxErrorCounter (

*Description*

⌋()

*Available via* Can.h

(SRS\_BSW\_00406)

(SRS\_Can\_01170)

**[SWS\_Can\_00516]**⌈

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x31

state.

Pointer to a memory location, where the current Tx error counter

E\_NOT\_OK: Wrong ControllerId, or Tx error counter not

75 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Reentrancy* Non Reentrant for the same ControllerId

TxErrorCounter

Ptr

state.

*Return value* Std\_ReturnType

*(in)* ControllerId CAN controller, whose current Tx error counter shall be

of the CAN controller will be stored.

E\_OK: Tx error counter available.

returns it, because the Tx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus

for all CAN controllers, in which case E\_NOT\_OK would be returned.

**[SWS\_Can\_00517]** ⌈ If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_GetControllerTxErrorCounter shall

**[SWS\_Can\_00518]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_00519]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_00520]** ⌈ When the API Can\_GetControllerTxErrorCounter is called with Controller Id as input parameter then Can driver shall read the Tx error counter register of Can Controller and shall return the Tx error count to upper layer. ⌋

CAN\_E\_PARAM\_CONTROLLER and return E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

CAN\_E\_PARAM\_POINTER and return E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

Returns the Tx error counter for a CAN controller. This value might not be available

Please note that the value of the counter might not be correct at the moment the API

acquired.

available.

raise development error CAN\_E\_UNINIT and return E\_NOT\_OK. ⌋

Can\_GetControllerTxErrorCounter shall raise development error

the parameter TxErrorCounterPtr is a null pointer, the function Can\_GetControllerTxErrorCounter shall raise development error

the parameter ControllerId is out of range, the function

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Available via* Can.h

(SRS\_BSW\_00406)

<span id="page-74-0"></span>(SRS\_Can\_01170)

**8.3.2.10 Can\_GetCurrentTime**

**[SWS\_CAN\_91026]**{DRAFT} ⌈

*(out)*

*(inout)* None

76 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Service Name* Can\_GetCurrentTime (draft)

)

HW

*Service ID [hex]* 0x32

*(inout)* None

*Available via* Can.h

error CAN\_E\_UNINIT. ⌋()

[SWS\_Can\_00521] {DRAFT} ⌈

[SWS\_CAN\_00522] {DRAFT} ⌈

[SWS\_Can\_00523] {DRAFT} ⌈

[SWS\_Can\_00524] {DRAFT} ⌈

error CAN\_E\_PARAM\_POINTER.⌋()

parameter: CanGlobalTimeSupport. ⌋()

error CAN\_E\_PARAM\_CONTROLLER. ⌋()

⌋(SRS\_Can\_01181)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_ReturnType Can\_GetCurrentTime (

Can\_TimeStampType\* timeStampPtr

*Parameters (in)* ControllerId Index of the addresses CAN controller.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter ControllerId for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre-compile time configurable On/Off by the configuration

timeStampPtr for being valid. If the check fails, the function shall raise the development

Can\_Init was previously called. If the check fails, the function shall raise the development

E\_NOT\_OK: failed

Returns a time value out of the HW registers according to the capability of the

Important Note: Can\_GetCurrentTime may be called within an exclusive area.

uint8 ControllerId,

*Parameters (out)* timeStampPtr current time stamp

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

*Syntax*

*Parameters* 

*Description*

77 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-76-0"></span>**8.3.2.11 Can\_EnableEgressTimeStamp**

*Name* Can\_EnableEgressTimeStamp (draft)

stamp.

**Tags:** atp.Status=draft

void Can\_EnableEgressTimeStamp (

information which HW-transmit handle shall be used for enabling the time

Note: This is the smallest granularity which can be added for enabling the

Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact,

that the message type is always "time stamped" by network design.

If development error detection is enabled: the function shall check that the service

[SWS\_Can\_00526] {DRAFT} ⌈ If development error detection for the Can module is enabled: The function Can\_Write shall raise the error CAN\_E\_PARAM\_HANDLE and shall return E\_NOT\_OK if the parameter Hth is not a configured Hardware Transmit

Can\_Init was previously called. If the check fails, the function shall raise the development

timestamp, at HTH level, without affecting the performance.

Activates egress time stamping on a dedicated HTH.

Can\_HwHandleType Hth

**[SWS\_CAN\_91025]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters (in)* Hth

*Parameters* 

*Parameters* 

*Description*

Handle.⌋ ()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Can.h

⌋(SRS\_Can\_01181)

[SWS\_Can\_00525] {DRAFT} ⌈

[SWS\_Can\_00527] {DRAFT} ⌈

error CAN\_E\_UNINIT. ⌋()

*[hex]* 0x33

78 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Can\_Init was previously called. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check that the service

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous controller initialization (Can\_Init). ⌋()

Std\_ReturnType Can\_GetEgressTimeStamp (

TxPduId L-PDU handle of CAN L-PDU for which the time stamp shall be

Hth HW-transmit handle for which the egress timestamp shall be

E\_NOT\_OK: failed to read time stamp.

Reads back the egress time stamp on a dedicated message object. It needs to be

Can\_TimeStampType\* timeStampPtr

returned.

retrieved

called within the TxConfirmation() function.

parameter: CanGlobalTimeSupport. ⌋()

<span id="page-77-0"></span>**8.3.2.12 Can\_GetEgressTimeStamp**

*Service Name* Can\_GetEgressTimeStamp (draft)

*Reentrancy* Non Reentrant for the same TxPduId.

*(out)* timeStampPtr current time stamp

**Tags:** atp.Status=draft

*Return value* Std\_ReturnType E\_OK: success

PduIdType TxPduId, Can\_HwHandleType Hth,

[SWS\_Can\_00528] {DRAFT} ⌈

**[SWS\_CAN\_91027]**{DRAFT} ⌈

)

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*Available via* Can.h

⌋(SRS\_Can\_01181)

[SWS\_Can\_00529] {DRAFT} ⌈

error CAN\_E\_UNINIT. ⌋()

*[hex]* 0x34

*Sync/Async* Synchronous

79 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

E\_NOT\_OK: failed to read time stamp.

*Parameters (in)* Hrh HW-receive handle for which the ingress timestamp shall be

[SWS\_Can\_00530] {DRAFT} ⌈

CAN\_E\_PARAM\_LPDU.⌋()

[SWS\_Can\_00532] {DRAFT} ⌈

[SWS\_Can\_00533] {DRAFT} ⌈

[SWS\_Can\_00534] ⌈

*Service ID [hex]* 0x35

*(inout)* None

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

error CAN\_E\_PARAM\_POINTER. ⌋()

parameter: CanGlobalTimeSupport. ⌋()

**8.3.2.13 Can\_GetIngressTimeStamp**

*Service Name* Can\_GetIngressTimeStamp (draft)

*(out)* timeStampPtr current time stamp

*Return value* Std\_ReturnType E\_OK: success

**[SWS\_CAN\_91028]**{DRAFT} ⌈

)

configured Hardware Transmit Handle.⌋ ()

If development error detection is enabled: the function shall check the parameter

TxPduId for being valid. If the check fails, the function shall raise the development error

[SWS\_Can\_00531] {DRAFT} ⌈ If development error detection for the Can module is

If development error detection is enabled: the function shall check the parameter

The function shall be pre-compile time configurable On/Off by the configuration

<span id="page-78-0"></span>Caveat: The function requires previous controller initialization (Can\_Init). ⌋()

Std\_ReturnType Can\_GetIngressTimeStamp (

Can\_TimeStampType\* timeStampPtr

*Reentrancy* Non Reentrant for the same Hrh, Reentrant for different Hrh

retrieved

Can\_HwHandleType Hrh,

CAN\_E\_PARAM\_HANDLE and shall return E\_NOT\_OK if the parameter Hth is not a

timeStampPtr for being valid. If the check fails, the function shall raise the development

enabled: The function Can\_GetEgressTimeStamp shall raise the error

Reads back the ingress time stamp on a dedicated message object. It needs to be

called within the RxIndication() function.

If development error detection is enabled: the function shall check that the service

[SWS\_Can\_00536] {DRAFT} ⌈ If development error detection for the Can module is

If development error detection is enabled: the function shall check the parameter

The function shall be pre-compile time configurable On/Off by the configuration

Caveat: The function requires previous controller initialization (Can\_Init). ⌋()

CAN\_E\_PARAM\_HANDLE and shall return E\_NOT\_OK if the parameter Hrh is not a

timeStampPtr for being valid. If the check fails, the function shall raise the development

enabled: The function Can\_GetIngressTimeStamp shall raise the error

Can\_Init was previously called. If the check fails, the function shall raise the development

**Tags:** atp.Status=draft

80 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Description*

*Available via* Can.h

error CAN\_E\_UNINIT.⌋()

[SWS\_Can\_00535] {DRAFT} ⌈

[SWS\_Can\_00537] {DRAFT} ⌈

error CAN\_E\_PARAM\_POINTER.⌋()

parameter: CanGlobalTimeSupport. ⌋()

<span id="page-79-0"></span>**8.3.3 Services affecting a Hardware Handle**

Std\_ReturnType Can\_Write ( Can\_HwHandleType Hth, const Can\_PduType\* PduInfo

[SWS\_Can\_00538] {DRAFT} ⌈

[SWS\_Can\_00539] {DRAFT} ⌈

<span id="page-79-1"></span>**8.3.3.1 Can\_Write**

**[SWS\_Can\_00233]**⌈

*[hex]* 0x06

*Syntax*

*Service ID* 

*Service Name* Can\_Write

)

configured Hardware Receive Handle.⌋ ()

⌋(SRS\_Can\_01181)

information which HW-transmit handle shall be used for transmit. Implicitly this is also the information about the controller to use because

CAN\_BUSY: No TX hardware buffer available or pre-emptive call of Can\_Write that can't be implemented re-entrant (see Can\_ReturnType)

the Hth numbers are unique inside one hardware unit.

PduInfo Pointer to SDU user memory, Data Length and Identifier.

E\_OK: Write command has been accepted E\_NOT\_OK: development error occurred

*Description* This function is called by CanIf to pass a CAN message to CanDrv for transmission.

The function Can\_Write first checks if the hardware transmit object that is identified

**[SWS\_Can\_00212]** ⌈ The function Can\_Write shall perform following actions if the

 The ID, Data Length and SDU are put in a format appropriate for the hardware (if necessary) and copied in the appropriate hardware registers/buffers.

by the HTH is free and if another Can\_Write is ongoing for the same HTH.

All necessary control operations to initiate the transmit are done

**[SWS\_Can\_00213]** ⌈ The function Can\_Write shall perform no actions if the hardware transmit object is busy with another transmit request for an L-PDU:

2. The function Can\_Write shall return CAN\_BUSY.⌋ (SRS\_Can\_01049).

**[SWS\_Can\_00214]** ⌈ The function Can\_Write shall return CAN\_BUSY if a

(i.e. a call with the same HTH).⌋ (SRS\_BSW\_00312, SRS\_Can\_01049)

The function returns with E\_OK⌋ (SRS\_Can\_01049)

81 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

preemptive call of Can\_Write has been issued, that could not be handled reentrant

1. The transmission of the other L-PDU shall not be cancelled and the function

*Sync/Async* Synchronous

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* Can.h

⌋**(SRS\_BSW\_00312)**

*(in)*

*Reentrancy* Reentrant (thread-safe)

Hth

Std\_- Return-Type

hardware transmit object is free:

The mutex for that HTH is set to 'signaled'

The mutex for that HTH is released

Can\_Write is left without any actions.

82 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00275]** ⌈ The function Can\_Write shall be non-blocking.⌋ ()

E\_NOT\_OK if the driver is not yet initialized.⌋ ()

CAN\_E\_PARAM\_DATA\_LENGTH:

If the length is more than 64 byte.

parameter PduInfo is a null pointer.⌋ ()

the call of CanIf\_TriggerTransmit().

mode (no CanControllerFdBaudrateConfig).

Handle.⌋ ()

**[SWS\_Can\_00216]** ⌈ If development error detection for the Can module is enabled:

**[SWS\_Can\_00217]** ⌈ If development error detection for the Can module is enabled: The function Can\_Write shall raise the error CAN\_E\_PARAM\_HANDLE and shall return E\_NOT\_OK if the parameter Hth is not a configured Hardware Transmit

If the length is more than 8 byte and the CAN controller is not in CAN FD

 If the length is more than 8 byte and the CAN controller is in CAN FD mode (valid CanControllerFdBaudrateConfig), but the CAN FD flag in

Can\_PduType->id is not set (refer Can\_IdType).⌋ ( SRS\_Can\_01005)

Can\_Write() shall raise CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the

(Can\_PduType.Can\_SduPtrType = NULL) if the trigger transmit API is enabled

**[SWS\_Can\_00504]** ⌈ If the trigger transmit API is enabled for the hardware object, Can\_Write() shall interpret a null pointer as SDU (Can\_PduType.Can\_SduPtrType = NULL) as request for using the trigger transmit interface. If so and the hardware object is free, Can\_Write() shall call CanIf\_TriggerTransmit() with the maximum size

Note: Using the message buffer size allows for late changes of the PDU size, e.g. if a container PDU receives another contained PDU between the call to Can\_Write() and

Can\_Write() shall raise CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the trigger transmit API is disabled for this hardware object (CanTriggerTransmitEnable =

**[SWS\_Can\_00505]** ⌈ If development error detection for CanDrv is enabled:

FALSE) and the SDU pointer inside PduInfo is a null pointer.⌋ ()

**[SWS\_Can\_00219]** ⌈ If development error detection for CanDrv is enabled:

**[SWS\_Can\_00503]** ⌈ Can\_Write() shall accept a null pointer as SDU

for this hardware object (CanTriggerTransmitEnable = TRUE).⌋ ()

of the message buffer to acquire the PDU's data.⌋ ()

The function Can\_Write shall raise the error CAN\_E\_UNINIT and shall return

**[SWS\_Can\_00218]** ⌈ The function Can\_Write shall return E\_NOT\_OK and if development error detection for the CAN module is enabled shall raise the error

83 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**[SWS\_Can\_00506]** ⌈ Can\_Write() shall return E\_NOT\_OK if the trigger transmit API

(CanIf\_TriggerTransmit()) returns E\_NOT\_OK.⌋ (SRS\_BSW\_00449,

unused bytes to the value of the corresponding CanFdPaddingValue (see

**[SWS\_Can\_00486]** ⌈ The CAN Frame has to be sent according to the two most significant bits of Can\_PduType->id. The CAN FD frame bit is only evaluated if CAN Controller is in CAN FD mode (valid CanControllerFdBaudrateConfig).⌋ ()

**[SWS\_Can\_00502]** ⌈ If PduInfo->SduLength does not match possible DLC values CanDrv shall use the next higher valid DLC for transmission with initialization of

This chapter lists all functions provided by the Can module to lower layer modules. The lower layer module of Can module is the SPI module. The SPI module, which is part of the MCAL, may used to exchange data between the microcontroller and an

The Can module does not provide callback functions. Only synchronous MCAL API

The AUTOSAR CAN module supports optional L-PDU callouts on every reception of a

uint8 Hrh,

)

Can\_IdType CanId, uint8 CanDataLegth, const uint8\* CanSduPtr

boolean <LPDU\_CalloutName> (

Hrh --

CanId --

CanDataLegth --

SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_Can\_01130)

<span id="page-82-0"></span>ECUC\_Can\_00485).⌋ ( SRS\_Can\_01160)

<span id="page-82-1"></span>may used to access external CAN controllers.

*Service Name* <LPDU\_CalloutName>

*Service ID [hex]* 0x20

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

**8.4 Call-back notifications**

external CAN controller.

**8.4.1 Call-out function**

**[SWS\_Can\_00443]**⌈

L-PDU.

*Syntax*

*Parameters (in)*

CanSduPtr --

*Return value* boolean --

where <LPDU\_CalloutName> has to be substituted with the concrete L-PDU callout

**[SWS\_Can\_00445]** ⌈ Can driver shall use the following APIs provided by Icu driver,

**[SWS\_Can\_00446]** ⌈ Icu\_EnableNotification shall be called when "external" Can

**[SWS\_Can\_00447]** ⌈ Icu\_DisableNotification shall be called when "external" Can

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

**[SWS\_Can\_00110]** ⌈ There is no requirement regarding the execution order of the

**[SWS\_Can\_00444]** ⌈ If the L-PDU callout returns false, the L-PDU shall not be

*Parameters (inout)* None

*Parameters (out)* None

*Description* --

<span id="page-83-0"></span>processed any further. ⌋ ()

⌋()

*Available via* Can\_Externals.h

name which is configurable, see ECUC\_Can\_00434.

**8.4.2 Enabling/Disabling wakeup notification**

Icu\_EnableNotification

**8.5 Scheduled functions**

**8.5.1.1 Can\_MainFunction\_Write**

**[SWS\_Can\_00225]**⌈

reentrant.

Icu\_DisableNotification⌋ ()

to enable and disable the wakeup event notification:

controllers have been transitioned to SLEEP state.⌋ ()

<span id="page-83-1"></span>controllers have been transitioned to STOPPED state.⌋ ()

<span id="page-83-2"></span>CAN main processing functions.⌋ (SRS\_BSW\_00428)

84 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

85 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Description* This function performs the polling of RX indications when CAN\_RX\_PROCESSING

*Service Name* Can\_MainFunction\_Write

)

void

of TX confirmation when CanTxProcessing

Can\_MainFunction\_Write() functions shall be

**8.5.1.2 Can\_MainFunction\_Read**

*Service Name* Can\_MainFunction\_Read

)

void

is set to POLLING.

**[SWS\_Can\_00226]**⌈

*[hex]* 0x08

*Available via* SchM\_Can.h

*Syntax*

*Service ID* 

<span id="page-84-0"></span>CanHardwareObject (see ECUC\_Can\_00438). ⌋ ()

void Can\_MainFunction\_Write (

PROCESSING is set to POLLING.

(SRS\_BSW\_00432, SRS\_BSW\_00373, SRS\_SPAL\_00157)

**[SWS\_Can\_00178]** ⌈ The Can module may implement the function

void Can\_MainFunction\_Read (

*Description* This function performs the polling of TX confirmation when CAN\_TX\_

**[SWS\_Can\_00031]** ⌈ The function Can\_MainFunction\_Write shall perform the polling

is set to POLLING or MIXED. In case of MIXED processing only the hardware objects for which CanHardwareObjectUsesPolling is set to TRUE shall be polled.⌋

Can\_MainFunction\_Write as empty define in case no polling at all is used.⌋ ()

**[SWS\_Can\_00441]** ⌈ If more than one main function period is configured by CanMainFunctionRWPeriods (see ECUC\_Can\_00437), the name of the

Can\_MainFunction\_Write\_<CanMainFunctionRWPeriods.ShortName>()

for each CanMainFunctionRWPeriods that is referenced by at least one TRANSMIT

*Syntax*

⌋()

*Service ID* 

*[hex]* 0x01

*Available via* SchM\_Can.h

86 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

*Description* This function performs the polling of bus-off events that are configured statically as

**[SWS\_Can\_00109]** ⌈ The function Can\_MainFunction\_BusOff shall perform the

Can\_MainFunction\_BusOff as empty define in case no polling at all is used.⌋ ()

polling of bus-off events that are configured statically as 'to be polled'.⌋ ()

**[SWS\_Can\_00183]** ⌈ The Can module may implement the function

**[SWS\_Can\_00108]** ⌈ The function Can\_MainFunction\_Read shall perform the polling of RX indications when CanRxProcessing is set to POLLING or MIXED. In case of

CanHardwareObjectUsesPolling is set to TRUE shall be polled.⌋ (SRS\_BSW\_00432,

MIXED processing only the hardware objects for which

Can\_MainFunction\_Read() functions shall be

**8.5.1.3 Can\_MainFunction\_BusOff**

*Service Name* Can\_MainFunction\_BusOff

void

'to be polled'.

(SRS\_BSW\_00432, SRS\_SPAL\_00157)

)

<span id="page-85-0"></span>CanHardwareObject (see ECUC\_Can\_00438). ⌋ ()

**[SWS\_Can\_00180]** ⌈ The Can module may implement the function

void Can\_MainFunction\_BusOff (

Can\_MainFunction\_Read as empty define in case no polling at all is used.⌋ ()

**[SWS\_Can\_00442]** ⌈ If more than one main function period is configured by CanMainFunctionRWPeriods (see ECUC\_Can\_00437), the name of the

Can\_MainFunction\_Read\_<CanMainFunctionRWPeriods.ShortName>()

for each CanMainFunctionRWPeriods that is referenced by at least one RECEIVE

⌋()

SRS\_SPAL\_00157)

**[SWS\_Can\_00227]**⌈

*[hex]* 0x09

*Available via* SchM\_Can.h

*Syntax*

⌋()

*Service ID* 

87 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-86-0"></span>**8.5.1.4 Can\_MainFunction\_Wakeup**

*Service Name* Can\_MainFunction\_Wakeup

void

as 'to be polled'.

(SRS\_BSW\_00432, SRS\_SPAL\_00157)

**8.5.1.5 Can\_MainFunction\_Mode**

*Service Name* Can\_MainFunction\_Mode

)

void

**[SWS\_Can\_00368]**⌈

*Service ID [hex]* 0x0c

*Available via* SchM\_Can.h

Compare to chapter [7.3.2.](#page-36-0)⌋ ()

*Syntax*

⌋()

)

void Can\_MainFunction\_Wakeup (

*Description* This function performs the polling of wake-up events that are configured statically

**[SWS\_Can\_00112]** ⌈ The function Can\_MainFunction\_Wakeup shall perform the

<span id="page-86-1"></span>Can\_MainFunction\_Wakeup as empty define in case no polling at all is used.⌋ ()

polling of wake-up events that are configured statically as 'to be polled'.⌋

**[SWS\_Can\_00185]** ⌈ The Can module may implement the function

void Can\_MainFunction\_Mode (

*Description* This function performs the polling of CAN controller mode transitions.

**[SWS\_Can\_00369]** ⌈ The function Can\_MainFunction\_Mode shall implement the polling of CAN status register flags to detect transition of CAN Controller state.

**[SWS\_Can\_00228]**⌈

*[hex]* 0x0a

*Available via* SchM\_Can.h

*Syntax*

⌋()

*Service ID* 

88 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

This chapter defines all interfaces that are required to fulfill an optional functionality of

<span id="page-87-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_Can\_00234]**⌈

CanIf\_Controller-

CanIf\_Controller-ModeIndication

BusOff

CanIf\_Tx-Confirmation

Det\_Report-

the module.

CanIf\_- Controller-ErrorState-

*API Function Header* 

CanIf\_RxIndication CanIf\_

GetCounterValue Os.h

⌋(SRS\_Can\_01055)

**[SWS\_Can\_00235]**⌈

*API Function Header* 

CanIf\_ Can.h

*File Description*

<span id="page-87-2"></span>**8.6.2 Optional Interfaces**

<span id="page-87-1"></span>In this chapter all interfaces required from other modules are listed.

in the CanIf module. These callback functions are not configurable.

*File Description*

CanIf\_ Can.h

CanIf\_ Can.h

Can.h

CanIf\_ Can.h

This chapter defines all interfaces which are required to fulfill the core functionality of the module. All callback functions that are called by the Can module are implemented

transmission of a CAN TxPDU.

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

the software ticks when user drives counter).

This service indicates a Controller BusOff event referring to the corresponding CAN Controller with the abstract CanIf ControllerId.

This service indicates a controller state transition referring to the corresponding CAN controller with the abstract CanIf ControllerId.

This service confirms a previously successfully processed

This service indicates a successful reception of a received CAN Rx L-PDU to the CanIf after passing all filters and validation checks.

This service reads the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or

The function derives the ErrorCounterTreshold from RxErrorCounter/ Tx ErrorCounter values and reports it to the IdsM as security event CANIF\_ SEV\_ERRORSTATE\_PASSIVE to the IdsM. It also prepares the context

The function shall derive the bus error source rx or tx from the parameter CanError and report the bus error as security event CANIF\_SEV\_TX\_ ERROR\_DETECTED or CANIF\_SEV\_RX\_ERROR\_DETECTED. It also

prepares the context data for the respective security event.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr- >SduLength. If it fits, it shall copy its data into the buffer provided by Pdu InfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing

This function can be called to check the given wakeup sources. It will pass the argument to the integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same

89 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

There is no configurable target for the Can module. The Can module always reports

Passive data for the respective security event.

PduInfoPtr.

Error Det.h Service to report development errors.

interrupt.

Notification Icu.h This function disables the notification of a channel.

Notification Icu.h This function enables the notification on the given channel.

WakeupEvent EcuM.h Sets the wakeup event.

<span id="page-88-0"></span>⌋(SRS\_SPAL\_12056, SRS\_Can\_01054)

**8.6.3 Configurable interfaces**

CanIf\_ Can.h

CanIf\_Error-Notification

CanIf\_Trigger-

Det\_Report-

EcuM\_Check-

EcuM\_Set-

Icu\_Disable-

Icu\_Enable-

to CanIf module.

Transmit CanIf.h

Wakeup EcuM.h

90 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-89-0"></span>**9 Sequence diagrams**

**9.2 Wakeup sequence**

<span id="page-89-1"></span>**9.1 Interaction between Can and CanIf module**

For sequence diagrams see the CanIf module Specification [\[5\].](#page-18-2)

<span id="page-89-2"></span>There are described the sequences for Transmission, Reception and Error Handling.

For Wakeup sequence diagrams refer to Specification of ECU State Manager [\[7\].](#page-18-4)

91 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-90-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

(SRS\_BSW\_00167, SRS\_SPAL\_12463)

module.

<span id="page-90-2"></span>*SWS\_BSWGeneral*

This chapter defines configuration parameters and their clustering into containers. In

order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend

Chapter 10.2 specifies the structure (containers) and the parameters of the Can

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Can\_00022]** ⌈ The code configuration of the Can module is CAN controller specific. If the CAN controller is sited on-chip, the code generation tool for the Can module is µController specific. If the CAN controller is an external device, the

dependent. Therefore the rules and constraints can't be given in the standard. The configuration tool is responsible to do a static configuration checking, also regarding

**[SWS\_Can\_00507]** ⌈ The Can Driver module shall reject configurations with partition

to leave Chapter 10.1 in the specification to guarantee comprehension.

<span id="page-90-1"></span>Chapter 10.3 specifies published information of the Can module.

**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-32-0) and Chapter [8.](#page-55-0) The described parameters are input for the Can module configurator.

generation tool must not be µController specific.⌋ (SRS\_BSW\_00159)

dependencies between modules (i.e. Port driver, MCU driver etc.)⌋

mappings which are not supported by the implementation. ⌋ ()

**[SWS\_Can\_00024]** ⌈ The valid values that can be configured are hardware

> CanHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

92 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

Can: EcucModuleDef

+container

+destination

**Figure 10-1: Can Module Configuration Layout**

+container +subContainer

CanControllerRef: EcucReferenceDef +reference

CanConfigSet: EcucParamConfContainerDef

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

CanControllerBaudrateConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

upperMultiplicity = \* lowerMultiplicity = 0

CanGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

93 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

CanConfigSet: EcucParamConfContainerDef

CanControllerActivation: EcucBooleanParamDef

CanControllerBaseAddress: EcucIntegerParamDef min = 0 max = 4294967295

CanWakeupSupport: EcucBooleanParamDef

CanControllerId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true min = 0 max = 255

+parameter

+container

+parameter

+parameter

+parameter

Can: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

CanController:

EcucEnumerationParamDef INTERRUPT:

+destination

+destination

+destination

EcucEnumerationLiteralDef

MIXED: EcucEnumerationLiteralDef

McuClockReferencePoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

> POLLING: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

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

CanRxProcessing:

+parameter

+parameter

+parameter

+reference

**Figure 10-2: Can Controller Configuration Layout**

+parameter

+reference

+subContainer

+reference

+reference

CanWakeupProcessing: EcucEnumerationParamDef

CanControllerEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CanBusoffProcessing: EcucEnumerationParamDef

CanTxProcessing: EcucEnumerationParamDef

CanCpuClockRef: EcucReferenceDef

CanControllerBaudrateConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanControllerDefaultBaudrate: EcucReferenceDef

+destination

CanWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CanControllerSeg2: EcucIntegerParamDef

CanControllerSyncJumpWidth: EcucIntegerParamDef

CanControllerBaudRateConfigID: EcucIntegerParamDef

CanControllerFdBaudrateConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CanControllerSeg1: EcucIntegerParamDef

CanControllerPropSeg: EcucIntegerParamDef

CanControllerBaudRate: EcucFloatParamDef

min = 0 max = 255

min = 0 max = 255

min = 0 max = 65535 defaultValue = 0

+parameter

+subContainer

**Figure 10-3: Can Controller Baud Rate Configuration Layout**

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255

min = 0 max = 384

min = 0 max = 2000

CanControllerBaudrateConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

94 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

> OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

+parameter

+destination

+destination

95 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver CanGeneral:

**Figure 10-4: Can General Configuration Layout**

+parameter

+parameter

+parameter

+reference

+parameter

+subContainer

+parameter

CanVersionInfoApi: EcucBooleanParamDef defaultValue = false

CanMainFunctionRWPeriods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanOsCounterRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CanLPduReceiveCalloutFunction: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

CanEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

> CanGlobalTimeSupport: EcucBooleanParamDef

CanIndex: EcucIntegerParamDef

min = 0 max = 255

EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+reference +parameter

CanTimeoutDuration: EcucFloatParamDef min = 0.000001 max = 65.535

CanMainFunctionWakeupPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = INF

CanMainFunctionBusoffPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = INF

> CanSetBaudrateApi: EcucBooleanParamDef defaultValue = False lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

CanMainFunctionModePeriod: EcucFloatParamDef

> min = 0 max = INF

CanMultiplexedTransmission: EcucBooleanParamDef

CanDevErrorDetect: EcucBooleanParamDef defaultValue = false

Can: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

+container

+parameter

+parameter

+parameter

+parameter

+parameter

> CanControllerTxBitRateSwitch: EcucBooleanParamDef defaultValue = true

> > CanControllerSeg1: EcucIntegerParamDef

CanControllerSyncJumpWidth: EcucIntegerParamDef

min = 0 max = 255

+parameter

+parameter

+parameter

min = 0 max = 255

CanControllerFdBaudRate: EcucFloatParamDef

CanControllerPropSeg: EcucIntegerParamDef

CanControllerSeg2: EcucIntegerParamDef

CanControllerSspOffset: EcucIntegerParamDef

min = 0 max = 16000

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10-5: CanControllerFdBaudrateConfig**

96 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

CanControllerFdBaudrateConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CanObjectType: EcucEnumerationParamDef

+parameter

RECEIVE: EcucEnumerationLiteralDef

TRANSMIT: EcucEnumerationLiteralDef

+literal

CanIdType: EcucEnumerationParamDef

EXTENDED: EcucEnumerationLiteralDef

> MIXED: EcucEnumerationLiteralDef

+literal

+literal

CanTriggerTransmitEnable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

STANDARD: EcucEnumerationLiteralDef

+literal

+parameter

CanHwObjectCount: EcucIntegerParamDef min = 1 max = 65535 defaultValue = 1

+parameter

97 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

CAN\_OBJECT\_PL\_24: EcucEnumerationLiteralDef

+literal

+parameter

CAN\_OBJECT\_PL\_48: EcucEnumerationLiteralDef

+literal

CAN\_OBJECT\_PL\_32: EcucEnumerationLiteralDef

**Figure 10-6: Can Hardware Object Configuration Layout**

+literal

CAN\_OBJECT\_PL\_20: EcucEnumerationLiteralDef

+literal

+literal

CanHardwareObject: EcucParamConfContainerDef

+reference

+destination

CanFdPaddingValue: EcucIntegerParamDef min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal +literal +literal

CanObjectId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

min = 0 max = 65535

+parameter

CanControllerRef: EcucReferenceDef

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanHardwareObjectUsesPolling: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

CAN\_OBJECT\_PL\_64: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

CanMainFunctionRWPeriodRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

CanMainFunctionRWPeriods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 0 max = 4294967295

CAN\_OBJECT\_PL\_8: EcucEnumerationLiteralDef

> CAN\_OBJECT\_PL\_12: EcucEnumerationLiteralDef

+literal

CanHwFilterMask: EcucIntegerParamDef

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

CAN\_OBJECT\_PL\_16: EcucEnumerationLiteralDef

+literal

+literal

BASIC: EcucEnumerationLiteralDef

> CanHandleType: EcucEnumerationParamDef

FULL: EcucEnumerationLiteralDef

> CanHwFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CanHwFilterCode: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

CanObjectPayloadLength: EcucEnumerationParamDef

98 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-97-0"></span>**10.2.1 Can**

**Included Containers**

CanConfigSet 1

<span id="page-97-1"></span>**10.2.2 CanGeneral**

**Parent Container** Can

**Configuration Parameters**

**Description**

**Container Name** CanGeneral

**SWS Item** [ECUC\_Can\_00497]

**SWS Item** [ECUC\_Can\_00064]

**Parameter Name** CanDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** CanGeneral

**Multiplicity** 1

**Container** 

**SWS Item** [ECUC\_Can\_00489]

**Name Multiplicity Scope / Dependency**

**Description** This container holds the configuration of a single CAN Driver.

This container contains the configuration parameters and sub

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

containers of the AUTOSAR Can module.

CanGeneral 1 This container contains the parameters related each CAN Driver Unit.

**Description** This container contains the parameters related each CAN Driver Unit.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Module Name** Can

**Post-Build Variant Support** true

**Pre-compile time** X All Variants

Switches the reporting of security events to the IdsM: - true: reporting is

**Pre-compile time** X All Variants

Enables/Disables the Global Time APIs used when hardware timestamping

**Link time** --

**Post-build time** --

enabled. - false: reporting is disabled.

**Link time** --

**Post-build time** --

is supported by CAN controller.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

99 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00496]

**Type** EcucBooleanParamDef

**Parent Container** CanGeneral

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: ECU

**Parent Container** CanGeneral

**Multiplicity** 1

**Default value** --

**SWS Item** [ECUC\_Can\_00498]

**Parameter Name** CanGlobalTimeSupport

**Type** EcucBooleanParamDef

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Description**

**Parameter Name** CanEnableSecurityEventReporting

**Value Configuration Class**

100 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Specifies the InstanceId of this module instance. If only one instance is

**Link time** --

**Post-build time** --

parameter is omitted no callout shall take place.

**Pre-compile time** X All Variants

This parameter defines the existence and the name of a callout function that is

called after a successful reception of a received CAN Rx L-PDU. If this

present it shall have the Id 0.

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanIndex

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: ECU

**Parent Container** CanGeneral

**Multiplicity** 0..1

**Default value** --

**SWS Item** [ECUC\_Can\_00434]

**Type** EcucFunctionNameDef

**Parameter Name** CanLPduReceiveCalloutFunction

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Range** 0 .. 255

**Parent Container** CanGeneral

**SWS Item** [ECUC\_Can\_00320]

**Type** EcucIntegerParamDef

101 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Link time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter describes the period for cyclic call to Can\_Main Function\_Busoff. Unit is seconds.

**Regular** 

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_Can\_00355]

**Type** EcucFloatParamDef

**Parent Container** CanGeneral

**Multiplicity** 0..1

**Default value** --

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration** 

**Post-Build Variant** 

**Class**

**Class**

**Range** ]0 .. INF[

**Parameter Name** CanMainFunctionBusoffPeriod

102 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Multiplicity Pre-compile time** X All Variants

**Post-build time** --

**Description** This parameter describes the period for cyclic call to Can\_MainFunction\_

**Link time** --

**Post-build time** --

**Description** This parameter describes the period for cyclic call to Can\_Main Function\_Wakeup. Unit is seconds.

**Pre-compile time** X All Variants

Mode. Unit is seconds.

**Scope / Dependency**

**SWS Item** [ECUC\_Can\_00376]

**Type** EcucFloatParamDef

**SWS Item** [ECUC\_Can\_00357]

**Type** EcucFloatParamDef

**Parent Container** CanGeneral

**Multiplicity** 0..1

**Default value** --

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**Range** ]0 .. INF[

**Parameter Name** CanMainFunctionWakeupPeriod

**Parent Container** CanGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**Range** ]0 .. INF[

**Parameter Name** CanMainFunctionModePeriod

103 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Configuration Class Link time** --

**SWS Item** [ECUC\_Can\_00095]

**Type** EcucBooleanParamDef

**Parent Container** CanGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Can\_00482]

**Parameter Name** CanSetBaudrateApi

**Type** EcucBooleanParamDef

not supported.

**Parent Container** CanGeneral

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Post-Build Variant** 

**Description**

**Parameter Name** CanMultiplexedTransmission

**Value Configuration** 

**Scope / Dependency**

**Class**

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Specifies if multiplexed transmission shall be supported.ON or OFF

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: CAN Hardware Unit supports multiplexed transmission

The support of the Can\_SetBaudrate API is optional. If this parameter is set to true the Can\_SetBaudrate API shall be supported. Otherwise the API is

104 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Description** Switches the Can\_GetVersionInfo() API ON or OFF.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Specifies the maximum time for blocking function until a timeout is

**Link time** --

**Post-build time** --

detected. Unit is seconds.

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Dependency** scope: ECU

**Parent Container** CanGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Can\_00106]

**Parameter Name** CanVersionInfoApi

**Parent Container** CanGeneral

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_Can\_00113]

**Parameter Name** CanTimeoutDuration

**Type** EcucFloatParamDef

**Range** [1E-6 .. 65.535]

**Multiplicity** 

**Class**

**Scope /** 

**Value** false

**Pre-compile time** X All Variants

Maps the CAN driver to zero or multiple ECUC partitions to make the modules API available in this partition. The CAN driver will operate as an independent

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

105 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Type** EcucBooleanParamDef

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00491]

**Parameter Name** CanEcucPartitionRef

**Type** Reference to EcucPartition

instance in each of the partitions.

**Parent Container** CanGeneral

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

**SWS Item** [ECUC\_Can\_00431]

**Parameter Name** CanOsCounterRef

**Parent Container** CanGeneral

**Description**

**Value Configuration Class**

106 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Link time** --

**Post-build time** --

**Description** This parameter contains a reference to the OsCounter, which is used

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Interface Module configuration.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The parameter refers to CanIfSupportTTCAN parameter in the CAN

**Pre-compile time** X All Variants

The CanIfSupportTTCAN parameter defines whether TTCAN is supported.

by the CAN driver.

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** CanGeneral

**Multiplicity** 1

**Value** false

**Scope / Dependency** scope: ECU

**Post-Build Variant** 

**Value Configuration** 

**Included Containers**

**Container** 

**Class**

**SWS Item** [ECUC\_Can\_00430]

**Parameter Name** CanSupportTTCANRef

**Type** Reference to CanIfPrivateCfg

**Name Multiplicity Scope / Dependency**

**Post-Build Variant** 

**Class**

**Description**

**Type** Reference to OsCounter

This container contains the parameter for configuring the period for cyclic call to Can\_MainFunction\_Read or Can\_MainFunction\_Write

depending on the referring item.

CanXLGeneral 0..1 This container is specified in the SWS CAN XL Driver and contains global parameters of the CAN XL Driver.

**[SWS\_Can\_CONSTR\_00508]** ⌈ The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called

**Description** This container contains the configuration parameters of the CAN

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

INTERRUPT Interrupt Mode of operation.

POLLING Polling Mode of operation.

controller(s).

107 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Description** Enables / disables API Can\_MainFunction\_BusOff() for handling busoff

events in polling mode.

CanMain-FunctionRW-Periods

in. ⌋ ()

0..\*

<span id="page-106-0"></span>**10.2.3 CanController**

**Post-Build Variant** 

**Class**

**Range**

**Multiplicity Configuration** 

**Configuration Parameters**

**Multiplicity** 1

**SWS Item** [ECUC\_Can\_00354]

**Container Name** CanController

**Parent Container** CanConfigSet

**SWS Item** [ECUC\_Can\_00314]

**Parameter Name** CanBusoffProcessing

**Type** EcucEnumerationParamDef

**Parent Container** CanController

**Multiplicity** false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Defines if a CAN controller is used in the configuration.

108 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Value Configuration Class Pre-compile time** X All Variants

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**SWS Item** [ECUC\_Can\_00382]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parent Container** CanController

**Parameter Name** CanControllerBaseAddress

**Description** Specifies the CAN controller base address.

**SWS Item** [ECUC\_Can\_00315]

**Parent Container** CanController

**Parameter Name** CanControllerActivation

**Type** EcucBooleanParamDef

**Link time** --

**Post-build time** --

This parameter provides the controller ID which is unique in a given CAN Driver. The value for this parameter starts with 0 and continue without any

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Enables / disables API Can\_MainFunction\_Read() for handling PDU

reception events in polling mode.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

gaps.

**SWS Item** [ECUC\_Can\_00316]

**Parameter Name** CanControllerId

**Parent Container** CanController

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Range**

**Configuration** 

**Range** 0 .. 255

**Dependency** scope: ECU

**SWS Item** [ECUC\_Can\_00317]

**Type** EcucEnumerationParamDef

**Parameter Name** CanRxProcessing

**Parent Container** CanController

**Multiplicity** 1

109 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

INTERRUPT Interrupt Mode of operation.

MIXED Mixed Mode of operation

POLLING Polling Mode of operation.

110 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Range** INTERRUPT Interrupt Mode of operation.

**Description** Enables / disables API Can\_MainFunction\_Wakeup() for handling wakeup

events in polling mode.

**Pre-compile time** X All Variants

INTERRUPT Interrupt Mode of operation.

MIXED Mixed Mode of operation

POLLING Polling Mode of operation.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Enables / disables API Can\_MainFunction\_Write() for handling PDU transmission events in polling mode.

**Link time** --

**Post-build time** --

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range**

**Class**

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00318]

**Type** EcucEnumerationParamDef

**Parameter Name** CanTxProcessing

**Parent Container** CanController

**Multiplicity** 1

**Post-Build Variant** 

**Value Configuration** 

**Value** false

**Scope / Dependency** scope: local

**Parent Container** CanController

**Multiplicity** 1

**SWS Item** [ECUC\_Can\_00319]

**Parameter Name** CanWakeupProcessing

**Type** EcucEnumerationParamDef

POLLING Polling Mode of operation.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** CAN driver support for wakeup over CAN Bus.

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant Value** false

**SWS Item** [ECUC\_Can\_00435]

**Parent Container** CanController

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Class**

**Parameter Name** CanControllerDefaultBaudrate

Controller.

**Type** Reference to CanControllerBaudrateConfig

**SWS Item** [ECUC\_Can\_00330]

**Parameter Name** CanWakeupSupport

**Type** EcucBooleanParamDef

**Parent Container** CanController

111 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Description** Reference to baudrate configuration container configured for the Can

**Post-build time** X VARIANT-POST-BUILD

Maps the CAN controller to zero or one ECUC partitions. The ECUC

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

partition referenced is a subset of the ECUC partitions where the CAN driver

**Scope / Dependency** scope: local

**Parent Container** CanController

**Multiplicity** 0..1

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Can\_00313]

configuration

**Type** Reference to McuClockReferencePoint

**Parameter Name** CanCpuClockRef

**Parent Container** CanController

**Multiplicity** 1

**Value** false

**Post-Build Variant** 

**Multiplicity** 

**Class**

**Description**

**SWS Item** [ECUC\_Can\_00492]

**Parameter Name** CanControllerEcucPartitionRef

**Type** Reference to EcucPartition

is mapped to.

112 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Value Configuration Pre-compile time** X All Variants

**Description** Reference to the CPU clock configuration, which is set in the MCU driver

113 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

BaudrateConfig 1..\* This container contains bit timing related configuration parameters of

CanTTController is specified in the SWS TTCAN and contains the configuration parameters of the TTCAN controller(s) (which are needed in addition to the configuration parameters of the CAN

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanSupportTTCANRef, ECUC\_

the CAN controller(s).

Can\_00430), and used.

controller(s)).

**Class Link time** --

**Type** Symbolic name reference to EcuMWakeupSource

**Scope / Dependency** scope: local

**Parent Container** CanController

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

**Description**

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Included Containers**

Controller 0..1

**Container** 

CanTT-

CanController-

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_Can\_00359]

**Parameter Name** CanWakeupSourceRef

**Post-build time** --

controller as defined in the ECU State Manager.

This parameter contains a reference to the Wakeup Source for this

Implementation Type: reference to EcuM\_WakeupSourceType

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

This container is specified in the SWS CAN XL Driver and

driver will provide the extended CanXL API.

CanControllerEcucPartitionRef shall be a subset of the ECUC partitions referenced

**[SWS\_Can\_CONSTR\_00510]** ⌈ CanController and CanTrcvChannel of one communication channel shall all reference the same ECUC partition. ⌋ ()

[**SWS\_Can\_CONSTR\_00511]** ⌈ If CanEcucPartitionRef references one or more ECUC partitions, CanControllerEcucPartitionRef shall have a multiplicity of one and

**Description** This container contains bit timing related configuration parameters of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

the CAN controller(s).

**Link time** --

**Description** Specifies the baudrate of the controller in kbps.

**[SWS\_Can\_CONSTR\_00509]** ⌈ The ECUC partitions referenced by

reference one of these ECUC partitions as well. ⌋ ()

**Container Name** CanControllerBaudrateConfig

**SWS Item** [ECUC\_Can\_00005]

**Type** EcucFloatParamDef

**Parameter Name** CanControllerBaudRate

**Parent Container** CanControllerBaudrateConfig

<span id="page-113-0"></span>**10.2.4 CanControllerBaudrateConfig**

**SWS Item** [ECUC\_Can\_00387]

**Parent Container** CanController

**Post-Build Variant** 

**Class**

**Multiplicity** true

**Multiplicity Configuration** 

**Configuration Parameters**

**Multiplicity** 1

represents a CAN XL channel. If this container is present, the CAN

114 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

CanXL-

Controller 0..1

by CanEcucPartitionRef. ⌋ ()

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

**Description** This ID is used by SetBaudrate API and uniquely identifies a specific baud rate configuration within a controller configuration.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

dependency: CanSetBaudrateApi

**Description** Specifies propagation delay in time quantas.

scope: ECU

**SWS Item** [ECUC\_Can\_00073]

**Multiplicity** 1

**Parameter Name** CanControllerPropSeg

**Type** EcucIntegerParamDef

**Parent Container** CanControllerBaudrateConfig

115 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Range** [0 .. 2000]

**Scope / Dependency** scope: local

**Parameter Name** CanControllerBaudRateConfigID

**Parent Container** CanControllerBaudrateConfig

**SWS Item** [ECUC\_Can\_00471]

**Type** EcucIntegerParamDef

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** 0

**Post-Build Variant Value** true

**Value Configuration** 

**Class**

**Scope / Dependency**

**Range** 0 .. 65535

**Post-Build Variant Value** true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

116 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Link time** --

**Range** 0 .. 384

**Default value** --

**Multiplicity** 1

**Default value** --

**Multiplicity** 1

**Default value** --

**Range** 0 .. 255

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00075]

**Parameter Name** CanControllerSeg2

**Type** EcucIntegerParamDef

**Parent Container** CanControllerBaudrateConfig

**Description** Specifies phase segment 2 in time quantas.

**Range** 0 .. 255

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00074]

**Parameter Name** CanControllerSeg1

**Type** EcucIntegerParamDef

**Parent Container** CanControllerBaudrateConfig

**Description** Specifies phase segment 1 in time quantas.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

This optional container contains bit timing related configuration parameters of the CAN controller(s) for payload and CRC of a CAN FD frame. If this container exists the controller supports CAN FD

This container is specified in the SWS CAN XL Driver and contains bit timing related configuration parameters of the CAN controller(s)

**Link time** --

**Description** Specifies the synchronization jump width for the controller in time

**Link time** --

117 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

for payload and CRC of a CAN XL frame.

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00383]

**Type** EcucIntegerParamDef

**Parameter Name** CanControllerSyncJumpWidth

**Parent Container** CanControllerBaudrateConfig

quantas.

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Included Containers**

BaudrateConfig 0..1

**Container** 

CanController-FdBaudrate-Config

CanXL-

**Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

0..1

**Name Multiplicity Scope / Dependency**

frames.

**Range** 0 .. 255

118 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

This optional container contains bit timing related configuration parameters of the CAN controller(s) for payload and CRC of a CAN FD frame. If this container exists

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-117-0"></span>**10.2.5 CanControllerFdBaudrateConfig**

the controller supports CAN FD frames.

**Name** CanControllerFdBaudrateConfig

**Container** CanControllerBaudrateConfig

**SWS Item** [ECUC\_Can\_00481]

**Type** EcucFloatParamDef

**Range** [0 .. 16000]

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Can\_00476]

**Parameter Name** CanControllerPropSeg

**Type** EcucIntegerParamDef

**Parent Container** CanControllerFdBaudrateConfig

**Description** Specifies propagation delay in time quantas.

**Parameter Name** CanControllerFdBaudRate

**Parent Container** CanControllerFdBaudrateConfig

**Description** Specifies the data segment baud rate of the controller in kbps.

**Link time** --

**SWS Item** [ECUC\_Can\_00473]

**Container** 

**Description**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Parent** 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

119 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Link time** --

**Range** 0 .. 255

**Default value** --

**Multiplicity** 1

**Default value** --

**Multiplicity** 1

**Default value** --

**Range** 0 .. 255

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00478]

**Parameter Name** CanControllerSeg2

**Type** EcucIntegerParamDef

**Parent Container** CanControllerFdBaudrateConfig

**Description** Specifies phase segment 2 in time quantas.

**Range** 0 .. 255

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00477]

**Parameter Name** CanControllerSeg1

**Type** EcucIntegerParamDef

**Parent Container** CanControllerFdBaudrateConfig

**Description** Specifies phase segment 1 in time quantas.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Specifies the Transmitter Delay Compensation Offset in minimum time quanta (see [17]). Transmitter Delay Compensation Offset is used to adjust the position of the Secondary Sample Point (SSP), relative to the beginning of the received bit. If this parameter is configured, the Transmitter Delay Compensation is done by measurement of the CAN controller. If not specified, Transmitter Delay

Note: MTQ == Minimum Time Quanta in seconds == 1/(frequency of the CAN controller clock) Secondary Sample Point Offset in seconds = CanControllerSsp

Example: CAN controller clock frequency = 20MHz => MTQ = 1/20 \* 10^(-6) s = 0,05 us = 50ns Baud rate = 1MBit/s => BitTime = 1/(1 \* 10^6) s/Bit = 1 \* 10^(-6) = 1us/Bit SSP = 75% => SSP in seconds = 0,75 \* 1us = 750 ns CanControllerSsp

Note: Please consider the minimum range (0..63) stated in [17] and the range

**Link time** --

120 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00494]

**Name** CanControllerSspOffset

**Container** CanControllerFdBaudrateConfig

Offset \* MTQ

Compensation is disabled.

Offset in MTQ = 750ns / 50ns = 15

definition (0..127) used as per [19].

**Link time** --

**Value Pre-compile time** X VARIANT-PRE-COMPILE

**Value Configuration Class**

**Parameter** 

**Description**

**Multiplicity** 0..1

**Range** 0 .. 255

**Default value** --

**Variant Value** true

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Type** EcucIntegerParamDef

true

**Parent** 

121 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Description** Specifies if the bit rate switching shall be used for transmissions. If FALSE: CAN FD frames shall be sent without bit rate switching.

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** true

**Configuration** 

**Value** 

**Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00475]

**Type** EcucBooleanParamDef

**Parameter Name** CanControllerTxBitRateSwitch

**Parent Container** CanControllerFdBaudrateConfig

**Range** 0 .. 255

**SWS Item** [ECUC\_Can\_00479]

**Type** EcucIntegerParamDef

**Parameter Name** CanControllerSyncJumpWidth

**Parent Container** CanControllerFdBaudrateConfig

quantas.

**Link time** --

**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies the synchronization jump width for the controller in time

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Class**

**Scope /** 

122 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Class Post-build time** X VARIANT-POST-BUILD

**Description** This container contains the configuration (parameters) of CAN

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Specifies the value which is used to pad unspecified data in CAN FD frames > 8 bytes for transmission. This is necessary due to the discrete possible

If the length of a PDU which was requested to be sent does not match the allowed DLC values, the remaining bytes up to the next possible value shall

Hardware Objects.

values of the DLC if > 8 bytes.

be padded with this value.

**Scope /** 

**Dependency** scope: local

<span id="page-121-0"></span>**10.2.6 CanHardwareObject**

**SWS Item** [ECUC\_Can\_00324]

**Container Name** CanHardwareObject

**Parent Container** CanConfigSet

**SWS Item** [ECUC\_Can\_00485]

**Parameter Name** CanFdPaddingValue

**Parent Container** CanHardwareObject

**Type** EcucIntegerParamDef

**Multiplicity** true

**Multiplicity Configuration** 

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 .. 255

**Default value** 0

**No Included Containers**

**Post-Build Variant** 

**Class**

**Description**

123 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

BASIC For several L-PDUs are hadled by the hardware

FULL For only one L-PDU (identifier) is handled by the hardware object

dependency: This configuration element is used as information for the CAN Interface only. The relevant CAN driver configuration is done with the filter

object

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** --

**Link time** --

**Description** Specifies the type (Full-CAN or Basic-CAN) of a hardware object.

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Range**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Configuration** 

**Dependency** scope: ECU

**SWS Item** [ECUC\_Can\_00323]

**Parent Container** CanHardwareObject

**Type** EcucEnumerationParamDef

**Link time** --

scope: ECU

**SWS Item** [ECUC\_Can\_00490]

mask and identifier.

**Parameter Name** CanHandleType

**Multiplicity** 1

**Post-Build Variant Value** true

dependency: This parameter shall exist if CanRxProcessing/CanTxProcessing

Number of hardware objects used to implement one HOH. In case of a HRH this parameter defines the number of elements in the hardware FIFO or the number of shadow buffers, in case of a HTH it defines the number of hardware objects used for multiplexed transmission or for a hardware FIFO used by a FullCAN

124 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** --

**Link time** --

**Parameter Name** CanHardwareObjectUsesPolling

**Description** Enables polling of this hardware object.

is set to Mixed.

**Parent Container** CanHardwareObject

**Type** EcucBooleanParamDef

**SWS Item** [ECUC\_Can\_00467]

**Parameter Name** CanHwObjectCount

**Parent Container** CanHardwareObject

HTH.

**Type** EcucIntegerParamDef

true

**Multiplicity** 0..1

**Default value** false

**Scope / Dependency**

**Description**

**Multiplicity** 1

**Default value** 1

**Variant Value** true

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

**Range** 1 .. 65535

Specifies whether the IdValue is of type standard identifier, extended

EXTENDED All the CANIDs are of type extended only (29 bit).

MIXED The type of CANIDs can be both Standard or Extended.

STANDARD All the CANIDs are of type standard only (11bit).

Holds the handle ID of HRH or HTH. The value of this parameter is unique in a given CAN Driver, and it should start with 0 and continue without any gaps.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

125 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

The HRH and HTH Ids share a common ID range. Example: HRH0-0, HRH1-1, HTH0-2, HTH1-3

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**SWS Item** [ECUC\_Can\_00065]

**Parent Container** CanHardwareObject

**Type** EcucEnumerationParamDef

identifier or mixed mode.

ImplementationType: Can\_IdType

**Link time** --

**Parameter Name** CanIdType

**Multiplicity** 1

**Description**

**Range**

**Class**

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Post-Build Variant** 

**Value Configuration** 

**Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanObjectId

**SWS Item** [ECUC\_Can\_00326]

**Parent Container** CanHardwareObject

126 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Pre-compile time** X All Variants

Specifies the maximum L-PDU payload length in bytes the hardware object can store. If the parameter is not provided, Can driver configuration generators have to assume the maximum length of the underlying CAN derivate, e.g. 8 bytes for

CAN\_OBJECT\_PL\_12 Payload length of 12 Bytes

CAN\_OBJECT\_PL\_16 Payload length of 16 Bytes

CAN\_OBJECT\_PL\_20 Payload length of 20 Bytes

CAN\_OBJECT\_PL\_24 Payload length of 24 Bytes

CAN\_OBJECT\_PL\_32 Payload length of 32 Bytes

CAN\_OBJECT\_PL\_48 Payload length of 48 Bytes

CAN\_OBJECT\_PL\_64 Payload length of 64 Bytes

CAN\_OBJECT\_PL\_8 Payload length of 8 Bytes

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

**Post-build time** --

**Value** 

**Class**

**Scope /** 

**Parameter** 

**Description**

**Multiplicity** 0..1

**Parent** 

**Range**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Variant Value** true

**Dependency** scope: ECU

**SWS Item** [ECUC\_Can\_00327]

**Configuration** 

**Dependency** scope: ECU

**SWS Item** [ECUC\_Can\_00495]

**Container** CanHardwareObject

**Name** CanObjectPayloadLength

**Type** EcucEnumerationParamDef

CAN, 64 bytes for CAN-FD.

127 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Description** Reference to CAN Controller to which the HOH is associated to.

**Parameter Name** CanObjectType

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Can\_00486]

**Parent Container** CanHardwareObject

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Can\_00322]

**Parent Container** CanHardwareObject

**Parameter Name** CanControllerRef

**Value Configuration** 

**Class**

**Parameter Name** CanTriggerTransmitEnable

for this handle.

**Value Configuration** 

**Range**

**Class**

**Parent Container** CanHardwareObject

object

**Type** EcucEnumerationParamDef

**Description** Specifies if the HardwareObject is used as Transmit or as Receive

RECEIVE Receive HOH

TRANSMIT Transmit HOH

**Link time** --

**Description** This parameter defines if or if not Can supports the trigger-transmit API

**Link time** --

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: The referenced CanController has to contain a Can

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** --

**Description** Reference to CanMainFunctionPeriod. If configured, this hardware

**Link time** --

**Link time** --

object will be polled.

**Type** Reference to CanMainFunctionRWPeriods

scope: local

XLController.

128 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

CanHwFilter 0..\* This container is only valid for HRHs and contains the configuration (parameters) of one hardware filter.

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency**

**Class**

**Type** Reference to CanController

**SWS Item** [ECUC\_Can\_00438]

**Parent Container** CanHardwareObject

**Multiplicity** 0..1

**Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Value Configuration Class**

**Included Containers**

**Container** 

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

**Post-Build Variant** 

**Class**

**Parameter Name** CanMainFunctionRWPeriodRef

CanTTHardwareObjectTrigger is specified in the SWS TTCAN and contains the configuration (parameters) of TTCAN triggers for Hardware Objects, which are additional to the configuration

This container is only included and valid if TTCAN is supported by the controller and, enabled (see CanSupportTTCANRef, ECUC\_

(parameters) of CAN Hardware Objects.

**[SWS\_Can\_CONSTR\_00512]** ⌈ If the optional parameter CanObjectPayloadLength is configured, the length shall be set that every PDU received or sent via that HOH "fits" into it. Therefore, if set, CanObjectPayloadLength shall be equal or greater than

Can\_00430), and used.

the maximum PduLength of all affected Pdus of the EcuCPduCollection ⌋ ()

<span id="page-128-0"></span>EcuC/EcuCPduCollection/A\_PDU\_Of\_A\_HOH/PduLength must hold.

sends/receives, A\_PDU\_Of\_A\_HOH the condition

of one hardware filter.

the hardware filter.

Can/CanConfigSet/A\_HOH/CanObjectPayloadLength >=

**Note:** For A\_HOH that has CanObjectPayloadLength configured and any PDU it

129 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Description** Specifies (together with the filter mask) the identifiers range that passes

**Description** This container is only valid for HRHs and contains the configuration (parameters)

CanTT-Hardware-ObjectTrigger

0..\*

**10.2.7 CanHwFilter**

**Name** CanHwFilter

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Container** 

**Parent** 

**SWS Item** [ECUC\_Can\_00468]

**Container** CanHardwareObject

**SWS Item** [ECUC\_Can\_00469]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parameter Name** CanHwFilterCode

**Parent Container** CanHwFilter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Describes a mask for hardware-based filtering of CAN identifiers. The CAN identifiers of incoming messages are masked with the appropriate CanFilterMask Value. Bits holding a 0 mean don't care, i.e. do not compare the message's

The mask shall be build by filling with leading 0. In case of CanIdType EXTENDED or MIXED a 29 bit mask shall be build. In case of CanIdType

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: The filter mask settings must be known by the CanIf configuration

**Link time** --

identifier in the respective bit position.

STANDARD a 11 bit mask shall be build

**Link time** --

for optimization of the SW filters.

130 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**No Included Containers**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Parent** 

**Value** true

**SWS Item** [ECUC\_Can\_00470]

**Name** CanHwFilterMask

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Container** CanHwFilter

131 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** This container contains the configuration parameters and sub containers of the

CanController 1..\* This container contains the configuration parameters of the CAN

Object 0..\* This container contains the configuration (parameters) of CAN

HardwareObject 0..\* This container is specified in the SWS CAN XL Driver and contains

the configuration (parameters) of CAN XL Hardware Objects.

This container contains the parameter for configuring the period for cyclic call to Can\_MainFunction\_Read or Can\_MainFunction\_Write depending on the

controller(s).

Hardware Objects.

<span id="page-130-0"></span>**10.2.8 CanConfigSet**

**Name** CanConfigSet

**Container** Can

**Configuration Parameters**

**Included Containers**

**Container** 

CanHardware-

CanXL-

**Description**

**Multiplicity** 

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** false

**Container** 

**Parent** 

**SWS Item** [ECUC\_Can\_00343]

AUTOSAR Can module.

**Name Multiplicity Scope / Dependency**

<span id="page-130-1"></span>**10.2.9 CanMainFunctionRWPeriods**

**Container Name** CanMainFunctionRWPeriods

referring item.

**SWS Item** [ECUC\_Can\_00437]

**Parent Container** CanGeneral

132 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

This parameter describes the period for cyclic call to Can\_MainFunction\_Read or Can\_MainFunction\_Write depending on the referring item. Unit is seconds. Different poll-cycles will be configurable if more than one CanMainFunctionPeriod is configured. In this case multiple Can\_MainFunction\_Read() or Can\_Main

Function\_Write() will be provided by the CAN Driver module.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Configuration Parameters**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Dependency** scope: local

**No Included Containers**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Range** ]0 .. INF[

**Parent** 

**SWS Item** [ECUC\_Can\_00484]

**Type** EcucFloatParamDef

**Name** CanMainFunctionPeriod

**Container** CanMainFunctionRWPeriods

133 of 133 Document ID 11: AUTOSAR\_SWS\_CANDriver

<span id="page-132-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12064, SRS\_Can\_01125, SRS\_Can\_01126)

**[SWS\_Can\_NA\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00170, SRS\_BSW\_00383, SRS\_BSW\_00395, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00162, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00453, SRS\_BSW\_00413, SRS\_BSW\_00307, SRS\_BSW\_00447, SRS\_BSW\_00353, SRS\_BSW\_00439, SRS\_BSW\_00449, SRS\_BSW\_00378, SRS\_BSW\_00359, SRS\_BSW\_00440, SRS\_SPAL\_12163, SRS\_SPAL\_12462, SRS\_SPAL\_12068,