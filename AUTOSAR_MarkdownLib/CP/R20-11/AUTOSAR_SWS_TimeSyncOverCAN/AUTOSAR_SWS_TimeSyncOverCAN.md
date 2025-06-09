Time Validation updated for gateways Time out handling of Synchronized and Offset Time messages corrected Post build variant value corrected for

nHandleId and

Time Validation (draft)

stuck sequence counter

reception of User Bytes

Additional minor corrections /

details please refer to the ChangeDocumentation

Minor corrections / clarifications /

to published

entry after timebase startup

CanTSynGlobalTimeMasterConfirmatio

CanTSynGlobalTimeSlaveHandleId

Clarification regarding messages with

Clarification regarding cyclic operation

Clarification regarding transmission and

Changed Document Status from Final

 Modifications to enhance the precision of Global Time Synchronization

clarifications / editorial changes; For

editorial changes; For details please refer to the ChangeDocumentation

Synchronization over CAN

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 674

1 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

 Offset message formats changed Extended Offset message formats

Immediate Time Synchronization

CanTSyn\_SetTransmissionMode

Minor corrections / clarifications /

Various enhancements and corrections

message transmission

changed to return "void"

editorial changes

Initial Release

**Document Change History**

added

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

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

3 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

7.7.5 [Extended Production Errors....................................................................41](#page-40-5)

8 [API specification...................................................................................................42](#page-41-0)

9 Sequence diagrams [.............................................................................................51](#page-50-0)

10 Configuration specification [...............................................................................53](#page-52-0)

10.1 [How to read this chapter.............................................................................53](#page-52-1) 10.2 [Containers and configuration parameters](#page-53-0) ..................................................54 10.2.1 Variants [................................................................................................54](#page-53-1) 10.2.2 CanTSyn [..............................................................................................54](#page-53-2) 10.2.3 CanTSynGeneral [.................................................................................55](#page-54-0) 10.2.4 [CanTSynGlobalTimeDomain...............................................................57](#page-56-0) 10.2.5 [CanTSynGlobalTimeSyncDataIDList](#page-59-0) ..................................................60 10.2.6 [CanTSynGlobalTimeSyncDataIDListElement](#page-61-0) .....................................62 10.2.7 [CanTSynGlobalTimeFupDataIDList](#page-61-1) ....................................................62 10.2.8 [CanTSynGlobalTimeFupDataIDListElement.......................................64](#page-63-0) 10.2.9 [CanTSynGlobalTimeOfsDataIDList.....................................................65](#page-64-0) 10.2.10 [CanTSynGlobalTimeOfsDataIDListElement](#page-65-0) .......................................66 10.2.11 [CanTSynGlobalTimeOfnsDataIDList...................................................67](#page-66-0) 10.2.12 [CanTSynGlobalTimeOfnsDataIDListElement](#page-68-0) .....................................69 10.2.13 CanTSynGlobalTimeMaster [................................................................69](#page-68-1) 10.2.14 [CanTSynGlobalTimeMasterPdu..........................................................73](#page-72-0) 10.2.15 CanTSynGlobalTimeSlave [..................................................................74](#page-73-0) 10.2.16 [CanTSynGlobalTimeSlavePdu............................................................78](#page-77-0) 10.3 [Published Information.................................................................................78](#page-77-1)

9.1 [CAN Time Synchronization \(Time Master\)....................................................51](#page-50-1) 9.2 [CAN Time Synchronization \(Time Slave\)......................................................52](#page-51-0)

8.1 [API..................................................................................................................42](#page-41-1) 8.1.1 [Imported types.........................................................................................42](#page-41-2) 8.1.2 Type definitions [.......................................................................................42](#page-41-3) 8.1.3 Function definitions [.................................................................................43](#page-42-0) 8.1.4 Call-back notifications [.............................................................................45](#page-44-0) 8.1.5 [Scheduled functions................................................................................48](#page-47-0) 8.1.6 [Expected Interfaces.................................................................................49](#page-48-0)

5 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-5-0"></span>**1 Introduction and functional overview**

CAN specific effects like arbitration and BSW specific delays.

time (t2r) when the message was actually received.

The concept proposes a two-step mechanism:

transmitted, i.e. it takes a timestamp.

the receiving side.

**Figure 1: CAN Time Synchronization mechanism**

The CanTSyn module handles the distribution of time information over CAN buses.

In a first broadcast message (the so-called SYNC message), the second

portion of the time information (t0r) is transmitted. The transmitting ECU, i.e. the Time Master, uses CAN low-level mechanisms like the "CAN transmit confirmation" to detect the point in time (t1r) when the message was actually

A receiving ECU, i.e. the Time Slave, receives the message and uses CAN low-level mechanisms like the "CAN receive indication" to detect the point in

 In a second broadcast message (the so-called Follow-Up (FUP) message), the Time Master transmits the offset between the time information transmitted in the previous SYNC message and the actual detected transmission time. No timestamp is taken for the FUP message, neither on the transmitting nor on

 The Time Slave can now combine the information within the SYNC and within the FUP message and with its previously taken timestamp for the received SYNC message and determine the transmitted time information in a more

precise way by just receiving one message and omitting timestamps.

The following Figure shows the CAN Time Synchronization mechanism.

Just transmitting the time information from the master to the slaves in a broadcast CAN message has the disadvantage that the time value becomes inaccurate due to

6 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-6-0"></span>**2 Acronyms, Abbreviations and Definitions**

<Bus>TSyn A bus specific Time Synchronization module

CanTSyn Time Synchronization module for CAN

**Description**

(G)TD (Global) Time Domain (G)TM (Global)Time Master

CAN Controller Area Network

CRC Cyclic Redundancy Checksum

DEM Diagnostic Event Manager

OFNS message Offset adjustment message OFS message Offset Synchronization message StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

DET Default Error Tracer DLC Data Length Code FUP message Follow-Up message

TG Time Gateway

TS Time Slave

Timesync Time Synchronization

TSD Time Sub-domain

corresponding chapter in [\[4\].](#page-7-3)

**Abbreviation / Acronym:**

This section lists module local Abbreviations and Definitions. For a complete set of

Debounce Time Minimum gap between two Tx messages with the same PDU

Synchronized Time Base related Abbreviations and Definitions refer to the

7 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-7-0"></span>**3 Related documentation**

[1] Requirements on Time Synchronization

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_CRCLibrary.pdf

AUTOSAR\_SWS\_CANInterface.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

<span id="page-7-6"></span>[8] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager.pdf

[7] Specification of Default Error Tracer

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-7-4"></span>[3] General Specification of Basic Software Modules

<span id="page-7-3"></span>[4] Specification of Synchronized Time-Base Manager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

AUTOSAR\_RS\_TimeSync.pdf

[2] Layered Software Architecture

<span id="page-7-5"></span>[5] Specification of CRC Routines

[6] Specification of CAN Interface

<span id="page-7-2"></span>**3.2 Related specification**

[\[3\]\)](#page-7-4) which is also valid for CanTSyn.

<span id="page-7-1"></span>**3.1 Input documents**

8 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR provides a General Specification on Basic Software (SWS BSW General

Thus, the General Specification on Basic Software (SWS BSW General) shall be

considered additionally and as required specification for CanTSyn.

<span id="page-8-0"></span>**4 Constraints and assumptions**

The current version of CanTSyn does not support hardware timestamping

o The first consequence is that the Time Synchronization is less accurate

o The second consequence is the need of not nested interrupts in the CAN driver for the Global Time PDUs (i.e., it is strongly recommended not to invoke the TX confirmation and RX indication functions in polling mode).

The Time Base in the SYNC and OFS messages is limited to 32 bit, wherefore

Time Masters, Time Gateways and Time Slaves shall work with a Time Base

 *"CRC secured*" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

Automotive systems requiring a common Time Base for ECUs regardless of which

the maximum supported time value is 4294967295 seconds (2<sup>32</sup>

reference clock with a worst-case accuracy of 2µs.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

bus system the ECUs are connected to.

due to Rx-/Tx-ISR latencies and execution time until the Virtual Local Time

<span id="page-8-1"></span>**4.1 Limitations**

capabilities.

is retrieved.

9 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR CP R20-11

-1).

CanTSyn\_GetVersionInfo

«generic\_interface» CanTSyn\_TxConfirmation

«generic\_interface» CanTSyn\_RxIndication

CanTSyn\_Init

CanTSyn\_SetTransmissionMode

CanTSyn\_Types

CanTSyn\_MainFunction

StbM\_CanSetSlaveTimingData

StbM\_CanSetMasterTimingData

«optional»

«optional»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

<span id="page-9-0"></span>**5 Dependencies to other modules**

«mandatory»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional» +CanIf

**Figure 2: Module dependencies of the CanTSyn module**

 StbM – Get and set the current time value CanIf – Receiving and transmitting messages BswM – Coordination of network access (via CanTSyn\_SetTransmissionMode()) DET – Reporting of development errors

«optional»

«optional»

StbM\_GetOffset

StbM\_GetTimeBaseUpdateCounter

StbM\_BusSetGlobalTime

StbM\_GetTimeBaseStatus

StbM\_GetCurrentVirtualLocalTime

StbM\_BusGetCurrentTime

Crc\_CalculateCRC8H2F

StbM\_GetCurrentTime

Det\_ReportError

«generic\_interface» Transmit

The Time Synchronization over CAN (CanTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the CAN Interface (CanIf), the Basic

Software Mode Manager (BswM) and the Default Error Tracer (DET).

«module» CanTSyn

10 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR CP R20-11

«generic\_interface» RxIndication

«generic\_interface» TxConfirmation

<span id="page-10-0"></span>**5.1 File structure**

<span id="page-10-2"></span>[\[3\].](#page-7-4)

[\[3\].](#page-7-4)

<span id="page-10-1"></span>**5.1.1 Code file structure**

**5.1.2 Header file structure**

11 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

SWS\_CanTSyn\_00003, SWS\_CanTSyn\_00006

SWS\_CanTSyn\_00003, SWS\_CanTSyn\_00006

SWS\_CanTSyn\_00137, SWS\_CanTSyn\_00138, SWS\_CanTSyn\_00139, SWS\_CanTSyn\_00140, SWS\_CanTSyn\_00141, SWS\_CanTSyn\_00142

SWS\_CanTSyn\_00025, SWS\_CanTSyn\_00026, SWS\_CanTSyn\_00028, SWS\_CanTSyn\_00032, SWS\_CanTSyn\_00035, SWS\_CanTSyn\_00036, SWS\_CanTSyn\_00038, SWS\_CanTSyn\_00043, SWS\_CanTSyn\_00044, SWS\_CanTSyn\_00117, SWS\_CanTSyn\_00118, SWS\_CanTSyn\_00119, SWS\_CanTSyn\_00120, SWS\_CanTSyn\_00121, SWS\_CanTSyn\_00122, SWS\_CanTSyn\_00123, SWS\_CanTSyn\_00124, SWS\_CanTSyn\_00125,

SWS\_CanTSyn\_00064, SWS\_CanTSyn\_00072, SWS\_CanTSyn\_00133, SWS\_CanTSyn\_00135

SWS\_CanTSyn\_00007, SWS\_CanTSyn\_00015, SWS\_CanTSyn\_00016, SWS\_CanTSyn\_00017, SWS\_CanTSyn\_00018, SWS\_CanTSyn\_00031, SWS\_CanTSyn\_00041, SWS\_CanTSyn\_00048, SWS\_CanTSyn\_00049, SWS\_CanTSyn\_00050, SWS\_CanTSyn\_00054, SWS\_CanTSyn\_00055, SWS\_CanTSyn\_00056, SWS\_CanTSyn\_00111, SWS\_CanTSyn\_00112, SWS\_CanTSyn\_00126, SWS\_CanTSyn\_00127, SWS\_CanTSyn\_00128,

SWS\_CanTSyn\_00027, SWS\_CanTSyn\_00033, SWS\_CanTSyn\_00037, SWS\_CanTSyn\_00042, SWS\_CanTSyn\_00057, SWS\_CanTSyn\_00060, SWS\_CanTSyn\_00061, SWS\_CanTSyn\_00062, SWS\_CanTSyn\_00063, SWS\_CanTSyn\_00064, SWS\_CanTSyn\_00065, SWS\_CanTSyn\_00068, SWS\_CanTSyn\_00071, SWS\_CanTSyn\_00072, SWS\_CanTSyn\_00076, SWS\_CanTSyn\_00077, SWS\_CanTSyn\_00078, SWS\_CanTSyn\_00079, SWS\_CanTSyn\_00080, SWS\_CanTSyn\_00084, SWS\_CanTSyn\_00085, SWS\_CanTSyn\_00087, SWS\_CanTSyn\_00088, SWS\_CanTSyn\_00109, SWS\_CanTSyn\_00110, SWS\_CanTSyn\_00113,

SWS\_CanTSyn\_00136

SWS\_CanTSyn\_00129

<span id="page-11-0"></span>**6 Requirements traceability**

RS\_TS\_00003 The Implementation of

RS\_TS\_00004 The Implementation of

RS\_TS\_00034 The Implementation of

RS\_TS\_20031 The Timesync over CAN

RS\_TS\_20032 The Timesync over CAN

RS\_TS\_20033 The Timesync over CAN

RS\_TS\_20034 The Timesync over CAN

messages

startup value.

to the application

transmission

**Requirement Description Satisfied by**

Time Synchronization shall initialize the Local Time Base with zero at startup

Time Synchronization shall initialize the Global Time Base with a configurable

Time Synchronization shall provide measurement data

module shall trigger Time Base Synchronization

module shall provide the Time Base after reception of a valid Timesync/TS

module shall support means to protect the Time synchronization protocol

module shall detect and handle timeout and integrity

errors in the Time Synchronization protocol

12 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

SWS\_CanTSyn\_00114, SWS\_CanTSyn\_00115, SWS\_CanTSyn\_00116, SWS\_CanTSyn\_00133

SWS\_CanTSyn\_00008, SWS\_CanTSyn\_00010, SWS\_CanTSyn\_00011, SWS\_CanTSyn\_00015, SWS\_CanTSyn\_00016, SWS\_CanTSyn\_00017, SWS\_CanTSyn\_00018, SWS\_CanTSyn\_00025, SWS\_CanTSyn\_00026, SWS\_CanTSyn\_00027, SWS\_CanTSyn\_00028, SWS\_CanTSyn\_00029, SWS\_CanTSyn\_00030, SWS\_CanTSyn\_00031, SWS\_CanTSyn\_00032, SWS\_CanTSyn\_00033, SWS\_CanTSyn\_00043, SWS\_CanTSyn\_00044, SWS\_CanTSyn\_00045, SWS\_CanTSyn\_00047, SWS\_CanTSyn\_00048, SWS\_CanTSyn\_00049, SWS\_CanTSyn\_00050, SWS\_CanTSyn\_00054, SWS\_CanTSyn\_00055, SWS\_CanTSyn\_00056, SWS\_CanTSyn\_00057, SWS\_CanTSyn\_00058, SWS\_CanTSyn\_00059, SWS\_CanTSyn\_00060, SWS\_CanTSyn\_00061, SWS\_CanTSyn\_00062, SWS\_CanTSyn\_00063, SWS\_CanTSyn\_00073, SWS\_CanTSyn\_00075, SWS\_CanTSyn\_00076, SWS\_CanTSyn\_00078, SWS\_CanTSyn\_00079, SWS\_CanTSyn\_00080, SWS\_CanTSyn\_00084, SWS\_CanTSyn\_00085, SWS\_CanTSyn\_00086, SWS\_CanTSyn\_00087, SWS\_CanTSyn\_00090, SWS\_CanTSyn\_00091, SWS\_CanTSyn\_00092, SWS\_CanTSyn\_00093, SWS\_CanTSyn\_00094, SWS\_CanTSyn\_00095, SWS\_CanTSyn\_00096, SWS\_CanTSyn\_00099, SWS\_CanTSyn\_00102, SWS\_CanTSyn\_00103, SWS\_CanTSyn\_00105, SWS\_CanTSyn\_00106, SWS\_CanTSyn\_00109,

RS\_TS\_20035 The Timesync over CAN

RS\_TS\_20036 The Timesync over CAN

RS\_TS\_20037 The Timesync over CAN

module shall use the time

synchronization protocol to transmit and receive an

module shall support user specific data within the time

measurement and synchronization protocol

measurement and

offset value

module shall support a protocol for precise time measurement and synchronization over CAN

13 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

SWS\_CanTSyn\_00110

SWS\_CanTSyn\_00129

SWS\_CanTSyn\_00030, SWS\_CanTSyn\_00035, SWS\_CanTSyn\_00036, SWS\_CanTSyn\_00037, SWS\_CanTSyn\_00038, SWS\_CanTSyn\_00039, SWS\_CanTSyn\_00040, SWS\_CanTSyn\_00041, SWS\_CanTSyn\_00042, SWS\_CanTSyn\_00043, SWS\_CanTSyn\_00044, SWS\_CanTSyn\_00046, SWS\_CanTSyn\_00048, SWS\_CanTSyn\_00049, SWS\_CanTSyn\_00050, SWS\_CanTSyn\_00054, SWS\_CanTSyn\_00055, SWS\_CanTSyn\_00056, SWS\_CanTSyn\_00065, SWS\_CanTSyn\_00066, SWS\_CanTSyn\_00067, SWS\_CanTSyn\_00068, SWS\_CanTSyn\_00069, SWS\_CanTSyn\_00070, SWS\_CanTSyn\_00071, SWS\_CanTSyn\_00074, SWS\_CanTSyn\_00077, SWS\_CanTSyn\_00078, SWS\_CanTSyn\_00079, SWS\_CanTSyn\_00080, SWS\_CanTSyn\_00085, SWS\_CanTSyn\_00086, SWS\_CanTSyn\_00087, SWS\_CanTSyn\_00111, SWS\_CanTSyn\_00112, SWS\_CanTSyn\_00113, SWS\_CanTSyn\_00114, SWS\_CanTSyn\_00126, SWS\_CanTSyn\_00127, SWS\_CanTSyn\_00128,

SWS\_CanTSyn\_00011, SWS\_CanTSyn\_00012, SWS\_CanTSyn\_00013, SWS\_CanTSyn\_00014

SWS\_CanTSyn\_00108, SWS\_CanTSyn\_00135

SWS\_CanTSyn\_00010, SWS\_CanTSyn\_00015, SWS\_CanTSyn\_00016, SWS\_CanTSyn\_00017, SWS\_CanTSyn\_00018, SWS\_CanTSyn\_00036, SWS\_CanTSyn\_00041, SWS\_CanTSyn\_00055, SWS\_CanTSyn\_00071, SWS\_CanTSyn\_00072, SWS\_CanTSyn\_00077, SWS\_CanTSyn\_00085, SWS\_CanTSyn\_00111, SWS\_CanTSyn\_00112, SWS\_CanTSyn\_00130, SWS\_CanTSyn\_00131,

SWS\_CanTSyn\_00088, SWS\_CanTSyn\_00097, SWS\_CanTSyn\_00100, SWS\_CanTSyn\_00134

SWS\_CanTSyn\_00097, SWS\_CanTSyn\_00100,

SWS\_CanTSyn\_00132

SWS\_CanTSyn\_00134

SWS\_CanTSyn\_00089

RS\_TS\_20038 The Timesync over CAN

RS\_TS\_20068 The Timesync over CAN

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00385 List possible error

module configuration shall allow the Implementation of Time Synchronization for CAN to support different roles for a Time Base

module shall support classic CAN and CAN FD

Software Modules shall check passed API parameters for validity

development errors

notifications

14 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-14-1"></span>This chapter defines the behavior of the Time Synchronization over CAN. The API of the module is defined in chapter [8,](#page-41-0) while the configuration is defined in chapter [10.](#page-52-0)

The Time Synchronization over CAN is responsible to realize the CAN specific Time

This section contains description of auxiliary functionality of the Time Synchronization

If CanTSyn calls an API of the StbM, it shall use the Time Base ID of the Time Base

referenced via the parameter CanTSynSynchronizedTimeBaseRef of the

When transmitting or receiving a SYNC message, the current value of the Virtual Local Time needs to be captured in the Rx Indication / Tx Confirmation callbacks

(Note: it is strongly recommended not to use polling mode for GTS). Any delay between the occurrence of the interrupt itself and the determination of the current Virtual Local Time worsens the precision of either the transmitted or received

Therefore, it is inevitable that these Rx Indication / Tx Confirmation callbacks

context of the Rx / Tx interrupt with interrupt nesting disabled, this is implicitly

establish a protection against interruptions immediately after being called (if called in

Thereafter only the necessary checks shall be made to determine that the message is a SYNC message (and to determine the Time Base ID if necessary). Once the Time Base ID and the SYNC message type are confirmed the current value of the Virtual Local Time is obtained from a function call to the StbM (still in the context of locked interrupts). Afterwards the interruption protection can be removed without

either in interrupt mode in context of the Rx / Tx interrupt

or in polling mode in the main function

having a negative impact on the precision.

<span id="page-14-2"></span>Time Synchronization principles and common wording is described in [\[4\].](#page-7-3)

<span id="page-14-0"></span>**7 Functional specification**

**7.1 Overview**

over CAN.

Time Base.

Synchronization protocol.

**7.2 Module Handling**

**[SWS\_CanTSyn\_00135]**⌈

<span id="page-14-3"></span>corresponding Time Domain. ⌋(RS\_TS\_20032, RS\_TS\_20038)

**7.2.1 Interrupt Handling**

ensured by the controller).

15 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

As a consequence it might be possible that a snapshot of the Virtual Local Time is taken although the subsequent frame checks (e.g., CRC validation, SC validation)

The Time Synchronization over CAN is initialized via CanTSyn\_Init(). Except for CanTSyn\_GetVersionInfo() and CanTSyn\_Init(), the API functions of the Time Synchronization over CAN may only be called when the module has been

When CanTSyn\_Init() is called in initialized state, the Time Synchronization over

On errors and exceptions, the CanTSyn module shall not modify its current module

SYNC, FUP, OFS and OFNS messages are assigned to a dedicated message type

SYNC, FUP, OFS and OFNS messages of the same Time Domain share the same CAN ID by using a multiplexed signal group. For different Time Domains the same CAN ID may be used if Timesync messages are sent by the same Time Master or Time Gateway. For different Time Domains different CAN IDs shall be used if Timesync messages are sent by different Time Masters or Time Gateways. The

A call to CanTSyn\_Init() initializes all internal variables and sets the Time

might fail and thus the snapshot becomes superfluous.

Synchronization over CAN to the initialized state.

The Sequence Counter (*SC*) shall be initialized with 0.

CAN shall re-initialize its internal variables.

state but shall simply report the error event.

multiplexer is located at Byte 0, named as "*Type*".

<span id="page-15-2"></span>⌋(RS\_TS\_20034, SRS\_BSW\_00323)

<span id="page-15-0"></span>**7.2.2 Initialization**

properly initialized.

**[SWS\_CanTSyn\_00003]**⌈

**[SWS\_CanTSyn\_00006]**⌈

**[SWS\_CanTSyn\_00007]**⌈

<span id="page-15-1"></span>⌋(RS\_TS\_20033)

**7.2.3 Error Handling**

**[SWS\_CanTSyn\_00088]**⌈

**7.3 Message Format**

"TimeSync".

⌋(RS\_TS\_00003, RS\_TS\_00004)

⌋(RS\_TS\_00003, RS\_TS\_00004)

16 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

The usage of a *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle *CRC* secured Timesync

messages if the receiver does not support the *CRC* calculation. Hence it might be possible, that a receiver is just using the given Time Base value without evaluating

The byte order for time value signals in Time Synchronization messages is "Big

The DLC of SYNC, FUP, OFS and OFNS messages is 8 for classic CAN.

The DLC of SYNC, FUP, OFS and OFNS messages is 16 for CAN FD if

Depending on its type Time Synchronization messages may contain User Data

User Data shall be read consistently from incoming Time Synchronization messages

User Data shall be written consistently to outgoing Time Synchronization messages

If the number of User Data Fields in a Time Synchronization message is greater than

User Data shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0

StbM\_UserDataType.userDataLength shall be set to the Time Synchronization

the number of User Data Bytes provided by the StbM, the remaining User Data

the *CRC*.

Endian".

⌋(RS\_TS\_20035)

**[SWS\_CanTSyn\_00008]**⌈

**[SWS\_CanTSyn\_00010]**⌈

**[SWS\_CanTSyn\_00011]**⌈

**[SWS\_CanTSyn\_00012]**⌈

**[SWS\_CanTSyn\_00013]**⌈

**[SWS\_CanTSyn\_00014]**⌈

⌋(RS\_TS\_20037)

⌋(RS\_TS\_20037)

<span id="page-16-0"></span>⌋(RS\_TS\_20037)

that contain User Data Fields.

that contain User Data Fields.

Fields shall be set to 0 (default value).

mapped to StbM\_UserDataType.userByte0 etc.).

message type specific number of User Bytes.

SYNC not CRC secured message format:

**7.3.1 SYNC and FUP Message**

**[SWS\_CanTSyn\_00015]**⌈

Byte 0: *Type* = 0x10

⌋(RS\_TS\_20035, RS\_TS\_20068)

⌋(RS\_TS\_20035, RS\_TS\_20037)

according to the given message format.

CanTSynUseExtendedMsgFormat is TRUE.

17 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Byte 1: User Byte 1, default: 0

Byte 3: User Byte 0, default: 0

FUP not CRC secured message format:

Byte 1: User Byte 2, default: 0

*SGW* (Bit 2)

Byte 8-15: reserved, always 0

SYNC CRC secured message format:

Byte 3: User Byte 0, default: 0

FUP CRC secured message format:

*SGW* (Bit 2)

Byte 8-15: reserved, always 0

**[SWS\_CanTSyn\_00018]**⌈

Byte 0: *Type* = 0x28

Byte 1: *CRC*

**[SWS\_CanTSyn\_00017]**⌈

Byte 0: *Type* = 0x20

Byte 1: *CRC*

Byte 8-15: reserved, always 0

**[SWS\_CanTSyn\_00016]**⌈

Byte 0: *Type* = 0x18

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

If CanTSynUseExtendedMsgFormat = TRUE:

⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20068)

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 3: reserved (Bit 7 to Bit 3), default: 0

If CanTSynUseExtendedMsgFormat = TRUE:

⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20068)

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

If CanTSynUseExtendedMsgFormat = TRUE:

⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20068)

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 3: reserved (Bit 7 to Bit 3), default: 0

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

*OVS* = Overflow of seconds (Bit 1 to Bit 0) Byte 4-7: *SyncTimeNSec* = 32 Bit time value in nanoseconds

Byte 4-7: *SyncTimeSec* = 32 bit LSB of the 48 bits seconds part of the time

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

*OVS* = Overflow of seconds (Bit 1 to Bit 0) Byte 4-7: *SyncTimeNSec* = 32 Bit time value in nanoseconds

Byte 4-7: *SyncTimeSec* = 32 bit LSB of the 48 bits seconds part of the time

18 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

If CanTSynUseExtendedMsgFormat = TRUE:

<span id="page-18-0"></span>⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20068)

Format shall be used as specified in section [7.3.2.1.](#page-18-1)

Format shall be used as specified in section [7.3.2.2.](#page-19-0)

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

Byte 3: reserved (Bit 7 to Bit 1), default: 0

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SC* = Sequence Counter (Bit 3 to Bit 0)

Byte 4-7: *OfsTimeSec* = 32 Bit offset time value in seconds

Offset messages can be multiplexed with the Time Synchronization messages (using

For Classic CAN (CAN 2.0) two different Offset messages are used, OFS and OFNS.

For CAN FD, if CanTSynUseExtendedMsgFormat is TRUE, the content of OFS and OFNS is merged into a single Extended OFS message (variants with and without a

CanTSynUseExtendedMsgFormat shall always be FALSE for CAN 2.0 buses.

If CanTSynUseExtendedMsgFormat is FALSE, then the Normal Offset Message

If CanTSynUseExtendedMsgFormat is TRUE, then the Extended Offset Message

For both of them there are variants with and without a CRC field.

Byte 8-15: reserved, always 0

**7.3.2 Offset Messages**

the same PDU, etc.).

CRC field exist as well).

⌋(RS\_TS\_20068)

⌋(RS\_TS\_20068)

⌋(RS\_TS\_20068)

**[SWS\_CanTSyn\_00132]**⌈

**[SWS\_CanTSyn\_00130]**⌈

**[SWS\_CanTSyn\_00131]**⌈

**[SWS\_CanTSyn\_00126]**⌈

Byte 0: *Type* = 0x34

**[SWS\_CanTSyn\_00127]**⌈

Byte 0: *Type* = 0x3C

<span id="page-18-1"></span>**7.3.2.1 Normal Offset Messages**

Byte 1: User Byte 1, default: 0

Byte 3: User Byte 0, default: 0

Byte 1: User Byte 2, default: 0

*SGW* (Bit 0)

OFNS not CRC secured message format:

⌋(RS\_TS\_20033, RS\_TS\_20036)

OFS not CRC secured message format:

19 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*SyncToGTM* = 0

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

OFS not CRC secured message format for CAN FD PDUs:

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 8-11: *OfsTimeSec* = 32 Bit offset time value in seconds

Byte 12-15: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 3: reserved (Bit 7 to Bit 1), default: 0

Byte 3: reserved (Bit 7 to Bit 1), default: 0

⌋(RS\_TS\_20033, RS\_TS\_20036)

OFS CRC secured message format:

Byte 3: User Byte 0, default: 0

OFNS CRC secured message format:

*SGW* (Bit 0)

⌋(RS\_TS\_20033, RS\_TS\_20036)

[**SWS\_CanTSyn\_00111**]⌈

Byte 0: *Type* = 0x54

<span id="page-19-0"></span>**7.3.2.2 Extended Offset messages**

Byte 1: User Byte 2, default: 0

*SGW* (Bit 0)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0 Byte 6: reserved, default: 0 Byte 7: reserved, default: 0

⌋(RS\_TS\_20033, RS\_TS\_20036)

**[SWS\_CanTSyn\_00128]**⌈

Byte 0: *Type* = 0x44

**[SWS\_CanTSyn\_00129]**⌈

Byte 0: *Type* = 0x4C

Byte 1: *CRC*

Byte 1: *CRC*

*SyncToSubDomain* = 1

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 4-7: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

OFS message is as follows. A separate OFNS message is not required.

If CanTSynUseExtendedMsgFormat is TRUE, the message layout of the Extended

Byte 4-7: *OfsTimeSec*= 32 Bit offset time value in seconds

Byte 4-7: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

20 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

⌋(RS\_TS\_20033, RS\_TS\_20036, RS\_TS\_20068)

OFS CRC secured message format for CAN FD PDUs:

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 3: reserved (Bit 7 to Bit 1), default: 0

⌋(RS\_TS\_20033, RS\_TS\_20036, RS\_TS\_20068)

*SGW* (Bit 0)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0 Byte 6: reserved, default: 0 Byte 7: reserved, default: 0

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 8-11: *OfsTimeSec* = 32 Bit offset time value in seconds

Byte 12-15: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

[**SWS\_CanTSyn\_00112**]⌈

Byte 0: *Type* = 0x64

Byte 1: *CRC*

21 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master. A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base

communication network, being a source for this Time Base.

<span id="page-21-0"></span>**7.4 Acting as Time Master**

and Time Slave for another Time Base.

**Figure 3: Terminology Example**

22 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**[SWS\_CanTSyn\_00136]**⌈

corresponding Time Domain.

**[SWS\_CanTSyn\_00025]**⌈

**[SWS\_CanTSyn\_00026]**⌈

**[SWS\_CanTSyn\_00027]**⌈

**[SWS\_CanTSyn\_00028]**⌈

Time Base with a SYNC message. ⌋(RS\_TS\_20031, RS\_TS\_20035)

Time Base with a FUP message. ⌋(RS\_TS\_20031, RS\_TS\_20035)

⌋(RS\_TS\_20034, RS\_TS\_20035)

⌋(RS\_TS\_20031, RS\_TS\_20035)

**Note:** "earliest possible" means:

**[SWS\_CanTSyn\_00029]**⌈

SYNC transmission again once it is due.

**7.4.1 SYNC and FUP message processing**

<span id="page-22-0"></span>⌋(RS\_TS\_20031)

A master shall transmit SYNC, FUP, OFS and OFNS messages by calling

CanIf\_Transmit with the PduId derived via CanTSynGlobalTimePduRef of the

A Time Master shall start each Time Synchronization sequence for a Synchronized

A Time Master shall finish each Time Synchronization sequence for a Synchronized

If a transmission of a SYNC or FUP message fails (CanTSyn\_TxConfirmation() is called with E\_NOT\_OK), CanTSyn shall reset the state machine to start with a new

If configured as Time Master of a Synchronized Time Domain (refer to CanTSynGlobalTimeDomain) the CanTSyn module shall periodically transmit SYNC messages (according to **[Figure 4](#page-50-2)**) with the cycle CanTSynGlobalTimeTxPeriod **(**[ECUC\\_CanTSyn\\_00017 :](#page-70-0) **)** if

and if the associated cyclicMsgResumeCounter is not running (see [7.4.5\)](#page-26-1).

In the next CanTSyn\_MainFunction(), because GLOBAL\_TIME\_BASE is

In the current CanTSyn\_MainFunction(), when switching from immediate

to cyclic transmission (because this decision is made inside the

The SYNC and FUP sequence shall not be interrupted, neither by Time

**Note:** No FUP message will be sent, if the SYNC message transmission fails.

the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set

CanTSyn\_MainFunction() call once the requirements above are fulfilled.

and CanTSynGlobalTimeTxPeriod is unequal to 0

The cyclic transmission shall be started in the earliest possible

set outside the CanTSyn\_MainFunction().

CanTSyn\_MainFunction()).

23 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Synchronization messages of the same Time Domain nor by Time Synchronization

0x18

0x28

- 1 ns), if CanTSyn\_TxConfirmation() is

message

FUP not CRC secured message

FUP CRC secured

messages of other Time Domains if the same CAN ID is used for the Time

CanTSynGlobalTimeTxCrcSecured SYNC FUP

Depending on CanTSynGlobalTimeTxCrcSecured (**[ECUC\\_CanTSyn\\_00015 :](#page-69-0)** )

A transmitter of FUP messages (Time Master) is using as trigger condition for SYNC

Each transmission request of a SYNC message shall be monitored for a transmit

If CanTSyn\_TxConfirmation() is not called within 3 sec after transmission

instead reset the state machine to start with a new SYNC transmission once it

**Note:** A timeout of 3 sec is used to avoid an overflow of the SyncTimeNSec value in

wait until CanTSyn\_TxConfirmation() is called (with E\_OK or

32

to FUP that the debounceCounter value reaches 0 as described in [7.4.4.](#page-26-0)

SYNC not CRC secured message

SYNC CRC secured message

Synchronization messages.

**[SWS\_CanTSyn\_00031]**⌈

⌋(RS\_TS\_20033, RS\_TS\_20035)

⌋(RS\_TS\_20031, RS\_TS\_20035)

**[SWS\_CanTSyn\_00032]**⌈

**[SWS\_CanTSyn\_00033]**⌈

confirmation timeout.

request, CanTSyn shall

is due.

<span id="page-23-0"></span>called late

E\_NOT\_OK) and

⌋(RS\_TS\_20034, RS\_TS\_20035)

send no FUP message and

the FUP message (value range: 0 .. 2

**7.4.2 OFS message processing**

**[SWS\_CanTSyn\_00035]**⌈

**[SWS\_CanTSyn\_00036]**⌈

Base with an OFS message. ⌋(RS\_TS\_20031, RS\_TS\_20036)

the SYNC / FUP message shall be of type:

CRC\_NOT\_SUPPORTED 0x10

CRC\_SUPPORTED 0x20

⌋(RS\_TS\_20035)

24 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

A Time Master shall start each Time Synchronization sequence for an Offset Time

If CanTSynUseExtendedMsgFormat is FALSE, a Time Master shall finish each Time Synchronization sequence for an Offset Time Base with an OFNS message.

**Note:** If CanTSynUseExtendedMsgFormat is TRUE, OFNS messages are not

CanTSyn\_TxConfirmation() for the corresponding PDU is called with parameter result set to E\_NOT\_OK), the state machine shall be reset to start with a new OFS

CanTSynGlobalTimeDomain) the CanTSyn module shall periodically transmit OFS messages with the cycle CanTSynGlobalTimeTxPeriod (**[ECUC\\_CanTSyn\\_00017](#page-70-0)** 

the GLOBAL\_TIME\_BASE bit within the timeBaseStatus of the referenced

and if the associated cyclicMsgResumeCounter is not running (see [7.4.5\)](#page-26-1).

In the next CanTSyn\_MainFunction(), because GLOBAL\_TIME\_BASE is

In the current CanTSyn\_MainFunction(), when switching from immediate

Synchronization messages of the same Time Domain nor by Time Synchronization

**Note:** No OFNS message will be sent, if the OFS message transmission fails

⌋(RS\_TS\_20031, RS\_TS\_20036, RS\_TS\_20068)

If the transmission of an OFS or an OFNS message fails (i.e.,

If configured as Time Master of an Offset Time Domain (refer to

and CanTSynGlobalTimeTxPeriod is unequal to 0

The cyclic transmission shall be started in the earliest possible

set outside the CanTSyn\_MainFunction().

**[ECUC\\_CanTSyn\\_00022 :](#page-58-0)** ) is set

CanTSyn\_MainFunction()).

⌋(RS\_TS\_20031, RS\_TS\_20036)

**Note:** "earliest possible" means:

**[SWS\_CanTSyn\_00039]**⌈

Synchronization messages.

**[SWS\_CanTSyn\_00040]**⌈

⌋(RS\_TS\_20036)

⌋(RS\_TS\_20036)

Time Base CanTSynSynchronizedTimeBaseRef (refer

CanTSyn\_MainFunction() call once the requirements above are fulfilled.

to cyclic transmission (because this decision is made inside the

The OFS and OFNS sequence shall not be interrupted, neither by Time

messages of other Time Domains if the same CAN ID is used for the Time

to OFNS that the debounceCounter value reaches 0 as described in [7.4.4.](#page-26-0)

required.

**[:](#page-70-0)** ) if

**[SWS\_CanTSyn\_00037]**⌈

**[SWS\_CanTSyn\_00038]**⌈

transmission again (once it is due). ⌋(RS\_TS\_20034, RS\_TS\_20036)

25 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

A transmitter of OFNS messages (Time Master) is using as trigger condition for OFS

0x3C

0x4C

message

OFNS not CRC secured message

OFNS CRC secured

Not available

OFS OFNS

OFS not CRC secured message

OFS not CRC secured message

message

message

instead reset the state machine to start with a new OFS transmission once it is

**Note**: A reset of the state machine in the event of a timeout avoids, that a possibly outdated Offset Time is sent. Instead the latest Offset Time via StbM\_GetOffset()

If CanTSyn\_SetTransmissionMode(Controller, Mode) is called and

Each transmission request of an OFS message shall be monitored for a transmit

If CanTSyn\_TxConfirmation() is not called within 3 sec after transmission

wait until CanTSyn\_TxConfirmation() is called (with E\_OK or

OFS CRC secured

OFS CRC secured

Depending on CanTSynGlobalTimeTxCrcSecured (**[ECUC\\_CanTSyn\\_00015 :](#page-69-0)** )

**[SWS\_CanTSyn\_00041]**⌈

**[SWS\_CanTSyn\_00042]**⌈

confirmation timeout.

request, CanTSyn shall

due.

<span id="page-25-0"></span>is retrieved.

E\_NOT\_OK) and

⌋(RS\_TS\_20034, RS\_TS\_20036)

**7.4.3 Transmission mode**

be omitted on this CAN channel.

⌋(RS\_TS\_20031, RS\_TS\_20035, RS\_TS\_20036)

**[SWS\_CanTSyn\_00043]**⌈

**[SWS\_CanTSyn\_00044]**⌈

send no OFNS message and

CAN FD (CanTSyn UseExten dedMsgFo rmat = TRUE)

the OFS / OFNS message shall be of type:

CanTSynGlobalTime

CRC\_SUPPORTED 0x44

CRC\_NOT\_SUPPORTED 0x54

CRC\_SUPPORTED 0x64

TxCrcSecured

CAN CRC\_NOT\_SUPPORTED 0x34

⌋(RS\_TS\_20033, RS\_TS\_20036, RS\_TS\_20068)

26 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

parameter Mode equals CANTSYN\_TX\_OFF, all transmit request from CanTSyn shall

If CanTSyn\_SetTransmissionMode(Controller, Mode) is called and

CAN channel shall be able to be transmitted. ⌋(RS\_TS\_20031, RS\_TS\_20035, RS\_TS\_20036)

debounce time configurable within the CanTSyn module.

<span id="page-26-0"></span>**7.4.4 Debounce Time**

**[SWS\_CanTSyn\_00123]**⌈

**[SWS\_CanTSyn\_00124]**⌈

**[SWS\_CanTSyn\_00125]**⌈

has a value equal or less than 0.

debouncing. ⌋(RS\_TS\_20031)

⌋(RS\_TS\_20031)

⌋(RS\_TS\_20031)

parameter Mode equals CANTSYN\_TX\_ON, all transmit request from CanTSyn on this

The debounce time shall inhibit transmission bursts of a specific CAN PDU. Inhibiting transmission bursts of Timesync messages on a specific CAN bus is not possible if multiple PDUs are used for multiple Time Domains since there is no inter-PDU

If CanTSynGlobalTimeDebounceTime (**[ECUC\\_CanTSyn\\_00045 :](#page-69-1)** ) is greater than 0 for a Time Base, CanTSyn shall always do debouncing for the corresponding

CanTSynGlobalTimeDebounceTime (**[ECUC\\_CanTSyn\\_00045 :](#page-69-1)** ) represents the debounce value of a PDU specific debounceCounter that shall be started after the Timesync PDU has been successfully sent (i.e., CanTSyn\_TxConfirmation() for

CanTSyn shall decrement the debounceCounter value on each invocation of

A new Timesync PDU shall only be sent if the corresponding debounceCounter

CanTSyn\_MainFunction() call but the start of the counter takes place when the

CanTSyn\_MainFunction() call or in the transmit confirmation callback function)

CanTSynGlobalTimeDebounceTime. The extension of the debounce time shall be

**Note:** Since the decrement of the debounceCounter takes place in the

Timesync PDU has been sent (either in the subsequent

the effective debounce time will be equal or larger than

<span id="page-26-1"></span>limited to the value of CanTSynMainFunctionPeriod.

**7.4.5 Immediate Time Synchronization**

transmission might be required.

Timesync PDUs as described below, otherwise CanTSyn shall not do any

the corresponding PDU is called with parameter result set to E\_OK).

CanTSyn\_MainFunction(), if no Timesync PDU is transmitted.

27 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

In addition to the cyclic Timesync message transmission, an immediate message

Depending on configuration, the CanTSyn module checks on each

transmission for each Time Base, where a Master Port belongs to.

**[SWS\_CanTSyn\_00117]**⌈

**[SWS\_CanTSyn\_00118]**⌈

for the corresponding Time Base.

**[SWS\_CanTSyn\_00119]**⌈

**[SWS\_CanTSyn\_00120]**⌈

⌋(RS\_TS\_20031)

and

⌋(RS\_TS\_20031)

⌋(RS\_TS\_20031)

transmission.

⌋(RS\_TS\_20031)

**[SWS\_CanTSyn\_00121]**⌈

If

of the corresponding Time Base has changed.

CanTSyn\_MainFunction() call the necessity for a Timesync message

If CanTSynImmediateTimeSync (**[ECUC\\_CanTSyn\\_00043 :](#page-70-1)** ) is set to TRUE for a Time Base, CanTSyn shall check on each CanTSyn\_MainFunction() call by

calling StbM\_GetTimeBaseUpdateCounter(), if the timeBaseUpdateCounter

CanTSynImmediateTimeSync (**[ECUC\\_CanTSyn\\_00043 :](#page-70-1)** ) is set to TRUE

(CanTSyn\_TxConfirmation() has been called with E\_OK or E\_NOT\_OK),

CanTSyn shall trigger an immediate transmission of Time Synchronization messages

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus(),

If CanTSynImmediateTimeSync (**[ECUC\\_CanTSyn\\_00043 :](#page-70-1)** ) is set to TRUE,

CanTSynCyclicMsgResumeTime (**[ECUC\\_CanTSyn\\_00044 :](#page-69-2)** ) represents the timeout value of a cyclicMsgResumeCounter that shall be started after an immediate transmission of a SYNC or an OFS message has been successfully

cyclicMsgResumeCounter shall be decremented on each invocation of

CanTSyn\_MainFunction(), if no Timesync PDU is transmitted asynchronously.

completed (i.e., CanTSyn\_TxConfirmation() for the corresponding PDU is called with parameter result set to E\_OK), asynchronously to the cyclic Timesync message

cyclicMsgResumeCounter and CanTSynCyclicMsgResumeTime

 the timeBaseUpdateCounter of a Time Base has changed and the GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set and

the debounceCounter (refer to [7.4.4\)](#page-26-0) is 0 and

no transmission of the corresponding PDU is pending

StbM\_BusGetCurrentTime() or StbM\_GetCurrentTime().

(**[ECUC\\_CanTSyn\\_00044 :](#page-69-2)** ) shall be considered.

28 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

If the cyclicMsgResumeCounter has reached a value equal or less than zero, CanTSyn shall resume cyclic Timesync message transmission by sending either a

If the cyclicMsgResumeCounter is started CanTSyn shall stop cyclic Timesync

<span id="page-28-0"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd

The transmitter of a Synchronized Time Base (Time Master) shall perform the following steps to distribute the Synchronized Time Base exactly (refer to [9.1\)](#page-50-1):

> b. Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCurrentVirtualLocalTime() c. The protection against interruptions may be released

T0SYNCns as nanosecond portion of T0SYNC

a. Write second portion of T4 (T4 >= 1s) to *OVS* b. Write nanosecond portion of T4 to *SyncTimeNSec*

callback. This is typically done implicitly by the controller.

a. Get current Synchronized Time Base's Time Tuple as [T0SYNC;T0VLT] via StbM\_BusGetCurrentTime() and write second portion of T0SYNC to

a. Immediately establish a protection against interruptions and run the

d. Calculate T4 for FUP message as T4 = T0SYNCns + (T1VLT - T0VLT) with

SYNC or OFS message.

**[SWS\_CanTSyn\_00122]**⌈

**7.4.6.1 Global Time Calculation**

1. On transmission of SYNC message

2. On SYNC message TX confirmation

3. On transmission of FUP message

⌋(RS\_TS\_20035)

**Note:**

calculated (T0SYNC + T4).

*SyncTimeSec*

next step:

<span id="page-28-1"></span>**[SWS\_CanTSyn\_00045]**⌈

message transmission.

⌋(RS\_TS\_20031)

⌋(RS\_TS\_20031)

step).

29 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

When using interrupt mode with interrupt nesting disabled, the CanTSyn does not need to explicitly establish a protection against interruptions in the Tx confirmation

With these steps, the Synchronized Time Base value at the transmitter side has been

The transmitter of an Offset Time Base (Time Master) shall perform the following

*OVS* shall be set within FUP messages if the transmitter detects a nanosecond overflow greater than the defined range of StbM\_TimeStampType.nanoseconds **[\[SWS\\_CanTSyn\\_00045\]](#page-28-1)** whereas the left over part of seconds which does not fit into

The *SGW* value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the STBM\_SYNC\_TO\_GATEWAY bit within timeBaseStatus is not set the *SGW* value shall be *SyncToGTM*. Otherwise the

A Sequence Counter (*SC*) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 continuously on every transmission request

The Sequence Counter (*SC*) value for a FUP message shall be set to the *SC* value of the corresponding SYNC message. The *SC* value for an OFNS message shall be

of a SYNC or OFS message. It shall wrap around at 15 to 0 again.

**[SWS\_CanTSyn\_00046]**⌈

**7.4.6.2 OVS Calculation**

**[SWS\_CanTSyn\_00047]**⌈

**7.4.6.3 SGW Calculation**

**[SWS\_CanTSyn\_00030]**⌈

**[SWS\_CanTSyn\_00048]**⌈

**[SWS\_CanTSyn\_00049]**⌈

**7.4.6.5 CRC Calculation**

**[SWS\_CanTSyn\_00050]**⌈

⌋(RS\_TS\_20035, RS\_TS\_20036)

*SGW* value shall be set to *SyncToSubDomain*.

⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20036)

⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20036)

set to the *SC* value of the corresponding OFS message.

**7.4.6.4 Sequence Counter Calculation**

⌋(RS\_TS\_20036)

⌋(RS\_TS\_20035)

steps to distribute the Offset Time Base exactly:

1. Retrieve current Offset Time via StbM\_GetOffset() 2. Write second portion of the Offset Time to *OfsTimeSec*

**Note:** OFS and OFNS messages shall not be time stamped.

StbM\_TimeStampType.nanoseconds shall be written to *OVS*.

3. Write nanosecond portion of the Offset Time to *OfsTimeNSec*

30 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

The function Crc\_CalculateCRC8H2F() as defined in [\[5\]](#page-7-5) shall be used to

The DataID shall be calculated as DataID = DataIDList[*SC*], where

**[ECUC\\_CanTSyn\\_00026 :](#page-64-1) [ECUC\\_CanTSyn\\_00041 :](#page-66-1)** ) is given by configuration for

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

If CanTSynUseExtendedMsgFormat is FALSE, the *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 7* and DataID, where Byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.

If CanTSynUseExtendedMsgFormat is TRUE, the *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 15* and DataID for Extended

For each transmission of a Time Synchronization message the CanTSyn module

4. Copy all data to the appropriate position within the related message

⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20036, RS\_TS\_20068)

2. Calculate *SGW* (FUP, OFNS and Extended OFS)

5. Calculate *CRC* (configuration dependent) ⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20036)

Timesync message formats, where Byte 2 is applied first, followed by the other bytes

DataIDList (**[ECUC\\_CanTSyn\\_00024 :](#page-59-1) [ECUC\\_CanTSyn\\_00025 :](#page-61-2)** 

calculate the *CRC* if configured.

**[SWS\_CanTSyn\_00054]**⌈

**[SWS\_CanTSyn\_00055]**⌈

in ascending order, and DataID last.

shall assemble the message as follows:

1. Calculate *OVS* (FUP only)

**7.4.6.6 Message Assembling**

**[SWS\_CanTSyn\_00056]**⌈

3. Calculate *SC*

each message *Type*.

⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20036)

⌋(RS\_TS\_20033, RS\_TS\_20035, RS\_TS\_20036)

of data elements of Time Synchronization messages.

31 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-31-0"></span>**7.5 Acting as Time Slave**

**[SWS\_CanTSyn\_00057]**⌈

**[SWS\_CanTSyn\_00058]**⌈

**[SWS\_CanTSyn\_00059]**⌈

[**SWS\_CanTSyn\_00109**]⌈

**[SWS\_CanTSyn\_00060]**⌈

**[SWS\_CanTSyn\_00061]**⌈

**[SWS\_CanTSyn\_00062]**⌈

⌋(RS\_TS\_20034, RS\_TS\_20035)

⌋(RS\_TS\_20034, RS\_TS\_20035)

⌋(RS\_TS\_20034, RS\_TS\_20035)

⌋(RS\_TS\_20034, RS\_TS\_20035)

⌋(RS\_TS\_20035)

⌋(RS\_TS\_20035)

⌋(RS\_TS\_20034, RS\_TS\_20035)

**7.5.1 SYNC and FUP message processing**

<span id="page-31-1"></span>A Time Slave is an entity, which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this Time Base.

The CanTSyn shall only accept a SYNC message with *Type* equal to 0x20 and a correct *CRC* value if CanTSynRxCrcValidated is configured to CRC\_VALIDATED.

The CanTSyn shall only accept a SYNC message with *Type* equal to 0x10 if

The CanTSyn shall only accept a SYNC message with *Type* equal to 0x10 or 0x20 if

The CanTSyn shall only accept a SYNC message with *Type* equal to 0x10 or a

The CanTSyn shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and *Type* equal to 0x28 and a correct *CRC* value if CanTSynRxCrcValidated is configured to CRC\_VALIDATED.

The CanTSyn shall only accept a FUP message with an identical Sequence Counter

to the value of the corresponding SYNC message and *Type* equal to 0x18 if

CanTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

CanTSynRxCrcValidated is configured to CRC\_IGNORED.

SYNC message with *Type* equal to 0x20 and a correct *CRC* value if

CanTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

CanTSynRxCrcValidated is configured to CRC\_IGNORED.

CanTSynRxCrcValidated is configured to CRC\_OPTIONAL.

32 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

The CanTSyn shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and *Type* equal to 0x18 or 0x28 if

The CanTSyn shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and *Type* equal to 0x18 or a FUP message with an identical sequence counter to the value of the corresponding SYNC

For each configured Time Slave (CanTSynGlobalTimeSlave) the CanTSyn

CanTSynGlobalTimeFollowUpTimeout (**[ECUC\\_CanTSyn\\_00006 :](#page-73-1)** ) between the SYNC and its FUP message. If the *reception timeout* occurs the sequence shall

**Note:** The general timeout monitoring for the Time Base update is located in the

For a valid pair of SYNC and FUP messages a new Time Tuple, consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime()

The CanTSyn shall only accept an OFS message with *Type* equal to 0x44 or 0x64

The CanTSyn shall only accept an OFS message with *Type* equal to 0x34 or 0x54

The CanTSyn shall only accept an OFS message with *Type* equal to 0x34, 0x44,

0x54 or 0x64 if CanTSynRxCrcValidated is configured to CRC\_IGNORED.

and a correct *CRC* value if CanTSynRxCrcValidated is configured to

if CanTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

message and *Type* equal to 0x28 and a correct *CRC* value if CanTSynRxCrcValidated is configured to CRC\_OPTIONAL.

[**SWS\_CanTSyn\_00110**]⌈

**[SWS\_CanTSyn\_00063]**⌈

**[SWS\_CanTSyn\_00064]**⌈

**[SWS\_CanTSyn\_00065]**⌈

**[SWS\_CanTSyn\_00066]**⌈

**[SWS\_CanTSyn\_00067]**⌈

[**SWS\_CanTSyn\_00113**]⌈

(according to [9.2\)](#page-51-0).

CRC\_VALIDATED.

⌋(RS\_TS\_20036)

⌋(RS\_TS\_20036)

⌋(RS\_TS\_20034, RS\_TS\_20035)

⌋(RS\_TS\_20034, RS\_TS\_20035)

<span id="page-32-0"></span>⌋(RS\_TS\_20032, RS\_TS\_20034)

⌋(RS\_TS\_20034, RS\_TS\_20036)

**7.5.2 OFS and OFNS message processing**

StbM and not in the Timesync modules.

module shall observe the *reception timeout*

be reset (i.e., waiting for a new SYNC message).

33 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

The CanTSyn shall only accept an OFS message with *Type* equal to 0x34 or 0x54 or an OFS message with *Type* equal to 0x44 or 0x64 and a correct CRC value if

The CanTSyn shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and *Type* equal to 0x4C

The CanTSyn shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and *Type* equal to 0x3C if

The CanTSyn shall only accept an OFNS message with an identical Sequence

The CanTSyn shall only accept an OFNS message with an identical Sequence

corresponding OFS message and *Type* equal to 0x4C and a correct CRC value if

an OFNS message with an identical Sequence Counter to the value of the

configured Time Slave (CanTSynGlobalTimeSlave) the *reception timeout*

CanTSynRxCrcValidated is configured to CRC\_OPTIONAL.

Counter to the value of the corresponding OFS message and *Type* equal to 0x3C or

Counter to the value of the corresponding OFS message and *Type* equal to 0x3C or

If CanTSynUseExtendedMsgFormat is FALSE, the CanTSyn shall observe for each

CanTSynGlobalTimeFollowUpTimeout (**[ECUC\\_CanTSyn\\_00006 :](#page-73-1)** ) between the OFS and its OFNS message. If the *reception timeout* occurs the sequence shall

**Note:** The general timeout monitoring for the Time Base update is located in the

and a correct *CRC* value if CanTSynRxCrcValidated is configured to

CanTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

0x4C if CanTSynRxCrcValidated is configured to CRC\_IGNORED.

CanTSynRxCrcValidated is configured to CRC\_OPTIONAL.

⌋(RS\_TS\_20034, RS\_TS\_20036)

⌋(RS\_TS\_20034, RS\_TS\_20036)

**[SWS\_CanTSyn\_00068]**⌈

**[SWS\_CanTSyn\_00069]**⌈

**[SWS\_CanTSyn\_00070]**⌈

[**SWS\_CanTSyn\_00114**]⌈

**[SWS\_CanTSyn\_00071]**⌈

**[SWS\_CanTSyn\_00072]**⌈

⌋(RS\_TS\_20034, RS\_TS\_20036)

be reset (i.e. waiting for a new OFS message). ⌋(RS\_TS\_20034, RS\_TS\_20036, RS\_TS\_20068)

For a valid pair of OFS and OFNS messages and if

StbM and not in the Timesync modules.

CRC\_VALIDATED.

⌋(RS\_TS\_20036)

⌋(RS\_TS\_20036)

34 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

CanTSynUseExtendedMsgFormat is FALSE, the CanTSyn shall calculate a new Time Tuple, consisting of the Offset Time value and the associated value of the

Virtual Local Time, (according to **[\[SWS\\_CanTSyn\\_00074\]](#page-35-0)**) and forward it to the

If CanTSynUseExtendedMsgFormat is TRUE, the CanTSyn shall calculate a new Time Tuple, consisting of the Offset Time value and the associated value of the Virtual Local Time, (according to **[\[SWS\\_CanTSyn\\_00074\]](#page-35-0)**) after receiving a valid OFS message and forward it to the StbM module via StbM\_BusSetGlobalTime().

On an invocation of StbM\_BusSetGlobalTime() the parameter PathDelay of the

**7.5.3 Validation and Disassembling of Time Synchronization Messages**

This chapter describes the workflow, how the items of a Time Synchronization message will be validated (1st step) and how the message will be disassembled (2nd

The receiver of a Synchronized Time Base shall perform the following steps to

1. On SYNC message RX indication, which delivers Synchronized Time Base

b. Retrieve the current Virtual Local Time value as T2VLT via

2. On FUP message reception (either in RX indication or in the subsequent

3. Calculate the Time Tuple [T5; T5VLT] to update the Time Slave's Local Time

StbM\_GetCurrentVirtualLocalTime() c. The protection against interruptions may be released

a. Immediately establish a protection against interruptions and run the

MainFunction invocation), which delivers Synchronized Time Base part T4 = (*OVS* + *SyncTimeNSec*), retrieve current Virtual Local Time value as T5VLT

retrieve the Synchronized Time Base exactly (refer to [9.2\)](#page-51-0):

next step directly afterwards:

via StbM\_GetCurrentVirtualLocalTime()

T5 = T0 + T4 + (T5VLT – T2VLT).

StbM module via StbM\_BusSetGlobalTime().

⌋(RS\_TS\_20032, RS\_TS\_20034, RS\_TS\_20068)

measureDataPtr structure shall be set to 0.

<span id="page-34-1"></span>**[SWS\_CanTSyn\_00116]**⌈

**7.5.3.1 Global Time Calculation**

<span id="page-34-2"></span>**[SWS\_CanTSyn\_00073]**⌈

part T0:

Base:

⌋(RS\_TS\_20035)

<span id="page-34-0"></span>⌋(RS\_TS\_20034)

step).

35 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Note:** Immediately protecting against interruptions means that there shall be no frame checks before. If called in context of the Rx interrupt **with interrupt nesting** 

**disabled**, this is typically implicitly ensured by the controller. Once the interrupts are locked, it is ok to check whether the received message is a SYNC message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., CRC validation, SC validation, etc.) shall be done before taking the snapshot. Once the snapshot has been taken it is ok to remove the protection against interruptions and to make the necessary validations. This means that a snapshot of the Virtual Local Time shall be taken even if the succeeding validations fail and thus making the

The receiver of an Offset Time Base shall perform the following steps to assemble

1. Get second portion of the Offset Time out of *OfsTimeSec*

3. Retrieve current Virtual Local Time value via StbM\_GetCurrentVirtualLocalTime()

**Note:** OFS and OFNS messages are not time stamped.

portion of the received Synchronized Time Base.

2. Get nanosecond portion of the Offset Time out of *OfsTimeNSec*

*OVS* (FUP only) shall be considered on the receiver side to retrieve the second

If the *SGW* value (FUP, OFNS and Extended OFS) is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Otherwise, it

The Sequence Counter of each SYNC message must match to the Sequence Counter of the next incoming FUP message of the same Time Domain. Otherwise, the contents of the already received SYNC message shall be discarded and the

snapshot superfluous.

the Offset Time:

⌋(RS\_TS\_20036)

⌋(RS\_TS\_20035)

<span id="page-35-0"></span>**[SWS\_CanTSyn\_00074]**⌈

**7.5.3.2 OVS Consideration**

**[SWS\_CanTSyn\_00075]**⌈

**7.5.3.3 SGW Calculation**

**[SWS\_CanTSyn\_00133]**⌈

**[SWS\_CanTSyn\_00076]**⌈

**[SWS\_CanTSyn\_00077]**⌈

⌋(RS\_TS\_20032, RS\_TS\_20034)

**7.5.3.4 Sequence Counter Validation**

received FUP message shall be ignored.

⌋(RS\_TS\_20034, RS\_TS\_20035)

shall be set to FALSE.

36 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

If CanTSynUseExtendedMsgFormat is FALSE, the Sequence Counter of each OFS message must match to the Sequence Counter of the next incoming OFNS message of the same Time Domain. If the *SC*s do not match, the received OFNS message

shall be ignored and the contents of the already received OFS message shall be

The Sequence Counter Jump Width between two consecutive SYNC or two

Otherwise, a Time Slave shall ignore the respective SYNC / OFS message.

Upon reception of a SYNC (or OFS) message a Time Slave shall check the

value of CanTSynGlobalTimeSequenceCounterJumpWidth (according to

Time Base synchronization status timeBaseStatus).

Master) or after a message timeout to allow for Sequence Counter (re-

consecutive OFS messages of the same Time Domain shall be greater than 0 and smaller than or equal to CanTSynGlobalTimeSequenceCounterJumpWidth.

The CanTSynGlobalTimeSequenceCounterJumpWidth value 0 is not allowed.

Sequence Counter of the received message per Time Domain against the configured

after a Time Base update timeout has been detected (TIMEOUT bit set in

**Note:** There are scenarios when it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time

)synchronization. In case of a timeout the error has been detected already by the timeout monitoring, there is no benefit in generating a subsequent error by the jump

**Note:** According to **[\[SWS\\_CanTSyn\\_00078\]](#page-36-0)** the Sequence Counter validation will still discard messages with a Sequence Counter Jump Width being zero (i.e., stuck

The function Crc\_CalculateCRC8H2F() as defined in [\[5\]](#page-7-5) shall be used to validate

The DataID shall be calculated as DataID = DataIDList[*SC*], where

DataIDList is given by configuration for each message *Type*.

⌋(RS\_TS\_20034, RS\_TS\_20036, RS\_TS\_20068)

⌋(RS\_TS\_20034, RS\_TS\_20035, RS\_TS\_20036)

⌋(RS\_TS\_20034, RS\_TS\_20035, RS\_TS\_20036)

Sequence Counter) during Time Base update timeout.

⌋(RS\_TS\_20034, RS\_TS\_20035, RS\_TS\_20036)

of data elements of time synchronization messages.

**[\[SWS\\_CanTSyn\\_00078\]](#page-36-0)**), unless it is the first message

discarded.

<span id="page-36-0"></span>**[SWS\_CanTSyn\_00078]**⌈

<span id="page-36-1"></span>**[SWS\_CanTSyn\_00079]**⌈

at Startup or

**7.5.3.5 CRC Validation**

**[SWS\_CanTSyn\_00080]**⌈

**[SWS\_CanTSyn\_00084]**⌈

**[SWS\_CanTSyn\_00085]**⌈

⌋(RS\_TS\_20034, RS\_TS\_20035)

the *CRC* if configured.

width check.

37 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

If CanTSynUseExtendedMsgFormat is FALSE, the *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 7* and DataID, where Byte 2 is applied first, followed by the other Bytes in ascending order, and DataID last.

If CanTSynUseExtendedMsgFormat is TRUE, the *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 15* and DataID for Extended

For each received Time Synchronization message the CanTSyn shall validate the

1. *Type* matches depending on the CanTSynRxCrcValidated parameter 2. *SC* value is within the accepted range (refer to **[\[SWS\\_CanTSyn\\_00078\]](#page-36-0)** and

4. *D* matches to one of the configured Time Domains (given by parameter

5. *SyncTimeNSec* (FUP / OFNS / Extended OFS only) matches the defined

For each received Time Synchronization message the CanTSyn shall disassemble

the message after successful validation (refer to **[\[SWS\\_CanTSyn\\_00086\]](#page-37-0)**).

3. *D* matches to the defined Time Domain range for each *Type*

range of StbM\_TimeStampType.nanoseconds. 6. *CRC* (including DataID) matches depending on the

⌋(RS\_TS\_20034, RS\_TS\_20035, RS\_TS\_20036, RS\_TS\_20068)

in ascending order, and DataID last.

**7.5.3.6 Message Disassembling**

message as follows (all conditions must match):

CanTSynGlobalTimeDomainId)

CanTSynRxCrcValidated parameter

⌋(RS\_TS\_20034, RS\_TS\_20035, RS\_TS\_20036)

**[\[SWS\\_CanTSyn\\_00079\]](#page-36-1)**)

⌋(RS\_TS\_20035, RS\_TS\_20036)

**[SWS\_CanTSyn\_00087]**⌈

<span id="page-37-0"></span>**[SWS\_CanTSyn\_00086]**⌈

Timesync message formats, where Byte 2 is applied first, followed by the other bytes

38 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-38-0"></span>**7.6 Time Recording**

<span id="page-38-3"></span>**[SWS\_CanTSyn\_00115]**⌈

<span id="page-38-2"></span>⌋(RS\_TS\_20034)

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

If

If

**7.6.2 Time Validation**

**[SWS\_CanTSyn\_00137]**⌈

**[SWS\_CanTSyn\_00138]**⌈

**[SWS\_CanTSyn\_00139]**⌈

of a FUP message (refer to [Figure 5\)](#page-51-1).

StbM\_CanSetSlaveTimingData().

StbM\_BusSetGlobalTime().

(**[ECUC\\_CanTSyn\\_00050](#page-55-0)**) set to TRUE.

<span id="page-38-1"></span>**7.6.1 Global Time Precision Measurement**

measureDataPtr structure shall be set to 0.

On an invocation of StbM\_BusSetGlobalTime() the parameter PathDelay of the

The CanTSyn shall support Time Validation, if CanTSynTimeValidationSupport

CanTSynEnableTimeValidation for the Time Domain is enabled

time recording for Time Validation is enabled for a Time Domain (refer to

CanTSyn shall call StbM\_CanSetSlaveTimingData() upon successful reception

CanTSyn shall do time recording for Time Validation for that Time Domain

**[\[SWS\\_CanTSyn\\_00115\]](#page-38-3)** and **[\[SWS\\_CanTSyn\\_00116\]](#page-34-1)**) and CanTSyn is configured as Time Slave for that Time Domain,

StbM\_CanSetSlaveTimingData() shall be called after

Synclocal Time Tuple (refer to [\[4\]\)](#page-7-3), which is required by

CanTSynTimeValidationSupport is enabled and

39 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Note:** StbM\_BusSetGlobalTime() shall be called first, because it updates the

**[SWS\_CanTSyn\_00140]**⌈

Struct members

shall be passed as 0.

**SWS\_StbM\_00471** in [\[4\]\)](#page-7-3).

**[SWS\_CanTSyn\_00141]**⌈

**[SWS\_CanTSyn\_00142]**⌈

pass the following data

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

If

CanTSyn shall pass following values

(**[ECUC\\_CanTSyn\\_00052 :](#page-57-0)** ))

**[\[SWS\\_CanTSyn\\_00073\]](#page-34-2)**),

**[\[SWS\\_CanTSyn\\_00073\]](#page-34-2)**)

to the function by the parameter measureDataPtr.

 measureDataPtr->referenceLocalTimestamp and measureDataPtr->refrenceGlobalTimestamp

Upon invocation of StbM\_CanSetSlaveTimingData()

the sequence counter value from the transmitter (Time Master),

 the segment id of the physical channel on which the Sync message has been received (refer to parameter CanTSynGlobalTimeNetworkSegmentId

T2VLT as syncIngressTimestamp for the SYNC Message (refer to step 1 in

T0 + T4 as preciseOriginTimestamp received from the Time Master (refer to

**Note**: The CanTSyn passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestamp will be set by the StbM StbM\_CanSetSlaveTimingData() internally (refer to

time recording for Time Validation is enabled for a Time Domain (refer to

CanTSyn shall call StbM\_CanSetMasterValidationData() upon successful

Upon invocation of StbM\_CanSetMasterValidationData() CanTSyn shall

 the segment id of the physical channel on which the Sync message has been sent (refer to parameter CanTSynGlobalTimeNetworkSegmentId

T1vlt as the syncEgressTimestamp of SYNC Message (refer to step 2 in

T0SYN + (T1VLT - T0VLT) as preciseOriginTimestamp (refer to

**[\[SWS\\_CanTSyn\\_00115\]](#page-38-3)** and **[\[SWS\\_CanTSyn\\_00116\]](#page-34-1)**) and CanTSyn is configured as Time Master for that Time Domain

transmission of a SYNC message message (refer to [Figure 4\)](#page-50-2).

the sequence counter as sent in the Sync message

(**[ECUC\\_CanTSyn\\_00052 :](#page-57-0)** ))

**[\[SWS\\_CanTSyn\\_00045\]](#page-28-1)**),

**[\[SWS\\_CanTSyn\\_00045\]](#page-28-1)**),

to the function by the parameter measureDataPtr.

40 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[8\]](#page-7-6) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

API service called with wrong PDU or SDU CANTSYN\_E\_INVALID\_PDUID 0x01

API service used in un-initialized state CANTSYN\_E\_UNINIT 0x02

A pointer is NULL CANTSYN\_E\_NULL\_POINTER 0x03

CanTSyn initialization failed CANTSYN\_E\_INIT\_FAILED 0x04

API called with invalid parameter CANTSYN\_E\_PARAM 0x05

Invalid Controller index CANTSYN\_E\_INV\_CTRL\_IDX 0x06

<span id="page-40-0"></span>⌋(RS\_TS\_00034)

**7.7 Error Classification**

may occur in BSW modules.

**7.7.1 Development Errors**

**[SWS\_CanTSyn\_00089]**⌈

<span id="page-40-2"></span>⌋(SRS\_BSW\_00385)

**7.7.2 Runtime Errors**

**7.7.3 Transient Faults**

<span id="page-40-3"></span>There are no runtime errors.

<span id="page-40-4"></span>There are no transient faults.

**7.7.4 Production Errors**

<span id="page-40-5"></span>There are no production errors.

**7.7.5 Extended Production Errors**

There are no extended production errors.

<span id="page-40-1"></span>the respective subsections below.

41 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-41-0"></span>**8 API specification**

In this section all types included from the following files are listed:

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_StbM\_Type.h StbM\_CanTimeMasterMeasurementType

Rte\_StbM\_Type.h StbM\_CanTimeSlaveMeasurementType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType

Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampShortType

Rte\_StbM\_Type.h StbM\_TimeStampType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

StbM.h StbM\_MeasurementType

StbM.h StbM\_VirtualLocalTimeType

*Module Header File Imported Type*

**8.1.1 Imported types**

**[SWS\_CanTSyn\_00090]**⌈

ComStack\_Types

StbM

Std

<span id="page-41-3"></span>⌋(RS\_TS\_20035)

**8.1.2 Type definitions**

**[SWS\_CanTSyn\_00091]**⌈

*Kind* Structure

**8.1.2.1 CanTSyn\_ConfigType**

*Name* CanTSyn\_ConfigType

<span id="page-41-2"></span><span id="page-41-1"></span>**8.1 API**

42 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Elements*

*Description*

*Available* 

*Range*

*Syntax*

*via* CanTSyn.h

**[SWS\_CanTSyn\_00092]**⌈

*Kind* Enumeration

*Available via* CanTSyn.h

**8.1.3 Function definitions**

**8.1.3.1 CanTSyn\_Init**

**[SWS\_CanTSyn\_00093]**⌈

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Service Name* CanTSyn\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

<span id="page-42-0"></span>⌋(RS\_TS\_20035)

⌋(RS\_TS\_20035)

implementation specific

Synchronization over CAN.

**8.1.2.2 CanTSyn\_TransmissionModeType**

*Name* CanTSyn\_TransmissionModeType

*Type* --

*Comment* --

This is the base type for the configuration of the Time Synchronization over CAN. A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

CANTSYN\_TX\_OFF -- Transmission Disabled

CANTSYN\_TX\_ON -- Transmission Enabled

const CanTSyn\_ConfigType\* configPtr

*Description* Handles the enabling and disabling of the transmission mode

void CanTSyn\_Init (

*Parameters (in)* configPtr Pointer to selected configuration structure

43 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Parameters (out)* None

*Return value* None

⌋(RS\_TS\_20035)

*Available via* CanTSyn.h

General] by SWS\_BSW\_00050.

**8.1.3.2 CanTSyn\_GetVersionInfo**

*Service Name* CanTSyn\_GetVersionInfo

)

See section [7.2.1](#page-14-3) for details.

**[SWS\_CanTSyn\_00094]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

⌋(RS\_TS\_20035)

*Syntax*

*Available via* CanTSyn.h

**[SWS\_CanTSyn\_00095]**⌈

**8.1.3.3 CanTSyn\_SetTransmissionMode**

)

*Service Name* CanTSyn\_SetTransmissionMode

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Description* This function initializes the Time Synchronization over CAN.

void CanTSyn\_GetVersionInfo (

*Description* Returns the version information of this module.

uint8 CtrlIdx,

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

CANTSYN\_E\_INIT\_FAILED is reported as specified in [reference to SWS BSW

44 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

void CanTSyn\_SetTransmissionMode (

CanTSyn\_TransmissionModeType Mode

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

**[SWS\_CanTSyn\_00134]**⌈

<span id="page-44-0"></span>**8.1.4 Call-back notifications**

**8.1.4.1 CanTSyn\_RxIndication**

*Service Name* CanTSyn\_RxIndication

)

RxPdu

**[SWS\_CanTSyn\_00096]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x42

*Sync/Async* Synchronous

*Available via* CanTSyn.h

*Parameters (in)*

⌋(RS\_TS\_20035)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

CtrlIdx Index of the CAN channel

*Description* This API is used to turn on and off the TX capabilities of the CanTSyn.

The function CanTSyn\_SetTransmissionMode() shall inform the DET, if

and if function call has failed because of the following reasons: Invalid CtrlIdx (CANTSYN\_E\_INV\_CTRL\_IDX)

 Invalid Mode (CANTSYN\_E\_PARAM) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

This is a list of functions provided for other modules.

void CanTSyn\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

development error detection is enabled (CanTSynDevErrorDetect is set to TRUE)

Mode CANTSYN\_TX\_OFF CANTSYN\_TX\_ON

45 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note:** The callback function CanTSyn\_RxIndication() called by the CAN

The callback function CanTSyn\_RxIndication() shall inform the DET, if

and if function call has failed because of the following reasons: Invalid PDU ID (CANTSYN\_E\_INVALID\_PDUID) PduInfoPtr or SduDataPtr equals NULL\_PTR

re-entrant for multiple CAN controller usage.

The CanTSyn module is initialized correctly.

void CanTSyn\_TxConfirmation (

PduIdType TxPduId, Std\_ReturnType result

Interface and implemented by the CanTSyn module. It is called in case of a receive

development error detection is enabled (CanTSynDevErrorDetect is set to TRUE)

 Until this service returns, the CAN Interface will not access canSduPtr. The canSduPtr is only valid and can be used by upper layers until the indication returns. The CAN Interface guarantees that the number of configured bytes for this CanTSynRxPduId is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use

Pdu InfoPtr

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

⌋(RS\_TS\_20035)

*Available via* CanTSyn.h

**[SWS\_CanTSyn\_00097]**⌈

interrupt mode.

**[SWS\_CanTSyn\_00099]**⌈

*Syntax*

**8.1.4.2 CanTSyn\_TxConfirmation**

*Service Name* CanTSyn\_TxConfirmation

indication event of the CAN Driver.

(CANTSYN\_E\_NULL\_POINTER) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**Caveats** of CanTSyn\_RxIndication():

PDU.

46 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

)

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

and if the function call has failed because of the following reason:

parameter CanTSynGlobalTimeMasterConfirmationHandleId

Interface and implemented by the CanTSyn module.

⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**Caveats** of CanTSyn\_TxConfirmation():

The CanTSyn module is initialized correctly.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

**Note:** The callback function CanTSyn\_TxConfirmation() is called by the CAN

development error detection is enabled (CanTSynDevErrorDetect is set to TRUE)

Invalid PDU ID (CANTSYN\_E\_INVALID\_PDUID), i.e., a PDU ID not configured by

 The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use

The callback function CanTSyn\_TxConfirmation() shall inform the DET, if

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

⌋(RS\_TS\_20035)

*Available via* CanTSyn.h

**[SWS\_CanTSyn\_00100]**⌈

usage.

interrupt mode.

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

47 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

void CanTSyn\_MainFunction (

configuration parameter CanTSynMainFunctionPeriod (refer to

*Description* Main function for cyclic call / resp. Timesync message transmission

The frequency of invocations of CanTSyn\_MainFunction() is determined by the

<span id="page-47-0"></span>**8.1.5 Scheduled functions**

**8.1.5.1 CanTSyn\_MainFunction**

*Service Name* CanTSyn\_MainFunction

)

*Available via* CanTSyn\_SchM.h

void

**[SWS\_CanTSyn\_00102]**⌈

*Service ID [hex]* 0x06

**[SWS\_CanTSyn\_00103]**⌈

**[ECUC\\_CanTSyn\\_00019 :](#page-55-1)** ).

⌋(RS\_TS\_20035)

⌋(RS\_TS\_20035)

reentrant.

*Syntax*

48 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-48-0"></span>**8.1.6 Expected Interfaces**

**8.1.6.1 Mandatory Interfaces**

*API Function Header* 

**[SWS\_CanTSyn\_00105]**⌈

StbM\_GetCurrentVirtualLocal-

**8.1.6.2 Optional Interfaces**

**[SWS\_CanTSyn\_00106]**⌈

*API Function Header* 

*File Description*

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

Crc\_Length

Det\_ReportError Det.h Service to report development errors.

Base.

the StbM.

StbM.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Base) in standard format.

StbM\_ Can TSyn.h

StbM\_ Can TSyn.h

of the module.

⌋(RS\_TS\_20035)

the module.

Crc\_CalculateC-

StbM\_BusGet-

StbM\_BusSet-

StbM\_CanSet-MasterTiming-

StbM\_CanSet-SlaveTimingData

StbM\_Get-

CurrentTime StbM.h

Data

RC8H2F

In this section, all interfaces required by other modules are listed.

This section defines all interfaces that are required to fulfill a mandatory functionality

Time StbM.h Returns the Virtual Local Time of the referenced Time Base.

This section defines all interfaces that are required to fulfill an optional functionality of

CurrentTime StbM.h Returns the current Time Tuple, status and User Data of the Time

GlobalTime StbM.h Allows the Time Base Provider Modules to forward a new Global

Crc.h This service makes a CRC8 calculation with the Polynomial 0x2F on

Time tuple (i.e., the Received Time Tuple) to the StbM.

Provides CAN Timesyn module specific data for a Time Master to

Allows the CanTSyn Module to forward CAN specific details to the

Returns a time value (Local Time Base derived from Global Time

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time

*File Description*

49 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current Offset Time and

stamp is outdated on return of the function call).

Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_Main

User Data.

Function() cycle.

StbM\_GetTime-

StbM\_GetTime-BaseUpdate-Counter

⌋(RS\_TS\_20035)

BaseStatus StbM.h

StbM.h

50 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

«module» CanIf

<span id="page-50-0"></span>**9 Sequence diagrams**

Minimize delay, when sampling the Virtual Local Time: <sup>⦁</sup>Call StbM\_GetCurrentVirtualLocalTime() as early as possible in the TxConfirmation. <sup>⦁</sup>Prevent interruption from the beginning of TxIndication until StbM\_GetCurrentVirtualLocalTime()

StbM\_SynchronizedTimeBaseType, StbM\_TimeStampType\*, StbM\_VirtualLocalTimeType\*, StbM\_UserDataType\*)

StbM\_GetCurrentVirtualLocalTime ( StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType \*): Std\_ReturnType

StbM\_BusGetCurrentTime(Std\_ReturnType,

StbM\_CanSetMasterTimingData(timeBaseId, &measurementData)

<span id="page-50-2"></span>**Figure 4: CAN Time Synchronization (Time Master)**

returns.

«module» StbM

opt

[Time Validation enabled]

<span id="page-50-1"></span>**9.1 CAN Time Synchronization (Time Master)**

«module» CanTSyn

CanTSyn\_MainFunction()

T0SYNC=\*globalTimePtr, T0SYNCns=nanosecond part of \*globalTimePtr T0VLT=\* localTimePtr

T1VLT=\*localTimePtr

[T4 >= 1s]:

T4 = T0SYNCns+(T1VLT -T0VLT)

OVS = second portion of T4

CanTSyn\_MainFunction()

SyncTimeNSec = nanosecond portion of T4

CanIf\_Transmit(FUP)

CanTSyn\_TxConfirmation(SYNC)

CanIf\_Transmit(SYNC)

measurementData= {sequenceCounter, T1vlt, T0SYNC + (T1VLT - T0VLT)}

51 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime

\*timeStampPtr = T3diff + (T0+T4); \*localTimePtr = T3VLT

StbM\_TimeStampType\*, const StbM\_UserDataType\*, const

T3diff =T3VLT-T2VLT

Std\_ReturnType StbM\_BusSetGlobalTime (StbM\_SynchronizedTimeBaseType, const

StbM\_MeasurementType\*, const StbM\_VirtualLocalTimeType\* )

T3VLT=\*localTimePtr

T2VLT=\*localTimePtr

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime

T 4

T 0

(StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*)

(StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*)

StbM\_CanSetSlaveTimingData(timeBaseId,

&measurementData)

CanTSyn\_MainFunction()

measurementData= {sequenceCounter, T2vlt, T0+T4, 0, 0}

<span id="page-51-0"></span>**9.2 CAN Time Synchronization (Time Slave)**

Minimize delay, when sampling the Virtual Local Time: <sup>⦁</sup>Call StbM\_GetCurrentVirtualLocalTime() as early as

CanTSync\_RxIndication(SYNC)

StbM\_GetCurrentVirtualLocalTime() returns.

Everything after capturing T4 could also be done to the next main function

CanTSyn\_RxIndication(FUP)

opt

<span id="page-51-1"></span>**Figure 5: CAN Time Synchronization (Time Slave)**

[Time Validation enabled]

possible in the RxIndication. <sup>⦁</sup>Prevent interruption from the beginning of

RxIndication until

«module» CanIf

«module» CanTSyn

52 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR CP R20-11

«module» StbM

<span id="page-52-0"></span>**10 Configuration specification**

Synchronization over CAN.

*SWS\_BSWGeneral*.

**10.1How to read this chapter**

<span id="page-52-1"></span>CAN.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-52-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-53-0) specifies the structure (containers) and the parameters of the Time

Section [10.2.16](#page-77-0) specifies published information of the Time Synchronization over

For details, refer to the chapter 10.1 "Introduction to configuration specification" in

intend to leave section [10.1](#page-52-1) in the specification to guarantee comprehension.

53 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-53-0"></span>**10.2Containers and configuration parameters**

<span id="page-53-1"></span>chapters [7](#page-14-0) and [8.](#page-41-0)

**10.2.1 Variants**

⌋(RS\_TS\_20038)

**10.2.2 CanTSyn**

**[SWS\_CanTSyn\_00108]**⌈

Time Slave and Time Gateway.

*Module Name CanTSyn*

*Post-Build Variant Support* true

CanTSynGlobalTimeDomain 1..\*

*Included Containers* 

*SWS Item* **ECUC\_CanTSyn\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

The following sections summarize all configuration parameters of the Time Synchronization over CAN. The detailed meaning of the parameters is described in

The Time Synchronization over CAN shall support the configuration for Time Master,

The module supports different post-build variants (previously known as post-build

*Module Description* Configuration of the Synchronized Time-base Manager (StbM) module with respect to global time handling on CAN.

CanTSynGeneral 1 This container holds the general parameters of the CAN-

domains and sub-domains.

time domain exists.

specific Synchronized Time-base Manager

This represents the existence of a global time domain on CAN. The CanTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the CanTSyn exists it is assumed that at least one global

<span id="page-53-2"></span>selectable configuration sets), but not post-build loadable configuration.

54 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

lowerMultiplicity = 1 upperMultiplicity = \*

CanTSynDevErrorDetect: EcucBooleanParamDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynMainFunctionPeriod: EcucFloatParamDef

CanTSynVersionInfoApi: EcucBooleanParamDef

CanTSynTimeValidationSupport: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 0

max = INF

CanTSyn: EcucModuleDef

CanTSynGeneral: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-54-0"></span>**10.2.3 CanTSynGeneral**

*Parent Container* CanTSyn

*SWS Item* **ECUC\_CanTSyn\_00003 :** 

*Container Name* CanTSynGeneral

+container

lowerMultiplicity = 0 upperMultiplicity = 1

55 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Description* This container holds the general parameters of the CAN-specific

+parameter

+parameter

+parameter

+parameter

+container

Synchronized Time-base Manager

*Description* Switches the development error detection and notification on or off.

<span id="page-55-1"></span>*Link time* -- *Post-build time* --

<span id="page-55-0"></span>*Link time* -- *Post-build time* --

*Description* Schedule period of the main function CanTSyn\_MainFunction. Unit: [s].

true: Time Validation is enabled.

false: Time Validation is disabled

true: detection and notification is enabled.

false: detection and notification is disabled.

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* CanTSynGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanTSynGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanTSyn\_00002 :**  *Name* CanTSynDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTSyn\_00019 :**  *Name* CanTSynMainFunctionPeriod

*SWS Item* **ECUC\_CanTSyn\_00050 :**  *Name* CanTSynTimeValidationSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTSyn\_00023 :**  *Name* CanTSynVersionInfoApi *Parent Container* CanTSynGeneral

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches support for Time Validation on or off.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Activate/Deactivate the version information API

*Link time* -- *Post-build time* --

*Parent Container* CanTSynGeneral

56 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

(CanTSyn\_GetVersionInfo). True: version information API activated False:

This represents the existence of a global time domain on CAN. The CanTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of domains and sub-domains.

dependency: Only valid if CanTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the

If the CanTSyn exists it is assumed that at least one global time domain

version information API deactivated.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanTSyn

*Configuration Parameters* 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Type* EcucBooleanParamDef

<span id="page-56-0"></span>**10.2.4 CanTSynGlobalTimeDomain**

*SWS Item* **ECUC\_CanTSyn\_00004 :**  *Container Name* CanTSynGlobalTimeDomain

*SWS Item* **ECUC\_CanTSyn\_00051 :**  *Name* CanTSynEnableTimeValidation *Parent Container* CanTSynGlobalTimeDomain

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTSyn\_00005 :**  *Name* CanTSynGlobalTimeDomainId *Parent Container* CanTSynGlobalTimeDomain *Description* The global time domain ID.

*Type* EcucIntegerParamDef

exists.

Domain.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

referenced Time Base in the StbM.

57 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Description* Enables/disables time recording for Time Validation for a specific Time

<span id="page-57-0"></span>*Link time* -- *Post-build time* --

*Description* This represents the numerical identifier of the network on system level

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Represents the number of bytes for the used Truncated Message

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeSecureTmacLength

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

scope where this Global Time has been communicated on.

Authentication Code (TMAC). If 0, no message authentication will be used.

true: CAN FD support is active: use at least 16 byte for Timesync

false: Classic CAN support is active: use always 8 byte for

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Range* 0 .. 16 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00046 :** 

*Parent Container* CanTSynGlobalTimeDomain

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00042 :** 

*Type* EcucBooleanParamDef

*Name* CanTSynUseExtendedMsgFormat *Parent Container* CanTSynGlobalTimeDomain

only)

*SWS Item* **ECUC\_CanTSyn\_00052 :** 

*Parent Container* CanTSynGlobalTimeDomain

*Type* EcucIntegerParamDef

*Name* CanTSynGlobalTimeNetworkSegmentId

58 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Timesync messages

*Description* Switches support for 16 Byte Timesync messages on or off (for CAN FD

messages (depending on configuration)

The DataIDList for FUP messages ensures the identification of data elements due to CRC calculation

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may not exist on the

The DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation

The DataIDList for OFS messages ensures the identification of data elements due to CRC calculation

Configuration of a global time slave. Each global time domain is required to have at least one time slave. The configured ECU may or may not represent a time slave.

The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation

and message authentication process.

and message authentication process.

and message authentication process.

and message authentication process.

configured ECU.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

CanTSynGlobalTimeFupDataIDList 0..1

CanTSynGlobalTimeMaster 0..1

CanTSynGlobalTimeOfnsDataIDList 0..1

CanTSynGlobalTimeOfsDataIDList 0..1

CanTSynGlobalTimeSlave 0..1

<sup>t</sup>0..1

CanTSynGlobalTimeSyncDataIDLis

*SWS Item* **ECUC\_CanTSyn\_00022 :** 

*Parent Container* CanTSynGlobalTimeDomain

*Name* CanTSynSynchronizedTimeBaseRef

<span id="page-58-0"></span>*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

59 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

+destination

upperMultiplicity = 1 CanTSynGlobalTimeFupDataIDList:

+subContainer

+parameter

upperMultiplicity = 1 CanTSynGlobalTimeOfnsDataIDList:

+subContainer

+subContainer

upperMultiplicity = 1 CanTSynEnableTimeValidation:

<span id="page-59-1"></span>elements due to CRC calculation and message authentication process.

+parameter

CanTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

CanTSynGlobalTimeDomainId: EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeMaster: EcucParamConfContainerDef

CanTSynGlobalTimeSecureTmacLength: EcucIntegerParamDef

CanTSynGlobalTimeNetworkSegmentId: EcucIntegerParamDef

lowerMultiplicity = 0

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 16 defaultValue = 0 lowerMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 31 lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

+subContainer

+subContainer

+parameter

+parameter

<span id="page-59-0"></span>**10.2.5 CanTSynGlobalTimeSyncDataIDList**

*Container Name* CanTSynGlobalTimeSyncDataIDList

*SWS Item* **ECUC\_CanTSyn\_00024 :** 

*Parent Container* CanTSynGlobalTimeDomain

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

+subContainer

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

60 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Pre-compile time* X All Variants

*Description* The DataIDList for SYNC messages ensures the identification of data

*Link time* -- *Post-build time* -- AUTOSAR CP R20-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucParamConfContainerDef

CanTSynUseExtendedMsgFormat: EcucBooleanParamDef

EcucParamConfContainerDef

CanTSynGlobalTimeSlave: EcucParamConfContainerDef

EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

process.

Element of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message authentication

CanTSynGlobalTimeSyncDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDListValue: EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

*Included Containers* 

CanTSynGlobalTimeSyncDataIDListElemen

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeSyncDataIDListElement: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

<sup>t</sup><sup>16</sup>

*Container Name Multiplicity Scope / Dependency* 

61 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

+parameter

+parameter

Element of the DataIDList for SYNC messages ensures the identification of

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

<span id="page-61-2"></span>elements due to CRC calculation and message authentication process.

*Description* Index for the DataIDList for SYNC messages ensures the identification of

*Description* Value of the DataIDList for SYNC messages ensures the identification of

<span id="page-61-0"></span>**10.2.6 CanTSynGlobalTimeSyncDataIDListElement**

*Container Name* CanTSynGlobalTimeSyncDataIDListElement

*Parent Container* CanTSynGlobalTimeSyncDataIDList

process.

*Name* CanTSynGlobalTimeSyncDataIDListIndex *Parent Container* CanTSynGlobalTimeSyncDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeSyncDataIDListValue *Parent Container* CanTSynGlobalTimeSyncDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_CanTSyn\_00028 :** 

*SWS Item* **ECUC\_CanTSyn\_00029 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00030 :** 

*Type* EcucIntegerParamDef

<span id="page-61-1"></span>**10.2.7 CanTSynGlobalTimeFupDataIDList**

*Container Name* CanTSynGlobalTimeFupDataIDList

*SWS Item* **ECUC\_CanTSyn\_00025 :** 

*Parent Container* CanTSynGlobalTimeDomain

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* true

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

62 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Description* The DataIDList for FUP messages ensures the identification of data

Element of the DataIDList for FUP messages ensures the identification of data elements due to CRC calculation and message authentication

*Pre-compile time* X All Variants

process.

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 

*Class* 

*Multiplicity Configuration* 

*Configuration Parameters* 

CanTSynGlobalTimeFupDataIDListElemen

<sup>t</sup><sup>16</sup>

*Included Containers* 

63 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

CanTSynGlobalTimeFupDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeFupDataIDListValue: EcucIntegerParamDef

min = 0 max = 15

+parameter

+parameter

min = 0 max = 255

Element of the DataIDList for FUP messages ensures the identification of data elements due to CRC calculation and message authentication

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeFupDataIDListElement: EcucParamConfContainerDef

CanTSynGlobalTimeFupDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

*Description* 

*Configuration Parameters* 

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

64 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-63-0"></span>**10.2.8 CanTSynGlobalTimeFupDataIDListElement**

*Container Name* CanTSynGlobalTimeFupDataIDListElement

*Parent Container* CanTSynGlobalTimeFupDataIDList

process.

*SWS Item* **ECUC\_CanTSyn\_00031 :** 

*SWS Item* **ECUC\_CanTSyn\_00032 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00033 :** 

*Type* EcucIntegerParamDef

<span id="page-64-0"></span>**10.2.9 CanTSynGlobalTimeOfsDataIDList**

*Container Name* CanTSynGlobalTimeOfsDataIDList *Parent Container* CanTSynGlobalTimeDomain

*SWS Item* **ECUC\_CanTSyn\_00026 :** 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

CanTSynGlobalTimeOfsDataIDListElemen

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* CanTSynGlobalTimeFupDataIDListIndex *Parent Container* CanTSynGlobalTimeFupDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeFupDataIDListValue *Parent Container* CanTSynGlobalTimeFupDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Value of the DataIDList for FUP messages ensures the identification of

*Description* Index of the DataIDList for FUP messages ensures the identification of

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

<span id="page-64-1"></span>elements due to CRC calculation and message authentication process.

ensures the identification of data elements due to

65 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

t 16 Element of the DataIDList for OFS messages

*Description* The DataIDList for OFS messages ensures the identification of data

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

process.

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDListElement: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 16 upperMultiplicity = 16

lowerMultiplicity = 0 upperMultiplicity = 1 CRC calculation and message authentication

CanTSynGlobalTimeOfsDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeOfsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

66 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-65-0"></span>**10.2.10 CanTSynGlobalTimeOfsDataIDListElement**

*SWS Item* **ECUC\_CanTSyn\_00034 :** 

+parameter

+parameter

Element of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

<span id="page-66-1"></span>elements due to CRC calculation and message authentication process.

*Container Name* CanTSynGlobalTimeOfsDataIDListElement

*Parent Container* CanTSynGlobalTimeOfsDataIDList

*SWS Item* **ECUC\_CanTSyn\_00035 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00036 :** 

*Type* EcucIntegerParamDef

process.

*Name* CanTSynGlobalTimeOfsDataIDListIndex *Parent Container* CanTSynGlobalTimeOfsDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeOfsDataIDListValue *Parent Container* CanTSynGlobalTimeOfsDataIDListElement

process.

<span id="page-66-0"></span>**10.2.11 CanTSynGlobalTimeOfnsDataIDList**

*Container Name* CanTSynGlobalTimeOfnsDataIDList

*SWS Item* **ECUC\_CanTSyn\_00041 :** 

*Parent Container* CanTSynGlobalTimeDomain

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Value of the DataIDList for OFS messages ensures the identification of

*Description* Index of the DataIDList for OFS messages ensures the identification of

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

67 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Link time* --

*Pre-compile time* X All Variants

*Description* The DataIDList for OFNS messages ensures the identification of data

process.

Element of the DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation and message authentication

CanTSynGlobalTimeOfnsDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeOfnsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

*Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Configuration Parameters* 

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

CanTSynGlobalTimeOfnsDataIDListElemen

<sup>t</sup><sup>16</sup>

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDListElement: EcucParamConfContainerDef

*Included Containers* 

68 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

+parameter

+parameter

Element of the DataIDList for OFNS messages ensures the identification of

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may

*Description* Index of the DataIDList for OFNS messages ensures the identification of

*Description* Value of the DataIDList for OFNS messages ensures the identification of

<span id="page-68-0"></span>**10.2.12 CanTSynGlobalTimeOfnsDataIDListElement**

*Container Name* CanTSynGlobalTimeOfnsDataIDListElement

*Parent Container* CanTSynGlobalTimeOfnsDataIDList

process.

*Name* CanTSynGlobalTimeOfnsDataIDListIndex *Parent Container* CanTSynGlobalTimeOfnsDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeOfnsDataIDListValue *Parent Container* CanTSynGlobalTimeOfnsDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_CanTSyn\_00037 :** 

*SWS Item* **ECUC\_CanTSyn\_00038 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00039 :** 

*Type* EcucIntegerParamDef

<span id="page-68-1"></span>**10.2.13 CanTSynGlobalTimeMaster**

*SWS Item* **ECUC\_CanTSyn\_00007 :**  *Container Name* CanTSynGlobalTimeMaster *Parent Container* CanTSynGlobalTimeDomain

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

69 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

not exist on the configured ECU.

transmission takes place, after an immediate transmission before. Unit:

OFS and OFNS messages compared to a message before with the same

CRC is not supported.

CRC is supported.

*Pre-compile time* X All Variants

<span id="page-69-2"></span>*Link time* -- *Post-build time* --

*Description* Defines the time where the 1st regular cycle time based message

<span id="page-69-1"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of a TX debounce time for SYNC, FUP,

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*SWS Item* **ECUC\_CanTSyn\_00044 :**  *Name* CanTSynCyclicMsgResumeTime *Parent Container* CanTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanTSyn\_00045 :** 

*Parent Container* CanTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*Name* CanTSynGlobalTimeDebounceTime

seconds

*Value Configuration Class Pre-compile time* X All Variants

PDU. Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-69-0"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether or not CRC is supported.

*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00015 :** 

*Parent Container* CanTSynGlobalTimeMaster

*Type* EcucEnumerationParamDef

scope: local

*Name* CanTSynGlobalTimeTxCrcSecured

*Range* [0 .. INF]

*Scope / Dependency* scope: local

70 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Pre-compile time* X All Variants

*Range* CRC\_NOT\_SUPPORTED This represents a configuration where

CRC\_SUPPORTED This represents a configuration where

*SWS Item* **ECUC\_CanTSyn\_00017 :**  *Name* CanTSynGlobalTimeTxPeriod *Parent Container* CanTSynGlobalTimeMaster

*SWS Item* **ECUC\_CanTSyn\_00043 :**  *Name* CanTSynImmediateTimeSync *Parent Container* CanTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*Type* EcucFloatParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

CanTSynGlobalTimeMasterPd

*Configuration* 

*Value* 

*Class* 

u

*Scope / Dependency* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00047 :**  *Name* CanTSynTxTmacCalculated *Parent Container* CanTSynGlobalTimeMaster

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

atp.Status=draft

*Description* This represents configuration of the TX period. Unit: seconds

<span id="page-70-1"></span><span id="page-70-0"></span>*Link time* -- *Post-build time* --

within CanTSyn\_MainFunction().

*Link time* -- *Post-build time* --

*Description* This parameter controls whether or not TMAC calculation shall be supported.

*Range* TMAC\_CALCULATED The Timesync module shall calculate

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

TMAC\_NOT\_CALCULATED The Timesync module shall not

the TMAC.

<sup>1</sup>This container encloses the configuration of the PDU that is supposed to contain the global time information.

calculate any TMAC.

*Description* Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter()

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

71 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

CanTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

72 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

CanTSynGlobalTimeTxPeriod: EcucFloatParamDef

CanTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

CanTSynImmediateTimeSync: EcucBooleanParamDef

CanTSynCyclicMsgResumeTime: EcucFloatParamDef

CanTSynGlobalTimeDebounceTime: EcucFloatParamDef

CanTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

CanTSynTxTmacCalculated: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

min = 0.0

min = 0.0

AUTOSAR CP R20-11

CRC\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

TMAC\_CALCULATED: EcucEnumerationLiteralDef

TMAC\_NOT\_CALCULATED: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-72-0"></span>**10.2.14 CanTSynGlobalTimeMasterPdu**

*SWS Item* **ECUC\_CanTSyn\_00009 :**  *Container Name* CanTSynGlobalTimeMasterPdu *Parent Container* CanTSynGlobalTimeMaster

*SWS Item* **ECUC\_CanTSyn\_00008 :** 

*SWS Item* **ECUC\_CanTSyn\_00027 :**  *Name* CanTSynGlobalTimePduRef *Parent Container* CanTSynGlobalTimeMasterPdu

*Type* Reference to [ Pdu ]

Pdu.

*Parent Container* CanTSynGlobalTimeMasterPdu

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Description* This container encloses the configuration of the PDU that is supposed to

*Description* This represents the handle ID of the PDU that contains the global time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This represents the reference to the Pdu taken to transmit the global time

information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to receive the

*Link time* -- *Post-build time* --

contain the global time information.

*Name* CanTSynGlobalTimeMasterConfirmationHandleId

information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

73 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

CanTSynGlobalTimeMaster: EcucParamConfContainerDef

CanTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

CanTSynGlobalTimeMasterConfirmationHandleId: EcucIntegerParamDef

<span id="page-73-0"></span>**10.2.15 CanTSynGlobalTimeSlave**

*SWS Item* **ECUC\_CanTSyn\_00012 :**  *Container Name* CanTSynGlobalTimeSlave *Parent Container* CanTSynGlobalTimeDomain

*SWS Item* **ECUC\_CanTSyn\_00006 :** 

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

74 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Pre-compile time* X All Variants

represent a time slave.

<span id="page-73-1"></span>*Link time* -- *Post-build time* --

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimePduRef: EcucReferenceDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter +destination +parameter

+reference

AUTOSAR CP R20-11

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

Configuration of a global time slave. Each global time domain is required to

have at least one time slave. The configured ECU may or may not

CanTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

*Name* CanTSynGlobalTimeFollowUpTimeout

*Description* Rx timeout for the follow-up message. This is only relevant for selected

*Description* This parameter represents the configuration of a minimum message gap

parameter allows, they shall be ignored.

time for received Timesync messages compared to a message before with the same PDU. If PDUs are received more often in between than this

bus systems Unit:seconds

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Unit: seconds

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeSequenceCounterJumpWidth

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Definition of whether or not validation of the CRC is supported.

*Link time* -- *Post-build time* --

*Description* The SequenceCounterJumpWidth specifies the maximum allowed gap of

the Sequence Counter between two SYNC resp. two OFS messages.

**Tags:**

*Parent Container* CanTSynGlobalTimeSlave

*SWS Item* **ECUC\_CanTSyn\_00049 :**  *Name* CanTSynGlobalTimeMinMsgGap *Parent Container* CanTSynGlobalTimeSlave

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanTSyn\_00011 :** 

*Parent Container* CanTSynGlobalTimeSlave

*Type* EcucIntegerParamDef

*Type* EcucFloatParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00021 :**  *Name* CanTSynRxCrcValidated *Parent Container* CanTSynGlobalTimeSlave

*Type* EcucEnumerationParamDef

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*Range* [0 .. INF]

*Scope / Dependency* scope: local

75 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

module ignores the CRC.

CRC secured. All other Time

CRC\_NOT\_VALIDATED The Timesync module accepts only Time

CRC\_OPTIONAL The Timesync module accepts only Time

CRC\_VALIDATED The Timesync module accepts only Time

are ignored.

the TMAC.

<sup>1</sup>This container encloses the configuration of the PDU that is supposed to contain the global time information.

TMAC.

TMAC\_VALIDATED The Timesync module shall validate the

*Range* CRC\_IGNORED The Timesync module accepts Time

*Pre-compile time* X All Variants

*Description* This parameter controls whether or not TMAC validation shall be supported.

*Range* TMAC\_NOT\_VALIDATED The Timesync module shall not validate

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_CanTSyn\_00048 :**  *Name* CanTSynRxTmacValidated *Parent Container* CanTSynGlobalTimeSlave

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

atp.Status=draft

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

CanTSynGlobalTimeSlavePd

*Configuration* 

*Value* 

*Class* 

u

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

76 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR CP R20-11

Synchronization messages, which are CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync

Synchronization messages, which are not

Synchronization messages are ignored.

Synchronization messages which are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization messages are ignored.

Synchronization messages, which are CRC secured and have the correct CRC. All other Time Synchronization messages

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

77 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

CanTSynRxCrcValidated: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

> CanTSynGlobalTimeFollowUpTimeout: EcucFloatParamDef

CanTSynGlobalTimeSlavePdu: EcucParamConfContainerDef

CanTSynRxTmacValidated: EcucEnumerationParamDef

CanTSynGlobalTimeMinMsgGap: EcucFloatParamDef

min = 1 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

+subContainer +literal

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP R20-11

CRC\_VALIDATED: EcucEnumerationLiteralDef

CRC\_OPTIONAL: EcucEnumerationLiteralDef

+literal

+literal

+literal

TMAC\_VALIDATED: EcucEnumerationLiteralDef

TMAC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

+literal

+literal

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_IGNORED: EcucEnumerationLiteralDef

<span id="page-77-0"></span>**10.2.16 CanTSynGlobalTimeSlavePdu**

*SWS Item* **ECUC\_CanTSyn\_00014 :**  *Container Name* CanTSynGlobalTimeSlavePdu *Parent Container* CanTSynGlobalTimeSlave

*SWS Item* **ECUC\_CanTSyn\_00013 :** 

*SWS Item* **ECUC\_CanTSyn\_00040 :**  *Name* CanTSynGlobalTimePduRef *Parent Container* CanTSynGlobalTimeSlavePdu

*Type* Reference to [ Pdu ]

Pdu.

*Name* CanTSynGlobalTimeSlaveHandleId *Parent Container* CanTSynGlobalTimeSlavePdu

information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-77-1"></span>**10.3Published Information**

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Description* This container encloses the configuration of the PDU that is supposed to

*Description* This represents the handle ID of the PDU that contains the global time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This represents the reference to the Pdu taken to transmit the global time

information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to receive the

*Link time* -- *Post-build time* --

contain the global time information.

78 of 78 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

For details, refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*.