1 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Document Change History**

Interface

Changed upper limit of

(SWS\_LinIf\_00202

Added the API table of

regarding availability of LinIf\_CheckWakeup and

Corrected behavior of LinTp-

timeout monitoring

the error sections

imported type

ion)

LinTpP2Timing and LinTpP2Max Renamed the arguments "*Schedule*"

<User>\_ScheduleRequestConfirmat

LinIf\_ScheduleRequest) and "*schedule*" (SWS\_LinIf\_00520

<User>\_GotoSleepIndication

Removed inconsistent requirements

LinIf\_WakeupConfirmation APIs

originated schedule table switch (with limitations) and LinTp P2

Updated the structure and tables of

Corrected header filename for the

Reformulated negative requirements

LinTrcv\_TrcvModeType Changed Service ID of LinTp\_Transmit API

which are not testable

**Date Release Changed by Change Description**

**Document Title** Specification of LIN

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 73

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Document Change History**

No content changes

Final to published

Removed dummy APIs

replaced ChannelId with LinIfChannel.ShortName

specific

modification)

Header file cleanup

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

Changed Document Status from

Changed TP Timers to channel

(LinIf\_CancelTransmit etc.) and

 Replaced references to LIN 2.1 by ISO 17987:2016 (with no functional

LIN Slave Support (CONC\_631)

Minor corrections / clarifications /

 Clarification of SRF handling for Node Configuration Request Resolve inconsistency on channel

Clarification of LIN schedule table

MainFunction\_<ChannelId> of each

Added the new function for schedule

 Removed PostBuildTime from the configuration class of optional

<User\_TriggerTransmit> with the

 Changed to Default Error Tracer from Development Error Tracer

editorial changes; For details please refer to the ChangeDocumentation

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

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

3 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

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

4 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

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

5 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

6 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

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

11 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-10-0"></span>**1 Introduction and functional overview**

LinTp). The LIN TP is a part of the LIN Interface.

Transceiver Driver.

LIN functionality again.

Interface).

<span id="page-10-1"></span>channels.

configuration.

**1.1 Architectural overview**

This document specifies the functionality, API and the configuration of the AUTOSAR Basic Software module LIN Interface (LinIf) and the LIN Transport Protocol (LIN TP,

The wake-up functionality is covered within the LIN Interface, LIN Driver and LIN

This document is based on the ISO 17987 specifications [\[19\].](#page-15-2) It is assumed that the reader is familiar with the specifications. This document will not describe ISO 17987

The LIN Interface module applies to ISO 17987 master and slave nodes (compatible with LIN 2.2 and LIN 2.1 master nodes). The LIN implementation in AUTOSAR deviates from the ISO 17987 specifications as described in this document but there will be no change in the behavior on the LIN bus. It is the intention to be able to reuse all existing LIN nodes together with the AUTOSAR LIN implementation (i.e. the LIN

The LIN Interface is designed to be hardware independent. The interfaces to upper

The LIN Interface may handle more than one LIN Driver. A LIN Driver can support more than one channel. This means that the LIN Driver can handle one or more LIN

According to the Layered Software Architecture [\[2\],](#page-14-2) the LIN Interface is located within the BSW architecture as shown below. In this example, the LIN Interface is connected to two LIN Drivers. However, one LIN Driver is the most common

(PDU Router) and lower (LIN Driver) modules are well defined.

LIN Driver 2

12 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 1 – AUTOSAR BSW software architecture (LIN relevant modules)**

LIN Driver 1

LIN 1 LIN 2

I/O Drivers Communication Drivers

LIN Transceiver Driver

Communication Hardware Abstraction

LIN Interface (incl. LIN TP)

LIN State Manager or Complex Driver

Diagno stic Com. Manag er

PDU Router or Complex Driver

AUTOSAR COM

The LIN Interface is responsible for providing ISO 17987 LIN functionality. This

 Executing the currently selected schedule for each LIN bus the ECU is connected to, as a master node (transmitting headers and transmitting /

Switching schedule tables of master nodes when requested by the upper

Accepting frame transmit requests from the upper layers and transmit the data

Providing frame receive notification for the upper layer when the

corresponding response is received within the appropriate frame.

Node configuration and identification services of slave nodes.

<span id="page-11-0"></span>**1.2 Functional overview**

 **µC**

IPDU Multiple xer

DIO Driver

receiving responses).

as response within the appropriate LIN frame.

Go-to-sleep and wake-up services.

Diagnostic Transport Layer services.

layer(s).

Error handling.

means:

13 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Irrelevant frame From a LIN slave node point of view, there exist 3 different directions of frames

<span id="page-12-0"></span>**2 Acronyms and abbreviations**

*Description:*

17987-2 [\[19\]\)](#page-15-2).

LIN TP LIN Transport Protocol (Part of the LIN Interface)

NAD Node Address. Each slave in LIN must have a unique NAD.

able to provide data for a response.

time-bases for the specific cluster.

time – Best case execution time)

(i.e. The nominal frame length plus 40 %).

17987-3: Three unconditional frame transfers.

SID Service Identifier (of node configuration service)

CF Continuous Frame in LIN TP FF First Frame in LIN TP

used very often in this document.

LDF LIN Description File

NC Node Configuration

PID Protected ID RX Reception

TX Transmission

*Term: Description:*

Maximum frame

Schedule entry is

length

due

MRF Master Request Frame

[\[19\]\)](#page-15-2).

[\[19\]\)](#page-15-2).

SF Single Frame in LIN TP SRF Slave Response Frame

SRS Software Requirement Specification

*Abbreviation /* 

ID Identifier

*Acronym:*

In addition to the acronyms and abbreviations found in the ISO 17987 LIN specifications [\[19\],](#page-15-2) the following acronyms and abbreviations are used throughout this document. Some terms already defined in the ISO 17987 specifications have also been defined here in order to provide more clarification, especially for terms

N\_As Time for transmission of the LIN frame (any N-PDU) on the sender side (see ISO

N\_Cr Time until reception of the next consecutive frame N-PDU (see ISO 17987-2

N\_Cs Time until transmission of the next consecutive frame N-PDU (see ISO 17987-2

P2 Time between reception of the last frame of a diagnostic request on the LIN bus and the slave node being able to provide data for a response. P2\* Time between sending a response pending frame (0x78) and the LIN-slave being

Slot Delay The time between start of frames in a schedule table. The unit is in number of

Jitter Difference between longest delay and shortest delay (e.g. Worst case execution

table and a frame (received or transmitted) will be initiated. Slave-to-slave From a LIN master node's point of view, there exist 3 different directions of

The maximum frame length is the TFRAME\_MAX as defined in the ISO 17987-3 [\[19\]](#page-15-2)

This means that the LIN Interface has arrived at a new entry in the schedule

frames on the LIN bus: Response transmitted by the master, Response received by the master and Response transmitted by one slave and received by another slave. The slave-to-slave is describing the last one. This is not described explicitly in the ISO 17987 specifications, but mentioned in Figure 14 in ISO

on the LIN bus: Response transmitted by the slave, Response received by the slave and Response that is ignored by the slave (i.e. communication between master and another slave or between two other slaves). These ignored frames are named irrelevant frames in this specification. This is not described explicitly

14 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

in the ISO17987 specifications.

has no LIN frame ID.

Bus idle timeout Lapse of time duration with no bus activity

the slave. Opposite of irrelevant frame.

Relevant frame From a LIN slave node point of view, a frame that is transmitted or received by

Tick The tick is the smallest time entity to handle the communication on all channels.

Sporadic frame This is one of the unconditional frames that are attached to a sporadic slot. Sporadic slot This is a placeholder for the sporadic frames. The reason to name it slot is that it

15 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-14-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

<span id="page-14-2"></span>[2] Layered Software Architecture

[4] Specification of Standard Types

[6] Requirements on LIN

<span id="page-14-3"></span>[7] Specification of LIN Driver

[5] Specification of Default Error Tracer

AUTOSAR\_SRS\_LIN.pdf

[8] Specification of ECU Configuration

<span id="page-14-5"></span>[9] Specification of ECU State Manager

[10] Specification of LIN State Manager

AUTOSAR\_SWS\_LINDriver.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_LINStateManager.pdf

[11] Basic Software Module Description Template

AUTOSAR\_SWS\_LINTransceiverDriver.pdf

<span id="page-14-4"></span>[12] Specification of LIN Transceiver Driver

AUTOSAR\_SWS\_PDURouter.pdf

[13] Specification of PDU Router

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_TR\_BSWModuleList.pdf

[3] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-14-1"></span>**3.1 Input documents**

16 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

[14] Specification of Communication Stack Types

[15] Specification of Basic Software Mode Manager

AUTOSAR\_SWS\_BSWModeManager.pdf

<span id="page-15-3"></span>[16] General Specification of Basic Software Modules

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-15-0"></span>**3.2 Related standards and norms**

<http://www.lin-subbus.org/>

**3.3 Related specification**

required specification for LIN Interface.

BSW General), which is also valid for LIN Interface.

<span id="page-15-1"></span>Consortium.

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

<span id="page-15-5"></span>[17] LIN Specification Package Revision 2.1, November 24, 2006

<span id="page-15-2"></span>[19] ISO 17987:2016 (all parts), Road vehicles – Local Interconnect Network (LIN)

Note: Non-ISO LIN specifications (LIN 2.2A and LIN 2.1 by LIN Consortium) are

available at [<https://www.lin-cia.org/standards/>](https://www.lin-cia.org/standards/), even after closure of the LIN

AUTOSAR provides a General Specification on Basic Software modules [\[16\]](#page-15-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-15-4"></span>[18] SAE J2602-1 (2012-11), LIN Network for Vehicle Applications

17 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-16-0"></span>**4 Constraints and assumptions**

The LIN Interface module does not support

DataDump (SID 0xB4, optional in ISO 17987-3)

For slave nodes, the LIN Interface module does not support

For master nodes, the LIN Interface module does not support ReadByIdentifier (SID 0xB2, mandatory in ISO 17987-3)

diagnostic layer to support the functionality of ReadByIdentifier.

defined in ISO 17987-3 clause 6.3 Slave node model.

obsolete in ISO 17987-3)

ISO 17987-3)

channel, too.

(defined in the LIN 2.1 specification)

The LIN Interface module can be used as a LIN master or a LIN slave in a LIN cluster. There is only one instance of the LIN Interface in each ECU. If the underlying LIN Driver supports multiple channels, the LIN Interface acts on more than one

It's assumed that all connected LIN ECUs can receive a wakeup frame when they are already operational (as the LIN ECU starts with LINIF\_CHANNEL\_SLEEP state).

ConditionalChangeNAD (SID 0xB3, defined in the LIN 2.1 specification;

Note: Until LIN 2.2A, ConditionalChangeNAD was defined without definition on negative response, and it was set to obsolete in ISO 17987-3 without any definition of response behavior. Therefore, both ISO 17987 and LIN specifications do not define the response behavior when ConditionalChangeNAD is not supported. However, it is presumed that the clarification "A negative response shall never be sent by the slave node." for AssignNAD in ISO 17987-3 is also applicable to ConditionalChangeNAD.

ReadByIdentifier with identifier unequal to 0 and 2 (SID 0xB2, mandatory in

 the Serial Number (defined in the ISO 17987-3, clause 6.2.2). It means that there's no corresponding configuration nor API for accessing Serial Number. AutoAddressingSlave (SID 0xB8, optional in ISO 17987-3), Slave node

Note: The ReadByIdentifier is not considered as node configuration. It is more considered as an identification service. Therefore, it is senseless to support the ReadByIdentifier service as a schedule table command. It is the responsibility of the

Note: An ECU with a master node on a channel can be a slave node on another

The LIN Interface module does not support transmission of Reserved Frames

The LIN Interface module supports Post-Build Variant, but not directly in the way

position detection (SID 0xB5, optional in LIN 2.x specification)

<span id="page-16-1"></span>**4.1 Limitations**

cluster.

18 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

If LinTpScheduleChangeDiag was set to TRUE, simultaneous Schedule Table Switch requests originated from LinTp and from Non-LinTp (BswM or CDD) must be avoided, to prevent premature termination of diagnostic connections. This issue will

J2602 [\[18\]](#page-15-4) and LIN 2.1 [\[17\]](#page-15-5) are other standard manifestations of ISO 17987 [\[19\].](#page-15-2) These alternate standards are predecessors of ISO 17987 and share the concepts of

An ISO 17987 node is compatible with a LIN 2.1 node (see ISO 17987-3, annex

AUTOSAR LinIf supports the above standards as far as they are identical to ISO

For legacy reasons, existing slave nodes based on older LIN standards than ISO 17987 (LIN 1.3, LIN 2.0, LIN 2.1 and LIN2.2) are supported as far as the standard is

<span id="page-17-1"></span>This specification is applicable to all car domains where LIN is used.

**4.3 Clarification about other LIN standards**

<span id="page-17-0"></span>be fixed in next release(s).

ISO 17987.

B.2.3).

17987.

identical to ISO 17987.

**4.2 Applicability to car domains**

19 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

the schedule table change when upper layer requests the LIN TP operation.

LIN TP that is a part of LIN Interface connects to BSW Mode Manager for requesting

<span id="page-18-0"></span>**5 Dependencies to other modules**

 Default Error Tracer – DET ECU State Manager – EcuM

 LIN State Manager – LinSM BSW Mode Manager – BswM

<span id="page-18-1"></span>LIN Transceiver Driver – LinTrcv

AUTOSAR COM – Com

PDU Router – PduR

LIN Driver – Lin

<span id="page-18-2"></span>**5.1.1 PDU Router and CDD**

**5.1 Upper layers**

**5.1.2 Mirroring**

the LIN Interface:

**5.1.3 LIN State Manager**

LIN Interface.

<span id="page-18-5"></span>**5.1.4 BSW Mode Manager**

nodes, the sleep command.

describes the services that are used from these modules.

This section describes the relations to other modules within the basic software. It

The LIN Interface connects to the PDU Router and/or alternative modules above (e.g. Complex Driver) for transmission and reception of frames. It is assumed that these modules are responsible for the copying of the data of the frames for reception and transmission. In case of TP, the PDU Router is the only module above and

The LIN Interface also connects to the Bus Mirroring module. The content of all received and transmitted LIN frames will be reported, if mirroring is enabled. TP

The LIN Interface connects to the LIN state manager which is responsible for the control flow of the whole LIN stack. Therefore, it has the following purposes regarding

1. For master nodes, the state manager forwards a schedule table request to the

2. The state manager requests the transmission of the wake-up and, for master

<span id="page-18-3"></span>handles the TP messages buffers either as complete or fragmented messages.

<span id="page-18-4"></span>messages are not reported to the Bus Mirroring module.

To be able for the LIN Interface to operate, the following modules are interfaced:

20 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The LIN Interface used as LIN slave connects to the COM to update the value of the

The LIN Interface requires the services of the underlying LIN Driver specified by [\[7\].](#page-14-3)

The LIN Interface assumes the following primitives to be provided by the LIN Driver:

the frame response (transmit, receive or slave-to-slave communication). Transmission of the go-to-sleep command (Lin\_GoToSleep) for LIN master

sleep command (Lin\_GoToSleepInternal).

wakeup command (Lin\_WakeupInternal).

o No reception.

o Ongoing transmission.

slave-to-slave communication).

o Checksum error

The following cases are distinguished: o Error during header reception o Framing error in response

transmitted).

serviced by the LIN Driver in addition:

error).

o Successful reception/transmission.

Transmission of the wake-up command (Lin\_Wakeup).

the checksum byte has not been received.

Indication of a received response (LinIf\_RxIndication).

Confirmation of a transmitted response (LinIf\_TxConfirmation).

 Transmission of the header and response part of a frame (Lin\_SendFrame) for LIN master nodes. It is assumed that this primitive also tells the direction of

Setting a LIN channel to state LIN\_CH\_SLEEP without transmitting a go-to-

Setting a LIN channel to state LIN\_CH\_OPERATIONAL without transmitting a

 Query of transmission status and reception of the response part of a frame (Lin\_GetStatus) for LIN master nodes. The following cases are distinguished:

o Erroneous reception/transmission (framing error, bit error, checksum

o Ongoing reception – at least one response byte has been received, but

o Channel In sleep (the go-to-sleep command has been successfully

For LIN slave nodes, the LIN Interface assumes the following primitives to be

 Indication of a received header (LinIf\_HeaderIndication). It is assumed that this primitive also tells the direction of the frame response (transmit, receive or

Indication of a detected communication error event (LinIf\_LinErrorIndication)

<span id="page-19-0"></span>**5.1.5 AUTOSAR COM**

<span id="page-19-1"></span>response\_error signal.

**5.2 Lower layers**

<span id="page-19-2"></span>**5.2.1 LIN Driver**

nodes.

21 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

o Bit error during response transmission

The LIN Interface does not use or access the LIN hardware or assume information about it any way other than what the LIN Driver provides through the function calls to

Optionally, the LIN Interface requires the services of the underlying LIN Transceiver

The LIN Interface maps the following services for all underlying LIN Transceiver

operation modes of each underlying LIN transceiver device.

Read service for LIN transceiver wake up reason support.

<span id="page-20-1"></span>function calls to the LIN Transceiver Driver listed above.

Unique LIN Transceiver Driver mode request and read services to manage the

Mode request service to enable/disable/clear wake up event state of each

The LIN Interface does not use or access the LIN hardware or assume information about it any way other than what the LIN Transceiver Driver provides through the

This chapter describes the header files that will be included by the LIN Interface and

**[SWS\_LinIf\_00497]** ⌈The LIN Interface shall include the defined include files of all upper layer BSW modules it is connected to, e.g. in case of connection to the PDU

**[SWS\_LinIf\_00561]** ⌈The LIN Interface shall include the file PduR\_LinTp.h, if the LIN

**[SWS\_LinIf\_00555]** ⌈The LIN Interface shall include the file LinTrcv.h, if the

TP is enabled (configuration parameter LinIfTpSupported). ⌋ ()

configuration parameter LinIfTrcvDriverSupported is set to TRUE. ⌋ ()

o Incomplete response

o No response

<span id="page-20-0"></span>the LIN Driver listed above.

Driver specified by [\[12\].](#page-14-4)

**5.3 File structure**

possible other modules.

<span id="page-20-2"></span>**5.3.1 Header file structure**

Router the file PduR\_LinIf.h. ⌋ ()

**5.2.2 LIN Transceiver Driver**

Drivers to one unique interface.

used LIN transceiver.

22 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00669]** ⌈The LIN Interface shall include the file <CDD\_Cbk.h> for callback declaration of CDD. <CDD\_Cbk.h> is configurable via configuration

**[SWS\_LinIf\_00872]** ⌈The LIN Interface shall include the header file Mirror.h if Bus

Mirroring is enabled (configuration parameter LinIfBusMirroringSupported). ⌋ ()

parameter LinIfPublicCddHeaderFile. ⌋ ()

23 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

SRS\_BSW\_00335 Status values naming SWS\_LinIf\_00316, SWS\_LinIf\_00319,

<span id="page-22-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00010 The memory consumption of

platforms.

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00327 Error values naming convention

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

duplication of code

status information

time

plausibility checks

This chapter contains a matrix that shows the link between the SWS requirements

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_00375

SWS\_LinIf\_00373

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_00386

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_00198, SWS\_LinIf\_00350

SWS\_LinIf\_00310, SWS\_LinIf\_00387

SWS\_LinIf\_00376, SWS\_LinIf\_00729

defined for the LIN Interface and the input requirement documents (SRS).

**Requirement Description Satisfied by**

provide version and

all Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

Modules shall provide configuration rules and constraints to enable

Components shall provide information about their dependency from faults, signal qualities, driver demands

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-

AUTOSAR Basic Software Modules shall be enumerated

Modules shall avoid the

shall strictly separate error and

shall be specified if it is called from interrupt context or not

shall provide an XML file that

contains the meta data

according specific rules

identification information

convention SWS\_LinIf\_00438, SWS\_LinIf\_00439,

SWS\_LinIf\_00355

SWS\_LinIf\_00376

SWS\_LinIf\_00373

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_00384

SWS\_LinIf\_00378

SWS\_LinIf\_00373

SWS\_LinIf\_00373

SWS\_LinIf\_00376

SWS\_LinIf\_00340, SWS\_LinIf\_00352

SWS\_LinIf\_00197, SWS\_LinIf\_00469

SWS\_LinIf\_00198, SWS\_LinIf\_00350

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

informations

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

implementation

SRS\_BSW\_00413 An index-based accessing of

shall be done

SRS\_BSW\_00414 Init functions shall have a

report wake-up reasons

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a dedicated module

the instances of BSW modules

pointer to a configuration structure as single parameter

link-time configuration

Modules shall be void

than void if possible

contains all needed

functions implemented by AUTOSAR Basic Software

Modules callback functions shall avoid return types other

Modules callback functions are allowed to have parameters

of each AUTOSAR Basic Software Module shall be named according the defined

SRS\_BSW\_00385 List possible error notifications SWS\_LinIf\_00376, SWS\_LinIf\_00729

SWS\_LinIf\_00441, SWS\_LinIf\_00442

SWS\_LinIf\_00198, SWS\_LinIf\_00350

24 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

SRS\_BSW\_00416 The sequence of modules to SWS\_LinIf\_00198, SWS\_LinIf\_00350

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_NA\_99999

SWS\_LinIf\_00376

SWS\_LinIf\_00376

SWS\_LinIf\_00248

SWS\_LinIf\_00378

SWS\_LinIf\_00205

SWS\_LinIf\_00033, SWS\_LinIf\_00128,

SWS\_LinIf\_00734, SWS\_LinIf\_00741

SWS\_LinIf\_00248

25 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

be initialized shall be

the SW-C shall report error events only after the Dem is

status information is done

template shall provide means to model the defined trigger conditions of schedulable

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

the possibility to define RAM segments which are not to be

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

SRS\_BSW\_00452 Classification of runtime errors SWS\_LinIf\_00729

selection errors shall follow a

an API for RX/TX notifications.

architecture shall be applicable

an upper layer about wake-up

an API to wake-up a LIN

SRS\_Lin\_01523 There shall be an API call to SWS\_LinIf\_00204

initialized during startup

configurable SRS\_BSW\_00417 Software which is not part of

fully operational.

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00433 Main processing functions are

SRS\_BSW\_00437 Memory mapping shall provide

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

SRS\_BSW\_00440 The callback function

SRS\_BSW\_00480 Null pointer errors shall follow a naming rule

SRS\_BSW\_00481 Invalid configuration set

naming rule

SRS\_Lin\_01502 The LIN Interface shall support

SRS\_Lin\_01504 The usage of AUTOSAR

SRS\_Lin\_01514 The LIN Interface shall inform

SRS\_Lin\_01515 The LIN Interface shall provide

channel cluster

events

for LIN master nodes

BSW Scheduler

objects

within the Dem

SWS\_LinIf\_00028, SWS\_LinIf\_00384,

SWS\_LinIf\_00033, SWS\_LinIf\_00128,

SWS\_LinIf\_00078, SWS\_LinIf\_00202, SWS\_LinIf\_00495, SWS\_LinIf\_00619, SWS\_LinIf\_00623, SWS\_LinIf\_00658, SWS\_LinIf\_00662, SWS\_LinIf\_00666, SWS\_LinIf\_00702, SWS\_LinIf\_00877,

SWS\_LinIf\_00201, SWS\_LinIf\_00730,

SWS\_LinIf\_00734, SWS\_LinIf\_00741

SWS\_LinIf\_00878, SWS\_LinIf\_00879

SWS\_LinIf\_00731, SWS\_LinIf\_00732

SWS\_LinIf\_00062

SWS\_LinIf\_00350

SWS\_LinIf\_00393

SWS\_LinIf\_00386

SWS\_LinIf\_00384

SWS\_LinIf\_00459

SWS\_LinIf\_00384

SWS\_LinIf\_00198

SWS\_LinIf\_00314

SWS\_LinIf\_00248

SWS\_LinIf\_00248

SWS\_LinIf\_00313

SWS\_LinIf\_00544

26 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

set the LIN bus to sleep-mode.

Layer shall support half-duplex

provide an API for initialization.

a Schedule Table Handler for

support one or more LIN

interface to retrieve transmit /

for successful data transfer for

transition to sleep-mode, this channel shall go back to the

a main function per channel

shall be available for LIN

initialization of each LIN

instance of the TP for each

shall be reused as far as

Layer shall be based on the Diagnostic Transport Layer for

shall support an API to send the addressed transceiver into

SRS\_Lin\_01544 Errors shall be handled SWS\_LinIf\_00079, SWS\_LinIf\_00651

physical connections.

SRS\_Lin\_01534 The AUTOSAR LIN Transport

SRS\_Lin\_01540 The LIN Transport Layer shall

SRS\_Lin\_01546 The LIN Interface shall contain

SRS\_Lin\_01551 One LIN Interface shall

SRS\_Lin\_01555 The LIN driver shall have an

SRS\_Lin\_01558 The LIN Interface shall check

SRS\_Lin\_01560 If a wakeup occurs during

running mode

SRS\_Lin\_01561 The LIN Interface shall define

SRS\_Lin\_01564 A Schedule Table Manager

SRS\_Lin\_01569 The LIN Interface shall support

SRS\_Lin\_01571 Transmission request service shall be provided

SRS\_Lin\_01574 It shall be possible to have one

SRS\_Lin\_01576 The ISO 17987 specifications

SRS\_Lin\_01577 It shall be compatible to LIN

SRS\_Lin\_01579 The AUTOSAR LIN Transport

ISO 17987.

SRS\_Lin\_01584 The bus transceiver driver

protocol specification

channel

possible

channel separately

master nodes.

Drivers.

LIN master nodes.

receive notifications.

LIN master nodes

SWS\_LinIf\_00544

SWS\_LinIf\_00544

SWS\_LinIf\_00545

SWS\_LinIf\_00547

SWS\_LinIf\_00550

SWS\_LinIf\_00401

SWS\_LinIf\_00062

SWS\_LinIf\_00623

SWS\_LinIf\_00813

SWS\_LinIf\_00617, SWS\_LinIf\_00621,

SWS\_LinIf\_00810, SWS\_LinIf\_00811,

SWS\_LinIf\_00763, SWS\_LinIf\_00764

SWS\_LinIf\_00751, SWS\_LinIf\_00755

27 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

its Standby mode.

shall support an API to send the addressed transceiver into

shall support an API to send the addressed transceiver into

shall support an API to read out the current operation

shall support an API to read out the the reason of the last

shall support an API to enable and disable the wakeup notification for each bus

slaves shall only be done via defined schedule table(s) in

Layer shall support the transmission of functional requests at any time for master

protocol timeouts shall be statically configurable for each

node configuration and identification services for slave

the setting and clearing of the response error signal for LIN

bus idle condition observation

SRS\_Lin\_01585 The bus transceiver driver

SRS\_Lin\_01586 The bus transceiver driver

SRS\_Lin\_01587 The LIN Transceiver Driver

SRS\_Lin\_01588 The LIN Transceiver Driver

SRS\_Lin\_01589 The bus transceiver driver

separately.

SRS\_Lin\_01590 The node configuration of LIN

master nodes.

SRS\_Lin\_01592 The AUTOSAR LIN Transport

SRS\_Lin\_01593 The value of LIN Transport

connection.

SRS\_Lin\_01594 LIN slave shall support the

SRS\_Lin\_01595 The LIN Interface shall support

slave nodes.

SRS\_Lin\_01596 The LIN Interface shall provide

for slave nodes.

nodes.

nodes.

wakeup.

mode.

its Sleep mode.

its Normal mode.

28 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The actual transmission/reception of the different frames is detailed in the chapters

<span id="page-27-0"></span>**7 Functional specification**

of these parts will be made here.

SRS\_Lin\_01504, SRS\_Lin\_01577)

LIN nodes can be reused. ⌋ ()

**7.1 Frame Transfer**

**7.1.1 Frame types**

 Unconditional frame Event-triggered frame

Sporadic frame

Reserved frames

node and the LIN Interface node will be equal.

<span id="page-27-1"></span>channels. ⌋ (SRS\_BSW\_00328, SRS\_Lin\_01551)

ISO 17987 specifications. The existing frame types are:

[7.1.2](#page-31-0) [Frame reception](#page-31-0) and [7.1.3](#page-36-0) [Frame transmission.](#page-36-0)

<span id="page-27-2"></span>requirements to suite the LIN Interface.

Diagnostic frames MRF and SRF

It is not required to reinvent the requirements already specified in the ISO 17987 specifications [\[19\].](#page-15-2) However, there are specific details for AUTOSAR and parts that need to be specified since they are not specified enough or are missing. Specification

The LIN Interface shall support the behavior of master and slave in the ISO 17987 specifications. The following requirements are the base requirements and the rest of

**[SWS\_LinIf\_00248]** ⌈The LIN Interface shall support the behavior of the master and slave in the ISO 17987 specifications. ⌋ (SRS\_BSW\_00425, SRS\_Lin\_01576,

The requirement above basically means that the communication from a ISO 17987

**[SWS\_LinIf\_00249]** ⌈The LIN Interface shall realize the LIN behavior so that existing

**[SWS\_LinIf\_00386]** ⌈The LIN Interface shall be able to handle one or more LIN

All the functionality of the Protocol Specification in the ISO 17987 specifications is used. Some parts of the specification need some clarification and additional

The following requirements apply to the different frame types that are specified in the

the requirements in this chapter are refinements of these base requirements.

29 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The first data byte of the unconditional frame response allocated to an event-

triggered frame is reserved for the PID of the unconditional frame.

This is the normal frame type that is used in LIN clusters. Its transportation on the

Event-triggered frames are used to enable sporadic transmission from slaves. The

The requirements differentiates between master and slaves nodes depending on the

Since more than one slave may respond to an event-triggered frame header, a collision may occur. The transmitting slaves shall detect this and withdraw from

**[SWS\_LinIf\_00588]** ⌈If a collision occurs in an event-triggered frame response, then the LIN Interface shall switch to the corresponding collision resolving schedule table.

<span id="page-28-1"></span>**[SWS\_LinIf\_00176]** ⌈The LIN Interface shall switch to the given collision resolving schedule table at the end of the current frame slot after a collision has been detected.

**[SWS\_LinIf\_00519]** ⌈The collision resolving schedule table is given by the LIN

Upper layers decide the transmission of the response of an event-triggered frame. Therefore, an API call must be available to set the event-triggered frame response

**[SWS\_LinIf\_00730]** ⌈The LIN Interface shall maintain a flag to keep the transfer state of each event-triggered frame response (defined in the ISO17987

Interface configuration (configuration parameter LinIfCollisionResolvingRef). ⌋ ()

normal usage for this type of frame is in non-time-critical functions.

**7.1.1.1 Unconditional frame**

**7.1.1.2 Event-triggered frame**

realized node type.

communication.

⌋ ()

⌋ ()

bus strictly follows the schedule table.

**7.1.1.2.1 Event-triggered frame in master nodes**

<span id="page-28-0"></span>**7.1.1.2.2 Event-triggered frame in slave nodes**

pending for transmission.

specifications). ⌋ (SRS\_Lin\_01571)

This chapter is only applicable to LIN slave nodes.

This chapter is only applicable to LIN master nodes.

30 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-29-0"></span>**[SWS\_LinIf\_00731]** ⌈ If the header of an event-triggered frame is received and the associated response is pending, the LIN Interface shall transmit the PID of the unconditional frame in the first byte of the response data. The payload of the

unconditional frame response shall be transmitted in the following bytes. ⌋

<span id="page-29-1"></span>**[SWS\_LinIf\_00732]** ⌈ The LIN Interface shall clear the pending flag of an eventtriggered frame response once it has been transmitted successfully. This applies also to the case if the response is successfully transmitted as an unconditional frame. ⌋

This chapter is only applicable to LIN master nodes. From a LIN slave point of view,

The ISO 17987 specifications define a sporadic frame. A more precise definition of

Sporadic slot – This is a placeholder for the sporadic frames. The reason to

Sporadic frame – This is one of the unconditional frames that are attached to a

**[SWS\_LinIf\_00012]** ⌈The master shall be the only allowed transmitter of a sporadic

**[SWS\_LinIf\_00436]** ⌈Only a sporadic frame shall allocate a sporadic slot (defined in

Upper layers decide the transmission of a sporadic frame. Therefore, an API call

**[SWS\_LinIf\_00470]** ⌈The LIN Interface shall flag the specific sporadic frame (defined

**[SWS\_LinIf\_00471]** ⌈The LIN Interface shall transmit the specific sporadic frame (defined in the ISO 17987 specifications) in the associated sporadic slot according to

The priority of the sporadic frames is the order in which the sporadic frames are listed

must be available to set the sporadic frame pending for transmission.

in the LDF. The priority mechanism of the LDF is not applicable here.

a received sporadic frame does not differ from a received unconditional frame.

(SRS\_Lin\_01571)

(SRS\_Lin\_01571)

**7.1.1.3 Sporadic frame (Master only)**

the sporadic frames is needed here:

sporadic slot.

the ISO 17987 specifications). ⌋ ()

name it "slot" is that it has no LIN frame ID.

frame (defined in the ISO 17987 specifications). ⌋ ()

in the ISO 17987 specifications) for transfer. ⌋ ()

the priority of the sporadic frames. ⌋ ()

31 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00014]** ⌈The priority of sporadic frames (defined in the ISO 17987 specifications) allocated to the same schedule slot is defined by the configuration

The Master Request Frame (MRF) and Slave Response Frame (SRF) are frames with a fixed ID that are used for transportation of ISO 17987 node configuration

The ISO 17987 specifications are vague in specifying when MRF and SRF are to be transported and when the corresponding schedule entry is due. The LIN Interface processes the schedule (Schedule Table Manager) and therefore knows when a TP

**[SWS\_LinIf\_00066]** ⌈The LIN Interface shall send an MRF if there is an ongoing TP

Note that also the node configuration mechanism uses the MRF but above requirement does only apply when the MRF is encountered in the schedule table.

For the slave response frame, the master node sends only the header. Generally, it is always sent because the master cannot know whether the slave has anything to send in the response part of the frame. An exception to that is the case when the master node wishes to prevent reception of such a frame during a TP frame

**[SWS\_LinIf\_00023]** ⌈The LIN Interface shall always send an SRF header when a schedule entry is due except if the TP indicates that the upper layer is temporarily

Note: The LIN Interface module does not support transmission of Reserved Frames

transmission is ongoing. Therefore, the following requirement can be stated:

transmission, when a schedule entry is due, and there is data to be sent. ⌋ ()

The node configuration shall have special schedule entries as seen below.

parameter LinIfFramePriority. ⌋ ()

services and TP messages.

**7.1.1.4 Diagnostic Frames MRF and SRF**

**7.1.1.4.1 Diagnostic Frames MRF and SRF (Master only)**

sequence because there is no buffer to store them.

The ISO 17987 specifications do not allow reserved frames.

unable to provide a receive buffer. ⌋ ()

(defined in the LIN 2.1 specification).

**7.1.1.5 Reserved frames**

32 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-31-0"></span>**7.1.2 Frame reception**

**7.1.2.1.1 Header**

**7.1.2.1.2 Response**

<span id="page-31-1"></span>**7.1.2.1.3 Status check**

transmitted.

course).

confirmed on the bus.

**7.1.2.1 Frame reception in master nodes**

This chapter is only applicable to LIN master nodes.

and latest when the next schedule entry is due. ⌋ ()

entry with an SRF can be silent or pending for transportation).

The LIN master controls the schedules and therefore initiates all frames on the bus.

The requirements in this chapter are applicable to all received frame types that are received by the master if scheduled and pending for transportation (e.g. a schedule

**[SWS\_LinIf\_00419]** ⌈The LIN Interface shall call the function Lin\_SendFrame of the

The LIN Driver will automatically be set to reception state after the header is

**[SWS\_LinIf\_00030]** ⌈The LIN Interface shall determine the status of the LIN Driver module by calling the function Lin\_GetStatus earliest after the maximum frame length

It is up to the LIN Interface module's implementer to find an efficient way to determine the status check of the LIN Driver. The normal implementation would be that the status is checked within each LinIf\_MainFunction\_<LinIfChannel.ShortName> function call after the maximum frame length has passed. In this case, the frame transmission is still going on (busy) the status determination shall be checked again within the next LinIf\_MainFunction\_<LinIfChannel.ShortName> function call (if the current LinIf\_MainFunction\_<LinIfChannel.ShortName> does not start a new frame of

The [Figure 2](#page-32-0) shows an example of how the frame transmission is initiated and

LIN Driver module when a new schedule entry for a frame reception is due. ⌋ ()

33 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 2 – Lin\_GetStatus call example**

LinIf\_MainFunction\_<LinIfChann el.ShortName> will initiate the

> LinIf\_MainFunction\_<LinIfC hannel.ShortName> calls

Lin\_GetStatus.

LIN frame

Nominal LIN frame length

Maximum frame length (i.e. +40 %)

<span id="page-32-0"></span>When the status from the function Lin\_GetStatus is returned and a frame is received,

**[SWS\_LinIf\_00873]** ⌈If Bus Mirroring is enabled globally (configuration parameter LinIfBusMirroringSupported) and has been activated with a call to LinIf\_EnableBusMirroring() for a LIN channel, the LIN Interface shall call Mirror\_ReportLinFrame() each time after reading the LIN Driver's status for an Rx slot on that channel, providing the received data when the status is LIN\_RX\_OK, and

**[SWS\_LinIf\_00033]** ⌈The LIN Interface shall invoke <User\_RxIndication> with the received data only when LIN Interface determines the LIN Driver module's status is

**[SWS\_LinIf\_00259]** ⌈When the LIN Interface is receiving an event-triggered frame and the LIN Driver module's status is LIN\_RX\_BUSY or LIN\_RX\_ERROR, the LIN

This is considered that a collision may occur, which is handled as described in chapter 7.1.1.2. The following shall apply, if none of the slave reply on the event-

**[SWS\_LinIf\_00258]** ⌈When the LIN Interface has received an event-triggered frame and determined the LIN Driver module's status to be LIN\_RX\_NO\_RESPONSE, the

the following interpretation for different types of frames takes place:

frame.

otherwise a NULL pointer. ⌋ ()

triggered frame header.

LIN\_RX\_OK. ⌋ (SRS\_Lin\_01502, SRS\_Lin\_01558)

LinIf\_MainFunction\_ <LinIfChannel.Short

Name> calls

Bus activity

Interface shall not consider the status as an error. ⌋ ()

LIN Interface shall not consider this status as an error. ⌋ ()

AUTOSAR CP R22-11

time

34 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00254]** ⌈When the LIN Interface has determined the LIN Driver module's status as LIN\_RX\_BUSY or LIN\_RX\_ERROR, the LIN Interface shall consider the received frame as lost. Therefore, the LIN Interface shall report the runtime error code LINIF\_E\_RESPONSE to the Default Error Tracer, if this frame is

**[SWS\_LinIf\_00466]** ⌈When the LIN Interface has determined the LIN Driver module's status as LIN\_RX\_NO\_RESPONSE, the LIN Interface shall consider the expected frame as lost. Therefore, the LIN Interface shall report the runtime error code LINIF\_E\_RESPONSE to the Default Error Tracer, if this frame is an

If there is disturbance on the bus, the LIN Interface may have problems sending out the header. The philosophy of the ISO 17987 specifications in this case is not reporting the error to upper layers. The same behavior applies also for transmitted

an unconditional frame. ⌋ ()

unconditional frame. ⌋ ()

and slave-to-slave frames.

35 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

the LIN Interface shall set the response\_error signal (see [SWS\\_LinIf\\_00764\)](#page-53-2). ⌋ ()

<span id="page-34-2"></span>**[SWS\_LinIf\_00736]** ⌈ If the reported error is of type LIN\_ERR\_RESP\_STOPBIT, LIN\_ERR\_RESP\_CHKSUM, LIN\_ERR\_RESP\_DATABIT or LIN\_ERR\_INC\_RESP,

**7.1.2.2 Frame reception in slave nodes**

callback function LinIf\_HeaderIndication.

<span id="page-34-0"></span>**7.1.2.2.1 Header**

<span id="page-34-1"></span>**7.1.2.2.2 Response**

(SRS\_Lin\_01502, SRS\_Lin\_01558)

This chapter is only applicable to LIN slave nodes.

The LIN slave has no knowledge about the scheduling of the LIN master, it solely reacts to received LIN headers reported by the LIN Driver with the header indication

The requirements in this chapter are applicable to all frame types that are received by the slave. An exception is the MRF for which only the header handling in [7.1.2.2.1](#page-34-0)

**[SWS\_LinIf\_00733]** ⌈ If the PID of a received header is evaluated and belongs to a configured receive frame, before returning from the callback LinIf\_HeaderIndication the LIN Interface shall set the PduPtr->Cs and PduPtr->Dl to the configured values

The completion of each response reception is notified to the LIN Interface. The LIN Driver indicates a successfully received response to the LIN Interface with the response indication callback function LinIf\_RxIndication and an unsuccessful

**[SWS\_LinIf\_00734]** ⌈ If the function LinIf\_RxIndication is called, the LIN Interface

shall invoke <User\_RxIndication> with the received data and payload length. ⌋

**[SWS\_LinIf\_00838]** ⌈If Bus Mirroring is enabled globally (configuration parameter LinIfBusMirroringSupported) and has been activated with a call to LinIf\_EnableBusMirroring() for a LIN channel, the LIN Interface shall call Mirror\_ReportLinFrame() each time LinIf\_RxIndication is called on that channel, with

**[SWS\_LinIf\_00735]** ⌈ If the function LinIf\_LinErrorIndication is called, the LIN Interface shall consider the response as lost. Therefore, the LIN Interface shall report the runtime error code LINIF\_E\_RESPONSE to the Default Error Tracer unless the

response with the error indication callback function LinIf\_LinErrorIndication.

applies, but the response handling is described in [7.6.2](#page-55-0) and [7.6.3.](#page-60-0)

and shall set the PduPtr->Drc to LIN\_FRAMERESPONSE\_RX. ⌋ ()

status code LIN\_RX\_OK and a pointer to the received data. ⌋()

error code of LinIf\_LinErrorIndication is LIN\_ERR\_HEADER. ⌋ ()

36 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00846]** ⌈ If LinIf\_HeaderIndication is called while the indication of a response reception is expected, the LIN Interface shall consider the received frame as lost. Therefore, the LIN Interface shall report the runtime error code LINIF\_E\_RESPONSE to the Default Error Tracer. Afterwards, the received LIN

<span id="page-35-0"></span>**[SWS\_LinIf\_00869]** ⌈If Bus Mirroring is enabled globally (configuration parameter LinIfBusMirroringSupported) and has been activated with a call to LinIf\_EnableBusMirroring() for a LIN channel, the LIN Interface shall call Mirror\_ReportLinFrame() each time LinIf\_LinErrorIndication is called on that channel with any error code of LinIf\_LinErrorIndication other than LIN\_ERR\_HEADER,

<span id="page-35-1"></span>**[SWS\_LinIf\_00870]** ⌈The LIN Interface shall translate the error code reported by LinIf\_LinErrorIndication to an error code of Lin\_StatusType before calling Mirror\_ReportLinFrame(). The error code LIN\_ERR\_RESP\_STOPBIT shall be mapped LIN\_TX\_ERROR or LIN\_RX\_ERROR, depending on the direction of the current frame. The error codes LIN\_ERR\_RESP\_CHKSUM and LIN\_ERR\_INCOMP\_RESP shall be mapped to LIN\_RX\_ERROR. The error code LIN\_ERR\_NO\_RESP shall be mapped to LIN\_RX\_NO\_RESPONSE. The error code

providing the error status code and a NULL pointer for the frame content. ⌋()

LIN\_ERR\_RESP\_DATABIT shall be mapped to LIN\_TX\_ERROR.⌋()

Rationale: Mirror\_ReportLinFrame() expects a Lin\_StatusType parameter.

Header shall be processed.⌋ ()

37 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00128]** ⌈If the return code of the function Lin\_GetStatus is LIN\_TX\_OK, the LIN Interface shall issue a <User\_TxConfirmation> callback with result E\_OK. ⌋

<span id="page-36-0"></span>**7.1.3 Frame transmission**

when a new schedule entry is due.

**7.1.3.1.1 Header and response**

for which the data was requested. ⌋ ()

<span id="page-36-1"></span>**7.1.3.1.2 Status check**

otherwise a NULL pointer. ⌋ ()

(SRS\_Lin\_01502, SRS\_Lin\_01558)

⌋ ()

**7.1.3.1 Frame transmission in master nodes**

may be pending for transportation or silent).

This chapter is only applicable to LIN master nodes.

A LIN frame is transmitted in the LinIf\_MainFunction\_<LinIfChannel.ShortName>

The requirements in this chapter are applicable to all frame types that are transmitted by the master if scheduled and pending for transportation (e.g. an unconditional frame that is scheduled is always pending for transportation, a sporadic frame slot

**[SWS\_LinIf\_00225]** ⌈ The LIN Interface shall call the function <User\_TriggerTransmit> with the PduInfoPtr pointer containing data buffer (SduDataPtr) and buffer length (SduLength) to get the data part of the frame (data in the LIN frame response) when a schedule entry for a frame transmission is due. ⌋ ()

**[SWS\_LinIf\_00226]** ⌈After getting the data part of the frame (when the function <User\_TriggerTransmit> returns E\_OK), the LIN Interface shall call the LIN Driver module's function Lin\_SendFrame to provide the LIN Driver a pointer to the data part.

**[SWS\_LinIf\_00706]** ⌈When the function <User\_TriggerTransmit> returns E\_NOT\_OK, the LIN Interface shall not transmit the sporadic or unconditional frame

**[SWS\_LinIf\_00874]** ⌈If Bus Mirroring is enabled globally (configuration parameter LinIfBusMirroringSupported) and has been activated with a call to LinIf\_EnableBusMirroring() for a LIN channel, the LIN Interface shall call Mirror\_ReportLinFrame() each time after reading the LIN Driver's status for a Tx slot on that channel, providing the transmitted data when the status is LIN\_TX\_OK, and

38 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00728]** ⌈If the return code of the function Lin\_GetStatus is LIN\_TX\_ERROR or LIN\_TX\_BUSY, the LIN Interface shall issue a

**[SWS\_LinIf\_00036]** ⌈If the return code of the function Lin\_GetStatus is LIN\_TX\_ERROR and any LIN frame transmission is attempted, the LIN Interface shall consider the transmitted frame as lost and report the runtime error code

**[SWS\_LinIf\_00465]** ⌈If, just before a new frame is transmitted, the return code of the function Lin\_GetStatus is LIN\_TX\_BUSY, the LIN Interface shall consider the old frame as lost and report the runtime error code LINIF\_E\_RESPONSE to the Default

**[SWS\_LinIf\_00463]** ⌈If the LIN Interface has transmitted a sporadic frame

Note that sporadic frames should not be used in combination with a PduR FiFo

<User\_TxConfirmation> callback with result E\_NOT\_OK. ⌋ ()

LINIF\_E\_RESPONSE to the Default Error Tracer. ⌋ ()

successfully, it shall reset the pending flag.⌋ ()

Error Tracer. ⌋ ()

(PduRTxBufferDepth > 1).

39 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The completion of each response transmission is notified to the LIN Interface. The LIN Driver confirms a successfully transmitted response to the LIN Interface with the response confirmation callback function LinIf\_TxConfirmation and an unsuccessful

response with the error indication callback function LinIf\_LinErrorIndication.

**7.1.3.2 Frame transmission in slave nodes**

LinIf\_HeaderIndication.

**7.1.3.2.1 Header**

⌋ ()

LinIf\_HeaderIndication. ⌋ ()

<span id="page-38-1"></span>**7.1.3.2.2 Response**

handling as described in [7.1.1.2.2.](#page-28-0)

This chapter is only applicable to LIN slave nodes.

The LIN slave has no knowledge about the scheduling, it solely reacts to received LIN headers reported by the LIN Driver with the header indication callback function

The requirements in this chapter are applicable to all frame types that are transmitted by the slave. An exception is the SRF for which only the requirements [SWS\\_LinIf\\_00739](#page-38-0) and [SWS\\_LinIf\\_00743](#page-39-0) of this chapter apply, but the remaining handling is described in [7.6.2](#page-55-0) and [7.6.3.](#page-60-0) Event-triggered frames have also a special

**[SWS\_LinIf\_00738]** ⌈ If LinIf\_HeaderIndication is called and the PID is evaluated and determined as a transmit frame, the LIN Interface shall call the function <User\_TriggerTransmit> with the PduInfoPtr->SduDataPtr set to the buffer provided as PduPtr->SduPtr and PduInfoPtr->SduLength set to the configured length to get

<span id="page-38-0"></span>**[SWS\_LinIf\_00739]** ⌈ After getting the data part of the frame (when the function <User\_TriggerTransmit> returns E\_OK or the SRF data is provided by node configuration handler or transport protocol), before returning from the callback LinIf\_HeaderIndication, the LIN Interface shall set the PduPtr->Cs and PduPtr->Dl to the configured values and shall set the PduPtr->Drc to LIN\_FRAMERESPONSE\_TX.

**[SWS\_LinIf\_00740]** ⌈ When the function <User\_TriggerTransmit> returns E\_NOT\_OK, , the LIN Interface shall set the PduPtr->Drc to LIN\_FRAMERESPONSE\_IGNORE before returning from the callback

the data part of the frame (data in the LIN frame response). ⌋()

Rationale: Avoid transmission of invalid data on the bus.

If the frame type is an event-triggered frame, see also [SWS\\_LinIf\\_00731](#page-29-0)**.**

40 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00741]** ⌈ If the function LinIf\_TxConfirmation is called, the LIN Interface

shall issue a <User\_TxConfirmation> callback with result E\_OK. ⌋ (SRS\_Lin\_01502,

<span id="page-39-2"></span>**[SWS\_LinIf\_00747]** ⌈ If the function LinIf\_TxConfirmation is called and the transmitted frame contains the response\_error signal, the LIN Interface shall clear

If the frame type is an event-triggered or unconditional frame, consider also

**[SWS\_LinIf\_00847]** ⌈If LinIf\_HeaderIndication is called while the confirmation of a response transmission is expected, the LIN Interface shall consider the transmitted frame as lost. Therefore, the LIN Interface shall report the runtime error code LINIF\_E\_RESPONSE to the Default Error Tracer. Afterwards, the received LIN

**[SWS\_LinIf\_00839]** ⌈ If Bus Mirroring is enabled globally (configuration parameter LinIfBusMirroringSupported) and has been activated with a call to LinIf\_EnableBusMirroring() for a LIN channel, the LIN Interface shall call Mirror\_ReportLinFrame() each time LinIf\_TxConfirmation is called on that channel,

**[SWS\_LinIf\_00742]** ⌈ If the function LinIf\_LinErrorIndication is called, the LIN

<span id="page-39-0"></span>**[SWS\_LinIf\_00743]** ⌈ If the function LinIf\_LinErrorIndication is called, the LIN Interface shall consider the transmitted frame as lost and report the runtime error code LINIF\_E\_RESPONSE to the Default Error Tracer unless the error code of

<span id="page-39-1"></span>**[SWS\_LinIf\_00744]** ⌈ If the error reported in LinIf\_LinErrorIndication is of type LIN\_ERR\_RESP\_STOPBIT, LIN\_ERR\_RESP\_CHKSUM or LIN\_ERR\_RESP\_DATABIT, the LIN Interface shall set the response\_error signal

See [SWS\\_LinIf\\_00869](#page-35-0) and [SWS\\_LinIf\\_00870](#page-35-1) for the reporting to the Bus Mirroring

Interface shall issue a <User\_TxConfirmation> callback with result E\_NOT\_OK. ⌋ ()

with status code LIN\_TX\_OK and a pointer to the transmitted data.⌋ ()

LinIf\_LinErrorIndication is LIN\_ERR\_HEADER. ⌋()

module when LinIf\_LinErrorIndication is called.

SRS\_Lin\_01558)

[SWS\\_LinIf\\_00732](#page-29-1)**.**

the response\_error signal. ⌋ ()

Header shall be processed.⌋ ()

(see [SWS\\_LinIf\\_00764\)](#page-53-2). ⌋ ()

41 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-40-0"></span>**7.1.4 Slave-to-slave communication (Master only)**

The third direction of a frame is the slave-to-slave communication. This is a supported but not recommended way to use the LIN bus. It creates dependencies

**[SWS\_LinIf\_00416]** ⌈The LIN Interface shall call the LIN Driver module's function Lin\_SendFrame when a new schedule entry for a slave-to-slave communication is

**[SWS\_LinIf\_00417]** ⌈The LIN Interface shall not be involved in the slave-to-slave

**[SWS\_LinIf\_00418]** ⌈The LIN Interface shall not check the LIN Driver module's

<span id="page-40-1"></span>status after the transportation of the slave-to-slave communication response. ⌋ ()

The third direction of a frame response is the response of an irrelevant frame.

**[SWS\_LinIf\_00748]** ⌈ If LinIf\_HeaderIndication is called and the PID is evaluated and determined as a frame that is not relevant for the slave, before returning from the callback LinIf\_HeaderIndication, the LIN Interface shall set the PduPtr->Drc to

The LIN Driver will not call LinIf\_RxIndication or LinIf\_TxConfirmation for irrelevant

communication, in either transmission or reception of the response. ⌋ ()

This chapter is only applicable to LIN master nodes.

between the slaves that are not desirable.

**7.1.5 Irrelevant communication (Slave only)**

LIN\_FRAMERESPONSE\_IGNORE. ⌋()

This chapter is only applicable to LIN slave nodes.

**7.1.4.1 Header**

**7.1.4.2 Response**

**7.1.4.3 Status check**

due. ⌋ ()

frames.

42 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-41-0"></span>**7.2 Schedules (Master only)**

channel (named NULL\_SCHEDULE). ⌋ ()

when frame transmission and reception occurs.

tables: RUN\_CONTINUOUS and RUN\_ONCE.

- make an ISO 17987 node configuration - poll event-triggered or sporadic frames

- starting a diagnostic session

**7.2.1 Schedule table manager**

schedule table.

<span id="page-41-1"></span>entries. ⌋ ()

⌋ ()

This chapter is only applicable to LIN master nodes.

The schedule table is the basis of all communication in an operational LIN cluster. Because the LIN Interface always operates as a LIN master, it has to process the

Each channel may have separate sets of schedule tables. The time between starts of

**[SWS\_LinIf\_00261]** ⌈The delay between processing two frames shall be a multiple

**[SWS\_LinIf\_00231]** ⌈The LIN Interface shall provide a predefined schedule table per

**[SWS\_LinIf\_00263]** ⌈The schedule table NULL\_SCHEDULE shall contain no

The schedule table manager handles the schedule table and therefore indicates

The schedule table manager of the LIN Interface supports two types of schedule

The idea to support two types of schedule tables is that there is a set of "normal" schedule tables defined as RUN\_CONTINUOUS that are executed in normal communication. The RUN\_ONCE schedule table is used for making specific requests

**[SWS\_LinIf\_00727]** ⌈The point in time where a schedule table switch is performed depends on the optional configuration parameter LinIfScheduleChangeNextTimeBase. If LinIfScheduleChangeNextTimeBase is disabled or absent, the schedule table shall be switched after the current entry of the active schedule table is ended. If LinIfScheduleChangeNextTimeBase is enabled, the schedule table shall be switched when message transmission or reception within an entry has been completed, ensured by status checks for transmission and reception.

The schedule table manager is not defined in the ISO 17987 specifications.

from the LIN cluster. The use cases for RUN\_ONCE schedule tables are:

of a period which is given by configuration parameter LinIfMainFunctionPeriod. ⌋ ()

frames (delay) is a multiple of the time-base for the specific cluster.

43 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00485]** ⌈The definition where the execution of a RUN\_CONTINUOUS schedule table shall be proceeded in case it has been interrupted by a table of the

Note: The conditions under which schedule table switches can take place are given by SWS\_LinIf\_00176, SWS\_LinIf\_00293, SWS\_LinIf\_00393, SWS\_LinIf\_00588, SWS\_LinIf\_00617, SWS\_LinIf\_00656, SWS\_LinIf\_00660, and SWS\_LinIf\_00664.

Special treatment is needed for the NULL\_SCHEDULE. Since, it should be possible

**[SWS\_LinIf\_00444]** ⌈If the LIN Interface's environment is requesting a NULL\_SCHEDULE (or set in case of initialization or sleep) the schedule table manager of the LIN Interface shall change to NULL\_SCHEDULE at the next possible

The LIN Interface allows changing of the current schedule table to another one or to the beginning of the same schedule table. The function LinIf\_ScheduleRequest will select the schedule table to be executed. The actual switch to the new schedule is

**[SWS\_LinIf\_00028]** ⌈The LIN Interface shall start the newly requested schedule table at the next possible time (e.g. at start of a frame slot) if the current schedule is

Note: It is possible to request the same schedule table again. In this case, the table is

**[SWS\_LinIf\_00393]** ⌈The LIN Interface shall execute a schedule table of the type RUN\_ONCE from the first entry to the last entry before changing to a new schedule table. But, if a collision occurs in an event-triggered frame response, the LIN Interface shall switch to a collision resolving schedule table according to

**[SWS\_LinIf\_00495]** ⌈If the switch to a requested schedule table has been performed, the schedule table manager shall call the function

For the sporadic frames, a schedule table switch means that the states of these

**[SWS\_LinIf\_00029]** ⌈The state of sporadic frames shall not be cleared when the

**[SWS\_LinIf\_00397]** ⌈The LIN Interface shall perform the latest requested schedule table of the type RUN\_CONTINUOUS if no further schedule requests are left to be

to set this schedule at any time.

made as follows:

restarted.

time (even if the current is RUN\_ONCE). ⌋ ()

RUN\_CONTINUOUS. ⌋ (SRS\_Lin\_01546)

**[SWS\\_LinIf\\_00176](#page-28-1)**. ⌋ (SRS\_Lin\_01546)

frames are not affected.

schedule table is changed. ⌋ ()

served after a RUN\_ONCE schedule table. ⌋ ()

<User>\_ScheduleRequestConfirmation. ⌋ (SRS\_Lin\_01564)

44 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

type RUN\_ONCE shall be configurable by the configuration parameter

**Note:** Since the function LinIf\_Init will set the NULL\_SCHEDULE it means that there

The LinIf\_MainFunction\_<LinIfChannel.ShortName> is the central processing

For LIN master nodes, the task of the function LinIf\_MainFunction\_<LinIfChannel.ShortName> is to poll the Schedule Table Manager, initiate frame transmission and receptions and interact with upper and

For LIN slave nodes, the task of the function LinIf\_MainFunction\_<LinIfChannel.ShortName> is to supervise different timings. It is up to the implementer to decide if the frame handling and interaction with upper and lower layers is handled on task level or inside the LIN interface callback functions.

The SchM will call the function LinIf\_MainFunction\_<LinIfChannel.ShortName> periodically with a period which is given by the configuration parameter

The network management described in this chapter is based on the ISO 17987 network management and shall be not mixed up with the AUTOSAR network

In addition to the wake-up request and the go-to-sleep command, the network management is extended with node management. The node management describes

The LIN Interface shall operate as a state-machine. Each physical channel which is

<span id="page-43-2"></span>more precisely than the ISO 17987 specifications how a node operates.

connected to the LIN Interface operates in a sub-state-machine.

**[SWS\_LinIf\_00039]** ⌈The LIN Interface shall have one state-machine.

LinIfResumePosition. ⌋ ()

**7.3 Main function**

LinIfMainFunctionPeriod.

**7.4.1 Node Management**

**7.4.1.1 LIN Interface state-machine**

<span id="page-43-1"></span>**7.4 Network management**

lower layers.

management.

<span id="page-43-0"></span>is always a latest requested schedule table.

function in the LIN Interface. It has to be called periodically.

45 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

specifications). AUTOSAR slave nodes are initialized in sleep mode.

The state-machine is depicted in [Figure 3](#page-45-0) (for master nodes) and [Figure 4](#page-46-1) (for slave

**[SWS\_LinIf\_00438]** ⌈The LIN Interface state-machine shall have the state

**[SWS\_LinIf\_00439]** ⌈The LIN Interface state-machine shall have the state

**[SWS\_LinIf\_00381]** ⌈When the LIN Interface's environment has called the function LinIf\_Init, the LIN Interface state-machine shall transit from LINIF\_UNINIT to

The sub-state-machine of the state LINIF\_INIT is depicted in [Figure 3](#page-45-0) (for master

**[SWS\_LinIf\_00290]** ⌈Each LIN channel shall have a separate channel state-

**[SWS\_LinIf\_00441]** ⌈The LIN channel sub-state-machine shall have the state

**Note:** In the LIN channel state LINIF\_CHANNEL\_OPERATIONAL the corresponding

**[SWS\_LinIf\_00189]** ⌈The LIN Interface shall receive/transmit LIN frame headers and responses only when the corresponding LIN channel is in the state

**[SWS\_LinIf\_00053]** ⌈In the state LINIF\_CHANNEL\_OPERATIONAL, the LIN Interface shall process the currently selected schedule table within the function LinIf\_MainFunction\_<LinIfChannel.ShortName>. This requirement is only applicable

**[SWS\_LinIf\_00507]** ⌈The LIN Interface shall transit from LINIF\_UNINIT to LINIF\_CHANNEL\_SLEEP without sending go-to-sleep command, when the function

Note: It is assumed that automatically external slave nodes will enter bus sleep mode earliest after 4s and latest 10s of bus inactivity (as specified in the ISO 17987

nodes). ⌋ ()

LINIF\_INIT. ⌋ ()

machine. ⌋ ()

LINIF\_UNINIT. ⌋ (SRS\_BSW\_00335)

LINIF\_INIT. ⌋ (SRS\_BSW\_00335)

**7.4.1.2 LIN channel sub-state-machine**

LINIF\_CHANNEL\_OPERATIONAL. ⌋ (SRS\_BSW\_00335)

LIN channel shall be initialized and operate normally.

nodes) and [Figure 4](#page-46-1) (for slave nodes).

LINIF\_CHANNEL\_OPERATIONAL. ⌋ ()

to LIN master nodes.⌋ ()

LinIf\_Init is called. ⌋ ()

46 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-45-0"></span>**Figure 3 – LIN Interface state-machine and LIN Interface channel sub-state-machine for LIN master nodes**

LinIf\_Wakeup

LINIF\_CHANNEL\_SLEEP

For each channel

**[SWS\_LinIf\_00442]** ⌈The LIN channel sub-state-machine shall have the state

**[SWS\_LinIf\_00478]** ⌈The LIN Interface shall transit from the channel state LINIF\_CHANNEL\_SLEEP to LINIF\_CHANNEL\_OPERATIONAL when wake up process was initiated by valid call of LinIf\_Wakeup for the corresponding channel.⌋ ()

**Note:** When entering or exiting the LIN channel state LINIF\_CHANNEL\_SLEEP, the LIN Interface shall not set the hardware interface or the µ-controller into a new power

**[SWS\_LinIf\_00043]** ⌈When a channel is in the LIN channel state LINIF\_CHANNEL\_SLEEP, the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall not initiate any traffic on the

Reset

LINIF\_UNINIT

LINIF\_INIT

LinIf\_Init

Lin\_GetStatus==LIN\_CH\_SLEEP

LINIF\_CHANNEL\_SLEEP. ⌋ (SRS\_BSW\_00335)

bus for the corresponding LIN channel. ⌋ ()

LINIF\_CHANNEL\_OPERATIONAL

LinIf\_GotoSleep

mode.

47 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The function LinIf\_GotoSleep initiates a transition into sleep mode on the selected channel/controller. The transition is carried out by transmitting a LIN diagnostic

Reset

LINIF\_UNINIT

LINIF\_INIT

LinIf\_Init

LinIf\_GotoSleep

LinIf\_Wakeup

<span id="page-46-1"></span>**Figure 4 – LIN Interface state-machine and LIN Interface channel sub-state-machine for LIN slave nodes**

The transition into sleep mode significantly differs between master and slave nodes.

The LIN master node sends a go-to-sleep command when requested by upper layer

The LIN slave node enters sleep mode either by reception of a go-to-sleep command

LINIF\_CHANNEL\_SLEEP

For each channel

LINIF\_CHANNEL\_OPERATIONAL

<span id="page-46-0"></span>**7.4.2 Go to sleep process**

or by detection of bus inactivity.

to set all slave nodes on the bus to sleep mode.

**7.4.2.1 Go to sleep process in master nodes**

This chapter is only applicable to LIN master nodes.

48 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

master request frame with its first data byte equal to 0 (zero). This is called the go-to-

<span id="page-47-0"></span>**[SWS\_LinIf\_00453]** ⌈When processing the go-to-sleep command and the channel is not in the state LINIF\_CHANNEL\_SLEEP, the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall call the function Lin\_GoToSleep instead of the scheduled frame latest when the next schedule entry

<span id="page-47-1"></span>**[SWS\_LinIf\_00597]** ⌈When processing the go-to-sleep command and the channel is in the state LINIF\_CHANNEL\_SLEEP, the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall call the function Lin\_GoToSleepInternal instead of the scheduled frame latest when the next schedule

Rational: This will prevent a wake-up of the attached LIN slaves due to the

This means that the function LinIf\_MainFunction\_<LinIfChannel.ShortName> can call the function Lin\_GoToSleep in the interval starting when the previous frame is finished until the next schedule entry is due. This is up to the implementer to decide.

**[SWS\_LinIf\_00712]** ⌈When the function Lin\_GoToSleep or Lin\_GotoSleepInternal is called, the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall clear the

**[SWS\_LinIf\_00455]** ⌈When processing the go-to-sleep command, the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall call the function Lin\_GetStatus of the LIN Driver module, after the delay of the sleep mode frame has passed. When the return code of the function Lin\_GetStatus is LIN\_CH\_SLEEP, the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall set the channel state of the affected channel to LINIF\_CHANNEL\_SLEEP. In this case, the go-to-sleep

**[SWS\_LinIf\_00454]** ⌈When processing the go-to-sleep command, the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall call the function Lin\_GetStatus of the LIN Driver module, after the delay of the sleep mode frame has passed. When the return code of the function Lin\_GetStatus is not LIN\_CH\_SLEEP, the go-to-sleep

**[SWS\_LinIf\_00557]** ⌈When the go-to-sleep command was sent successful or the function Lin\_GoToSleepInternal was called, the LIN Interface shall invoke the

function <User>\_GotoSleepConfirmation with the parameter TRUE. ⌋ ()

wakeup flag of selected channel. (see **[SWS\\_LinIf\\_00716](#page-104-1)**) ⌋ ()

command transmission has successfully been performed. ⌋ ()

sleep command in the ISO 17987 specifications.

transmission of the go-to-sleep command.

command transmission has failed. ⌋ ()

is due. ⌋ ()

entry is due. ⌋ ()

49 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-48-1"></span>**[SWS\_LinIf\_00755]** ⌈In case a bus idle timeout occurs, the sleep mode transition

**[SWS\_LinIf\_00558]** ⌈When the go-to-sleep command was not sent successful, the LIN Interface shall invoke the function <User>\_GotoSleepConfirmation with the

**[SWS\_LinIf\_00293]** ⌈When entering the LINIF\_CHANNEL\_SLEEP state during the go-to-sleep command process, the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall switch the current used

There are two distinct events in a slave that initiate the transition to sleep mode, the

<span id="page-48-0"></span>**[SWS\_LinIf\_00750]** ⌈ If the function LinIf\_RxIndication is called and the received frame is a MRF with the first data byte (NAD) equal to 0, a go-to-sleep command has

**[SWS\_LinIf\_00751]** ⌈The LIN Interface shall provide bus idle timeout observation (configuration parameter LinIfBusIdleTimeoutPeriod) for each channel in order to

**[SWS\_LinIf\_00752]** ⌈The LIN Interface shall start the bus idle timeout observation

**[SWS\_LinIf\_00753]** ⌈The LIN Interface shall stop the bus idle timeout observation

**[SWS\_LinIf\_00754]** ⌈The LIN Interface shall reload the running bus idle timer each time when LinIf\_HeaderIndication, LinIf\_RxIndication, LinIf\_TxConfirmation or

detect a sleep mode transition event caused by bus inactivity. ⌋ (SRS\_Lin\_01596)

reception of a go-to-sleep command and the occurrence of a bus idle timeout.

been received and the transition to sleep mode shall be executed. ⌋ ()

when the state LINIF\_CHANNEL\_OPERATIONAL is entered. ⌋ ()

when the state LINIF\_CHANNEL\_SLEEP is entered. ⌋ ()

LinIf\_LinErrorIndication with any error code is called. ⌋ ()

shall be executed. ⌋ (SRS\_Lin\_01596)

parameter FALSE. ⌋ ()

**7.4.2.2.2 Bus idle**

schedule table to the NULL\_SCHEDULE. ⌋ ()

**7.4.2.2 Go to sleep process in slave nodes**

**7.4.2.2.1 Reception of go-to-sleep command**

This chapter is only applicable to LIN slave nodes.

50 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00756]** ⌈In case of [SWS\\_LinIf\\_00750](#page-48-0) or [SWS\\_LinIf\\_00755,](#page-48-1) the LIN

<span id="page-49-0"></span>**[SWS\_LinIf\_00757]** ⌈When the function LinIf\_GotoSleep is called, the LIN Interface shall call the function Lin\_GotoSleepInternal directly (and not wait for next main

Rationale: The LIN driver must be in LIN\_CH\_SLEEP state to be able to receive a

**[SWS\_LinIf\_00758]** ⌈ After calling the function Lin\_GotoSleepInternal, the LIN

Interface shall clear the wakeup flag of selected channel. (see **[SWS\\_LinIf\\_00716](#page-104-1)**).⌋

**[SWS\_LinIf\_00759]** ⌈ After calling the function Lin\_GoToSleepInternal, the LIN Interface shall invoke the function <User>\_GotoSleepConfirmation with the

Note: LinIf\_GotoSleep may be called in the context of <User>\_GotoSleepIndication.

Interface shall invoke the function <User>\_GotoSleepIndication. ⌋ ()

**7.4.2.2.3 Sleep mode transition**

function call).⌋ ()

()

wakeup frame on bus.

parameter TRUE.⌋ ()

51 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

There are different possibilities to wake-up a LIN channel. Either the upper layer requests a wake-up through the LinIf\_Wakeup call or a bus wake-up is detected. If a bus wake-up is detected, LinIf\_Wakeup is also called when the upper layer enters the FULL\_COM mode after a successful validation through the function

**[SWS\_LinIf\_00496]** ⌈When the return code of the function LinIf\_Wakeup is E\_OK, the LIN Interface shall issue the function <User>\_WakeupConfirmation with the

**[SWS\_LinIf\_00670]** ⌈When the return code of the function LinIf\_Wakeup is E\_NOT\_OK, the LIN Interface shall issue the function <User>\_WakeupConfirmation

It may happen that the upper layer requests a wake-up, when the upper layer has requested the go-to-sleep command to be transmitted and while it is pending (from the go-to-sleep request until the status check of the frame). In this case, the following

**[SWS\_LinIf\_00459]** ⌈If the go-to-sleep command is requested and the upper layer requests a wake-up before the go-to-sleep command is executed, the LIN Interface shall neither send the pending go-to-sleep command nor a wake-up on the bus and shall maintain the LIN channel state LINIF\_CHANNEL\_OPERATIONAL. ⌋

<span id="page-50-1"></span>**[SWS\_LinIf\_00460]** ⌈When the LIN Interface has checked the go-to-sleep command during the transition to sleep, using the function Lin\_GetStatus of the LIN Driver module and the return code of this function is LIN\_CH\_SLEEP, the LIN Interface

**[SWS\_LinIf\_00699]** ⌈In case of **[SWS\\_LinIf\\_00460](#page-50-1)**, LIN Interface shall not invoke the

shall call the function Lin\_Wakeup to wake-up the channel again. ⌋ ()

function <User>\_GotoSleepConfirmation. ⌋ ()

<span id="page-50-0"></span>**7.4.3 Wake up process**

LinIf\_CheckWakeup.

parameter TRUE. ⌋ ()

shall apply:

(SRS\_Lin\_01560)

with the parameter FALSE. ⌋ ()

**7.4.3.1 Wake up process in master nodes**

This chapter is only applicable to LIN master nodes.

**7.4.3.1.1 Wakeup during sleep transition in master nodes**

52 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 5 – Wake up requested before confirmation of go-to-sleep command**

and the frame will start.

Here the LIN driver will confirm the transmission of the go-to-sleep command. Since the wake-up request is made before, the state LINIF\_CHANNEL\_OPERATIONAL will be

The Lin\_GoToSleep will be called here

Here a slave is transmitting the wake-up request.

Go-to-sleep command

LinIf\_GotoSleep is

called here.

maintained.

If the wakeup is requested by upper layer without previous bus wake-up, the wakeup process is started by transmitting the wakeup frame and is completed when the

**[SWS\_LinIf\_00761]** ⌈When the function LinIf\_HeaderIndication is called the first time after LinIf\_Wakeup was called with return code E\_OK, the LIN Interface shall issue

**[SWS\_LinIf\_00762]** ⌈ Before returning code E\_NOT\_OK from the function LinIf\_Wakeup, the LIN Interface shall call the function <User>\_WakeupConfirmation

Note: When LinIf\_Wakeup returns E\_OK but the LIN master node does not start scheduling LIN headers afterwards, the bus was not woken up successfully. In this case, <User>\_WakeupConfirmation is not called causing a timeout in the LIN State

master node starts scheduling (i.e. the first LIN header is received).

the function <User>\_WakeupConfirmation with the parameter TRUE.⌋ ()

**7.4.3.2 Wake up process in slave nodes**

LinIf\_MainFunction \_<LinIfChannel.Sh ortName> calls

Bus activity

with the parameter FALSE.⌋()

Manager.

This chapter is only applicable to LIN slave nodes.

**7.4.3.2.1 Wakeup during sleep transition in slave nodes**

AUTOSAR CP R22-11

time

53 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Note: The configuration needs to ensure that LinIf is the only user that has write-

This chapter is only applicable to LIN slave nodes.

function Lin\_Wakeup to wake-up the channel again.⌋()

<span id="page-52-0"></span>**7.5 Status Management**

monitor successful transfers.

**7.5.1 Response\_error signal (Slave only)**

communication status to the LIN cluster.

access to the response\_error signal.

This chapter is only applicable to LIN slave nodes.

shall apply:

different.

It may happen that the upper layer requests a wake-up during sleep mode transition, after Lin\_GotoSleepInternal has been called and before the sleep mode is entered and the function <User>\_GotoSleepConfirmation is called. In this case, the following

**[SWS\_LinIf\_00760]** ⌈When the LIN Interface has started the sleep mode transition and the upper layer requests a wake-up before the sleep mode transition is completed, the LIN Interface shall not invoke the function <User>\_GotoSleepConfirmation and restart the wakeup process by calling the

The LIN Interface has to be able to report communication errors on the bus in the same manner as the ISO 17987 specifications describe. However, the reporting is

There is an internal reporting within the own node (by using the API call l\_ifc\_read\_status defined in the ISO 17987 specifications) that sets the Error\_in\_response (not to be confused with the slave signal Response\_Error) and the Succesful\_transfer bits. The strategy here is only to report errors and not to

The conditions for the Error\_in\_response will be set in the LIN Interface in the same way as described in the ISO 17987 specifications but not reported in the same way. How the Error\_in\_reponse is handled is described in chapters [7.1.2.1.3](#page-31-1) and [7.1.3.1.2](#page-36-1)

The response\_error signal is a one bit scalar signal that is published by each slave to the master node in one of its transmitted unconditional frames. It is used to report the

**[SWS\_LinIf\_00763]** ⌈The LIN Interface shall provide the autonomous handling of the

<span id="page-52-1"></span>for master nodes respectively [7.1.2.2.2](#page-34-1) and [7.1.3.2.2](#page-38-1) for slave nodes.

response\_error signal on each slave channel.⌋ (SRS\_Lin\_01595)

54 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The idea here is to store the Node Configuration services in the configuration.

The ISO 17987 specifications specify two ways for the LIN master to configure

By using the ISO 17987 API and by using the services directly in the Schedule

<span id="page-53-2"></span>**[SWS\_LinIf\_00764]** ⌈The LIN Interface shall call the function Com\_SendSignal to

The conditions under which to set the response\_error signal are defined in

The condition under which to clear the response\_error signal is defined in

**[SWS\_LinIf\_00765]** ⌈Each time the response\_error signal value has changed, the LIN Interface shall call the function <User\_ResponseErrorSignalChanged> with the

<span id="page-53-3"></span>**[SWS\_LinIf\_00766]** ⌈The support of function <User\_ResponseErrorSignalChanged> is optional and enabled at pre-compile time by the configuration parameter

Note that node configuration here means the configuration described in the ISO

The Node Configuration in the ISO17987-3 specification is about configuring a slave to be able to operate in a LIN cluster and make the LIN cluster collision free (in terms

The Diagnostic Transport Layer and the Node Configuration in ISO 17987 specifications share the MRF and SRF. This will not be a conflict in master nodes since the Node Configuration is using the fixed frame types. For slave nodes, the received MRF and SRF must be evaluated and dispatched to the responsible user,

17987 specifications and has nothing to do with the AUTOSAR configuration.

update the value of the response\_error signal.⌋ (SRS\_Lin\_01595)

[SWS\\_LinIf\\_00736](#page-34-2) and [SWS\\_LinIf\\_00744.](#page-39-1)

current value of the response\_error signal.⌋ ()

LinIfResponseErrorSignalChangedCallout. ⌋()

of configured NAD and frame ID's).

slaves:

Table.

<span id="page-53-0"></span>**7.6 Diagnostics and Node configuration**

either Transport Layer or Node Configuration handler.

This chapter is only applicable to LIN master nodes.

By using the defined Node Configuration API.

Therefore, only the Schedule Table approach is used.

<span id="page-53-1"></span>**7.6.1 Node configuration in master nodes**

[SWS\\_LinIf\\_00747.](#page-39-2)

55 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00479]** ⌈The LIN Interface shall process the fixed MRF entries without

**[SWS\_LinIf\_00401]** ⌈The LIN Interface shall only do the Node Configuration (defined in the ISO 17987 specifications) by using services directly in the Schedule Table. ⌋

The LIN Interface provides node configuration services as specified in the ISO 17987 specifications. The node configuration mechanism uses the same LIN frame structure as the LIN TP. The Node Configuration will only use Single Frames (SF) for

**[SWS\_LinIf\_00309]** ⌈The LIN Interface shall support the Node Configuration requests "Assign Frame ID" (defined in the LIN 2.0 specification), "Assign Frame ID range" (defined in the ISO 17987 specifications), "Unassign Frame ID" (defined in the LIN 2.0 specification) and "Save Configuration" (defined in the ISO 17987

**[SWS\_LinIf\_00409]** ⌈The LIN Interface shall support the FreeFormat (defined in the

The response of the FreeFormat is not defined within the ISO 17987 specifications.

**[SWS\_LinIf\_00310]** ⌈The support for the Node Configuration request "Assign NAD" (defined in the ISO 17987-3 specifications) shall be pre-compile time configurable On/Off by the configuration parameter LinIfNcOptionalRequestSupported. ⌋

Note: The LIN Interface does not support the Node Configuration request DataDump, as the ISO 17987 specifications state that the Data Dump request shall not be used

The ISO 17987 specifications allow Node Configuration in schedule tables. This decouples the application from this functionality. Therefore, it is possible to store this

A number of fixed MRFs are defined in the ISO 17987 specifications.

Therefore, a response from a slave cannot be processed.

**7.6.1.2 Node Configuration in Schedule Table**

(SRS\_Lin\_01590)

transportation.

specifications). ⌋ ()

(SRS\_BSW\_00171)

in operational clusters.

functionality in the configuration.

the interaction with an upper layer. ⌋ ()

ISO 17987 specifications). ⌋ ()

**7.6.1.1 Node Configuration services**

56 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The LIN Interface uses the Node Model defined in the ISO17987-3 specification that

The LIN Interface manages the currently configured NAD and PIDs of the slave

The slave node shall have a valid configuration after reset in order to be addressed

by node configuration services and to be able to process relevant frames.

**[SWS\_LinIf\_00709]** ⌈The LIN Interface shall not send the SRF header when the

It is possible to put a SRF in the schedule table after a node configuration command. A slave may answer to a node configuration command as defined in the ISO 17987

**[SWS\_LinIf\_00404]** ⌈The LIN Interface shall take no action if it has put a SRF in the schedule table after a node configuration command and if the answer of the slave is

The response from the slave is not optional for the node configuration requests according to the ISO 17987 specifications. However, if the SRF header is scheduled after a node configuration request, it is considered that a response is expected.

**[SWS\_LinIf\_00405]** ⌈The LIN Interface shall report the runtime error code LINIF\_E\_NC\_NO\_RESPONSE to the Default Error Tracer, if it has put a SRF in the schedule table after a node configuration command and if there's no response from any slaves (timed out). The error shall always be reported, even if the previous

Note: The LIN Interface will not report the runtime error code LINIF\_E\_NC\_NO\_RESPONSE, if there's any slave response (regardless of its

Note that there is no negative answer for node configuration requests defined in the ISO 17987 specifications. Only the function Read-by-Identifier supports a negative answer. As this function is not supported within the LIN Interface, there are no

configuration command was not transmitted successfully. ⌋ ()

<span id="page-55-0"></span>negative responses to process for the LIN Interface.

This chapter is only applicable to LIN slave nodes.

describes where the configuration is stored for slave nodes.

**7.6.2 Node configuration in slave nodes**

transmission of a fixed MRF failed. ⌋ ()

Therefore, the following shall apply:

specifications.

positive. ⌋ ()

contents, e.g. RSID).

**7.6.2.1 Node Model**

node.

57 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00767]** ⌈The LIN Interface shall initialize the initial NAD and configured NAD of the slave node from the configuration data (configuration parameters

Note: The initial NAD is statically configured, i.e. does not change during runtime and is used for "Assign NAD" requests. The configured NAD might change after initialization, either by an "Assign NAD" request or by upper layer, and is used for

**[SWS\_LinIf\_00768]** ⌈The LIN Interface shall initialize the configured PIDs of the slave node from the configuration data (configuration parameters LinIfFrameId) in

Note: The current configuration of the node can be updated by upper layer using LinIf\_SetConfiguredNAD and LinIf\_SetPIDTable (e.g. with data loaded from nonvolatile memory) or by the LIN master node using node configuration commands.

**[SWS\_LinIf\_00769]** ⌈ The LIN Interface shall provide the LIN product identification (as described in the ISO17987-3 specification) consisting of supplier ID, function ID and variant ID (configuration parameters LinIfSupplierId, LinIfFunctionId and

The LIN Interface provides node configuration services as specified in the ISO17987- 3 specification. The node configuration mechanism uses the same LIN frame structure as the LIN TP. The Node Configuration will only use Single Frames (SF) for

**[SWS\_LinIf\_00810]** ⌈The LIN Interface shall support the "Assign NAD" (SID 0xB0, defined in the ISO17987-3 specification). The support is optional and pre-compile time configurable On/Off by the configuration parameter

**[SWS\_LinIf\_00811]** ⌈The LIN Interface shall support the "Assign Frame ID range"

**[SWS\_LinIf\_00812]** ⌈The LIN Interface shall support the "Save Configuration" (SID 0xB6, defined in the ISO17987-3 specification). The support is optional and enabled at pre-compile time by the configuration parameter LinIfSaveConfigurationCallout.⌋()

**[SWS\_LinIf\_00813]** ⌈The LIN Interface shall support the "Read by Identifier" with identifier 0 (LIN Product Identification) (SID 0xB2, defined in the ISO17987-3

(SID 0xB7, defined in the ISO17987-3 specification).⌋(SRS\_Lin\_01594)

node configuration services (other than "Assign NAD") and transport protocol.

LinIfInitialNAD and LinIfConfiguredNAD) in function LinIf\_Init.⌋()

function LinIf\_Init. ⌋()

LinIfVariantId).⌋()

transportation.

**7.6.2.2 Node Configuration services**

specification).⌋(SRS\_Lin\_01594)

LinIfNcOptionalRequestSupported. ⌋(SRS\_Lin\_01594)

58 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00840]** ⌈ The LIN Interface shall support the "Read by Identifier" with

Note: Node configuration services that are not directly supported by LIN Interface are forwarded over Transport Layer to upper layer and can be implemented by

The diagnostic communication frames (MRF and SRF) are shared by the two

A priority mechanism is used to dispatch the received diagnostic communication frames to the correct diagnostic user, in which the Node configuration is treated with

The LIN Interface dispatches each MRF at first to the Node configuration handler, afterwards to the Transport Protocol. Note that ISO17987-2, clause 7.6.4

Similar, each received SRF header is at first passed to the Node configuration handler to transmit a pending response. If no node configuration response waits to

**[SWS\_LinIf\_00771]** ⌈The LIN Interface shall evaluate the NAD, PCI and SID of a

**[SWS\_LinIf\_00772]** ⌈If a received MRF contains a valid node configuration request addressing the own slave node, the LIN interface shall accept the node configuration

**[SWS\_LinIf\_00773]** ⌈ If a received MRF does not contain a node configuration request but addresses the own slave node, the LIN interface shall forward the MRF

**[SWS\_LinIf\_00774]** ⌈If the received MRF does not address the own slave node, the

LIN interface shall inform the node configuration handler and the Transport Layer. ⌋() Rationale: Any pending request must be aborted if a request addressing another slave node is detected. Of course, the request will not be handled by either

(Unexpected arrival of N\_PDU) applies for both diagnostic users.

be transmitted, the SRF is forwarded to Transport Layer.

request and inform the Transport layer about the request.⌋()

identifier 2 (Bit timing test) (SID 0xB2, defined in the ISO17987-3 specification).⌋()

integration code.

received MRF.⌋()

to the Transport layer.⌋()

diagnostic user.

**7.6.2.3 Diagnostic Frame Dispatcher**

diagnostic users in the LIN Interface: Node Configuration Handler

higher priority than the Transport Protocol.

Transport Layer

59 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00775]** ⌈If the header of a SRF is received and the response of a node configuration command is pending for transmission, the response of the SRF shall be

**[SWS\_LinIf\_00776]** ⌈ If the header of a SRF is received and no node configuration command response is pending for transmission, the SRF header shall be forwarded

**[SWS\_LinIf\_00837]** ⌈If the function LinIf\_LinErrorIndication is called and a MRF or SRF response is expected, the LIN interface shall inform the node configuration

The Node configuration handler implements the functionality to evaluate, process

A "valid node configuration request" is a MRF with NAD addressing the slave node (initial or broadcast/wildcard NAD for "Assign NAD" request, configured or broadcast/wildcard NAD for the other supported services), PCI as defined in the ISO17987-3 specification and a SID value of a supported node configuration service.

**[SWS\_LinIf\_00778]** ⌈ The LIN Interface shall support wildcards for Function Id, Supplier Id and NAD in node configuration requests (as defined in the ISO17987-3

**[SWS\_LinIf\_00780]** ⌈ If a positive response needs to be sent for a node configuration request, the LIN Interface shall transmit this response to the next

**[SWS\_LinIf\_00779]** ⌈ If a valid "Assign NAD" request is received, the LIN Interface shall update its configured NAD value with the new NAD of the request and shall provide a positive response when a SRF header is transmitted by the master node.⌋

**[SWS\_LinIf\_00781]** ⌈ If a valid "Assign Frame ID range" request is received, the LIN Interface shall update its PID configuration with the PIDs of the request (as defined in the ISO17987-3 specification) and provide a positive response when a SRF header is

handler and the Transport Layer about the detected communication error.⌋()

and respond to node configuration requests supported by the LIN Interface.

transmitted by the node configuration handler.⌋()

to the Transport layer.⌋()

specification).⌋()

()

scheduled SRF header.⌋()

transmitted by the master node.⌋()

**7.6.2.4 Node Configuration Handler**

60 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-59-0"></span>**[SWS\_LinIf\_00809]** ⌈It shall not be possible to change the PIDs of frames with

**[SWS\_LinIf\_00782]** ⌈If a valid "Save Configuration" request is received, the LIN Interface shall call the function <User\_SaveConfigurationRequest>. Depending on the return value of this callout function, either a positive response or no response

**[SWS\_LinIf\_00783]** ⌈ If a valid "Read by Identifier" request with identifier 0 is received, the LIN interface shall provide a positive response to be transmitted for

**[SWS\_LinIf\_00841]** ⌈ If a valid "Read by Identifier" request with identifier 2 is received, the LIN interface shall provide a negative response to be transmitted for

**[SWS\_LinIf\_00784]** ⌈The LIN Interface shall provide the N\_As timeout observation (configuration parameter LinIfNasTimeout) for node configuration in order to abort a

**[SWS\_LinIf\_00785]** ⌈The LIN Interface shall start the N\_As timer after reception of a valid node configuration request and stop the timer if a pending node configuration

**[SWS\_LinIf\_00786]** ⌈ In case of N\_As timeout occurrence the LIN Interface shall

**[SWS\_LinIf\_00787]** ⌈If a MRF with an unknown NAD is received, the LIN interface

**[SWS\_LinIf\_00788]** ⌈ If node configuration request is received with the functional

**[SWS\_LinIf\_00871]** ⌈ If a MRF with the functional NAD (0x7E) is received while a

node configuration response is pending, the LIN interface shall ignore the request. ⌋()

shall reject the request and abort a pending node configuration response.⌋()

next received SRF header (as defined in the ISO17987-3 specification).⌋()

next received SRF header (as defined in the ISO17987-3 specification).⌋()

identifier 0x3C and 0x3D (MRF and SRF). ⌋()

shall be provided.⌋()

**7.6.2.4.1 Node Configuration error**

pending response if no SRF header is received.⌋()

response has been transmitted successfully.⌋()

abort the pending node configuration response.⌋()

NAD (0x7E), the LIN interface shall ignore the request. ⌋()

61 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00789]** ⌈If a valid node configuration request is received while a node configuration response is pending, the LIN Interface shall abort the node

**[SWS\_LinIf\_00790]** ⌈ If a node configuration request with an invalid or unknown PCI

**[SWS\_LinIf\_00791]** ⌈If a node configuration response is pending and new MRF is received with an error in the response (indicated by LinIf\_LinErrorIndication), the LIN

In the ISO 17987 specifications, the Transport Protocol (TP) is optional to implement.

It is only relevant to support the Diagnostic Transport Layer in the LIN Interface (and this is what is called the LIN TP). The Signal Based diagnostics has no meaning since signals are not defined here. The User Defined diagnostics shall not be used

**[SWS\_LinIf\_00313]** ⌈The LIN Interface shall support the Diagnostic Transport Layer (defined in the ISO 17987 specifications) without the contained Diagnostic API which

The support of the LIN TP shall be configurable on/off to make the LIN Interface

**[SWS\_LinIf\_00387]** ⌈The support for the LIN TP shall be pre-compile time configurable by the configuration parameter LinIfTpSupported. ⌋ (SRS\_BSW\_00171)

It is possible that the LIN Interface has more than one channel (connected to more

**[SWS\_LinIf\_00314]** ⌈The LIN Interface shall support the transfer of a LIN TP message on each separate channel and they shall be independent of each other. ⌋

since all Diagnostic communication shall use the Diagnostic Transport Layer.

configuration response and accept the new request.⌋()

type is received, the LIN Interface shall ignore this LIN frame.⌋()

Interface shall keep the pending node configuration response.⌋()

<span id="page-60-0"></span>**7.6.3 Diagnostics – Transport Protocol**

There are three types of diagnostics defined:

represents the LIN TP. ⌋ (SRS\_Lin\_01579)

smaller when LIN TP is not used.

than one LIN cluster).

(SRS\_Lin\_01574)

 Signal Based diagnostics User Defined diagnostics Diagnostic Transport Layer

62 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

This ensures that the interrupted transmission or reception of a physical TP message

The designer of the schedule tables has to include master request and slave

The LIN TP is used to transport diagnostic service requests and responses. Functional diagnostic requests are possible in parallel to physical requests or

**[SWS\_LinIf\_00062]** ⌈LIN Interface shall support physical (only half-duplex) and functional TP connections on one channel at the same time, while only one physical

<span id="page-61-0"></span>**[SWS\_LinIf\_00646]** ⌈If the configuration parameter LinTpScheduleChangeDiag is TRUE, a schedule table change to the diagnostic or applicative schedule by calling

<span id="page-61-4"></span>**[SWS\_LinIf\_00641]** ⌈When the transmission of a physical or functional request is requested by the function LinTp\_Transmit, the LIN Interface shall request a schedule table change to the diagnostic request schedule by calling the function

BswM\_LinTp\_RequestMode with the parameter LINTP\_DIAG\_REQUEST. ⌋ ()

Note that the P2 timer is not restarted for the transmission of a functional request.

<span id="page-61-1"></span>**[SWS\_LinIf\_00642]** ⌈When the transmission of physical request is completed, the LIN Interface shall request a schedule table change to the diagnostic response schedule by calling the function BswM\_LinTp\_RequestMode with the parameter

<span id="page-61-2"></span>**[SWS\_LinIf\_00643]** ⌈When the transmission of physical response is completed, the LIN Interface shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter

<span id="page-61-3"></span>**[SWS\_LinIf\_00707]** ⌈When the transmission of functional request is completed, the LIN Interface shall request a schedule table change to the previous schedule (applicative, diagnostic request or diagnostic response schedule) by calling the

TP connection can be active at a time. ⌋ (SRS\_Lin\_01534, SRS\_Lin\_01592)

response frames. Otherwise, LIN TP transfer stalls.

**7.6.3.1 Schedule requests in master nodes**

LINTP\_DIAG\_RESPONSE. ⌋ ()

LINTP\_APPLICATIVE\_SCHEDULE. ⌋ ()

function BswM\_LinTp\_RequestMode. ⌋ ()

is continued afterwards.

This chapter is only applicable to LIN master nodes.

the function BswM\_LinTp\_RequestMode is done. ⌋ ()

responses.

63 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00708]** ⌈If the transmission for a further physical request is triggered by the function LinTp\_Transmit while the LIN Interface waits for a physical response or receives a physical response, LIN Interface shall terminate the current TP handling (reception, N\_Cr timeout supervision or P2 timeout supervision) and accept the new

LINTP\_UNINIT

LINTP\_INIT

LinTp\_Shutdown LinTp\_Init

LINTP\_CHANNEL\_IDLE

LINTP\_CHANNEL\_BUSY

**Figure 6 – LIN Transport Protocol state-machine**

<span id="page-62-0"></span>**[SWS\_LinIf\_00315]** ⌈Each channel of the LIN Interface shall have one instance of

**[SWS\_LinIf\_00316]** ⌈The LIN TP state-machine shall have the state LINTP\_UNINIT.

the LIN TP state-machine which is called LIN TP channel state-machine. ⌋ ()

LIN TP message start

LIN TP message end

The following [Figure 6](#page-62-0) shows the state-machine of the LIN TP.

physical request. ⌋ ()

**7.6.3.2 State-machine**

⌋ (SRS\_BSW\_00335)

64 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Since all frames must follow the schedule table, also LIN TP messages must do this.

The LIN master use the MRF to transmit diagnostic data, while the LIN slave use the

All LIN TP messages are using the MRF and SRF for transportation.

LIN response of the SRF to transmit diagnostic data.

**[SWS\_LinIf\_00483]** ⌈The LIN Interface shall set the LIN TP state to LINTP\_UNINIT

**[SWS\_LinIf\_00319]** ⌈The LIN TP state-machine shall have the state LINTP\_INIT. ⌋

**[SWS\_LinIf\_00412]** ⌈The LIN TP state-machine shall have the sub-state-machines of the state LINTP\_INIT for each channel, that track the state of channel separately.

**[SWS\_LinIf\_00450]** ⌈The sub-state-machine of the state LINTP\_INIT shall have the

**[SWS\_LinIf\_00710]** ⌈The LIN Interface shall set the sub-state of a channel to LINTP\_CHANNEL\_IDLE when the LIN TP state-machine is set to the state

**[SWS\_LinIf\_00321]** ⌈The LIN Interface shall start only a transmission of a TP

**[SWS\_LinIf\_00322]** ⌈The sub-state-machine of the state LINTP\_INIT shall have the

**[SWS\_LinIf\_00323]** ⌈The LIN Interface shall set the sub-state of a channel to LINTP\_CHANNEL\_BUSY when it has received a FF or a SF on the channel and it has detected it as a TP message (i.e. not conflicting with a configuration response

**[SWS\_LinIf\_00414]** ⌈The LIN Interface shall set the sub-state of a channel to LINTP\_CHANNEL\_IDLE when it has successfully terminated the transmission or

**[SWS\_LinIf\_00688]** ⌈The LIN Interface shall set the sub-state of a channel to LINTP\_CHANNEL\_IDLE when it has detected an unrecoverable error on this

from a LIN slave node or a configuration request from a LIN master node). ⌋ ()

message if the channel is in the sub-state LINTP\_CHANNEL\_IDLE. ⌋ ()

for all corresponding channels after a reset. ⌋ ()

(SRS\_BSW\_00335)

LINTP\_INIT. ⌋ ()

channel. ⌋ ()

state LINTP\_CHANNEL\_IDLE. ⌋ ()

state LINTP\_CHANNEL\_BUSY. ⌋ ()

reception of a LIN TP message. ⌋ ()

**7.6.3.3 LIN TP transmission**

⌋ ()

65 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00073]** ⌈If the function PduR\_LinTpCopyTxData reports BUFREQ\_E\_NOT\_OK, the LIN Interface shall abort the transmission and notify the upper layer by calling the function PduR\_LinTpTxConfirmation with the result

**[SWS\_LinIf\_00671]** ⌈After a transmission request from the upper layer, the LIN Interface shall call the function PduR\_LinTpCopyTxData with the PduInfo pointer containing data buffer (SduDataPtr) and data length (SduLength) for each segment that is sent. The data length is 5 bytes (including SID) for FF, up to 6 bytes for SF

**[SWS\_LinIf\_00329]** ⌈If the function PduR\_LinTpCopyTxData returns BUFREQ\_E\_BUSY, a LIN master node shall not send the next MRF and a LIN slave

**[SWS\_LinIf\_00330]** ⌈If the function PduR\_LinTpCopyTxData returns BUFREQ\_E\_BUSY, the LIN Interface shall retry to copy the data via the function PduR\_LinTpCopyTxData. For a master node, the LIN Interface shall retry to copy the data during the next processing of the MainFunction until the transmit data is provided. For a slave node, the LIN Interface shall retry to copy the data after reception of a SRF header until the transmit data is provided. For the number of

**[SWS\_LinIf\_00672]** ⌈When the function PduR\_LinTpCopyTxData returns BUFREQ\_OK, a LIN master node shall resume the transmission of the MRF and a

**[SWS\_LinIf\_00068]** ⌈When the LIN Interface has transmitted a SF or the last CF as MRF (LIN master) or SRF response (LIN slave) successfully, it shall notify the upper

**[SWS\_LinIf\_00705]** ⌈When calling PduR\_LinTpCopyTxData, the LIN Interface shall

layer by calling the function PduR\_LinTpTxConfirmation with the result E\_OK. ⌋ ()

LIN slave node shall resume the response transmission to SRF header. ⌋ ()

The LIN Interface does not support retransmission of corrupted data.

**7.6.3.4.1 Transmission error handling common for master and slave nodes**

always set the parameter retry to NULL. ⌋ ()

**7.6.3.4.2 Transmission error handling for master nodes**

**7.6.3.4 LIN TP transmission error**

E\_NOT\_OK. ⌋ ()

and 6 bytes for CF (or less in case of the last CF). ⌋ ()

The upper layer copies the transmit data to the PduInfo.

node shall not send a response to the next SRF header. ⌋ ()

retries, refer to the configuration parameter LinTpMaxBufReq. ⌋ ()

66 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00662]** ⌈In case of N\_Cs timeout occurrence the LIN Interface shall abort the transmission and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter

This chapter is only applicable to LIN master nodes.

(see **[SWS\\_LinIf\\_00646](#page-61-0)**). ⌋ ()

successful. ⌋ ()

(SRS\_Lin\_01564)

MRF (next CF). ⌋ ()

(N\_Cs+N\_As) < 0.9\*N\_Cr timeout) ⌋ ()

**[SWS\_LinIf\_00069]** ⌈If a LIN error on the MRF occurs (the return code of the function Lin\_GetStatus is LIN\_TX\_HEADER\_ERROR or LIN\_TX\_ERROR), the LIN Interface shall abort the transmission and notify the upper layer by calling the

**[SWS\_LinIf\_00673]** ⌈When the LIN Interface has aborted the transmission, it shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE

**[SWS\_LinIf\_00656]** ⌈The LIN Interface shall provide the N\_As timeout observation (configuration parameter LinTpNas) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the transmission for MRF is not

**[SWS\_LinIf\_00657]** ⌈The LIN Interface shall start the N\_As timer after invocation of the function Lin\_SendFrame for MRF (FF or CF) and stop after receiving LIN driver

**[SWS\_LinIf\_00658]** ⌈In case of N\_As timeout occurrence the LIN Interface shall abort the transmission and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-61-0)**). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function PduR\_LinTpTxConfirmation with the result E\_NOT\_OK.⌋

**[SWS\_LinIf\_00660]** ⌈The LIN Interface shall provide the N\_Cs timeout observation (configuration parameter LinTpNcs) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the transmission for MRF is not successful. (The ISO 17987 specifications define the following requirement:

**[SWS\_LinIf\_00661]** ⌈The LIN Interface shall start the N\_Cs timer after receiving LIN driver status as LIN\_TX\_OK for MRF (FF or CF except last CF) by calling the function Lin\_GetStatus and stop after invocation of the function Lin\_SendFrame for

status as LIN\_TX\_OK for MRF by calling the function Lin\_GetStatus. ⌋ ()

function PduR\_LinTpTxConfirmation with the result E\_NOT\_OK. ⌋ ()

67 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00802]** ⌈The LIN Interface shall provide the N\_Cs timeout observation (configuration parameter LinTpNcs) in order to abort an active transmission if no

LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-61-0)**). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function PduR\_LinTpTxConfirmation with the result E\_NOT\_OK.⌋

**[SWS\_LinIf\_00796]** ⌈ If a LIN error on the SRF response occurs (LinIf\_LinErrorIndication is called after reception of a SRF header), the LIN Interface shall abort the transmission and notify the upper layer by calling the function

**[SWS\_LinIf\_00797]** ⌈If the start of a new physical request (SF or FF) is received while transmission of a previously triggered physical request is ongoing, the LIN Interface shall abort the ongoing transmission. If the NAD matches the configured NAD of the slave node or the broadcast NAD, the LIN Interface shall accept the new

**[SWS\_LinIf\_00798]** ⌈ If a functional request is received while transmission of a previously triggered physical request is ongoing, the LIN Interface shall ignore the

**[SWS\_LinIf\_00799]** ⌈The LIN Interface shall provide the N\_As timeout observation (configuration parameter LinTpNas) in order to abort a requested transmission if no

**[SWS\_LinIf\_00800]** ⌈The LIN Interface shall start the N\_As timer for a SF or FF after invocation of the function LinTp\_Transmit with return value E\_OK and for a CF after the LIN driver indicates the reception of a SRF header with invocation of callback function LinIf\_HeaderIndication and shall stop the N\_As timer after the LIN driver confirms the response transmission for a SRF header with invocation of callback

**[SWS\_LinIf\_00801]** ⌈In case of N\_As timeout occurrence the LIN Interface shall abort the transmission and notify the upper layer by calling the function

PduR\_LinTpTxConfirmation with the result E\_NOT\_OK.⌋()

(SRS\_Lin\_01564)

physical request.⌋()

functional request.⌋()

SRF header is received.⌋()

function LinIf\_TxConfirmation.⌋()

further SRF header is received.⌋()

**7.6.3.4.3 Transmission error handling for slave nodes**

PduR\_LinTpTxConfirmation with the result E\_NOT\_OK. ⌋()

This chapter is only applicable to LIN slave nodes.

68 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The output pointer parameter provides the LIN Interface with available receive buffer

Note: ISO17987-2 specification defines the following requirement: (N\_Cs+N\_As) <

**[SWS\_LinIf\_00803]** ⌈The LIN Interface shall start the N\_Cs timer after the LIN driver confirms the response transmission for a SRF header with invocation of callback function LinIf\_TxConfirmation and stop after the LIN driver indicates the reception of

The LIN master node receives the TP message from the slaves in one or several

The LIN slave node receives the TP message from the master in in one or several

Since the LIN Interface does not know when an external node is starting a TP message that the LIN Interface shall receive, it must have the possibility to store part

**[SWS\_LinIf\_00075]** ⌈The LIN Interface shall call the function PduR\_LinTpStartOfReception with a PduInfo pointer and TpSduLength when the start of a TP message reception is indicated by the reception of a FF or a SF. PduInfo is pointer to the buffer containing the received data (SduDataPtr) and data length (SduLength). The data length (including SID) is 5 bytes for FF and up to 6

The output pointer parameter provides the LIN Interface with currently available

**[SWS\_LinIf\_00076]** ⌈The LIN Interface shall convert the received NAD from the

**[SWS\_LinIf\_00674]** ⌈ After reception of each frame of a TP message (SF, FF and CF), the LIN Interface shall call the function PduR\_LinTpCopyRxData with a PduInfo pointer containing received data (SduDataPtr) and data length (SduLength). The data length is 5 bytes (including SID) for FF, up to 6 bytes for SF and 6 bytes for CF (or

transmitting LIN node to an N-SDU Id that the upper layer understands. ⌋ ()

a SRF header with invocation of callback function LinIf\_HeaderIndication. ⌋()

The LIN Interface shall be prepared to receive TP messages anytime.

SRFs. The first SRF in the TP message will always be a FF or a SF.

MRFs. The first MRF in the TP message will always be a FF or a SF.

bytes for SF. TpSduLength is the total length of the Sdu. ⌋ ()

0.9\*N\_Cr timeout

**7.6.3.5 LIN TP reception**

of the TP message.

receive buffer size.

less in case of the last CF). ⌋ ()

size after data have been copied.

69 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-68-1"></span>**[SWS\_LinIf\_00679]** ⌈If the function PduR\_LinTpCopyRxData returns BUFREQ\_OK with a smaller available buffer size than needed for the next CF, the LIN Interface

**[SWS\_LinIf\_00078]** ⌈When the LIN Interface has received the SF or the last CF of a TP message successfully, it shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-61-0)**). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function PduR\_LinTpRxIndication with the result E\_OK. ⌋

The function PduR\_LinTpStartOfReception and PduR\_LinTpCopyRxData may

**[SWS\_LinIf\_00676]** ⌈If the function PduR\_LinTpStartOfReception returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL, the LIN Interface shall abort the

**[SWS\_LinIf\_00701]** ⌈If the function PduR\_LinTpStartOfReception returns BUFREQ\_OK with a smaller available buffer size than needed for the data received in the first frame of a TP message (SF or FF), the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication

<span id="page-68-0"></span>**[SWS\_LinIf\_00792]** ⌈ If the function PduR\_LinTpCopyRxData returns BUFREQ\_E\_NOT\_OK, the LIN Interface shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the

**[SWS\_LinIf\_00879]** ⌈ If the function PduR\_LinTpCopyRxData returns BUFREQ\_E\_NOT\_OK, the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication with the result E\_NOT\_OK, after successful completion or failure (e.g., since some other schedule table change is currently going on) of required schedule table switch (see

parameter LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-61-0)**). ⌋()

**[SWS\\_LinIf\\_00646](#page-61-0)** and **[\[SWS\\_LinIf\\_00792\]](#page-68-0)**).⌋ (SRS\_Lin\_01564)

shall suspend the transmission of LIN headers for next SRF (CF) ⌋ ()

**7.6.3.6.1 Unavailability of receive buffer common for master and slave nodes**

(SRS\_Lin\_01564)

**7.6.3.6 Unavailability of receive buffer**

indicate that the required buffer is not available.

The LIN Interface handles this case differently.

reception without any further calls to PduR. ⌋ ()

**7.6.3.6.2 Unavailability of receive buffer for master nodes**

with result E\_NOT\_OK. ⌋ ()

70 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00079]** ⌈In case an incorrect sequence number is received, the LIN

Interface shall stop the current LIN TP message reception. ⌋ (SRS\_Lin\_01544)

**7.6.3.7.1 LIN TP reception error common for master and slave nodes**

<span id="page-69-0"></span>**[SWS\_LinIf\_00086]** ⌈In case of **[SWS\\_LinIf\\_00679](#page-68-1)**, the LIN Interface shall call the function PduR\_LinTpCopyRxData with a data length (SduLength) 0 (zero) again during the next processing of the MainFunction until the available buffer size is big

**[SWS\_LinIf\_00680]** ⌈In case of **[SWS\\_LinIf\\_00086](#page-69-0)**, when the buffer of sufficient size is available, the LIN Interface shall copy the received data via the function PduR\_LinTpCopyRxData and resume the transmission of LIN headers for SRF (CF).

<span id="page-69-1"></span>**[SWS\_LinIf\_00793]** ⌈If the function PduR\_LinTpCopyRxData returns BUFREQ\_OK with a smaller available buffer size than needed for the next CF, the LIN Interface shall call the function PduR\_LinTpCopyRxData with a data length (SduLength) 0 (zero) again during the next processing of the MainFunction until the available buffer

**[SWS\_LinIf\_00677]** ⌈If the function PduR\_LinTpCopyRxData returns BUFREQ\_E\_NOT\_OK, the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication with the result

**[SWS\_LinIf\_00794]** ⌈In case of [SWS\\_LinIf\\_00793,](#page-69-1) when the buffer of sufficient size is available, the LIN Interface shall copy the received data via the function

**[SWS\_LinIf\_00795]** ⌈In case of [SWS\\_LinIf\\_00793,](#page-69-1) when the next CF is received before the data of the current CF could be copied, the LIN Interface shall abort the reception and notify the upper layer by calling the function PduR\_LinTpRxIndication

**7.6.3.6.3 Unavailability of receive buffer for slave nodes**

size is big enough or the next CF is received.⌋()

enough. ⌋ ()

E\_NOT\_OK. ⌋ ()

PduR\_LinTpCopyRxData. ⌋()

with the result E\_NOT\_OK.⌋()

**7.6.3.7 LIN TP reception error**

⌋ ()

71 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00648]** ⌈In case an incorrect NAD is received and the configuration parameter LinTpDropNotRequestedNad is FALSE, the LIN Interface shall continue

**[SWS\_LinIf\_00081]** ⌈In case an incorrect sequence number is received, the LIN Interface shall report this failure to PDU Router by calling the function

**[SWS\_LinIf\_00651]** ⌈In case a FF or a SF is received after a CF which is not the last CF, the LIN Interface shall stop the current LIN TP message reception. ⌋

**[SWS\_LinIf\_00653]** ⌈In case a FF or a SF is received after a CF, the LIN Interface shall report this failure to PDU Router by calling the function

**[SWS\_LinIf\_00696]** ⌈In case a CF is received instead of a FF or a SF, the LIN

**[SWS\_LinIf\_00697]** ⌈In case an unknown PCI type is received, the LIN Interface

**[SWS\_LinIf\_00652]** ⌈In case an invalid data length is received (a SF with a length of 0 (zero) or greater than 6, a FF with a length of less than 7), the LIN Interface shall

If a LIN error occurs while receiving SRF, the LIN Interface checks the timeout of SRF and does not notify a LIN error. If the reception of SRF is successful, the LIN

**[SWS\_LinIf\_00612]** ⌈The LIN Interface shall detect if the NAD (node address of addressed LIN slave) of a diagnostic response differs from the NAD of the request. ⌋

<span id="page-70-0"></span>**[SWS\_LinIf\_00613]** ⌈In case an incorrect NAD is received and the configuration parameter LinTpDropNotRequestedNad is TRUE, the LIN Interface shall stop the

**[SWS\_LinIf\_00655]** ⌈In case an incorrect NAD is received and the configuration parameter LinTpDropNotRequestedNad is TRUE, the LIN Interface shall report this failure to PDU Router by calling the function PduR\_LinTpRxIndication with the result

PduR\_LinTpRxIndication with the result E\_NOT\_OK. ⌋ ()

PduR\_LinTpRxIndication with the result E\_NOT\_OK. ⌋ ()

Interface shall ignore this LIN frame. ⌋ ()

shall ignore this LIN frame. ⌋ ()

ignore the LIN TP message. ⌋ ()

()

E\_NOT\_OK. ⌋ ()

**7.6.3.7.2 LIN TP reception error for master nodes**

Interface checks the contents of received SRF's.

current LIN TP message reception. ⌋ ()

the current LIN TP message reception. ⌋ ()

(SRS\_Lin\_01544)

72 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

that the P2 timeout monitoring shall be started only in LIN TP diagnostic mode. ⌋ ()

**[SWS\_LinIf\_00614]** ⌈The LIN Interface shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE when it detects the error that is

**[SWS\_LinIf\_00080]** ⌈The LIN Interface shall start a new LIN TP reception if it is receiving a FF or a SF when another LIN TP reception is ongoing. The old message

In the situation where the LIN Interface (master) has encountered a permanent error (either by upper layer signaling permanent error or the bus indicated an erroneous frame) the slave continues to transmit the rest of the frames when the master transmits a SRF header. The slave cannot know when the master has encountered a problem. The slave continues to transmit responses to the SRF headers. This means

**[SWS\_LinIf\_00664]** ⌈The LIN Interface shall provide the N\_Cr timeout observation (configuration parameter LinTpNcr) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the reception for SRF is not

**[SWS\_LinIf\_00665]** ⌈The LIN Interface shall start the N\_Cr timer after receiving LIN driver status as LIN\_RX\_OK for SRF (FF or CF except last CF) by calling the function Lin\_GetStatus and stop after receiving LIN driver status as LIN\_RX\_OK for SRF

**[SWS\_LinIf\_00666]** ⌈In case of N\_Cr timeout occurrence the LIN Interface shall abort the reception and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-61-0)**). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function PduR\_LinTpRxIndication with the result E\_NOT\_OK. ⌋

**[SWS\_LinIf\_00617]** ⌈The LIN Interface shall provide the P2 timeout observation (configuration parameter LinTpP2Timing) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the reception for SRF is not

**[SWS\_LinIf\_00618]** ⌈The LIN Interface shall start the P2 timer after invocation of the function Lin\_SendFrame for last MRF (SF or CF) and stop after receiving LIN driver status as LIN\_RX\_OK for SRF (SF or FF) by calling the function Lin\_GetStatus. Note

specified in **[SWS\\_LinIf\\_00613](#page-70-0)** (see **[SWS\\_LinIf\\_00646](#page-61-0)**). ⌋ ()

shall be considered as lost. ⌋ ()

that no error-recovery is supported.

(next CF) by calling the function Lin\_GetStatus. ⌋ ()

successful. ⌋ ()

(SRS\_Lin\_01564)

successful. ⌋ (SRS\_Lin\_01593)

73 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00805]** ⌈ The LIN Interface shall start/restart the N\_Cr timer after the LIN driver indicates the reception of a MRF (FF or CF except last CF) with invocation of callback function LinIf\_RxIndication and stop after the LIN driver indicates the

**[SWS\_LinIf\_00804]** ⌈ The LIN Interface shall provide the N\_Cr timeout observation (configuration parameter LinTpNcr) in order to abort a running reception in case the

**[SWS\_LinIf\_00619]** ⌈In case of P2 timeout occurrence after a reception has been successfully started (i.e., call to PduR\_LinTpStartOfReception() has been called and returned BUFREQ\_OK), the LIN Interface shall abort the reception and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode() with the parameter LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-61-0)**). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function PduR\_LinTpRxIndication() with the result E\_NOT\_OK. ⌋

**[SWS\_LinIf\_00877]** ⌈In case of P2 timeout occurrence before a reception has been successfully started (i.e., call to PduR\_LinTpStartOfReception() did not take place or returned something different from BUFREQ\_OK), the LIN Interface shall request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode() with the parameter

LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-61-0)**). ⌋ (SRS\_Lin\_01564)

LinTpP2Max). ⌋ (SRS\_Lin\_01593)

E\_NOT\_OK. ⌋ (SRS\_Lin\_01593, SRS\_Lin\_01564)

**7.6.3.7.3 LIN TP reception error for slave nodes**

no further MRF are received.⌋()

**[SWS\_LinIf\_00621]** ⌈The LIN Interface shall provide UDS Response Pending

**[SWS\_LinIf\_00623]** ⌈If more UDS response pending frames have been received than allowed (configuration parameter LinTpMaxNumberOfRespPendingFrames), the LIN Interface shall abort the reception and request a schedule table change to the applicative schedule by calling the function BswM\_LinTp\_RequestMode with the parameter LINTP\_APPLICATIVE\_SCHEDULE (see **[SWS\\_LinIf\\_00646](#page-61-0)**). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function PduR\_LinTpRxIndication with the result

1. TP response PDUs containing an UDS response pending service are received and forwarded to the PDU Router as any other response PDUs. 2. After reception of a response pending frame the P2 timeout timer is reloaded with the timeout time P2\*max (configuration parameter

(SRS\_Lin\_01564)

handling. Therefore:

74 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The LIN driver shall also have name extensions for all published parameters,

reception of a MRF (last CF) with invocation of callback function LinIf\_RxIndication.⌋

**[SWS\_LinIf\_00806]** ⌈ In case of N\_Cr timeout occurrence the LIN Interface shall abort the reception and notify the upper layer by calling the function

**[SWS\_LinIf\_00807]** ⌈ If a new functional request is received while reception of a

**[SWS\_LinIf\_00808]** ⌈ If the start of new physical request (SF or FF) is received while reception of a physical request is ongoing, the LIN Interface shall stop the current LIN TP message reception (see also SWS\_LinIf\_00651). If the received NAD matches

Normally, only one LIN driver (supporting multiple channels) is needed for the LIN Interface. However, in rare cases the ECU contains different LIN hardware. In such

**[SWS\_LinIf\_00461]** ⌈Each channel of the LIN Interface shall have a unique internal channel index even when the LIN channels are located on different LIN Drivers. The

The LIN node type of a LIN channel is determined by the choice container

To be able to distinguish the LIN drivers, it is assumed that the LIN driver API names

**[SWS\_LinIf\_00462]** ⌈The allocation of each channel to a LIN Driver shall be precompile time configurable by the configuration parameter

channel index is derived from ComM channel (LinIfComMNetworkHandleRef). ⌋ ()

the configured NAD or broadcast NAD, the new request shall be accepted.⌋()

physical request is ongoing, the LIN Interface shall ignore the functional request.⌋()

PduR\_LinTpRxIndication with the result E\_NOT\_OK.⌋()

<span id="page-73-0"></span>**7.7 Handling multiple channels and drivers**

<span id="page-73-1"></span>cases, multiple LIN drivers are used.

**7.7.1 Multiple channels**

<span id="page-73-2"></span>**7.7.2 Multiple LIN drivers**

LinIfMultipleDriversSupported. ⌋ ()

variables, types and files.

are extended with the Vendor\_Id and a Type\_Id.

LinIfNodeType.

()

75 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

⌋(SRS\_BSW\_00406, SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327,

<span id="page-74-0"></span>**7.7.3 Multiple LIN transceiver drivers**

LinIfMultipleTrcvDriverSupported. ⌋ ()

parameters, variables, types and files.

<span id="page-74-1"></span>**7.8 Error classification**

<span id="page-74-2"></span>**7.8.1 Development Errors**

Initialization failed, e.g. selected configuration set

Referenced channel does not exist (identification is

API service called with invalid parameter for LIN

API service called with invalid parameter for

SRS\_BSW\_00480, SRS\_BSW\_00481)

**[SWS\_LinIf\_00376]**⌈

out of range)

WakeupSource

To be able to distinguish the LIN transceiver drivers, it is assumed that the LIN

**[SWS\_LinIf\_00560]** ⌈The allocation of each channel to a LIN transceiver driver shall be pre-compile time configurable by the configuration parameter

The LIN transceiver driver shall also have name extensions for all published

*Type of error Related error code Error* 

API called without initialization of LIN Interface LINIF\_E\_UNINIT 0x00

doesn't exist LINIF\_E\_INIT\_FAILED 0x10

API service called with wrong parameter LINIF\_E\_PARAMETER 0x30

API service called with invalid pointer LINIF\_E\_PARAM\_POINTER 0x40

transceiver operation mode LINIF\_E\_TRCV\_INV\_MODE 0x53

Referenced transceiver state is not normal LINIF\_E\_TRCV\_NOT\_NORMAL 0x54

Schedule request made in channel sleep LINIF\_E\_SCHEDULE\_

LINIF\_E\_NONEXISTENT\_

LINIF\_E\_PARAM\_

CHANNEL 0x20

REQUEST\_ERROR 0x51

WAKEUPSOURCE 0x55

transceiver driver API names are extended with the Vendor\_Id and a Type\_Id.

AUTOSAR CP R22-11

*value*

76 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Note: The table covers the error codes for the LIN Interface and the LIN TP.

<span id="page-75-0"></span>LIN master node.

**7.8.2 Runtime Errors**

**[SWS\_LinIf\_00729]**⌈

**7.8.3 Transient Faults**

**7.8.4 Production Errors**

<span id="page-75-2"></span>There are no Transient Faults.

<span id="page-75-3"></span>There are no Production Errors.

**7.8.5 Extended Production Errors**

There are no Extended Production Errors.

Note: The error code LINIF\_E\_SCHEDULE\_REQUEST\_ERROR is only used by a

*Type of error Related error code Error value*

LIN frame error detected LINIF\_E\_RESPONSE 0x60

Slave did not answer on a node configuration request LINIF\_E\_NC\_NO\_RESPONSE 0x61

<span id="page-75-1"></span>Note: The table covers the error codes for the LIN Interface and the LIN TP.

⌋(SRS\_BSW\_00452, SRS\_BSW\_00385, SRS\_BSW\_00327)

77 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-76-0"></span>**8 API specification**

<span id="page-76-1"></span>**8.1 Imported types**

<span id="page-76-2"></span>**8.1.1 Standard types**

**[SWS\_LinIf\_00469]**⌈

ComStack\_Types

Lin

LinTrcv

Std

⌋(SRS\_BSW\_00413)

In this chapter, all types included from the following modules are listed:

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TPParameterType

ComStack\_Types.h TpDataStateType

Lin\_GeneralTypes.h Lin\_FrameDlType

Lin\_GeneralTypes.h Lin\_FramePidType

Lin\_GeneralTypes.h Lin\_SlaveErrorType

Lin\_GeneralTypes.h LinTrcv\_TrcvModeType

Lin\_GeneralTypes.h LinTrcv\_TrcvWakeupModeType

Lin\_GeneralTypes.h LinTrcv\_TrcvWakeupReasonType

Lin\_GeneralTypes.h Lin\_StatusType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Lin\_GeneralTypes.h Lin\_PduType

Lin\_GeneralTypes.h Lin\_FrameCsModelType

Lin\_GeneralTypes.h Lin\_FrameResponseType

EcuM EcuM.h EcuM\_WakeupSourceType

*Module Header File Imported Type*

Com Com.h Com\_SignalIdType

Index of the schedule table that is selectable and followed by LIN Interface. Value is unique per LIN channel/controller,

78 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

*Type* --

*Comment* --

A pointer to an instance of this structure will be used in the initialization of the LIN

The outline of the structure is defined in chapter 10 Configuration Specification.

<span id="page-77-0"></span>**8.1.2 Type definitions**

**[SWS\_LinIf\_00197]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Description*

*Available* 

*Elements*

*Description*

*Available* 

⌋()

*via* LinIf.h

*via* LinIf.h

⌋(SRS\_BSW\_00413)

**[SWS\_LinIf\_00668]**⌈

*Kind* Structure

**8.1.2.2 LinIf\_ConfigType**

*Name* LinIf\_ConfigType

Interface.

**8.1.2.1 LinIf\_SchHandleType**

*Name* LinIf\_SchHandleType

NULL\_

This type is only applicable for LIN master nodes.

range 1..255

implementation specific

This chapter shows the definitions of the types used in the LIN Interface.

SCHEDULE 0x00 The NULL\_SCHEDULE.

unique per LIN channel/controller, but not per ECU. The number of schedule tables is limited to 255

but not per ECU.

Index of the schedule table that is selectable and followed by LIN Interface. Value is

79 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**8.1.2.3 LinTp\_ConfigType**

*Name* LinTp\_ConfigType

implementation specific

Transport Protocol.

This type is only applicable for LIN master nodes.

diagnostic session

<span id="page-78-1"></span>This is a list of API calls provided for upper layer modules.

*Type* --

*Comment* --

This is the base type for the configuration of the LIN Transport Protocol

A pointer to an instance of this structure will be used in the initialization of the LIN

The outline of the structure is defined in chapter 10 Configuration Specification

LINTP\_APPLICATIVE\_SCHEDULE -- Applicative schedule is selected

*Description* This type denotes which Schedule table can be requested by LIN TP during

LINTP\_DIAG\_REQUEST -- Master request schedule table is selected

LINTP\_DIAG\_RESPONSE -- Slave response schedule table is selected

**[SWS\_LinIf\_00426]**⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

⌋()

*Range*

*Available* 

<span id="page-78-0"></span>⌋()

*via* LinIf.h

**8.2.1 LinIf\_Init**

**[SWS\_LinIf\_00198]**⌈

**8.2 LIN Interface API**

*via* LinIf.h

**8.1.2.4 LinTp\_Mode**

**[SWS\_LinIf\_00629]**⌈

*Name* LinTp\_Mode

*Kind* Enumeration

80 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

*Service Name* LinIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* LinIf.h

SRS\_BSW\_00405, SRS\_BSW\_00170)

SRS\_BSW\_00414)

<span id="page-79-0"></span>to LIN master nodes.⌋ ()

**[SWS\_LinIf\_00340]**⌈

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

**8.2.2 LinIf\_GetVersionInfo**

*Service Name* LinIf\_GetVersionInfo

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void LinIf\_Init (

*Parameters (in)* ConfigPtr Pointer to the LIN Interface configuration

⌋(SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00358, SRS\_Lin\_01569,

**[SWS\_LinIf\_00373]** ⌈The function LinIf\_Init shall accept a parameter that references to a LIN Interface configuration descriptor. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404,

**[SWS\_LinIf\_00233]** ⌈The function LinIf\_Init shall set the schedule type NULL\_SCHEDULE for each configured channel. This requirement is only applicable

void LinIf\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

)

*Description* Initializes the LIN Interface.

const LinIf\_ConfigType\* ConfigPtr

*Syntax*

81 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Note: TxPduId is the identifier of LIN frame for upper layer (not the LIN protected ID). This parameter is used to determine the corresponding LIN protected ID (PID) and implicitly the LIN Driver instance as well as the corresponding LIN Controller device.

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_LinIf\_00640]** ⌈If development error detection is enabled and the parameter versioninfo has an invalid value, the function LinIf\_GetVersionInfo shall raise the

*Description* Returns the version information of this module.

<span id="page-80-0"></span>development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

Std\_ReturnType LinIf\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted. E\_NOT\_OK: Transmit request has not been accepted.

PduIdType TxPduId,

*Return value* None

*Available via* LinIf.h

⌋(SRS\_BSW\_00407)

**8.2.3 LinIf\_Transmit**

**[SWS\_LinIf\_00201]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Available via* LinIf.h

⌋(SRS\_Lin\_01571)

*Return value* Std\_Return-

Type

*Description* Requests transmission of a PDU.

*Parameters (in)*

*Parameters* 

*Syntax*

*Service Name* LinIf\_Transmit

*Sync/Async* Synchronous

)

82 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00105]** ⌈The function LinIf\_Transmit shall indicate a request from an

**[SWS\_LinIf\_00341]** ⌈The function LinIf\_Transmit shall only mark a sporadic frame (LIN master node) or an event-triggered frame (LIN slave node) as pending for

**[SWS\_LinIf\_00700]** ⌈The function LinIf\_Transmit shall also return E\_OK in case the Pdu belongs to a non-sporadic (LIN master node) or non-event-triggered frame (LIN

**[SWS\_LinIf\_00106]** ⌈The function LinIf\_Transmit shall tolerate repeated invocations while the sporadic frame (LIN master node) or event-triggered frame (LIN slave

**[SWS\_LinIf\_00570]** ⌈If development error detection is enabled and the parameter PduInfoPtr has an invalid value, the function LinIf\_Transmit shall raise the

**[SWS\_LinIf\_00575]** ⌈If development error detection is enabled and the parameter TxPduId has an invalid value, the function LinIf\_Transmit shall raise the development

**[SWS\_LinIf\_00719]** ⌈LinIf\_Transmit() shall return E\_NOT\_OK in case the LinIf's current schedule is NULL\_SCHEDULE. This requirement is only applicable to LIN

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

The service LinIf\_ScheduleRequest is only applicable to LIN master node (available

Std\_ReturnType LinIf\_ScheduleRequest (

LinIf\_SchHandleType ScheduleTableIdx

NetworkHandleType Channel,

upper layer to transmit a frame specified by the parameter TxPduId. ⌋ ()

transmission and shall ignore other frame types. ⌋ ()

development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

slave node) and LIN Interface is initialized. ⌋ ()

error code LINIF\_E\_PARAMETER. ⌋ ()

**8.2.4 LinIf\_ScheduleRequest**

*Service Name* LinIf\_ScheduleRequest

)

<span id="page-81-0"></span>service may be called, see [SRS\_BSW\_00487].

only if the ECU has any LIN master channel).

node) is still pending. ⌋ ()

master nodes. ⌋ ()

**[SWS\_LinIf\_00202]**⌈

*Syntax*

*Service ID [hex]* 0x05

E\_OK: Schedule table request has been accepted. E\_NOT\_OK: Schedule table switch request has not been accepted due to one of the following reasons: - LIN Interface has not been initialized - referenced channel does not exist (identification is out of range) - referenced schedule table does not exist (identification is out of

83 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00858]** ⌈The function LinIf\_ScheduleRequest is only available if the LinIf module is configured as LIN master node on at least one channel. In a pure LIN

*Sync/Async* Asynchronous

Schedule

Channel Channel index.

TableIdx Index of the scheduled table

range)

*Description* Requests a schedule table to be executed.

Only used for LIN master nodes.

- State is sleep

The schedule tables are configured by the LinIfScheduleTable container in the LIN

**[SWS\_LinIf\_00389]** ⌈The function LinIf\_ScheduleRequest shall request the schedule

It is possible that each channel has multiple schedule tables. Each channel has a set

**[SWS\_LinIf\_00563]** ⌈If development error detection is enabled and an invalid channel is given, the function LinIf\_ScheduleRequest shall raise the development

**[SWS\_LinIf\_00567]** ⌈If development error detection is enabled and an invalid schedule table is given or the corresponding channel is in the state LINIF\_CHANNEL\_SLEEP, the function LinIf\_ScheduleRequest shall raise the

development error code LINIF\_E\_SCHEDULE\_REQUEST\_ERROR. ⌋ ()

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* LinIf.h

Interface configuration.

table manager to be executed. ⌋ ()

of schedule tables that are selectable at run-time.

error code LINIF\_E\_NONEXISTENT\_CHANNEL. ⌋ ()

⌋(SRS\_Lin\_01564)

Type

84 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00488]** ⌈The function LinIf\_GotoSleep shall initiate a transition into sleep mode on the selected channel. (see [SWS\\_LinIf\\_00453,](#page-47-0) [SWS\\_LinIf\\_00597](#page-47-1) and

**[SWS\_LinIf\_00564]** ⌈If development error detection is enabled and an invalid channel is given, the function LinIf\_GotoSleep shall raise the development error code

E\_OK: Request to go to sleep has been accepted or sleep transition is already in progress or controller is already in sleep state E\_NOT\_OK: Request to go to sleep has not been accepted due to one or more of the following reasons: - LIN Interface has not been initialized - referenced channel does not exist (identification is out of range)

slave configuration, this function is not available. This depends on the configuration

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

Std\_ReturnType LinIf\_GotoSleep ( NetworkHandleType Channel

*Description* Initiates a transition into the Sleep Mode on the selected channel.

*(in)* Channel Identification of the LIN channel.

parameter LinIfNodeType.⌋()

**8.2.5 LinIf\_GotoSleep**

*Service Name* LinIf\_GotoSleep

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

**[SWS\_LinIf\_00204]**⌈

*Syntax*

*Service ID [hex]* 0x06

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* LinIf.h

[SWS\\_LinIf\\_00757\)](#page-49-0) ⌋ ()

⌋(SRS\_Lin\_01523)

*Return value* Std\_Return-

Type

LINIF\_E\_NONEXISTENT\_CHANNEL. ⌋ ()

<span id="page-83-0"></span>service may be called, see [SRS\_BSW\_00487].

85 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

E\_OK: Request to wake up has been accepted or the controller is not in sleep state. E\_NOT\_OK: Request to wake up has not been accepted due to one or more of the following reasons: - LIN Interface has not been initialized - referenced channel does not exist (identification is out of range) - Lin\_Wakeup has returned E\_NOT\_OK

- Lin\_WakeupInternal has returned E\_NOT\_OK

**[SWS\_LinIf\_00113]** ⌈The function LinIf\_GotoSleep shall have no effect on the channel referenced by the parameter Channel if the channel is already in the sleep

For LIN master nodes, the function LinIf\_GotoSleep will start the process of putting

For LIN slave nodes, the function LinIf\_GotoSleep sets the cluster directly into sleep

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

the cluster into sleep and not do it immediately.

<span id="page-84-0"></span>service may be called, see [SRS\_BSW\_00487].

Std\_ReturnType LinIf\_Wakeup ( NetworkHandleType Channel

*Parameters (in)* Channel Identification of the LIN channel.

after sleep indication by the master node.

state. ⌋ ()

**8.2.6 LinIf\_Wakeup**

**[SWS\_LinIf\_00205]**⌈

*Service ID [hex]* 0x07

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* LinIf.h

⌋(SRS\_Lin\_01515)

Type

*Description* Initiates the wake up process.

*Syntax*

*Parameters* 

*Parameters* 

*Service Name* LinIf\_Wakeup

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

)

86 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Std\_ReturnType LinIf\_SetTrcvMode ( NetworkHandleType Channel,

LinTrcv\_TrcvModeType TransceiverMode

**[SWS\_LinIf\_00432]** ⌈When the referenced channel is not in the sleep state, the function LinIf\_Wakeup will not forward the call to the LIN driver. In this case, it will

**[SWS\_LinIf\_00296]** ⌈ The function LinIf\_Wakeup shall call the function Lin\_Wakeup of the LIN Driver module to transmit a wake-up request on the selected channel, if the channel is in the channel state LINIF\_CHANNEL\_SLEEP and the wakeup flag of

**[SWS\_LinIf\_00713]** ⌈The function LinIf\_Wakeup shall call the function Lin\_WakeupInternal of the LIN Driver module to set selected channel to the wakeup state, if the channel is in the channel state LINIF\_CHANNEL\_SLEEP and the

**[SWS\_LinIf\_00714]** ⌈The function LinIf\_Wakeup shall clear the wakeup flag of the

**[SWS\_LinIf\_00720]** ⌈If the function Lin\_Wakeup returns E\_NOT\_OK, the function LinIf\_Wakeup shall return E\_NOT\_OK and not change the status of the wakeup flag.

**[SWS\_LinIf\_00721]** ⌈If the function Lin\_WakeupInternal returns E\_NOT\_OK, the function LinIf\_Wakeup shall return E\_NOT\_OK and not change the status of the

**[SWS\_LinIf\_00565]** ⌈If development error detection is enabled and an invalid channel is given, the function LinIf\_Wakeup shall raise the development error code

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

simulate a successful wakeup by returning E\_OK. ⌋ ()

the selected channel is not set. (see **[SWS\\_LinIf\\_00716](#page-104-1)**)⌋ ()

selected channel. ⌋ ()

wakeup flag. ⌋ ()

**8.2.7 LinIf\_SetTrcvMode**

*Service Name* LinIf\_SetTrcvMode

)

*Sync/Async* Synchronous

**[SWS\_LinIf\_00544]**⌈

*Syntax*

*Service ID [hex]* 0x08

LINIF\_E\_NONEXISTENT\_CHANNEL. ⌋ ()

<span id="page-85-0"></span>service may be called, see [SRS\_BSW\_00487].

⌋ ()

wakeup flag of the selected channel is set. (see **[SWS\\_LinIf\\_00716](#page-104-1)**) ⌋ ()

E\_OK: Will be returned, if the transceiver state has been changed to the requested mode. E\_NOT\_OK: Will be returned, if the transceiver state change has failed or the parameter is out of the allowed range. The previous

87 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

*Reentrancy* Reentrant

Transceiver

Channel Identification of the LIN channel

state has not been changed.

**[SWS\_LinIf\_00536]** ⌈This service shall call the underlying function LinTrcv\_SetOpMode(LinNetwork, OpMode) for the corresponding requested LIN

**[SWS\_LinIf\_00537]** ⌈This API shall be applicable to all LIN transceivers with all

**[SWS\_LinIf\_00538]** ⌈The API LinIf\_SetTrcvMode returns the value that is returned

**[SWS\_LinIf\_00539]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_SetTrcvMode shall report

**[SWS\_LinIf\_00540]** ⌈If development error detection is enabled and an invalid mode is requested for TransceiverMode, the function LinIf\_SetTrcvMode shall report

**[SWS\_LinIf\_00634]** ⌈The function LinIf\_SetTrcvMode is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be pre-compile time

configurable On/Off by the configuration parameter LinIfTrcvDriverSupported. ⌋ ()

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

LINIF\_E\_TRCV\_INV\_MODE to the default error tracer. ⌋ ()

service may be called, see [SRS\_BSW\_00487].

values independent if the transceiver hardware supports these modes or not. ⌋ ()

Mode Requested mode transition

*Description* Set the given LIN transceiver to the given mode.

⌋(SRS\_Lin\_01584, SRS\_Lin\_01585, SRS\_Lin\_01586)

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* LinIf.h

transceiver. ⌋ ()

by LinTrcv\_SetOpMode. ⌋ ()

*Return value* Std\_Return-

Type

*(in)*

88 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

configurable On/Off by the configuration parameter LinIfTrcvDriverSupported. ⌋ ()

**[SWS\_LinIf\_00635]** ⌈The function LinIf\_GetTrcvMode is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be pre-compile time

**[SWS\_LinIf\_00541]** ⌈This service shall invoke the underlying function LinTrcv\_GetOpMode(LinNetwork, OpMode) for the corresponding requested LIN

**[SWS\_LinIf\_00546]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_GetTrcvMode shall report

**[SWS\_LinIf\_00571]** ⌈If development error detection is enabled and the parameter TransceiverModePtr has an invalid value, the function LinIf\_GetTrcvMode shall raise

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

the development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

<span id="page-87-0"></span>**8.2.8 LinIf\_GetTrcvMode**

*Service Name* LinIf\_GetTrcvMode

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Available via* LinIf.h

⌋(SRS\_Lin\_01587)

transceiver. ⌋ ()

Type

Std\_ReturnType LinIf\_GetTrcvMode ( NetworkHandleType Channel,

pointer is NULL.

*(in)* Channel Identification of the LIN channel

*Description* Returns the actual state of a LIN Transceiver Driver.

Transceiver

LinTrcv\_TrcvModeType\* TransceiverModePtr

ModePtr Pointer to a memory location where output value will be stored.

E\_OK: The call of the LIN Transceiver Driver's API service has returned E\_OK. E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel parameter is invalid or

**[SWS\_LinIf\_00545]**⌈

*Syntax*

*Service ID [hex]* 0x09

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

89 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init before this API

Std\_ReturnType LinIf\_GetTrcvWakeupReason (

LinTrcv\_TrcvWakeupReasonType\* TrcvWuReasonPtr

ReasonPtr Pointer to a memory location where output value will be stored.

*Description* Returns the reason for the wake up that has been detected by the LIN Transceiver

**[SWS\_LinIf\_00548]** ⌈This API shall return the reason for the wake up that the LIN Transceiver Driver has detected by invoking the underlying function LinTrcv\_GetBusWuReason(LinNetwork, Reason) for the corresponding requested

**[SWS\_LinIf\_00549]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_GetTrcvWakeupReason shall report

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

E\_OK: The call of the LIN Transceiver Driver's API service has returned E\_OK. E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel parameter is invalid or pointer

NetworkHandleType Channel,

*(in)* Channel Identification of the LIN channel

is NULL.

<span id="page-88-0"></span>service may be called, see [SRS\_BSW\_00487].

**8.2.9 LinIf\_GetTrcvWakeupReason**

*Service Name* LinIf\_GetTrcvWakeupReason

)

TrcvWu

Type

Driver.

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Available via* LinIf.h

⌋(SRS\_Lin\_01588)

LIN transceiver. ⌋ ()

**[SWS\_LinIf\_00547]**⌈

*Syntax*

*Service ID [hex]* 0x0a

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

90 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00573]** ⌈If development error detection is enabled and the parameter TrcvWuReasonPtr has an invalid value, the function LinIf\_GetTrcvWakeupReason

**[SWS\_LinIf\_00572]** ⌈If development error detection is enabled and the current mode is not LINTRCV\_TRCV\_MODE\_NORMAL, the function LinIf\_GetTrcvWakeupReason

**[SWS\_LinIf\_00636]** ⌈The function LinIf\_GetTrcvWakeupReason is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be precompile time configurable On/Off by the configuration parameter

- The LIN Interface has to be initialized with a call of LinIf\_Init before this API

- Please be aware, that if more than one network is available, each network may report a different wake up reason. This API has a "per network" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or un-powered. Then one may be able to return LINTRCV\_TRCV\_WU\_POWER\_ON, whereas the other may state e.g.

It is up to the EcuM to decide how to handle that wake up information.

Std\_ReturnType LinIf\_SetTrcvWakeupMode (

Channel Identification of the LIN channel

WakeupMode Requested transceiver wake up reason.

LinTrcv\_TrcvWakeupModeType LinTrcvWakeupMode

NetworkHandleType Channel,

shall raise the development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

shall report LINIF\_E\_TRCV\_NOT\_NORMAL to the default error tracer. ⌋ ()

service may be called, see [SRS\_BSW\_00487].

LINTRCV\_TRCV\_WU\_RESET.

<span id="page-89-0"></span>**8.2.10 LinIf\_SetTrcvWakeupMode**

)

LinTrcv

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* LinIf\_SetTrcvWakeupMode

**[SWS\_LinIf\_00550]**⌈

*Syntax*

*Service ID [hex]* 0x0b

*Parameters* 

*Parameters* 

*(inout)* None

*Parameters* None

*(in)*

LinIfTrcvDriverSupported. ⌋ ()

Caveats:

E\_OK: The call of the LIN Transceiver Driver's API service has returned E\_OK. E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel or mode parameter is invalid.

*Description* This API enables, disables and clears the notification for wakeup events on the

**[SWS\_LinIf\_00551]** ⌈This API shall enable, disable or clear the notification for wake up events on the addressed network by calling the underlying function

**[SWS\_LinIf\_00595]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_SetTrcvWakeupMode shall report

**[SWS\_LinIf\_00596]** ⌈If development error detection is enabled and an invalid value for LinTrcvWakeupMode is given, the function LinIf\_SetTrcvWakeupMode shall

**[SWS\_LinIf\_00637]** ⌈The function LinIf\_SetTrcvWakeupMode is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be precompile time configurable On/Off by the configuration parameter

- The LIN Interface has to be initialized with a call of LinIf\_Init before this API

- The implementation may be e.g. disabling the interrupt source for the wake up. If the interrupt is level triggered a pending interrupt is automatically stored and raised after enabling the notification again. It is very important not to lose

91 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The service LinIf\_GetPIDTable is only applicable to LIN slave node (available only if

*(out)*

*Return value* Std\_Return-

*Available via* LinIf.h

LinIfTrcvDriverSupported. ⌋ ()

<span id="page-90-0"></span>**8.2.11 LinIf\_GetPIDTable**

**[SWS\_LinIf\_91002]**⌈

the ECU has any LIN slave channel).

*Service Name* LinIf\_GetPIDTable

Caveats:

⌋(SRS\_Lin\_01589)

Type

addressed network

LinTrcv\_SetWakeupMode(LinNetwork, TrcvWakeupMode). ⌋ ()

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

report LINIF\_E\_PARAMETER to the default error tracer. ⌋ ()

service may be called, see [SRS\_BSW\_00487].

wake up events during the disabled period.

92 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

*Syntax*

*Service ID [hex]* 0x72

*Parameters (inout)*

*Parameters* 

⌋()

SRF.⌋()

()

*(out)* None

*Available via* LinIf.h

*Return value* Std\_Return-

)

PidBuffer Length

Type

actual number of configured PIDs. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Std\_ReturnType LinIf\_GetPIDTable ( NetworkHandleType Channel, Lin\_FramePidType\* PidBuffer,

PidBuffer Pointer to existing buffer to which the current assigned PID values

it contains the number of copied PID values.

Pointer to actual length of provided buffer. After successful return,

E\_OK: Request has been accepted. E\_NOT\_OK: Request has not been accepted, development or

uint8\* PidBufferLength

*Parameters (in)* Channel Identification of the LIN channel.

are copied to

Only applicable for LIN slave nodes.

PIDs shall not be changed (see also [SWS\\_LinIf\\_00809\)](#page-59-0).

production error occurred.

*Description* Retrieves all assigned PID values. The order is congruent to the LIN frame index.

**[SWS\_LinIf\_00816]** ⌈This API shall return the configured PIDs of all frames relevant for the slave node. The order shall be ascending corresponding to the configuration parameter LinIfFrameIndex. The value of PidBufferLength shall be updated with the

**[SWS\_LinIf\_00817]** ⌈The returned PID list shall not include the PIDs for MRF and

Rationale: MRF and SRF are always implicitly assigned to each slave node and their

<span id="page-91-0"></span>**[SWS\_LinIf\_00828]** ⌈ If the length of the buffer (provided by parameter PidBufferLength) is 0, the function shall return the number of configured PIDs of the slave node in parameter PidBufferLength, without updating the PID buffer with PIDs.⌋

93 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

PidBuffer Pointer to buffer which contains the PID values to configure.

**[SWS\_LinIf\_00818]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_GetPIDTable shall report

**[SWS\_LinIf\_00819]** ⌈If development error detection is enabled and an invalid value for PidBuffer is given, the function LinIf\_GetPIDTable shall raise the development

**[SWS\_LinIf\_00820]** ⌈If development error detection is enabled and an invalid value for PidBufferLength is given, the function LinIf\_GetPIDTable shall raise the

**[SWS\_LinIf\_00821]** ⌈If development error detection is enabled and length of the buffer (provided by parameter PidBufferLength) is smaller than the number of configured PIDs of the slave node (except 0, see [SWS\\_LinIf\\_00828\)](#page-91-0), the function LinIf\_GetPIDTable shall raise the development error code LINIF\_E\_PARAMETER. ⌋

**[SWS\_LinIf\_00859]** ⌈The function LinIf\_GetPIDTable is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

The service LinIf\_SetPIDTable is only applicable to LIN slave node (available only if

Std\_ReturnType LinIf\_SetPIDTable ( NetworkHandleType Channel, Lin\_FramePidType\* PidBuffer,

Channel Identification of the LIN channel.

uint8 PidBufferLength

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer.⌋()

error code LINIF\_E\_PARAM\_POINTER.⌋()

<span id="page-92-0"></span>parameter LinIfNodeType.⌋()

**8.2.12 LinIf\_SetPIDTable**

**[SWS\_LinIf\_91003]**⌈

*Service ID [hex]* 0x73

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

the ECU has any LIN slave channel).

*Service Name* LinIf\_SetPIDTable

)

()

development error code LINIF\_E\_PARAM\_POINTER.⌋()

E\_OK: Request has been accepted. E\_NOT\_OK: Request has not been accepted, development or

94 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00860]** ⌈The function LinIf\_SetPIDTable is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN

PidBuffer

*Parameters* 

*Parameters* 

⌋()

SRF.⌋()

*(inout)* None

*(out)* None

*Available via* LinIf.h

*Return value* Std\_Return-

Type

Interface with the given PID list. ⌋()

Length Number of PID values in the provided buffer

production error occurred.

**[SWS\_LinIf\_00823]** ⌈This API shall update the internal configured PID list in LIN

Note: The user is responsible that the order of the PIDs in the provided buffer is

**[SWS\_LinIf\_00824]** ⌈The provided PID list shall not include the PIDs for MRF and

Rationale: MRF and SRF are always implicitly assigned to each slave node and their

**[SWS\_LinIf\_00825]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_SetPIDTable shall report

**[SWS\_LinIf\_00826]** ⌈If development error detection is enabled and an invalid value for PidBuffer is given, the function LinIf\_SetPIDTable shall raise the development

**[SWS\_LinIf\_00827]** ⌈If development error detection is enabled and the value of PidBufferLength is smaller than the number of the configured PIDs of the slave node, the function LinIf\_SetPIDTable shall raise the development error code

ascending corresponding to the configuration parameter LinIfFrameIndex.

PIDs shall not be changed (see also [SWS\\_LinIf\\_00809\)](#page-59-0).

error code LINIF\_E\_PARAM\_POINTER.⌋()

LINIF\_E\_PARAMETER.⌋()

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer.⌋()

*Description* Sets all assigned PID values. The order is congruent to the LIN frame index.

Only applicable for LIN slave nodes.

95 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

master configuration, this function is not available. This depends on the configuration

The service LinIf\_GetConfiguredNAD is only applicable to LIN slave node (available

E\_OK: Request has been accepted. E\_NOT\_OK: Request has not been accepted, development or

Std\_ReturnType LinIf\_GetConfiguredNAD (

production error occurred.

**[SWS\_LinIf\_00830]** ⌈This API shall return the configured NAD of the slave node.⌋()

**[SWS\_LinIf\_00831]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_GetConfiguredNAD shall report

**[SWS\_LinIf\_00832]** ⌈If development error detection is enabled and an invalid value for Nad is given, the function LinIf\_GetConfiguredNAD shall raise the development

NetworkHandleType Channel,

<span id="page-94-0"></span>parameter LinIfNodeType.⌋()

**[SWS\_LinIf\_00829]**⌈

*Service ID [hex]* 0x70

*(inout)* None

*Return value* Std\_Return-

*Available via* LinIf.h

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

⌋()

**8.2.13 LinIf\_GetConfiguredNAD**

only if the ECU has any LIN slave channel).

uint8\* Nad

*Parameters (in)* Channel Identification of the LIN channel.

*(out)* Nad Configured NAD of slave

*Description* Reports the current configured NAD.

error code LINIF\_E\_PARAM\_POINTER.⌋()

Only applicable for LIN slave nodes.

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer.⌋()

*Service Name* LinIf\_GetConfiguredNAD

)

96 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00834]** ⌈This API shall update the configured NAD of the slave node.⌋()

**[SWS\_LinIf\_00835]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_SetConfiguredNAD shall report

**[SWS\_LinIf\_00861]** ⌈The function LinIf\_GetConfiguredNAD is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

The service LinIf\_SetConfiguredNAD is only applicable to LIN slave node (available

Std\_ReturnType LinIf\_SetConfiguredNAD (

Channel Identification of the LIN channel.

Nad Configured NAD to set as new slave NAD

production error occurred.

E\_OK: Request has been accepted. E\_NOT\_OK: Request has not been accepted, development or

NetworkHandleType Channel,

<span id="page-95-0"></span>parameter LinIfNodeType.⌋()

**[SWS\_LinIf\_00833]**⌈

*Service ID [hex]* 0x71

*(inout)* None

*(out)* None

*Available via* LinIf.h

*Return value* Std\_Return-

Type

*Description* Sets the current configured NAD.

Only applicable for LIN slave nodes.

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer.⌋()

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

**8.2.14 LinIf\_SetConfiguredNAD**

only if the ECU has any LIN slave channel).

uint8 Nad

*Service Name* LinIf\_SetConfiguredNAD

)

97 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00836]** ⌈If development error detection is enabled and the value 0 for Nad is given, the function LinIf\_SetConfiguredNAD shall raise the development error

**[SWS\_LinIf\_00862]** ⌈The function LinIf\_SetConfiguredNAD is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

const LinTp\_ConfigType\* ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the LIN Transport Protocol configuration.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00414, SRS\_BSW\_00416, SRS\_BSW\_00358,

**[SWS\_LinIf\_00427]** ⌈The parameter ConfigPtr of the function LinTp\_Init is only relevant for the configuration variant VARIANT-POST-BUILD. The parameter ConfigPtr shall be ignored for the configuration variant VARIANT-PRE-COMPILE and

The LIN Interface's environment shall call the function LinTp\_Init before using any

void LinTp\_Init (

code LINIF\_E\_PARAM.⌋()

parameter LinIfNodeType.⌋()

*Service Name* LinTp\_Init

*Service ID [hex]* 0x40

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* LinIf.h

SRS\_Lin\_01540)

other LIN TP function.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

*Description* Initializes the LIN Transport Layer.

the configuration variant VARIANT-LINK-TIME. ⌋ ()

<span id="page-96-0"></span>**8.2.15 LinTp\_Init**

*Syntax*

**[SWS\_LinIf\_00350]**⌈

98 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00326]** ⌈The function LinTp\_Transmit shall prepare a LIN TP message

The LIN Interface's environment shall call the function LinIf\_Init for initializing the

**[SWS\_LinIf\_00413]** ⌈The function LinTp\_Transmit shall set the sub-state of the

referenced channel before using the function LinTp\_Transmit.

referenced channel to LINTP\_CHANNEL\_BUSY. ⌋ ()

**[SWS\_LinIf\_00320]** ⌈The function LinTp\_Init shall set the state LINTP\_INIT and substate LINTP\_CHANNEL\_IDLE for each configured channel of the LIN TP channel

**[SWS\_LinIf\_00681]** ⌈The function LinTp\_Init shall be pre-compile time configurable

<span id="page-97-0"></span>On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

PduIdType TxPduId,

Std\_ReturnType LinTp\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted. E\_NOT\_OK: Transmit request has not been accepted.

state-machine. ⌋ ()

**8.2.16 LinTp\_Transmit**

*Service ID [hex]* 0x53

*(inout)* None

*Parameters (out)* None

*Available via* LinIf.h

for transmission. ⌋ ()

*Return value* Std\_Return-

Type

*Description* Requests transmission of a PDU.

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Service Name* LinTp\_Transmit

)

**[SWS\_LinIf\_00351]**⌈

*Syntax*

99 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**[SWS\_LinIf\_00682]** ⌈The function LinTp\_Transmit shall be pre-compile time

configurable On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

**[SWS\_LinIf\_00422]** ⌈The function LinTp\_Transmit shall convert the N-SDU Id (given by the parameter TxPduId) to a specific channel and a destination NAD for the slave.

**[SWS\_LinIf\_00584]** ⌈The function LinTp\_Transmit shall accept a functional transmission request also when a TP message is currently ongoing on the selected

**[SWS\_LinIf\_00616]** ⌈If the transmission for a further physical request is triggered while transmission of a previously triggered physical request is ongoing, the LIN Interface shall accept the new physical request and drop the old physical request. ⌋ ()

Note: According to the ISO 17987 specifications, the NAD 0x7E shall be used for a

**[SWS\_LinIf\_00586]** ⌈The LIN Interface shall use the NAD 0x7E for transmission of

**[SWS\_LinIf\_00702]** ⌈When LinTp\_Transmit was successful (returned E\_OK), the LIN Interface shall call PduR\_LinTpTxConfirmation after successful completion or failure (e.g., since some other schedule table change is currently going on) of required schedule table switch (see **[SWS\\_LinIf\\_00646](#page-61-0)**, **[\[SWS\\_LinIf\\_00642\]](#page-61-1)**, **[\[SWS\\_LinIf\\_00643\]](#page-61-2)**, **[\[SWS\\_LinIf\\_00707\]](#page-61-3)**), with a negative or positive result. When LinTp\_Transmit was not successful, PduR\_LinTpTxConfirmation shall not be called.⌋

**[SWS\_LinIf\_00878]** ⌈The function LinTp\_Transmit shall return E\_NOT\_OK when the corresponding LinIf\_ScheduleRequest call (called from BswM\_LinTp\_RequestMode resulting from the LinTp\_Transmit call, see **[SWS\\_LinIf\\_00646](#page-61-0)** and **[\[SWS\\_LinIf\\_00641\]](#page-61-4)**) returned E\_NOT\_OK for the Schedule Request. ⌋

**[SWS\_LinIf\_00574]** ⌈If development error detection is enabled and the parameter PduInfoPtr has an invalid value, the function LinTp\_Transmit shall raise the

**[SWS\_LinIf\_00576]** ⌈If development error detection is enabled and the parameter TxPduId has an invalid value, the function LinTp\_Transmit shall raise the

development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

development error code LINIF\_E\_PARAMETER. ⌋ ()

This requirement is only applicable to LIN master nodes. ⌋ ()

functional transmission request.

(SRS\_Lin\_01564)

(SRS\_Lin\_01564)

functional requests by LIN master nodes. ⌋ ()

channel. This requirement is only applicable to LIN master nodes. ⌋ ()

100 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

void

)

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init and LinTp\_Init

<span id="page-99-0"></span>before this API service may be called, see [SRS\_BSW\_00487].

void LinTp\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-99-1"></span>development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

*Service Name* LinTp\_Shutdown

*Service ID [hex]* 0x43

*Parameters (in)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_LinIf\_00639]** ⌈If development error detection is enabled and the parameter versioninfo has an invalid value, the function LinTp\_GetVersionInfo shall raise the

void LinTp\_Shutdown (

**8.2.17 LinTp\_GetVersionInfo**

*Service Name* LinTp\_GetVersionInfo

)

**[SWS\_LinIf\_00352]**⌈

*Service ID [hex]* 0x42

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* LinIf.h

**8.2.18 LinTp\_Shutdown**

**[SWS\_LinIf\_00355]**⌈

*Syntax*

⌋(SRS\_BSW\_00407)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

101 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

value The new value of the parameter.

parameter ID of the parameter that shall be changed.

id Identification of the PDU which the parameter change shall

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* LinIf.h

⌋(SRS\_BSW\_00336)

channels. ⌋ ()

channels to LINTP\_UNINIT. ⌋ ()

**8.2.19 LinTp\_ChangeParameter**

*Service Name* LinTp\_ChangeParameter

)

**[SWS\_LinIf\_00501]**⌈

*Service ID [hex]* 0x4b

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Description* Shutdowns the LIN TP.

**[SWS\_LinIf\_00356]** ⌈The function LinTp\_Shutdown shall close all pending transport

**[SWS\_LinIf\_00433]** ⌈The function LinTp\_Shutdown shall affect all configured

**[SWS\_LinIf\_00484]** ⌈The function LinTp\_Shutdown shall set the LIN TP state of all

**[SWS\_LinIf\_00683]** ⌈The function LinTp\_Shutdown shall be pre-compile time

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init and LinTp\_Init

Std\_ReturnType LinTp\_ChangeParameter (

TPParameterType parameter,

affect.

protocol connection of the LIN TP and free all resources of the LIN TP. ⌋ ()

configurable On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

<span id="page-100-0"></span>before this API service may be called, see [SRS\_BSW\_00487].

PduIdType id,

uint16 value

E\_OK: The parameter was changed successfully.

E\_NOT\_OK: The parameter change was rejected.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

Note: This function is an empty implementation to comply with upper layer

**[SWS\_LinIf\_00592]** ⌈The change parameter request shall always be rejected by

**[SWS\_LinIf\_00578]** ⌈If development error detection is enabled and the parameter id has an invalid value, the function LinTp\_ChangeParameter shall raise the

**[SWS\_LinIf\_00685]** ⌈The function LinTp\_ChangeParameter shall be pre-compile

Caveats: The LIN Interface has to be initialized with a call of LinIf\_Init and LinTp\_Init

time configurable On/Off by the configuration parameter LinIfTpSupported. ⌋ ()

Std\_ReturnType LinIf\_CheckWakeup ( EcuM\_WakeupSourceType WakeupSource

or LIN transceiver

102 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Source device, which initiated the wakeup event: LIN controller

*Parameters* 

⌋()

specification.

*(inout)* None

*Parameters (out)* None

*Available via* LinIf.h

returning E\_NOT\_OK. ⌋ ()

**8.2.20 LinIf\_CheckWakeup**

*Service Name* LinIf\_CheckWakeup

)

Source

**[SWS\_LinIf\_00378]**⌈

*Service ID [hex]* 0x60

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* Wakeup

*(inout)* None

*Parameters* None

*Syntax*

*Parameters* 

*Return value* Std\_Return-

Type

development error code LINIF\_E\_PARAMETER. ⌋ ()

<span id="page-101-0"></span>before this API service may be called, [SRS\_BSW\_00487].

E\_OK: No error has occurred during execution of the API E\_NOT\_OK: An error has occurred during execution of the API

or invalid WakeupSource

*Description* Will be called when the EcuM has been notified about a wakeup on a specific LIN

The LIN Interface will recognize the source of the wakeup and thus the destination of

**[SWS\_LinIf\_00503]** ⌈The function LinIf\_CheckWakeup shall issue the call of function Lin\_CheckWakeup or LinTrcv\_CheckWakeup depending on the given parameter

**[SWS\_LinIf\_00566]** ⌈If development error detection is enabled and the parameter WakeupSource has an invalid value, the function LinIf\_CheckWakeup shall raise the

<span id="page-102-0"></span>The function LinIf\_CheckWakeup may be called in an interrupt or polling mode.

Std\_ReturnType LinIf\_EnableBusMirroring (

NetworkHandleType Channel, boolean MirroringActive

Channel Identification of the LIN channel.

this call by the parameter of the function LinIf\_CheckWakeup.

development error code LINIF\_E\_PARAM\_WAKEUPSOURCE. ⌋ ()

103 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

will not be called for the given channel.

TRUE: Mirror\_ReportLinFrame will be called for each frame received or transmitted on the given channel. FALSE: Mirror\_ReportLinFrame

*(out)*

*Return value* Std\_Return-

*Available via* LinIf.h

WakeupSource. ⌋ ()

**[SWS\_LinIf\_00876]**⌈

*Syntax*

*Service ID [hex]* 0x7f

*Parameters* 

*Parameters* 

*(inout)* None

*Parameters* None

*(in)*

Type

⌋(SRS\_Lin\_01514, SRS\_BSW\_00375)

**8.2.21 LinIf\_EnableBusMirroring**

*Service Name* LinIf\_EnableBusMirroring

Mirroring Active

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

channel.

E\_OK: Mirroring mode was changed. E\_NOT\_OK: Wrong Channel, or mirroring globally disabled (see LinIf

104 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The LIN Driver or LIN Transceiver Driver will call this function to report the wake up source after the successful wakeup detection during CheckWakeup or after power

*(in)* WakeupSource Source device which initiated the wakeup event: LIN controller

or LIN transceiver

*(out)*

⌋()

*Return value*

*Available via* LinIf.h

Std\_- Return-Type

<span id="page-103-0"></span>**8.3 Call-back notifications**

**8.3.1 LinIf\_WakeupConfirmation**

*Service Name* LinIf\_WakeupConfirmation

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* LinIf.h

on by bus.

**[SWS\_LinIf\_00715]**⌈

*Syntax*

*Service ID [hex]* 0x61

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

BusMirroringSupport).

**[SWS\_LinIf\_00875]** ⌈ If Bus Mirroring is not enabled (configuration parameter

LinIfBusMirroringSupport), the API LinIf\_EnableBusMirroring can be omitted. ⌋ ()

*Description* Enables or disables mirroring for a LIN channel.

<span id="page-103-1"></span>This is a list of functions provided for other modules.

void LinIf\_WakeupConfirmation (

EcuM\_WakeupSourceType WakeupSource

105 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-104-1"></span>**[SWS\_LinIf\_00716]** ⌈The function LinIf\_WakeupConfirmation shall set the wakeup flag for the channel depending on the given parameter WakeupSource. The wakeup

**[SWS\_LinIf\_00717]** ⌈If development error detection is enabled and the parameter WakeupSource has an invalid value, the function LinIf\_WakeupConfirmation shall

<span id="page-104-0"></span>raise the development error code LINIF\_E\_PARAM\_WAKEUPSOURCE. ⌋ ()

The callback function LinIf\_HeaderIndication is only applicable for LIN slave node**.**

Std\_ReturnType LinIf\_HeaderIndication (

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

contains the transmission data.

error occurred.

Pointer to PDU providing the received PID and pointer to the SDU data buffer as in parameter. Upon return, the length, checksum type and frame response type are received as out parameter. If the frame response type is LIN\_FRAMERESPONSE\_TX, then the SDU data buffer

E\_OK: Request has been accepted. E\_NOT\_OK: Request has not been accepted, development or production

The LIN Driver will call this function to report a received LIN header. This function is only applicable for LIN slave nodes (available only if the ECU has any LIN slave

NetworkHandleType Channel,

Lin\_PduType\* PduPtr

*(in)* Channel Identification of the LIN channel

flags shall be provided for each channel. ⌋ ()

**8.3.2 LinIf\_HeaderIndication**

*Name* LinIf\_HeaderIndication

)

*Sync/Async* Synchronous

**[SWS\_LinIf\_91004]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x78

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*(inout)* PduPtr

*(out)* None

*Available via* LinIf.h

Std\_- Return-Type

channel).

⌋()

106 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Pointer to pointer to a shadow buffer or memory mapped LIN Hardware receive buffer where the current SDU is stored. This pointer is only valid

**[SWS\_LinIf\_00843]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_HeaderIndication shall report

**[SWS\_LinIf\_00844]** ⌈If development error detection is enabled and the parameter PduPtr has an invalid value, the function LinIf\_HeaderIndication shall raise the

**[SWS\_LinIf\_00845]** ⌈If development error detection is enabled, the PID is evaluated and rated to belong to a transmit frame and the parameter PduPtr->SduPtr has an invalid value, the function LinIf\_HeaderIndication shall raise the development error

**[SWS\_LinIf\_00863]** ⌈The function LinIf\_HeaderIndication is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

The callback function LinIf\_RxIndication is only applicable for LIN slave node.

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

if the response is received.

Channel Identification of the LIN channel

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋ ()

development error code LINIF\_E\_PARAM\_POINTER. ⌋ ()

void LinIf\_RxIndication ( NetworkHandleType Channel,

uint8\* Lin\_SduPtr

code LINIF\_E\_PARAM\_POINTER. ⌋ ()

<span id="page-105-0"></span>parameter LinIfNodeType.⌋()

**8.3.3 LinIf\_RxIndication**

*Name* LinIf\_RxIndication

)

*Sync/Async* Synchronous

Lin\_Sdu Ptr

**[SWS\_LinIf\_91005]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x79

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

⌋()

The LIN Driver will call this function to report a successfully received response and provides the reception data to the LIN Interface. This function is only applicable for

LIN slave nodes (available only if the ECU has any LIN slave channel).

**[SWS\_LinIf\_00848]** ⌈If no header of a receive frame has been indicated before (no response reception is expected), the function LinIf\_RxIndication shall return without

**[SWS\_LinIf\_00849]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_RxIndication shall report

**[SWS\_LinIf\_00850]** ⌈If development error detection is enabled and the parameter Lin\_SduPtr has an invalid value, the function LinIf\_RxIndication shall raise the

**[SWS\_LinIf\_00864]** ⌈The function LinIf\_RxIndication is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

The callback function LinIf\_TxConfirmation is only applicable for LIN slave node.

Rationale: Unexpected calls to LinIf\_RxIndication shall be ignored

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋()

development error code LINIF\_E\_PARAM\_POINTER. ⌋()

void LinIf\_TxConfirmation ( NetworkHandleType Channel

107 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

*Parameters* 

*Description*

⌋()

*(out)* None

*Return value* None

*Available via* LinIf.h

further action. ⌋ ()

<span id="page-106-0"></span>parameter LinIfNodeType.⌋()

**8.3.4 LinIf\_TxConfirmation**

*Service Name* LinIf\_TxConfirmation

)

*Sync/Async* Synchronous

**[SWS\_LinIf\_91006]**⌈

*Syntax*

*Service ID [hex]* 0x7a

108 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* LinIf.h

without further action. ⌋()

<span id="page-107-0"></span>parameter LinIfNodeType.⌋()

**[SWS\_LinIf\_91007]**⌈

*Syntax*

*Service ID [hex]* 0x7b

**8.3.5 LinIf\_LinErrorIndication**

*Service Name* LinIf\_LinErrorIndication

)

*Sync/Async* Synchronous

*(in)* Channel Identification of the LIN channel

any LIN slave channel).

The LIN Driver will call this function to report a successfully transmitted response. This function is only applicable for LIN slave nodes (available only if the ECU has

**[SWS\_LinIf\_00852]** ⌈If no header of a transmit frame has been indicated before (no response transmission is expected), the function LinIf\_TxConfirmation shall return

**[SWS\_LinIf\_00853]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_ TxConfirmation shall report

**[SWS\_LinIf\_00865]** ⌈The function LinIf\_TxConfirmation is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

The callback function LinIf\_LinErrorIndication is only applicable for LIN slave node.

Rationale: Unexpected calls to LinIf\_TxConfirmation shall be ignored.

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋()

void LinIf\_LinErrorIndication ( NetworkHandleType Channel, Lin\_SlaveErrorType ErrorStatus

109 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

void LinIf\_MainFunction\_<LinIfChannel.ShortName> (

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

ErrorStatus Type of detected error

only if the ECU has any LIN slave channel).

LINIF\_E\_NONEXISTENT\_CHANNEL to the default error tracer. ⌋()

**8.4.1 LinIf\_MainFunction\_<LinIfChannel.ShortName>**

*Service Name* LinIf\_MainFunction\_<LinIfChannel.ShortName>

*Description* The main processing function of the LIN Interface.

void

)

Channel Identification of the LIN channel

The LIN Driver will call this function to report a detected error event during header or response processing. This function is only applicable for LIN slave nodes (available

**[SWS\_LinIf\_00855]** ⌈If development error detection is enabled and an invalid value for Channel is given, the function LinIf\_LinErrorIndication shall report

**[SWS\_LinIf\_00866]** ⌈The function LinIf\_LinErrorIndication is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* LinIf.h

parameter LinIfNodeType.⌋()

<span id="page-108-0"></span>**8.4 Scheduled functions**

<span id="page-108-1"></span>reentrant.

*Syntax*

**[SWS\_LinIf\_00384]**⌈

*Service ID [hex]* 0x80

*(in)*

110 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

this callout shall be called.

This chapter defines all interfaces that are required to fulfill the core functionality.

*Available via* SchM\_LinIf.h

channel (LinIfChannel). ⌋ ()

<span id="page-109-0"></span>master nodes. ⌋ ()

**8.5 Expected Interfaces**

**8.5.1 Mandatory Interfaces**

**[SWS\_LinIf\_00359]**⌈

Det\_Report-

*API Function Header* 

⌋(SRS\_BSW\_00373, SRS\_Lin\_01546, SRS\_Lin\_01561, SRS\_Lin\_01555)

LinIf\_Wakeup, and potentially also LinIf\_Init, LinTp\_Init and LinTp\_Shutdown.

shall exist once per LIN channel of the LIN Interface module. ⌋ ()

shall operate per LIN channel of the LIN Interface module. ⌋ ()

<span id="page-109-1"></span>In this chapter, all interfaces required from other modules are listed.

requirement is only applicable to LIN master nodes. ⌋ ()

*File Description*

Design hint: The function LinIf\_MainFunction\_<LinIfChannel.ShortName> may be interrupted by other LIN Interface functions. Critical areas that are also modified by other functions shall be protected. Other LIN Interface API calls that may touch the same resources are the LinIf\_GotoSleep, LinIf\_Transmit, LinIf\_ScheduleRequest and

**[SWS\_LinIf\_00725]** ⌈The function LinIf\_MainFunction\_<LinIfChannel.ShortName>

**[SWS\_LinIf\_00726]** ⌈The function name of each instance of the LinIf MainFunction shall be LinIf\_MainFunction\_<LinIfChannel.ShortName> where <LinIfChannel.ShortName> corresponds to the Short Name of the respective LIN

**[SWS\_LinIf\_00473]** ⌈The function LinIf\_MainFunction\_<LinIfChannel.ShortName>

**[SWS\_LinIf\_00286]** ⌈The function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall poll the Schedule Table Manager which frame shall be transported. This

**[SWS\_LinIf\_00287]** ⌈Only the function LinIf\_MainFunction\_<LinIfChannel.ShortName> shall process the transportation (transmission and reception) of frames. This requirement is only applicable to LIN

Sets the channel state to LIN\_CH\_SLEEP, enables the wake-up detection and optionally sets the LIN hardware unit to reduced power

Function called by LinTP to request a mode for the corresponding LIN channel. The LinTp\_Mode correlates to the LIN schedule table that

SignalId with the signal referenced by the SignalDataPtr parameter.

The service instructs the driver to transmit a go-to-sleep-command on

Sends a LIN header and a LIN response, if necessary. The direction of the frame response (master response, slave response, slave-to-slave

The LinIf will call this callback when the go to sleep command is

LinSM.h The LinIf will call this callback when the go to sleep command is sent successfully or not sent successfully on the network.

LinSM.h The LinIf module will call this callback when the new requested

received on the network or a bus idle timeout occurs.

operation mode (if supported by HW).

OPERATIONAL.

wake up pulse.

*File Description*

should be used.

Det\_ReportError Det.h Service to report development errors.

channel.

Lin\_GetStatus Lin.h Gets the status of the LIN driver.

BswM\_ LinTp.h

Lin\_Wakeup Lin.h Generates a wake up pulse and sets the channel state to LIN\_CH\_

Internal Lin.h Sets the channel state to LIN\_CH\_OPERATIONAL without generating a

This chapter defines all interfaces, which are required to fulfill an optional

Signal Com.h The service Com\_SendSignal updates the signal object identified by

Wakeup Lin.h This function checks if a wakeup has occurred on the addressed LIN

communication) is provided by the PduInfoPtr.

Only used for LIN master nodes.

Only used for LIN master nodes.

the addressed LIN channel. Only used for LIN master nodes.

111 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Only applicable for LIN slave nodes.

schedule table is active.

Lin\_GoTo-

Lin\_Wakeup-

<span id="page-110-0"></span>⌋()

SleepInternal Lin.h

**8.5.2 Optional interfaces**

functionality of the module.

**[SWS\_LinIf\_00360]**⌈

BswM\_LinTp\_- RequestMode

Com\_Send-

Lin\_Check-

Lin\_GoToSleep Lin.h

Lin\_SendFrame Lin.h

SleepIndication LinSM.h

LinSM\_Goto-Sleep-Confirmation

LinSM\_Goto-

LinSM\_- Schedule-Request-Confirmation

*API Function Header* 

112 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

invoked with TpSduLength equal to 0.

Confirmation LinSM.h The LinIf will call this callback when the wake up signal command is sent not successfully/successfully on the network.

Trcv.h Notifies the calling function if a wakeup is detected.

Trcv.h API detects the actual software state of LIN transceiver driver.

transceiver hardware.

LinFrame Mirror.h Reports a received or transmitted LIN frame.

interface module.

changing PduInfoPtr.

given in the parameter OpMode.

events on the addressed network.

This API provides the reason for the wakeup that the LIN transceiver has detected in the parameter "Reason". The ability to detect and differentiate the possible wakeup reasons depends strongly on the LIN

The internal state of the LIN transceiver driver is switched to mode

This API enables, disables and clears the notification for wakeup

Indication of a received PDU from a lower layer communication

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without

The lower layer communication interface module confirms the

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

Called after an I-PDU has been received via the TP API, the result

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when

This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful

indicates whether the transmission was successful or not.

transmission of a PDU, or the failure to transmit a PDU.

written to the position indicated by bufferSizePtr.

LinSM\_Wakeup-

LinTrcv\_Check-

LinTrcv\_Get-BusWuReason

LinTrcv\_GetOp-

LinTrcv\_SetOp-

LinTrcv\_Set-WakeupMode

Mirror\_Report-

PduR\_LinIfRx-Indication

PduR\_LinIf-TriggerTransmit

PduR\_LinIfTx-Confirmation

PduR\_LinTp-CopyRxData

PduR\_LinTp-CopyTxData

PduR\_LinTpRx-Indication

PduR\_LinTp-StartOf-Reception

PduR\_LinTpTx-Confirmation

Lin

Lin Trcv.h

Lin

Lin Trcv.h

Lin Trcv.h

PduR\_ LinIf.h

PduR\_ LinIf.h

PduR\_ LinIf.h

PduR\_ LinTp.h

PduR\_ LinTp.h

PduR\_ LinTp.h

PduR\_ LinTp.h

PduR\_ LinTp.h

or not.

Wakeup

Mode

Mode

113 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

*Description* The LinIf will call this function when the schedule table change request has been

In this chapter, all interfaces are listed, where the target function of any upper layer to be called has to be set up by configuration. These call-out services are specified and implemented in the upper communication modules, which use the LIN Interface according to the AUTOSAR BSW architecture. The specific call-out notification is specified in the corresponding SWS document (see chapter [3 Related

As far the interface name is not specified to be mandatory, no call-out is performed, if no API name is configured. This chapter describes only the content of notification of the call-out, the call context inside the LIN Interface and exact time by the call event.

**<User>\_NotificationName** – This condition is applied for such interface services that will be implemented in the upper layer ('user') and called by the LIN Interface. This condition displays the symbolic name of the functional group in a call-out service in the corresponding upper layer. Each upper layer can define no, one or several call-

void < User >\_ScheduleRequestConfirmation (

channel Identification of the LIN channel

ScheduleTableIdx Index of the scheduled table

LinIf\_SchHandleType ScheduleTableIdx

out services for the same functionality (i.e. transmit confirmation).

NetworkHandleType channel,

**8.5.3.1 <User>\_ScheduleRequestConfirmation**

*Service Name* < User >\_ScheduleRequestConfirmation

)

performed.

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* configurable

*Parameters (in)*

*Parameters* 

⌋()

<span id="page-112-0"></span>⌋()

**8.5.3 Configurable interfaces**

documentation]).

**[SWS\_LinIf\_00520]**⌈

*Syntax*

114 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

void < User >\_WakeupConfirmation ( NetworkHandleType channel,

Configuration of <User>\_ScheduleRequestConfirmation: The name of the API <User>\_ScheduleRequestConfirmation which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter

void < User >\_GotoSleepConfirmation (

channel Identification of the LIN channel

successfully/successfully on the bus.

success True if goto sleep was successfully sent, false otherwise

*Description* The LinIf will call this function when the go to sleep command is sent not

Configuration of <User>\_GotoSleepConfirmation: The name of the API <User>\_GotoSleepConfirmation which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter

NetworkHandleType channel,

boolean success

LinIfScheduleRequestConfirmationUL.

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

LinIfGotoSleepConfirmationUL.

**[SWS\_LinIf\_00522]**⌈

*Syntax*

**8.5.3.3 <User>\_WakeupConfirmation**

)

*Service Name* < User >\_WakeupConfirmation

boolean success

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

**[SWS\_LinIf\_00521]**⌈

*Syntax*

**8.5.3.2 <User>\_GotoSleepConfirmation**

*Service Name* < User >\_GotoSleepConfirmation

115 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

*Description* The LinIf will call this callback when the go to sleep command is received on the network or a bus idle timeout occurs. Only applicable for LIN slave nodes.

*Sync/Async* Synchronous

channel Identification of the LIN channel

successfully/successfully on the bus.

void <User>\_GotoSleepIndication ( NetworkHandleType Channel

*(in)* Channel Identification of the LIN channel

success True if wakeup was successfully sent, false otherwise

*Description* The LinIf will call this function when the wake up signal command is sent not

Configuration of <User>\_WakeupConfirmation: The name of the API <User>\_WakeupConfirmation which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

LinIfWakeupConfirmationUL.

**[SWS\_LinIf\_00880]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Configurable

**8.5.3.4 <User>\_GotoSleepIndication**

*Service Name* <User>\_GotoSleepIndication

*Reentrancy* Reentrant for different Channels

)

*Sync/Async* Synchronous

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

116 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

Configuration of <User\_TriggerTransmit>: The name of the API <User\_TriggerTransmit> which will be called by the LIN Interface module shall be

**[SWS\_LinIf\_00722]** ⌈Configuration of <User\_TriggerTransmit>: If LinIfUserTxUL is

configured for the LIN Interface module by parameter LinIfTxTriggerTransmitUL.

set to PDUR, LinIfTxTriggerTransmitUL must be PduR\_LinIfTriggerTransmit. ⌋ ()

Configuration of <User>\_GotoSleepIndication: The name of the API <User>\_GotoSleepIndication which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter LinIfGotoSleepIndicationUL.

Std\_ReturnType <User\_TriggerTransmit> (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

NOT\_OK without changing PduInfoPtr.

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of copied bytes. E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be

used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

PduIdType TxPduId, PduInfoType\* PduInfoPtr

⌋()

**8.5.3.5 <User\_TriggerTransmit>**

*Name* <User\_TriggerTransmit>

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

*Available via* configurable

Std\_- Return-Type

*(out)* None

**[SWS\_LinIf\_00528]**⌈

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

117 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**8.5.3.6 <User\_TxConfirmation>**

*Service Name* <User\_TxConfirmation>

)

*Sync/Async* Synchronous

void <User\_TxConfirmation> (

PDU failed.

PDU, or the failure to transmit a PDU.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

Configuration of <User\_TxConfirmation>: The name of the API <User\_TxConfirmation> which will be called by the LIN Interface module shall be

**[SWS\_LinIf\_00723]** ⌈Configuration of <User\_TxConfirmation>: If LinIfUserTxUL is

configured for the LIN Interface module by parameter LinIfTxConfirmationUL.

set to PDUR, LinIfTxConfirmationUL must be PduR\_LinIfTxConfirmation. ⌋ ()

void <User\_RxIndication> ( PduIdType RxPduId,

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

PduIdType TxPduId, Std\_ReturnType result

**[SWS\_LinIf\_00529]**⌈

*Syntax*

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

**8.5.3.7 <User\_RxIndication>**

*Service Name* <User\_RxIndication>

)

*Sync/Async* Synchronous

**[SWS\_LinIf\_00530]**⌈

*Syntax*

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Description* Indication of a received PDU from a lower layer communication interface module.

Configuration of <User\_RxIndication>: The name of the API <User\_RxIndication> which will be called by the LIN Interface module shall be configured for the LIN

**[SWS\_LinIf\_00724]** ⌈Configuration of <User\_RxIndication>: If LinIfUserRxIndicationUL is set to PDUR, LinIfRxIndicationUL must be

The callout function <User\_ResponseErrorSignalChanged> is only applicable for LIN

void <User\_ResponseErrorSignalChanged> (

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

Channel Identification of the LIN channel.

NetworkHandleType Channel, boolean RespErrSigValue

118 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

RespErrSig Current value of the response error signal. True if the signal is

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

PduR\_LinIfRxIndication. ⌋ ()

**8.5.3.8 Callout definitions**

slave node.

*Syntax*

**[SWS\_LinIf\_00856]**⌈

*Service ID [hex]* 0x74

*Parameters (in)*

*Sync/Async* Synchronous

RxPdu

Pdu InfoPtr

Id ID of the received PDU.

PDU.

Interface module by parameter LinIfRxIndicationUL.

**8.5.3.8.1 <User\_ResponseErrorSignalChanged>**

*Service Name* <User\_ResponseErrorSignalChanged>

)

*(in)*

⌋()

119 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

*Return value* boolean True if a positive response shall be transmitted, false if no response

Value set to 1, false otherwise.

*Description* Notifies the change of the response error signal with the new value.

Configuration of <User\_ResponseErrorSignalChanged>: The name of the API <User\_ResponseErrorSignalChanged> which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter

The callout function <User\_SaveConfigurationRequest> is only applicable for LIN

boolean <User\_SaveConfigurationRequest> (

NetworkHandleType Channel

shall be transmitted.

*Description* Notifies the reception of a SaveConfiguration request. Only applicable for LIN slave nodes.

Only applicable for LIN slave nodes.

*Parameters* 

*Parameters* 

⌋()

slave node.

*Syntax*

*Parameters* 

**[SWS\_LinIf\_00857]**⌈

*Service ID [hex]* 0x75

*(inout)* None

*Parameters (out)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* LinIf\_Externals.h

This callout is optional, see [SWS\\_LinIf\\_00766](#page-53-3)**.**

LinIfResponseErrorSignalChangedCallout.

**8.5.3.8.2 <User\_SaveConfigurationRequest>**

*Service Name* <User\_SaveConfigurationRequest>

*Parameters (in)* Channel Identification of the LIN channel.

)

Only applicable for LIN slave nodes.

120 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

This callout is optional, depending if the SaveConfiguration node configuration service is directly supported (configuration parameter LinIfSaveConfigurationCallout).

Configuration of <User\_SaveConfigurationRequest>: The name of the API <User\_SaveConfigurationRequest> which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter

Note: The functions LinIf\_GetConfiguredNAD and LinIf\_GetPIDTable are intended to be used after reception of a SaveConfiguration request to read the current LIN

*Available via* LinIf\_Externals.h

LinIfSaveConfigurationCallout.

configuration.

⌋()

121 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

This chapter shows use cases for LIN communication and API usage. As the communication is in real-time, it is not easy to show the real-time behavior in the UML dynamic diagrams. It is advisable to read the corresponding descriptive text to

To show the behavior of the modules in the different use cases, there are local function calls made to show what is done and when to get information. It is not mandatory to use these local functions. They are here just to make the use cases

Note that all parameters and return types are omitted to make the diagrams easier to read and understand. If needed for clarification the parameter value or return value

The following use case shows the transmission of a LIN frame. The first call of the LinIf\_MainFunction\_<LinIfChannel.ShortName> requests transmission of the header and the response. During the second call, the frame is under transmission. In the third call of the LinIf\_MainFunction\_<LinIfChannel.ShortName>, the frame is finished.

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<LinIfChannel.ShortName> gets the frame to

The CopyBuffer call is to show that the copying of the SDU is made in the LIN Driver

The dynamic diagram in [Figure 7](#page-121-0) does not show any timing information. The timing

<span id="page-120-0"></span>**9 Sequence diagrams**

each UML diagram.

more understandable.

**9.1 Frame Transmission**

<span id="page-120-2"></span>**9.1.1 Frame transmission in master nodes**

send and the delay to the next frame.

and not in the LIN Interface.

This chapter is only applicable to LIN master nodes.

information is depicted in **[Figure 8](#page-122-1)** following the diagram.

<span id="page-120-1"></span>are shown.

«module» Lin

Lin\_GetStatus(): LIN\_TX\_OK

Lin\_GetStatus(Channel, Lin\_SduPtr)

Lin\_SendFrame(Channel, PduInfoPtr)

«module» LinIf

RequestFrame()

122 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-121-0"></span>**Figure 7 – Frame transmission (master node)**

BSW Task (OS task or cyclic call)

«module» LinIf User

LinIf\_MainFunction\_<ChannelId>()

<User\_TriggerTransmit>(TxPduId, PduInfoPtr): Std\_ReturnType

SetupBuffer()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<User\_TxConfirmation>(TxPduId, Result)

AUTOSAR CP R22-11

CopyBuffer()

123 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 8 – Timing information for transmitted frame**

Header Response

The following use case shows the transmission of a LIN frame. After a received LIN header is indicated by the LIN driver, the PID is evaluated (shown by function EvaluatePID). If it's determined to belong to a transmission frame, the transmission response data is requested from upper layer. The buffer to which SduPtr member in PduPtr parameter points to can be directly passed to let the upper layer copy the transmission data to the provided buffer. The LIN interface informs the driver about the response type by setting the appropriate members of PduPtr (shown by function

The CopyBuffer call is to show that the copying of the SDU is made in the LIN Driver

<span id="page-122-0"></span>**9.1.2 Frame transmission in slave nodes**

action.

SetPduPtrValues).

First call of LinIf\_MainFunction \_<LinIfChannel.Sho rtName> – Lin\_SendFrame is

Bus activity

<span id="page-122-1"></span>called.

and not in the LIN Interface.

This chapter is only applicable to LIN slave nodes.

Second call of LinIf\_MainFunction \_<LinIfChannel.Sho rtName> – no AUTOSAR CP R22-11

Third call of LinIf\_MainFunction\_< LinIfChannel.ShortNa me> – Lin\_GetStatus is called to check the status of the

ticks

response.

Interrupt()

CopyBuffer()

Interrupt()

«module» Lin

«module» LinIf

SetPduPtrValues()

EvaluatePID()

LinIf\_HeaderIndication(Channel, PduPtr)

LinIf\_TxConfirmation(Channel)

**Figure 9 – Frame transmission (slave node)**

The following use case shows the reception of a LIN frame. The first call of the LinIf\_MainFunction\_<LinIfChannel.ShortName> requests transmission of the header. During the second call, the frame is under transmission. In the third call, the frame is

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<LinIfChannel.ShortName> gets the frame to

The AllocateRxBuffer call is to show that the storage of the received frame is made in

«module» LinIf User

> <User\_TriggerTransmit>(TxPduId, PduInfoPtr): Std\_ReturnType

<User\_TxConfirmation>(TxPduId, Result)

<span id="page-123-0"></span>**9.2 Frame Reception**

<span id="page-123-1"></span>**9.2.1 Frame reception in master nodes**

send and the delay to the next frame.

the LIN Driver and not in the LIN Interface.

This chapter is only applicable to LIN master nodes.

finished (this call is called after the maximum frame length).

SetupBuffer()

124 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

AUTOSAR CP R22-11

«Peripheral» LinController/UART

«module» Lin

«module» LinIf

RequestFrame()

Lin\_GetStatus(Channel, Lin\_SduPtr)

Lin\_GetStatus(): LIN\_RX\_OK

Lin\_SendFrame(Channel, PduInfoPtr)

125 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

BSW Task (OS task or cyclic call)

«module» LinIf User

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<span id="page-124-0"></span>**9.2.2 Frame reception in slave nodes**

This chapter is only applicable to LIN slave nodes.

PduPtr (shown by function SetPduPtrValues).

the LIN Driver and not in the LIN Interface.

<User\_RxIndication>(RxPduId,

CopyBuffer()

**Figure 10 – Frame reception (master node)**

The following use case shows the reception of a LIN frame. After a received LIN header is indicated by the LIN driver, the PID is evaluated (shown by function EvaluatePID). If it's determined to belong to a reception frame, the LIN interface informs the driver about the response type by setting the appropriate members of

The AllocateRxBuffer call is to show that the storage of the received frame is made in

PduInfoPtr)

AUTOSAR CP R22-11

AllocateRxBuffer()

Lin\_Interrupt()

AllocateRxBuffer()

Lin\_Interrupt()

«module» Lin

«module» LinIf

LinIf\_HeaderIndication(Channel, PduPtr)

LinIf\_RxIndication(Channel, Lin\_SduPtr)

**Figure 11 – Frame reception (slave node)**

The third direction for a LIN frame is that two slaves communicate with each other. In this case, the master (LIN Interface) transmits the header and one slave transmits the response. The difference between the transmit direction is that the master does not monitor the response of the frame. Therefore, the frame header is transmitted

EvaluatePID()

SetPduPtrValues()

«module» LinIf User

<User\_RxIndication>(RxPduId, PduInfoPtr)

<span id="page-125-0"></span>**9.3 Slave to slave / Irrelevant communication**

<span id="page-125-1"></span>**9.3.1 Slave to slave communication in master nodes**

This chapter is only applicable to LIN master nodes.

CopyBuffer()

and no further action is made.

126 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

AUTOSAR CP R22-11

«Peripheral» LinController/UART

«Peripheral» LinController/UART

Lin\_Interrupt()

127 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 13 – Irrelevant communication (slave node)**

«module» LinIf

**Figure 12 – Slave to slave communication (master)**

The third direction for a LIN frame is that the frame is not relevant for the slave node and is ignored. After a received LIN header is indicated by the LIN driver, the PID is evaluated (shown by function EvaluatePID). If it's determined to belong to an irrelevant frame, the LIN interface informs the driver about the response type by setting the appropriate members of PduPtr (shown by function SetPduPtrValues). No

> «module» Lin

RequestFrame()

Lin\_SendFrame(Channel, PduInfoPtr)

BSW Task (OS task or cyclic call)

further action is made.

«module» LinIf

LinIf\_MainFunction\_<ChannelId>()

<span id="page-126-0"></span>**9.3.2 Irrelevant communication in slave nodes**

This chapter is only applicable to LIN slave nodes.

LinIf\_HeaderIndication(Channel, PduPtr)

SetPduPtrValues()

EvaluatePID()

AUTOSAR CP R22-11

«module» Lin

128 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

3. Two or more slaves answers so that there is a collision on the bus

**Figure 14 – Sporadic frame (master node)**

<span id="page-127-0"></span>**9.4 Sporadic frame (Master only)**

«module» LinIf User

<span id="page-127-1"></span>**9.5 Event-triggered frame**

2. One slave node answers

All three use cases are shown below.

1. No answer

<span id="page-127-2"></span>**9.5.1 Event-triggered frame in master nodes**

This chapter is only applicable to LIN master nodes.

There are three results for an event-triggered frame:

frames are handled like unconditional reception frames.

the LIN Interface. There is one flag for each sporadic frame.

This chapter is only applicable to LIN master nodes. For LIN slave nodes, sporadic

The following use case shows an upper layer requesting transmission of a sporadic frame. Actually, this call does not initiate the transmission of the frame since the schedule table must be followed. It just marks the frame for transmission. When the sporadic slot (note that the schedule entry for a sporadic frame is a slot and not a frame) is due in the schedule table, the LinIf\_MainFunction\_<LinIfChannel.ShortName> transmits the sporadic frame as a

normal transmitted frame and according to the priority rules for sporadic frames.

LinIf\_Transmit(LinTxPduId, PduInfoPtr)

The CheckId function is to show that the LIN Interface must check what frame is passed (convert the ID from the upper layer to the correct PID) from the upper layer.

The SetFlag function is a local function to flag the sporadic frame for transmission in

«module» LinIf

CheckId()

SetFlag()

«module» Lin

AllocateRxBuffer()

129 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The following use case shows the transmission of an event-triggered frame header

**Figure 15 – Event-triggered frame with no answer (master node)**

The following use case shows the transmission of an event-triggered frame header

The first call of the LinIf\_MainFunction\_<LinIfChannel.ShortName> requests transmission of the header. During the second call, the frame is under transmission. In the third call, the frame is finished (this call is called after the maximum frame

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<LinIfChannel.ShortName> gets the frame to

The AllocateRxBuffer call is to show that the storage of the received SDU is made in

No slave responds to the event-triggered frame header. The LinIf\_MainFunction\_<LinIfChannel.ShortName> recognizes this situation and takes

Lin\_SendFrame(Channel, PduInfoPtr)

Lin\_GetStatus(): LIN\_RX\_NO\_RESPONSE

Lin\_GetStatus(Channel, Lin\_SduPtr)

no action since this is not considered to be a communication error.

«module» LinIf

RequestFrame()

**9.5.1.1 With no answer**

send and the delay to the next frame.

the LIN Driver and not in the LIN Interface.

LinIf\_MainFunction\_<ChannelId>()

**9.5.1.2 With answer (No collision)**

with a response from one slave.

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

and no response.

BSW Task (OS task or cyclic call)

length).

«module» Lin

AllocateRxBuffer()

Lin\_GetStatus(Channel, Lin\_SduPtr)

Lin\_SendFrame(Channel, PduInfoPtr)

Lin\_GetStatus(): LIN\_RX\_OK

ResolvePid()

130 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The following use case shows the transmission of an event-triggered frame header with a response from more than one slave. This means that there is a collision in the

**Figure 16 – Event-triggered frame with answer (no collision) (master node)**

The first call of the LinIf\_MainFunction\_<LinIfChannel.ShortName> requests transmission of the header. During the second call, the frame is under transmission. In the third call, the frame is finished (this call is called after the maximum frame

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<LinIfChannel.ShortName> gets the frame to

The AllocateRxBuffer call is to show that the storage of the received SDU is made in

«module» LinIf

RequestFrame()

The ResolvePid call is to show that the received PID in the first data field is

<User\_RxIndication>(RxPduId, PduInfoPtr)

CopyBuffer()

length).

BSW Task (OS task or cyclic call)

**9.5.1.3 With collision**

response field.

send and the delay to the next frame.

the LIN Driver and not in the LIN Interface.

converted to the PduId that upper layer understands.

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

«module» LinIf User

«module» Lin

AllocateRxBuffer()

131 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

The following use case shows an upper layer requesting transmission of an eventtriggered frame. It just marks the frame for transmission. When the header of the

**Figure 17 – Event-triggered frame with collision (master node)**

Lin\_GetStatus(): LIN\_RX\_ERROR

Lin\_GetStatus(Channel, Lin\_SduPtr)

ChangeToCollisionResolvingSchedule()

Lin\_SendFrame(Channel, PduInfoPtr)

The first call of the LinIf\_MainFunction\_<LinIfChannel.ShortName> requests transmission of the header. During the second call, the frame is under transmission. In the third call, the frame is finished (this call is called after the maximum frame

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The LinIf\_MainFunction\_<LinIfChannel.ShortName> gets the frame to

The AllocateRxBuffer call is to show that the storage of the received SDU is made in

The local function ChangeToCollisionResolvingSchedule switches to the corresponding collision resolving schedule table to enable sporadic transmission

RequestFrame()

«module» LinIf

length).

from slave.

BSW Task (OS task or cyclic call)

send and the delay to the next frame.

the LIN Driver and not in the LIN Interface.

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<span id="page-130-0"></span>**9.5.2 Event-triggered frame in slave nodes**

This chapter is only applicable to LIN slave nodes.

LinIf\_MainFunction\_<ChannelId>()

«module» Lin

132 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 18 – Event-triggered frame (slave node)**

event-triggered frame is received for which the associated response is pending, the transmission is requested from upper layer like for an unconditional transmission

The CheckId function is to show that the LIN Interface must check what frame is passed (convert the ID from the upper layer to the correct PID) from the upper layer.

The SetFlag function is a local function to flag the event-triggered frame for transmission in the LIN Interface. There is one flag for each event-triggered frame.

The CopyPID function is to show that that the LIN Interface must copy the PID of the

The ClearFlag function is a local function to clear the pending flag of an event-

CheckId()

SetFlag()

EvaluatePID()

CopyPID()

ClearFlag()

LinIf\_HeaderIndication(Channel, PduPtr)

LinIf\_TxConfirmation(Channel)

«module» LinIf

requested event-triggered frame to the first byte of the payload data.

triggered frame after successful transmission.

LinIf\_Transmit(LinTxPduId, PduInfoPtr)

<User\_TriggerTransmit>(TxPduId, PduInfoPtr) :Std\_ReturnType

<User\_TxConfirmation>(TxPduId, Result)

SetupBuffer()

«module» LinIf User

frame.

133 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-132-0"></span>**9.6 Transport Protocol message transmission**

diagram and it has the same behavior as frame transmission.

parameter LinTpScheduleChangeDiag)

The following diagram [Figure 19](#page-133-0) shows the transmission of a TP message. The initiation of the message, the continuous copying of the data and the finish of the message are shown. The actual transmission of the MRF/SRF is not shown in the

The TP message start is always initiated by requesting to send the TP message from the PDU Router. For LIN master nodes, the schedule table change to the diagnostic request schedule is requested if a schedule table change is enabled by the

The TP message is finished after the last N-PDU (SF or CF) is transmitted. The PDU Router is notified of the completion of the message transmission. For LIN master nodes, the schedule table change to the diagnostic response schedule is requested if a schedule table change is enabled by the configuration parameter. (see the

configuration parameter. (see the parameter LinTpScheduleChangeDiag)

«module» LinSM

LinTpTxInfoPtr)

LinTp\_Transmit(LinTpTxSduId,

PduR\_LinTpCopyTxData(id, info, retry, availableDataPtr): BufReq\_ReturnType

PduR\_LinTpTxConfirmation(id, result)

BswM\_LinTp\_RequestMode(Network, LINTP\_DIAG\_RESPONSE)

BswM\_LinTp\_RequestMode(Network, LINTP\_DIAG\_REQUEST)

<span id="page-133-0"></span>134 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 19 –Transport Protocol message transmission**

«module» PduR

LinSM\_ScheduleRequest(network, schedule)

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinSM\_ScheduleRequest(network, schedule)

BSW Task (OS task or cyclic call)

[TP message transmission]

loop

[Ending TP message]

alt TP status [Starting TP message] «module» BswM

opt Schedule table change is enabled

opt Schedule table change is enabled

AUTOSAR CP R22-11

LinIf\_ScheduleRequest(Channel,

Schedule)

LinIf\_ScheduleRequest(Channel,

Schedule)

«module» LinIf

135 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-134-0"></span>**9.7 Transport Protocol message reception**

the same behavior as frame reception.

API PduR\_LinTpCopyRxData.

LinTpScheduleChangeDiag)

SRF.

The following diagram [Figure 20](#page-135-2) shows the reception of a TP message. The initiation of the message, the continuous copying of the data and the finish of the message are shown. The actual reception of the MRF/SRF is not shown in the diagram and it has

The TP message start is always initiated by receiving a SF or FF from the LIN Driver. In addition, if a SF or FF is received when there is an ongoing reception, a new TP message reception is initiated. Incoming data is provided to the PDU Router via the

The continuous reception of the message is made by copying the N-SDU from the

The TP message is finished after the last N-PDU (SF or CF) is received. The PDU Router is notified of the reception of the complete message. For LIN master nodes, the schedule table change to the applicative schedule is requested if a schedule table change is enabled by the configuration parameter. (see the parameter

136 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 20 – Transport Protocol message reception**

«module» PduR

LinIf\_MainFunction\_<ChannelId>()

BSW Task (OS task or cyclic call)

alt TP status

[TP message reception]

loop

[TP message finish]

<span id="page-135-2"></span><span id="page-135-0"></span>**9.8 Go to sleep process**

<span id="page-135-1"></span>**9.8.1 Go to sleep process in master nodes**

This chapter is only applicable to LIN master nodes.

[TP reception message start / buffer request]

«module» BswM

opt Schedule table change is enabled

Std\_ReturnType

LinSM\_ScheduleRequest(network, schedule):

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

AUTOSAR CP R22-11

«module» LinIf

LinIf\_ScheduleRequest(Channel,

Close Connection()

Schedule)

PduR\_LinTpRxIndication(id,

PduR\_LinTpCopyRxData(id, info, bufferSizePtr):

result)

BswM\_LinTp\_RequestMode(Network, LINTP\_APPLICATIVE\_SCHEDULE)

BufReq\_ReturnType

BufReq\_ReturnType

«module» LinSM

PduR\_LinTpStartOfReception(id, info, TpSduLength, bufferSizePtr): BufReq\_ReturnType

PduR\_LinTpCopyRxData(id, info, bufferSizePtr):

«module» Lin

Lin\_GoToSleep(Channel)

Lin\_GoToSleepInternal(Channel)

Lin\_GetStatus(Channel, Lin\_SduPtr)

LinTrcv\_SetOpMode(LinNetwork, LINTRCV\_TRCV\_MODE\_SLEEP)

SetMode()

Lin\_GetStatus(): LIN\_CH\_SLEEP

<span id="page-136-0"></span>137 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 21 – Go-to-sleep command process (master nodes)**

This use case in [Figure 21](#page-136-0) shows the execution of the LinIf\_GotoSleep command.

Note that the LIN Interface sets the state to sleep even if the status is failure.

is due.

BSW Task (OS task or cyclic call)

> alt Channel state [channel is not in sleep mode]

[channel is in sleep mode]

«module» LinIf User

> LinIf\_GotoSleep(Channel): Std\_ReturnType

opt Transceiver Driver is supported

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_SetTrcvMode(Channel, LINTRCV\_TRCV\_MODE\_SLEEP)

<User>\_GotoSleepConfirmation(channel, TRUE)

The LinIf\_MainFunction\_<LinIfChannel.ShortName> that is executed subsequent to the LinIf\_GotoSleep call is to show that the go-to-sleep command is not executed immediately. The go-to-sleep command is transmitted when the next schedule entry

> «module» LinIf

AUTOSAR CP R22-11

«module» LinTrcv

«module» Lin

LinTrcv\_SetOpMode(LinNetwork, LINTRCV\_TRCV\_MODE\_SLEEP)

Lin\_GoToSleepInternal(Channel)

SetMode()

138 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 22 – Go-to-sleep process (slave node)**

The wake-up use cases are described in chapter 9 of the AUTOSAR Specification of

1. The first shows when the upper layer request wake-up of the LIN cluster AND

2. The second shows when the upper layer request wake-up of the LIN cluster

<span id="page-137-0"></span>**9.8.2 Go to sleep process in slave nodes**

«module» LinIf User

opt Transceiver Driver is supported

<span id="page-137-3"></span><span id="page-137-1"></span>**9.9 Wake up request**

<span id="page-137-2"></span>the ECU State Manager [\[9\].](#page-14-5)

**9.10Internal wake-up**

the cluster is in sleep.

AND the cluster is awake.

There are two different use cases in [Figure 23:](#page-138-0)

LinIf\_GotoSleep(Channel): Std\_ReturnType

This chapter is only applicable to LIN slave nodes.

<User>\_GotoSleepIndication(channel)

LinIf\_SetTrcvMode(Channel, LINTRCV\_TRCV\_MODE\_SLEEP)

<User>\_GotoSleepConfirmation(channel, TRUE)

This use case in [Figure 22](#page-137-3) shows the execution of the sleep transition, either caused by reception of a go-to-sleep command or by the detection of a bus idle condition.

> «module» LinIf

AUTOSAR CP R22-11

«module» LinTrcv

«module» Lin

Lin\_Wakeup(Channel)

LinTrcv\_SetOpMode(LinNetwork, LINTRCV\_TRCV\_MODE\_NORMAL)

«module» LinIf

«module» LinIf User

<span id="page-138-0"></span>opt Transceiver Driver is supported

LinIf\_MainFunction\_<ChannelId>()

TRUE)

<User>\_WakeupConfirmation(channel,

LinIf\_SetTrcvMode(Channel, LINTRCV\_TRCV\_MODE\_NORMAL)

LinIf\_Wakeup(Channel)

LinIf\_Wakeup(Channel)

alt Bus Status [bus is asleep]

[bus is awake]

BSW Task (OS task or cyclic call)

139 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 23 – Internal wake-up**

AUTOSAR CP R22-11

«module» LinTrcv

140 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-139-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

**10.2Containers and configuration parameters**

meanings of the parameters describe chapter [7](#page-27-0) and chapter [8.](#page-76-0)

<span id="page-139-3"></span>sector may be reflashed after the ECU is placed in the vehicle.

containers.

<span id="page-139-1"></span>LIN TP.

<span id="page-139-2"></span>*SWS\_BSWGeneral.*

memory. ⌋ ()

Interface.

**10.2.1 Configuration Tool**

possible to do lots of checking offline.

**10.3LinIf\_Configuration**

<span id="page-139-4"></span>error detection is enabled. ⌋ (SRS\_BSW\_00167)

The [Figure 24](#page-140-1) depicts the LIN Interface configuration.

In general, this chapter defines configuration parameters and their clustering into

The chapter [10.3](#page-139-4) specifies the structure (containers) and the parameters of the module LIN Interface. The chapter [10.4](#page-181-0) specifies published information of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_LinIf\_00374]** ⌈For post-build time support, the LIN Interface configuration structure LinIf\_Configuration shall be constructed so that it may be exchangeable in

Example: The LinIf\_Configuration is placed in a specific flash sector. This flash

A configuration tool will create a configuration structure that is understood by the LIN

The philosophy of the ISO 17987 specifications is that a LIN cluster is static. Therefore, many relations and behavior may be checked before the configuration is given to the LIN Interface. To avoid time consuming checking in the LIN Interface it is

**[SWS\_LinIf\_00375]** ⌈The LIN Interface shall not make any consistency check of the configuration in run-time in production software. It may be done if the development

LinIfDevErrorDetect: EcucBooleanParamDef

LinIfVersionInfoApi: EcucBooleanParamDef

LinIfTpSupported: EcucBooleanParamDef LinIfNcOptionalRequestSupported: EcucBooleanParamDef

LinIfMultipleDriversSupported: EcucBooleanParamDef

LinIfMultipleTrcvDriverSupported: EcucBooleanParamDef

LinIfResponseErrorSignalChangedCallout: EcucFunctionNameDef

LinIfSaveConfigurationCallout: EcucFunctionNameDef

LinIfTrcvDriverSupported: EcucBooleanParamDef

LinIfBusMirroringSupported: EcucBooleanParamDef

LIN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

LIN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

LIN\_SM: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

LIN\_SM: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter +parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

LinIfFrame: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

+subContainer

+literal

+literal

+literal

+literal

+literal

+literal

141 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

LinIfScheduleTable: EcucParamConfContainerDef

**Figure 24 – LIN Interface configuration**

LinIfScheduleRequestConfirmationUL: EcucEnumerationParamDef

LinIfGotoSleepConfirmationUL: EcucEnumerationParamDef

> LinIfWakeupConfirmationUL: EcucEnumerationParamDef

LinIfGotoSleepIndicationUL: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

LinIfMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

+parameter

+container

LinIfGeneral: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

**Description** Configuration of the LinIf (LIN Interface) module.

lowerMultiplicity = 0 upperMultiplicity = 1

LinIf: EcucModuleDef

LinIfGlobalConfig: EcucParamConfContainerDef

LinIfPublicCddHeaderFile: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1 maxLength = 32

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

**SWS Item** [ECUC\_LinIf\_00370]

**Module Name** LinIf

**Post-Build Variant Support** true

LinIfChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-140-1"></span><span id="page-140-0"></span>**10.3.1 LinIf**

upperMultiplicity = 1 lowerMultiplicity = 0

+container

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container contains the general parameters of LIN Interface

This container contains the global configuration parameters of the

142 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** This container contains the general parameters of LIN Interface module.

**Supported Config** 

**Included Containers**

LinIfGeneral 1

Config <sup>1</sup>

<span id="page-141-0"></span>**10.3.2 LinIfGlobalConfig**

**Parent Container** LinIf

**Configuration Parameters**

<span id="page-141-1"></span>**10.3.3 LinIfGeneral**

**Parent Container** LinIf

**Configuration Parameters**

**SWS Item** [ECUC\_LinIf\_00019]

**SWS Item** [ECUC\_LinIf\_00657]

**Parameter Name** LinIfBusMirroringSupported

**Container Name** LinIfGeneral

**Included Containers**

**SWS Item** [ECUC\_LinIf\_00020]

**Container Name Multiplicity Scope / Dependency**

**Container Name** LinIfGlobalConfig

COMPILE

module.

**Description** This container contains the global configuration parameters of the LinIf.

LinIfChannel 1..\* Describes each LIN channel the LinIf is connected to.

LinIf.

**Name Multiplicity Scope / Dependency**

**Variants**

**Container** 

LinIfGlobal-

States if Bus Mirroring is enabled in the LIN Interface or not. The reason for this parameter is to reduce the size of LIN Interface if the Bus Mirroring is not

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

143 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Link time** --

**Post-build time** --

**Parent Container** LinIfGeneral

used.

**Type** EcucBooleanParamDef

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00024]

**Parent Container** LinIfGeneral

**Parameter Name** LinIfMultipleDriversSupported

**Value Configuration Class**

**SWS Item** [ECUC\_LinIf\_00010]

**Parameter Name** LinIfDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** LinIfGeneral

**Value** 

**Class**

**Configuration** 

**Description**

States if multiple drivers are supported by the LIN Interface or not. The reason for this parameter is to reduce the size of LIN Interface if multiple drivers are

States if multiple transceiver drivers are supported by the LIN Interface or not. The reason for this parameter is to reduce the size of LIN Interface if multiple

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

144 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** States if the node configuration commands Assign NAD and Conditional

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Change NAD are supported.

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Scope /** 

**Dependency** scope: local

**Parent Container** LinIfGeneral

**SWS Item** [ECUC\_LinIf\_00025]

**Type** EcucBooleanParamDef

**Parameter Name** LinIfMultipleTrcvDriverSupported

transceiver drivers are not used.

**Value** 

**Class**

**Configuration** 

**Description**

**Post-Build** 

**Configuration** 

**Scope /** 

**Dependency** scope: local

**Parent Container** LinIfGeneral

**SWS Item** [ECUC\_LinIf\_00026]

**Parameter Name** LinIfNcOptionalRequestSupported

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** false

not used.

**Type** EcucBooleanParamDef

145 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only applicable when the channel contains a LinIfMaster

**Link time** --

**Post-build time** --

**Description** Defines header files for callback functions which shall be included in case of CDDs. Range of characters is 1.. 32.

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value Configuration** 

**Scope / Dependency**

**Class**

**Type** EcucBooleanParamDef

scope: local

container.

**SWS Item** [ECUC\_LinIf\_00631]

**Type** EcucStringParamDef

**Parent Container** LinIfGeneral

**Multiplicity** 0..\*

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_LinIf\_00656]

**Length** 1-32

**Parameter Name** LinIfPublicCddHeaderFile

146 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parameter Name** LinIfResponseErrorSignalChangedCallout

**Description** This parameter contains the name of the callout function that is called after a

response error signal change. Only applicable for LIN slave nodes.

**Pre-compile time** X All Variants

dependency: Only applicable when at least one channel contains a LinIfSlave

This parameter contains the name of the callout function that is called when a save configuration node configuration command is processed by this slave node. The service is only supported when this parameter is configured. Only applicable

**Link time** --

**Post-build time** --

**Parent Container** LinIfGeneral

**Type** EcucFunctionNameDef

scope: local

container.

for LIN slave nodes.

**SWS Item** [ECUC\_LinIf\_00651]

**Type** EcucFunctionNameDef

**Container** LinIfGeneral

**Parameter Name** LinIfSaveConfigurationCallout

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Value** false

**Scope /** 

**Regular** 

**Value** 

**Class**

**Configuration** 

**Dependency**

**Parent** 

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

**Scope /** scope: local

147 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Dependency** dependency: Only applicable when at least one channel contains a LinIfSlave

**Description** States if the TP is included in the LIN Interface or not. The reason for this

parameter is to reduce the size of LIN Interface if the TP is not used.

**Pre-compile time** X All Variants

States if transceiver driver support is included in the LIN Interface or not. The reason for this parameter is to reduce the size of LIN Interface if transceiver

**Link time** --

**Post-build time** --

container.

**SWS Item** [ECUC\_LinIf\_00045]

**Type** EcucBooleanParamDef

**Parameter Name** LinIfTpSupported

**Parent Container** LinIfGeneral

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Scope /** 

**Dependency** scope: local

**Parent Container** LinIfGeneral

**SWS Item** [ECUC\_LinIf\_00635]

**Parameter Name** LinIfTrcvDriverSupported

**Type** EcucBooleanParamDef

drivers are not used.

**Value** 

**Class**

**Configuration** 

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Configuration** 

**Scope /** 

**Dependency** scope: local

148 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**SWS Item** [ECUC\_LinIf\_00053]

**Parameter Name** LinIfVersionInfoApi

**Type** EcucBooleanParamDef

**Description** Switches the LinIf\_GetVersionInfo function ON or OFF.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parent Container** LinIfGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

LinChannelId: EcucIntegerParamDef symbolicNameValue = true

LinTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from LinTrcv)*

> LinTrcvChannelId: EcucIntegerParamDef symbolicNameValue = true

> > ComMChannelId: EcucIntegerParamDef symbolicNameValue = true max = 255 min = 0

> > > *(from ComM)*

*ARElement*

min = 0 max = 255 *(from LinTrcv)*

+parameter

Ecu Configuration Description Template

+parameter

ECUCDescriptionTemplate:: EcucModuleConfigurationValues

LinIfJitter: EcucFloatParamDef min = 0.0 max = 0.255

min = 0 max = 65535 *(from Lin)*

+parameter

+destination

149 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** Describes each LIN channel the LinIf is connected to.

LinIfChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> LinIfScheduleTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

LinIfTransceiverDrvConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> LinIfMaxFrameCnt: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

LinIfNodeType: EcucChoiceContainerDef

+subContainer

+parameter

**SWS Item** [ECUC\_LinIf\_00364]

**Container Name** LinIfChannel

**Post-Build Variant** false

**Parent Container** LinIfGlobalConfig

<span id="page-148-0"></span>**10.3.4 LinIfChannel**

+reference

+reference

+parameter

LinIfBusIdleTimeoutPeriod: EcucFloatParamDef min = 0.1 defaultValue = 4 max = INF

LinIfComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

LinIfCddRef: EcucForeignReferenceDef

+choice

+choice

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

LinIfMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+destination

LinIfSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 25 – LIN Interface Channel configuration**

LinIfChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

LinChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from Lin)*

LinIfTrcvIdRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 *(from ComM)*

+parameter

LinIfScheduleChangeNextTimeBase: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

VARIANT-PRE-COMPILE, VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Description** Bus idle timeout in seconds. According to the LIN protocol specification, the bus idle timeout period shall be in range [4, 10] seconds.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

150 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

CDD Complex Driver

LIN\_SM LIN State Manager

**Description** This parameter defines the upper layer (UL) module to which the confirmation of the goto-sleep command shall be sent.

**Multiplicity**

**Multiplicity** 

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default value** 4

**Post-Build Variant Value** true

**Scope /** 

**Dependency** scope: local

**Parent Container** LinIfChannel

**Multiplicity** 1

**Post-Build Variant** true

**SWS Item** [ECUC\_LinIf\_00601]

**Parameter Name** LinIfGotoSleepConfirmationUL

**Type** EcucEnumerationParamDef

**Value** 

**Class**

**Range**

**Configuration** 

**SWS Item** [ECUC\_LinIf\_00655]

**Type** EcucFloatParamDef

**Parent Container** LinIfChannel

**Range** [0.1 .. INF]

**Parameter Name** LinIfBusIdleTimeoutPeriod

**Pre-compile time** <sup>X</sup>

**Post-build time** --

**Link time** --

151 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Value Configuration Pre-compile** X VARIANT-PRE-COMPILE

**Description** Defines the interval of calls to main functions per channel in seconds.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This parameter defines the upper layer (UL) module to which the indication of the goto-sleep command shall be sent. Only used for LIN Slave nodes, ignored

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: Only applicable when the channel contains a LinIfSlave container.

**Value**

**Class**

**Description**

**Range**

**Value** 

**Class**

**Configuration** 

**Scope / Dependency**

**Value Configuration** 

**Scope / Dependency** scope: ECU

**Parent Container** LinIfChannel

**Multiplicity** 0..1

**Post-Build Variant Value** true

**SWS Item** [ECUC\_LinIf\_00652]

**Parameter Name** LinIfGotoSleepIndicationUL

**Type** EcucEnumerationParamDef

for master nodes.

CDD Complex Driver

**Post-build time** --

scope: ECU

**SWS Item** [ECUC\_LinIf\_00639]

**Type** EcucFloatParamDef

**Parent Container** LinIfChannel

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Range** ]0 .. INF[

**Parameter Name** LinIfMainFunctionPeriod

LIN\_SM LIN State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-LINK-TIME, VARIANT-POST-

152 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

main function. Only applicable for LIN Master nodes.

**Class time**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00636]

**Type** EcucIntegerParamDef

**Parameter Name** LinIfMaxFrameCnt

**Parent Container** LinIfChannel

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** LinIfChannel

**SWS Item** [ECUC\_LinIf\_00640]

**Parameter Name** LinIfScheduleChangeNextTimeBase

**Multiplicity** 

**Class**

**Description**

**Range** 0 .. 65535

**Link time** X

**Post-build time** --

BUILD

post-build loadable implementation using static memory allocation.

**Description** Maximum number of Frames. This parameter is needed only in case of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

BUILD

BUILD

Enables/disables the switch to a new schedule table at the start of the next time base after status check. True: LinIf selects a new schedule table in next

**Link time** X

**Post-build time** --

**Link time** X

**Post-build time** --

153 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only applicable when the channel contains a LinIfMaster

This parameter defines the upper layer (UL) module to which the confirmation of the successfully performed schedule table change shall be sent. Only

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: Only applicable when the channel contains a LinIfMaster

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** true

**Scope / Dependency**

**Value** 

**Class**

**Configuration** 

**Description**

**Range**

**Value** 

**Class**

**Post-Build** 

**Configuration** 

**Scope / Dependency**

**Type** EcucBooleanParamDef

scope: local

container.

**Parameter Name** LinIfScheduleRequestConfirmationUL

applicable to LIN master nodes.

**Post-build time** --

scope: ECU

container.

**Parameter Name** LinIfWakeupConfirmationUL

**SWS Item** [ECUC\_LinIf\_00602]

**Parent Container** LinIfChannel

CDD Complex Driver

LIN\_SM LIN State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE

**SWS Item** [ECUC\_LinIf\_00600]

**Type** EcucEnumerationParamDef

**Parent Container** LinIfChannel

**Multiplicity** 0..1

**Variant Value** true

154 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This parameter defines the upper layer (UL) module to which the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Reference to the CDD module description. This parameter is only required when LinIfWakeupConfirmationUL, LinIfScheduleRequestConfirmationUL, LinIf GotoSleepConfirmationUL and/or LinIfGotoSleepIndicationUL is set to CDD.

confirmation of the wake-up shall be sent.

CDD Complex Driver

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-build time** --

LIN\_SM LIN State Manager

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency** scope: ECU

**Parameter Name** LinIfCddRef

**Parent Container** LinIfChannel

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Scope /** 

**Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00003]

**SWS Item** [ECUC\_LinIf\_00637]

**Range**

**Class**

**Description**

**Type** EcucEnumerationParamDef

VARIANT-LINK-TIME, VARIANT-POST-

155 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Parameter Name** LinIfChannelRef

**Description** Reference to the channel definition in the LIN driver.

**Link time** X

**Post-build time** --

handles configured for the ComM.

**Type** Symbolic name reference to ComMChannel

**Post-build time** --

LinIfFrame 0..\* Generic container for all types of LIN frames.

LinIfNodeType 1 This container defines the LIN node type of this channel.

**time** <sup>X</sup> VARIANT-PRE-COMPILE

**Description** Unique handle to identify one LIN network. Reference to one of the network

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Describes a schedule table. Each LinIfChannel may have several schedule tables. Each schedule table can only be connected to one channel. Mandatory for LIN Master nodes. The SHORT-NAME of the

BUILD

**Type** Symbolic name reference to LinChannel

**Pre-compile** 

**Parent Container** LinIfChannel

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** LinIfChannel

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration** 

**Included Containers**

**Container** 

LinIfSchedule-Table 0..\*

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

**Class**

**SWS Item** [ECUC\_LinIf\_00626]

**Parameter Name** LinIfComMNetworkHandleRef

**Value Configuration** 

**Class**

LinIfScheduleTable container represents the symbolic name of the

0..1 This container contains the configuration parameters of each

schedule table.

underlying LIN Transceiver Driver.

**Description** This container defines the LIN node type of this channel.

LinIfMaster 0..1 Each Master can only be connected to one physical channel. This

LinIfSlave 0..1 Describes all parameters which are only relevant for a LIN Slave node.

could be compared to the Node parameter in a LDF file.

LinIf-

Transceiver-DrvConfig

<span id="page-155-0"></span>**10.3.5 LinIfNodeType**

**Container Choices**

**Container** 

**SWS Item** [ECUC\_LinIf\_00654]

**Name Multiplicity Scope / Dependency**

**Choice Container Name** LinIfNodeType

**Parent Container** LinIfChannel

156 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

157 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

min = 0 max = 255

+reference

+parameter

+subContainer

LinIfFixedFrameSduByte: EcucParamConfContainerDef lowerMultiplicity = 8 upperMultiplicity = 8

+choice

LinIfFramePriority: EcucIntegerParamDef

LinIfSubstitutionFrameRef: EcucReferenceDef

LinIfFrame: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

LinIfChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> LinIfChecksumType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfPduDirection: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfFixedFrameSdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> LinIfSubstitutionFrames: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LinIfFrameType: EcucEnumerationParamDef

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+destination

+subContainer

LinIfFrameId: EcucIntegerParamDef min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1 LinIfFrameIndex: EcucIntegerParamDef min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

UNCONDITIONAL: EcucEnumerationLiteralDef

SRF: EcucEnumerationLiteralDef

SPORADIC: EcucEnumerationLiteralDef

UNASSIGN: EcucEnumerationLiteralDef

FREE: EcucEnumerationLiteralDef

SAVE\_CONFIGURATION: EcucEnumerationLiteralDef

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

+parameter

+parameter

+reference

+reference

+parameter

CLASSIC: EcucEnumerationLiteralDef ENHANCED: EcucEnumerationLiteralDef

LinIfTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+choice

+choice

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

LinIfRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

LinIfSlaveToSlavePdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

MRF: EcucEnumerationLiteralDef

EVENT\_TRIGGERED: EcucEnumerationLiteralDef

ASSIGN: EcucEnumerationLiteralDef

ASSIGN\_NAD: EcucEnumerationLiteralDef

CONDITIONAL: EcucEnumerationLiteralDef

ASSIGN\_FRAME\_ID\_RANGE: EcucEnumerationLiteralDef

LinIfUserTxUL: EcucEnumerationParamDef

LinIfTxPduRef: EcucReferenceDef

LinIfRxPduRef: EcucReferenceDef

LinIfUserRxIndicationUL: EcucEnumerationParamDef

LinIfRxIndicationUL: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfFixedFrameSduByteVal: EcucIntegerParamDef

*A*

+destination

+destination

+literal

+literal

LinIfFixedFrameSduBytePos: EcucIntegerParamDef

min = 0 max = 255

min = 0 max = 7

LinIfInternalPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

LinIfTxPduId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

LinIfTxConfirmationUL: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfTxTriggerTransmitUL: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PDUR: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

+literal

+literal

*A*

*(from EcucPdu)*

PDUR: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

*A*

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

This parameter is optional because in case of sporadic frames it should

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

158 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 26 – LIN Interface Frame configuration**

**Description** Generic container for all types of LIN frames.

Type of checksum that the frame is using.

CLASSIC Classic

ENHANCED Enhanced

<span id="page-157-0"></span>**10.3.6 LinIfFrame**

**SWS Item** [ECUC\_LinIf\_00367]

**Container Name** LinIfFrame

**Parent Container** LinIfChannel

**Post-Build Variant Multiplicity** true

**SWS Item** [ECUC\_LinIf\_00005]

**Parameter Name** LinIfChecksumType

not be set.

**Type** EcucEnumerationParamDef

**Parent Container** LinIfFrame

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency** scope: local

**Parameter Name** LinIfFrameId

**Parent Container** LinIfFrame

**SWS Item** [ECUC\_LinIf\_00638]

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description**

**Range**

**Class**

159 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE

**Description** ID of the LIN frame. The Protected ID including parity is calculated by

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PID index of the frame. This index is used in the AssignFrameIdentifierRange node configuration service to identify the frame(s) to which a new PID shall be assigned. It corresponds to the order of the frames in the configurable frames list in the node attributes section of the LDF / NCF of the slave node. Only relevant

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

the generation tool.

**Multiplicity** 0..1

**Range** 0 .. 63

**Default value** --

**Post-Build Variant Value** true

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00653]

**Type** EcucIntegerParamDef

true

for LIN slave nodes.

**Parameter Name** LinIfFrameIndex

**Parent Container** LinIfFrame

**Multiplicity** 0..1

**Range** 0 .. 63

**Default value** --

**Variant Value** true

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Description**

**Class**

**Type** EcucIntegerParamDef

160 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Class Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

ASSIGN AssignFrameId

ASSIGN\_NAD AssignNAD

FREE FreeFormat

SPORADIC Sporadic slot

ASSIGN\_FRAME\_ID\_RANGE AssignFrameIdRange

CONDITIONAL Conditional Change NAD

EVENT\_TRIGGERED Event triggered frame

MRF Master Request Frame

SRF Slave Response Frame

SAVE\_CONFIGURATION SaveConfiguration

UNASSIGN UnassignFrameId

UNCONDITIONAL Unconditional Frame

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only applicable when the channel contains a LinIfSlave container.

This parameter defines the type of frame (e.g. sporadic frame). For master nodes, all frame types are permitted. A sporadic slot may be used by a set of unconditional frames in the role of substitution frames. For slave nodes, only following types are permitted: Uncondtional, MRF, SRF, Event-triggered. An event-triggered slot may be used by a set of unconditional frames in the role of

**Value** 

**Class**

**Configuration** 

**Scope / Dependency**

**Parameter** 

**Description**

**Range**

**Post-Build** 

**Configuration** 

**Value** 

**Variant Value** true

**Multiplicity** 1

**Parent** 

scope: local

substitution frames.

**Type** EcucEnumerationParamDef

**SWS Item** [ECUC\_LinIf\_00017]

**Name** LinIfFrameType

**Container** LinIfFrame

In case this is a fixed frame this is the SDU (response). This container represents an eight byte array. The Byte order shall be

List of sporadic frames that can be sent in a sporadic frame slot (master node) or list of unconditional frames that can be sent in an

MSB first. Only applicable to LIN master nodes.

In case this is a fixed frame this is the SDU (response). This container represents an eight byte array. The Byte order shall be MSB first. Only applicable to LIN master

event-triggered frame slot (slave node).

161 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

LinIfFixedFrameSduByte 8 This container represents a byte within the 8 byte array.

**Class Post-build time** X VARIANT-POST-BUILD

**Scope /** 

**Included Containers**

FrameSdu 0..1

**Container** 

LinIfFixed-

LinIfPdu-

Substitution-Frames

**Container** 

**Description**

**Parent** 

LinIf-

**Dependency** scope: local

**Name Multiplicity Scope / Dependency**

Direction 0..1 Direction of the frame

0..\*

<span id="page-160-0"></span>**10.3.7 LinIfFixedFrameSdu**

**SWS Item** [ECUC\_LinIf\_00012]

**Name** LinIfFixedFrameSdu

nodes.

<span id="page-160-1"></span>**10.3.8 LinIfFixedFrameSduByte**

**SWS Item** [ECUC\_LinIf\_00013]

**Container Name** LinIfFixedFrameSduByte

**Container Name Multiplicity Scope / Dependency**

**Container** LinIfFrame

**Configuration Parameters**

**Included Containers**

162 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Parent Container** LinIfFixedFrameSdu

**SWS Item** [ECUC\_LinIf\_00014]

**Parameter Name** LinIfFixedFrameSduBytePos

**Parent Container** LinIfFixedFrameSduByte

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 7

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00015]

**Parameter Name** LinIfFixedFrameSduByteVal

**Description** Byte value in the SDU (response) 8-byte array.

**Parent Container** LinIfFixedFrameSduByte

**Type** EcucIntegerParamDef

**Description** This container represents a byte within the 8 byte array.

**Description** Index of the Byte in the SDU (response) 8 byte array.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

163 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

List of sporadic frames that can be sent in a sporadic frame slot (master node) or list of unconditional frames that can be sent in an event-triggered frame slot (slave

**No Included Containers**

**Container Choices**

**Container** 

LinIfInternal-

LinIfSlaveTo-

**Container** 

**Description**

**Parent** 

SlavePdu 0..1

<span id="page-162-1"></span>**10.3.10 LinIfSubstitutionFrames**

**SWS Item** [ECUC\_LinIf\_00042]

**Container** LinIfFrame

**Configuration Parameters**

**Name** LinIfSubstitutionFrames

node).

**SWS Item** [ECUC\_LinIf\_00513]

**Parent Container** LinIfSubstitutionFrames

**Parameter Name** LinIfFramePriority

<span id="page-162-0"></span>**10.3.9 LinIfPduDirection**

**SWS Item** [ECUC\_LinIf\_00027]

**Description** Direction of the frame

Pdu 0..1 Represents a Diagnostic or Configuration frame : no Message ID (no PduId). Only applicable to LIN master nodes.

> Represents a slave-to-slave PDU/frame. Master does only send the header but doesn't receive the response. Only relevant for master

**Choice Container Name** LinIfPduDirection

**Parent Container** LinIfFrame

LinIfRxPdu 0..1 represents a received PDU/frame

nodes.

LinIfTxPdu 0..1 represents a transmitted PDU/frame

**Name Multiplicity Scope / Dependency**

164 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** Priority of sporadic frame in a master node or of event-triggered frame in

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Reference to an unconditional Frame that is used as sporadic frame in a master node or event-triggered frame in a slave node.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

slave node.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope /** 

**No Included Containers**

<span id="page-163-0"></span>**10.3.11 LinIfRxPdu**

**Dependency** scope: local

**Class**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00041]

**Parameter Name** LinIfSubstitutionFrameRef

**Parent Container** LinIfSubstitutionFrames

**Type** Reference to LinIfFrame

**SWS Item** [ECUC\_LinIf\_00035]

**Container Name** LinIfRxPdu

This parameter defines the name of the <User\_RxIndication>. This parameter

If LinIfUserRxIndicationUL equals PDUR, the name of the <User\_Rx Indication> is fixed. If LinIfUserRxIndicationUL equals CDD, the name of the

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This parameter defines the upper layer (UL) module to which the indication of the successfully received LinIfRxPdu has to be routed via <User\_Rx

depends on the parameter LinIfUserRxIndicationUL.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<User\_RxIndication> is selectable.

**Post-build time** --

**Post-build time** --

165 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Parent Container** LinIfPduDirection

**SWS Item** [ECUC\_LinIf\_00055]

**Parameter Name** LinIfRxIndicationUL

**Type** EcucFunctionNameDef

**Parent Container** LinIfRxPdu

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Description**

**Multiplicity** 1

**Scope /** 

**Dependency** scope: ECU

**Parent Container** LinIfRxPdu

**SWS Item** [ECUC\_LinIf\_00610]

**Parameter Name** LinIfUserRxIndicationUL

Indication>.

**Description**

**Configuration Parameters**

**Description** represents a received PDU/frame

166 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Type** EcucEnumerationParamDef

CDD Complex Driver

**Description** Reference to the PDU that is received in this frame.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PDUR Pdu Router

**Post-build time** --

**SWS Item** [ECUC\_LinIf\_00036]

**Parameter Name** LinIfRxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_LinIf\_00049]

**Parent Container** LinIfPduDirection

**Description** represents a transmitted PDU/frame

**Container Name** LinIfTxPdu

**Parent Container** LinIfRxPdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-165-0"></span>**10.3.12 LinIfTxPdu**

**Configuration Parameters**

**Range**

**Value** 

**Class**

**Configuration** 

**Post-Build Variant Value** true

**Scope /** 

**Dependency** scope: ECU

This parameter defines the name of the <User\_TxConfirmation>. This parameter depends on the parameter LinIfUserTxUL. If LinIfUserTxUL equals PDUR, the name of the <User\_TxConfirmation> is fixed. If LinIfUserTxUL

equals CDD, the name of the <User\_TxConfirmation> is selectable.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

167 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**SWS Item** [ECUC\_LinIf\_00054]

**Parameter Name** LinIfTxConfirmationUL

**Type** EcucFunctionNameDef

true

**Post-build time** --

**Post-build time** --

**Description** Identifier of the Pdu for the upper layer.

**Parent Container** LinIfTxPdu

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** true

**Description**

**Regular** 

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Scope /** 

**Dependency** scope: ECU

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**SWS Item** [ECUC\_LinIf\_00050]

**Parameter Name** LinIfTxPduId

**Parent Container** LinIfTxPdu

**Range** 0 .. 65535

**Pre-compile time** X All Variants

This parameter defines the name of the <User\_TriggerTransmit>. This parameter depends on the parameter LinIfUserTxUL. If LinIfUserTxUL equals PDUR, the name of the <User\_TriggerTransmit> is fixed. If LinIfUserTxUL

equals CDD, the name of the <User\_TriggerTransmit> is selectable.

**Link time** --

**Post-build time** --

168 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** This parameter defines the upper layer (UL) module to which the trigger of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00628]

**Parent Container** LinIfTxPdu

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** true

**Description**

**Regular** 

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Parent** 

**Configuration** 

**Scope /** 

**Dependency** scope: ECU

**Parameter Name** LinIfUserTxUL

**Container** LinIfTxPdu

**SWS Item** [ECUC\_LinIf\_00609]

**Parameter Name** LinIfTxTriggerTransmitUL

**Type** EcucFunctionNameDef

true

**Post-build time** --

**Post-build time** --

transmitted LinTxPdu (via the <User\_TriggerTransmit>) or the confirmation of the successfully transmitted LinTxPdu has to be routed (via the <User\_Tx

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Confirmation>).

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Description** Reference to the PDU that is transmitted in this frame.

PDUR Pdu Router

**Post-build time** --

**SWS Item** [ECUC\_LinIf\_00051]

**Parameter Name** LinIfTxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parent Container** LinIfTxPdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Variant Value** true

**Range**

**Value** 

**Class**

**Post-Build** 

**Configuration** 

**Scope /** 

**Dependency** scope: ECU

169 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

RUN\_CONTINUOUS: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

RUN\_ONCE: EcucEnumerationLiteralDef

> START\_FROM\_BEGINNING: EcucEnumerationLiteralDef

CONTINUE\_AT\_IT\_POINT: EcucEnumerationLiteralDef

LinIfFrame: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

170 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-169-0"></span>**Figure 27 – LIN Interface Schedule Table configuration**

LinIfDelay: EcucFloatParamDef

LinIfEntryIndex: EcucIntegerParamDef

LinIfFrameRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

LinIfRunMode: EcucEnumerationParamDef

LinIfResumePosition: EcucEnumerationParamDef

LinIfCollisionResolvingRef: EcucReferenceDef lowerMultiplicity = 0

LinIfScheduleTableIndex: EcucIntegerParamDef symbolicNameValue = true

max = 255 min = 0

+parameter

+reference

+destination

+parameter

+parameter

min = 0.0 max = 0.255

+reference

+parameter

+parameter

min = 0 max = 255

LinIfScheduleTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LinIfEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**10.3.13 LinIfScheduleTable**

**SWS Item** [ECUC\_LinIf\_00365]

**Container Name** LinIfScheduleTable

**Parent Container** LinIfChannel

+subContainer

Describes a schedule table. Each LinIfChannel may have several schedule tables. Each schedule table can only be connected to one channel. Mandatory for LIN Master nodes. The SHORT-NAME of the LinIfScheduleTable container

represents the symbolic name of the schedule table.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Defines where a RUN\_CONTINUOUS schedule table shall proceed in case it

CONTINUE\_AT\_IT\_POINT Continue schedule table where it was

START\_FROM\_BEGINNING Start schedule table from the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

interrupted.

beginning.

has been interrupted by a RUN\_ONCE table.

**Post-build time** X VARIANT-POST-BUILD

171 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** The schedule table can be executed in two different modes.

**Description**

**Post-Build Variant Multiplicity**

**Multiplicity Configuration** 

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_LinIf\_00034]

**Parent Container** LinIfScheduleTable

**Parameter Name** LinIfRunMode

**Class**

**Range**

**Class**

true

**SWS Item** [ECUC\_LinIf\_00033]

**Parameter Name** LinIfResumePosition

**Parent Container** LinIfScheduleTable

**Type** EcucEnumerationParamDef

172 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

LinIfEntry 0..\* Describes an entry in the schedule table (also known as Frame

**Type** EcucEnumerationParamDef

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00037]

**Parent Container** LinIfScheduleTable

**Parameter Name** LinIfScheduleTableIndex

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Scope /** 

**Included Containers**

**Container** 

**Dependency** scope: local

**Name Multiplicity Scope / Dependency**

Slot).

**Value** 

**Class**

**Configuration** 

**Range** 0 .. 255

RUN\_CONTINUOUS --

RUN\_ONCE --

**Description** This is the unique index used by upper layers to identify a schedule. Note that the NULL\_SCHEDULE for each channel must have index 0.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range**

173 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** Position of the Frame Entry in the Schedule Table. The first entry index in

the schedule table is 0.

<span id="page-172-0"></span>**10.3.14 LinIfEntry**

**SWS Item** [ECUC\_LinIf\_00366]

**Parent Container** LinIfScheduleTable

**SWS Item** [ECUC\_LinIf\_00009]

**Type** EcucFloatParamDef

**Parameter Name** LinIfDelay

**Parent Container** LinIfEntry

**Range** [0 .. 0.255]

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00011]

**Parameter Name** LinIfEntryIndex

**Parent Container** LinIfEntry

**Multiplicity** 1

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

Slot).

**Description** Delay to next entry in schedule table in seconds.

**Description** Describes an entry in the schedule table (also known as Frame

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** LinIfEntry

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration** 

**Configuration Parameters**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Reference to the schedule table, which resolves the collision. This parameter

is only used if the referenced frames are event triggered frames.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

174 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Reference to the frames that belong to this schedule table entry.

**Type** EcucIntegerParamDef

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Parent Container** LinIfEntry

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope /** 

**Dependency** scope: local

**Value** 

**Class**

**Configuration** 

**SWS Item** [ECUC\_LinIf\_00007]

**Parameter Name** LinIfCollisionResolvingRef

**Type** Reference to LinIfScheduleTable

**SWS Item** [ECUC\_LinIf\_00016]

**Type** Reference to LinIfFrame

**Parameter Name** LinIfFrameRef

**Parent Container** LinIfEntry

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Class**

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**No Included Containers**

<span id="page-174-0"></span>**10.3.15 LinIfMaster**

**Name** LinIfMaster

**Configuration Parameters**

**Parameter Name** LinIfJitter

**Parent Container** LinIfMaster

**Range** [0 .. 0.255]

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Scope /** 

**No Included Containers**

**Dependency** scope: local

**Value** 

**Class**

**Configuration** 

**Container** LinIfNodeType

**Container** 

**Parent** 

**SWS Item** [ECUC\_LinIf\_00512]

**SWS Item** [ECUC\_LinIf\_00629]

**Type** EcucFloatParamDef

175 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** Each Master can only be connected to one physical channel. This could be

**Description** The jitter specifies the differences between the maximum and minimum delay

from time base tick to the header sending start point in seconds.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

compared to the Node parameter in a LDF file.

max = 32767 LinIfFunctionId:

+parameter

+parameter

max = 65535 LinIfVariantId:

max = 255 LinIfInitialNAD:

max = 125 LinIfNasTimeout:

+parameter

+literal

+literal

LinIfSupplierId: EcucIntegerParamDef min = 0

EcucIntegerParamDef min = 0

LinIfConfiguredNAD: EcucIntegerParamDef min = 1

LIN13: EcucEnumerationLiteralDef

+literal

+parameter

+parameter

+parameter

+literal

+literal

**Figure 28 – LIN Interface Slave configuration**

**Description** Describes all parameters which are only relevant for a LIN Slave node.

LIN21: EcucEnumerationLiteralDef

ISO17987: EcucEnumerationLiteralDef

176 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** Defines the LIN protocol version of the slave node. This information is relevant for the LIN conformance test execution.

LinIfSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfNodeConfigurationIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfLinProtocolVersion: EcucEnumerationParamDef

+subContainer

+parameter

+reference

**SWS Item** [ECUC\_LinIf\_00649]

**SWS Item** [ECUC\_LinIf\_00647]

**Parameter Name** LinIfLinProtocolVersion

**Container Name** LinIfSlave

**Configuration Parameters**

**Parent Container** LinIfSlave

**Parent Container** LinIfNodeType

<span id="page-175-0"></span>**10.3.16 LinIfSlave**

LinIfResponseErrorSignal: EcucReferenceDef requiresSymbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R22-11

EcucIntegerParamDef min = 0

EcucIntegerParamDef min = 1 max = 125

EcucFloatParamDef min = 0 max = 1

LIN20: EcucEnumerationLiteralDef

LIN22: EcucEnumerationLiteralDef

ISO17987 ISO 17987 (first edition)

**Pre-compile time** X All Variants

LIN13 LIN 1.3

LIN20 LIN 2.0

LIN21 LIN 2.1

LIN22 LIN 2.2

**Link time** --

**Post-build time** --

**Description** Reference to the response\_error signal. Mandatory for all LIN 2.x and ISO LIN slave nodes, not relevant for LIN 1.3 slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container is mandatory for all LIN 2.x and ISO17987 LIN slave nodes, and ignored for LIN 1.3 slave nodes and all

177 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

master nodes,

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** LinIfSlave

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Value Configuration** 

**Scope /** 

**Included Containers**

LinIfNode-Configuration-Identification

**Dependency** scope: ECU

**Class**

**SWS Item** [ECUC\_LinIf\_00648]

**Parameter Name** LinIfResponseErrorSignal

**Type** Symbolic name reference to ComSignal

**Container Name Multiplicity Scope / Dependency**

0..1

**Post-build time** --

**Range**

**Class**

**Type** EcucEnumerationParamDef

178 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** This container is mandatory for all LIN 2.x and ISO17987 LIN slave nodes, and

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ignored for LIN 1.3 slave nodes and all master nodes,

<span id="page-177-0"></span>**10.3.17 LinIfNodeConfigurationIdentification**

**Name** LinIfNodeConfigurationIdentification

**SWS Item** [ECUC\_LinIf\_00643]

**Parameter Name** LinIfConfiguredNAD

**Type** EcucIntegerParamDef

**Parent Container** LinIfNodeConfigurationIdentification

**Description** Slave node configured NAD.

**SWS Item** [ECUC\_LinIf\_00650]

**Container** LinIfSlave

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00646]

**Parent Container** LinIfNodeConfigurationIdentification

**Parameter Name** LinIfFunctionId

**Description** LIN function Id.

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 1 .. 125

**Container** 

**Parent** 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

179 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinIfInitialNAD

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinIf\_00644]

**Description** N\_As timeout in seconds.

**Type** EcucFloatParamDef

**Parent Container** LinIfNodeConfigurationIdentification

**Parameter Name** LinIfNasTimeout

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Range** [0 .. 1]

**Range** 1 .. 125

**SWS Item** [ECUC\_LinIf\_00642]

**Description** Slave node initial NAD.

**Type** EcucIntegerParamDef

**Parent Container** LinIfNodeConfigurationIdentification

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parameter Name** LinIfSupplierId

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Range** 0 .. 32767

**Scope / Dependency** scope: local

**Parameter Name** LinIfVariantId

**Description** LIN variant Id.

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Range** 0 .. 255

**SWS Item** [ECUC\_LinIf\_00641]

**Type** EcucIntegerParamDef

**Parent Container** LinIfNodeConfigurationIdentification

**SWS Item** [ECUC\_LinIf\_00645]

**Type** EcucIntegerParamDef

**Parent Container** LinIfNodeConfigurationIdentification

**Description** LIN consortium or ISO LIN supplier Id.

180 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

181 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** Represents a slave-to-slave PDU/frame. Master does only send the header but doesn't receive the response. Only relevant for master nodes.

**Description** Represents a Diagnostic or Configuration frame : no Message ID (no PduId). Only

applicable to LIN master nodes.

<span id="page-180-0"></span>**10.3.18 LinIfSlaveToSlavePdu**

**SWS Item** [ECUC\_LinIf\_00040]

**Name** LinIfSlaveToSlavePdu

**Container** LinIfPduDirection

**Configuration Parameters**

**No Included Containers**

<span id="page-180-1"></span>**10.3.19 LinIfInternalPdu**

**SWS Item** [ECUC\_LinIf\_00021]

**Name** LinIfInternalPdu

**Container** LinIfPduDirection

<span id="page-180-2"></span>**10.3.20 LinIfTransceiverDrvConfig**

**Name** LinIfTransceiverDrvConfig

**SWS Item** [ECUC\_LinIf\_00046]

**Container** LinIfChannel

**Configuration Parameters**

**No Included Containers**

**Container** 

**Container** 

**Container** 

**Parent** 

**Parent** 

**Parent** 

182 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** This container contains the configuration parameters of each underlying LIN

**Description** Logical handle of the underlying LIN transceiver to be served by the LIN

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Transceiver Driver.

**SWS Item** [ECUC\_LinIf\_00047]

**Parent Container** LinIfTransceiverDrvConfig

Interface.

**Type** Symbolic name reference to LinTrcvChannel

**Post-build time** --

The [Figure 29](#page-182-1) shows the outline of the LIN Transport Protocol configuration.

**Parameter Name** LinIfTrcvIdRef

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: ECU

<span id="page-181-0"></span>**10.4LIN Transport Layer configuration**

**Class**

+destination

183 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

LinTp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

LinTpGlobalConfig: EcucParamConfContainerDef

+container

LinTpGeneral: EcucParamConfContainerDef

LinTpRxNSdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+container

LinTpTxNSdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

+reference

+parameter

+parameter

+reference

+parameter

LinTpChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LinTpMaxRxNSduCnt: EcucIntegerParamDef min = 0 max = 65535

+parameter

**SWS Item** [ECUC\_LinTp\_00425]

**Module Name** LinTp

**Post-Build Variant Support** true

<span id="page-182-1"></span><span id="page-182-0"></span>**10.4.1 LinTp**

+subContainer

+subContainer

lowerMultiplicity = 0 LinTpMaxTxNSduCnt:

+parameter

**Description** Configuration of the LIN Transport Protocol.

LinTpVersionInfoApi: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

LinTpChangeParameterApi: EcucBooleanParamDef

+reference

LinTpRxNSduNad: EcucIntegerParamDef min = 0 max = 255

> LinTpRxNSduId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

LinTpRxNSduPduRef: EcucReferenceDef

+parameter

+destination

+parameter

LinTpNcr: EcucFloatParamDef min = 0 max = 1 lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+destination

LinTpMaxBufReq: EcucIntegerParamDef max = 255 min = 0

+parameter

LinTpNcs: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+destination

LinTpRxNSduChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

LinTpTxNSduChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

LinTpTxNSduNad: EcucIntegerParamDef min = 0 max = 255

LinTpTxNSduPduRef: EcucReferenceDef

LinTpNas: EcucFloatParamDef min = 0 max = 1

EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0

**Figure 29 – LIN Transport Protocol configuration**

LinTpTxNSduId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container contains the global configuration parameters of the

184 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Link time** --

**Post-build time** --

**Supported Config** 

**Included Containers**

Config <sup>1</sup>

<span id="page-183-0"></span>**10.4.2 LinTpGeneral**

**Parent Container** LinTp

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00068]

**Class**

**SWS Item** [ECUC\_LinTp\_00617]

**SWS Item** [ECUC\_LinTp\_00638]

**Type** EcucBooleanParamDef

**Parent Container** LinTpGeneral

**Parameter Name** LinTpChangeParameterApi

for this Module.

**Container Name** LinTpGeneral

COMPILE

LinTp.

LinTpGeneral 1 Container that holds all LIN transport protocol general parameters.

**Description** Container that holds all LIN transport protocol general parameters.

**Description** This parameter, if set to true, enables the LinTp\_ChangeParameter Api

**Pre-compile time** X All Variants

**Container Name Multiplicity Scope / Dependency**

**Variants**

LinTpGlobal-

185 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** Maximum number of NSdus. This parameter is needed only in case of postbuild loadable implementation using static memory allocation.

**Description** This container contains the global configuration parameters of the LinTp.

**Parameter Name** LinTpVersionInfoApi

**Type** EcucBooleanParamDef

**Description** Switches the LinTp\_GetVersionInfo function ON or OFF.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parent Container** LinTpGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

<span id="page-184-0"></span>**10.4.3 LinTpGlobalConfig**

**Parent Container** LinTp

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant** false

**Range** 0 .. 65535

**SWS Item** [ECUC\_LinTp\_00056]

**SWS Item** [ECUC\_LinTp\_00635]

**Parameter Name** LinTpMaxRxNSduCnt

**Type** EcucIntegerParamDef

**Parent Container** LinTpGlobalConfig

**Container Name** LinTpGlobalConfig

186 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Description** Maximum number of NSdus. This parameter is needed only in case of postbuild loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

0..\* This container contains the channel specific configuration parameters

This container exists once for each received N-SDU on any channel the node is connected to. This N-SDU produces meta data items of

This container exists once for each transmitted N-SDU on any channel the node is connected to. This N-SDU consumes meta data items of

**Post-build time** --

**Post-build time** --

of LinTp.

type LIN\_NAD\_8.

type LIN\_NAD\_8.

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Value**

**Value** 

**Class**

**Configuration** 

**Scope /** 

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Scope /** 

**Included Containers**

LinTpRxNSdu 0..\*

LinTpTxNSdu 0..\*

**Container** 

LinTp-Channel-Config

**Dependency** scope: local

**Name Multiplicity Scope / Dependency**

**Value** 

**Class**

**Configuration** 

**Range** 0 .. 65535

**Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00636]

**Parameter Name** LinTpMaxTxNSduCnt

**Type** EcucIntegerParamDef

**Parent Container** LinTpGlobalConfig

LinTpDropNotRequestedNad: EcucBooleanParamDef defaultValue = true

LinTpScheduleChangeDiag: EcucBooleanParamDef defaultValue = false

LinTpChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

ComMChannel: EcucParamConfContainerDef

LinTpMaxNumberOfRespPendingFrames: EcucIntegerParamDef

+parameter

LinTpP2Timing: EcucFloatParamDef min = 0.05 max = 1

lowerMultiplicity = 1 upperMultiplicity = 256

+destination

LinTpP2Max: EcucFloatParamDef min = 0.05 max = 10

min = 0 max = 65535

+parameter

+reference

+parameter

+parameter

+parameter

187 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Figure 30 – LIN Transport Protocol Channel configuration**

**Description** This container contains the channel specific configuration

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

parameters of LinTp.

LinTpChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

LinTpGlobalConfig: EcucParamConfContainerDef

<span id="page-186-0"></span>**10.4.4 LinTpChannelConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration** 

**Configuration Parameters**

**Class**

**SWS Item** [ECUC\_LinTp\_00071]

**Container Name** LinTpChannelConfig

**Parent Container** LinTpGlobalConfig

Configures if TP Frames of not requested LIN-Slaves are dropped or not. TRUE: Drop TP Frames of not requested LIN-Slaves FALSE: Keep TP

Only used for LIN Master nodes, ignored for slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Configures the maximum number of allowed response pending frames. Only used for LIN Master nodes, ignored for slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

188 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**SWS Item** [ECUC\_LinTp\_00072]

**Parent Container** LinTpChannelConfig

**Type** EcucBooleanParamDef

**Description**

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** true

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Scope /** 

**Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00622]

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00624]

**Parent Container** LinTpChannelConfig

**Type** EcucIntegerParamDef

**Parameter Name** LinTpMaxNumberOfRespPendingFrames

**Class**

**Parameter Name** LinTpDropNotRequestedNad

Frames of not requested LIN-Slaves

P2\*max timeout when a response pending frame is expected in seconds. Note that the minimum value of LinTpP2Max shall be more than or equal to the value of LinTpP2Timing. Only used for LIN Master nodes, ignored for slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Definition of the P2max timeout observation parameter in seconds. Only used for LIN Master nodes, ignored for slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

189 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Parameter Name** LinTpP2Max

**Description**

**Post-Build** 

**Configuration** 

**Scope /** 

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Scope /** 

**Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00070]

**Class**

**Range** [0.05 .. 1]

**Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00625]

**Parent Container** LinTpChannelConfig

**Type** EcucFloatParamDef

**Parameter Name** LinTpP2Timing

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Parent Container** LinTpChannelConfig

**Type** EcucFloatParamDef

**Range** [0.05 .. 10]

Enables or disables the call of BswM\_LinTp\_RequestMode() to diagnostic

190 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Parameter Name** LinTpScheduleChangeDiag

request/response schedule.

false: BswM is not called true: BswM is called

Only used for LIN Master nodes, ignored for slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** LinTpChannelConfig

**Type** EcucBooleanParamDef

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00428]

**Value Configuration Class**

**No Included Containers**

<span id="page-189-0"></span>**10.4.5 LinTpRxNSdu**

**SWS Item** [ECUC\_LinTp\_00073]

**Parameter Name** LinTpChannelRef

**Parent Container** LinTpChannelConfig

**Description** Index of the channel this LinTp channel belongs to.

**Type** Symbolic name reference to ComMChannel

**Class**

This container exists once for each received N-SDU on any channel the node is connected to. This N-SDU produces meta data items of type LIN\_

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Value in seconds of the N\_Cr timeout. N\_Cr is the time until reception of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

the next Consecutive Frame N\_PDU.

**Post-build time** X VARIANT-POST-BUILD

191 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Container Name** LinTpRxNSdu

**Description**

**Multiplicity** 

**Post-Build Variant Multiplicity** true

**Configuration Class**

**Configuration Parameters**

**Parameter Name** LinTpNcr

**Multiplicity** 0..1

**Range** [0 .. 1]

**Default value** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parameter Name** LinTpRxNSduId

**SWS Item** [ECUC\_LinTp\_00061]

**Parent Container** LinTpRxNSdu

**Parent Container** LinTpGlobalConfig

NAD\_8.

**SWS Item** [ECUC\_LinTp\_00632]

**Type** EcucFloatParamDef

192 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** The identifier of the Transport Protocol message. This ID will be used by upper layers to call LinTp\_ChangeParameter.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** A N-SDU transported on LIN is identified using the NAD for the specific

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** LinTpRxNSdu

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value Configuration** 

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00062]

**Type** EcucIntegerParamDef

slave.

**Parameter Name** LinTpRxNSduNad

**Parent Container** LinTpRxNSdu

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** LinTpRxNSdu

**SWS Item** [ECUC\_LinTp\_00060]

**Parameter Name** LinTpRxNSduChannelRef

**Description** Index of the channel this N-SDU belongs to.

**Range** 0 .. 255

VARIANT-LINK-TIME, VARIANT-POST-

193 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-192-0"></span>**10.4.6 LinTpTxNSdu**

**Post-Build Variant** true

**Description**

**SWS Item** [ECUC\_LinTp\_00063]

**Parameter Name** LinTpRxNSduPduRef

**Description** Reference to the global PDU

**Parent Container** LinTpRxNSdu

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_LinTp\_00511]

**Container Name** LinTpTxNSdu

**Parent Container** LinTpGlobalConfig

NAD\_8.

**Value Configuration** 

**Class**

**Type** Symbolic name reference to ComMChannel

**Pre-compile** 

**Link time** X

**Post-build time** --

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

This container exists once for each transmitted N-SDU on any channel the node is connected to. This N-SDU consumes meta data items of type LIN\_

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

R\_LinTpCopyTxData when no timer is active.

**Post-build time** X VARIANT-POST-BUILD

This parameter defines the maximum number of times the LinTp should request upper layer for the Tx Buffer. It is also used to limit the number of retries for Pdu

194 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** Value in seconds of the N\_As timeout. N\_As is the time for transmission of a LIN frame (any N\_PDU) on the part of the sender.

**Multiplicity**

**Multiplicity** 

**Description**

**Post-Build** 

**Configuration** 

**Scope /** 

**Dependency** scope: local

**Parameter Name** LinTpNas

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Range** [0 .. 1]

**Parent Container** LinTpTxNSdu

**SWS Item** [ECUC\_LinTp\_00633]

**Type** EcucFloatParamDef

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Range** 0 .. 255

**Configuration Class**

**Configuration Parameters**

**SWS Item** [ECUC\_LinTp\_00637]

**Type** EcucIntegerParamDef

**Parameter Name** LinTpMaxBufReq

**Parent Container** LinTpTxNSdu

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

Value in seconds of the performance requirement of N\_Cs. N\_Cs is the time which elapses between the transmit request of a CF N-PDU until the transmit

195 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Description** The identifier of the Transport Protocol message. This ID will be the one that

is communicated with upper layers.

**Value Configuration** 

**Scope /** 

**Dependency** scope: local

**Parameter Name** LinTpNcs

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Scope /** 

**Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00065]

**Parameter Name** LinTpTxNSduId

**Parent Container** LinTpTxNSdu

**Multiplicity** 1

**Range** [0 .. INF]

**Parent Container** LinTpTxNSdu

**SWS Item** [ECUC\_LinTp\_00634]

**Type** EcucFloatParamDef

request of the next CF N-PDU.

**Class**

**Description**

196 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** A N-SDU transported on LIN is identified using the NAD for the specific

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinTp\_00066]

**Type** EcucIntegerParamDef

slave.

**Parameter Name** LinTpTxNSduNad

**Parent Container** LinTpTxNSdu

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** LinTpTxNSdu

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item** [ECUC\_LinTp\_00064]

**Parameter Name** LinTpTxNSduChannelRef

**Description** Index of the channel this N-SDU belongs to.

**Type** Symbolic name reference to ComMChannel

**Value Configuration Pre-compile** X VARIANT-PRE-COMPILE

**Range** 0 .. 255

**Default value** --

**Post-Build Variant Value** false

**Value Configuration** 

**Class**

VARIANT-LINK-TIME, VARIANT-POST-

197 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**Class time**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-196-0"></span>**10.5Published Information**

**SWS Item** [ECUC\_LinTp\_00067]

**Parameter Name** LinTpTxNSduPduRef

**Description** Reference to the global PDU

**Parent Container** LinTpTxNSdu

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Link time** X

**Post-build time** --

BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

198 of 198 Document ID 73: AUTOSAR\_SWS\_LINInterface

<span id="page-197-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00439)

**[SWS\_LinIf\_NA\_99999]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00331, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00003, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_BSW\_00437, SRS\_BSW\_00422, SRS\_BSW\_00440,