1 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Document Change History**

Interface

Rollout of Runtime Errors

state upon initialization

 Changed the signature of User\_TxConfirmation

switch behavior

Changed the call of

channel

table change

interfaces

buffer length

Changed to call the

 Clarification of SRF handling for Node Configuration Request Resolve inconsistency on channel

Clarification of LIN schedule table

MainFunction\_<ChannelId> of each

Added the new function for schedule

 Removed PostBuildTime from the configuration class of optional

<User\_TriggerTransmit> with the

 Changed to Default Error Tracer from Development Error Tracer

**Date Release Changed by Change Description**

**Document Title** Specification of LIN

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 073

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Changed the description of return

Set the parameter LinIfSlave and

Added the parallel handling for

physical and functional request of

Changed the wakeup handling by

Removed the type NotifResultType

Changed the buffer handling of the

handling of the unexpected PDU for

during the transition to sleep state

Removed chapter(s) on change

retry and failure for LinTp Changed the reception error

Changed the wakeup operation

 Added the As/Cs/Cr timeout observation for LIN TP. Clarified the buffer handling requirement for LIN TP. Deleted CDD for LIN TP. Added the specification of transceiver wakeup.

LinIfLength to obsolete Changed the signature of <User\_RxIndication>

Changed the parameter

 Revised the typo in SWS\_LinIf\_00614

Editorial changes

Editorial changes

LINTP

LIN bus

LinTp

Editorial changes

documentation

'\*' to '1'

value E\_NOT\_OK for LinIf\_Wakeup

LinIfFrameRef.upperMultiplicity from

2 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

Added 5.3.3 Version Check.

LinIf\_TrcvModeType ( LinTrcv\_TrcvModeType,

"WakeUp" to "Wakeup" Changed the configuration

TpParameterType

Driver

now

added

added

extended

Driver extended

Legal disclaimer revised

Legal disclaimer revised

 Wake-up concept reworked Document meta information

Small layout adaptations made

LinTp\_ParameterValueType (

Changed the function name with

parameter for time to "in second"

removed due to Basic Software Modemanager which controls this

Interaction with Complex Device

Interaction with LIN State Manager

 LIN Interface configuration reworked Detection of LIN Response Error

 Support of LIN 2.1 Specification Added support for LIN Transceiver

LIN schedule table manager

 Changed from the parameter name "NetworkHandleType Transceiver" to "NetworkHandleType Channel" Changed the type definitions and deleted from LIN Interface:

3 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Start-up and Wake-up reworked for

Removed API's: LinIf\_InitChannel()

 File structure and requirements traceability adapted to new

Reworked configuration after

Transceiver needs.

template.

Initial release

integrator input.

LinIf\_DeInitChannel() Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

4 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

5 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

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

9 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-8-0"></span>**1 Introduction and functional overview**

together with the AUTOSAR LIN master (i.e. the LIN Interface).

(PDU Router) and lower (LIN Driver) modules are well defined.

The LIN TP is a part of the LIN Interface.

Transceiver Driver.

<span id="page-8-1"></span>channels.

configuration.

**1.1 Architectural overview**

This document specifies the functionality, API and the configuration of the AUTOSAR Basic Software module LIN Interface (LinIf) and the LIN Transport Protocol (LIN TP).

The wake-up functionality is covered within the LIN Interface, LIN Driver and LIN

The base for this document is the LIN 2.1 specification [\[17\].](#page-12-2) It is assumed that the reader is familiar with this specification. This document will not describe LIN 2.1 functionality again but it will try to follow the same order as the LIN 2.1 specification.

The LIN Interface module applies to LIN 2.1 master nodes only. Operating as a slave node is out of scope. The LIN master in AUTOSAR deviates from the LIN 2.1 specification as described in this document but there will be no change in the behavior on the LIN bus. It is the intention to be able to reuse all existing LIN slaves

The LIN Interface is designed to be hardware independent. The interfaces to upper

The LIN Interface may handle more than one LIN Driver. A LIN Driver can support more than one channel. This means that the LIN Driver can handle one or more LIN

According to the Layered Software Architecture [\[2\],](#page-11-2) the LIN Interface is located within the BSW architecture as shown below. In this example, the LIN Interface is connected to two LIN Drivers. However, one LIN Driver is the most common

> LIN NM or Complex Driver

LIN State Manager or Complex Driver

LIN Driver 2

10 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Figure 1 – AUTOSAR BSW software architecture (LIN relevant modules)**

LIN Driver 1

LIN 1 LIN 2

I/O Drivers Communication Drivers

LIN Transceiver Driver

Communication Hardware Abstraction

Debugg ing

LIN Interface (inc. LIN TP)

Diagno stic Com. Manag er

PDU Router or Complex Driver

AUTOSAR COM

The LIN Interface is responsible for providing LIN 2.1 master functionality. This

Switching schedule tables when requested by the upper layer(s).

corresponding response is received within the appropriate frame.

as response within the appropriate LIN frame.

Go-to-sleep and wake-up services.

Diagnostic Transport Layer services.

 Executing the currently selected schedule for each LIN bus the ECU is connected to (transmitting headers and transmitting/receiving responses).

Accepting frame transmit requests from the upper layers and transmit the data

Providing frame receive notification for the upper layer when the

<span id="page-9-0"></span>**1.2 Functional overview**

 **µC**

IPDU Multiple xer

DIO Driver

Error handling.

means:

11 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

*Description:*

LIN TP LIN Transport Protocol (Part of the LIN Interface)

NAD Node Address. Each slave in LIN must have a unique NAD.

able to provide data for a response.

time-bases for the specific cluster.

time – Best case execution time)

has no LIN frame ID.

CF Continuous Frame in LIN TP FF First Frame in LIN TP

document.

*Acronym:*

*Abbreviation /* 

ID Identifier

LDF LIN Description File

NC Node Configuration

PID Protected ID RX Reception

TX Transmission

*Term: Description:*

Maximum frame

Schedule entry is

length

due

SF Single Frame in LIN TP SRF Slave Response Frame

SRS Software Requirement Specification

MRF Master Request Frame

15765-2).

In addition to the acronyms and abbreviations found in the LIN 2.1 specification, the following acronyms and abbreviations are used throughout this document. Some terms already defined in the LIN 2.1 specification have also been defined here in order to provide more clarification, especially for terms used very often in this

N\_As Time for transmission of the LIN frame (any N-PDU) on the sender side (see ISO

Slot Delay The time between start of frames in a schedule table. The unit is in number of

Jitter Difference between longest delay and shortest delay (e.g. Worst case execution

specification (i.e. The nominal frame length plus 40 %).

Sporadic frame This is one of the unconditional frames that are attached to a sporadic slot.

table and a frame (received or transmitted) will be initiated. Slave-to-slave There exist 3 different directions of frames on the LIN bus: Response transmitted

one. This is not described explicitly in the LIN 2.1 specification.

Sporadic slot This is a placeholder for the sporadic frames. The reason to name it slot is that it

Tick The tick is the smallest time entity to handle the communication on all channels.

The maximum frame length is the TFrame\_Maximum as defined in the LIN 2.1

This means that the LIN Interface has arrived at a new entry in the schedule

by the master, Response received by the master and Response transmitted by one slave and received by another slave. The slave-to-slave is describing the last

N\_Cr Time until reception of the next consecutive frame N-PDU (see ISO 15765-2). N\_Cs Time until transmission of the next consecutive frame N-PDU (see ISO 15765-2). P2 Time between reception of the last frame of a diagnostic request on the LIN bus and the slave node being able to provide data for a response. P2\* Time between sending a response pending frame (0x78) and the LIN-slave being

12 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-11-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

<span id="page-11-2"></span>[2] Layered Software Architecture

[4] Specification of Standard Types

[6] Requirements on LIN

<span id="page-11-3"></span>[7] Specification of LIN Driver

[5] Specification of Default Error Tracer

AUTOSAR\_SRS\_LIN.pdf

[8] Specification of ECU Configuration

<span id="page-11-5"></span>[9] Specification of ECU State Manager

[10] Specification of LIN State Manager

AUTOSAR\_SWS\_LINDriver.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_LINStateManager.pdf

[11] Basic Software Module Description Template

AUTOSAR\_SWS\_LINTransceiverDriver.pdf

<span id="page-11-4"></span>[12] Specification of LIN Transceiver Driver

AUTOSAR\_SWS\_PDURouter.pdf

[13] Specification of PDU Router

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_TR\_BSWModuleList.pdf

[3] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-11-1"></span>**3.1 Input documents**

13 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

[14] Specification of Communication Stack Types

[15] Specification of Basic Software Mode Manager

AUTOSAR\_SWS\_BSWModeManager.pdf

<span id="page-12-3"></span>[16] General Specification of Basic Software Modules

AUTOSAR\_SWS\_BSWGeneral.pdf

BSW General), which is also valid for LIN Interface.

<span id="page-12-0"></span>**3.2 Related standards and norms**

<http://www.lin-subbus.org/>

required specification for LIN Interface.

**3.3 Related specification**

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

<span id="page-12-2"></span>[17] LIN Specification Package Revision 2.1, November 24, 2006

<span id="page-12-5"></span><span id="page-12-1"></span>[19] ISO 17987:2016 (all parts), Road vehicles – Local Interconnect Network (LIN)

AUTOSAR provides a General Specification on Basic Software modules [\[16\]](#page-12-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-12-4"></span>[18] SAE J2602-1 (2012-11), LIN Network for Vehicle Applications

14 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-13-0"></span>**4 Constraints and assumptions**

The LIN Interface module can only be used as a LIN master in a LIN cluster. There is only one instance of the LIN Interface in each ECU. If the underlying LIN Driver supports multiple channels, the LIN Interface may be master on more than one

It's assumed that all of connected LIN Slave ECUs can receive a wakeup frame when they are already operational (as LIN Master ECU starts with

J2602 [\[18\]](#page-12-4) and ISO 17987 [\[19\]](#page-12-5) are other standard manifestations of LIN 2.1 [\[17\].](#page-12-2)

AUTOSAR LinIf supports the above standards as far as they are identical to LIN 2.1.

<span id="page-13-3"></span>This specification is applicable to all car domains where LIN is used.

These alternate standards are based on the concepts of LIN 2.1.

**4.3 Clarification about other LIN standards**

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-13-2"></span>LINIF\_CHANNEL\_SLEEP state).

**4.2 Applicability to car domains**

cluster.

15 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

The LIN Interface requires the services of the underlying LIN Driver specified by [\[7\].](#page-11-3)

<span id="page-14-0"></span>**5 Dependencies to other modules**

LIN Transceiver Driver – LinTrcv

 Default Error Tracer – DET ECU State Manager – EcuM LIN State Manager – LinSM BSW Mode Manager – BswM

LIN Driver – Lin

<span id="page-14-1"></span>**5.1 Upper layers**

<span id="page-14-2"></span>**5.1.1 PDU Router and CDD**

**5.1.2 LIN State Manager**

command.

**5.2 Lower layers**

<span id="page-14-6"></span>**5.2.1 LIN Driver**

<span id="page-14-4"></span>**5.1.3 BSW Mode Manager**

the LIN Interface:

PDU Router – PduR

describes the services that are used from these modules.

This section describes the relations to other modules within the basic software. It

The LIN Interface connects to the PDU Router and/or alternative modules above (e.g. Complex Driver) for transmission and reception of frames. It is assumed that these modules are responsible for the copying of the data of the frames for reception and transmission. In case of TP, the PDU Router is the only module above and

The LIN Interface connects to the LIN state manager which is responsible for the control flow of the whole LIN stack. Therefore, it has the following purposes regarding

1. The state manager forwards a schedule table request to the LIN Interface. 2. The state manager requests the transmission of wake-up and sleep

LIN TP that is a part of LIN Interface connects to BSW Mode Manager for requesting

<span id="page-14-5"></span>the schedule table change when upper layer requests the LIN TP operation.

<span id="page-14-3"></span>handles the TP messages buffers either as complete or fragmented messages.

To be able for the LIN Interface to operate, the following modules are interfaced:

16 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

The LIN Interface assumes the following primitives to be provided by the LIN Driver:

(transmit, receive or slave-to-slave communication).

Transmission of the wake-up command (Lin\_Wakeup).

(Lin\_GetStatus). The following cases are distinguished:

the checksum byte has not been received.

sleep command (Lin\_GoToSleepInternal).

o Successful reception/transmission.

o No reception.

o Ongoing transmission.

transmitted).

error).

<span id="page-15-0"></span>the LIN Driver listed above.

Driver specified by [\[12\].](#page-11-4)

**5.2.2 LIN Transceiver Driver**

Drivers to one unique interface.

used LIN transceiver.

Transmission of the go-to-sleep command (Lin\_GoToSleep).

 Transmission of the header and response part of a frame (Lin\_SendFrame). It is assumed that this primitive also tells the direction of the frame response

Setting a LIN channel to state LIN\_CH\_SLEEP without transmitting a go-to-

Query of transmission status and reception of the response part of a frame

o Erroneous reception/transmission (framing error, bit error, checksum

o Ongoing reception – at least one response byte has been received, but

o Channel In sleep (the go-to-sleep command has been successfully

The LIN Interface does not use or access the LIN hardware or assume information about it any way other than what the LIN Driver provides through the function calls to

Optionally, the LIN Interface requires the services of the underlying LIN Transceiver

The LIN Interface maps the following services for all underlying LIN Transceiver

operation modes of each underlying LIN transceiver device.

Read service for LIN transceiver wake up reason support.

function calls to the LIN Transceiver Driver listed above.

Unique LIN Transceiver Driver mode request and read services to manage the

Mode request service to enable/disable/clear wake up event state of each

The LIN Interface does not use or access the LIN hardware or assume information about it any way other than what the LIN Transceiver Driver provides through the

17 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Figure 2 – Header file structure**

<span id="page-16-2"></span>The LIN Interface implementation object in [Figure 2](#page-16-2) represents one or more c-files. It

**[SWS\_LinIf\_00497]** ⌈The LIN Interface shall include the defined include files of all upper layer BSW modules it is connected to, e.g. in case of connection to the PDU

is not required to make the complete implementation in one file.

Router the file PduR\_LinIf.h. ⌋ ()

**[SWS\_LinIf\_00434]** ⌈The LIN Interface shall include the file Lin.h. ⌋ ()

**[SWS\_LinIf\_00498]** ⌈The LIN Interface shall include the file Det.h. ⌋ ()

This chapter describes the header files that will be included by the LIN Interface and

<span id="page-16-0"></span>**5.3 File structure**

possible other modules.

<span id="page-16-1"></span>**5.3.1 Header file structure**

18 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00499]** ⌈The LIN Interface shall include the file ComStack\_Types.h. ⌋ ()

**[SWS\_LinIf\_00638]** ⌈The LinIf.h shall include the file Lin\_GeneralTypes.h for the

**[SWS\_LinIf\_00561]** ⌈The LIN Interface shall include the file PduR\_LinTp.h, if the LIN

**[SWS\_LinIf\_00555]** ⌈The LIN Interface shall include the file LinTrcv.h, if the

**[SWS\_LinIf\_00556]** ⌈The LIN Interface shall include the file LinSM\_Cbk.h. ⌋ ()

**[SWS\_LinIf\_00650]** ⌈The LIN Interface shall include the file BswM\_LinTp.h. ⌋ ()

**[SWS\_LinIf\_00669]** ⌈The LIN Interface shall include the file <CDD\_Cbk.h> for callback declaration of CDD. <CDD\_Cbk.h> is configurable via configuration

**[SWS\_LinIf\_00711]** ⌈A header file LinIf\_Cbk.h shall contain the function declarations

**[SWS\_LinIf\_00690]** ⌈ The LIN Interface shall include the file EcuM.h. ⌋ ()

include of general LIN type declarations. ⌋ ()

parameter LinIfPublicCddHeaderFile. ⌋ ()

for the callback functions in the LIN Interface. ⌋ ()

TP is enabled (configuration parameter LinIfTpSupported). ⌋ ()

configuration parameter LinIfTrcvDriverSupported is set to TRUE. ⌋ ()

SWS\_LinIf\_99999

SWS\_LinIf\_99999

SWS\_LinIf\_00375

SWS\_LinIf\_00373

SWS\_LinIf\_99999

SWS\_LinIf\_00386

SWS\_LinIf\_99999

SWS\_LinIf\_99999

SWS\_LinIf\_99999

SWS\_LinIf\_00355

SWS\_LinIf\_99999

SWS\_LinIf\_00373

SWS\_LinIf\_00198, SWS\_LinIf\_00350

SWS\_LinIf\_00310, SWS\_LinIf\_00387

SWS\_LinIf\_00438, SWS\_LinIf\_00439, SWS\_LinIf\_00441, SWS\_LinIf\_00442

19 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-18-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide

SRS\_BSW\_00010 The memory consumption of all Basic

SRS\_BSW\_00101 The Basic Software Module shall be able

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00171 Optional functionality of a Basic-SW

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

according specific rules

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be

SRS\_BSW\_00334 All Basic Software Modules shall provide

SRS\_BSW\_00336 Basic SW module shall be able to

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00344 BSW Modules shall support link-time

context or not

shutdown

configuration

shall avoid the duplication of code

separate error and status information

specified if it is called from interrupt

an XML file that contains the meta data

SRS\_BSW\_00337 Classification of development errors SWS\_LinIf\_00376

driver demands

compile-time

separate initialization function

platforms.

This chapter contains a matrix that shows the link between the SWS requirements

defined for the LIN Interface and the input requirement documents (SRS).

version and identification information

SW Modules shall be documented for a defined configuration for all supported

to initialize variables and hardware in a

shall provide configuration rules and constraints to enable plausibility checks

provide information about their dependency from faults, signal qualities,

component that is not required in the ECU shall be configurable at pre-

Software Modules shall be enumerated

SRS\_BSW\_00327 Error values naming convention SWS\_LinIf\_00376, SWS\_LinIf\_00729

SRS\_BSW\_00335 Status values naming convention SWS\_LinIf\_00316, SWS\_LinIf\_00319,

**Requirement Description Satisfied by**

SWS\_LinIf\_00198, SWS\_LinIf\_00350

SWS\_LinIf\_99999

SWS\_LinIf\_99999

SWS\_LinIf\_00384

SWS\_LinIf\_00378

SWS\_LinIf\_00373

SWS\_LinIf\_00373

SWS\_LinIf\_00687

SWS\_LinIf\_99999

SWS\_LinIf\_99999

SWS\_LinIf\_00248

SWS\_LinIf\_99999

SWS\_LinIf\_99999

SWS\_LinIf\_00376, SWS\_LinIf\_00535,

SWS\_LinIf\_00340, SWS\_LinIf\_00352

SWS\_LinIf\_00197, SWS\_LinIf\_00469

SWS\_LinIf\_00198, SWS\_LinIf\_00350

SWS\_LinIf\_00198, SWS\_LinIf\_00350

20 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00404 BSW Modules shall support post-build

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00407 Each BSW module shall provide a

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00425 The BSW module description template

SRS\_BSW\_00432 Modules should have separate main

write/transmit data path

SRS\_BSW\_00433 Main processing functions are only

DEM is fully operational.

initialized shall be configurable

information is done within the DEM

module is called

implementation

parameter

parameters

convention

configuration

Software Modules shall be void

types other than void if possible

implemented by AUTOSAR Basic

callback functions shall avoid return

callback functions are allowed to have

AUTOSAR Basic Software Module shall be named according the defined

module is initialized shall be initialized with value 0 before any APIs of the BSW

function to read out the version information of a dedicated module

instances of BSW modules shall be done

configuration structure as single

shall report error events only after the

shall provide means to model the defined trigger conditions of schedulable objects

processing functions for read/receive and

allowed to be called from task bodies

SRS\_BSW\_00437 Memory mapping shall provide the SWS\_LinIf\_99999

provided by the BSW Scheduler

SRS\_BSW\_00385 List possible error notifications SWS\_LinIf\_00376, SWS\_LinIf\_00729

SWS\_LinIf\_00033, SWS\_LinIf\_00128

SWS\_LinIf\_00028, SWS\_LinIf\_00384,

SWS\_LinIf\_00033, SWS\_LinIf\_00128

SWS\_LinIf\_00202, SWS\_LinIf\_00495

SWS\_LinIf\_99999

SWS\_LinIf\_99999

SWS\_LinIf\_00248

SWS\_LinIf\_00378

SWS\_LinIf\_00205

SWS\_LinIf\_00204

SWS\_LinIf\_00062

SWS\_LinIf\_00350

SWS\_LinIf\_00393

SWS\_LinIf\_00386

SWS\_LinIf\_00384

SWS\_LinIf\_00459

SWS\_LinIf\_00384

SWS\_LinIf\_00198

SWS\_LinIf\_00201

SWS\_LinIf\_00314

21 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

possibility to define RAM segments which are not to be initialized during

BSW module shall follow the signature provided by RTE to invoke servers via

SRS\_BSW\_00452 Classification of runtime errors SWS\_LinIf\_00729

shall be mandatory only in LIN master

support half-duplex physical connections.

the driver shall use to poll for transmit /

sleep-mode, this channel shall go back to

initialization of each LIN channel

SRS\_Lin\_01544 Errors shall be handled SWS\_LinIf\_00079, SWS\_LinIf\_00651

startup

interrupts

Rte\_Call API

nodes

SRS\_BSW\_00439 Enable BSW modules to handle

SRS\_BSW\_00440 The callback function invocation by the

SRS\_Lin\_01502 The LIN Interface shall support an API for RX/TX notifications.

SRS\_Lin\_01504 The usage of AUTOSAR architecture

SRS\_Lin\_01514 The LIN Interface shall inform an upper layer about wake-up events

SRS\_Lin\_01515 The LIN Interface shall provide an API to

SRS\_Lin\_01523 There shall be an API call to send the LIN bus to sleep-mode.

SRS\_Lin\_01534 The AUTOSAR LIN Transport Layer shall

SRS\_Lin\_01540 The LIN Transport Layer shall provide an API for initialization.

SRS\_Lin\_01546 The LIN Interface shall contain a Schedule Table Handler.

SRS\_Lin\_01551 One LIN Interface shall support one or more LIN Drivers.

SRS\_Lin\_01555 The LIN driver shall have an API which

receive notifications.

SRS\_Lin\_01558 The LIN Interface shall check for successful data transfer

SRS\_Lin\_01560 If a wakeup occurs during transition to

SRS\_Lin\_01561 The LIN Interface shall define a main

SRS\_Lin\_01564 A Schedule Table Manager shall be

SRS\_Lin\_01569 The LIN Interface shall support

SRS\_Lin\_01571 Transmission request service shall be

SRS\_Lin\_01574 It shall be possible to have one instance of the TP for each channel

the running mode

function

available

separately

provided

wake-up a LIN channel cluster

SWS\_LinIf\_00248

SWS\_LinIf\_00248

SWS\_LinIf\_00313

SWS\_LinIf\_00544

SWS\_LinIf\_00544

SWS\_LinIf\_00544

SWS\_LinIf\_00545

SWS\_LinIf\_00547

SWS\_LinIf\_00550

SWS\_LinIf\_00401

SWS\_LinIf\_00062

22 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

SRS\_Lin\_01576 The LIN 2.1 specification shall be reused as far as possible

SRS\_Lin\_01577 It shall be compatible to LIN protocol

SRS\_Lin\_01579 The AUTOSAR LIN Transport Layer shall

SRS\_Lin\_01584 The bus transceiver driver shall support

into its Standby mode.

SRS\_Lin\_01585 The bus transceiver driver shall support

SRS\_Lin\_01586 The bus transceiver driver shall support

into its Normal mode.

SRS\_Lin\_01587 The LIN Transceiver Driver shall support

SRS\_Lin\_01588 The LIN Transceiver Driver shall support

SRS\_Lin\_01589 The bus transceiver driver shall support

SRS\_Lin\_01590 The node configuration of LIN slaves

SRS\_Lin\_01592 The AUTOSAR LIN Transport Layer shall

requests at any time.

mode.

last wakeup.

table(s).

into its Sleep mode.

Layer for LIN 2.1.

be based on the Diagnostic Transport

an API to send the addressed transceiver

an API to send the addressed transceiver

an API to send the addressed transceiver

an API to read out the current operation

an API to read out the the reason of the

an API to enable and disable the wakeup notification for each bus separately.

shall only be done via defined schedule

support the transmission of functional

specification

23 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

The actual transmission/reception of the different frames is detailed in the chapters

<span id="page-22-0"></span>**7 Functional specification**

SRS\_Lin\_01577)

are missing. Specification of these parts will be made here.

master and the LIN Interface master will be equal.

<span id="page-22-1"></span>channels. ⌋ (SRS\_BSW\_00328, SRS\_Lin\_01551)

LIN 2.1 specification. The existing frame types are:

[7.1.2](#page-25-0) [Frame reception](#page-25-0) and [7.1.3](#page-27-0) [Frame transmission.](#page-27-0)

Diagnostic frames MRF and SRF

existing slaves can be reused. ⌋ ()

**7.1 Frame Transfer**

<span id="page-22-2"></span>to suite the LIN Interface.

 Unconditional frame Event-triggered frame

Sporadic frame

Reserved frames

**7.1.1 Frame types**

This chapter is organized in a way following the same order as the LIN 2.1 specification. This is not always the case since the LIN 2.1 specification sometimes put requirements in different parts of its document. The intention is to enable reading both documents in parallel. It is not required to reinvent the requirements already specified in the LIN 2.1 specification. However, there are specific details for AUTOSAR and parts that need to be specified since they are not specified enough or

The LIN Interface shall support the behavior of a master in the LIN 2.1 specification. The following requirements are the base requirements and the rest of the

**[SWS\_LinIf\_00248]** ⌈The LIN Interface shall support the behavior of the master in the LIN 2.1 specification. ⌋ (SRS\_BSW\_00425, SRS\_Lin\_01576, SRS\_Lin\_01504,

The requirement above basically means that the communication from a LIN 2.1

**[SWS\_LinIf\_00249]** ⌈The LIN Interface shall realize the master behavior so that

**[SWS\_LinIf\_00386]** ⌈The LIN Interface shall be able to handle one or more LIN

All the functionality of the Protocol Specification in the LIN 2.1 specification is used. Some parts of the specification need some clarification and additional requirements

The following requirements apply to the different frame types that are specified in the

requirements in this chapter are refinements of these base requirements.

24 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

This is the normal frame type that is used in LIN clusters. Its transportation on the

Event-triggered frames are used to enable sporadic transmission from slaves. The

Since more than one slave may respond to an event-triggered frame header, a collision may occur. The transmitting slaves shall detect this and withdraw from

**[SWS\_LinIf\_00588]** ⌈If a collision occurs in an event-triggered frame response, then the LIN Interface shall switch to the corresponding collision resolving schedule table.

<span id="page-23-0"></span>**[SWS\_LinIf\_00176]** ⌈The LIN Interface shall switch to the given collision resolving schedule table at the end of the current frame slot after a collision has been detected.

**[SWS\_LinIf\_00519]** ⌈The collision resolving schedule table is given by the LIN

The LIN 2.1 specification defines a sporadic frame. A more precise definition of the

Sporadic slot – This is a placeholder for the sporadic frames. The reason to

Sporadic frame – This is one of the unconditional frames that are attached to a

The LIN 2.1 specification does not specify how slaves may transmit sporadic frames.

**[SWS\_LinIf\_00012]** ⌈The master shall be the only allowed transmitter of a sporadic

**[SWS\_LinIf\_00436]** ⌈Only a sporadic frame shall allocate a sporadic slot (defined in

Upper layers decide the transmission of a sporadic frame. Therefore, an API call

must be available to set the sporadic frame pending for transmission.

Interface configuration (configuration parameter LinIfCollisionResolvingRef). ⌋ ()

normal usage for this type of frame is in non-time-critical functions.

**7.1.1.1 Unconditional frame**

**7.1.1.2 Event-triggered frame**

communication.

**7.1.1.3 Sporadic frame**

sporadic slot.

the LIN 2.1 specification). ⌋ ()

sporadic frames is needed here:

name it "slot" is that it has no LIN frame ID.

frame (defined in the LIN 2.1 specification). ⌋ ()

⌋ ()

⌋ ()

bus strictly follows the schedule table.

25 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00470]** ⌈The LIN Interface shall flag the specific sporadic frame (defined

**[SWS\_LinIf\_00471]** ⌈The LIN Interface shall transmit the specific sporadic frame (defined in the LIN 2.1 specification) in the associated sporadic slot according to the

The priority of the sporadic frames is the order in which the sporadic frames are listed

**[SWS\_LinIf\_00014]** ⌈The priority of sporadic frames (defined in the LIN 2.1 specification) allocated to the same schedule slot is defined by the configuration

The Master Request Frame (MRF) and Slave Response Frame (SRF) are frames with a fixed ID that are used for transportation of LIN 2.1 node configuration services

The LIN 2.1 specification is vague in specifying when MRF and SRF are to be transported and when the corresponding schedule entry is due. The LIN Interface processes the schedule (Schedule Table Manager) and therefore knows when a TP

**[SWS\_LinIf\_00066]** ⌈The LIN Interface shall send an MRF if there is an ongoing TP

Note that also the node configuration mechanism uses the MRF but above requirement does only apply when the MRF is encountered in the schedule table.

For the slave response frame, the master node sends only the header. Generally, it is always sent because the master cannot know whether the slave has anything to send in the response part of the frame. An exception to that is the case when the master node wishes to prevent reception of such a frame during a TP frame

**[SWS\_LinIf\_00023]** ⌈The LIN Interface shall always send an SRF header when a schedule entry is due except if the TP indicates that the upper layer is temporarily

transmission is ongoing. Therefore, the following requirement can be stated:

transmission, when a schedule entry is due, and there is data to be sent. ⌋ ()

The node configuration shall have special schedule entries as seen below.

sequence because there is no buffer to store them.

The LIN 2.1 specification does not allow reserved frames.

unable to provide a receive buffer. ⌋ ()

**7.1.1.5 Reserved frames**

in the LDF. The priority mechanism of the LDF is not applicable here.

in the LIN 2.1 specification) for transfer. ⌋ ()

priority of the sporadic frames. ⌋ ()

parameter LinIfFramePriority. ⌋ ()

and TP messages.

**7.1.1.4 Diagnostic Frames MRF and SRF**

26 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00472]** ⌈The LIN Interface shall not use reserved frames (defined in the

The LIN master controls the schedules and therefore initiates all frames on the bus.

entry with an SRF can be silent or pending for transportation).

and latest when the next schedule entry is due. ⌋ ()

The requirements in this chapter are applicable to all received frame types that are received by the master if scheduled and pending for transportation (e.g. a schedule

**[SWS\_LinIf\_00419]** ⌈The LIN Interface shall call the function Lin\_SendFrame of the

The LIN Driver will automatically be set to reception state after the header is

**[SWS\_LinIf\_00030]** ⌈The LIN Interface shall determine the status of the LIN Driver module by calling the function Lin\_GetStatus earliest after the maximum frame length

It is up to the LIN Interface module's implementer to find an efficient way to determine the status check of the LIN Driver. The normal implementation would be that the status is checked within each LinIf\_MainFunction\_<ChannelId> function call after the maximum frame length has passed. In this case, the frame transmission is still going on (busy) the status determination shall be checked again within the next LinIf\_MainFunction\_<ChannelId> function call (if the current

The [Figure 3](#page-26-0) shows an example of how the frame transmission is initiated and

LinIf\_MainFunction\_<ChannelId> does not start a new frame of course).

LIN Driver module when a new schedule entry for a frame reception is due. ⌋ ()

<span id="page-25-0"></span>LIN 2.1 specification). ⌋ ()

**7.1.2 Frame reception**

**7.1.2.1 Header**

**7.1.2.2 Response**

**7.1.2.3 Status check**

confirmed on the bus.

<span id="page-25-1"></span>transmitted.

time

27 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00466]** ⌈When the LIN Interface has determined the LIN Driver module's status as LIN\_RX\_NO\_RESPONSE, the LIN Interface shall consider the

**Figure 3 – Lin\_GetStatus call example**

LinIf\_MainFunction\_<ChannelId>

LinIf\_MainFunction\_<Chan nelId> calls Lin\_GetStatus.

LIN frame

will initiate the frame.

Nominal LIN frame length

Maximum frame length (i.e. +40 %)

<span id="page-26-0"></span>When the status from the function Lin\_GetStatus is returned and a frame is received,

**[SWS\_LinIf\_00033]** ⌈The LIN Interface shall invoke <User\_RxIndication> with the received data only when LIN Interface determines the LIN Driver module's status is

**[SWS\_LinIf\_00259]** ⌈When the LIN Interface is receiving an event-triggered frame and the LIN Driver module's status is LIN\_RX\_BUSY or LIN\_RX\_ERROR, the LIN

This is considered that a collision may occur, which is handled as described in chapter 7.1.1.2. The following shall apply, if none of the slave reply on the event-

**[SWS\_LinIf\_00258]** ⌈When the LIN Interface has received an event-triggered frame and determined the LIN Driver module's status to be LIN\_RX\_NO\_RESPONSE, the

**[SWS\_LinIf\_00254]** ⌈When the LIN Interface has determined the LIN Driver module's status as LIN\_RX\_BUSY or LIN\_RX\_ERROR, the LIN Interface shall consider the received frame as lost. Therefore, the LIN Interface shall report the runtime error code LINIF\_E\_RESPONSE to the Default Error Tracer, if this frame is

the following interpretation for different types of frames takes place:

LIN\_RX\_OK. ⌋ (SRS\_Lin\_01502, SRS\_Lin\_01558)

LinIf\_MainFunction\_ <ChannelId> calls

Interface shall not consider the status as an error. ⌋ ()

LIN Interface shall not consider this status as an error. ⌋ ()

triggered frame header.

Bus activity

an unconditional frame. ⌋ ()

28 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00128]** ⌈If the return code of the function Lin\_GetStatus is LIN\_TX\_OK, the LIN Interface shall issue a <User\_TxConfirmation> callback with result E\_OK. ⌋

expected frame as lost. Therefore, the LIN Interface shall report the runtime error code LINIF\_E\_RESPONSE to the Default Error Tracer, if this frame is an

If there is disturbance on the bus, the LIN Interface may have problems sending out the header. The philosophy of the LIN 2.1 specification in this case is not reporting the error to upper layers. The same behavior applies also for transmitted and slave-

**[SWS\_LinIf\_00458]** ⌈The LIN Interface shall not report a header error to the upper layers when the return code of the LIN Driver module's function Lin\_GetStatus is

A LIN frame is transmitted in the LinIf\_MainFunction\_<ChannelId> when a new

The requirements in this chapter are applicable to all frame types that are transmitted by the master if scheduled and pending for transportation (e.g. an unconditional frame that is scheduled is always pending for transportation, a sporadic frame slot

**[SWS\_LinIf\_00225]** ⌈ The LIN Interface shall call the function <User\_TriggerTransmit> with the PduInfoPtr pointer containing data buffer (SduDataPtr) and buffer length (SduLength) to get the data part of the frame (data in the LIN frame response) when a schedule entry for a frame transmission is due. ⌋ ()

**[SWS\_LinIf\_00226]** ⌈After getting the data part of the frame (when the function <User\_TriggerTransmit> returns E\_OK), the LIN Interface shall call the LIN Driver module's function Lin\_SendFrame to provide the LIN Driver a pointer to the data part.

**[SWS\_LinIf\_00706]** ⌈When the function <User\_TriggerTransmit> returns E\_NOT\_OK, the LIN Interface shall not transmit the sporadic or unconditional frame

unconditional frame. ⌋ ()

<span id="page-27-0"></span>LIN\_TX\_HEADER\_ERROR. ⌋ ()

may be pending for transportation or silent).

**7.1.3 Frame transmission**

**7.1.3.1 Header and response**

<span id="page-27-1"></span>for which the data was requested. ⌋ ()

(SRS\_Lin\_01502, SRS\_Lin\_01558)

**7.1.3.2 Status check**

schedule entry is due.

⌋ ()

to-slave frames.

29 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00418]** ⌈The LIN Interface shall not check the LIN Driver module's

status after the transportation of the slave-to-slave communication response. ⌋ ()

**[SWS\_LinIf\_00728]** ⌈If the return code of the function Lin\_GetStatus is LIN\_TX\_ERROR or LIN\_TX\_BUSY, the LIN Interface shall issue a

**[SWS\_LinIf\_00036]** ⌈If the return code of the function Lin\_GetStatus is LIN\_TX\_ERROR and any LIN frame transmission is attempted, the LIN Interface shall consider the transmitted frame as lost and report the runtime error code

**[SWS\_LinIf\_00465]** ⌈If, just before a new frame is transmitted, the return code of the function Lin\_GetStatus is LIN\_TX\_BUSY, the LIN Interface shall consider the old frame as lost and report the runtime error code LINIF\_E\_RESPONSE to the Default

**[SWS\_LinIf\_00463]** ⌈If the LIN Interface has transmitted a sporadic frame

Note that sporadic frames should not be used in combination with a PduR FiFo

The third direction of a frame is the slave-to-slave communication. This is a supported but not recommended way to use the LIN bus. It creates dependencies

**[SWS\_LinIf\_00416]** ⌈The LIN Interface shall call the LIN Driver module's function Lin\_SendFrame when a new schedule entry for a slave-to-slave communication is

**[SWS\_LinIf\_00417]** ⌈The LIN Interface shall not be involved in the slave-to-slave

communication, in either transmission or reception of the response. ⌋ ()

<User\_TxConfirmation> callback with result E\_NOT\_OK. ⌋ ()

LINIF\_E\_RESPONSE to the Default Error Tracer. ⌋ ()

successfully, it shall reset the pending flag.⌋ ()

**7.1.4 Slave-to-slave communication**

between the slaves that are not desirable.

Error Tracer. ⌋ ()

**7.1.4.1 Header**

**7.1.4.2 Response**

**7.1.4.3 Status check**

due. ⌋ ()

<span id="page-28-0"></span>(PduRTxBufferDepth > 1).

30 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

The schedule table is the basis of all communication in an operational LIN cluster. Because the LIN Interface always operates as a LIN master, it has to process the

Each channel may have separate sets of schedule tables. The time between starts of

**[SWS\_LinIf\_00261]** ⌈The delay between processing two frames shall be a multiple

**[SWS\_LinIf\_00231]** ⌈The LIN Interface shall provide a predefined schedule table per

**[SWS\_LinIf\_00263]** ⌈The schedule table NULL\_SCHEDULE shall contain no

The LinIf\_MainFunction\_<ChannelId> is the central processing function in the LIN Interface. It has to be called periodically. The task of the function LinIf\_MainFunction\_<ChannelId> is to poll the Schedule Table Manager, initiate frame transmission, resolve transmissions and interact with upper and lower layers.

The SchM will call the function LinIf\_MainFunction\_<ChannelId> periodically with a

The schedule table manager handles the schedule table and therefore indicates

The schedule table manager of the LIN Interface supports two types of schedule

The idea to support two types of schedule tables is that there is a set of "normal" schedule tables defined as RUN\_CONTINUOUS that are executed in normal communication. The RUN\_ONCE schedule table is used for making specific requests

<span id="page-29-2"></span>period which is given by the configuration parameter LinIfMainFunctionPeriod.

The schedule table manager is not defined in the LIN 2.1 specification.

from the LIN cluster. The use cases for RUN\_ONCE schedule tables are:

of a period which is given by configuration parameter LinIfMainFunctionPeriod. ⌋ ()

frames (delay) is a multiple of the time-base for the specific cluster.

channel (named NULL\_SCHEDULE). ⌋ ()

<span id="page-29-0"></span>**7.2 Schedules**

schedule table.

<span id="page-29-1"></span>entries. ⌋ ()

**7.2.1 LinIf\_MainFunction**

**7.2.2 Schedule table manager**

when frame transmission and reception occurs.

tables: RUN\_CONTINUOUS and RUN\_ONCE.

- starting a diagnostic session

- make a LIN 2.1 node configuration - poll event-triggered or sporadic frames

31 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00727]** ⌈The point in time where a schedule table switch is performed depends on the optional configuration parameter LinIfScheduleChangeNextTimeBase. If LinIfScheduleChangeNextTimeBase is disabled or absent, the schedule table shall be switched after the current entry of the active schedule table is ended. If LinIfScheduleChangeNextTimeBase is enabled, the schedule table shall be switched when message transmission or reception within an entry has been completed, ensured by status checks for transmission and reception.

Note: The conditions under which schedule table switches can take place are given by SWS\_LinIf\_00176, SWS\_LinIf\_00293, SWS\_LinIf\_00393, SWS\_LinIf\_00588, SWS\_LinIf\_00617, SWS\_LinIf\_00656, SWS\_LinIf\_00660, and SWS\_LinIf\_00664.

Special treatment is needed for the NULL\_SCHEDULE. Since, it should be possible

**[SWS\_LinIf\_00444]** ⌈If the LIN Interface's environment is requesting a NULL\_SCHEDULE (or set in case of initialization or sleep) the schedule table manager of the LIN Interface shall change to NULL\_SCHEDULE at the next possible

The LIN Interface allows changing of the current schedule table to another one or to the beginning of the same schedule table. The function LinIf\_ScheduleRequest will select the schedule table to be executed. The actual switch to the new schedule is

**[SWS\_LinIf\_00028]** ⌈The LIN Interface shall start the newly requested schedule table at the next possible time (e.g. at start of a frame slot) if the current schedule is

Note: It is possible to request the same schedule table again. In this case, the table is

**[SWS\_LinIf\_00393]** ⌈The LIN Interface shall execute a schedule table of the type RUN\_ONCE from the first entry to the last entry before changing to a new schedule table. But, if a collision occurs in an event-triggered frame response, the LIN Interface shall switch to a collision resolving schedule table according to

**[SWS\_LinIf\_00495]** ⌈If the switch to a requested schedule table has been performed, the schedule table manager shall call the function

For the sporadic frames, a schedule table switch means that the states of these

⌋ ()

to set this schedule at any time.

made as follows:

restarted.

time (even if the current is RUN\_ONCE). ⌋ ()

RUN\_CONTINUOUS. ⌋ (SRS\_Lin\_01546)

**[SWS\\_LinIf\\_00176](#page-23-0)**. ⌋ (SRS\_Lin\_01546)

frames are not affected.

<User>\_ScheduleRequestConfirmation. ⌋ (SRS\_Lin\_01564)

32 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00438]** ⌈The LIN Interface state-machine shall have the state

**[SWS\_LinIf\_00439]** ⌈The LIN Interface state-machine shall have the state

**[SWS\_LinIf\_00029]** ⌈The state of sporadic frames shall not be cleared when the

**[SWS\_LinIf\_00397]** ⌈The LIN Interface shall perform the latest requested schedule table of the type RUN\_CONTINUOUS if no further schedule requests are left to be

**[SWS\_LinIf\_00485]** ⌈The definition where the execution of a RUN\_CONTINUOUS schedule table shall be proceeded in case it has been interrupted by a table of the type RUN\_ONCE shall be configurable by the configuration parameter

**Note:** Since the function LinIf\_Init will set the NULL\_SCHEDULE it means that there

The network management described in this chapter is based on the LIN 2.1 specification network management and shall be not mixed up with the AUTOSAR

In addition to the wake-up request and the go-to-sleep command, the network management is extended with node management. The node management describes

The LIN Interface shall operate as a state-machine. Each physical channel which is

<span id="page-31-1"></span>more precisely than the LIN 2.1 specification how a node operates.

connected to the LIN Interface operates in a sub-state-machine.

**[SWS\_LinIf\_00039]** ⌈The LIN Interface shall have one state-machine.

schedule table is changed. ⌋ ()

LinIfResumePosition. ⌋ ()

network management.

**7.3.1 Node Management**

**7.3.1.1 LIN Interface state-machine**

LINIF\_UNINIT. ⌋ (SRS\_BSW\_00335)

LINIF\_INIT. ⌋ (SRS\_BSW\_00335)

The state-machine is depicted in [Figure 4.](#page-33-1) ⌋ ()

**7.3 Network management**

served after a RUN\_ONCE schedule table. ⌋ ()

<span id="page-31-0"></span>is always a latest requested schedule table.

33 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00381]** ⌈When the LIN Interface's environment has called the function LinIf\_Init, the LIN Interface state-machine shall transit from LINIF\_UNINIT to

**[SWS\_LinIf\_00290]** ⌈Each LIN channel shall have a separate channel state-

**[SWS\_LinIf\_00441]** ⌈The LIN channel sub-state-machine shall have the state

**Note:** In the LIN channel state LINIF\_CHANNEL\_OPERATIONAL the corresponding

**[SWS\_LinIf\_00189]** ⌈The LIN Interface shall transmit LIN frame headers and receive/transmit responses only when the corresponding LIN channel is in the state

**[SWS\_LinIf\_00053]** ⌈In the state LINIF\_CHANNEL\_OPERATIONAL, the LIN Interface shall process the currently selected schedule table within the function

**[SWS\_LinIf\_00507]** ⌈The LIN Interface shall transit from LINIF\_UNINIT to LINIF\_CHANNEL\_SLEEP without sending go-to-sleep command, when the function

Note: it is assumed that automatically slave nodes will enter bus sleep mode earliest

**[SWS\_LinIf\_00442]** ⌈The LIN channel sub-state-machine shall have the state

**[SWS\_LinIf\_00478]** ⌈The LIN Interface shall transit from the channel state LINIF\_CHANNEL\_SLEEP to LINIF\_CHANNEL\_OPERATIONAL when it has

**Note:** When entering or exiting the LIN channel state LINIF\_CHANNEL\_SLEEP, the LIN Interface shall not set the hardware interface or the µ-controller into a new power

after 4s and latest 10s of bus inactivity (as specified in LIN 2.1).

detected a wake-up request for the corresponding channel. ⌋ ()

LINIF\_CHANNEL\_SLEEP. ⌋ (SRS\_BSW\_00335)

The sub-state-machine of the state LINIF\_INIT is depicted in [Figure 4.](#page-33-1)

LINIF\_CHANNEL\_OPERATIONAL. ⌋ (SRS\_BSW\_00335)

LIN channel shall be initialized and operate normally.

LINIF\_CHANNEL\_OPERATIONAL. ⌋ ()

LinIf\_MainFunction\_<ChannelId>. ⌋ ()

LinIf\_Init is called. ⌋ ()

mode.

LINIF\_INIT. ⌋ ()

machine. ⌋ ()

**7.3.1.2 LIN channel sub-state-machine**

34 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-33-3"></span>**[SWS\_LinIf\_00597]** ⌈When processing the go-to-sleep command and the channel is in the state LINIF\_CHANNEL\_SLEEP, the function LinIf\_MainFunction\_<ChannelId>

LINIF\_CHANNEL\_SLEEP

For each channel

**[SWS\_LinIf\_00043]** ⌈When a channel is in the LIN channel state LINIF\_CHANNEL\_SLEEP, the function LinIf\_MainFunction\_<ChannelId> shall not

Reset

initiate any traffic on the bus for the corresponding LIN channel. ⌋ ()

LINIF\_UNINIT

LINIF\_INIT

LinIf\_Wakeup

<span id="page-33-1"></span>**Figure 4 – LIN Interface state-machine and LIN Interface channel sub-state-machine**

The function LinIf\_GotoSleep initiates a transition into sleep mode on the selected channel/controller. The transition is carried out by transmitting a LIN diagnostic master request frame with its first data byte equal to 0 (zero). This is called the go-to-

<span id="page-33-2"></span>**[SWS\_LinIf\_00453]** ⌈When processing the go-to-sleep command and the channel is not in the state LINIF\_CHANNEL\_SLEEP, the function LinIf\_MainFunction\_<ChannelId> shall call the function Lin\_GoToSleep instead of

the scheduled frame latest when the next schedule entry is due. ⌋ ()

Lin\_GetStatus==LIN\_CH\_SLEEP

LinIf\_Init

LINIF\_CHANNEL\_OPERATIONAL

<span id="page-33-0"></span>**7.3.2 Go to sleep process**

sleep command in the LIN 2.1 specification.

LinIf\_GotoSleep

35 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

There are different possibilities to wake-up a LIN channel. Either the upper layer requests a wake-up through the LinIf\_Wakeup call or a bus wake-up is detected. If a bus wake-up is detected, LinIf\_Wakeup is also called when the upper layer enters

shall call the function Lin\_GoToSleepInternal instead of the scheduled frame latest

Rational: This will prevent a wake-up of the attached LIN slaves due to the

This means that the function LinIf\_MainFunction\_<ChannelId> can call the function Lin\_GoToSleep in the interval starting when the previous frame is finished until the

**[SWS\_LinIf\_00712]** ⌈When the function Lin\_GoToSleep or Lin\_GotoSleepInternal is called, the function LinIf\_MainFunction\_<ChannelId> shall clear the wakeup flag of

**[SWS\_LinIf\_00455]** ⌈When processing the go-to-sleep command, the function LinIf\_MainFunction\_<ChannelId> shall call the function Lin\_GetStatus of the LIN Driver module, after the delay of the sleep mode frame has passed. When the return code of the function Lin\_GetStatus is LIN\_CH\_SLEEP, the function LinIf\_MainFunction\_<ChannelId> shall set the channel state of the affected channel to LINIF\_CHANNEL\_SLEEP. In this case, the go-to-sleep command transmission

**[SWS\_LinIf\_00454]** ⌈When processing the go-to-sleep command, the function LinIf\_MainFunction\_<ChannelId> shall call the function Lin\_GetStatus of the LIN Driver module, after the delay of the sleep mode frame has passed. When the return code of the function Lin\_GetStatus is not LIN\_CH\_SLEEP, the go-to-sleep command

**[SWS\_LinIf\_00557]** ⌈When the go-to-sleep command was sent successful or the function Lin\_GoToSleepInternal was called, the LIN Interface shall invoke the

**[SWS\_LinIf\_00558]** ⌈When the go-to-sleep command was not sent successful, the LIN Interface shall invoke the function <User>\_GotoSleepConfirmation with the

**[SWS\_LinIf\_00293]** ⌈When entering the LINIF\_CHANNEL\_SLEEP state during the go-to-sleep command process, the function LinIf\_MainFunction\_<ChannelId> shall

function <User>\_GotoSleepConfirmation with the parameter TRUE. ⌋ ()

<span id="page-34-0"></span>switch the current used schedule table to the NULL\_SCHEDULE. ⌋ ()

next schedule entry is due. This is up to the implementer to decide.

when the next schedule entry is due. ⌋ ()

transmission of the go-to-sleep command.

selected channel. (see **[SWS\\_LinIf\\_00716](#page-73-2)**) ⌋ ()

has successfully been performed. ⌋ ()

transmission has failed. ⌋ ()

parameter FALSE. ⌋ ()

**7.3.3 Wake up process**

36 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

the FULL\_COM mode after a successful validation through the function

**[SWS\_LinIf\_00496]** ⌈When the return code of the function LinIf\_Wakeup is E\_OK, the LIN Interface shall issue the function <User>\_WakeupConfirmation with the

**[SWS\_LinIf\_00670]** ⌈When the return code of the function LinIf\_Wakeup is E\_NOT\_OK, the LIN Interface shall issue the function <User>\_WakeupConfirmation

It may happen that the upper layer requests a wake-up, when the upper layer has requested the go-to-sleep command to be transmitted and while it is pending (from the go-to-sleep request until the status check of the frame). In this case, the following

**[SWS\_LinIf\_00459]** ⌈If the go-to-sleep command is requested and the upper layer requests a wake-up before the go-to-sleep command is executed, the LIN Interface shall neither send the pending go-to-sleep command nor a wake-up on the bus and shall maintain the LIN channel state LINIF\_CHANNEL\_OPERATIONAL. ⌋

<span id="page-35-0"></span>**[SWS\_LinIf\_00460]** ⌈When the LIN Interface has checked the go-to-sleep command during the transition to sleep, using the function Lin\_GetStatus of the LIN Driver module and the return code of this function is LIN\_CH\_SLEEP, the LIN Interface

**[SWS\_LinIf\_00699]** ⌈In case of **[SWS\\_LinIf\\_00460](#page-35-0)**, LIN Interface shall not invoke the

shall call the function Lin\_Wakeup to wake-up the channel again. ⌋ ()

LinIf\_CheckWakeup.

parameter TRUE. ⌋ ()

shall apply:

(SRS\_Lin\_01560)

with the parameter FALSE. ⌋ ()

**7.3.3.1 Wakeup during sleep transition**

function <User>\_GotoSleepConfirmation. ⌋ ()

time

37 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Figure 5 – Wake up requested before confirmation of go-to-sleep command**

and the frame will start.

Here the LIN driver will confirm the transmission of the go-to-sleep command. Since the wake-up request is made before, the state LINIF\_CHANNEL\_OPERATIONAL will be

The Lin\_GoToSleep will be called here

Here a slave is transmitting the wake-up request.

Go-to-sleep command

LinIf\_GotoSleep is

called here.

maintained.

The LIN Interface has to be able to report communication errors on the bus in the same manner as the LIN 2.1 specification describes. However, the reporting is

There is an internal reporting within the own node (by using the API call l\_ifc\_read\_status defined in the LIN 2.1 specification) that sets the Error\_in\_response (not to be confused with the slave signal Response\_Error) and the Succesful\_transfer bits. The strategy here is only to report errors and not to monitor

The conditions for the Error\_in\_response will be set in the LIN Interface in the same way as described in the LIN 2.1 specification but not reported in the same way. How

Note that node configuration here means the configuration described in the LIN 2.1

The Diagnostic Transport Layer and the Node Configuration in LIN 2.1 specification share the MRF and SRF. This will not be a conflict since the Node Configuration is

<span id="page-36-1"></span>the Error\_in\_reponse is handled is described in chapters [7.1.2.3](#page-25-1) and [7.1.3.2.](#page-27-1)

specification and has nothing to do with the AUTOSAR configuration.

**7.5 Diagnostics and Node configuration**

<span id="page-36-0"></span>**7.4 Status Management**

LinIf\_MainFunction \_<ChannelId> calls

different.

Bus activity

successful transfers.

using the fixed frame types.

38 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00409]** ⌈The LIN Interface shall support the FreeFormat (defined in the

The Node Configuration in the LIN 2.1 specification is about configuring a slave to be able to operate in a LIN cluster and make the LIN cluster collision free (in terms of

The LIN 2.1 specification specifies two ways for the LIN master to configure slaves:

By using the defined Node Configuration API.

Therefore, only the Schedule Table approach is used.

By using the LIN 2.1 API and by using the services directly in the Schedule

The idea here is to store the Node Configuration services in the configuration.

**[SWS\_LinIf\_00401]** ⌈The LIN Interface shall only do the Node Configuration (defined in the LIN 2.1 specification) by using services directly in the Schedule Table. ⌋

The LIN 2.1 specification defines a Node Model that describes where the

**[SWS\_LinIf\_00308]** ⌈The LIN Interface shall not use a Node Model (defined in the

The Node Model, which is specified in the LIN specification, is meant only for slaves

The LIN Interface provides node configuration services as specified in the LIN 2.1 specification. The node configuration mechanism uses the same LIN frame structure as the LIN TP. The Node Configuration will only use Single Frames (SF) for

**[SWS\_LinIf\_00309]** ⌈The LIN Interface shall support the Node Configuration requests "Assign Frame ID" (defined in the LIN 2.0 specification), "Assign Frame ID range" (defined in the LIN 2.1 specification), "Unassign Frame ID" (defined in the LIN 2.0 specification) and "Save Configuration" (defined in the LIN 2.1 specification). ⌋ ()

<span id="page-37-0"></span>**7.5.1 Node configuration**

NAD and frame ID's).

Table.

(SRS\_Lin\_01590)

**7.5.1.1 Node Model**

configuration is stored.

LIN 2.1 specification). ⌋ ()

LIN 2.1 specification). ⌋ ()

**7.5.1.2 Node Configuration services**

and not for masters.

transportation.

39 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

The response of the FreeFormat is not defined within the LIN 2.1 specification.

The Node Configuration requests "Assign NAD", "Conditional change NAD" and

**[SWS\_LinIf\_00310]** ⌈The support for the Node Configuration request "Assign NAD" (defined in the LIN 2.1 specification) and "Conditional change NAD" (defined in the LIN 2.1 specification) shall be pre-compile time configurable On/Off by the

The LIN 2.1 specification states that the Data Dump request shall not be used in

**[SWS\_LinIf\_00408]** ⌈The LIN Interface shall not support the Node Configuration

The Read-by-Identifier service is not considered as node configuration. It is more considered as a identification service. Therefore, it is senseless to support the Readby-Identifier service as a schedule table command. It is the responsibility of the

**[SWS\_LinIf\_00090]** ⌈The LIN Interface shall not support the function Read-by-

The LIN 2.1 specification allows Node Configuration in schedule tables. This decouples the application from this functionality. Therefore, it is possible to store this

**[SWS\_LinIf\_00479]** ⌈The LIN Interface shall process the fixed MRF entries without

**[SWS\_LinIf\_00709]** ⌈The LIN Interface shall not send the SRF header when the

It is possible to put a SRF in the schedule table after a node configuration command. A slave may answer to a node configuration command as defined in the LIN 2.1

configuration parameter LinIfNcOptionalRequestSupported. ⌋ (SRS\_BSW\_00171)

Therefore, a response from a slave cannot be processed.

request Data Dump (defined in the LIN 2.1 specification). ⌋ ()

diagnostic layer to support the function Read-by-Identifier.

A number of fixed MRFs are defined in the LIN 2.1 specification.

Identifier (defined in the LIN 2.1 specification). ⌋ ()

**7.5.1.4 Node Configuration in Schedule Table**

"Data Dump" are optional in the LIN 2.1 specification.

operational clusters.

**7.5.1.3 Node Configuration API**

functionality in the configuration.

the interaction with an upper layer. ⌋ ()

transmission of a fixed MRF failed. ⌋ ()

specification.

40 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00387]** ⌈The support for the LIN TP shall be pre-compile time configurable by the configuration parameter LinIfTpSupported. ⌋ (SRS\_BSW\_00171)

**[SWS\_LinIf\_00404]** ⌈The LIN Interface shall take no action if it has put a SRF in the schedule table after a node configuration command and if the answer of the slave is

The response from the slave is not optional for the node configuration requests according to the LIN 2.1 specification. However, if the SRF header is scheduled after a node configuration request, it is considered that a response is expected. Therefore,

**[SWS\_LinIf\_00405]** ⌈The LIN Interface shall report the runtime error code LINIF\_E\_NC\_NO\_RESPONSE to the Default Error Tracer, if it has put a SRF in the schedule table after a node configuration command and if there's no response from any slaves (timed out). The error shall always be reported, even if the previous

Note: The LIN Interface will not report the runtime error code LINIF\_E\_NC\_NO\_RESPONSE, if there's any slave response (regardless of its

Note that there is no negative answer for node configuration requests defined in the LIN 2.1 specification. Only the function Read-by-Identifier supports a negative answer. As this function is not supported within the LIN Interface, there are no

In the LIN 2.1 specification, the Transport Protocol (TP) is optional to implement.

It is only relevant to support the Diagnostic Transport Layer in the LIN Interface (and this is what is called the LIN TP). The Signal Based diagnostics has no meaning since signals are not defined here. The User Defined diagnostics shall not be used

**[SWS\_LinIf\_00313]** ⌈The LIN Interface shall support the Diagnostic Transport Layer (defined in the LIN 2.1 specification) without the contained Diagnostic API which

The support of the LIN TP shall be configurable on/off to make the LIN Interface

since all Diagnostic communication shall use the Diagnostic Transport Layer.

configuration command was not transmitted successfully. ⌋ ()

<span id="page-39-0"></span>negative responses to process for the LIN Interface.

**7.5.2 Diagnostics – Transport Protocol**

There are three types of diagnostics defined:

represents the LIN TP. ⌋ (SRS\_Lin\_01579)

smaller when LIN TP is not used.

 Signal Based diagnostics User Defined diagnostics Diagnostic Transport Layer

positive. ⌋ ()

the following shall apply:

contents, e.g. RSID).

41 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

It is possible that the LIN Interface has more than one channel (connected to more

**[SWS\_LinIf\_00314]** ⌈The LIN Interface shall support the transfer of a LIN TP message on each separate channel and they shall be independent of each other. ⌋

The designer of the schedule tables has to include master request and slave

The LIN TP is used to transport diagnostic service requests and responses. Functional diagnostic requests are possible in parallel to physical requests or

**[SWS\_LinIf\_00062]** ⌈LIN Interface shall support physical (only half-duplex) and functional TP connections on one channel at the same time, while only one physical

<span id="page-40-0"></span>**[SWS\_LinIf\_00646]** ⌈If the configuration parameter LinTpScheduleChangeDiag is TRUE, a schedule table change to the diagnostic or applicative schedule by calling

**[SWS\_LinIf\_00641]** ⌈When the transmission of a physical or functional request is requested by the function LinTp\_Transmit, the LIN Interface shall request a schedule table change to the diagnostic request schedule by calling the function

BswM\_LinTp\_RequestMode with the parameter LINTP\_DIAG\_REQUEST. ⌋ ()

Note that the P2 timer is not restarted for the transmission of a functional request.

**[SWS\_LinIf\_00642]** ⌈When the transmission of physical request is completed, the LIN Interface shall request a schedule table change to the diagnostic response schedule by calling the function BswM\_LinTp\_RequestMode with the parameter

**[SWS\_LinIf\_00643]** ⌈When the transmission of physical response is completed, the LIN Interface shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter

**[SWS\_LinIf\_00707]** ⌈When the transmission of functional request is completed, the LIN Interface shall request a schedule table change to the previous schedule (applicative, diagnostic request or diagnostic response schedule) by calling the

TP connection can be active at a time. ⌋ (SRS\_Lin\_01534, SRS\_Lin\_01592)

response frames. Otherwise, LIN TP transfer stalls.

the function BswM\_LinTp\_RequestMode is done. ⌋ ()

LINTP\_DIAG\_RESPONSE. ⌋ ()

LINTP\_APPLICATIVE\_SCHEDULE. ⌋ ()

function BswM\_LinTp\_RequestMode. ⌋ ()

than one LIN cluster).

(SRS\_Lin\_01574)

responses.

42 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

This ensures that the interrupted transmission or reception of a physical TP message

**[SWS\_LinIf\_00708]** ⌈If the transmission for a further physical request is triggered by the function LinTp\_Transmit while the LIN Interface waits for a physical response or receives a physical response, LIN Interface shall terminate the current TP handling (reception, N\_Cr timeout supervision or P2 timeout supervision) and accept the new

The following [Figure 6](#page-42-0) shows the state-machine of the LIN TP.

is continued afterwards.

physical request. ⌋ ()

**7.5.2.1 State-machine**

43 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

LINTP\_UNINIT

LINTP\_INIT

LinTp\_Init

LIN TP

message start

LINTP\_CHANNEL\_IDLE

LINTP\_CHANNEL\_BUSY

**Figure 6 – LIN Transport Protocol state-machine**

<span id="page-42-0"></span>**[SWS\_LinIf\_00315]** ⌈Each channel of the LIN Interface shall have one instance of

**[SWS\_LinIf\_00316]** ⌈The LIN TP state-machine shall have the state LINTP\_UNINIT.

**[SWS\_LinIf\_00483]** ⌈The LIN Interface shall set the LIN TP state to LINTP\_UNINIT

the LIN TP state-machine which is called LIN TP channel state-machine. ⌋ ()

LIN TP

LinTp\_Shutdown

message end

⌋ (SRS\_BSW\_00335)

for all corresponding channels after a reset. ⌋ ()

44 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00319]** ⌈The LIN TP state-machine shall have the state LINTP\_INIT. ⌋

**[SWS\_LinIf\_00412]** ⌈The LIN TP state-machine shall have the sub-state-machines of the state LINTP\_INIT for each channel, that track the state of channel separately.

**[SWS\_LinIf\_00450]** ⌈The sub-state-machine of the state LINTP\_INIT shall have the

**[SWS\_LinIf\_00710]** ⌈The LIN Interface shall set the sub-state of a channel to LINTP\_CHANNEL\_IDLE when the LIN TP state-machine is set to the state

**[SWS\_LinIf\_00321]** ⌈The LIN Interface shall start only a transmission of a TP

**[SWS\_LinIf\_00322]** ⌈The sub-state-machine of the state LINTP\_INIT shall have the

**[SWS\_LinIf\_00323]** ⌈The LIN Interface shall set the sub-state of a channel to LINTP\_CHANNEL\_BUSY when it has received a FF or a SF on the channel and it has detected it as a TP message (i.e. not conflicting with a configuration response

**[SWS\_LinIf\_00414]** ⌈The LIN Interface shall set the sub-state of a channel to LINTP\_CHANNEL\_IDLE when it has successfully terminated the transmission or

**[SWS\_LinIf\_00688]** ⌈The LIN Interface shall set the sub-state of a channel to LINTP\_CHANNEL\_IDLE when it has detected an unrecoverable error on this

Since all frames must follow the schedule table, also LIN TP message must do this.

**[SWS\_LinIf\_00671]** ⌈After a transmission request from the upper layer, the LIN Interface shall call the function PduR\_LinTpCopyTxData with the PduInfo pointer containing data buffer (SduDataPtr) and data length (SduLength) for each segment that is sent. The data length is 5 bytes (including SID) for FF, up to 6 bytes for SF

All LIN TP messages are using the MRF and SRF for transportation.

and 6 bytes for CF (or less in case of the last CF). ⌋ ()

message if the channel is in the sub-state LINTP\_CHANNEL\_IDLE. ⌋ ()

(SRS\_BSW\_00335)

LINTP\_INIT. ⌋ ()

state LINTP\_CHANNEL\_IDLE. ⌋ ()

state LINTP\_CHANNEL\_BUSY. ⌋ ()

reception of a LIN TP message. ⌋ ()

**7.5.2.2 LIN TP transmission**

from a LIN slave node). ⌋ ()

channel. ⌋ ()

⌋ ()

45 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00656]** ⌈The LIN Interface shall provide the N\_As timeout observation (configuration parameter LinTpNas) in order to switch a schedule table from

The upper layer copies the transmit data to the PduInfo.

PduR\_LinTpTxConfirmation with the result E\_OK. ⌋ ()

always set the parameter retry to NULL. ⌋ ()

**7.5.2.3 LIN TP transmission error**

E\_NOT\_OK. ⌋ ()

(see **[SWS\\_LinIf\\_00646](#page-40-0)**). ⌋ ()

The LIN Interface does not support retransmission of corrupted data.

function PduR\_LinTpTxConfirmation with the result E\_NOT\_OK. ⌋ ()

parameter LinTpMaxBufReq. ⌋ ()

**[SWS\_LinIf\_00329]** ⌈If the function PduR\_LinTpCopyTxData returns

**[SWS\_LinIf\_00330]** ⌈If the function PduR\_LinTpCopyTxData returns BUFREQ\_E\_BUSY, the LIN Interface shall retry to copy the data via the function PduR\_LinTpCopyTxData again during the next processing of the MainFunction until the transmit data is provided. For the number of retries, refer to the configuration

**[SWS\_LinIf\_00672]** ⌈When the function PduR\_LinTpCopyTxData returns

**[SWS\_LinIf\_00068]** ⌈When the LIN Interface has transmitted the last MRF (SF or CF) successfully, it shall notify the upper layer by calling the function

**[SWS\_LinIf\_00705]** ⌈When calling PduR\_LinTpCopyTxData, the LIN Interface shall

**[SWS\_LinIf\_00069]** ⌈If a LIN error on the MRF occurs (the return code of the function Lin\_GetStatus is LIN\_TX\_HEADER\_ERROR or LIN\_TX\_ERROR), the LIN Interface shall abort the transmission and notify the upper layer by calling the

**[SWS\_LinIf\_00073]** ⌈If the function PduR\_LinTpCopyTxData reports BUFREQ\_E\_NOT\_OK, the LIN Interface shall abort the transmission and notify the upper layer by calling the function PduR\_LinTpTxConfirmation with the result

**[SWS\_LinIf\_00673]** ⌈When the LIN Interface has aborted the transmission, it shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE

BUFREQ\_OK, the LIN Interface shall resume the transmission of the MRF. ⌋ ()

BUFREQ\_E\_BUSY, the LIN Interface shall not send the next MRF. ⌋ ()

46 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

diagnostic schedule to applicative schedule in case the transmission for MRF is not

**[SWS\_LinIf\_00657]** ⌈The LIN Interface shall start the N\_As timer after invocation of the function Lin\_SendFrame for MRF (FF or CF) and stop after receiving LIN driver

**[SWS\_LinIf\_00658]** ⌈In case of N\_As timeout occurrence the LIN Interface shall abort the transmission and notify the upper layer by calling the function PduR\_LinTpTxConfirmation with the result E\_NOT\_OK and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE

**[SWS\_LinIf\_00660]** ⌈The LIN Interface shall provide the N\_Cs timeout observation (configuration parameter LinTpNcs) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the transmission for MRF is not successful. (LIN 2.1 specification defines the following requirement: (N\_Cs+N\_As) <

**[SWS\_LinIf\_00661]** ⌈The LIN Interface shall start the N\_Cs timer after receiving LIN driver status as LIN\_TX\_OK for MRF (FF or CF except last CF) by calling the function Lin\_GetStatus and stop after invocation of the function Lin\_SendFrame for

**[SWS\_LinIf\_00662]** ⌈In case of N\_Cs timeout occurrence the LIN Interface shall abort the transmission and notify the upper layer by calling the function PduR\_LinTpTxConfirmation with the result E\_NOT\_OK and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE

The LIN Interface shall be prepared to receive a TP message anytime. The LIN slave will transport the TP message in a SRF to the LIN master (LIN Interface). The first

Since the LIN Interface does not know when a slave is starting the response to a TP

**[SWS\_LinIf\_00075]** ⌈The LIN Interface shall call the function PduR\_LinTpStartOfReception with a PduInfo pointer and TpSduLength when the start of a SRF is indicated by the reception of a FF or a SF. PduInfo is pointer to the buffer containing the received data (SduDataPtr) and data length (SduLength). The

message, it must have the possibility to store part of the TP message.

status as LIN\_TX\_OK for MRF by calling the function Lin\_GetStatus. ⌋ ()

successful. ⌋ ()

(see **[SWS\\_LinIf\\_00646](#page-40-0)**). ⌋ ()

0.9\*N\_Cr timeout) ⌋ ()

MRF (next CF). ⌋ ()

(see **[SWS\\_LinIf\\_00646](#page-40-0)**). ⌋ ()

SRF in the TP message will always be a FF or a SF.

**7.5.2.4 LIN TP reception**

47 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-40-0)**). ⌋ ()

data length (including SID) is 5 bytes for FF and up to 6 bytes for SF. TpSduLength is

The output pointer parameter provides the LIN Interface with currently available

**[SWS\_LinIf\_00076]** ⌈The LIN Interface shall convert the NAD from the transmitting

**[SWS\_LinIf\_00674]** ⌈ After reception of each SRF (SF, FF and CF), the LIN Interface shall call the function PduR\_LinTpCopyRxData with a PduInfo pointer containing received data (SduDataPtr) and data length (SduLength). The data length is 5 bytes (including SID) for FF, up to 6 bytes for SF and 6 bytes for CF (or less in

The output pointer parameter provides the LIN Interface with available receive buffer

**[SWS\_LinIf\_00078]** ⌈When the LIN Interface has received the last SRF (SF or CF) successfully, it shall notify the upper layer by calling the function

The function PduR\_LinTpStartOfReception and PduR\_LinTpCopyRxData may

**[SWS\_LinIf\_00676]** ⌈If the function PduR\_LinTpStartOfReception returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL, the LIN Interface shall abort the

**[SWS\_LinIf\_00701]** ⌈If the function PduR\_LinTpStartOfReception returns BUFREQ\_OK with a smaller available buffer size than needed for the data received in the first SRF (SF or FF), the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication with result E\_NOT\_OK. ⌋

**[SWS\_LinIf\_00677]** ⌈If the function PduR\_LinTpCopyRxData returns BUFREQ\_E\_NOT\_OK, the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication with the result E\_NOT\_OK and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter

LIN slave to an N-SDU Id that the upper layer understands. ⌋ ()

the total length of the Sdu. ⌋ ()

receive buffer size.

case of the last CF). ⌋ ()

()

size after data have been copied.

PduR\_LinTpRxIndication with the result E\_OK. ⌋ ()

indicate that the required buffer is not available.

The LIN Interface handles this case differently.

reception without any further calls to PduR. ⌋ ()

**7.5.2.5 Unavailability of receive buffer**

48 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-47-0"></span>**[SWS\_LinIf\_00679]** ⌈If the function PduR\_LinTpCopyRxData returns BUFREQ\_OK with a smaller available buffer size than needed for the next CF, the LIN Interface

<span id="page-47-1"></span>**[SWS\_LinIf\_00086]** ⌈In case of **[SWS\\_LinIf\\_00679](#page-47-0)**, the LIN Interface shall call the function PduR\_LinTpCopyRxData with a data length (SduLength) 0 (zero) again during the next processing of the MainFunction until the available buffer size is big

**[SWS\_LinIf\_00680]** ⌈In case of **[SWS\\_LinIf\\_00086](#page-47-1)**, when the buffer of sufficient size is available, the LIN Interface shall copy the received data via the function PduR\_LinTpCopyRxData and resume the transmission of LIN headers for SRF (CF).

If a LIN error occurs while receiving SRF, the LIN Interface checks the timeout of SRF and does not notify a LIN error. If the reception of SRF is successful, the LIN

<span id="page-47-2"></span>**[SWS\_LinIf\_00079]** ⌈In case an incorrect sequence number is received, the LIN

**[SWS\_LinIf\_00081]** ⌈In case an incorrect sequence number is received, the LIN Interface shall report this failure to PDU Router by calling the function

**[SWS\_LinIf\_00651]** ⌈In case a FF or a SF is received after a CF, the LIN Interface

**[SWS\_LinIf\_00653]** ⌈In case a FF or a SF is received after a CF, the LIN Interface shall report this failure to PDU Router by calling the function

**[SWS\_LinIf\_00696]** ⌈In case a CF is received instead of a FF or a SF, the LIN

**[SWS\_LinIf\_00697]** ⌈In case an unknown PCI type is received, the LIN Interface

Interface shall stop the current LIN TP message reception. ⌋ (SRS\_Lin\_01544)

shall suspend the transmission of LIN headers for next SRF (CF) ⌋ ()

enough. ⌋ ()

**7.5.2.6 LIN TP reception error**

Interface checks the contents of received SRF's.

PduR\_LinTpRxIndication with the result E\_NOT\_OK. ⌋ ()

PduR\_LinTpRxIndication with the result E\_NOT\_OK. ⌋ ()

Interface shall ignore this LIN frame. ⌋ ()

shall ignore this LIN frame. ⌋ ()

shall stop the current LIN TP message reception. ⌋ (SRS\_Lin\_01544)

⌋ ()

49 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00664]** ⌈The LIN Interface shall provide the N\_Cr timeout observation (configuration parameter LinTpNcr) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the reception for SRF is not

**[SWS\_LinIf\_00652]** ⌈In case an invalid data length is received (a SF with a length of 0 (zero) or greater than 6, a FF with a length of less than 7), the LIN Interface shall

**[SWS\_LinIf\_00612]** ⌈The LIN Interface shall detect if the NAD (node address of addressed LIN slave) of a diagnostic response differs from the NAD of the request. ⌋

<span id="page-48-0"></span>**[SWS\_LinIf\_00613]** ⌈In case an incorrect NAD is received and the configuration parameter LinTpDropNotRequestedNad is TRUE, the LIN Interface shall stop the

**[SWS\_LinIf\_00655]** ⌈In case an incorrect NAD is received and the configuration parameter LinTpDropNotRequestedNad is TRUE, the LIN Interface shall report this failure to PDU Router by calling the function PduR\_LinTpRxIndication with the result

**[SWS\_LinIf\_00648]** ⌈In case an incorrect NAD is received and the configuration parameter LinTpDropNotRequestedNad is FALSE, the LIN Interface shall continue

**[SWS\_LinIf\_00614]** ⌈The LIN Interface shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE when it detects one of the errors that are specified in **[SWS\\_LinIf\\_00079](#page-47-2)** and **[SWS\\_LinIf\\_00613](#page-48-0)** (see **[SWS\\_LinIf\\_00646](#page-40-0)**).

**[SWS\_LinIf\_00080]** ⌈The LIN Interface shall start a new LIN TP reception if it is receiving a FF or a SF when another LIN TP reception is ongoing. The old message

In the situation where the LIN Interface (master) has encountered a permanent error (either by upper layer signaling permanent error or the bus indicated an erroneous frame) the slave continues to transmit the rest of the frames when the master transmits a SRF header. The slave cannot know when the master has encountered a problem. The slave continues to transmit responses to the SRF headers. This means

ignore the LIN TP message. ⌋ ()

current LIN TP message reception. ⌋ ()

the current LIN TP message reception. ⌋ ()

shall be considered as lost. ⌋ ()

that no error-recovery is supported.

successful. ⌋ ()

()

⌋ ()

E\_NOT\_OK. ⌋ ()

50 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00665]** ⌈The LIN Interface shall start the N\_Cr timer after receiving LIN driver status as LIN\_RX\_OK for SRF (FF or CF except last CF) by calling the function Lin\_GetStatus and stop after receiving LIN driver status as LIN\_RX\_OK for SRF

**[SWS\_LinIf\_00666]** ⌈In case of N\_Cr timeout occurrence the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication with the result E\_NOT\_OK and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE

**[SWS\_LinIf\_00617]** ⌈The LIN Interface shall provide the P2 timeout observation (configuration parameter LinTpP2Timing) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the reception for SRF is not

**[SWS\_LinIf\_00618]** ⌈The LIN Interface shall start the P2 timer after invocation of the function Lin\_SendFrame for last MRF (SF or CF) and stop after receiving LIN driver status as LIN\_RX\_OK for SRF (SF or FF) by calling the function Lin\_GetStatus. Note

that the P2 timeout monitoring shall be started only in LIN TP diagnostic mode. ⌋ ()

**[SWS\_LinIf\_00619]** ⌈In case of P2 timeout occurrence the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication with the result E\_NOT\_OK and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE

**[SWS\_LinIf\_00621]** ⌈The LIN Interface shall provide UDS Response Pending

**[SWS\_LinIf\_00623]** ⌈If more UDS response pending frames have been received than allowed (configuration parameter LinTpMaxNumberOfRespPendingFrames), the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication with the result E\_NOT\_OK and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE

1. TP response PDUs containing an UDS response pending service are received and forwarded to the PDU Router as any other response PDUs. 2. After reception of a response pending frame the P2 timeout timer is reloaded with the timeout time P2\*max (configuration parameter

(next CF) by calling the function Lin\_GetStatus. ⌋ ()

(see **[SWS\\_LinIf\\_00646](#page-40-0)**). ⌋ ()

(see **[SWS\\_LinIf\\_00646](#page-40-0)**). ⌋ ()

(see **[SWS\\_LinIf\\_00646](#page-40-0)**). ⌋ ()

LinTpP2Max). ⌋ ()

handling. Therefore:

successful. ⌋ ()

51 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-50-0"></span>**7.6 Handling multiple channels and drivers**

<span id="page-50-1"></span>cases, multiple LIN drivers are used.

**7.6.1 Multiple channels**

**7.6.2 Multiple LIN drivers**

LinIfMultipleDriversSupported. ⌋ ()

**7.6.3 Multiple LIN transceiver drivers**

LinIfMultipleTrcvDriverSupported. ⌋ ()

parameters, variables, types and files.

<span id="page-50-3"></span>variables, types and files.

are extended with the Vendor\_Id and a Type\_Id.

Normally, only one LIN driver (supporting multiple channels) is needed for the LIN Interface. However, in rare cases the ECU contains different LIN hardware. In such

**[SWS\_LinIf\_00461]** ⌈Each channel of the LIN Interface shall have a unique internal channel index even when the LIN channels are located on different LIN Drivers. The

To be able to distinguish the LIN drivers, it is assumed that the LIN driver API names

**[SWS\_LinIf\_00462]** ⌈The allocation of each channel to a LIN Driver shall be precompile time configurable by the configuration parameter

The LIN driver shall also have name extensions for all published parameters,

To be able to distinguish the LIN transceiver drivers, it is assumed that the LIN

**[SWS\_LinIf\_00560]** ⌈The allocation of each channel to a LIN transceiver driver shall be pre-compile time configurable by the configuration parameter

The LIN transceiver driver shall also have name extensions for all published

transceiver driver API names are extended with the Vendor\_Id and a Type\_Id.

<span id="page-50-2"></span>channel index is derived from ComM channel (LinIfComMNetworkHandleRef). ⌋ ()

*[hex]*

52 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00376]** ⌈The following Table 1 shows the available error codes, which

LINIF\_E\_UNINIT 0x00

LINIF\_E\_NONEXISTENT\_CHANNEL 0x20

LINIF\_E\_PARAMETER 0x30

LINIF\_E\_PARAM\_POINTER 0x40

LINIF\_E\_SCHEDULE\_REQUEST\_ERROR 0x51

LINIF\_E\_TRCV\_INV\_MODE 0x53

LINIF\_E\_TRCV\_NOT\_NORMAL 0x54

LINIF\_E\_PARAM\_WAKEUPSOURCE 0x55

**Table 1 – Development Error codes for DET**

⌋ (SRS\_BSW\_00406, SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327)

<span id="page-51-0"></span>**7.7 Error classification**

<span id="page-51-1"></span>**7.7.1 Development Errors**

API called without initialization of LIN Interface

Referenced channel does not exist (identification is out of range)

API service called with wrong parameter

API service called with invalid pointer

Schedule request made in channel sleep

API service called with invalid parameter for LIN transceiver operation mode

Referenced transceiver state is not normal

API service called with invalid parameter for WakeupSource

shall be detected by the LIN Interface and the LIN TP:

*Type or error Related error code Value* 

*[hex]*

53 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00729]** ⌈ The following Table 2 shows the available error codes, which

LINIF\_E\_RESPONSE 0x60

LINIF\_E\_NC\_NO\_RESPONSE 0x61

**Table 2 – Runtime Error codes for DET**

shall be detected by the LIN Interface and the LIN TP:

*Type or error Related error code Value* 

<span id="page-52-1"></span>⌋ (SRS\_BSW\_00452, SRS\_BSW\_00385, SRS\_BSW\_00327)

<span id="page-52-0"></span>**7.7.2 Runtime Errors**

**7.7.3 Transient Faults**

**7.7.4 Production Errors**

<span id="page-52-2"></span>There are no Transient Faults.

<span id="page-52-3"></span>There are no Production Errors.

**7.7.5 Extended Production Errors**

There are no Extended Production Errors.

LIN frame error detected

Slave did not answer on a node

configuration request

54 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-53-1"></span>**[SWS\_LinIf\_00535]** ⌈All LIN Interface API services other than LinIf\_Init and

Unless the LIN Interface has been initialized with a preceding call of LinIf\_Init. ⌋

<span id="page-53-2"></span>**[SWS\_LinIf\_00687]** ⌈All LIN TP API services other than LinTp\_Init and

Unless the LIN Interface has been initialized with a preceding call of LinTp\_Init. ⌋

- report to the default error tracer (using LINIF\_E\_UNINIT), if the

- report to the default error tracer (using LINIF\_E\_UNINIT), if the

<span id="page-53-0"></span>**7.8 Error detection**

LinIf\_GetVersionInfo shall:

(SRS\_BSW\_00406)

(SRS\_BSW\_00406)

LinTp\_GetVersionInfo shall:

- not execute their normal operation,

- not execute their normal operation,

LinIfDevErrorDetect switch is enabled,

LinIfDevErrorDetect switch is enabled,

- and return E\_NOT\_OK, if the API has a return value.

- and return E\_NOT\_OK, if the API has a return value.

55 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description:* Index of the schedule table that is selectable and followed by LIN Interface. Value

is unique per LIN channel/controller, but not per ECU.

The number of schedule tables is limited to 255

range 1..255 Index of the schedule table that is selectable and

followed by LIN Interface. Value is unique per LIN

channel/controller, but not per ECU.

<span id="page-54-0"></span>**8 API specification**

<span id="page-54-1"></span>**8.1 Imported types**

<span id="page-54-2"></span>**8.1.1 Standard types**

**[SWS\_LinIf\_00469]** ⌈

*Module Imported Type* ComStack\_Types BufReq\_ReturnType

Std\_Types Std\_ReturnType

**8.1.2.1 LinIf\_SchHandleType**

*Name:* LinIf\_SchHandleType

<span id="page-54-3"></span>⌋ (SRS\_BSW\_00413)

**8.1.2 Type definitions**

**[SWS\_LinIf\_00197]** ⌈

⌋ (SRS\_BSW\_00413)

*Type:* uint8

In this chapter, all types included from the following files are listed:

LinTrcv\_TrcvWakeupReasonType

This chapter shows the definitions of the types used in the LIN Interface.

*Range:* NULL\_SCHEDULE 0x00 The NULL\_SCHEDULE.

NetworkHandleType

PduIdType PduInfoType PduLengthType RetryInfoType TPParameterType

EcuM EcuM\_WakeupSourceType LinTrcv LinTrcv\_TrcvModeType

Lin\_GeneralTypes LinTrcv\_TrcvWakeupModeType

Lin\_PduType Lin\_StatusType

Std\_VersionInfoType

56 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

const LinIf\_ConfigType\* ConfigPtr

**8.1.2.2 LinIf\_ConfigType**

*Type:* Structure

**8.1.2.3 LinTp\_ConfigType**

*Type:* Structure

*Name:* LinTp\_ConfigType

*Range:* implementation

specific

Transport Protocol.

diagnostic session

<span id="page-55-1"></span>This is a list of API calls provided for upper layer modules.

**[SWS\_LinIf\_00426]** ⌈

**8.1.2.4 LinTp\_Mode**

**[SWS\_LinIf\_00629]** ⌈

*Name:* LinTp\_Mode *Type:* Enumeration

**8.2 LIN Interface API**

**8.2.1 LinIf\_Init**

**[SWS\_LinIf\_00198]** ⌈ *Service name:* LinIf\_Init

*Syntax:* void LinIf\_Init(

*Name:* LinIf\_ConfigType

*Range:* implementation

specific

Interface.

--

--

*Description:* This is the base type for the configuration of the LIN Transport Protocol

*Range:* LINTP\_APPLICATIVE\_SCHEDULE --Applicative schedule is selected

*Description:* This type denotes which Schedule table can be requested by LIN TP during

*Description:* A pointer to an instance of this structure will be used in the initialization of the LIN

The outline of the structure is defined in chapter 10 Configuration Specification.

A pointer to an instance of this structure will be used in the initialization of the LIN

The outline of the structure is defined in chapter 10 Configuration Specification

LINTP\_DIAG\_REQUEST -- Master request schedule table is selected LINTP\_DIAG\_RESPONSE --Slave response schedule table is selected

**[SWS\_LinIf\_00668]** ⌈

⌋ ()

⌋ ()

<span id="page-55-0"></span>⌋ ()

57 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

const PduInfoType\* PduInfoPtr

)

None

*Description:* Initializes the LIN Interface.

SRS\_BSW\_00405, SRS\_BSW\_00170)

**8.2.2 LinIf\_GetVersionInfo**

*Service name:* LinIf\_GetVersionInfo

)

None

**[SWS\_LinIf\_00340]** ⌈

*Service ID[hex]:* 0x03

*Return value:* None

⌋ (SRS\_BSW\_00407)

**8.2.3 LinIf\_Transmit**

**[SWS\_LinIf\_00201]** ⌈

*Service name:* LinIf\_Transmit

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

<span id="page-56-0"></span>NULL\_SCHEDULE for each configured channel. ⌋ ()

*Syntax:* void LinIf\_GetVersionInfo(

*Description:* Returns the version information of this module.

<span id="page-56-1"></span>development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

*Syntax:* Std\_ReturnType LinIf\_Transmit(

PduIdType TxPduId,

*Parameters (in):* ConfigPtr Pointer to the LIN Interface configuration

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00358, SRS\_Lin\_01569,

**[SWS\_LinIf\_00373]** ⌈The function LinIf\_Init shall accept a parameter that references to a LIN Interface configuration descriptor. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404,

**[SWS\_LinIf\_00233]** ⌈The function LinIf\_Init shall set the schedule type

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

**[SWS\_LinIf\_00640]** ⌈If development error detection is enabled and the parameter versioninfo has an invalid value, the function LinIf\_GetVersionInfo shall raise the

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

SRS\_BSW\_00414)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

58 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

)

None

*Description:* Requests transmission of a PDU.

while the sporadic frame is still pending. ⌋ ()

error code LINIF\_E\_PARAMETER. ⌋ ()

current schedule is NULL\_SCHEDULE. ⌋ ()

service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)**.

development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

upper layer to transmit a frame specified by the parameter TxPduId. ⌋ ()

as pending for transmission and shall ignore non-sporadic frames. ⌋ ()

Pdu belongs to a non-sporadic frame and LIN Interface is initialized. ⌋ ()

Note: TxPduId is the identifier of LIN frame for upper layer (not the LIN protected ID). This parameter is used to determine the corresponding LIN protected ID (PID) and implicitly the LIN Driver instance as well as the corresponding LIN Controller device.

**[SWS\_LinIf\_00105]** ⌈The function LinIf\_Transmit shall indicate a request from an

**[SWS\_LinIf\_00341]** ⌈The function LinIf\_Transmit shall only mark a sporadic frame

**[SWS\_LinIf\_00700]** ⌈The function LinIf\_Transmit shall also return E\_OK in case the

**[SWS\_LinIf\_00106]** ⌈The function LinIf\_Transmit shall tolerate repeated invocations

**[SWS\_LinIf\_00570]** ⌈If development error detection is enabled and the parameter PduInfoPtr has an invalid value, the function LinIf\_Transmit shall raise the

**[SWS\_LinIf\_00575]** ⌈If development error detection is enabled and the parameter TxPduId has an invalid value, the function LinIf\_Transmit shall raise the development

**[SWS\_LinIf\_00719]** ⌈LinIf\_Transmit() shall return E\_NOT\_OK in case the LinIf's

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

*Service ID[hex]:* 0x49

*Parameters (out):* None

⌋ (SRS\_Lin\_01571)

*Parameters (inout):*

*Sync/Async:* Synchronous

59 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-58-0"></span>**8.2.4 LinIf\_ScheduleRequest**

*Service name:* LinIf\_ScheduleRequest

)

*Parameters (in):* Channel Channel index.

None

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Syntax:* Std\_ReturnType LinIf\_ScheduleRequest(

NetworkHandleType Channel, LinIf\_SchHandleType Schedule

range)

*Description:* Requests a schedule table to be executed.

of schedule tables that are selectable at run-time.

error code LINIF\_E\_NONEXISTENT\_CHANNEL. ⌋ ()

service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)**.

- State is sleep

The schedule tables are configured by the LinIfScheduleTable container in the LIN

**[SWS\_LinIf\_00389]** ⌈The function LinIf\_ScheduleRequest shall request the schedule

It is possible that each channel has multiple schedule tables. Each channel has a set

**[SWS\_LinIf\_00563]** ⌈If development error detection is enabled and an invalid channel is given, the function LinIf\_ScheduleRequest shall raise the development

**[SWS\_LinIf\_00567]** ⌈If development error detection is enabled and an invalid schedule table is given or the corresponding channel is in the state LINIF\_CHANNEL\_SLEEP, the function LinIf\_ScheduleRequest shall raise the

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

development error code LINIF\_E\_SCHEDULE\_REQUEST\_ERROR. ⌋ ()

Schedule Identification of the new schedule to be set.

Std\_ReturnType E\_OK: Schedule table request has been accepted.

- LIN Interface has not been initialized

E\_NOT\_OK: Schedule table switch request has not been

- referenced channel does not exist (identification is out of range) - referenced schedule table does not exist (identification is out of

accepted due to one of the following reasons:

**[SWS\_LinIf\_00202]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Lin\_01564)

Interface configuration.

table manager to be executed. ⌋ ()

60 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

NetworkHandleType Channel

<span id="page-59-0"></span>**8.2.5 LinIf\_GotoSleep**

*Service name:* LinIf\_GotoSleep

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

)

None

LINIF\_E\_NONEXISTENT\_CHANNEL. ⌋ ()

<span id="page-59-1"></span>service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)**.

*Syntax:* Std\_ReturnType LinIf\_Wakeup(

*Syntax:* Std\_ReturnType LinIf\_GotoSleep(

*Parameters (in):* Channel Identification of the LIN channel.

state

*Description:* Initiates a transition into the Sleep Mode on the selected channel.

**[SWS\_LinIf\_00488]** ⌈The function LinIf\_GotoSleep shall initiate a transition into sleep mode on the selected channel. (see **[SWS\\_LinIf\\_00453](#page-33-2)** and

**[SWS\_LinIf\_00564]** ⌈If development error detection is enabled and an invalid channel is given, the function LinIf\_GotoSleep shall raise the development error code

**[SWS\_LinIf\_00113]** ⌈The function LinIf\_GotoSleep shall have no effect on the channel referenced by the parameter Channel if the channel is already in the sleep

The function LinIf\_GotoSleep will start the process of putting the cluster into sleep

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

NetworkHandleType Channel

Std\_ReturnType E\_OK: Request to go to sleep has been accepted or sleep

to one or more of the following reasons: - LIN Interface has not been initialized

transition is already in progress or controller is already in sleep

E\_NOT\_OK: Request to go to sleep has not been accepted due

- referenced channel does not exist (identification is out of range)

**[SWS\_LinIf\_00204]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

⌋ (SRS\_Lin\_01523)

**[SWS\\_LinIf\\_00597](#page-33-3)**) ⌋ ()

and not do it immediately.

**8.2.6 LinIf\_Wakeup**

**[SWS\_LinIf\_00205]** ⌈

*Service ID[hex]:* 0x07

*Service name:* LinIf\_Wakeup

)

*Parameters (inout):*

*Return value:*

state. ⌋ ()

Std\_ReturnType E\_OK: Request to wake up has been accepted or the controller is

one or more of the following reasons: - LIN Interface has not been initialized

- Lin\_Wakeup has returned E\_NOT\_OK

**[SWS\_LinIf\_00432]** ⌈When the referenced channel is not in the sleep state, the function LinIf\_Wakeup will not forward the call to the LIN driver. In this case, it will

**[SWS\_LinIf\_00296]** ⌈ The function LinIf\_Wakeup shall call the function Lin\_Wakeup of the LIN Driver module to transmit a wake-up request on the selected channel, if the channel is in the channel state LINIF\_CHANNEL\_SLEEP and the wakeup flag of

**[SWS\_LinIf\_00713]** ⌈The function LinIf\_Wakeup shall call the function Lin\_WakeupInternal of the LIN Driver module to set selected channel to the wakeup state, if the channel is in the channel state LINIF\_CHANNEL\_SLEEP and the

**[SWS\_LinIf\_00714]** ⌈The function LinIf\_Wakeup shall clear the wakeup flag of the

**[SWS\_LinIf\_00720]** ⌈If the function Lin\_Wakeup returns E\_NOT\_OK, the function LinIf\_Wakeup shall return E\_NOT\_OK and not change the status of the wakeup flag.

**[SWS\_LinIf\_00721]** ⌈If the function Lin\_WakeupInternal returns E\_NOT\_OK, the function LinIf\_Wakeup shall return E\_NOT\_OK and not change the status of the

**[SWS\_LinIf\_00565]** ⌈If development error detection is enabled and an invalid channel is given, the function LinIf\_Wakeup shall raise the development error code

wakeup flag of the selected channel is set. (see **[SWS\\_LinIf\\_00716](#page-73-2)**) ⌋ ()

- Lin\_WakeupInternal has returned E\_NOT\_OK

E\_NOT\_OK: Request to wake up has not been accepted due to

- referenced channel does not exist (identification is out of range)

61 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Parameters (out):* None

None

*Description:* Initiates the wake up process.

simulate a successful wakeup by returning E\_OK. ⌋ ()

the selected channel is not set. (see **[SWS\\_LinIf\\_00716](#page-73-2)**)⌋ ()

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Lin\_01515)

selected channel. ⌋ ()

wakeup flag. ⌋ ()

LINIF\_E\_NONEXISTENT\_CHANNEL. ⌋ ()

⌋ ()

*Parameters (in):* Channel Identification of the LIN channel.

not in sleep state.

62 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

LinTrcv\_TrcvModeType TransceiverMode

Std\_ReturnType E\_OK: Will be returned, if the transceiver state has been changed to the requested mode.

state has not been changed.

**[SWS\_LinIf\_00536]** ⌈This service shall call the underlying function LinTrcv\_SetOpMode(LinNetwork, OpMode) for the corresponding requested LIN

**[SWS\_LinIf\_00537]** ⌈This API shall be applicable to all LIN transceivers with all

**[SWS\_LinIf\_00538]** ⌈The API LinIf\_SetTrcvMode returns the value that is returned

**[SWS\_LinIf\_00539]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_SetTrcvMode shall report

**[SWS\_LinIf\_00540]** ⌈If development error detection is enabled and an invalid mode is requested for TransceiverMode, the function LinIf\_SetTrcvMode shall report

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

LINIF\_E\_TRCV\_INV\_MODE to the default error tracer. ⌋ ()

values independent if the transceiver hardware supports these modes or not. ⌋ ()

E\_NOT\_OK: Will be returned, if the transceiver state change has failed or the parameter is out of the allowed range. The previous

<span id="page-61-0"></span>service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)**.

*Syntax:* Std\_ReturnType LinIf\_SetTrcvMode(

*Parameters (in):* Channel Identification of the LIN channel

*Description:* Set the given LIN transceiver to the given mode. ⌋ (SRS\_Lin\_01584, SRS\_Lin\_01585, SRS\_Lin\_01586)

NetworkHandleType Channel,

TransceiverMode Requested mode transition

**8.2.7 LinIf\_SetTrcvMode**

*Service name:* LinIf\_SetTrcvMode

)

None

**[SWS\_LinIf\_00544]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

transceiver. ⌋ ()

by LinTrcv\_SetOpMode. ⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

63 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00634]** ⌈The function LinIf\_SetTrcvMode is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be pre-compile time

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

LinTrcv\_TrcvModeType\* TransceiverModePtr

*Parameters (out):* TransceiverModePtr Pointer to a memory location where output value will be stored.

has returned E\_OK.

**[SWS\_LinIf\_00541]** ⌈This service shall invoke the underlying function LinTrcv\_GetOpMode(LinNetwork, OpMode) for the corresponding requested LIN

**[SWS\_LinIf\_00546]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_GetTrcvMode shall report

**[SWS\_LinIf\_00571]** ⌈If development error detection is enabled and the parameter TransceiverModePtr has an invalid value, the function LinIf\_GetTrcvMode shall raise

**[SWS\_LinIf\_00635]** ⌈The function LinIf\_GetTrcvMode is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be pre-compile time

configurable On/Off by the configuration parameter LinIfTrcvDriverSupported. ⌋ ()

invalid or pointer is NULL.

Std\_ReturnType E\_OK: The call of the LIN Transceiver Driver's API service

E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel parameter is

configurable On/Off by the configuration parameter LinIfTrcvDriverSupported. ⌋ ()

NetworkHandleType Channel,

<span id="page-62-0"></span>service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)**.

*Syntax:* Std\_ReturnType LinIf\_GetTrcvMode(

*Parameters (in):* Channel Identification of the LIN channel

*Description:* Returns the actual state of a LIN Transceiver Driver.

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

the development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

**8.2.8 LinIf\_GetTrcvMode**

*Service name:* LinIf\_GetTrcvMode

)

None

**[SWS\_LinIf\_00545]** ⌈

*Service ID[hex]:* 0x09

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Lin\_01587)

transceiver. ⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

64 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

LinTrcv\_TrcvWakeupReasonType\* TrcvWuReasonPtr

Std\_ReturnType E\_OK: The call of the LIN Transceiver Driver's API service has

E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel parameter is

*Parameters (out):* TrcvWuReasonPtrPointer to a memory location where output value will be stored.

invalid or pointer is NULL. *Description:* Returns the reason for the wake up that has been detected by the LIN Transceiver

**[SWS\_LinIf\_00548]** ⌈This API shall return the reason for the wake up that the LIN Transceiver Driver has detected by invoking the underlying function LinTrcv\_GetBusWuReason(LinNetwork, Reason) for the corresponding requested

**[SWS\_LinIf\_00549]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_GetTrcvWakeupReason shall report

**[SWS\_LinIf\_00573]** ⌈If development error detection is enabled and the parameter TrcvWuReasonPtr has an invalid value, the function LinIf\_GetTrcvWakeupReason

**[SWS\_LinIf\_00572]** ⌈If development error detection is enabled and the current mode is not LINTRCV\_TRCV\_MODE\_NORMAL, the function LinIf\_GetTrcvWakeupReason

**[SWS\_LinIf\_00636]** ⌈The function LinIf\_GetTrcvWakeupReason is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be precompile time configurable On/Off by the configuration parameter

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

shall raise the development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

shall report LINIF\_E\_TRCV\_NOT\_NORMAL to the default error tracer. ⌋ ()

returned E\_OK.

<span id="page-63-0"></span>service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)**.

**8.2.9 LinIf\_GetTrcvWakeupReason**

)

None

Driver.

*Service name:* LinIf\_GetTrcvWakeupReason

*Syntax:* Std\_ReturnType LinIf\_GetTrcvWakeupReason(

*Parameters (in):* Channel Identification of the LIN channel

NetworkHandleType Channel,

**[SWS\_LinIf\_00547]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Lin\_01588)

LIN transceiver. ⌋ ()

LinIfTrcvDriverSupported. ⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

65 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

- The LIN Interface has to be initialized with a call of LinIf\_Init before this API

- Please be aware, that if more than one network is available, each network may report a different wake up reason. This API has a "per network" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or un-powered. Then one may be able to return LINTRCV\_TRCV\_WU\_POWER\_ON, whereas the other may state e.g.

It is up to the EcuM to decide how to handle that wake up information.

LinTrcv\_TrcvWakeupModeType LinTrcvWakeupMode

Std\_ReturnType E\_OK: The call of the LIN Transceiver Driver's API service

E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel or mode

LinTrcvWakeupMode Requested transceiver wake up reason.

has returned E\_OK.

parameter is invalid. *Description:* This API enables, disables and clears the notification for wakeup events on the

**[SWS\_LinIf\_00551]** ⌈This API shall enable, disable or clear the notification for wake up events on the addressed network by calling the underlying function

**[SWS\_LinIf\_00595]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_SetTrcvWakeupMode shall report

**[SWS\_LinIf\_00596]** ⌈If development error detection is enabled and an invalid value for LinTrcvWakeupMode is given, the function LinIf\_SetTrcvWakeupMode shall

service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)**.

*Syntax:* Std\_ReturnType LinIf\_SetTrcvWakeupMode(

*Parameters (in):* Channel Identification of the LIN channel

LinTrcv\_SetWakeupMode(LinNetwork, TrcvWakeupMode). ⌋ ()

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

report LINIF\_E\_PARAMETER to the default error tracer. ⌋ ()

NetworkHandleType Channel,

LINTRCV\_TRCV\_WU\_RESET.

<span id="page-64-0"></span>**8.2.10 LinIf\_SetTrcvWakeupMode**

*Service name:* LinIf\_SetTrcvWakeupMode

)

None

addressed network

**[SWS\_LinIf\_00550]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

⌋ (SRS\_Lin\_01589)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Caveats:

66 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00594]** ⌈If development error detection is enabled and an invalid value for TxPduId is given, the function LinIf\_CancelTransmit shall report

**[SWS\_LinIf\_00637]** ⌈The function LinIf\_SetTrcvWakeupMode is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be precompile time configurable On/Off by the configuration parameter

- The LIN Interface has to be initialized with a call of LinIf\_Init before this API

- The implementation may be e.g. disabling the interrupt source for the wake up. If the interrupt is level triggered a pending interrupt is automatically stored and raised after enabling the notification again. It is very important not to lose

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower layer

Note: This function is an empty implementation to comply with upper layer

**[SWS\_LinIf\_00649]** ⌈The cancellation request shall always be rejected by returning

**[SWS\_LinIf\_00581]** ⌈The function LinIf\_CancelTransmit shall be pre-compile time configurable On/Off by the configuration parameter LinIfCancelTransmitSupported. ⌋

service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)**.

wake up events during the disabled period.

*Syntax:* Std\_ReturnType LinIf\_CancelTransmit( PduIdType TxPduId

communication module.

LINIF\_E\_PARAMETER to the default error tracer. ⌋ ()

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId Identification of the PDU to be cancelled.

module.

LinIfTrcvDriverSupported. ⌋ ()

<span id="page-65-0"></span>**8.2.11 LinIf\_CancelTransmit**

*Sync/Async:* Synchronous

*Service name:* LinIf\_CancelTransmit

)

None

**[SWS\_LinIf\_00580]** ⌈

*Service ID[hex]:* 0x4a

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

specification.

E\_NOT\_OK. ⌋ ()

⌋ ()

()

Caveats:

67 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-66-0"></span>**Note:** The TxConfirmation is not invoked in the call of the LinIf\_CancelTransmit.

const LinTp\_ConfigType\* ConfigPtr

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00414, SRS\_BSW\_00416, SRS\_BSW\_00358,

**[SWS\_LinIf\_00427]** ⌈The parameter ConfigPtr of the function LinTp\_Init is only relevant for the configuration variant VARIANT-POST-BUILD. The parameter ConfigPtr shall be ignored for the configuration variant VARIANT-PRE-COMPILE and

The LIN Interface's environment shall call the function LinTp\_Init before using any

**[SWS\_LinIf\_00320]** ⌈The function LinTp\_Init shall set the state LINTP\_INIT and substate LINTP\_CHANNEL\_IDLE for each configured channel of the LIN TP channel

**[SWS\_LinIf\_00681]** ⌈The function LinTp\_Init shall be pre-compile time configurable

*Parameters (in):* ConfigPtr Pointer to the LIN Transport Protocol configuration.

**8.2.12 LinTp\_Init**

**[SWS\_LinIf\_00350]** ⌈ *Service name:* LinTp\_Init

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

SRS\_Lin\_01540)

other LIN TP function.

state-machine. ⌋ ()

**8.2.13 LinTp\_Transmit**

*Service name:* LinTp\_Transmit

*Sync/Async:* Synchronous

)

**[SWS\_LinIf\_00351]** ⌈

*Service ID[hex]:* 0x49

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void LinTp\_Init(

)

None

*Description:* Initializes the LIN Transport Layer.

the configuration variant VARIANT-LINK-TIME. ⌋ ()

<span id="page-66-1"></span>On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

PduIdType TxPduId,

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Syntax:* Std\_ReturnType LinTp\_Transmit(

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Parameters (inout):*

⌋ ()

⌋ ()

channel. ⌋ ()

*Parameters (out):* None

for transmission. ⌋ ()

None

*Description:* Requests transmission of a PDU.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

referenced channel before using the function LinTp\_Transmit.

referenced channel to LINTP\_CHANNEL\_BUSY. ⌋ ()

used for a functional transmission request. ⌋ ()

PduR\_LinTpTxConfirmation shall not be called. ⌋ ()

development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

development error code LINIF\_E\_PARAMETER. ⌋ ()

**[SWS\_LinIf\_00326]** ⌈The function LinTp\_Transmit shall prepare a LIN TP message

The LIN Interface's environment shall call the function LinIf\_Init for initializing the

**[SWS\_LinIf\_00413]** ⌈The function LinTp\_Transmit shall set the sub-state of the

**[SWS\_LinIf\_00422]** ⌈The function LinTp\_Transmit shall convert the N-SDU Id (given by the parameter TxPduId) to a specific channel and a destination NAD for the slave.

**[SWS\_LinIf\_00584]** ⌈The function LinTp\_Transmit shall accept a functional transmission request also when a TP message is currently ongoing on the selected

**[SWS\_LinIf\_00616]** ⌈If the transmission for a further physical request is triggered while transmission of a previously triggered physical request is ongoing, the LIN Interface shall accept the new physical request and drop the old physical request. ⌋ ()

**[SWS\_LinIf\_00586]** ⌈According to the LIN 2.1 specification, the NAD 0x7E shall be

**[SWS\_LinIf\_00702]** ⌈When LinTp\_Transmit was successful (returned E\_OK), the LIN Interface shall ensure that PduR\_LinTpTxConfirmation is always called, with a negative or positive result. When LinTp\_Transmit was not successful,

**[SWS\_LinIf\_00574]** ⌈If development error detection is enabled and the parameter PduInfoPtr has an invalid value, the function LinTp\_Transmit shall raise the

68 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00576]** ⌈If development error detection is enabled and the parameter TxPduId has an invalid value, the function LinTp\_Transmit shall raise the

69 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00682]** ⌈The function LinTp\_Transmit shall be pre-compile time

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init and LinTp\_Init before this API service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)** and **[SWS\\_LinIf\\_00687](#page-53-2)**.

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

**[SWS\_LinIf\_00639]** ⌈If development error detection is enabled and the parameter versioninfo has an invalid value, the function LinTp\_GetVersionInfo shall raise the

configurable On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

<span id="page-68-0"></span>**8.2.14 LinTp\_GetVersionInfo**

*Service name:* LinTp\_GetVersionInfo

)

None

*Syntax:* void LinTp\_GetVersionInfo(

*Description:* Returns the version information of this module.

<span id="page-68-1"></span>development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

**[SWS\_LinIf\_00352]** ⌈

*Service ID[hex]:* 0x42

*Parameters (in):* None

*Return value:* None

⌋ (SRS\_BSW\_00407)

**8.2.15 LinTp\_Shutdown**

*Service name:* LinTp\_Shutdown

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void LinTp\_Shutdown(

None

*Description:* Shutdowns the LIN TP.

)

void

**[SWS\_LinIf\_00355]** ⌈

*Service ID[hex]:* 0x43

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_BSW\_00336)

*Parameters (inout):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

70 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00356]** ⌈The function LinTp\_Shutdown shall close all pending transport

**[SWS\_LinIf\_00433]** ⌈The function LinTp\_Shutdown shall affect all configured

**[SWS\_LinIf\_00484]** ⌈The function LinTp\_Shutdown shall set the LIN TP state of all

**[SWS\_LinIf\_00683]** ⌈The function LinTp\_Shutdown shall be pre-compile time

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init and LinTp\_Init before this API service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)** and

protocol connection of the LIN TP and free all resources of the LIN TP. ⌋ ()

configurable On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId Identification of the PDU to be cancelled.

module.

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower layer

Note: This function is an empty implementation to comply with upper layer

**[SWS\_LinIf\_00490]** ⌈The cancellation request shall always be rejected by returning

**[SWS\_LinIf\_00577]** ⌈If development error detection is enabled and the parameter TxPduId has an invalid value, the function LinTp\_CancelTransmit shall raise the

channels. ⌋ ()

<span id="page-69-0"></span>**[SWS\\_LinIf\\_00687](#page-53-2)**.

**[SWS\_LinIf\_00500]** ⌈

*Service ID[hex]:* 0x4a

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

specification.

E\_NOT\_OK. ⌋ ()

⌋ ()

*Sync/Async:* Synchronous

channels to LINTP\_UNINIT. ⌋ ()

**8.2.16 LinTp\_CancelTransmit**

*Service name:* LinTp\_CancelTransmit

)

None

*Syntax:* Std\_ReturnType LinTp\_CancelTransmit( PduIdType TxPduId

communication module.

development error code LINIF\_E\_PARAMETER. ⌋ ()

71 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**[SWS\_LinIf\_00684]** ⌈The function LinTp\_CancelTransmit shall be pre-compile time

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init and LinTp\_Init before this API service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)** and

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

**Note:** The TxConfirmation is not invoked in the call of the LinTp\_CancelTransmit.

configurable On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

<span id="page-70-0"></span>**[SWS\\_LinIf\\_00687](#page-53-2)**.

**[SWS\_LinIf\_00501]** ⌈

*Service ID[hex]:* 0x4b

*Parameters (out):* None

returning E\_NOT\_OK. ⌋ ()

*Parameters (in):*

*Parameters (inout):*

specification.

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.2.17 LinTp\_ChangeParameter**

*Service name:* LinTp\_ChangeParameter

)

None

development error code LINIF\_E\_PARAMETER. ⌋ ()

*Syntax:* Std\_ReturnType LinTp\_ChangeParameter( PduIdType id,

uint16 value

TPParameterType parameter,

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

*Return value:* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description:* Request to change a specific transport protocol parameter (e.g. block size).

Note: This function is an empty implementation to comply with upper layer

**[SWS\_LinIf\_00592]** ⌈The change parameter request shall always be rejected by

**[SWS\_LinIf\_00578]** ⌈If development error detection is enabled and the parameter id has an invalid value, the function LinTp\_ChangeParameter shall raise the

**[SWS\_LinIf\_00685]** ⌈The function LinTp\_ChangeParameter shall be pre-compile

time configurable On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

72 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-71-1"></span>The function LinIf\_CheckWakeup may be called in an interrupt or polling mode.

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init and LinTp\_Init before this API service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)** and

EcuM\_WakeupSourceType WakeupSource

*Parameters (in):* WakeupSource Source device, which initiated the wakeup event: LIN controller or

invalid WakeupSource *Description:* Will be called when the EcuM has been notified about a wakeup on a specific LIN

The LIN Interface will recognize the source of the wakeup and thus the destination of

**[SWS\_LinIf\_00503]** ⌈The function LinIf\_CheckWakeup shall issue the call of function Lin\_CheckWakeup or LinTrcv\_CheckWakeup depending on the given parameter

**[SWS\_LinIf\_00566]** ⌈If development error detection is enabled and the parameter WakeupSource has an invalid value, the function LinIf\_CheckWakeup shall raise the

**[SWS\_LinIf\_00689]** ⌈The function LinIf\_CheckWakeup is only available if wake-up is supported by the LIN transceiver driver or by at least one LIN driver channel. This depends on the configuration parameters LinChannelWakeupSupport and LinTrcvWakeUpSupport, which depends on the used LIN controller / transceiver type

Std\_ReturnType E\_OK: No error has occurred during execution of the API

E\_NOT\_OK: An error has occurred during execution of the API or

LIN transceiver

<span id="page-71-0"></span>**[SWS\\_LinIf\\_00687](#page-53-2)**.

**[SWS\_LinIf\_00378]** ⌈

*Service ID[hex]:* 0x60

*Parameters (out):* None

WakeupSource. ⌋ ()

and the used wake up strategy. ⌋ ()

**8.2.19 LinTp\_CancelReceive**

**[SWS\_LinIf\_00625]** ⌈

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.2.18 LinIf\_CheckWakeup**

*Service name:* LinIf\_CheckWakeup

)

None

channel. ⌋ (SRS\_Lin\_01514, SRS\_BSW\_00375)

this call by the parameter of the function LinIf\_CheckWakeup.

development error code LINIF\_E\_PARAM\_WAKEUPSOURCE. ⌋ ()

*Syntax:* Std\_ReturnType LinIf\_CheckWakeup(

73 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

EcuM\_WakeupSourceType WakeupSource

*Service name:* LinTp\_CancelReceive

)

None

protocol module.

development error code LINIF\_E\_PARAMETER. ⌋ ()

<span id="page-72-1"></span>This is a list of functions provided for other modules.

*Syntax:* void LinIf\_WakeupConfirmation(

*Service ID[hex]:* 0x4c

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

specification.

E\_NOT\_OK. ⌋ ()

<span id="page-72-0"></span>**[SWS\\_LinIf\\_00687](#page-53-2)**.

**[SWS\_LinIf\_00715]** ⌈

**8.3 Call-back notifications**

**8.3.1 LinIf\_WakeupConfirmation**

*Service name:* LinIf\_WakeupConfirmation

)

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType LinTp\_CancelReceive( PduIdType RxPduId

*Parameters (in):* RxPduId Identification of the PDU to be cancelled.

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description:* Requests cancellation of an ongoing reception of a PDU in a lower layer transport

Note: This function is an empty implementation to comply with upper layer

**[SWS\_LinIf\_00626]** ⌈The cancellation request shall always be rejected by returning

**[SWS\_LinIf\_00627]** ⌈If development error detection is enabled and the parameter RxPduId has an invalid value, the function LinTp\_CancelReceive shall raise the

**[SWS\_LinIf\_00686]** ⌈The function LinTp\_CancelReceive shall be pre-compile time

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init and LinTp\_Init before this API service may be called, see **[SWS\\_LinIf\\_00535](#page-53-1)** and

configurable On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

**Note:** The RxIndication is not invoked in the call of the LinTp\_CancelReceive.

module.

74 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

Design hint: The function LinIf\_MainFunction\_<ChannelId> may be interrupted by other LIN Interface functions. Critical areas that are also modified by other functions shall be protected. Other LIN Interface API calls that may touch the same resources

⌋ (SRS\_BSW\_00373, SRS\_Lin\_01546, SRS\_Lin\_01561, SRS\_Lin\_01555)

*Parameters (in):* WakeupSource Source device which initiated the wakeup event: LIN controller or LIN transceiver

*Description:* The LIN Driver or LIN Transceiver Driver will call this function to report the wake

<span id="page-73-2"></span>**[SWS\_LinIf\_00716]** ⌈The function LinIf\_WakeupConfirmation shall set the wakeup flag for the channel depending on the given parameter WakeupSource. The wakeup

**[SWS\_LinIf\_00717]** ⌈If development error detection is enabled and the parameter WakeupSource has an invalid value, the function LinIf\_WakeupConfirmation shall

**[SWS\_LinIf\_00718]** ⌈The function LinIf\_WakeupConfirmation is only available if wake-up is supported by the LIN transceiver driver or by at least one LIN driver channel. This depends on the configuration parameters LinChannelWakeupSupport and LinTrcvWakeUpSupport, which depends on the used LIN controller / transceiver

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

raise the development error code LINIF\_E\_PARAM\_WAKEUPSOURCE. ⌋ ()

up source after the successful wakeup detection during CheckWakeup or after

*Service ID[hex]:* 0x61

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

power on by bus.

flags shall be provided for each channel. ⌋ ()

<span id="page-73-0"></span>type and the used wake up strategy. ⌋ ()

**8.4.1 LinIf\_MainFunction\_<ChannelId>**

)

*Service name:* LinIf\_MainFunction\_<ChannelId>

void

*Syntax:* void LinIf\_MainFunction\_<ChannelId>(

*Description:* The main processing function of the LIN Interface.

**8.4 Scheduled functions**

<span id="page-73-1"></span>reentrant.

**[SWS\_LinIf\_00384]** ⌈

*Service ID[hex]:* 0x80

75 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

Lin\_WakeupInternal Sets the channel state to LIN\_CH\_OPERATIONAL without generating a

are the LinIf\_GotoSleep, LinIf\_Transmit, LinIf\_ScheduleRequest and LinIf\_Wakeup,

**[SWS\_LinIf\_00725]** ⌈The function LinIf\_MainFunction\_<ChannelId> shall exist once

**[SWS\_LinIf\_00726]** ⌈The function name of each instance of LinIf\_MainFunction\_<ChannelId> shall contain the index of the respective LIN

**[SWS\_LinIf\_00473]** ⌈The function LinIf\_MainFunction\_<ChannelId> shall operate

**[SWS\_LinIf\_00286]** ⌈The function LinIf\_MainFunction\_<ChannelId> shall poll the

**[SWS\_LinIf\_00287]** ⌈Only the function LinIf\_MainFunction\_<ChannelId> shall

This chapter defines all interfaces that are required to fulfill the core functionality.

BswM\_LinTp\_RequestMode Function called by LinTP to request a mode for the corresponding LIN

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

Lin\_GoToSleep The service instructs the driver to transmit a go-to-sleep-command on

operation mode (if supported by HW). Lin\_SendFrame Sends a LIN header and a LIN response, if necessary. The direction of

communication) is provided by the PduInfoPtr.

channel. The LinTp\_Mode correlates to the LIN schedule table that

detection and optionally sets the LIN hardware unit to reduced power

the frame response (master response, slave response, slave-to-slave

and potentially also LinIf\_Init, LinTp\_Init and LinTp\_Shutdown.

per LIN channel of the LIN Interface module. ⌋ ()

per LIN channel of the LIN Interface module. ⌋ ()

i.e.) LinIf\_MainFunction\_0, LinIf\_MainFunction\_1... ⌋ ()

Schedule Table Manager which frame shall be transported. ⌋ ()

<span id="page-74-0"></span>process the transportation (transmission and reception) of frames. ⌋ ()

<span id="page-74-1"></span>In this chapter, all interfaces required from other modules are listed.

should be used.

Lin\_GetStatus Gets the status of the LIN driver.

this callout shall be called.

the addressed LIN channel. Lin\_GoToSleepInternal Sets the channel state to LIN\_CH\_SLEEP, enables the wake-up

Lin\_Wakeup Generates a wake up pulse and sets the channel state to LIN\_CH\_OPERATIONAL.

channel (ChannelId).

**8.5 Expected Interfaces**

**8.5.1 Mandatory Interfaces**

*API function Description*

**[SWS\_LinIf\_00359]** ⌈

76 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

by availableDataPtr. PduR\_LinTpRxIndication Called after an I-PDU has been received via the TP API, the

wake up pulse.

Det\_ReportError Service to report development errors.

This chapter defines all interfaces, which are required to fulfill an optional

Lin\_CheckWakeup This function checks if a wakeup has occurred on the addressed

LinSM\_GotoSleepConfirmation The LinIf will call this callback when the go to sleep command is

LinSM\_ScheduleRequestConfirmation The LinIf module will call this callback when the new requested schedule table is active.

LinTrcv\_GetOpMode API detects the actual software state of LIN transceiver driver. LinTrcv\_SetOpMode The internal state of the LIN transceiver driver is switched to

LinTrcv\_SetWakeupMode This API enables, disables and clears the notification for wakeup

PduR\_LinIfRxIndication Indication of a received PDU from a lower layer communication

by PduInfoPtr->SduLength.

PduR\_LinIfTxConfirmation The lower layer communication interface module confirms the

PduR\_LinTpCopyRxData This function is called to provide the received data of an I-PDU

indicated by bufferSizePtr. PduR\_LinTpCopyTxData This function is called to acquire the transmit data of an I-PDU segment (N-PDU).

data.

interface module. PduR\_LinIfTriggerTransmit Within this API, the upper layer module (called module) shall

sent successfully or not sent successfully on the network.

command is sent not successfully/successfully on the network.

transceiver has detected in the parameter "Reason". The ability to detect and differentiate the possible wakeup reasons depends

check whether the available data fits into the buffer size reported

If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual

If not, it returns E\_NOT\_OK without changing PduInfoPtr.

transmission of a PDU, or the failure to transmit a PDU.

Each call to this function provides the next part of the I-PDU

Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated

The size of the remaining buffer is written to the position

strongly on the LIN transceiver hardware.

mode given in the parameter OpMode.

copied data in PduInfoPtr->SduLength.

segment (N-PDU) to the upper layer.

events on the addressed network.

LIN channel.

LinSM\_WakeupConfirmation The LinIf will call this callback when the wake up signal

LinTrcv\_CheckWakeup Notifies the calling function if a wakeup is detected. LinTrcv\_GetBusWuReason This API provides the reason for the wakeup that the LIN

<span id="page-75-0"></span>⌋ ()

**8.5.2 Optional interfaces**

functionality of the module.

*API function Description*

**[SWS\_LinIf\_00360]** ⌈

result indicates whether the transmission was successful or not.

SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer

its network, the result indicates whether the transmission was

size when invoked with TpSduLength equal to 0.

PduR\_LinTpStartOfReception This function is called at the start of receiving an N-SDU. The N-

PduR\_LinTpTxConfirmation This function is called after the I-PDU has been transmitted on

In this chapter, all interfaces are listed, where the target function of any upper layer to be called has to be set up by configuration. These call-out services are specified and implemented in the upper communication modules, which use the LIN Interface according to the AUTOSAR BSW architecture. The specific call-out notification is specified in the corresponding SWS document (see chapter [3 Related

As far the interface name is not specified to be mandatory, no call-out is performed, if no API name is configured. This chapter describes only the content of notification of the call-out, the call context inside the LIN Interface and exact time by the call event.

**<User>\_NotificationName** – This condition is applied for such interface services that will be implemented in the upper layer ('user') and called by the LIN Interface. This condition displays the symbolic name of the functional group in a call-out service in the corresponding upper layer. Each upper layer can define no, one or several call-

out services for the same functionality (i.e. transmit confirmation).

*Syntax:* void < User >\_ScheduleRequestConfirmation(

*Parameters (in):* channel Identification of the LIN channel

NetworkHandleType channel, LinIf\_SchHandleType schedule

**8.5.3.1 <User>\_ScheduleRequestConfirmation**

*Service name:* < User >\_ScheduleRequestConfirmation

)

None

performed.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (out):* None *Return value:* None successful or not.

<span id="page-76-0"></span>⌋ ()

**8.5.3 Configurable interfaces**

documentation]).

**[SWS\_LinIf\_00520]** ⌈

*Parameters (inout):*

⌋ ()

77 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description:* The LinIf will call this function when the schedule table change request has been

schedule Index to newly active Schedule table

78 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

Configuration of <User>\_WakeupConfirmation: The name of the API <User>\_WakeupConfirmation which will be called by the LIN Interface module shall

*Description:* The LinIf will call this function when the wake up signal command is sent not

success True if wakeup was successfully sent, false otherwise

Configuration of <User>\_ScheduleRequestConfirmation: The name of the API <User>\_ScheduleRequestConfirmation which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter

success True if goto sleep was successfully sent, false otherwise

LinIfScheduleRequestConfirmationUL.

)

None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

LinIfGotoSleepConfirmationUL.

**[SWS\_LinIf\_00522]** ⌈

*Parameters (inout):*

⌋ ()

**8.5.3.3 <User>\_WakeupConfirmation**

)

None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (out):* None *Return value:* None

*Service name:* < User >\_WakeupConfirmation

*Syntax:* void < User >\_WakeupConfirmation(

*Parameters (in):* channel Identification of the LIN channel

boolean success

successfully/successfully on the bus.

NetworkHandleType channel,

*Parameters (out):* None *Return value:* None

**[SWS\_LinIf\_00521]** ⌈

*Parameters (inout):*

⌋ ()

**8.5.3.2 <User>\_GotoSleepConfirmation**

*Service name:* < User >\_GotoSleepConfirmation

*Syntax:* void < User >\_GotoSleepConfirmation(

*Parameters (in):* channel Identification of the LIN channel

boolean success

NetworkHandleType channel,

*Description:* The LinIf will call this function when the go to sleep command is sent not

Configuration of <User>\_GotoSleepConfirmation: The name of the API <User>\_GotoSleepConfirmation which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter

successfully/successfully on the bus.

79 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

E\_NOT\_OK: Transmission of the PDU failed.

TxPduId ID of the PDU that has been transmitted.

be configured for the LIN Interface module by parameter

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

LinIfWakeupConfirmationUL.

**[SWS\_LinIf\_00528]** ⌈

*Parameters (inout):*

*Return value:*

⌋ ()

**8.5.3.4 <User\_TriggerTransmit>**

*Service name:* <User\_TriggerTransmit>

)

*Sync/Async:* Synchronous

*Parameters (out):* None

**8.5.3.5 <User\_TxConfirmation>**

*Service name:* <User\_TxConfirmation>

)

*Sync/Async:* Synchronous

*Syntax:* void <User\_TxConfirmation>(

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

result E\_OK: The PDU was transmitted.

**[SWS\_LinIf\_00529]** ⌈

*Parameters (in):*

*Parameters* None

*Syntax:* Std\_ReturnType <User\_TriggerTransmit>( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId ID of the SDU that is requested to be transmitted.

data.

data in SduLength.

number of copied bytes.

*Description:* Within this API, the upper layer module (called module) shall check whether the

If not, it returns E\_NOT\_OK without changing PduInfoPtr.

Configuration of <User\_TriggerTransmit>: The name of the API <User\_TriggerTransmit> which will be called by the LIN Interface module shall be

**[SWS\_LinIf\_00722]** ⌈Configuration of <User\_TriggerTransmit>: If LinIfUserTxUL is

configured for the LIN Interface module by parameter LinIfTxTriggerTransmitUL.

set to PDUR, LinIfTxTriggerTransmitUL must be PduR\_LinIfTriggerTransmit. ⌋ ()

80 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description:* The lower layer communication interface module confirms the transmission of a

Configuration of <User\_TxConfirmation>: The name of the API <User\_TxConfirmation> which will be called by the LIN Interface module shall be

**[SWS\_LinIf\_00723]** ⌈Configuration of <User\_TxConfirmation>: If LinIfUserTxUL is

configured for the LIN Interface module by parameter LinIfTxConfirmationUL.

set to PDUR, LinIfTxConfirmationUL must be PduR\_LinIfTxConfirmation. ⌋ ()

const PduInfoType\* PduInfoPtr

*Description:* Indication of a received PDU from a lower layer communication interface module.

Configuration of <User\_RxIndication>: The name of the API <User\_RxIndication> which will be called by the LIN Interface module shall be configured for the LIN

**[SWS\_LinIf\_00724]** ⌈Configuration of <User\_RxIndication>: If LinIfUserRxIndicationUL is set to PDUR, LinIfRxIndicationUL must be

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

*(inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

**8.5.3.6 <User\_RxIndication>**

*Service name:* <User\_RxIndication>

)

None

Interface module by parameter LinIfRxIndicationUL.

*Sync/Async:* Synchronous

*Syntax:* void <User\_RxIndication>(

**[SWS\_LinIf\_00530]** ⌈

*Parameters (in):*

*Parameters (out):* None *Return value:* None

PduR\_LinIfRxIndication. ⌋ ()

*Parameters (inout):*

⌋ ()

81 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

This chapter shows use cases for LIN communication and API usage. As the communication is in real-time, it is not easy to show the real-time behavior in the UML dynamic diagrams. It is advisable to read the corresponding descriptive text to

To show the behavior of the modules in the different use cases, there are local function calls made to show what is done and when to get information. It is not mandatory to use these local functions. They are here just to make the use cases

Note that all parameters and return types are omitted to make the diagrams easier to read and understand. If needed for clarification the parameter value or return value

The following use case shows the transmission of a LIN frame. The first call of the LinIf\_MainFunction\_<ChannelId> requests transmission of the header and the response. During the second call, the frame is under transmission. In the third call of

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<ChannelId> gets the frame to send and the delay

The CopyBuffer call is to show that the copying of the SDU is made in the LIN Driver

The dynamic diagram in [Figure 7](#page-81-0) does not show any timing information. The timing

the LinIf\_MainFunction\_<ChannelId>, the frame is finished.

information is depicted in **[Figure 8](#page-82-1)** following the diagram.

<span id="page-80-0"></span>**9 Sequence diagrams**

each UML diagram.

more understandable.

**9.1 Frame Transmission**

<span id="page-80-1"></span>are shown.

to the next frame.

and not in the LIN Interface.

> «module» Lin

> > CopyBuffer()

«module» LinIf

RequestFrame()

Lin\_SendFrame(Channel, PduInfoPtr)

Lin\_GetStatus(Channel, Lin\_SduPtr) :

Lin\_GetStatus() :LIN\_TX\_OK

Lin\_StatusType

82 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-81-0"></span>**Figure 7 – Frame transmission**

BSW Task (OS task or cyclic call)

«module» LinIf User

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<User\_TriggerTransmit>(TxPduId, PduInfoPtr) :Std\_ReturnType

SetupBuffer()

<User\_TxConfirmation>(TxPduId, Result)

> Third call of LinIf\_MainFunction \_<ChannelId> – Lin\_GetStatus is called to check the status of the

ticks

response.

83 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Figure 8 – Timing information for transmitted frame**

Header Response

Second call of LinIf\_MainFunction \_<ChannelId> – no

action.

The following use case shows the reception of a LIN frame. The first call of the LinIf\_MainFunction\_<ChannelId> requests transmission of the header. During the second call, the frame is under transmission. In the third call, the frame is finished

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<ChannelId> gets the frame to send and the delay

The AllocateRxBuffer call is to show that the storage of the received frame is made in

<span id="page-82-1"></span><span id="page-82-0"></span>**9.2 Frame Reception**

First call of LinIf\_MainFunction \_<ChannelId> – Lin\_SendFrame is

Bus activity

called.

to the next frame.

(this call is called after the maximum frame length).

the LIN Driver and not in the LIN Interface.

> «module» Lin

> > AllocateRxBuffer()

Lin\_SendFrame(Channel, PduInfoPtr)

Lin\_GetStatus(Channel, Lin\_SduPtr) :

Lin\_GetStatus() :LIN\_RX\_OK

Lin\_StatusType

«module» LinIf

RequestFrame()

84 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

BSW Task (OS task or cyclic call)

«module» LinIf User

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<span id="page-83-0"></span>**9.3 Slave to slave communication**

and no further action is made.

<User\_RxIndication>(RxPduId,

CopyBuffer()

**Figure 9 – Frame reception**

The third direction for a LIN frame is that two slaves communicate with each other. In this case, the master (LIN Interface) transmits the header and one slave transmits the response. The difference between the transmit direction is that the master does not monitor the response of the frame. Therefore, the frame header is transmitted

PduInfoPtr)

> «module» Lin

85 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

«module» LinIf

**Figure 10 – Slave to slave communication**

The following use case shows an upper layer requesting transmission of a sporadic frame. Actually, this call does not initiate the transmission of the frame since the schedule table must be followed. It just marks the frame for transmission. When the sporadic slot (note that the schedule entry for a sporadic frame is a slot and not a frame) is due in the schedule table, the LinIf\_MainFunction\_<ChannelId> transmits the sporadic frame as a normal transmitted frame and according to the priority rules

The CheckId function is to show that the LIN Interface must check what frame is passed (convert the ID from the upper layer to the correct PID) from the upper layer.

The SetFlag function is a local function to flag the sporadic frame for transmission in

the LIN Interface. There is one flag for each sporadic frame.

RequestFrame()

Lin\_SendFrame(Channel, PduInfoPtr)

BSW Task (OS task or cyclic call)

<span id="page-84-0"></span>**9.4 Sporadic frame**

for sporadic frames.

LinIf\_MainFunction\_<ChannelId>()

«module» LinIf

CheckId()

SetFlag()

LinIf\_Transmit(LinTxPduId, PduInfoPtr)

**Figure 11 – Sporadic frame**

The following use case shows the transmission of an event-triggered frame header

The first call of the LinIf\_MainFunction\_<ChannelId> requests transmission of the header. During the second call, the frame is under transmission. In the third call, the

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<ChannelId> gets the frame to send and the delay

The AllocateRxBuffer call is to show that the storage of the received SDU is made in

No slave responds to the event-triggered frame header. The LinIf\_MainFunction\_<ChannelId> recognizes this situation and takes no action since

frame is finished (this call is called after the maximum frame length).

3. Two or more slaves answers so that there is a collision on the bus

«module» LinIf User

<span id="page-85-0"></span>**9.5 Event-triggered frame**

2. One slave node answers

<span id="page-85-1"></span>All three use cases are shown below.

the LIN Driver and not in the LIN Interface.

this is not considered to be a communication error.

1. No answer

**9.5.1 With no answer**

and no response.

to the next frame.

There are three results for an event-triggered frame:

86 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

> «module» Lin

> > AllocateRxBuffer()

87 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

BSW Task (OS task or cyclic call)

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<span id="page-86-0"></span>**9.5.2 With answer (No collision)**

the LIN Driver and not in the LIN Interface.

converted to the PduId that upper layer understands.

with a response from one slave.

to the next frame.

«module» LinIf

RequestFrame()

Lin\_SendFrame(Channel, PduInfoPtr)

Lin\_GetStatus(Channel, Lin\_SduPtr) :

Lin\_GetStatus() :LIN\_RX\_NO\_RESPONSE

Lin\_StatusType

**Figure 12 – Event-triggered frame with no answer**

The following use case shows the transmission of an event-triggered frame header

The first call of the LinIf\_MainFunction\_<ChannelId> requests transmission of the header. During the second call, the frame is under transmission. In the third call, the

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<ChannelId> gets the frame to send and the delay

The AllocateRxBuffer call is to show that the storage of the received SDU is made in

The ResolvePid call is to show that the received PID in the first data field is

frame is finished (this call is called after the maximum frame length).

> «module» Lin

> > AllocateRxBuffer()

«module» LinIf

RequestFrame()

Lin\_SendFrame(Channel, PduInfoPtr)

Lin\_GetStatus(Channel, Lin\_SduPtr) :

Lin\_GetStatus() :LIN\_RX\_OK

Lin\_StatusType

ResolvePid()

88 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

BSW Task (OS task or cyclic call)

<span id="page-87-0"></span>**9.5.3 With collision**

response field.

to the next frame.

from slave.

the LIN Driver and not in the LIN Interface.

«module» LinIf User

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<User\_RxIndication>(RxPduId, PduInfoPtr)

**Figure 13 – Event-triggered frame with answer (no collision)**

The following use case shows the transmission of an event-triggered frame header with a response from more than one slave. This means that there is a collision in the

The first call of the LinIf\_MainFunction\_<ChannelId> requests transmission of the header. During the second call, the frame is under transmission. In the third call, the

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<ChannelId> gets the frame to send and the delay

The AllocateRxBuffer call is to show that the storage of the received SDU is made in

The local function ChangeToCollisionResolvingSchedule switches to the corresponding collision resolving schedule table to enable sporadic transmission

frame is finished (this call is called after the maximum frame length).

CopyBuffer()

> «module» Lin

> > AllocateRxBuffer()

89 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

«module» LinIf

RequestFrame()

Lin\_SendFrame(Channel, PduInfoPtr)

Lin\_GetStatus(Channel, Lin\_SduPtr) :

ChangeToCollisionResolvingSchedule()

Lin\_GetStatus() :LIN\_RX\_ERROR

Lin\_StatusType

**Figure 14 – Event-triggered frame with collision**

The following diagram [Figure 15](#page-89-0) shows the transmission of a TP message. The initiation of the message, the continuous copying of the data and the finish of the message are shown. The actual transmission of the MRF is not shown in the diagram

The TP message start is always initiated by requesting to send the TP message from the PDU Router. The schedule table change to the diagnostic request schedule is requested if a schedule table change is enabled by the configuration parameter. (see

The TP message is finished after the last N-PDU (SF or CF) is transmitted. The PDU Router is notified of the completion of the message transmission. The schedule table change to the diagnostic response schedule is requested if a schedule table change is enabled by the configuration parameter. (see the parameter

BSW Task (OS task or cyclic call)

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<span id="page-88-0"></span>**9.6 Transport Protocol message transmission**

and it has the same behavior as frame transmission.

the parameter LinTpScheduleChangeDiag)

LinTpScheduleChangeDiag)

> LinIf\_ScheduleRequest(Channel, Schedule) :Std\_ReturnType

«module» LinSM

LinTpTxInfoPtr)

PduR\_LinTpCopyTxData(id, info, retry, availableDataPtr) : BufReq\_ReturnType

PduR\_LinTpTxConfirmation(id, result)

Schedule) :Std\_ReturnType

BswM\_LinTp\_RequestMode(Network, LINTP\_DIAG\_RESPONSE)

LinSM\_ScheduleRequest(network, schedule) LinIf\_ScheduleRequest(Channel,

BswM\_LinTp\_RequestMode(Network, LINTP\_DIAG\_REQUEST)

LinTp\_Transmit(LinTpTxSduId,

«module» LinIf

<span id="page-89-0"></span>90 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Figure 15 –Transport Protocol message transmission**

«module» PduR

LinSM\_ScheduleRequest(network, schedule)

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

BSW Task (OS task or cyclic call)

[TP message transmission]

loop

[Ending TP message]

alt TP status [Starting TP message] «module» BswM

opt Schedule table change is enabled

opt Schedule table change is enabled

91 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-90-0"></span>**9.7 Transport Protocol message reception**

same behavior as frame reception.

API PduR\_LinTpCopyRxData.

LinTpScheduleChangeDiag)

SRF.

The following diagram [Figure 16](#page-91-1) shows the reception of a TP message. The initiation of the message, the continuous copying of the data and the finish of the message are shown. The actual reception of the SRF is not shown in the diagram and it has the

The TP message start is always initiated by receiving a SF or FF from the LIN Driver. In addition, if a SF or FF is received when there is an ongoing reception, a new TP message reception is initiated. Incoming data is provided to the PDU Router via the

The continuous reception of the message is made by copying the N-SDU from the

The TP message is finished after the last N-PDU (SF or CF) is received. The PDU Router is notified of the reception of the complete message. The schedule table change to the applicative schedule is requested if a schedule table change is enabled by the configuration parameter. (see the parameter

> «module» LinIf

> > Close Connection()

«module» LinSM

PduR\_LinTpStartOfReception(id, info, TpSduLength, bufferSizePtr) : BufReq\_ReturnType

PduR\_LinTpCopyRxData(id, info, bufferSizePtr) :

PduR\_LinTpCopyRxData(id, info, bufferSizePtr) :

PduR\_LinTpRxIndication(id,

Schedule) :Std\_ReturnType

result)

BswM\_LinTp\_RequestMode(Network, LINTP\_APPLICATIVE\_SCHEDULE)

Std\_ReturnType LinIf\_ScheduleRequest(Channel,

BufReq\_ReturnType

BufReq\_ReturnType

92 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

The LinIf\_MainFunction\_<ChannelId> that is executed subsequent to the LinIf\_GotoSleep call is to show that the go-to-sleep command is not executed

**Figure 16 – Transport Protocol message reception**

This use case in [Figure 17](#page-92-1) shows the execution of the LinIf\_GotoSleep command.

opt Schedule table change is enabled

LinSM\_ScheduleRequest(network, schedule) :

«module» PduR

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

BSW Task (OS task or cyclic call)

alt TP status

[TP message reception]

loop

[TP message finish]

<span id="page-91-1"></span><span id="page-91-0"></span>**9.8 Go to sleep process**

[TP reception message start / buffer request]

«module» BswM

> «module» LinTrcv

«module» Lin

Lin\_GoToSleep(Channel)

Lin\_GoToSleepInternal(Channel)

Lin\_GetStatus(Channel, Lin\_SduPtr) :Lin\_StatusType Lin\_GetStatus() :LIN\_CH\_SLEEP

SetMode()

LinTrcv\_SetOpMode(LinNetwork, LINTRCV\_TRCV\_MODE\_SLEEP)

93 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

The wake-up use cases are described in chapter 9 of the AUTOSAR Specification of

**Figure 17 – Go-to-sleep command process**

immediately. The go-to-sleep command is transmitted when the next schedule entry

«module» LinIf

Note that the LIN Interface sets the state to sleep even if the status is failure.

is due.

BSW Task (OS task or cyclic call)

> alt Channel state [channel is not in sleep mode]

[channel is in sleep mode]

«module» LinIf User

> LinIf\_GotoSleep(Channel) : Std\_ReturnType

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<User>\_GotoSleepConfirmation(channel, TRUE)

LinIf\_SetTrcvMode(Channel, LINTRCV\_TRCV\_MODE\_SLEEP)

opt Transceiver Driver is supported

<span id="page-92-1"></span><span id="page-92-0"></span>**9.9 Wake up request**

the ECU State Manager [\[9\].](#page-11-5)

> «module» LinTrcv

«module» Lin

Lin\_Wakeup(Channel)

LinTrcv\_SetOpMode(LinNetwork, LINTRCV\_TRCV\_MODE\_NORMAL)

94 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Figure 18 – Internal wake-up**

<span id="page-93-0"></span>**9.10Internal wake-up**

BSW Task (OS task or cyclic call)

the cluster is in sleep.

alt Bus Status [bus is asleep]

[bus is awake]

AND the cluster is awake.

There are two different use cases in [Figure 18:](#page-93-1)

«module» LinIf User

LinIf\_Wakeup(Channel)

LinIf\_Wakeup(Channel)

<User>\_WakeupConfirmation(channel,

LinIf\_SetTrcvMode(Channel, LINTRCV\_TRCV\_MODE\_NORMAL)

<span id="page-93-1"></span>opt Transceiver Driver is supported

TRUE)

LinIf\_MainFunction\_<ChannelId>()

1. The first shows when the upper layer request wake-up of the LIN cluster AND

2. The second shows when the upper layer request wake-up of the LIN cluster

«module» LinIf

95 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-94-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

**10.2Containers and configuration parameters**

meanings of the parameters describe chapter [7](#page-22-0) and chapter [8.](#page-54-0)

<span id="page-94-3"></span>sector may be reflashed after the ECU is placed in the vehicle.

containers.

<span id="page-94-1"></span>LIN TP.

<span id="page-94-2"></span>*SWS\_BSWGeneral.*

memory. ⌋ ()

Interface.

**10.2.1 Configuration Tool**

do lots of checking offline.

**10.3LinIf\_Configuration**

<span id="page-94-4"></span>error detection is enabled. ⌋ (SRS\_BSW\_00167)

The [Figure 19](#page-95-1) depicts the LIN Interface configuration.

In general, this chapter defines configuration parameters and their clustering into

The chapter [10.3](#page-94-4) specifies the structure (containers) and the parameters of the module LIN Interface. The chapter [10.4](#page-116-2) specifies published information of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_LinIf\_00374]** ⌈For post-build time support, the LIN Interface configuration structure LinIf\_Configuration shall be constructed so that it may be exchangeable in

Example: The LinIf\_Configuration is placed in a specific flash sector. This flash

A configuration tool will create a configuration structure that is understood by the LIN

The philosophy of the LIN 2.1 specification is that a LIN cluster is static. Therefore, many relations and behavior may be checked before the configuration is given to the LIN Interface. To avoid time consuming checking in the LIN Interface it is possible to

**[SWS\_LinIf\_00375]** ⌈The LIN Interface shall not make any consistency check of the configuration in run-time in production software. It may be done if the development

LinIfDevErrorDetect :EcucBooleanParamDef

LinIfVersionInfoApi :EcucBooleanParamDef

LinIfTpSupported :EcucBooleanParamDef

LinIfNcOptionalRequestSupported :EcucBooleanParamDef

LinIfMultipleDriversSupported :EcucBooleanParamDef

LinIfMultipleTrcvDriverSupported :EcucBooleanParamDef LinIfCancelTransmitSupported :EcucBooleanParamDef

LinIfTrcvDriverSupported :EcucBooleanParamDef

LinIfPublicCddHeaderFile : EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1 maxLength = 32

+literal

+literal

+literal

+literal

+literal

+literal

+subContainer

+parameter

EcucFloatParamDef min = 0.0 max = 0.255

LinIfFrame : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LIN\_SM :EcucEnumerationLiteralDef

CDD :EcucEnumerationLiteralDef

LIN\_SM :EcucEnumerationLiteralDef

CDD :EcucEnumerationLiteralDef

LIN\_SM :EcucEnumerationLiteralDef

CDD :EcucEnumerationLiteralDef

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

96 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

LinIfGeneral 1 This container contains the general parameters of LIN Interface module. LinIfGlobalConfig 1 This container contains the global configuration parameters of

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

LinIfScheduleTable :EcucParamConfContainerDef

**Figure 19 – LIN Interface configuration**

LinIfWakeupConfirmationUL : EcucEnumerationParamDef

LinIfScheduleRequestConfirmationUL : EcucEnumerationParamDef

LinIfMainFunctionPeriod : EcucFloatParamDef min = 0 max = INF

+parameter

+parameter

+subContainer

+subContainer

*SWS Item* **ECUC\_LinIf\_00370 :** 

*Module Name LinIf*

*Post-Build Variant Support* true

*Included Containers* 

+parameter

+parameter

+container

LinIfGotoSleepConfirmationUL : EcucEnumerationParamDef

EcucParamConfContainerDef LinIfJitter :

lowerMultiplicity = 1 upperMultiplicity = \*

LinIfMaster :

*Module Description* Configuration of the LinIf (LIN Interface) module.

*Container Name Multiplicity Scope / Dependency* 

LinIfGeneral : EcucParamConfContainerDef

LinIf :EcucModuleDef

LinIfChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

LinIfGlobalConfig :EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 0

+container

+subContainer

<span id="page-95-1"></span><span id="page-95-0"></span>**10.3.1 LinIf**

97 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Link time* -- *Post-build time* --

the LinIf.

*Description* This container contains the global configuration parameters of the LinIf.

LinIfChannel 1..\* Describes each LIN channel the LinIf is connected to.

*Description* This container contains the general parameters of LIN Interface module.

LinIf\_CancelTransmit/LinTp\_CancelReceive.

*Description* Global Pre-Compile Switch to enable/disable the APIs

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-96-0"></span>**10.3.2 LinIfGlobalConfig**

*Configuration Parameters* 

*Included Containers* 

<span id="page-96-1"></span>**10.3.3 LinIfGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_LinIf\_00020 :**  *Container Name* LinIfGlobalConfig

*SWS Item* **ECUC\_LinIf\_00019 :** 

*SWS Item* **ECUC\_LinIf\_00001 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinIf\_00010 :**  *Name* LinIfDevErrorDetect

*Type* EcucBooleanParamDef

*Name* LinIfCancelTransmitSupported

*Container Name* LinIfGeneral

*Parent Container* LinIfGeneral

*Scope / Dependency* scope: local

*Parent Container* LinIfGeneral

*Container Name Multiplicity Scope / Dependency* 

98 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* Defines header files for callback functions which shall be included in case of CDDs. Range of characters is 1.. 32.

*Scope / Dependency* scope: local

*Parent Container* LinIfGeneral

*Scope / Dependency* scope: local

*Parent Container* LinIfGeneral

*Scope / Dependency* scope: local

*Parent Container* LinIfGeneral

*Scope / Dependency* scope: local

*Parent Container* LinIfGeneral

*Multiplicity* 0..\*

*Default value* - *maxLength* 32 *minLength* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_LinIf\_00024 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinIf\_00025 :**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinIf\_00026 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinIf\_00631 :**  *Name* LinIfPublicCddHeaderFile

*Type* EcucStringParamDef

*Name* LinIfNcOptionalRequestSupported

*Name* LinIfMultipleTrcvDriverSupported

*Name* LinIfMultipleDriversSupported

*Description* States if multiple drivers are supported by the LIN Interface or not. The

*Description* States if multiple transceiver drivers are supported by the LIN Interface or

multiple transceiver drivers are not used.

*Description* States if the node configuration commands Assign NAD and Conditional

*Link time* -- *Post-build time* --

Change NAD are supported.

*Link time* -- *Post-build time* --

drivers are not used.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

reason for this parameter is to reduce the size of LIN Interface if multiple

not. The reason for this parameter is to reduce the size of LIN Interface if

99 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* States if the TP is included in the LIN Interface or not. The reason for this

*Description* States if transceiver driver support is included in the LIN Interface or not.

parameter is to reduce the size of LIN Interface if the TP is not used.

The reason for this parameter is to reduce the size of LIN Interface if

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

transceiver drivers are not used.

*Link time* -- *Post-build time* --

*Description* Switches the LinIf\_GetVersionInfo function ON or OFF.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Parent Container* LinIfGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinIf\_00045 :**  *Name* LinIfTpSupported *Parent Container* LinIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinIf\_00635 :**  *Name* LinIfTrcvDriverSupported

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinIf\_00053 :**  *Name* LinIfVersionInfoApi *Parent Container* LinIfGeneral

*Type* EcucBooleanParamDef

> LinChannelId : EcucIntegerParamDef symbolicNameValue = true

LinTrcvChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from LinTrcv)*

> LinTrcvChannelId : EcucIntegerParamDef symbolicNameValue = true

> > ComMChannelId : EcucIntegerParamDef symbolicNameValue = true max = 255 min = 0

> > > *(from ComM)*

*ARElement*

min = 0 max = 255 *(from LinTrcv)*

+parameter

Ecu Configuration Description Template

ECUCDescriptionTemplate:: EcucModuleConfigurationValues

LINK-TIME, VARIANT-POST-BUILD

min = 0 max = 65535 *(from Lin)*

+destination

100 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

LIN\_SM LIN State Manager

*Description* This parameter defines the upper layer (UL) module to which the confirmation of

LinIfChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> LinIfScheduleTable : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

LinIfTransceiverDrvConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> LinIfMaxFrameCnt : EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+reference

+parameter

*SWS Item* **ECUC\_LinIf\_00364 :** 

*Container Name* LinIfChannel

*SWS Item* **ECUC\_LinIf\_00601 :** 

*Name* LinIfGotoSleepConfirmationUL

*Type* EcucEnumerationParamDef

<span id="page-99-0"></span>**10.3.4 LinIfChannel**

*Class* 

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant* true

*Parent Container* LinIfChannel

+parameter

+subContainer

+reference

LinIfComMNetworkHandleRef : EcucSymbolicNameReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

LinIfCddRef :EcucForeignReferenceDef

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

*Description* Describes each LIN channel the LinIf is connected to.

the goto-sleep command shall be sent.

*Range* CDD Complex Driver

*Link time* -- *Post-build time* --

LinIfChannelRef : EcucSymbolicNameReferenceDef

LinChannel : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from Lin)*

+destination +parameter

LinIfTrcvIdRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

ComMChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 *(from ComM)*

+parameter

**Figure 20 – LIN Interface Channel configuration**

+reference

LinIfScheduleChangeNextTimeBase : EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter +destination

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

post-build loadable implementation using static memory allocation.

*Pre-compile time* X VARIANT-PRE-COMPILE

True: LinIf selects a new schedule table in next main function.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Post-build time* --

*Description* Defines the interval of calls to main functions per channel in seconds.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

time base after status check.

*Description* Maximum number of Frames. This parameter is needed only in case of

scope: ECU

*SWS Item* **ECUC\_LinIf\_00639 :**  *Name* LinIfMainFunctionPeriod

*Type* EcucFloatParamDef

*Parent Container* LinIfChannel

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* LinIfChannel

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false

*SWS Item* **ECUC\_LinIf\_00640 :** 

*Type* EcucBooleanParamDef

*Name* LinIfScheduleChangeNextTimeBase

*SWS Item* **ECUC\_LinIf\_00636 :**  *Name* LinIfMaxFrameCnt *Parent Container* LinIfChannel

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

101 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* Enables/disables the switch to a new schedule table at the start of the next

*Value Value* 

*Class* 

*Configuration* 

*Dependency* 

*Scope /* 

102 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* This parameter defines the upper layer (UL) module to which the confirmation of

*Post-Build Variant Value* true

*Parent Container* LinIfChannel

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* 

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Scope / Dependency* 

*Multiplicity* 1

*Configuration* 

*Value* 

*Class* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinIf\_00600 :** 

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_LinIf\_00069 : (Obsolete)** 

atp.Status=obsolete

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_LinIf\_00602 :**  *Name* LinIfWakeupConfirmationUL

*Type* EcucEnumerationParamDef

*Parent Container* LinIfChannel

*Description* Defines the state of each LIN channel after startup

*Name* LinIfStartupState *Parent Container* LinIfChannel

*Name* LinIfScheduleRequestConfirmationUL

*Range* CDD Complex Driver

*Post-build time* --

*Range* NORMAL The state of the channel shall be

*Post-build time* --

the wake-up shall be sent.

*Range* CDD Complex Driver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines the upper layer (UL) module to which the confirmation of the successfully performed schedule table change shall be sent.

LIN\_SM LIN State Manager

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

**Tags:**

**Tags:**

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

SLEEP The state of the channel shall be

*Pre-compile time* X VARIANT-PRE-COMPILE

atp.Status=obsolete

atp.Status=obsolete

POST-BUILD

LINIF\_CHANNEL\_OPERATIONAL after startup.

LINIF\_CHANNEL\_SLEEP after startup.

POST-BUILD

when LinIfWakeupConfirmationUL, LinIfScheduleRequestConfirmationUL,

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

103 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

LIN\_SM LIN State Manager

*Description* Reference to the CDD module description. This parameter is only required

*Pre-compile time* X All Variants

*Type* Foreign reference to [ ECUC-MODULE-CONFIGURATION-VALUES ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Unique handle to identify one LIN network. Reference to one of the network handles configured for the ComM.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the channel definition in the LIN driver.

*Type* Symbolic name reference to [ LinChannel ]

*Type* Symbolic name reference to [ ComMChannel ]

and/or LinIfGotoSleepConfirmationUL is set to CDD.

*Post-build time* --

scope: ECU

*SWS Item* **ECUC\_LinIf\_00637 :** 

*Name* LinIfCddRef *Parent Container* LinIfChannel

*Scope / Dependency* scope: local

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* LinIfChannel

*Scope / Dependency* scope: local

*Multiplicity* 1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_LinIf\_00626 :**

*Name* LinIfComMNetworkHandleRef

*SWS Item* **ECUC\_LinIf\_00003 :**  *Name* LinIfChannelRef *Parent Container* LinIfChannel

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Post-Build Variant Value* true

*Scope /* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

This could be compared to the Node parameter in a LDF file.

Describes a schedule table. Each LinIfChannel may have several schedule tables. Each schedule table can only be

The SHORT-NAME of the LinIfScheduleTable container represents the symbolic name of the schedule table.

104 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Included Containers* 

LinIfScheduleTable 1..\*

*Container Name Multiplicity Scope / Dependency* 

LinIfFrame 0..\* Generic container for all types of LIN frames.

LinIfMaster 1 Each Master can only be connected to one physical channel.

LinIfTransceiverDrvConfig 0..1 This container contains the configuration parameters of each

connected to one channel.

underlying LIN Transceiver Driver.

> Pdu :EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PDUR : EcucEnumerationLiteralDef CDD : EcucEnumerationLiteralDef

*A*

*(from EcucPdu)*

PDUR : EcucEnumerationLiteralDef

CDD : EcucEnumerationLiteralDef

*A*

105 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

min = 0 max = 255

+reference

+parameter

LinIfFixedFrameSduByte : EcucParamConfContainerDef lowerMultiplicity = 8 upperMultiplicity = 8

+choice

LinIfFramePriority :EcucIntegerParamDef

LinIfSubstitutionFrameRef : EcucReferenceDef

LinIfFrame : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

LinIfChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> LinIfChecksumType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+choice

LinIfPduDirection : EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+parameter

LinIfFixedFrameSdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> LinIfSubstitutionFrames : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+destination

+subContainer

LinIfFrameType : EcucEnumerationParamDef

LinIfFrameId : EcucIntegerParamDef min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

UNCONDITIONAL :EcucEnumerationLiteralDef

SRF :EcucEnumerationLiteralDef

SPORADIC :EcucEnumerationLiteralDef

UNASSIGN :EcucEnumerationLiteralDef

FREE :EcucEnumerationLiteralDef

SAVE\_CONFIGURATION : EcucEnumerationLiteralDef

*A*

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

+parameter

+parameter

+reference

+reference

+parameter

+parameter

+parameter

CLASSIC :EcucEnumerationLiteralDef ENHANCED :EcucEnumerationLiteralDef

LinIfTxPdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

LinIfRxPdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

LinIfSlaveToSlavePdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+choice

+choice

MRF :EcucEnumerationLiteralDef

EVENT\_TRIGGERED : EcucEnumerationLiteralDef

ASSIGN :EcucEnumerationLiteralDef

ASSIGN\_NAD :EcucEnumerationLiteralDef

CONDITIONAL :EcucEnumerationLiteralDef

ASSIGN\_FRAME\_ID\_RANGE : EcucEnumerationLiteralDef

LinIfUserTxUL : EcucEnumerationParamDef

LinIfTxPduRef :EcucReferenceDef

LinIfRxPduRef :EcucReferenceDef

LinIfUserRxIndicationUL : EcucEnumerationParamDef

LinIfRxIndicationUL : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfFixedFrameSduByteVal :EcucIntegerParamDef

*A*

+destination

+destination

+literal

+literal

+literal

+literal

LinIfFixedFrameSduBytePos :EcucIntegerParamDef

min = 0 max = 255

min = 0 max = 7

LinIfInternalPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

LinIfTxPduId :EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

LinIfTxConfirmationUL : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfTxTriggerTransmitUL : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

106 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* Type of frame/slot. A sporadic slot may be used by a set of unconditional frames in

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

**Figure 21 – LIN Interface Frame configuration**

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This parameter is optional because in case of sporadic frames it should not be set.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-105-0"></span>**10.3.5 LinIfFrame**

*Class* 

*Value* 

*Class* 

*Class* 

*SWS Item* **ECUC\_LinIf\_00367 :** 

*Description* Generic container for all types of LIN frames.

*Container Name* LinIfFrame

*SWS Item* **ECUC\_LinIf\_00005 :**  *Name* LinIfChecksumType

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_LinIf\_00638 :** 

*Type* EcucIntegerParamDef

*Name* LinIfFrameId *Parent Container* LinIfFrame

*Multiplicity* 0..1

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinIf\_00017 :**  *Name* LinIfFrameType *Parent Container* LinIfFrame

*Description* Type of checksum that the frame is using.

*Range* CLASSIC Classic

generation tool.

ENHANCED Enhanced

*Description* ID of the LIN frame. The Protected ID including parity is calculated by the

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Parent Container* LinIfFrame

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Scope /* 

*Configuration* 

*Dependency* 

107 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* This container represents a byte within the 8 byte array.

LinIfFixedFrameSduByte 8 This container represents a byte within the 8 byte array.

the role of substitution frames.

*Range* ASSIGN AssignFrameId

ASSIGN\_FRAME\_ID\_RANGE AssignFrameIdRange

CONDITIONAL Conditional Change NAD EVENT\_TRIGGERED Event triggered frame

MRF Master Request Frame SAVE\_CONFIGURATION SaveConfiguration SPORADIC Sporadic slot

SRF Slave Response Frame UNASSIGN UnassignFrameId UNCONDITIONAL Unconditional Frame

shall be MSB first.

sporadic frame slot.

In case this is a fixed frame this is the SDU (response).

LinIfSubstitutionFrames 0..\* List of sporadic frames that can be sent in a

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> In case this is a fixed frame this is the SDU (response). This container represents an eight byte array. The Byte order

This container represents an eight byte array. The Byte order shall be MSB

ASSIGN\_NAD AssignNAD

FREE FreeFormat

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_LinIf\_00012 :**  *Container Name* LinIfFixedFrameSdu

*Container Name Multiplicity Scope / Dependency* 

LinIfPduDirection 0..1 Direction of the frame

first.

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* 

*Included Containers* 

LinIfFixedFrameSdu 0..1

<span id="page-106-0"></span>**10.3.6 LinIfFixedFrameSdu**

*Configuration Parameters* 

<span id="page-106-1"></span>**10.3.7 LinIfFixedFrameSduByte**

*SWS Item* **ECUC\_LinIf\_00013 :**  *Container Name* LinIfFixedFrameSduByte

*Included Containers* 

*Description* 

*Configuration* 

*Value* 

108 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

LinIfInternalPdu 0..1 Represents a Diagnostic or Configuration frame : no Message ID (no PduId).

send the header but doesn't receive the response.

LinIfSlaveToSlavePdu 0..1 Represents a slave-to-slave PDU/frame. Master does only

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

<span id="page-107-0"></span>**10.3.8 LinIfPduDirection**

<span id="page-107-1"></span>**10.3.9 LinIfSubstitutionFrames**

*SWS Item* **ECUC\_LinIf\_00042 :** 

*Container Choices* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinIf\_00014 :**  *Name* LinIfFixedFrameSduBytePos *Parent Container* LinIfFixedFrameSduByte

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinIf\_00015 :**  *Name* LinIfFixedFrameSduByteVal *Parent Container* LinIfFixedFrameSduByte

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinIf\_00027 :**  *Choice container Name* LinIfPduDirection *Description* Direction of the frame

*Container Name Multiplicity Scope / Dependency* 

LinIfRxPdu 0..1 represents a received PDU/frame

LinIfTxPdu 0..1 represents a transmitted PDU/frame

*Description* Index of the Byte in the SDU (response) 8 byte array.

*Description* Byte value in the SDU (response) 8-byte array.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

109 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* This parameter defines the name of the <User\_RxIndication>. This

<User\_RxIndication> is fixed.

<User\_RxIndication> is selectable.

parameter depends on the parameter LinIfUserRxIndicationUL. If LinIfUserRxIndicationUL equals PDUR, the name of the

If LinIfUserRxIndicationUL equals CDD, the name of the

*Container Name* LinIfSubstitutionFrames

*SWS Item* **ECUC\_LinIf\_00513 :**  *Name* LinIfFramePriority *Parent Container* LinIfSubstitutionFrames *Description* Priority of sporadic frame.

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinIf\_00041 :**  *Name* LinIfSubstitutionFrameRef *Parent Container* LinIfSubstitutionFrames

*Type* Reference to [ LinIfFrame ]

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

<span id="page-108-0"></span>**10.3.10 LinIfRxPdu**

*Configuration Parameters* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinIf\_00035 :** 

*SWS Item* **ECUC\_LinIf\_00055 :**  *Name* LinIfRxIndicationUL

*Type* EcucFunctionNameDef

*Description* represents a received PDU/frame

*Container Name* LinIfRxPdu

*Parent Container* LinIfRxPdu

*Multiplicity* 0..1

*Default value* - *maxLength* --

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Description* List of sporadic frames that can be sent in a sporadic frame slot.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to an unconditional Frame that is used as sporadic frame.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Range* CDD Complex Driver

*Description* This parameter defines the upper layer (UL) module to which the indication of the

PDUR Pdu Router

*Post-build time* --

*Description* Reference to the PDU that is received in this frame.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

successfully received LinIfRxPdu has to be routed via <User\_RxIndication>.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

POST-BUILD

110 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_LinIf\_00610 :**  *Name* LinIfUserRxIndicationUL

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_LinIf\_00036 :** 

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_LinIf\_00049 :** 

*Description* represents a transmitted PDU/frame

*Container Name* LinIfTxPdu

*Name* LinIfRxPduRef *Parent Container* LinIfRxPdu

*Multiplicity* 1

*No Included Containers* 

<span id="page-109-0"></span>**10.3.11 LinIfTxPdu**

*Configuration Parameters* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Parent Container* LinIfRxPdu

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Configuration* 

*Dependency*

*Value* 

*Class* 

111 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* This parameter defines the name of the <User\_TriggerTransmit>. This

*SWS Item* **ECUC\_LinIf\_00054 :**  *Name* LinIfTxConfirmationUL

*Type* EcucFunctionNameDef

fixed.

selectable.

*Description* This parameter defines the name of the <User\_TxConfirmation>. This

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

parameter depends on the parameter LinIfUserTxUL.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

parameter depends on the parameter LinIfUserTxUL. If LinIfUserTxUL equals PDUR, the name of the <User\_TriggerTransmit> is fixed.

If LinIfUserTxUL equals CDD, the name of the <User\_TriggerTransmit> is

If LinIfUserTxUL equals PDUR, the name of the <User\_TxConfirmation> is

If LinIfUserTxUL equals CDD, the name of the <User\_TxConfirmation> is

*Parent Container* LinIfTxPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Name* LinIfTxPduId *Parent Container* LinIfTxPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* LinIfTxPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* --

*SWS Item* **ECUC\_LinIf\_00628 :**  *Name* LinIfTxTriggerTransmitUL

*Type* EcucFunctionNameDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_LinIf\_00050 :** 

*Description* Identifier of the Pdu for the upper layer.

*Value Configuration Class Pre-compile time* X All Variants

selectable.

*Pre-compile time* X VARIANT-PRE-COMPILE

transmitted LinTxPdu (via the <User\_TriggerTransmit>) or the confirmation of the

POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter defines the upper layer (UL) module to which the trigger of the

PDUR Pdu Router

*Post-build time* --

*Description* Reference to the PDU that is transmitted in this frame.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

successfully transmitted LinTxPdu has to be routed (via the

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

112 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_LinIf\_00609 :** 

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_LinIf\_00051 :** 

*Type* Reference to [ Pdu ]

*Name* LinIfTxPduRef *Parent Container* LinIfTxPdu

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

<User\_TxConfirmation>).

*Range* CDD Complex Driver

*Name* LinIfUserTxUL *Parent Container* LinIfTxPdu

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

> RUN\_CONTINUOUS : EcucEnumerationLiteralDef

> RUN\_ONCE : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

START\_FROM\_BEGINNING : EcucEnumerationLiteralDef

CONTINUE\_AT\_IT\_POINT : EcucEnumerationLiteralDef

LinIfFrame : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

Describes a schedule table. Each LinIfChannel may have several schedule

tables. Each schedule table can only be connected to one channel.

The SHORT-NAME of the LinIfScheduleTable container represents the

113 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

symbolic name of the schedule table.

<span id="page-112-0"></span>**Figure 22 – LIN Interface Schedule Table configuration**

LinIfDelay : EcucFloatParamDef

LinIfEntryIndex : EcucIntegerParamDef

LinIfFrameRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

LinIfRunMode : EcucEnumerationParamDef

LinIfResumePosition : EcucEnumerationParamDef

LinIfCollisionResolvingRef : EcucReferenceDef

lowerMultiplicity = 0

LinIfScheduleTableIndex : EcucIntegerParamDef symbolicNameValue = true

max = 255 min = 0

+parameter

+parameter

+destination

+reference

+reference

+parameter

+parameter

+parameter

min = 0.0 max = 0.255

min = 0 max = 255

LinIfScheduleTable : EcucParamConfContainerDef

LinIfEntry : EcucParamConfContainerDef

**10.3.12 LinIfScheduleTable**

*Description* 

*SWS Item* **ECUC\_LinIf\_00365 :**  *Container Name* LinIfScheduleTable

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

was interrupted.

beginning.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

START\_FROM\_BEGINNING Start schedule table from the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

that the NULL\_SCHEDULE for each channel must have index 0.

*Description* Defines where a RUN\_CONTINUOUS schedule table shall proceed in case it has

*Range* CONTINUE\_AT\_IT\_POINT Continue schedule table where it

been interrupted by a RUN\_ONCE table.

*Description* The schedule table can be executed in two different modes.

RUN\_ONCE --

*Range* RUN\_CONTINUOUS --

114 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* This is the unique index used by upper layers to identify a schedule. Note

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Configuration* 

*Dependency* 

*Configuration* 

*Value* 

*Class* 

*Value* 

*Class* 

*SWS Item* **ECUC\_LinIf\_00033 :**  *Name* LinIfResumePosition *Parent Container* LinIfScheduleTable

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_LinIf\_00034 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_LinIf\_00037 :**  *Name* LinIfScheduleTableIndex *Parent Container* LinIfScheduleTable

*Name* LinIfRunMode *Parent Container* LinIfScheduleTable

115 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* Reference to the schedule table, which resolves the collision. This

*Included Containers* 

<span id="page-114-0"></span>**10.3.13 LinIfEntry**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* LinIfEntry

*Class*

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_LinIf\_00366 :** 

*SWS Item* **ECUC\_LinIf\_00009 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_LinIf\_00011 :**  *Name* LinIfEntryIndex *Parent Container* LinIfEntry

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinIf\_00007 :**  *Name* LinIfCollisionResolvingRef

frames.

*Description* Delay to next entry in schedule table in seconds.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

the schedule table is 0.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Container Name* LinIfEntry

*Name* LinIfDelay *Parent Container* LinIfEntry

*Range* [0 .. 0.255]

*Scope / Dependency* scope: local

LinIfEntry 0..\* Describes an entry in the schedule table (also known as Frame Slot).

*Description* Describes an entry in the schedule table (also known as Frame Slot).

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

parameter is only used if the referenced frames are event triggered

*Description* Position of the Frame Entry in the Schedule Table. The first entry index in

116 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

<span id="page-115-0"></span>**10.3.14 LinIfMaster**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinIf\_00512 :** 

*SWS Item* **ECUC\_LinIf\_00629 :** 

*Type* EcucFloatParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* LinIfMaster

*Name* LinIfJitter *Parent Container* LinIfMaster

*Range* [0 .. 0.255]

*Scope / Dependency* scope: local

<span id="page-115-1"></span>**10.3.15 LinIfSlaveToSlavePdu**

*SWS Item* **ECUC\_LinIf\_00040 :** 

*Scope / Dependency* scope: local

*Name* LinIfFrameRef *Parent Container* LinIfEntry

*SWS Item* **ECUC\_LinIf\_00016 :** 

*Type* Reference to [ LinIfFrame ]

*Type* Reference to [ LinIfScheduleTable ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the frames that belong to this schedule table entry.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Each Master can only be connected to one physical channel. This could be compared to the Node parameter in a LDF file.

*Description* The jitter specifies the differences between the maximum and minimum

delay from time base tick to the header sending start point in seconds.

117 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Container Name* LinIfSlaveToSlavePdu

*SWS Item* **ECUC\_LinIf\_00021 :**  *Container Name* LinIfInternalPdu

<span id="page-116-1"></span>**10.3.17 LinIfTransceiverDrvConfig**

*SWS Item* **ECUC\_LinIf\_00046 :**  *Container Name* LinIfTransceiverDrvConfig

*SWS Item* **ECUC\_LinIf\_00047 :** 

*Parent Container* LinIfTransceiverDrvConfig

<span id="page-116-2"></span>**10.4LIN Transport Layer configuration**

Interface.

*Type* Symbolic name reference to [ LinTrcvChannel ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

The [Figure 23](#page-117-1) shows the outline of the LIN Transport Protocol configuration.

*Name* LinIfTrcvIdRef

PduId).

*Configuration Parameters* 

<span id="page-116-0"></span>**10.3.16 LinIfInternalPdu**

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*No Included Containers* 

*No Included Containers* 

*Description* Represents a slave-to-slave PDU/frame. Master does only send the header but doesn't receive the response.

*Description* Represents a Diagnostic or Configuration frame : no Message ID (no

*Description* This container contains the configuration parameters of each underlying

*Description* Logical handle of the underlying LIN transceiver to be served by the LIN

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

LIN Transceiver Driver.

> Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> > *(from EcucPdu)*

+destination

LinTpNcs :EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

118 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

LinTp :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

LinTpGlobalConfig : EcucParamConfContainerDef

+container

LinTpGeneral : EcucParamConfContainerDef

+container

LinTpRxNSdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LinTpTxNSdu : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LinTpP2Max : EcucFloatParamDef min = 0.05 max = 2.0

+subContainer

+parameter

+parameter

*SWS Item* **ECUC\_LinTp\_00425 :** 

*Module Name LinTp*

*Post-Build Variant Support* true

<span id="page-117-1"></span><span id="page-117-0"></span>**10.4.1 LinTp**

+subContainer

+subContainer

LinTpChannelConfig : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LinTpMaxRxNSduCnt : EcucIntegerParamDef min = 0 max = 65535

*Module Description* Configuration of the LIN Transport Protocol.

LinTpVersionInfoApi : EcucBooleanParamDef defaultValue = false

> LinTpChangeParameterApi : EcucBooleanParamDef

LinTpRxNSduChannelRef : EcucSymbolicNameReferenceDef

+reference +destination

LinTpTxNSduChannelRef : EcucSymbolicNameReferenceDef

> LinTpTxNSduId : EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

LinTpTxNSduNad : EcucIntegerParamDef min = 0 max = 255

LinTpTxNSduPduRef : EcucReferenceDef

LinTpNas :EcucFloatParamDef min = 0 max = 1

LinTpMaxNumberOfRespPendingFrames : EcucIntegerParamDef

EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0

**Figure 23 – LIN Transport Protocol configuration**

LinTpP2Timing : EcucFloatParamDef min = 0.05 max = 0.5

> min = 0 max = 65535

lowerMultiplicity = 0 LinTpMaxTxNSduCnt :

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+reference

LinTpRxNSduNad : EcucIntegerParamDef min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

LinTpRxNSduId : EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

LinTpRxNSduPduRef : EcucReferenceDef

+reference +destination

+parameter

+parameter

LinTpNcr :EcucFloatParamDef min = 0 max = 1 lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel :EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 *(from ComM)*

+destination

LinTpMaxBufReq : EcucIntegerParamDef max = 255 min = 0

+parameter

119 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* This container contains the global configuration parameters of the LinTp.

*Included Containers* 

<span id="page-118-0"></span>**10.4.2 LinTpGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-118-1"></span>**10.4.3 LinTpGlobalConfig**

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_LinTp\_00617 :** 

*SWS Item* **ECUC\_LinTp\_00638 :**  *Name* LinTpChangeParameterApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinTp\_00068 :**  *Name* LinTpVersionInfoApi *Parent Container* LinTpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinTp\_00056 :**  *Container Name* LinTpGlobalConfig

*Description* This parameter, if set to true, enables the

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Switches the LinTp\_GetVersionInfo function ON or OFF.

*Link time* -- *Post-build time* --

*Container Name* LinTpGeneral

*Parent Container* LinTpGeneral

*Scope / Dependency* scope: local

LinTpGeneral 1 Container that holds all LIN transport protocol general parameters.

the LinTp.

*Description* Container that holds all LIN transport protocol general parameters.

LinTp\_ChangeParameterRequest Api for this Module.

LinTpGlobalConfig 1 This container contains the global configuration parameters of

120 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* P2\*max timeout when a response pending frame is expected in seconds.

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* LinTpP2Max *Parent Container* LinTpGlobalConfig

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinTp\_00624 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinTp\_00635 :**  *Name* LinTpMaxRxNSduCnt *Parent Container* LinTpGlobalConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinTp\_00636 :**  *Name* LinTpMaxTxNSduCnt *Parent Container* LinTpGlobalConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinTp\_00622 :** 

*Type* EcucFloatParamDef

*Parent Container* LinTpGlobalConfig

*Name* LinTpMaxNumberOfRespPendingFrames

*Description* Configures the maximum number of allowed response pending frames.

*Description* Maximum number of NSdus. This parameter is needed only in case of

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

post-build loadable implementation using static memory allocation.

post-build loadable implementation using static memory allocation.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Note that the minimum value of LinTpP2Max shall be more than or equal

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

to the value of LinTpP2Timing.

*Description* Maximum number of NSdus. This parameter is needed only in case of

121 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

**Figure 24 – LIN Transport Protocol Channel configuration**

*Range* [0.05 .. 2]

*Scope / Dependency* scope: local

*Name* LinTpP2Timing *Parent Container* LinTpGlobalConfig

*Range* [0.05 .. 0.5]

*Scope / Dependency* scope: local

LinTpRxNSdu 0..\*

LinTpTxNSdu 0..\*

LinTpGlobalConfig : EcucParamConfContainerDef

*SWS Item* **ECUC\_LinTp\_00625 :** 

*Type* EcucFloatParamDef

*Container Name Multiplicity Scope / Dependency* 

+subContainer

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Definition of the P2max timeout observation parameter in seconds.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

LinTpChannelConfig 0..\* This container contains the channel specific configuration parameters of LinTp.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

data items of type LIN\_NAD\_8.

LinTpChannelConfig : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

meta data items of type LIN\_NAD\_8.

This container exists once for each received N-SDU on any channel the node is connected to. This N-SDU produces meta

This container exists once for each transmitted N-SDU on any channel the node is connected to. This N-SDU consumes

+parameter

+reference

+parameter

LinTpDropNotRequestedNad : EcucBooleanParamDef defaultValue = true

LinTpScheduleChangeDiag : EcucBooleanParamDef defaultValue = false

LinTpChannelRef : EcucSymbolicNameReferenceDef

ComMChannel :EcucParamConfContainerDef

*(from ComM)*

lowerMultiplicity = 1 upperMultiplicity = 256

+destination

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

122 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-121-0"></span>**10.4.4 LinTpChannelConfig**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Class* 

*SWS Item* **ECUC\_LinTp\_00071 :**  *Container Name* LinTpChannelConfig

*SWS Item* **ECUC\_LinTp\_00072 :**  *Name* LinTpDropNotRequestedNad

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinTp\_00070 :**  *Name* LinTpScheduleChangeDiag *Parent Container* LinTpChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinTp\_00073 :**  *Name* LinTpChannelRef *Parent Container* LinTpChannelConfig

*Parent Container* LinTpChannelConfig

LinTp.

*Description* This container contains the channel specific configuration parameters of

*Description* Configures if TP Frames of not requested LIN-Slaves are dropped or not.

*Description* Enables or disables the call of BswM\_LinTp\_RequestMode() to diagnostic

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

request/response schedule. false: BswM is not called true: BswM is called

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Index of the channel this LinTp channel belongs to.

*Type* Symbolic name reference to [ ComMChannel ]

TRUE: Drop TP Frames of not requested LIN-Slaves FALSE: Keep TP Frames of not requested LIN-Slaves

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container exists once for each received N-SDU on any channel the node is connected to. This N-SDU produces meta data items of type

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

upper layers to call LinTp\_ChangeParameter and LinTp\_CancelReceive.

*Description* Value in seconds of the N\_Cr timeout. N\_Cr is the time until reception of the next Consecutive Frame N\_PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

123 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Description* The identifier of the Transport Protocol message. This ID will be used by

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*No Included Containers* 

<span id="page-122-0"></span>**10.4.5 LinTpRxNSdu**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Name* LinTpNcr *Parent Container* LinTpRxNSdu

*Multiplicity* 0..1

*Range* [0 .. 1] *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinTp\_00062 :**  *Name* LinTpRxNSduNad

*Name* LinTpRxNSduId *Parent Container* LinTpRxNSdu

*SWS Item* **ECUC\_LinTp\_00061 :** 

*Description* 

*Class* 

*Class* 

*SWS Item* **ECUC\_LinTp\_00428 :** 

*SWS Item* **ECUC\_LinTp\_00632 :** 

*Type* EcucFloatParamDef

LIN\_NAD\_8.

*Container Name* LinTpRxNSdu

124 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Parent Container* LinTpRxNSdu

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinTp\_00060 :**  *Name* LinTpRxNSduChannelRef

*Description* Index of the channel this N-SDU belongs to.

*Type* Symbolic name reference to [ ComMChannel ]

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* LinTpRxNSdu

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

<span id="page-123-0"></span>**10.4.6 LinTpTxNSdu**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Description* 

*Class* 

*Post-Build Variant Value* true

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* LinTpRxNSdu

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_LinTp\_00063 :**  *Name* LinTpRxNSduPduRef

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_LinTp\_00511 :** 

LIN\_NAD\_8.

*Container Name* LinTpTxNSdu

*Description* Reference to the global PDU

slave.

*Description* A N-SDU transported on LIN is identified using the NAD for the specific

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container exists once for each transmitted N-SDU on any channel the node is connected to. This N-SDU consumes meta data items of type

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

125 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*SWS Item* **ECUC\_LinTp\_00637 :**  *Name* LinTpMaxBufReq *Parent Container* LinTpTxNSdu

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinTp\_00633 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_LinTp\_00634 :** 

*Type* EcucFloatParamDef

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* LinTpNas *Parent Container* LinTpTxNSdu

*Multiplicity* 1

*Range* [0 .. 1] *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* LinTpNcs *Parent Container* LinTpTxNSdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Name* LinTpTxNSduId *Parent Container* LinTpTxNSdu

*SWS Item* **ECUC\_LinTp\_00065 :** 

*Description* This parameter defines the maximum number of times the LinTp should

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Value in seconds of the performance requirement of N\_Cs. N\_Cs is the

transmit request of the next CF N-PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

request upper layer for the Tx Buffer. It is also used to limit the number of

retries for PduR\_LinTpCopyTxData when no timer is active.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

time which elapses between the transmit request of a CF N-PDU until the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Value in seconds of the N\_As timeout. N\_As is the time for transmission of a LIN frame (any N\_PDU) on the part of the sender.

126 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* The identifier of the Transport Protocol message. This ID will be the one that is communicated with upper layers.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* A N-SDU transported on LIN is identified using the NAD for the specific

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* LinTpTxNSdu

*Scope / Dependency* scope: local

*Parent Container* LinTpTxNSdu

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_LinTp\_00067 :**  *Name* LinTpTxNSduPduRef

*Type* Reference to [ Pdu ]

*Description* Reference to the global PDU

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinTp\_00066 :**  *Name* LinTpTxNSduNad *Parent Container* LinTpTxNSdu

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_LinTp\_00064 :**  *Name* LinTpTxNSduChannelRef

*Description* Index of the channel this N-SDU belongs to.

*Type* Symbolic name reference to [ ComMChannel ]

slave.

127 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-126-0"></span>**10.5Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

128 of 128 Document ID 073: AUTOSAR\_SWS\_LINInterface - AUTOSAR confidential -

<span id="page-127-0"></span>**11 Not applicable requirements**

**[SWS\_LinIf\_99999]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00331, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00003, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334,

SRS\_BSW\_00437, SRS\_BSW\_00422, SRS\_BSW\_00440, SRS\_BSW\_00439)