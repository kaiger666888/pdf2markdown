Minor corrections / clarifications /

Changed Document Status from

ShortName for multiple main

Minor corrections / clarifications /

Added Support to Tx/RxProcessing

Incompatible return types are

Can\_StateTransitionType is

Runtime error is added and

"development error" SWS\_CAN\_00504 and

functions ([SWS\_Can\_00441] and

editorial changes; For details please refer to the ChangeDocumentation

corrected to E\_NOT\_OK and E\_OK

Rephrased from "default error" to

SWS\_Can\_00416 is modified

editorial changes;

Final to published

Header file cleanup

 MCALMulticoreDistribution (CONC\_639) as DRAFT BusMirroring (CONC\_634)

Replaced ChannelId with

[SWS\_Can\_00442])

per Controller

removed

1 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of CAN Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 11

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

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

DET has been renamed from

"Development Error Tracer" to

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

3 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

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

4 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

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

5 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

2011-12-22 4.0.3 AUTOSAR

Modified SWS\_Can\_00111 to

 Added new requirements SWS\_Can\_00435 to

Can\_GeneralTypes.h. Added new requirements SWS\_Can\_00441 and

multiple poll cycles Added new requirements SWS\_Can\_00443 and

General improvements of

of a LPDU

development.

state change

information

correct the "Version Checking"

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

6 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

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

7 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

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

8 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

9 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

13 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**1 Introduction and functional overview**

controllers that are belonging to the same CAN Hardware Unit.

a hardware independent API to the upper layer.

belong to the same CAN Hardware Unit.

Acronyms and abbreviations and a diagram in [\[5\].](#page-17-2)

document).

