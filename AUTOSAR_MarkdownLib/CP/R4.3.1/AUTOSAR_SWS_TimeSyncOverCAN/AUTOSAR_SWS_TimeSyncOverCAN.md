Minor corrections / clarifications /

 Offset message formats changed Extended Offset message formats

Immediate Time Synchronization

CanTSyn\_SetTransmissionMode

Minor corrections / clarifications /

Various enhancements and corrections

message transmission

changed to return "void"

editorial changes

Initial Release

editorial changes; For details please refer to the ChangeDocumentation

Synchronization over CAN

**Document Title** Specification of Time

**Document Change History**

added

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 674

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

1 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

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

2 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

8.1.2 [Type definitions.....................................................................................](#page-38-3) 39 8.1.3 Function definitions [...............................................................................](#page-39-0) 40 8.1.4 Call-back notifications [...........................................................................](#page-40-0) 41 8.1.5 [Scheduled functions..............................................................................](#page-42-0) 43 8.1.6 Expected Interfaces [..............................................................................](#page-43-0) 44

9 Sequence diagrams [..........................................................................................](#page-44-0) 45

10 [Configuration specification.............................................................................](#page-46-0) 47

10.1 How to read this chapter [..........................................................................](#page-46-1) 47 10.2 [Containers and configuration parameters](#page-47-0) ................................................ 48 10.2.1 Variants [.............................................................................................](#page-47-1) 48 10.2.2 [CanTSyn............................................................................................](#page-47-2) 48 10.2.3 [CanTSynGeneral...............................................................................](#page-48-0) 49 10.2.4 CanTSynGlobalTimeDomain [.............................................................](#page-49-0) 50 10.2.5 [CanTSynGlobalTimeSyncDataIDList.................................................](#page-52-0) 53 10.2.6 [CanTSynGlobalTimeSyncDataIDListElement....................................](#page-53-0) 54 10.2.7 [CanTSynGlobalTimeFupDataIDList...................................................](#page-54-0) 55 10.2.8 [CanTSynGlobalTimeFupDataIDListElement](#page-55-0) ..................................... 56 10.2.9 [CanTSynGlobalTimeOfsDataIDList](#page-56-0) ................................................... 57 10.2.10 [CanTSynGlobalTimeOfsDataIDListElement......................................](#page-57-0) 58 10.2.11 [CanTSynGlobalTimeOfnsDataIDList](#page-58-0) ................................................. 59 10.2.12 [CanTSynGlobalTimeOfnsDataIDListElement](#page-59-0) .................................... 60 10.2.13 CanTSynGlobalTimeMaster [..............................................................](#page-60-0) 61 10.2.14 CanTSynGlobalTimeMasterPdu [........................................................](#page-63-0) 64 10.2.15 CanTSynGlobalTimeSlave [................................................................](#page-65-0) 66 10.2.16 CanTSynGlobalTimeSlavePdu [..........................................................](#page-68-0) 69 10.3 [Published Information...............................................................................](#page-69-0) 70

9.1 [StbM\\_GetCurrentTime <Master CAN SYNC/FUP>.....................................](#page-44-1) 45 9.2 [StbM\\_BusSetGlobalTime <Slave CAN SYNC/FUP>...................................](#page-45-0) 46

4 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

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

5 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Acronyms, Abbreviations and Definitions**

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

corresponding chapter in [\[4\].](#page-6-3)

**Abbreviation / Acronym:**

This section lists module local Abbreviations and Definitions. For a complete set of

Debounce Time Minimum gap between two Tx messages with the same PDU

Synchronized Time Base related Abbreviations and Definitions refer to the

6 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Related documentation**

[1] Requirements on Synchronized Time-Base Manager AUTOSAR\_SRS\_SynchronizedTimeBaseManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-6-4"></span>[3] General Specification of Basic Software Modules

<span id="page-6-3"></span>[4] Specification of Synchronized Time-Base Manager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_CRCLibrary.pdf

AUTOSAR\_SWS\_CANInterface.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[8] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager.pdf

[7] Specification of Default Error Tracer

<span id="page-6-1"></span>**3.1 Input documents**

[2] Layered Software Architecture

<span id="page-6-5"></span>[5] Specification of CRC Routines

[6] Specification of CAN Interface

<span id="page-6-2"></span>**3.2 Related specification**

[\[3\]\)](#page-6-4) which is also valid for CanTSyn.

7 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General

Thus, the General Specification on Basic Software (SWS BSW General) shall be

considered additionally and as required specification for CanTSyn.

-1).

<span id="page-7-0"></span>**4 Constraints and assumptions**

The current version of CanTSyn does not support hardware timestamp capabilities. The first consequence is that the Time Synchronization is less accurate due to Rx-

The second consequence is the need of interrupts in the CAN driver for the Global

The Time Base in the SYNC and OFS messages is limited to 32 bit, wherefore the

Systems requiring a common Time Base to ECUs independent to which bus system

Time Masters, Time Gateways and Time Slaves shall work with a Time Base

/Tx-ISR latencies and execution time until the current time is retrieved.

maximum supported time value is 4294967295 seconds (2<sup>32</sup>

<span id="page-7-2"></span>reference clock with a worst-case accuracy of 10µs.

**4.2 Applicability to car domains**

the ECU is connected.

<span id="page-7-1"></span>**4.1 Limitations**

Time PDUs.

8 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

<span id="page-8-0"></span>**5 Dependencies to other modules**

«mandatory»

«mandatory»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

**Figure 2: Module dependencies of the CanTSyn module**

 StbM – Get and set the current time value CanIf – Receiving and transmitting messages

«optional»

«optional»

StbM\_GetCurrentTimeDiff

StbM\_GetCurrentTimeRaw

StbM\_GetOffset

StbM\_GetTimeBaseUpdateCounter

StbM\_BusSetGlobalTime

StbM\_GetTimeBaseStatus

StbM\_GetCurrentTime

Crc\_CalculateCRC8H2F

Det\_ReportError

«generic\_interface» Transmit

+CanIf

The Time Synchronization over CAN (CanTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the CAN Interface (CanIf), the Basic

> «module» CanTSyn

Software Mode Manager (BswM) and the Default Error Tracer (DET).

9 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

CanTSyn\_GetVersionInfo

«generic\_interface» RxIndication

«generic\_interface» TxConfirmation

CanTSyn\_Init

CanTSyn\_SetTransmissionMode

CanTSyn\_Types

CanTSyn\_MainFunction

 BswM – Coordination of network access (via CanTSyn\_SetTransmissionMode()) DET – Reporting of development errors

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

Besides the files defined in section 5.1.7 "Header file structure" of the SWS BSW General [\[3\],](#page-6-4) the Time Synchronization over CAN needs to include the files defined

The following picture shows the include hierarchy of the Time Synchronization over

The implementation header files shall include *ComStack\_Types.h*.

<span id="page-9-0"></span>**5.1 File structure**

<span id="page-9-2"></span>[\[3\].](#page-6-4)

below.

CAN.

<span id="page-9-1"></span>**5.1.1 Code file structure**

**5.1.2 Header file structure**

**[SWS\_CanTSyn\_00002]**⌈

⌋(SRS\_BSW\_00301, SRS\_BSW\_00456)

10 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

11 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

**Figure 3: File structure of CanTSyn**

SWS\_CanTSyn\_00088, SWS\_CanTSyn\_00097, SWS\_CanTSyn\_00100, SWS\_CanTSyn\_00134

SWS\_CanTSyn\_00005, SWS\_CanTSyn\_00097, SWS\_CanTSyn\_00100, SWS\_CanTSyn\_00134

SWS\_CanTSyn\_00003, SWS\_CanTSyn\_00006

SWS\_CanTSyn\_00003, SWS\_CanTSyn\_00006

SWS\_CanTSyn\_00025, SWS\_CanTSyn\_00026, SWS\_CanTSyn\_00028, SWS\_CanTSyn\_00032, SWS\_CanTSyn\_00035, SWS\_CanTSyn\_00036, SWS\_CanTSyn\_00038, SWS\_CanTSyn\_00043, SWS\_CanTSyn\_00044, SWS\_CanTSyn\_00117, SWS\_CanTSyn\_00118, SWS\_CanTSyn\_00119, SWS\_CanTSyn\_00120, SWS\_CanTSyn\_00121, SWS\_CanTSyn\_00122, SWS\_CanTSyn\_00123, SWS\_CanTSyn\_00124, SWS\_CanTSyn\_00125,

SWS\_CanTSyn\_00064, SWS\_CanTSyn\_00072, SWS\_CanTSyn\_00133, SWS\_CanTSyn\_00135

SWS\_CanTSyn\_00007, SWS\_CanTSyn\_00015, SWS\_CanTSyn\_00016, SWS\_CanTSyn\_00017, SWS\_CanTSyn\_00018, SWS\_CanTSyn\_00031, SWS\_CanTSyn\_00041, SWS\_CanTSyn\_00048, SWS\_CanTSyn\_00049, SWS\_CanTSyn\_00050, SWS\_CanTSyn\_00054, SWS\_CanTSyn\_00055, SWS\_CanTSyn\_00056, SWS\_CanTSyn\_00111, SWS\_CanTSyn\_00112, SWS\_CanTSyn\_00126, SWS\_CanTSyn\_00127, SWS\_CanTSyn\_00128,

<span id="page-11-0"></span>**6 Requirements traceability**

information

Software Modules shall only import the necessary

Software Modules shall check passed API parameters for validity

development errors

defined in order to harmonize BSW Modules

as Time Slave

Time Master

transmission

the Local Time Base with 0 at startup if configured

the Global Time Base with a configurable startup value if configured as

module shall trigger Time Base Synchronization

Module shall provide the Time Base after reception of a valid Timesync

module shall support means to protect the Time synchronization protocol

notifications

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00456 - A Header file shall be

SRS\_StbM\_20018 The StbM shall initialize

SRS\_StbM\_20019 The StbM shall initialize

SRS\_StbM\_20031 The CAN Timesync

SRS\_StbM\_20032 The CAN Timesync

SRS\_StbM\_20033 The CAN Timesync

messages

**Requirement Description Satisfied by**

SWS\_CanTSyn\_00002

SWS\_CanTSyn\_00089

SWS\_CanTSyn\_00002

SWS\_CanTSyn\_00136

SWS\_CanTSyn\_00129

12 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

SWS\_CanTSyn\_00027, SWS\_CanTSyn\_00033, SWS\_CanTSyn\_00037, SWS\_CanTSyn\_00042, SWS\_CanTSyn\_00057, SWS\_CanTSyn\_00060, SWS\_CanTSyn\_00061, SWS\_CanTSyn\_00062, SWS\_CanTSyn\_00063, SWS\_CanTSyn\_00064, SWS\_CanTSyn\_00065, SWS\_CanTSyn\_00068, SWS\_CanTSyn\_00071, SWS\_CanTSyn\_00072, SWS\_CanTSyn\_00076, SWS\_CanTSyn\_00077, SWS\_CanTSyn\_00078, SWS\_CanTSyn\_00079, SWS\_CanTSyn\_00080, SWS\_CanTSyn\_00084, SWS\_CanTSyn\_00085, SWS\_CanTSyn\_00087, SWS\_CanTSyn\_00088, SWS\_CanTSyn\_00109, SWS\_CanTSyn\_00110, SWS\_CanTSyn\_00113, SWS\_CanTSyn\_00114, SWS\_CanTSyn\_00133

SWS\_CanTSyn\_00008, SWS\_CanTSyn\_00010, SWS\_CanTSyn\_00011, SWS\_CanTSyn\_00015, SWS\_CanTSyn\_00016, SWS\_CanTSyn\_00017, SWS\_CanTSyn\_00018, SWS\_CanTSyn\_00025, SWS\_CanTSyn\_00026, SWS\_CanTSyn\_00027, SWS\_CanTSyn\_00028, SWS\_CanTSyn\_00029, SWS\_CanTSyn\_00030, SWS\_CanTSyn\_00031, SWS\_CanTSyn\_00032, SWS\_CanTSyn\_00033, SWS\_CanTSyn\_00043, SWS\_CanTSyn\_00044, SWS\_CanTSyn\_00045, SWS\_CanTSyn\_00047, SWS\_CanTSyn\_00048, SWS\_CanTSyn\_00049, SWS\_CanTSyn\_00050, SWS\_CanTSyn\_00054, SWS\_CanTSyn\_00055, SWS\_CanTSyn\_00056, SWS\_CanTSyn\_00057, SWS\_CanTSyn\_00058, SWS\_CanTSyn\_00059, SWS\_CanTSyn\_00060, SWS\_CanTSyn\_00061, SWS\_CanTSyn\_00062, SWS\_CanTSyn\_00063, SWS\_CanTSyn\_00073, SWS\_CanTSyn\_00075, SWS\_CanTSyn\_00076, SWS\_CanTSyn\_00078, SWS\_CanTSyn\_00079, SWS\_CanTSyn\_00080, SWS\_CanTSyn\_00084, SWS\_CanTSyn\_00085, SWS\_CanTSyn\_00086, SWS\_CanTSyn\_00087, SWS\_CanTSyn\_00090, SWS\_CanTSyn\_00091, SWS\_CanTSyn\_00092, SWS\_CanTSyn\_00093, SWS\_CanTSyn\_00094, SWS\_CanTSyn\_00095, SWS\_CanTSyn\_00096, SWS\_CanTSyn\_00099, SWS\_CanTSyn\_00102, SWS\_CanTSyn\_00103, SWS\_CanTSyn\_00105, SWS\_CanTSyn\_00106, SWS\_CanTSyn\_00109,

SRS\_StbM\_20034 The CAN Timesync

SRS\_StbM\_20035 The CAN Timesync

SRS\_StbM\_20036 The CAN Timesync

module shall use the time

measurement and synchronization protocol to transmit and receive an

offset value

Module shall detect and handle timeout and integrity errors in the Time Synchronization protocol

module shall support a protocol for precise time measurement and synchronization over CAN

13 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

SWS\_CanTSyn\_00110

SWS\_CanTSyn\_00030, SWS\_CanTSyn\_00035, SWS\_CanTSyn\_00036, SWS\_CanTSyn\_00037, SWS\_CanTSyn\_00038, SWS\_CanTSyn\_00039, SWS\_CanTSyn\_00040, SWS\_CanTSyn\_00041, SWS\_CanTSyn\_00042, SWS\_CanTSyn\_00043, SWS\_CanTSyn\_00044, SWS\_CanTSyn\_00046, SWS\_CanTSyn\_00048, SWS\_CanTSyn\_00049, SWS\_CanTSyn\_00050, SWS\_CanTSyn\_00054, SWS\_CanTSyn\_00055, SWS\_CanTSyn\_00056, SWS\_CanTSyn\_00065, SWS\_CanTSyn\_00066, SWS\_CanTSyn\_00067, SWS\_CanTSyn\_00068, SWS\_CanTSyn\_00069, SWS\_CanTSyn\_00070, SWS\_CanTSyn\_00071, SWS\_CanTSyn\_00074, SWS\_CanTSyn\_00077, SWS\_CanTSyn\_00078, SWS\_CanTSyn\_00079, SWS\_CanTSyn\_00080,

SWS\_CanTSyn\_00085, SWS\_CanTSyn\_00086, SWS\_CanTSyn\_00087, SWS\_CanTSyn\_00111, SWS\_CanTSyn\_00112, SWS\_CanTSyn\_00113, SWS\_CanTSyn\_00114, SWS\_CanTSyn\_00126, SWS\_CanTSyn\_00127, SWS\_CanTSyn\_00128,

SWS\_CanTSyn\_00011, SWS\_CanTSyn\_00012, SWS\_CanTSyn\_00013, SWS\_CanTSyn\_00014

SWS\_CanTSyn\_00108, SWS\_CanTSyn\_00135

SWS\_CanTSyn\_00115, SWS\_CanTSyn\_00116

SWS\_CanTSyn\_00010, SWS\_CanTSyn\_00015, SWS\_CanTSyn\_00016, SWS\_CanTSyn\_00017, SWS\_CanTSyn\_00018, SWS\_CanTSyn\_00036, SWS\_CanTSyn\_00041, SWS\_CanTSyn\_00055, SWS\_CanTSyn\_00071, SWS\_CanTSyn\_00072, SWS\_CanTSyn\_00077, SWS\_CanTSyn\_00085, SWS\_CanTSyn\_00111, SWS\_CanTSyn\_00112, SWS\_CanTSyn\_00130, SWS\_CanTSyn\_00131,

SWS\_CanTSyn\_00129

SWS\_CanTSyn\_00132

SRS\_StbM\_20037 The CAN Timesync

SRS\_StbM\_20038 The CAN Timesync

Base

SRS\_StbM\_20057 The StbM shall provide

SRS\_StbM\_20068 The CAN Timesync

application

module shall support user specific data within the time measurement and synchronization protocol

configuration shall allow the CanTSyn to support different roles for a Time

measurement data to the

module shall support classic CAN and CAN FD

14 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-14-1"></span>This chapter defines the behavior of the Time Synchronization over CAN. The API of the module is defined in chapter [8,](#page-38-0) while the configuration is defined in chapter [10.](#page-46-0)

The Time Synchronization over CAN is responsible to realize the CAN specific Time

This section contains description of auxiliary functionality of the Time Synchronization

If CanTSyn calls an API of the StbM, it shall use the Time Base ID of the Time Base

The Time Synchronization over CAN is initialized via CanTSyn\_Init(). Except for CanTSyn\_GetVersionInfo() and CanTSyn\_Init(), the API functions of the Time Synchronization over CAN may only be called when the module has been

referenced via the parameter CanTSynSynchronizedTimeBaseRef of the

A call to CanTSyn\_Init() initializes all internal variables and sets the Time

When DET reporting is enabled (see CanTSynDevErrorDetect), the Time Synchronization over CAN shall call Det\_ReportError() with the error code CANTSYN\_E\_UNINIT when any API other than CanTSyn\_GetVersionInfo() or

<span id="page-14-2"></span>Time Synchronization principles and common wording is described in [\[4\].](#page-6-3)

<span id="page-14-0"></span>**7 Functional specification**

**7.1 Overview**

over CAN.

Synchronization protocol.

**7.2 Module Handling**

**[SWS\_CanTSyn\_00135]**⌈

corresponding Time Domain.

**7.2.1 Initialization**

properly initialized.

**[SWS\_CanTSyn\_00003]**⌈

**[SWS\_CanTSyn\_00005]**⌈

**[SWS\_CanTSyn\_00006]**⌈

⌋(SRS\_BSW\_00337)

<span id="page-14-3"></span>⌋(SRS\_StbM\_20032, SRS\_StbM\_20038)

Synchronization over CAN to the initialized state.

CanTSyn\_Init() is called in uninitialized state.

CAN shall re-initialize its internal variables. ⌋(SRS\_StbM\_20018, SRS\_StbM\_20019)

⌋(SRS\_StbM\_20018, SRS\_StbM\_20019)

15 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

When CanTSyn\_Init() is called in initialized state, the Time Synchronization over

**[SWS\_CanTSyn\_00007]**⌈

**7.3 Message Format**

<span id="page-15-0"></span>⌋(SRS\_StbM\_20033)

"TimeSync".

the *CRC*.

Endian".

**[SWS\_CanTSyn\_00008]**⌈

**[SWS\_CanTSyn\_00010]**⌈

**[SWS\_CanTSyn\_00011]**⌈

**[SWS\_CanTSyn\_00012]**⌈

**[SWS\_CanTSyn\_00013]**⌈

⌋(SRS\_StbM\_20037)

⌋(SRS\_StbM\_20037)

that contain User Data Fields.

that contain User Data Fields.

⌋(SRS\_StbM\_20035)

The Sequence Counter (*SC*) shall be initialized with 0.

multiplexer is located at Byte 0, named as "*Type*".

CanTSynUseExtendedMsgFormat is TRUE. ⌋(SRS\_StbM\_20035, SRS\_StbM\_20068)

according to the given message format. ⌋(SRS\_StbM\_20035, SRS\_StbM\_20037)

SYNC, FUP, OFS and OFNS messages are assigned to a dedicated message type

SYNC, FUP, OFS and OFNS messages of the same Time Domain share the same CAN ID by using a multiplexed signal group. For different Time Domains the same CAN ID may be used if Timesync messages are sent by the same Time Master or Time Gateway. For different Time Domains different CAN IDs shall be used if Timesync messages are sent by different Time Masters or Time Gateways. The

The usage of a *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle *CRC* secured Timesync messages if the receiver does not support the *CRC* calculation. Hence it might be possible, that a receiver is just using the given Time Base value without evaluating

The byte order for time value signals in Time Synchronization messages is "Big

The DLC of SYNC, FUP, OFS and OFNS messages is 8 for classic CAN.

The DLC of SYNC, FUP, OFS and OFNS messages is 16 for CAN FD if

Depending on its type Time Synchronization messages may contain User Data

16 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

User Data shall be written consistently to outgoing Time Synchronization messages

User Data shall be read consistently from incoming Time Synchronization messages

User Data shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0

mapped to StbM\_UserDataType.userByte0 etc.). Afterwards StbM\_UserDataType.userDataLength shall be set accordingly.

*SC* = Sequence Counter (Bit 3 to Bit 0)

⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20068)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20068)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*OVS* = Overflow of seconds (Bit 1 to Bit 0) Byte 4-7: *SyncTimeNSec* = 32 Bit time value in nanoseconds

Byte 4-7: *SyncTimeSec* = 32 bit LSB of the 48 bits seconds part of the time

**[SWS\_CanTSyn\_00014]**⌈

<span id="page-16-0"></span>⌋(SRS\_StbM\_20037)

**7.3.1 SYNC and FUP Message**

Byte 1: User Byte 1, default: 0

Byte 3: User Byte 0, default: 0

FUP not CRC secured message format:

Byte 1: User Byte 2, default: 0

*SGW* (Bit 2)

Byte 8-15: reserved, always 0

SYNC CRC secured message format:

Byte 3: User Byte 0, default: 0

Byte 8-15: reserved, always 0

**[SWS\_CanTSyn\_00017]**⌈

Byte 0: *Type* = 0x20

Byte 1: *CRC*

Byte 8-15: reserved, always 0

**[SWS\_CanTSyn\_00016]**⌈

Byte 0: *Type* = 0x18

SYNC not CRC secured message format:

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 3: reserved (Bit 7 to Bit 3), default: 0

If CanTSynUseExtendedMsgFormat = TRUE:

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

If CanTSynUseExtendedMsgFormat = TRUE:

If CanTSynUseExtendedMsgFormat = TRUE:

**[SWS\_CanTSyn\_00015]**⌈

Byte 0: *Type* = 0x10

17 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

Byte 4-7: *SyncTimeSec* = 32 bit LSB of the 48 bits seconds part of the time

⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20068)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

<span id="page-17-0"></span>⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20068)

For both of them there are variants with and without a CRC field.

Format shall be used as specified in section [7.3.2.1.](#page-17-1)

Format shall be used as specified in section [7.3.2.2.](#page-18-0)

*OVS* = Overflow of seconds (Bit 1 to Bit 0) Byte 4-7: *SyncTimeNSec* = 32 Bit time value in nanoseconds

Offset messages can be multiplexed with the Time Synchronization messages (using

For Classic CAN (CAN 2.0) two different Offset messages are used, OFS and OFNS.

For CAN FD, if CanTSynUseExtendedMsgFormat is TRUE, the content of OFS and OFNS is merged into a single Extended OFS message (variants with and without a

CanTSynUseExtendedMsgFormat shall always be FALSE for CAN 2.0 buses.

If CanTSynUseExtendedMsgFormat is FALSE, then the Normal Offset Message

If CanTSynUseExtendedMsgFormat is TRUE, then the Extended Offset Message

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 3: reserved (Bit 7 to Bit 3), default: 0

If CanTSynUseExtendedMsgFormat = TRUE:

**[SWS\_CanTSyn\_00018]**⌈

Byte 0: *Type* = 0x28

Byte 1: *CRC*

FUP CRC secured message format:

*SGW* (Bit 2)

Byte 8-15: reserved, always 0

**7.3.2 Offset Messages**

the same PDU, etc.).

CRC field exist as well).

⌋(SRS\_StbM\_20068)

⌋(SRS\_StbM\_20068)

⌋(SRS\_StbM\_20068)

**[SWS\_CanTSyn\_00132]**⌈

**[SWS\_CanTSyn\_00130]**⌈

**[SWS\_CanTSyn\_00131]**⌈

**[SWS\_CanTSyn\_00126]**⌈

Byte 0: *Type* = 0x34

<span id="page-17-1"></span>**7.3.2.1 Normal Offset Messages**

Byte 1: User Byte 1, default: 0

OFS not CRC secured message format:

18 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

OFS not CRC secured message format for CAN FD PDUs:

Byte 3: reserved (Bit 7 to Bit 1), default: 0

Byte 3: reserved (Bit 7 to Bit 1), default: 0

Byte 3: User Byte 0, default: 0

Byte 1: User Byte 2, default: 0

*SGW* (Bit 0)

⌋(SRS\_StbM\_20033, SRS\_StbM\_20036)

OFS CRC secured message format:

Byte 3: User Byte 0, default: 0

⌋(SRS\_StbM\_20033, SRS\_StbM\_20036)

OFNS CRC secured message format:

*SGW* (Bit 0)

⌋(SRS\_StbM\_20033, SRS\_StbM\_20036)

<span id="page-18-0"></span>**7.3.2.2 Extended Offset messages**

[**SWS\_CanTSyn\_00111**]⌈

**[SWS\_CanTSyn\_00127]**⌈

Byte 0: *Type* = 0x3C

**[SWS\_CanTSyn\_00128]**⌈

Byte 0: *Type* = 0x44

**[SWS\_CanTSyn\_00129]**⌈

Byte 0: *Type* = 0x4C

Byte 1: *CRC*

Byte 1: *CRC*

⌋(SRS\_StbM\_20033, SRS\_StbM\_20036)

OFNS not CRC secured message format:

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 4-7: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

OFS message is as follows. A separate OFNS message is not required.

Byte 4-7: *OfsTimeSec*= 32 Bit offset time value in seconds

Byte 4-7: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

Byte 4-7: *OfsTimeSec* = 32 Bit offset time value in seconds

19 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

If CanTSynUseExtendedMsgFormat is TRUE, the message layout of the Extended

Byte 0: *Type* = 0x54

[**SWS\_CanTSyn\_00112**]⌈

Byte 0: *Type* = 0x64

Byte 1: *CRC*

Byte 1: User Byte 2, default: 0

*SGW* (Bit 0)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0 Byte 6: reserved, default: 0 Byte 7: reserved, default: 0

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 3: reserved (Bit 7 to Bit 1), default: 0

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 8-11: *OfsTimeSec* = 32 Bit offset time value in seconds

⌋(SRS\_StbM\_20033, SRS\_StbM\_20036, SRS\_StbM\_20068)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 8-11: *OfsTimeSec* = 32 Bit offset time value in seconds

⌋(SRS\_StbM\_20033, SRS\_StbM\_20036, SRS\_StbM\_20068)

Byte 12-15: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

OFS CRC secured message format for CAN FD PDUs:

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 3: reserved (Bit 7 to Bit 1), default: 0

*SGW* (Bit 0)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0 Byte 6: reserved, default: 0 Byte 7: reserved, default: 0

Byte 12-15: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

20 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master. A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base

communication network, being a source for this Time Base.

<span id="page-20-0"></span>**7.4 Acting as Time Master**

and Time Slave for another Time Base.

**Figure 4: Terminology Example**

21 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

**[SWS\_CanTSyn\_00136]**⌈

corresponding Time Domain

**[SWS\_CanTSyn\_00025]**⌈

**[SWS\_CanTSyn\_00026]**⌈

**[SWS\_CanTSyn\_00027]**⌈

**[SWS\_CanTSyn\_00028]**⌈

**[SWS\_CanTSyn\_00029]**⌈

Synchronization messages.

**[SWS\_CanTSyn\_00031]**⌈

⌋(SRS\_StbM\_20035)

Time Base with a SYNC message.

Time Base with a FUP message.

⌋(SRS\_StbM\_20031, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20031, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20031, SRS\_StbM\_20035)

the SYNC / FUP message shall be of type:

CRC\_NOT\_SUPPORTED 0x10

**7.4.1 SYNC and FUP message processing**

<span id="page-21-0"></span>⌋ (SRS\_StbM\_20031)

A master shall transmit SYNC, FUP, OFS and OFNS messages by calling

CanIf\_Transmit with the PduId derived via CanTSynGlobalTimePduRef of the

A Time Master shall start each Time Synchronization sequence for a Synchronized

A Time Master shall finish each Time Synchronization sequence for a Synchronized

Any timeout while waiting for CanTSyn\_TxConfirmation() function resets the

For a Synchronized Time Base a Time Master is using a cyclic transmission of SYNC

state machine to start with a new SYNC transmission again.

messages (according [Figure 5: Master CAN SYNC/FUP\)](#page-44-2) with

cyclicMsgResumeCounter is not running (see [7.4.5\)](#page-24-1).

CanTSynGlobalTimeTxPeriod (**[ECUC\\_CanTSyn\\_00017 :](#page-61-0)** ) if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set and

CanTSynGlobalTimeTxPeriod is unequal to 0 and if the associated

The SYNC and FUP sequence shall not be interrupted, neither by Time

CanTSynGlobalTimeTxCrcSecured SYNC FUP

CRC\_SUPPORTED 0x20 0x28

messages of other Time Domains if the same CAN ID is used for the Time

Synchronization messages of the same Time Domain nor by Time Synchronization

Depending on CanTSynGlobalTimeTxCrcSecured (**[ECUC\\_CanTSyn\\_00015 :](#page-61-1)** )

22 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

SYNC not CRC secured message 0x18

FUP not CRC secured message

SYNC CRC secured message

A transmitter of FUP messages (Time Master) is using as trigger condition for SYNC

Each transmission request of a SYNC message shall be monitored for a transmit

(**[ECUC\\_CanTSyn\\_00020 :](#page-62-0)** ). If the timeout occurs, the transmission request shall be

A Time Master shall start each Time Synchronization sequence for an Offset Time

If CanTSynUseExtendedMsgFormat is FALSE, a Time Master shall finish each Time Synchronization sequence for an Offset Time Base with an OFNS message.

**Note:** If CanTSynUseExtendedMsgFormat is TRUE, OFNS messages are not

Any Timeout while waiting for CanTSyn\_TxConfirmation() function resets the

For an Offset Time Base the Time Master is using a cyclic transmission of OFS messages (CanTSynGlobalTimeTxPeriod (refer **[ECUC\\_CanTSyn\\_00017 :](#page-61-0)** ) if

the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set and CanTSynGlobalTimeTxPeriod is unequal to 0 and if the associated

The OFS and OFNS sequence shall not be interrupted, neither by Time

to FUP that the debounceCounter value reaches 0 as described in [7.4.4.](#page-24-0)

confirmation timeout CanTSynMasterConfirmationTimeout

⌋(SRS\_StbM\_20031, SRS\_StbM\_20036, SRS\_StbM\_20068)

state machine to start with a new OFS transmission again.

cyclicMsgResumeCounter is not running (see [7.4.5\)](#page-24-1).

⌋(SRS\_StbM\_20033, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20031, SRS\_StbM\_20035)

revoked and no FUP message shall be sent. ⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

<span id="page-22-0"></span>**7.4.2 OFS message processing**

⌋(SRS\_StbM\_20031, SRS\_StbM\_20036)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20036)

⌋(SRS\_StbM\_20031, SRS\_StbM\_20036)

**[SWS\_CanTSyn\_00032]**⌈

**[SWS\_CanTSyn\_00033]**⌈

**[SWS\_CanTSyn\_00035]**⌈

**[SWS\_CanTSyn\_00036]**⌈

**[SWS\_CanTSyn\_00037]**⌈

**[SWS\_CanTSyn\_00038]**⌈

**[SWS\_CanTSyn\_00039]**⌈

required.

Base with an OFS message.

23 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

Synchronization messages of the same Time Domain nor by Time Synchronization

AUTOSAR CP Release 4.3.1

message

FUP CRC secured

OFS OFNS

0x3C

0x4C

message

OFNS not CRC secured message

OFNS CRC secured

Not available

OFS not CRC secured message

OFS not CRC secured message

message

message

Each OFS transmission request shall be monitored for a transmit confirmation

the timeout occurs, the transmission request shall be revoked and no OFNS

If CanTSyn\_SetTransmissionMode(Controller, Mode) is called and

If CanTSyn\_SetTransmissionMode(Controller, Mode) is called and

parameter Mode equals CANTSYN\_TX\_OFF, all transmit request from CanTSyn shall

timeout CanTSynMasterConfirmationTimeout (**[ECUC\\_CanTSyn\\_00020 :](#page-62-0)** ). If

OFS CRC secured

OFS CRC secured

messages of other Time Domains if the same CAN ID is used for the Time

to OFNS that the debounceCounter value reaches 0 as described in [7.4.4.](#page-24-0)

A transmitter of OFNS messages (Time Master) is using as trigger condition for OFS

Depending on CanTSynGlobalTimeTxCrcSecured (**[ECUC\\_CanTSyn\\_00015 :](#page-61-1)** )

Synchronization messages.

**[SWS\_CanTSyn\_00040]**⌈

**[SWS\_CanTSyn\_00041]**⌈

**[SWS\_CanTSyn\_00042]**⌈

message shall be sent.

**7.4.3 Transmission mode**

be omitted on this CAN channel.

**[SWS\_CanTSyn\_00043]**⌈

**[SWS\_CanTSyn\_00044]**⌈

<span id="page-23-0"></span>⌋(SRS\_StbM\_20034, SRS\_StbM\_20036)

CAN channel shall be able to be transmitted.

the OFS / OFNS message shall be of type:

CanTSynGlobalTime

CRC\_SUPPORTED 0x44

CRC\_NOT\_SUPPORTED 0x54

CRC\_SUPPORTED 0x64

⌋(SRS\_StbM\_20033, SRS\_StbM\_20036, SRS\_StbM\_20068)

⌋(SRS\_StbM\_20031, SRS\_StbM\_20035, SRS\_StbM\_20036)

TxCrcSecured

CAN CRC\_NOT\_SUPPORTED 0x34

⌋(SRS\_StbM\_20036)

⌋(SRS\_StbM\_20036)

CAN FD (CanTSyn UseExten dedMsgFo rmat = TRUE)

24 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

parameter Mode equals CANTSYN\_TX\_ON, all transmit request from CanTSyn on this

⌋(SRS\_StbM\_20031, SRS\_StbM\_20035, SRS\_StbM\_20036)

debounce time configurable within the CanTSyn module.

The debounce time shall inhibit transmission bursts of a specific CAN PDU. Inhibiting transmission bursts of Timesync messages on a specific CAN bus is not possible if multiple PDUs are used for multiple Time Domains since there is no inter-PDU

If CanTSynGlobalTimeDebounceTime (**[ECUC\\_CanTSyn\\_00045 :](#page-61-2)** ) is greater than 0 for a Time Base, CanTSyn shall always do debouncing for the corresponding

CanTSynGlobalTimeDebounceTime (**[ECUC\\_CanTSyn\\_00045 :](#page-61-2)** ) represents the debounce value of a PDU specific debounceCounter that shall be started after the Timesync PDU has been sent. CanTSyn shall decrement the debounceCounter value on each invocation of CanTSyn\_MainFunction(), if no Timesync PDU is

A new Timesync PDU shall only be sent if the corresponding debounceCounter

CanTSyn\_MainFunction() call but the start of the counter takes place when the

CanTSyn\_MainFunction() call or in the transmit confirmation callback function)

In addition to the cyclic Timesync message transmission, an immediate message

Depending on configuration, the CanTSyn module checks on each

transmission for each Time Base, where a Master Port belongs to.

CanTSyn\_MainFunction() call the necessity for a Timesync message

CanTSynGlobalTimeDebounceTime. The extension of the debounce time shall be

**Note:** Since the decrement of the debounceCounter takes place in the

Timesync PDU has been sent (either in the subsequent

the effective debounce time will be equal or larger than

<span id="page-24-1"></span>limited to the value of CanTSynMainFunctionPeriod.

**7.4.5 Immediate Time Synchronization**

transmission might be required.

**[SWS\_CanTSyn\_00117]**⌈

Timesync PDUs as described below, otherwise CanTSyn shall not do any

<span id="page-24-0"></span>**7.4.4 Debounce Time**

**[SWS\_CanTSyn\_00123]**⌈

debouncing.

transmitted.

⌋(SRS\_StbM\_20031)

⌋(SRS\_StbM\_20031)

⌋(SRS\_StbM\_20031)

**[SWS\_CanTSyn\_00125]**⌈

has a value equal or less than 0.

**[SWS\_CanTSyn\_00124]**⌈

25 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

If CanTSynImmediateTimeSync (**[ECUC\\_CanTSyn\\_00043 :](#page-62-1)** ) is set to TRUE for a Time Base, CanTSyn shall check on each CanTSyn\_MainFunction() call by

calling StbM\_GetTimeBaseUpdateCounter(), if the timeBaseUpdateCounter

If CanTSynImmediateTimeSync (**[ECUC\\_CanTSyn\\_00043 :](#page-62-1)** ) is set to TRUE and

GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set, CanTSyn shall trigger an immediate transmission of Time Synchronization messages for the corresponding

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus() or

**Note:** The debounceTimer as described in [7.4.4](#page-24-0) shall always be considered.

If CanTSynImmediateTimeSync (**[ECUC\\_CanTSyn\\_00043 :](#page-62-1)** ) is set to TRUE,

CanTSynCyclicMsgResumeTime (**[ECUC\\_CanTSyn\\_00044 :](#page-60-1)** ) represents the timeout value of a cyclicMsgResumeCounter that shall be started when either a SYNC or OFS message has been sent immediately, asynchronous to the cyclic

decremented on each invocation of CanTSyn\_MainFunction(), if no Timesync

If the cyclicMsgResumeCounter has reached a value equal or less than zero, CanTSyn shall resume cyclic Timesync message transmission by sending either a

If the cyclicMsgResumeCounter is started CanTSyn shall stop cyclic Timesync

cyclicMsgResumeCounter and CanTSynCyclicMsgResumeTime

Timesync message transmission. cyclicMsgResumeCounter shall be

the timeBaseUpdateCounter of a Time Base has changed and the

of the corresponding Time Base has changed.

(**[ECUC\\_CanTSyn\\_00044 :](#page-60-1)** ) shall be considered.

⌋(SRS\_StbM\_20031)

⌋(SRS\_StbM\_20031)

StbM\_GetCurrentTime().

**[SWS\_CanTSyn\_00119]**⌈

**[SWS\_CanTSyn\_00120]**⌈

PDU is transmitted asynchronously.

⌋(SRS\_StbM\_20031)

⌋(SRS\_StbM\_20031)

**[SWS\_CanTSyn\_00121]**⌈

SYNC or OFS message. ⌋(SRS\_StbM\_20031)

**[SWS\_CanTSyn\_00122]**⌈

message transmission. ⌋(SRS\_StbM\_20031)

Time Base.

**[SWS\_CanTSyn\_00118]**⌈

26 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-26-0"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

step).

**7.4.6.1 Global Time Calculation**

1. On transmission of SYNC message

<span id="page-26-1"></span>**[SWS\_CanTSyn\_00045]**⌈

call)

⌋(SRS\_StbM\_20035)

calculated (T0 + T4).

⌋(SRS\_StbM\_20036)

**7.4.6.2 OVS Calculation**

**[SWS\_CanTSyn\_00047]**⌈

**[SWS\_CanTSyn\_00046]**⌈

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd

The transmitter of a Synchronized Time Base (Time Master) shall perform the

and write second portion of T0 to *SyncTimeSec*

delay via StbM\_GetCurrentTimeDiff()

a. Write second portion of T4 (T4 >= 1s) to *OVS* b. Write nanosecond portion of T4 to *SyncTimeNSec*

1. Retrieve current Offset Time via StbM\_GetOffset() 2. Write second portion of the Offset Time to *OfsTimeSec*

**Note:** OFS and OFNS messages shall not be time stamped.

3. Write nanosecond portion of the Offset Time to *OfsTimeNSec*

a. Get Synchronized Time Base value T0 via StbM\_GetCurrentTime()

a. Retrieve time difference T0diff (calculated with T0raw) of the transmission

b. Get raw time T0raw for time measurement of transmission delay via

2. On SYNC message TX confirmation (or inside the subsequent MainFunction

b. Calculate T4 for FUP message as T4 = (T0ns + T0diff) with T0ns as

With these steps, the Synchronized Time Base value at the transmitter side has been

The transmitter of an Offset Time Base (Time Master) shall perform the following

following steps to distribute the Synchronized Time Base exactly:

StbM\_GetCurrentTimeRaw()

nanosecond portion of T0

3. On transmission of FUP message

steps to distribute the Offset Time Base exactly:

27 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*OVS* shall be set within FUP messages if the transmitter detects a nanosecond overflow greater than the defined range of StbM\_TimeStampType.nanoseconds

**[\[SWS\\_CanTSyn\\_00045\]](#page-26-1)** whereas the left over part of seconds which does not fit into

The *SGW* value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the STBM\_SYNC\_TO\_GATEWAY bit within timeBaseStatus is not set the *SGW* value shall be *SyncToGTM*. Otherwise the

A Sequence Counter (*SC*) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 continuously on every transmission request

The Sequence Counter (*SC*) value for a FUP message shall be set to the *SC* value of the corresponding SYNC message. The *SC* value for an OFNS message shall be

The function Crc\_CalculateCRC8H2F() as defined in [\[5\]](#page-6-5) shall be used to

The DataID shall be calculated as DataID = DataIDList[*SC*], where

**[ECUC\\_CanTSyn\\_00026 : ECUC\\_CanTSyn\\_00041 :](#page-56-1)** ) is given by configuration for

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

DataIDList (**[ECUC\\_CanTSyn\\_00024 : ECUC\\_CanTSyn\\_00025 :](#page-52-1)** 

of a SYNC or OFS message. It shall wrap around at 15 to 0 again. ⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20036)

set to the *SC* value of the corresponding OFS message. ⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20036)

⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20036)

⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20036)

of data elements of Time Synchronization messages.

StbM\_TimeStampType.nanoseconds shall be written to *OVS*.

⌋(SRS\_StbM\_20035)

**7.4.6.3 SGW Calculation**

**[SWS\_CanTSyn\_00030]**⌈

**[SWS\_CanTSyn\_00048]**⌈

**[SWS\_CanTSyn\_00049]**⌈

**7.4.6.5 CRC Calculation**

**[SWS\_CanTSyn\_00050]**⌈

**[SWS\_CanTSyn\_00054]**⌈

**[SWS\_CanTSyn\_00055]**⌈

each message *Type*.

calculate the *CRC* if configured.

*SGW* value shall be set to *SyncToSubDomain*.

⌋(SRS\_StbM\_20035, SRS\_StbM\_20036)

**7.4.6.4 Sequence Counter Calculation**

28 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

If CanTSynUseExtendedMsgFormat is FALSE, the *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 7* and DataID, where Byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.

If CanTSynUseExtendedMsgFormat is TRUE, the *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 15* and DataID for Extended

⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20036, SRS\_StbM\_20068)

For each transmission of a Time Synchronization message the CanTSyn module

4. Copy all data to the appropriate position within the related message

in ascending order, and DataID last.

shall assemble the message as follows:

2. Calculate *SGW* (FUP, OFNS and Extended OFS)

⌋(SRS\_StbM\_20033, SRS\_StbM\_20035, SRS\_StbM\_20036)

5. Calculate *CRC* (configuration dependent)

1. Calculate *OVS* (FUP only)

**7.4.6.6 Message Assembling**

**[SWS\_CanTSyn\_00056]**⌈

3. Calculate *SC*

Timesync message formats, where Byte 2 is applied first, followed by the other bytes

29 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-29-1"></span>A Time Slave is an entity, which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this Time Base.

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

<span id="page-29-0"></span>**7.5 Acting as Time Slave**

**[SWS\_CanTSyn\_00057]**⌈

**[SWS\_CanTSyn\_00058]**⌈

**[SWS\_CanTSyn\_00059]**⌈

[**SWS\_CanTSyn\_00109**]⌈

**[SWS\_CanTSyn\_00060]**⌈

**[SWS\_CanTSyn\_00061]**⌈

**[SWS\_CanTSyn\_00062]**⌈

⌋(SRS\_StbM\_20035)

⌋(SRS\_StbM\_20035)

**7.5.1 SYNC and FUP message processing**

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

30 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

The CanTSyn shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and *Type* equal to 0x18 or 0x28 if

The CanTSyn shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and *Type* equal to 0x18 or a FUP message with an identical sequence counter to the value of the corresponding SYNC

For each configured Time Slave (CanTSynGlobalTimeSlave) the CanTSyn

CanTSynGlobalTimeFollowUpTimeout (**[ECUC\\_CanTSyn\\_00006 :](#page-65-1)** ) between the SYNC and its FUP message. If the *reception timeout* occurs the sequence shall

**Note:** The general timeout monitoring for the Time Base update is located in the

For valid FUP messages a new Global Time value shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime() (according to [Figure 6: Slave](#page-45-1)

On an invocation of StbM\_BusSetGlobalTime() the parameter PathDelay of the

The CanTSyn shall only accept an OFS message with *Type* equal to 0x44 or 0x64

The CanTSyn shall only accept an OFS message with *Type* equal to 0x34 or 0x54

and a correct *CRC* value if CanTSynRxCrcValidated is configured to

if CanTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

message and *Type* equal to 0x28 and a correct *CRC* value if CanTSynRxCrcValidated is configured to CRC\_OPTIONAL.

[**SWS\_CanTSyn\_00110**]⌈

**[SWS\_CanTSyn\_00063]**⌈

**[SWS\_CanTSyn\_00064]**⌈

**[SWS\_CanTSyn\_00115]**⌈

**[SWS\_CanTSyn\_00065]**⌈

**[SWS\_CanTSyn\_00066]**⌈

**[SWS\_CanTSyn\_00067]**⌈

⌋(SRS\_StbM\_20036)

⌋(SRS\_StbM\_20036)

CRC\_VALIDATED.

<span id="page-30-0"></span>⌋(SRS\_StbM\_20057)

[CAN SYNC/FUP\)](#page-45-1).

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

module shall observe the *reception timeout*

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

StbM and not in the Timesync modules.

⌋(SRS\_StbM\_20032, SRS\_StbM\_20034)

measureDataPtr structure shall be set to 0.

**7.5.2 OFS and OFNS message processing**

⌋(SRS\_StbM\_20034, SRS\_StbM\_20036)

be reset (i.e. waiting for a new SYNC message).

31 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

The CanTSyn shall only accept an OFS message with *Type* equal to 0x34, 0x44,

0x54 or 0x64 if CanTSynRxCrcValidated is configured to CRC\_IGNORED.

The CanTSyn shall only accept an OFS message with *Type* equal to 0x34 or 0x54 or an OFS message with *Type* equal to 0x44 or 0x64 and a correct CRC value if

The CanTSyn shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and *Type* equal to 0x4C

The CanTSyn shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and *Type* equal to 0x3C if

The CanTSyn shall only accept an OFNS message with an identical Sequence

The CanTSyn shall only accept an OFNS message with an identical Sequence

an OFNS message with an identical Sequence Counter to the value of the

configured Time Slave (CanTSynGlobalTimeSlave) the *reception timeout*

CanTSynRxCrcValidated is configured to CRC\_OPTIONAL.

⌋(SRS\_StbM\_20034, SRS\_StbM\_20036, SRS\_StbM\_20068)

CanTSyn shall calculate a new Offset Time value (according to

Counter to the value of the corresponding OFS message and *Type* equal to 0x3C or

Counter to the value of the corresponding OFS message and *Type* equal to 0x3C or

If CanTSynUseExtendedMsgFormat is FALSE, the CanTSyn shall observe for each

CanTSynGlobalTimeFollowUpTimeout (**[ECUC\\_CanTSyn\\_00006 :](#page-65-1)** ) between the OFS and its OFNS message. If the *reception timeout* occurs the sequence shall

**Note:** The general timeout monitoring for the Time Base update is located in the

corresponding OFS message and *Type* equal to 0x4C and a correct CRC value if

and a correct *CRC* value if CanTSynRxCrcValidated is configured to

CanTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

0x4C if CanTSynRxCrcValidated is configured to CRC\_IGNORED.

CanTSynRxCrcValidated is configured to CRC\_OPTIONAL.

[**SWS\_CanTSyn\_00113**]⌈

**[SWS\_CanTSyn\_00068]**⌈

**[SWS\_CanTSyn\_00069]**⌈

**[SWS\_CanTSyn\_00070]**⌈

[**SWS\_CanTSyn\_00114**]⌈

**[SWS\_CanTSyn\_00071]**⌈

**[SWS\_CanTSyn\_00072]**⌈

⌋(SRS\_StbM\_20036)

⌋(SRS\_StbM\_20036)

CRC\_VALIDATED.

⌋(SRS\_StbM\_20034, SRS\_StbM\_20036)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20036)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20036)

be reset (i.e. waiting for a new OFS message).

StbM and not in the Timesync modules.

32 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

For valid OFNS messages and if CanTSynUseExtendedMsgFormat is FALSE, the

**[\[SWS\\_CanTSyn\\_00074\]](#page-32-1)**) and forward it to the StbM module via

⌋(SRS\_StbM\_20032, SRS\_StbM\_20034, SRS\_StbM\_20068)

If CanTSynUseExtendedMsgFormat is TRUE, the CanTSyn shall calculate a new Offset Time value (according to **[\[SWS\\_CanTSyn\\_00074\]](#page-32-1)**) after receiving a valid OFS

On an invocation of StbM\_BusSetGlobalTime() the parameter PathDelay of the

**7.5.3 Validation and Disassembling of Time Synchronization Messages**

This chapter describes the workflow, how the items of a Time Synchronization message will be validated (1st step) and how the message will be disassembled (2nd

The receiver of a Synchronized Time Base shall perform the following steps to

1. On SYNC message RX indication, which delivers Synchronized Time Base part T0, retrieve Local Time stamp T2raw via StbM\_GetCurrentTimeRaw()

2. On FUP message reception (either in RX indication or in the subsequent

MainFunction invocation), which delivers Synchronized Time Base part T4 = (*OVS* + *SyncTimeNSec*), retrieve the time difference between current Local Time stamp T3raw and time stamp of the previously received Synchronized Time Base T2raw via StbM\_GetCurrentTimeDiff(), which delivers T3diff =

3. Calculate Global Time Base to update the Time Slave's Local Time Base as:

**Note:** The calculation in step 3 shall happen as close as possible to taking the time

The receiver of an Offset Time Base shall perform the following steps to assemble

message and forward the new Offset Time value to the StbM module via

StbM\_BusSetGlobalTime().

StbM\_BusSetGlobalTime().

**7.5.3.1 Global Time Calculation**

**[SWS\_CanTSyn\_00073]**⌈

(T3raw - T2raw)

⌋(SRS\_StbM\_20035)

<span id="page-32-1"></span>**[SWS\_CanTSyn\_00074]**⌈

stamp T3raw

the Offset Time:

measureDataPtr structure shall be set to 0.

retrieve the Synchronized Time Base exactly:

GlobalTimeBase = T3diff + (T0 + T4).

**[SWS\_CanTSyn\_00116]**⌈

<span id="page-32-0"></span>⌋(SRS\_StbM\_20057)

step).

33 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

1. Get second portion of the Offset Time out of *OfsTimeSec*

**Note:** OFS and OFNS messages are not time stamped.

portion of the received Synchronized Time Base.

⌋(SRS\_StbM\_20032, SRS\_StbM\_20034)

**7.5.3.4 Sequence Counter Validation**

received FUP message shall be ignored. ⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

⌋(SRS\_StbM\_20036)

**7.5.3.2 OVS Consideration**

**[SWS\_CanTSyn\_00075]**⌈

**7.5.3.3 SGW Calculation**

**[SWS\_CanTSyn\_00133]**⌈

**[SWS\_CanTSyn\_00076]**⌈

**[SWS\_CanTSyn\_00077]**⌈

<span id="page-33-0"></span>**[SWS\_CanTSyn\_00078]**⌈

<span id="page-33-1"></span>**[SWS\_CanTSyn\_00079]**⌈

discarded.

shall be set to FALSE.

⌋(SRS\_StbM\_20035)

2. Get nanosecond portion of the Offset Time out of *OfsTimeNSec*

*OVS* (FUP only) shall be considered on the receiver side to retrieve the second

If the *SGW* value (FUP, OFNS and Extended OFS) is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Otherwise, it

The Sequence Counter of each SYNC message must match to the Sequence Counter of the next incoming FUP message of the same Time Domain. Otherwise, the contents of the already received SYNC message shall be discarded and the

The Sequence Counter Jump Width between two consecutive SYNC or two

Otherwise, a Time Slave shall ignore the respective SYNC / OFS message.

consecutive OFS messages of the same Time Domain shall be greater than 0 and smaller than or equal to CanTSynGlobalTimeSequenceCounterJumpWidth.

The CanTSynGlobalTimeSequenceCounterJumpWidth value 0 is not allowed.

⌋(SRS\_StbM\_20034, SRS\_StbM\_20036, SRS\_StbM\_20068)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035, SRS\_StbM\_20036)

If CanTSynUseExtendedMsgFormat is FALSE, the Sequence Counter of each OFS message must match to the Sequence Counter of the next incoming OFNS message of the same Time Domain. If the *SC*s do not match, the received OFNS message shall be ignored and the contents of the already received OFS message shall be

34 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

At Startup or if a Time Base update timeout has been detected (TIMEOUT bit set in Time Base synchronization status timeBaseStatus), a Time Slave shall not check the Sequence Counter of the 1st received SYNC (or OFS) message per Time Domain

**Note:** There are scenarios when it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time

)synchronization. In case of a timeout the error has been detected already by the timeout monitoring, there is no benefit in generating a subsequent error by the jump

The function Crc\_CalculateCRC8H2F() as defined in [\[5\]](#page-6-5) shall be used to validate

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

If CanTSynUseExtendedMsgFormat is FALSE, the *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 7* and DataID, where Byte 2 is applied first, followed by the other Bytes in ascending order, and DataID last.

If CanTSynUseExtendedMsgFormat is TRUE, the *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 15* and DataID for Extended

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035, SRS\_StbM\_20036, SRS\_StbM\_20068)

For each received Time Synchronization message the CanTSyn shall validate the

1. *Type* matches depending on the CanTSynRxCrcValidated parameter 2. *SC* value is within the accepted range (refer to **[\[SWS\\_CanTSyn\\_00078\]](#page-33-0)** and

3. *D* matches to the defined Time Domain range for each *Type*

Timesync message formats, where Byte 2 is applied first, followed by the other bytes

The DataID shall be calculated as DataID = DataIDList[*SC*], where

against the defined Sequence Counter Jump Width.

width check.

**7.5.3.5 CRC Validation**

**[SWS\_CanTSyn\_00080]**⌈

**[SWS\_CanTSyn\_00084]**⌈

**[SWS\_CanTSyn\_00085]**⌈

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035)

in ascending order, and DataID last.

**7.5.3.6 Message Disassembling**

message as follows (all conditions must match):

**[\[SWS\\_CanTSyn\\_00079\]](#page-33-1)**)

<span id="page-34-0"></span>**[SWS\_CanTSyn\_00086]**⌈

of data elements of time synchronization messages.

the *CRC* if configured.

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035, SRS\_StbM\_20036)

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035, SRS\_StbM\_20036)

DataIDList is given by configuration for each message *Type*.

Master) or after a message timeout to allow for Sequence Counter (re-

35 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

4. *D* matches to one of the configured Time Domains (given by parameter

5. *SyncTimeNSec* (FUP / OFNS / Extended OFS only) matches the defined

For each received Time Synchronization message the CanTSyn shall disassemble

the message after successful validation (refer to **[\[SWS\\_CanTSyn\\_00086\]](#page-34-0)**).

CanTSynGlobalTimeDomainId)

⌋(SRS\_StbM\_20035, SRS\_StbM\_20036)

**[SWS\_CanTSyn\_00087]**⌈

CanTSynRxCrcValidated parameter

range of StbM\_TimeStampType.nanoseconds. 6. *CRC* (including DataID) matches depending on the

⌋(SRS\_StbM\_20034, SRS\_StbM\_20035, SRS\_StbM\_20036)

36 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-36-0"></span>**7.6 Error Classification**

**[SWS\_CanTSyn\_00088]**⌈

<span id="page-36-1"></span>**7.6.1 Development Errors**

CanTSynDevErrorDetect).

CanTSyn shall use the following errors:

**[SWS\_CanTSyn\_00089]**⌈

<span id="page-36-2"></span>⌋(SRS\_BSW\_00385)

**7.6.2 Runtime Errors**

**7.6.3 Transient Faults**

<span id="page-36-3"></span>No Runtime Errors defined.

<span id="page-36-4"></span>No Transient Faults defined.

**7.6.4 Production Errors**

No Production Errors defined.

state but shall simply report the error event. ⌋(SRS\_StbM\_20034, SRS\_BSW\_00323)

This chapter lists and classifies all errors that can be detected by this software module. Each error is classified to relevance (development / production) and the related error code (unique label for the error). For development errors this table also

On errors and exceptions, the CanTSyn module shall not modify its current module

The detection of development errors is configurable (see section [10.2,](#page-47-0)

*Type or error Related error code Value* 

API service called with wrong PDU or SDU CANTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state CANTSYN\_E\_UNINIT 0x02 A pointer is NULL CANTSYN\_E\_NULL\_POINTER 0x03 CanTSyn initialization failed CANTSYN\_E\_INIT\_FAILED 0x04 API called with invalid parameter CANTSYN\_E\_PARAM 0x05 Invalid Controller index CANTSYN\_E\_INV\_CTRL\_IDX 0x06

specifies the unique values, which correspond to the error codes.

37 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

*[hex]*

<span id="page-37-0"></span>**7.6.5 Extended Production Errors**

No Extended Production Errors defined.

38 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-38-0"></span>**8 API specification**

In this section all types included from the following files are listed:

StbM\_SynchronizedTimeBaseType

StbM\_TimeBaseStatusType StbM\_TimeStampRawType StbM\_TimeStampType StbM\_UserDataType

Std\_VersionInfoType

*Element:* void implementation

**8.1.2.2 CanTSyn\_TransmissionModeType**

*Name:* CanTSyn\_TransmissionModeType

*Range:* CANTSYN\_TX\_OFF -- Transmission Disabled

Time Synchronization over CAN.

**8.1.1 Imported types**

**[SWS\_CanTSyn\_00090]** ⌈ *Module Imported Type* ComStack\_Types PduIdType

PduInfoType

StbM StbM\_MeasurementType

Std\_Types Std\_ReturnType

**8.1.2.1 CanTSyn\_ConfigType**

*Name:* CanTSyn\_ConfigType

<span id="page-38-3"></span>⌋ (SRS\_StbM\_20035)

**8.1.2 Type definitions**

**[SWS\_CanTSyn\_00091]** ⌈

⌋ (SRS\_StbM\_20035)

**[SWS\_CanTSyn\_00092]** ⌈

*Type:* Enumeration

*Type:* Structure

<span id="page-38-2"></span><span id="page-38-1"></span>**8.1 API**

39 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CANTSYN\_TX\_ON -- Transmission Enabled

specific

*Description:* This is the base type for the configuration of the Time Synchronization over CAN.

--

A pointer to an instance of this structure will be used in the initialization of the

The content of this structure is defined in chapter 10 Configuration specification.

*Description:* Handles the enabling and disabling of the transmission mode

*Parameters (in):* configPtr Pointer to selected configuration structure

*Description:* This function initializes the Time Synchronization over CAN.

const CanTSyn\_ConfigType\* configPtr

CANTSYN\_E\_INIT\_FAILED is reported as specified in [reference to SWS BSW

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

<span id="page-39-0"></span>⌋ (SRS\_StbM\_20035)

**8.1.3.1 CanTSyn\_Init**

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20035)

General] by SWS\_BSW\_00050.

**8.1.3.2 CanTSyn\_GetVersionInfo**

*Service name:* CanTSyn\_GetVersionInfo

None

**8.1.3.3 CanTSyn\_SetTransmissionMode**

*Service name:* CanTSyn\_SetTransmissionMode

)

*Syntax:* void CanTSyn\_GetVersionInfo(

*Description:* Returns the version information of this module.

*Syntax:* void CanTSyn\_SetTransmissionMode(

See section [7.2.1](#page-14-3) for details.

**[SWS\_CanTSyn\_00094]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Return value:* None

⌋ (SRS\_StbM\_20035)

**[SWS\_CanTSyn\_00095]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.1.3 Function definitions**

**[SWS\_CanTSyn\_00093]** ⌈ *Service name:* CanTSyn\_Init

*Syntax:* void CanTSyn\_Init(

None

)

40 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

uint8 CtrlIdx,

)

None

 Invalid Mode (CANTSYN\_E\_PARAM) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

*Service ID[hex]:* 0x03

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20035)

**[SWS\_CanTSyn\_00134]**⌈

<span id="page-40-0"></span>**8.1.4 Call-back notifications**

**8.1.4.1 CanTSyn\_RxIndication**

*Service name:* CanTSyn\_RxIndication

)

None

*Syntax:* void CanTSyn\_RxIndication(

**[SWS\_CanTSyn\_00096]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20035)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

CanTSyn\_TransmissionModeType Mode

CANTSYN\_TX\_ON

CtrlIdx Index of the CAN channel Mode CANTSYN\_TX\_OFF

*Description:* This API is used to turn on and off the TX capabilities of the CanTSyn.

The function CanTSyn\_SetTransmissionMode() shall inform the DET, if

and if function call has failed because of the following reasons: Invalid CtrlIdx (CANTSYN\_E\_INV\_CTRL\_IDX)

callback functions shall be provided in the file *CanTSyn\_Cbk.h*.

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

development error detection is enabled (CanTSynDevErrorDetect is set to TRUE)

This is a list of functions provided for other modules. The function prototypes of the

41 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*Description:* Indication of a received PDU from a lower layer communication interface module.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

**Note:** The callback function CanTSyn\_RxIndication() called by the CAN

The callback function CanTSyn\_RxIndication() shall inform the DET, if

and if function call has failed because of the following reasons: Invalid PDU ID (CANTSYN\_E\_INVALID\_PDUID) PduInfoPtr or SduDataPtr equals NULL\_PTR

re-entrant for multiple CAN controller usage.

The CanTSyn module is initialized correctly.

*Syntax:* void CanTSyn\_TxConfirmation(

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

Interface and implemented by the CanTSyn module.

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

E\_NOT\_OK: Transmission of the PDU failed.

indication event of the CAN Driver.

(CANTSYN\_E\_NULL\_POINTER) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**Caveats** of CanTSyn\_RxIndication():

**[SWS\_CanTSyn\_00097]**⌈

interrupt mode.

**[SWS\_CanTSyn\_00099]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20035)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

**8.1.4.2 CanTSyn\_TxConfirmation**

*Service name:* CanTSyn\_TxConfirmation

)

None

Interface and implemented by the CanTSyn module. It is called in case of a receive

development error detection is enabled (CanTSynDevErrorDetect is set to TRUE)

 Until this service returns, the CAN Interface will not access canSduPtr. The canSduPtr is only valid and can be used by upper layers until the indication returns. The CAN Interface guarantees that the number of configured bytes for this CanTSynRxPduId is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use

42 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

**Note:** The callback function CanTSyn\_TxConfirmation() is called by the CAN

*Description:* The lower layer communication interface module confirms the transmission of a

The callback function CanTSyn\_TxConfirmation() shall inform the DET, if

and if the function call has failed because of the following reason:

parameter CanTSynGlobalTimeMasterConfirmationHandleId

development error detection is enabled (CanTSynDevErrorDetect is set to TRUE)

Invalid PDU ID (CANTSYN\_E\_INVALID\_PDUID), i.e., a PDU ID not configured by

 The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use

**[SWS\_CanTSyn\_00100]**⌈

usage.

reentrant.

interrupt mode.

<span id="page-42-0"></span>**8.1.5 Scheduled functions**

**8.1.5.1 CanTSyn\_MainFunction**

*Service name:* CanTSyn\_MainFunction

)

None

*Syntax:* void CanTSyn\_MainFunction( void

**[SWS\_CanTSyn\_00102]** ⌈

*Service ID[hex]:* 0x06

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20035)

⌋(SRS\_StbM\_20035)

**[SWS\_CanTSyn\_00103]**⌈

**[ECUC\\_CanTSyn\\_00019 :](#page-49-1)** ).

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**Caveats** of CanTSyn\_TxConfirmation():

The CanTSyn module is initialized correctly.

43 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

The frequency of invocations of CanTSyn\_MainFunction() is determined by the

*Description:* Main function for cyclic call / resp. Timesync message transmission

configuration parameter CanTSynMainFunctionPeriod (refer to

<span id="page-43-0"></span>**8.1.6 Expected Interfaces**

**8.1.6.1 Mandatory Interfaces**

**[SWS\_CanTSyn\_00105]** ⌈

⌋ (SRS\_StbM\_20035)

the module.

**8.1.6.2 Optional Interfaces**

**[SWS\_CanTSyn\_00106]** ⌈

⌋ (SRS\_StbM\_20035)

*API function Description*

*API function Description*

of the module.

In this section, all interfaces required by other modules are listed.

Time Base.

CanIf\_Transmit Requests transmission of a PDU.

Det\_ReportError Service to report development errors.

This section defines all interfaces that are required to fulfill a mandatory functionality

StbM\_GetCurrentTimeDiff Returns time difference of the nanoseconds part of the Virtual Local

StbM\_GetCurrentTimeRaw Returns nanosecond part of the Virtual Local Time of the referenced

This section defines all interfaces that are required to fulfill an optional functionality of

Crc\_CalculateCRC8H2F This service makes a CRC8 calculation with the Polynomial 0x2F

StbM\_BusSetGlobalTime Allows the Time Base Provider Modules to forward a new Global

StbM\_GetCurrentTime Returns a time value (Local Time Base derived from Global Time Base) in standard format. StbM\_GetOffset Allows the Timesync Modules to get the current Offset Time and

StbM\_GetTimeBaseStatus Returns the detailed status of the Time Base. For Offset Time

StbM\_GetTimeBaseUpdateCounter Allows the Timesync Modules to detect, whether a Time Base

<Bus>TSyn\_MainFunction() cycle.

on Crc\_Length

User Data.

parameter givenTimeStamp.

Time of the referenced Time Base minus the time given by the

Time value to the StbM, which has been received from a bus.

Bases the status of the Offset Time Base itself and the status of

the underlying Synchronized Time Base is returned.

should be transmitted immediately in the subsequent

44 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CanTSyn\_MainFunction()

CanIf\_Transmit(SYNC)

CanTSyn\_TxConfirmation(SYNC)

givenTimeStamp = T0raw

T0diff = \*timeStampDiffPtr

OVS = second portion of T4

CanTSyn\_MainFunction()

SyncTimeNSec = nanosecond portion of T4

CanIf\_Transmit(FUP)

T4 = T0ns + T0diff

[T4 >= 1s]:

T0raw

<span id="page-44-0"></span>**9 Sequence diagrams**

StbM\_GetCurrentTime(Std\_ReturnType,

StbM\_SynchronizedTimeBaseType, StbM\_TimeStampRawType\*)

StbM\_GetCurrentTimeDiff(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

<span id="page-44-2"></span>**Figure 5: Master CAN SYNC/FUP**

StbM\_TimeStampRawType, StbM\_TimeStampRawType\*)

StbM\_UserDataType\*)

StbM\_SynchronizedTimeBaseType, StbM\_TimeStampType\*,

«module» StbM

<span id="page-44-1"></span>**9.1 StbM\_GetCurrentTime <Master CAN SYNC/FUP>**

StbM\_GetCurrentTimeRaw(Std\_ReturnType, SyncTimeSec = T0

«module» CanTSyn

45 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» CanIf

StbM\_GetCurrentTimeRaw(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_TimeStampRawType\*)

<span id="page-45-0"></span>**9.2 StbM\_BusSetGlobalTime <Slave CAN SYNC/FUP>**

CanTSync\_RxIndication(SYNC)

CanTSyn\_RxIndication(FUP)

<span id="page-45-1"></span>**Figure 6: Slave CAN SYNC/FUP**

«module» CanIf

«module» CanTSyn

T 0

T2raw

T 4

StbM\_GetCurrentTimeDiff(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

\*timeStampPtr = T3diff + (T0+T4)

StbM\_TimeStampType\*, const StbM\_UserDataType\*, const

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const

T3diff = \*timeStampPtr

StbM\_MeasurementType\*)

StbM\_TimeStampRawType, StbM\_TimeStampRawType\*)

46 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» StbM

<span id="page-46-0"></span>**10 Configuration specification**

Synchronization over CAN.

*SWS\_BSWGeneral*.

**10.1How to read this chapter**

<span id="page-46-1"></span>CAN.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-46-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-47-0) specifies the structure (containers) and the parameters of the Time

Section [10.2.16](#page-68-0) specifies published information of the Time Synchronization over

For details, refer to the chapter 10.1 "Introduction to configuration specification" in

intend to leave section [10.1](#page-46-1) in the specification to guarantee comprehension.

47 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<span id="page-47-0"></span>**10.2Containers and configuration parameters**

<span id="page-47-1"></span>chapters [7](#page-14-0) and [8.](#page-38-0)

**10.2.1 Variants**

**[SWS\_CanTSyn\_00108]**⌈

⌋(SRS\_StbM\_20038)

**10.2.2 CanTSyn**

*Included Containers* 

Time Slave and Time Gateway.

*Module Name CanTSyn*

*Post-Build Variant Support* true

CanTSynGlobalTimeDomain 1..\*

*SWS Item* **ECUC\_CanTSyn\_00001 :** 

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

<span id="page-47-2"></span>selectable configuration sets), but not post-build loadable configuration.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

48 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CanTSynDevErrorDetect : EcucBooleanParamDef

CanTSynGlobalTimeDomain : EcucParamConfContainerDef

CanTSynMainFunctionPeriod : EcucFloatParamDef

CanTSynVersionInfoApi : EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = \*

+container

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 0

max = INF

*Description* This container holds the general parameters of the CAN-specific Synchronized Time-base Manager

*Description* Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

CanTSyn :EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGeneral : EcucParamConfContainerDef

+container

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-48-0"></span>**10.2.3 CanTSynGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00003 :** 

*SWS Item* **ECUC\_CanTSyn\_00002 :**  *Name* CanTSynDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* CanTSynGeneral

*Parent Container* CanTSynGeneral

49 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*Link time* -- *Post-build time* --

(CanTSyn\_GetVersionInfo). True: version information API activated False:

This represents the existence of a global time domain on CAN. The CanTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of domains and sub-domains.

If the CanTSyn exists it is assumed that at least one global time domain

*SWS Item* **ECUC\_CanTSyn\_00019 :**  *Name* CanTSynMainFunctionPeriod

*SWS Item* **ECUC\_CanTSyn\_00023 :**  *Name* CanTSynVersionInfoApi *Parent Container* CanTSynGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Activate/Deactivate the version information API

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-49-1"></span>*Link time* -- *Post-build time* --

version information API deactivated.

*Link time* -- *Post-build time* --

*Description* Schedule period of the main function CanTSyn\_MainFunction. Unit: [s].

*Parent Container* CanTSynGeneral

*Type* EcucFloatParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 31 *Default value* --

*Description* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-49-0"></span>**10.2.4 CanTSynGlobalTimeDomain**

*SWS Item* **ECUC\_CanTSyn\_00004 :**  *Container Name* CanTSynGlobalTimeDomain

*SWS Item* **ECUC\_CanTSyn\_00005 :**  *Name* CanTSynGlobalTimeDomainId *Parent Container* CanTSynGlobalTimeDomain *Description* The global time domain ID.

*Type* EcucIntegerParamDef

exists.

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

50 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

true: use 16 byte Timesync message formats (for CAN FD only).

The DataIDList for FUP messages ensures the identification of data elements due to CRC calculation

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may not exist on the

The DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation

The DataIDList for OFS messages ensures the identification of data elements due to CRC calculation

Configuration of a global time slave. Each global time domain is required to have at least one time slave. The configured ECU may or may not represent a time slave.

identification of data elements due to CRC calculation

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

CanTSynGlobalTimeFupDataIDList 0..1

CanTSynGlobalTimeMaster 0..1

CanTSynGlobalTimeOfnsDataIDList 0..1

CanTSynGlobalTimeOfsDataIDList 0..1

CanTSynGlobalTimeSlave 0..1

CanTSynGlobalTimeSyncDataIDLis

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00042 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTSyn\_00022 :** 

*Parent Container* CanTSynGlobalTimeDomain

*Name* CanTSynSynchronizedTimeBaseRef

*Name* CanTSynUseExtendedMsgFormat *Parent Container* CanTSynGlobalTimeDomain

only)

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switches support for 16 Byte Timesync messages on or off (for CAN FD

false: use 8 byte Timesync message formats.

51 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

t 0..1 The DataIDList for SYNC messages ensures the

process.

process.

process.

configured ECU.

+destination

process.

CanTSynSynchronizedTimeBaseRef : EcucSymbolicNameReferenceDef

CanTSynGlobalTimeDomainId :EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDList : EcucParamConfContainerDef

CanTSynUseExtendedMsgFormat : EcucBooleanParamDef

CanTSynGlobalTimeFupDataIDList : EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDList : EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDList : EcucParamConfContainerDef

> CanTSynGlobalTimeMaster : EcucParamConfContainerDef

> CanTSynGlobalTimeSlave : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

min = 0 max = 31 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+reference

CanTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

52 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

StbMSynchronizedTimeBase : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from StbMSynchronizedTimeBase)*

<span id="page-52-0"></span>**10.2.5 CanTSynGlobalTimeSyncDataIDList**

*Post-Build Variant* 

*Class* 

*Multiplicity* true

CanTSynGlobalTimeSyncDataIDListElemen

<sup>t</sup><sup>16</sup>

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_CanTSyn\_00024 :** 

*Container Name* CanTSynGlobalTimeSyncDataIDList

*Description* The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation process.

> *Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

<span id="page-52-1"></span>*Pre-compile time* X All Variants

53 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Element of the DataIDList for SYNC messages ensures the identification of data elements due

to CRC calculation process.

CanTSynGlobalTimeSyncDataIDListIndex : EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDListValue : EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CanTSyn :EcucModuleDef

CanTSynGlobalTimeDomain : EcucParamConfContainerDef

CanTSynGlobalTimeSyncDataIDList : EcucParamConfContainerDef

CanTSynGlobalTimeSyncDataIDListElement : EcucParamConfContainerDef

<span id="page-53-0"></span>**10.2.6 CanTSynGlobalTimeSyncDataIDListElement**

*Container Name* CanTSynGlobalTimeSyncDataIDListElement

*Name* CanTSynGlobalTimeSyncDataIDListIndex *Parent Container* CanTSynGlobalTimeSyncDataIDListElement

*SWS Item* **ECUC\_CanTSyn\_00028 :** 

*SWS Item* **ECUC\_CanTSyn\_00029 :** 

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 16 upperMultiplicity = 16

*Configuration Parameters* 

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+container

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

54 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*Description* Index for the DataIDList for SYNC messages ensures the identification of

*Description* Element of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation process.

data elements due to CRC calculation process.

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

CanTSynGlobalTimeFupDataIDListElemen

<sup>t</sup><sup>16</sup>

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00030 :** 

*Type* EcucIntegerParamDef

<span id="page-54-0"></span>**10.2.7 CanTSynGlobalTimeFupDataIDList**

*SWS Item* **ECUC\_CanTSyn\_00025 :** 

*Container Name* CanTSynGlobalTimeFupDataIDList

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeSyncDataIDListValue *Parent Container* CanTSynGlobalTimeSyncDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The DataIDList for FUP messages ensures the identification of data elements due to CRC calculation process.

> *Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

Element of the DataIDList for FUP messages ensures the identification of data elements due

to CRC calculation process.

*Link time* -- *Post-build time* --

*Description* Value of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation process.

55 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CanTSynGlobalTimeFupDataIDListIndex : EcucIntegerParamDef

CanTSynGlobalTimeFupDataIDListValue : EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CanTSyn :EcucModuleDef

CanTSynGlobalTimeDomain : EcucParamConfContainerDef

CanTSynGlobalTimeFupDataIDListElement : EcucParamConfContainerDef

<span id="page-55-0"></span>**10.2.8 CanTSynGlobalTimeFupDataIDListElement**

*Container Name* CanTSynGlobalTimeFupDataIDListElement

*Name* CanTSynGlobalTimeFupDataIDListIndex *Parent Container* CanTSynGlobalTimeFupDataIDListElement

*SWS Item* **ECUC\_CanTSyn\_00031 :** 

*SWS Item* **ECUC\_CanTSyn\_00032 :** 

CanTSynGlobalTimeFupDataIDList : EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

*Configuration Parameters* 

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

56 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*Description* Index of the DataIDList for FUP messages ensures the identification of

*Description* Element of the DataIDList for FUP messages ensures the identification of data elements due to CRC calculation process.

data elements due to CRC calculation process.

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

CanTSynGlobalTimeOfsDataIDListElemen

<sup>t</sup><sup>16</sup>

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00033 :** 

*Type* EcucIntegerParamDef

<span id="page-56-0"></span>**10.2.9 CanTSynGlobalTimeOfsDataIDList**

*SWS Item* **ECUC\_CanTSyn\_00026 :** 

*Container Name* CanTSynGlobalTimeOfsDataIDList

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeFupDataIDListValue *Parent Container* CanTSynGlobalTimeFupDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The DataIDList for OFS messages ensures the identification of data elements due to CRC calculation process.

> *Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

<span id="page-56-1"></span>*Pre-compile time* X All Variants

Element of the DataIDList for OFS messages ensures the identification of data elements due to

CRC calculation process.

*Link time* -- *Post-build time* --

*Description* Value of the DataIDList for FUP messages ensures the identification of data elements due to CRC calculation process.

57 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CanTSynGlobalTimeOfsDataIDListIndex : EcucIntegerParamDef

CanTSynGlobalTimeOfsDataIDListValue : EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CanTSyn :EcucModuleDef

CanTSynGlobalTimeDomain : EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDList : EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDListElement : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

*Configuration Parameters* 

lowerMultiplicity = 0 upperMultiplicity = 1

+container

58 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*Description* Element of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation process.

+parameter

<span id="page-57-0"></span>**10.2.10 CanTSynGlobalTimeOfsDataIDListElement**

*Container Name* CanTSynGlobalTimeOfsDataIDListElement

*Name* CanTSynGlobalTimeOfsDataIDListIndex *Parent Container* CanTSynGlobalTimeOfsDataIDListElement

*SWS Item* **ECUC\_CanTSyn\_00034 :** 

*SWS Item* **ECUC\_CanTSyn\_00035 :** 

+parameter

*Description* Index of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation process.

*Description* Value of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation process.

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

CanTSynGlobalTimeOfnsDataIDListElemen

<sup>t</sup><sup>16</sup>

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00036 :** 

*Type* EcucIntegerParamDef

<span id="page-58-0"></span>**10.2.11 CanTSynGlobalTimeOfnsDataIDList**

*Container Name* CanTSynGlobalTimeOfnsDataIDList

*SWS Item* **ECUC\_CanTSyn\_00041 :** 

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeOfsDataIDListValue *Parent Container* CanTSynGlobalTimeOfsDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation process.

> *Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

Element of the DataIDList for OFNS messages ensures the identification of data elements due

to CRC calculation process.

*Link time* -- *Post-build time* --

59 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CanTSynGlobalTimeOfnsDataIDListIndex : EcucIntegerParamDef

CanTSynGlobalTimeOfnsDataIDListValue : EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CanTSyn :EcucModuleDef

CanTSynGlobalTimeDomain : EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDList : EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDListElement : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+container

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 16 upperMultiplicity = 16

*Configuration Parameters* 

+subContainer

60 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*Description* Element of the DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation process.

+parameter

<span id="page-59-0"></span>**10.2.12 CanTSynGlobalTimeOfnsDataIDListElement**

*Container Name* CanTSynGlobalTimeOfnsDataIDListElement

*Name* CanTSynGlobalTimeOfnsDataIDListIndex

*SWS Item* **ECUC\_CanTSyn\_00037 :** 

*SWS Item* **ECUC\_CanTSyn\_00038 :** 

+parameter

*Parent Container* CanTSynGlobalTimeOfnsDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeOfnsDataIDListValue *Parent Container* CanTSynGlobalTimeOfnsDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

not exist on the configured ECU.

<span id="page-60-1"></span>*Link time* -- *Post-build time* --

*Description* Defines the time where the 1st regular cycle time based message

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTSyn\_00039 :** 

*Type* EcucIntegerParamDef

<span id="page-60-0"></span>**10.2.13 CanTSynGlobalTimeMaster**

*SWS Item* **ECUC\_CanTSyn\_00007 :**  *Container Name* CanTSynGlobalTimeMaster

*SWS Item* **ECUC\_CanTSyn\_00044 :**  *Name* CanTSynCyclicMsgResumeTime *Parent Container* CanTSynGlobalTimeMaster

*Type* EcucFloatParamDef

seconds

*Description* Index of the DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation process.

*Description* Value of the DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation process.

61 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may

transmission takes place, after an immediate transmission before. Unit:

OFS and OFNS messages compared to a message before with the same

CRC is not supported.

CRC is supported.

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00045 :** 

*Parent Container* CanTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*Name* CanTSynGlobalTimeDebounceTime

*Value Configuration Class Pre-compile time* X All Variants

PDU. Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-61-1"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether or not CRC is supported.

*Link time* -- *Post-build time* --

*Description* This represents configuration of the TX period. Unit: seconds

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRC\_NOT\_SUPPORTED This represents a configuration where

*Pre-compile time* X All Variants

CRC\_SUPPORTED This represents a configuration where

<span id="page-61-2"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of a TX debounce time for SYNC, FUP,

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00015 :** 

*Parent Container* CanTSynGlobalTimeMaster

*Type* EcucEnumerationParamDef

<span id="page-61-0"></span>scope: local

*SWS Item* **ECUC\_CanTSyn\_00017 :**  *Name* CanTSynGlobalTimeTxPeriod *Parent Container* CanTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*Name* CanTSynGlobalTimeTxCrcSecured

62 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

<sup>1</sup>This container encloses the configuration of the PDU that is supposed to contain the global time information.

*Description* Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter()

<span id="page-62-1"></span>within CanTSyn\_MainFunction().

<span id="page-62-0"></span>*Link time* -- *Post-build time* --

*Description* This represents the confirmation timeout after transmission of a SYNC message resp. OFS message. Unit: seconds.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_CanTSyn\_00043 :**  *Name* CanTSynImmediateTimeSync *Parent Container* CanTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTSyn\_00020 :** 

*Parent Container* CanTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*Name* CanTSynMasterConfirmationTimeout

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

u

CanTSynGlobalTimeMasterPd

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

63 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CanTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain : EcucParamConfContainerDef

+container

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanTSynGlobalTimeMaster : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

64 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CanTSynMasterConfirmationTimeout : EcucFloatParamDef

CanTSynGlobalTimeTxPeriod : EcucFloatParamDef

CanTSynGlobalTimeTxCrcSecured : EcucEnumerationParamDef

CanTSynImmediateTimeSync : EcucBooleanParamDef

CanTSynCyclicMsgResumeTime : EcucFloatParamDef

CanTSynGlobalTimeDebounceTime : EcucFloatParamDef

CanTSynGlobalTimeMasterPdu : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0

min = 0.0

+parameter

+subContainer

<span id="page-63-0"></span>**10.2.14 CanTSynGlobalTimeMasterPdu**

*SWS Item* **ECUC\_CanTSyn\_00009 :**  *Container Name* CanTSynGlobalTimeMasterPdu

+parameter

+parameter

+parameter

+parameter

+parameter

AUTOSAR CP Release 4.3.1

CRC\_SUPPORTED : EcucEnumerationLiteralDef

*(from StbM)* CRC\_NOT\_SUPPORTED : EcucEnumerationLiteralDef

+literal

+literal

*(from StbM)*

*Description* This container encloses the configuration of the PDU that is supposed to contain the global time information.

*Description* This represents the handle ID of the PDU that contains the global time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This represents the reference to the Pdu taken to transmit the global time

information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to receive the

*Link time* -- *Post-build time* --

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00008 :** 

*SWS Item* **ECUC\_CanTSyn\_00027 :**  *Name* CanTSynGlobalTimePduRef *Parent Container* CanTSynGlobalTimeMasterPdu

*Type* Reference to [ Pdu ]

Pdu.

*Parent Container* CanTSynGlobalTimeMasterPdu

*Name* CanTSynGlobalTimeMasterConfirmationHandleId

information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

65 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

CanTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

CanTSynGlobalTimeMaster : EcucParamConfContainerDef

CanTSynGlobalTimeMasterPdu : EcucParamConfContainerDef

CanTSynGlobalTimeMasterConfirmationHandleId : EcucIntegerParamDef

<span id="page-65-0"></span>**10.2.15 CanTSynGlobalTimeSlave**

*SWS Item* **ECUC\_CanTSyn\_00012 :**  *Container Name* CanTSynGlobalTimeSlave

*SWS Item* **ECUC\_CanTSyn\_00006 :** 

*Name* CanTSynGlobalTimeFollowUpTimeout

represent a time slave.

<span id="page-65-1"></span>*Link time* -- *Post-build time* --

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+container

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+parameter

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

66 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*Pre-compile time* X All Variants

CanTSynGlobalTimeDomain :EcucParamConfContainerDef

CanTSynGlobalTimePduRef : EcucReferenceDef

+reference +reference

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination +parameter

Configuration of a global time slave. Each global time domain is required to

have at least one time slave. The configured ECU may or may not

*(from EcucPdu)*

lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP Release 4.3.1

CanTSynGlobalTimeSlave : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeSlavePdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

CanTSynGlobalTimeSlaveHandleId : EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

*Parent Container* CanTSynGlobalTimeSlave

*SWS Item* **ECUC\_CanTSyn\_00011 :** 

*Parent Container* CanTSynGlobalTimeSlave

*Type* EcucIntegerParamDef

*Type* EcucFloatParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00021 :**  *Name* CanTSynRxCrcValidated *Parent Container* CanTSynGlobalTimeSlave

*Type* EcucEnumerationParamDef

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Description* Rx timeout for the follow-up message. This is only relevant for selected

*Description* The SequenceCounterJumpWidth specifies the maximum allowed gap of

*Range* CRC\_IGNORED The Timesync module accepts Time

CRC\_NOT\_VALIDATED The Timesync module accepts only

CRC\_OPTIONAL The Timesync module accepts only

CRC\_VALIDATED The Timesync module accepts only

ignored.

the Sequence Counter between two SYNC resp. two OFS messages.

bus systems Unit:seconds

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanTSynGlobalTimeSequenceCounterJumpWidth

*Value Configuration Class Pre-compile time* X All Variants

*Description* Definition of whether or not validation of the CRC is supported.

*Link time* -- *Post-build time* --

67 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Synchronization messages, which are

CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

Time Synchronization messages, which are not CRC secured. All other Time Synchronization messages are

are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization

Time Synchronization messages, which are CRC secured and have the

correct CRC. All other Time

messages are ignored.

Time Synchronization messages which

ignored.

<sup>1</sup>This container encloses the configuration of the PDU that is supposed to contain the global time information.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

scope: local

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant Value* true

*Included Containers* 

CanTSynGlobalTimeSlavePd

*Configuration* 

*Value* 

*Class* 

u

*Scope / Dependency* 

68 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Synchronization messages are

CanTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

CanTSynGlobalTimeSlave : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

69 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -

*Description* This container encloses the configuration of the PDU that is supposed to contain the global time information.

CanTSynRxCrcValidated : EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeSequenceCounterJumpWidth : EcucIntegerParamDef

> CanTSynGlobalTimeFollowUpTimeout : EcucFloatParamDef

CanTSynGlobalTimeSlavePdu : EcucParamConfContainerDef

min = 1 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

<span id="page-68-0"></span>**10.2.16 CanTSynGlobalTimeSlavePdu**

*SWS Item* **ECUC\_CanTSyn\_00014 :**  *Container Name* CanTSynGlobalTimeSlavePdu

*SWS Item* **ECUC\_CanTSyn\_00013 :** 

*Configuration Parameters* 

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP Release 4.3.1

CRC\_VALIDATED : EcucEnumerationLiteralDef

*(from StbM)*

CRC\_NOT\_VALIDATED : EcucEnumerationLiteralDef

*(from StbM)*

CRC\_IGNORED : EcucEnumerationLiteralDef

*(from StbM)*

CRC\_OPTIONAL : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

*(from StbM)*

*Name* CanTSynGlobalTimeSlaveHandleId *Parent Container* CanTSynGlobalTimeSlavePdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-69-0"></span>**10.3Published Information**

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTSyn\_00040 :**  *Name* CanTSynGlobalTimePduRef *Parent Container* CanTSynGlobalTimeSlavePdu

*Type* Reference to [ Pdu ]

Pdu.

information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

For details, refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*.

*Description* This represents the handle ID of the PDU that contains the global time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This represents the reference to the Pdu taken to transmit the global time

information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to receive the

*Link time* -- *Post-build time* --

70 of 70 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN - AUTOSAR confidential -