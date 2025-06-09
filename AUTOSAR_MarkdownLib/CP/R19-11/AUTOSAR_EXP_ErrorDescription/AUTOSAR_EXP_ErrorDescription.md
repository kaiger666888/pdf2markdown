No content changes

Final to published

Editorial changes

requirements

reporting flow.

Editorial changes

Editorial changes

Editorial changes

Glossary changes

Initial Release

Changed Document Status from

Removed the reference to obsolete

Updated the communication errors

 Removal of reference to obsolete communication stack types

Adaptation according to AUTOSAR

**Document Title** Description of the AUTOSAR

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

n

n

Administratio

Administratio

**Document Identification No** 377

standard errors

1 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

2 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

6.3.2 [EA consistency check error.................................................................](#page-57-0) 58 6.4 NVRAM manager level errors [....................................................................](#page-59-0) 60 6.4.1 NVM CRC check [.................................................................................](#page-59-1) 60 6.4.2 [NVM write verification error.................................................................](#page-61-0) 62 6.4.3 [Static block check error.......................................................................](#page-62-0) 63 6.4.4 [Loss of redundancy.............................................................................](#page-63-0) 64 6.4.5 [NVM API request failure......................................................................](#page-65-0) 66

4 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

Give an overview of the dysfunctional behavior of the BSW not limited to one

Clarify error handling mechanisms to guarantee the same behavior for any

List the BSW mechanisms provided for application software and possibly point

Give the failure modes coverage of the different mechanisms in terms of

This document is aimed at developers of BSW-modules and application/SW-C

The document describes all the existing errors handled by the AUTOSAR Basic Software and the way the architecture reacts to these errors according to the FDIR

The document describes also the coverage of the identified failure modes for each existing error handling mechanism. The failure modes are assumed to be random failures related to the hardware. The incorporated SW mechanisms to detect these HW failures may however also detect SW (design) faults. The mechanisms are mapped to the list of failure modes and the effect of the mechanisms in terms of

For the time being, the scope of the document is limited to the CAN communication

This document is only descriptive and does not contain requirements. Functionalities and requirements of the Basic Software modules are specified in the specification

The document describes only the standard errors included in an AUTOSAR architecture. Specific errors can be added because of specific implementation and/or

BSW implementation and permit a safer exchange of module ;

detection and recovery for a safety analysis point of view.

<span id="page-4-0"></span>**1 Purpose**

developers.

*Limitations*

documents.

The purpose of the document is to:

out the lacks to be fulfilled ;

process (Fault, Detection, Isolation and Recovery).

degree of detection and recovery are evaluated.

stack and to the memory stack.

specific hardware properties.

specific module ;

5 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Relation to other documents**

This document is related to many other documents published within AUTOSAR. The purpose of this document is not to replace any of these other documents, but to give a complete view of the error handling in the BSW. Consequently there is a significant amount of overlap between this document and other documents. Note that this

document is only descriptive and does not contain requirements.

6 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Guide to the document**

o [Chapter 5.X](#page-14-0)

o [Chapter 6.X](#page-34-0)

case.

changes).

module.

[Chapter 4: Generic mechanisms](#page-7-0)

[Chapter 5: Communication related errors](#page-10-0)

o [Chapter 5.1: Overview](#page-10-1)

[Chapter 6: Memory related errors](#page-30-0)

o [Chapter 6.1: Overview](#page-30-1)

the identified failure modes.

each error of the memory stack.

table details the specific items regarding error handling:

Here is a summary of the content of the following chapters.

mechanism to the identified failure modes.

each error of the communication stack.

This chapter describes generic error handling mechanisms.

This chapter gives an overview of the existing error handling mechanisms

These chapters describe precisely the AUTOSAR architecture behavior for

This chapter gives an overview of the existing error handling mechanisms in the memory stack. It describes also the mappings of each mechanism to

These chapters describe precisely the AUTOSAR architecture behavior for

For each error, a figure presents an information-flow summary for that error, and indicates where the error is detected, mitigated or recovered. Also for each module, a

**Detection** This describes how the module detects or is notified of this error

**Reaction** This indicates the internal reaction of the module (e.g. internal state

**Report** This indicates how the error is notified to other modules in the stack

**Recovery** This indicates how / if the error is recovered or mitigated by the

or to the AUTOSAR infrastructure.

in the communication stack. It describes also the mappings of each

7 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

This section describes generic mechanisms which are involved in the error handling strategies for different errors mentioned in this document. These mechanisms will not

<span id="page-7-1"></span>be described again in the description of the errors in chapters [5](#page-10-0) and [6.](#page-30-0)

<span id="page-7-2"></span>**4.1 Report to the Diagnostic Event Manager (DEM)**

**Figure 1: Information path for errors reported to the DEM**

**4.1.2.1 Module reporting the error (other BSW or SWC)**

**Report** BSWs report the new status of the event with the

**Detection** depend on the SWC or BSW Module **Reaction** depend on the SWC or BSW Module

**Recovery** Implementation specific **4.1.2.2 Diagnostic Event Manager**

**Detection**

<span id="page-7-3"></span>**4.1.2 Roles of the modules**

<span id="page-7-0"></span>**4 Generic Mechanisms**

**4.1.1 Summary**

8 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

DEM\_EVENT\_STATUS\_PREFAILED) or is recovered

API or Det\_ReportTransientFault API SWCs report the new status of the event with the Dem\_SetEventStatus API (through the RTE)

Dem\_SetEventStatus API or Det\_ReportRuntimeError

 The DEM is notified by BSWs with the Dem\_SetEventStatus API when an error occurs (DEM\_EVENT\_STATUS\_FAILED or

(DEM\_EVENT\_STATUS\_PASSED or DEM\_EVENT\_STATUS\_PREPASSED). The DEM is notified by SWCs with the Dem\_SetEventStatus API when an error occurs (DEM\_EVENT\_STATUS\_FAILED or

(DEM\_EVENT\_STATUS\_PASSED or DEM\_EVENT\_STATUS\_PREPASSED).

inform the FIM [SWS\_Dem\_00029] and/or a SWC with the

CallbackEventStatusChange DEM client server interface

EventStatusChanged [DEM285] or DTCStatusChanged

 A SWC can poll the DEM to get the status of an Event (operation GetEventStatus of the DiagnosticMonitor client server interface, connected to the Dem\_GetEventStatus function

[DEM127] healing capabilities (by a defined healing cycle for

access to the DEM information (polling for the Event attached to

[SWS\_Fim\_00072], or dump of the event status on startup

the requested FID with Dem\_GetEventStatus

 [SWS\_Fim\_00021] notification by the DEM by the Fim\_DemTriggerOnEventStatus callout **Reaction** Depending on the implementation, storage of the Event status when a

DEM\_EVENT\_STATUS\_PREFAILED) or is recovered

[SWS\_Dem\_00190]Handling of a FreezeFrame

[SWS\_Dem\_00284] function).

BSWs or monitor function for SWC).

The DET (Default Error Tracer) provides access to the DEM and RTE(SW-C) over integrator specific code. The occurrence of a *runtime error (*signaled by calling Det\_ReportRuntimeError API) or *transient fault* (signaled b*y* calling the Det\_ReportTransientFault API) triggers the execution of a corresponding error handler which may be implemented as callout within the Det by an integrator of a particular ECU and may only include the storage of the corresponding error event to a memory, a call to the module Dem or the execution of short and reasonable

[DEM004] debouncing capabilities

[SWS\_Dem\_00195])

**Recovery** The DEM has some

**4.1.2.4 Function Inhibition Manager**

**Detection** Different detection mechanisms exist:

[SWS\_Fim\_00018])

change is reported by the DEM.

**Report** The FIM can be polled by the SWCs with

required from a SWC or when a SWC must be notified.

It does not notify the SWCs.

**4.1.2.3 DET** 

actions.

**Recovery 4.1.2.5 RTE**

**Report** [SWS\_Dem\_00016] Depending on the DEM configuration, it can

EventStatusChanged operation of the

(connected to the configurable interfaces

**Reaction** [SWS\_Dem\_00184] Storage of the event status

9 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

The RTE provides access to the DEM and FIM operations for the SWCs. It executes the runnables associated to the DEM monitors (DEM callbacks) when information is

Fim\_GetFunctionPermission [SWS\_Fim\_00011].

No specific functionalities are provided for the DEM by the RTE.

**Detection** Notification by the FIM or DEM (through the RTE)

**4.1.2.6 Notification to SWCs**

**Reaction** N/A **Report** N/A **Recovery** N/A

10 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Communication related errors**

<span id="page-10-3"></span>**Figure 2: CAN Error Handling Mechanisms Overview**

**Error Description Detection** 

**5.1.2 Error list for CAN stack**

[CAN Bus Off](#page-14-1) Bus Off error on a CAN

**Driver level errors**

<span id="page-10-2"></span>**5.1.1 Error handling mechanisms** 

<span id="page-10-1"></span>**5.1 Overview**

11 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<sup>1</sup> CANSM\_E\_BUS\_OFF is not the name of a DEM event (generated by the DEM configuration). It is a CANSM configuration element, which permits to define different DEM events per CAN network.

**module**

network CAN *CANSM\_E\_BUS\_OFF*<sup>1</sup>

**DEM/DET(runtime) error (reporter in bold)**

**Mitigator with BSW recovery actions**

CANSM: Bus Off Recovery state machine

**DEM/DET(runtime) error (reporter in bold)**

ST\_TIMEOUT

CANIF **CANIF**\_E\_INVALID\_DATA\_ LENGTH

not reported to the DEM reported to the CANIF reported to the SW-Cs

not reported to the DEM reported to the SW-Cs<sup>2</sup>

not reported to the DEM

reported to the SW-Cs SW-C

CANTP **CANTP**\_E\_COM Users, DCM

R COM not reported to the DEM AUTOSAR COM

R COM not reported to the DEM AUTOSAR COM

not reported to the DEM SW-C

**Error Description Detection** 

Communication with the

Cannot transmit a new message because the transmission queue is full

enabled

COM.

transmission.

Timeout during the reception or transmission) of a CAN TP message. (or other protocol error)

Error in the transmission of

A replicated PDU is not identical in all copies.

The PDU counter differs from the expected counter.

Timeout in a client/server

operation.

**Table 1: CAN stack error list**

CAN frame received with an unexpected Data Length Counter, and DLC check

An expected message was not received in time by

Timeout while waiting for the confirmation of a

[CAN](#page-16-0) [Controller](#page-16-0)  [Hardware](#page-16-0)  [Timeout](#page-16-0)

[CAN](#page-18-1) 

[CAN](#page-20-0)  [Reception](#page-20-0)  [DLC error](#page-20-0)

[COM RX](#page-21-0)  [Deadline](#page-21-0)  [Monitoring](#page-21-0)

[COM TX](#page-21-0)  [Deadline](#page-21-0)  [Monitoring](#page-21-0)

CAN Transport Protocol error

during reception

CAN Transport Protocol error

during transmission

[PDU](#page-27-0)  [Replication](#page-27-0)  [error](#page-27-0)

[error](#page-28-0)

 2

[CANNM TX](#page-26-0)  [Deadline](#page-26-0)  [Monitoring](#page-26-0)

[PDU counter](#page-28-0) 

[Client/Server](#page-29-0)  [timeout](#page-29-0)

**Signal errors**

[Transmission](#page-18-1)  [buffer full](#page-18-1)

**module**

CAN controller timed out CANSM **CANSM**\_E\_MODE\_REQUE

CANIF

AUTOSA R COM

AUTOSA R COM

an NM message CANNM not reported to the DEM CANNM/SW-C

AUTOSA

AUTOSA

AUTOSA R

COM/RTE

12 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

[Deadline Monitoring](#page-22-0) for details of the COM timeout handling in AUTOSAR.

It could have too much impact to raise a DEM event for each missed deadline, and the event would not permit to identify the failing part. See [5.3.3](#page-21-0) COM RX [Deadline Monitoring](#page-21-0) and [5.3.4](#page-22-0) [COM TX](#page-22-0) 

AUTOSAR CP R19-11

CANSM: Timeout Recovery state machine

NONE indirectly, TX deadline monitoring

NONE indirectly, RX deadline monitoring

AUTOSAR COM/SW-C

**Mitigator with BSW recovery actions**

All CAN frames with a specific ID are lost during reception or transmission.

One CAN frame with credible content is spuriously transmitted (and hence

One CAN frame (with identical ID and content) is unintentionally repeated one or

The order in which CAN frames have been sent is not the order in which they are

<span id="page-12-0"></span>**5.1.3 Mappings of EH mechanisms to hardware failure modes**

received).

received.

CH08 CAN bus blocked CAN communication is lost for all users

source.

**Table 2: Communication hardware failures modes**

mechanisms. The qualitative measure is defined by:

Bus Off

controller

hardware

timeout

Transmission

buffer full

P\_D A\_D

Reception

DLC error

Reception

deadline

P\_R

A\_D P\_R

monitoring

Transmission

deadline

monitoring

PDU

A\_D P\_R

A\_D

A\_D A\_R

P\_R A\_D

Replication

PDU Counter

A\_D A\_R

frame The content of one CAN frame is corrupted

CH09 CAN bus flooded CAN frames are continuously transmitted on the CAN bus.

one CAN user (ECU) One CAN user cannot transmit nor receive

 A\_D – Full coverage for the detection of the considered FM A\_R – Full coverage for the recovery of the considered FM P\_D – Partial coverage for the detection of the considered FM P\_R – Partial coverage for the recovery of the considered FM

CH10 Wrong routing CAN frame is received by an incorrect destination or received from wrong

The tables below show error handling mechanisms relevant for each failure mode (hereafter abbreviated as FM) and a qualitative estimation of the efficiency of the

**ID Short name Description**

Permanent loss of one CAN frame ID

type

CH02 Temporary loss of

CH03 One repeated CAN frame

CH04 One spurious CAN frame

CH05 CAN frames out of sequence

CH06 One corrupt CAN

CH07 One delayed CAN

CH11 Permanent loss of

ID Short

CH03 One repeated CAN frame

CH01

CH02

Description

Permanent loss of one CAN frame ID type

Temporary loss of one CAN frame

CH01

The following communication hardware failure modes have been considered:

one CAN frame One CAN frame is temporarily lost during reception or transmission.

more times on the CAN bus. Not flooded bus.

frame One expected CAN frame transfer is delayed compared to expected transfer.

13 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

CH04 One spurious P\_D A\_D P\_D

ID Short

CH05 CAN frames out of sequence

CH06 One corrupt CAN

CH08 CAN bus blocked A\_D

Permanent loss of one CAN user

(ECU)

CH07 One delayed CAN frame

CH11

Description

Bus Off

controller

CH09 CAN bus flooded A\_D

CH10 Wrong routing P\_D

hardware

timeout

Transmission

buffer full

frame P\_D A\_D

P\_R A\_D A\_D

**Table 3: Mappings of detection and recovery mechanisms to the CAN failure modes**

Reception

CAN frame A\_R A\_R A\_R

P\_R

DLC error

Reception

deadline

A\_D P\_R

P\_D P\_R

A\_D P\_R

P\_R A\_D

P\_R A\_D P\_D

monitoring

Transmission

deadline

monitoring

PDU

A\_D P\_R

A\_R P\_D

P\_R P\_D

P\_D P\_R

A\_D P\_R

Replication

PDU Counter

A\_D P\_R

14 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

Communication Services

DCM Diagnostic

Com. Manager

Communication Hardw are Abstraction

CAN Interface

CAN Transport Protocol

PDU Router

CAN Transceiver Driver

AUTOSAR COM

**RTE**

**Application Layer**

SPIHandler Driver

External CAN Controller Communication Drivers

CAN State Manager

SPI **µC** CAN

Driver for ext. CAN ASIC

CAN Driver

CAN NM

Generic NM Interface

<span id="page-14-0"></span>**5.2 Loss of communication channel**

**System Services**

FIM DEM

BSWM

DET

**Figure 3: Information path for the CAN bus off error**

Recovery initiator

Notification

Detection

Recovery

Polling

be disabled.

**Recovery** See [CAN State](#page-15-0) Manager.

be disabled.

**Report** Depending on the CAN Driver configuration:

Log the error in a register

considered in this section.

<span id="page-14-2"></span>**5.2.1.2.2 CAN Driver**

**5.2.1.2 Roles of the modules 5.2.1.2.1 CAN controller (peripheral) Detection** HW dependant.

<span id="page-14-1"></span>**5.2.1 CAN Bus Off**

**5.2.1.1 Summary**

15 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

Note: The AUTOSAR COM module (or other modules like CANNM or CANTP) will react on a BusOff indirectly because of the loss of the communication channel, but it is not aware of the specific kind of error. For this reason, these modules are not

I/O Drivers

DIO Driver

IPDU multiplexer

**Reaction** [SWS\_Can\_00274] Any bus-off recovery from the CAN controller shall

Report the error to the CAN Driver if interrupt configured

[SWS\_Can\_00274] Any bus-off recovery from the CAN controller shall

**Detection** [SWS\_Can\_00020] [SWS\_Can\_00099]

(see [CAN Driver](#page-14-2) above)

CANIF\_CS\_STOPPED

**Recovery** See [CAN State](#page-15-0) Manager.

<span id="page-15-1"></span>**5.2.1.2.3 CAN Interface**

<span id="page-15-0"></span>**5.2.1.2.4 CAN State Manager**

Depending on the CAN Driver configuration:

**Detection** Notified by CanIf\_ControllerBusOff(controller)

**Report** The error is reported to the CAN State Manager by the

**Recovery** The recovery is triggered by the CAN State Manager:

CANIF\_CS\_STARTED).

**Detection** Notified by CanSm\_ControllerBusOff(controller)

**Report** [SWS\_CanSM\_00605, SWS\_CanSM\_00498,

Start the error recovery mechanism

ComM\_BusSM\_ModeIndication

recovery mechanism, which includes

CANIF\_SET\_TX\_ONLINE)

CANSM\_CS\_STARTED)

**Recovery** [SWS\_CanSM\_00509] The CAN State Manager controls the error

disabling/enabling the transmit path:

CAN\_T\_STARTED).

(see [CAN Interface](#page-15-1) above)

**Reaction** Count the bus-off events

DEM.

**Reaction** [SWS\_CanIf\_00298] The controller operation mode is set to

CanSm\_ControllerBusOff (controller)

CanIf\_SetControllerMode(Controller,

Can\_SetControllerMode (Controller,

CAN network in the CANSM\_E\_BUS\_OFF configuration

Manager about the communication status

Can\_InitController(Controller, \*Config).

SWS\_CanSM\_00522] If the error is confirmed, it is reported to the DEM. If the recovery succeeds, the event is cleared from the

[ECUC\_CanSM\_00070] The DEM event for this error is configured per

[SWS\_CanSM\_00521] CANSM informs the Communication

of the BusOff event (with BswM\_CanSM\_CurrentState).

a reset of the CAN controller: CanIf\_SetControllerMode(…,

CanIf\_SetPduMode(...,CANIF\_SET\_TX\_OFFLINE/

[SWS\_CanSM\_00508] CANSM informs the BSW State Manager

(COMM\_SILENT\_COMMUNICATION) notified with

**Reaction** [SWS\_Can\_00272] The driver transitions to CANIF\_CS\_STOPPED [SWS\_Can\_00273] Try to cancel pending messages **Report** [SWS\_Can\_00020] The error is reported to the CAN Interface by the CanIf\_ControllerBusOff(controller) API.

Activation by an interrupt

[SWS\_Can\_00109] Polling of the CAN controller register

16 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** Notified by ComM\_BusSM\_ModeIndication when the Bus Off is

**Report** Propagate the indicated state to the users (through the RTE)

or recovered (see [CAN State Manager](#page-15-0) above)

confirmed or recovered (see [CAN State Manager](#page-15-0) above)

**Detection** Notified by BswM\_CanSM\_RequestMode when the Bus Off is confirmed

**5.2.1.2.5 Communication Manager**

**Reaction** N/A

**Recovery** N/A

<span id="page-16-0"></span>**Recovery** N/A

**5.2.2.1 Summary**

**5.2.1.2.6 BSW State Manager**

**Reaction** not standardized **Report** not standardized

**5.2.2 CAN Controller Hardware Timeout**

17 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** The CAN driver is responsible for the detection of timeout (or defective

**Figure 4: Information path for the CAN Controller Hardware Timeout**

Can\_SetBaudrate()

**5.2.2.2 Roles of the modules**

hardware) in:

**5.2.2.2.1 CAN Driver**

Can\_SetControllerMode()

CanTimeoutDuration is elapsed. **Reaction** The CAN driver does not perform any reaction.

**Recovery** See [CAN State Manager.](#page-17-0)

**Detection** There is no timeout detection by CanIf **Reaction** There is no reaction performed by CanIf

CanIf module elapsed. **Reaction** Count the controller timeout events

includes

**5.2.2.2.4 Communication Manager**

**5.2.2.2.2 CAN Interface**

<span id="page-17-0"></span>**5.2.2.2.3 CAN State Manager**

The detection is performed in each function when the

operation and returns NOT\_OK error to the caller. **Report** The CAN driver does not report any timeout event to the upper layers.

**Report** The CanIf does not report any timeout event to the upper layers.

CanIf\_SetControllerMode(Controller,

Can\_SetControllerMode (Controller,

**Detection** The timeout is detected when the maximal amount of mode request repetitions (CanSMModeRequestRepetitionMax)

**Report** [SWS\_CanSM\_00385] When CANSM module state machine

was triggered with T\_REPEAT\_MAX, it reports

notified with ComM\_BusSM\_ModeIndication)

CANSM\_BSWM\_SILENT\_COMMUNICATION,

CANSM\_BSWM\_BUS\_OFF, notified with

**Recovery** The CAN State Manager controls the error recovery mechanism, which

BswM\_CanSM\_CurrentState)

disabling/enabling the transmit path:

CANSM\_CS\_STARTED)

CANIF\_SET\_TX\_ONLINE)

Start the error recovery mechanism

Can\_InitController(Controller, \*Config).

[ECUC\_CanSM\_00335] without a respective mode indication from the

CANSM\_E\_MODE\_REQUEST\_TIMEOUT to DET as a runtime error [SWS\_CanSM\_00435][SWS\_CanSM\_00538][SWS\_CanSM\_006 51] CANSM informs the Communication Manager about the communication status (COMM\_SILENT\_COMMUNICATION, COMM\_NO\_COMMUNICATION, COMM\_FULL\_COMMUNICATION,

 [SWS\_CanSM\_00431][SWS\_CanSM\_00434][[SWS\_CanSM\_00 508] CANSM informs the Communication Manager about the communication status (CANSM\_BSWM\_NO\_COMMUNICATION,

a reset of the CAN controller: CanIf\_SetControllerMode(…,

CanIf\_SetPduMode(...,CANIF\_SET\_TX\_OFFLINE/

**Recovery** The recovery is triggered by the CAN State Manager:

CANIF\_CS\_STARTED).

CAN\_T\_STARTED).

In case of timeout, the CAN driver does not complete the requested

18 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

Communication Services

DCM Diagnostic

Com. Manager

Communication Hardw are Abstraction

CAN Interface

CAN Transport Protocol

PDU Router

CAN Transceiver Driver

AUTOSAR COM

**RTE**

**Application Layer**

SPIHandler Driver

External CAN Controller Communication Drivers

CAN State Manager

SPI **µC** CAN

Driver for ext. CAN ASIC

CAN Driver

CAN NM

Generic NM Interface

**Detection** Notified by ComM\_BusSM\_ModeIndication when the Bus Off is

**Report** Propagate the indicated state to the users (through the RTE)

or recovered (see [CAN State Manager](#page-17-0) above)

**Reaction** N/A

**Recovery** N/A

<span id="page-18-0"></span>**Recovery** N/A

<span id="page-18-1"></span>**5.3 Signal error**

**5.3.1.1 Summary**

**5.2.2.2.5 BSW State Manager**

**Reaction** not standardized **Report** not standardized

**5.3.1 CAN Transmission buffer full**

Notification

Detection

confirmed or recovered (see [CAN State Manager](#page-17-0) above)

**Detection** Notified by BswM\_CanSM\_RequestMode when the Bus Off is confirmed

19 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

I/O Drivers

DIO Driver

IPDU multiplexer

Note: this mechanism can be used in combination with the [COM TX Deadline](#page-22-0)  [Monitoring](#page-22-0) or [CAN Transport Protocol error during transmission](#page-23-0) mechanisms.

**Figure 5: Information path for the CAN transmission buffer full**

**System Services**

FIM DEM

DET

**Detection** A Write request is received when there are no more available HW

**Report** The CAN driver informs the CAN Interface that it is currently busy with

Transmit buffering can be enabled or disabled:

returns the value E\_NOT\_OK.

object for this transmission, and other transmission cannot be

Can\_Write [SWS\_Can\_00233], [SWS\_Can\_00213],

[SWS\_Can\_00215], [SWS\_Can\_00214], [SWS\_Can\_00039]

an higher priority message or cannot be preempted, and cannot send a

 Transmit buffering disabled: if a transmit request fails, then the L-PDUs to be transmitted are lost and the API CanIf\_Transmit()

 [SWS\_CanIf\_00068] If the function CanIf\_Transmit() is called and if the CanIf has to store the L-PDU in the transmit L-PDU buffer, then if the corresponding CanIfTxBuffer is already filled, the CanIf shall overwrite the older L-PDU with the recent L-PDU.

The error is either reported by the return code of CanIf\_Transmit() or

indirectly by the lack or transmission confirmation afterwards.

See also the [COM TX Deadline Monitoring,](#page-22-0) which provide a mechanism to detect

This error may also impact a TP (Transport Protocol) communication; in that case,

this will be detected as a [CAN Transport Protocol error during transmission.](#page-23-0)

**5.3.1.2 Roles of the modules**

preempted.

and react (from SWC) in case of such an error.

new message currently

**5.3.1.2.1 CAN Driver**

**Reaction** N/A

**Recovery** N/A **5.3.1.2.2 CAN Interface**

**Reaction** N/A

**Recovery** N/A

**Detection**

**Report**

20 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-20-0"></span>**5.3.2 CAN Reception DLC error**

**Figure 6: Information path for the CAN reception DLC error**

ECU, but can be caused by the ECU's environment.

COM RX [Deadline Monitoring](#page-21-0) mechanism.

**5.3.2.2 Roles of the modules**

**5.3.2.2.1 CAN Interface**

**Reaction** N/A

**5.3.2.1 Summary**

21 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

SWS\_CanIf\_00006: Invalid values of CanDlc [for the

**Report** SWS\_CanIf\_00168: If the DLC check fails, the CANIF reports

the COM RX Deadline Monitoring mechanism.

Other upper layers are not informed.

Note: the [CAN Reception DLC error](#page-20-0) mechanism can be used in combination with the

Also, the reception of a wrong DLC does not necessarily indicate a malfunction in the

**Detection** [SWS\_CanIf\_00026] (CanIf\_RxIndication) The CAN Interface is

responsible for checking the length when a receive indication is triggered. This check occurs only in development mode or in production mode if the module is configured with the DLC check

feature and the PDU is configured with a non-null DLC.

CANIF\_E\_INVALID\_DATA\_LENGTH error to DET as runtime-error.

No receive indication is executed. Error reactions should be based on

Communication Services

DCM Diagnostic

Com. Manager

Communication Hardw are Abstraction

CAN Interface

CAN Transport Protocol

PDU Router

CAN Transceiver Driver

AUTOSAR COM

**RTE**

**Application Layer**

SPIHandler Driver

External CAN Controller Communication Drivers

CAN State Manager

SPI **µC** CAN

Driver for ext. CAN ASIC

CAN Driver

CAN NM

Generic NM Interface

CanIf\_RxIndication API] will be reported to the DET

See also the COM RX [Deadline Monitoring,](#page-21-0) which provide a mechanism to detect

This error may also affect the CAN Transport or Network Management protocols; in these cases, the error will also be detected by the [CAN Transport Protocol error](#page-25-0) 

(CANIF\_E\_INVALID\_DATA\_LENGTH) **Recovery** [SWS\_CanIf\_00168] No receive indication is executed

<span id="page-21-0"></span>[during reception](#page-25-0) mechanism or by the Network Management protocol.

**System Services**

FIM DEM

DET

and react (from SWC) in case of such an error.

**5.3.3 COM RX Deadline Monitoring**

**5.3.3.1 Summary**

22 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Reaction** [SWS\_Com\_00470] [SWS\_Com\_00513] [SWS\_Com\_00500]

**Report** [SWS\_Com\_00556] The upper layer (RTE) is notified by

**Detection** [SWS\_Com\_00292] If configured, AUTOSAR COM will notice the failure because no signals were received for a given period of time

I/O Drivers

DIO Driver

IPDU multiplexer

AUTOSAR COM can replace the value with a default value or keep the

**Figure 7: Information path for the COM reception deadline monitoring**

previous value.

Com\_CbkRxTOut

**5.3.3.2 Roles of the modules**

Notification

Detection

Recovery initiator

<span id="page-21-1"></span>**5.3.3.2.1 AUTOSAR COM**

Communication Services

DCM Diagnostic

Com. Manager

Communication Hardw are Abstraction

CAN Interface

CAN Transport Protocol

PDU Router

CAN Transceiver Driver

AUTOSAR COM

**RTE**

**Application Layer**

SPIHandler Driver

External CAN Controller Communication Drivers

CAN State Manager

SPI **µC** CAN

Driver for ext. CAN ASIC

CAN Driver

CAN NM

Generic NM Interface

AUTOSAR COM can replace the value with a default value or keep the

**Recovery** [SWS\_Com\_00470] [SWS\_Com\_00513] [SWS\_Com\_00500]

(or Rte\_COMCbkRxTOut\_<sg>). (see [AUTOSAR COM](#page-21-1) above)

**Report** The RTE informs the SWC with a DataReceiveErrorEvent.

**Detection** The RTE is notified by AUTOSAR COM by Rte\_COMCbkRxTOut\_<sn>

**Detection** The SWC is notified by the RTE (DataReceiveErrorEvent), the status of the transmission is requested with an Rte\_Feedback API.

**Reaction** The SWC can decide to re-send the signals or ignore the error.

previous value.

**Recovery** See [AUTOSAR COM](#page-21-1) and [SWC.](#page-22-1)

(see [RTE](#page-22-2) above)

<span id="page-22-0"></span>**5.3.4 COM TX Deadline Monitoring**

Notification

Detection

Recovery

Recovery initiator

**Recovery** The SWC can decide to re-send the signals.

**System Services**

FIM DEM

DET

<span id="page-22-2"></span>**5.3.3.2.2 RTE**

<span id="page-22-1"></span>**5.3.3.2.3 SWC**

**Reaction** N/A

**Report** N/A

**5.3.4.1 Summary**

23 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

I/O Drivers

DIO Driver

IPDU multiplexer

**Figure 8: Information path for the COM transmission deadline monitoring**

confirmation for the transmissions. **5.3.4.2 Roles of the modules**

transmission.

Com\_CbkTxTOut

**Detection** The RTE is notified by AUTOSAR COM with:

<span id="page-23-0"></span>**Recovery** The SWC can decide to re-send the signals.

**5.3.5 CAN Transport Protocol error during transmission**

the use cases where a CAN frame fails to be transmitted.

Rte\_COMCbkTxTOut\_<sn>?)

**5.3.4.2.1 AUTOSAR COM**

**Reaction** N/A

**Reaction** N/A

**Report** N/A

**5.3.4.2.2 RTE**

<span id="page-23-1"></span>**5.3.4.2.3 SWC**

**Recovery** See [SWC.](#page-23-1)

**Recovery** See [SWC.](#page-23-1)

This feature should only be used if the lower layer communication modules provide

[SWS\_Rte\_03775] Rte\_COMCbkTxTErr\_<sn> (or

**Report** The RTE informs the SWC with a DataSendCompletedEvent, and provides the status with an Rte\_Feedback API.

**Detection** The SWC is notified by the RTE (DataSendCompletedEvent), the

**Reaction** The SWC can decide to re-send the signals, log or ignore the error.

This use case is a functionality of the Transport Protocol, and is defined in the functional behavior of the CANTP module. It is mentioned here for completeness of

The analysis below only takes into account a timeout error in the CANTP protocol, but the behavior will be the same for other busses or other transport protocol errors.

status of the transmission is requested with an Rte\_Feedback API.

configured, AUTOSAR COM will notice a timeout after the deadline for transmission is elapsed, if the lower layer modules do not confirm the

**Detection** [SWS\_Com\_00304] If the transmission deadline monitoring is

**Report** [SWS\_Com\_00554] The upper layer (RTE) is notified by

24 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**5.3.5.1 Summary**

**5.3.5.2 Roles of the modules**

request.

<span id="page-24-0"></span>**5.3.5.2.1 CANTP**

<span id="page-24-1"></span>**Recovery** N/A **5.3.5.2.2 PDUR**

25 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Figure 9: Information path for the CAN Transport Protocols errors during transmission**

Note: In the figure above, the DCM represents the CANTP user. Other users of CANTP should react similarly (they will receive the indication of failures, and are responsible for initiating a recovery). Another user could be a SWC, with the

communication routed to AUTOSAR COM by the PDU Router, or a Complex Driver.

**Reaction** [SWS\_CanTp\_00205] If a timeout is detected, the transmission is

**Report** [SWS\_CanTp\_00229] Any error is reported to the DET as a runtime

error (event CANTP\_E\_TX\_COM, CANTP\_E\_COM)

or different communication channels.

PduR\_CanTpTxConfirmation.

**Detection** The CANTP module implement the CAN Transport Layer protocol, and is responsible to detect any timeout during a transmission.

cancelled. The module is ready to process another transmission

Note: these events cannot be used during run-time to build a reaction for this error case because it does not differentiate different error cases

[SWS\_CanTp\_00205] The error is also reported to the user of the

CANTP (for example, the DCM through the PDUR) with the

**Detection** The PDUR is informed via the PduR\_CanTpTxConfirmation API.

**Report** The error is routed to the CANTP user (Dcm\_TxConfirmation)

**Reaction** [SWS\_Dcm\_00351] Transmission resources (transmit buffer) are

**Report** The user is informed with the ConfirmationRespPend operation.

react similarly. This is for example the case of the AUTOSAR COM module.

Note: Other users of CANTP should provide a similar notification callout and should

Dcm\_TxConfirmation Result parameter (see [PDUR](#page-24-1) above). There is also an internal timeout handler for diagnostic sessions.

unlocked. And other error handling features (timeout in the DCM) are

**Detection** [SWS\_Dcm\_00351] The DCM is informed with the

(see [CANTP](#page-24-0) above)

cancelled.

<span id="page-25-0"></span>**5.3.6 CAN Transport Protocol error during reception**

**Reaction** N/A

**Recovery** N/A

**Recovery** N/A

**5.3.6.1 Summary**

**5.3.5.2.3 DCM**

26 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Figure 10: Information path for the CAN Transport Protocols errors during reception**

Note: In the figure above, the DCM represent the CANTP user. Other users of CANTP should react similarly (they will receive the indication of failures, and are responsible for initiating a recovery). Another user could be a SWC, with the

**Reaction** [SWS\_CanTp\_00205] If a timeout is detected, the reception is

error (event CANTP\_E\_RX\_COM, CANTP\_E\_COM)

**5.3.6.2 Roles of the modules**

cancelled.

communication channels.

[CANTP](#page-26-1) above).

**5.3.7 CANNM TX Deadline Monitoring**

Dcm\_RxIndication)

PduR\_CanTpRxIndication.

**Report** The error is routed to the CANTP user (for example,

**Reaction** Reception resources (receive buffer) are unlocked.

<span id="page-26-1"></span>**5.3.6.2.1 CANTP**

**Recovery** N/A **5.3.6.2.2 PDUR**

**Reaction** N/A

**Recovery** N/A

**Report** N/A **Recovery** N/A

**5.3.6.2.3 DCM**

communication routed to AUTOSAR COM by the PDU Router, or a Complex Driver.

**Detection** The CANTP module implement the CAN Transport Layer protocol, and is responsible to detect any timeout during a reception.

**Report** [SWS\_CanTp\_00229] Any error is reported to the DET as a runtime

Note: these events cannot be used to build a reaction for this error case

because it does not differentiate different error cases or different

[SWS\_CanTp\_00205] The error is also reported to the user of the

CANTP (for example, the DCM through the PDUR) with the

**Detection** The PDUR is informed via the PduR\_CanTpRxIndication API (see

**Detection** The DCM is informed with the Dcm\_RxIndication Result parameter.

Note: Other users of CANTP should provide a similar notification callout and should

This use case is not really an error. It is a functionality of the Network Management, and is defined in the functional behavior of the CANNM module. It is mentioned here

<span id="page-26-0"></span>react similarly. This is for example the case of the AUTOSAR COM module.

for completion of the use cases where a CAN frame fails to be transmitted.

There is also an internal timeout handler for diagnostic sessions.

27 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

Communication Services

DCM Diagnostic

Com. Manager

Communication Hardw are Abstraction

CAN Interface

CAN Transport Protocol

PDU Router

CAN Transceiver Driver

AUTOSAR COM

**RTE**

**Application Layer**

SPIHandler Driver

External CAN Controller Communication Drivers

CAN State Manager

SPI **µC** CAN

Driver for ext. CAN ASIC

CAN Driver

CAN NM

Generic NM Interface

<span id="page-27-0"></span>**5.3.8 PDU replication error**

**Figure 11: Information path for the PDU replication error**

**System Services**

FIM DEM

DET

reported to the RTE.

COM RX [Deadline Monitoring](#page-21-0) mechanism.

the RTE

the RTE.

specifically for this error.

Recovery initiator

Detection

**5.3.8.2.1 AUTOSAR COM**

**Report** N/A

**5.3.8.2 Roles of the modules**

**5.3.8.1 Summary**

28 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Recovery** If enough copies are received for a PDU, the voted PDU is reported to

This mechanism is internal to the AUTOSAR COM module. No notifications exist

I/O Drivers

DIO Driver

IPDU multiplexer

Note: the [PDU replication error](#page-27-0) mechanism can be used in combination with the

**Reaction** [SWS\_Com\_00596] The PDU is reported to the RTE only after reception of a quorum of identical values.

**Detection** The detection is indirect since only voted signals or signal groups are

COM RX [Deadline Monitoring](#page-21-0) mechanism.

Other PDU are discarded and may result in a detection by the

[SWS\_Com\_00597] signals and signal groups are reported only once to

Communication Services

DCM Diagnostic

Com. Manager

Communication Hardw are Abstraction

CAN Interface

CAN Transport Protocol

PDU Router

CAN Transceiver Driver

AUTOSAR COM

**RTE**

**Application Layer**

SPIHandler Driver

External CAN Controller Communication Drivers

CAN State Manager

SPI **µC** CAN

Driver for ext. CAN ASIC

CAN Driver

CAN NM

Generic NM Interface

<span id="page-28-0"></span>**5.3.9 PDU counter error**

**Figure 12: Information path for the PDU counter error**

**System Services**

FIM DEM

DET

sequence PDUs

is discarded.

specifically for this error.

Recovery initiator

Detection

**5.3.9.2.1 AUTOSAR COM**

**Report** N/A

RX [Deadline Monitoring](#page-21-0) mechanism.

**5.3.9.2 Roles of the modules**

**5.3.9.1 Summary**

29 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

This mechanism is internal to the AUTOSAR COM module. No notifications exist

I/O Drivers

DIO Driver

IPDU multiplexer

Note: the [PDU counter error](#page-28-0) mechanism can be used in combination with the [COM](#page-21-0) 

**Detection** The AUTOSAR COM module is responsible for the detection of out of

**Reaction** [SWS\_Com\_00590] If the PDU counter of the received PDU does not

**Recovery** This mechanisms does not introduce new mechanisms: as a result of a

dropped PDU, an RX timeout may be detected.

match the expected one (within the defined threshold margin), the PDU

Communication Services

DCM Diagnostic

Com. Manager

Communication Hardw are Abstraction

CAN Interface

CAN Transport Protocol

PDU Router

CAN Transceiver Driver

AUTOSAR COM

**RTE**

**Application Layer**

SPIHandler Driver

External CAN Controller Communication Drivers

CAN State Manager

SPI **µC** CAN

Driver for ext. CAN ASIC

CAN Driver

CAN NM

Generic NM Interface

<span id="page-29-0"></span>**5.3.10 Client / Server timeout**

**Figure 13: Information path for the client / server timeout**

**System Services**

FIM DEM

DET

of timeouts.

**5.3.10.2 Roles of the modules**

Notification

Detection

Recovery initiator

**5.3.10.2.1RTE**

<span id="page-29-1"></span>**5.3.10.2.2SWC**

**Reaction** N/A

**Report** N/A

**Recovery** See [SWC.](#page-29-1)

**5.3.10.1 Summary**

30 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** [SWS\_Rte\_3763] If configured, the RTE is responsible for the detection

I/O Drivers

DIO Driver

IPDU multiplexer

**Report** [SWS\_Rte\_1107, SWS\_Rte\_1114] The RTE informs the SWC with a

**Detection** The SWC is notified by the RTE (DataSendCompletedEvent), the status

**Reaction** The SWC can decide to re-send the request, log or ignore the error.

where timeout are not taken into account)

Rte\_Call or Rte\_Result API.

**Recovery** The SWC can decide to re-send the request.

(Note that there are some exception for local inter-ECU communication

AsynchronousServerCallReturnsEvent, and provides the status with an

of the transmission is returned with the Rte\_Call or Rte\_Result API.

<span id="page-30-0"></span>**6 NVRAM related errors**

<span id="page-30-2"></span>**6.1.1 Error handling mechanisms** 

**Figure 14: NVRAM Error Handling Mechanisms Overview**

NVRAM stack are handled by the NVRAM Manager.

between EEPROM and Flash drivers.

<span id="page-30-1"></span>**6.1 Overview**

•

•

•

•

•

•

•

CRC check

Static block check

Write verification

Job failure detection

Read consistency check

Job failure detection confirmation

**Error detection mechanisms**

Loss of redundancy detection

31 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

On the lower levels of the NVRAM stack, mechanisms are implemented in the drivers to detect hardware access problems. Detection mechanisms are harmonized

**RTE**

Memory Services

NVRAM Manager (NvM)

Memory Hardware Abstraction

Mem Abstraction Interface (MemIf)

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

Flash EEPROM Emulation (Fee)

> Ext. Flash Driver (Fls)

> > Int. Flash Driver

**Application Layer**

On the upper layers of the NVRAM stack (mainly in the NVRAM manager), mechanisms are implemented to detect data corruption, memory address corruption and loss of redundancy. All the recovery mechanisms for the detected errors in the

The error can be reported in polling or interrupt mode. The whole memory stack must

be configured consistently with the usage done by SWC and BSW users.

COM Drivers

SPI Handler Driver

External EEPROM

Ext. EEPROM Driver (Eep)

EEPROM Abstraction (Ea)

AUTOSAR CP R19-11

•

•

•

•

•

Read Retry

Write Retry

Read ROM data

Read Redundant Block

**Recovery mechanisms**

Write Redundant Block

**DEM error (reporter in bold)**

<span id="page-31-0"></span>**6.1.2 Error list for NVRAM stack**

**Error Description**

The flash write job failed due

The flash erase job failed due

The flash read job failed due to

The flash compare job failed

Expected hardware ID not matched during initialization of

The EEPROM write job failed

The EEPROM erase job failed

The EEPROM read job failed

The EEPROM compare job

The Flash Eeprom Emulation

**EEPROM Abstraction / Flash Emulation level errors**

detects a problem of consistency in the block to

The Eeprom Abstraction emulation detects a problem of consistency in the block to

read.

read.

**NVRAM Manager level errors**

the driver.

**Driver level errors** [Flash write job](#page-34-1) 

[error](#page-34-1)

[error](#page-39-1)

[Flash](#page-42-0)  [compare job](#page-42-0) 

[error](#page-42-0)

[Flash erase](#page-37-0)  [job error](#page-37-0)

[Flash read job](#page-39-1) 

External Flash Hardware ID Mismatch

EEPROM write job error

EEPROM erase job error

EEPROM read job error

EEPROM compare job

error

[FEE](#page-55-1) 

[EA](#page-57-1) 

[consistency](#page-55-1)  [check error](#page-55-1)

[consistency](#page-57-1)  [check error](#page-57-1)

> 32 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detectio n module**

to a hardware error. FLS **FLS**\_E\_WRITE\_FAILED NVM :

due to a hardware error. FLS **FLS**\_E\_COMPARE\_FAILED None

due to a hardware error. EEP **EEP**\_E\_WRITE\_FAILED NVM :

failed due to a hardware error. EEP **EEP**\_E\_COMPARE\_FAILED None

due to a hardware error. EEP **EEP**\_E\_ERASE\_FAILED

due to a hardware error. EEP **EEP**\_E\_READ\_FAILED

FLS **FLS**\_E\_UNEXPECTED\_

FEE **NVM**\_E\_INTEGRITY\_FAILE

EA **NVM**\_E\_INTEGRITY\_FAILE

D

D

FLASH\_ID None

to a hardware error. FLS **FLS**\_E\_ERASE\_FAILED

a hardware error. FLS **FLS**\_E\_READ\_FAILED

AUTOSAR CP R19-11

**Mitigator with BSW recovery actions**

Write Retry

 Write Retry if write processing

 Read Retry Read Redundant

Read ROM

Write Retry

 Write Retry if write processing

 Read Retry Read Redundant

Read ROM

Read Redundant

Read Redundant

Read ROM

Read ROM

NVM :

involved

NVM :

Block

block

NVM :

Block

block

NVM :

Block

block

NVM :

involved

NVM :

Block

block

**DEM error (reporter in bold)**

NVM **NVM**\_E\_VERIFY\_FAILED NVM :

**Detectio n module**

D

D

data Data read from the memory is corrupted i.e. not as intended.

device i.e. stored data is not as intended.

values of other cells are overwritten instead.

from other cells are obtained instead.

The cells at the intended address are not read. The values

Data written into the memory is corrupted by the memory

The cells at the intended address are not written to. The

REDUNDANCY

block failed. NVM **NVM**\_E\_INTEGRITY\_FAILE

check Error Static Block ID Check failed NVM **NVM**\_E\_WRONG\_BLOCK\_I

reading or writing. NVM **NVM**\_E\_LOSS\_OF\_

**6.1.3 Mappings of EH mechanisms to NVRAM hardware failure modes**

The following NVRAM hardware failure modes have been considered:

FM01 No access The memory device cannot be accessed.

recovery failure. NVM **NVM**\_E\_REQ\_FAILED None

**Error Description**

The CRC check on the RAM

The NVRAM Block written to NVRAM is immediately read back and compared with the original content in RAM.

Redundant block invalid during

Job failure is confirmed after

**ID Short name Description**

<span id="page-32-0"></span>**Table 4: NVRAM stack error list**

FM02 Read corrupt

FM04 Write corrupt data

> Write to incorrect address

**Table 5: NVRAM hardware failures modes**

A – Full coverage for the considered FM

Read from incorrect address

[NVM CRC](#page-59-1)  [Check](#page-59-1)

NVM Write verification error

Static Block

[Loss of](#page-63-0)  [redundancy](#page-63-0)

[NVM API](#page-65-0)  [request failure](#page-65-0)

FM03

FM05

defined by:

33 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

The tables below show error handling mechanisms relevant for each FM and a qualitative estimation of the efficiency of the mechanisms. The qualitative measure is

AUTOSAR CP R19-11

NVM :

Block

block

NVM :

Block

block

NVM :

Block.

**Mitigator with BSW recovery actions**

Read Redundant

Read ROM

Write Retry

 Read Retry Read Redundant

Read ROM

 Recovery of the corrupted NV

Job Failure

accessed. <sup>A</sup> <sup>N</sup> <sup>N</sup> <sup>N</sup>

corrupted i.e. not as intended. <sup>N</sup> <sup>P</sup> <sup>N</sup> <sup>N</sup>

Read Retry (1)

accessed. <sup>P</sup> <sup>N</sup> <sup>P</sup> <sup>P</sup> <sup>N</sup>

corrupted i.e. not as intended. <sup>P</sup> <sup>P</sup> <sup>P</sup> <sup>N</sup> <sup>N</sup>

Read

Redundant

Block

Read ROM

P P P N N

N N N P P

N N N P P

data

Write Retry

Write

Redundant

Block

Detection

CRC Check

P – Partial coverage for the considered FM

N – No coverage for the considered FM

FM01 No access The memory device cannot be

instead.

**Mode Description**

**Table 6: Mappings of detection mechanisms to failure modes**

FM01 No access The memory device cannot be

intended.

**Table 7: Mappings of recovery mechanisms to failure modes**

Data read from the memory is

The cells at the intended address are not read. The values from other cells are obtained instead.

Data written into the memory is corrupted by the memory device i.e. stored data is not as intended.

The cells at the intended address are not written to. The values of

other cells are overwritten

Data read from the memory is

Data written into the memory is corrupted by the memory device

address are not written to. The

The cells at the intended address are not read. The values from other cells are

i.e. stored data is not as

The cells at the intended

values of other cells are overwritten instead.

obtained instead.

**Mode Description**

**ID Failure** 

FM02 Read corrupt data

FM04 Write corrupt data

> Write to incorrect address

**ID Failure** 

FM02 Read corrupt data

FM04 Write corrupt data

> Write to incorrect address

Read from incorrect address

Read from incorrect address

FM03

FM05

FM03

FM05

34 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

AUTOSAR CP R19-11

Static Block

N P P N

N N N A

N N N P

ID Check

Write

Verification

<span id="page-34-0"></span>(1) For transient errors

<span id="page-34-1"></span>**6.2 Driver level errors**

**6.2.1 Flash write job error**

System Services

FIM DET DEM

Notification

Recovery

Detection

Polling

[NVM API request failure.](#page-65-0)

<span id="page-34-2"></span>**6.2.1.2.1 Flash controller Detection** HW dependent

**Reaction** N/A

**6.2.1.2 Roles of the modules**

**6.2.1.1 Summary**

35 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Report** Depending on the Driver configuration or HW implementation, the

Write job error is detected by HW (). Flash Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (). Upper layers have to reset some internal states in order to accept new requests. A recovery mechanism is present in the NVM module which permits to retry a write job in case of failure (). If the recovery also fails (), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to NOK (), see

COM Drivers

SPI Handler Driver

External EEPROM

Recovery Initiator <sup>1</sup>

Ext. EEPROM Driver

EEPROM Abstraction

2

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

2

Flash EEPROM Emulation

Ext. Flash Driver

4 3

5

Int. Flash Driver

**Figure 15: Information path for the Flash write job error (for internal flash)**

**RTE**

5

**Application Layer**

error can be reported in a register or the controller can report the error

[FLS052] The module state is set to MEMIF\_IDLE, ready to accept

 [SWS\_Fls\_00105] [SWS\_Fls\_00035] The error shall be polled by the Flash EEPROM Emulation with the function Fls\_GetJobResult

 [SWS\_Fls\_00263] [FLS168] The error shall be reported to the Flash EEPROM Emulation by the callback function

 [SWS\_Fee\_00091] [SWS\_Fee\_00035] The error shall be polled by the Memory Abstraction Interface with the function

Fee\_GetJobResult (job result set to MEMIF\_JOB\_FAILED). [SWS\_Fee\_00056] [SWS\_Fee\_00054] The error shall be reported to the NVRAM Manager via the Callback function

**Detection** Reported by the Flash Eeprom Emulation (see [Flash Eeprom](#page-35-2) 

[emulation](#page-35-2) above), only if the stack is configured in polling mode

 [MemIf043] [MemIf053] The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job result set to

 Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see [Memory Abstraction Interface](#page-35-3) above). Notification by FEE with the callback function NvM\_JobErrorNotification (see [Flash Eeprom emulation](#page-35-2) above).

to the driver with an interrupt.

**Reaction** [SWS\_Fls\_00105] The job is aborted.

new jobs.

**Detection** Reported by the Flash controller (see [Flash controller](#page-34-2) above).

Depending on the Flash Driver configuration:

(job result set to MEMIF\_JOB\_FAILED).

Fee\_JobErrorNotification.

NvM\_JobErrorNotification.

**Report** Only if the stack is configured in polling mode :

MEMIF\_JOB\_FAILED).

Depending on the configuration

**Detection** Depending on the stack configuration:

**Detection** Reported by the Flash Driver (see [Flash driver](#page-35-1) above). **Reaction** [SWS\_Fee\_00054] Implementation specific error handling.

**Report** [SWS\_Fls\_00004] [SWS\_Fls\_00105] The error is reported to the DEM with the error code FLS\_E\_WRITE\_FAILED.

**Recovery** See [NVRAM Manager.](#page-35-0)

<span id="page-35-2"></span>**Recovery** See [NVRAM Manager.](#page-35-0) **6.2.1.2.3 Flash Eeprom emulation**

<span id="page-35-3"></span>**Recovery** See [NVRAM Manager.](#page-35-0) **6.2.1.2.4 Memory Abstraction Interface**

**Recovery** See [NVRAM Manager.](#page-35-0)

<span id="page-35-0"></span>**6.2.1.2.5 NVRAM Manager**

**Reaction** N/A

**Report** Depending on the configuration:

<span id="page-35-1"></span>**6.2.1.2.2 Flash driver**

36 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Reaction** [SWS\_NvM\_00213] [SWS\_NvM\_00296] Increment write retry counter. If the number of retries is exceeded, the request is aborted. **Report** [SWS\_NvM\_00213] [SWS\_NvM\_00296] If recovery actions abort, the error NVM\_E\_REQ\_FAILED is reported to the DEM.

 [SWS\_NvM\_00451] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The error shall be polled by the user with the function

 [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

NVRAM Manager controls the error recovery mechanism. The

it polls the job status with the GetErrorStatus operation on the

 it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be invoked by

NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK).

SingleBlockCallbackFunction or MultiBlockCallbackFunction.

**Recovery** [SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The

**Detection** If necessary for the design of an error handling strategy, the SWC can

13.3.2 Ports and Port Interface for Notifications

recovery mechanism is (if configured) "write retry".

client port connected to the NVM

be designed in two different ways:

13.3.1.3 Port Interface

of Autosar\_SWS\_NVRAMManager.pdf

the NVM.

**6.2.1.2.6 Application Software Component**

See sections

37 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-37-0"></span>**6.2.2 Flash erase job error**

System Services

FIM DET DEM

Notification

Recovery

Detection

Polling

**6.2.2.1 Summary**

38 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Report** Depending on the Driver configuration or HW implementation, the

**Detection** Reported by the Flash controller (see [Flash controller](#page-37-1) above).

error can be reported in a register or the controller can report the error

[FLS052] The module state is set to MEMIF\_IDLE, ready to accept

Erase job error is detected by HW (). Flash Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (). Upper layers have to reset some internal states in order to accept new requests. If the erase driver job is part of a write operation, write retries are initiated by the NVRAM manager () as soon as the error is reported to this layer. If the recovery also fails (), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job

COM Drivers

SPI Handler Driver

External EEPROM

Recovery Initiator <sup>1</sup>

Ext. EEPROM Driver

EEPROM Abstraction

2

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

2

Flash EEPROM Emulation

Ext. Flash Driver

4 3

5

Int. Flash Driver

**Figure 16: Information path for the flash erase job error (for internal flash)**

**RTE**

5

**Application Layer**

result to NOK (), see [NVM API request failure.](#page-65-0)

to the driver with an interrupt.

**Reaction** [SWS\_Fls\_00104] The job is aborted.

**6.2.2.2 Roles of the modules**

**Recovery** [See NVRAM Manager.](#page-38-0)

<span id="page-37-1"></span>**6.2.2.2.1 Flash controller Detection** HW dependent.

**Reaction** N/A

<span id="page-37-2"></span>**6.2.2.2.2 Flash driver**

new jobs.

<span id="page-38-1"></span>**Recovery** [See NVRAM Manager.](#page-38-0) **6.2.2.2.3 Flash Eeprom emulation**

**Recovery** [See NVRAM Manager.](#page-38-0)

<span id="page-38-2"></span>**6.2.2.2.4 Memory Abstraction Interface**

**Recovery** [See NVRAM Manager.](#page-38-0)

**Reaction** If write processing involved :

**Recovery** If write processing involved :

<span id="page-38-0"></span>**6.2.2.2.5 NVRAM Manager**

**Report** Depending on the configuration:

MEMIF\_JOB\_FAILED).

**Detection** Depending on the stack configuration:

**Reaction** N/A

**Report** Depending on the configuration:

**Report** [SWS\_Fls\_00004] [SWS\_Fls\_00104] The error is reported to the DEM with the error code FLS\_E\_ERASE\_FAILED.

> [SWS\_Fls\_00104] [SWS\_Fls\_00035] The error shall be polled by the Flash EEPROM Emulation with the function Fls\_GetJobResult

> [SWS\_Fls\_00263] [FLS168] The error shall be reported to the Flash EEPROM Emulation by the callback function

> [SWS\_Fee\_00091] [SWS\_Fee\_00035] The error shall be polled by the Memory Abstraction Interface with the function

> [SWS\_Fee\_00056] [SWS\_Fee\_00054] The error shall be reported to the NVRAM Manager via the Callback function

Fee\_GetJobResult (job result set to MEMIF\_JOB\_FAILED).

**Detection** Reported by the Flash Eeprom Emulation (see [Flash Eeprom](#page-38-1) 

[emulation](#page-38-1) above), only if the stack is configured in polling mode

 [MemIf043] [MemIf053] The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job result set to

 Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see [Memory Abstraction Interface](#page-38-2) above).

If the number of retries is exceeded, the request is aborted.

NvM\_JobErrorNotification (see [Flash Eeprom emulation](#page-38-1) above).

[SWS\_NvM\_00213] [SWS\_NvM\_00296] Increment write retry counter.

The error can is available by polling the NVRAM Manager with the

[SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The NVRAM Manager controls the error recovery mechanism. The

Notification by FEE with the callback function

NVM\_E\_REQ\_FAILED is reported to the DEM.

function NvM\_GetErrorStatus (job result set to

**Report** [SWS\_NvM\_00271] [SWS\_NvM\_00269] The error

NVM\_REQ\_NOT\_OK).

Depending on the Flash Driver configuration:

(job result set to MEMIF\_JOB\_FAILED).

**Detection** Reported by the Flash Driver (see [Flash driver](#page-37-2) above). **Reaction** [SWS\_Fee\_00054] Implementation specific error handling.

Fee\_JobErrorNotification.

NvM\_JobErrorNotification.

39 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

recovery mechanism is (if configured) "write retry".

server port which shall be invoked by the NVM.

13.3.2 Ports and Port Interface for Notifications of

Autosar\_SWS\_NVRAMManager.pdf

**RTE**

5

**Application Layer**

be designed in two different ways:

port connected to the NVM

13.3.1.3 Port Interface

**Detection** If necessary for the design of an error handling strategy, the SWC can

it polls the job status with the GetErrorStatus operation on the client

it provides a server runnables attached to a NvMNotifyJobFinished

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

2

Flash EEPROM Emulation

Ext. Flash Driver

4 3

5

Int. Flash Driver

**6.2.2.2.6 Application Software Component**

See sections

<span id="page-39-0"></span>**6.2.3 Flash read job error**

System Services

FIM DET DEM

Notification

Recovery

Detection

Polling

<span id="page-39-1"></span>**6.2.3.1Summary**

40 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

Read job error is detected by HW. Flash Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (). Upper layers have to reset some internal states in order to accept new requests. Recovery is initiated by the NVRAM manager (): one or more read attempts shall be made before continuing to read the redundant block or ROM data. If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data

COM Drivers

SPI Handler Driver

External EEPROM

Recovery Initiator <sup>1</sup>

Ext. EEPROM Driver

EEPROM Abstraction

2

**Figure 17: Information path for the flash read job error (internal flash)**

quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-63-0). If the recovery also fails (), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to NOK (), see

**Report** Depending on the Driver configuration or HW implementation, the

**Report** [SWS\_Fls\_00004] [SWS\_Fls\_00106] The error is reported to the DEM with the error code FLS\_E\_READ\_FAILED

**Detection** Reported by the Flash controller (see [Flash controller](#page-40-1) above).

Depending on the Flash Driver configuration:

(job result set to MEMIF\_JOB\_FAILED).

**Detection** Reported by the Flash Driver (see [Flash driver](#page-40-2) above). **Reaction** [SWS\_Fee\_00054] Implementation specific error handling.

to the driver with an interrupt.

Fee\_JobErrorNotification.

NvM\_JobErrorNotification.

MEMIF\_JOB\_FAILED).

**Reaction** [SWS\_Fls\_00106] The job is aborted.

error can be reported in a register or the controller can report the error

[FLS052] The module state is set to MEMIF\_IDLE, ready to accept

 [SWS\_Fls\_00106] [SWS\_Fls\_00035] The error shall be polled by the Flash EEPROM Emulation with the function Fls\_GetJobResult

 [SWS\_Fls\_00263] [FLS168] The error shall be reported to the Flash EEPROM Emulation by the callback function

 [SWS\_Fee\_00091] [SWS\_Fee\_00035] The error shall be polled by the Memory Abstraction Interface with the function

 [SWS\_Fee\_00056] [SWS\_Fee\_00054] The error shall be reported to the NVRAM Manager via the Callback function

 [MemIf043] [MemIf053] The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job result set to

Fee\_GetJobResult (job result set to MEMIF\_JOB\_FAILED).

[NVM API request failure.](#page-65-0)

<span id="page-40-1"></span>**6.2.3.2.1 Flash controller Detection** HW dependent.

**Reaction** N/A

<span id="page-40-2"></span>**6.2.3.2.2 Flash driver**

**6.2.3.2 Roles of the modules**

**Recovery** [See NVRAM Manager.](#page-40-0)

<span id="page-40-3"></span>**Recovery** [See NVRAM Manager.](#page-40-0) **6.2.3.2.3 Flash Eeprom emulation**

<span id="page-40-4"></span>**Recovery** [See NVRAM Manager.](#page-40-0) **6.2.3.2.4 Memory Abstraction Interface**

**Recovery** [See NVRAM Manager.](#page-40-0)

<span id="page-40-0"></span>**6.2.3.2.5 NVRAM Manager**

**Reaction** N/A

**Report** Depending on the configuration:

**Report** Depending on the configuration:

new jobs.

41 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** Reported by the Flash Eeprom Emulation (see [Flash Eeprom](#page-40-3) 

[emulation](#page-40-3) above), only if the stack is configured in polling mode

 Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see [Memory Abstraction Interface](#page-40-4) above). Notification by FEE with the callback function NvM\_JobErrorNotification (see [Flash Eeprom emulation](#page-40-3) above).

detected, the job result is set to NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is reported to the DEM. [SWS\_NvM\_00470] If there is use of ROM data during recovery the

 [SWS\_NvM\_00279] [SWS\_NvM\_00288] If the recovery mechanisms "read retry" "read redundant block" and "read ROM block" fail, the

 [SWS\_NvM\_00451] [SWS\_NvM\_00359] [SWS\_NvM\_00213] The error shall be polled by the user with the function

 [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

[SWS\_NvM\_00391] [SWS\_NvM\_00388] The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms consist of (if configured) "read retry", "read redundant block" and

it polls the job status with the GetErrorStatus operation on the

 it provides a server runnables attached to a NvMNotifyJobFinished server port which shall be invoked by

NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK).

SingleBlockCallbackFunction or MultiBlockCallbackFunction.

**Report** [SWS\_NvM\_00470] [SWS\_NvM\_00546] If a loss of redundancy is

error NVM\_E\_REQ\_FAILED is reported to the DEM.

**Recovery** [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172]

**Detection** If necessary for the design of an error handling strategy, the SWC can

13.3.2 Ports and Port Interface for Notifications

client port connected to the NVM

Depending on the configuration :

"read ROM block".

the NVM.

be designed in two different ways:

13.3.1.3 Port Interface

of Autosar\_SWS\_NVRAMManager.pdf

**6.2.3.2.6 Application Software Component**

See sections

job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM.

**Detection** Depending on the stack configuration:

**Reaction** N/A

42 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

2 2

RAM Test Flash

Memory Drivers

1

Flash EEPROM Emulation

Ext. Flash Driver

Int. Flash Driver

<span id="page-42-0"></span>**6.2.4 Flash compare job error**

System Services

FIM DET DEM

Notification

Detection

Polling

**6.2.4.1 Summary**

requests.

**6.2.4.2 Roles of the modules**

<span id="page-42-1"></span>**6.2.4.2.1 Flash controller Detection** HW dependent

**Reaction** N/A

<span id="page-42-2"></span>**Recovery** N/A **6.2.4.2.2 Flash driver**

43 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** Reported by the Flash controller (see [Flash controller](#page-42-1) above).

Note: Flash compare function is an internal mechanism for the Flash EEPROM

COM Drivers

SPI Handler Driver

External EEPROM

Ext. EEPROM Driver

EEPROM Abstraction

Compare job error is detected by HW (). Flash Driver is the first SW module involved, and is responsible for the report to the DEM and to the Flash EEPROM Emulation () which have to reset some internal states in order to accept new

**Report** Depending on the Driver configuration or HW implementation, the

error can be reported in a register or the controller can report the error

[FLS052] The module state is set to MEMIF\_IDLE, ready to accept

**Figure 18: Information path for the flash compare job error (internal flash)**

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

Emulation to determine whether erasing / writing is needed or not.

to the driver with an interrupt.

**Reaction** [SWS\_Fls\_00154] The job is aborted.

new jobs.

**Recovery** N/A

**Report** N/A **Recovery** N/A

**6.2.5.1 Summary**

**6.2.4.2.3 Flash Eeprom emulation**

System Services

FIM DET DEM

Notification

Detection

Polling

<span id="page-43-0"></span>**6.2.5 External Flash Hardware ID Mismatch**

**Report** [SWS\_Fls\_00004] [SWS\_Fls\_00154] The error is reported to the DEM with the error code FLS\_E\_COMPARE\_FAILED.

> [SWS\_Fls\_00154] [SWS\_Fls\_00035] The error shall be polled by the Flash EEPROM Emulation with the function Fls\_GetJobResult

> [SWS\_Fls\_00263] [FLS168] The error shall be reported to the Flash EEPROM Emulation by the callback function

> > Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

2

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

1

Flash EEPROM Emulation

Ext. Flash Driver

2

Int. Flash Driver

Depending on the Flash Driver configuration:

(job result set to MEMIF\_JOB\_FAILED).

**Detection** Reported by the Flash Driver (see [Flash driver](#page-42-2) above). **Reaction** [SWS\_Fee\_00054] Implementation specific error handling.

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

Fee\_JobErrorNotification.

44 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

During the initialization of the external flash driver, the FLS module checks if there is a mismatch between the hardware ID of the external flash device and the

COM Drivers

SPI Handler Driver

External EEPROM

Ext. EEPROM Driver

EEPROM Abstraction

**Figure 19: Information path for the External Flash Hardware ID Mismatch**

corresponding published parameter (). If there is a mismatch, the module stays uninitialized. An error is reported to the DEM and error status can also be forwarded to upper layers via polling (). No further reaction is described (error not taken into

**Detection** [SWS\_Fls\_00144] During the initialization of the external flash driver, the

**Report** [SWS\_Fls\_00144] [SWS\_Fls\_00004] The error is reported to the

Fls\_GetStatus (module status set to FLS\_E\_UNINIT).

**Report** [SWS\_Fee\_00090] The error can be polled by Memory Abstraction

FLS module shall check if there is a mismatch between the hardware ID of

[SWS\_Fls\_00034] The error can be polled with the function

Interface with the function Fee\_GetStatus (module status set to

the external flash device and the corresponding published parameter.

DEM with the error code FLS\_E\_UNEXPECTED\_FLASH\_ID.

[SWS\_Fls\_00144] The FLS module shall not initialize itself.

account at the NVRAM manager level). There is no recovery action.

**Reaction** [FLS ] Sets the FLS module status to FLS\_E\_UNINIT.

**6.2.5.2 Roles of the modules 6.2.5.2.1 External Flash driver**

**Recovery** N/A

**Reaction** N/A

**Recovery** N/A

**Reaction** N/A **Report** N/A **Recovery** N/A

**6.2.5.2.2 Flash Eeprom emulation**

**6.2.5.2.3 Memory Abstraction Interface**

**Detection** Reported by the Flash Driver.

Memif\_E\_UNINIT).

**Detection** Reported by the Flash Eeprom emulation.

45 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-45-0"></span>**6.2.6 EEPROM write job error**

FIM DET DEM

System Services

FIM DET DEM

Notification

Polling

Recovery

Recovery Initiator

Recovery Initiator

Recovery

Detection

Notification

Detection

Polling

**6.2.6.1 Summary**

[NVM API request failure.](#page-65-0)

**Reaction** N/A

<span id="page-45-2"></span>**6.2.6.2.2 EEPROM driver**

<span id="page-45-1"></span>**6.2.6.2 Roles of the modules 6.2.6.2.1 EEPROM controller Detection** HW dependent

**Recovery** [See NVRAM Manager.](#page-46-0)

46 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** Reported by the EEPROM controller (see [EEPROM controller](#page-45-1) above).

**Report** Depending on the Driver configuration or HW implementation, the error

can be reported in a register or the controller can report the error to the

**Figure 20: Information path for the EEPROM write job error (internal EEPROM)**

External EEPROM

External EEPROM

COM Drivers

**AUTOSAR Runtime Environment (RTE)**

5

**Application Layer**

SPI Handler Driver

Ext. EEPROM Driver

COM Drivers

SPI Handler Driver

EEPROM Abstraction

EEPROM Abstraction

Ext. EEPROM Driver

Memory Hardware Abstraction

4 3

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

SPI EEPROM

2

Int. EEPROM Driver

RAM Test Flash

Int. EEPROM Driver

2

**µC**

Memory Drivers

RAM Test Flash

1

Memory Drivers

Flash EEPROM Emulation

Ext. Flash Driver

Flash EEPROM Emulation

5

Int. Flash Driver

Int. Flash Driver

Ext. Flash Driver

driver with an interrupt.

**Reaction** [SWS\_Eep\_00068] The job is aborted.

Write job error is detected by HW (). EEPROM Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (). Upper layers have to reset some internal states in order to accept new requests. A recovery mechanism is present in the NVM module which permits to retry a write job in case of failure (). If the recovery also fails (), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to NOK (), see

[SWS\_Eep\_00068] The module state is set to MEMIF\_IDLE, ready

 [SWS\_Eep\_00068] The error shall be polled by the EEPROM Abstraction with the function Eep\_GetJobResult (job result set to

[SWS\_Eep\_00068] The error shall be reported to the EEPROM

Abstraction Interface with the function Eep\_GetJobResult (job result

[SWS\_Ea\_00053] [SWS\_Ea\_00095] The error shall be reported to

 [MemIf043] [MemIf053] The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job result set to

 Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see [Memory Abstraction Interface](#page-46-2) above). Notification by EA with the callback function

counter. If the number of retries is exceeded, the request is aborted.

 [SWS\_NvM\_00451] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The error shall be polled by the user with the function

 [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK).

SingleBlockCallbackFunction or MultiBlockCallbackFunction.

NvM\_JobErrorNotification (see [EEPROM Abstraction](#page-46-1) above).

**Reaction** [SWS\_NvM\_00213] [SWS\_NvM\_00296] Increment write retry

**Report** [SWS\_NvM\_00213] [SWS\_NvM\_00296] If the error is confirmed, the error NVM\_E\_REQ\_FAILED is reported to the DEM.

Abstraction by the callback function Fee\_JobErrorNotification.

[SWS\_Ea\_00035] The error shall be polled by the Memory

**Report** The error is reported to the DEM with the error code

Depending on the EEPROM Driver configuration:

**Detection** Reported by the Eeprom Driver (see [EEPROM driver](#page-45-2) above).

set to MEMIF\_JOB\_FAILED).

NvM\_JobErrorNotification.

**Report** Only if the stack is configured in polling mode :

Depending on the configuration

MEMIF\_JOB\_FAILED).

**Detection** Depending on the stack configuration:

**Reaction** [SWS\_Ea\_00053] [SWS\_Ea\_00055] Implementation specific error

the NVRAM Manager via the Callback function

**Detection** Reported by the Eeprom Abstraction (see [EEPROM Abstraction](#page-46-1) above), only if the stack is configured in polling mode

to accept new jobs.

EEP\_E\_WRITE\_FAILED.

MEMIF\_JOB\_FAILED).

**Recovery** [See NVRAM Manager.](#page-46-0)

handling.

<span id="page-46-2"></span>**Recovery** [See NVRAM Manager.](#page-46-0) **6.2.6.2.4 Memory Abstraction Interface**

**Recovery** [See NVRAM Manager.](#page-46-0)

<span id="page-46-0"></span>**6.2.6.2.5 NVRAM Manager**

**Reaction** N/A

**Report** Depending on the configuration:

<span id="page-46-1"></span>**6.2.6.2.3 EEPROM Abstraction**

47 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Recovery** [SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The

**Detection** If necessary for the design of an error handling strategy, the SWC can

recovery mechanism is (if configured) "write retry".

server port which shall be invoked by the NVM.

13.3.2 Ports and Port Interface for Notifications

of Autosar\_SWS\_NVRAMManager.pdf

**AUTOSAR Runtime Environment (RTE)**

5

**Application Layer**

be designed in two different ways:

port connected to the NVM

13.3.1.3 Port Interface

**6.2.6.2.6 Application Software Component**

See sections

<span id="page-47-0"></span>**6.2.7 EEPROM erase job error**

FIM DET DEM

System Services

FIM DET DEM

Notification

Polling

Recovery

Recovery Initiator

Recovery Initiator

Recovery

Detection

Notification

Detection

Polling

**6.2.7.1 Summary**

NVRAM Manager controls the error recovery mechanism. The

it polls the job status with the GetErrorStatus operation on the client

it provides a server runnables attached to a NvMNotifyJobFinished

Memory Hardware Abstraction

4 3

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

SPI EEPROM

2

Int. EEPROM Driver

RAM Test Flash

Int. EEPROM Driver

2

**µC**

Memory Drivers

RAM Test Flash

1

Memory Drivers

Flash EEPROM Emulation

Ext. Flash Driver

Flash EEPROM Emulation

5

Int. Flash Driver

Int. Flash Driver

Ext. Flash Driver

48 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

Erase job error is detected by HW (). EEPROM Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (). Upper layers have to reset some internal states in order to accept new requests. If the erase

**Figure 21: Information path for the EEPROM erase job error (for internal EEPROM)**

External EEPROM

External EEPROM

COM Drivers

SPI Handler Driver

Ext. EEPROM Driver

COM Drivers

SPI Handler Driver

EEPROM Abstraction

EEPROM Abstraction

Ext. EEPROM Driver

driver job is part of a write operation, write retries are initiated by the NVRAM manager () as soon as the error is reported to this layer. If the recovery also fails (), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets

**Report** Depending on the Driver configuration or HW implementation, the

**Detection** Reported by the EEPROM controller (see [EEPROM controller](#page-48-0) above).

**Report** The error is reported to the DEM with the error code

Depending on the EEPROM Driver configuration:

**Detection** Reported by the Eeprom Driver (see [EEPROM driver](#page-48-1) above).

set to MEMIF\_JOB\_FAILED).

NvM\_JobErrorNotification.

MEMIF\_JOB\_FAILED).

**Reaction** [SWS\_Ea\_00053] [SWS\_Ea\_00055] Implementation specific error

error can be reported in a register or the controller can report the error

[SWS\_Eep\_00068] The module state is set to MEMIF\_IDLE, ready

 [SWS\_Eep\_00068] The error shall be polled by the EEPROM Abstraction with the function Eep\_GetJobResult (job result set to

[SWS\_Eep\_00068] The error shall be reported to the EEPROM

 [SWS\_Ea\_00035] The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result

 [SWS\_Ea\_00053] [SWS\_Ea\_00095] The error shall be reported to the NVRAM Manager via the Callback function

 [MemIf043] [MemIf053] The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job result set to

Abstraction by the callback function Fee\_JobErrorNotification.

the job result to NOK (), see [NVM API request failure.](#page-65-0)

to the driver with an interrupt.

**Reaction** [SWS\_Eep\_00068] The job is aborted.

EEP\_E\_ERASE\_FAILED.

MEMIF\_JOB\_FAILED).

to accept new jobs.

<span id="page-48-0"></span>**6.2.7.2 Roles of the modules 6.2.7.2.1 EEPROM controller Detection** HW dependent.

**Recovery** [See NVRAM Manager.](#page-49-0)

**Recovery** [See NVRAM Manager.](#page-49-0)

handling.

<span id="page-48-3"></span>**Recovery** [See NVRAM Manager.](#page-49-0) **6.2.7.2.4 Memory Abstraction Interface**

**Recovery** [See NVRAM Manager.](#page-49-0)

**Reaction** N/A

**Report** Depending on the configuration:

**Report** Depending on the configuration:

<span id="page-48-2"></span>**6.2.7.2.3 EEPROM Abstraction**

**Reaction** N/A

<span id="page-48-1"></span>**6.2.7.2.2 EEPROM driver**

49 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** Reported by the Eeprom Abstraction (see [EEPROM Abstraction](#page-48-2) above), only if the stack is configured in polling mode

 Polling of the job result MEMIF\_JOB\_FAILED by the function MemIf\_GetJobResult (see [Memory Abstraction Interface](#page-48-3) above).

NvM\_JobErrorNotification (see [EEPROM Abstraction](#page-48-2) above).

 The error can be reported by polling to the Memory Abstraction Interface with the function NvM\_GetErrorStatus (job result set to

[SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296] The NVRAM Manager controls the error recovery mechanism. The

it polls the job status with the GetErrorStatus operation on the client

it provides a server runnables attached to a NvMNotifyJobFinished

If the number of retries is exceeded, the request is aborted. **Report** [SWS\_NvM\_00271] [SWS\_NvM\_00269] The error is reported to the

[SWS\_NvM\_00213] [SWS\_NvM\_00296] Increment write retry counter.

Notification by EA with the callback function

recovery mechanism is (if configured) "write retry".

**Detection** If necessary for the design of an error handling strategy, the SWC can

server port which shall be invoked by the NVM.

13.3.2 Ports and Port Interface for Notifications

of Autosar\_SWS\_NVRAMManager.pdf

<span id="page-49-0"></span>**6.2.7.2.5 NVRAM Manager**

**Detection** Depending on the stack configuration:

NVM\_REQ\_NOT\_OK).

be designed in two different ways:

port connected to the NVM

13.3.1.3 Port Interface

**Reaction** If write processing involved :

DEM.

**Recovery** If write processing involved :

**6.2.7.2.6 Application Software Component**

See sections

50 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-50-0"></span>**6.2.8 EEPROM read job error**

FIM DET DEM

System Services

FIM DET DEM

Notification

Polling

Recovery

Recovery Initiator

Recovery Initiator

Recovery

Detection

Notification

Detection

Polling

**6.2.8.1Summary**

[NVM API request failure.](#page-65-0)

<span id="page-50-2"></span>**6.2.8.2.2 EEPROM driver**

**Reaction** N/A

<span id="page-50-1"></span>**6.2.8.2 Roles of the modules 6.2.8.2.1 EEPROM controller Detection** HW dependent.

**Recovery** [See NVRAM Manager.](#page-51-0)

51 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Report** Depending on the Driver configuration or HW implementation, the

to the driver with an interrupt.

error can be reported in a register or the controller can report the error

**Figure 22: Information path for the EEPROM read job error (for internal EEPROM)**

External EEPROM

External EEPROM

COM Drivers

**AUTOSAR Runtime Environment (RTE)**

5

**Application Layer**

SPI Handler Driver

Ext. EEPROM Driver

COM Drivers

SPI Handler Driver

EEPROM Abstraction

EEPROM Abstraction

Ext. EEPROM Driver

Memory Hardware Abstraction

4 3

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

SPI EEPROM

2

Int. EEPROM Driver

RAM Test Flash

Int. EEPROM Driver

2

**µC**

Memory Drivers

RAM Test Flash

1

Memory Drivers

Flash EEPROM Emulation

Ext. Flash Driver

Flash EEPROM Emulation

5

Int. Flash Driver

Int. Flash Driver

Ext. Flash Driver

Read job error is detected by HW. EEPROM Driver is the first SW module involved, and is responsible for the report to the DEM and to upper layers (). Upper layers have to reset some internal states in order to accept new requests. Recovery is initiated by the NVRAM manager (): one or more read attempts shall be made before continuing to read the redundant block or ROM data. If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-63-0). If the recovery also fails (), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to NOK (), see

**Detection** Reported by the EEPROM controller (see [EEPROM controller](#page-50-1) above).

**Report** The error is reported to the DEM with the error code

Depending on the EEPROM Driver configuration:

**Detection** Reported by the Eeprom Driver (see [EEPROM driver](#page-50-2) above).

set to MEMIF\_JOB\_FAILED).

NvM\_JobErrorNotification.

MEMIF\_JOB\_FAILED).

**Detection** Reported by the Memory Abstraction Interface.

Depending on the configuration :

**Reaction** [SWS\_Ea\_00053] [SWS\_Ea\_00055] Implementation specific error

**Detection** Reported by the Eeprom Abstraction (see [EEPROM Abstraction](#page-51-1) above), only if the stack is configured in polling mode

**Report** [SWS\_NvM\_00470] [SWS\_NvM\_00546] If a loss of redundancy is

job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM.

the error NVM\_E\_REQ\_FAILED is reported to the DEM.

[SWS\_Eep\_00068] The module state is set to MEMIF\_IDLE, ready

 [SWS\_Eep\_00068] The error shall be polled by the EEPROM Abstraction with the function Eep\_GetJobResult (job result set to

[SWS\_Eep\_00068] The error shall be reported to the EEPROM

 [SWS\_Ea\_00035] The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result

 [SWS\_Ea\_00053] [SWS\_Ea\_00095] The error shall be reported to the NVRAM Manager via the Callback function

 [MemIf043] [MemIf053] The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job result set to

detected, the job result is set to NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is reported to the DEM. [SWS\_NvM\_00470] If there is use of ROM data during recovery the

 [SWS\_NvM\_00279] [SWS\_NvM\_00288] If the recovery mechanisms "read retry" and "read redundant block" and "read ROM block" fail,

 [SWS\_NvM\_00451] [SWS\_NvM\_00359] [SWS\_NvM\_00213] The error shall be polled by the user with the function

Abstraction by the callback function Fee\_JobErrorNotification.

**Reaction** [SWS\_Eep\_00068] The job is aborted.

EEP\_E\_READ\_FAILED.

MEMIF\_JOB\_FAILED).

**Recovery** [See NVRAM Manager.](#page-51-0)

handling.

**Recovery** [See NVRAM Manager.](#page-51-0) **6.2.8.2.4 Memory Abstraction Interface**

**Recovery** [See NVRAM Manager.](#page-51-0)

<span id="page-51-0"></span>**6.2.8.2.5 NVRAM Manager**

**Reaction** N/A

**Reaction** N/A

**Report** Depending on the configuration:

**Report** Depending on the configuration:

<span id="page-51-1"></span>**6.2.8.2.3 EEPROM Abstraction**

to accept new jobs.

52 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK).

SingleBlockCallbackFunction or MultiBlockCallbackFunction.

**Recovery** [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172]

**Detection** If necessary for the design of an error handling strategy, the SWC can

server port which shall be invoked by the NVM.

13.3.2 Ports and Port Interface for Notifications

of Autosar\_SWS\_NVRAMManager.pdf

"read ROM block".

be designed in two different ways:

port connected to the NVM

13.3.1.3 Port Interface

**6.2.8.2.6 Application Software Component**

See sections

 [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

[SWS\_NvM\_00391] [SWS\_NvM\_00388] The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms consist of (if configured) "read retry" ; "read redundant block" and

it polls the job status with the GetErrorStatus operation on the client

it provides a server runnables attached to a NvMNotifyJobFinished

53 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-53-0"></span>**6.2.9 EEPROM compare job error**

FIM DET DEM

System Services

FIM DET DEM

Notification

Polling

Notification

Detection

Recovery

Detection

Polling

**6.2.9.1 Summary**

requests.

**Reaction** N/A

**Recovery** N/A

<span id="page-53-2"></span>**6.2.9.2.2 EEPROM driver**

<span id="page-53-1"></span>**6.2.9.2 Roles of the modules 6.2.9.2.1 EEPROM controller Detection** HW dependent

54 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** Reported by the EEPROM controller (see [EEPROM controller](#page-53-1) above).

**Figure 23: Information path for the EEPROM compare job error (for internal EEPROM)**

External EEPROM

External EEPROM

COM Drivers

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

SPI Handler Driver

Ext. EEPROM Driver

COM Drivers

SPI Handler Driver

EEPROM Abstraction

EEPROM Abstraction

Ext. EEPROM Driver

Abstraction to determine whether erasing / writing is needed or not.

to the driver with an interrupt.

**Reaction** [SWS\_Eep\_00068] The job is aborted.

to accept new jobs.

Note: EEPROM compare function is an internal mechanism for the EEPROM

Compare job error is detected by HW (). EEPROM Driver is the first SW module involved, and is responsible for the report to the DEM and to the Flash EEPROM Emulation () which have to reset some internal states in order to accept new

**Report** Depending on the Driver configuration or HW implementation, the

error can be reported in a register or the controller can report the error

Memory Hardware Abstraction

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

SPI EEPROM

2

Int. EEPROM Driver

2

RAM Test Flash

Int. EEPROM Driver

**µC**

Memory Drivers

RAM Test Flash

1

Memory Drivers

Flash EEPROM Emulation

Ext. Flash Driver

Flash EEPROM Emulation

> Int. Flash Driver

Int. Flash Driver

Ext. Flash Driver

[SWS\_Eep\_00068] The module state is set to MEMIF\_IDLE, ready

**Report** The error is reported to the DEM with the error code

 [SWS\_Eep\_00068] The error shall be polled by the EEPROM Abstraction with the function Eep\_GetJobResult (job result set to

[SWS\_Eep\_00068] The error shall be reported to the EEPROM

 [SWS\_Ea\_00035] The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result

 [SWS\_Ea\_00053] [SWS\_Ea\_00095] The error shall be reported to the NVRAM Manager via the Callback function

Abstraction by the callback function Fee\_JobErrorNotification.

Depending on the EEPROM Driver configuration:

**Detection** Reported by the Eeprom Driver (see [EEPROM driver](#page-53-2) above).

**Reaction** [SWS\_Ea\_00053] [SWS\_Ea\_00055] Implementation specific error

EEP\_E\_COMPARE\_FAILED.

set to MEMIF\_JOB\_FAILED).

NvM\_JobErrorNotification.

MEMIF\_JOB\_FAILED).

**Recovery** N/A

**Recovery** N/A

**6.2.9.2.3 EEPROM Abstraction**

handling.

**Report** Depending on the configuration:

55 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-55-0"></span>**6.3 EEPROM Abstraction / Flash Emulation level errors**

**AUTOSAR Runtime Environment (RTE)**

3

**Application Layer**

<span id="page-55-1"></span>**6.3.1 FEE consistency check error**

System Services

FIM DET DEM

Notification

Recovery

Recovery Initiator

Detection

Polling

**Figure 24: Information path for the Fee consistency check**

<span id="page-55-2"></span>**6.3.1.2 Roles of the modules 6.3.1.2.1 Flash Eeprom emulation**

**Reaction** N/A

data.

**Report** Depending on the configuration:

**6.3.1.1 Summary**

56 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

[SWS\_Fee\_00091] [SWS\_Fee\_00023] The error shall be polled by

**Detection** [SWS\_Fee\_00023] Fee module checks the consistency of the read

The Flash EEPROM Emulation checks the consistency of the read data (). If a consistency error is detected, error status is forwarded to the NVRAM manager (). The NVRAM manager reports NVM\_E\_INTEGRITY\_FAILED to the DEM (). Recovery is also initiated: "read retry", "read redundant block" and "read ROM block", if configured ().If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-63-0). If the recovery

COM Drivers

SPI Handler Driver

External EEPROM

Ext. EEPROM Driver

EEPROM Abstraction

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

1

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

2

Flash EEPROM Emulation

5

Ext. Flash Driver

4

3

Int. Flash Driver

fails (), the job result is set to NVM\_REQ\_INTEGRITY\_FAILED ().

the Memory Abstraction Interface with the function Fee\_GetJobResult (job result set to

[SWS\_Fee\_00056] [SWS\_Fee\_00054] The error shall be reported

 [MemIf043] [MemIf053] The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job result set to

detected, the job result is set to NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is reported to the DEM. [SWS\_NvM\_00470] If there is use of ROM data during recovery the

 [SWS\_NvM\_00358] [SWS\_NvM\_00360] If the recovery mechanisms fail, the NVM reports the error NVM\_E\_INTEGRITY\_FAILED to the

If the recovery mechanism fails, depending on the stack configuration : [SWS\_NvM\_00451] [SWS\_NvM\_00358] [SWS\_NvM\_00360] The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to

 [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

[SWS\_NvM\_00391] [SWS\_NvM\_00388] The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms consist of (if configured) "read redundant block" and "read ROM

it polls the job status with the GetErrorStatus operation on the client

it provides a server runnables attached to a NvMNotifyJobFinished

SingleBlockCallbackFunction or MultiBlockCallbackFunction.

**Recovery** [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172]

**Detection** If necessary for the design of an error handling strategy, the SWC can

MEMIF\_BLOCK\_INCONSISTENT).

<span id="page-56-1"></span>**Recovery** [See NVRAM Manager.](#page-56-0) **6.3.1.2.2 Memory Abstraction Interface**

**Recovery** [See NVRAM Manager.](#page-56-0)

DEM.

block". **6.3.1.2.4 Application Software Component**

See sections

<span id="page-56-0"></span>**6.3.1.2.3 NVRAM Manager**

**Report** Depending on the configuration:

MEMIF\_JOB\_FAILED).

[Abstraction Interface](#page-56-1) above).

NVM\_REQ\_INTEGRITY\_FAILED).

be designed in two different ways:

port connected to the NVM

**Reaction** N/A

**Reaction** N/A

to the NVRAM Manager via the Callback function

**Detection** Reported by the Flash Eeprom emulation (see [Flash Eeprom](#page-55-2) 

**Detection** Reported by the Memory Abstraction Interface (see [Memory](#page-56-1) 

**Report** [SWS\_NvM\_00470] [SWS\_NvM\_00546] If a loss of redundancy is

job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM.

[emulation](#page-55-2) above), only if the stack is configured in polling mode.

57 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

server port which shall be invoked by the NVM.

13.3.1.3 Port Interface

**Figure 25: Information path for the EA consistency check error**

consistency of the read data.

**Report** Depending on the configuration:

<span id="page-57-2"></span>**6.3.2.2 Roles of the modules 6.3.2.2.1 Eeprom Abstraction**

**Reaction** N/A

fails (), the job result is set to NVM\_REQ\_INTEGRITY\_FAILED ().

**AUTOSAR Runtime Environment (RTE)**

External EEPROM

COM Drivers

SPI Handler Driver

Ext. EEPROM Driver

EEPROM Abstraction

4

3

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

1

2

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

Flash EEPROM Emulation

5

Ext. Flash Driver

Int. Flash Driver

<span id="page-57-0"></span>**6.3.2 EA consistency check error**

System Services

FIM DET DEM

Notification

Recovery

Recovery Initiator

Detection

Polling

<span id="page-57-1"></span>**6.3.2.1 Summary**

13.3.2 Ports and Port Interface for Notifications

of Autosar\_SWS\_NVRAMManager.pdf

**Application Layer**

3

58 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Detection** [SWS\_Ea\_00104] The Eeprom Abstraction module checks the

The EEPROM Abstraction checks the consistency of the read data (). If a consistency error is detected, error status is forwarded to the NVRAM manager (). The NVRAM manager reports NVM\_E\_INTEGRITY\_FAILED to the DEM and recovery is initiated: "read retry", "read redundant block" and "read ROM block", if configured (). If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-63-0). If the recovery

 [SWS\_Ea\_00035] The error shall be polled by the Memory Abstraction Interface with the function Eep\_GetJobResult (job result

 [SWS\_Ea\_00053] [SWS\_Ea\_00095] The error shall be reported to the NVRAM Manager via the Callback function

 [MemIf043] [MemIf053] The error shall be polled by the NVRAM manager with the function MemIf\_GetJobResult (job result set to

detected, the job result is set to NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is reported to the DEM. [SWS\_NvM\_00470] If there is use of ROM data during recovery the

 [SWS\_NvM\_00279] [SWS\_NvM\_00288] If the recovery mechanisms fail, the error NVM\_E\_REQ\_FAILED is reported to the

 [SWS\_NvM\_00451] [SWS\_NvM\_00359] [SWS\_NvM\_00213] The error shall be polled by the user with the function

[SWS\_NvM\_00391] [SWS\_NvM\_00388] The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms consist of (if configured) "read redundant block" and "read ROM

it polls the job status with the GetErrorStatus operation on the client

it provides a server runnables attached to a NvMNotifyJobFinished

**Detection** Reported by the Eeprom Abstraction (see [Eeprom Abstraction](#page-57-2) above),

**Report** [SWS\_NvM\_00470] [SWS\_NvM\_00546] If a loss of redundancy is

job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM.

If the recovery mechanisms fail, depending on the configuration :

NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK). [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

SingleBlockCallbackFunction or MultiBlockCallbackFunction.

**Recovery** [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172]

**Detection** If necessary for the design of an error handling strategy, the SWC can

only if the stack is configured in polling mode.

set to MEMIF\_JOB\_FAILED).

NvM\_JobErrorNotification.

**Recovery** [See NVRAM Manager.](#page-58-0) **6.3.2.2.2 Memory Abstraction Interface**

**Recovery** [See NVRAM Manager.](#page-58-0)

DEM.

block". **6.3.2.2.4 Application Software Component**

See sections

be designed in two different ways:

port connected to the NVM

13.3.1.3 Port Interface

<span id="page-58-0"></span>**6.3.2.2.3 NVRAM Manager**

**Report** Depending on the configuration:

MEMIF\_JOB\_FAILED).

**Detection** Reported by the Memory Abstraction Interface.

**Reaction** N/A

**Reaction** N/A

59 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

server port which shall be invoked by the NVM.

13.3.2 Ports and Port Interface for Notifications

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

of Autosar\_SWS\_NVRAMManager.pdf

<span id="page-59-0"></span>**6.4 NVRAM manager level errors**

<span id="page-59-1"></span>**6.4.1 NVM CRC check**

System Services

FIM DET DEM

Notification

Recovery

Recovery Initiator

Detection

Polling

**6.4.1.1 Summary**

60 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

If the NV block is configured with CRC, the NVRAM Manager checks if there is a CRC mismatch on the RAM block at the end of the reading operation (). If so, NVM\_E\_INTEGRITY\_FAILED error is reported to the DEM. Recovery is also initiated: "read retry", "read redundant block" and "read ROM block", if configured (). If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-63-0). If the recovery fails

COM Drivers

SPI Handler Driver

External EEPROM

Ext. EEPROM Driver

EEPROM Abstraction

Memory Hardware Abstraction

Memory Services

NVRAM Manager

2 1 2

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

Flash EEPROM Emulation

4

Ext. Flash Driver

3

Int. Flash Driver

**Figure 26: Information path for the NVRAM manager CRC check error**

(), the job result is set to NVM\_REQ\_INTEGRITY\_FAILED ().

**6.4.1.2 Roles of the modules 6.4.1.2.1 NVRAM Manager**

**Detection** [SWS\_NvM\_00292] [SWS\_NvM\_00201] [SWS\_NvM\_00292] A CRC Check is requested at the end of the read operation.

**Report** [SWS\_NvM\_00470] [SWS\_NvM\_00546] If a loss of redundancy is

result is set to NVM\_REQ\_INTEGRITY\_FAILED.

Depending on the configuration :

NvM\_GetErrorStatus.

job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM.

detected, the job result is set to NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is reported to the DEM. [SWS\_NvM\_00470] If there is use of ROM data during recovery the

 [SWS\_NvM\_00294] [SWS\_NvM\_00203] [SWS\_NvM\_00204] [SWS\_NvM\_00294] If a CRC mismatch occurs, the NVM reports the error NVM\_E\_INTEGRITY\_FAILED to the DEM and the job

 [SWS\_NvM\_00451] [SWS\_NvM\_00295] [SWS\_NvM\_00204] The error shall be polled by the user with the function

 [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

[SWS\_NvM\_00391] [SWS\_NvM\_00388] [SWS\_NvM\_00526] [SWS\_NvM\_00293] The NVRAM Manager controls the error recovery mechanism. The recovery mechanisms consist of (if configured) "read

SingleBlockCallbackFunction or MultiBlockCallbackFunction

**Recovery** [SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172]

retry", "read redundant block" and "read ROM block".

**Reaction** N/A

61 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-61-0"></span>**6.4.2 NVM write verification error**

System Services

FIM DET DEM

Notification

Recovery

Recovery Initiator

Detection

Polling

**Figure 27: Information path for the write verification error**

NVM\_REQ\_NOT\_OK (), see [NVM API request failure.](#page-65-0)

**6.4.2.2 Roles of the modules 6.4.2.2.1 NVRAM Manager**

performed.

**Reaction** N/A

**6.4.2.1 Summary**

62 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Recovery** [SWS\_NvM\_00529] If the write verification fails then write retries are

The NVRAM Block written to NV memory is immediately read back and compared with the original content in RAM (). If the verification fails, NVM\_E\_VERIFY\_FAILED error is reported to the DEM, and recovery is initiated with write retries if configured (). If the recovery fails (), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to

**AUTOSAR Runtime Environment (RTE)**

External EEPROM

COM Drivers

SPI Handler Driver

Ext. EEPROM Driver

EEPROM Abstraction

1

**Application Layer**

2

4

**Detection** [SWS\_NvM\_00528] [SWS\_NvM\_00530] The NVRAM Block written to

verification shall fail and no read retries shall be performed.

**Report** [SWS\_NvM\_00528] The error NVM\_E\_VERIFY\_FAILED is reported

to the DEM if there is a mismatch.

NV memory is immediately read back and compared with the original content in RAM. Note: In case the read back fails then the write

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

Flash EEPROM Emulation

4

2 3

Ext. Flash Driver

Int. Flash Driver

 [SWS\_NvM\_00213] If recovery actions fail, the job result is set to NVM\_REQ\_NOT\_OK and the NVRAM manager reports NVM\_E\_REQ\_FAILED to the DEM (see [NVM API request failure\)](#page-65-0).

<span id="page-62-0"></span>**6.4.3 Static block check error**

System Services

FIM DET DEM

Notification

Recovery

Recovery Initiator

Detection

Polling

**Figure 28: Information path for the Static Block check error**

NVM\_REQ\_NOT\_OK (), see [NVM API request failure.](#page-65-0)

in the NVRAM Block header.

**6.4.3.2 Roles of the modules 6.4.3.2.1 NVRAM Manager**

**Reaction** N/A

**6.4.3.1 Summary**

63 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Report** [SWS\_NvM\_00470] [SWS\_NvM\_00546] If a loss of redundancy is

**Detection** [SWS\_NvM\_00524] The NVRAM manager checks the block ID stored

The Static Block ID check mechanism located in the NVRAM manager provides means to detect if the wrong block has been read from the NV memory due to an addressing problem. The NVRAM Manager stores the NV Block Header including the Static Block ID in the NV Block each time the block is written to NV memory. During

COM Drivers

SPI Handler Driver

External EEPROM

Ext. EEPROM Driver

EEPROM Abstraction

1

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

Flash EEPROM Emulation

4

2 3

Ext. Flash Driver

Int. Flash Driver

If the static block ID check fails then the failure NVM\_E\_WRONG\_BLOCK\_ID is reported to DEM and read recovery is initiated ("read retry", "read redundant block" and "read ROM block" if configured) (). If recovery actions imply a loss of redundancy or the use of ROM data, the NVRAM manager reports the loss of data quality via the job result. A DEM error is reported for the loss of redundancy (see [Loss of redundancy\)](#page-63-0). If the recovery also fails (), the NVRAM manager reports NVM\_E\_REQ\_FAILED error to the DEM and sets the job result to

read operation, the NV header is compared to the requested block ID ().

**AUTOSAR Runtime Environment (RTE)**

2

4

**Application Layer**

detected, the job result is set to NVM\_REQ\_REDUNDANCY\_FAILED and NVM\_E\_LOSS\_OF\_REDUNDANCY error is reported to the DEM. [SWS\_NvM\_00470] If there is use of ROM data during recovery the

[SWS\_NvM\_00525] The error NVM\_E\_WRONG\_BLOCK\_ID is

 If recovery actions fail, the job result is set to NVM\_REQ\_NOT\_OK and the NVRAM manager reports NVM\_E\_REQ\_FAILED to the

fails, read recovery is initiated ("read retry", "read redundant block"

Memory Hardware Abstraction

Memory Services

NVRAM Manager

4 1 2 3

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

Flash EEPROM Emulation

4

Ext. Flash Driver

Int. Flash Driver

job result is set to NVM\_REQ\_RESTORED\_FROM\_ROM.

**Recovery** [SWS\_NvM\_00525] [SWS\_NvM\_00526] If the static block ID check

reported to the DEM.

and "read ROM block").

**Figure 29: Information path for the loss of redundancy error**

<span id="page-63-0"></span>**6.4.4 Loss of redundancy**

System Services

FIM DET DEM

Notification

Polling

Recovery

Recovery Initiator

Detection

**6.4.4.1 Summary**

DEM (see [NVM API request failure\)](#page-65-0).

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

64 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

In case one redundant block is invalid during read or write (), an attempt is made by the NVRAM manager to immediately recover the NV Block using data from the incorrupt NV Block (). If the recovery fails (), the error code

COM Drivers

SPI Handler Driver

External EEPROM

Ext. EEPROM Driver

EEPROM Abstraction

NVM\_E\_LOSS\_OF\_REDUNDANCY is reported to the DEM and the NVRAM

redundancy during a read operation or a write operation.

**Report** [SWS\_NvM\_00546] In case recovery fails (see below), the error code NVM\_E\_LOSS\_OF\_REDUNDANCY is reported to the DEM.

> [SWS\_NvM\_00451] [SWS\_NvM\_00470] The error shall be polled by the user with the function NvM\_GetErrorStatus (job result set to

> [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

> it polls the job status with the GetErrorStatus operation on the client

it provides a server runnables attached to a NvMNotifyJobFinished

SingleBlockCallbackFunction or MultiBlockCallbackFunction.

**Recovery** [SWS\_NvM\_00531] An attempt is made to immediately recover the

**Detection** If necessary for the design of an error handling strategy, the SWC can

NV Block using data from the incorrupt NV Block.

server port which shall be invoked by the NVM.

13.3.2 Ports and Port Interface for Notifications

of Autosar\_SWS\_NVRAMManager.pdf

manager sets the job result to NVM\_REQ\_REDUNDANCY\_FAILED ().

**Detection** [SWS\_NvM\_00531] The NVRAM manager detects a loss of

NVM\_REQ\_REDUNDANCY\_FAILED).

Depending on the configuration :

be designed in two different ways:

port connected to the NVM

13.3.1.3 Port Interface

**6.4.4.2 Roles of the modules 6.4.4.2.1 NVRAM Manager**

**6.4.4.2.2 Application Software Component**

See sections

**Reaction** N/A

65 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

<span id="page-65-0"></span>**6.4.5 NVM API request failure**

System Services

FIM DET DEM

Notification

Recovery

Recovery Initiator

Detection

Polling

**Figure 30: Information path for the NVM API request failure**

**6.4.5.2 Roles of the modules 6.4.5.2.1 NVRAM Manager**

**Reaction** N/A

verification static block check, or config ID mismatch ().

error to the DEM and sets the job result to NVM\_REQ\_NOT\_OK ().

**AUTOSAR Runtime Environment (RTE)**

4

**Application Layer**

NvM\_WriteBlock, NvM\_EraseNvBlock)

**Detection** [SWS\_NvM\_00275] [SWS\_NvM\_00305] [SWS\_NvM\_00361]

**6.4.5.1 Summary**

66 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -

**Report** [SWS\_NvM\_00213] [SWS\_NvM\_00296] [SWS\_NvM\_00279]

The NVRAM manager is notified of an error detected by the subsequent layers during the process of a NVM function or by an internal detection mechanism, write

COM Drivers

SPI Handler Driver

External EEPROM

Ext. EEPROM Driver

EEPROM Abstraction

Memory Hardware Abstraction

1 2 3

Memory Services

NVRAM Manager

Mem Abstraction Interface

**µC**

SPI EEPROM

Int. EEPROM Driver

RAM Test Flash

Memory Drivers

Flash EEPROM Emulation

4

Ext. Flash Driver

Int. Flash Driver

Different recovery mechanisms are available at the NVRAM manager level depending on the type of function involved, writing or reading (). If the available recovery mechanisms fail (), the NVM manager reports NVM\_E\_REQ\_FAILED

> [SWS\_NvM\_00302] [SWS\_NvM\_00296] [SWS\_NvM\_00023] [SWS\_NvM\_00359] [SWS\_NvM\_00213] [SWS\_NvM\_00271] The NVRAM manager is notified of an error detected by the subsequent

layers during the process of a NVM function (NvM\_ReadAll, NvM\_InvalidateNvBlock, NvM\_WriteAll, NvM\_ReadBlock,

[SWS\_NvM\_00288] If the recovery mechanisms fail (see below), the

 [SWS\_NvM\_00451] [SWS\_NvM\_00295] [SWS\_NvM\_00204] The error shall be polled by the user with the function

 [SWS\_NvM\_00113] [SWS\_NvM\_00260] The error shall be reported to the user via the configurable callbacks

[SWS\_NvM\_00390] [SWS\_NvM\_00171] [SWS\_NvM\_00172] [SWS\_NvM\_00391] [SWS\_NvM\_00388] The NVRAM Manager controls the error recovery mechanism. Recovery actions depend on the type of operations in progress: write operation, read operation or other. For read operation, the recovery mechanisms consist of (if configured) "read retry", "read redundant block" and "read rom block". For write operation, the recovery mechanism is (if configured) "write

it polls the job status with the GetErrorStatus operation on the client

it provides a server runnables attached to a NvMNotifyJobFinished

NvM\_GetErrorStatus (job result set to NVM\_REQ\_NOT\_OK).

SingleBlockCallbackFunction or MultiBlockCallbackFunction.

error NVM\_E\_REQ\_FAILED is reported to the DEM.

**Recovery** [SWS\_NvM\_00168] [SWS\_NvM\_00213] [SWS\_NvM\_00296]

**Detection** If necessary for the design of an error handling strategy, the SWC can

server port which shall be invoked by the NVM.

13.3.2 Ports and Port Interface for Notifications

of Autosar\_SWS\_NVRAMManager.pdf

Depending on the configuration :

be designed in two different ways:

port connected to the NVM

13.3.1.3 Port Interface

retry".

**6.4.5.2.2 Application Software Component**

See sections

67 of 67 Document ID 377: AUTOSAR\_EXP\_ErrorDescription - AUTOSAR confidential -