also SRS\_SPAL\_12092).

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module CAN Driver (called "Can module" in this

The Can module is part of the lowest layer, performs the hardware access and offers

The only upper layer that has access to the Can module is the CanIf module (see

Furthermore, it provides services to control the behavior and state of the CAN

For a closer description of CAN controller and CAN Hardware Unit see chapter

The Can module provides services for initiating transmissions and calls the callback functions of the CanIf module for notifying events, independently from the hardware.

Several CAN controllers can be controlled by a single Can module as long as they

14 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**2 Acronyms and abbreviations**

*Description:*

PDU. (se[e\[18\]\)](#page-18-2)

ISR Interrupt Service Routine

MCAL Microcontroller Abstraction Layer

behavior.

SPAL Standard Peripheral Abstraction Layer ICOM Intelligent Communication Controller

CAN controller A CAN controller serves exactly one physical channel.

represented by one CAN driver.

and Data (SDU). (se[e\[18\]\)](#page-18-2)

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

15 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

"If only a single transmit buffer is used inner priority inversion may occur. Because of low priority a message stored in the buffer waits until the "traffic on the bus calms down". During the waiting time this message could prevent a message of higher priority generated by the same microcontroller from being transmitted over the bus."<sup>1</sup>

<span id="page-14-0"></span>**2.1 Priority Inversion**

 1

Picture and text by CiA (CAN in Automation)

16 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

to avoid the outer priority inversion under all the scenarios mentioned."<sup>2</sup>

 2

Text and image by CiA (CAN in Automation)

"The problem of outer priority inversion may occur in some CAN implementations. Let us assume that a CAN node wishes to transmit a package of consecutive messages with high priority, which are stored in different message buffers. If the interframe space between these messages on the CAN network is longer than the minimum space defined by the CAN standard, a second node is able to start the transmission of a lower priority message. The minimum interframe space is determined by the Intermission field, which consists of 3 recessive bits. A message, pending during the transmission of another message, is started during the Bus Idle period, at the earliest in the bit following the Intermission field. The exception is that a node with a waiting transmission message will interpret a dominant bit at the third bit of Intermission as Start-of-Frame bit and starts transmission with the first identifier bit without first transmitting an SOF bit. The internal processing time of a CAN module has to be short enough to send out consecutive messages with the minimum interframe space

Physical Channel A

Physical Channel B

17 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The CAN Hardware Unit combines one or several CAN controllers, which may be located on-chip or as external standalone devices of the same type, with common or

Following figure shows a CAN Hardware Unit consisting of two CAN controllers

Tx A Rx A

Tx B Rx B

CAN Hardware Unit CAN Controllers with Mailboxes

CAN Transceiver A

CAN Bus A

CAN Bus B

CAN Transceiver B

<span id="page-16-0"></span>**2.2 CAN Hardware Unit**

separate Hardware Objects.

connected to two Physical Channels:

Message Object Mailbox A

CAN Controller A

CAN Controller B

Message Object Mailbox B

18 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-17-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SWS\_CANInterface.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

[6] Specification of Default Error Tracer

<span id="page-17-4"></span>[7] Specification of ECU State Manager

AUTOSAR\_SWS\_MCUDriver.pdf

[10] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[11] Specification of SPI Handler/Driver

[12] Specification of Memory Mapping

[13] Specification of BSW Scheduler

[15] List of Basis Software Modules

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_BSW\_Scheduler.pdf

[14] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_SWS\_SPIHandlerDriver.doc.pdf

[9] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

<span id="page-17-3"></span>[8] Specification of MCU Driver

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-17-6"></span>[2] General Requirements on Basic Software Modules

<span id="page-17-1"></span>**3.1 Input documents** 

[4] Requirements on CAN

[1] Layered Software Architecture

<span id="page-17-5"></span>[3] General Requirements on SPAL

AUTOSAR\_SRS\_CAN.pdf

<span id="page-17-2"></span>[5] Specification of CAN Interface

19 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-18-3"></span>[16] General Specification of Basic Software Modules

<span id="page-18-2"></span>[18] ISO/IEC 7498-1 – OSI Basic Reference Model

BSW General), which is also valid for CAN Driver.

[17] ISO11898 – Road vehicles - Controller area network (CAN)

[19] CiA601-2 Node and system design Part 2: CAN controller interface

AUTOSAR provides a General Specification on Basic Software modules [\[16\]](#page-18-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-18-0"></span>**3.2 Related standards and norms**

<span id="page-18-1"></span>specification

**3.3 Related specification**

required specification for CAN Driver.

20 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-19-0"></span>**4 Constraints and assumptions**

The Can module does not support CAN remote frames.

remote transmission requests.⌋ (SRS\_Can\_01147)

<span id="page-19-2"></span>remote transmission requests.⌋ (SRS\_Can\_01147)

**4.2 Applicability to car domains**

concerned CAN controllers separately.

A CAN controller always corresponds to one physical channel. It is allowed to connect physical channels on bus side. Regardless the CanIf module will treat the

by using the CAN RAM, to extend the number of message objects for one CAN controller. These combined CAN controller are handled as one controller by the Can

**[SWS\_Can\_00237]** ⌈ The Can module shall not transmit messages triggered by

**[SWS\_Can\_00236]** ⌈ The Can module shall initialize the CAN HW to ignore any

The Can module can be used for any application, where the CAN protocol is used.

A few CAN hardware units support the possibility to combine several CAN controllers

<span id="page-19-1"></span>**4.1 Limitations**

module.

, the Can module shall use

21 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

In this case the CAN driver is not any more part of the µC abstraction layer but put part of the ECU abstraction layer. Therefore it is (theoretically) allowed to use any µC abstraction layer driver it needs.

<span id="page-20-0"></span>**5 Dependencies to other modules**

any service of other drivers.⌋ (SRS\_BSW\_00005)

settings that are 'shared' with other modules.⌋ ()

**[SWS\_Can\_00242]** ⌈ If an off-chip CAN controller is used<sup>3</sup>

services of other MCAL drivers (e.g. SPI).⌋ (SRS\_BSW\_00005)

The configuration elements described in chapter 10 can be referenced by other BSW

**[SWS\_Can\_00238]** ⌈ If the CAN controller is on-chip, the Can module shall not use

resources that are used by the CAN controller. The only exception to this is the digital

**[SWS\_Can\_00239]** ⌈ The function Can\_Init shall initialize all on-chip hardware

I/O pin configuration (of pins used by CAN), which is done by the port driver.⌋

**[SWS\_Can\_00240]** ⌈ The Mcu module (SPAL see [\[8\]\)](#page-17-3) shall configure register

Implementation hint: The Mcu module shall be initialized before initializing the Can

Implementation hint: If the Can module uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the

The sequence of initialization of different drivers is partly specified in [\[7\].](#page-17-4)

**[SWS\_Can\_00244]** ⌈ The Can module shall use the synchronous APIs of the

underlying MCAL drivers and shall not provide callback functions that can be called

Thus the type of connection between µC and CAN Hardware Unit has only impact on

**[SWS\_Can\_00280]** ⌈ In special hardware cases, the Can module shall poll for events

**[SWS\_Can\_00281]** ⌈ The Can module shall use the OsCounter provided by the system service for timeout detection in case the hardware does not react in the

expected time (hardware malfunction) to prevent endless loops.⌋ ()

<span id="page-20-1"></span>**5.1 Static Configuration**

<span id="page-20-2"></span>modules for their configuration.

**5.2 Driver Services**

(SRS\_BSW\_00377)

module.

Can module.

by the MCAL drivers.⌋ ()

**5.3 System Services**

of the hardware.⌋ ()

 3

<span id="page-20-3"></span>implementation and not on the API.

22 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Implementation hint: The blocking time of the Can module function that is waiting for

Can\_MainFunction\_Read) trigger period, because the CAN main functions can't be

**[SWS\_Can\_00058]** ⌈ The Can module interacts among other modules (eg. Default Error Tracer (DET), Ecu State Manager (ECUM)) with the CanIf module in a direct way. This document never specifies the actual origin of a request or the actual destination of a notification. The driver only sees the CanIf module as origin and

hardware reaction shall be shorter than the CAN main function (i.e.

<span id="page-21-0"></span>used for that purpose.

**5.4 Can module Users**

destination.⌋ (SRS\_SPAL\_12092)

23 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00436]** ⌈ Can\_GeneralTypes.h shall contain all types and constants that

are shared among the AUTOSAR CAN modules Can, CanIf and CanTrcv.⌋ ()

<span id="page-22-0"></span>**5.5 File structure**

SWS\_Can\_00238, SWS\_Can\_00242

SWS\_Can\_00079

SWS\_Can\_00250

SWS\_Can\_00022

SWS\_Can\_00999

SWS\_Can\_00033

SWS\_Can\_00024

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00079

SWS\_Can\_00079

SWS\_Can\_00079

SWS\_Can\_00232, SWS\_Can\_00233

SWS\_Can\_00026, SWS\_Can\_00513, SWS\_Can\_00514, SWS\_Can\_00518, SWS\_Can\_00519, SWS\_Can\_91006,

24 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Can\_00214, SWS\_Can\_00231,

<span id="page-23-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

configuration

SRS\_BSW\_00164 The Implementation of interrupt

or modules

SRS\_BSW\_00167 All AUTOSAR Basic Software

plausibility checks

SRS\_BSW\_00168 SW components shall be tested by a

the Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

independent

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00323 All AUTOSAR Basic Software

function

horizontal interfaces

**Requirement Description Satisfied by**

(MCAL) may not have hard coded

language shall conform to the MISRA C 2012 Standard.

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers

Modules shall provide configuration rules and constraints to enable

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

SRS\_BSW\_00307 Global variables naming convention SWS\_Can\_00999

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly

assigning the const keyword

Modules shall check passed API

parameters for validity

shall be compiler and platform

SWS\_Can\_91007, SWS\_Can\_91017,

SWS\_Can\_00039, SWS\_Can\_00104

SWS\_Can\_00999, SWS\_Can\_91002

SWS\_Can\_91018

SWS\_Can\_00999

SWS\_Can\_00079

SWS\_Can\_00999

SWS\_Can\_00021

SWS\_Can\_00077

SWS\_Can\_00999

SWS\_Can\_00506

SWS\_Can\_00223

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00031

SWS\_Can\_00089, SWS\_Can\_00506, SWS\_Can\_91011, SWS\_Can\_91012

SRS\_BSW\_00325 The runtime of interrupt service

kept short

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

information

SRS\_BSW\_00342 It shall be possible to create an

even mixed

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00353 All integer type definitions of target

type header

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software

possible

header

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00357 For success/failure of an API call a

place

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

routines and functions that are running in interrupt context shall be

instead of functions where source code is used and runtime is critical

strictly separate error and status

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

instances of BSW drivers shall be in

and compiler specific scope shall be placed and organized in a single

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

Modules shall not return specific development error codes via the API

each AUTOSAR Basic Software Module shall be named according

the defined convention

SRS\_BSW\_00337 Classification of development errors SWS\_Can\_00026, SWS\_Can\_00104

25 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SWS\_Can\_00271, SWS\_Can\_00364

SWS\_Can\_00239

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00089

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00021

SWS\_Can\_00021

SWS\_Can\_91016

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00223

SWS\_Can\_00103, SWS\_Can\_00512, SWS\_Can\_00517, SWS\_Can\_91005,

26 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return

SRS\_BSW\_00378 AUTOSAR shall provide a boolean

type

SRS\_BSW\_00383 The Basic Software Module

description

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00398 The link-time configuration is

linking

dependencies

SRS\_BSW\_00397 The configuration parameters in pre-

compilation starts

SRS\_BSW\_00399 Parameter-sets shall be located in a

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00404 BSW Modules shall support postbuild configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00409 All production code error ID symbols

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer to

parameter

done

loaded after the code

a module specific types

specifications shall specify which other configuration files from other modules they use at least in the

SRS\_BSW\_00385 List possible error notifications SWS\_Can\_00104

configuration for detecting an error

specifications shall list all configuration parameter

compile time are fixed before

achieved on object code basis in the stage after compiling and before

separate segment and shall be

multiple sets of parameters after code has been loaded and started

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

instances of BSW modules shall be

a configuration structure as single

SRS\_BSW\_00415 Interfaces which are provided SWS\_Can\_00999

SWS\_Can\_91005, SWS\_Can\_91016

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00110

SWS\_Can\_00112

SWS\_Can\_00999

SWS\_Can\_00291

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00031, SWS\_Can\_00108,

SWS\_Can\_00506, SWS\_Can\_00999

27 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

exclusively for one module shall be separated into a dedicated header

C shall report error events only after

information is done within the DEM

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to

template shall provide means to model the defined trigger conditions

consistency of data which is shared

documented in the BSW module

processing function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_Can\_00999

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

the BSW module shall follow the signature provided by RTE to invoke

BSW Modules Implementing Autosar

Application Software shall return a

servers via Rte\_Call API

and write/transmit data path

initialized shall be configurable

the DEM is fully operational.

file

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

enter a wait state

of schedulable objects

between BSW modules

description template

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00438 Configuration data shall be defined in a structure

SRS\_BSW\_00440 The callback function invocation by

SRS\_BSW\_00447 Standardizing Include file structure of

SRS\_BSW\_00449 BSW Service APIs used by Autosar

Service

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

sequence

SRS\_BSW\_00417 Software which is not part of the SW-

SWS\_Can\_00218

SWS\_Can\_00062

SWS\_Can\_00214

SWS\_Can\_00016

SWS\_Can\_00364

SWS\_Can\_00274

SWS\_Can\_00007

SWS\_Can\_00048

SWS\_Can\_00999

SWS\_Can\_00999

SWS\_Can\_00506

SWS\_Can\_00099

SWS\_Can\_00245, SWS\_Can\_00246

SWS\_Can\_00049, SWS\_Can\_00050

SWS\_Can\_00279, SWS\_Can\_00396

SWS\_Can\_00212, SWS\_Can\_00213,

SWS\_Can\_00017, SWS\_Can\_91010

SWS\_Can\_00235, SWS\_Can\_00271,

SWS\_Can\_00020, SWS\_Can\_00234

SWS\_Can\_00011, SWS\_Can\_00012

SWS\_Can\_00272, SWS\_Can\_00273,

28 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Std\_ReturnType

SRS\_Can\_01005 The CAN Interface shall perform a

SRS\_Can\_01041 The CAN Driver shall implement an

interface for initialization

of the CAN Controller.

reception indication service.

dynamic transmission request

transmission confirmation service

notification for controller wake-up

notification for bus-off state

from bus-off automatically

by polling or by an interrupt

consistency of received L-PDUs

shall be configurable to be detected

situation where a wakeup by bus occurs during the same time the transition to standby/sleep is in

lose messages in receive direction

detect notification events message object specific by CAN-Interrupt and

service to change the CAN controller

PDUs

SRS\_Can\_01042 The CAN Driver shall support

SRS\_Can\_01043 The CAN Driver shall provide a

SRS\_Can\_01045 The CAN Driver shall offer a

service

SRS\_Can\_01049 The CAN Driver shall provide a

SRS\_Can\_01051 The CAN Driver shall provide a

SRS\_Can\_01053 The CAN Driver shall provide a

SRS\_Can\_01054 The CAN Driver shall provide a

SRS\_Can\_01055 The CAN Driver shall provide a

SRS\_Can\_01060 The CAN driver shall not recover

SRS\_Can\_01122 The CAN driver shall support the

progress

SRS\_Can\_01125 The CAN stack shall ensure not to

produce 100% bus load

SRS\_Can\_01126 The CAN stack shall be able to

SRS\_Can\_01130 Receive Status Interface of CAN Interface

SRS\_Can\_01132 The CAN driver shall be able to

SRS\_Can\_01062 Each event for each CAN Controller

SRS\_Can\_01059 The CAN Driver shall guarantee data

mode.

events

sets

SRS\_BSW\_00453 BSW Modules shall be harmonized SWS\_Can\_00999

check for correct DLC of received

dynamic selection of configuration

service to enable/disable interrupts

SWS\_Can\_00277, SWS\_Can\_00401, SWS\_Can\_00402, SWS\_Can\_00403

SWS\_Can\_00236, SWS\_Can\_00237

SWS\_Can\_91002, SWS\_Can\_91009,

SWS\_Can\_00515, SWS\_Can\_00520

SWS\_Can\_00026, SWS\_Can\_00031, SWS\_Can\_00108, SWS\_Can\_00112

SWS\_Can\_00245, SWS\_Can\_00246

SWS\_Can\_00059, SWS\_Can\_00060

SWS\_Can\_00271, SWS\_Can\_00364

SWS\_Can\_00100

SWS\_Can\_00062

SWS\_Can\_00502

SWS\_Can\_00501

SWS\_Can\_91010

SWS\_Can\_00235

SWS\_Can\_00999

SWS\_Can\_00257

SWS\_Can\_00999

SWS\_Can\_00011

SWS\_Can\_00372

29 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

polling SRS\_Can\_01134 The CAN Driver shall support

multiplexed transmission

or several TX Hardware Objects

offer a CAN Controller specific interface for initialization

classic CAN and CAN FD frames

SRS\_CAN\_01167 - SWS\_Can\_91008

function to return the current CAN controller Rx and Tx error counters

AUTOSAR Basic Software shall implement notification mechanisms

static configuration of notification

error if the change of the operation mode leads to degradation of

wake-up conditions depending on the selected operation mode

initialized in a defined sequence

capabilities shall use application

from a wake-up interrupt shall report

an interface for initialization

of drivers and handlers

interface for de-initialization

SRS\_Can\_01135 It shall be possible to configure one

SRS\_Can\_01139 The CAN Interface and Driver shall

SRS\_Can\_01147 The CAN Driver shall not support remote frames

SRS\_Can\_01160 Padding of bytes due to discrete CAN FD DLC

SRS\_Can\_01162 The CAN Interface shall support

SRS\_Can\_01170 The CAN Driver shall provide a

SRS\_SPAL\_00157 All drivers and handlers of the

SRS\_SPAL\_12056 All driver modules shall allow the

mechanism

SRS\_SPAL\_12057 All driver modules shall implement

SRS\_SPAL\_12063 All driver modules shall only support raw value mode

running operations

SRS\_SPAL\_12064 All driver modules shall raise an

SRS\_SPAL\_12067 All driver modules shall set their

SRS\_SPAL\_12068 The modules of the MCAL shall be

SRS\_SPAL\_12069 All drivers of the SPAL that wake up

SRS\_SPAL\_12075 All drivers with random streaming

buffers

SRS\_SPAL\_12077 All drivers shall provide a non

the wake-up reason

blocking implementation

SRS\_Can\_01166 The CAN Driver shall implement an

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

SWS\_Can\_00089, SWS\_Can\_00091

30 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

SRS\_SPAL\_12092 The driver's API shall be accessed

SRS\_SPAL\_12125 All driver modules shall only initialize

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12163 All driver modules shall implement

SRS\_SPAL\_12169 All driver modules that provide

SRS\_SPAL\_12263 The implementation of all driver

at link time

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12448 All driver modules shall have a

SRS\_SPAL\_12461 Specific rules regarding initialization

SRS\_SPAL\_12462 The register initialization settings shall be published

SRS\_SPAL\_12463 The register initialization settings

specific behavior after a development error detection

all driver implementations

function

by its handler or manager

the configured resources

resetting the interrupt flags and calling the according notification

an interface for de-initialization

different operation modes shall provide a service for mode selection

modules shall allow the configuration of specific module parameter types

of controller registers shall apply to

shall be combined and forwarded

31 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<Can module name>\_<vendorID>\_<Vendor specific API name><driver

<span id="page-30-0"></span>**7 Functional specification**

See chapter [7.5](#page-41-0) for closer description of L-PDU transmission.

See chapter [7.6](#page-43-1) for closer description of L-PDU reception.

ID, Data Length and pointer to L-SDU as parameter.

specified in AUTOSAR\_SRS\_SPAL (see [\[3\]\)](#page-17-5).

ISR (if not done automatically by hardware). ⌋ ()

SRS\_SPAL\_12129)

the vector table entry.

**7.1 Driver scope**

several CAN controllers.

are generated.⌋ ()

abbreviation>()

The naming convention is as follows:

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

<span id="page-30-2"></span>**[SWS\_Can\_00284]** ⌈ In case several CAN Hardware Units (of same or different vendor) are implemented in one ECU the function names, and global variables of the Can modules shall be implemented such that no two functions with the same name

guidelines described in [\[2\].](#page-17-6)⌋ (SRS\_BSW\_00007, SRS\_BSW\_00306,

<span id="page-30-1"></span>SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330)

modules shall be implemented. ⌋ (SRS\_BSW\_00347)

for all CAN Hardware Unit interrupts that are needed. ⌋ (SRS\_BSW\_00164,

32 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Figure 7-1

**[SWS\_Can\_00246]** ⌈ The function Can\_Init shall change the module state to

**[SWS\_Can\_00245]** ⌈ The function Can\_Init shall initialize all CAN controllers according to their configuration.⌋ (SRS\_SPAL\_12057, SRS\_Can\_01041) Each CAN controller must then be started separately by calling the function

Hardware register settings that have impact on all CAN controllers inside the HW

The ECU State Manager module shall call Can\_Init at most once during runtime.

CAN\_READY, after initializing all controllers inside the HW Unit.⌋

SRS\_BSW\_00347 specifies the naming convention.

and CAN\_READY. Figure 7.1 shows the state machine.

Initial

**7.2 Driver State Machine**

CAN\_UNINIT. ⌋ (SRS\_BSW\_00406)

(SRS\_SPAL\_12057, SRS\_Can\_01041)

Implementation hint:

Implementation hint:

Can\_SetControllerMode(CAN\_CS\_STARTED).

Unit can only be set in the function Can\_Init.

**[SWS\_Can\_00385]** ⌈ The naming conventions shall be used only in that case, if multiple different CAN controller types on one ECU have to be supported. ⌋ ()

<span id="page-31-0"></span>conventions without any <driver abbreviation> extensions are sufficient.⌋ () See [\[5\]](#page-17-2) for description how several Can modules are handled by the CanIf module.

The Can module has a very simple state machine, with the two states CAN\_UNINIT

CAN\_UNINIT

CAN\_READY

Can\_Init() Can\_DeInit()

**[SWS\_Can\_00103]** ⌈ After power-up/reset, the Can module shall be in the state

**[SWS\_Can\_00386]** ⌈ If only one controller type is used, the original naming

33 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The CAN controller is not initialized. All registers belonging to the CAN module are in reset state, CAN interrupts are disabled. The CAN Controller is not participating on

**[SWS\_Can\_91009]** ⌈ The function Can\_DeInit shall change the module state to

Each CAN controller has complex state machines implemented in hardware. For simplification, the number of states is reduced to the following four basic states in this

Any CAN hardware access is encapsulated by functions of the Can module, but the

Can\_SetControllerMode. These services perform the necessary register settings that

These events are indicated either by an interrupt or by a status bit that is polled in the

The Can module does the register settings that are necessary to fulfill the required

Then it notifies the CanIf module with the corresponding callback function. The

The Can module does not check the actual state before it performs Can\_Write or

This chapter describes the required hardware behavior for the different controller

In case development errors are enabled and there is a not allowed transition requested by the upper layer, the Can module shall rise the development error

CAN\_UNINIT before de-initializing all controllers inside the HW unit⌋

The Can module offers the services Can\_Init, Can\_SetBaudrate and

There are two possibilities for triggering state changes by external events:

cause the required change of the hardware CAN controller state.

Can\_MainFunction\_BusOff or Can\_MainFunction\_Wakeup.

software state is then changed inside this callback function.

behavior (i.e. no hardware recovery in case of bus off).

**7.3.1 CAN Controller State Description**

(SRS\_Can\_01166)

<span id="page-32-0"></span>Refer to [SWS\_Can\_91010].

 Bus-off event HW wakeup event

CAN\_E\_TRANSITION.

**CAN controller state UNINIT**

**CAN controller state STOPPED**

<span id="page-32-1"></span>raises callbacks.

states.

the CAN bus.

**7.3 CAN Controller State Machine**

description: UNINIT, STOPPED, STARTED and SLEEP.

Can module does not memorize the state changes.

34 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

In this state the CAN Controller is initialized but does not participate on the bus. In

(Example: For many controllers entering an 'initialization'-mode causes the controller

addition, error frames and acknowledges must not be sent.

to be stopped.)

35 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**CAN controller state STARTED**

**CAN controller state SLEEP**

into STOPPED state.⌋ ()

<span id="page-34-0"></span>logical SLEEP state is active.⌋ ()

and is not part of the Can module.

EcuM\_CheckWakeup).

all valid state transitions.

**7.3.2 CAN Controller State Transitions**

mode causes the controller to be started.

The controller is in a normal operation mode with complete functionality, which means it participates in the network. For many controllers leaving the 'initialization'-

The hardware settings only differ from state STOPPED for CAN hardware that

support a sleep mode (wake-up over CAN bus directly supported by CAN hardware).

**[SWS\_Can\_00257]** ⌈ When the CAN hardware supports sleep mode and is triggered to transition into SLEEP state, the Can module shall set the controller to the SLEEP state from which the hardware can be woken over CAN Bus.⌋ (SRS\_SPAL\_12067)

**[SWS\_Can\_00258]** ⌈ When the CAN hardware does not support sleep mode and is triggered to transition into SLEEP state, the Can module shall emulate a logical SLEEP state from which it returns only, when it is triggered by software to transition

**[SWS\_Can\_00404]** ⌈ The CAN hardware shall remain in state STOPPED, while the

A state transition is triggered by software with the function Can\_SetControllerMode with the required transition as parameter. A successful state transition triggered by software is notified by the callback function (CanIf\_ControllerModeIndication). The monitoring whether the requested state is achieved is part of an upper layer module

Some transitions are triggered by events on the bus (hardware). These transitions cause a notification by means of a callback function (CanIf\_ControllerBusOff,

The behavior for invalid transitions in production code is undefined. Figure 7-2 shows

SLEEP

Can\_DeInit()

36 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00259]** ⌈ The function Can\_Init shall set all CAN controllers in the state

CAN\_UNINIT or the CAN controllers are not in state UNINIT, it shall raise the error CAN\_E\_TRANSITION (Compare to [SWS\\_Can\\_00174](#page-57-1) and [SWS\\_Can\\_00408\)](#page-57-2).

UNINIT

PowerOff

STOPPED

Can\_DeInit()

PowerON reset

STARTED

**7.3.3 State transition caused by function Can\_Init**

 UNINIT STOPPED (for all controllers in HW unit) software triggered by the function call Can\_Init

 does configuration for all CAN controllers inside HW Unit All control registers are set according to the static configuration.

When the function Can\_Init is entered and the Can module is not in state

<span id="page-35-0"></span>Figure 7-2

STOPPED.⌋ ()

37 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-36-0"></span>**7.3.4 State transition caused by function Can\_SetBaudrate**

- software triggered by the function call Can\_SetBaudrate

shall maintain the CAN controller in the state STOPPED.⌋ ()

CAN controller registers are set according to the static configurations.

**7.3.5 State transition caused by function Can\_SetControllerMode**

The software can trigger a CAN controller state transition with the function

successful state transition about the new state. The monitoring whether the

- changes the CAN controller configuration

E\_NOT\_OK.⌋ ()

<span id="page-36-1"></span>network are not set.⌋ ()

Can module.

ControllerId.⌋ ()

- STOPPED -> STOPPED; SLEEP -> SLEEP; STARTED -> STARTED

**[SWS\_Can\_00256]** ⌈ If the call of Can\_SetBaudrate() would cause a re-initialization of the CAN Controller and the CAN Controller is not in state STOPPED, it shall return

**[SWS\_Can\_00260]** ⌈ If re-initialization is necessary the function Can\_SetBaudrate

**[SWS\_Can\_00422]** ⌈ If re-initialization is necessary the function Can\_SetBaudrate shall ensure that any settings that will cause the CAN controller to participate in the

Can\_SetControllerMode. Depending on the CAN hardware, a change of a register setting to transition to a new CAN controller state may take over only after a delay. The Can module notifies the upper layer (CanIf\_ControllerModeIndication) after a

requested state is achieved is part of an upper layer module and is not part of the

**[SWS\_Can\_00370]** ⌈ The function Can\_Mainfunction\_Mode shall poll a flag of the CAN status register until the flag signals that the change takes effect and notify the upper layer with function CanIf\_ControllerModeIndication about a successful state transition referring to the corresponding CAN controller with the abstract CanIf

**[SWS\_Can\_00398]** ⌈ The function Can\_SetControllerMode shall use the system service GetCounterValue for timeout monitoring to avoid blocking functions.⌋ ()

maximum time CanTimeoutDuration is elapsed, the function

continue to poll the flag.⌋ (SRS\_SPAL\_12077)

**[SWS\_Can\_00372]** ⌈ In case the flag signals that the change takes no effect and the

Can\_SetControllerMode shall be left and the function Can\_Mainfunction\_Mode shall

**[SWS\_Can\_00373]** ⌈ The function Can\_Mainfunction\_Mode shall call the function CanIf\_ControllerModeIndication to notify the upper layer about a successful state transition of the corresponding CAN controller referred by abstract CanIf ControllerId, in case the state transition was triggered by function Can\_SetControllerMode.⌋ ()

38 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**State transition caused by function Can\_SetControllerMode**

**[SWS\_Can\_00261]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STARTED) shall set the hardware registers in a way that makes the CAN controller participating

**[SWS\_Can\_00262]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STARTED) shall wait for limited time until the CAN controller is fully operational. Compare to

Transmit requests that are initiated before the CAN controller is operational get lost.

(CAN\_CS\_STARTED) is entered and the CAN controller is not in state STOPPED it

**[SWS\_Can\_00263]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STOPPED) shall set the bits inside the CAN hardware such that the CAN controller stops

**[SWS\_Can\_00264]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STOPPED) shall wait for a limited time until the CAN controller is really switched off. Compare to

**[SWS\_Can\_00267]** ⌈ If the CAN HW does not support a sleep mode, the transition from SLEEP to STOPPED shall return from the logical sleep mode, but have no effect to the CAN controller state (as the controller is already in stopped state).⌋ ()

**[SWS\_Can\_00268]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STOPPED) shall wait for a limited time until the CAN controller is in STOPPED state. Compare to

**[SWS\_Can\_00282]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_STOPPED)

indications. The sending entities might get a confirmation timeout and need to be

The only indicator for operability is the reception of TX confirmations or RX

shall detect a invalid state transition (Compare to [SWS\\_Can\\_00200\)](#page-61-0).⌋ ()

**[SWS\_Can\_00409]** ⌈ When the function Can\_SetControllerMode

**State transition caused by function Can\_SetControllerMode**

**(CAN\_CS\_STARTED)**

on the network.⌋ ()

SWS\_Can\_00398.⌋ ()

able to cope with that.

**(CAN\_CS\_STOPPED)**

SWS\_Can\_00398.⌋ ()

SWS\_Can\_00398.⌋ ()

shall cancel pending messages. ⌋ ()

 STARTED STOPPED SLEEP STOPPED software triggered

participating on the network.⌋ ()

STOPPED STARTED

software triggered

39 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00269]** ⌈ The Can module shall not further process the L-PDU that

**State transition caused by function Can\_SetControllerMode(CAN\_CS\_SLEEP)**

**[SWS\_Can\_00265]** ⌈ The function Can\_SetControllerMode(CAN\_CS\_SLEEP) shall

Can\_SetControllerMode(CAN\_CS\_SLEEP) shall wait for a limited time until the CAN controller is in SLEEP state and it is assured that the CAN hardware is wake able.

**[SWS\_Can\_00290]** ⌈ If the CAN HW does not support a sleep mode, the function Can\_SetControllerMode(CAN\_CS\_SLEEP) shall set the CAN controller to the logical

**[SWS\_Can\_00411]** ⌈ When the function Can\_SetControllerMode(CAN\_CS\_SLEEP) is entered and the CAN controller is neither in state STOPPED nor in state SLEEP, it

**State transition caused by Hardware Wakeup (triggered by wake-up event from** 

**[SWS\_Can\_00405]** ⌈ This logical sleep mode shall left only, if function

shall detect a invalid state transition (Compare to [SWS\\_Can\\_00200\)](#page-61-0).⌋ ()

The ECU Statemanager module is notified with the function

bus), the CAN controller shall transition into the state STOPPED.⌋ ()

This state transition will only occur when sleep mode is supported by hardware.

**[SWS\_Can\_00270]** ⌈ On hardware wakeup (triggered by a wake-up event from CAN

**[SWS\_Can\_00271]** ⌈ On hardware wakeup (triggered by a wake-up event from CAN bus), the Can module shall call the function EcuM\_CheckWakeup either in interrupt context or in the context of Can\_MainFunction\_Wakeup.⌋ (SRS\_BSW\_00375,

Can\_SetControllerMode(CAN\_CS\_STOPPED) is called.⌋ ()

<span id="page-38-0"></span>**7.3.6 State transition caused by Hardware Events**

**[SWS\_Can\_00266]** ⌈ If the CAN HW does support a sleep mode, the function

 STOPPED SLEEP software triggered

set the controller into sleep mode.⌋ ()

Compare to SWS\_Can\_00398.⌋ ()

sleep mode.⌋ ()

**CAN bus)**

SLEEP STOPPED

EcuM\_CheckWakeup

SRS\_SPAL\_12069, SRS\_Can\_01054)

caused a wake-up.⌋ ()

triggered by incoming L-PDUs

40 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CAN controller specific settings for each CAN controller⌋ (SRS\_BSW\_00101)

The ECU State Manager module shall initialize the Can module during startup phase by calling the function Can\_Init before using any other functions of the Can module.

<span id="page-39-2"></span>**[SWS\_Can\_00048]** ⌈ In case of a CAN bus wake-up during sleep transition, the function Can\_SetControllerMode(CAN\_CS\_STOPPED) shall return E\_NOT\_OK.⌋

**State transition caused by Bus-Off (triggered by state change of CAN** 

triggered by hardware if the CAN controller reaches bus-off state

the abstract CanIf ControllerId.⌋ (SRS\_Can\_01055)

participate on the network anymore. ⌋ (SRS\_Can\_01060)

<span id="page-39-0"></span>**7.3.7 State transition caused by function Can\_DeInit** 

- software triggered by the function call Can\_DeInit

state UNINIT⌋ (SRS\_Can\_01166, SRS\_Can\_01053)

<span id="page-39-1"></span>**7.4 Can module/Controller Initialization**

Common setting for the complete CAN HW unit

static variables, including flags,

**[SWS\_Can\_00250]** ⌈ The function Can\_Init shall initialize:

The CanIf module is notified with the function CanIf\_ControllerBusOff after

**[SWS\_Can\_00272]** ⌈ After bus-off detection, the CAN controller shall transition to the state STOPPED and the Can module shall ensure that the CAN controller doesn't

**[SWS\_Can\_00273]** ⌈ After bus-off detection, the Can module shall cancel still

- STOPPED -> UNINIT; SLEEP -> UNINIT (for all controllers in HW unit)

**[SWS\_Can\_91010]** ⌈ The function Can\_DeInit shall set all CAN controllers in the

CAN\_READY or any of the CAN controllers is in state STARTED, it shall raise the error CAN\_E\_TRANSITION (Refer to [SWS\_Can\_91011] and [SWS\_Can\_91012]).

When the function Can\_DeInit is entered and the Can module is not in state

- prepares all CAN controllers inside HW Unit to be re-configured

**[SWS\_Can\_00274]** ⌈ The Can module shall disable or suppress automatic bus-off

STOPPED state is reached referring to the corresponding CAN controller with

(SRS\_Can\_01122)

**[SWS\_Can\_00020]** ⌈

STARTED STOPPED

pending messages. ⌋ (SRS\_Can\_01060)

recovery.⌋ (SRS\_Can\_01060)

**controller)**

41 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00053]** ⌈ Can\_Init shall not change registers of CAN controller Hardware

 **[SWS\_Can\_00407]** ⌈ If the hardware allows for only one usage of the register, the Can module implementing that functionality is responsible initializing the

If the register can affect several hardware modules and if it is an I/O register it

One-time writable registers that require initialization directly after reset shall be

**[SWS\_Can\_00056]** ⌈ Post-Build configuration elements that are marked as 'multiple' ('M' or 'x') in chapter [10](#page-80-0) can be selected by passing the pointer 'Config' to the init

**[SWS\_Can\_00062]** ⌈ If Can\_SetBaudrate determines that the aimed configuration change requires a re-initialization and the CAN Controller is in STOPPED, the function Can\_SetBaudrate shall re-initialize the CAN controller and the controller

If re-initialization is necessary, the CAN Controller has to be switched to STOPPED before Can\_SetBaudrate() can be executed and the new baud rate configuration can

**[SWS\_Can\_00255]** ⌈ The function Can\_SetBaudrate shall only affect register areas

**[SWS\_Can\_00021]** ⌈ The desired CAN controller configuration can be selected with the parameter Config. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405,

**[SWS\_Can\_00291]** ⌈ Config is a pointer into an array of implementation specific data structure stored in ROM. The different controller configuration sets are located as

The possible values for Config are provided by the configuration description (see

The Can module configuration defines the global CAN HW Unit settings and

The Can module shall apply the following rules regarding initialization of controller

If the register can affect several hardware modules and if it is not an I/O

resources that are not used. ⌋ (SRS\_SPAL\_12125)

shall be initialized by the PORT driver.

initialized by the startup code.

SRS\_SPAL\_12263, SRS\_SPAL\_12265)

data structures in ROM.⌋ (SRS\_BSW\_00438)

references to the default CAN controller configuration sets.

(SRS\_SPAL\_12461)

function of the module. ⌋ ()

be applied.

chapter [10\)](#page-80-0).

register it shall be initialized by the MCU driver.

specific settings.⌋ (SRS\_Can\_01139, SRS\_Can\_01042)

that contain specific configuration for a single CAN controller. ⌋ ()

All other registers shall be initialized by the startup code.⌋

registers:

register.

42 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-41-1"></span>**Figure 7-3: Example of assignment of HTHs and HRHs to the Hardware Objects. The numbering of HTHs and HRHs are implementation specific. The chosen numbering is only an example.**

<span id="page-41-2"></span>**[SWS\_Can\_00276]** ⌈ The function Can\_Write shall store the swPduHandle that is

The feature of [SWS\\_Can\\_00276](#page-41-2) is used to reduce time for searching in the CanIf

**[SWS\_Can\_00016]** ⌈ The Can module shall call CanIf\_TxConfirmation to indicate a successful transmission. It shall either called by the TX-interrupt service routine of the corresponding HW resource or inside the Can\_MainFunction\_Write in case of

CanIf\_TxConfirmation for this request where the swPduHandle is given as

given inside the parameter PduInfo until the Can module calls the

On L-PDU transmission, the Can module converts the L-PDU contents ID and Data Length to a hardware specific format (if necessary) and triggers the transmission.

**[SWS\_Can\_00059]** ⌈ Data mapping by CAN to memory is defined in a way that the CAN data byte which is sent out first is array element 0, the CAN data byte which is sent out last is array element 7 or 63 in case of CAN FD.⌋ (SRS\_SPAL\_12063)

**[SWS\_Can\_00427]** ⌈ If the presentation inside the CAN Hardware buffer differs from AUTOSAR definition, the Can module must provide an adapted SDU-Buffer for the

configured. The CanIf module provides the HTH as parameter of the TX request. See

ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU ID DLC SDU

Message Objects of CAN Hardware

**[SWS\_Can\_00100]** ⌈ Several TX hardware objects with unique HTHs may be

[Figure 7-3](#page-41-1) for a possible configuration.⌋ (SRS\_Can\_01135)

<span id="page-41-0"></span>**7.5 L-PDU transmission**

upper layers.⌋ ()

HRH = 0 HRH = 1 unused HRH = 2 HRH = 3 unused HTH = 4 HTH = 5

parameter. ⌋ ()

module implementation.

polling mode.⌋ (SRS\_Can\_01051)

43 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Multiplexed transmission can be used to avoid outer/inner priority inversion (see

"CanHwObjectCount") shall be assigned by one HTH to represent one transmit

**[SWS\_Can\_00402]** ⌈ The Can module shall support multiplexed transmission

 Multiple transmit hardware objects, which are grouped to a transmit entity can be filled over the same register set, and the microcontroller stores the L-PDU into a

The Hardware provides registers or functions to identify a free transmit hardware

**[SWS\_Can\_00403]** ⌈ The Can module shall support multiplexed transmission for devices, which send L-PDUs in order of L-PDU priority.⌋ (SRS\_Can\_01134)

Note: Ordering of L-PDUs by priority avoids inner priority inversion of the L-PDUs

Note: Software emulation of priority handling should be avoided, because the

Another possibility to avoid inner priority inversion is the configuration of all HTHs to be Full-CAN if the CAN hardware is able to prioritize upon transmission using the

Transmission" is statically configurable (ON | OFF) at pre-compile time.⌋

**[SWS\_Can\_00401]** ⌈ Several transmit hardware objects (defined by

object within a transmit entity.⌋ (SRS\_Can\_01134)

assigned to a Basic-CAN configured for multiplexed transmission.

overhead would void the advantage of the multiplexed transmission.

entity to the upper layer.⌋ (SRS\_Can\_01134)

mechanisms for devices where either

free buffer autonomously,

CAN ID or related priority field.

**[SWS\_Can\_00277]** ⌈ The Can module shall allow that the functionality "Multiplexed

<span id="page-42-0"></span>**7.5.1 Priority Inversion**

chapter 2.1).

or

(SRS\_Can\_01134)

44 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Figure 7-4: Example of assignment of HTHs and HRHs to the Hardware Objects with multiplexed transmission. The numbering of HTHs and HRHs are implementation specific. The chosen numbering is only an example.**

<span id="page-43-1"></span>**[SWS\_Can\_00011]** ⌈ The Can module shall directly copy the data from the upper layer buffers. It is the responsibility of the upper layer to keep the buffer consistent until return of function call (Can\_Write).⌋ (SRS\_SPAL\_12075, SRS\_Can\_01059)

<span id="page-43-0"></span>**7.5.2 Transmit Data Consistency**

45 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-44-0"></span>**7.6 L-PDU reception**

(SRS\_SPAL\_12063)

<span id="page-44-1"></span>SRS\_Can\_01162)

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

**[SWS\_Can\_00490]** ⌈ Controllers that do not support a hardware FIFO often provide

hardware objects take over when the primary hardware object is busy. The number

the capabilities to implement a shadow buffer mechanism, where additional

of hardware objects is configured via "CanHwObjectCount".⌋ ()

convert the ID to a standardized format since the Upper layer (CANIF) does not know whether the received CAN frame is a Standard CAN frame or Extended CAN frame. In case of an Extended CAN frame, MSB of a received CAN frame ID needs to be

46 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00395]** ⌈ Can module shall raise the runtime error CAN\_E\_DATALOST

The system designer shall assure that the runtime for message reception (interrupt

driven or polling) correlates with the fasted possible reception in the system.

**Figure 7-5: Example of assignment of same HRHs to multiple Hardware Objects The chosen numbering is only an example.**

**[SWS\_Can\_00299]** ⌈ The Can module shall copy the L-SDU in a shadow buffer after reception, if the RX buffer cannot be protected (locked) by CAN Hardware against

**[SWS\_Can\_00300]** ⌈ The Can module shall copy the L-SDU in a shadow buffer, if

The complete RX processing (including copying to destination layer, e.g. COM) is

**[SWS\_Can\_00012]** ⌈ The Can module shall guarantee that neither the ISRs nor the function Can\_MainFunction\_Read can be interrupted by itself. The CAN hardware (or shadow) buffer is always consistent, because it is written and read in sequence in

exactly one function that is never interrupted by itself.⌋ (SRS\_Can\_01059) If the CAN hardware cannot be configured to lock the RX hardware object after reception (hardware feature), it could happen that the hardware buffer is overwritten by a newly arrived message. In this case, the CAN controller detects an "overwrite"

If the CAN hardware can be configured to lock the RX hardware object after reception, it could happen that the newly arrived message cannot be stored to the hardware buffer. In this case, the CAN controller detects an "overrun" event, if

overwriting by a newly received message.⌋ ()

Can\_MainFunction\_Read.

event, if supported by hardware.

supported by hardware.

Implementation Hint:

the CAN Hardware is not globally accessible.⌋ ()

in case of "overwrite" or "overrun" event detection.⌋ ()

done in the context of the RX interrupt or in the context of the

47 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The Can module handles wakeups that can be detected by the Can controller itself and not via the Can transceiver. There are two possible scenarios: wakeup by

For wakeup by interrupt, an ISR of the Can module is called when the hardware

EcuM\_CheckWakeup in turn. The parameter passed to EcuM\_CheckWakeup shall

The ECU State Manager will then set up the MCU and call the Can module back via

When wakeup events are detected by polling, the ECU State Manager will cyclically

Can\_CheckWakeup will check if there was a wakeup detected by a Can controller and return the result. The CAN driver will then inform the ECU State Manager of the

The wakeup validation to prevent false wakeup events, will be done by the ECU State Manager and the Can Interface afterwards and without any help from the Can

The Can module offers only an event triggered notification interface to the CanIf

**[SWS\_Can\_00099]** ⌈ The hardware events may be detected by an interrupt or by polling status flags of the hardware objects. The configuration possibilities regarding polling is hardware dependent (i.e. which events can be polled, which events need to

For a general description of the wakeup mechanisms and wakeup sequence

**[SWS\_Can\_00364]** ⌈ If the ISR for wakeup events is called, it shall call

configuration parameter.⌋ (SRS\_BSW\_00375, SRS\_SPAL\_12069,

call Can\_CheckWakeup via the Can Interface as before. In both cases,

the Can Interface, resulting in a call to Can\_CheckWakeup.

<span id="page-46-1"></span>diagrams refer to Specification of ECU State Manager [\[7\].](#page-17-4)

module. Each notification is represented by a callback function.

be polled), and not restricted by this standard. ⌋ (SRS\_Can\_01132)

interrupts at all are used (complete polling). ⌋ (SRS\_Can\_01062)

**[SWS\_Can\_00007]** ⌈ It shall be possible to configure the driver such that no

The configuration of what is and is not polled by the Can module is internal to the driver, and not visible outside the module. The polling is done inside the CAN main

appropriate callback function. Then the call context is not the ISR but the CAN main function. The implementation of all callback functions shall be done as if the call

functions (Can\_MainFunction\_xxx). Also the polled events are notified by the

wakeup event via EcuM\_SetWakeupEvent.

**7.8 Notification concept**

context was the ISR.

be the ID of the wakeup source referenced by the CanWakeupSourceRef

<span id="page-46-0"></span>**7.7 Wakeup concept**

detects the wakeup.

SRS\_Can\_01054)

module.

interrupt and wakeup by polling.

48 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

(c) ICOM is a separate hardware component with its own Communication

Controller

(b) ICOM is a functional hardware

extension of the existing Communication Controller

For further details see also description of the CAN main functions

A routine must satisfy the following conditions to be reentrant:

It does not use the hardware in a non-atomic way.

be implemented thread-safe (for example by using mutexes):

specific instance of the function. It does not call non-reentrant functions.

write to same TX Handles not allowed)

all hardware objects are busy).

**7.10Pretended Networking**

(a) ICOM Software implementation: ICOM features are exclusively implemented in software, reusing

<span id="page-47-0"></span>Can\_MainFunction\_Wakeup.

**7.9 Reentrancy issues**

CanIf\_Transmit.

Can\_MainFunction\_Read, Can\_MainFunction\_Write, Can\_MainFunction\_BusOff and

It uses all shared variables in an atomic way, unless each is allocated to a

Transmit requests are simply forwarded by the CanIf module inside the function

Further (preemptive) calls will return with CAN\_BUSY when the write can't be performed re-entrant. (example: write to different hardware TX Handles allowed,

The function CanIf\_Transmit is re-entrant. Therefore the function Can\_Write needs to

In case of CAN\_BUSY the CanIf module queues that request. (same behavior as if

Can\_EnableCanInterrupts and Can\_DisableCanInterrupts may be called inside re-

The CAN main functions (i.e. Can\_MainFunction\_Read) shall not be interrupted by

Optimizing energy efficiency is becoming increasingly important in all automotive domains since energy consumption has direct impact on fuel consumption, CO2 emissions, and range of hybrid or all electric vehicles. The concept of *Pretended* 

entrant functions. Therefore these functions also need to be reentrant. All other services don't need to be implemented as reentrant functions.

<span id="page-47-1"></span>themselves. Therefore these CAN main functions are not reentrant.

*Networking* has a high potential for energy reduction on ECU level.

49 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanIf\_CurrentIcomConfiguration shall be called with the parameter Error set to

**[SWS\_Can\_00464]** ⌈ CanDrv is responsible to perform reconfiguration of the CAN Controller (incl. ICOM) according to the CanIcomConfig parameters for the selected

Figure 7-6: Possible ICOM implementations

The use of *Intelligent Communication Controllers* (ICOM) supports those features (no specific hardware implementation mandatory). If some or all of the functionality of an ECU is temporarily not required, e.g., based on the vehicle state, the ECU can enter a "Pretended Networking" mode. In this mode, the MCU and/or peripherals are switched into a low-power mode. Only the ICOM and the connected transceivers stay active. The ICOM generates a wakeup event, caused by, e.g. a received bus

Depending on the ICOM implementation, message ID and payload of received messages may either be evaluated and filtered completely in hardware, require a callback mechanism in software. As shown in Figure 7-6, the ECU implementation can be divided into three possible variants – Approach (a) software approach, without specific hardware to support Pretended Networking. Approach (b) depicts a functional hardware extension of a communication controller and approach (c) shows a hardware variant with a 2nd extended communication controller for wakeup handling. All variants and ICOM implementations shall be supported by Pretended

Depending on the hardware implementation, the ICOM is also able to send messages. By using the ICOM to continue to send, e.g., status messages, other nodes that rely on that message are not affected by an ECU in Pretended

Furthermore, Pretended Networking aims at reducing wakeup response time, i.e., the time between a wakeup event and valid behavior of an ECU. By using the ICOM to save relevant messages during activated Pretended Networking mode, the application has access to the last valid signal values directly after resuming operation. Therefore, the ECU can immediately respond to a user request after wakeup and does not have to wait until the according message is received again.

**[SWS\_Can\_00497]** ⌈ The CAN driver shall deactivate Pretended Networking after

**[SWS\_Can\_00462]** ⌈ Pretended Networking shall be activated by calling Can\_SetIcomConfiguration() with a configuration ID not set to 0.⌋ **()**

message, when the ECU needs to resume operation.

<span id="page-48-0"></span>**7.10.1 Support Pretended Networking mode handling**

**[SWS\_Can\_00467]** ⌈ If activation was successful then

initialization of the CAN controller.⌋ ()

**Activation of Pretended Networking:**

configuration (CanIcomConfigId).⌋ **()**

the existing Communication

Networking.

Networking mode.

Controller

50 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

ICOM\_SWITCH\_E\_OK referring to the corresponding CAN controller with the

CanIf\_CurrentIcomConfiguration shall be called with the parameter Error set to ICOM\_SWITCH\_E\_FAILED referring to the corresponding CAN controller with the

**[SWS\_Can\_00468]** ⌈ If Pretended Networking is activated CanDrv shall call

conditions of the CanIcomConfig (see CanIcomWakeupCauses).⌋ **()**

Can\_SetIcomConfiguration() with a configuration ID = 0. ⌋ **()**

the messages normally as configured in the normal configuration.⌋ **()**

**7.10.2 Support autonomous sending and receiving of messages**

mode shall be supported only if additional ICOM hardware is available. A configuration parameter defines if there is hardware support or not (Refer to

Can\_Write() requests with return value CAN\_BUSY.⌋ **()**

**Deactivation of Pretended Networking:**

ICOM\_SWITCH\_E\_FAILED otherwise.⌋ **()**

send messages in Pretended Networking mode.⌋ **()**

Pretended Networking Mode to CanIf.⌋ **()**

CanIcomVariant).⌋ **()**

CanIf\_RxIndication() if and only if the received message matches the wakeup

**[SWS\_Can\_00470]** ⌈ If Pretended Networking is activated CanDrv shall reject

**[SWS\_Can\_00498]** ⌈ The CAN driver shall deactivate Pretended Networking before

**[SWS\_Can\_00471]** ⌈ Pretended Networking shall be deactivated (i.e. CanDrv shall behave as when it is configured without Pretended Networking support) by calling

**[SWS\_Can\_00472]** ⌈ If Pretended Networking is deactivated CanDrv shall process

**[SWS\_Can\_00474]** ⌈ CAN driver shall inform CanIf about a configuration switch by calling CanIf\_CurrentIcomConfiguration referring to the corresponding CAN controller with the abstract CanIf ControllerId. The error parameter is set to ICOM\_SWITCH\_E\_OK if deactivation is successful and to

**[SWS\_Can\_00499]** ⌈ The CAN driver shall deactivate Pretended Networking before

<span id="page-49-0"></span>the CAN Controller is stopped by SetControllerMode(CAN\_CS\_STOPPED).⌋ **()**

**[SWS\_Can\_00477]** ⌈ Autonomous sending of messages in Pretended Networking

**[SWS\_Can\_00478]** ⌈ If the ICOM is implemented in software the controller shall not

**[SWS\_Can\_00479]** ⌈ CanDriver shall forward all received messages received during

the CAN Controller is started by SetControllerMode(CAN\_CS\_STARTED)⌋ ()

abstract CanIf ControllerId. If activation was not successful then

abstract CanIf ControllerId.⌋ **()**

*[hex]*

0x01 0x02 0x03 0x04

*[hex]*

51 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00104]** ⌈ The Can module shall be able to detect the following errors and exceptions depending on its configuration (default/production)⌋ (SRS\_BSW\_00337,

*Type or error Relevance Related error code Value* 

*Type or error Relevance Related error code Value* 

**[SWS\_Can\_00026]** ⌈ The Can module shall indicate errors that are caused by erroneous usage of the Can module API. This covers API parameter checks and call sequence errors. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00323, SRS\_SPAL\_00157)

**[SWS\_Can\_00091]** ⌈ After return of the DET the Can module's function that raised

**[SWS\_Can\_00089]** ⌈ The Can module's environment shall indicate development errors only in the return values of a function of the Can module when DET is switched on and the function provides a return value. The returned value is

the development error shall return immediately.⌋ (SRS\_SPAL\_12448)

<span id="page-50-3"></span>E\_NOT\_OK. ⌋ (SRS\_BSW\_00369, SRS\_BSW\_00386, SRS\_SPAL\_12448)

Development CAN\_E\_PARAM\_POINTER

CAN\_E\_PARAM\_HANDLE CAN\_E\_PARAM\_DATA\_LENGTH CAN\_E\_PARAM\_CONTROLLER

Development CAN\_E\_UNINIT 0x05

Development CAN\_E\_TRANSITION 0x06

Development CAN\_E\_PARAM\_BAUDRATE 0x07

Development CAN\_E\_ICOM\_CONFIG\_INVALID 0x08

Development CAN\_E\_INIT\_FAILED 0x09

Runtime CAN\_E\_DATALOST 0x01

<span id="page-50-0"></span>**7.11Error classification**

**7.11.1 Development Errors**

API Service called with

API Service used without

Invalid transition for the

Parameter Baudrate has

Invalid ICOM

Invalid configuration set

**7.11.2 Runtime Errors**

Received CAN message

**7.11.3 Transient Faults**

There are no transient faults.

wrong parameter

initialization

current mode

an invalid value

Configuration Id

<span id="page-50-2"></span>selection

is lost

<span id="page-50-1"></span>SRS\_BSW\_00385, SRS\_BSW\_00331)

52 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The Can module does not call the Diagnostic Event Manager, because there is no

CAN\_BUSY is reported via return value of the function Can\_Write. The CanIf module reacts according the sequence diagrams specified for the CanIf module.E\_NOT\_OK is reported via return value in case of a wakeup during transition to sleep mode.Bus-

For performance reasons some CAN controllers allow to use a Flexible Data-Rate feature called CAN FD (see "CAN with Flexible Data-Rate" specification). Indicated during the arbitration phase it is possible to switch to a higher baud rate during payload and CRC. This second baud rate has to be configured by extending CanControllerBaudrateConfig with CanControllerFdBaudrateConfig. If a baud rate is active which has a CAN FD configuration (see CanControllerFdBaudrateConfig) the CAN FD feature is enabled for this controller. The specified second baud rate is needed to support reception of CAN FD frames with bit rate switch (BRS). Whether the second baudrate is used for transmission or not depends on configuration parameter CanControllerTxBitRateSwitch (see CanControllerFdBaudrateConfig).

However, there may be cases where conventional CAN 2.0 messages need to be transmitted in networks supporting CAN-FD messages for example to facilitate CAN selective wakeup. In these cases it is necessary to support transmitting interleaved conventional CAN messages with CAN-FD messages. This can be achieved on frame level by using the two most significant bits of the CanId (see Can\_IdType, SWS\_Can\_00416) passed during Can\_Write to indicate which kind of frame shall be

CAN FD also supports an extended payload which allows the transmission of up to

CanControllerFdBaudrateConfig). Therefore, if the CAN Controller is in CAN FD mode (valid CanControllerFdBaudrateConfig) and the CAN FD flag is set in CanId passed to Can\_Write(), CanDrv supports the transmission of PDUs with a length up to 64 bytes. If there is a request to transmit a CAN FD frame and the CAN Controller is not in CAN FD mode (no CanControllerFdBaudrateConfig) the frame is sent as

64 bytes. This feature also depends on the CAN FD configuration (see

conventional CAN frame as long as the PDU length <= 8 bytes.

<span id="page-51-2"></span>off and Wake-up events are forwarded via notification callback functions.

<span id="page-51-0"></span>**7.11.4 Production Errors**

**7.11.5 Return Values**

**7.12 CAN FD Support**

used.

<span id="page-51-1"></span>production error code defined for the Can module.

53 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

The prefix of the function names may be changed in an implementation with several

Can\_GeneralTypes.h Can\_ControllerStateType

Can\_GeneralTypes.h Can\_ErrorStateType

Can\_GeneralTypes.h Can\_HwHandleType

Can\_GeneralTypes.h Can\_HwType

Can\_GeneralTypes.h Can\_IdType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

Os.h StatusType

Os.h TickRefType

Rte\_Os\_Type.h CounterType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Os.h TickType

EcuM EcuM.h EcuM\_WakeupSourceType

Icu Icu.h Icu\_ChannelType

ComStack\_Types.h PduLengthType

Can\_GeneralTypes.h Can\_PduType

ComStack\_Types.h IcomConfigIdType

ComStack\_Types.h IcomSwitch\_ErrorType

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

<span id="page-52-0"></span>**8 API specification**

**8.1 Imported types** 

**[SWS\_Can\_00222]**⌈

Can\_GeneralTypes

ComStack\_Types

Os

Std

⌋()

<span id="page-52-1"></span>Can modules as described in [\[SWS\\_Can\\_00284\]](#page-30-2).

54 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* This type unites PduId (swPduHandle), SduLength (length), SduData (sdu), and Can

This is the type of the external data structure containing the overall initialization data for the CAN driver and SFR settings affecting all controllers. Furthermore it contains pointers to controller configuration structures. The contents of the initialization data

<span id="page-53-0"></span>**8.2 Type definitions**

<span id="page-53-1"></span>**8.2.1 Can\_ConfigType**

*Name* Can\_ConfigType

structure are CAN hardware specific.

*Type* PduIdType

*Comment* --

*Type* uint8

*Type* Can\_IdType

*Comment* --

*Comment* --

*Comment* --

Id (id) for any CAN L-SDU.

*Type* uint8\*

**[SWS\_Can\_00413]**⌈

*Kind* Structure

*via* Can.h

**8.2.2 Can\_PduType**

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

<span id="page-53-2"></span>⌋()

55 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Standard 0..0x0FF 0..0x0FF

Extended 0..0xFFFF 0..0xFFFF

*Description* Represents the hardware object handles of a CAN hardware unit. For CAN hardware

units with more than 255 HW objects use extended range.

Standard32Bit 0..0x400007FF 0..0x400007FF

Extended32Bit 0..0xDFFFFFFF 0..0xDFFFFFFF

Represents the Identifier of an L-PDU. The two most significant bits specify the frame type: 00 CAN message with Standard CAN ID 01 CAN FD frame with Standard CAN ID 10 CAN message with Extended CAN ID 11 CAN FD frame with Extended CAN ID

*Available* 

**8.2.3 Can\_IdType**

**[SWS\_Can\_00416]**⌈

*Kind* Type

*from* uint32

*Derived* 

*Range*

*Description*

*Available* 

<span id="page-54-1"></span>⌋()

*Name* Can\_IdType

*via* Can\_GeneralTypes.h

**8.2.4 Can\_HwHandleType**

*Name* Can\_HwHandleType

*via* Can\_GeneralTypes.h

*Basetype Variation*

uint16 --

uint8 --

**[SWS\_Can\_00429]**⌈

*Kind* Type

*Derived from*

*Range*

*Available* 

⌋()

<span id="page-54-0"></span>⌋()

*via* Can\_GeneralTypes.h

56 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-55-0"></span>**8.2.5 Can\_HwType**

**[SWS\_CAN\_00496]**⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

**[SWS\_Can\_00039]**⌈

*Range* CAN\_

⌋(SRS\_BSW\_00331)

**[SWS\_Can\_91003]**⌈

*Available* 

<span id="page-55-1"></span>⌋()

*Name* Can\_HwType

CanId

Hoh

ControllerId

specific CanId.

**8.2.6 Extension to Std\_ReturnType**

*via* Can\_GeneralTypes.h

*via* Can\_GeneralTypes.h

<span id="page-55-2"></span>**8.2.7 Can\_ErrorStateType**

*Type* uint8

*Type* Can\_IdType

*Type* Can\_HwHandleType

controller

*Comment* Standard/Extended CAN ID of CAN L-PDU

*Comment* ID of the corresponding Hardware Object Range

*Comment* ControllerId provided by CanIf clearly identify the corresponding

This type defines a data structure which clearly provides an Hardware Object Handle including its corresponding CAN Controller and therefore CanDrv as well as the

BUSY 0x02 transmit request could not be processed because no transmit

object was available

*Description* Overlayed return value of Std\_ReturnType for CAN driver API Can\_Write()

57 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Name* Can\_ErrorStateType

CAN\_ERRORSTATE\_

CAN\_ERRORSTATE\_ PASSIVE --

CAN\_ERRORSTATE\_ BUSOFF --

*Description* Error states of a CAN controller.

*via* Can\_GeneralTypes.h

**8.2.8 Can\_ControllerStateType**

*Kind* Enumeration

*Name* Can\_ControllerStateType

*Available via* Can\_GeneralTypes.h

**8.3 Function definitions**

<span id="page-56-3"></span>**8.3.1.1 Can\_Init**

**[SWS\_Can\_00223]**⌈

**[SWS\_Can\_91013]**⌈

ACTIVE -- The CAN controller takes fully part in communication.

communication.

CAN\_CS\_UNINIT 0x00 CAN controller state UNINIT.

CAN\_CS\_STARTED 0x01 CAN controller state STARTED.

CAN\_CS\_STOPPED 0x02 CAN controller state STOPPED.

CAN\_CS\_SLEEP 0x03 CAN controller state SLEEP.

*Description* States that are used by the several ControllerMode functions.

<span id="page-56-2"></span>This is a list of functions provided for upper layer modules.

**8.3.1 Services affecting the complete hardware unit**

does not send active error frames.

The CAN controller does not take part in

The CAN controller takes part in communication, but

*Kind* Enumeration

*Range*

*Available* 

<span id="page-56-0"></span>⌋()

*Range*

<span id="page-56-1"></span>⌋()

58 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Symbolic names of the available configuration sets are provided by the configuration

<span id="page-57-1"></span>**[SWS\_Can\_00174]** ⌈ If development error detection for the Can module is enabled: The function Can\_Init shall raise the error CAN\_E\_TRANSITION if the driver is not in

<span id="page-57-2"></span>**[SWS\_Can\_00408]** ⌈ If development error detection for the Can module is enabled:

The function Can\_Init shall raise the error CAN\_E\_TRANSITION if the CAN

void Can\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

description of the Can module. See chapter [10](#page-80-0) about configuration description.

*Service Name* Can\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Can.h

state CAN\_UNINIT.⌋ ()

⌋(SRS\_BSW\_00358, SRS\_BSW\_00414)

<span id="page-57-0"></span>controllers are not in state UNINIT.⌋ ()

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

void Can\_Init (

)

*Parameters (in)* Config Pointer to driver configuration.

*Description* This function initializes the module.

const Can\_ConfigType\* Config

*Syntax*

59 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

⌋**(SRS\_Can\_01166, SRS\_BSW\_00336)**

**Note:** General behavior and constraints on de-initialization functions are specified by [SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232], [SWS\_BSW\_00233]

**Caveat:** Caller of the Can\_DeInit function has to be sure no CAN controller is in the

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

**8.3.1.3 Can\_DeInit**

**[SWS\_Can\_91002]**⌈

*Syntax*

<span id="page-58-0"></span>the parameter versionInfo is a null pointer.⌋ ()

*Service Name* Can\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x10

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Can.h

state STARTED

⌋()

60 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* This service shall set the baud rate configuration of the CAN controller. Depending on necessary baud rate modifications the controller might have to reset.

**[SWS\_Can\_91011]** ⌈ If development error detection for the Can module is enabled: The function Can\_DeInit shall raise the error CAN\_E\_TRANSITION if the driver is not

**[SWS\_Can\_91012]** ⌈ If development error detection for the Can module is enabled: The function Can\_DeInit shall raise the error CAN\_E\_TRANSITION if any of the CAN

in state CAN\_READY.⌋ (SRS\_BSW\_00369)

<span id="page-59-1"></span>**8.3.2.1 Can\_SetBaudrate**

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

<span id="page-59-0"></span>controllers is in state STARTED.⌋ (SRS\_BSW\_00369)

**8.3.2 Services affecting one single CAN Controller**

uint8 Controller,

BaudRateConfig

Std\_ReturnType Can\_SetBaudrate (

*Reentrancy* Reentrant for different Controllers. Non reentrant for the same Controller.

started

There might be several baud rate configurations available. The function Can\_SetBaudrate can be used to switch between different configurations. Depending on the old and new baud rate configuration only a subset of

parameters may be changed during runtime and a re-initialization of the CAN

Controller CAN controller, whose baud rate shall be set

BaudRateConfigID)

references a baud rate configuration by ID (see CanController

E\_OK: Service request accepted, setting of (new) baud rate

E\_NOT\_OK: Service request not accepted

uint16 BaudRateConfigID

61 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

occurred

E\_OK: request accepted

Controller CAN controller for which the status shall be changed

Transition Transition value to request new CAN controller state

E\_NOT\_OK: request not accepted, a development error

Controller might be avoidable.

SWS\_Can\_00259).

If the call of Can\_SetBaudrate will cause a re-initialization of the CAN

The CAN controller is in state STOPPED after (re-)initialization (see

and return E\_NOT\_OK if the parameter Controller is out of range.⌋ ()

<span id="page-60-0"></span>re-initialization of the CAN Controller E\_NO\_OK shall be returned.⌋ ()

uint8 Controller,

called (see SWS\_Can\_00256 and SWS\_Can\_00260).

E\_NOT\_OK if the driver is not yet initialized.⌋ ()

**8.3.2.2 Can\_SetControllerMode**

*Service Name* Can\_SetControllerMode

)

**[SWS\_Can\_00230]**⌈

*Service ID [hex]* 0x03

*(inout)* None

*Parameters (out)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Syntax*

Controller the CAN controller must be in state STOPPED when this function is

**[SWS\_Can\_00492]** ⌈ If development error detection for the Can module is enabled: The function Can\_SetBaudrate shall raise the error CAN\_E\_UNINIT and return

**[SWS\_Can\_00493]** ⌈ If development error detection for the Can module is enabled: The function Can\_SetBaudrate shall raise the error CAN\_E\_PARAM\_BAUDRATE and return E\_NOT\_OK if the parameter BaudRateConfigID has an invalid value.⌋ ()

**[SWS\_Can\_00494]** ⌈ If development error detection for the Can module is enabled the function Can\_SetBaudrate shall raise the error CAN\_E\_PARAM\_CONTROLLER

**[SWS\_Can\_00500]** ⌈ If the requested baud rate change can not performed without a

Std\_ReturnType Can\_SetControllerMode (

Can\_ControllerStateType Transition

62 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* This function performs software triggered state transitions of the CAN controller

**[SWS\_Can\_00017]** ⌈ The function Can\_SetControllerMode shall perform software

**[SWS\_Can\_00384]** ⌈ Each time the CAN controller state machine is triggered with the state transition value CAN\_CS\_STARTED, the function Can\_SetControllerMode

Refer to [SWS\\_Can\\_00048](#page-39-2) for the case of a wakeup event from CAN bus occurred

**[SWS\_Can\_00294]** ⌈ The function Can\_SetControllerMode shall disable the wake-up

**[SWS\_Can\_00196]** ⌈ The function Can\_SetControllerMode shall enable interrupts

**[SWS\_Can\_00425]** ⌈ Enabling of CAN interrupts shall not be executed, when CAN interrupts have been disabled by function Can\_DisableControllerInterrupts.⌋ ()

**[SWS\_Can\_00197]** ⌈ The function Can\_SetControllerMode shall disable interrupts

**[SWS\_Can\_00426]** ⌈ Disabling of CAN interrupts shall not be executed, when CAN

**[SWS\_Can\_00198]** ⌈ If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_SetControllerMode shall raise

**[SWS\_Can\_00199]** ⌈ If development error detection for the Can module is enabled: if the parameter Controller is out of range, the function Can\_SetControllerMode

<span id="page-61-0"></span>**[SWS\_Can\_00200]** ⌈ If development error detection for the Can module is enabled: if an invalid transition has been requested, the function Can\_SetControllerMode shall

interrupts have been disabled by function Can\_DisableControllerInterrupts.⌋ ()

shall raise development error CAN\_E\_PARAM\_CONTROLLER and return

development error CAN\_E\_UNINIT and return E\_NOT\_OK.⌋ ()

raise the error CAN\_E\_TRANSITION and return E\_NOT\_OK.⌋ ()

shall re-initialize the CAN controller with the same controller configuration set

triggered state transitions of the CAN controller State machine. See also

[SRS\_SPAL\_12169]⌋ (SRS\_SPAL\_12169, SRS\_Can\_01053)

previously used by functions Can\_SetBaudrate or Can\_Init.⌋ ()

State machine.

interrupt, while checking the wake-up status. ⌋ ()

that are needed in the new state. ⌋ ()

that are not allowed in the new state. ⌋ ()

*Available via* Can.h

during sleep transition.

E\_NOT\_OK.⌋ ()

⌋()

63 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-62-0"></span>**8.3.2.3 Can\_DisableControllerInterrupts**

*Service Name* Can\_DisableControllerInterrupts

)

uint8 Controller

void Can\_DisableControllerInterrupts (

*Parameters (in)* Controller CAN controller for which interrupts shall be disabled.

**[SWS\_Can\_00049]** ⌈ The function Can\_DisableControllerInterrupts shall access the

<span id="page-62-1"></span>**[SWS\_Can\_00202]** ⌈ When Can\_DisableControllerInterrupts has been called several times, Can\_EnableControllerInterrupts must be called as many times before the

execution that indicates how many Can\_EnableControllerInterrupts need to be called

**[SWS\_Can\_00204]** ⌈ The Can module shall track all individual enabling and disabling of interrupts in other functions (i.e. Can\_SetControllerMode) , so that the correct

• in 'interrupts enabled mode': For each interrupt state change does not only

• Can\_DisableControllerInterrupts and Can\_EnableControllerInterrupts do not

• in 'interrupts disabled mode': only the software flag is modified.

CAN controller registers to disable all interrupts for that CAN controller only, if

The function Can\_DisableControllerInterrupts can increase a counter on every

interrupts for that CAN Controller are enabled. ⌋ (SRS\_Can\_01043)

before the interrupts will be enabled (incremental disable).

modify the interrupt enable bit, but also a software flag.

interrupt enable state can be restored.⌋ ()

*Description* This function disables all interrupts for this CAN controller.

**[SWS\_Can\_00231]**⌈

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Can.h

interrupts are re-enabled.⌋ ()

Implementation note:

Implementation example:

modify the software flags.

⌋**(SRS\_BSW\_00312)**

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

64 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00050]** ⌈ The function Can\_EnableControllerInterrupts shall enable all

**[SWS\_Can\_00208]** ⌈ The function Can\_EnableControllerInterrupts shall perform no

action when Can\_DisableControllerInterrupts has not been called before.⌋ () See also implementation example for Can\_DisableControllerInterrupts.

interrupts that must be enabled according the current software status.⌋

• Can\_EnableControllerInterrupts reads the software flags to re-enable the

**[SWS\_Can\_00205]** ⌈ If development error detection for the Can module is enabled: The function Can\_DisableControllerInterrupts shall raise the error CAN\_E\_UNINIT if

**[SWS\_Can\_00206]** ⌈ If development error detection for the Can module is enabled:

<span id="page-63-0"></span>CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋ ()

void Can\_EnableControllerInterrupts (

*Parameters (in)* Controller CAN controller for which interrupts shall be re-enabled

The function Can\_DisableControllerInterrupts shall raise the error

uint8 Controller

*Description* This function enables all allowed interrupts.

correct interrupts.

**[SWS\_Can\_00232]**⌈

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Can.h

[SWS\\_Can\\_00202](#page-62-1) applies to this function.

⌋**(SRS\_BSW\_00312)**

(SRS\_Can\_01043)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

the driver not yet initialized.⌋ ()

**8.3.2.4 Can\_EnableControllerInterrupts**

*Service Name* Can\_EnableControllerInterrupts

)

65 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00209]** ⌈ If development error detection for the Can module is enabled: The function Can\_EnableControllerInterrupts shall raise the error CAN\_E\_UNINIT if

**[SWS\_Can\_00210]** ⌈ If development error detection for the Can module is enabled:

<span id="page-64-0"></span>CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋ ()

Std\_ReturnType Can\_CheckWakeup (

*Parameters (in)* Controller Controller to be checked for a wakeup.

*Return value* Std\_ReturnType E\_OK: API call has been accepted

reporting shall be done to EcuM via API EcuM\_SetWakeupEvent.⌋ ()

*Description* This function checks if a wakeup has occurred for the given controller.

**[SWS\_Can\_00361]** ⌈ The function Can\_CheckWakeup shall check if the requested CAN controller has detected a wakeup. If a wakeup event was successfully detected,

**[SWS\_Can\_00485]** ⌈ The function Can\_CheckWakeup shall be pre compile time configurable On/Off by the configuration parameter: CanWakeupFunctionalityAPI ⌋

**[SWS\_Can\_00362]** ⌈ If development error detection for the Can module is enabled: The function Can\_CheckWakeup shall raise the error CAN\_E\_UNINIT if the driver is

E\_NOT\_OK: API call has not been accepted

The function Can\_EnableControllerInterrupts shall raise the error

uint8 Controller

the driver not yet initialized.⌋ ()

**8.3.2.5 Can\_CheckWakeup**

*Service Name* Can\_CheckWakeup

)

**[SWS\_Can\_00360]**⌈

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Can.h

not yet initialized.⌋ ()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

⌋()

**()**

66 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00363]** ⌈ If development error detection for the Can module is enabled:

<span id="page-65-0"></span>CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.⌋ ()

Std\_ReturnType Can\_GetControllerErrorState (

Can\_ErrorStateType\* ErrorStatePtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*(out)* ErrorStatePtr Pointer to a memory location, where the error state of the CAN controller will be stored.

**[SWS\_Can\_91005]** ⌈ If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_GetControllerErrorState shall raise development error CAN\_E\_UNINIT and return E\_NOT\_OK.⌋ (SRS\_BSW\_00406,

**[SWS\_Can\_91006]** ⌈ If development error detection for the Can module is enabled: if the parameter ControllerId is out of range, the function Can\_GetControllerErrorState

[**SWS\_Can\_91007]** ⌈ If development error detection for the Can module is enabled: if

shall raise development error CAN\_E\_PARAM\_CONTROLLER and return

CAN\_E\_PARAM\_POINTER and return E\_NOT\_OK.⌋ (SRS\_BSW\_00323)

the parameter ErrorStatePtr is a null pointer, the function Can\_GetControllerErrorState shall raise development error

*Description* This service obtains the error state of the CAN controller.

controller, which is requested for ErrorState.

E\_OK: Error state request has been accepted.

E\_NOT\_OK: Error state request has not been accepted.

The function Can\_CheckWakeup shall raise the error

uint8 ControllerId,

*Reentrancy* Non Reentrant for the same ControllerId

**8.3.2.6 Can\_GetControllerErrorState**

*Service Name* Can\_GetControllerErrorState

)

**[SWS\_Can\_91004]**⌈

*Service ID [hex]* 0x11

*(inout)* None

*Return value* Std\_Return-

*Available via* Can.h

SRS\_BSW\_00416)

Type

E\_NOT\_OK.⌋ (SRS\_BSW\_00323)

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

⌋()

67 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_91008]** ⌈ When the API Can\_GetControllerErrorState() is called with Controller Id as input parameter then Can driver shall read the error state register of Can Controller and shall return the error status to upper layer.⌋ (SRS\_CAN\_01167)

Std\_ReturnType Can\_GetControllerMode (

*Parameters (in)* Controller CAN controller for which the status shall be requested.

accepted.

Can\_ControllerStateType\* ControllerModePtr

CAN controller will be stored.

*Description* This service reports about the current status of the requested CAN controller.

[**SWS\_Can\_91015]** ⌈ The service Can\_GetControllerMode shall return the mode of

[**SWS\_Can\_91016]** ⌈ If development error detection for the Can module is enabled: The function Can\_GetControllerMode shall raise the error CAN\_E\_UNINIT and

[**SWS\_Can\_91017]** ⌈ If parameter Controller of Can\_GetControllerMode() has an

CAN\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET. ⌋

Pointer to a memory location, where the current mode of the

E\_OK: Controller mode request has been accepted. E\_NOT\_OK: Controller mode request has not been

uint8 Controller,

<span id="page-66-0"></span>**8.3.2.7 Can\_GetControllerMode**

*Service Name* Can\_GetControllerMode

)

ControllerMode

E\_NOT\_OK if the driver is not yet initialized.⌋ (

invalid value, the CanDrv shall report development error code

SRS\_BSW\_00406,SRS\_BSW\_00416)

Ptr

Type

**[SWS\_Can\_91014]**⌈

*Service ID [hex]* 0x12

*(inout)* None

*Return value* Std\_Return-

the requested CAN controller. ⌋

*Available via* Can.h

(SRS\_BSW\_00323)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

⌋()

return

68 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00512]** ⌈ If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_GetControllerRxErrorCounter shall

[**SWS\_Can\_91018]** ⌈ If parameter ControllerModePtr of Can\_GetControllerMode()

Std\_ReturnType Can\_GetControllerRxErrorCounter (

*(in)* ControllerId CAN controller, whose current Rx error counter shall be

Pointer to a memory location, where the current Rx error

E\_NOT\_OK: Wrong ControllerId, or Rx error counter not

counter of the CAN controller will be stored.

Returns the Rx error counter for a CAN controller. This value might not be available

Please note that the value of the counter might not be correct at the moment the API

E\_OK: Rx error counter available.

returns it, because the Rx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus

for all CAN controllers, in which case E\_NOT\_OK would be returned.

acquired.

available.

raise development error CAN\_E\_UNINIT and return E\_NOT\_OK. ⌋

has an null pointer, the CanDrv shall report development error code CAN\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET. ⌋

<span id="page-67-0"></span>**8.3.2.8 Can\_GetControllerRxErrorCounter**

*Name* Can\_GetControllerRxErrorCounter

uint8 ControllerId, uint8\* RxErrorCounterPtr

*Reentrancy* Non Reentrant for the same ControllerId

RxErrorCounter

Ptr

state.

*Return value* Std\_ReturnType

(SRS\_BSW\_00323)

**[SWS\_Can\_00511]**⌈

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Available via* Can.h

(SRS\_BSW\_00406)

*(out)*

*(inout)* None

*[hex]* 0x30

69 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

for all CAN controllers, in which case E\_NOT\_OK would be returned.

of the CAN controller will be stored.

E\_OK: Tx error counter available.

returns it, because the Tx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus

Returns the Tx error counter for a CAN controller. This value might not be available

Please note that the value of the counter might not be correct at the moment the API

**[SWS\_Can\_00513]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_00514]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_00515]** ⌈ When the API Can\_GetControllerRxErrorCounter is called with Controller Id as input parameter then Can driver shall read the Rx error counter register of Can Controller and shall return the Rx error count to upper layer.⌋

Std\_ReturnType Can\_GetControllerTxErrorCounter (

*(in)* ControllerId CAN controller, whose current Tx error counter shall be

Pointer to a memory location, where the current Tx error counter

E\_NOT\_OK: Wrong ControllerId, or Tx error counter not

acquired.

available.

CAN\_E\_PARAM\_CONTROLLER and return E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

CAN\_E\_PARAM\_POINTER and return E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

the parameter ControllerId is out of range, the function

<span id="page-68-0"></span>**8.3.2.9 Can\_GetControllerTxErrorCounter**

*Name* Can\_GetControllerTxErrorCounter

uint8 ControllerId, uint8\* TxErrorCounterPtr

*Reentrancy* Non Reentrant for the same ControllerId

TxErrorCounter

Ptr

state.

*Return value* Std\_ReturnType

(SRS\_Can\_01170)

**[SWS\_Can\_00516]**⌈

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)*

*(inout)* None

*[hex]* 0x31

Can\_GetControllerRxErrorCounter shall raise development error

the parameter RxErrorCounterPtr is a null pointer, the function Can\_GetControllerRxErrorCounter shall raise development error

70 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

PduInfo Pointer to SDU user memory, Data Length and Identifier.

information which HW-transmit handle shall be used for transmit. Implicitly this is also the information about the controller to use because

the Hth numbers are unique inside one hardware unit.

**[SWS\_Can\_00517]** ⌈ If development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_GetControllerTxErrorCounter shall

**[SWS\_Can\_00518]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_00519]** ⌈ If development error detection for the Can module is enabled: if

**[SWS\_Can\_00520]** ⌈ When the API Can\_GetControllerTxErrorCounter is called with Controller Id as input parameter then Can driver shall read the Tx error counter register of Can Controller and shall return the Tx error count to upper layer. ⌋

CAN\_E\_PARAM\_CONTROLLER and return E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

CAN\_E\_PARAM\_POINTER and return E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

raise development error CAN\_E\_UNINIT and return E\_NOT\_OK. ⌋

Can\_GetControllerTxErrorCounter shall raise development error

the parameter TxErrorCounterPtr is a null pointer, the function Can\_GetControllerTxErrorCounter shall raise development error

the parameter ControllerId is out of range, the function

**8.3.3 Services affecting a Hardware Handle**

Std\_ReturnType Can\_Write ( Can\_HwHandleType Hth, const Can\_PduType\* PduInfo

*Available via* Can.h

(SRS\_BSW\_00406)

<span id="page-69-0"></span>(SRS\_Can\_01170)

<span id="page-69-1"></span>**8.3.3.1 Can\_Write**

**[SWS\_Can\_00233]**⌈

*[hex]* 0x06

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*Service Name* Can\_Write

)

*Reentrancy* Reentrant (thread-safe)

Hth

*Sync/Async* Synchronous

⌋()

71 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

E\_OK: Write command has been accepted E\_NOT\_OK: development error occurred

*Description* This function is called by CanIf to pass a CAN message to CanDrv for transmission.

The function Can\_Write first checks if the hardware transmit object that is identified

**[SWS\_Can\_00212]** ⌈ The function Can\_Write shall perform following actions if the

 The ID, Data Length and SDU are put in a format appropriate for the hardware (if necessary) and copied in the appropriate hardware registers/buffers.

1. The transmission of the other L-PDU shall not be cancelled and the function

preemptive call of Can\_Write has been issued, that could not be handled reentrant

**[SWS\_Can\_00216]** ⌈ If development error detection for the Can module is enabled:

**[SWS\_Can\_00217]** ⌈ If development error detection for the Can module is enabled: The function Can\_Write shall raise the error CAN\_E\_PARAM\_HANDLE and shall return E\_NOT\_OK if the parameter Hth is not a configured Hardware Transmit

The function Can\_Write shall raise the error CAN\_E\_UNINIT and shall return

by the HTH is free and if another Can\_Write is ongoing for the same HTH.

All necessary control operations to initiate the transmit are done

**[SWS\_Can\_00213]** ⌈ The function Can\_Write shall perform no actions if the hardware transmit object is busy with another transmit request for an L-PDU:

2. The function Can\_Write shall return CAN\_BUSY.⌋ (SRS\_Can\_01049).

**[SWS\_Can\_00214]** ⌈ The function Can\_Write shall return CAN\_BUSY if a

(i.e. a call with the same HTH).⌋ (SRS\_BSW\_00312, SRS\_Can\_01049)

**[SWS\_Can\_00275]** ⌈ The function Can\_Write shall be non-blocking.⌋ ()

The function returns with E\_OK⌋ (SRS\_Can\_01049)

CAN\_BUSY: No TX hardware buffer available or pre-emptive call of Can\_Write that can't be implemented re-entrant (see Can\_ReturnType)

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* Can.h

⌋**(SRS\_BSW\_00312)**

Std\_- Return-Type

hardware transmit object is free:

The mutex for that HTH is set to 'signaled'

The mutex for that HTH is released

E\_NOT\_OK if the driver is not yet initialized.⌋ ()

Handle.⌋ ()

Can\_Write is left without any actions.

72 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00218]** ⌈ The function Can\_Write shall return E\_NOT\_OK and if development error detection for the CAN module is enabled shall raise the error

If the length is more than 8 byte and the CAN controller is not in CAN FD

 If the length is more than 8 byte and the CAN controller is in CAN FD mode (valid CanControllerFdBaudrateConfig), but the CAN FD flag in

Can\_PduType->id is not set (refer Can\_IdType).⌋ ( SRS\_Can\_01005)

Can\_Write() shall raise CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the

(Can\_PduType.Can\_SduPtrType = NULL) if the trigger transmit API is enabled

**[SWS\_Can\_00504]** ⌈ If the trigger transmit API is enabled for the hardware object, Can\_Write() shall interpret a null pointer as SDU (Can\_PduType.Can\_SduPtrType = NULL) as request for using the trigger transmit interface. If so and the hardware object is free, Can\_Write() shall call CanIf\_TriggerTransmit() with the maximum size

Note: Using the message buffer size allows for late changes of the PDU size, e.g. if a container PDU receives another contained PDU between the call to Can\_Write() and

Can\_Write() shall raise CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the trigger transmit API is disabled for this hardware object (CanTriggerTransmitEnable =

**[SWS\_Can\_00506]** ⌈ Can\_Write() shall return E\_NOT\_OK if the trigger transmit API

**[SWS\_Can\_00505]** ⌈ If development error detection for CanDrv is enabled:

(CanIf\_TriggerTransmit()) returns E\_NOT\_OK.⌋ (SRS\_BSW\_00449,

unused bytes to the value of the corresponding CanFdPaddingValue (see

**[SWS\_Can\_00486]** ⌈ The CAN Frame has to be sent according to the two most significant bits of Can\_PduType->id. The CAN FD frame bit is only evaluated if CAN Controller is in CAN FD mode (valid CanControllerFdBaudrateConfig).⌋ ()

**[SWS\_Can\_00502]** ⌈ If PduInfo->SduLength does not match possible DLC values CanDrv shall use the next higher valid DLC for transmission with initialization of

FALSE) and the SDU pointer inside PduInfo is a null pointer.⌋ ()

SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_Can\_01130)

**[SWS\_Can\_00219]** ⌈ If development error detection for CanDrv is enabled:

**[SWS\_Can\_00503]** ⌈ Can\_Write() shall accept a null pointer as SDU

for this hardware object (CanTriggerTransmitEnable = TRUE).⌋ ()

of the message buffer to acquire the PDU's data.⌋ ()

CAN\_E\_PARAM\_DATA\_LENGTH:

If the length is more than 64 byte.

parameter PduInfo is a null pointer.⌋ ()

the call of CanIf\_TriggerTransmit().

ECUC\_Can\_00485).⌋ ( SRS\_Can\_01160)

