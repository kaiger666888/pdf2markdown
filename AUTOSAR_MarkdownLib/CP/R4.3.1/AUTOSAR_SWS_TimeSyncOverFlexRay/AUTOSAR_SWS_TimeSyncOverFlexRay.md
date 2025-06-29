Synchronization over FlexRay

Minor corrections / clarifications / editorial changes; For details please refer to the

 Offset message formats changed Immediate Time Synchronization

FRTSYN\_E\_INVALID\_PDU\_SDU\_I

FRTSYN\_E\_INVALID\_PDUID FlexRay communication state

(FrIf\_GetPOCStatus replaced by

message transmission Various enhancements and

ChangeDocumentation

corrections

D replaced by

FrIf\_GetState)

Initial Release

handling simplified

Error code

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 675

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

1 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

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

2 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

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

5 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

6 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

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

7 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

[1] Requirements on Synchronized Time-Base Manager AUTOSAR\_SRS\_SynchronizedTimeBaseManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-7-4"></span>[3] General Specification of Basic Software Modules

<span id="page-7-3"></span>[4] Specification of Synchronized Time-Base Manager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_CRCLibrary.pdf

AUTOSAR\_SWS\_FlexRayInterface.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[8] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager.pdf

[6] Specification of FlexRay Interface

[7] Specification of Default Error Tracer

<span id="page-7-2"></span>**3.2 Related specification**

[\[3\]\)](#page-7-4) which is also valid for FrTSyn.

<span id="page-7-1"></span>**3.1 Input documents**

[2] Layered Software Architecture

<span id="page-7-5"></span>[5] Specification of CRC Routines

8 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General

Thus, the General Specification on Basic Software (SWS BSW General) shall be

considered additionally and as required specification for FrTSyn.

<span id="page-8-0"></span>**4 Constraints and assumptions**

reference clock with a worst-case accuracy of 10µs.

<span id="page-8-2"></span>supported time value is 4294967295 seconds (2<sup>32</sup>

**4.2 Applicability to car domains**

Time Masters, Time Gateways and Time Slaves shall work with a Time Base

The Time Base in the OFS messages is limited to 32 bit, wherefore the maximum

Systems requiring a common Time Base to ECUs independent to which bus system

-1).

<span id="page-8-1"></span>**4.1 Limitations**

the ECU is connected.

9 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSyn «generic\_interface»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

«optional»

«realize»

<span id="page-9-0"></span>**5 Dependencies to other modules**

«mandatory»

«mandatory»

«mandatory»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

**Figure 2: Module dependencies of the FrTSyn module**

StbM – Get and set the current time value

«mandatory»

Default Error Tracer (DET).

FrIf\_GetGlobalTime

FrIf\_GetState

FrIf\_GetMacrotickDuration

FrIf\_GetMacroticksPerCycle

Det\_ReportError

«generic\_interface» Transmit

+FrIf

Crc\_CalculateCRC8H2F

StbM\_GetOffset

StbM\_GetCurrentTime

StbM\_BusSetGlobalTime

The Time Synchronization over FlexRay (FrTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the FlexRay Interface (FrIf) and the

«module»

10 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

RxIndication

«generic\_interface» TriggerTransmit

FrTSyn\_GetVersionInfo

FrTSyn\_Init

FrTSyn\_MainFunction

FrTSyn\_SetTransmissionMode

FrTSyn\_Types

StbM\_GetTimeBaseUpdateCounter

StbM\_GetTimeBaseStatus

 FrIf – Receiving and transmitting messages BswM – Coordination of network access (via FrTSyn\_SetTransmissionMode()) DET – Reporting of development errors

<span id="page-10-1"></span><span id="page-10-0"></span>**5.1 File structure**

**5.1.1 Code file structure**

**5.1.2 Header file structure**

**[SWS\_FrTSyn\_00002]**⌈

⌋(SRS\_BSW\_00301, SRS\_BSW\_00456)

defined below.

FlexRay.

<span id="page-10-2"></span>[\[3\].](#page-7-4)

11 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

Besides the files defined in section 5.1.7 "Header file structure" of the SWS BSW General [\[3\],](#page-7-4) the Time Synchronization over FlexRay needs to include the files

The following picture shows the include hierarchy of the Time Synchronization over

The implementation header files shall include *ComStack\_Types.h*.

12 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

**Figure 3: File structure of FrTSyn**

SWS\_FrTSyn\_00058, SWS\_FrTSyn\_00067, SWS\_FrTSyn\_00070, SWS\_FrTSyn\_00095

SWS\_FrTSyn\_00004, SWS\_FrTSyn\_00067, SWS\_FrTSyn\_00070, SWS\_FrTSyn\_00095

SWS\_FrTSyn\_00003, SWS\_FrTSyn\_00005

SWS\_FrTSyn\_00003, SWS\_FrTSyn\_00005

SWS\_FrTSyn\_00019, SWS\_FrTSyn\_00023, SWS\_FrTSyn\_00026, SWS\_FrTSyn\_00027, SWS\_FrTSyn\_00084, SWS\_FrTSyn\_00085, SWS\_FrTSyn\_00086, SWS\_FrTSyn\_00087, SWS\_FrTSyn\_00088, SWS\_FrTSyn\_00089, SWS\_FrTSyn\_00090, SWS\_FrTSyn\_00091,

SWS\_FrTSyn\_00041, SWS\_FrTSyn\_00045, SWS\_FrTSyn\_00078, SWS\_FrTSyn\_00094

SWS\_FrTSyn\_00006, SWS\_FrTSyn\_00014, SWS\_FrTSyn\_00015, SWS\_FrTSyn\_00021, SWS\_FrTSyn\_00025, SWS\_FrTSyn\_00030, SWS\_FrTSyn\_00031, SWS\_FrTSyn\_00035, SWS\_FrTSyn\_00036, SWS\_FrTSyn\_00078, SWS\_FrTSyn\_00079, SWS\_FrTSyn\_00080

SWS\_FrTSyn\_00015, SWS\_FrTSyn\_00038, SWS\_FrTSyn\_00041, SWS\_FrTSyn\_00042, SWS\_FrTSyn\_00045, SWS\_FrTSyn\_00048, SWS\_FrTSyn\_00049, SWS\_FrTSyn\_00050, SWS\_FrTSyn\_00054, SWS\_FrTSyn\_00055, SWS\_FrTSyn\_00057, SWS\_FrTSyn\_00058, SWS\_FrTSyn\_00080, SWS\_FrTSyn\_00081,

SWS\_FrTSyn\_00002

SWS\_FrTSyn\_00059

SWS\_FrTSyn\_00002

SWS\_FrTSyn\_00093

<span id="page-12-0"></span>**6 Requirements traceability**

information

Software Modules shall only import the necessary

Software Modules shall check passed API parameters for validity

development errors

defined in order to harmonize BSW Modules

as Time Slave

the Local Time Base with 0 at startup if configured

the Global Time Base with a configurable startup value if configured as Time

module shall trigger Time Base Synchronization

module shall provide a Time Base after reception

of a valid protocol information

module shall support means to protect the Time Synchronization protocol

Module shall detect and handle timeout and integrity errors in the Time Synchronization protocol

notifications

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00456 - A Header file shall be

SRS\_StbM\_20018 The StbM shall initialize

SRS\_StbM\_20019 The StbM shall initialize

Master

transmission

SRS\_StbM\_20039 The FlexRay Timesync

SRS\_StbM\_20040 The FlexRay Timesync

SRS\_StbM\_20041 The FlexRay Timesync

SRS\_StbM\_20042 The FlexRay Timesync

**Requirement Description Satisfied by**

13 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

SWS\_FrTSyn\_00082, SWS\_FrTSyn\_00094

SWS\_FrTSyn\_00007, SWS\_FrTSyn\_00009, SWS\_FrTSyn\_00010, SWS\_FrTSyn\_00014, SWS\_FrTSyn\_00015, SWS\_FrTSyn\_00018, SWS\_FrTSyn\_00019, SWS\_FrTSyn\_00020, SWS\_FrTSyn\_00021, SWS\_FrTSyn\_00026, SWS\_FrTSyn\_00027, SWS\_FrTSyn\_00028, SWS\_FrTSyn\_00030, SWS\_FrTSyn\_00031, SWS\_FrTSyn\_00035, SWS\_FrTSyn\_00036, SWS\_FrTSyn\_00037, SWS\_FrTSyn\_00038, SWS\_FrTSyn\_00039, SWS\_FrTSyn\_00040, SWS\_FrTSyn\_00041, SWS\_FrTSyn\_00046, SWS\_FrTSyn\_00048, SWS\_FrTSyn\_00049, SWS\_FrTSyn\_00050, SWS\_FrTSyn\_00054, SWS\_FrTSyn\_00055, SWS\_FrTSyn\_00056, SWS\_FrTSyn\_00057, SWS\_FrTSyn\_00060, SWS\_FrTSyn\_00061, SWS\_FrTSyn\_00062, SWS\_FrTSyn\_00063, SWS\_FrTSyn\_00064, SWS\_FrTSyn\_00065, SWS\_FrTSyn\_00066, SWS\_FrTSyn\_00069, SWS\_FrTSyn\_00071, SWS\_FrTSyn\_00072, SWS\_FrTSyn\_00074, SWS\_FrTSyn\_00075, SWS\_FrTSyn\_00081

SWS\_FrTSyn\_00007, SWS\_FrTSyn\_00009, SWS\_FrTSyn\_00010, SWS\_FrTSyn\_00020, SWS\_FrTSyn\_00022, SWS\_FrTSyn\_00023, SWS\_FrTSyn\_00025, SWS\_FrTSyn\_00026, SWS\_FrTSyn\_00027, SWS\_FrTSyn\_00029, SWS\_FrTSyn\_00030, SWS\_FrTSyn\_00031, SWS\_FrTSyn\_00035, SWS\_FrTSyn\_00036, SWS\_FrTSyn\_00037, SWS\_FrTSyn\_00042, SWS\_FrTSyn\_00043, SWS\_FrTSyn\_00044, SWS\_FrTSyn\_00045, SWS\_FrTSyn\_00047, SWS\_FrTSyn\_00048, SWS\_FrTSyn\_00049, SWS\_FrTSyn\_00050, SWS\_FrTSyn\_00054, SWS\_FrTSyn\_00055, SWS\_FrTSyn\_00056, SWS\_FrTSyn\_00057, SWS\_FrTSyn\_00079, SWS\_FrTSyn\_00080, SWS\_FrTSyn\_00082

SWS\_FrTSyn\_00010, SWS\_FrTSyn\_00011, SWS\_FrTSyn\_00012, SWS\_FrTSyn\_00013

SWS\_FrTSyn\_00077

SWS\_FrTSyn\_00092

SRS\_StbM\_20043 The FlexRay Timesync

FlexRay

SRS\_StbM\_20044 The FlexRay Timesync

SRS\_StbM\_20045 The FlexRay Timesync

SRS\_StbM\_20046 The FlexRay Timesync

Base

SRS\_StbM\_20057 The StbM shall provide

application

module shall use the time

synchronization protocol to transmit and receive an

module shall support user specific data within the time measurement and synchronization protocol

configuration shall allow the FrTSyn to support different roles for a Time

measurement data to the

measurement and

offset value

module shall support a protocol for precise time measurement and synchronization over

14 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

This chapter defines the behavior of the Time Synchronization over FlexRay. The API of the module is defined in chapter [8,](#page-30-0) while the configuration is defined in chapter

The Time Synchronization over FlexRay is responsible to ensure the collection and

This section contains description of auxiliary functionality of the Time Synchronization

The Time Synchronization over FlexRay is initialized via FrTSyn\_Init(). Except for FrTSyn\_GetVersionInfo() and FrTSyn\_Init(), the API functions of the Time Synchronization over FlexRay may only be called when the module has been

A call to FrTSyn\_Init() initializes all internal variables and sets the Time

When DET reporting is enabled (see FrTSynDevErrorDetect), the Time

Synchronization over FlexRay shall call Det\_ReportError() with the error code FRTSYN\_E\_UNINIT when any API other than FrTSyn\_GetVersionInfo() or

When FrTSyn\_Init() is called in initialized state, the Time Synchronization over

Synchronization over FlexRay to the initialized state.

FrTSyn\_Init() is called in uninitialized state.

FlexRay shall re-initialize its internal variables. ⌋(SRS\_StbM\_20018, SRS\_StbM\_20019)

The Sequence Counter (*SC*) shall be initialized with 0.

⌋(SRS\_StbM\_20018, SRS\_StbM\_20019)

distribution of Synchronized Time information across the FlexRay network. It interacts with the StbM and provides all FlexRay specific functions to the StbM.

<span id="page-14-2"></span>Time Synchronization principles and common wording is described in [\[4\].](#page-7-3)

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-1"></span>[10.](#page-38-0)

**7.1 Overview**

<span id="page-14-3"></span>over FlexRay.

**7.2.1 Initialization**

properly initialized.

**[SWS\_FrTSyn\_00003]**⌈

**[SWS\_FrTSyn\_00004]**⌈

⌋(SRS\_BSW\_00337)

**[SWS\_FrTSyn\_00005]**⌈

**[SWS\_FrTSyn\_00006]**⌈

⌋(SRS\_StbM\_20041)

**7.2 Module Handling**

15 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

The FrTSyn module shall call FrIf\_GetGlobalTime() only if FrIf\_GetState()

returns FRIF\_STATE\_ONLINE. This is to ensure that FrIf\_GetGlobalTime returns valid time information, i.e. that the FlexRay communication controller is

SYNC and OFS messages may share the same FR PDU by using a multiplexed

For different Time Domains the same FR PDU may be used if Time Synchronization

For different Time Domains different FR PDUs shall be used if Time Synchronization

The usage of *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle *CRC* secured time synchronization messages if the receiver does not support the *CRC* calculation. Hence it might be possible, that a receiver is just using the given Time Base value,

The byte order for time values inside Time Synchronization messages is "Big

signal group. The multiplexer is located in Byte 0, named "*Type*".

messages are sent by the same Time Master or Time Gateway.

messages are sent by different Time Masters or Time Gateways.

⌋(SRS\_StbM\_20043, SRS\_StbM\_20044, SRS\_StbM\_20045)

<span id="page-15-0"></span>**7.2.2 FlexRay Interface**

**[SWS\_FrTSyn\_00078]**⌈

<span id="page-15-1"></span>**7.3 Message Format**

without evaluating the *CRC*.

⌋(SRS\_StbM\_20043, SRS\_StbM\_20044)

⌋(SRS\_StbM\_20043, SRS\_StbM\_20044)

**[SWS\_FrTSyn\_00007]**⌈

**[SWS\_FrTSyn\_00009]**⌈ The PayloadLength is 16.

**[SWS\_FrTSyn\_00010]**⌈

**[SWS\_FrTSyn\_00011]**⌈

⌋(SRS\_StbM\_20045)

⌋(SRS\_StbM\_20045)

**[SWS\_FrTSyn\_00012]**⌈

Endian".

format.

messages.

synchronous to the FlexRay global time. ⌋(SRS\_StbM\_20040, SRS\_StbM\_20041)

16 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

User Data shall be written consistently to outgoing Time Synchronization messages.

Time Synchronization messages contain User Data according to the given message

User Data shall be read consistently from the incoming Time Synchronization

User Data shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0

mapped to StbM\_UserDataType.userByte0 etc.). Afterwards StbM\_UserDataType.userDataLength shall be set accordingly.

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 12-15: *SyncTimeNSec* = 32 Bit time value in nanoseconds

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

<span id="page-16-1"></span>Byte 12-15: *SyncTimeNSec* = 32 Bit time value in nanoseconds ⌋(SRS\_StbM\_20041, SRS\_StbM\_20042, SRS\_StbM\_20043)

Byte 3: *FCNT* = FlexRay Cycle Counter from 0 to 63 (Bit 7 to Bit 2)

Byte 3: *FCNT* = FlexRay Cycle Counter from 0 to 63 (Bit 7 to Bit 2)

**[SWS\_FrTSyn\_00013]**⌈

<span id="page-16-0"></span>⌋(SRS\_StbM\_20045)

**7.3.1 SYNC message**

**[SWS\_FrTSyn\_00014]**⌈

Byte 0: *Type* = 0x10

**[SWS\_FrTSyn\_00015]**⌈

Byte 0: Type = 0x20

Byte 1: *CRC*

**7.3.2 OFS message**

etc.).

SYNC not CRC secured message format:

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 6-11: *SyncTimeSec* = 48 Bit time value in seconds

reserved (Bit 0), default: 0

Byte 2: *D* = Time Domain 0 to 15 (Bit 7 to Bit 4)

*SyncToGTM* = 0

Byte 6-11: *SyncTimeSec* = 48 Bit time value in seconds

reserved (Bit 0), default: 0

Byte 1: User Byte 2, default: 0

*SGW* (Bit 1)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0

⌋(SRS\_StbM\_20041, SRS\_StbM\_20043)

SYNC CRC secured message format:

*SGW* (Bit 1)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0

17 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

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

Byte 3: reserved (Bit 7 to Bit 2), default: 0

Byte 3: reserved (Bit 7 to Bit 2), default: 0

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 8-11: *OfsTimeSec* = 32 Bit offset time value in seconds

Byte 12-15: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

*SC* = Sequence Counter (Bit 3 to Bit 0)

*SyncToSubDomain* = 1

Byte 8-11: *OfsTimeSec* = 32 Bit offset time value in seconds

<span id="page-17-0"></span>⌋(SRS\_StbM\_20041, SRS\_StbM\_20042, SRS\_StbM\_20044)

communication network, being a source for this Time Base.

Byte 12-15: *OfsTimeNSec* = 32 Bit offset time value in nanoseconds

Byte 1: User Byte 2, default: 0

*SGW* (Bit 1)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0 Byte 6: reserved, default: 0 Byte 7: reserved, default: 0

⌋(SRS\_StbM\_20041, SRS\_StbM\_20044)

OFS CRC secured message format:

*SGW* (Bit 1)

Byte 4: User Byte 0, default: 0 Byte 5: User Byte 1, default: 0 Byte 6: reserved, default: 0 Byte 7: reserved, default: 0

**7.4 Acting as Time Master**

**[SWS\_FrTSyn\_00080]**⌈

Byte 0: Type = 0x44

Byte 1: *CRC*

18 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master. A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted,

that an ECU could be Time Master (or even Global Time Master) for one Time Base

and Time Slave for another Time Base.

**Figure 4: Terminology Example**

**[SWS\_FrTSyn\_00018]**⌈

⌋(SRS\_StbM\_20043)

**[SWS\_FrTSyn\_00019]**⌈

**[SWS\_FrTSyn\_00021]**⌈

Domain.

<span id="page-18-0"></span>**7.4.1 SYNC message processing**

19 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

A Time Synchronization message sequence consists of a SYNC message per Time

For each configured Time Master (FrTSynGlobalTimeMaster) the FrTSyn module

FrTSynGlobalTimeTxPeriod (**[ECUC\\_FrTSyn\\_00014 :](#page-48-0)** ) including the time value, which will be valid at the start of the next FlexRay cycle 0 (see [Figure 5: Master FR](#page-36-2)  [SYNC\)](#page-36-2) and User Data, if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set and FrTSynGlobalTimeTxPeriod is unequal to 0 and if the associated

shall periodically transmit SYNC messages with the cycle

cyclicMsgResumeCounter is not running (see [7.4.5\)](#page-20-1).

⌋(SRS\_StbM\_20039, SRS\_StbM\_20043)

SYNC not CRC secured message

SYNC CRC secured message

OFS not CRC secured message

OFS CRC secured message

Depending on FrTSynGlobalTimeTxCrcSecured (**[ECUC\\_FrTSyn\\_00013 :](#page-48-1)** ) the

An offset message sequence consists of an OFS message per Time Domain.

set and FrTSynGlobalTimeTxPeriod is unequal to 0 and if the associated

For each configured Time Master (FrTSynGlobalTimeMaster) the FrTSyn module

FrTSynGlobalTimeTxPeriod (**[ECUC\\_FrTSyn\\_00014 :](#page-48-0)** ) including the Offset Time value and User Data, if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is

Depending on FrTSynGlobalTimeTxCrcSecured (**[ECUC\\_FrTSyn\\_00013 :](#page-48-1)** ) the

SYNC message shall be of type:

FrTSynGlobalTimeTxCrcSecured SYNC CRC\_NOT\_SUPPORTED 0x10

CRC\_SUPPORTED 0x20

shall periodically transmit OFS messages with the cycle

cyclicMsgResumeCounter is not running (see [7.4.5\)](#page-20-1).

FrTSynGlobalTimeTxCrcSecured OFS CRC\_NOT\_SUPPORTED 0x34

CRC\_SUPPORTED 0x44

<span id="page-19-1"></span>⌋(SRS\_StbM\_20041, SRS\_StbM\_20044)

⌋(SRS\_StbM\_20039, SRS\_StbM\_20044)

<span id="page-19-0"></span>⌋(SRS\_StbM\_20041, SRS\_StbM\_20043)

**7.4.2 OFS message processing**

**[SWS\_FrTSyn\_00022]**⌈

**[SWS\_FrTSyn\_00023]**⌈

**[SWS\_FrTSyn\_00025]**⌈

OFS message shall be of type:

**7.4.3 Transmission mode**

omitted on this FlexRay channel.

**[SWS\_FrTSyn\_00026]**⌈

**[SWS\_FrTSyn\_00027]**⌈

⌋(SRS\_StbM\_20044)

20 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

parameter Mode equals FRTSYN\_TX\_OFF, all transmit requests from FrTSyn shall be

If FrTSyn\_SetTransmissionMode(Controller, Mode) is called and

⌋(SRS\_StbM\_20039, SRS\_StbM\_20043, SRS\_StbM\_20044)

If FrTSyn\_SetTransmissionMode(Controller, Mode) is called and

FlexRay channel shall be able to be transmitted.

**7.4.4 Debounce Time**

**[SWS\_FrTSyn\_00084]**⌈

⌋(SRS\_StbM\_20039)

⌋(SRS\_StbM\_20039)

<span id="page-20-1"></span>⌋(SRS\_StbM\_20039)

**[SWS\_FrTSyn\_00086]**⌈

has a value equal or less than zero.

transmission might be required.

**[SWS\_FrTSyn\_00087]**⌈

⌋(SRS\_StbM\_20039)

Time Base.

**[SWS\_FrTSyn\_00088]**⌈

**7.4.5 Immediate Time Synchronization**

corresponding Time Base has changed.

**[SWS\_FrTSyn\_00085]**⌈

<span id="page-20-0"></span>⌋(SRS\_StbM\_20039, SRS\_StbM\_20043, SRS\_StbM\_20044)

parameter Mode equals FRTSYN\_TX\_ON, all transmit requests from FrTSyn on this

If FrTSynGlobalTimeDebounceTime (**[ECUC\\_FrTSyn\\_00033 :](#page-48-2)** ) is greater than 0 for a Time Base, FrTSyn shall always do debouncing for the corresponding Timesync

FrTSynGlobalTimeDebounceTime (**[ECUC\\_FrTSyn\\_00033 :](#page-48-2)** ) represents the debounce value of a debounceCounter of a Time Base. FrTSyn shall reload the debounceCounter after a Timesync PDU for the corresponding Time Base (SYNC and OFS) has been sent. FrTSyn shall decrement the debounceCounter value on each invocation of FrTSyn\_MainFunction(), if no Timesync PDU is transmitted.

A new Timesync PDU shall only be sent if the corresponding debounceCounter

In addition to the cyclic Timesync message transmission, an immediate message

If FrTSynImmediateTimeSync (**[ECUC\\_FrTSyn\\_00031 :](#page-48-3)** ) is set to TRUE for a Time Base, FrTSyn shall check on each FrTSyn\_MainFunction() call by calling StbM\_GetTimeBaseUpdateCounter(), if the timeBaseUpdateCounter of the

FrTSyn\_MainFunction() call the necessity for a Timesync message transmission

Depending on configuration, the FrTSyn module checks on each

timeBaseUpdateCounter of a Time Base has changed and the

for each Time Base, where a Master Port belongs to.

PDUs as described below, otherwise FrTSyn shall not do any debouncing.

21 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

If FrTSynImmediateTimeSync (**[ECUC\\_FrTSyn\\_00031 :](#page-48-3)** ) is set to TRUE and the

GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set, FrTSyn shall trigger an immediate transmission of Time Synchronization messages for the corresponding

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus() or

**Note:** The debounceTimer as described in [7.4.4](#page-20-0) shall always be considered.

If FrTSynImmediateTimeSync (**[ECUC\\_FrTSyn\\_00031 :](#page-48-3)** ) is set to TRUE,

FrTSynCyclicMsgResumeTime (**[ECUC\\_FrTSyn\\_00032 :](#page-47-1)** ) represents the timeout value of a cyclicMsgResumeCounter that shall be started when either a SYNC or OFS message has been sent immediately, asynchronous to the cyclic Timesync message transmission. cyclicMsgResumeCounter shall be decremented on each

invocation of FrTSyn\_MainFunction(), if no Timesync PDU is transmitted

If the cyclicMsgResumeCounter has reached a value equal or less than zero, FrTSyn shall resume cyclic Timesync message transmission by sending either a

If the cyclicMsgResumeCounter is started, FrTSyn shall stop cyclic Timesync

<span id="page-21-0"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd

The transmitter of a Synchronized Time Base (Time Master) shall perform the

following steps to distribute the Synchronized Time Base:

1. Get currentCycle and currentMacroticks via

cyclicMsgResumeCounter and FrTSynCyclicMsgResumeTime

(**[ECUC\\_FrTSyn\\_00032 :](#page-47-1)** ) shall be considered.

⌋(SRS\_StbM\_20039)

StbM\_GetCurrentTime().

**[SWS\_FrTSyn\_00089]**⌈

⌋(SRS\_StbM\_20039)

asynchronously. ⌋(SRS\_StbM\_20039)

**[SWS\_FrTSyn\_00090]**⌈

**[SWS\_FrTSyn\_00091]**⌈

SYNC or OFS message. ⌋(SRS\_StbM\_20039)

**[SWS\_FrTSyn\_00093]**⌈

message transmission. ⌋(SRS\_StbM\_20039)

**7.4.6.1 Global Time Calculation**

FrIf\_GetGlobalTime()

<span id="page-21-1"></span>**[SWS\_FrTSyn\_00028]**⌈

step).

22 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

2. Retrieve current Synchronized Time Base value as TSYNC via

currentMacroticks) \* MacrotickDuration

1. Retrieve current Offset Time via StbM\_GetOffset() 2. Write second portion of the Offset Time to *OfsTimeSec*

3. Write nanosecond portion of the Offset Time to *OfsTimeNSec*

Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within

3. Calculate the (future) time value of the Time Base at the start of the next

T0 = TSYNC + (MacroticksPerCycle \* (64 - currentCycle) -

4. Calculate *SyncTimeSec* (second portion of T0) and *SyncTimeNSec*

**Note:** MacroticksPerCycle and MacrotickDuration are given statically by

The transmitter of an Offset Time Base (Time Master) shall perform the following

The *SGW* value (Time Gateway synchronization status) shall be retrieved from the

timeBaseStatus is not set the *SGW* value shall be *SyncToGTM*. Otherwise the

A Sequence Counter (*SC*) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 on every transmission request of a SYNC

StbM\_GetCurrentTime()

(nanosecond portion of T0)

steps to distribute the Offset Time Base:

*SGW* value shall be set to *SyncToSubDomain*.

or OFS message. It shall wrap around at 15 to 0 again.

⌋(SRS\_StbM\_20041, SRS\_StbM\_20043, SRS\_StbM\_20044)

⌋(SRS\_StbM\_20041, SRS\_StbM\_20043, SRS\_StbM\_20044)

⌋(SRS\_StbM\_20043, SRS\_StbM\_20044)

**7.4.6.3 Sequence Counter Calculation**

FlexRay cycle by

⌋(SRS\_StbM\_20043)

**[SWS\_FrTSyn\_00029]**⌈

⌋(SRS\_StbM\_20044)

**7.4.6.2 SGW Calculation**

**[SWS\_FrTSyn\_00020]**⌈

**[SWS\_FrTSyn\_00030]**⌈

**7.4.6.4 CRC Calculation**

**[SWS\_FrTSyn\_00031]**⌈

calculate the *CRC,* if configured.

configuration.

23 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

The function Crc\_CalculateCRC8H2F() as defined in [\[5\]](#page-7-5) shall be used to

The DataID shall be calculated as DataID = DataIDList[*SC*], where DataIDList (**[ECUC\\_FrTSyn\\_00023 : ECUC\\_FrTSyn\\_00024 :](#page-43-1)** ) is given by

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

The *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 15* and DataID, where Byte 2 is applied first, followed by the other bytes in ascending

For each transmission of a Time Synchronization message the FrTSyn module shall

2. Copy currentCycle (**[\[SWS\\_FrTSyn\\_00028\]](#page-21-1)**) to FCNT (for SYNC message)

4. Copy all data to the appropriate position within the related message

⌋(SRS\_StbM\_20041, SRS\_StbM\_20043, SRS\_StbM\_20044)

⌋(SRS\_StbM\_20041, SRS\_StbM\_20043, SRS\_StbM\_20044)

of data elements of Time Synchronization messages.

5. Calculate *CRC* (configuration dependent)

⌋(SRS\_StbM\_20043, SRS\_StbM\_20044)

**[SWS\_FrTSyn\_00035]**⌈

**[SWS\_FrTSyn\_00036]**⌈

order, and DataID last.

**[SWS\_FrTSyn\_00037]**⌈

1. Calculate *SC*

3. Calculate *SGW*

**7.4.6.5 Message Assembling**

assemble the message as follows:

configuration for each message *Type*.

24 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-24-1"></span>A Time Slave is an entity, which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this Time Base.

The FrTSyn shall only accept a SYNC message with *Type* equal to 0x20 and a correct *CRC* value if FrTSynRxCrcValidated is configured to CRC\_VALIDATED.

The FrTSyn shall only accept a SYNC message with *Type* equal to 0x10 if

The FrTSyn shall only accept a SYNC message with *Type* equal to 0x10 or 0x20 if

The FrTSyn shall only accept a SYNC message with *Type* equal to 0x10 or a SYNC

For valid SYNC messages a new Global Time value shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime() (see [Figure 6:](#page-37-1) 

The FrTSyn shall only accept an OFS message with *Type* equal to 0x44 and a correct *CRC* value if FrTSynRxCrcValidated is configured to CRC\_VALIDATED.

The FrTSyn shall only accept an OFS message with *Type* equal to 0x34 if

FrTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

FrTSynRxCrcValidated is configured to CRC\_NOT\_VALIDATED.

FrTSynRxCrcValidated is configured to CRC\_IGNORED.

message with *Type* equal to 0x20 and a correct *CRC* value if FrTSynRxCrcValidated is configured to CRC\_OPTIONAL.

<span id="page-24-2"></span>⌋(SRS\_StbM\_20040, SRS\_StbM\_20042, SRS\_StbM\_20043)

<span id="page-24-0"></span>**7.5 Acting as Time Slave**

**7.5.1 SYNC message processing**

⌋(SRS\_StbM\_20042, SRS\_StbM\_20043)

⌋(SRS\_StbM\_20042, SRS\_StbM\_20043)

**7.5.2 OFS message processing**

⌋(SRS\_StbM\_20042, SRS\_StbM\_20044)

**[SWS\_FrTSyn\_00038]**⌈

**[SWS\_FrTSyn\_00039]**⌈

⌋(SRS\_StbM\_20043)

⌋(SRS\_StbM\_20043)

**[SWS\_FrTSyn\_00081]**⌈

**[SWS\_FrTSyn\_00041]**⌈

**[SWS\_FrTSyn\_00042]**⌈

**[SWS\_FrTSyn\_00043]**⌈

⌋(SRS\_StbM\_20044)

[Slave FR SYNC\)](#page-37-1).

**[SWS\_FrTSyn\_00040]**⌈

25 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

The FrTSyn shall only accept an OFS message with *Type* equal to 0x34 or 0x44 if

The FrTSyn shall only accept an OFS message with *Type* equal to 0x34 or an OFS

For valid OFS messages a new Offset Time value shall be calculated (according

**7.5.3 Validation and Disassembling of Time Synchronization Messages**

This chapter describes the workflow how the items of a Time Synchronization message will be validated (1st step) and how the message will be disassembled (2nd

The receiver of a Synchronized Time Base shall perform the following steps to

store received time value T0 (*SyncTimeSec, SyncTimeNSec*)

3. Calculate T1 to update the Time Slave's Local Time Base as: T1 = T0 + (((MacroticksPerCycle \* currentCycle) +

2. Get currentCycle and currentMacroticks via

currentMacroticks) \* MacrotickDuration)

1. On SYNC message RX indication (or in the subsequent MainFunction call)

FrTSynRxCrcValidated is configured to CRC\_IGNORED.

message with *Type* equal to 0x44 and a correct *CRC* value if FrTSynRxCrcValidated is configured to CRC\_OPTIONAL.

**[\[SWS\\_FrTSyn\\_00047\]](#page-26-0)**) and forwarded to the StbM module via

<span id="page-25-0"></span>⌋(SRS\_StbM\_20040, SRS\_StbM\_20042, SRS\_StbM\_20044)

**[SWS\_FrTSyn\_00044]**⌈

⌋(SRS\_StbM\_20044)

**[SWS\_FrTSyn\_00082]**⌈

**[SWS\_FrTSyn\_00045]**⌈

step).

StbM\_BusSetGlobalTime().

**7.5.3.1 Global Time Calculation**

assemble the Synchronized Time Base:

FrIf\_GetGlobalTime()

64 times the FR cycle duration:

**[SWS\_FrTSyn\_00046]**⌈

⌋(SRS\_StbM\_20043)

⌋(SRS\_StbM\_20042, SRS\_StbM\_20044)

26 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

4. If currentCycle is greater or equal than the retrieved FCNT value from the transmitter (Time Master), then the calculated value T1 shall be subtracted by

T1 = T1 – (MacroticksPerCycle \* 64 \* MacrotickDuration)

**Note:** MacroticksPerCycle and MacrotickDuration are given statically by

The receiver of an Offset Time Base shall perform the following steps to assemble

SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Otherwise, it

1. Get second portion of the Offset Time out of *OfsTimeSec*

If the *SGW* value (SYNC and OFS) is set to SyncToSubDomain, the

The Sequence Counter Jump Width between two consecutive SYNC or two

⌋(SRS\_StbM\_20042, SRS\_StbM\_20043, SRS\_StbM\_20044)

⌋(SRS\_StbM\_20042, SRS\_StbM\_20043, SRS\_StbM\_20044)

Master) or after a message timeout to allow for Sequence Counter (re-

against the defined Sequence Counter Jump Width.

consecutive OFS messages of the same Time Domain shall be greater than 0 and smaller than or equal to FrTSynGlobalTimeSequenceCounterJumpWidth. Otherwise a Time Slave shall discard the respective SYNC / OFS message.

The FrTSynGlobalTimeSequenceCounterJumpWidth value 0 is not allowed.

At Startup or if a Time Base update timeout has been detected (TIMEOUT bit set in Time Base synchronization status timeBaseStatus), a Time Slave shall not check the Sequence Counter of the 1st received SYNC (or OFS) message per Time Domain

**Note:** There are scenarios where it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time

)synchronization. In case of a timeout the error has been detected already by the timeout monitoring, there is no benefit in generating a subsequent error by the jump

2. Get nanosecond portion of the Offset Time out of *OfsTimeNSec*

configuration.

the Offset Time:

⌋(SRS\_StbM\_20044)

**7.5.3.2 SGW Calculation**

**[SWS\_FrTSyn\_00094]**⌈

shall be set to FALSE.

<span id="page-26-1"></span>**[SWS\_FrTSyn\_00048]**⌈

<span id="page-26-2"></span>**[SWS\_FrTSyn\_00049]**⌈

width check.

**7.5.3.4 CRC Validation**

**[SWS\_FrTSyn\_00050]**⌈

the *CRC,* if configured.

⌋(SRS\_StbM\_20040, SRS\_StbM\_20042)

**7.5.3.3 Sequence Counter Validation**

<span id="page-26-0"></span>**[SWS\_FrTSyn\_00047]**⌈

27 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

The function Crc\_CalculateCRC8H2F() as defined in [\[5\]](#page-7-5) shall be used to validate

⌋(SRS\_StbM\_20042, SRS\_StbM\_20043, SRS\_StbM\_20044)

DataIDList is given by configuration for each message *Type*. ⌋(SRS\_StbM\_20042, SRS\_StbM\_20043, SRS\_StbM\_20044)

⌋(SRS\_StbM\_20042, SRS\_StbM\_20043, SRS\_StbM\_20044)

of data elements of Time Synchronization messages.

The DataID shall be calculated as DataID = DataIDList[*SC*], where

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

The *CRC* shall be calculated over Time Synchronization message *Byte 2* to *Byte 15* and DataID, where Byte 2 is applied first, followed by the other bytes in ascending

For each received Time Synchronization message the FrTSyn shall validate the

1. *Type* matches depending on the FrTSynRxCrcValidated parameter

3. *D* matches to the defined Time Domain range for each *Type*

the defined range of StbM\_TimeStampType.nanoseconds.

4. *D* matches to one of the configured Time Domains

message after successful validation **[\[SWS\\_FrTSyn\\_00056\]](#page-27-0)**. ⌋(SRS\_StbM\_20042, SRS\_StbM\_20043, SRS\_StbM\_20044)

FrTSynRxCrcValidated parameter.

2. *SC* value is within the accepted range (refer to **[\[SWS\\_FrTSyn\\_00048\]](#page-26-1)** and

5. *SyncTimeNSec* (SYNC message) or *OfsTimeNSec* (OFS message) matches

6. *CRC* (including DataID) matches depending on the

For each received Time Synchronization message the FrTSyn shall disassemble the

**[SWS\_FrTSyn\_00054]**⌈

**[SWS\_FrTSyn\_00055]**⌈

order, and DataID last.

<span id="page-27-0"></span>**[SWS\_FrTSyn\_00056]**⌈

**[SWS\_FrTSyn\_00057]**⌈

**7.5.3.5 Message Disassembling**

**[\[SWS\\_FrTSyn\\_00049\]](#page-26-2)**)

⌋(SRS\_StbM\_20043, SRS\_StbM\_20044)

message as follows (all conditions must match):

28 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-28-0"></span>**7.6 Global Time Measurement Support**

measureDataPtr structure shall be set to 0.

<span id="page-28-2"></span>state but shall simply report the error event. ⌋(SRS\_StbM\_20042, SRS\_BSW\_00323)

FrTSyn shall use following development errors:

On an invocation of StbM\_BusSetGlobalTime() the member PathDelay of the

This chapter lists and classifies all errors that can be detected by this software module. Each error is classified to relevance (development / production) and the related error code (unique label for the error). For development errors this table also

On errors and exceptions, the FrTSyn module shall not modify its current module

*Type or error Related error code Value* 

API service called with wrong PDU or SDU. FRTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state FRTSYN\_E\_UNINIT 0x20 A pointer is invalid FRTSYN\_E\_NULL\_POINTER 0x21 FrTSyn initialization failed FRTSYN\_E\_INIT\_FAILED 0x22 API called with invalid parameter FRTSYN\_E\_PARAM 0x23 Invalid Controller index FRTSYN\_E\_INV\_CTRL\_IDX 0x24

specifies the unique values, which correspond to the error codes.

The detection of development errors is configurable (see section [10.2,](#page-38-2)

**[SWS\_FrTSyn\_00092]**⌈

<span id="page-28-1"></span>⌋(SRS\_StbM\_20057)

**[SWS\_FrTSyn\_00058]**⌈

**7.7.1 Development Errors**

FrTSynDevErrorDetect).

**[SWS\_FrTSyn\_00059]**⌈

<span id="page-28-3"></span>⌋(SRS\_BSW\_00385)

**7.7.2 Runtime Errors**

**7.7.3 Transient Faults**

<span id="page-28-4"></span>No Runtime Errors defined.

No Transient Faults defined.

**7.7 Error Classification**

29 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

*[hex]*

<span id="page-29-0"></span>**7.7.4 Production Errors**

<span id="page-29-1"></span>No Production Errors defined.

**7.7.5 Extended Production Errors**

No Extended Production Errors defined.

30 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-30-0"></span>**8 API specification**

**8.1.1 Imported types**

**[SWS\_FrTSyn\_00060]** ⌈

*Module Imported Type* ComStack\_Types PduIdType

FrIf FrIf\_StateType

Std\_Types Std\_ReturnType

<span id="page-30-3"></span>⌋ (SRS\_StbM\_20043)

**8.1.2 Type definitions**

**[SWS\_FrTSyn\_00061]** ⌈

⌋ (SRS\_StbM\_20043)

**[SWS\_FrTSyn\_00062]** ⌈

*Type:* Enumeration

**8.1.2.1 FrTSyn\_ConfigType**

*Type:* Structure

*Name:* FrTSyn\_ConfigType

FlexRay.

**8.1.2.2 FrTSyn\_TransmissionModeType**

*Name:* FrTSyn\_TransmissionModeType

*Range:* FRTSYN\_TX\_OFF -- Transmission Disabled

PduInfoType

StbM StbM\_MeasurementType

In this section all types included from the following files are listed:

StbM\_SynchronizedTimeBaseType

StbM\_TimeBaseStatusType StbM\_TimeStampType StbM\_UserDataType

Std\_VersionInfoType

*Element:* void implementation

<span id="page-30-2"></span><span id="page-30-1"></span>**8.1 API**

31 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

specific

Time Synchronization over FlexRay.

*Description:* This is the base type for the configuration of the Time Synchronization over

--

A pointer to an instance of this structure will be used in the initialization of the

The content of this structure is defined in chapter 10 Configuration specification.

FRTSYN\_TX\_ON -- Transmission Enabled

const FrTSyn\_ConfigType\* configPtr

*Description:* Handles the enabling and disabling of the transmission mode

*Parameters (in):* configPtr Pointer to selected configuration structure

*Description:* This function initializes the Time Synchronization over FlexRay.

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

<span id="page-31-0"></span>⌋ (SRS\_StbM\_20043)

**8.1.3.1 FrTSyn\_Init**

**[SWS\_FrTSyn\_00063]** ⌈ *Service name:* FrTSyn\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20043)

See section [7.2.1](#page-14-3) for details.

**[SWS\_FrTSyn\_00064]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Return value:* None

⌋ (SRS\_StbM\_20043)

**[SWS\_FrTSyn\_00065]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.1.3.2 FrTSyn\_GetVersionInfo**

*Service name:* FrTSyn\_GetVersionInfo

)

None

**8.1.3.3 FrTSyn\_SetTransmissionMode**

)

*Service name:* FrTSyn\_SetTransmissionMode

*Syntax:* void FrTSyn\_GetVersionInfo(

*Description:* Returns the version information of this module.

*Syntax:* void FrTSyn\_SetTransmissionMode( uint8 CtrlIdx,

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void FrTSyn\_Init(

)

None

**8.1.3 Function definitions**

32 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSyn\_TransmissionModeType Mode

*Service ID[hex]:* 0x03

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20043)

**[SWS\_FrTSyn\_00095]**⌈

<span id="page-32-0"></span>**8.1.4 Call-back notifications**

**8.1.4.1 FrTSyn\_RxIndication**

*Service name:* FrTSyn\_RxIndication

)

None

*Syntax:* void FrTSyn\_RxIndication(

**[SWS\_FrTSyn\_00066]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20043)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

CtrlIdx Index of the FlexRay channel

*Description:* This API is used to turn on and off the TX capabilities of the FrTSyn.

The function FrTSyn\_SetTransmissionMode() shall inform the DET, if

and if function call has failed because of the following reasons:

callback functions shall be provided in the file *FrTSyn\_Cbk.h*.

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

Invalid CtrlIdx (FRTSYN\_E\_INV\_CTRL\_IDX)

 Invalid Mode (FRTSYN\_E\_PARAM) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

development error detection is enabled (FrTSynDevErrorDetect is set to TRUE)

This is a list of functions provided for other modules. The function prototypes of the

FRTSYN\_TX\_ON

Mode FRTSYN\_TX\_OFF

33 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Description:* Indication of a received PDU from a lower layer communication interface module.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

**Note:** The callback function FrTSyn\_RxIndication called by the FR Interface and implemented by the FrTSyn module. It is called in case of a receive indication event

development error detection is enabled (FrTSynDevErrorDetect is set to TRUE)

The callback function FrTSyn\_RxIndication() shall inform the DET, if

and if function call has failed because of the following reasons:

*Syntax:* Std\_ReturnType FrTSyn\_TriggerTransmit( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId ID of the SDU that is requested to be transmitted.

data.

data in SduLength.

number of copied bytes.

*Description:* Within this API, the upper layer module (called module) shall check whether the

If not, it returns E\_NOT\_OK without changing PduInfoPtr.

**Note:** The function FrTSyn\_TriggerTransmit() might be called by the FrTSyn

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

 Invalid PDU ID (FRTSYN\_E\_INVALID\_PDUID) PduInfoPtr or SduDataPtr equals NULL\_PTR

The FrTSyn module is initialized correctly.

(FRTSYN\_E\_NULL\_POINTER) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**Caveats** of FrTSyn\_RxIndication():

**8.1.4.2 FrTSyn\_TriggerTransmit**

*Service name:* FrTSyn\_TriggerTransmit

)

**[SWS\_FrTSyn\_00069]** ⌈

*Service ID[hex]:* 0x41

*Parameters (out):* None

⌋ (SRS\_StbM\_20043)

**[SWS\_FrTSyn\_00070]**⌈

module's environment in an interrupt context.

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

of the FR Driver.

**[SWS\_FrTSyn\_00067]**⌈

34 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

The callback function FrTSyn\_TriggerTransmit() shall inform the DET, if development error detection is enabled (FrTSynDevErrorDetect is set to TRUE)

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

*Description:* Main function for cyclic call / resp. Timesync message transmission

configuration parameter FrTSynMainFunctionPeriod (refer to

The frequency of invocations of FrTSyn\_MainFunction() is determined by the

and if function call has failed because of the following reasons:

 Invalid PDU ID (FRTSYN\_E\_INVALID\_PDUID) PduInfoPtr or SduDataPtr equals NULL\_PTR

<span id="page-34-0"></span>(FRTSYN\_E\_NULL\_POINTER) ⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**8.1.5 Scheduled functions**

**8.1.5.1 FrTSyn\_MainFunction**

*Service name:* FrTSyn\_MainFunction

)

None

*Syntax:* void FrTSyn\_MainFunction( void

**[SWS\_FrTSyn\_00071]** ⌈

*Service ID[hex]:* 0x04

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20043)

**[SWS\_FrTSyn\_00072]**⌈

**[ECUC\\_FrTSyn\\_00016 :](#page-41-1)** ).

⌋(SRS\_StbM\_20043)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

reentrant.

35 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-35-0"></span>**8.1.6 Expected Interfaces**

**8.1.6.1 Mandatory Interfaces**

*API function Description*

FrIf\_GetState Get current FrIf state.

*API function Description*

**[SWS\_FrTSyn\_00074]** ⌈

⌋ (SRS\_StbM\_20043)

the module.

**8.1.6.2 Optional Interfaces**

**[SWS\_FrTSyn\_00075]** ⌈

⌋ (SRS\_StbM\_20043)

of the module.

In this section, all interfaces required by other modules are listed.

FrIf\_GetMacrotickDuration Retrieves the Duration of a Macrotick in ns FrIf\_GetMacroticksPerCycle Retrieves the amount of Macroticks per Cycle

This section defines all interfaces that are required to fulfill a mandatory functionality

This section defines all interfaces that are required to fulfill an optional functionality of

Crc\_CalculateCRC8H2F This service makes a CRC8 calculation with the Polynomial 0x2F

StbM\_BusSetGlobalTime Allows the Time Base Provider Modules to forward a new Global

StbM\_GetCurrentTime Returns a time value (Local Time Base derived from Global Time Base) in standard format. StbM\_GetOffset Allows the Timesync Modules to get the current Offset Time and

StbM\_GetTimeBaseStatus Returns the detailed status of the Time Base. For Offset Time

StbM\_GetTimeBaseUpdateCounter Allows the Timesync Modules to detect, whether a Time Base

<Bus>TSyn\_MainFunction() cycle.

Time value to the StbM, which has been received from a bus.

Bases the status of the Offset Time Base itself and the status of

the underlying Synchronized Time Base is returned.

should be transmitted immediately in the subsequent

on Crc\_Length

User Data.

Det\_ReportError Service to report development errors. FrIf\_Transmit Requests transmission of a PDU.

FrIf\_GetGlobalTime Wraps the FlexRay Driver API function Fr\_GetGlobalTime().

36 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-36-0"></span>**9 Sequence diagrams**

**sd StbM\_GetCurrentTime <Master FR SYNC>**

get FrIf\_GetMacrotickDuration() and FrIf\_GetMacroticksPerCycle() during

FrIf\_Transmit(SYNC) :Std\_ReturnType

FrTSyn\_TriggerTansmit(TxPduId :PduIdType, PduInfoPtr :PduInfoType\*) :Std\_ReturnType

initialization

<span id="page-36-2"></span>**Figure 5: Master FR SYNC**

<span id="page-36-1"></span>**9.1 StbM\_GetCurrentTime <Master FR SYNC>**

FrIf\_GetState(FrIf\_ClstIdx :uint8, FrIf\_StatePtr :FrIf\_StateType\*) :Std\_ReturnType

FrIf FrTSyn StbM

FrIf\_GetGlobalTime(FrIf\_CtrlIdx :uint8, FrIf\_CyclePtr :uint8\*, FrIf\_MacroTickPtr :uint16\*) :Std\_ReturnType

FrTSyn\_MainFunction()

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

StbM\_GetCurrentTime(timeBaseId :StbM\_SynchronizedTimeBaseType, timeStampPtr : StbM\_TimeStampType\*, userDataPtr :StbM\_UserDataType\*) :Std\_ReturnType

T0 = Tsync + (MacroticksPerCycle \* (64 -

SyncTimeSec = second portion of T0; SyncTimeNSec = nanosecond portion of T0

currentCycle) - currentMacroticks) \* MacrotickDuration

Tsync = \*timeStampPtr

[\*FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

37 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-37-0"></span>**9.2 StbM\_BusSetGlobalTime <Slave FR SYNC>**

FrTSyn\_RxIndication(SYNC)

FrIf\_GetState(FrIf\_ClstIdx :uint8, FrIf\_StatePtr :FrIf\_StateType\*) :Std\_ReturnType

FrIf\_GetGlobalTime(FrIf\_CtrlIdx :uint8, FrIf\_CyclePtr :uint8\*, FrIf\_MacroTickPtr :uint16\*) :Std\_ReturnType

get FrIf\_GetMacrotickDuration() and FrIf\_GetMacroticksPerCycle() during

initialization

<span id="page-37-1"></span>**Figure 6: Slave FR SYNC**

FrIf FrTSyn StbM

T 0

FrTSyn\_MainFunction()

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

[currentCycle >= FCNT]:

StbM\_BusSetGlobalTime(timeBaseId :StbM\_SynchronizedTimeBaseType, timeStampPtr :StbM\_TimeStampType\*,

userDataPtr :StbM\_UserDataType\*, measureDataPtr :StbM\_MeasurementType\*) :Std\_ReturnType

[\*FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

T1 = T0 + (MacroticksPerCycle \* currentCycle + currentMacroticks) \* MacrotickDuration

T1 = T1 - (64 \* MacroticksPerCycle \* MacrotickDuration)

**sd StbM\_BusSetGlobalTime <Slav e FR SYNC>**

38 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-38-0"></span>**10 Configuration specification**

Synchronization over FlexRay.

**10.1 How to read this chapter**

<span id="page-38-1"></span>FlexRay.

<span id="page-38-2"></span>*SWS\_BSWGeneral*.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-38-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-38-2) specifies the structure (containers) and the parameters of the Time

Section [10.3](#page-55-0) specifies published information of the Time Synchronization over

For details, refer to the chapter 10.1 "Introduction to configuration specification" in

intend to leave section [10.1](#page-38-1) in the specification to guarantee comprehension.

39 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

<span id="page-39-0"></span>**10.2 Containers and configuration parameters**

<span id="page-39-1"></span>in chapters [7](#page-14-0) and [8.](#page-30-0)

**[SWS\_FrTSyn\_00077]**⌈

⌋(SRS\_StbM\_20046)

Master, Time Slave and Time Gateway.

*SWS Item* **ECUC\_FrTSyn\_00001 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name FrTSyn*

FrTSynGlobalTimeDomain 1..\*

*Post-Build Variant Support* true

**10.2.1 Variants**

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

<span id="page-39-2"></span>selectable configuration sets), but not post-build loadable configuration.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

40 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSynDevErrorDetect : EcucBooleanParamDef

FrTSynGlobalTimeDomain : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

+container

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_FrTSyn\_00003 :** 

*SWS Item* **ECUC\_FrTSyn\_00002 :**  *Name* FrTSynDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* FrTSynGeneral

*Parent Container* FrTSynGeneral

FrTSynMainFunctionPeriod : EcucFloatParamDef

FrTSynVersionInfoApi : EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 0

max = INF

*Description* This container holds the general parameters of the Flexray-specific Synchronized Time-base Manager

*Description* Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

FrTSyn :EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGeneral : EcucParamConfContainerDef

+container

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-40-0"></span>**10.2.3 FrTSynGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

41 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_FrTSyn\_00016 :**  *Name* FrTSynMainFunctionPeriod

*Description* Schedule period of the main function FrTSyn\_MainFunction. Unit: [s].

<span id="page-41-1"></span>*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the version information API (FrTSyn\_GetVersionInfo).

True: version information API activated False: version information API

This represents the existence of a global time domain on Flexray. The FrTSyn module can administrate several global time domains at the same

If the FrTSyn exists it is assumed that at least one global time domain

time that in itself form a hierarchy of domains and sub-domains.

*Value Configuration Class Pre-compile time* X All Variants

deactivated.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Parent Container* FrTSynGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTSyn\_00019 :**  *Name* FrTSynVersionInfoApi *Parent Container* FrTSynGeneral

*Type* EcucBooleanParamDef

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

<span id="page-41-0"></span>**10.2.4 FrTSynGlobalTimeDomain**

*SWS Item* **ECUC\_FrTSyn\_00004 :**  *Container Name* FrTSynGlobalTimeDomain

*SWS Item* **ECUC\_FrTSyn\_00005 :**  *Name* FrTSynGlobalTimeDomainId *Parent Container* FrTSynGlobalTimeDomain *Description* The global time domain ID.

*Type* EcucIntegerParamDef

exists.

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

42 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may not exist on the

The DataIDList for OFS messages ensures the identification of data elements due to CRC calculation

The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation

*Post-Build Variant Value* false

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

FrTSynGlobalTimeMaster 0..1

FrTSynGlobalTimeOfsDataIDList 0..1

<sup>t</sup>0..1

FrTSynGlobalTimeSyncDataIDLis

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00018 :** 

*Parent Container* FrTSynGlobalTimeDomain

*Name* FrTSynSynchronizedTimeBaseRef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

configured ECU.

process. FrTSynGlobalTimeSlave 0..1 This represents the time slave for the enclosing global time domain.

process.

43 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

+destination

FrTSynSynchronizedTimeBaseRef : EcucSymbolicNameReferenceDef

FrTSynGlobalTimeDomainId :EcucIntegerParamDef

FrTSynGlobalTimeSyncDataIDList : EcucParamConfContainerDef

FrTSynGlobalTimeOfsDataIDList : EcucParamConfContainerDef

FrTSynGlobalTimeMaster : EcucParamConfContainerDef

FrTSynGlobalTimeSlave : EcucParamConfContainerDef

*Description* The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation process.

> *Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

<span id="page-43-1"></span>*Pre-compile time* X All Variants

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-43-0"></span>**10.2.5 FrTSynGlobalTimeSyncDataIDList**

*Post-Build Variant* 

*Class* 

*Multiplicity* true

FrTSynGlobalTimeSyncDataIDListElemen

<sup>t</sup><sup>16</sup>

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_FrTSyn\_00023 :** 

*Container Name* FrTSynGlobalTimeSyncDataIDList

+subContainer

+subContainer

+subContainer

+reference

+parameter

min = 0 max = 31 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

44 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Element of the DataIDList for SYNC messages ensures the identification of data elements due to

CRC calculation process.

AUTOSAR CP Release 4.3.1

StbMSynchronizedTimeBase : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeSyncDataIDListIndex : EcucIntegerParamDef

FrTSynGlobalTimeSyncDataIDListValue : EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

FrTSyn :EcucModuleDef

FrTSynGlobalTimeDomain : EcucParamConfContainerDef

FrTSynGlobalTimeSyncDataIDListElement : EcucParamConfContainerDef

<span id="page-44-0"></span>**10.2.6 FrTSynGlobalTimeSyncDataIDListElement**

*Container Name* FrTSynGlobalTimeSyncDataIDListElement

*Name* FrTSynGlobalTimeSyncDataIDListIndex

*SWS Item* **ECUC\_FrTSyn\_00025 :** 

*SWS Item* **ECUC\_FrTSyn\_00026 :** 

FrTSynGlobalTimeSyncDataIDList : EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

*Configuration Parameters* 

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+container

45 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Description* Element of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation process.

*Parent Container* FrTSynGlobalTimeSyncDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Name* FrTSynGlobalTimeSyncDataIDListValue *Parent Container* FrTSynGlobalTimeSyncDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The DataIDList for OFS messages ensures the identification of data elements due to CRC calculation process.

> *Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

Element of the DataIDList for OFS messages ensures the identification of data elements due to

CRC calculation process.

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

FrTSynGlobalTimeOfsDataIDListElemen

<sup>t</sup><sup>16</sup>

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-45-0"></span>**10.2.7 FrTSynGlobalTimeOfsDataIDList**

*SWS Item* **ECUC\_FrTSyn\_00024 :** 

*Container Name* FrTSynGlobalTimeOfsDataIDList

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTSyn\_00027 :** 

*Type* EcucIntegerParamDef

*Description* Index of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation process.

*Description* Value of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation process.

46 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSynGlobalTimeOfsDataIDListIndex : EcucIntegerParamDef

FrTSynGlobalTimeOfsDataIDListValue : EcucIntegerParamDef

min = 0 max = 15

min = 0 max = 255

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

FrTSyn :EcucModuleDef

FrTSynGlobalTimeDomain : EcucParamConfContainerDef

FrTSynGlobalTimeOfsDataIDList : EcucParamConfContainerDef

FrTSynGlobalTimeOfsDataIDListElement : EcucParamConfContainerDef

<span id="page-46-0"></span>**10.2.8 FrTSynGlobalTimeOfsDataIDListElement**

*Container Name* FrTSynGlobalTimeOfsDataIDListElement

*Name* FrTSynGlobalTimeOfsDataIDListIndex *Parent Container* FrTSynGlobalTimeOfsDataIDListElement

*SWS Item* **ECUC\_FrTSyn\_00028 :** 

*SWS Item* **ECUC\_FrTSyn\_00029 :** 

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

*Configuration Parameters* 

lowerMultiplicity = 0 upperMultiplicity = 1

+container

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

47 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Description* Index of the DataIDList for OFS messages ensures the identification of

*Description* Element of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation process.

+parameter

+parameter

data elements due to CRC calculation process.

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

*Default value* --

*Range* [0 .. INF]

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-47-0"></span>**10.2.9 FrTSynGlobalTimeMaster**

*SWS Item* **ECUC\_FrTSyn\_00006 :**  *Container Name* FrTSynGlobalTimeMaster

*SWS Item* **ECUC\_FrTSyn\_00032 :**  *Name* FrTSynCyclicMsgResumeTime *Parent Container* FrTSynGlobalTimeMaster

*Type* EcucFloatParamDef

seconds

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTSyn\_00030 :** 

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

not exist on the configured ECU.

<span id="page-47-1"></span>*Link time* -- *Post-build time* --

*Description* Defines the time where the 1st regular cycle time based message

*Pre-compile time* X All Variants

*Name* FrTSynGlobalTimeOfsDataIDListValue *Parent Container* FrTSynGlobalTimeOfsDataIDListElement

*Link time* -- *Post-build time* --

*Description* Value of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation process.

48 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may

transmission takes place, after an immediate transmission before. Unit:

OFS messages compared to a message before with the same PDU. Unit:

CRC is not supported.

CRC is supported.

*Post-Build Variant Value* true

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

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00013 :** 

*Parent Container* FrTSynGlobalTimeMaster

*Type* EcucEnumerationParamDef

<span id="page-48-0"></span>scope: local

*SWS Item* **ECUC\_FrTSyn\_00014 :**  *Name* FrTSynGlobalTimeTxPeriod *Parent Container* FrTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTSyn\_00031 :** 

*Description* This represents the TX period. Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-48-3"></span>*Link time* -- *Post-build time* --

*Name* FrTSynGlobalTimeTxCrcSecured

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00033 :** 

*Parent Container* FrTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*Name* FrTSynGlobalTimeDebounceTime

seconds

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-48-1"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether or not CRC is supported.

*Link time* -- *Post-build time* --

*Range* CRC\_NOT\_SUPPORTED This represents a configuration where

*Pre-compile time* X All Variants

CRC\_SUPPORTED This represents a configuration where

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-48-2"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of a TX debounce time for SYNC and

49 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

This container carries all properties required to configure the PDU sent by the global time master for the given global time

*Description* Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter()

within FrTSyn\_MainFunction().

*Link time* -- *Post-build time* --

domain.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

1

*Name* FrTSynImmediateTimeSync *Parent Container* FrTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

u

FrTSynGlobalTimeMasterPd

*Scope / Dependency* scope: local

50 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSyn :EcucModuleDef

FrTSynGlobalTimeDomain : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeMaster : EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+container

51 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Description* This container carries all properties required to configure the PDU sent by

the global time master for the given global time domain.

FrTSynGlobalTimeTxPeriod : EcucFloatParamDef

FrTSynGlobalTimeTxCrcSecured : EcucEnumerationParamDef

FrTSynImmediateTimeSync : EcucBooleanParamDef

FrTSynCyclicMsgResumeTime : EcucFloatParamDef

FrTSynGlobalTimeDebounceTime : EcucFloatParamDef

FrTSynGlobalTimeMasterPdu : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0

min = 0.0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

<span id="page-50-0"></span>**10.2.10 FrTSynGlobalTimeMasterPdu**

*SWS Item* **ECUC\_FrTSyn\_00008 :**  *Container Name* FrTSynGlobalTimeMasterPdu

*Configuration Parameters* 

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP Release 4.3.1

CRC\_NOT\_SUPPORTED : EcucEnumerationLiteralDef

*(from StbM)*

CRC\_SUPPORTED : EcucEnumerationLiteralDef

+literal

+literal

*(from StbM)*

*SWS Item* **ECUC\_FrTSyn\_00007 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-51-0"></span>**10.2.11 FrTSynGlobalTimeSlave**

*SWS Item* **ECUC\_FrTSyn\_00010 :**  *Container Name* FrTSynGlobalTimeSlave

*SWS Item* **ECUC\_FrTSyn\_00022 :** 

*Parent Container* FrTSynGlobalTimeSlave

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTSyn\_00020 :**  *Name* FrTSynGlobalTimePduRef *Parent Container* FrTSynGlobalTimeMasterPdu

*Type* Reference to [ Pdu ]

Pdu.

*Name* FrTSynGlobalTimeMasterHandleId *Parent Container* FrTSynGlobalTimeMasterPdu

information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This represents the handle ID of the PDU that contains the global time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This represents the reference to the Pdu taken to transmit the global time

information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to receive the

*Link time* -- *Post-build time* --

52 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Description* The SequenceCounterJumpWidth specifies the maximum allowed gap of

the Sequence Counter between two SYNC resp. two OFS messages.

*Description* This represents the time slave for the enclosing global time domain.

*Link time* -- *Post-build time* --

*Name* FrTSynGlobalTimeSequenceCounterJumpWidth

*Pre-compile time* X All Variants

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter controls whether or not CRC validation shall be supported.

*Range* CRC\_IGNORED The Timesync module accepts Time

CRC\_NOT\_VALIDATED The Timesync module accepts only

CRC\_OPTIONAL The Timesync module accepts only

CRC\_VALIDATED The Timesync module accepts only

ignored.

ignored.

This container carries all properties required to configure the PDU received by the time slave for the given global time

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

FrTSynGlobalTimeSlavePdu 1

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*

*SWS Item* **ECUC\_FrTSyn\_00017 :**  *Name* FrTSynRxCrcValidated *Parent Container* FrTSynGlobalTimeSlave

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

53 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

domain.

AUTOSAR CP Release 4.3.1

Synchronization messages, which are

CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

Time Synchronization messages, which are not CRC secured. All other Time Synchronization messages are

are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization

Time Synchronization messages, which are CRC secured and have the

correct CRC. All other Time Synchronization messages are

messages are ignored.

Time Synchronization messages which

FrTSynRxCrcValidated : EcucEnumerationParamDef

> lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSequenceCounterJumpWidth : EcucIntegerParamDef

+literal

+literal

+literal

+literal

FrTSynGlobalTimeSlavePdu : EcucParamConfContainerDef

FrTSyn :EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain : EcucParamConfContainerDef

+container

lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeSlave : EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

54 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

*Description* This container carries all properties required to configure the PDU received by the time slave for the given global time domain.

min = 1 max = 15

+subContainer

<span id="page-53-0"></span>**10.2.12 FrTSynGlobalTimeSlavePdu**

*Configuration Parameters* 

*SWS Item* **ECUC\_FrTSyn\_00012 :**  *Container Name* FrTSynGlobalTimeSlavePdu

*SWS Item* **ECUC\_FrTSyn\_00011 :** 

*Name* FrTSynGlobalTimeSlaveHandleId

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP Release 4.3.1

CRC\_IGNORED : EcucEnumerationLiteralDef

*(from StbM)* CRC\_NOT\_VALIDATED : EcucEnumerationLiteralDef

*(from StbM)* CRC\_VALIDATED : EcucEnumerationLiteralDef

*(from StbM)*

CRC\_OPTIONAL : EcucEnumerationLiteralDef

*(from StbM)*

*Parent Container* FrTSynGlobalTimeSlavePdu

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

information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This represents the handle ID of the PDU that contains the global time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This represents the reference to the Pdu taken to transmit the global time

information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to receive the

*Link time* -- *Post-build time* --

55 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

FrTSynGlobalTimeDomain :EcucParamConfContainerDef

FrTSynGlobalTimePduRef : EcucReferenceDef

+reference +reference

Pdu :EcucParamConfContainerDef

*(from EcucPdu)*

For details, refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*.

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer +subContainer

FrTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

FrTSynGlobalTimeMaster : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeMasterPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeMasterHandleId : EcucIntegerParamDef

<span id="page-55-0"></span>**10.3 Published Information**

+parameter +destination

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

56 of 56 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

FrTSynGlobalTimeSlave : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FrTSynGlobalTimeSlavePdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSlaveHandleId : EcucIntegerParamDef

+parameter

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true