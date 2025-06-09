Synchronization over FlexRay

Time Validation (draft)

stuck sequence counter

reception of User Bytes

published

Documentation

Error code

Initial Release

replaced by

by FrIf\_GetState)

entry after timebase startup

Clarification regarding messages with

Clarification regarding cyclic operation

Clarification regarding transmission and

Changed Document Status from Final to

Modifications to enhance the precision

clarifications / editorial changes; For details please refer to the Change

Various enhancements and corrections

FRTSYN\_E\_INVALID\_PDU\_SDU\_ID

 FlexRay communication state handling simplified (FrIf\_GetPOCStatus replaced

of Global Time Synchronization

 Offset message formats changed Immediate Time Synchronization

FRTSYN\_E\_INVALID\_PDUID

message transmission

Additional minor corrections /

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 675

1 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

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

2 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

messages can be transmitted on FlexRay.

information located in the future.

is received and processed.

master time and set its slave time.

The FrTSyn module handles the distribution of time information over FlexRay buses.

Both, Time Master and Time Slaves have the same view on the FlexRay global time.

Although this same point in (FlexRay) time could be in theory any FlexRay macrotick within a FlexRay cycle, the start of a FlexRay cycle simplifies this mechanism. In addition, the mechanism does not just use any cycle start but uses the cycle start of the subsequent cycle with cycle counter value 0, i.e. the Time Master transmits time

The Time Master uses its current FlexRay time, i.e. macrotick counter and cycle counter, and the current time, which shall be distributed and calculates the resulting time at the start of the next cycle 0. Once this resulting time has been calculated, it is neither very time critical, when exactly the FlexRay frame is transmitted, nor when it

Every Time Slave receiving the transmitted time information will use it in combination with the current FlexRay macrotick counter and cycle counter to determine the actual

The following Figure shows the Time Synchronization mechanism on FlexRay.

It is therefore just necessary to define the same point in (FlexRay) time and to transmit the time information, which will be valid at that point in (FlexRay) time.

On FlexRay only one Time Synchronization message is needed.

The FlexRay mechanism is much simpler than the mechanism for CAN since it is based on the fact, that FlexRay nodes are synchronized to each other, otherwise no

5 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

6 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

**Figure 1: FlexRay Time Synchronization mechanism**

<span id="page-6-0"></span>**2 Acronyms, Abbreviations, and Definitions**

<Bus>TSyn A bus specific Time Synchronization module

**Description**

CRC Cyclic Redundancy Checksum

DEM Diagnostic Event Manager

OFNS message Offset adjustment message OFS message Offset Synchronization message StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

DET Default Error Tracer

FUP message Follow-Up message

TG Time Gateway

TS Time Slave

Timesync Time Synchronization

TSD Time Sub-domain

FR FlexRay

(G)TD (Global) Time Domain (G)TM (Global) Time Master

corresponding chapter in [\[4\].](#page-7-3)

**Abbreviation / Acronym:**

This section lists module local Abbreviations and Definitions. For a complete set of

Debounce Time Minimum gap between two Tx messages with the same PDU

Synchronized Time Base related Abbreviations and Definitions refer to the

7 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

[1] Requirements on Time Synchronization

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_CRCLibrary.pdf

AUTOSAR\_SWS\_FlexRayInterface.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[8] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager.pdf

[6] Specification of FlexRay Interface

[7] Specification of Default Error Tracer

<span id="page-7-2"></span>**3.2 Related specification**

[\[3\]\)](#page-7-4) which is also valid for FrTSyn.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-7-4"></span>[3] General Specification of Basic Software Modules

<span id="page-7-3"></span>[4] Specification of Synchronized Time-Base Manager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

AUTOSAR\_RS\_TimeSync.pdf

[2] Layered Software Architecture

<span id="page-7-5"></span>[5] Specification of CRC Routines

<span id="page-7-1"></span>**3.1 Input documents**

8 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General

Thus, the General Specification on Basic Software (SWS BSW General) shall be

considered additionally and as required specification for FrTSyn.

<span id="page-8-0"></span>**4 Constraints and assumptions**

reference clock with a worst-case accuracy of 2µs.

<span id="page-8-2"></span>supported time value is 4294967295 seconds (2<sup>32</sup>

**4.2 Applicability to car domains**

Time Masters, Time Gateways and Time Slaves shall work with a Time Base

The Time Base in the OFS messages is limited to 32 bit, wherefore the maximum

Systems requiring a common Time Base to ECUs independent to which bus system

-1).

<span id="page-8-1"></span>**4.1 Limitations**

the ECU is connected.

9 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

Default Error Tracer (DET).

The Time Synchronization over FlexRay (FrTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the FlexRay Interface (FrIf) and the

10 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

«realize»

«realize»

«realize»

«realize»

«module» FrTSyn

FrIf\_GetGlobalTime

FrIf\_GetState

FrIf\_GetMacrotickDuration

Det\_ReportError

«generic\_interface» Transmit

+FrIf

Crc\_CalculateCRC8H2F

StbM\_GetCurrentVirtualLocalTime

«mandatory»

«optional»

«optional»

«optional»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«optional»

«optional»

«optional»

**Figure 2: Module dependencies of the FrTSyn module**

StbM\_GetCurrentTime

StbM\_GetOffset

FrIf\_GetCycleLength

StbM\_BusSetGlobalTime

11 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR CP R19-11

«generic\_interface» RxIndication

«generic\_interface» TriggerTransmit

FrTSyn\_GetVersionInfo

FrTSyn\_Init

FrTSyn\_MainFunction

FrTSyn\_SetTransmissionMode

FrTSyn\_Types

StbM\_BusGetCurrentTime

«optional»

«optional»

«optional»

«optional»

«optional»

«realize»

«realize»

«realize»

StbM\_GetTimeBaseUpdateCounter

StbM\_FrSetSlaveTimingData

StbM\_FrSetMasterTimingData

StbM\_GetTimeBaseStatus

 StbM – Get and set the current time value FrIf – Receiving and transmitting messages BswM – Coordination of network access (via FrTSyn\_SetTransmissionMode()) DET – Reporting of development errors

<span id="page-11-0"></span>**5.1 File structure**

<span id="page-11-1"></span>**5.1.1 Code file structure**

**5.1.2 Header file structure**

<span id="page-11-2"></span>[\[3\].](#page-7-4)

[\[3\].](#page-7-4)

12 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

SWS\_FrTSyn\_00003, SWS\_FrTSyn\_00005

SWS\_FrTSyn\_00003, SWS\_FrTSyn\_00005

SWS\_FrTSyn\_00092, SWS\_FrTSyn\_00096, SWS\_FrTSyn\_00097, SWS\_FrTSyn\_00098, SWS\_FrTSyn\_00099, SWS\_FrTSyn\_00100,

SWS\_FrTSyn\_00019, SWS\_FrTSyn\_00023, SWS\_FrTSyn\_00026, SWS\_FrTSyn\_00027, SWS\_FrTSyn\_00084, SWS\_FrTSyn\_00085, SWS\_FrTSyn\_00086, SWS\_FrTSyn\_00087, SWS\_FrTSyn\_00088, SWS\_FrTSyn\_00089, SWS\_FrTSyn\_00090, SWS\_FrTSyn\_00091,

SWS\_FrTSyn\_00041, SWS\_FrTSyn\_00045, SWS\_FrTSyn\_00078, SWS\_FrTSyn\_00094

SWS\_FrTSyn\_00006, SWS\_FrTSyn\_00014, SWS\_FrTSyn\_00015, SWS\_FrTSyn\_00021, SWS\_FrTSyn\_00025, SWS\_FrTSyn\_00030, SWS\_FrTSyn\_00031, SWS\_FrTSyn\_00035, SWS\_FrTSyn\_00036, SWS\_FrTSyn\_00078, SWS\_FrTSyn\_00079, SWS\_FrTSyn\_00080

SWS\_FrTSyn\_00015, SWS\_FrTSyn\_00038, SWS\_FrTSyn\_00041, SWS\_FrTSyn\_00042, SWS\_FrTSyn\_00045, SWS\_FrTSyn\_00048, SWS\_FrTSyn\_00049, SWS\_FrTSyn\_00050, SWS\_FrTSyn\_00054, SWS\_FrTSyn\_00055, SWS\_FrTSyn\_00057, SWS\_FrTSyn\_00058, SWS\_FrTSyn\_00080, SWS\_FrTSyn\_00081, SWS\_FrTSyn\_00082, SWS\_FrTSyn\_00094

SWS\_FrTSyn\_00007, SWS\_FrTSyn\_00009, SWS\_FrTSyn\_00010, SWS\_FrTSyn\_00014, SWS\_FrTSyn\_00015, SWS\_FrTSyn\_00018, SWS\_FrTSyn\_00019, SWS\_FrTSyn\_00020, SWS\_FrTSyn\_00021, SWS\_FrTSyn\_00026, SWS\_FrTSyn\_00027, SWS\_FrTSyn\_00028, SWS\_FrTSyn\_00030, SWS\_FrTSyn\_00031, SWS\_FrTSyn\_00035, SWS\_FrTSyn\_00036, SWS\_FrTSyn\_00037, SWS\_FrTSyn\_00038, SWS\_FrTSyn\_00039, SWS\_FrTSyn\_00040, SWS\_FrTSyn\_00041, SWS\_FrTSyn\_00046, SWS\_FrTSyn\_00048, SWS\_FrTSyn\_00049,

SWS\_FrTSyn\_00101

SWS\_FrTSyn\_00093

<span id="page-12-0"></span>**6 Requirements traceability**

RS\_TS\_00003 The Implementation of Time

RS\_TS\_00004 The Implementation of Time

RS\_TS\_00034 The Implementation of Time

RS\_TS\_20039 The Timesync over FlexRay

RS\_TS\_20040 The Timesync over FlexRay

RS\_TS\_20041 The Timesync over FlexRay

RS\_TS\_20042 The Timesync over FlexRay

RS\_TS\_20043 The Timesync over FlexRay

FlexRay

transmission

startup value.

Synchronization shall initialize the Local Time Base with zero at startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall provide measurement data

module shall trigger Time Base Synchronization

module shall provide a Time Base after reception of a valid protocol information

module shall support means

to protect the Time Synchronization protocol

module shall detect and handle timeout and integrity

module shall support a protocol for precise time measurement and synchronization over

errors in the Time Synchronization protocol

to the application

**Requirement Description Satisfied by**

13 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

SWS\_FrTSyn\_00050, SWS\_FrTSyn\_00054, SWS\_FrTSyn\_00055, SWS\_FrTSyn\_00056, SWS\_FrTSyn\_00057, SWS\_FrTSyn\_00060, SWS\_FrTSyn\_00061, SWS\_FrTSyn\_00062, SWS\_FrTSyn\_00063, SWS\_FrTSyn\_00064, SWS\_FrTSyn\_00065, SWS\_FrTSyn\_00066, SWS\_FrTSyn\_00069, SWS\_FrTSyn\_00071, SWS\_FrTSyn\_00072, SWS\_FrTSyn\_00074, SWS\_FrTSyn\_00075, SWS\_FrTSyn\_00081

SWS\_FrTSyn\_00007, SWS\_FrTSyn\_00009, SWS\_FrTSyn\_00010, SWS\_FrTSyn\_00020, SWS\_FrTSyn\_00022, SWS\_FrTSyn\_00023, SWS\_FrTSyn\_00025, SWS\_FrTSyn\_00026, SWS\_FrTSyn\_00027, SWS\_FrTSyn\_00029, SWS\_FrTSyn\_00030, SWS\_FrTSyn\_00031, SWS\_FrTSyn\_00035, SWS\_FrTSyn\_00036, SWS\_FrTSyn\_00037, SWS\_FrTSyn\_00042, SWS\_FrTSyn\_00043, SWS\_FrTSyn\_00044, SWS\_FrTSyn\_00045, SWS\_FrTSyn\_00047, SWS\_FrTSyn\_00048, SWS\_FrTSyn\_00049, SWS\_FrTSyn\_00050, SWS\_FrTSyn\_00054, SWS\_FrTSyn\_00055, SWS\_FrTSyn\_00056, SWS\_FrTSyn\_00057, SWS\_FrTSyn\_00079, SWS\_FrTSyn\_00080, SWS\_FrTSyn\_00082

SWS\_FrTSyn\_00010, SWS\_FrTSyn\_00011, SWS\_FrTSyn\_00012, SWS\_FrTSyn\_00013

SWS\_FrTSyn\_00058, SWS\_FrTSyn\_00067, SWS\_FrTSyn\_00070, SWS\_FrTSyn\_00095

SWS\_FrTSyn\_00067, SWS\_FrTSyn\_00070,

SWS\_FrTSyn\_00077

SWS\_FrTSyn\_00095

SWS\_FrTSyn\_00059

14 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

RS\_TS\_20044 The Timesync over FlexRay

offset value

RS\_TS\_20045 The Timesync over FlexRay

RS\_TS\_20046 The configuration for Time

module shall use the time

synchronization protocol to transmit and receive an

module shall support user specific data within the time

measurement and synchronization protocol

synchronization over FlexRay shall allow the

Synchronization module to support different roles for a

Software Modules shall check passed API parameters for validity

development errors

notifications

FlexRay Time

Time Base

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00385 List possible error

measurement and

This chapter defines the behavior of the Time Synchronization over FlexRay. The API of the module is defined in chapter [8,](#page-33-0) while the configuration is defined in chapter

The Time Synchronization over FlexRay is responsible to ensure the collection and

This section contains description of auxiliary functionality of the Time Synchronization

The Time Synchronization over FlexRay is initialized via FrTSyn\_Init(). Except for FrTSyn\_GetVersionInfo() and FrTSyn\_Init(), the API functions of the Time Synchronization over FlexRay may only be called when the module has been

When FrTSyn\_Init() is called in initialized state, the Time Synchronization over

A call to FrTSyn\_Init() initializes all internal variables and sets the Time

Synchronization over FlexRay to the initialized state.

The Sequence Counter (*SC*) shall be initialized with 0.

FlexRay shall re-initialize its internal variables.

distribution of Synchronized Time information across the FlexRay network. It interacts with the StbM and provides all FlexRay specific functions to the StbM.

<span id="page-14-2"></span>Time Synchronization principles and common wording is described in [\[4\].](#page-7-3)

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-1"></span>[10.](#page-44-0)

**7.1 Overview**

<span id="page-14-3"></span>over FlexRay.

**7.2.1 Initialization**

properly initialized.

**[SWS\_FrTSyn\_00003]**⌈

**[SWS\_FrTSyn\_00005]**⌈

**[SWS\_FrTSyn\_00006]**⌈

**7.2.2 FlexRay Interface**

**[SWS\_FrTSyn\_00078]**⌈

<span id="page-14-4"></span>⌋(RS\_TS\_20041)

⌋(RS\_TS\_00003, RS\_TS\_00004)

⌋(RS\_TS\_00003, RS\_TS\_00004)

**7.2 Module Handling**

15 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

The FrTSyn module shall call FrIf\_GetGlobalTime() only if FrIf\_GetState()

returns FRIF\_STATE\_ONLINE. This is to ensure that FrIf\_GetGlobalTime

returns valid time information, i.e. that the FlexRay communication controller is

SYNC and OFS messages may share the same FR PDU by using a multiplexed

For different Time Domains the same FR PDU may be used if Time Synchronization

For different Time Domains different FR PDUs shall be used if Time Synchronization

The usage of *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle *CRC* secured time synchronization messages if the receiver does not support the *CRC* calculation. Hence it might be possible, that a receiver is just using the given Time Base value,

The byte order for time values inside Time Synchronization messages is "Big

Time Synchronization messages contain User Data according to the given message

User Data shall be read consistently from the incoming Time Synchronization

signal group. The multiplexer is located in Byte 0, named "*Type*".

messages are sent by the same Time Master or Time Gateway.

messages are sent by different Time Masters or Time Gateways.

synchronous to the FlexRay global time.

<span id="page-15-0"></span>⌋(RS\_TS\_20040, RS\_TS\_20041)

**7.3 Message Format**

without evaluating the *CRC*.

⌋(RS\_TS\_20043, RS\_TS\_20044)

⌋(RS\_TS\_20043, RS\_TS\_20044)

⌋(RS\_TS\_20043, RS\_TS\_20044, RS\_TS\_20045)

**[SWS\_FrTSyn\_00007]**⌈

**[SWS\_FrTSyn\_00009]**⌈ The PayloadLength is 16.

**[SWS\_FrTSyn\_00010]**⌈

**[SWS\_FrTSyn\_00011]**⌈

**[SWS\_FrTSyn\_00012]**⌈

**[SWS\_FrTSyn\_00013]**⌈

Fields shall be set to 0 (default value).

Endian".

format.

messages.

⌋(RS\_TS\_20045)

⌋(RS\_TS\_20045)

16 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

User Data shall be written consistently to outgoing Time Synchronization messages.

If the number of User Data Fields in a Time Synchronization message is greater than

the number of User Data Bytes provided by the StbM, the remaining User Data

User Data shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0

StbM\_UserDataType.userDataLength shall be set to the Time Synchronization

mapped to StbM\_UserDataType.userByte0 etc.).

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 6-11: *SyncTimeSec* = 48 Bit time value in seconds

reserved (Bit 0), default: 0

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 6-11: *SyncTimeSec* = 48 Bit time value in seconds

reserved (Bit 0), default: 0

<span id="page-16-1"></span>⌋(RS\_TS\_20041, RS\_TS\_20042, RS\_TS\_20043)

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 12-15: *SyncTimeNSec* = 32 Bit time value in nanoseconds

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 12-15: *SyncTimeNSec* = 32 Bit time value in nanoseconds

Byte 3: *FCNT* = FlexRay Cycle Counter from 0 to 63 (Bit 7 to Bit 2)

Byte 3: *FCNT* = FlexRay Cycle Counter from 0 to 63 (Bit 7 to Bit 2)

message type specific number of User Bytes.

SYNC not CRC secured message format:

Byte 1: User Byte 2, default: 0

*SGW* (Bit 1)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0

⌋(RS\_TS\_20041, RS\_TS\_20043)

SYNC CRC secured message format:

*SGW* (Bit 1)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0

**[SWS\_FrTSyn\_00015]**⌈

Byte 0: Type = 0x20

Byte 1: *CRC*

**7.3.2 OFS message**

etc.).

<span id="page-16-0"></span>⌋(RS\_TS\_20045)

**7.3.1 SYNC message**

**[SWS\_FrTSyn\_00014]**⌈

Byte 0: *Type* = 0x10

17 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Offset messages can be multiplexed with SYNC messages (using the same PDU,

**[SWS\_FrTSyn\_00079]**⌈

Byte 0: *Type* = 0x34

OFS not CRC secured message format:

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

reserved (Bit 0), default: 0

Byte 2: *D* = Time Domain 16 to 31 (Bit 7 to Bit 4)

*SyncToGTM* = 0

reserved (Bit 0), default: 0

<span id="page-17-0"></span>⌋(RS\_TS\_20041, RS\_TS\_20042, RS\_TS\_20044)

Byte 3: reserved (Bit 7 to Bit 2), default: 0

Byte 3: reserved (Bit 7 to Bit 2), default: 0

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 8-11: *OfsTimeSec* = 32 Bit offset time value in seconds

Byte 12-15: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 8-11: *OfsTimeSec* = 32 Bit offset time value in seconds

communication network, being a source for this Time Base.

Byte 12-15: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

Byte 1: User Byte 2, default: 0

*SGW* (Bit 1)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0 Byte 6: reserved, default: 0 Byte 7: reserved, default: 0

⌋(RS\_TS\_20041, RS\_TS\_20044)

OFS CRC secured message format:

*SGW* (Bit 1)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0 Byte 6: reserved, default: 0 Byte 7: reserved, default: 0

**7.4 Acting as Time Master**

**[SWS\_FrTSyn\_00080]**⌈

Byte 0: Type = 0x44

Byte 1: *CRC*

18 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master. A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted,

that an ECU could be Time Master (or even Global Time Master) for one Time Base

and Time Slave for another Time Base.

**Figure 3: Terminology Example**

**[SWS\_FrTSyn\_00018]**⌈

**[SWS\_FrTSyn\_00019]**⌈

⌋(RS\_TS\_20039, RS\_TS\_20043)

Domain.

⌋(RS\_TS\_20043)

<span id="page-18-0"></span>**7.4.1 SYNC message processing**

19 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

A Time Synchronization message sequence consists of a SYNC message per Time

For each configured Time Master (FrTSynGlobalTimeMaster) the FrTSyn module

FrTSynGlobalTimeTxPeriod (**[ECUC\\_FrTSyn\\_00014 :](#page-56-0)** ) including the time value, which will be valid at the start of the next FlexRay cycle 0 (see Figure 4) and User Data, if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set and

shall periodically transmit SYNC messages with the cycle

cyclicMsgResumeCounter is not running (see [7.4.5\)](#page-20-2).

The cyclic transmission shall be started in the earliest possible

FrTSynGlobalTimeTxPeriod is unequal to 0 and if the associated

FrTSyn\_MainFunction() call once the requirements above are fulfilled.

SYNC not CRC secured message

SYNC CRC secured message

In the next FrTSyn\_MainFunction(), because GLOBAL\_TIME\_BASE is set

 In the current FrTSyn\_MainFunction(), when switching from immediate to cyclic transmission (because this decision is made inside the

Depending on FrTSynGlobalTimeTxCrcSecured (**[ECUC\\_FrTSyn\\_00013 :](#page-56-1)** ) the

An offset message sequence consists of an OFS message per Time Domain.

set and FrTSynGlobalTimeTxPeriod is unequal to 0 and if the associated

FrTSyn\_MainFunction() call once the requirements above are fulfilled.

For each configured Time Master (FrTSynGlobalTimeMaster) the FrTSyn module

FrTSynGlobalTimeTxPeriod (**[ECUC\\_FrTSyn\\_00014 :](#page-56-0)** ) including the Offset Time value and User Data, if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is

In the next FrTSyn\_MainFunction(), because GLOBAL\_TIME\_BASE is set

 In the current FrTSyn\_MainFunction(), when switching from immediate to cyclic transmission (because this decision is made inside the

**Note:** "earliest possible" means:

SYNC message shall be of type:

<span id="page-19-0"></span>⌋(RS\_TS\_20041, RS\_TS\_20043)

**7.4.2 OFS message processing**

⌋(RS\_TS\_20039, RS\_TS\_20044)

**Note:** "earliest possible" means:

**[SWS\_FrTSyn\_00025]**⌈

OFS message shall be of type:

**[SWS\_FrTSyn\_00022]**⌈

**[SWS\_FrTSyn\_00023]**⌈

⌋(RS\_TS\_20044)

**[SWS\_FrTSyn\_00021]**⌈

outside the FrTSyn\_MainFunction().

FrTSynGlobalTimeTxCrcSecured SYNC CRC\_NOT\_SUPPORTED 0x10

CRC\_SUPPORTED 0x20

shall periodically transmit OFS messages with the cycle

cyclicMsgResumeCounter is not running (see [7.4.5\)](#page-20-2).

outside the FrTSyn\_MainFunction().

FrTSyn\_MainFunction())

The cyclic transmission shall be started in the earliest possible

FrTSyn\_MainFunction())

20 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Depending on FrTSynGlobalTimeTxCrcSecured (**[ECUC\\_FrTSyn\\_00013 :](#page-56-1)** ) the

OFS not CRC secured message

OFS CRC secured message

FrTSynGlobalTimeTxCrcSecured OFS CRC\_NOT\_SUPPORTED 0x34

CRC\_SUPPORTED 0x44

⌋(RS\_TS\_20039, RS\_TS\_20043, RS\_TS\_20044)

<span id="page-20-1"></span>FlexRay channel shall be able to be transmitted. ⌋(RS\_TS\_20039, RS\_TS\_20043, RS\_TS\_20044)

If FrTSyn\_SetTransmissionMode(Controller, Mode) is called and

If FrTSyn\_SetTransmissionMode(Controller, Mode) is called and

parameter Mode equals FRTSYN\_TX\_ON, all transmit requests from FrTSyn on this

If FrTSynGlobalTimeDebounceTime (**[ECUC\\_FrTSyn\\_00033 :](#page-56-2)** ) is greater than 0 for a Time Base, FrTSyn shall always do debouncing for the corresponding Timesync

FrTSynGlobalTimeDebounceTime (**[ECUC\\_FrTSyn\\_00033 :](#page-56-2)** ) represents the debounce value of a debounceCounter of a Time Base. FrTSyn shall reload the debounceCounter after a Timesync PDU for the corresponding Time Base (SYNC and OFS) has been sent. FrTSyn shall decrement the debounceCounter value on each invocation of FrTSyn\_MainFunction(), if no Timesync PDU is transmitted.

A new Timesync PDU shall only be sent if the corresponding debounceCounter

In addition to the cyclic Timesync message transmission, an immediate message

PDUs as described below, otherwise FrTSyn shall not do any debouncing.

parameter Mode equals FRTSYN\_TX\_OFF, all transmit requests from FrTSyn shall be

<span id="page-20-0"></span>⌋(RS\_TS\_20041, RS\_TS\_20044)

omitted on this FlexRay channel.

**7.4.3 Transmission mode**

**[SWS\_FrTSyn\_00026]**⌈

**[SWS\_FrTSyn\_00027]**⌈

**7.4.4 Debounce Time**

**[SWS\_FrTSyn\_00084]**⌈

**[SWS\_FrTSyn\_00085]**⌈

**[SWS\_FrTSyn\_00086]**⌈

has a value equal or less than zero.

transmission might be required.

**7.4.5 Immediate Time Synchronization**

⌋(RS\_TS\_20039)

⌋(RS\_TS\_20039)

<span id="page-20-2"></span>⌋(RS\_TS\_20039)

21 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Depending on configuration, the FrTSyn module checks on each

timeBaseUpdateCounter of a Time Base has changed and the

StbM\_BusGetCurrentTime() or StbM\_GetCurrentTime().

for each Time Base, where a Master Port belongs to.

corresponding Time Base has changed.

**[SWS\_FrTSyn\_00087]**⌈

**[SWS\_FrTSyn\_00088]**⌈

**[SWS\_FrTSyn\_00089]**⌈

**[SWS\_FrTSyn\_00090]**⌈

**[SWS\_FrTSyn\_00091]**⌈

SYNC or OFS message.

**[SWS\_FrTSyn\_00093]**⌈

message transmission.

⌋(RS\_TS\_20039)

asynchronously. ⌋(RS\_TS\_20039)

⌋(RS\_TS\_20039)

⌋(RS\_TS\_20039)

Time Base.

⌋(RS\_TS\_20039)

FrTSyn\_MainFunction() call the necessity for a Timesync message transmission

If FrTSynImmediateTimeSync (**[ECUC\\_FrTSyn\\_00031 :](#page-57-0)** ) is set to TRUE for a Time Base, FrTSyn shall check on each FrTSyn\_MainFunction() call by calling StbM\_GetTimeBaseUpdateCounter(), if the timeBaseUpdateCounter of the

If FrTSynImmediateTimeSync (**[ECUC\\_FrTSyn\\_00031 :](#page-57-0)** ) is set to TRUE and the

GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set, FrTSyn shall trigger an immediate transmission of Time Synchronization messages for the corresponding

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus(),

**Note:** The debounceCounter as described in [7.4.4](#page-20-1) shall always be considered.

FrTSynCyclicMsgResumeTime (**[ECUC\\_FrTSyn\\_00032 :](#page-56-3)** ) represents the timeout value of a cyclicMsgResumeCounter that shall be started when either a SYNC or OFS message has been sent immediately, asynchronous to the cyclic Timesync message transmission. cyclicMsgResumeCounter shall be decremented on each

invocation of FrTSyn\_MainFunction(), if no Timesync PDU is transmitted

If the cyclicMsgResumeCounter has reached a value equal or less than zero, FrTSyn shall resume cyclic Timesync message transmission by sending either a

If the cyclicMsgResumeCounter is started, FrTSyn shall stop cyclic Timesync

If FrTSynImmediateTimeSync (**[ECUC\\_FrTSyn\\_00031 :](#page-57-0)** ) is set to TRUE,

cyclicMsgResumeCounter and FrTSynCyclicMsgResumeTime

(**[ECUC\\_FrTSyn\\_00032 :](#page-56-3)** ) shall be considered.

22 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-22-0"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd

The transmitter of a Synchronized Time Base (Time Master) shall perform the following steps to distribute the Synchronized Time Base (refer to Figure 4):

a. Get currentCycle and currentMacroticks via

b. Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCurrentVirtualLocalTime()

4. Calculate *SyncTimeSec* (second portion of T0) and *SyncTimeNSec*

**Note:** CycleLength and MacrotickDuration are given statically by configuration. In order to minimize rounding errors due to the granularity of

delay between them will worsen the precision by the amount of the delay.

1. Retrieve current Offset Time via StbM\_GetOffset() 2. Write second portion of the Offset Time to *OfsTimeSec*

3. Calculate the (future) time value of the Time Base at the start of the next

T0 = TSYNC + (T1VLT - T0VLT) + (64 - currentCycle) \* CycleLength -

MacrotickDuration (i.e., ns) the calculation uses CycleLength instead of the

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time in an atomic way, otherwise any

The transmitter of an Offset Time Base (Time Master) shall perform the following

1. Retrieve current Synchronized Time Base's Time Tuple as [TSYNC;T0VLT] via

⌋(RS\_TS\_20039)

**7.4.6.1 Global Time Calculation**

FlexRay cycle by

⌋(RS\_TS\_20043)

**[SWS\_FrTSyn\_00029]**⌈

(nanosecond portion of T0)

steps to distribute the Offset Time Base:

StbM\_BusGetCurrentTime()

2. Protect the following two steps against interruptions:

(currentMacroticks \* MacrotickDuration)

FrIf\_GetGlobalTime()

term ("MacroticksPerCycle" \* MacrotickDuration).

<span id="page-22-1"></span>**[SWS\_FrTSyn\_00028]**⌈

step).

23 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

3. Write nanosecond portion of the Offset Time to *OfsTimeNSec*

Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within

*SGW* value shall be set to *SyncToSubDomain*.

or OFS message. It shall wrap around at 15 to 0 again.

⌋(RS\_TS\_20041, RS\_TS\_20043, RS\_TS\_20044)

⌋(RS\_TS\_20041, RS\_TS\_20043, RS\_TS\_20044)

⌋(RS\_TS\_20041, RS\_TS\_20043, RS\_TS\_20044)

⌋(RS\_TS\_20041, RS\_TS\_20043, RS\_TS\_20044)

of data elements of Time Synchronization messages.

**7.4.6.3 Sequence Counter Calculation**

The *SGW* value (Time Gateway synchronization status) shall be retrieved from the

timeBaseStatus is not set the *SGW* value shall be *SyncToGTM*. Otherwise the

A Sequence Counter (*SC*) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 on every transmission request of a SYNC

The function Crc\_CalculateCRC8H2F() as defined in [\[5\]](#page-7-5) shall be used to

The DataID shall be calculated as DataID = DataIDList[*SC*], where DataIDList (**[ECUC\\_FrTSyn\\_00023 : ECUC\\_FrTSyn\\_00024 :](#page-50-1)** ) is given by

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

The *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 15* and DataID, where Byte 2 is applied first, followed by the other bytes in ascending

⌋(RS\_TS\_20044)

**7.4.6.2 SGW Calculation**

⌋(RS\_TS\_20043, RS\_TS\_20044)

**[SWS\_FrTSyn\_00020]**⌈

**[SWS\_FrTSyn\_00030]**⌈

**7.4.6.4 CRC Calculation**

**[SWS\_FrTSyn\_00031]**⌈

**[SWS\_FrTSyn\_00035]**⌈

**[SWS\_FrTSyn\_00036]**⌈

order, and DataID last.

**[SWS\_FrTSyn\_00037]**⌈

**7.4.6.5 Message Assembling**

assemble the message as follows:

calculate the *CRC,* if configured.

configuration for each message *Type*.

24 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

For each transmission of a Time Synchronization message the FrTSyn module shall

2. Copy currentCycle (**[\[SWS\\_FrTSyn\\_00028\]](#page-22-1)**) to FCNT (for SYNC message)

4. Copy all data to the appropriate position within the related message

5. Calculate *CRC* (configuration dependent)

1. Calculate *SC*

3. Calculate *SGW*

⌋(RS\_TS\_20043, RS\_TS\_20044)

25 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-25-1"></span>A Time Slave is an entity, which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this Time Base.

The FrTSyn shall only accept a SYNC message with *Type* equal to 0x20 and a correct *CRC* value if FrTSynRxCrcValidated is configured to CRC\_VALIDATED.

The FrTSyn shall only accept a SYNC message with *Type* equal to 0x10 if

The FrTSyn shall only accept a SYNC message with *Type* equal to 0x10 or 0x20 if

The FrTSyn shall only accept a SYNC message with *Type* equal to 0x10 or a SYNC

For valid SYNC messages a new Time Tuple, consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated and forwarded

The FrTSyn shall only accept an OFS message with *Type* equal to 0x44 and a correct *CRC* value if FrTSynRxCrcValidated is configured to CRC\_VALIDATED.

The FrTSyn shall only accept an OFS message with *Type* equal to 0x34 if

FrTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

to the StbM module via StbM\_BusSetGlobalTime() (see [Figure 5\)](#page-43-1).

FrTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

FrTSynRxCrcValidated is configured to CRC\_IGNORED.

message with *Type* equal to 0x20 and a correct *CRC* value if FrTSynRxCrcValidated is configured to CRC\_OPTIONAL.

<span id="page-25-2"></span>⌋(RS\_TS\_20040, RS\_TS\_20042, RS\_TS\_20043)

<span id="page-25-0"></span>**7.5 Acting as Time Slave**

**7.5.1 SYNC message processing**

⌋(RS\_TS\_20042, RS\_TS\_20043)

**[SWS\_FrTSyn\_00038]**⌈

**[SWS\_FrTSyn\_00039]**⌈

**[SWS\_FrTSyn\_00040]**⌈

**[SWS\_FrTSyn\_00081]**⌈

**[SWS\_FrTSyn\_00041]**⌈

**[SWS\_FrTSyn\_00042]**⌈

**[SWS\_FrTSyn\_00043]**⌈

⌋(RS\_TS\_20044)

⌋(RS\_TS\_20042, RS\_TS\_20043)

**7.5.2 OFS message processing**

⌋(RS\_TS\_20042, RS\_TS\_20044)

⌋(RS\_TS\_20043)

⌋(RS\_TS\_20043)

26 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

The FrTSyn shall only accept an OFS message with *Type* equal to 0x34 or 0x44 if

The FrTSyn shall only accept an OFS message with *Type* equal to 0x34 or an OFS

For valid OFS messages a new Time Tuple, consisting of the Offset Time value and

the associated value of the Virtual Local Time, shall be calculated (according

**7.5.3 Validation and Disassembling of Time Synchronization Messages**

This chapter describes the workflow how the items of a Time Synchronization message will be validated (1st step) and how the message will be disassembled (2nd

The receiver of a Synchronized Time Base shall perform the following steps to

store received time value T0 (*SyncTimeSec, SyncTimeNSec*)

a. Get currentCycle and currentMacroticks via

b. Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCurrentVirtualLocalTime()

be subtracted by 64 times the FR cycle duration:

1. On SYNC message RX indication (or in the subsequent MainFunction call)

3. Calculate Time Tuple [T1; T1VLT] to update the Time Slave's local instance of

a. T1 = T0 + (CycleLength \* currentCycle) + (MacrotickDuration

b. If currentCycle is greater or equal than the retrieved FCNT value from the transmitter (Time Master), then the calculated value T1 shall

FrTSynRxCrcValidated is configured to CRC\_IGNORED.

message with *Type* equal to 0x44 and a correct *CRC* value if FrTSynRxCrcValidated is configured to CRC\_OPTIONAL.

**[\[SWS\\_FrTSyn\\_00047\]](#page-27-0)**) and forwarded to the StbM module via

assemble the Synchronized Time Base (refer to [Figure 5\)](#page-43-1):

2. Protect the following two steps against interruptions:

FrIf\_GetGlobalTime()

\* currentMacroticks)

T1 = T1 – (CycleLength \* 64)

<span id="page-26-0"></span>⌋(RS\_TS\_20040, RS\_TS\_20042, RS\_TS\_20044)

**[SWS\_FrTSyn\_00044]**⌈

**[SWS\_FrTSyn\_00082]**⌈

**[SWS\_FrTSyn\_00045]**⌈

step).

⌋(RS\_TS\_20042, RS\_TS\_20044)

StbM\_BusSetGlobalTime().

**7.5.3.1 Global Time Calculation**

<span id="page-26-1"></span>**[SWS\_FrTSyn\_00046]**⌈

the Time Base:

⌋(RS\_TS\_20044)

27 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

**Note:** CycleLength and MacrotickDuration are given statically by configuration. In order to minimize rounding errors due to the granularity of

between them will worsen the precision by the amount of the delay.

1. Get second portion of the Offset Time out of *OfsTimeSec*

If the *SGW* value (SYNC and OFS) is set to SyncToSubDomain, the

The Sequence Counter Jump Width between two consecutive SYNC or two

Upon reception of a SYNC (or OFS) message a Time Slave shall check the

value of FrTSynGlobalTimeSequenceCounterJumpWidth (according to

consecutive OFS messages of the same Time Domain shall be greater than 0 and smaller than or equal to FrTSynGlobalTimeSequenceCounterJumpWidth. Otherwise a Time Slave shall discard the respective SYNC / OFS message.

The FrTSynGlobalTimeSequenceCounterJumpWidth value 0 is not allowed.

2. Get nanosecond portion of the Offset Time out of *OfsTimeNSec*

term ("MacroticksPerCycle" \* MacrotickDuration).

3. Retrieve current Virtual Local Time value via StbM\_GetCurrentVirtualLocalTime()

MacrotickDuration (i.e., ns) the calculation uses CycleLength instead of the

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time atomic, otherwise any delay

The receiver of an Offset Time Base shall perform the following steps to assemble

SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Otherwise, it

⌋(RS\_TS\_20043)

<span id="page-27-0"></span>**[SWS\_FrTSyn\_00047]**⌈

the Offset Time:

⌋(RS\_TS\_20044)

**7.5.3.2 SGW Calculation**

**[SWS\_FrTSyn\_00094]**⌈

shall be set to FALSE.

<span id="page-27-1"></span>**[SWS\_FrTSyn\_00048]**⌈

<span id="page-27-2"></span>**[SWS\_FrTSyn\_00049]**⌈

at Startup or

⌋(RS\_TS\_20040, RS\_TS\_20042)

**7.5.3.3 Sequence Counter Validation**

⌋(RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20044)

**[\[SWS\\_FrTSyn\\_00048\]](#page-27-1)**), unless it is the first message

Base synchronization status timeBaseStatus).

28 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

after a Time Base update timeout has been detected (TIMEOUT bit set in Time

Sequence Counter of the received message per Time Domain against the configured

⌋(RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20044)

Sequence Counter) during Time Base update timeout.

⌋(RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20044)

⌋(RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20044)

⌋(RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20044)

message as follows (all conditions must match):

of data elements of Time Synchronization messages.

width check.

**7.5.3.4 CRC Validation**

**[SWS\_FrTSyn\_00050]**⌈

the *CRC,* if configured.

**[SWS\_FrTSyn\_00054]**⌈

**[SWS\_FrTSyn\_00055]**⌈

order, and DataID last.

<span id="page-28-0"></span>**[SWS\_FrTSyn\_00056]**⌈

**7.5.3.5 Message Disassembling**

**[\[SWS\\_FrTSyn\\_00049\]](#page-27-2)**)

**Note:** There are scenarios where it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time

)synchronization. In case of a timeout the error has been detected already by the timeout monitoring, there is no benefit in generating a subsequent error by the jump

**Note:** According to **[\[SWS\\_FrTSyn\\_00048\]](#page-27-1)** the Sequence Counter validation will still discard messages with a Sequence Counter Jump Width being zero (i.e., stuck

The function Crc\_CalculateCRC8H2F() as defined in [\[5\]](#page-7-5) shall be used to validate

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

The *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 15* and DataID, where Byte 2 is applied first, followed by the other bytes in ascending

For each received Time Synchronization message the FrTSyn shall validate the

1. *Type* matches depending on the FrTSynRxCrcValidated parameter

3. *D* matches to the defined Time Domain range for each *Type*

the defined range of StbM\_TimeStampType.nanoseconds.

4. *D* matches to one of the configured Time Domains

FrTSynRxCrcValidated parameter.

2. *SC* value is within the accepted range (refer to **[\[SWS\\_FrTSyn\\_00048\]](#page-27-1)** and

5. *SyncTimeNSec* (SYNC message) or *OfsTimeNSec* (OFS message) matches

6. *CRC* (including DataID) matches depending on the

The DataID shall be calculated as DataID = DataIDList[*SC*], where

DataIDList is given by configuration for each message *Type*.

Master) or after a message timeout to allow for Sequence Counter (re-

29 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

For each received Time Synchronization message the FrTSyn shall disassemble the

message after successful validation **[\[SWS\\_FrTSyn\\_00056\]](#page-28-0)**.

⌋(RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20044)

⌋(RS\_TS\_20043, RS\_TS\_20044)

**[SWS\_FrTSyn\_00057]**⌈

30 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-30-0"></span>**7.6 Time Recording**

**[SWS\_FrTSyn\_00092]**⌈

**7.6.2 Time Validation**

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

SYNC message (refer to

⌋ (RS\_TS\_00034)

StbM\_BusSetGlobalTime().

StbM\_FrSetSlaveTimingData().

**[SWS\_FrTSyn\_00099]{DRAFT}**⌈

If

If

[Figure 5\)](#page-43-2).

values

<span id="page-30-3"></span>**[SWS\_FrTSyn\_00096]{DRAFT}**⌈

<span id="page-30-4"></span>**[SWS\_FrTSyn\_00097]{DRAFT}**⌈

**[SWS\_FrTSyn\_00098]{DRAFT}**⌈

(**[ECUC\\_FrTSyn\\_00040](#page-47-0)**) set to TRUE.

<span id="page-30-2"></span>⌋(RS\_TS\_00034)

<span id="page-30-1"></span>**7.6.1 Global Time Measurement Support**

measureDataPtr structure shall be set to 0.

On an invocation of StbM\_BusSetGlobalTime() the member PathDelay of the

The FrTSyn shall support Time Validation, if FrTSynTimeValidationSupport

FrTSynEnableTimeValidation for the Time Domain is enabled

time recording for Time Validation is enabled for a Time Domain (refer to

FrTSyn shall call StbM\_FrSetSlaveTimingData() upon successful reception of a

FrTSyn shall do time recording for Time Validation for that Time Domain

**[\[SWS\\_FrTSyn\\_00096\]](#page-30-3)** and **[\[SWS\\_FrTSyn\\_00097\]](#page-30-4)**) and FrTSyn is configured as Time Slave for that Time Domain,

StbM\_FrSetSlaveTimingData() shall be called after

Synclocal Time Tuple (refer to [\[4\]\)](#page-7-3), which is required by

FrTSynTimeValidationSupport is enabled and

31 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Upon invocation of StbM\_FrSetSlaveTimingData() FrTSyn shall pass following

**Note:** StbM\_BusSetGlobalTime() shall be called first, because it updates the

the Sequence Counter as received in the Sync message,

the Sync ingress timestamp T1VLT as retrieved in step 1 in

T0 as received in the Sync Message (refer to step 1 in

 measureDataPtr->referenceLocalTimestamp and measureDataPtr->refrenceGlobalTimestamp

CycleLength and MacrotickDuration

**[\[SWS\\_FrTSyn\\_00046\]](#page-26-1)**)

**[\[SWS\\_FrTSyn\\_00046\]](#page-26-1)**), by the parameter measureDataPtr.

FrIf\_GetMacroTickDuration, respectively.

transmission of a SYNC message (refer to [Figure 4\)](#page-42-2).

the Sequence Counter as sent in the Sync message

Struct members

shall be passed as 0. ⌋ (RS\_TS\_00034)

**SWS\_StbM\_00471** in [\[4\]\)](#page-7-3).

⌋ (RS\_TS\_00034)

following data

⌋ (RS\_TS\_00034)

If

**[SWS\_FrTSyn\_00100]{DRAFT}**⌈

**[SWS\_FrTSyn\_00101]{DRAFT}**⌈

by the parameter measureDataPtr.

currentCycle and currentMacroticks and FCNT as read upon

reception of the Sync message (refer to step 2 in **[\[SWS\\_FrTSyn\\_00046\]](#page-26-1)**),

**Note**: CycleLength and MacrotickDuration are statically configured parameters and are returned by FrIf\_GetCycleLength and

**Note**: The FrTSyn passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestamp will be set by the StbM StbM\_FrSetSlaveTimingData() internally (refer to

time recording for Time Validation is enabled for a Time Domain (refer to

Upon invocation of StbM\_FrSetMasterTimingData() FrTSyn shall pass the

 the reference timestamp T1VLT (refer to step 2 In **[\[SWS\\_FrTSyn\\_00028\]](#page-22-1)**), T0 as sent in the Sync Message (refer to step 3 In **[\[SWS\\_FrTSyn\\_00028\]](#page-22-1)**),

**[\[SWS\\_FrTSyn\\_00096\]](#page-30-3)** and **[\[SWS\\_FrTSyn\\_00097\]](#page-30-4)**) and FrTSyn is configured as Time Master for that Time Domain, FrTSyn shall call StbM\_FrSetMasterTimingData() upon successful

32 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

This chapter lists and classifies all errors that can be detected by this software module. Each error is classified to relevance (development / production) and the related error code (unique label for the error). For development errors this table also

On errors and exceptions, the FrTSyn module shall not modify its current module

*Type or error Related error code Value* 

API service called with wrong PDU or SDU. FRTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state FRTSYN\_E\_UNINIT 0x20 A pointer is invalid FRTSYN\_E\_NULL\_POINTER 0x21 FrTSyn initialization failed FRTSYN\_E\_INIT\_FAILED 0x22 API called with invalid parameter FRTSYN\_E\_PARAM 0x23 Invalid Controller index FRTSYN\_E\_INV\_CTRL\_IDX 0x24

specifies the unique values, which correspond to the error codes.

The detection of development errors is configurable (see section [10.2,](#page-44-2)

<span id="page-32-0"></span>**7.7 Error Classification**

**[SWS\_FrTSyn\_00058]**⌈

**7.7.1 Development Errors**

FrTSynDevErrorDetect).

**[SWS\_FrTSyn\_00059]**⌈

<span id="page-32-2"></span>⌋(SRS\_BSW\_00385)

**7.7.2 Runtime Errors**

**7.7.3 Transient Faults**

<span id="page-32-3"></span>No Runtime Errors defined.

<span id="page-32-4"></span>No Transient Faults defined.

**7.7.4 Production Errors**

<span id="page-32-5"></span>No Production Errors defined.

**7.7.5 Extended Production Errors**

No Extended Production Errors defined.

state but shall simply report the error event.

FrTSyn shall use following development errors:

<span id="page-32-1"></span>⌋(RS\_TS\_20042, SRS\_BSW\_00323)

33 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR CP R19-11

*[hex]*

<span id="page-33-0"></span>**8 API specification**

**8.1.1 Imported types**

**[SWS\_FrTSyn\_00060]**⌈

ComStack\_Types

StbM

Std

<span id="page-33-3"></span>⌋(RS\_TS\_20043)

**8.1.2 Type definitions**

**[SWS\_FrTSyn\_00061]**⌈

**8.1.2.1 FrTSyn\_ConfigType**

*Name* FrTSyn\_ConfigType

In this section all types included from the following modules are listed:

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_StbM\_Type.h StbM\_FrTimeMasterMeasurementType

Rte\_StbM\_Type.h StbM\_FrTimeSlaveMeasurementType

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

FrIf FrIf.h FrIf\_StateType

<span id="page-33-2"></span><span id="page-33-1"></span>**8.1 API**

34 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Kind* Structure

*via* FrTSyn.h

**[SWS\_FrTSyn\_00062]**⌈

*Kind* Enumeration

*Available via* FrTSyn.h

**8.1.3 Function definitions**

*Service Name* FrTSyn\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

<span id="page-34-0"></span>⌋(RS\_TS\_20043)

**8.1.3.1 FrTSyn\_Init**

**[SWS\_FrTSyn\_00063]**⌈

*Service ID [hex]* 0x01

⌋(RS\_TS\_20043)

implementation specific

Synchronization over FlexRay.

**8.1.2.2 FrTSyn\_TransmissionModeType**

*Name* FrTSyn\_TransmissionModeType

*Type* --

*Comment* --

This is the base type for the configuration of the Time Synchronization over FlexRay. A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

FRTSYN\_TX\_OFF -- Transmission Disabled

FRTSYN\_TX\_ON -- Transmission Enabled

*Description* Handles the enabling and disabling of the transmission mode

void FrTSyn\_Init (

*Parameters (in)* configPtr Pointer to selected configuration structure

*Elements*

*Description*

*Available* 

*Range*

*Syntax*

35 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

const FrTSyn\_ConfigType\* configPtr

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FrTSyn.h

See section [7.2.1](#page-14-3) for details.

**[SWS\_FrTSyn\_00064]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* FrTSyn.h

**[SWS\_FrTSyn\_00065]**⌈

*Service ID [hex]* 0x03

**8.1.3.3 FrTSyn\_SetTransmissionMode**

*Service Name* FrTSyn\_SetTransmissionMode

)

⌋(RS\_TS\_20043)

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.1.3.2 FrTSyn\_GetVersionInfo**

*Service Name* FrTSyn\_GetVersionInfo

)

⌋(RS\_TS\_20043)

*Syntax*

*Description* This function initializes the Time Synchronization over FlexRay.

void FrTSyn\_GetVersionInfo (

*Description* Returns the version information of this module.

uint8 CtrlIdx,

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

36 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

void FrTSyn\_SetTransmissionMode (

FrTSyn\_TransmissionModeType Mode

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FrTSyn.h

<span id="page-36-0"></span>**8.1.4 Call-back notifications**

**8.1.4.1 FrTSyn\_RxIndication**

*Service Name* FrTSyn\_RxIndication

)

RxPdu

**[SWS\_FrTSyn\_00066]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x42

*Sync/Async* Synchronous

CtrlIdx Index of the FlexRay channel

*Description* This API is used to turn on and off the TX capabilities of the FrTSyn.

The function FrTSyn\_SetTransmissionMode() shall inform the DET, if

and if function call has failed because of the following reasons:

Invalid CtrlIdx (FRTSYN\_E\_INV\_CTRL\_IDX)

This is a list of functions provided for other modules.

void FrTSyn\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

 Invalid Mode (FRTSYN\_E\_PARAM) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

development error detection is enabled (FrTSynDevErrorDetect is set to TRUE)

Mode FRTSYN\_TX\_OFF FRTSYN\_TX\_ON

*Parameters (in)*

⌋(RS\_TS\_20043)

**[SWS\_FrTSyn\_00095]**⌈

37 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Pdu Contains the length (SduLength) of the received PDU, a pointer to a

InfoPtr buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note:** The callback function FrTSyn\_RxIndication called by the FR Interface and implemented by the FrTSyn module. It is called in case of a receive indication event

development error detection is enabled (FrTSynDevErrorDetect is set to TRUE)

The callback function FrTSyn\_RxIndication() shall inform the DET, if

Std\_ReturnType FrTSyn\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

and if function call has failed because of the following reasons:

 Invalid PDU ID (FRTSYN\_E\_INVALID\_PDUID) PduInfoPtr or SduDataPtr equals NULL\_PTR

The FrTSyn module is initialized correctly.

PduIdType TxPduId, PduInfoType\* PduInfoPtr

(FRTSYN\_E\_NULL\_POINTER) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**Caveats** of FrTSyn\_RxIndication():

**8.1.4.2 FrTSyn\_TriggerTransmit**

*Name* FrTSyn\_TriggerTransmit

)

*Sync/Async* Synchronous

**[SWS\_FrTSyn\_00069]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x41

PDU.

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* FrTSyn.h

**[SWS\_FrTSyn\_00067]**⌈

⌋(RS\_TS\_20043)

of the FR Driver.

38 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

**Note:** The function FrTSyn\_TriggerTransmit() might be called by the FrTSyn

The callback function FrTSyn\_TriggerTransmit() shall inform the DET, if development error detection is enabled (FrTSynDevErrorDetect is set to TRUE)

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

void FrTSyn\_MainFunction (

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* FrTSyn.h

**[SWS\_FrTSyn\_00070]**⌈

<span id="page-38-0"></span>**8.1.5 Scheduled functions**

**8.1.5.1 FrTSyn\_MainFunction**

*Service Name* FrTSyn\_MainFunction

)

void

**[SWS\_FrTSyn\_00071]**⌈

*Service ID [hex]* 0x04

reentrant.

*Syntax*

⌋(RS\_TS\_20043)

*(inout)* PduInfoPtr

Std\_- Return-Type

copied bytes.

NOT\_OK without changing PduInfoPtr.

and if function call has failed because of the following reasons:

 Invalid PDU ID (FRTSYN\_E\_INVALID\_PDUID) PduInfoPtr or SduDataPtr equals NULL\_PTR

module's environment in an interrupt context.

(FRTSYN\_E\_NULL\_POINTER) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

*(out)* None

39 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Description* Main function for cyclic call / resp. Timesync message transmission

The frequency of invocations of FrTSyn\_MainFunction() is determined by the

configuration parameter FrTSynMainFunctionPeriod (refer to

*Available via* FrTSyn\_SchM.h

⌋(RS\_TS\_20043)

⌋(RS\_TS\_20043)

**[SWS\_FrTSyn\_00072]**⌈

**[ECUC\\_FrTSyn\\_00016 :](#page-47-1)** ).

40 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

This API returns the configured time of the configuration parameter "GdCycle" in nanoseconds for the FlexRay controller with index Fr

Wraps the FlexRay Driver API function Fr\_GetGlobalTime(). Important Note: FrIf\_GetGlobalTime may be called within an

<span id="page-40-0"></span>**8.1.6 Expected Interfaces**

**8.1.6.1 Mandatory Interfaces**

**[SWS\_FrTSyn\_00074]**⌈

Length FrIf.h

FrIf\_GetGlobalTime FrIf.h

*API Function Header* 

of the module.

FrIf\_GetCycle-

FrIf\_GetMacrotick-

StbM\_GetCurrent-

⌋(RS\_TS\_20043)

the module.

Crc\_CalculateC-

StbM\_BusGet-

StbM\_BusSet-

StbM\_FrSet-MasterTiming-

RC8H2F

**8.1.6.2 Optional Interfaces**

**[SWS\_FrTSyn\_00075]**⌈

*API Function Header* 

In this section, all interfaces required by other modules are listed.

*File Description*

If\_CtrlIdx.

Duration FrIf.h Retrieves the Duration of a Macrotick in ns

FrIf\_GetState FrIf.h Get current FrIf state.

*File Description*

Crc\_Length

Det\_ReportError Det.h Service to report development errors.

Base.

the StbM.

FrIf\_Transmit FrIf.h Requests transmission of a PDU.

StbM\_Eth TSyn.h

exclusive area.

VirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced Time Base.

This section defines all interfaces that are required to fulfill an optional functionality of

Crc.h This service makes a CRC8 calculation with the Polynomial 0x2F on

Time tuple (i.e., the Received Time Tuple) to the StbM.

Provides Flexray Timesyn module specific data for a Time Master to

This section defines all interfaces that are required to fulfill a mandatory functionality

41 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

CurrentTime StbM.h Returns the current Time Tuple, status and User Data of the Time

GlobalTime StbM.h Allows the Time Base Provider Modules to forward a new Global

Allows the FrTSyn Module to forward Flexray specific details to the

Returns a time value (Local Time Base derived from Global Time

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time

Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_Main

stamp is outdated on return of the function call).

Data **Tags:**atp.Status=draft

StbM.

User Data.

Function() cycle.

**Tags:**atp.Status=draft

Base) in standard format.

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current Offset Time and

StbM\_Fr TSyn.h

StbM.h

StbM\_FrSet-SlaveTimingData

StbM\_Get-

StbM\_GetTime-

StbM\_GetTime-BaseUpdate-Counter

⌋(RS\_TS\_20043)

CurrentTime StbM.h

BaseStatus StbM.h

42 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

«module» StbM

<span id="page-42-0"></span>**9 Sequence diagrams**

Std\_ReturnType FrIf\_GetState:: FrIf\_GetState(uint8, FrIf\_StateType\*\*)

> get FrIf\_GetMacrotickDuration() and FrIf\_GetCycleLength() during initialization

FrIf\_GetGlobalTime(Std\_ReturnType, uint8, uint8\*\*, uint16\*\*)

FrTSyn\_TriggerTransmit(Std\_ReturnType, PduIdType,

the Virtual Local Time:

PduInfoType\*)

FrIf\_Transmit(SYNC)

Minimize delay, between sampling Flexray Global Time and

 Prevent interruption between FrIf\_GetGlobalTime() and StbM\_GetCurrentVirtualLocalTime().

opt

<span id="page-42-2"></span>**Figure 4: FlexRay Time Synchronization (Time Master)**

[Time Validation enabled]

«module» FrIf

<span id="page-42-1"></span>**9.1 FlexRay Time Synchronization (Time Master)**

«module» FrTSyn

43 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

StbM\_FrSetMasterTimingData (timeBaseId, &measurementData)

FrTSyn\_MainFunction()

measurementData= {sequenceCounter, T0vlt, T0, TSync}

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime (StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\* )

> SyncTimeSec = second portion of T0; SyncTimeNSec = nanosecond portion of T0

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

T1vlt = \*localTimePtr

T0 = Tsync + (T1vlt - T0vlt) + (64 - currentCycle) \* CycleLength – (currentMacroticks \* MacrotickDuration)

Tsync = \*globalTimePtr, T0vlt = \*localTimePtr

Std\_ReturnType StbM\_BusGetCurrentTime (StbM\_SynchronizedTimeBaseType , StbM\_TimeStampType\*,StbM\_VirtualLocalTimeType

FrTSyn\_MainFunction()

[\*FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

\*,StbM\_UserDataType\* )

«module» StbM

StbM\_GetCurrentVirtualLocalTime (StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\* )

T1 = T0 + (CycleLength \* currentCycle) + (MacrotickDuration \* currentMacroticks)

measurementData={sequenceCounter, T1vlt, T0, currentCycle, CurrentMacroticks, FCNT, cycleLength, macrotickDuration,0,0}

StbM\_BusSetGlobalTime(StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const StbM\_UserDataType\*, const StbM\_MeasurementType\*, const StbM\_VirtualLocalTimeType\* )

[FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

StbM\_FrSetSlaveTimingData (timeBaseId, &measurementData)

\*localTimePtr = T1vlt; \*timeStampPtr = T1

T1vlt =\*localTimePtr

T1 = T1 – (CycleLength \* 64) [currentCycle >= FCNT]:

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

FrTSyn\_MainFunction()

T 0

<span id="page-43-0"></span>**9.2 FlexRay Time Synchronization (Time Slave)**

«module» FrTSyn

«module» FrIf

> get FrIf\_GetMacrotickDuration() and FrIf\_GetCycleLength() during initialization

> > opt

[Time Validation enabled]

<span id="page-43-2"></span><span id="page-43-1"></span>**Figure 5: FlexRay Time Synchronization (Time Slave)**

Minimize delay, between sampling Flexray Global Time

FrIf\_GetGlobalTime(Std\_ReturnType, uint8, uint8\*\*, uint16\*\*)

FrIf\_GetState(Std\_ReturnType, uint8, FrIf\_StateType\*\*)

FrTSyn\_RxIndication(SYNC)

 Prevent interruption between FrIf\_GetGlobalTime() and StbM\_GetCurrentVirtualLocalTime().

and the Virtual Local Time:

44 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-44-0"></span>**10 Configuration specification**

Synchronization over FlexRay.

**10.1 How to read this chapter**

<span id="page-44-1"></span>FlexRay.

<span id="page-44-2"></span>*SWS\_BSWGeneral*.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-44-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-44-2) specifies the structure (containers) and the parameters of the Time

Section [10.3](#page-65-0) specifies published information of the Time Synchronization over

For details, refer to the chapter 10.1 "Introduction to configuration specification" in

intend to leave section [10.1](#page-44-1) in the specification to guarantee comprehension.

45 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-45-0"></span>**10.2 Containers and configuration parameters**

<span id="page-45-1"></span>in chapters [7](#page-14-0) and [8.](#page-33-0)

**[SWS\_FrTSyn\_00077]**⌈

Master, Time Slave and Time Gateway.

*SWS Item* **ECUC\_FrTSyn\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name FrTSyn*

FrTSynGlobalTimeDomain 1..\*

*Post-Build Variant Support* true

**10.2.1 Variants**

⌋(RS\_TS\_20046)

**10.2.2 FrTSyn**

*Included Containers* 

The following sections summarize all configuration parameters of the Time

Synchronization over FlexRay. The detailed meaning of the parameters is described

The Time Synchronization over FlexRay shall support the configuration for Time

The module supports different post-build variants (previously known as post-build

*Module Description* This represents the specific configuration variant for the TSyn on Flexray.

FrTSynGeneral 1 This container holds the general parameters of the Flexray-

domain exists.

domains and sub-domains.

specific Synchronized Time-base Manager

This represents the existence of a global time domain on Flexray. The FrTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the FrTSyn exists it is assumed that at least one global time

<span id="page-45-2"></span>selectable configuration sets), but not post-build loadable configuration.

46 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSynDevErrorDetect: EcucBooleanParamDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+parameter

+parameter

FrTSynMainFunctionPeriod: EcucFloatParamDef

FrTSynVersionInfoApi: EcucBooleanParamDef

FrTSynTimeValidationSupport: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

+parameter

+parameter

min = 0

max = INF

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-46-0"></span>**10.2.3 FrTSynGeneral**

*Configuration Parameters* 

*SWS Item* **ECUC\_FrTSyn\_00003 :** 

*SWS Item* **ECUC\_FrTSyn\_00002 :**  *Name* FrTSynDevErrorDetect

*Container Name* FrTSynGeneral

*Parent Container* FrTSynGeneral

*Parent Container* FrTSyn

+container

47 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

true: detection and notification is enabled.

*Description* This container holds the general parameters of the Flexray-specific Synchronized Time-base Manager

*Description* Switches the development error detection and notification on or off.

false: detection and notification is disabled.

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* FrTSynGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrTSynGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTSyn\_00040 :**  *Name* FrTSynTimeValidationSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTSyn\_00019 :**  *Name* FrTSynVersionInfoApi *Parent Container* FrTSynGeneral

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTSyn\_00016 :**  *Name* FrTSynMainFunctionPeriod

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches support for Time Validation on or off.

*Value Configuration Class Pre-compile time* X All Variants

deactivated.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-47-1"></span>*Link time* -- *Post-build time* --

*Description* Schedule period of the main function FrTSyn\_MainFunction. Unit: [s].

<span id="page-47-0"></span>*Link time* -- *Post-build time* --

true: Time Validation is enabled.

false:Time Validation is disabled.

48 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the version information API (FrTSyn\_GetVersionInfo).

True: version information API activated False: version information API

This represents the existence of a global time domain on Flexray. The FrTSyn module can administrate several global time domains at the same

If the FrTSyn exists it is assumed that at least one global time domain

time that in itself form a hierarchy of domains and sub-domains.

dependency: Only valid if FrTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the

Authentication Code (TMAC). If 0, no message authentication will be used.

*Description* Enables/disables time recording for Time Validation for a specific Time

*No Included Containers* 

*Description* 

<span id="page-48-0"></span>**10.2.4 FrTSynGlobalTimeDomain**

*Parent Container* FrTSyn

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00004 :**  *Container Name* FrTSynGlobalTimeDomain

*SWS Item* **ECUC\_FrTSyn\_00041 :**  *Name* FrTSynEnableTimeValidation *Parent Container* FrTSynGlobalTimeDomain

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTSyn\_00005 :**  *Name* FrTSynGlobalTimeDomainId *Parent Container* FrTSynGlobalTimeDomain *Description* The global time domain ID.

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTSyn\_00034 :** 

*Parent Container* FrTSynGlobalTimeDomain

exists.

Domain.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* FrTSynGlobalTimeSecureTmacLength

**Tags:**

*Link time* -- *Post-build time* --

referenced Time Base in the StbM.

*Link time* -- *Post-build time* --

49 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Description* Represents the number of bytes for the used Truncated Message

true: use at least 32 byte for Timesync messages (depending on

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may not exist on the

identification of data elements due to CRC calculation and

identification of data elements due to CRC calculation and

The DataIDList for OFS messages ensures the

The DataIDList for SYNC messages ensures the

message authentication process.

message authentication process.

false: use always 16 byte for Timesync messages

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

configuration)

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

FrTSynGlobalTimeMaster 0..1

FrTSynGlobalTimeOfsDataIDList 0..1

<sup>t</sup>0..1

FrTSynGlobalTimeSyncDataIDLis

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* 

*Range* 0 .. 16 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTSyn\_00035 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTSyn\_00018 :** 

*Parent Container* FrTSynGlobalTimeDomain

*Name* FrTSynSynchronizedTimeBaseRef

*Name* FrTSynUseExtendedMsgFormat *Parent Container* FrTSynGlobalTimeDomain

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency*

50 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSynGlobalTimeSlave 0..1 This represents the time slave for the enclosing global time domain.

configured ECU.

+destination

FrTSynSynchronizedTimeBaseRef: EcucReferenceDef

FrTSynGlobalTimeDomainId: EcucIntegerParamDef

FrTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

FrTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

FrTSynGlobalTimeMaster: EcucParamConfContainerDef

FrTSynGlobalTimeSlave: EcucParamConfContainerDef

FrTSynGlobalTimeSecureTmacLength: EcucIntegerParamDef

FrTSynUseExtendedMsgFormat: EcucBooleanParamDef

FrTSynEnableTimeValidation: EcucBooleanParamDef

requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 16 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+parameter

<span id="page-50-1"></span>+parameter

<span id="page-50-0"></span>**10.2.5 FrTSynGlobalTimeSyncDataIDList**

*SWS Item* **ECUC\_FrTSyn\_00023 :** 

+parameter

+subContainer

+subContainer

+parameter

+reference

min = 0 max = 31 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

51 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR CP R19-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Element of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message authentication

elements due to CRC calculation and message authentication process.

*Container Name* FrTSynGlobalTimeSyncDataIDList

*Description* The DataIDList for SYNC messages ensures the identification of data

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

process.

*Parent Container* FrTSynGlobalTimeDomain

*Post-Build Variant* 

*Class* 

*Multiplicity* true

FrTSynGlobalTimeSyncDataIDListElemen

<sup>t</sup><sup>16</sup>

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

52 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSyn: EcucModuleDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimeSyncDataIDListElement: EcucParamConfContainerDef

<span id="page-52-0"></span>**10.2.6 FrTSynGlobalTimeSyncDataIDListElement**

*Parent Container* FrTSynGlobalTimeSyncDataIDList

process.

*Container Name* FrTSynGlobalTimeSyncDataIDListElement

*SWS Item* **ECUC\_FrTSyn\_00025 :** 

FrTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

*Description* 

*Configuration Parameters* 

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

53 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR CP R19-11

FrTSynGlobalTimeSyncDataIDListIndex: EcucIntegerParamDef

FrTSynGlobalTimeSyncDataIDListValue: EcucIntegerParamDef

min = 0 max = 15

+parameter

+parameter

min = 0 max = 255

Element of the DataIDList for SYNC messages ensures the identification of

data elements due to CRC calculation and message authentication

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

elements due to CRC calculation and message authentication process.

ensures the identification of data elements due to

*SWS Item* **ECUC\_FrTSyn\_00026 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTSyn\_00027 :** 

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

FrTSynGlobalTimeOfsDataIDListElemen

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-53-0"></span>**10.2.7 FrTSynGlobalTimeOfsDataIDList**

*SWS Item* **ECUC\_FrTSyn\_00024 :** 

*Container Name* FrTSynGlobalTimeOfsDataIDList *Parent Container* FrTSynGlobalTimeDomain

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrTSynGlobalTimeSyncDataIDListIndex *Parent Container* FrTSynGlobalTimeSyncDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Name* FrTSynGlobalTimeSyncDataIDListValue *Parent Container* FrTSynGlobalTimeSyncDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Index of the DataIDList for SYNC messages ensures the identification of

*Description* Value of the DataIDList for SYNC messages ensures the identification of

54 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

t 16 Element of the DataIDList for OFS messages

*Description* The DataIDList for OFS messages ensures the identification of data

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

process.

FrTSyn: EcucModuleDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

FrTSynGlobalTimeOfsDataIDListElement: EcucParamConfContainerDef

<span id="page-54-0"></span>**10.2.8 FrTSynGlobalTimeOfsDataIDListElement**

*SWS Item* **ECUC\_FrTSyn\_00028 :** 

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

CRC calculation and message authentication

FrTSynGlobalTimeOfsDataIDListIndex: EcucIntegerParamDef

FrTSynGlobalTimeOfsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

55 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

+parameter

+parameter

Element of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may

*Container Name* FrTSynGlobalTimeOfsDataIDListElement

process.

*Name* FrTSynGlobalTimeOfsDataIDListIndex *Parent Container* FrTSynGlobalTimeOfsDataIDListElement

process.

*Name* FrTSynGlobalTimeOfsDataIDListValue *Parent Container* FrTSynGlobalTimeOfsDataIDListElement

process.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Value of the DataIDList for OFS messages ensures the identification of

*Description* Index of the DataIDList for OFS messages ensures the identification of

*Parent Container* FrTSynGlobalTimeOfsDataIDList

*SWS Item* **ECUC\_FrTSyn\_00029 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTSyn\_00030 :** 

*Type* EcucIntegerParamDef

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Post-Build Variant* 

*Multiplicity* true

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-55-0"></span>**10.2.9 FrTSynGlobalTimeMaster**

*SWS Item* **ECUC\_FrTSyn\_00006 :**  *Container Name* FrTSynGlobalTimeMaster *Parent Container* FrTSynGlobalTimeDomain

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

56 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

not exist on the configured ECU.

*Multiplicity Configuration Pre-compile time* X All Variants

transmission takes place, after an immediate transmission before. Unit:

OFS messages compared to a message before with the same PDU. Unit:

CRC is not supported.

CRC is supported.

*Class Link time* --

seconds

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_FrTSyn\_00032 :**  *Name* FrTSynCyclicMsgResumeTime *Parent Container* FrTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTSyn\_00033 :** 

*Parent Container* FrTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*Name* FrTSynGlobalTimeDebounceTime

seconds

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-56-1"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether or not CRC is supported.

*Link time* -- *Post-build time* --

*Range* CRC\_NOT\_SUPPORTED This represents a configuration where

*Pre-compile time* X All Variants

CRC\_SUPPORTED This represents a configuration where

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

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00013 :** 

*Parent Container* FrTSynGlobalTimeMaster

*Type* EcucEnumerationParamDef

<span id="page-56-0"></span>scope: local

*SWS Item* **ECUC\_FrTSyn\_00014 :** 

*Name* FrTSynGlobalTimeTxCrcSecured

*Range* [0 .. INF]

*Scope / Dependency* scope: local

<span id="page-56-3"></span>*Post-build time* --

*Description* Defines the time where the 1st regular cycle time based message

<span id="page-56-2"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of a TX debounce time for SYNC and

57 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

calculate the TMAC.

calculate any TMAC.

This container carries all properties required to configure the PDU sent by the global time master for the given global time

*Name* FrTSynGlobalTimeTxPeriod *Parent Container* FrTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTSyn\_00031 :**  *Name* FrTSynImmediateTimeSync *Parent Container* FrTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

FrTSynGlobalTimeMasterPd

*Configuration* 

*Value* 

*Class* 

u

*Scope / Dependency* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00036 :**  *Name* FrTSynTxTmacCalculated *Parent Container* FrTSynGlobalTimeMaster

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

1

atp.Status=draft

*Description* This represents the TX period. Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-57-0"></span>*Link time* -- *Post-build time* --

within FrTSyn\_MainFunction().

*Link time* -- *Post-build time* --

*Description* This parameter controls whether or not TMAC calculation shall be supported.

*Range* TMAC\_CALCULATED The Timesync module shall

*Link time* -- *Post-build time* --

domain.

*Pre-compile time* X All Variants

TMAC\_NOT\_CALCULATED The Timesync module shall not

*Description* Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter()

58 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

+literal

+literal

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

59 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSynGlobalTimeTxPeriod: EcucFloatParamDef

FrTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

FrTSynImmediateTimeSync: EcucBooleanParamDef

FrTSynCyclicMsgResumeTime: EcucFloatParamDef

FrTSynGlobalTimeDebounceTime: EcucFloatParamDef

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

> FrTSynTxTmacCalculated: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

min = 0.0 max = INF

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP R19-11

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

> TMAC\_CALCULATED: EcucEnumerationLiteralDef

TMAC\_NOT\_CALCULATED: EcucEnumerationLiteralDef

+literal

+literal

CRC\_SUPPORTED: EcucEnumerationLiteralDef

*Description* This container carries all properties required to configure the PDU sent by

*Description* This represents the handle ID of the PDU that contains the global time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This represents the reference to the Pdu taken to transmit the global time

information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to receive the

*Link time* -- *Post-build time* --

the global time master for the given global time domain.

<span id="page-59-0"></span>**10.2.10 FrTSynGlobalTimeMasterPdu**

*SWS Item* **ECUC\_FrTSyn\_00008 :**  *Container Name* FrTSynGlobalTimeMasterPdu *Parent Container* FrTSynGlobalTimeMaster

*SWS Item* **ECUC\_FrTSyn\_00007 :** 

*Name* FrTSynGlobalTimeMasterHandleId *Parent Container* FrTSynGlobalTimeMasterPdu

information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-59-1"></span>**10.2.11 FrTSynGlobalTimeSlave**

*SWS Item* **ECUC\_FrTSyn\_00010 :**  *Container Name* FrTSynGlobalTimeSlave *Parent Container* FrTSynGlobalTimeDomain

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00020 :**  *Name* FrTSynGlobalTimePduRef *Parent Container* FrTSynGlobalTimeMasterPdu

*Type* Reference to [ Pdu ]

Pdu.

60 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* This represents the time slave for the enclosing global time domain.

*Link time* --

time for received SYNC and OFS messages compared to a message before with the same PDU. If PDUs are received more often in between

the Sequence Counter between two SYNC resp. two OFS messages.

*Post-build time* --

*Description* This parameter represents the configuration of a minimum message gap

than this parameter allows, they shall be ignored.

*Configuration Parameters* 

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00017 :** 

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00038 :**  *Name* FrTSynGlobalTimeMinMsgGap *Parent Container* FrTSynGlobalTimeSlave

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTSyn\_00022 :** 

*Parent Container* FrTSynGlobalTimeSlave

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTSyn\_00039 :**

*Parent Container* FrTSynGlobalTimeSlave

*Type* EcucFloatParamDef

*Name* FrTSynGlobalTimeTmacTimeout

*Description* Rx timeout for the TMAC message.

Unit:seconds **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

Unit: seconds

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* FrTSynGlobalTimeSequenceCounterJumpWidth

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The SequenceCounterJumpWidth specifies the maximum allowed gap of

**Tags:**

61 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Name* FrTSynRxCrcValidated *Parent Container* FrTSynGlobalTimeSlave

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrTSyn\_00037 :**  *Name* FrTSynRxTmacValidated *Parent Container* FrTSynGlobalTimeSlave

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

atp.Status=draft

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* This parameter controls whether or not CRC validation shall be supported.

*Range* CRC\_IGNORED The Timesync module accepts Time

*Pre-compile time* X All Variants

*Description* This parameter controls whether or not TMAC validation shall be supported.

*Range* TMAC\_NOT\_VALIDATED The Timesync module shall not

TMAC\_VALIDATED The Timesync module shall validate

*Link time* -- *Post-build time* --

CRC\_NOT\_VALIDATED The Timesync module accepts only

CRC\_OPTIONAL The Timesync module accepts only

CRC\_VALIDATED The Timesync module accepts only

ignored.

ignored.

62 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* -- AUTOSAR CP R19-11

Synchronization messages, which are

CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

Time Synchronization messages, which are not CRC secured. All other Time Synchronization messages are

are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization

Time Synchronization messages, which are CRC secured and have the

correct CRC. All other Time Synchronization messages are

validate the TMAC.

the TMAC.

messages are ignored.

Time Synchronization messages which

This container carries all properties required to configure the PDU received by the time slave for the given global time

*Included Containers* 

FrTSynGlobalTimeSlavePdu 1

*Container Name Multiplicity Scope / Dependency* 

domain.

63 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

CRC\_IGNORED: EcucEnumerationLiteralDef

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_VALIDATED: EcucEnumerationLiteralDef

CRC\_OPTIONAL: EcucEnumerationLiteralDef

> TMAC\_VALIDATED: EcucEnumerationLiteralDef

> TMAC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

+literal

+literal

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

64 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSynRxCrcValidated: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

+literal

+literal

+literal

+literal

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef

FrTSynRxTmacValidated: EcucEnumerationParamDef

FrTSynGlobalTimeMinMsgGap: EcucFloatParamDef

FrTSynGlobalTimeTmacTimeout: EcucFloatParamDef

min = 1 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

*Description* This container carries all properties required to configure the PDU received by the time slave for the given global time domain.

*Description* This represents the handle ID of the PDU that contains the global time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This represents the reference to the Pdu taken to transmit the global time

information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to receive the

*Link time* -- *Post-build time* --

<span id="page-64-0"></span>**10.2.12 FrTSynGlobalTimeSlavePdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00021 :**  *Name* FrTSynGlobalTimePduRef *Parent Container* FrTSynGlobalTimeSlavePdu

*Type* Reference to [ Pdu ]

Pdu.

*SWS Item* **ECUC\_FrTSyn\_00012 :**  *Container Name* FrTSynGlobalTimeSlavePdu *Parent Container* FrTSynGlobalTimeSlave

*SWS Item* **ECUC\_FrTSyn\_00011 :** 

*Name* FrTSynGlobalTimeSlaveHandleId *Parent Container* FrTSynGlobalTimeSlavePdu

information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

65 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +reference

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

For details, refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*.

+destination

+parameter +parameter

+subContainer +subContainer

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+container

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeMasterHandleId: EcucIntegerParamDef

<span id="page-65-0"></span>**10.3 Published Information**

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

66 of 66 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR CP R19-11

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true