mode (no CanControllerFdBaudrateConfig).

**8.4 Call-back notifications**

73 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

where <LPDU\_CalloutName> has to be substituted with the concrete L-PDU callout

*Return value* boolean --

<span id="page-72-0"></span>This chapter lists all functions provided by the Can module to lower layer modules. The lower layer module of Can module is the SPI module. The SPI module, which is part of the MCAL, may used to exchange data between the microcontroller and an

The Can module does not provide callback functions. Only synchronous MCAL API

The AUTOSAR CAN module supports optional L-PDU callouts on every reception of a

uint8 Hrh,

)

Can\_IdType CanId, uint8 CanDataLegth, const uint8\* CanSduPtr

boolean <LPDU\_CalloutName> (

Hrh --

CanId --

CanDataLegth --

CanSduPtr --

external CAN controller.

**8.4.1 Call-out function**

**[SWS\_Can\_00443]**⌈

L-PDU.

*Syntax*

*Parameters (in)*

⌋()

<span id="page-72-1"></span>may used to access external CAN controllers.

*Service Name* <LPDU\_CalloutName>

*Service ID [hex]* 0x20

*Parameters (inout)* None

*Parameters (out)* None

*Description* --

*Available via* Can\_Externals.h

name which is configurable, see ECUC\_Can\_00434.

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

74 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_00031]** ⌈ The function Can\_MainFunction\_Write shall perform the polling

**[SWS\_Can\_00444]** ⌈ If the L-PDU callout returns false, the L-PDU shall not be

**[SWS\_Can\_00445]** ⌈ Can driver shall use the following APIs provided by Icu driver,

**[SWS\_Can\_00446]** ⌈ Icu\_EnableNotification shall be called when "external" Can

**[SWS\_Can\_00447]** ⌈ Icu\_DisableNotification shall be called when "external" Can

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

**[SWS\_Can\_00110]** ⌈ There is no requirement regarding the execution order of the

<span id="page-73-0"></span>processed any further. ⌋ ()

**8.4.2 Enabling/Disabling wakeup notification**

Icu\_EnableNotification

**8.5 Scheduled functions**

**8.5.1.1 Can\_MainFunction\_Write**

*Service Name* Can\_MainFunction\_Write

)

void

of TX confirmation when CanTxProcessing

**[SWS\_Can\_00225]**⌈

*[hex]* 0x01

*Available via* SchM\_Can.h

reentrant.

*Syntax*

⌋()

*Service ID* 

Icu\_DisableNotification⌋ ()

to enable and disable the wakeup event notification:

controllers have been transitioned to SLEEP state.⌋ ()

<span id="page-73-1"></span>controllers have been transitioned to STOPPED state.⌋ ()

<span id="page-73-2"></span>CAN main processing functions.⌋ (SRS\_BSW\_00428)

void Can\_MainFunction\_Write (

PROCESSING is set to POLLING.

*Description* This function performs the polling of TX confirmation when CAN\_TX\_

75 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

for each CanMainFunctionRWPeriods that is referenced by at least one RECEIVE

is set to POLLING or MIXED. In case of MIXED processing only the hardware objects for which CanHardwareObjectUsesPolling is set to TRUE shall be polled.⌋

Can\_MainFunction\_Write as empty define in case no polling at all is used.⌋ ()

**[SWS\_Can\_00441]** ⌈ If more than one main function period is configured by CanMainFunctionRWPeriods (see ECUC\_Can\_00437), the name of the

Can\_MainFunction\_Write\_<CanMainFunctionRWPeriods.ShortName>()

for each CanMainFunctionRWPeriods that is referenced by at least one TRANSMIT

*Description* This function performs the polling of RX indications when CAN\_RX\_PROCESSING

**[SWS\_Can\_00108]** ⌈ The function Can\_MainFunction\_Read shall perform the polling of RX indications when CanRxProcessing is set to POLLING or MIXED. In case of

CanHardwareObjectUsesPolling is set to TRUE shall be polled.⌋ (SRS\_BSW\_00432,

(SRS\_BSW\_00432, SRS\_BSW\_00373, SRS\_SPAL\_00157)

Can\_MainFunction\_Write() functions shall be

<span id="page-74-0"></span>**8.5.1.2 Can\_MainFunction\_Read**

*Service Name* Can\_MainFunction\_Read

)

void

is set to POLLING.

MIXED processing only the hardware objects for which

Can\_MainFunction\_Read() functions shall be

CanHardwareObject (see ECUC\_Can\_00438). ⌋ ()

**[SWS\_Can\_00180]** ⌈ The Can module may implement the function

Can\_MainFunction\_Read as empty define in case no polling at all is used.⌋ ()

**[SWS\_Can\_00442]** ⌈ If more than one main function period is configured by CanMainFunctionRWPeriods (see ECUC\_Can\_00437), the name of the

Can\_MainFunction\_Read\_<CanMainFunctionRWPeriods.ShortName>()

**[SWS\_Can\_00226]**⌈

*[hex]* 0x08

SRS\_SPAL\_00157)

*Available via* SchM\_Can.h

*Syntax*

⌋()

*Service ID* 

CanHardwareObject (see ECUC\_Can\_00438). ⌋ ()

**[SWS\_Can\_00178]** ⌈ The Can module may implement the function

void Can\_MainFunction\_Read (

76 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* This function performs the polling of wake-up events that are configured statically

**[SWS\_Can\_00112]** ⌈ The function Can\_MainFunction\_Wakeup shall perform the

Can\_MainFunction\_Wakeup as empty define in case no polling at all is used.⌋ ()

polling of wake-up events that are configured statically as 'to be polled'.⌋

**[SWS\_Can\_00185]** ⌈ The Can module may implement the function

<span id="page-75-0"></span>**8.5.1.3 Can\_MainFunction\_BusOff**

*Service Name* Can\_MainFunction\_BusOff

void

'to be polled'.

(SRS\_BSW\_00432, SRS\_SPAL\_00157)

**8.5.1.4 Can\_MainFunction\_Wakeup**

*Service Name* Can\_MainFunction\_Wakeup

void

as 'to be polled'.

(SRS\_BSW\_00432, SRS\_SPAL\_00157)

)

)

void Can\_MainFunction\_BusOff (

*Description* This function performs the polling of bus-off events that are configured statically as

**[SWS\_Can\_00109]** ⌈ The function Can\_MainFunction\_BusOff shall perform the

<span id="page-75-1"></span>Can\_MainFunction\_BusOff as empty define in case no polling at all is used.⌋ ()

polling of bus-off events that are configured statically as 'to be polled'.⌋ ()

**[SWS\_Can\_00183]** ⌈ The Can module may implement the function

void Can\_MainFunction\_Wakeup (

**[SWS\_Can\_00227]**⌈

*[hex]* 0x09

**[SWS\_Can\_00228]**⌈

*[hex]* 0x0a

*Available via* SchM\_Can.h

*Syntax*

⌋()

*Service ID* 

*Available via* SchM\_Can.h

*Syntax*

⌋()

*Service ID* 

77 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

transmission of a CAN TxPDU.

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

GetCounterValue Os.h This service reads the current count value of a counter (returning

<span id="page-76-0"></span>**8.5.1.5 Can\_MainFunction\_Mode**

*Service Name* Can\_MainFunction\_Mode

)

void

void Can\_MainFunction\_Mode (

<span id="page-76-2"></span>In this chapter all interfaces required from other modules are listed.

in the CanIf module. These callback functions are not configurable.

*File Description*

CanIf\_ Can.h

CanIf\_ Can.h

Can.h

CanIf\_ Can.h

*Description* This function performs the polling of CAN controller mode transitions.

**[SWS\_Can\_00369]** ⌈ The function Can\_MainFunction\_Mode shall implement the polling of CAN status register flags to detect transition of CAN Controller state.

This chapter defines all interfaces which are required to fulfill the core functionality of the module. All callback functions that are called by the Can module are implemented

> This service indicates a Controller BusOff event referring to the corresponding CAN Controller with the abstract CanIf ControllerId.

> This service indicates a controller state transition referring to the corresponding CAN controller with the abstract CanIf ControllerId.

This service indicates a successful reception of a received CAN Rx L-PDU to the CanIf after passing all filters and validation checks.

either the hardware timer ticks if counter is driven by hardware or

This service confirms a previously successfully processed

**[SWS\_Can\_00368]**⌈

*Service ID [hex]* 0x0c

*Available via* SchM\_Can.h

<span id="page-76-1"></span>Compare to chapter [7.3.2.](#page-34-0)⌋ ()

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_Can\_00234]**⌈

CanIf\_Controller-

CanIf\_Controller-ModeIndication

BusOff

CanIf\_Tx-Confirmation

Det\_Report-

*API Function Header* 

CanIf\_RxIndication CanIf\_

*Syntax*

⌋()

the software ticks when user drives counter).

This chapter defines all interfaces that are required to fulfill an optional functionality of

NOT\_OK without changing PduInfoPtr.

ControllerId.

Error Det.h Service to report development errors.

interrupt.

Notification Icu.h This function disables the notification of a channel.

Notification Icu.h This function enables the notification on the given channel.

This service shall inform about the change of the Icom Configuration of a CAN controller using the abstract CanIf

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by Pdu InfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

This callout is called by the EcuM to poll a wakeup source. It shall also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same

⌋**(SRS\_Can\_01055)**

the module.

CanIf\_Current-

Configuration

CanIf\_Trigger-

Det\_Report-

EcuM\_Check-Wakeup

EcuM\_Set-

Icu\_Disable-

Icu\_Enable-

<span id="page-77-2"></span>to CanIf module.

**[SWS\_CAN\_91001]**⌈

Transmit CanIf.h

Icom-

**[SWS\_Can\_00235]**⌈

<span id="page-77-0"></span>**8.6.2 Optional Interfaces**

*API Function Header File Description*

CanIf\_ Can.h

EcuM\_ Externals.h

⌋**(SRS\_SPAL\_12056, SRS\_Can\_01054)**

<span id="page-77-1"></span>**8.6.3 Configurable interfaces**

WakeupEvent EcuM.h Sets the wakeup event.

**8.7 API supporting Pretended Networking**

78 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

There is no configurable target for the Can module. The Can module always reports

79 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Service Name* Can\_SetIcomConfiguration

)

*Sync/Async* Asynchronous

*Service ID [hex]* 0x21

*(inout)* None

*(out)* None

*Available via* Can.h

given controller.⌋ ()

*Return value* Std\_Return-

Type

requested one.

matches the requested ConfigurationId.⌋ ()

CAN\_PUBLIC\_ICOM\_SUPPORT.⌋ ()

configurable ON/OFF by the configuration parameter

(i.e. neither 0 nor any of the configured CanIcomConfigId).⌋ **()**

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

uint8 Controller,

*Reentrancy* Reentrant only for different controller Ids

Std\_ReturnType Can\_SetIcomConfiguration (

Controller CAN controller for which the status shall be changed.

E\_OK: CAN driver succeeded in setting a configuration with a

E\_NOT\_OK: CAN driver failed to set a configuration with a

IcomConfigIdType ConfigurationId

ConfigurationId Requested Configuration

valid Configuration id.

valid Configuration id.

*Description* This service shall change the Icom Configuration of a CAN controller to the

**[SWS\_Can\_00480]** ⌈ The interface Can\_SetIcomConfiguration() shall activate or deactivate Pretended Networking and load the requested ICOM configuration for a

**[SWS\_Can\_00481]** ⌈ If the requested ConfigurationId is not 0, the function Can\_SetIcomConfiguration() shall reconfigure the controller with the ICOM configuration parameters of the CanIcomConfig container which CanIcomConfigId

**[SWS\_Can\_00495]** ⌈ Can\_SetIcomConfiguration() shall be pre compile time

**[SWS\_Can\_00475]** ⌈ If development error detection for CanDrv is enabled, then function Can\_SetIcomConfiguration() shall report the development error CAN\_E\_ICOM\_CONFIG\_INVALID if it is called with an invalid ConfigurationId

*Syntax*

80 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-79-0"></span>**9 Sequence diagrams**

**9.2 Wakeup sequence**

<span id="page-79-1"></span>**9.1 Interaction between Can and CanIf module**

For sequence diagrams see the CanIf module Specification [\[5\].](#page-17-2)

<span id="page-79-2"></span>There are described the sequences for Transmission, Reception and Error Handling.

For Wakeup sequence diagrams refer to Specification of ECU State Manager [\[7\].](#page-17-4)

81 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-80-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

(SRS\_BSW\_00167, SRS\_SPAL\_12463)

module.

<span id="page-80-2"></span>*SWS\_BSWGeneral*

This chapter defines configuration parameters and their clustering into containers. In

order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend

Chapter 10.2 specifies the structure (containers) and the parameters of the Can

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Can\_00022]** ⌈ The code configuration of the Can module is CAN controller specific. If the CAN controller is sited on-chip, the code generation tool for the Can module is µController specific. If the CAN controller is an external device, the

dependent. Therefore the rules and constraints can't be given in the standard. The configuration tool is responsible to do a static configuration checking, also regarding

to leave Chapter 10.1 in the specification to guarantee comprehension.

<span id="page-80-1"></span>Chapter 10.3 specifies published information of the Can module.

**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-30-0) and Chapter [8.](#page-52-0) The described parameters are input for the Can module configurator.

generation tool must not be µController specific.⌋ (SRS\_BSW\_00159)

dependencies between modules (i.e. Port driver, MCU driver etc.)⌋

**[SWS\_Can\_00024]** ⌈ The valid values that can be configured are hardware

**[SWS\_Can\_00507]** ⌈ The Can Driver module shall reject configurations with

partition mappings which are not supported by the implementation. ⌋ ()

> CanHardwareObject: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> > CanIcom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

82 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Can: EcucModuleDef

+container

**Figure 10-1: Can Module Configuration Layout**

CanControllerRef: EcucReferenceDef

+destination +reference

+subContainer +subContainer

CanConfigSet: EcucParamConfContainerDef

+subContainer +subContainer

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanControllerBaudrateConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 0

CanGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

> McuClockReferencePoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

83 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanRxProcessing:

CanWakeupProcessing: EcucEnumerationParamDef

+parameter

+reference

**Figure 10-2: Can Controller Configuration Layout**

+parameter

+parameter

+parameter

+subContainer

+reference

+reference

+reference

CanControllerEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CanBusoffProcessing: EcucEnumerationParamDef

CanTxProcessing: EcucEnumerationParamDef

CanCpuClockRef: EcucReferenceDef

CanControllerBaudrateConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanControllerDefaultBaudrate: EcucReferenceDef

+destination

CanWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcucEnumerationParamDef INTERRUPT:

+destination

+destination

+destination

EcucEnumerationLiteralDef

MIXED: EcucEnumerationLiteralDef

POLLING: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal +literal

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

CanConfigSet: EcucParamConfContainerDef

CanControllerActivation: EcucBooleanParamDef

CanControllerBaseAddress: EcucIntegerParamDef min = 0 max = 4294967295

CanWakeupSupport: EcucBooleanParamDef

CanWakeupFunctionalityAPI: EcucBooleanParamDef defaultValue = false

CanControllerId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+container

Can: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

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

min = 0 max = 255

min = 0 max = 255

min = 0 max = 2000

CanControllerBaudrateConfig: EcucParamConfContainerDef

> upperMultiplicity = \* lowerMultiplicity = 1

84 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Figure 10-3: Can Controller Baud Rate Configuration Layout**

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

> OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

+parameter

+destination

85 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

CanVersionInfoApi: EcucBooleanParamDef defaultValue = false

CanMainFunctionRWPeriods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanOsCounterRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CanLPduReceiveCalloutFunction: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

CanIndex: EcucIntegerParamDef

min = 0 max = 255

+parameter

+parameter

+subContainer

+parameter

**Figure 10-4: Can General Configuration Layout**

+reference

CanTimeoutDuration: EcucFloatParamDef min = 0.000001 max = 65.535

CanMainFunctionWakeupPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = INF

CanMainFunctionBusoffPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = INF

CanIcomGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanPublicIcomSupport: EcucBooleanParamDef defaultValue = false

CanSetBaudrateApi: EcucBooleanParamDef defaultValue = False lowerMultiplicity = 0 upperMultiplicity = 1

CanMainFunctionModePeriod: EcucFloatParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

min = 0 max = INF

CanMultiplexedTransmission: EcucBooleanParamDef

CanDevErrorDetect: EcucBooleanParamDef defaultValue = false

Can: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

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

86 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanControllerFdBaudrateConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CanObjectType: EcucEnumerationParamDef

+parameter

RECEIVE: EcucEnumerationLiteralDef

+literal

TRANSMIT: EcucEnumerationLiteralDef

+literal

CanIdType: EcucEnumerationParamDef

+parameter

STANDARD: EcucEnumerationLiteralDef

+literal

CanHwObjectCount: EcucIntegerParamDef min = 1 max = 65535 defaultValue = 1

+parameter

EXTENDED: EcucEnumerationLiteralDef

> MIXED: EcucEnumerationLiteralDef

+literal

+literal

CanTriggerTransmitEnable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

87 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanHardwareObject: EcucParamConfContainerDef

+reference

Can: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

+container

CanHandleType: CanConfigSet: EcucParamConfContainerDef

CanHwFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter +parameter

CanFdPaddingValue: EcucIntegerParamDef min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

CanHwFilterCode: EcucIntegerParamDef min = 0 max = 4294967295

+subContainer +destination

FULL: EcucEnumerationLiteralDef

> CanObjectId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

min = 0 max = 65535

+parameter

CanControllerRef: EcucReferenceDef

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanHardwareObjectUsesPolling: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10-6: Can Hardware Object Configuration Layout**

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

CanMainFunctionRWPeriodRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

CanMainFunctionRWPeriods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CanHwFilterMask: EcucIntegerParamDef

min = 0 max = 4294967295

EcucEnumerationParamDef

+literal

BASIC: EcucEnumerationLiteralDef

+literal

+parameter

> CanIcomConfigId: EcucIntegerParamDef

CanIcomWakeOnBusOff: EcucBooleanParamDef defaultValue = true

CanIcomWakeupCauses: EcucParamConfContainerDef

min = 1 max = 255

CAN\_ICOM\_LEVEL\_ONE: EcucEnumerationLiteralDef

CAN\_ICOM\_LEVEL\_TWO: EcucEnumerationLiteralDef

+literal

+literal

+literal

CAN\_ICOM\_VARIANT\_NONE: EcucEnumerationLiteralDef

CAN\_ICOM\_VARIANT\_SW: EcucEnumerationLiteralDef

CAN\_ICOM\_VARIANT\_HW: EcucEnumerationLiteralDef

+subContainer

+literal

+literal

+parameter

+parameter

88 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanIcomConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10-7: CanICOM Layout**

CanIcomLevel: EcucEnumerationParamDef defaultValue = CAN\_ICOM\_LEVEL\_ONE

CanIcomVariant: EcucEnumerationParamDef defaultValue = CAN\_ICOM\_VARIANT\_NONE

**Figure 10-8: CanICOM General Configuration Layout**

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

CanIcom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIcomGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> EQUAL: EcucEnumerationLiteralDef

> GREATER: EcucEnumerationLiteralDef

+literal

+literal

AND: EcucEnumerationLiteralDef

XOR: EcucEnumerationLiteralDef

SMALLER: EcucEnumerationLiteralDef

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

89 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanIcomRxMessageSignalConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CanIcomSignalOperation: EcucEnumerationParamDef

+parameter

+parameter

CanIcomSignalMask: EcucIntegerParamDef

CanIcomSignalValue: EcucIntegerParamDef

+literal

+literal

+literal

+destination

**Figure 10-9: CanIcomRxMessageSignal Configuration Layout**

min = 0

min = 0

CanIcomSignalRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

> CanIcomMessageId: EcucIntegerParamDef

CanIcomMessageIdMask: EcucIntegerParamDef

min = 0 max = 536870912 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 536870912 lowerMultiplicity = 0 upperMultiplicity = 1

CanIcomCounterValue: EcucIntegerParamDef min = 1 max = 65536 lowerMultiplicity = 0 upperMultiplicity = 1

CanIcomMissingMessageTimerValue: EcucFloatParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

CanIcomPayloadLengthError: EcucBooleanParamDef defaultValue = false

CanIcomRxMessageSignalConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

90 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**Figure 10-10: CanIcomWakeupCauses Configuration Layout**

CanIcomRxMessage: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanIcomWakeupCauses: EcucParamConfContainerDef

91 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* Specifies the InstanceId of this module instance. If only one instance is

<span id="page-90-0"></span>**10.2.1 Can**

*SWS Item* **ECUC\_Can\_00489 :** 

*SWS Item* **ECUC\_Can\_00328 :** 

*SWS Item* **ECUC\_Can\_00064 :**  *Name* CanDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00320 :** 

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Container Name* CanGeneral

*Parent Container* CanGeneral

*Parent Container* Can

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* CanIndex *Parent Container* CanGeneral

*Multiplicity* 1

*Range* 0 .. 255 *Default value* --

*Module Description* This container holds the configuration of a single CAN Driver.

CanConfigSet 1 This container contains the configuration parameters and sub

CanGeneral 1 This container contains the parameters related each CAN Driver Unit.

*Description* This container contains the parameters related each CAN Driver Unit.

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

containers of the AUTOSAR Can module.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name Can*

*Post-Build Variant Support* true

*Included Containers* 

<span id="page-90-1"></span>**10.2.2 CanGeneral**

92 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Can\_MainFunction\_Mode. Unit is seconds.

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Scope / Dependency* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*SWS Item* **ECUC\_Can\_00355 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Can\_00376 :** 

*Parent Container* CanGeneral

*Name* CanMainFunctionModePeriod

*Name* CanMainFunctionBusoffPeriod

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Can\_00434 :** 

*Type* EcucFunctionNameDef

*Name* CanLPduReceiveCalloutFunction

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

that is called after a successful

callout shall take place.

*Description* This parameter defines the existence and the name of a callout function

*Pre-compile time* X All Variants

Can\_MainFunction\_Busoff. Unit is seconds.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter describes the period for cyclic call to

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter describes the period for cyclic call to

reception of a received CAN Rx L-PDU. If this parameter is omitted no

93 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*Range* ]0 .. INF[

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Can\_00357 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Can\_00095 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00483 :**  *Name* CanPublicIcomSupport

*Type* EcucBooleanParamDef

*Parent Container* CanGeneral

*Scope / Dependency* scope: ECU

*Parent Container* CanGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Name* CanMultiplexedTransmission

*Parent Container* CanGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Scope / Dependency* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Name* CanMainFunctionWakeupPeriod

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter describes the period for cyclic call to

*Link time* -- *Post-build time* --

Can\_MainFunction\_Wakeup. Unit is seconds.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies if multiplexed transmission shall be supported.ON or OFF

*Link time* -- *Post-build time* --

*Description* Selects support of Pretended Network features in Can driver.

dependency: CAN Hardware Unit supports multiplexed transmission

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

True: Enabled False: Disabled

*Value Configuration Class Pre-compile time* X All Variants

94 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

If this parameter is set to true the Can\_SetBaudrate API shall be

supported. Otherwise the API is not supported.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies the maximum time for blocking function until a timeout is

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

detected. Unit is seconds.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches the Can\_GetVersionInfo() API ON or OFF.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* The support of the Can\_SetBaudrate API is optional.

*Scope / Dependency* scope: ECU

*Parent Container* CanGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* CanGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanGeneral

*SWS Item* **ECUC\_Can\_00113 :**  *Name* CanTimeoutDuration

*Type* EcucFloatParamDef *Range* [1E-6 .. 65.535]

*SWS Item* **ECUC\_Can\_00106 :**  *Name* CanVersionInfoApi *Parent Container* CanGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00491 :**  *Name* CanEcucPartitionRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Can\_00482 :**  *Name* CanSetBaudrateApi

*Type* EcucBooleanParamDef

95 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

CanIcomGeneral 0..1 This container contains the general configuration parameters of the ICOM Configuration.

*Description* Maps the CAN driver to zero or multiple ECUC partitions to make the

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanGeneral

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

CanMainFunctionRWPeriods 0..\*

*SWS Item* **ECUC\_Can\_00430 :**  *Name* CanSupportTTCANRef

*Type* Reference to [ CanIfPrivateCfg ]

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Can\_00431 :**  *Name* CanOsCounterRef *Parent Container* CanGeneral

*Type* Reference to [ OsCounter ]

*Post-Build Variant* 

*Class* 

*Type* Reference to [ EcucPartition ]

independent instance in each of the partitions.

*Pre-compile time* X All Variants

*Description* This parameter contains a reference to the OsCounter, which is used by

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The parameter refers to CanIfSupportTTCAN parameter in the CAN

The CanIfSupportTTCAN parameter defines whether TTCAN is supported.

This container contains the parameter for configuring the period for cyclic call to Can\_MainFunction\_Read or Can\_MainFunction\_Write depending on the referring item.

Interface Module configuration.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

the CAN driver.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

modules API available in this partition. The CAN driver will operate as an

96 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

**[SWS\_Can\_CONSTR\_00508]** ⌈ The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called

*Description* This container contains the configuration parameters of the CAN

*Range* INTERRUPT Interrupt Mode of operation.

*Link time* -- *Post-build time* --

*Description* Defines if a CAN controller is used in the configuration.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the CAN controller base address.

*Description* Enables / disables API Can\_MainFunction\_BusOff() for handling busoff events in

*Pre-compile time* X All Variants

POLLING Polling Mode of operation.

controller(s).

in. ⌋ ()

<span id="page-95-0"></span>**10.2.3 CanController**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Can\_00354 :**  *Container Name* CanController *Parent Container* CanConfigSet

polling mode.

scope: local

*SWS Item* **ECUC\_Can\_00315 :**  *Name* CanControllerActivation

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00382 :**  *Name* CanControllerBaseAddress

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Parent Container* CanController

*Scope / Dependency* scope: local

*Parent Container* CanController

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Can\_00314 :**  *Name* CanBusoffProcessing

*Parent Container* CanController

97 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00317 :**  *Name* CanRxProcessing *Parent Container* CanController

*Type* EcucEnumerationParamDef

scope: local

events in polling mode.

*SWS Item* **ECUC\_Can\_00318 :**  *Name* CanTxProcessing *Parent Container* CanController

*Type* EcucEnumerationParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00316 :**  *Name* CanControllerId *Parent Container* CanController

gaps.

events in polling mode.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter provides the controller ID which is unique in a given CAN

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Enables / disables API Can\_MainFunction\_Read() for handling PDU reception

*Pre-compile time* X All Variants

*Description* Enables / disables API Can\_MainFunction\_Write() for handling PDU transmission

MIXED Mixed Mode of operation POLLING Polling Mode of operation.

*Range* INTERRUPT Interrupt Mode of operation.

*Link time* --

MIXED Mixed Mode of operation POLLING Polling Mode of operation.

*Link time* -- *Post-build time* --

*Range* INTERRUPT Interrupt Mode of operation.

*Link time* -- *Post-build time* --

Driver. The value for this parameter starts with 0 and continue without any

98 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* Reference to baudrate configuration container configured for the Can

*Class Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

parameter.

in polling mode.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Can\_00330 :**  *Name* CanWakeupSupport *Parent Container* CanController

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00435 :** 

*Parent Container* CanController

*Name* CanControllerDefaultBaudrate

*Description* Adds / removes the service Can\_CheckWakeup() from the code. True: Can\_CheckWakeup can be used. False: Can\_CheckWakeup cannot be used.

> *Link time* -- *Post-build time* --

*Range* INTERRUPT Interrupt Mode of operation.

*Link time* -- *Post-build time* --

*Description* CAN driver support for wakeup over CAN Bus.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables / disables API Can\_MainFunction\_Wakeup() for handling wakeup events

*Pre-compile time* X All Variants

POLLING Polling Mode of operation.

dependency: H/W should support the wakeup functionality to enable this

scope: local

*Name* CanWakeupFunctionalityAPI

*SWS Item* **ECUC\_Can\_00466 :** 

*Type* EcucBooleanParamDef

*Parent Container* CanController

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00319 :**  *Name* CanWakeupProcessing

*Parent Container* CanController

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* 

99 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

Controller.

*Type* Reference to [ CanControllerBaudrateConfig ]

driver is mapped to.

*Value Configuration Class Pre-compile time* X All Variants

configuration

*Type* Reference to [ McuClockReferencePoint ]

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Maps the CAN controller to zero or one ECUC partitions. The ECUC

*Pre-compile time* X All Variants

*Description* Reference to the CPU clock configuration, which is set in the MCU driver

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter contains a reference to the Wakeup Source for this

*Type* Symbolic name reference to [ EcuMWakeupSource ]

controller as defined in the ECU State Manager.

Implementation Type: reference to EcuM\_WakeupSourceType

*Post-build time* X VARIANT-POST-BUILD

partition referenced is a subset of the ECUC partitions where the CAN

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanController

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Can\_00359 :**  *Name* CanWakeupSourceRef

*SWS Item* **ECUC\_Can\_00313 :**  *Name* CanCpuClockRef *Parent Container* CanController

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* CanController

*SWS Item* **ECUC\_Can\_00492 :** 

*Name* CanControllerEcucPartitionRef

*Type* Reference to [ EcucPartition ]

100 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X All Variants

**[SWS\_Can\_CONSTR\_00509]** ⌈ The ECUC partitions referenced by

*Container Name Multiplicity Scope / Dependency* 

reference one of these ECUC partitions as well. ⌋ ()

*Container Name* CanControllerBaudrateConfig

CAN controller(s).

*Description* Specifies the baudrate of the controller in kbps.

<span id="page-99-0"></span>**10.2.4 CanControllerBaudrateConfig**

*Parent Container* CanController

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. 2000]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00387 :** 

*SWS Item* **ECUC\_Can\_00005 :**  *Name* CanControllerBaudRate *Parent Container* CanControllerBaudrateConfig

*Type* EcucFloatParamDef

*Scope / Dependency* scope: local

CanTTController 0..1

by CanEcucPartitionRef. ⌋ ()

*Included Containers* 

g

CanControllerBaudrateConfi

*Link time* -- *Post-build time* --

1..\* This container contains bit timing related configuration

CanTTController is specified in the SWS TTCAN and contains the configuration parameters of the TTCAN controller(s) (which are needed in addition to the configuration parameters of the

This container is only included and valid if TTCAN is supported

by the controller, enabled (see CanSupportTTCANRef,

parameters of the CAN controller(s).

ECUC\_Can\_00430), and used.

CAN controller(s)).

CanControllerEcucPartitionRef shall be a subset of the ECUC partitions referenced

**[SWS\_Can\_CONSTR\_00510]** ⌈ CanController and CanTrcvChannel of one communication channel shall all reference the same ECUC partition. ⌋ ()

[**SWS\_Can\_CONSTR\_00511]** ⌈ If CanEcucPartitionRef references one or more ECUC partitions, CanControllerEcucPartitionRef shall have a multiplicity of one and

*Description* This container contains bit timing related configuration parameters of the

101 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_Can\_00471 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00073 :**  *Name* CanControllerPropSeg *Parent Container* CanControllerBaudrateConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00074 :**  *Name* CanControllerSeg1

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00075 :**  *Name* CanControllerSeg2

*Type* EcucIntegerParamDef

*Parent Container* CanControllerBaudrateConfig

*Description* Specifies phase segment 2 in time quantas.

*Parent Container* CanControllerBaudrateConfig

*Description* Specifies phase segment 1 in time quantas.

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Name* CanControllerBaudRateConfigID *Parent Container* CanControllerBaudrateConfig

SetBaudrate API.

*Description* Specifies propagation delay in time quantas.

*Description* Uniquely identifies a specific baud rate configuration. This ID is used by

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

dependency: CanSetBaudrateApi

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

102 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* Specifies the data segment baud rate of the controller in kbps.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Scope / Dependency* scope: local

*Multiplicity* 1

*Included Containers* 

g

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

CanControllerFdBaudrateConfi

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-101-0"></span>**10.2.5 CanControllerFdBaudrateConfig**

*SWS Item* **ECUC\_Can\_00473 :** 

*SWS Item* **ECUC\_Can\_00481 :**  *Name* CanControllerFdBaudRate *Parent Container* CanControllerFdBaudrateConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Can\_00476 :**  *Name* CanControllerPropSeg

*Range* [0 .. 16000]

*Scope / Dependency* scope: local

*Container Name* CanControllerFdBaudrateConfig *Parent Container* CanControllerBaudrateConfig

*SWS Item* **ECUC\_Can\_00383 :** 

*Type* EcucIntegerParamDef

*Name* CanControllerSyncJumpWidth *Parent Container* CanControllerBaudrateConfig

*Container Name Multiplicity Scope / Dependency* 

0..1

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

This optional container contains bit timing related configuration parameters of the CAN controller(s) for payload and CRC of a CAN FD frame. If this container

exists the controller supports CAN FD frames.

This optional container contains bit timing related configuration parameters of the CAN controller(s) for payload and CRC of a CAN FD frame. If this

container exists the controller supports CAN FD frames.

*Post-build time* X VARIANT-POST-BUILD

*Description* Specifies the synchronization jump width for the controller in time quantas.

103 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* Specifies the Transmitter Delay Compensation Offset in minimum time

*Parent Container* CanControllerFdBaudrateConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00477 :**  *Name* CanControllerSeg1

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00478 :**  *Name* CanControllerSeg2

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00494 :**  *Name* CanControllerSspOffset

*Parent Container* CanControllerFdBaudrateConfig

Note:

MTQ

controller clock)

*Parent Container* CanControllerFdBaudrateConfig

*Description* Specifies phase segment 2 in time quantas.

*Parent Container* CanControllerFdBaudrateConfig

*Description* Specifies phase segment 1 in time quantas.

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Description* Specifies propagation delay in time quantas.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

quanta (see [17]). Transmitter Delay Compensation Offset is used to adjust

MTQ == Minimum Time Quanta in seconds == 1/(frequency of the CAN

Secondary Sample Point Offset in seconds = CanControllerSspOffset \*

the position of the Secondary Sample Point (SSP), relative to the beginning of the received bit. If this parameter is configured, the Transmitter Delay Compensation is done by measurement of the CAN controller. If not specified, Transmitter Delay Compensation is disabled.

CAN controller clock frequency = 20MHz => MTQ = 1/20 \* 10^(-6) s = 0,05

Baud rate = 1MBit/s => BitTime = 1/(1 \* 10^6) s/Bit = 1 \* 10^(-6) = 1us/Bit

Note: Please consider the minimum range (0..63) stated in [17] and the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

If FALSE: CAN FD frames shall be sent without bit rate switching.

*Post-build time* X VARIANT-POST-BUILD

*Description* Specifies the synchronization jump width for the controller in time quantas.

SSP = 75% => SSP in seconds = 0,75 \* 1us = 750 ns CanControllerSspOffset in MTQ = 750ns / 50ns = 15

range definition (0..127) used as per [19].

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Specifies if the bit rate switching shall be used for transmissions.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

104 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

Example:

us = 50ns

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00479 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00475 :** 

*Type* EcucBooleanParamDef

*Name* CanControllerTxBitRateSwitch *Parent Container* CanControllerFdBaudrateConfig

*Name* CanControllerSyncJumpWidth *Parent Container* CanControllerFdBaudrateConfig

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Type* EcucIntegerParamDef

105 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-104-0"></span>**10.2.6 CanHardwareObject**

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00323 :**  *Name* CanHandleType *Parent Container* CanHardwareObject

*Type* EcucEnumerationParamDef

scope: ECU

and identifier.

*Name* CanHardwareObjectUsesPolling

*SWS Item* **ECUC\_Can\_00490 :** 

*Post-Build Variant* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Range* 0 .. 255 *Default value* 0

*SWS Item* **ECUC\_Can\_00324 :**  *Container Name* CanHardwareObject *Parent Container* CanConfigSet

*SWS Item* **ECUC\_Can\_00485 :**  *Name* CanFdPaddingValue *Parent Container* CanHardwareObject

*Type* EcucIntegerParamDef

Objects.

*Description* This container contains the configuration (parameters) of CAN Hardware

*Description* Specifies the value which is used to pad unspecified data in CAN FD

possible values of the DLC if > 8 bytes.

shall be padded with this value.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Specifies the type (Full-CAN or Basic-CAN) of a hardware object.

*Link time* --

*Range* BASIC For several L-PDUs are hadled by the

frames > 8 bytes for transmission. This is necessary due to the discrete

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

hardware object

by the hardware object

FULL For only one L-PDU (identifier) is handled

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

dependency: This configuration element is used as information for the CAN Interface only. The relevant CAN driver configuration is done with the filter mask

If the length of a PDU which was requested to be sent does not match the allowed DLC values, the remaining bytes up to the next possible value

106 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Link time* --

*Range* EXTENDED All the CANIDs are of type extended only

MIXED The type of CANIDs can be both

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

STANDARD All the CANIDs are of type standard only

(29 bit).

(11bit).

Standard or Extended.

*Parent Container* CanHardwareObject

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00467 :**  *Name* CanHwObjectCount *Parent Container* CanHardwareObject

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Default value* false

*Multiplicity* 1

*Default value* 1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00065 :** 

*Parent Container* CanHardwareObject

*Type* EcucEnumerationParamDef

*Description* Specifies whether the IdValue is of type

- extended identifier - mixed mode

standard identifier

ImplementationType: Can\_IdType

*Name* CanIdType

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* scope: ECU

*Configuration* 

*Value* 

*Class* 

*Description* Enables polling of this hardware object.

*Scope / Dependency* dependency: This parameter shall exist if

CanRxProcessing/CanTxProcessing is set to Mixed.

HRH this parameter defines the number of elements in the hardware FIFO or the number of shadow buffers, in case of a HTH it defines the number of hardware objects used for multiplexed transmission or for a hardware FIFO

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Description* Number of hardware objects used to implement one HOH. In case of a

used by a FullCAN HTH.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

107 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Dependency* 

*SWS Item* **ECUC\_Can\_00326 :** 

*Parent Container* CanHardwareObject

gaps.

*Value Configuration Class Pre-compile time* X All Variants

*Range* RECEIVE Receive HOH

this handle.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to CAN Controller to which the HOH is associated to.

*Link time* --

*Description* Holds the handle ID of HRH or HTH. The value of this parameter is unique

Example: HRH0-0, HRH1-1, HTH0-2, HTH1-3

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies if the HardwareObject is used as Transmit or as Receive object

TRANSMIT Transmit HOH

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines if or if not Can supports the trigger-transmit API for

The HRH and HTH Ids share a common ID range.

in a given CAN Driver, and it should start with 0 and continue without any

*Name* CanObjectId

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00327 :**  *Name* CanObjectType *Parent Container* CanHardwareObject

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Can\_00486 :**  *Name* CanTriggerTransmitEnable *Parent Container* CanHardwareObject

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Can\_00322 :**  *Name* CanControllerRef *Parent Container* CanHardwareObject

*Multiplicity* 0..1

*Default value* false

*Multiplicity* 1

*Scope / Dependency* scope: ECU

108 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Description* Specifies (together with the filter mask) the identifiers range that passes

the hardware filter.

*Description* This container is only valid for HRHs and contains the configuration (parameters) of one hardware filter.

*Type* Reference to [ CanController ]

*Name* CanMainFunctionRWPeriodRef

*Description* Reference to CanMainFunctionPeriod

*Container Name Multiplicity Scope / Dependency* 

0..\*

*Type* Reference to [ CanMainFunctionRWPeriods ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

CanHwFilter 0..\* This container is only valid for HRHs and contains the

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

configuration (parameters) of one hardware filter.

CanTTHardwareObjectTrigger is specified in the SWS TTCAN and contains the configuration (parameters) of TTCAN triggers for Hardware Objects, which are additional to the configuration (parameters) of CAN Hardware Objects. This container is only included and valid if TTCAN is supported by the controller and, enabled (see

CanSupportTTCANRef, ECUC\_Can\_00430), and used.

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Included Containers* 

CanTTHardwareObjectTrigge

<span id="page-107-0"></span>**10.2.7 CanHwFilter**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Can\_00468 :** 

*Parent Container* CanHardwareObject

*SWS Item* **ECUC\_Can\_00469 :**  *Name* CanHwFilterCode *Parent Container* CanHwFilter

*Type* EcucIntegerParamDef

*Container Name* CanHwFilter

*Class* 

r

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00438 :** 

*Parent Container* CanHardwareObject

109 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Range* 0 .. 4294967295

*SWS Item* **ECUC\_Can\_00470 :**  *Name* CanHwFilterMask *Parent Container* CanHwFilter

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Can\_00343 :**  *Container Name* CanConfigSet

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

identifiers of incoming messages are masked with the appropriate

CanFilterMaskValue. Bits holding a 0 mean don't care, i.e. do not compare

The mask shall be build by filling with leading 0. In case of CanIdType EXTENDED or MIXED a 29 bit mask shall be build. In case of CanIdType

*Description* Describes a mask for hardware-based filtering of CAN identifiers. The CAN

STANDARD a 11 bit mask shall be build

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Scope / Dependency* dependency: The filter mask settings must be known by the CanIf

configuration for optimization of the SW filters.

*Description* This container contains the configuration parameters and sub containers of

CanController 1..\* This container contains the configuration parameters of the CAN controller(s). CanHardwareObject 1..\* This container contains the configuration (parameters) of CAN Hardware Objects.

pretended networking

CanIcom 0..1 This container contains the parameters for configuring

the AUTOSAR Can module.

the message's identifier in the respective bit position.

*Post-build time* X VARIANT-POST-BUILD

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

<span id="page-108-0"></span>*No Included Containers* 

**10.2.8 CanConfigSet**

*Parent Container* Can

*Configuration Parameters* 

*Included Containers* 

*Scope / Dependency* 

This container contains the parameter for configuring the period for cyclic call to Can\_MainFunction\_Read or Can\_MainFunction\_Write depending

Can\_MainFunction\_Read or Can\_MainFunction\_Write depending on the referring item. Unit is seconds. Different poll-cycles will be configurable if more than one CanMainFunctionPeriod is configured. In this case multiple Can\_MainFunction\_Read() or Can\_MainFunction\_Write() will be provided

110 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-109-0"></span>**10.2.9 CanMainFunctionRWPeriods**

*Parent Container* CanGeneral

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

<span id="page-109-1"></span>*No Included Containers* 

**10.2.10 CanIcom**

*Configuration Parameters* 

<span id="page-109-2"></span>**10.2.11 CanIcomConfig**

*Parent Container* CanIcom

*SWS Item* **ECUC\_Can\_00459 :**  *Container Name* CanIcomConfig

*Included Containers* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Container Name* CanIcom *Parent Container* CanConfigSet

*SWS Item* **ECUC\_Can\_00437 :** 

*SWS Item* **ECUC\_Can\_00484 :**  *Name* CanMainFunctionPeriod *Parent Container* CanMainFunctionRWPeriods

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Can\_00440 :** 

*Container Name* CanMainFunctionRWPeriods

on the referring item.

*Description* This parameter describes the period for cyclic call to

by the CAN Driver module.

*Link time* -- *Post-build time* --

*Description* This container contains the parameters for configuring pretended

CanIcomConfig 1..\* This container contains the configuration parameters of the ICOM Configuration.

*Value Configuration Class Pre-compile time* X All Variants

networking

*Container Name Multiplicity Scope / Dependency* 

111 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

This parameter is reserved for future implementations (Pretended Networking level

*Description* This container contains the general configuration parameters of the ICOM

*Description* This container contains the configuration parameters of the ICOM

*Description* This parameter identifies the ID of the ICOM configuration.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CanIcomWakeupCauses 1 This container contains the configuration parameters of the

wakeup causes to leave the power saving mode.

*Description* This parameter defines that the MCU shall wake if the bus off is detected

Configuration.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-110-0"></span>**10.2.12 CanIcomGeneral**

*SWS Item* **ECUC\_Can\_00445 :**  *Name* CanIcomLevel *Parent Container* CanIcomGeneral

2).

*Configuration Parameters* 

*SWS Item* **ECUC\_Can\_00444 :**  *Container Name* CanIcomGeneral *Parent Container* CanGeneral

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* CanIcomConfig

*SWS Item* **ECUC\_Can\_00441 :**  *Name* CanIcomConfigId *Parent Container* CanIcomConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00442 :**  *Name* CanIcomWakeOnBusOff

*Type* EcucBooleanParamDef

or not.

*Container Name Multiplicity Scope / Dependency* 

Configuration.

*Description* Defines the level of Pretended Networking.

112 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

shall not overlap.

This container contains the configuration parameters for the wakeup causes for matching received messages. It has to be configured as often

constraint: For all CanIcomRxMessage instances the Message IDs which are defined in CanIcomMessageId and in CanIcomRxMessageIdMask

as received messages are defined as wakeup cause.

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* 

*Configuration Parameters* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

*Default value* CAN\_ICOM\_LEVEL\_ONE

scope: ECU

*SWS Item* **ECUC\_Can\_00446 :**  *Name* CanIcomVariant *Parent Container* CanIcomGeneral

*Type* EcucEnumerationParamDef

*Default value* CAN\_ICOM\_VARIANT\_NONE

scope: ECU

<span id="page-111-0"></span>**10.2.13 CanIcomRxMessage**

*SWS Item* **ECUC\_Can\_00447 :**  *Container Name* CanIcomRxMessage *Parent Container* CanIcomWakeupCauses

*Range* CAN\_ICOM\_LEVEL\_ONE --

CAN\_ICOM\_LEVEL\_TWO --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CAN\_ICOM\_VARIANT\_NONE -- CAN\_ICOM\_VARIANT\_SW --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Defines the variant, which is supported by this CanController

*Range* CAN\_ICOM\_VARIANT\_HW --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

113 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_Can\_00448 :**  *Name* CanIcomCounterValue *Parent Container* CanIcomRxMessage

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65536

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00449 :**  *Name* CanIcomMessageId *Parent Container* CanIcomRxMessage

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Can\_00465 :**  *Name* CanIcomMessageIdMask *Parent Container* CanIcomRxMessage

*Type* EcucIntegerParamDef

*Range* 0 .. 536870912

*Range* 0 .. 536870912

*Scope / Dependency* scope: ECU

*Description* This parameter defines that the MCU shall wake if the message with the ID is received n times on the communication channel.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter defines the message ID the wakeup causes of this

*Link time* -- *Post-build time* --

*Description* Describes a mask for filtering of CAN identifiers. The CAN identifiers of

CanIcomRxMessage are configured for. In addition a mask

(CanIcomMessageIdMask) can be defined, in that case it is possible to define a range of rx messages, which can create a wakeup condition.

incoming messages are masked with this CanIcomMessageIdMask. If the masked identifier matches the masked value of CanIcomMessageId, it can create a wakeup condition for this CanIcomRxMessage. Bits holding a 0 mean don't care, i.e. do not compare the message's identifier in the respective bit position. The mask shall be build by filling with leading 0.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

114 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

(see CanIcomMessageId).

This container contains the configuration parameters for

It has to be configured as often as a signal is defined as wakeup cause. If at least one Signal conditions defined in a CanIcomRxMessageSignalConfig evaluates to true or if no CanIcomRxMessageSignalConfig are defined, the whole wakeup condition is considered to be true. All instances of this container refer to the same frame/pdu

the wakeup causes for matching signals.

*Post-build time* --

*Link time* -- *Post-build time* --

communication channel.

dependency: CanIcomMessageIdMask and

*Description* This parameter defines that the MCU shall wake if the message with the ID is not received for a specific time in s on the

*Pre-compile time* X All Variants

*Description* This parameter defines that the MCU shall wake if a payload error occurs

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

0..\*

*Container Name Multiplicity Scope / Dependency* 

CanIcomRxMessageSignalConfig shall not be defined together.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Included Containers* 

g

*Default value* false *Post-Build Variant Value* false

CanIcomRxMessageSignalConfi

*Scope / Dependency* scope: ECU

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Can\_00450 :** 

*Parent Container* CanIcomRxMessage

*Type* EcucFloatParamDef

*Range* [-INF .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Can\_00451 :** 

*Parent Container* CanIcomRxMessage

*Type* EcucBooleanParamDef

*Name* CanIcomPayloadLengthError

*Name* CanIcomMissingMessageTimerValue

This container contains the configuration parameters for the wakeup

CanIcomRxMessageSignalConfig evaluates to true or if no

It has to be configured as often as a signal is defined as wakeup cause. If

CanIcomRxMessageSignalConfig are defined, the whole wakeup condition is considered to be true. All instances of this container refer to the same

The mask is binary AND with the signal payload. The result will be used in combination of the operations defined in CanIcomSignalOperation with the

(binary AND).

integers.

CanIcomSignalValue.

CanIcomSignalValue.

CanIcomSignalValue.

EQUAL The received signal value masked by

GREATER The received signal value masked by

SMALLER The received signal value masked by

CanIcomSignalMask has at least one bit set in common with CanIcomSignalValue

CanIcomSignalMask is strictly greater than

CanIcomSignalMask is strictly smaller than

CanIcomSignalMask is equal to

Values are interpreted as unsigned

115 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-114-0"></span>**10.2.14 CanIcomRxMessageSignalConfig**

*Container Name* CanIcomRxMessageSignalConfig

causes for matching signals.

at least one Signal conditions defined in a

frame/pdu (see CanIcomMessageId).

*Description* This parameter shall be used to mask a signal in the payload of a CAN

*SWS Item* **ECUC\_Can\_00452 :** 

*Parent Container* CanIcomRxMessage

*SWS Item* **ECUC\_Can\_00487 :**  *Name* CanIcomSignalMask

*Type* EcucIntegerParamDef

*Parent Container* CanIcomRxMessageSignalConfig

message.

CanIcomSignalValue.

18446744073709551615

*Link time* -- *Post-build time* --

*Description* This parameter defines the operation, which shall be used to verify the signal value

*Range* AND The received signal value masked by

*Value Configuration Class Pre-compile time* X All Variants

creates a wakeup condition.

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00462 :**  *Name* CanIcomSignalOperation

*Parent Container* CanIcomRxMessageSignalConfig

*Type* EcucEnumerationParamDef

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

Values are interpreted as unsigned

CanIcomSignalMask then XORed to CanIcomSignalValue is not null.

integers.

XOR The received signal value masked by

*Pre-compile time* X All Variants

*Description* This parameter shall be used to define a signal value which shall be

compared (CanIcomSignalOperation) with the masked

CanIcomSignalMask value of the received signal (CanIcomSignalRef).

*Link time* -- *Post-build time* --

18446744073709551615

point to the same PDU.

*Value Configuration Class Pre-compile time* X All Variants

CanIcomRxMessage.

*Link time* -- *Post-build time* --

*Description* This parameter defines a reference to the signal which shall be checked

additional to the message id (CanIcomMessageId).

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

This reference is used for documentation to define which ComSignal originates this filter setting. All signals being referred by this reference shall

dependency: The signal referenced by CanIcomSignalRef shall be

the CAN Identifier (CanIcomMessageId) configured for this

included in a ComIPdu which matches with the current CAN Controller and

*Value Configuration Class Pre-compile time* X All Variants

scope: ECU

*SWS Item* **ECUC\_Can\_00488 :**  *Name* CanIcomSignalValue

*Type* EcucIntegerParamDef

*Parent Container* CanIcomRxMessageSignalConfig

*Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 ..

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Can\_00456 :**  *Name* CanIcomSignalRef

*Parent Container* CanIcomRxMessageSignalConfig

*Type* Reference to [ ComSignal ]

*Default value* -- *Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

116 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

This container contains the configuration parameters for the wakeup causes for matching received messages. It has to be configured as often as received messages are defined as

constraint: For all CanIcomRxMessage instances the Message

IDs which are defined in CanIcomMessageId and in CanIcomRxMessageIdMask shall not overlap.

117 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-116-0"></span>**10.2.15 CanIcomWakeupCauses**

*Parent Container* CanIcomConfig

*Configuration Parameters* 

CanIcomRxMessage 1..\*

*Included Containers* 

*SWS Item* **ECUC\_Can\_00443 :**  *Container Name* CanIcomWakeupCauses

*Container Name Multiplicity Scope / Dependency* 

*Description* This container contains the configuration parameters of the wakeup causes to leave the power saving mode.

wakeup cause.

118 of 118 Document ID 11: AUTOSAR\_SWS\_CANDriver - AUTOSAR confidential -

<span id="page-117-0"></span>**11 Not applicable requirements**

**[SWS\_Can\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00170, SRS\_BSW\_00383, SRS\_BSW\_00395, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00162, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00453, SRS\_BSW\_00413, SRS\_BSW\_00307, SRS\_BSW\_00447, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00439, SRS\_BSW\_00449, SRS\_BSW\_00378, SRS\_BSW\_00359, SRS\_BSW\_00440, SRS\_SPAL\_12163, SRS\_SPAL\_12462, SRS\_SPAL\_12068, SRS\_SPAL\_12064, SRS\_Can\_01125, SRS\_Can\_01126)