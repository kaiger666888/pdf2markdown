Synchronization over Ethernet

Time Validation (draft)

missing Sub-TLVs

Final to published

 Clarification of handling of unexpected Sub-TLVs Clarification for configuration

Clarification of handling FUP

startup

SWS.

parameter

messages

Clarification regarding cyclic

operation entry after timebase

Clarification regarding transmission

and reception of User Bytes Clarified SGW value handling for

Changed Document Status from

 Modifications to enhance precision of Global Time Synchronization Split into FO Protocol Spec and CP

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 676

1 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

switches added

transmission)

configuration)

corrected

Initial Release

passed by pointer

Resident time compensation for

 AUTOSAR specific TLV added Interface to StbM and EthIf reworked (incl. support for immediate Timesync message

 Various enhancements and corrections (e.g. postbuild

changed to return "void"

<Bus>TSyn\_SetTransmissionMode

 Call of StbM\_EthSetGlobalTime() added - sequence diagrams

'const' added to input arguments

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

3 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

7.11.4 [Production Errors...............................................................................](#page-36-2) 37 7.11.5 [Extended Production Errors...............................................................](#page-36-3) 37

8 [API specification................................................................................................](#page-37-0) 38

9 Sequence diagrams [..........................................................................................](#page-46-0) 47

10 [Configuration specification.............................................................................](#page-54-0) 55

10.1 How to read this chapter [..........................................................................](#page-54-1) 55 10.2 [Containers and configuration parameters](#page-54-2) ................................................ 55 10.2.1 [EthTSyn.............................................................................................](#page-54-3) 55 10.2.2 EthTSynGeneral [................................................................................](#page-56-0) 57 10.2.3 EthTSynGlobalTimeDomain [..............................................................](#page-60-0) 61 10.2.4 [EthTSynGlobalTimeFollowUpDataIDList...........................................](#page-62-0) 63 10.2.5 [EthTSynGlobalTimeFollowUpDataIDListElement..............................](#page-63-0) 64 10.2.6 [EthTSynPortConfig............................................................................](#page-64-0) 65 10.2.7 [EthTSynPortRole...............................................................................](#page-68-0) 69 10.2.8 [EthTSynPdelayConfig........................................................................](#page-68-1) 69 10.2.9 [EthTSynGlobalTimeMaster................................................................](#page-70-0) 71 10.2.10 [EthTSynCrcTimeFlagsTxSecured](#page-75-0) ..................................................... 76 10.2.11 [EthTSynGlobalTimeSlave..................................................................](#page-77-0) 78 10.2.12 EthTSynCrcFlagsRxValidated [...........................................................](#page-80-0) 81 10.3 [Published Information...............................................................................](#page-82-0) 83

9.1 EthIf\_EnableEgressTimeStamp [..................................................................](#page-46-1) 47 9.2 [Time Synchronization Sequence.................................................................](#page-47-0) 48 9.3 Pdelay Measurement Sequence [.................................................................](#page-48-0) 49 9.4 EthTSyn Egress Timestamping [...................................................................](#page-49-0) 50 9.5 EthTSyn Ingress Timestamping [..................................................................](#page-50-0) 51 9.6 Time measurement with Switches [...............................................................](#page-51-0) 52 9.6.1 [Time Aware Bridge with GTM as Management CPU –](#page-51-1) Tx .................... 52 9.6.2 [Time Aware Bridge without GTM as Management CPU –](#page-52-0) Tx ............... 53 9.6.3 [Time Aware Bridge without GTM as Management CPU –](#page-52-1) Rx............... 53

8.1 [API...............................................................................................................](#page-37-1) 38 8.1.1 Imported types [......................................................................................](#page-37-2) 38 8.1.2 [Type definitions.....................................................................................](#page-38-0) 39 8.1.3 Function definitions [...............................................................................](#page-38-1) 39 8.1.4 Call-back notifications [...........................................................................](#page-40-0) 41 8.1.5 [Scheduled functions..............................................................................](#page-43-0) 44 8.1.6 Expected Interfaces [..............................................................................](#page-44-0) 45

5 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

6 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

7 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

<span id="page-7-8"></span>[10] AUTOSAR Specification of CRC Routines

<span id="page-7-3"></span>[12] Specification of Time Synchronization Protocol AUTOSAR\_PRS\_TimeSynchronizationProtocol.pdf

<span id="page-7-6"></span>[13] IEEE Standard 802.1AS™- 30 of March 2011

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

<span id="page-7-7"></span>[4] Requirements on Ethernet Support in AUTOSAR

<span id="page-7-5"></span>[5] General Specification of Basic Software Modules

<span id="page-7-4"></span>[6] Specification of Synchronized Time-Base Manager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

<span id="page-7-1"></span>**3.1 Input documents**

8 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

9 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

the transmission of Sync messages.

is considered to be interoperable.

the Time Validation use case.

**4.3 Applicability to car domains**

and not considered by this specification.

it as a source for the Virtual Local Time.

<span id="page-9-2"></span>as defined in["\[13\],](#page-7-6) ANNEX B.1.2 Time measurement granularity".

<span id="page-9-3"></span>as defined in["\[13\],](#page-7-6) ANNEX B.1.2 Time measurement granularity".

1. No support of BMCA protocol, like specified in [\[13\].](#page-7-6)

2. No support of Announce and Signaling messages, like specified in [\[13\].](#page-7-6) 3. The reception of a Pdelay\_Req is not taken as a pre-condition to start with

<span id="page-9-4"></span>4. The Rate Correction will be performed by the StbM, (refer to [\[6\]\)](#page-7-4) based on

For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by EthTSyn itself, which is optional

5. The Time Validation use case (Time Validation enabled) requires to perform the Pdelay measurement with timestamps taken from the local instance of that Global Time that needs to be validated. This is considered to be a deviation from the IEEE-Standard, but it is considered to be interoperable. 6. Time measurement with Switches (Time Aware Bridges) are not supported for

7. Because of [\(4\)](#page-9-4), EthTSyn will not maintain the Ethernet HW clock, but may use

8. While IEEE 802.1AS states, that IEEE 802.1AS message shall not have a VLAN tag nor a priority tag, EthTSyn would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved multicast address using the range of 01:80:C2:00:00:00 .. 0F.

Time Master and Time Slave shall work with a Time Base reference clock accuracy

Time Master and Time Slave shall work with a Time Base reference clock accuracy

Sync messages, which does not require the Pdelay mechanism, though the IEEE Standard mandates to calculate the rate correction based on Pdelay messages. This is considered to be a deviation from the IEEE-Standard, but it

<span id="page-9-1"></span>**4.1 Limitations**

**4.2 Accuracy**

the ECU is connected.

10 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Systems requiring a common Time Base to ECUs independent to which bus system

<span id="page-10-0"></span>**5 Dependencies to other modules**

 StbM – Get and set the current time value EthIf – Receiving and transmitting messages BswM – Coordination of network access DET – Reporting of development errors

The Global Time Synchronization over Ethernet (EthTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the Ethernet Interface (EthIf), the

Basic Software Mode Manager (BswM) and the Default Error Tracer (DET).

11 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

«realize»

«realize»

«realize»

«module» EthTSyn

12 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

«generic\_interface» ProvideTxBuffer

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

+EthIf

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

**Figure 2: Module dependencies of the EthTSyn module**

«optional»

Det\_ReportError

Crc\_CalculateCRC8H2F

EthIf\_SetSwitchMgmtInfo

AUTOSAR CP R19-11

EthTSyn\_GetVersionInfo

EthTSyn\_Init

EthTSyn\_MainFunction

EthTSyn\_RxIndication

EthTSyn\_SetTransmissionMode

EthTSyn\_TrcvLinkStateChg

EthTSyn\_TxConfirmation

EthTSyn\_Types

StbM\_GetOffset

Det\_ReportRuntimeError

StbM\_EthSetSlaveTimingData

StbM\_EthSetMasterTimingData

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

StbM\_GetTimeBaseUpdateCounter

StbM\_GetTimeBaseStatus

EthIf\_SwitchEnableTimeStamping

StbM\_GetCurrentTime

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

<span id="page-12-0"></span>**5.1 File structure**

<span id="page-12-1"></span>**5.1.1 Code file structure**

[\[5\].](#page-7-5)

13 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

SWS\_EthTSyn\_00212, SWS\_EthTSyn\_00213, SWS\_EthTSyn\_00216, SWS\_EthTSyn\_00217, SWS\_EthTSyn\_00218, SWS\_EthTSyn\_00219, SWS\_EthTSyn\_00220, SWS\_EthTSyn\_00221, SWS\_EthTSyn\_00222, SWS\_EthTSyn\_00223, SWS\_EthTSyn\_00224, SWS\_EthTSyn\_00225

SWS\_EthTSyn\_00130, SWS\_EthTSyn\_00131, SWS\_EthTSyn\_00132, SWS\_EthTSyn\_00133, SWS\_EthTSyn\_00134, SWS\_EthTSyn\_00135, SWS\_EthTSyn\_00136, SWS\_EthTSyn\_00137, SWS\_EthTSyn\_00139, SWS\_EthTSyn\_00187, SWS\_EthTSyn\_00202, SWS\_EthTSyn\_00211

SWS\_EthTSyn\_00003, SWS\_EthTSyn\_00010, SWS\_EthTSyn\_00013, SWS\_EthTSyn\_00014, SWS\_EthTSyn\_00017, SWS\_EthTSyn\_00019, SWS\_EthTSyn\_00020, SWS\_EthTSyn\_00021, SWS\_EthTSyn\_00022, SWS\_EthTSyn\_00024, SWS\_EthTSyn\_00031, SWS\_EthTSyn\_00032, SWS\_EthTSyn\_00033, SWS\_EthTSyn\_00035, SWS\_EthTSyn\_00036, SWS\_EthTSyn\_00039, SWS\_EthTSyn\_00040, SWS\_EthTSyn\_00042, SWS\_EthTSyn\_00043, SWS\_EthTSyn\_00044, SWS\_EthTSyn\_00045, SWS\_EthTSyn\_00047, SWS\_EthTSyn\_00049, SWS\_EthTSyn\_00052, SWS\_EthTSyn\_00104, SWS\_EthTSyn\_00122, SWS\_EthTSyn\_00123, SWS\_EthTSyn\_00124, SWS\_EthTSyn\_00127, SWS\_EthTSyn\_00128, SWS\_EthTSyn\_00148, SWS\_EthTSyn\_00159, SWS\_EthTSyn\_00160, SWS\_EthTSyn\_00161, SWS\_EthTSyn\_00162, SWS\_EthTSyn\_00179, SWS\_EthTSyn\_00180, SWS\_EthTSyn\_00188, SWS\_EthTSyn\_00189, SWS\_EthTSyn\_00190, SWS\_EthTSyn\_00200, SWS\_EthTSyn\_00201, SWS\_EthTSyn\_00202, SWS\_EthTSyn\_00203, SWS\_EthTSyn\_00204, SWS\_EthTSyn\_00214,

SWS\_EthTSyn\_00019, SWS\_EthTSyn\_00020, SWS\_EthTSyn\_00021, SWS\_EthTSyn\_00022, SWS\_EthTSyn\_00029, SWS\_EthTSyn\_00129, SWS\_EthTSyn\_00145, SWS\_EthTSyn\_00146

SWS\_EthTSyn\_00210

<span id="page-13-0"></span>**6 Requirements traceability**

RS\_TS\_00002 The Implementation of Time

RS\_TS\_00034 The Implementation of Time

RS\_TS\_20047 The Timesync over Ethernet

RS\_TS\_20048 The Timesync over Ethernet

RS\_TS\_20051 The Timesync over Ethernet

RS\_TS\_20052 The configuration of the

module shall detect and

synchronization protocol /

Time Synchronization over Ethernet module shall allow the module to work as a

handle errors in

communication

Time Master

transmission

Synchronization,

Synchronization shall provide measurement data

module shall trigger Time Base Synchronization

module shall support IEEE

802.1AS as well as AUTOSAR extensions

to the application

independently of the Role it is acting as, shall always maintain its own Time Base

**Requirement Description Satisfied by**

14 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

SWS\_EthTSyn\_00215

SWS\_EthTSyn\_00051

SWS\_EthTSyn\_00031, SWS\_EthTSyn\_00047

SWS\_EthTSyn\_00080, SWS\_EthTSyn\_00087, SWS\_EthTSyn\_00096, SWS\_EthTSyn\_00111,

SWS\_EthTSyn\_00080, SWS\_EthTSyn\_00087,

SWS\_EthTSyn\_00198, SWS\_EthTSyn\_00199

SWS\_EthTSyn\_00003, SWS\_EthTSyn\_00200,

SWS\_EthTSyn\_00006, SWS\_EthTSyn\_00008

SWS\_EthTSyn\_00029, SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00041, SWS\_EthTSyn\_00172, SWS\_EthTSyn\_00174, SWS\_EthTSyn\_00175

SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00041, SWS\_EthTSyn\_00172, SWS\_EthTSyn\_00174,

SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00144

SWS\_EthTSyn\_00051

SWS\_EthTSyn\_00051

SWS\_EthTSyn\_00150

SWS\_EthTSyn\_00153

SWS\_EthTSyn\_00153

SWS\_EthTSyn\_00201

SWS\_EthTSyn\_00175

RS\_TS\_20053 The configuration of the

Time Slave

information

Time Bases

RS\_TS\_20059 The Timesync over Ethernet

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

RS\_TS\_20058 The Timesync over Ethernet

RS\_TS\_20054 The Implementation of the

Time Synchronization over Ethernet module shall allow the module to work as a

Time Synchronization shall evaluate and propagate Time Gateway relevant

module shall provide the precision of Synchronized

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

15 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

16 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

This chapter defines the behavior of the module EthTSyn, responsible for the Time Synchronization over Ethernet. The API of the module is defined in chapter [8,](#page-37-0) while

The module EthTSyn is responsible to ensure the collection and distribution of synchronized time information across the Ethernet network. It interacts with the StbM

If the parameter EthTSynFramePrio (**[ECUC\\_EthTSyn\\_00034 :](#page-64-1)** ) exists, the EthTSynGlobalTimeEthIfRef (**[ECUC\\_EthTSyn\\_00065 :](#page-65-0)** ) shall refer to a Virtual

Time Slave and Time Master shall use the EthTSynFramePrio (**[ECUC\\_EthTSyn\\_00034 :](#page-64-1)** ) value as priority parameter when calling

The Global Time Synchronization over Ethernet is initialized via EthTSyn\_Init(). Except for EthTSyn\_GetVersionInfo() and EthTSyn\_Init(), the API functions of the EthTSyn module may only be called when the module has been

A call to EthTSyn\_Init() initializes all internal variables and sets the EthTSyn

<span id="page-16-4"></span>Refer to chapter 5.2 VLAN Support in [\[12\]](#page-7-3) for additional requirements.

<span id="page-16-0"></span>**7 Functional specification**

<span id="page-16-1"></span>the configuration is defined in chapter [10.](#page-54-0)

<span id="page-16-3"></span>Refer to chapter 5.1 General in [\[12\].](#page-7-3)

Ethernet Controller representing a VLAN.

<span id="page-16-2"></span>and provides all Ethernet specific functions to the StbM.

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

17 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

When EthTSyn\_Init() is called in initialized state, the EthTSyn module shall re-

When EthTSyn\_Init() is called in initialized state, the EthTSyn module shall set

If HW Timestamping is enabled, the StbM could also use the ETH free running counter for interpolation of the local instance of the Global Time. There are however

• A Global Time Master or a Time Gateway is connected to different CAN/ETH busses and HW timestamping of each CAN/ETH communication controller is

In such a case conversions are required between the timestamps of different Virtual

• The StbM uses (i.e., captures, stores and returns) only timestamps in the scope

• <Bus>TSyn modules thus need to convert timestamps from their Virtual Local Time source to the scope of the StbM's Virtual Local Time source in case different scopes are used when either passing a global time to the StbM or when obtaining it from the StbM (refer to alternative label "Time Source of StbM" in

• The conversion can happen linearly, i.e., no rate correction terms need to be

EthTSyn shall discard a timestamp derived from the Ethernet Controller HW (e.g., via EthIf\_GetCurrentTime(),EthIf\_GetIngressTimeStamp() or EthIf\_GetEgressTimeStamp()), if the quality of the timestamp (refer to Eth\_TimeStampQualType) is indicated as ETH\_INVALID or ETH\_UNCERTAIN.

**7.3 Handling of different Virtual Local Time sources**

use cases when the StbM is configured to use the GPT instead, e.g.

initialize its internal variables.

each port-specific Pdelay value to 0.

unsynchronized with each other.

of its Virtual Local Time source.

[Figure 7](#page-49-1) and [Figure 8\)](#page-50-1).

determined and applied.

**[SWS\_EthTSyn\_00210]**⌈

**7.4 Debounce Time**

**[SWS\_EthTSyn\_00130]**⌈

**[SWS\_EthTSyn\_00131]**⌈

EthTSyn shall ignore any debouncing.

<span id="page-17-1"></span>⌋(RS\_TS\_00002)

⌋(RS\_TS\_20047)

**[SWS\_EthTSyn\_00010]**⌈

⌋(SRS\_BSW\_00101)

<span id="page-17-0"></span>⌋(RS\_TS\_20048)

Local Time sources:

18 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-65-1)** ) is greater than 0, EthTSyn shall always consider debouncing for all Timesync PDUs (Sync,

If EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-65-1)** ) is set to 0,

Follow\_Up, Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up) as

EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-65-1)** ) represents the reload value of a debounceCounter that will be reloaded at that point in time, where a Timesync PDU has been sent and that will be decremented on each

A new Timesync PDU shall only be sent, if the corresponding debounceCounter

Each port of a EthTSynGlobalTimeDomain shall have its own

EthTSyn\_MainFunction() call if no Timesync PDU is transmitted.

<span id="page-18-0"></span>**7.5 Pdelay Protocol for Latency Calculation**

<span id="page-18-1"></span>**Figure 3: Propagation Delay Measurement (Pdelay)**

(**[ECUC\\_EthTSyn\\_00070 :](#page-69-0)** ))

The EthTSyn module shall use for latency calculation

Pdelay\_Resp\_Follow\_Up according to [Figure 3,](#page-18-1)

**[SWS\_EthTSyn\_00003]**⌈

(**[ECUC\\_EthTSyn\\_00071 :](#page-69-1)** ).

described below. ⌋(RS\_TS\_20047)

⌋(RS\_TS\_20047)

has reached 0. ⌋(RS\_TS\_20047)

**[SWS\_EthTSyn\_00132]**⌈

**[SWS\_EthTSyn\_00133]**⌈

**[SWS\_EthTSyn\_00187]**⌈

debounceCounter. ⌋(RS\_TS\_20047)

19 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

depending on configuration of EthTSynGlobalTimeTxPdelayReqPeriod

either static Pdelay values (EthTSynGlobalTimePropagationDelay

or runtime-based values calculated by Pdelay\_Req, Pdelay\_Resp,

If Master and Time Slave transmit Pdelay\_Req for latency calculation with the cycle

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set

If Time Master and Time Slave transmit Pdelay\_Resp for latency calculation (refer

On invocation of EthTSyn\_TxConfirmation() the egress time stamp shall be retrieved for **t1** from the EthIf via EthIf\_GetEgressTimeStamp() on egress of the Pdelay\_Req message according to [Figure 7,](#page-49-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-57-0)** is set to

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware, **ECUC\_StbM\_00053**, in [4]), the EthTSyn shall convert the egress time stamp to the Virtual Local Time as used in the

On invocation of EthTSyn\_TxConfirmation() the egress time stamp shall be retrieved for **t1** from the StbM via StbM\_GetCurrentVirtualLocalTime()on egress of the Pdelay\_Req message according to [Figure 7,](#page-49-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-57-0)** is set to

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set

(refer to PRS\_TS\_00011 in [\[12\]\)](#page-7-3), the following sequence shall be applied: 1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

3. Trigger transmit request via EthIf\_Transmit()

3. Trigger transmit request via EthIf\_Transmit()

to PRS\_TS\_00012 in [\[12\]\)](#page-7-3) the following sequence shall be applied:

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

⌋(RS\_TS\_20048, RS\_TS\_20066)

⌋(RS\_TS\_20048, RS\_TS\_20066)

⌋(RS\_TS\_20048, RS\_TS\_20066)

**[SWS\_EthTSyn\_00200]**⌈

to TRUE

**[SWS\_EthTSyn\_00201]**⌈

to TRUE

TRUE.

StbM.

FALSE.

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

**[SWS\_EthTSyn\_00123]**⌈

<span id="page-19-1"></span>**[SWS\_EthTSyn\_00159]**⌈

<span id="page-19-0"></span>**[SWS\_EthTSyn\_00013]**⌈

20 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

On invocation of EthTSyn\_TxConfirmation() the egress timestamp shall be retrieved for **t3** from the EthIf via EthIf\_GetEgressTimeStamp() on egress of the Pdelay\_Resp message according to [Figure 7,](#page-49-1) if

EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-57-0)** is set to

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware, **ECUC\_StbM\_00053**, in [\[4\]\)](#page-7-7), the EthTSyn shall convert the egress time stamp to the Virtual Local Time as used in the

On invocation of EthTSyn\_TxConfirmation() the egress timestamp shall be retrieved for **t3** from the StbM via StbM\_GetCurrentVirtualLocalTime() on egress of Pdelay\_Resp message according to [Figure 7](#page-49-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-57-0)** is set to

If Time recording for Time Validation is disabled, the Time Master shall set

If Time recording for Time Validation is enabled for the Time Domain (refer to **[\[SWS\\_EthTSyn\\_00212\]](#page-31-2)** and **[\[SWS\\_EthTSyn\\_00213\]](#page-31-3)**), the Time Master shall calculate responseOriginTimestamp = T\_refPDResponder + (t3 - Tvlt\_refPDResponder)

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

**[\[SWS\\_EthTSyn\\_00013\]](#page-19-0)** via EthIf\_Transmit()

based on the Global Time (refer to **[\[SWS\\_EthTSyn\\_00218\]](#page-33-0)**)

Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up.

For that, the following sequence shall be applied:

responseOriginTimestamp (for the Pdelay\_Resp\_Follow\_Up message) to t3.

If EthTSynGlobalTimePdelayRespEnable (**[ECUC\\_EthTSyn\\_00069 :](#page-69-2)** ) is set to TRUE, Time Master and Time Slave shall transmit Pdelay\_Resp\_Follow\_Up with the transmission timestamp of that messages as defined in **[\[SWS\\_EthTSyn\\_00013\]](#page-19-0)** as well as defined in [\[13\]](#page-7-6) chapter 11.1.2 "Propagation delay measurement" considering debounceCounter which represents a time offset between

2. Trigger transmit request with the transmission timestamp of

TRUE.

StbM.

FALSE.

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

⌋ (RS\_TS\_00034)

⌋(RS\_TS\_20048)

TRUE.

<span id="page-20-0"></span>**[SWS\_EthTSyn\_00160]**⌈

**[SWS\_EthTSyn\_00014]**⌈

**[SWS\_EthTSyn\_00122]**⌈

**[SWS\_EthTSyn\_00225]**⌈

21 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

On invocation of EthTSyn\_RxIndication() the ingress timestamp **t2** shall be retrieved from the EthIf via EthIf\_GetIngressTimeStamp() on ingress of the Pdelay\_Req message according to [Figure 8,](#page-50-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-57-0)** is set to

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware, **ECUC\_StbM\_00053**, in [\[4\]\)](#page-7-7), the EthTSyn shall convert the ingress time stamp to the Virtual Local Time as used in the

On invocation of EthTSyn\_RxIndication() the ingress timestamp shall be retrieved for **t2** from the StbM via StbM\_GetCurrentVirtualLocalTime() on ingress of Pdelay\_Req message according to [Figure 8,](#page-50-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-57-0)** is set to

If Time recording for Time Validation is disabled, the Time Master shall set

If Time recording for Time Validation is enabled for the Time Domain (refer to **[\[SWS\\_EthTSyn\\_00212\]](#page-31-2)** and **[\[SWS\\_EthTSyn\\_00213\]](#page-31-3)**), the Time Master shall calculate requestReceiptTimestamp = T\_refPDResponder - (Tvlt\_refPDResponder - t2)

based on the Global Time (refer to **[\[SWS\\_EthTSyn\\_00218\]](#page-33-0)**).

requestReceiptTimestamp (to be used in the Pdelay\_Resp message) to t2.

On invocation of EthTSyn\_RxIndication() the ingress time stamp shall be retrieved for **t4** from the EthIf via EthIf\_GetIngressTimeStamp() on ingress of the Pdelay\_Resp message according to [Figure 8,](#page-50-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware, **ECUC\_StbM\_00053**, in [4]), the EthTSyn shall convert the ingress time stamp to the Virtual Local Time as used in the

On invocation of EthTSyn\_RxIndication() the ingress time stamp shall be retrieved for **t4** on ingress of the Pdelay\_Resp message from the StbM via StbM\_GetCurrentVirtualLocalTime() according to [Figure 6,](#page-48-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to

StbM.

FALSE.

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

<span id="page-21-0"></span>⌋ (RS\_TS\_00034)

TRUE.

StbM.

FALSE.

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

**[SWS\_EthTSyn\_00161]**⌈

**[SWS\_EthTSyn\_00049]**⌈

**[SWS\_EthTSyn\_00124]**⌈

**[SWS\_EthTSyn\_00224]**⌈

22 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-22-0"></span>**7.6 Message Format**

<span id="page-22-1"></span>Refer to chapter 5.3 Message format in [\[12\]](#page-7-3) for additional requirements.

<span id="page-22-2"></span>Refer to chapter 5.3.1.1 Sync and Follow\_Up acc. to IEEE 802.1AS in [\[12\].](#page-7-3)

Refer to chapter 5.3.1.2 Sync and Follow\_Up acc. to AUTOSAR in [\[12\].](#page-7-3)

Refer to chapter 5.3.1.3 Follow\_Up Message Header [AUTOSAR] in [\[12\].](#page-7-3)

Refer to chapter 5.3.1.6 AUTOSAR *TLV Sub-TLV*: Time Secured in [\[12\].](#page-7-3)

Refer to chapter 5.3.1.7 AUTOSAR *TLV Sub-TLV*: Status Secured in [\[12\].](#page-7-3)

The AUTOSAR *Sub-TLV*: UserData shall be mapped to the StbM\_UserDataType, whereas the User Byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to

The UserDataLength shall be mapped to

If StbM\_UserDataType.userDataLength is set to 0 the complete AUTOSAR

Refer to chapter 5.3.1.8 AUTOSAR *TLV Sub-TLV*: UserData Secured / Not Secured

**7.6.2.2.2 AUTOSAR TLV** *Sub-TLV***: Status Secured / Not Secured**

**7.6.2.2.3 AUTOSAR TLV** *Sub-TLV***: UserData Secured / Not Secured**

StbM\_UserDataType.userDataLength and vice versa.

*Sub-TLV*: UserData shall be excluded from the message.

**7.6.2.2.4 AUTOSAR TLV** *Sub-TLV***: OFS Secured / Not Secured**

**7.6.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

**7.6.2 Sync and Follow\_Up acc. to AUTOSAR**

**7.6.2.1 Follow\_Up Message Header [AUTOSAR]**

Refer to chapter 5.3.1.5 AUTOSAR *TLV* Sub-TLVs in [\[12\].](#page-7-3)

**7.6.2.2.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

StbM\_UserDataType.userByte0 etc.).

⌋(RS\_TS\_20061, RS\_TS\_20062)

⌋(RS\_TS\_20061, RS\_TS\_20062)

in [\[12\]](#page-7-3) for additional requirements.

**[SWS\_EthTSyn\_00153]**⌈

**7.6.2.2 AUTOSAR TLV** *Sub-TLV's*

**[SWS\_EthTSyn\_00080]**⌈

23 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The User Data of the AUTOSAR *Sub-TLV*: OFS shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to

The UserDataLength shall be mapped to

Refer to chapter 5.3.1.9 AUTOSAR *TLV Sub-TLV*: OFS Secured / Not Secured in

<span id="page-23-1"></span>Refer to chapter 5.6.2 Acting as Time Master in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.3.1 Message Processing in [\[12\]](#page-7-3) for additional requirements.

StbM\_BusGetCurrentTime()according to [Figure 7](#page-49-1)

4. Trigger transmit request via EthIf\_Transmit()

**Note:** The timeBaseStatus can be read from StbM by

set outside the EthTSyn\_MainFunction().

2. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

StbM\_GetTimeBaseStatus(), StbM\_BusGetCurrentTime() or

The Time Master shall start cyclic transmission of Sync messages in the earliest

possible EthTSyn\_MainFunction() call once the protocol requirement

If the Time Master transmits a Sync message (refer to [PRS\_TS\_00016] in [\[12\]\)](#page-7-3), the

1. The Global Time Tuple [T0;T0VLT] shall be retrieved from the StbM via

3. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set

**[SWS\_EthTSyn\_00087]**⌈

StbM\_UserDataType.userByte0 etc.).

⌋(RS\_TS\_20061, RS\_TS\_20062)

<span id="page-23-0"></span>[\[12\]](#page-7-3) for additional requirements.

**7.7 Acting as Time Master**

following sequence shall be applied:

⌋(RS\_TS\_20047, RS\_TS\_20048)

StbM\_GetCurrentTime().

**[SWS\_EthTSyn\_00211]**⌈

[PRS\_TS\_00016] is fulfilled.

**Note:** "earliest possible" means:

⌋(RS\_TS\_20047)

**7.7.1 Message processing**

**[SWS\_EthTSyn\_00202]**⌈

to TRUE

StbM\_UserDataType.userDataLength and vice versa.

24 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

In the next EthTSyn\_MainFunction(), because GLOBAL\_TIME\_BASE is

In the current EthTSyn\_MainFunction(), when switching from immediate

On invocation of EthTSyn\_TxConfirmation() the egress time stamp of the Sync message shall be retrieved via EthIf\_GetEgressTimeStamp() from the EthIf and converted to the Virtual Local Time T2VLT according to [Figure 7,](#page-49-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to

If EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the following sequence shall be applied on invocation of EthTSyn\_TxConfirmation() or in the following

2. the current time of the Ethernet hardware counter shall be retrieved via EthIf\_GetCurrentTime() from the EthIf and converted to the Virtual

3. the current value of the Virtual Local Time of the Time Base shall be retrieved

4. the preciseOriginTimestamp shall be calculated as T0 – (T3VLT – T2VLT) +

**Note:** When using interrupt mode **with interrupt nesting disabled**, the EthTSyn does not need to explicitly establish a protection against interruptions in EthTSyn\_TxConfirmation(), because this is implicitly done by the controller.

If EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the preciseOriginTimestamp shall be calculated as

If EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to

FALSE T0 shall be used as value for the preciseOriginTimestamp.

1. Protect the following two steps against interruptions:

as T4VLT via StbM\_GetCurrentVirtualLocalTime()

to cyclic transmission (because this decision is made inside the

EthTSyn\_MainFunction()).

<span id="page-24-1"></span>**[SWS\_EthTSyn\_00127]**⌈

<span id="page-24-0"></span>**[SWS\_EthTSyn\_00017]**⌈

EthTSyn\_MainFunction() call:

Local Time T3VLT .

(T4VLT – T0VLT)

<span id="page-24-2"></span>**[SWS\_EthTSyn\_00188]**⌈

**[SWS\_EthTSyn\_00189]**⌈

**[SWS\_EthTSyn\_00204]**⌈

T0 – (T0VLT – T2VLT). ⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

message.

⌋(RS\_TS\_20048)

TRUE.

⌋(RS\_TS\_20048)

25 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The Time Master shall consider the debounceCounter, which represents a time offset between Sync and Follow\_Up message, before transmitting the Follow\_Up

If the Time Master transmits a Follow\_Up message (refer to [PRS\_TS\_00018] in

If EthTSynMasterSlaveConflictDetection (**[ECUC\\_EthTSyn\\_00075 :](#page-58-0)** ) is set to TRUE and if the Time Master receives a Sync message from another Time Master, it shall report a runtime error by calling Det\_ReportRuntimeError(ETHTSYN\_E\_TMCONFLICT) and discard the received

In addition to the standard cyclic message transmission, an immediate message transmission might be required. Depending on configuration, the EthTSyn module checks on each EthTSyn\_MainFunction() call the necessity for a Timesync

If EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-72-0)** ) is set to TRUE, EthTSyn shall check within each EthTSyn\_MainFunction() call by calling StbM\_GetTimeBaseUpdateCounter() if the returned

 EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-72-0)** ) is set to TRUE and the timeBaseUpdateCounter[timeBaseId] for the updated Time

and the GLOBAL\_TIME\_BASE bit within the timeBaseStatus, which is read

message transmission for each Time Base, where a Master Port belongs to.

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer() 2. Trigger transmit request with the transmission timestamp of

**[\[SWS\\_EthTSyn\\_00017\]](#page-24-0)** via EthIf\_Transmit()

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

Sync message. ⌋(RS\_TS\_20051)

**[SWS\_EthTSyn\_00203]**⌈

**7.7.1.1 Runtime Error detection**

**[SWS\_EthTSyn\_00145]**⌈

**7.7.1.2 Frame Debouncing**

**[SWS\_EthTSyn\_00134]**⌈

**[SWS\_EthTSyn\_00135]**⌈

from StbM, is set,

belonging to this Time Base.

⌋(RS\_TS\_20047)

⌋(RS\_TS\_20047)

If

Refer to chapter 5.6.2.1.1 Frame Debouncing in [\[12\].](#page-7-3)

**7.7.1.3 Immediate Time Synchronization**

timeBaseUpdateCounter has been changed.

Base resp. timeBaseId has been changed

[\[12\]\)](#page-7-3), the following sequence shall be applied:

26 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSyn shall trigger an immediate transmission of Time Synchronization messages

**Note:** The timeBaseStatus can be read from StbM by

StbM\_GetCurrentTime().

**[SWS\_EthTSyn\_00136]**⌈

**[SWS\_EthTSyn\_00137]**⌈

**[SWS\_EthTSyn\_00139]**⌈

**[SWS\_EthTSyn\_00019]**⌈

**[SWS\_EthTSyn\_00020]**⌈

Synchronization messages.

**[SWS\_EthTSyn\_00021]**⌈

Ethernet controller.

⌋(RS\_TS\_20048, RS\_TS\_20051)

⌋(RS\_TS\_20048, RS\_TS\_20051)

⌋(RS\_TS\_20048, RS\_TS\_20051)

**7.7.2 Link State and Transmission Mode**

reception of Time Synchronization messages.

⌋(RS\_TS\_20047)

⌋(RS\_TS\_20047)

<span id="page-26-0"></span>⌋(RS\_TS\_20047)

StbM\_GetTimeBaseStatus(),StbM\_BusGetCurrentTime() or

The debounceCounter as described in [7.4](#page-17-1) has always to be considered.

If EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-72-0)** ) is set to TRUE, EthTSynCyclicMsgResumeTime (**[ECUC\\_EthTSyn\\_00047 :](#page-71-0)** ) shall be considered.

EthTSynCyclicMsgResumeTime (**[ECUC\\_EthTSyn\\_00047 :](#page-71-0)** ) represents the timeout value of a cyclicMsgResumeCounter that shall be started when a Sync has been sent immediately, asynchronous to the cyclic transmission. The cyclicMsgResumeCounter shall be decremented on each invocation of EthTSyn\_MainFunction() if no Timesync PDU is transmitted asynchronously.

If the cyclicMsgResumeCounter has reached a value equal or less than 0, EthTSyn shall resume cyclic Timesync message transmission by sending a Sync.

A transceiver link state change (notification call of EthTSyn\_TrcvLinkStateChg()) from ETHTRCV\_LINK\_STATE\_ACTIVE to ETHTRCV\_LINK\_STATE\_DOWN resets the state machines for transmission and

A transceiver link state change (notification call of EthTSyn\_TrcvLinkStateChg()) from ETHTRCV\_LINK\_STATE\_DOWN to ETHTRCV\_LINK\_STATE\_ACTIVE (re-)starts the transmission and reception of Time

27 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSyn\_SetTransmissionMode() is called and the parameter Mode equals ETHTSYN\_TX\_OFF, all transmit request from EthTSyn shall be omitted on this

If EthTSyn\_SetTransmissionMode() is called and the parameter Mode equals ETHTSYN\_TX\_ON, all transmit request from EthTSyn on this Ethernet controller shall

Refer to chapter 5.6.2.2 Message Field Calculation and Assembling in [\[12\]](#page-7-3) for

The Time Master shall get the Offset Time Base value from the StbM via

Refer to chapter 5.6.2.2.2 OFS Calculation in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.2.2.3 CRC Calculation in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.2.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.2.2.3.2 AUTOSAR TLV Sub-TLV: Status secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.2.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.2.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured in [\[12\].](#page-7-3)

The function Crc\_CalculateCRC8H2F() as defined in [\[10\]](#page-7-8) shall be used to

**[SWS\_EthTSyn\_00022]**⌈

be able to be transmitted.

additional requirements.

**7.7.3.1 SGW Calculation**

**7.7.3.2 OFS Calculation**

**[SWS\_EthTSyn\_00199]**⌈

**7.7.3.3 CRC Calculation**

**[SWS\_EthTSyn\_00096]**⌈

calculate the *CRC* if configured.

**7.7.3.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

**7.7.3.3.2 AUTOSAR TLV** *Sub-TLV***: Status secured**

**7.7.3.3.3 AUTOSAR TLV** *Sub-TLV***: UserData secured**

**7.7.3.3.4 AUTOSAR TLV** *Sub-TLV***: OFS secured**

StbM\_GetOffset().

⌋(RS\_TS\_20063)

⌋(RS\_TS\_20061)

<span id="page-27-0"></span>⌋(RS\_TS\_20048, RS\_TS\_20051)

**7.7.3 Message Field Calculation and Assembling**

Refer to chapter 5.6.2.2.1 SGW Calculation in [\[12\].](#page-7-3)

28 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

For each transmission of a Time Synchronization message, the EthTSyn module

2. If Follow\_Up: Calculate Follow\_Up.preciseOriginTimestamp and

4. If Follow\_Up: Calculate AUTOSAR *TLV* (configuration dependent)

5. Copy all data to the appropriate position within the related message

<span id="page-28-1"></span>Refer to chapter 5.6.3 Acting as Time Slave in [\[12\]](#page-7-3) for additional requirements.

Additional content to this chapter can be found in [\[12\]](#page-7-3) in chapter 5.6.3.1 Message

On invocation of EthTSyn\_RxIndication the ingress time stamp shall be retrieved for Sync via EthIf\_GetIngressTimeStamp() from the EthIf and converted to the Virtual Local Time T1VLT according to [Figure 8,](#page-50-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to

On invocation of EthTSyn\_RxIndication and if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to

1. Immediately establish a protection against interruptions and run the next step

2. Retrieve the reference time T1VLT for the Sync message via

StbM\_GetCurrentVirtualLocalTime() from the StbM

3. The protection against interruptions may be removed now

**7.7.3.4 Message Assembling**

**7.8 Acting as Time Slave**

**7.8.1 Message processing**

<span id="page-28-2"></span>**[SWS\_EthTSyn\_00128]**⌈

**[SWS\_EthTSyn\_00180]**⌈

directly afterwards:

FALSE the following sequence shall be applied:

shall assemble the message as follows:

1. If Sync: Calculate Message Header

3. If Follow\_Up: Calculate IEEE *TLV*

Message Header inclusive correctionField

a. Calculate *CRC* (configuration dependent)

**[SWS\_EthTSyn\_00104]**⌈

<span id="page-28-0"></span>⌋(RS\_TS\_20048)

Processing.

TRUE.

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

29 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Note:** Immediately protecting against interruptions means that there shall be no frame checks before. If called in context of the Rx interrupt with interrupt nesting disabled, protection against interruptions is implicitly done by the controller. Once the interrupts are locked, it is ok to check whether the received message is a Sync

message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., SC validation) shall be done before taking the snapshot. Once the snapshot has been taken it is ok to remove the protection against interruptions and to make the necessary validations. This means that a snapshot of the Virtual Local Time shall be taken even if the succeeding validations fail and thus making the

On invocation of EthTSyn\_RxIndication() or in the following EthTSyn\_MainFunction() call, a reference time shall be retrieved on reception of the Follow\_Up message via EthIf\_GetCurrentTime() from the EthIf and converted to the Virtual Local Time T2VLT, if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time

On invocation of EthTSyn\_RxIndication() or in the following EthTSyn\_MainFunction() call, a reference time shall be retrieved on reception of the Follow\_Up message if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base by applying the

2. the current time of the Ethernet hardware counter shall be retrieved via EthIf\_GetCurrentTime() from the EthIf and converted to the Virtual

3. the current value of the Virtual Local Time of the Time Base shall be retrieved

On invocation of EthTSyn\_RxIndication() or in the following EthTSyn\_MainFunction() call, the reference time T2VLT shall be retrieved on reception of the Follow\_Up message via StbM\_GetCurrentVirtualLocalTime() from the StbM, if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-57-0)** ) is set to

The Sync reception delay shall be calculated as T2VLT – T1VLT.

1. Protect the following two steps against interruptions:

The Sync reception delay shall be calculated as T2VLT – T1VLT.

as T2VLT via StbM\_GetCurrentVirtualLocalTime() 4. the sync reception delay shall be calculated as T3VLT – T1VLT

snapshot superfluous.

**[SWS\_EthTSyn\_00024]**⌈

Source for the Time Base.

**[SWS\_EthTSyn\_00190]**⌈

⌋(RS\_TS\_20048)

following sequence:

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

**[SWS\_EthTSyn\_00052]**⌈

[Figure 8,](#page-50-1) where T2 is the sum of:

FALSE.

**[SWS\_EthTSyn\_00179]**⌈

Local Time T3VLT

30 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

For a valid Follow\_Up message a new Time Tuple [T2;T2VLT] shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime(), according to

**Note:** The Pdelay value is not influenced significantly by a RateRatio acc to [\[13\]](#page-7-6)

On an invocation of StbM\_BusSetGlobalTime() the current Pdelay value shall

When providing a new Global Time tuple to the StbM via StbM\_BusSetGlobalTime(), EthTSyn shall set the SYNC\_TO\_GATEWAY bit in timeBaseStatus (structure member, which is referenced by the parameter timeStampPtr), according to the *SGW* value (refer to [PRS\_TS\_00156]). The

If EthTSynMasterSlaveConflictDetection (**[ECUC\\_EthTSyn\\_00075 :](#page-58-0)** ) is set to TRUE and if the Time Slave receives a Sync frame with different sourcePortIdentity (i.e., different MAC addresses), it shall report a runtime error by calling Det\_ReportRuntimeError(ETHTSYN\_E\_TSCONFLICT) and discard

Additional content to this chapter can be found in [\[12\]](#page-7-3) in chapter 5.6.3.2 Message

preciseOriginTimestamp,

Note-2 of chapter 11.2.15.2.4 "computePropTime():".

**7.8.2 Message Field Validation and Disassembling**

Refer to chapter 5.6.3.2.1 SGW Calculation in [\[12\].](#page-7-3)

be passed by the parameter measureDataPtr->PathDelay.

correctionField,

the Sync reception delay.

Pdelay and

**[SWS\_EthTSyn\_00150]**⌈

**[SWS\_EthTSyn\_00129]**⌈

remaining status bits shall be set to 0.

**7.8.1.1 Runtime Error detection**

Field Validation and Disassembling.

**[SWS\_EthTSyn\_00146]**⌈

the received Sync frame.

**7.8.2.1 SGW Calculation**

**7.8.2.2 OFS Calculation**

**[SWS\_EthTSyn\_00198]**⌈

successfully validated.

<span id="page-30-0"></span>⌋(RS\_TS\_20051)

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20058)

⌋(RS\_TS\_20051)

31 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The Time Slave shall forward the new Offset Time to the StbM via StbM\_BusSetGlobalTime() (as calculated according to [PRS\_TS\_00110]), if

Refer to chapter 5.6.3.2.2 OFS Calculation in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.3.2.3 CRC Calculation in [\[12\]](#page-7-3) for additional requirements.

Refer to chapter 5.6.3.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.3.2.3.2 AUTOSAR TLV Sub-TLV: Status secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.3.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured in [\[12\].](#page-7-3)

Refer to chapter 5.6.3.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured in [\[12\].](#page-7-3)

The function Crc\_CalculateCRC8H2F() as defined in [\[10\]](#page-7-8) shall be used to

⌋(RS\_TS\_20063)

⌋(RS\_TS\_20061)

**7.8.2.3 CRC Validation**

**[SWS\_EthTSyn\_00111]**⌈

calculate the *CRC* if configured.

**7.8.2.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

**7.8.2.3.2 AUTOSAR TLV** *Sub-TLV***: Status secured**

**7.8.2.3.3 AUTOSAR TLV** *Sub-TLV***: UserData secured**

<span id="page-31-0"></span>Refer to chapter 5.6.3.2.4 Message Disassembling in [\[12\].](#page-7-3)

EthTSynTimeValidationSupport is enabled and

**7.8.2.3.4 AUTOSAR TLV** *Sub-TLV***: OFS secured**

**7.8.2.4 Message Disassembling**

**7.9 Time Recording**

<span id="page-31-1"></span>**7.9.1 Time Validation**

<span id="page-31-2"></span>**[SWS\_EthTSyn\_00212]**⌈

<span id="page-31-3"></span>**[SWS\_EthTSyn\_00213]**⌈

⌋ (RS\_TS\_00034)

If

(**[ECUC\\_EthTSyn\\_00081](#page-59-0)**) set to TRUE.

32 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynEnableTimeValidationfor the Time Domain is enabled,

EthTSyn shall do time recording for Time Validation for that Time Domain

The EthTSyn shall support Time Validation, if EthTSynTimeValidationSupport

time recording for Time Validation is enabled for a Time Domain (refer to

**the EthTSyn shall call StbM\_EthSetMasterTimingData() upon successful transmission of a** 

the Virtual Local Time T2VLT sampled on egress of the Sync message (refer to

the preciseOriginTimestamp as copied to the Sync message (refer to

time recording for Time Validation is enabled for a Time Domain (refer to

**[\[SWS\\_EthTSyn\\_00212\]](#page-31-2)** and **[\[SWS\\_EthTSyn\\_00213\]](#page-31-3)**) and EthTSyn is configured as Time Slave for that Time Domain

StbM\_EthSetSlaveTimingData() shall be called after

Synclocal Time Tuple (refer to [\[6\]\)](#page-7-4), which is required by

**EthTSyn shall call StbM\_EthSetSlaveTimingData() upon successful reception of a** 

**Note:** StbM\_BusSetGlobalTime() shall be called first, because it updates the

Upon invocation of StbM\_EthSetSlaveTimingData() EthTSyn shall pass

the sourcePortIdentity received in the Follow\_Up message and

the sequenceId received in the Follow\_Up message,

**[\[SWS\\_EthTSyn\\_00212\]](#page-31-2)** and **[\[SWS\\_EthTSyn\\_00213\]](#page-31-3)**) and the EthTSyn is configured as Time Master of that Time Domain

Upon invocation of StbM\_EthSetMasterTimingData() (refer to

the sequenceId of the sent Sync message,

**[\[SWS\\_EthTSyn\\_00214\]](#page-32-0)**) the EthTSyn shall pass the following parameters

the sourcePortIdentity as sent in the Sync message and

⌋ (RS\_TS\_00034)

**Sync message (refer to**

⌋ (RS\_TS\_20048)

⌋ (RS\_TS\_20048)

If

[Figure 5\)](#page-47-1).

⌋ (RS\_TS\_00034)

following values

[Figure 5\)](#page-47-1).

If

<span id="page-32-0"></span>**[SWS\_EthTSyn\_00214]{DRAFT}**⌈

**[SWS\_EthTSyn\_00215]{DRAFT}**⌈

**[\[SWS\\_EthTSyn\\_00127\]](#page-24-1)**),

**[\[SWS\\_EthTSyn\\_00188\]](#page-24-2)**) by the parameter measureDataPtr.

**[SWS\_EthTSyn\_00216]{DRAFT}**⌈

**Follow\_Up message (refer to**

StbM\_BusSetGlobalTime().

StbM\_EthSetSlaveTimingData().

**[SWS\_EthTSyn\_00217]{DRAFT}**⌈

33 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

the Virtual Local Time T1VLT sampled on ingress of the Sync message (refer

**Note**: The EthTSyn passes 0 to avoid undefined values. The StbM will calculate the structure members referenceLocalTimestamp and referenceGlobalTimestamp based on the Synclocal Time Tuple (refer to

time recording for Time Validation is enabled for a Time Domain (refer to

**EthTSyn shall call StbM\_BusGetCurrentTime() to retrieve a Time Tuple [T\_refPDResponder;** 

**Note:** The Time Tuple [T\_refPDResponder; TVLT\_refPDResponder] will be used for coherent

responseOriginTimestamp, i.e., of Virtual Local Time values into Global Time

The same Global Time Tuple [T\_refPdResponder; TVLT\_refPDResponder] has to be used for

values. The Global Time values shall be used in the Pdelay\_Resp and

conversion of t2VLT and t3VLT into a Global Time per Pdelay measurement. Otherwise, a re-synchronization between reception of the Pdelay\_Req and transmission of Pdelay\_Resp could corrupt the Pdelay measurement.

**[\[SWS\\_EthTSyn\\_00212\]](#page-31-2)** and **[\[SWS\\_EthTSyn\\_00213\]](#page-31-3)**) and EthTSyn is configured as Time Master for that Time Domain

**[\[SWS\\_EthTSyn\\_00212\]](#page-31-2)** and **[\[SWS\\_EthTSyn\\_00213\]](#page-31-3)**) and EthTSyn is configured as Time Master for that Time Domain

**TVLT\_refPDResponder] before sending the pDelay\_Resp message (refer to**

conversion of t2 to requestReceiptTimestamp and t3 to

 the preciseOriginTimestamp received in the Sync message the correctionField received in the Sync message and

 measureDataPtr->referenceLocalTimestamp and measureDataPtr->referenceGlobalTimestamp

to **[\[SWS\\_EthTSyn\\_00128\]](#page-28-2)**),

the current value of the Pdelay

**7.9.1.1 Recording of Pdelay Measurement**

<span id="page-33-0"></span>**[SWS\_EthTSyn\_00218]{DRAFT}**⌈

Pdelay\_Resp\_Follow\_Up message.

**[SWS\_EthTSyn\_00219]{DRAFT}**⌈

The struct members

shall be passed as 0. ⌋ (RS\_TS\_00034)

**SWS\_StbM\_00471** in [\[6\]\)](#page-7-4).

If

If

[Figure 6\)](#page-48-2).

⌋ (RS\_TS\_00034)

to the function by the parameter measureDataPtr.

34 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

time recording for Time Validation is enabled for the Time Domain (refer to

**EthTSyn shall call StbM\_EthSetPdelayResponderData() after the current Pdelay**

the sequenceId of the received Pdelay\_Req message and

 the sourcePortIdentity of the received Pdelay\_Req message, the sourcePortIdentity of the sent Pdelay\_Resp message

to StbM\_EthSetPdelayResponderData() upon invocation by the parameter

If time recording for Time Validation is enabled for the Time Domain (refer to **[\[SWS\\_EthTSyn\\_00212\]](#page-31-2)** and **[\[SWS\\_EthTSyn\\_00213\]](#page-31-3)**), the Time Slave shall call

TVLT\_refPDInitiator] before sending the pDelay\_Req message (refer to [Figure 6\)](#page-48-1).

**Note:** The Time Tuple Tuple [T\_refPDInitiator; TVLT\_refPDInitiator] will be used for coherent conversion of t1 and t4 from Virtual Local Time values into Global Time values.

time recording for Time Validation is enabled for the Time Domain (refer to

**measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up message (refer** 

StbM\_BusGetCurrentTime() to retrieve a Time Tuple [T\_refPdInitiator;

**[\[SWS\\_EthTSyn\\_00212\]](#page-31-2)** and **[\[SWS\\_EthTSyn\\_00213\]](#page-31-3)**) and EthTSyn is configured as Time Slave for that Time Domain

**EthTSyn shall call StbM\_EthSetPdelayInitiatorData() after the current Pdelay**

the sourcePortIdentity of the sent Pdelay\_Req message,

the sourcePortIdentity of the received Pdelay\_Resp message

the sampled reference Time Tuple [T\_refPDResponder; TVLT\_refPDResponder] (refer to

**(refer to**

[Figure 6\)](#page-48-2).

⌋ (RS\_TS\_00034)

measureDataPtr. ⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

If

**to**

[Figure 6\)](#page-48-2).

**t4** (refer to

⌋ (RS\_TS\_00034)

**[SWS\_EthTSyn\_00220]{DRAFT}**⌈

The Time Master shall pass the following parameters

 **t2** (refer to **[\[SWS\\_EthTSyn\\_00160\]](#page-20-0)**), **t3** (refer to **[\[SWS\\_EthTSyn\\_00159\]](#page-19-1)**) and

**[\[SWS\\_EthTSyn\\_00218\]](#page-33-0)**)

<span id="page-34-0"></span>**[SWS\_EthTSyn\_00223]{DRAFT}**⌈

**[SWS\_EthTSyn\_00221]{DRAFT}**⌈

**[SWS\_EthTSyn\_00222]{DRAFT}**⌈

**[\[SWS\\_EthTSyn\\_00049\]](#page-21-0)**),

The Time Slave shall pass the following parameters

**t1** (refer to **[\[SWS\\_EthTSyn\\_00013\]](#page-19-0)**),

the sequenceId of the sent Pdelay\_Req message,

**measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up message** 

35 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

 the requestReceiptTimestamp from the Pdelay\_Resp message, the responseOriginTimestamp from the Pdelay\_Resp\_Follow\_Up

the sampled reference Time Tuple [T\_refPDInitiator;TVLT\_refPDInitiator] (refer

to StbM\_EthSetPdelayInitiatorData() upon invocation by the parameter

This chapter lists and classifies all errors, which can be detected by this software module. Each error is classified to relevance (development / production) and the related error code (unique label for the error). For development errors, this table also

On errors and exceptions, the EthTSyn module shall not modify its current module

The detection of development errors is configurable (refer (**[ECUC\\_EthTSyn\\_00002 :](#page-56-1)** 

*Type or error Related error code Value [hex]*

EthTSyn initialization failed ETHTSYN\_E\_INIT\_FAILED 0x21

API called with invalid pointer ETHTSYN\_E\_PARAM\_POINTER 0x23 API called with invalid parameter ETHTSYN\_E\_PARAM 0x24

⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00323)

ETHTSYN\_E\_UNINIT 0x20

ETHTSYN\_E\_CTRL\_IDX 0x22

message,

measureDataPtr. ⌋ ( RS\_TS\_00034)

**[\[SWS\\_EthTSyn\\_00223\]](#page-34-0)**)

**7.11 Error Classification**

**[SWS\_EthTSyn\_00029]**⌈

**7.11.1 Development Errors**

**[SWS\_EthTSyn\_00030]**⌈

API service used in un-initialized

API called with invalid controller

)).

state

index

state but shall simply report the error event.

EthTSyn shall use following development errors:

<span id="page-35-2"></span>⌋(RS\_TS\_20051, SRS\_BSW\_00323)

<span id="page-35-0"></span>**7.10 Time measurement with Switches**

<span id="page-35-1"></span>Refer to chapter 5.7 Time Measurement with Switches in [\[12\].](#page-7-3)

specifies the unique values, which corresponds to the error codes.

36 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-36-0"></span>**7.11.2 Runtime Errors**

<span id="page-36-1"></span>⌋(SRS\_BSW\_00385)

**7.11.3 Transient Faults**

<span id="page-36-2"></span>No Transient Faults defined.

**7.11.4 Production Errors**

<span id="page-36-3"></span>No Production Errors defined.

**7.11.5 Extended Production Errors**

No Extended Production Errors defined.

**[SWS\_EthTSyn\_00144]**⌈

EthTSyn shall use following runtime errors:

*Type or error Related error code Value [hex]*

Time Master conflict ETHTSYN\_E\_TMCONFLICT 0x01 Time Slave conflict ETHTSYN\_E\_TSCONFLICT 0x02

37 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-37-0"></span>**8 API specification**

**8.1.1 Imported types** 

**[SWS\_EthTSyn\_00031]**⌈

Eth\_GeneralTypes

StbM

Std

⌋(RS\_TS\_20048, RS\_TS\_20059)

In this section all types included from the following modules are listed:

Eth\_GeneralTypes.h EthTrcv\_LinkStateType

Eth\_GeneralTypes.h Eth\_TimeStampQualType

Rte\_StbM\_Type.h StbM\_EthTimeMasterMeasurementType

Rte\_StbM\_Type.h StbM\_EthTimeSlaveMeasurementType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType

Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampShortType

Rte\_StbM\_Type.h StbM\_TimeStampType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

StbM.h StbM\_MeasurementType

StbM.h StbM\_VirtualLocalTimeType

Eth\_GeneralTypes.h Eth\_TimeStampType

Rte\_StbM\_Type.h StbM\_PortIdType

Eth\_GeneralTypes.h Eth\_BufIdxType

Eth\_GeneralTypes.h Eth\_DataType

Eth\_GeneralTypes.h Eth\_FrameType

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

EthSwt Eth\_GeneralTypes.h EthSwt\_MgmtInfoType

<span id="page-37-2"></span><span id="page-37-1"></span>**8.1 API**

38 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-38-0"></span>**8.1.2 Type definitions**

**[SWS\_EthTSyn\_00032]**⌈

*Kind* Structure

*via* EthTSyn.h

**[SWS\_EthTSyn\_00033]**⌈

*Kind* Enumeration

*Available via* EthTSyn.h

**8.1.3 Function definitions**

**8.1.3.1 EthTSyn\_Init**

**[SWS\_EthTSyn\_00035]**⌈

*Service Name* EthTSyn\_Init

)

<span id="page-38-1"></span>⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

*Elements*

*Description*

*Available* 

*Range*

*Syntax*

**8.1.2.1 EthTSyn\_ConfigType**

*Name* EthTSyn\_ConfigType

implementation specific

**8.1.2.2 EthTSyn\_TransmissionModeType**

*Name* EthTSyn\_TransmissionModeType

in chapter 10 Configuration specification.

*Type* --

*Comment* --

This is the base type for the configuration of the Global Time Synchronization over Ethernet. A pointer to an instance of this structure will be used in the initialization of the Global Time Synchronization over Ethernet. The content of this structure is defined

ETHTSYN\_TX\_OFF 0x00 Transmission Disabled

ETHTSYN\_TX\_ON 0x01 Transmission Enabled

*Description* Handles the enabling and disabling of the transmission mode

void EthTSyn\_Init (

39 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

const EthTSyn\_ConfigType\* configPtr

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(RS\_TS\_20048)

*Syntax*

*Available via* EthTSyn.h

See section [7.1.1](#page-16-2) for details.

**[SWS\_EthTSyn\_00036]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

⌋(RS\_TS\_20048)

*Available via* EthTSyn.h

**[SWS\_EthTSyn\_00039]**⌈

**8.1.3.3 EthTSyn\_SetTransmissionMode**

*Service Name* EthTSyn\_SetTransmissionMode

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.1.3.2 EthTSyn\_GetVersionInfo**

*Service Name* EthTSyn\_GetVersionInfo

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Time Synchronization over Ethernet.

void EthTSyn\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

40 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

void EthTSyn\_SetTransmissionMode (

CtrlIdx Index of the Ethernet controller

*Description* This API is used to turn on and off the TX capabilities of the EthTSyn.

The function EthTSyn\_SetTransmissionMode() shall inform the DET, if

(**[ECUC\\_EthTSyn\\_00002 :](#page-56-1)** ) is set to TRUE) and if function call has failed because of

development error detection is enabled (EthTSynDevErrorDetect

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

This is a list of functions provided for other modules.

uint8 CtrlIdx,

uint16 LenByte

void EthTSyn\_RxIndication (

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr,

Mode is invalid (ETHTSYN\_E\_PARAM)

<span id="page-40-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**8.1.4 Call-back notifications**

**8.1.4.1 EthTSyn\_RxIndication**

*Service Name* EthTSyn\_RxIndication

)

**[SWS\_EthTSyn\_00040]**⌈

*Syntax*

Mode ETHTSYN\_TX\_OFF ETHTSYN\_TX\_ON

EthTSyn\_TransmissionModeType Mode

uint8 CtrlIdx,

)

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

**[SWS\_EthTSyn\_00172]**⌈

the following reasons:

*Available via* EthTSyn.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters (in)*

⌋(RS\_TS\_20048)

41 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

pointer to Physical source address (MAC address in network byte

*Service ID [hex]* 0x06

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

⌋(RS\_TS\_20048)

*Available via* EthTSyn.h

**[SWS\_EthTSyn\_00041]**⌈

of the following reasons:

**[SWS\_EthTSyn\_00042]**⌈

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Is

PhysAddr Ptr

frame.

⌋(SRS\_BSW\_00337, SRS\_BSW\_00323)

*Service Name* EthTSyn\_TxConfirmation

)

**8.1.4.2 EthTSyn\_TxConfirmation**

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

uint8 CtrlIdx,

CtrlIdx Index of the Ethernet controller

FrameType frame type of received Ethernet frame

Broadcast parameter to indicate a broadcast frame

header is not provided).

*Description* By this API service the EthTSyn gets an indication and the data of a received

The callback function EthTSyn\_RxIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-56-1)** ) is set to TRUE) and if the function call has failed because

DataPtr or PhysAddrPtr is invalid (ETHTSYN\_E\_PARAM\_POINTER)

void EthTSyn\_TxConfirmation (

Eth\_BufIdxType BufIdx

LenByte Length of received data.

order) of received Ethernet frame

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

42 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Index of the Ethernet controller within the context of the Ethernet

*Service ID [hex]* 0x07

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

Ctrl Idx

Buf

Interface

*Description* Confirms the transmission of an Ethernet frame

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

uint8 CtrlIdx,

⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

*Service Name* EthTSyn\_TrcvLinkStateChg

)

**8.1.4.3 EthTSyn\_TrcvLinkStateChg**

Idx Index of the buffer resource

The function EthTSyn\_TxConfirmation() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-56-1)** )

is set to TRUE) and if function call has failed because of the following reasons:

Std\_ReturnType EthTSyn\_TrcvLinkStateChg (

EthTrcv\_LinkStateType TrcvLinkState

CtrlIdx Index of the Ethernet controller

ACTIVE

*Reentrancy* Dont care

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋(RS\_TS\_20048)

*Available via* EthTSyn.h

**[SWS\_EthTSyn\_00175]**⌈

**[SWS\_EthTSyn\_00043]**⌈

*Service ID [hex]* 0x08

*(inout)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

43 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN ETHTRCV\_LINK\_STATE\_

*Parameters* 

*(out)* None

*Available via* EthTSyn.h

**[SWS\_EthTSyn\_00174]**⌈

**8.1.5 Scheduled functions**

**8.1.5.1 EthTSyn\_MainFunction**

*Service Name* EthTSyn\_MainFunction

)

*Available via* EthTSyn\_SchM.h

**[SWS\_EthTSyn\_00045]**⌈

void

transmissions

**[SWS\_EthTSyn\_00044]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x09

⌋(RS\_TS\_20048)

⌋(RS\_TS\_20048)

**[:](#page-57-1)** ).

⌋(RS\_TS\_20048)

*Return value* Std\_ReturnType E\_OK: successful

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

void EthTSyn\_MainFunction (

*Description* Main function for cyclic call / resp. Sync, Follow\_Up and Pdelay\_Req

<span id="page-43-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

E\_NOT\_OK: failed

The function EthTSyn\_TrcvLinkStateChg() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-56-1)** )

The Basic Software Scheduler directly calls these functions. The following functions shall have no return value and no parameters. All functions shall be non-reentrant.

is set to TRUE) and if function call has failed because of the following reasons:

*Description* Allows resetting state machine in case of unexpected Link loss to avoid inconsistent Sync and Follow\_Up sequences

44 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The frequency of invocations of EthTSyn\_MainFunction() is determined by the configuration parameter EthTSynMainFunctionPeriod (**[ECUC\\_EthTSyn\\_00012](#page-57-1)** 

<span id="page-44-0"></span>**8.1.6 Expected Interfaces**

**8.1.6.1 Mandatory Interfaces**

**8.1.6.2 Optional Interfaces**

**[SWS\_EthTSyn\_00047]**⌈

*API Function Header* 

the module.

Crc\_-

CalculateCR-C8H2F

Det\_Report-

Det\_Report-

EthIf\_Enable-EgressTime-Stamp

EthIf\_Get-

EthIf\_Get-EgressTime-Stamp

EthIf\_Get-IngressTime-Stamp

EthIf\_Provide-

EthIf\_Set-SwitchMgmt-

EthIf\_Switch-EnableTime-Stamping

Info

CurrentTime EthIf.h

EthIf.h

EthIf.h

There are no mandatory interfaces defined.

*File Description*

Crc\_Length

Error Det.h Service to report development errors.

area.

frame.

In this section, all interfaces required from other modules are listed.

This section defines all interfaces that are required to fulfill an optional functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

this callout shall be called.

stamped" by network design.

Crc.h This service makes a CRC8 calculation with the Polynomial 0x2F on

Activates egress time stamping on a dedicated message object. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time

Returns a time value out of the HW registers according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType

Important Note: EthIf\_GetCurrentTime may be called within an exclusive

Provides additional management information along to an Ethernet frame that requires special treatment within the Switch. It has to be called between EthIf\_ProvideTxBuffer() and EthIf\_Transmit() of the related

resolution resp. range, the remaining bits will be filled with 0.

EthIf.h Reads back the egress time stamp on a dedicated message object. It must be called within the TxConfirmation() function.

EthIf.h Reads back the ingress time stamp on a dedicated message object. It

must be called within the RxIndication() function.

TxBuffer EthIf.h Provides access to a transmit buffer of the specified Ethernet controller.

45 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

addressed by CtrlIdx and BufIdx.

EthIf.h Activates egress time stamping on a dedicated message object,

Provides Ethernet Timesyn module specific data for a Time Master to

Allows the EthTSyn Module to forward Ethernet specific details to the

Returns a time value (Local Time Base derived from Global Time Base)

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated

Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time

Allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction()

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit buffer

CurrentTime StbM.h Returns the current Time Tuple, status and User Data of the Time Base.

GlobalTime StbM.h Allows the Time Base Provider Modules to forward a new Global Time tuple (i.e., the Received Time Tuple) to the StbM.

StbM\_BusGet-

StbM\_BusSet-

StbM\_EthSet-MasterTiming-

StbM\_EthSet-SlaveTiming-

StbM\_Get-

StbM\_Get-CurrentVirtual-LocalTime

StbM\_Get-

StbM\_Get-TimeBase-Status

StbM\_Get-TimeBase-Update-Counter

CurrentTime StbM.h

StbM\_ Eth TSyn.h

StbM\_ Eth TSyn.h

StbM.h

StbM.h

⌋(RS\_TS\_20048, RS\_TS\_20059)

the StbM.

StbM.

Data.

cycle.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

on return of the function call).

StbM.h Returns the Virtual Local Time of the referenced Time Base.

Base and the underlying Synchronized Time Base.

Offset StbM.h Allows the Timesync Modules to get the current Offset Time and User

in standard format.

Data

Data

46 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Note:** Please consider, that all sequence diagrams are use case specific (Ethernet

EthTSyn EthIf Eth

EthIf\_EnableEgressTimeStamp(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType): Std\_ReturnType

Eth\_EnableEgressTimestamp(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType): Std\_ReturnType

[EthTSynHardwareTimestampSupport == TRUE]:

<span id="page-46-0"></span>**9 Sequence diagrams**

**Figure 4: EthIf\_EnableEgressTimeStamp**

**9.1 EthIf\_EnableEgressTimeStamp**

<span id="page-46-1"></span>controller w/o Switch).

47 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**ref**

Tx Confirmation ISR()

EthTSyn\_MainFunction()

StbM\_EthSetMasterTimingData (timeBaseId, &measurementData)

measurementData = {sequenceId, sourcePortId, syncEgressTimestamp, preciseOriginTimestamp}

«module» EthTSyn (Time Master): EthTSyn

StbM\_BusGetCurrentTime (timeBaseId, &T0, &T0vlt, &userData)

**opt** 

EthTSyn\_TxConfirmation()

Sync Message ()

[Time Validation enabled]

<span id="page-47-0"></span>**9.2 Time Synchronization Sequence**

«module» StbM (Time Slave): StbM

«module» EthTSyn (Time Slave): EthTSyn

Rx ISR()

**sd EthTSyn\_TimesyncSequence**

**ref**

**ref**

**(INTERNAL) EthTSyn Ingress Time Stamping**

**opt** 

[Time Validation enabled]

<span id="page-47-1"></span>**Figure 5 : Time Synchronization Sequence**

StbM\_EthSetSlaveTiming(timeBaseId, &measurementData)

**(INTERNAL) EthTSyn Ingress Time Stamping**

48 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSyn\_MainFunction()

0 }

Rx ISR()

Followup Message (preciseOriginTimeStamp)

> measurementData= {sequenceId, sourcePortId, syncIngressTimestamp, preciseOriginTimestamp, correctionField, pDelay, 0,

AUTOSAR CP R19-11

«module» StbM (Time Master): StbM

**(INTERNAL) EthTSyn Egress Time Stamping**

EthTSyn\_MainFunction::EthTSyn\_MainFunction()

«module» StbM (Time Master): StbM

**(INTERNAL) EthTSyn Ingress Time Stamping**

StbM\_BusGetCurrentTime (timeBaseId, &T\_refPDResponder, &Tvlt\_refPDResponder, userData)

EthTSyn\_MainFunction()

requestReceiptTimestamp = t2

«module» EthTSyn (Time Master): EthTSyn

**ref**

Rx ISR()

**ref**

EthTSyn\_MainFunction()

StbM\_EthSetPdelayResponderData (timeBaseId, measurementData)

responseOriginTimestamp = t3

EthTSyn\_MainFunction()

**(INTERNAL) EthTSyn Egress Time Stamping**

responseOriginTimestamp = T\_refPDResponder + (t3 - Tvlt\_refPDResponder)

requestReceiptTimestamp = T\_refPDResponder - (Tvlt\_refPDResponder - t2)

<span id="page-48-0"></span>**9.3 Pdelay Measurement Sequence**

StbM\_BusGetCurrentTime (timeBaseId, &T\_refPDInitiator, &Tvlt\_refPDInitiator, &userData)

«module» EthTSyn (Time Slave): EthTSyn

**alt** 

Tx Confirmation ISR()

pDelayRequest Message ()

EthTSyn\_MainFunction()

pDelayResponse Message (requestReceiptTimestamp)

Rx ISR()

**alt** 

[Time Validation enabled] [Time Validation disabled]

measurementData= {requestSequenceId, requestSourcePortId, responseSourcePortId, t2, t3, Tvlt\_refPDResponder, T\_refPDResponder}

pDelayResponseFollowup Message (responseOriginTimestamp)

EthTSyn\_TxConfirmation()

Tx Confirmation ISR()

[Time Validation enabled]

[Time Validation disabled]

**sd EthTSyn\_PdelaySequence**

[Safety Validation enabled]

**ref**

**opt** 

**ref**

**ref**

**(INTERNAL) EthTSyn Ingress Time Stamping**

**opt** 

<span id="page-48-2"></span><span id="page-48-1"></span>**Figure 6 : Pdelay Sequence**

[Time Validation enabled]

StbM\_EthSetPdelayInitiatorData (timeBaseId, measurementData)

«module» StbM (Time Slave): StbM

**(INTERNAL) EthTSyn Egress Time Stamping**

**(INTERNAL) EthTSyn Ingress Time Stamping**

49 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

measurementData= {requestSequenceId, requestSourcePortId, responseSourcePortId, t1, t4, requestReceiptTimestamp, responseOriginTimestamp, Tvlt\_refPDInitiator, T\_refPDInitiator}

EthTSyn\_MainFunction()

Rx ISR()

Std\_ReturnType)

Protect against interrupts from start of EthIf\_GetCurrentTime() until StbM\_GetCurrentVirtualLocalTime() StbM\_GetCurrentVirtualLocalTime() returns.

T0 and T0vlt are captured by StbM\_BusGetCurrentTime(), when it is called for the SYNC message together with EthIf\_Transmit

Call StbM\_GetCurrentVirtualTime() as early as possible in the TxConfirmation.

Follow\_Up. preciseOriginTimestamp = T0 + (T4vlt - T0vlt) - (T3vlt - T2vlt)

t3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = \*localTimePtr

T0 and T0vlt are captured by StbM\_BusGetCurrentTime(), when it is called for the SYNC message together with EthIf\_Transmit in the

 Lock interrupts from entering the TxConfirmation until StbM\_GetCurrentVirtualTime() returns

t3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = T2vlt

T4vlt = \*localTimePtr in the EthTSyn\_MainFunction().

Follow\_Up.preciseOriginTimestamp = T0 + (T4vlt - T0vlt)

EthTSyn\_MainFunction().

Follow\_Up.preciseOriginTimestamp=T0+(T2vlt-T0vlt)

EthIf\_GetEgressTimeStamp(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

T2vlt=\*timeStampEgress

EthTSyn\_TxConfirmation(uint8,

Eth\_BufIdxType)

EthIf\_GetCurrentTime(Std\_ReturnType, uint8, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

t1 = T2vlt

T4vlt=\*localTimePtr

T3vlt = \*timeStampPtr

«module» EthIf

<span id="page-49-0"></span>**9.4 EthTSyn Egress Timestamping**

«module» EthTSyn

«module» StbM

opt Message Type

alt Message Type [Type == Sync]

alt Time Source of StbM

[Time Source of StbM == ETH freerunning] [Time Source of StbM != ETH freerunning ]

StbM\_GetCurrentVirtualLocalTime (Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

[Type == Pdelay\_Req]

[Type == Pdelay\_Resp]

alt Message Type [Type == Sync]

[Type == Pdelay\_Req]

[Type == Pdelay\_Resp]

[Type == (Sync || Pdelay\_Req || Pdelay\_Resp)] alt EthTSynHardwareTimestampSupport [EthTSynHardwareTimestampSupport == TRUE]

[EthTSynHardwareTimestampSupport == FALSE]

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

<span id="page-49-1"></span>**Figure 7: EthTSyn Egress Timestamping**

50 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

t1 = \*localTimePtr

AUTOSAR CP R19-11

«module» Eth

Eth\_GetEgressTimeStamp(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType,

«module» Eth

Eth\_GetIngressTimeStamp(Std\_ReturnType, uint8, const Eth\_DataType\*, Eth\_TimeStampQualType\*\*,

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const

<span id="page-50-0"></span>**9.5 EthTSyn Ingress Timestamping**

«module» EthIf

Minimize delay, when sampling the Virtual Local Time: Call StbM\_GetCurrentVirtualLocalTime() as early as possible in

Prevent interruption from the beginning of RxIndication until StbM\_GetCurrentVirtualLocalTime() returns.

Eth\_TimeStampType\*\*)

uint8\*, const Eth\_DataType\*, uint16)

For (EthTSynHardwareTimestampSupport == TRUE) minimize delay, between sampling the Virtual Local Time in StbM and Eth: Prevent interruption from the beginning of EthIf\_GetCurrentTime() until StbM\_GetCurrentVirtualLocalTime() returns.

EthIf\_GetCurrentTime(Std\_ReturnType, uint8, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

\*globalTimePtr = preciseOriginTimestamp + correctionField + (T2-T1) + Pdelay;

the TxConfirmation.

t2 = Pdelay\_Resp.RequestReceiptTimestamp = ingressTimestamp

«module» EthTSyn

Alternatively, the Follow\_Up branch can be called in the next Main function.

T2 = T2vlt = \*localTimePtr

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const StbM\_UserDataType\*,

\*localTimePtr = T2vlt, \*measureDataPtr = Pdelay

T2vlt = \*localTimePtr

T2 =\*timeStampPtr

convert T2 into T2vlt

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

t4 = ingressTimestamp

Pdelay = ((t4 - t1) - (t3 - t2))/2

T1 = ingressTimestamp

ingressTimestamp=\*timeStampPtr

ingressTimestamp = \*localTimePtr

EthIf\_GetIngressTimeStamp(Std\_ReturnType, uint8, const Eth\_DataType\*, Eth\_TimeStampQualType\*\*,

EthTSyn\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const uint8\*, uint16)

Eth\_TimeStampType\*\*)

«module» StbM

alt Message Type

[Pdelay\_Resp\_Follow\_Up]

alt EthTSynHardwareTimestampSupport [EthTSynHardwareTimestampSupport == TRUE]

alt Time Source of StbM

[EthTSynHardwareTimestampSupport == FALSE]

[Time Source of StbM != ETH free running counter]

[Time Source of StbM == ETH free running counter]

const StbM\_VirtualLocalTimeType\*, const StbM\_MeasurementType\*)

<span id="page-50-1"></span>**Figure 8: EthTSyn Ingress Timestamping**

alt Message Type [Type == Sync] [Type == Pdelay\_Req] [Type == Pdelay\_Resp]

[Follow\_Up]

[Sync || Pdelay\_Req || Pdelay\_Resp]

alt EthTSynHardwareTimestampSupport [EthTSynHardwareTimestampSupport == TRUE]

[EthTSynHardwareTimestampSupport == FALSE]

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

51 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-51-0"></span>**9.6 Time measurement with Switches**

[Type == Sync || Follow\_Up]:

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

EthTSyn\_MainFunction()

Get Port ingress timestamp T2; Get Port egress timestamp T3 [Type == Sync]:

&& (usedRxMgmtObjectPtr->Ownership == ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]:

usedTxMgmtObject timestamps ready to use

[Type == Sync]:

[== E\_OK]:usedTxMgmtObjectPtr = \*MgmtObjectPtr;

EthIf\_GetTxMgmtObject(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, \*\*MgmtObjectPtr: EthSwt\_MgmtObjectType\*)

> [(\*MgmtInfoPtr->SwitchIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchPortIdx)

usedTxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

**Figure 9: Time Aware Bridge with GTM as Management CPU [Sync/Follow\_Up Tx]**

preciseOriginTimestamp; correctionField = T3-T2; [Type == Follow\_Up]:

EthIf\_Transmit(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, FrameType: Eth\_FrameType, TxConfirmation: boolean, LenByte: uint16, PhysAddrPtr: const uint8\*)

EthTSyn\_TxConfirmation(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType)

EthIf\_SwitchEnableTimeStamping(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfo: EthSwt\_MgmtInfoType\*\*): Std\_ReturnType

EthIf\_SetSwitchMgmtInfo(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfoPtr: EthSwt\_MgmtInfoType\*): Std\_ReturnType

«module» EthTSyn

opt EthIf Tx Switch management info activation [EthIfSwitchManagementSupport == ON]

ref StbM\_GetCurrentTime <Master ETH Sync/Follow\_Up/Pdelay>

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON]

alt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

«module» StbM

opt isGlobalTimeMaster [EthIfSwitchManagementSupport == ON]

Switch-Port specific handling

<span id="page-51-1"></span>**9.6.1 Time Aware Bridge with GTM as Management CPU – Tx**

«module» EthIf

52 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-52-0"></span>**9.6.2 Time Aware Bridge without GTM as Management CPU – Tx**

specific handling

«module» EthIf

[EthIfSwitchManagementSupport == ON] Switch-Port

EthIf\_SwitchEnableTimeStamping(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfo: EthSwt\_MgmtInfoType\*\*): Std\_ReturnType

EthIf\_SetSwitchMgmtInfo(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfoPtr: EthSwt\_MgmtInfoType\*): Std\_ReturnType

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

«module» EthTSyn

opt EthIf Tx Switch management info activation

Type == Sync || Follow\_Up

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

correctionField += (T7-T4); [Type == Follow\_Up]:

[Type == Sync]:

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

> (usedRxMgmtObjectPtr->Ownership == ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]:

[== E\_OK]: sedTxMgmtObjectPtr = \*MgmtObjectPtr;

EthTSyn\_MainFunction()

Get Port egress timestamp T7 [Type == Sync]:

usedTxMgmtObject timestamps ready to use

[(\*MgmtInfoPtr->SwitchIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchPortIdx) &&

usedTxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

EthIf\_GetTxMgmtObject(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, \*\*MgmtObjectPtr: EthSwt\_MgmtObjectType\*)

EthTSyn\_TxConfirmation(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType)

EthIf\_Transmit(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, FrameType: Eth\_FrameType, TxConfirmation: boolean, LenByte: uint16, PhysAddrPtr: const uint8\*)

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON]

53 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-52-1"></span>**Figure 10: Time Aware Bridge without GTM as Management CPU [Sync/Follow\_Up Tx]**

**9.6.3 Time Aware Bridge without GTM as Management CPU – Rx**

«module» EthIf

**Figure 11: Time Aware Bridge without GTM as Management CPU [Sync/Follow\_Up Rx]**

«module» StbM

> Switch-Port specific handling

«module» EthTSyn

opt EthIf Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

[Type == Sync]:

opt EthIf Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

StbM\_BusSetGlobalTime(return: Std\_ReturnType, timeBaseId: StbM\_SynchronizedTimeBaseType, globalTimePtr: const StbM\_TimeStampType\*, userDataPtr: const StbM\_UserDataType\*, localTimePtr: const StbM\_VirtualLocalTimeType\*,

measureDataPtr: const StbM\_MeasurementType\*)

EthTSyn\_MainFunction()

usedRxMgmtObject timestamps ready to use

usedRxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

&& (usedRxMgmtObjectPtr->Ownership == ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]

[(\*MgmtInfoPtr->SwitchIdx == usedRxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedRxMgmtObjectPtr->MgmtInfo.SwitchPortIdx)

Get Port ingress timestamp T4; Get Port egress timestamp T5; [Type == Sync]:

EthIf\_GetRxMgmtObject(return: Std\_ReturnType, CtrlIdx: uint8, DataPtr: Eth\_DataType\*, \*\*MgmtObjectPtr: EthSwt\_MgmtObjectType\*)

[== E\_OK]: usedRxMgmtObjectPtr = \*MgmtObjectPtr

EthTSyn\_RxIndication(CtrlIdx: uint8, FrameType: Eth\_FrameType, IsBroadcast: boolean, PhysAddrPtr: const uint8\*, DataPtr: const uint8\*, LenByte: uint16)

54 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-54-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-54-2) specifies the structure (containers) and the parameters of the Global

Section [10.3](#page-82-0) specifies published information of the Global Time Synchronization over

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[5\].](#page-7-5)

The EthTSyn module shall support the configuration for Time Master, Time Slave

The following sections summarize all configuration parameters of the Global Time Synchronization over Ethernet. The detailed meaning of the parameters is described

The module supports different post-build variants (previously known as post-build

*Module Description* Configuration of the Synchronized Time-base Manager (StbM) module with respect to global time handling on Ethernet.

<span id="page-54-3"></span>selectable configuration sets), but not post-build loadable configuration.

intend to leave section [10.1](#page-54-1) in the specification to guarantee comprehension.

<span id="page-54-0"></span>**10 Configuration specification**

Time Synchronization over Ethernet.

**10.1 How to read this chapter**

<span id="page-54-2"></span>⌋(RS\_TS\_20052, RS\_TS\_20053, RS\_TS\_20054)

*SWS Item* **ECUC\_EthTSyn\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name EthTSyn*

*Post-Build Variant Support* true

EthTSynGlobalTimeDomain 1..\*

**10.2 Containers and configuration parameters**

**[SWS\_EthTSyn\_00051]**⌈

and Time Gateway.

in chapters [7](#page-16-0) and [8.](#page-37-0)

**10.2.1 EthTSyn**

*Included Containers* 

<span id="page-54-1"></span>Ethernet.

55 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

domains and sub-domains.

EthTSynGeneral 1 This container holds the general parameters of the Ethernet-

specific Synchronized Time-base Manager

This represents the existence of a global time domain on Ethernet. The EthTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the EthTSyn exists it is assumed that at least one global time

upperMultiplicity = 1 EthTSynVersionInfoApi:

+parameter

upperMultiplicity = 1 EthTSynDestPhyAddr:

+parameter

+parameter

+parameter

+destination

domain exists.

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthTSynDevErrorDetect: EcucBooleanParamDef

EthTSynMainFunctionPeriod: EcucFloatParamDef

EthTSynMessageCompliance: EcucBooleanParamDef

EthTSynSwitchMgmtRxMessageBufferCount: EcucIntegerParamDef

lowerMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 0 max = INF lowerMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+container

+parameter

+parameter

+reference

+parameter

min = 1 max = 254 defaultValue = 10 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

56 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynGlobalTimeUplinkToTxSwitchResidenceTime: EcucFloatParamDef

> EthTSynEthIfFrameType: EcucReferenceDef

EthTSynMasterSlaveConflictDetection: EcucBooleanParamDef

defaultValue = false

EthTSynGlobalTimeRxToUplinkSwitchResidenceTime: EcucFloatParamDef

AUTOSAR CP R19-11

EcucBooleanParamDef

EcucStringParamDef defaultValue = 01:80:C2:00:00:0E

EthTSynTimeValidationSupport: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

EthIfFrameOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynHardwareTimestampSupport: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1

Destination Physical Hardware Address (MAC-Address) of EthTSyn-gPTP Frames. Input format has to match xx:xx:xx:xx:xx:xx, where x stands for a

<span id="page-56-0"></span>**10.2.2 EthTSynGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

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

<span id="page-56-1"></span>*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Name* EthTSynGlobalTimeRxToUplinkSwitchResidenceTime

true: detection and notification is enabled.

false: detection and notification is disabled.

*Description* This container holds the general parameters of the Ethernet-specific Synchronized Time-base Manager

*Container Name* EthTSynGeneral

*Parent Container* EthTSyn

57 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This parameter is specifying the default value used for the residence time of the Ethernet Switch [Ingress to Uplink].

This value is used by the EthTSyn if the calculation of the residence time

*Pre-compile time* X All Variants

*Description* This parameter is specifying the default value used for the residence time of the Ethernet Switch [Uplink to Egress].

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-57-0"></span>*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the hardware time stamping functionality of the

<span id="page-57-1"></span>*Link time* -- *Post-build time* --

False: Timestamp is retrieved from the StbM

True: Timestamp is retrieved from the Ethernet hardware

This value is used by the EthTSyn if the calculation of the residence time

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* EthTSynGlobalTimeUplinkToTxSwitchResidenceTime

*Value Configuration Class Pre-compile time* X All Variants

*Range* [0 .. 4[ *Default value* 0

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

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

58 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* Schedule period of the main function EthTSyn\_MainFunction.

<span id="page-58-0"></span>*Link time* -- *Post-build time* --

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

Unit: seconds.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Range* 1 .. 254 *Default value* 10 *Post-Build Variant* false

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

59 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This parameter is used to determine the amount of Rx message buffers

*Pre-compile time* X All Variants

true: time validation is enabled.

false: time validation is disabled.

*Description* Activate/Deactivate the version information API (EthTSyn\_GetVersionInfo).

True: version information API activated False: version information API

*Link time* -- *Post-build time* --

<span id="page-59-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches support for time validation on or off.

*Value Configuration Class Pre-compile time* X All Variants

deactivated.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The chosen frame owner determines which frames (in respect to

*Link time* -- *Post-build time* --

ethertype) are received.

*Type* Reference to [ EthIfFrameOwnerConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*SWS Item* **ECUC\_EthTSyn\_00081 :**  *Name* EthTSynTimeValidationSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00015 :**  *Name* EthTSynVersionInfoApi *Parent Container* EthTSynGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00062 :**  *Name* EthTSynEthIfFrameType

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

60 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

This represents the existence of a global time domain on Ethernet. The EthTSyn module can administrate several global time domains at the same

If the EthTSyn exists it is assumed that at least one global time domain

dependency: Only valid if EthTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the

Authentication Code (TMAC). If 0, no message authentication will be used.

time that in itself form a hierarchy of domains and sub-domains.

*Description* Enables/disables time recording for time validation for a specific Time

*Link time* -- *Post-build time* --

referenced Time Base in the StbM.

*Link time* -- *Post-build time* --

*Description* Represents the number of bytes for the used Truncated Message

<span id="page-60-0"></span>**10.2.3 EthTSynGlobalTimeDomain**

*Parent Container* EthTSyn

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Description* 

*SWS Item* **ECUC\_EthTSyn\_00004 :**  *Container Name* EthTSynGlobalTimeDomain

*SWS Item* **ECUC\_EthTSyn\_00082 :**  *Name* EthTSynEnableTimeValidation *Parent Container* EthTSynGlobalTimeDomain

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00005 :**  *Name* EthTSynGlobalTimeDomainId *Parent Container* EthTSynGlobalTimeDomain *Description* The global time domain ID.

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00077 :** 

*Parent Container* EthTSynGlobalTimeDomain

exists.

Domain.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynGlobalTimeSecureTmacLength

**Tags:**

atp.Status=draft

61 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The DataIDList for Follow\_Up message ensures the

identification of data elements due to CRC calculation and message authentication process.

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00013 :** 

*Parent Container* EthTSynGlobalTimeDomain

*Name* EthTSynSynchronizedTimeBaseRef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

EthTSynPortConfig 1..\* Configuration of the EthTSyn-Ports within the

TimeDomain.

*Range* 0 .. 16 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

EthTSynGlobalTimeFollowUpDataIDLis

<sup>t</sup>0..1

62 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

+destination

EthTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

EthTSynGlobalTimeDomainId: EcucIntegerParamDef

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef

> EthTSynPortConfig: EcucParamConfContainerDef

EthTSynGlobalTimeSecureTmacLength: EcucIntegerParamDef

EthTSynEnableTimeValidation: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 16 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 31

+subContainer

+subContainer

+parameter

+parameter

*Container Name* EthTSynGlobalTimeFollowUpDataIDList

<span id="page-62-0"></span>**10.2.4 EthTSynGlobalTimeFollowUpDataIDList**

*SWS Item* **ECUC\_EthTSyn\_00030 :** 

*Parent Container* EthTSynGlobalTimeDomain

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

+reference

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

63 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynGlobalTimeFollowUpDataIDListElemen 16 Element of the DataIDList for Follow\_Up

*Description* The DataIDList for Follow\_Up message ensures the identification of data

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

elements due to CRC calculation and message authentication process.

AUTOSAR CP R19-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

elements due to CRC calculation and message authentication process.

EthTSynGlobalTimeFollowUpDataIDListIndex: EcucIntegerParamDef

EthTSynGlobalTimeFollowUpDataIDListValue: EcucIntegerParamDef

min = 0 max = 15

+parameter

+parameter

<span id="page-63-0"></span>**10.2.5 EthTSynGlobalTimeFollowUpDataIDListElement**

*Parent Container* EthTSynGlobalTimeFollowUpDataIDList

*Container Name* EthTSynGlobalTimeFollowUpDataIDListElement

authentication process.

*SWS Item* **ECUC\_EthTSyn\_00031 :** 

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

Element of the DataIDList for Follow\_Up message ensures the identification of data elements due to CRC calculation and message

lowerMultiplicity = 1 upperMultiplicity = 1

t message ensures the identification of data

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

64 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

of data elements due to CRC calculation and message authentication

of data elements due to CRC calculation and message authentication

*SWS Item* **ECUC\_EthTSyn\_00032 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00033 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00063 :**  *Container Name* EthTSynPortConfig

*Parent Container* EthTSynGlobalTimeDomain

*SWS Item* **ECUC\_EthTSyn\_00034 :** 

*Name* EthTSynFramePrio *Parent Container* EthTSynPortConfig

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

<span id="page-64-0"></span>**10.2.6 EthTSynPortConfig**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* EthTSynGlobalTimeFollowUpDataIDListIndex *Parent Container* EthTSynGlobalTimeFollowUpDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynGlobalTimeFollowUpDataIDListValue *Parent Container* EthTSynGlobalTimeFollowUpDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Configuration of the EthTSyn-Ports within the TimeDomain.

<span id="page-64-1"></span>*Link time* -- *Post-build time* --

process.

*Link time* -- *Post-build time* --

process.

*Description* Index of the DataIDList for Follow\_Up message ensures the identification

*Description* Value of the DataIDList for Follow\_Up message ensures the identification

65 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This optional parameter, if present, indicates the priority of outgoing

*Pre-compile time* X All Variants

EthTSyn messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are sent

Follow\_Up messages compared to a message before with the same PDU.

time for received Timesync messages compared to a message before with the same PDU. If PDUs are received more often in between than this

without a priority and VLAN field.

*Link time* -- *Post-build time* --

<span id="page-65-1"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of a TX debounce time for Sync and

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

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

*Name* EthTSynGlobalTimeDebounceTime

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

Unit: seconds

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-65-0"></span>*Link time* -- *Post-build time* --

**Tags:**

*Link time* -- *Post-build time* --

*Description* This parameter represents the configuration of a minimum message gap

parameter allows, they shall be ignored.

*Post-Build Variant* 

*Class* 

*Type* EcucIntegerParamDef

66 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This represents the reference to the Ethernet interface taken to fetch the

*Description* In an AVB-Bridge config, this reference is used to assign the EthTSyn-Port

*Pre-compile time* X All Variants

global time information.

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ EthIfController ]

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynSwitchManagementEthSwitchPortRef

*Type* Symbolic name reference to [ EthSwtPort ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

to an Ethernet Switch-Port.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthTSynPdelayConfig 1 Configuration of cyclic propagation delay measurement. EthTSynPortRole 1 Specifying the Role of the EthTSyn-Port (Master or Slave).

*Parent Container* EthTSynPortConfig

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00066 :** 

*Parent Container* EthTSynPortConfig

67 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

68 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP R19-11

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimeMinMsgGap: EcucFloatParamDef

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

<span id="page-68-0"></span>**10.2.7 EthTSynPortRole**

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

min = 0 max = 255

*SWS Item* **ECUC\_EthTSyn\_00068 :**  *Container Name* EthTSynPdelayConfig *Parent Container* EthTSynPortConfig

<span id="page-68-1"></span>**10.2.8 EthTSynPdelayConfig**

*Pre-compile time* X All Variants

*Choice container Name* EthTSynPortRole *Parent Container* EthTSynPortConfig

69 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* Configuration of cyclic propagation delay measurement.

AUTOSAR CP R19-11

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

*Pre-compile time* X All Variants

*Description* This parameter allows disabling Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up

transmission, if no Pdelay\_Req messages are expected. FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is disabled.

TRUE: Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is enabled.

<span id="page-69-2"></span>*Link time* -- *Post-build time* --

*Post-Build Variant* 

*Class* 

*Multiplicity* true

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

<span id="page-69-1"></span>*Link time* -- *Post-build time* --

*Name* EthTSynGlobalTimePdelayRespEnable

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-69-0"></span>*Link time* -- *Post-build time* --

*Description* If cyclic propagation delay measurement is enabled, this parameter

measured propagation delay is available.

represents the default value of the propagation delay until the first actually

If cyclic propagation delay measurement is disabled, this parameter

replaces a measured propagation delay by a fixed value.

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* [0 .. INF[

*Range* [0 .. 4] *Default value* 0 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

70 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This represents configuration of the TX period for Pdelay\_Req messages.

A value of 0 disables the cyclic Pdelay measurement.

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Range* ]0 .. INF[ *Default value* 1E-5 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Range* [0 .. 4] *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-70-0"></span>**10.2.9 EthTSynGlobalTimeMaster**

*Parent Container* EthTSynPortRole

*SWS Item* **ECUC\_EthTSyn\_00008 :**  *Container Name* EthTSynGlobalTimeMaster

*Scope / Dependency* scope: local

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

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Threshold for calculated Pdelay. If a measured Pdelay exceeds

*Link time* -- *Post-build time* --

*Description* Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a

A value of 0 deactivates this timeout observation.

EthTSynPdelayLatencyThreshold, this value is discarded.

Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been

71 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

not exist on the configured ECU.

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may

transmission takes place, after an immediate transmission before. Unit:

CRC is not supported.

CRC is supported.

*Pre-compile time* X All Variants

<span id="page-71-0"></span>*Link time* -- *Post-build time* --

*Description* Defines the time where the 1st regular cycle time based message

*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether or not CRC is supported.

*Link time* -- *Post-build time* --

*Description* This represents configuration of the TX period. Unit: seconds

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRC\_NOT\_SUPPORTED This represents a configuration where

*Pre-compile time* X All Variants

CRC\_SUPPORTED This represents a configuration where

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*SWS Item* **ECUC\_EthTSyn\_00047 :**  *Name* EthTSynCyclicMsgResumeTime *Parent Container* EthTSynGlobalTimeMaster

*Type* EcucFloatParamDef

seconds

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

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

*Type* EcucFloatParamDef

*Name* EthTSynGlobalTimeTxCrcSecured

72 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter()

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

Follow\_Up TLV OFS Sub-TLV is used.

Follow\_Up TLV OFS Sub-TLV is not used.

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

<span id="page-72-0"></span>within EthTSyn\_MainFunction().

*Link time* -- *Post-build time* --

OFS Sub-TLV is used or not.

*Link time* -- *Post-build time* --

Status Sub-TLV is used or not.

*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

Follow\_Up TLV Status Sub-TLV is used.

Follow\_Up TLV Status Sub-TLV is not used.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_EthTSyn\_00046 :**  *Name* EthTSynImmediateTimeSync *Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00038 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00036 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00035 :** 

*Name* EthTSynTLVFollowUpTimeSubTLV

*Name* EthTSynTLVFollowUpStatusSubTLV

*Name* EthTSynTLVFollowUpOFSSubTLV

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

73 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

calculate the TMAC.

calculate any TMAC.

Follow\_Up TLV UserData Sub-TLV is used.

Follow\_Up TLV UserData Sub-TLV is not used.

TMAC\_NOT\_CALCULATED The Timesync module shall not

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

Follow\_Up TLV Time Sub-TLV is used.

Follow\_Up TLV Time Sub-TLV is not used.

Time Sub-TLV is used or not.

*Link time* -- *Post-build time* --

UserData Sub-TLV is used or not.

*Link time* -- *Post-build time* --

*Description* This parameter controls whether or not TMAC calculation shall be supported.

*Range* TMAC\_CALCULATED The Timesync module shall

*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynTLVFollowUpUserDataSubTLV

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00037 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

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

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00079 :**  *Name* EthTSynTxTmacCalculated *Parent Container* EthTSynGlobalTimeMaster

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

atp.Status=draft

*Scope / Dependency* scope: local

74 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Pre-compile time* X All Variants

This container collects definitions which parts of the Follow\_Up message elements shall be used for CRC

*Included Containers* 

EthTSynCrcTimeFlagsTxSecure

<sup>d</sup>0..1

*Container Name Multiplicity Scope / Dependency* 

calculation.

75 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EcucBooleanParamDef EthTSynTLVFollowUpOFSSubTLV:

+parameter

+parameter

EthTSynGlobalTimeTxPeriod: EcucFloatParamDef

EthTSynTLVFollowUpUserDataSubTLV:

EthTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

EthTSynCrcTimeFlagsTxSecured: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynImmediateTimeSync:

EthTSynTxTmacCalculated: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-75-0"></span>**10.2.10 EthTSynCrcTimeFlagsTxSecured**

*Container Name* EthTSynCrcTimeFlagsTxSecured

*SWS Item* **ECUC\_EthTSyn\_00057 :** 

+parameter

EthTSynTLVFollowUpTimeSubTLV: EcucBooleanParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+subContainer

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

76 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP R19-11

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

*Description* This container collects definitions which parts of the Follow\_Up message elements shall be used for CRC calculation.

*Pre-compile time* X All Variants

*Description* correctionField from the Follow\_Up Message Header shall be included in

*Description* domainNumber from the Follow\_Up Message Header shall be included in

*Description* messageLength from the Follow\_Up Message Header shall be included in

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* EthTSynGlobalTimeMaster

*SWS Item* **ECUC\_EthTSyn\_00042 :**  *Name* EthTSynCrcCorrectionField *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00041 :**  *Name* EthTSynCrcDomainNumber *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00040 :**  *Name* EthTSynCrcMessageLength *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00045 :** 

*Name* EthTSynCrcPreciseOriginTimestamp *Parent Container* EthTSynCrcTimeFlagsTxSecured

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

77 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Post-Build Variant* 

*Multiplicity* true

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-77-0"></span>**10.2.11 EthTSynGlobalTimeSlave**

*Parent Container* EthTSynPortRole

*SWS Item* **ECUC\_EthTSyn\_00009 :**  *Container Name* EthTSynGlobalTimeSlave

time slave.

*Multiplicity Configuration Pre-compile time* X All Variants

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00044 :**  *Name* EthTSynCrcSequenceId

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00043 :**  *Name* EthTSynCrcSourcePortIdentity *Parent Container* EthTSynCrcTimeFlagsTxSecured

*Type* EcucBooleanParamDef

*Parent Container* EthTSynCrcTimeFlagsTxSecured

78 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Configuration of a time slave. Each global time domain is required to have at least one time slave. The configured ECU may or may not represent a

*Class Link time* --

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

*SWS Item* **ECUC\_EthTSyn\_00007 :** 

*Parent Container* EthTSynGlobalTimeSlave

*Type* EcucFloatParamDef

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

*SWS Item* **ECUC\_EthTSyn\_00080 :**  *Name* EthTSynRxTmacValidated

*Post-build time* --

*Description* Timeout value of the Follow\_Up message (of the subsequent Sync

A value of 0 deactivates this timeout observation.

79 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

validate the TMAC.

the TMAC.

This container collects definitions which parts of the Follow\_Up message elements shall be included in CRC

*Parent Container* EthTSynGlobalTimeSlave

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

80 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

<span id="page-80-0"></span>**10.2.12 EthTSynCrcFlagsRxValidated**

*SWS Item* **ECUC\_EthTSyn\_00050 :**  *Container Name* EthTSynCrcFlagsRxValidated *Parent Container* EthTSynGlobalTimeSlave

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

81 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* This container collects definitions which parts of the Follow\_Up message elements shall be included in CRC validation.

*Pre-compile time* X All Variants

AUTOSAR CP R19-11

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

82 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* preciseOriginTimestamp from the Follow\_Up Message Field shall be

included in CRC calculation.

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-82-0"></span>**10.3 Published Information**

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00055 :**  *Name* EthTSynCrcSequenceId *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00054 :**  *Name* EthTSynCrcSourcePortIdentity *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*Description* sequenceId from the Follow\_Up Message Header shall be included in

*Description* sourcePortIdentity from the Follow\_Up Message Header shall be included

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

in CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

83 of 83 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -