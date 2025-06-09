Synchronization over Ethernet

 Modifications to enhance precision of Global Time Synchronization Split into FO Protocol Spec and CP

 Clarification of handling of unexpected Sub-TLVs Clarification for configuration

Clarification of handling FUP

Resident time compensation for

 AUTOSAR specific TLV added Interface to StbM and EthIf reworked (incl. support for immediate Timesync message

 Various enhancements and corrections (e.g. postbuild

changed to return "void"

<Bus>TSyn\_SetTransmissionMode

 Call of StbM\_BusSetGlobalTime() added - sequence diagrams

'const' added to input arguments

**Document Title** Specification of Time

**Document Change History**

SWS.

parameter

messages

switches added

transmission)

configuration)

corrected

passed by pointer

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 676

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

1 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Release Management

2014-10-31 4.2.1 AUTOSAR

2 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

3 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

8 [API specification................................................................................................](#page-31-0) 32

9 Sequence diagrams [..........................................................................................](#page-38-0) 39

10 [Configuration specification.............................................................................](#page-47-0) 48

10.1 How to read this chapter [..........................................................................](#page-47-1) 48 10.2 [Containers and configuration parameters](#page-47-2) ................................................ 48 10.2.1 [EthTSyn.............................................................................................](#page-47-3) 48 10.2.2 EthTSynGeneral [................................................................................](#page-50-0) 51 10.2.3 EthTSynGlobalTimeDomain [..............................................................](#page-53-0) 54 10.2.4 [EthTSynGlobalTimeFollowUpDataIDList...........................................](#page-55-0) 56 10.2.5 [EthTSynGlobalTimeFollowUpDataIDListElement..............................](#page-56-0) 57 10.2.6 [EthTSynPortConfig............................................................................](#page-57-0) 58 10.2.7 [EthTSynPortRole...............................................................................](#page-61-0) 62 10.2.8 [EthTSynPdelayConfig........................................................................](#page-61-1) 62 10.2.9 [EthTSynGlobalTimeMaster................................................................](#page-63-0) 64 10.2.10 [EthTSynCrcTimeFlagsTxSecured](#page-68-0) ..................................................... 69 10.2.11 [EthTSynGlobalTimeSlave..................................................................](#page-69-0) 70 10.2.12 EthTSynCrcFlagsRxValidated [...........................................................](#page-72-0) 73 10.3 [Published Information...............................................................................](#page-74-0) 75

9.1 EthIf\_EnableEgressTimeStamp [..................................................................](#page-38-1) 39 9.2 Time Master Sync/Follow\_Up and Pdelay – [Tx......................................](#page-39-0) 40 9.3 Time Slave Sync/Follow\_Up and Pdelay – Rx [.......................................](#page-40-0) 41 9.4 Time measurement with Switches [...............................................................](#page-43-0) 44 9.4.1 [Time Aware Bridge with GTM as Management CPU –](#page-43-1) Tx .................... 44 9.4.2 [Time Aware Bridge without GTM as Management CPU –](#page-45-0) Tx ............... 46 9.4.3 [Time Aware Bridge without GTM as Management CPU –](#page-46-0) Rx............... 47

8.1 [API...............................................................................................................](#page-31-1) 32 8.1.1 Imported types [......................................................................................](#page-31-2) 32 8.1.2 [Type definitions.....................................................................................](#page-31-3) 32 8.1.3 Function definitions [...............................................................................](#page-32-0) 33 8.1.4 Call-back notifications [...........................................................................](#page-33-0) 34 8.1.5 [Scheduled functions..............................................................................](#page-35-0) 36 8.1.6 Expected Interfaces [..............................................................................](#page-36-0) 37

5 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

synchronization of a Time Master and a Time Slave

<span id="page-5-1"></span>**Figure 1: Timesync modules in the AUTOSAR Layered Architecture**

specified in [\[12\].](#page-7-3)

those with lower priority

AUTOSAR Layered Architecture.

features:

The EthTSyn module handles the Time Synchronization Protocol on Ethernet as

In addition to what is specified in [\[12\]](#page-7-3) the EthTSyn module supports the following

"Immediate" transmission of Time Synchronization messages for fast (re-)

The EthTSyn is tightly coupled to the Synchronized Time-Base Manager (StbM; refer to [\[6\]\)](#page-7-4), which is responsible for interpolating (a local instance of) a Synchronized Time Base between the reception of 2 consecutive Sync messages for that Time Base. The StbM also provides the service interface for Time Synchronization to the application. [Figure 1](#page-5-1) shows the Time Synchronization related modules in the

Debouncing of Timesync PDUs to avoid that a PDU with higher priority blocks

6 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms, Abbreviations and Definitions**

**Abbreviation / Acronym: Description**

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging

CID Company ID (IEEE)

DET Default Error Tracer

GM(C) Grand Master (Clock) OFS Offset synchronization

PDU Protocol Data Unit

TG Time Gateway

TSD Time Sub-domain

VLAN Virtual Local Area Network

TS Time Slave

PTP Precision Time Protocol

Timesync Time Synchronization

ETH Ethernet

BMCA Best Master Clock Algorithm

CRC Cyclic Redundancy Checksum

DEM Diagnostic Event Manager

This section lists module local Abbreviations and Definitions. For a complete set of

Synchronized Time Base related terms refer to the corresponding chapter in [\[5\].](#page-7-5)

<Bus>TSyn A bus specific Time Synchronization module

same PDU.

Follow\_Up Time transport message (Follow-Up)

StbM Synchronized Time-Base Manager

Sync Time synchronization message (Sync)

TLV Type, Length, Value field (acc. to IEEE 802.1AS)

Debounce Time Minimum gap between two Tx messages with the

EthTSyn Time Synchronization Provider module for Ethernet

Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

7 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[3] Requirements on Time Synchronization AUTOSAR\_RS\_TimeSynchronization.pdf

AUTOSAR\_SRS\_Ethernet.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[7] Specification of the Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf

[8] Specification of Default Error Tracer

AUTOSAR\_SWS\_CRCLibrary.pdf

[11] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[9] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager.pdf

<span id="page-7-7"></span>[10] AUTOSAR Specification of CRC Routines

<span id="page-7-3"></span>[12] Specification of Time Synchronization Protocol AUTOSAR\_PRS\_TimeSynchronizationProtocol.pdf

<span id="page-7-6"></span>[13] IEEE Standard 802.1AS™- 30 of March 2011

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

[4] Requirements on Ethernet Support in AUTOSAR

<span id="page-7-5"></span>[5] General Specification of Basic Software Modules

<span id="page-7-4"></span>[6] Specification of Synchronized Time-Base Manager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

<span id="page-7-1"></span>**3.1 Input documents**

8 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

[14] IEEE 802.1Q-2011 - IEEE Standard for Local and metropolitan area networks - Media Access Control (MAC) Bridges and Virtual Bridged Local Area Networks

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

a General Specification on Basic Software (SWS BSW General [\[5\]\)](#page-7-5) which is

a Time Synchronization Protocol Specification (PRS Time Synchronization

<span id="page-8-0"></span>**3.3 Related specification**

also valid for EthTSyn and

the SWS BSW General [\[5\]](#page-7-5) and

Protocol [\[12\]\)](#page-7-3) which is also valid for EthTSyn.

shall be considered additionally and as required specification for EthTSyn.

the PRS Time Synchronization Protocol [\[12\]](#page-7-3)

AUTOSAR provides

Thus,

9 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

the transmission of Sync messages.

it as a source for the Virtual Local Time.

1. No support of BMCA protocol, like specified in [\[13\].](#page-7-6)

which is optional and not considered by this specification.

<span id="page-9-2"></span>as defined in["\[13\],](#page-7-6) ANNEX B.1.2 Time measurement granularity".

as defined in["\[13\],](#page-7-6) ANNEX B.1.2 Time measurement granularity".

<span id="page-9-3"></span>**4.3 Applicability to car domains**

2. No support of Announce and Signaling messages, like specified in [\[13\].](#page-7-6) 3. The reception of a Pdelay\_Req is not taken as a pre-condition to start with

<span id="page-9-4"></span>4. The Rate Correction will be performed by the StbM, which does not require the Pdelay mechanism. For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by EthTSyn itself,

5. Because of [\(4\)](#page-9-4), EthTSyn will not maintain the Ethernet HW clock, but may use

6. While IEEE 802.1AS states, that IEEE 802.1AS message shall not have a VLAN tag nor a priority tag, EthTSyn would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved multicast address using the range of 01:80:C2:00:00:00 .. 0F.

Time Master and Time Slave shall work with a Time Base reference clock accuracy

Time Master and Time Slave shall work with a Time Base reference clock accuracy

Systems requiring a common Time Base to ECUs independent to which bus system

<span id="page-9-1"></span>**4.1 Limitations**

**4.2 Accuracy**

the ECU is connected.

10 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

 StbM – Get and set the current time value EthIf – Receiving and transmitting messages BswM – Coordination of network access DET – Reporting of development errors

The Global Time Synchronization over Ethernet (EthTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the Ethernet Interface (EthIf), the

Basic Software Mode Manager (BswM) and the Default Error Tracer (DET).

11 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

«module» EthTSyn

12 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

«generic\_interface» ProvideTxBuffer

+EthIf

EthIf\_GetCurrentTime

EthIf\_EnableEgressTimeStamp

EthIf\_GetEgressTimeStamp

EthIf\_GetIngressTimeStamp

StbM\_BusSetGlobalTime

StbM\_BusGetCurrentTime

StbM\_GetCurrentVirtualLocalTime

EthIf\_Transmit

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

Det\_ReportError

Crc\_CalculateCRC8H2F

EthIf\_SetSwitchMgmtInfo

AUTOSAR CP Release 4.4.0

EthTSyn\_GetVersionInfo

EthTSyn\_Init

EthTSyn\_MainFunction

EthTSyn\_RxIndication

EthTSyn\_SetTransmissionMode

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

«optional»

«optional»

EthTSyn\_TrcvLinkStateChg

EthTSyn\_TxConfirmation

EthTSyn\_Types

StbM\_GetOffset

«optional»

«optional»

«optional»

Det\_ReportRuntimeError

StbM\_GetTimeBaseUpdateCounter

StbM\_GetTimeBaseStatus

EthIf\_SwitchEnableTimeStamping

StbM\_GetCurrentTime

<span id="page-12-0"></span>**Figure 2: Module dependencies of the EthTSyn module**

<span id="page-12-1"></span>**5.1 File structure**

**5.1.1 Code file structure**

[\[5\].](#page-7-5)

13 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

SWS\_EthTSyn\_00130, SWS\_EthTSyn\_00131, SWS\_EthTSyn\_00132, SWS\_EthTSyn\_00133, SWS\_EthTSyn\_00134, SWS\_EthTSyn\_00135, SWS\_EthTSyn\_00136, SWS\_EthTSyn\_00137, SWS\_EthTSyn\_00139, SWS\_EthTSyn\_00187,

SWS\_EthTSyn\_00003, SWS\_EthTSyn\_00010, SWS\_EthTSyn\_00013, SWS\_EthTSyn\_00014, SWS\_EthTSyn\_00017, SWS\_EthTSyn\_00019, SWS\_EthTSyn\_00020, SWS\_EthTSyn\_00021, SWS\_EthTSyn\_00022, SWS\_EthTSyn\_00024, SWS\_EthTSyn\_00031, SWS\_EthTSyn\_00032, SWS\_EthTSyn\_00033, SWS\_EthTSyn\_00035, SWS\_EthTSyn\_00036, SWS\_EthTSyn\_00039, SWS\_EthTSyn\_00040, SWS\_EthTSyn\_00042, SWS\_EthTSyn\_00043, SWS\_EthTSyn\_00044, SWS\_EthTSyn\_00045, SWS\_EthTSyn\_00047, SWS\_EthTSyn\_00049, SWS\_EthTSyn\_00052, SWS\_EthTSyn\_00104, SWS\_EthTSyn\_00122, SWS\_EthTSyn\_00123, SWS\_EthTSyn\_00124, SWS\_EthTSyn\_00127, SWS\_EthTSyn\_00128, SWS\_EthTSyn\_00148, SWS\_EthTSyn\_00159, SWS\_EthTSyn\_00160, SWS\_EthTSyn\_00161, SWS\_EthTSyn\_00162, SWS\_EthTSyn\_00179, SWS\_EthTSyn\_00180, SWS\_EthTSyn\_00188, SWS\_EthTSyn\_00189, SWS\_EthTSyn\_00190, SWS\_EthTSyn\_00200, SWS\_EthTSyn\_00201, SWS\_EthTSyn\_00202, SWS\_EthTSyn\_00203,

SWS\_EthTSyn\_00019, SWS\_EthTSyn\_00020, SWS\_EthTSyn\_00021, SWS\_EthTSyn\_00022, SWS\_EthTSyn\_00029, SWS\_EthTSyn\_00129, SWS\_EthTSyn\_00145, SWS\_EthTSyn\_00146

SWS\_EthTSyn\_00202

SWS\_EthTSyn\_00204

SWS\_EthTSyn\_00051

SWS\_EthTSyn\_00051

SWS\_EthTSyn\_00051

SWS\_EthTSyn\_00150

<span id="page-13-0"></span>**6 Requirements traceability**

RS\_TS\_20047 The Timesync over Ethernet

RS\_TS\_20048 The Timesync over Ethernet

RS\_TS\_20051 The Timesync over Ethernet

RS\_TS\_20052 The configuration of the

RS\_TS\_20053 The configuration of the

module shall detect and

synchronization protocol /

Time Synchronization over Ethernet module shall allow the module to work as a

Time Synchronization over Ethernet module shall allow the module to work as a

Time Synchronization shall evaluate and propagate Time Gateway relevant

module shall provide the

handle errors in

communication

Time Master

Time Slave

information

RS\_TS\_20058 The Timesync over Ethernet

RS\_TS\_20054 The Implementation of the

transmission

module shall trigger Time Base Synchronization

module shall support IEEE

802.1AS as well as AUTOSAR extensions

**Requirement Description Satisfied by**

14 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

SWS\_EthTSyn\_00031, SWS\_EthTSyn\_00047

SWS\_EthTSyn\_00080, SWS\_EthTSyn\_00087, SWS\_EthTSyn\_00096, SWS\_EthTSyn\_00111,

SWS\_EthTSyn\_00080, SWS\_EthTSyn\_00087,

SWS\_EthTSyn\_00198, SWS\_EthTSyn\_00199

SWS\_EthTSyn\_00003, SWS\_EthTSyn\_00200,

SWS\_EthTSyn\_00006, SWS\_EthTSyn\_00008

SWS\_EthTSyn\_00029, SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00041, SWS\_EthTSyn\_00172, SWS\_EthTSyn\_00174, SWS\_EthTSyn\_00175

SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00041, SWS\_EthTSyn\_00172, SWS\_EthTSyn\_00174,

SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00144

SWS\_EthTSyn\_00153

SWS\_EthTSyn\_00153

SWS\_EthTSyn\_00201

SWS\_EthTSyn\_00175

precision of Synchronized

module shall access all communication ports belonging to Time Synchronization

module shall support means

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset

module shall support a static (pre)configuration of IEEE

shall be able to initialize variables and hardware in a separate initialization

Software Modules shall check passed API parameters for validity

development errors

notifications

to protect the Time Synchronization protocol

measurement and synchronization protocol

Time Bases RS\_TS\_20059 The Timesync over Ethernet

RS\_TS\_20061 The Timesync over Ethernet

RS\_TS\_20062 The Timesync over Ethernet

RS\_TS\_20063 The Timesync over Ethernet

Time Bases

802.1AS Pdelay

RS\_TS\_20066 The Timesync over Ethernet

SRS\_BSW\_00101 The Basic Software Module

function

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00385 List possible error

15 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

This chapter defines the behavior of the module EthTSyn, responsible for the Time Synchronization over Ethernet. The API of the module is defined in chapter [8,](#page-31-0) while

The module EthTSyn is responsible to ensure the collection and distribution of synchronized time information across the Ethernet network. It interacts with the StbM

If the parameter EthTSynFramePrio (**[ECUC\\_EthTSyn\\_00034 :](#page-57-1)** ) exists, the EthTSynGlobalTimeEthIfRef (**[ECUC\\_EthTSyn\\_00065 :](#page-58-0)** ) shall refer to a Virtual

Time Slave and Time Master shall use the EthTSynFramePrio (**[ECUC\\_EthTSyn\\_00034 :](#page-57-1)** ) value as priority parameter when calling

The Global Time Synchronization over Ethernet is initialized via EthTSyn\_Init(). Except for EthTSyn\_GetVersionInfo() and EthTSyn\_Init(), the API functions of the EthTSyn module may only be called when the module has been

A call to EthTSyn\_Init() initializes all internal variables and sets the EthTSyn

<span id="page-15-4"></span>Refer to chapter 5.2 VLAN Support in [\[12\]](#page-7-3) for additional requirements.

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-1"></span>the configuration is defined in chapter [10.](#page-47-0)

<span id="page-15-3"></span>Refer to chapter 5.1 General in [\[12\].](#page-7-3)

Ethernet Controller representing a VLAN.

<span id="page-15-2"></span>and provides all Ethernet specific functions to the StbM.

**7.1 Overview**

**7.1.1 General**

**7.1.2 VLAN Support**

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

**7.2 Initialization**

properly initialized.

⌋(SRS\_BSW\_00101)

**[SWS\_EthTSyn\_00006]**⌈

module to the initialized state.

**[SWS\_EthTSyn\_00008]**⌈

**[SWS\_EthTSyn\_00148]**⌈

**[SWS\_EthTSyn\_00162]**⌈

EthIf\_ProvideTxBuffer().

16 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

When EthTSyn\_Init() is called in initialized state, the EthTSyn module shall re-

When EthTSyn\_Init() is called in initialized state, the EthTSyn module shall set

If HW Timestamping is enabled, the StbM could also use the ETH free running counter for interpolation of the local instance of the Global Time. There are however

• A Global Time Master or a Time Gateway is connected to different CAN/ETH busses and HW timestamping of each CAN/ETH communication controller is

In such a case conversions are required between the timestamps of different Virtual

• The StbM uses (i.e., captures, stores and returns) only timestamps in the scope

• <Bus>TSyn modules thus need to convert timestamps from their Virtual Local Time source to the scope of the StbM's Virtual Local Time source in case different scopes are used when either passing a global time to the StbM or when obtaining it from the StbM (refer to alternative label "Time Source of StbM" in

• The conversion can happen linearly, i.e., no rate correction terms need to be

If EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-58-1)** ) is set to 0,

If EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-58-1)** ) is greater than 0, EthTSyn shall always consider debouncing for all Timesync PDUs (Sync, Follow\_Up, Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up) as

**7.3 Handling of different Virtual Local Time sources**

use cases when the StbM is configured to use the GPT instead, e.g.

initialize its internal variables.

each port-specific Pdelay value to 0.

unsynchronized with each other.

of its Virtual Local Time source.

[Figure 5](#page-39-1) and [Figure 6\)](#page-42-0).

determined and applied.

EthTSyn shall ignore any debouncing.

<span id="page-16-1"></span>**7.4 Debounce Time**

**[SWS\_EthTSyn\_00130]**⌈

**[SWS\_EthTSyn\_00131]**⌈

**[SWS\_EthTSyn\_00132]**⌈

⌋(RS\_TS\_20047)

described below. ⌋(RS\_TS\_20047)

**[SWS\_EthTSyn\_00010]**⌈

⌋(SRS\_BSW\_00101)

<span id="page-16-0"></span>⌋(RS\_TS\_20048)

Local Time sources:

17 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-58-1)** ) represents the reload value of a debounceCounter that will be reloaded at that point in time,

where a Timesync PDU has been sent and that will be decremented on each

A new Timesync PDU shall only be sent, if the corresponding debounceCounter

Each port of a EthTSynGlobalTimeDomain shall have its own

EthTSyn\_MainFunction() call if no Timesync PDU is transmitted.

<span id="page-17-0"></span>**7.5 Pdelay Protocol for Latency Calculation**

<span id="page-17-1"></span>**Figure 3: Propagation Delay Measurement (Pdelay)**

(**[ECUC\\_EthTSyn\\_00070 :](#page-62-0)** ))

The EthTSyn module shall use for latency calculation

Pdelay\_Resp\_Follow\_Up according to [Figure 3,](#page-17-1)

depending on configuration of EthTSynGlobalTimeTxPdelayReqPeriod

(refer to PRS\_TS\_00011 in [\[12\]\)](#page-7-3), the following sequence shall be applied: 1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

**[SWS\_EthTSyn\_00003]**⌈

(**[ECUC\\_EthTSyn\\_00071 :](#page-62-1)** ). ⌋(RS\_TS\_20048, RS\_TS\_20066)

**[SWS\_EthTSyn\_00200]**⌈

⌋(RS\_TS\_20047)

has reached 0. ⌋(RS\_TS\_20047)

**[SWS\_EthTSyn\_00133]**⌈

**[SWS\_EthTSyn\_00187]**⌈

debounceCounter. ⌋(RS\_TS\_20047)

18 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If Master and Time Slave transmit Pdelay\_Req for latency calculation with the cycle

either static Pdelay values (EthTSynGlobalTimePropagationDelay

or runtime-based values calculated by Pdelay\_Req, Pdelay\_Resp,

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set

If Time Master and Time Slave transmit Pdelay\_Resp for latency calculation cycle

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set

On invocation of EthTSyn\_TxConfirmation() the egress time stamp shall be retrieved for **t1** (Pdelay\_Req) from the EthIf via EthIf\_GetEgressTimeStamp() according to [Figure 5,](#page-39-1) if EthTSynHardwareTimestampSupport

On invocation of EthTSyn\_TxConfirmation() the egress time stamp shall be retrieved for **t1** (Pdelay\_Req) from the StbM via StbM\_GetCurrentVirtualLocalTime() according to [Figure 5,](#page-39-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-51-0)** is set to

On invocation of EthTSyn\_TxConfirmation() the responseOriginTimestamp **t3** valid for Pdelay\_Resp\_Follow\_Up shall be retrieved from the from the EthIf via EthIf\_GetEgressTimeStamp() according to [Figure 5,](#page-39-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-51-0)** is set to

(refer to PRS\_TS\_00012 in [\[12\]\)](#page-7-3) the following sequence shall be applied: 1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

3. Trigger transmit request via EthIf\_Transmit()

3. Trigger transmit request via EthIf\_Transmit()

to TRUE

**[SWS\_EthTSyn\_00201]**⌈

to TRUE

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

is set to FALSE. ⌋(RS\_TS\_20048)

FALSE.

TRUE.

<span id="page-18-0"></span>**[SWS\_EthTSyn\_00013]**⌈

**[SWS\_EthTSyn\_00123]**⌈

**[SWS\_EthTSyn\_00159]**⌈

**[SWS\_EthTSyn\_00122]**⌈

⌋(RS\_TS\_20048, RS\_TS\_20066)

⌋(RS\_TS\_20048, RS\_TS\_20066)

**[\(ECUC\\_EthTSyn\\_00018 : \)](#page-51-0)** is set to TRUE.

19 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

On invocation of EthTSyn\_TxConfirmation() the responseOriginTimestamp **t3** valid for Pdelay\_Resp\_Follow\_Up shall be retrieved from the StbM via StbM\_GetCurrentVirtualLocalTime() on egress of Pdelay\_Resp according to [Figure 5](#page-39-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-51-0)**

If EthTSynGlobalTimePdelayRespEnable (**[ECUC\\_EthTSyn\\_00069 :](#page-62-2)** ) is set to TRUE, Time Master and Time Slave shall transmit Pdelay\_Resp\_Follow\_Up with the transmission timestamp of that messages as defined in **[\[SWS\\_EthTSyn\\_00013\]](#page-18-0)** as well as defined in [\[13\]](#page-7-6) chapter 11.1.2 "Propagation delay measurement" considering debounceCounter which represents a time offset between

2. Trigger transmit request with the transmission timestamp of

On invocation of EthTSyn\_RxIndication() the requestReceiptTimestamp **t2** valid for Pdelay\_Resp shall be retrieved from the EthIf via EthIf\_GetIngressTimeStamp() on ingress of Pdelay\_Req according to [Figure](#page-42-0)  [6,](#page-42-0) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-51-0)** is set to

On invocation of EthTSyn\_RxIndication() the requestReceiptTimestamp **t2** valid for Pdelay\_Resp shall be retrieved from the StbM via StbM\_GetCurrentVirtualLocalTime() on ingress of Pdelay\_Req according to [Figure 6,](#page-42-0) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-51-0)**

On invocation of EthTSyn\_RxIndication() the ingress time stamp shall be retrieved for **t4** (Pdelay\_Resp) from the EthIf via EthIf\_GetIngressTimeStamp() according to [Figure 6,](#page-42-0) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

**[\[SWS\\_EthTSyn\\_00013\]](#page-18-0)** via EthIf\_Transmit()

**[SWS\_EthTSyn\_00014]**⌈

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

is set to FALSE. ⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

TRUE.

TRUE.

FALSE.

**[SWS\_EthTSyn\_00160]**⌈

**[SWS\_EthTSyn\_00124]**⌈

**[SWS\_EthTSyn\_00049]**⌈

**[SWS\_EthTSyn\_00161]**⌈

Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up.

For that, the following sequence shall be applied:

20 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

On invocation of EthTSyn\_RxIndication() the ingress time stamp shall be retrieved for **t4** (Pdelay\_Resp) from the StbM via StbM\_GetCurrentVirtualLocalTime() according to [Figure 6,](#page-42-0) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to

<span id="page-20-0"></span>**7.6 Message Format**

<span id="page-20-1"></span>Refer to chapter 5.3 Message format in [\[12\]](#page-7-3) for additional requirements.

<span id="page-20-2"></span>Refer to chapter 5.3.1.1 Sync and Follow\_Up acc. to IEEE 802.1AS in [\[12\].](#page-7-3)

Refer to chapter 5.3.1.2 Sync and Follow\_Up acc. to AUTOSAR in [\[12\].](#page-7-3)

Refer to chapter 5.3.1.3 Follow\_Up Message Header [AUTOSAR] in [\[12\].](#page-7-3)

Refer to chapter 5.3.1.6 AUTOSAR *TLV Sub-TLV*: Time Secured in [\[12\].](#page-7-3)

Refer to chapter 5.3.1.7 AUTOSAR *TLV Sub-TLV*: Status Secured in [\[12\].](#page-7-3)

The StbM\_UserDataType.userDataLength shall be set accordingly.

*Sub-TLV*: UserData shall be excluded from the message.

**7.6.2.2.4 AUTOSAR TLV** *Sub-TLV***: OFS Secured / Not Secured**

The AUTOSAR *Sub-TLV*: UserData shall be mapped to the StbM\_UserDataType, whereas the User Byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to

If StbM\_UserDataType.userDataLength is set to 0 the complete AUTOSAR

Refer to chapter 5.3.1.8 AUTOSAR *TLV Sub-TLV*: UserData Secured / Not Secured

**7.6.2.2.2 AUTOSAR TLV** *Sub-TLV***: Status Secured / Not Secured**

**7.6.2.2.3 AUTOSAR TLV** *Sub-TLV***: UserData Secured / Not Secured**

**7.6.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

**7.6.2 Sync and Follow\_Up acc. to AUTOSAR**

**7.6.2.1 Follow\_Up Message Header [AUTOSAR]**

Refer to chapter 5.3.1.5 AUTOSAR *TLV* Sub-TLVs in [\[12\].](#page-7-3)

**7.6.2.2.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

StbM\_UserDataType.userByte0 etc.).

⌋(RS\_TS\_20061, RS\_TS\_20062)

⌋(RS\_TS\_20061, RS\_TS\_20062)

in [\[12\]](#page-7-3) for additional requirements.

**7.6.2.2 AUTOSAR TLV** *Sub-TLV's*

**[SWS\_EthTSyn\_00080]**⌈

**[SWS\_EthTSyn\_00153]**⌈

21 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The User Data of the AUTOSAR *Sub-TLV*: OFS shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to

Refer to chapter 5.3.1.9 AUTOSAR *TLV Sub-TLV*: OFS Secured / Not Secured in

<span id="page-21-1"></span>Refer to chapter 5.6.2 Acting as Time Master in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.3.1 Message Processing in [\[12\]](#page-7-3) for additional requirements.

StbM\_BusGetCurrentTime()according to [Figure 5](#page-39-1)

4. Trigger transmit request via EthIf\_Transmit()

**Note:** The timeBaseStatus can be read from StbM by

2. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

StbM\_GetTimeBaseStatus(), StbM\_BusGetCurrentTime() or

If the Time Master transmits a Sync message (refer to [PRS\_TS\_00016] in [\[12\]\)](#page-7-3), the

1. The Global Time Tuple [T0;T0VLT] shall be retrieved from the StbM via

3. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set

The StbM\_UserDataType.userDataLength shall be set accordingly.

**[SWS\_EthTSyn\_00087]**⌈

StbM\_UserDataType.userByte0 etc.).

⌋(RS\_TS\_20061, RS\_TS\_20062)

<span id="page-21-0"></span>[\[12\]](#page-7-3) for additional requirements.

**7.7 Acting as Time Master**

following sequence shall be applied:

⌋(RS\_TS\_20047, RS\_TS\_20048)

StbM\_GetCurrentTime().

**[SWS\_EthTSyn\_00127]**⌈

<span id="page-21-2"></span>**[SWS\_EthTSyn\_00017]**⌈

TRUE.

⌋(RS\_TS\_20048)

**7.7.1 Message processing**

**[SWS\_EthTSyn\_00202]**⌈

to TRUE

22 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the following sequence shall be applied on

On invocation of EthTSyn\_TxConfirmation() the egress time stamp of the Sync message shall be retrieved via EthIf\_GetEgressTimeStamp() from the EthIf and converted to the Virtual Local Time T2VLT according to [Figure 5,](#page-39-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to

invocation of EthTSyn\_TxConfirmation() or in the following

2. the current time of the Ethernet hardware counter shall be retrieved via EthIf\_GetCurrentTime() from the EthIf and converted to the Virtual

3. the current value of the Virtual Local Time of the Time Base shall be retrieved

4. the preciseOriginTimestamp shall be calculated as T0 – (T3VLT – T2VLT) +

**Note:** When using interrupt mode **with interrupt nesting disabled**, the EthTSyn does not need to explicitly establish a protection against interruptions in EthTSyn\_TxConfirmation(), because this is implicitly done by the controller.

If EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the preciseOriginTimestamp shall be calculated as

If EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to

The Time Master shall consider the debounceCounter, which represents a time offset between Sync and Follow\_Up message, before transmitting the Follow\_Up

If the Time Master transmits a Follow\_Up message (refer to [PRS\_TS\_00018] in

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer() 2. Trigger transmit request with the transmission timestamp of

**[\[SWS\\_EthTSyn\\_00017\]](#page-21-2)** via EthIf\_Transmit()

FALSE T0 shall be used as value for the preciseOriginTimestamp.

1. Protect the following two steps against interruptions:

as T4VLT via StbM\_GetCurrentVirtualLocalTime()

EthTSyn\_MainFunction() call:

Local Time T3VLT .

(T4VLT – T0VLT)

**[SWS\_EthTSyn\_00188]**⌈

**[SWS\_EthTSyn\_00189]**⌈

**[SWS\_EthTSyn\_00204]**⌈

**[SWS\_EthTSyn\_00203]**⌈

**7.7.1.1 Runtime Error detection**

**[SWS\_EthTSyn\_00145]**⌈

[\[12\]\)](#page-7-3), the following sequence shall be applied:

T0 – (T0VLT – T2VLT). ⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

message.

⌋(RS\_TS\_20048)

23 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSynMasterSlaveConflictDetection (**[ECUC\\_EthTSyn\\_00075 :](#page-52-0)** ) is set to TRUE and if the Time Master receives a Sync message from another Time Master, it shall report a runtime error by calling

Det\_ReportRuntimeError(ETHTSYN\_E\_TMCONFLICT) and discard the received

In addition to the standard cyclic message transmission, an immediate message transmission might be required. Depending on configuration, the EthTSyn module checks on each EthTSyn\_MainFunction() call the necessity for a Timesync

If EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-64-0)** ) is set to TRUE, EthTSyn shall check within each EthTSyn\_MainFunction() call by calling StbM\_GetTimeBaseUpdateCounter() if the returned

 EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-64-0)** ) is set to TRUE and the timeBaseUpdateCounter[timeBaseId] for the updated Time

and the GLOBAL\_TIME\_BASE bit within the timeBaseStatus, which is read

EthTSyn shall trigger an immediate transmission of Time Synchronization messages

message transmission for each Time Base, where a Master Port belongs to.

Sync message. ⌋(RS\_TS\_20051)

**7.7.1.2 Frame Debouncing**

**[SWS\_EthTSyn\_00134]**⌈

**[SWS\_EthTSyn\_00135]**⌈

from StbM, is set,

belonging to this Time Base.

StbM\_GetCurrentTime().

**[SWS\_EthTSyn\_00136]**⌈

**[SWS\_EthTSyn\_00137]**⌈

⌋(RS\_TS\_20047)

⌋(RS\_TS\_20047)

⌋(RS\_TS\_20047)

If

Refer to chapter 5.6.2.1.1 Frame Debouncing in [\[12\].](#page-7-3)

**7.7.1.3 Immediate Time Synchronization**

timeBaseUpdateCounter has been changed.

Base resp. timeBaseId has been changed

**Note:** The timeBaseStatus can be read from StbM by

StbM\_GetTimeBaseStatus(),StbM\_BusGetCurrentTime() or

The debounceCounter as described in [7.4](#page-16-1) has always to be considered.

24 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynCyclicMsgResumeTime (**[ECUC\\_EthTSyn\\_00047 :](#page-64-1)** ) represents the timeout value of a cyclicMsgResumeCounter that shall be started when a Sync has been sent immediately, asynchronous to the cyclic transmission. The

If EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-64-0)** ) is set to TRUE, EthTSynCyclicMsgResumeTime (**[ECUC\\_EthTSyn\\_00047 :](#page-64-1)** ) shall be considered.

cyclicMsgResumeCounter shall be decremented on each invocation of EthTSyn\_MainFunction() if no Timesync PDU is transmitted asynchronously.

If the cyclicMsgResumeCounter has reached a value equal or less than 0, EthTSyn shall resume cyclic Timesync message transmission by sending a Sync.

A transceiver link state change (notification call of EthTSyn\_TrcvLinkStateChg()) from ETHTRCV\_LINK\_STATE\_ACTIVE to ETHTRCV\_LINK\_STATE\_DOWN resets the state machines for transmission and

A transceiver link state change (notification call of EthTSyn\_TrcvLinkStateChg()) from ETHTRCV\_LINK\_STATE\_DOWN to ETHTRCV\_LINK\_STATE\_ACTIVE (re-)starts the transmission and reception of Time

If EthTSyn\_SetTransmissionMode() is called and the parameter Mode equals ETHTSYN\_TX\_OFF, all transmit request from EthTSyn shall be omitted on this

If EthTSyn\_SetTransmissionMode() is called and the parameter Mode equals ETHTSYN\_TX\_ON, all transmit request from EthTSyn on this Ethernet controller shall

Refer to chapter 5.6.2.2 Message Field Calculation and Assembling in [\[12\]](#page-7-3) for

⌋(RS\_TS\_20047)

<span id="page-24-0"></span>⌋(RS\_TS\_20047)

**[SWS\_EthTSyn\_00139]**⌈

**[SWS\_EthTSyn\_00019]**⌈

**[SWS\_EthTSyn\_00020]**⌈

Synchronization messages.

**[SWS\_EthTSyn\_00021]**⌈

**[SWS\_EthTSyn\_00022]**⌈

be able to be transmitted.

additional requirements.

**7.7.3.1 SGW Calculation**

Ethernet controller.

⌋(RS\_TS\_20048, RS\_TS\_20051)

⌋(RS\_TS\_20048, RS\_TS\_20051)

<span id="page-24-1"></span>⌋(RS\_TS\_20048, RS\_TS\_20051)

**7.7.3 Message Field Calculation and Assembling**

Refer to chapter 5.6.2.2.1 SGW Calculation in [\[12\].](#page-7-3)

⌋(RS\_TS\_20048, RS\_TS\_20051)

**7.7.2 Link State and Transmission Mode**

reception of Time Synchronization messages.

25 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The Time Master shall get the Offset Time Base value from the StbM via

Refer to chapter 5.6.2.2.2 OFS Calculation in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.2.2.3 CRC Calculation in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.2.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.2.2.3.2 AUTOSAR TLV Sub-TLV: Status secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.2.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.2.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured in [\[12\].](#page-7-3)

The function Crc\_CalculateCRC8H2F() as defined in [\[10\]](#page-7-7) shall be used to

**7.7.3.2 OFS Calculation**

**[SWS\_EthTSyn\_00199]**⌈

**7.7.3.3 CRC Calculation**

**[SWS\_EthTSyn\_00096]**⌈

calculate the *CRC* if configured.

**7.7.3.4 Message Assembling**

shall assemble the message as follows:

1. If Sync: Calculate Message Header

3. If Follow\_Up: Calculate IEEE *TLV*

Message Header inclusive correctionField

a. Calculate *CRC* (configuration dependent)

**[SWS\_EthTSyn\_00104]**⌈

⌋(RS\_TS\_20048)

**7.7.3.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

**7.7.3.3.2 AUTOSAR TLV** *Sub-TLV***: Status secured**

**7.7.3.3.3 AUTOSAR TLV** *Sub-TLV***: UserData secured**

**7.7.3.3.4 AUTOSAR TLV** *Sub-TLV***: OFS secured**

StbM\_GetOffset().

⌋(RS\_TS\_20063)

⌋(RS\_TS\_20061)

26 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

For each transmission of a Time Synchronization message, the EthTSyn module

2. If Follow\_Up: Calculate Follow\_Up.preciseOriginTimestamp and

4. If Follow\_Up: Calculate AUTOSAR *TLV* (configuration dependent)

5. Copy all data to the appropriate position within the related message

<span id="page-26-1"></span>Refer to chapter 5.6.3 Acting as Time Slave in [\[12\]](#page-7-3) for additional requirements.

Additional content to this chapter can be found in the [\[12\]](#page-7-3) in chapter 5.6.3.1 Message

On invocation of EthTSyn\_RxIndication the ingress time stamp shall be retrieved for Sync via EthIf\_GetIngressTimeStamp() from the EthIf and converted to the Virtual Local Time T1VLT according to [Figure 6,](#page-42-0) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to

On invocation of EthTSyn\_RxIndication and if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to

1. Immediately establish a protection against interruptions and run the next step

2. Retrieve the reference time T1VLT for the Sync message via

**Note:** Immediately protecting against interruptions means that there shall be no frame checks before. If called in context of the Rx interrupt with interrupt nesting disabled, protection against interruptions is implicitly done by the controller. Once the interrupts are locked, it is ok to check whether the received message is a Sync message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., SC validation) shall be done before taking the snapshot. Once the snapshot has been taken it is ok to remove the protection against interruptions and to make the necessary validations. This means that a snapshot of the Virtual Local Time shall be taken even if the succeeding validations fail and thus making the

StbM\_GetCurrentVirtualLocalTime() from the StbM

3. The protection against interruptions may be removed now

<span id="page-26-0"></span>**7.8 Acting as Time Slave**

**7.8.1 Message processing**

**[SWS\_EthTSyn\_00128]**⌈

**[SWS\_EthTSyn\_00180]**⌈

directly afterwards:

FALSE the following sequence shall be applied:

Processing.

TRUE.

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

snapshot superfluous.

**[SWS\_EthTSyn\_00024]**⌈

Source for the Time Base.

27 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The Sync reception delay shall be calculated as T2VLT – T1VLT.

On invocation of EthTSyn\_RxIndication() or in the following EthTSyn\_MainFunction() call, a reference time shall be retrieved on reception of the Follow\_Up message via EthIf\_GetCurrentTime() from the EthIf and converted to the Virtual Local Time T2VLT, if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time

On invocation of EthTSyn\_RxIndication() or in the following EthTSyn\_MainFunction() call, a reference time shall be retrieved on reception of the Follow\_Up message if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base by applying the

2. the current time of the Ethernet hardware counter shall be retrieved via EthIf\_GetCurrentTime() from the EthIf and converted to the Virtual

3. the current value of the Virtual Local Time of the Time Base shall be retrieved

On invocation of EthTSyn\_RxIndication() or in the following EthTSyn\_MainFunction() call, the reference time T2VLT shall be retrieved on reception of the Follow\_Up message via StbM\_GetCurrentVirtualLocalTime() from the StbM, if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-51-0)** ) is set to

For a valid Follow\_Up message a new Time Tuple [T2;T2VLT] shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime(), according to

**Note:** The Pdelay value is not influenced by a RateRatio acc to [\[13\]](#page-7-6) Note-2 of

On an invocation of StbM\_BusSetGlobalTime() the current Pdelay value shall

1. Protect the following two steps against interruptions:

The Sync reception delay shall be calculated as T2VLT – T1VLT.

be passed by the parameter measureDataPtr->PathDelay.

as T2VLT via StbM\_GetCurrentVirtualLocalTime() 4. the sync reception delay shall be calculated as T3VLT – T1VLT

⌋(RS\_TS\_20048)

following sequence:

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

**[SWS\_EthTSyn\_00052]**⌈

[Figure 6,](#page-42-0) where T2 is the sum of:

correctionField,

 Pdelay and the Sync reception delay.

**[SWS\_EthTSyn\_00150]**⌈

**[SWS\_EthTSyn\_00129]**⌈

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20058)

preciseOriginTimestamp,

chapter 11.2.15.2.4 "computePropTime():".

FALSE.

**[SWS\_EthTSyn\_00179]**⌈

Local Time T3VLT

**[SWS\_EthTSyn\_00190]**⌈

28 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

When providing a new Global Time tuple to the StbM via StbM\_BusSetGlobalTime(), EthTSyn shall set the SYNC\_TO\_GATEWAY bit in timeBaseStatus (structure member, which is referenced by the parameter timeStampPtr), according to the *SGW* value (refer to [PRS\_TS\_00156]). The

If EthTSynMasterSlaveConflictDetection (**[ECUC\\_EthTSyn\\_00075 :](#page-52-0)** ) is set to TRUE and if the Time Slave receives a Sync frame with different sourcePortIdentity (i.e., different MAC addresses), it shall report a runtime error by calling Det\_ReportRuntimeError(ETHTSYN\_E\_TSCONFLICT) and discard

Additional content to this chapter can be found in the [\[12\]](#page-7-3) in chapter 5.6.3.2 Message

The Time Slave shall forward the new Offset Time to the StbM via StbM\_BusSetGlobalTime() (as calculated according to [PRS\_TS\_00110]), if

Refer to chapter 5.6.3.2.2 OFS Calculation in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.3.2.3 CRC Calculation in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.3.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured in [\[12\].](#page-7-3)

remaining status bits shall be set to 0.

**7.8.2 Message Field Validation and Disassembling**

Refer to chapter 5.6.3.2.1 SGW Calculation in [\[12\].](#page-7-3)

**7.8.1.1 Runtime Error detection**

Field Validation and Disassembling.

**[SWS\_EthTSyn\_00146]**⌈

the received Sync frame.

**7.8.2.1 SGW Calculation**

**7.8.2.2 OFS Calculation**

**[SWS\_EthTSyn\_00198]**⌈

successfully validated.

**7.8.2.3 CRC Validation**

**[SWS\_EthTSyn\_00111]**⌈

calculate the *CRC* if configured.

**7.8.2.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

⌋(RS\_TS\_20063)

⌋(RS\_TS\_20061)

<span id="page-28-0"></span>⌋(RS\_TS\_20051)

⌋(RS\_TS\_20051)

29 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The function Crc\_CalculateCRC8H2F() as defined in [\[10\]](#page-7-7) shall be used to

**7.8.2.3.2 AUTOSAR TLV** *Sub-TLV***: Status secured**

**7.8.2.3.3 AUTOSAR TLV** *Sub-TLV***: UserData secured**

<span id="page-29-0"></span>Refer to chapter 5.6.3.2.4 Message Disassembling in [\[12\].](#page-7-3)

<span id="page-29-1"></span>Refer to chapter 5.7 Time Measurement with Switches in [\[12\].](#page-7-3)

specifies the unique values, which corresponds to the error codes.

**7.8.2.3.4 AUTOSAR TLV** *Sub-TLV***: OFS secured**

**7.9 Time measurement with Switches**

**7.8.2.4 Message Disassembling**

**7.10 Error Classification**

**[SWS\_EthTSyn\_00029]**⌈

**7.10.1 Development Errors**

**[SWS\_EthTSyn\_00030]**⌈

API service used in un-initialized

API called with invalid controller

)).

state

index

state but shall simply report the error event.

EthTSyn shall use following development errors:

<span id="page-29-2"></span>⌋(RS\_TS\_20051, SRS\_BSW\_00323)

Refer to chapter 5.6.3.2.3.2 AUTOSAR TLV Sub-TLV: Status secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.3.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured in [\[12\].](#page-7-3)

This chapter lists and classifies all errors, which can be detected by this software module. Each error is classified to relevance (development / production) and the related error code (unique label for the error). For development errors, this table also

On errors and exceptions, the EthTSyn module shall not modify its current module

The detection of development errors is configurable (refer (**[ECUC\\_EthTSyn\\_00002 :](#page-50-1)** 

Refer to chapter 5.6.3.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured in [\[12\].](#page-7-3)

30 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Type or error Related error code Value [hex]*

EthTSyn initialization failed ETHTSYN\_E\_INIT\_FAILED 0x21

ETHTSYN\_E\_UNINIT 0x20

ETHTSYN\_E\_CTRL\_IDX 0x22

API called with invalid pointer ETHTSYN\_E\_PARAM\_POINTER 0x23 API called with invalid parameter ETHTSYN\_E\_PARAM 0x24

*Type or error Related error code Value [hex]*

Time Master conflict ETHTSYN\_E\_TMCONFLICT 0x01 Time Slave conflict ETHTSYN\_E\_TSCONFLICT 0x02

<span id="page-30-0"></span>⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00323)

**7.10.2 Runtime Errors**

<span id="page-30-1"></span>⌋(SRS\_BSW\_00385)

**7.10.3 Transient Faults**

<span id="page-30-2"></span>No Transient Faults defined.

**7.10.4 Production Errors**

<span id="page-30-3"></span>No Production Errors defined.

**7.10.5 Extended Production Errors**

No Extended Production Errors defined.

**[SWS\_EthTSyn\_00144]**⌈

EthTSyn shall use following runtime errors:

31 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-31-0"></span>**8 API specification**

**8.1.1 Imported types** 

**[SWS\_EthTSyn\_00031]** ⌈

In this section all types included from the following modules are listed:

Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FrameType

Eth\_GeneralTypes.h Eth\_TimeStampQualType Eth\_GeneralTypes.h Eth\_TimeStampType StbM Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType

> Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType StbM.h StbM\_VirtualLocalTimeType

StandardTypes.h Std\_VersionInfoType

specific

Global Time Synchronization over Ethernet.

*Description:* This is the base type for the configuration of the Global Time Synchronization over

--

A pointer to an instance of this structure will be used in the initialization of the

The content of this structure is defined in chapter 10 Configuration specification.

*Module Header File Imported Type* ComStack\_Types ComStackTypes.h BufReq\_ReturnType EthSwt EthSwt.h EthSwt\_MgmtInfoType Eth\_GeneralTypes Eth\_GeneralTypes.h EthTrcv\_LinkStateType

Std\_Types StandardTypes.h Std\_ReturnType

<span id="page-31-3"></span>⌋ (RS\_TS\_20048, RS\_TS\_20059)

**8.1.2 Type definitions**

**[SWS\_EthTSyn\_00032]** ⌈

*Type:* Structure

*Available via:* EthTSyn.h

⌋ (RS\_TS\_20048)

**8.1.2.1 EthTSyn\_ConfigType**

*Name:* EthTSyn\_ConfigType

Ethernet.

*Element:* void implementation

<span id="page-31-2"></span><span id="page-31-1"></span>**8.1 API**

32 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**8.1.2.2 EthTSyn\_TransmissionModeType**

*Name:* EthTSyn\_TransmissionModeType

*Range:* ETHTSYN\_TX\_OFF 0x00 Transmission Disabled

*Description:* Handles the enabling and disabling of the transmission mode

*Parameters (in):* configPtr Pointer to selected configuration structure

*Description:* This function initializes the Time Synchronization over Ethernet.

ETHTSYN\_TX\_ON 0x01 Transmission Enabled

const EthTSyn\_ConfigType\* configPtr

**[SWS\_EthTSyn\_00033]** ⌈

*Type:* Enumeration

*Available via:* EthTSyn.h

**8.1.3 Function definitions**

**8.1.3.1 EthTSyn\_Init**

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

⌋ (RS\_TS\_20048)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthTSyn.h

See section [7.1.1](#page-15-2) for details.

**[SWS\_EthTSyn\_00036]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Return value:* None

*Available via:* EthTSyn.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.1.3.2 EthTSyn\_GetVersionInfo**

*Service name:* EthTSyn\_GetVersionInfo

)

None

*Syntax:* void EthTSyn\_GetVersionInfo(

*Description:* Returns the version information of this module.

**[SWS\_EthTSyn\_00035]** ⌈ *Service name:* EthTSyn\_Init

*Syntax:* void EthTSyn\_Init(

None

)

<span id="page-32-0"></span>⌋ (RS\_TS\_20048)

33 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

Std\_VersionInfoType\* versioninfo

⌋ (RS\_TS\_20048)

**[SWS\_EthTSyn\_00039]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None *Return value:* None

⌋ (RS\_TS\_20048)

*Available via:* EthTSyn.h

**[SWS\_EthTSyn\_00172]**⌈

the following reasons:

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.1.3.3 EthTSyn\_SetTransmissionMode**

*Service name:* EthTSyn\_SetTransmissionMode

)

None

*Syntax:* void EthTSyn\_SetTransmissionMode( uint8 CtrlIdx,

EthTSyn\_TransmissionModeType Mode

CtrlIdx Index of the Ethernet controller

*Description:* This API is used to turn on and off the TX capabilities of the EthTSyn.

The function EthTSyn\_SetTransmissionMode() shall inform the DET, if

(**[ECUC\\_EthTSyn\\_00002 :](#page-50-1)** ) is set to TRUE) and if function call has failed because of

development error detection is enabled (EthTSynDevErrorDetect

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

This is a list of functions provided for other modules.

*Syntax:* void EthTSyn\_RxIndication(

uint8 CtrlIdx,

uint16 LenByte

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr,

Mode is invalid (ETHTSYN\_E\_PARAM)

<span id="page-33-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**8.1.4 Call-back notifications**

**8.1.4.1 EthTSyn\_RxIndication**

*Service name:* EthTSyn\_RxIndication

)

**[SWS\_EthTSyn\_00040]** ⌈

*Service ID[hex]:* 0x06

*Sync/Async:* Synchronous

ETHTSYN\_TX\_ON

Mode ETHTSYN\_TX\_OFF

34 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

PhysAddrPtr pointer to Physical source address (MAC address in network byte

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

*Reentrancy:* Non Reentrant

None

frame.

⌋(SRS\_BSW\_00337, SRS\_BSW\_00323)

*Service name:* EthTSyn\_TxConfirmation

)

None

*Syntax:* void EthTSyn\_TxConfirmation(

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx

BufIdx Index of the buffer resource

*Description:* Confirms the transmission of an Ethernet frame

**8.1.4.2 EthTSyn\_TxConfirmation**

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

CtrlIdx Index of the Ethernet controller

FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

header is not provided).

LenByte Length of received data.

order) of received Ethernet frame

*Description:* By this API service the EthTSyn gets an indication and the data of a received

The callback function EthTSyn\_RxIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-50-1)** ) is set to TRUE) and if the function call has failed because

DataPtr or PhysAddrPtr is invalid (ETHTSYN\_E\_PARAM\_POINTER)

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

⌋ (RS\_TS\_20048)

*Available via:* EthTSyn.h

**[SWS\_EthTSyn\_00041]**⌈

of the following reasons:

**[SWS\_EthTSyn\_00042]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None *Return value:* None

⌋ (RS\_TS\_20048)

*Available via:* EthTSyn.h

**[SWS\_EthTSyn\_00175]**⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Dont care

35 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Parameters (in):* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

The function EthTSyn\_TxConfirmation() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-50-1)** )

EthTrcv\_LinkStateType TrcvLinkState

CtrlIdx Index of the Ethernet controller TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN

*Description:* Allows resetting state machine in case of unexpected Link loss to avoid inconsistent Sync and Follow\_Up sequences

is set to TRUE) and if function call has failed because of the following reasons:

The function EthTSyn\_TrcvLinkStateChg() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-50-1)** )

The Basic Software Scheduler directly calls these functions. The following functions shall have no return value and no parameters. All functions shall be non-reentrant.

ETHTRCV\_LINK\_STATE\_ACTIVE

E\_NOT\_OK: failed

is set to TRUE) and if function call has failed because of the following reasons:

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

*Syntax:* Std\_ReturnType EthTSyn\_TrcvLinkStateChg( uint8 CtrlIdx,

⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

*Service name:* EthTSyn\_TrcvLinkStateChg

**8.1.4.3 EthTSyn\_TrcvLinkStateChg**

)

None

<span id="page-35-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

*Return value:* Std\_ReturnType E\_OK: successful

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

**[SWS\_EthTSyn\_00043]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

⌋ (RS\_TS\_20048)

*Available via:* EthTSyn.h

**[SWS\_EthTSyn\_00174]**⌈

**8.1.5 Scheduled functions**

**8.1.5.1 EthTSyn\_MainFunction**

*Service name:* EthTSyn\_MainFunction

)

*Syntax:* void EthTSyn\_MainFunction( void

**[SWS\_EthTSyn\_00044]** ⌈

*Service ID[hex]:* 0x09

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

36 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Reentrancy:* Non Reentrant

*Available via:* EthTSyn\_SchM.h

None

transmissions

*Description:* Main function for cyclic call / resp. Sync, Follow\_Up and Pdelay\_Req

In this section, all interfaces required by other modules are listed.

*File*

Det\_ReportError Det.h Service to report development errors.

The frequency of invocations of EthTSyn\_MainFunction() is determined by the configuration parameter EthTSynMainFunctionPeriod (**[ECUC\\_EthTSyn\\_00012](#page-51-1)** 

This section defines all interfaces that are required to fulfill an optional functionality of

*Description*

Polynomial 0x2F on Crc\_Length

remaining bits will be filled with 0.

within an exclusive area.

configured then this callout shall be called.

Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by network

the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range, the

Important Note: EthIf\_GetCurrentTime may be called

It must be called within the TxConfirmation() function.

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has been

design. EthIf\_GetCurrentTime EthIf.h Returns a time value out of the HW registers according to

EthIf\_EnableEgressTimeStamp EthIf.h Activates egress time stamping on a dedicated message object.

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (RS\_TS\_20048)

<span id="page-36-0"></span>⌋(RS\_TS\_20048)

the module.

**[:](#page-51-1)** ).

**[SWS\_EthTSyn\_00045]**⌈

**8.1.6 Expected Interfaces**

**8.1.6.1 Mandatory Interfaces**

**8.1.6.2 Optional Interfaces**

**[SWS\_EthTSyn\_00047]** ⌈

There are no mandatory interfaces defined.

*API function Header* 

*Parameters (inout):*

37 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

message object.

EthIf\_GetEgressTimeStamp EthIf.h Reads back the egress time stamp on a dedicated

It must be called within the RxIndication() function.

Ethernet frame that requires special treatment within the

Global Time tuple (i.e., the Received Time Tuple) to the

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying

Base should be transmitted immediately in the subsequent

EthIf\_ProvideTxBuffer() and EthIf\_Transmit() of the related

EthIf\_GetIngressTimeStamp EthIf.h Reads back the ingress time stamp on a dedicated

EthIf\_ProvideTxBuffer EthIf.h Provides access to a transmit buffer of the specified

frame. EthIf\_SwitchEnableTimeStamping EthIf.h Activates egress time stamping on a dedicated message

StbM. StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit buffer StbM\_BusGetCurrentTime StbM.h Returns the current Time Tuple, status and User Data of the Time Base. StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward a new

function call). StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced Time Base. StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current Offset

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a Synchronized (or

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a Time

⌋ (RS\_TS\_20048, RS\_TS\_20059)

Time and User Data.

Synchronized Time Base.

<Bus>TSyn\_MainFunction() cycle.

message object.

Ethernet controller. EthIf\_SetSwitchMgmtInfo EthIf.h Provides additional management information along to an

Switch. It has to be called between

object, addressed by CtrlIdx and BufIdx.

Global Time Base) in standard format.

38 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Note:** Please consider, that all sequence diagrams use case specific (Ethernet

EthTSyn EthIf Eth

EthIf\_EnableEgressTimeStamp(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType): Std\_ReturnType

Eth\_EnableEgressTimestamp(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType): Std\_ReturnType

[EthTSynHardwareTimestampSupport == TRUE]:

<span id="page-38-0"></span>**9 Sequence diagrams**

**Figure 4: EthIf\_EnableEgressTimeStamp**

**9.1 EthIf\_EnableEgressTimeStamp**

<span id="page-38-1"></span>controller w/o Switch).

39 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-39-0"></span>**9.2 Time Master Sync/Follow\_Up and Pdelay – Tx**

40 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-39-1"></span>**Figure 5: Time Master Sync/Follow\_Up and Pdelay – Tx**

<span id="page-40-0"></span>**9.3 Time Slave Sync/Follow\_Up and Pdelay – Rx**

41 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

42 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-42-0"></span>**Figure 6: Time Slave Sync/Follow\_Up and Pdelay – Rx**

43 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-43-0"></span>**9.4 Time measurement with Switches**

<span id="page-43-1"></span>**9.4.1 Time Aware Bridge with GTM as Management CPU – Tx**

44 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

45 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Figure 7: Time Aware Bridge with GTM as Management CPU [Sync/Follow\_Up Tx]**

<span id="page-45-0"></span>**9.4.2 Time Aware Bridge without GTM as Management CPU – Tx**

46 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-46-0"></span>**Figure 8: Time Aware Bridge without GTM as Management CPU [Sync/Follow\_Up Tx]**

**9.4.3 Time Aware Bridge without GTM as Management CPU – Rx**

47 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Figure 9: Time Aware Bridge without GTM as Management CPU [Sync/Follow\_Up Rx]**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-47-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-47-2) specifies the structure (containers) and the parameters of the Global

Section [10.3](#page-74-0) specifies published information of the Global Time Synchronization over

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[5\].](#page-7-5)

The EthTSyn module shall support the configuration for Time Master, Time Slave

The following sections summarize all configuration parameters of the Global Time Synchronization over Ethernet. The detailed meaning of the parameters is described

The module supports different post-build variants (previously known as post-build

*Module Description* Configuration of the Synchronized Time-base Manager (StbM) module with respect to global time handling on Ethernet.

<span id="page-47-3"></span>selectable configuration sets), but not post-build loadable configuration.

intend to leave section [10.1](#page-47-1) in the specification to guarantee comprehension.

<span id="page-47-0"></span>**10 Configuration specification**

Time Synchronization over Ethernet.

**10.1 How to read this chapter**

<span id="page-47-2"></span>⌋(RS\_TS\_20052, RS\_TS\_20053, RS\_TS\_20054)

*SWS Item* **ECUC\_EthTSyn\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name EthTSyn*

*Post-Build Variant Support* true

EthTSynGlobalTimeDomain 1..\*

**10.2 Containers and configuration parameters**

**[SWS\_EthTSyn\_00051]**⌈

and Time Gateway.

in chapters [7](#page-15-0) and [8.](#page-31-0)

**10.2.1 EthTSyn**

*Included Containers* 

<span id="page-47-1"></span>Ethernet.

48 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

domains and sub-domains.

EthTSynGeneral 1 This container holds the general parameters of the Ethernet-

specific Synchronized Time-base Manager

This represents the existence of a global time domain on Ethernet. The EthTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the EthTSyn exists it is assumed that at least one global time

domain exists.

49 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

upperMultiplicity = 1 EthTSynVersionInfoApi:

+parameter

+parameter

+parameter

upperMultiplicity = 1 EthTSynDestPhyAddr:

EthTSynDevErrorDetect: EcucBooleanParamDef

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthTSynMainFunctionPeriod: EcucFloatParamDef

> EthTSynMessageCompliance: EcucBooleanParamDef

EthTSynSwitchMgmtRxMessageBufferCount: EcucIntegerParamDef

EthTSynGlobalTimeUplinkToTxSwitchResidenceTime: EcucFloatParamDef

> EthTSynEthIfFrameType: EcucReferenceDef

+reference +destination

EthTSynMasterSlaveConflictDetection: EcucBooleanParamDef

defaultValue = false

EthTSynGlobalTimeRxToUplinkSwitchResidenceTime: EcucFloatParamDef

lowerMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 0 max = INF lowerMultiplicity = 1

+parameter

+parameter

+parameter

+container

min = 1 max = 254 defaultValue = 10 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

50 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

EcucBooleanParamDef

EcucStringParamDef defaultValue = 01:80:C2:00:00:0E

EthIfFrameOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynHardwareTimestampSupport: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1

Destination Physical Hardware Address (MAC-Address) of EthTSyn-gPTP Frames. Input format has to match xx:xx:xx:xx:xx:xx, where x stands for a

<span id="page-50-0"></span>**10.2.2 EthTSynGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Range* [0 .. 4[

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*Type* EcucFloatParamDef

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*SWS Item* **ECUC\_EthTSyn\_00002 :**  *Name* EthTSynDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00060 :** 

failed.

Unit: seconds

*SWS Item* **ECUC\_EthTSyn\_00003 :** 

*SWS Item* **ECUC\_EthTSyn\_00058 :**  *Name* EthTSynDestPhyAddr *Parent Container* EthTSynGeneral

*Type* EcucStringParamDef *Default value* 01:80:C2:00:00:0E

*Description* Destination Physical Address (MAC-Address).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

hex value between 0 and F.

<span id="page-50-1"></span>*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Name* EthTSynGlobalTimeRxToUplinkSwitchResidenceTime

true: detection and notification is enabled.

false: detection and notification is disabled.

*Description* This container holds the general parameters of the Ethernet-specific Synchronized Time-base Manager

*Container Name* EthTSynGeneral

51 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This parameter is specifying the default value used for the residence time of the Ethernet Switch [Ingress to Uplink].

This value is used by the EthTSyn if the calculation of the residence time

*Pre-compile time* X All Variants

*Description* This parameter is specifying the default value used for the residence time of the Ethernet Switch [Uplink to Egress].

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-51-0"></span>*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the hardware time stamping functionality of the

<span id="page-51-1"></span>*Link time* -- *Post-build time* --

*Description* Schedule period of the main function EthTSyn\_MainFunction.

False: Timestamp is retrieved from the StbM

True: Timestamp is retrieved from the Ethernet hardware

This value is used by the EthTSyn if the calculation of the residence time

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* EthTSynGlobalTimeUplinkToTxSwitchResidenceTime

*Value Configuration Class Pre-compile time* X All Variants

*Default value* 0

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* [0 .. 4[ *Default value* 0

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*SWS Item* **ECUC\_EthTSyn\_00018 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00012 :**  *Name* EthTSynMainFunctionPeriod

*Name* EthTSynHardwareTimestampSupport

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*Parent Container* EthTSynGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthTSyn\_00061 :** 

failed.

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

Ethernet hardware.

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

52 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Unit: seconds.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-52-0"></span>*Link time* -- *Post-build time* --

*Description* Enables master / slave conflict detection and notification.

*Link time* -- *Post-build time* --

will be used.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynSwitchMgmtRxMessageBufferCount

true: detection and notification is enabled.

false: detection and notification is disabled.

true: IEEE 802.1AS compliant message format will be used.

available in the EthTSyn when EthTSyn is used in a Bridge configuration.

false: IEEE 802.1AS message format with AUTOSAR extension

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Post-Build Variant* 

*Range* 1 .. 254 *Default value* 10

*Multiplicity* false

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*Type* EcucIntegerParamDef

*Description* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthTSyn\_00075 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00029 :**  *Name* EthTSynMessageCompliance

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00059 :** 

*Name* EthTSynMasterSlaveConflictDetection

53 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This parameter is used to determine the amount of Rx message buffers

*Pre-compile time* X All Variants

*Description* Activate/Deactivate the version information API (EthTSyn\_GetVersionInfo).

True: version information API activated False: version information API

This represents the existence of a global time domain on Ethernet. The EthTSyn module can administrate several global time domains at the same

If the EthTSyn exists it is assumed that at least one global time domain

time that in itself form a hierarchy of domains and sub-domains.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

deactivated.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The chosen frame owner determines which frames (in respect to

*Link time* -- *Post-build time* --

ethertype) are received.

*Type* Reference to [ EthIfFrameOwnerConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00015 :**  *Name* EthTSynVersionInfoApi *Parent Container* EthTSynGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00062 :**  *Name* EthTSynEthIfFrameType

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-53-0"></span>**10.2.3 EthTSynGlobalTimeDomain**

*SWS Item* **ECUC\_EthTSyn\_00004 :**  *Container Name* EthTSynGlobalTimeDomain

*SWS Item* **ECUC\_EthTSyn\_00005 :** 

exists.

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*Class* 

54 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Authentication Code (TMAC). If 0, no message authentication will be used.

The DataIDList for Follow\_Up message ensures the

identification of data elements due to CRC calculation and message authentication process.

*Name* EthTSynGlobalTimeDomainId *Parent Container* EthTSynGlobalTimeDomain *Description* The global time domain ID.

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynGlobalTimeSecureTmacLength

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Represents the number of bytes for the used Truncated Message

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00077 :** 

*Parent Container* EthTSynGlobalTimeDomain

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00013 :** 

*Parent Container* EthTSynGlobalTimeDomain

*Name* EthTSynSynchronizedTimeBaseRef

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

EthTSynGlobalTimeFollowUpDataIDLis

<sup>t</sup>0..1

*Range* 0 .. 16 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

55 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynPortConfig 1..\* Configuration of the EthTSyn-Ports within the

TimeDomain.

+destination

EthTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

EthTSynGlobalTimeDomainId: EcucIntegerParamDef

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef

> EthTSynPortConfig: EcucParamConfContainerDef

EthTSynGlobalTimeSecureTmacLength: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 16 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 31

+subContainer

+subContainer

+parameter

<span id="page-55-0"></span>**10.2.4 EthTSynGlobalTimeFollowUpDataIDList**

*Container Name* EthTSynGlobalTimeFollowUpDataIDList

*SWS Item* **ECUC\_EthTSyn\_00030 :** 

EthTSynGlobalTimeFollowUpDataIDListElemen

<sup>t</sup><sup>16</sup>

+reference

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

56 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* The DataIDList for Follow\_Up message ensures the identification of data

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

elements due to CRC calculation and message authentication process.

Element of the DataIDList for Follow\_Up message ensures the identification of data elements due to CRC calculation and message authentication process.

AUTOSAR CP Release 4.4.0

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimeFollowUpDataIDListIndex: EcucIntegerParamDef

EthTSynGlobalTimeFollowUpDataIDListValue: EcucIntegerParamDef

min = 0 max = 15

+parameter

+parameter

<span id="page-56-0"></span>**10.2.5 EthTSynGlobalTimeFollowUpDataIDListElement**

*Container Name* EthTSynGlobalTimeFollowUpDataIDListElement

*Name* EthTSynGlobalTimeFollowUpDataIDListIndex *Parent Container* EthTSynGlobalTimeFollowUpDataIDListElement

authentication process.

*SWS Item* **ECUC\_EthTSyn\_00031 :** 

*SWS Item* **ECUC\_EthTSyn\_00032 :** 

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

Element of the DataIDList for Follow\_Up message ensures the identification of data elements due to CRC calculation and message

of data elements due to CRC calculation and message authentication

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef

EthTSynGlobalTimeDomain: EcucParamConfContainerDef

EthTSyn: EcucModuleDef

EthTSynGlobalTimeFollowUpDataIDListElement: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+container

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 16 upperMultiplicity = 16

*Description* 

*Configuration Parameters* 

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

57 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* Index of the DataIDList for Follow\_Up message ensures the identification

process.

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynGlobalTimeFollowUpDataIDListValue *Parent Container* EthTSynGlobalTimeFollowUpDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Configuration of the EthTSyn-Ports within the TimeDomain.

<span id="page-57-1"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

process.

*Link time* -- *Post-build time* --

*Description* Value of the DataIDList for Follow\_Up message ensures the identification

of data elements due to CRC calculation and message authentication

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00033 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00063 :**  *Container Name* EthTSynPortConfig

*SWS Item* **ECUC\_EthTSyn\_00034 :** 

*Name* EthTSynFramePrio *Parent Container* EthTSynPortConfig

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

<span id="page-57-0"></span>**10.2.6 EthTSynPortConfig**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* --

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

58 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This optional parameter, if present, indicates the priority of outgoing

without a priority and VLAN field.

EthTSyn messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are sent

Follow\_Up messages compared to a message before with the same PDU.

time for received Timesync messages compared to a message before with the same PDU. If PDUs are received more often in between than this

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-58-1"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of a TX debounce time for Sync and

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* false

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*Range* [0 .. 4] *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00048 :** 

*Parent Container* EthTSynPortConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthTSyn\_00078 :**  *Name* EthTSynGlobalTimeMinMsgGap

*Parent Container* EthTSynPortConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthTSyn\_00065 :**  *Name* EthTSynGlobalTimeEthIfRef

*Parent Container* EthTSynPortConfig

*Name* EthTSynGlobalTimeDebounceTime

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

Unit: seconds

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

global time information.

*Type* Symbolic name reference to [ EthIfController ]

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-58-0"></span>*Link time* -- *Post-build time* --

**Tags:**

*Link time* -- *Post-build time* --

*Description* This parameter represents the configuration of a minimum message gap

parameter allows, they shall be ignored.

59 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This represents the reference to the Ethernet interface taken to fetch the

*Link time* -- *Post-build time* --

*Description* In an AVB-Bridge config, this reference is used to assign the EthTSyn-Port

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_EthTSyn\_00066 :** 

*Parent Container* EthTSynPortConfig

*Name* EthTSynSwitchManagementEthSwitchPortRef

*Type* Symbolic name reference to [ EthSwtPort ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

to an Ethernet Switch-Port.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthTSynPdelayConfig 1 Configuration of cyclic propagation delay measurement. EthTSynPortRole 1 Specifying the Role of the EthTSyn-Port (Master or Slave).

60 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynGlobalTimeEthIfRef: EcucReferenceDef requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4

+parameter

+parameter

+reference

+reference

+subContainer

EthTSynSwitchManagementEthSwitchPortRef: EcucReferenceDef

requiresSymbolicNameValue = true

EthTSynFramePrio: EcucIntegerParamDef

EthTSynPortRole: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynGlobalTimeDebounceTime: EcucFloatParamDef

> EthTSynPdelayConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer +parameter

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynPortConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

61 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimeMinMsgGap: EcucFloatParamDef

EthTSynGlobalTimeMaster: EcucParamConfContainerDef

EthTSynGlobalTimeSlave: EcucParamConfContainerDef

defaultValue = true

EthTSynGlobalTimePdelayRespEnable: EcucBooleanParamDef

EthTSynGlobalTimePropagationDelay: EcucFloatParamDef

EthTSynGlobalTimeTxPdelayReqPeriod: EcucFloatParamDef

EthTSynPdelayRespAndRespFollowUpTimeout: EcucFloatParamDef

> EthTSynPdelayLatencyThreshold: EcucFloatParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+destination

+destination

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+choice

+choice

+parameter

min = 0 max = 4 defaultValue = 0

min = 0 max = INF

min = 0 max = 4

min = 0 max = INF defaultValue = 0.00001 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may not exist on the configured ECU.

Configuration of a time slave. Each global time domain is required to have at least one time slave. The configured ECU

> EthTSynPortConfig: EcucParamConfContainerDef

> > EthTSynPortRole: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+choice

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

may or may not represent a time slave.

+subContainer

+reference

<span id="page-61-0"></span>**10.2.7 EthTSynPortRole**

*Multiplicity* true

EthTSynGlobalTimeMaster 0..1

EthTSynGlobalTimeSlave 0..1

*Multiplicity Configuration* 

*Post-Build Variant* 

*Container Choices* 

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

*Class* 

*SWS Item* **ECUC\_EthTSyn\_00067 :** 

*Container Name Multiplicity Scope / Dependency* 

+container

*Description* Specifying the Role of the EthTSyn-Port (Master or Slave).

*Link time* -- *Post-build time* --

> EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimeEthIfRef: EcucReferenceDef

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

requiresSymbolicNameValue = true

EthIfCtrlIdx: EcucIntegerParamDef

+parameter

symbolicNameValue = true

*Description* Configuration of cyclic propagation delay measurement.

min = 0 max = 255

*SWS Item* **ECUC\_EthTSyn\_00068 :**  *Container Name* EthTSynPdelayConfig

<span id="page-61-1"></span>**10.2.8 EthTSynPdelayConfig**

*Multiplicity* true

*Post-Build Variant* 

*Pre-compile time* X All Variants

*Choice container Name* EthTSynPortRole

62 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

*Pre-compile time* X All Variants

*Description* This parameter allows disabling Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up

transmission, if no Pdelay\_Req messages are expected. FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is disabled.

TRUE: Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is enabled.

<span id="page-62-2"></span>*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. INF[

*Range* [0 .. 4] *Default value* 0 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00069 :** 

*Parent Container* EthTSynPdelayConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00070 :** 

*Parent Container* EthTSynPdelayConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthTSyn\_00071 :** 

*Parent Container* EthTSynPdelayConfig

*Type* EcucFloatParamDef

*Name* EthTSynGlobalTimePropagationDelay

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynGlobalTimeTxPdelayReqPeriod

Unit: seconds

<span id="page-62-1"></span>*Link time* -- *Post-build time* --

*Name* EthTSynGlobalTimePdelayRespEnable

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-62-0"></span>*Link time* -- *Post-build time* --

*Description* If cyclic propagation delay measurement is enabled, this parameter

measured propagation delay is available.

represents the default value of the propagation delay until the first actually

If cyclic propagation delay measurement is disabled, this parameter

replaces a measured propagation delay by a fixed value.

*Class* 

63 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This represents configuration of the TX period for Pdelay\_Req messages.

A value of 0 disables the cyclic Pdelay measurement.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* ]0 .. INF[ *Default value* 1E-5 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Post-Build Variant* 

*Multiplicity* true

*Range* [0 .. 4] *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-63-0"></span>**10.2.9 EthTSynGlobalTimeMaster**

*SWS Item* **ECUC\_EthTSyn\_00008 :**  *Container Name* EthTSynGlobalTimeMaster

*SWS Item* **ECUC\_EthTSyn\_00076 :** 

*Parent Container* EthTSynPdelayConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthTSyn\_00074 :** 

*Parent Container* EthTSynPdelayConfig

*Type* EcucFloatParamDef

*Name* EthTSynPdelayLatencyThreshold

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynPdelayRespAndRespFollowUpTimeout

received.

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Threshold for calculated Pdelay. If a measured Pdelay exceeds

*Link time* -- *Post-build time* --

*Description* Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a

A value of 0 deactivates this timeout observation.

EthTSynPdelayLatencyThreshold, this value is discarded.

Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may

64 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

not exist on the configured ECU.

*Multiplicity Configuration Pre-compile time* X All Variants

transmission takes place, after an immediate transmission before. Unit:

CRC is not supported.

CRC is supported.

*Class Link time* --

seconds

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_EthTSyn\_00047 :**  *Name* EthTSynCyclicMsgResumeTime *Parent Container* EthTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00039 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTSyn\_00010 :**  *Name* EthTSynGlobalTimeTxPeriod *Parent Container* EthTSynGlobalTimeMaster

*SWS Item* **ECUC\_EthTSyn\_00046 :**  *Name* EthTSynImmediateTimeSync *Parent Container* EthTSynGlobalTimeMaster

*Type* EcucFloatParamDef

*Name* EthTSynGlobalTimeTxCrcSecured

<span id="page-64-1"></span>*Post-build time* --

*Description* Defines the time where the 1st regular cycle time based message

*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether or not CRC is supported.

*Link time* -- *Post-build time* --

*Description* This represents configuration of the TX period. Unit: seconds

<span id="page-64-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRC\_NOT\_SUPPORTED This represents a configuration where

*Pre-compile time* X All Variants

CRC\_SUPPORTED This represents a configuration where

65 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter()

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

Follow\_Up TLV OFS Sub-TLV is used.

Follow\_Up TLV OFS Sub-TLV is not used.

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

Follow\_Up TLV Status Sub-TLV is used.

Follow\_Up TLV Status Sub-TLV is not used.

within EthTSyn\_MainFunction().

*Link time* -- *Post-build time* --

OFS Sub-TLV is used or not.

*Link time* -- *Post-build time* --

Status Sub-TLV is used or not.

*Link time* -- *Post-build time* --

Time Sub-TLV is used or not.

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00038 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00036 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00035 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Name* EthTSynTLVFollowUpTimeSubTLV

*Name* EthTSynTLVFollowUpStatusSubTLV

*Name* EthTSynTLVFollowUpOFSSubTLV

66 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

calculate the TMAC.

calculate any TMAC.

Follow\_Up TLV UserData Sub-TLV is used.

Follow\_Up TLV UserData Sub-TLV is not used.

TMAC\_NOT\_CALCULATED The Timesync module shall not

Follow\_Up TLV Time Sub-TLV is used.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00079 :**  *Name* EthTSynTxTmacCalculated *Parent Container* EthTSynGlobalTimeMaster

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

atp.Status=draft

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00037 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynTLVFollowUpUserDataSubTLV

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

UserData Sub-TLV is used or not.

*Link time* -- *Post-build time* --

*Description* This parameter controls whether or not TMAC calculation shall be supported.

*Range* TMAC\_CALCULATED The Timesync module shall

*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

Follow\_Up TLV Time Sub-TLV is not used.

67 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Pre-compile time* X All Variants

This container collects definitions which parts of the Follow\_Up message elements shall be used for CRC

EcucBooleanParamDef EthTSynTLVFollowUpOFSSubTLV:

+parameter

+parameter

calculation.

EthTSynGlobalTimeTxPeriod: EcucFloatParamDef

EthTSynTLVFollowUpUserDataSubTLV:

EthTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

EthTSynCrcTimeFlagsTxSecured: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynTLVFollowUpTimeSubTLV: EcucBooleanParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+subContainer

EthTSynCrcTimeFlagsTxSecure

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<sup>d</sup>0..1

68 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynImmediateTimeSync:

EthTSynTxTmacCalculated: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

AUTOSAR CP Release 4.4.0

EthTSynTLVFollowUpStatusSubTLV: EcucBooleanParamDef

EcucBooleanParamDef

CRC\_SUPPORTED: EcucEnumerationLiteralDef

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

EthTSynCrcMessageLength: EcucBooleanParamDef

EthTSynCrcDomainNumber: EcucBooleanParamDef

EthTSynCrcCorrectionField: EcucBooleanParamDef

EthTSynCrcSourcePortIdentity: EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp: EcucBooleanParamDef

> min = 0 max = INF

TMAC\_CALCULATED: EcucEnumerationLiteralDef

TMAC\_NOT\_CALCULATED: EcucEnumerationLiteralDef

EcucFloatParamDef

EthTSynCrcSequenceId: EcucBooleanParamDef

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = true

EcucBooleanParamDef EthTSynCyclicMsgResumeTime:

+parameter

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+literal

+literal

defaultValue = false

defaultValue = false

<span id="page-68-0"></span>**10.2.10 EthTSynCrcTimeFlagsTxSecured**

*Container Name* EthTSynCrcTimeFlagsTxSecured

*Description* This container collects definitions which parts of the Follow\_Up message elements shall be used for CRC calculation.

*Pre-compile time* X All Variants

*Description* correctionField from the Follow\_Up Message Header shall be included in

*Description* domainNumber from the Follow\_Up Message Header shall be included in

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_EthTSyn\_00057 :** 

*SWS Item* **ECUC\_EthTSyn\_00042 :**  *Name* EthTSynCrcCorrectionField *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00041 :**  *Name* EthTSynCrcDomainNumber *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00040 :**  *Name* EthTSynCrcMessageLength *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

69 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* messageLength from the Follow\_Up Message Header shall be included in

*SWS Item* **ECUC\_EthTSyn\_00045 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00044 :**  *Name* EthTSynCrcSequenceId

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00043 :**  *Name* EthTSynCrcSourcePortIdentity *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Type* EcucBooleanParamDef

*Parent Container* EthTSynCrcTimeFlagsTxSecured

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Default value* false *Post-Build Variant Value* true

*Post-Build Variant* true

*Scope / Dependency* scope: local

<span id="page-69-0"></span>**10.2.11 EthTSynGlobalTimeSlave**

*SWS Item* **ECUC\_EthTSyn\_00009 :**  *Container Name* EthTSynGlobalTimeSlave

time slave.

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* EthTSynCrcPreciseOriginTimestamp *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Description* preciseOriginTimestamp from the Follow\_Up Message Field shall be

included in CRC calculation.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* sequenceId from the Follow\_Up Message Header shall be included in

*Description* sourcePortIdentity from the Follow\_Up Message Header shall be included

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

in CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

70 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Configuration of a time slave. Each global time domain is required to have at least one time slave. The configured ECU may or may not represent a

*Pre-compile time* X All Variants

A value of 0 deactivates this timeout observation.

*Link time* -- *Post-build time* --

*Description* Timeout value of the Follow\_Up message (of the subsequent Sync

*Multiplicity* 

*Class* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* true

*Range* [0 .. 4] *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00049 :**  *Name* EthTSynRxCrcValidated *Parent Container* EthTSynGlobalTimeSlave

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTSyn\_00007 :** 

*Parent Container* EthTSynGlobalTimeSlave

*Type* EcucFloatParamDef

*Name* EthTSynGlobalTimeFollowUpTimeout

message).

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

*Description* Definition of whether or not validation of the CRC takes place.

*Link time* -- *Post-build time* --

*Range* CRC\_IGNORED EthTSyn ignores any CRC inside the Sub-

TLVs. CRC\_NOT\_VALIDATED If EthTSynMessageCompliance is set to

CRC\_OPTIONAL If EthTSynMessageCompliance is set to

CRC\_VALIDATED If EthTSynMessageCompliance is set to

0x44, 0x50 or 0x60.

incorrect CRC value.

incorrect CRC value.

FALSE: EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28,

FALSE: EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an

FALSE: EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an

EthTSyn rejects Follow\_Up messages with Sub-TLVs of Type 0x34, 0x51 or 0x61.

71 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

validate the TMAC.

the TMAC.

This container collects definitions which parts of the Follow\_Up message elements shall be included in CRC

*SWS Item* **ECUC\_EthTSyn\_00080 :**  *Name* EthTSynRxTmacValidated *Parent Container* EthTSynGlobalTimeSlave

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

EthTSynCrcFlagsRxValidate

<sup>d</sup>0..1

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*  atp.Status=draft

*Description* This parameter controls whether or not TMAC validation shall be supported.

*Range* TMAC\_NOT\_VALIDATED The Timesync module shall not

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

validation.

TMAC\_VALIDATED The Timesync module shall validate

72 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

+literal

+literal

+literal

+literal

EthTSynGlobalTimeFollowUpTimeout: EcucFloatParamDef

> EthTSynRxCrcValidated: EcucEnumerationParamDef

EthTSynCrcFlagsRxValidated: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> EthTSynRxTmacValidated: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-72-0"></span>**10.2.12 EthTSynCrcFlagsRxValidated**

*SWS Item* **ECUC\_EthTSyn\_00050 :**  *Container Name* EthTSynCrcFlagsRxValidated

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

+subContainer

min = 0 max = 4

+parameter

+parameter

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

73 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This container collects definitions which parts of the Follow\_Up message elements shall be included in CRC validation.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* -- AUTOSAR CP Release 4.4.0

EthTSynCrcCorrectionField: EcucBooleanParamDef

EthTSynCrcSourcePortIdentity: EcucBooleanParamDef

EthTSynCrcSequenceId: EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp: EcucBooleanParamDef

EthTSynCrcMessageLength: EcucBooleanParamDef

CRC\_IGNORED: EcucEnumerationLiteralDef

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_VALIDATED: EcucEnumerationLiteralDef CRC\_OPTIONAL: EcucEnumerationLiteralDef

EthTSynCrcDomainNumber: EcucBooleanParamDef

defaultValue = false

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+parameter

+parameter

defaultValue = false

defaultValue = true

TMAC\_VALIDATED: EcucEnumerationLiteralDef

TMAC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

defaultValue = false

*Description* correctionField from the Follow\_Up Message Header shall be included in

*Description* domainNumber from the Follow\_Up Message Header shall be included in

*Description* messageLength from the Follow\_Up Message Header shall be included in

*SWS Item* **ECUC\_EthTSyn\_00053 :**  *Name* EthTSynCrcCorrectionField *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00052 :**  *Name* EthTSynCrcDomainNumber *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00051 :**  *Name* EthTSynCrcMessageLength *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00056 :** 

*Type* EcucBooleanParamDef

*Name* EthTSynCrcPreciseOriginTimestamp *Parent Container* EthTSynCrcFlagsRxValidated

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* preciseOriginTimestamp from the Follow\_Up Message Field shall be

included in CRC calculation.

*Link time* -- *Post-build time* --

74 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*SWS Item* **ECUC\_EthTSyn\_00055 :**  *Name* EthTSynCrcSequenceId *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00054 :**  *Name* EthTSynCrcSourcePortIdentity *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-74-0"></span>**10.3 Published Information**

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Description* sequenceId from the Follow\_Up Message Header shall be included in

*Description* sourcePortIdentity from the Follow\_Up Message Header shall be included

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

in CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

75 of 75 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -