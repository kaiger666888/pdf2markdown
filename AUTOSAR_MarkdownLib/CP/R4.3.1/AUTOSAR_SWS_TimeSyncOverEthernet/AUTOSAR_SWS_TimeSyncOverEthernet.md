Synchronization over Ethernet

 Clarification of handling of unexpected Sub-TLVs Clarification for configuration

Clarification of handling FUP

Resident time compensation for

 AUTOSAR specific TLV added Interface to StbM and EthIf reworked (incl. support for immediate Timesync message

 Various enhancements and corrections (e.g. postbuild

changed to return "void"

<Bus>TSyn\_SetTransmissionMode

 Call of StbM\_BusSetGlobalTime() added - sequence diagrams

'const' added to input arguments

parameter

messages

switches added

transmission)

configuration)

corrected

Initial Release

passed by pointer

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 676

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

1 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

2 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

8 [API specification................................................................................................](#page-60-0) 61

9 Sequence diagrams [..........................................................................................](#page-69-0) 70

10 [Configuration specification.............................................................................](#page-75-0) 76

10.1 How to read this chapter [..........................................................................](#page-75-1) 76 10.2 [Containers and configuration parameters](#page-75-2) ................................................ 76 10.2.1 [EthTSyn.............................................................................................](#page-75-3) 76 10.2.2 EthTSynGeneral [................................................................................](#page-78-0) 79 10.2.3 EthTSynGlobalTimeDomain [..............................................................](#page-81-0) 82 10.2.4 [EthTSynGlobalTimeFollowUpDataIDList...........................................](#page-83-0) 84 10.2.5 [EthTSynGlobalTimeFollowUpDataIDListElement..............................](#page-84-0) 85 10.2.6 [EthTSynPortConfig............................................................................](#page-85-0) 86 10.2.7 [EthTSynPortRole...............................................................................](#page-89-0) 90 10.2.8 [EthTSynPdelayConfig........................................................................](#page-89-1) 90 10.2.9 [EthTSynGlobalTimeMaster................................................................](#page-91-0) 92 10.2.10 [EthTSynCrcTimeFlagsTxSecured](#page-96-0) ..................................................... 97 10.2.11 [EthTSynGlobalTimeSlave..................................................................](#page-98-0) 99 10.2.12 EthTSynCrcFlagsRxValidated [.........................................................](#page-100-0) 101 10.3 [Published Information.............................................................................](#page-102-0) 103

9.1 EthIf\_EnableEgressTimeStamp [..................................................................](#page-69-1) 70 9.2 Time Master Sync/Follow\_Up and Pdelay – [Tx......................................](#page-70-0) 71 9.3 Time Slave Sync/Follow\_Up and Pdelay – Rx [.......................................](#page-71-0) 72 9.4 Time measurement with Switches [...............................................................](#page-72-0) 73 9.4.1 [Time Aware Bridge with GTM as Management CPU –](#page-72-1) Tx .................... 73 9.4.2 [Time Aware Bridge without GTM as Management CPU –](#page-73-0) Tx ............... 74 9.4.3 [Time Aware Bridge without GTM as Management CPU –](#page-74-0) Rx............... 75

8.1 [API...............................................................................................................](#page-60-1) 61 8.1.1 Imported types [......................................................................................](#page-60-2) 61 8.1.2 [Type definitions.....................................................................................](#page-60-3) 61 8.1.3 Function definitions [...............................................................................](#page-61-0) 62 8.1.4 Call-back notifications [...........................................................................](#page-62-0) 63 8.1.5 [Scheduled functions..............................................................................](#page-67-0) 68 8.1.6 Expected Interfaces [..............................................................................](#page-67-1) 68

4 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

Applications in Bridged Local Area Networks).

seen as a profile (or subset) for using IEEE1588.

restrictions.

of the following items:

at a service facility.

operation are not required.

to dynamic network topology.

The EthTSyn module handles the distribution of time information over Ethernet.

The Ethernet mechanism is based on existing PTP (Precision Time Protocol) mechanisms that are described in standards like IEEE1588 (IEEE Standard for a Precision Clock Synchronization Protocol for Networked Measurement and Control Systems) and IEEE802.1AS (Timing and Synchronization for Time-Sensitive

IEEE802.1AS, also known as gPTP (generalized Precision Time Protocol), can be

However, neither IEEE1588 nor IEEE802.1AS have been developed considering automotive requirements. Therefore, the Time Synchronization over Ethernet uses the current mechanisms as defined in IEEE802.1AS with specific extensions and/or

Automotive Ethernet networks deviate from commercial Ethernet networks in terms

 The network is static, i.e. components like ECUs, switches and characteristics like cable length, don't change during "operation" or even after switching off and switching on the vehicle. Components of course may be unavailable (due to failure situations or by purpose) but mostly only change when the vehicle is

Therefore, dynamic mechanisms like determining the Global Time Master (denoted as grandmaster in IEEE802.1AS) by the best master clock algorithm (BMCA) during

It is also possible to omit the cyclic measurement of link delays on Ethernet links due to the static nature of the automotive network and restrict mechanisms that belonging

Role and functions of ECUs is known and defined a priori

5 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

6 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Figure 1: Clustering of Timesync modules**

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

Synchronized Time Base related terms refer to the corresponding chapter in [\[5\].](#page-7-3)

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

7 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_Ethernet.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[7] Specification of the Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf

[8] Specification of Default Error Tracer

AUTOSAR\_SWS\_CRCLibrary.pdf

[11] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

<span id="page-7-4"></span>[12] IEEE Standard 802.1AS™- 30 of March 2011

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[9] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager.pdf

<span id="page-7-5"></span>[10] AUTOSAR Specification of CRC Routines

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

[3] Requirements on Synchronized Time-Base Manager AUTOSAR\_SRS\_SynchronizedTimeBaseManager.pdf

[4] Requirements on Ethernet Support in AUTOSAR

<span id="page-7-3"></span>[5] General Specification of Basic Software Modules

[6] Specification of Synchronized Time-Base Manager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

<span id="page-7-1"></span>**3.1 Input documents**

8 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

[13] IEEE 802.1Q-2011 - IEEE Standard for Local and metropolitan area networks - Media Access Control (MAC) Bridges and Virtual Bridged Local Area Networks

AUTOSAR provides a General Specification on Basic Software (SWS BSW General

Thus, the General Specification on Basic Software (SWS BSW General) shall be

considered additionally and as required specification for EthTSyn.

<span id="page-8-0"></span>**3.3 Related specification**

[\[5\]\)](#page-7-3) which is also valid for EthTSyn.

9 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

the transmission of Sync.

**4.2 Applicability to car domains**

the ECU is connected.

1. No support of BMCA protocol, like specified in [\[12\].](#page-7-4)

which is optional and not considered by this specification. 5. Because of [\(4\)](#page-9-3), EthTSyn will not maintain the Ethernet HW clock.

<span id="page-9-2"></span>as defined in["\[12\],](#page-7-4) ANNEX B.1.2 Time measurement granularity".

2. No support of Announce and Signaling messages, like specified in [\[12\].](#page-7-4) 3. The reception of a Pdelay\_Req is not taken as a pre-condition to start with

6. While IEEE 802.1AS states, that IEEE 802.1AS message shall not have a VLAN tag nor a priority tag, EthTSyn would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved multicast address using the range of 01:80:C2:00:00:00 .. 0F.

Time Master and Time Slave shall work with a Time Base reference clock accuracy

Systems requiring a common Time Base to ECUs independent to which bus system

<span id="page-9-3"></span>4. The Rate Correction will be performed by the StbM, which does not require the Pdelay mechanism. For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by EthTSyn itself,

<span id="page-9-1"></span>**4.1 Limitations**

10 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

 StbM – Get and set the current time value EthIf – Receiving and transmitting messages BswM – Coordination of network access DET – Reporting of development errors

The Global Time Synchronization over Ethernet (EthTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the Ethernet Interface (EthIf), the

Basic Software Mode Manager (BswM) and the Default Error Tracer (DET).

11 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

«module» EthTSyn

12 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

«generic\_interface» ProvideTxBuffer

+EthIf

EthIf\_GetCurrentTime

EthIf\_EnableEgressTimeStamp

EthIf\_GetEgressTimeStamp

EthIf\_GetIngressTimeStamp

EthIf\_Transmit

StbM\_GetCurrentTime

StbM\_GetCurrentTimeRaw

«optional»

«optional»

«optional»

StbM\_GetCurrentTimeDiff

StbM\_BusSetGlobalTime

Det\_ReportError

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

Crc\_CalculateCRC8H2F

EthIf\_SetSwitchMgmtInfo

AUTOSAR CP Release 4.3.1

EthTSyn\_GetVersionInfo

EthTSyn\_SwitchEgressTimeStampIndication

EthTSyn\_Init

EthTSyn\_MainFunction

EthTSyn\_RxIndication

EthTSyn\_SetTransmissionMode

EthTSyn\_TrcvLinkStateChg

EthTSyn\_TxConfirmation

EthTSyn\_Types

EthTSyn\_SwitchMgmtInfoIndication

EthTSyn\_SwitchIngressTimeStampIndication

StbM\_GetOffset

Det\_ReportRuntimeError

StbM\_GetTimeBaseUpdateCounter

StbM\_GetTimeBaseStatus

EthIf\_SwitchEnableTimeStamping

«optional»

«realize»

«realize»

«realize»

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

«optional»

<span id="page-12-0"></span>**Figure 2: Module dependencies of the EthTSyn module**

<span id="page-12-1"></span>**5.1 File structure**

**5.1.1 Code file structure**

**5.1.2 Header file structure**

**[SWS\_EthTSyn\_00001]**⌈

⌋(SRS\_BSW\_00301, SRS\_BSW\_00456)

defined below.

over Ethernet.

<span id="page-12-2"></span>[\[5\].](#page-7-3)

13 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

Besides the files defined in section 5.1.7 "Header file structure" of the SWS BSW General [\[5\],](#page-7-3) the Global Time Synchronization over Ethernet needs to include the files

The following picture shows the include hierarchy of the Global Time Synchronization

The implementation header files shall include *ComStack\_Types.h*.

14 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Figure 3: File structure of EthTSyn**

SWS\_EthTSyn\_00006, SWS\_EthTSyn\_00008

SWS\_EthTSyn\_00029, SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00041, SWS\_EthTSyn\_00172, SWS\_EthTSyn\_00174, SWS\_EthTSyn\_00175, SWS\_EthTSyn\_00177, SWS\_EthTSyn\_00178

SWS\_EthTSyn\_00007, SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00041, SWS\_EthTSyn\_00152, SWS\_EthTSyn\_00172, SWS\_EthTSyn\_00174, SWS\_EthTSyn\_00175, SWS\_EthTSyn\_00177,

SWS\_EthTSyn\_00030, SWS\_EthTSyn\_00144

SWS\_EthTSyn\_00016, SWS\_EthTSyn\_00050, SWS\_EthTSyn\_00130, SWS\_EthTSyn\_00131, SWS\_EthTSyn\_00132, SWS\_EthTSyn\_00133, SWS\_EthTSyn\_00134, SWS\_EthTSyn\_00135, SWS\_EthTSyn\_00136, SWS\_EthTSyn\_00137, SWS\_EthTSyn\_00139, SWS\_EthTSyn\_00165

SWS\_EthTSyn\_00002, SWS\_EthTSyn\_00003, SWS\_EthTSyn\_00004, SWS\_EthTSyn\_00005, SWS\_EthTSyn\_00010, SWS\_EthTSyn\_00011, SWS\_EthTSyn\_00012, SWS\_EthTSyn\_00013, SWS\_EthTSyn\_00014, SWS\_EthTSyn\_00016, SWS\_EthTSyn\_00017, SWS\_EthTSyn\_00018, SWS\_EthTSyn\_00019, SWS\_EthTSyn\_00020, SWS\_EthTSyn\_00021, SWS\_EthTSyn\_00022, SWS\_EthTSyn\_00023, SWS\_EthTSyn\_00024, SWS\_EthTSyn\_00025, SWS\_EthTSyn\_00028, SWS\_EthTSyn\_00031, SWS\_EthTSyn\_00032, SWS\_EthTSyn\_00033, SWS\_EthTSyn\_00034, SWS\_EthTSyn\_00035, SWS\_EthTSyn\_00036, SWS\_EthTSyn\_00039, SWS\_EthTSyn\_00040, SWS\_EthTSyn\_00042, SWS\_EthTSyn\_00043, SWS\_EthTSyn\_00044, SWS\_EthTSyn\_00045, SWS\_EthTSyn\_00047, SWS\_EthTSyn\_00049, SWS\_EthTSyn\_00050, SWS\_EthTSyn\_00052, SWS\_EthTSyn\_00053, SWS\_EthTSyn\_00054, SWS\_EthTSyn\_00055, SWS\_EthTSyn\_00056, SWS\_EthTSyn\_00057, SWS\_EthTSyn\_00058,

SWS\_EthTSyn\_00001

SWS\_EthTSyn\_00178

SWS\_EthTSyn\_00001

<span id="page-14-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software Module

function

information

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00456 - A Header file shall be

SRS\_StbM\_20047 The Ethernet Timesync

SRS\_StbM\_20048 The Ethernet Timesync

shall be able to initialize variables and hardware in a separate initialization

Software Modules shall only import the necessary

Software Modules shall check passed API parameters for validity

development errors

defined in order to harmonize BSW Modules

module shall trigger Time Base Synchronization

module shall support IEEE

802.1AS as well as AUTOSAR extensions

notifications

transmission

**Requirement Description Satisfied by**

15 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

SWS\_EthTSyn\_91002

SWS\_EthTSyn\_00164

SWS\_EthTSyn\_00150

SWS\_EthTSyn\_91002

SRS\_StbM\_20051 The Ethernet Timesync

SRS\_StbM\_20052 The Ethernet Timesync

SRS\_StbM\_20058 The Ethernet Timesync

SRS\_StbM\_20059 The Ethernet Timesync

SRS\_StbM\_20061 The Ethernet Timesync

Time Bases

module shall detect and

synchronization protocol /

configuration shall allow the EthTSyn to support different roles for a Time Base

module shall provide the precision of Synchronized

module shall access all communication ports belonging to Time Synchronization

module shall support means

to protect the Time Synchronization protocol

handle errors in

communication

SWS\_EthTSyn\_00059, SWS\_EthTSyn\_00060, SWS\_EthTSyn\_00061, SWS\_EthTSyn\_00062, SWS\_EthTSyn\_00063, SWS\_EthTSyn\_00064, SWS\_EthTSyn\_00065, SWS\_EthTSyn\_00066, SWS\_EthTSyn\_00067, SWS\_EthTSyn\_00068, SWS\_EthTSyn\_00069, SWS\_EthTSyn\_00070, SWS\_EthTSyn\_00071, SWS\_EthTSyn\_00072, SWS\_EthTSyn\_00075, SWS\_EthTSyn\_00077, SWS\_EthTSyn\_00079, SWS\_EthTSyn\_00086, SWS\_EthTSyn\_00122, SWS\_EthTSyn\_00123, SWS\_EthTSyn\_00124, SWS\_EthTSyn\_00126, SWS\_EthTSyn\_00127, SWS\_EthTSyn\_00128, SWS\_EthTSyn\_00141, SWS\_EthTSyn\_00142, SWS\_EthTSyn\_00148, SWS\_EthTSyn\_00149, SWS\_EthTSyn\_00154, SWS\_EthTSyn\_00159, SWS\_EthTSyn\_00160, SWS\_EthTSyn\_00161, SWS\_EthTSyn\_00162, SWS\_EthTSyn\_00163, SWS\_EthTSyn\_00164, SWS\_EthTSyn\_00166, SWS\_EthTSyn\_00167, SWS\_EthTSyn\_00168, SWS\_EthTSyn\_00169, SWS\_EthTSyn\_00170, SWS\_EthTSyn\_00171, SWS\_EthTSyn\_00179, SWS\_EthTSyn\_00180, SWS\_EthTSyn\_00181, SWS\_EthTSyn\_91000, SWS\_EthTSyn\_91001,

SWS\_EthTSyn\_00004, SWS\_EthTSyn\_00019, SWS\_EthTSyn\_00020, SWS\_EthTSyn\_00021, SWS\_EthTSyn\_00022, SWS\_EthTSyn\_00025, SWS\_EthTSyn\_00029, SWS\_EthTSyn\_00129, SWS\_EthTSyn\_00145, SWS\_EthTSyn\_00146,

SWS\_EthTSyn\_00051, SWS\_EthTSyn\_00064, SWS\_EthTSyn\_00094, SWS\_EthTSyn\_00156

SWS\_EthTSyn\_00031, SWS\_EthTSyn\_00047, SWS\_EthTSyn\_00053, SWS\_EthTSyn\_00054, SWS\_EthTSyn\_00055, SWS\_EthTSyn\_00056, SWS\_EthTSyn\_00057, SWS\_EthTSyn\_00058, SWS\_EthTSyn\_00059, SWS\_EthTSyn\_00060, SWS\_EthTSyn\_00166, SWS\_EthTSyn\_00167, SWS\_EthTSyn\_00168, SWS\_EthTSyn\_00169, SWS\_EthTSyn\_00170, SWS\_EthTSyn\_00171, SWS\_EthTSyn\_91000, SWS\_EthTSyn\_91001,

SWS\_EthTSyn\_00062, SWS\_EthTSyn\_00063, SWS\_EthTSyn\_00065, SWS\_EthTSyn\_00066, SWS\_EthTSyn\_00067, SWS\_EthTSyn\_00068, SWS\_EthTSyn\_00069, SWS\_EthTSyn\_00070, SWS\_EthTSyn\_00071, SWS\_EthTSyn\_00072, SWS\_EthTSyn\_00074, SWS\_EthTSyn\_00075, SWS\_EthTSyn\_00076, SWS\_EthTSyn\_00077, SWS\_EthTSyn\_00078, SWS\_EthTSyn\_00079,

16 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

SWS\_EthTSyn\_00185

SRS\_StbM\_20062 The Ethernet Timesync

SRS\_StbM\_20063 The Ethernet Timesync

SRS\_StbM\_20066 The Ethernet Timesync

Time Bases

802.1AS Pdelay

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset

module shall support a static (pre)configuration of IEEE

measurement and synchronization protocol SWS\_EthTSyn\_00080, SWS\_EthTSyn\_00081, SWS\_EthTSyn\_00082, SWS\_EthTSyn\_00084, SWS\_EthTSyn\_00085, SWS\_EthTSyn\_00086, SWS\_EthTSyn\_00087, SWS\_EthTSyn\_00088, SWS\_EthTSyn\_00089, SWS\_EthTSyn\_00091, SWS\_EthTSyn\_00092, SWS\_EthTSyn\_00093, SWS\_EthTSyn\_00096, SWS\_EthTSyn\_00097, SWS\_EthTSyn\_00098, SWS\_EthTSyn\_00099, SWS\_EthTSyn\_00100, SWS\_EthTSyn\_00101, SWS\_EthTSyn\_00102, SWS\_EthTSyn\_00103, SWS\_EthTSyn\_00104, SWS\_EthTSyn\_00105, SWS\_EthTSyn\_00106, SWS\_EthTSyn\_00107, SWS\_EthTSyn\_00108, SWS\_EthTSyn\_00109, SWS\_EthTSyn\_00111, SWS\_EthTSyn\_00112, SWS\_EthTSyn\_00113, SWS\_EthTSyn\_00114, SWS\_EthTSyn\_00115, SWS\_EthTSyn\_00116, SWS\_EthTSyn\_00117, SWS\_EthTSyn\_00118, SWS\_EthTSyn\_00119, SWS\_EthTSyn\_00120, SWS\_EthTSyn\_00153, SWS\_EthTSyn\_00157, SWS\_EthTSyn\_00181, SWS\_EthTSyn\_00182, SWS\_EthTSyn\_00183, SWS\_EthTSyn\_00184,

SWS\_EthTSyn\_00062, SWS\_EthTSyn\_00063, SWS\_EthTSyn\_00065, SWS\_EthTSyn\_00066, SWS\_EthTSyn\_00067, SWS\_EthTSyn\_00068, SWS\_EthTSyn\_00069, SWS\_EthTSyn\_00070, SWS\_EthTSyn\_00071, SWS\_EthTSyn\_00072, SWS\_EthTSyn\_00074, SWS\_EthTSyn\_00075, SWS\_EthTSyn\_00076, SWS\_EthTSyn\_00077, SWS\_EthTSyn\_00078, SWS\_EthTSyn\_00079, SWS\_EthTSyn\_00080, SWS\_EthTSyn\_00081, SWS\_EthTSyn\_00082, SWS\_EthTSyn\_00084, SWS\_EthTSyn\_00085, SWS\_EthTSyn\_00086, SWS\_EthTSyn\_00087, SWS\_EthTSyn\_00088, SWS\_EthTSyn\_00089, SWS\_EthTSyn\_00092, SWS\_EthTSyn\_00103, SWS\_EthTSyn\_00104, SWS\_EthTSyn\_00106, SWS\_EthTSyn\_00118, SWS\_EthTSyn\_00119, SWS\_EthTSyn\_00120, SWS\_EthTSyn\_00153, SWS\_EthTSyn\_00181

SWS\_EthTSyn\_00092, SWS\_EthTSyn\_00095, SWS\_EthTSyn\_00103, SWS\_EthTSyn\_00104, SWS\_EthTSyn\_00106, SWS\_EthTSyn\_00110, SWS\_EthTSyn\_00117, SWS\_EthTSyn\_00118, SWS\_EthTSyn\_00119, SWS\_EthTSyn\_00120

SWS\_EthTSyn\_00003, SWS\_EthTSyn\_00011, SWS\_EthTSyn\_00012, SWS\_EthTSyn\_00140, SWS\_EthTSyn\_00141, SWS\_EthTSyn\_00142, SWS\_EthTSyn\_00143, SWS\_EthTSyn\_00149

17 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

This chapter defines the behavior of the module EthTSyn, responsible for the Time Synchronization over Ethernet. The API of the module is defined in chapter [8,](#page-60-0) while

The module EthTSyn is responsible to ensure the collection and distribution of synchronized time information across the Ethernet network. It interacts with the StbM

IEEE802.1AS [\[12\]](#page-7-4) specifies default configuration values like the MAC destination address or Ethernet frame type. The EthTSyn shall use these default configuration

All messages belonging to the IEEE Rapid Spanning Tree Protocol (PortAnnounceReceive, PortAnnounceInformation, PortRoleSelection, PortAnnounceTransmit) shall be ignored on the receiver side and shall be prohibited on the sender side. Therefore, Time Master and Time Slave shall start

If the parameter EthTSynFramePrio (**[ECUC\\_EthTSyn\\_00034 :](#page-85-1)** ) exists, the EthTSynGlobalTimeEthIfRef (**[ECUC\\_EthTSyn\\_00065 :](#page-86-0)** ) shall refer to a Virtual

Time Slave and Time Master shall use the EthTSynFramePrio (**[ECUC\\_EthTSyn\\_00034 :](#page-85-1)** ) value as priority parameter when calling

If EthTSynFramePrio (**[ECUC\\_EthTSyn\\_00034 :](#page-85-1)** ) does not exist, a frame format

their protocol state machines without Announce message recognition.

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>the configuration is defined in chapter [10.](#page-75-0)

and provides all Ethernet specific functions to the StbM.

values if not otherwise specified within this document.

**7.1 Overview**

**[SWS\_EthTSyn\_00002]**⌈

**[SWS\_EthTSyn\_00005]**⌈

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

<span id="page-17-2"></span>⌋(SRS\_StbM\_20048)

**7.2 Initialization**

**[SWS\_EthTSyn\_00148]**⌈

**[SWS\_EthTSyn\_00162]**⌈

**[SWS\_EthTSyn\_00163]**⌈

EthIf\_ProvideTxBuffer().

Ethernet Controller representing a VLAN.

without priority and VLAN tags shall be used.

18 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The Global Time Synchronization over Ethernet is initialized via EthTSyn\_Init(). Except for EthTSyn\_GetVersionInfo() and EthTSyn\_Init(), the API

functions of the EthTSyn module may only be called when the module has been

A call to EthTSyn\_Init() initializes all internal variables and sets the EthTSyn

When DET reporting is enabled (refer EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** )), the EthTSyn module shall call Det\_ReportError() with the error code ETHTSYN\_E\_UNINIT when any API other than EthTSyn\_GetVersionInfo() or EthTSyn\_Init() is called in uninitialized state.⌋

When EthTSyn\_Init() is called in initialized state, the EthTSyn module shall re-

When EthTSyn\_Init() is called in initialized state, the EthTSyn module shall set

If EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-86-1)** ) is set to 0,

If EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-86-1)** ) is greater than 0, EthTSyn shall always consider debouncing for all Timesync PDUs (Sync, Follow\_Up, Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up) as

EthTSynGlobalTimeDebounceTime (**[ECUC\\_EthTSyn\\_00048 :](#page-86-1)** ) represents the reload value of a debounceCounter that will be reloaded at that point in time, where a Timesync PDU has been sent and that will be decremented on each

EthTSyn\_MainFunction() call if no Timesync PDU is transmitted.

properly initialized.

⌋(SRS\_BSW\_00101)

(SRS\_BSW\_00337)

⌋(SRS\_BSW\_00101)

<span id="page-18-0"></span>⌋(SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00006]**⌈

**[SWS\_EthTSyn\_00007]**⌈

**[SWS\_EthTSyn\_00008]**⌈

**[SWS\_EthTSyn\_00010]**⌈

**7.3 Debounce Time**

**[SWS\_EthTSyn\_00130]**⌈

**[SWS\_EthTSyn\_00131]**⌈

**[SWS\_EthTSyn\_00132]**⌈

⌋(SRS\_StbM\_20047)

**[SWS\_EthTSyn\_00133]**⌈

⌋(SRS\_StbM\_20047)

described below. ⌋(SRS\_StbM\_20047)

initialize its internal variables.

each port-specific Pdelay value to 0.

EthTSyn shall ignore any debouncing.

module to the initialized state.

19 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

A new Timesync PDU shall only be sent, if the corresponding debounceCounter

either static Pdelay values (EthTSynGlobalTimePropagationDelay

or runtime-based values calculated by Pdelay\_Req, Pdelay\_Resp,

depending on configuration of EthTSynGlobalTimeTxPdelayReqPeriod

If EthTSynGlobalTimeTxPdelayReqPeriod is not equal to 0 and if the Pdelay latency calculation result exceeds EthTSynPdelayLatencyThreshold, the

A Pdelay\_Resp timeout or incomplete Pdelay protocol shall stop the latency calculation algorithm. In such cases, the device shall use the latest successful

**Note:** A timeout is detected, when sending the next subsequent Pdelay\_Req before receiving the Pdelay\_Resp resp. Pdelay\_Resp\_Follow\_Up belonging to the

measured value shall be discarded and the previous value shall be kept.

**7.4 Pdelay Protocol for Latency Calculation**

<span id="page-19-1"></span>**Figure 4: Propagation Delay Measurement (Pdelay)**

(**[ECUC\\_EthTSyn\\_00070 :](#page-90-0)** ))

⌋(SRS\_StbM\_20048, SRS\_StbM\_20066)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20051)

(**[ECUC\\_EthTSyn\\_00071 :](#page-90-1)** ).

**[SWS\_EthTSyn\_00154]**⌈

<span id="page-19-3"></span>**[SWS\_EthTSyn\_00004]**⌈

calculated latency value.

Pdelay\_Req before.

⌋(SRS\_StbM\_20048)

The EthTSyn module shall use for latency calculation

Pdelay\_Resp\_Follow\_Up according to [Figure 4,](#page-19-1)

has reached 0.

<span id="page-19-0"></span>⌋(SRS\_StbM\_20047)

<span id="page-19-2"></span>**[SWS\_EthTSyn\_00003]**⌈

20 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Time Master and Time Slave shall observe the Pdelay timeout as given by EthTSynPdelayRespAndRespFollowUpTimeout (**[ECUC\\_EthTSyn\\_00074 :](#page-91-1)** ), if a Pdelay\_Req has been transmitted (waiting for Pdelay\_Resp) or if a

If the reception timeout occurs, any received Pdelay\_Resp resp Pdelay\_Resp\_Follow\_Up shall be ignored, until a new Pdelay\_Req has been

If EthTSynGlobalTimeTxPdelayReqPeriod (**[ECUC\\_EthTSyn\\_00071 :](#page-90-1)** ) equals

The Time Slave shall use a static value EthTSynGlobalTimePropagationDelay

**Note:** Since EthTSynGlobalTimeTxPdelayReqPeriod is ECU specific, neither a Time Master nor all Time Slaves have to measure the propagation delay. Global Time Synchronization in AUTOSAR does yet not define dynamic reconfiguration or backup strategies that will reassign the role as Time Master, therefore propagation delay measurements make currently no sense for a Time Master (although a Time

If EthTSynGlobalTimeTxPdelayReqPeriod (**[ECUC\\_EthTSyn\\_00071 :](#page-90-1)** ) is greater than 0, Time Master and Time Slave shall cyclically measure the propagation delay using Pdelay\_Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up as defined in

If EthTSynGlobalTimeTxPdelayReqPeriod (**[ECUC\\_EthTSyn\\_00071 :](#page-90-1)** ) is greater than 0, Time Master and Time Slave shall cyclically measure the propagation delay only on that Time Domain with the lowest Time Domain ID and shall use this

**Note:** There is no need to measure the propagation delay for all Time Domains, because the same value is expected. This requirement ensures also the usage of

If EthTSynGlobalTimeTxPdelayReqPeriod (**[ECUC\\_EthTSyn\\_00071 :](#page-90-1)** ) is greater than 0, EthTSynGlobalTimePropagationDelay (**[ECUC\\_EthTSyn\\_00070 :](#page-90-0)** ) shall be used as default value for the propagation delay,

Pdelay\_Resp has been received (waiting for Pdelay\_Resp\_Follow\_Up).

0, Time Master and Time Slave shall not measure the propagation delay.

Master shall be able to handle Pdelay\_Req initiated by a Time Slave).

sent. A value of 0 deactivates this timeout observation.

(**[ECUC\\_EthTSyn\\_00070 :](#page-90-0)** ) as propagation delay instead.

[\[12\]](#page-7-4) chapter 11.1.2 "Propagation delay measurement".

⌋(SRS\_StbM\_20048, SRS\_StbM\_20066)

value to adjust all Synchronized Time Bases. ⌋(SRS\_StbM\_20048, SRS\_StbM\_20066)

Time Domain 0 for Pdelay, to be compatible to [\[12\].](#page-7-4)

until first valid propagation delay has been measured.

⌋(SRS\_StbM\_20048, SRS\_StbM\_20066)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20051)

**[SWS\_EthTSyn\_00164]**⌈

**[SWS\_EthTSyn\_00140]**⌈

⌋(SRS\_StbM\_20066)

**[SWS\_EthTSyn\_00141]**⌈

**[SWS\_EthTSyn\_00149]**⌈

**[SWS\_EthTSyn\_00142]**⌈

21 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSynGlobalTimeTxPdelayReqPeriod (**[ECUC\\_EthTSyn\\_00071 :](#page-90-1)** ) is greater than 0, Time Master and Time Slave shall periodically transmit Pdelay\_Req for latency calculation with the cycle EthTSynGlobalTimeTxPdelayReqPeriod (**[ECUC\\_EthTSyn\\_00071 :](#page-90-1)** ) as defined in [\[12\]](#page-7-4) chapter 11.1.2 "Propagation delay

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if

**Note:** EthTSynGlobalTimePdelayRespEnable allows disabling of Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up, if no Pdelay\_Req is expected to be received, i.e. for the Time Master, if all Time Slaves have set EthTSynGlobalTimeTxPdelayReqPeriod to 0 or for any Time Slave if the Time

If EthTSynGlobalTimePdelayRespEnable (**[ECUC\\_EthTSyn\\_00069 :](#page-90-2)** ) is set to TRUE, Time Master and Time Slave shall react to Pdelay\_Req by transmitting Pdelay\_Resp for latency calculation as defined in [\[12\]](#page-7-4) chapter 11.1.2 "Propagation

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if

On invocation of EthTSyn\_TxConfirmation() the egress time stamp shall be retrieved for **t1** (Pdelay\_Req) from the EthIf via EthIf\_GetEgressTimeStamp() according to [Figure 18,](#page-70-1) if EthTSynHardwareTimestampSupport

EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set

EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set

**[SWS\_EthTSyn\_00011]**⌈

For that, the following sequence shall be applied:

For that, the following sequence shall be applied:

⌋(SRS\_StbM\_20048, SRS\_StbM\_20066)

**[\(ECUC\\_EthTSyn\\_00018 : \)](#page-79-0)** is set to TRUE.

3. Trigger transmit request via EthIf\_Transmit()

⌋(SRS\_StbM\_20048, SRS\_StbM\_20066)

3. Trigger transmit request via EthIf\_Transmit()

Master has set EthTSynGlobalTimeTxPdelayReqPeriod to 0.

measurement".

to TRUE

**[SWS\_EthTSyn\_00012]**⌈

delay measurement".

to TRUE

⌋(SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00123]**⌈

<span id="page-21-0"></span>**[SWS\_EthTSyn\_00013]**⌈

22 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

On invocation of EthTSyn\_TxConfirmation() the egress time stamp shall be retrieved for **t1** (Pdelay\_Req) from the StbM via StbM\_GetCurrentTimeRaw()

according to [Figure 18,](#page-70-1) if EthTSynHardwareTimestampSupport

On invocation of EthTSyn\_TxConfirmation() the responseOriginTimestamp **t3** valid for Pdelay\_Resp\_Follow\_Up shall be retrieved from the from the EthIf via EthIf\_GetEgressTimeStamp() according to [Figure 18,](#page-70-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-79-0)** is set to

On invocation of EthTSyn\_TxConfirmation() the responseOriginTimestamp **t3** valid for Pdelay\_Resp\_Follow\_Up shall be retrieved from the StbM via StbM\_GetCurrentTimeRaw() on egress of Pdelay\_Resp according to [Figure 18](#page-70-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-79-0)** is set to

If EthTSynGlobalTimePdelayRespEnable (**[ECUC\\_EthTSyn\\_00069 :](#page-90-2)** ) is set to TRUE, Time Master and Time Slave shall transmit Pdelay\_Resp\_Follow\_Up with the transmission timestamp of that messages as defined in **[\[SWS\\_EthTSyn\\_00013\]](#page-21-0)** as well as defined in [\[12\]](#page-7-4) chapter 11.1.2 "Propagation delay measurement" considering debounceCounter which represents a time offset between

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer() 2. Trigger transmit request with the transmission timestamp of

FALSE, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up shall be omitted.

**[\[SWS\\_EthTSyn\\_00013\]](#page-21-0)** via EthIf\_Transmit()

**[\(ECUC\\_EthTSyn\\_00018 : \)](#page-79-0)** is set to FALSE.

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20066)

⌋(SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00124]**⌈

TRUE.

**[SWS\_EthTSyn\_00143]**⌈

**[SWS\_EthTSyn\_00160]**⌈

**[SWS\_EthTSyn\_00014]**⌈

Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up.

For that, the following sequence shall be applied:

**[SWS\_EthTSyn\_00122]**⌈

TRUE.

FALSE.

**[SWS\_EthTSyn\_00159]**⌈

23 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSynGlobalTimePdelayRespEnable (**[ECUC\\_EthTSyn\\_00069 :](#page-90-2)** ) is set to

On invocation of EthTSyn\_RxIndication() the requestReceiptTimestamp **t2** valid for Pdelay\_Resp shall be retrieved from the EthIf via EthIf\_GetIngressTimeStamp() on ingress of Pdelay\_Req according to [Figure](#page-71-1)  [19,](#page-71-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-79-0)** is set to

On invocation of EthTSyn\_RxIndication() the requestReceiptTimestamp **t2** valid for Pdelay\_Resp shall be retrieved from the StbM via StbM\_GetCurrentTimeRaw() on ingress of Pdelay\_Req according to [Figure 19,](#page-71-1) if EthTSynHardwareTimestampSupport **[\(ECUC\\_EthTSyn\\_00018 : \)](#page-79-0)** is set to

On invocation of EthTSyn\_RxIndication() the ingress time stamp shall be retrieved for **t4** (Pdelay\_Resp) from the EthIf via EthIf\_GetIngressTimeStamp() according to [Figure 19,](#page-71-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set to

On invocation of EthTSyn\_RxIndication() the ingress time stamp shall be retrieved for **t4** (Pdelay\_Resp) from the StbM via StbM\_GetCurrentTimeRaw() according to [Figure 19,](#page-71-1) if EthTSynHardwareTimestampSupport

For harmonization purpose among all AUTOSAR <Bus>TSyn modules, some message extensions to the IEEE specification [\[12\]](#page-7-4) are required. This is accomplished by a new AUTOSAR specific *TLV*, which is using a new IEEE CID (0x1A75FB) belonging to AUTOSAR only. An IEEE 802.1AS *TLV* is only available for the messageType Announce (not considered by this specification) and Follow\_Up (extended by this specification). The organizationId of the new *TLV* identifies the

The AUTOSAR *TLV* contains *Sub-TLV's* which always consist of a Type, a Length

The usage of the *CRC* is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle the *CRC* of a secured *Sub-TLV*. If the receiver does not support the *CRC* calculation, it might be possible,

If the *CRC* option is used, one side effect must be considered. Due to the fact, that Pdelay messages do not contain any *TLV*, a *CRC* protection of the related timestamps is not possible. If applications using a *CRC* for Follow\_Up together with a non-static Pdelay, unprotected Pdelay time values have to be mixed with protected Follow\_Up time values, while calculating the value of the Synchronized

that a receiver just uses the given values, without evaluating the *CRC* itself.

FALSE.

TRUE.

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

<span id="page-23-0"></span>⌋(SRS\_StbM\_20048)

and a data area.

Time Base.

**7.5 Message Format**

**[SWS\_EthTSyn\_00161]**⌈

(**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set to FALSE.

AUTOSAR *TLV*, which is succeeding the IEEE 802.1AS *TLV*.

**[SWS\_EthTSyn\_00049]**⌈

24 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The message format, etc. shall be derived from [\[12\]](#page-7-4) chapter 10. "Media-independent layer specification" and chapter 11. "Media-dependent layer specification for fullduplex, point-to-point links", if not otherwise specified. The default values shall be

The byte order for multibyte values is "Big Endian", which is equal to the byte order

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to TRUE, Sync

The table below [\[Figure 5\]](#page-25-0) gives an overview, how an IEEE conformant Sync looks

**Sync Message Header [IEEE 802.1AS]**

**domainNumber** 1 4 (UInteger8)domainNumber = 0

0..281474976710655ns [1ns = 2^16 = 0x0000 0000 0001 0000]

> (PortIdentity)portIdentity from origin Time Aware End Station

(UInteger16)SyncSequenceId = (UInteger16)(prevSyncSequenceId+1)

**[SWS\_EthTSyn\_00028]**⌈

⌋(SRS\_StbM\_20048)

defined by [\[12\].](#page-7-4)

**[SWS\_EthTSyn\_00181]**⌈

**[SWS\_EthTSyn\_00061]**⌈

⌋(SRS\_StbM\_20048)

like.

used, if not specified different in this document.

<span id="page-24-0"></span>⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

**7.5.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

and Follow\_Up format shall be supported acc. to [\[12\].](#page-7-4)

**Note:** This implies that EthTSyn supports only one Time Domain (0).

**High Nibble Low Nibble Octets Offset Value**

**transportSpecific messageType** 1 0 0x10

**reserved versionPTP** 1 1 2

**correctionField** 8 8

**sourcePortIdentity** 10 20

**sequenceId** 2 30

**messageLength** 2 2 44

**reserved** 1 5 0

**flags** 2 6 2

**reserved** 4 16 0

**control** 1 32 0

25 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

0..281474976710655ns [1ns = 2^16 = 0x0000 0000 0001 0000]

> (PortIdentity)portIdentity from origin Time Aware End Station

**logMessageInterval** 1 33 (Integer8)currentLogSyncInterval

**Sync Message Fields [IEEE 802.1AS]**

**PTP Message Header** 34 0 [refer Sync Message Header]

The table below [\[Figure 6\]](#page-26-1) gives an overview, how an IEEE conformant Follow\_Up

**Follow\_Up Message Header [IEEE 802.1AS]**

**domainNumber** 1 4 (UInteger8)domainNumber = 0

**sequenceId** 2 30 (UInteger16)SyncSequenceId

**logMessageInterval** 1 33 (Integer8)currentLogSyncInterval

**Follow\_Up Message Fields [IEEE 802.1AS]**

**reserved** 10 34 0

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02

**messageLength** 2 2 76

**reserved** 1 5 0

**flags** 2 6 2

**reserved** 4 16 0

**control** 1 32 2

**High Nibble Low Nibble Octets Offset Value**

**transportSpecific messageType** 1 0 0x18

**correctionField** 8 8

**sourcePortIdentity** 10 20

<span id="page-25-0"></span>**Figure 5: Sync [IEEE 802.1AS]**

looks like.

26 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**PTP Message Header** 34 0 [refer Follow\_Up Message Header]

**preciseOriginTimestamp** 10 34 (Timestamp)preciseOriginTimestamp

**Follow\_Up information TLV** 32 44 [refer Follow\_Up information TLV]

**High Nibble Low Nibble Octets Offset Value**

**tlvType** 2 0 3

**lengthField** 2 2 28

**organizationId** 3 4 0x0080C2

**cumulativeScaledRateOffset** 4 10 (Integer32)((RateRatio-1)\*2^41)

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE, the

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE, the

**organizationSubType** 3 7 1

**gmTimeBaseIndicator** 2 14 0

**lastGmPhaseChange** 12 16 0

**scaledLastGmFreqChange** 4 28 0

<span id="page-26-1"></span><span id="page-26-0"></span>**Figure 6: Follow\_Up [IEEE 802.1AS]**

"Figure 7: Sync [\[AUTOSAR\]"](#page-27-0) and "Figure 8: Follow\_Up [\[AUTOSAR\]"](#page-31-0)

"Figure 8: Follow\_Up [\[AUTOSAR\]"](#page-31-0),

**[SWS\_EthTSyn\_00062]**⌈

depending on configuration.

**[SWS\_EthTSyn\_00063]**⌈

depending on configuration.

**[SWS\_EthTSyn\_00064]**⌈

**7.5.2 Sync and Follow\_Up acc. to AUTOSAR**

Sync and Follow\_Up format shall be supported acc. to:

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

**High Nibble Low Nibble Octets Offset Value**

**transportSpecific messageType** 1 0 0x10

Follow\_Up shall contain an AUTOSAR *TLV* acc. to:

**Follow\_Up information TLV [IEEE 802.1AS]**

27 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Sync Message Header [AUTOSAR]**

0..281474976710655ns [1ns = 2^16 = 0x0000 0000 0001 0000]

> (PortIdentity)portIdentity from origin Time Aware End Station

(UInteger16)SyncSequenceId = (UInteger16)(prevSyncSequenceId+1)

0..281474976710655ns [1ns = 2^16 = 0x0000 0000 0001 0000]

**reserved versionPTP** 1 1 2

**correctionField** 8 8

**sourcePortIdentity** 10 20

<span id="page-27-0"></span>**Figure 7: Sync [AUTOSAR]**

**[SWS\_EthTSyn\_00065]**⌈

⌋(SRS\_StbM\_20048, SRS\_StbM\_20052)

**correctionField** 8 8

**sequenceId** 2 30

**messageLength** 2 2 44

**reserved** 1 5 0

**flags** 2 6 2

**reserved** 4 16 0

**control** 1 32 0

**High Nibble Low Nibble Octets Offset Value**

**High Nibble Low Nibble Octets Offset Value**

**reserved versionPTP** 1 1 0x02

**messageLength** 2 2 76+10+ΣSub-TLV's

**reserved** 1 5 0

**flags** 2 6 2

**transportSpecific messageType** 1 0 0x18

**logMessageInterval** 1 33 (Integer8)currentLogSyncInterval

**Sync Message Fields [AUTOSAR]**

**Follow\_Up Message Header [AUTOSAR]**

**PTP Message Header** 34 0 [refer Sync Message Header]

**reserved** 10 34 0

**domainNumber** 1 4 (UInteger8)domainNumber = 0..15

28 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**domainNumber** 1 4 (UInteger8)domainNumber=0..15

(PortIdentity)portIdentity from origin Time Aware End Station

**reserved** 4 16 0

**control** 1 32 2

**High Nibble Low Nibble Octets Offset Value**

32+ 10+ ΣSub-

**High Nibble Low Nibble Octets Offset Value**

**tlvType** 2 0 3

**lengthField** 2 2 28

**organizationSubType** 3 7 1

**gmTimeBaseIndicator** 2 14 0

**lastGmPhaseChange** 12 16 0

**scaledLastGmFreqChange** 4 28 0

**High Nibble Low Nibble Octets Offset Value**

**sequenceId** 2 30 (UInteger16)SyncSequenceId

**logMessageInterval** 1 33 (Integer8)currentLogSyncInterval

**Follow\_Up Message Fields [AUTOSAR]**

**PTP Message Header** 34 0 [refer Follow\_Up Message Header]

**preciseOriginTimestamp** 10 34 (Timestamp)preciseOriginTimestamp

**Follow\_Up information TLV [IEEE 802.1AS]**

**organizationId** 3 4 0x0080C2 [IEEE 802.1AS]

**cumulativeScaledRateOffset** 4 10 (Integer32)((RateRatio-1)\*2^41)

**Follow\_Up information TLV [AUTOSAR]**

**AUTOSAR** *TLV* **Header**

**tlvType** 2 0 3

**lengthField** 2 2 6+ΣSub-TLV's

**organizationId** 3 4 0x1A75FB [AUTOSAR]

TLV's 44 [refer Follow\_Up information TLV]

**sourcePortIdentity** 10 20

**Follow\_Up information TLV**

29 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

BitMask 0x01 [messageLength] BitMask 0x02 [domainNumber] BitMask 0x04 [correctionField] BitMask 0x08 [sourcePortIdentity]

BitMask 0x10 [sequenceId]

BitMask 0x40 [reserved] BitMask 0x80 [reserved]

BitMask 0x01 [SGW with SyncToGTM = 0

BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

BitMask 0x01 [SGW with SyncToGTM = 0

BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToSubDomain = 1]

SyncToSubDomain = 1]

BitMask 0x20 [preciseOriginTimestamp]

**organizationSubType** 3 7 0x605676 [BCD coded GlobalTimeEthTSyn]

**AUTOSAR TLV** *Sub-TLV***: Time Secured**

**Type** 1 0 0x28 [Time secured]

**Length** 1 1 3

**CRC\_Time\_0** 1 3 0..255

**CRC\_Time\_1** 1 4 0..255

**Length** 1 1 2

**CRC\_Status** 1 3 0..255

**Length** 1 1 2

**reserved** 1 3 0

**AUTOSAR TLV** *Sub-TLV***: Status Not Secured**

**Type** 1 0 0x51 [Status not secured]

**AUTOSAR TLV** *Sub-TLV***: Status Secured**

**Type** 1 0 0x50 [Status secured]

**CRC\_Time\_Flags** 1 2

**Status** 1 2

**Status** 1 2

30 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**AUTOSAR TLV** *Sub-TLV***: UserData Secured**

**Type** 1 0 0x60 [UserData secured]

**Length** 1 1 5

**UserDataLength** 1 2 0..3 (default: 0)

**UserByte\_0** 1 3 0..255 (default: 0)

**UserByte\_1** 1 4 0..255 (default: 0)

**UserByte\_2** 1 5 0..255 (default: 0)

**AUTOSAR TLV** *Sub-TLV***: UserData Not Secured**

**Type** 1 0 0x61 [UserData not secured]

**CRC\_UserData** 1 6 0..255

**Length** 1 1 5

**UserDataLength** 1 2 0..3 (default: 0)

**UserByte\_0** 1 3 0..255 (default: 0)

**UserByte\_1** 1 4 0..255 (default: 0)

**UserByte\_2** 1 5 0..255 (default: 0)

**AUTOSAR TLV** *Sub-TLV***: OFS Secured**

**Type** 1 0 0x44 [OFS secured]

**OfsTimeSec** 6 3 0..281474976710655s

BitMask 0x01 [SGW with SyncToGTM = 0

BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToSubDomain = 1]

**OfsTimeNSec** 4 9 0..999999999ns

**reserved** 1 6 0

**Length** 1 1 17

**OfsTimeDomain** 1 2 16..31

31 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Status** 1 13

**UserDataLength** 1 14 0..3 (default: 0)

**UserByte\_0** 1 15 0..255 (default: 0)

**UserByte\_1** 1 16 0..255 (default: 0)

**UserByte\_2** 1 17 0..255 (default: 0)

**AUTOSAR TLV** *Sub-TLV***: OFS Not Secured**

**Type** 1 0 0x34 [OFS not secured]

**OfsTimeSec** 6 3 0..281474976710655s

BitMask 0x01 [SGW with SyncToGTM = 0

BitMask 0x02 [reserved] BitMask 0x04 [reserved] BitMask 0x08 [reserved] BitMask 0x10 [reserved] BitMask 0x20 [reserved] BitMask 0x40 [reserved] BitMask 0x80 [reserved]

SyncToSubDomain = 1]

**OfsTimeNSec** 4 9 0..999999999ns

**UserDataLength** 1 14 0..3 (default: 0)

**UserByte\_0** 1 15 0..255 (default: 0)

**UserByte\_1** 1 16 0..255 (default: 0)

**UserByte\_2** 1 17 0..255 (default: 0)

**reserved** 1 18 0

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

**7.5.2.1 Follow\_Up Message Header [AUTOSAR]**

according to the length of all existing *TLV's*.

**CRC\_OFS** 1 18 0..255

**Length** 1 1 17

**OfsTimeDomain** 1 2 16..31

**Status** 1 13

<span id="page-31-0"></span>**Figure 8: Follow\_Up [AUTOSAR]**

**[SWS\_EthTSyn\_00066]**⌈

32 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The messageLength of the Follow\_Up Message Header has to be adapted

**7.5.2.2 AUTOSAR** *TLV* **Header**

The AUTOSAR *TLV* Header has a multiplicity of 1.

the number of existing AUTOSAR *Sub-TLV's*.

**7.5.2.3 AUTOSAR TLV** *Sub-TLV's*

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

**7.5.2.3.2 AUTOSAR TLV** *Sub-TLV***: Status Secured / Not Secured**

**7.5.2.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

If an AUTOSAR *TLV* Header exists, at least one AUTOSAR *Sub-TLV* must exist as

If an AUTOSAR *TLV* Header exists, the lengthField shall be adapted according

If an AUTOSAR *Sub-TLV* exists, it shall be placed after the AUTOSAR *TLV* Header.

If more than one AUTOSAR *Sub-TLV* exists, each *Sub-TLV* shall be placed after the

If more than one AUTOSAR *Sub-TLV* exists, the positon of each *Sub-TLV* is

The AUTOSAR *Sub-TLV*: Time Secured has a multiplicity of 1 and is only available, if

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE and EthTSynTLVFollowUpTimeSubTLV (**[ECUC\\_EthTSyn\\_00035 :](#page-94-0)** ) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*:

**[SWS\_EthTSyn\_00067]**⌈

**[SWS\_EthTSyn\_00068]**⌈

**[SWS\_EthTSyn\_00069]**⌈

**[SWS\_EthTSyn\_00070]**⌈

**[SWS\_EthTSyn\_00071]**⌈

**[SWS\_EthTSyn\_00072]**⌈

**[SWS\_EthTSyn\_00074]**⌈

*CRC* protection is required.

**[SWS\_EthTSyn\_00075]**⌈

**[SWS\_EthTSyn\_00076]**⌈

Time Secured.

arbitrary.

preceding *Sub-TLV* without gaps.

well.

33 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The AUTOSAR *Sub-TLV*: Status has a multiplicity of 1 and can either be *CRC* 

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE and EthTSynTLVFollowUpStatusSubTLV (**[ECUC\\_EthTSyn\\_00036 :](#page-93-0)** ) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR *Sub-TLV*:

The AUTOSAR *Sub-TLV*: UserData has a multiplicity of 1 and can either be *CRC* 

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE and EthTSynTLVFollowUpUserDataSubTLV (**[ECUC\\_EthTSyn\\_00037 :](#page-94-1)** ) is set to TRUE, the Time Master shall send a Follow\_Up, which contains an AUTOSAR

The AUTOSAR *Sub-TLV*: UserData shall be mapped to the StbM\_UserDataType, whereas the User Byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to

If StbM\_UserDataType.userDataLength is set to 0 the complete AUTOSAR

The AUTOSAR *Sub-TLV*: UserData shall be read from the current incoming

The AUTOSAR *Sub-TLV*: UserData shall be written to the next outgoing message

The StbM\_UserDataType.userDataLength shall be set accordingly.

protected (Status Secured) or not (Status Not Secured).

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

protected (UserData Secured) or not (UserData Not Secured).

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

*Sub-TLV*: UserData shall be excluded from the message.

**7.5.2.3.4 AUTOSAR TLV** *Sub-TLV***: OFS Secured / Not Secured**

**7.5.2.3.3 AUTOSAR TLV** *Sub-TLV***: UserData Secured / Not Secured**

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

StbM\_UserDataType.userByte0 etc.).

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

**[SWS\_EthTSyn\_00077]**⌈

**[SWS\_EthTSyn\_00078]**⌈

**[SWS\_EthTSyn\_00079]**⌈

**[SWS\_EthTSyn\_00080]**⌈

**[SWS\_EthTSyn\_00153]**⌈

**[SWS\_EthTSyn\_00081]**⌈

**[SWS\_EthTSyn\_00082]**⌈

message consistently.

consistently.

*Sub-TLV*: UserData.

Status.

34 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The AUTOSAR *Sub-TLV*: OFS has a multiplicity of 16 and can either be *CRC* 

The element OfsTimeDomain of the AUTOSAR *Sub-TLV*: OFS shall contain the

**Note:** Compared to CAN and FlexRay, Ethernet does need any optimization on

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE and EthTSynTLVFollowUpOFSSubTLV (**[ECUC\\_EthTSyn\\_00038 :](#page-93-1)** ) is set to TRUE, the Time Master shall send a Follow\_Up, which contains at least one AUTOSAR *Sub-*

The User Data of the AUTOSAR *Sub-TLV*: OFS shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to

The User Data of the AUTOSAR *Sub-TLV*: OFS shall be read from an incoming

The User Data of the AUTOSAR *Sub-TLV*: OFS shall be written to an outgoing

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a

If a Time Master is also the owner of the Time Base then he is the Global Time master. A time gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs, an ECU could be Time Master

The StbM\_UserDataType.userDataLength shall be set accordingly.

Offset Time Domain identifier, which is in a range between 16 and 31.

⌋(SRS\_StbM\_20048, SRS\_StbM\_20061, SRS\_StbM\_20062)

**[SWS\_EthTSyn\_00084]**⌈

**[SWS\_EthTSyn\_00085]**⌈

payload bytes on bit-level.

**[SWS\_EthTSyn\_00086]**⌈

**[SWS\_EthTSyn\_00087]**⌈

**[SWS\_EthTSyn\_00088]**⌈

**[SWS\_EthTSyn\_00089]**⌈

message consistently.

message consistently.

*TLV*: OFS.

protected (OFS Secured) or not (OFS Not Secured).

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

StbM\_UserDataType.userByte0 etc.).

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

<span id="page-34-0"></span>⌋(SRS\_StbM\_20061, SRS\_StbM\_20062)

communication network, being a source for this Time Base.

**7.6 Acting as Time Master**

35 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

(or even Global Time Master) for one Time Base and Time Slave for another Time

The Time Master shall support the transmission of Sync and Follow\_Up according [\[12\]](#page-7-4) as well as the transmission and reception of Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up (**[\[SWS\\_EthTSyn\\_00003\]](#page-19-2)**, **[\[SWS\\_EthTSyn\\_00004\]](#page-19-3)**).

The Time Master shall periodically transmit Sync with the cycle EthTSynGlobalTimeTxPeriod (**[ECUC\\_EthTSyn\\_00010 :](#page-92-0)** ) as defined in [\[12\]](#page-7-4) chapter 11.1.3 "Transport of time-synchronization information", if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus, which is read from StbM, is

set and EthTSynGlobalTimeTxPeriod (**[ECUC\\_EthTSyn\\_00010 :](#page-92-0)** ) is not 0.

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp() if

EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set

On invocation of EthTSyn\_TxConfirmation() the Global Time shall be retrieved from the StbM via StbM\_GetCurrentTime() on egress of Sync according to

On invocation of EthTSyn\_TxConfirmation() a reference time shall be retrieved for Sync via EthIf\_GetCurrentTime()from the EthIf used for transmission delay compensation of the same message according to [Figure 18,](#page-70-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set to

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer()

<span id="page-35-0"></span>Base.

**7.6.1 Message processing**

⌋(SRS\_StbM\_20047, SRS\_StbM\_20048)

For that, the following sequence shall be applied:

⌋(SRS\_StbM\_20047, SRS\_StbM\_20048)

3. Trigger transmit request via EthIf\_Transmit()

**Note:** The timeBaseStatus can be read from StbM by

StbM\_GetTimeBaseStatus() or StbM\_GetCurrentTime().

**[SWS\_EthTSyn\_00050]**⌈

**[SWS\_EthTSyn\_00016]**⌈

to TRUE

**[SWS\_EthTSyn\_00126]**⌈

<span id="page-35-1"></span>**[SWS\_EthTSyn\_00017]**⌈

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

<span id="page-35-2"></span>**[SWS\_EthTSyn\_00127]**⌈

[Figure 18.](#page-70-1)

TRUE.

36 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

On invocation of EthTSyn\_TxConfirmation() the egress time stamp shall be retrieved for Sync via EthIf\_GetEgressTimeStamp() from the EthIf used for transmission delay compensation of the same message according to [Figure 18,](#page-70-1) if

EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set to

The preciseOriginTimestamp and the result of **[\[SWS\\_EthTSyn\\_00017\]](#page-35-1)** and **[\[SWS\\_EthTSyn\\_00127\]](#page-35-2)** shall be used in the transmission of the Follow\_Up as defined in [\[12\]](#page-7-4) chapter 11.1.3 "Transport of time-synchronization information" considering debounceCounter which represents a time offset between Sync and

If EthTSynMasterSlaveConflictDetection (**[ECUC\\_EthTSyn\\_00075 :](#page-80-1)** ) is set to TRUE and if the Time Master receives a Sync message from another Time Master, it shall report a runtime error by calling Det\_ReportRuntimeError(ETHTSYN\_E\_TMCONFLICT) and discard the received

A Follow\_Up shall be sent immediately, right after the Sync transmission, if the

In addition to the standard cyclic message transmission, an immediate message transmission might be required. Depending on configuration, the EthTSyn module checks on each EthTSyn\_MainFunction() call the necessity for a Timesync

If EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-92-1)** ) is set to TRUE, EthTSyn shall check within each EthTSyn\_MainFunction() call by calling StbM\_GetTimeBaseUpdateCounter() if the returned

message transmission for each Time Base, where a Master Port belongs to.

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer() 2. Trigger transmit request with the transmission timestamp of

Follow\_Up. For that, the following sequence shall apply:

**[\[SWS\\_EthTSyn\\_00017\]](#page-35-1)** via EthIf\_Transmit()

TRUE.

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

Sync message.

⌋(SRS\_StbM\_20051)

⌋(SRS\_StbM\_20047)

**7.6.1.2 Debounce Time**

**[SWS\_EthTSyn\_00165]**⌈

**[SWS\_EthTSyn\_00134]**⌈

⌋(SRS\_StbM\_20047)

If

**[SWS\_EthTSyn\_00135]**⌈

corresponding debounceCounter has reached 0.

**7.6.1.3 Immediate Time Synchronization**

timeBaseUpdateCounter has been changed.

**[SWS\_EthTSyn\_00145]**⌈

**7.6.1.1 Runtime Error detection**

**[SWS\_EthTSyn\_00018]**⌈

37 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

 EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-92-1)** ) is set to TRUE and the timeBaseUpdateCounter[timeBaseId] for the updated Time

and the GLOBAL\_TIME\_BASE bit within the timeBaseStatus, which is read

EthTSyn shall trigger an immediate transmission of Time Synchronization messages

If EthTSynImmediateTimeSync (**[ECUC\\_EthTSyn\\_00046 :](#page-92-1)** ) is set to TRUE, EthTSynCyclicMsgResumeTime (**[ECUC\\_EthTSyn\\_00047 :](#page-92-2)** ) shall be considered.

EthTSynCyclicMsgResumeTime (**[ECUC\\_EthTSyn\\_00047 :](#page-92-2)** ) represents the timeout value of a cyclicMsgResumeCounter that shall be started when a Sync has been sent immediately, asynchronous to the cyclic transmission. The cyclicMsgResumeCounter shall be decremented on each invocation of EthTSyn\_MainFunction() if no Timesync PDU is transmitted asynchronously.

If the cyclicMsgResumeCounter has reached a value equal or less than 0, EthTSyn shall resume cyclic Timesync message transmission by sending a Sync.

A transceiver link state change (notification call of EthTSyn\_TrcvLinkStateChg()) from ETHTRCV\_LINK\_STATE\_ACTIVE to ETHTRCV\_LINK\_STATE\_DOWN resets the state machines for transmission and

A transceiver link state change (notification call of EthTSyn\_TrcvLinkStateChg()) from ETHTRCV\_LINK\_STATE\_DOWN to ETHTRCV\_LINK\_STATE\_ACTIVE (re-)starts the transmission and reception of Time

Base resp. timeBaseId has been changed

**Note:** The timeBaseStatus can be read from StbM by

StbM\_GetTimeBaseStatus() or StbM\_GetCurrentTime().

The debounceCounter as described in [7.3](#page-18-0) has always to be considered.

from StbM, is set,

belonging to this Time Base.

**[SWS\_EthTSyn\_00136]**⌈

**[SWS\_EthTSyn\_00137]**⌈

⌋(SRS\_StbM\_20047)

⌋(SRS\_StbM\_20047)

<span id="page-37-0"></span>⌋(SRS\_StbM\_20047)

**[SWS\_EthTSyn\_00139]**⌈

**[SWS\_EthTSyn\_00019]**⌈

**[SWS\_EthTSyn\_00020]**⌈

Synchronization messages.

**7.6.2 Link State and Transmission Mode**

reception of Time Synchronization messages. ⌋(SRS\_StbM\_20048, SRS\_StbM\_20051)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20051)

⌋(SRS\_StbM\_20047)

38 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Sub-TLV.Type

n.a.

**0x51**

**0x61**

**0x34**

secured

*CRC* secured

*CRC* secured

Sub-TLV: Status is not

Sub-TLV: UserData is not

Sub-TLV: OFS is not *CRC*

If EthTSyn\_SetTransmissionMode() is called and the parameter Mode equals ETHTSYN\_TX\_OFF, all transmit request from EthTSyn shall be omitted on this

If EthTSyn\_SetTransmissionMode() is called and the parameter Mode equals ETHTSYN\_TX\_ON, all transmit request from EthTSyn on this Ethernet controller shall

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE, a

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE, EthTSynGlobalTimeTxCrcSecured (**[ECUC\\_EthTSyn\\_00039 :](#page-92-3)** ) shall be

Depending on EthTSynGlobalTimeTxCrcSecured (**[ECUC\\_EthTSyn\\_00039 :](#page-92-3)** )

EthTSynGlobalTimeTxCrcSecured CRC\_SUPPORTED CRC\_NOT\_SUPPORTED **0x28**

**0x50**

**0x60**

**0x44**

secured

secured

*CRC* secured

*CRC* secured

Sub-TLV: Time Secured is

Sub-TLV: Status is *CRC*

Sub-TLV: UserData is

Sub-TLV: OFS is *CRC*

**[SWS\_EthTSyn\_00021]**⌈

**[SWS\_EthTSyn\_00022]**⌈

be able to be transmitted.

**[SWS\_EthTSyn\_00092]**⌈

**[SWS\_EthTSyn\_00091]**⌈

**[SWS\_EthTSyn\_00093]**⌈

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20061)

**7.6.3.1 SGW Calculation**

**[SWS\_EthTSyn\_00094]**⌈

considered.

⌋(SRS\_StbM\_20048, SRS\_StbM\_20051)

<span id="page-38-0"></span>⌋(SRS\_StbM\_20048, SRS\_StbM\_20051)

**7.6.3 Message Field Calculation and Assembling**

Time Master shall add an AUTOSAR *TLV* to the Follow\_Up frame.

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062, SRS\_StbM\_20063)

the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type shall be:

Ethernet controller.

39 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The *SGW* value (Time Gateway synchronization status) shall be mapped to the Status element of the AUTOSAR *Sub-TLV*: Status resp. the AUTOSAR *Sub-TLV*:

If the SYNC\_TO\_GATEWAY bit within timeBaseStatus is set, the *SGW* value shall

The transmitter of an Offset Time Base (Time Master) shall perform the following

1. Get second portion of the Offset Time Base via StbM\_GetOffset() and write to OfsTimeSec element of the corresponding AUTOSAR *Sub-TLV*:

2. Use nanosecond portion of the Offset Time Base and write to OfsTimeNSec

The function Crc\_CalculateCRC8H2F() as defined in [\[10\]](#page-7-5) shall be used to

DataID = DataIDList[Follow\_Up.sequenceId mod 16], where DataIDList

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

If applying the *CRC* calculation on multibyte values, the byte order shall be such, that

If applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset shall be used first.

is given by configuration (**[ECUC\\_EthTSyn\\_00030 :](#page-83-1)** ) for the Follow\_Up.

the byte containing the most significant bit of the value shall be used first.

element of the corresponding AUTOSAR *Sub-TLV*: OFS.

be *SyncToSubDomain*. Otherwise, it shall be *SyncToGTM*.

OFS.

⌋(SRS\_StbM\_20052)

OFS.

⌋(SRS\_StbM\_20063)

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20061)

**7.6.3.3 CRC Calculation**

**[SWS\_EthTSyn\_00096]**⌈

<span id="page-39-0"></span>**[SWS\_EthTSyn\_00097]**⌈

**[SWS\_EthTSyn\_00182]**⌈

**[SWS\_EthTSyn\_00184]**⌈

**[SWS\_EthTSyn\_00098]**⌈

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20061)

calculate the *CRC* if configured.

The DataID shall be calculated as:

of data elements of Time Synchronization messages.

**7.6.3.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

**7.6.3.2 OFS Calculation**

**[SWS\_EthTSyn\_00095]**⌈

steps to distribute the Offset Time Base:

40 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthTSynCrcTimeFlagsTxSecured contents:

n.a.

n.a.

n.a.

n.a.

n.a.

mestamp

For CRC\_Time\_0 calculation considered contents:

If EthTSynGlobalTimeTxCrcSecured (**[ECUC\\_EthTSyn\\_00039 :](#page-92-3)** ) is set to CRC\_SUPPORTED, the Time Master shall write the contents of EthTSynCrcTimeFlagsTxSecured (**[ECUC\\_EthTSyn\\_00057 :](#page-96-1)** ) to

Message Header

(**[ECUC\\_EthTSyn\\_00040 :](#page-97-0)** )

(**[ECUC\\_EthTSyn\\_00041 :](#page-97-1)** )

(**[ECUC\\_EthTSyn\\_00042 :](#page-97-2)** )

(**[ECUC\\_EthTSyn\\_00043 :](#page-98-1)** )

(**[ECUC\\_EthTSyn\\_00044 :](#page-98-2)** )

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

BitMask 0x20 n.a. EthTSynCrcPreciseOriginTi

If EthTSynGlobalTimeTxCrcSecured (**[ECUC\\_EthTSyn\\_00039 :](#page-92-3)** ) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in EthTSynCrcTimeFlagsTxSecured (**[ECUC\\_EthTSyn\\_00057 :](#page-96-1)** 

Message Header

BitMask 0x20 n.a. preciseOriginTimestamp

The data elements used for the calculation of the *CRC* shall apply the following

2. the domainNumber inside the Follow\_Up Message Header, if

CRC\_Time\_Flags acc. to the following rule:

CRC\_Time\_Flags Follow\_Up

BitMask 0x01 EthTSynCrcMessageLength

BitMask 0x02 EthTSynCrcDomainNumber

BitMask 0x10 EthTSynCrcSequenceId

⌋(SRS\_StbM\_20061)

order:

**[SWS\_EthTSyn\_00099]**⌈

BitMask 0x04 EthTSynCrcCorrectionField

) acc. to the rule in the table below and the DataID.

If CRC\_Time\_Flags is set to 1 Follow\_Up

1. the value of CRC\_Time\_Flags

CRC\_Time\_Flags contains BitMask 0x02

BitMask 0x01 n.a. n.a. BitMask 0x02 domainNumber n.a. BitMask 0x04 n.a. n.a. BitMask 0x08 sourcePortIdentity n.a. BitMask 0x10 n.a. n.a.

BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

BitMask 0x08 EthTSynCrcSourcePortIdentity

41 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Follow\_Up Message Field

(**[ECUC\\_EthTSyn\\_00045 :](#page-97-3)** )

Follow\_Up Message Field

For CRC\_Time\_1 calculation considered contents:

Follow\_Up Message Field

3. the sourcePortIdentity inside the Follow\_Up Message Header, if

4. the preciseOriginTimestamp inside the Follow\_Up Message Field, if

**Note:** CRC\_Time\_Flags is having the same value like the configuration item EthTSynCrcTimeFlagsTxSecured, whereas the resulting *CRC* of the dependent

If EthTSynGlobalTimeTxCrcSecured (**[ECUC\\_EthTSyn\\_00039 :](#page-92-3)** ) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of the dependent fields as defined in EthTSynCrcTimeFlagsTxSecured (**[ECUC\\_EthTSyn\\_00057 :](#page-96-1)** 

The data elements used for the calculation of the *CRC* shall apply the following

2. the messageLength inside the Follow\_Up Message Header, if

3. the correctionField inside the Follow\_Up Message Header, if

4. the sequenceId inside the Follow\_Up Message Header, if

Message Header

CRC\_Time\_Flags contains BitMask 0x08

CRC\_Time\_Flags contains BitMask 0x20 5. the DataID (refer to **[\[SWS\\_EthTSyn\\_00097\]](#page-39-0)**)

⌋(SRS\_StbM\_20061)

<span id="page-41-0"></span>**[SWS\_EthTSyn\_00100]**⌈

order:

⌋(SRS\_StbM\_20061)

items remains network wide unchanged.

1. the value of CRC\_Time\_Flags

EthTSynCrcTimeFlagsTxSecured.

**7.6.3.3.2 AUTOSAR TLV** *Sub-TLV***: Status secured**

CRC\_Time\_Flags contains BitMask 0x01

CRC\_Time\_Flags contains BitMask 0x04

CRC\_Time\_Flags contains BitMask 0x10 5. the DataID (refer to **[\[SWS\\_EthTSyn\\_00097\]](#page-39-0)**)

) acc. to the rule in the table below and the DataID.

If CRC\_Time\_Flags is set to 1 Follow\_Up

BitMask 0x01 messageLength n.a. BitMask 0x02 n.a. n.a. BitMask 0x04 correctionField n.a. BitMask 0x08 n.a. n.a. BitMask 0x10 sequenceId n.a. BitMask 0x20 n.a. n.a. BitMask 0x40 n.a. n.a. BitMask 0x80 n.a. n.a.

42 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Note:** CRC\_Time\_Flags has the same value as the configuration item

If EthTSynGlobalTimeTxCrcSecured (**[ECUC\\_EthTSyn\\_00039 :](#page-92-3)** ) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_Status by

If EthTSynGlobalTimeTxCrcSecured (**[ECUC\\_EthTSyn\\_00039 :](#page-92-3)** ) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_UserData by considering the contents of UserDataLength, UserByte\_0, UserByte\_1,

If EthTSynGlobalTimeTxCrcSecured (**[ECUC\\_EthTSyn\\_00039 :](#page-92-3)** ) is set to CRC\_SUPPORTED, the Time Master shall calculate the *CRC* for CRC\_OFS by considering the contents of OfsTimeDomain, OfsTimeSec, OfsTimeNSec, Status, UserDataLength, UserByte\_0, UserByte\_1, UserByte\_2 and

For each transmission of a Time Synchronization message, the EthTSyn module

2. If Follow\_Up: Calculate Follow\_Up.preciseOriginTimestamp and

4. If Follow\_Up: Calculate AUTOSAR *TLV* (configuration dependent)

5. Copy all data to the appropriate position within the related message

considering the contents of Status and DataID (in this order).

**7.6.3.3.3 AUTOSAR TLV** *Sub-TLV***: UserData secured**

UserByte\_2 and DataID (in this order).

**7.6.3.3.4 AUTOSAR TLV** *Sub-TLV***: OFS secured**

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062, SRS\_StbM\_20063)

Message Header inclusive correctionField

<span id="page-42-0"></span>⌋(SRS\_StbM\_20061, SRS\_StbM\_20062, SRS\_StbM\_20063)

a. Calculate *CRC* (configuration dependent)

**[SWS\_EthTSyn\_00101]**⌈

**[SWS\_EthTSyn\_00102]**⌈

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20061)

**[SWS\_EthTSyn\_00103]**⌈

DataID (in this order).

**7.6.3.4 Message Assembling**

**7.7 Acting as Time Slave**

shall assemble the message as follows:

1. If Sync: Calculate Message Header

3. If Follow\_Up: Calculate IEEE *TLV*

**[SWS\_EthTSyn\_00104]**⌈

43 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this Time Base.

The Time Slave shall support the reception of Sync and Follow\_Up according [\[12\]](#page-7-4) as well as the transmission and reception of Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up (**[\[SWS\\_EthTSyn\\_00003\]](#page-19-2)**, **[\[SWS\\_EthTSyn\\_00004\]](#page-19-3)**).

On invocation of EthTSyn\_RxIndication the ingress time stamp shall be retrieved for Sync via EthIf\_GetIngressTimeStamp() from the EthIf used for reception delay compensation of the time synchronization process according to [Figure 19,](#page-71-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set to

On invocation of EthTSyn\_RxIndication a reference time shall be retrieved for Sync via StbM\_GetCurrentTimeRaw()from the StbM used for reception delay compensation of the time synchronization process according to [Figure 19,](#page-71-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set to

On invocation of EthTSyn\_RxIndication()a reference time shall be retrieved for Follow\_Up via EthIf\_GetCurrentTime()from the EthIf used for reception delay compensation of the time synchronization process according to [Figure 19,](#page-71-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is set to

On invocation of EthTSyn\_RxIndication()a reference time difference shall be retrieved for Follow\_Up via StbM\_GetCurrentTimeDiff()from the StbM used for reception delay compensation of the time synchronization process according to [Figure 19,](#page-71-1) if EthTSynHardwareTimestampSupport (**[ECUC\\_EthTSyn\\_00018 :](#page-79-0)** ) is

<span id="page-43-0"></span>**7.7.1 Message processing**

**[SWS\_EthTSyn\_00023]**⌈

**[SWS\_EthTSyn\_00128]**⌈

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

⌋(SRS\_StbM\_20048)

set to FALSE.

⌋(SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00025]**⌈

between the Sync and its Follow\_Up.

⌋(SRS\_StbM\_20048, SRS\_StbM\_20051)

Sync). A value of 0 deactivates this timeout observation.

**[SWS\_EthTSyn\_00179]**⌈

**[SWS\_EthTSyn\_00024]**⌈

**[SWS\_EthTSyn\_00180]**⌈

TRUE.

FALSE.

TRUE.

44 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

For each configured Time Slave the EthTSyn module shall observe the reception timeout EthTSynGlobalTimeFollowUpTimeout (**[ECUC\\_EthTSyn\\_00007 :](#page-99-0)** )

If the reception timeout occurs, the sequence shall be reset (i.e. waiting for a new

**Note:** A timeout is detected when receiving the next subsequent Sync before receiving the Follow\_Up belonging to the Sync before. The general timeout monitoring for the Time Base update is located in the StbM and not in the provider

For a valid Follow\_Up a new Global Time value shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime(), according to [Figure 19,](#page-71-1) where the value pointed by timeStampPtr given within

**Note:** The Pdelay value is not influenced by a RateRatio acc to [\[12\]](#page-7-4) Note-2 of

On an invocation of StbM\_BusSetGlobalTime() the current Pdelay value shall

When providing a new time to the StbM by calling StbM\_BusSetGlobalTime(), EthTSyn shall set the SYNC\_TO\_GATEWAY bit in timeBaseStatus (structure member, which is referenced by the parameter timeStampPtr), according to the *SGW* value (refer to **[\[SWS\\_EthTSyn\\_00156\]](#page-46-0)**). The remaining status bits shall be set

If EthTSynMasterSlaveConflictDetection (**[ECUC\\_EthTSyn\\_00075 :](#page-80-1)** ) is set to TRUE and if the Time Slave receives a Sync frame with different sourcePortIdentity (i.e. different MAC addresses), it shall report a runtime error by calling Det\_ReportRuntimeError(ETHTSYN\_E\_TSCONFLICT) and discard

modules.

**[SWS\_EthTSyn\_00052]**⌈

preciseOriginTimestamp,

correctionField,

the Sync reception delay. ⌋(SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00150]**⌈

**[SWS\_EthTSyn\_00129]**⌈

⌋(SRS\_StbM\_20058)

⌋(SRS\_StbM\_20051)

**[SWS\_EthTSyn\_00146]**⌈

the received Sync frame. ⌋(SRS\_StbM\_20051)

**[SWS\_EthTSyn\_00105]**⌈

**7.7.1.1 Runtime Error detection**

to 0.

Pdelay and

StbM\_BusSetGlobalTime() considers the sum of:

be passed by the parameter measureDataPtr->PathDelay.

<span id="page-44-0"></span>**7.7.2 Message Field Validation and Disassembling**

chapter 11.2.15.2.4 "computePropTime():".

45 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE,

EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) shall be considered.

Sub-TLV.Type

n.a.

**0x51**

**0x61**

**0x34**

Sub-TLV.Type

n.a.

**0x51**

**0x61**

**0x34**

secured

*CRC* secured

*CRC* secured

Sub-TLV: Status is not

Sub-TLV: UserData is not

Sub-TLV: OFS is not *CRC*

secured

*CRC* secured

*CRC* secured

Sub-TLV: Status is not

Sub-TLV: UserData is not

Sub-TLV: OFS is not *CRC*

If EthTSynMessageCompliance (**[ECUC\\_EthTSyn\\_00029 :](#page-80-0)** ) is set to FALSE, a

The *CRC* of the Follow\_Up *TLV* shall be validated, depending on EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) and the

EthTSynRxCrcValidated CRC\_VALIDATED CRC\_NOT\_VALIDATED **0x28**

**0x50**

**0x60**

**0x44**

EthTSynRxCrcValidated CRC\_IGNORED

**0x28**

**0x50**

**0x60**

**0x44**

secured

secured

secured

secured

is *CRC* secured

*CRC* secured

The *CRC* of the Follow\_Up *TLV* shall be ignored, if EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) is set to CRC\_IGNORED and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type contains any of the following defined

Sub-TLV: Time Secured

Sub-TLV: Status is *CRC*

Sub-TLV: UserData is

Sub-TLV: OFS is *CRC*

Sub-TLV: Time Secured

Sub-TLV: Status is *CRC*

Sub-TLV: UserData is

Sub-TLV: OFS is *CRC*

is *CRC* secured

*CRC* secured

Time Slave shall check if an AUTOSAR *TLV* in the Follow\_Up frame exists.

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062, SRS\_StbM\_20063)

Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type acc. to:

⌋(SRS\_StbM\_20061)

**[SWS\_EthTSyn\_00106]**⌈

**[SWS\_EthTSyn\_00107]**⌈

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20061)

**[SWS\_EthTSyn\_00109]**⌈

values:

**[SWS\_EthTSyn\_00108]**⌈

46 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The *CRC* of the Follow\_Up *TLV* shall be either validated or not validated, if EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) is set to CRC\_OPTIONAL

Sub-TLV.Type

*CRC* shall be validated *CRC* shall not be validated

n.a.

**0x51**

**0x61**

**0x34**

secured

*CRC* secured

*CRC* secured

and the Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type contains any of the following

Sub-TLV: Time Secured

Sub-TLV: Status is *CRC*

Sub-TLV: UserData is

Sub-TLV: OFS is *CRC*

is *CRC* secured

*CRC* secured

The *SGW* value (Time Gateway synchronization status) shall be retrieved from the Status element of the AUTOSAR *Sub-TLV*: Status resp. the AUTOSAR *Sub-TLV*:

If the *SGW* value is set to *SyncToSubDomain*, the SYNC\_TO\_GATEWAY bit within

The receiver of an Offset Time Base (Time Slave) shall perform the following steps to

1. Retrieve second portion of the Offset Time Base from OfsTimeSec element

3. Forward the new Offset Time to the StbM via StbM\_BusSetGlobalTime(),

2. Retrieve nanosecond portion of the Offset Time Base from OfsTimeNSec

timeBaseStatus shall be set. Otherwise, it shall be zero.

of the corresponding AUTOSAR *Sub-TLV*: OFS.

element of the corresponding AUTOSAR *Sub-TLV*: OFS.

EthTSynRxCrcValidated CRC\_OPTIONAL

**0x28**

**0x50**

**0x60**

**0x44**

secured

secured

defined values:

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20052)

⌋(SRS\_StbM\_20063)

⌋(SRS\_StbM\_20061)

<span id="page-46-1"></span>**7.7.2.3 CRC Validation**

**[SWS\_EthTSyn\_00111]**⌈

calculate the *CRC* if configured.

**7.7.2.2 OFS Calculation**

**[SWS\_EthTSyn\_00110]**⌈

calculate the Offset Time Base:

if successfully validated.

OFS.

**7.7.2.1 SGW Calculation**

<span id="page-46-0"></span>**[SWS\_EthTSyn\_00156]**⌈

47 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The function Crc\_CalculateCRC8H2F() as defined in [\[10\]](#page-7-5) shall be used to

AUTOSAR CP Release 4.3.1

Sub-TLV: Status is not

Sub-TLV: UserData is not

Sub-TLV: OFS is not *CRC*

Validate if EthTSynCrcFlagsRxValidated element is set to TRUE:

n.a. preciseOriginTimestamp

Follow\_Up Message Field

DataID = DataIDList[Follow\_Up.sequenceId mod 16], where DataIDList

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

If applying the *CRC* calculation on multibyte values, the byte order shall be such that

If applying the *CRC* calculation on multibyte message data, the byte order shall be in ascending order of the octets, i.e., the octet with the lowest offset shall be used first.

If EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* as defined in EthTSynCrcFlagsRxValidated (**[ECUC\\_EthTSyn\\_00050 :](#page-100-1)** ) acc. to the

Message Header

messageLength n.a.

domainNumber n.a.

correctionField n.a.

sourcePortIdentity n.a.

sequenceId n.a.

is given by configuration (**[ECUC\\_EthTSyn\\_00030 :](#page-83-1)** ) for the Follow\_Up.

the byte containing the most significant bit of the value shall be used first.

<span id="page-47-0"></span>**[SWS\_EthTSyn\_00112]**⌈

**[SWS\_EthTSyn\_00183]**⌈

**[SWS\_EthTSyn\_00185]**⌈

**[SWS\_EthTSyn\_00157]**⌈

EthTSynCrcMessageLength (**[ECUC\\_EthTSyn\\_00051 :](#page-101-0)** )

EthTSynCrcDomainNumber (**[ECUC\\_EthTSyn\\_00052 :](#page-101-1)** )

EthTSynCrcSequenceId (**[ECUC\\_EthTSyn\\_00055 :](#page-101-2)** )

⌋(SRS\_StbM\_20061)

**[SWS\_EthTSyn\_00113]**⌈

EthTSynCrcCorrectionField (**[ECUC\\_EthTSyn\\_00053 :](#page-100-2)** )

EthTSynCrcSourcePortIdentity (**[ECUC\\_EthTSyn\\_00054 :](#page-102-1)** )

EthTSynCrcPreciseOriginTimes

(**[ECUC\\_EthTSyn\\_00056 :](#page-101-3)** )

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20061)

following rule:

tamp

⌋(SRS\_StbM\_20061)

The DataID shall be calculated as:

of data elements of Time Synchronization messages.

**7.7.2.3.1 AUTOSAR TLV** *Sub-TLV***: Time Secured**

Element Follow\_Up

48 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_Time\_0 by considering the contents of CRC\_Time\_Flags itself, the contents of

For CRC\_Time\_0 verification required contents:

n.a. preciseOriginTimestamp

For CRC\_Time\_1 verification required contents:

Follow\_Up Message Field

the dependent fields as defined in EthTSynCrcFlagsRxValidated

Follow\_Up Message Header

n.a. n.a.

domainNumber n.a.

n.a. n.a.

sourcePortIdentity n.a.

n.a. n.a.

The data elements used for the calculation and thus validation of the *CRC* shall apply

2. the domainNumber inside the Follow\_Up Message Header, if EthTSynCrcDomainNumber (**[ECUC\\_EthTSyn\\_00052 :](#page-101-1)** ) is set to TRUE 3. the sourcePortIdentity inside the Follow\_Up Message Header, if EthTSynCrcSourcePortIdentity (**[ECUC\\_EthTSyn\\_00054 :](#page-102-1)** ) is set to

4. the preciseOriginTimestamp inside the Follow\_Up Message Field, if EthTSynCrcPreciseOriginTimestamp (**[ECUC\\_EthTSyn\\_00056 :](#page-101-3)** ) is set

(**[ECUC\\_EthTSyn\\_00050 :](#page-100-1)** ) acc. to the rule in the table below and the DataID.

If EthTSynCrcFlagsRxValidated

EthTSynCrcMessageLength (**[ECUC\\_EthTSyn\\_00051 :](#page-101-0)** )

EthTSynCrcDomainNumber (**[ECUC\\_EthTSyn\\_00052 :](#page-101-1)** )

EthTSynCrcSequenceId (**[ECUC\\_EthTSyn\\_00055 :](#page-101-2)** )

tamp

the following order:

TRUE

to TRUE

⌋(SRS\_StbM\_20061)

**[SWS\_EthTSyn\_00114]**⌈

element is set to TRUE:

If EthTSynCrcFlagsRxValidated

EthTSynCrcMessageLength (**[ECUC\\_EthTSyn\\_00051 :](#page-101-0)** )

EthTSynCrcDomainNumber (**[ECUC\\_EthTSyn\\_00052 :](#page-101-1)** )

EthTSynCrcCorrectionField (**[ECUC\\_EthTSyn\\_00053 :](#page-100-2)** )

EthTSynCrcSourcePortIdentity (**[ECUC\\_EthTSyn\\_00054 :](#page-102-1)** )

EthTSynCrcPreciseOriginTimes

1. the value of CRC\_Time\_Flags

5. the DataID (refer to **[\[SWS\\_EthTSyn\\_00112\]](#page-47-0)**)

If EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) is set to

the dependent fields as defined in EthTSynCrcFlagsRxValidated

EthTSynCrcCorrectionField correctionField n.a.

CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_Time\_1 by considering the contents of CRC\_Time\_Flags itself, the contents of

(**[ECUC\\_EthTSyn\\_00050 :](#page-100-1)** ) acc. to the rule in the table below and the DataID.

(**[ECUC\\_EthTSyn\\_00056 :](#page-101-3)** )

element is set to TRUE:

49 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Follow\_Up Message Header

messageLength n.a.

n.a. n.a.

AUTOSAR CP Release 4.3.1

Follow\_Up Message Field

n.a. n.a.

sequenceId n.a.

n.a. n.a.

The data elements used for the calculation and thus validation of the *CRC* shall apply

EthTSynCrcSequenceId (**[ECUC\\_EthTSyn\\_00055 :](#page-101-2)** ) is set to TRUE

If EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for

CRC\_Status by considering the contents of Status and DataID (in this order).

CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_UserData by considering the contents of UserDataLength, UserByte\_0,

2. the messageLength inside the Follow\_Up Message Header, if EthTSynCrcMessageLength (**[ECUC\\_EthTSyn\\_00051 :](#page-101-0)** ) is set to TRUE 3. the correctionField inside the Follow\_Up Message Header, if EthTSynCrcCorrectionField (**[ECUC\\_EthTSyn\\_00053 :](#page-100-2)** ) is set to TRUE 4. the sequenceId inside the Follow\_Up Message Header, if

(**[ECUC\\_EthTSyn\\_00053 :](#page-100-2)** ) EthTSynCrcSourcePortIdentity (**[ECUC\\_EthTSyn\\_00054 :](#page-102-1)** )

EthTSynCrcPreciseOriginTimes

1. the value of CRC\_Time\_Flags

5. the DataID (refer to **[\[SWS\\_EthTSyn\\_00112\]](#page-47-0)**)

**7.7.2.3.2 AUTOSAR TLV** *Sub-TLV***: Status secured**

**7.7.2.3.3 AUTOSAR TLV** *Sub-TLV***: UserData secured**

UserByte\_1, UserByte\_2 and DataID (in this order).

**7.7.2.3.4 AUTOSAR TLV** *Sub-TLV***: OFS secured**

UserByte\_2 and DataID (in this order). ⌋(SRS\_StbM\_20061, SRS\_StbM\_20063)

If EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) is set to

(**[ECUC\\_EthTSyn\\_00056 :](#page-101-3)** )

EthTSynCrcSequenceId (**[ECUC\\_EthTSyn\\_00055 :](#page-101-2)** )

tamp

the following order:

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20061)

⌋(SRS\_StbM\_20061)

**[SWS\_EthTSyn\_00117]**⌈

**[SWS\_EthTSyn\_00115]**⌈

**[SWS\_EthTSyn\_00116]**⌈

50 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

If EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) is set to CRC\_VALIDATED or CRC\_OPTIONAL, the Time Slave shall validate the *CRC* for CRC\_OFS by considering the contents of OfsTimeDomain, OfsTimeSec, OfsTimeNSec, Status, UserDataLength, UserByte\_0, UserByte\_1,

If the Type of a *Sub-TLV* cannot be recognized at the receiver side, it shall be

**Note:** The Length field of each *Sub-TLV* is always at the same position within each *Sub-TLV*. It will be used to jump over the unknown *Sub-TLV* to the next Type field.

For each received Time Synchronization message, the EthTSyn module shall

1. If Follow\_Up: The sequenceId of the Follow\_Up matches the

depending on configuration of EthTSynRxCrcValidated

2. If Follow\_Up: Follow\_Up.TLV[AUTOSAR].Sub-TLV.Type matches

3. The Time Domain matches to the defined Time Domain range for each

5. If Follow\_Up: The range of the element OfsTimeNSec of the AUTOSAR

6. If Follow\_Up: All *CRC's* (including DataID) matching depending on the

For each received Time Synchronization message, the EthTSyn module shall

4. The Time Domain matches to one of the configured Time Domains.

EthTSynCrcFlagsRxValidated (**[ECUC\\_EthTSyn\\_00050 :](#page-100-1)** ).

disassemble the message after successful validation **[\[SWS\\_EthTSyn\\_00119\]](#page-50-1)**.

In a time aware Ethernet network, two basic HW types of control units exists:

<span id="page-50-2"></span>2. Time Gateways, resp. Time Aware Bridges, where the local Ethernet-

domainNumber resp. to the element OfsTimeDomain of the AUTOSAR *Sub-*

configuration of EthTSynRxCrcValidated (**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** ) and

ignored and the next subsequent *Sub-TLV* shall be evaluated. ⌋(SRS\_StbM\_20061, SRS\_StbM\_20062, SRS\_StbM\_20063)

validate the message as follows (all conditions must match):

sequenceId of the corresponding Sync.

*TLV*: OFS (configuration dependent).

*Sub-TLV*: OFS matches the defined range of StbM\_TimeStampType.nanoseconds.

⌋(SRS\_StbM\_20061, SRS\_StbM\_20062, SRS\_StbM\_20063)

<span id="page-50-0"></span>⌋(SRS\_StbM\_20061, SRS\_StbM\_20062, SRS\_StbM\_20063)

<span id="page-50-3"></span>1. Endpoints directly working on a local Ethernet-Controller

Controller connects to an external Switch device.

The extension "Time measurement with Switches" focusses on [2.](#page-50-2)

**7.8 Time measurement with Switches**

(**[ECUC\\_EthTSyn\\_00049 :](#page-99-1)** )

**7.7.2.4 Message Disassembling**

**[SWS\_EthTSyn\_00118]**⌈

<span id="page-50-1"></span>**[SWS\_EthTSyn\_00119]**⌈

**[SWS\_EthTSyn\_00120]**⌈

51 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

A Switch device leads to additional delays, which have to be considered for the calculation of the Synchronized Time Base. Additionally, the support of time stamping in HW is a Switch-Port specific feature, which leads to an extension of the used

function APIs. These APIs enabling a Switch port specific detection of ingress and

If the Switch Management and Global Time support is implemented as a part of the program running on the Switch HW, this will not be considered by [2.](#page-50-2) For this case,

Time measurement with Switches supports the use case "Time Aware Bridge with

egress messages together with a given timestamp, if enabled.

the behavior can be seen as described in [1.](#page-50-3)

GTM as Management CPU" like shown in [Figure 9.](#page-51-0)

<span id="page-51-0"></span>**Figure 9: Time Aware Bridge with GTM as Management CPU**

GTM not as Management CPU" like shown in [Figure 10.](#page-52-2)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

**[SWS\_EthTSyn\_00054]**⌈

**[SWS\_EthTSyn\_00053]**⌈

52 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Time measurement with Switches supports the use case "Time Aware Bridge with

53 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**7.8.2 Use case "Time Aware Bridge with GTM as Management CPU"**

<span id="page-52-2"></span>**Figure 10: Time Aware Bridge with GTM not as Management CPU**

**7.8.1 Pdelay and Time Synchronization measurement point**

The path delay measurement will be done always as Port-to-Port measurement like specified in in [\[12\]](#page-7-4) chapter 11.1.2 "Propagation delay measurement" for the device

The inner delay of the Ethernet path (Residence Time) is determined at the time where Sync is received and transmitted, by using the message specific ingress and

**Note:** This belongs to the fact, that the Residence Time might be discontinuous, depending on the current busload, while Sync messages are transmitted / received, the Switch HW architecture and the message forwarding method. A static delay measurement method for this part of the communication path might lead to an unprecise time measurement. Nevertheless, static Residence Time parameters are considered by this specification, to increase the performance while calculating the Global Time resp. the correctionField and the flexibility to support different Switch devices, such as Switches, which do not support time stamping on each

<span id="page-52-0"></span>⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

**[SWS\_EthTSyn\_00055]**⌈

external Ethernet path.

**[SWS\_EthTSyn\_00056]**⌈

egress timestamps.

<span id="page-52-1"></span>ingress or egress port.

**[SWS\_EthTSyn\_00057]**⌈

Time measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" following the given timestamping points like shown in

<span id="page-53-0"></span>**Figure 11: Sync/Follow\_Up message flow with Timestamping points for Sync for Time Aware** 

[Figure 11](#page-53-0) and [Figure 12.](#page-53-1)

**Bridge with GTM as Management CPU**

**Management CPU**

54 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-53-1"></span>**Figure 12: Pdelay message flow with Timestamping points for Time Aware Bridge with GTM as** 

**Note:** The picture in [Figure 11](#page-53-0) and [Figure 12](#page-53-1) shows an example Port selection as

Time measurement with Switches supporting the use case "Time Aware Bridge with GTM as Management CPU" considers the inner Switch delay by a modification of the correctionField as well as Pdelay timestamping for requestReceiptTimestamp and responseOriginTimestamp like shown in

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

<span id="page-54-1"></span>**[SWS\_EthTSyn\_00166]**⌈

in [Figure 13.](#page-54-0)

simplification.

[Figure 13.](#page-54-0)

**[SWS\_EthTSyn\_00058]**⌈

55 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-54-0"></span>**Figure 13: Timestamping sequence for Time Aware Bridge with GTM as Management CPU**

**Note:** The calculation in [Figure 13](#page-54-0) shows an example Port selection as simplification.

If EthTSynGlobalTimeUplinkToTxSwitchResidenceTime (**[ECUC\\_EthTSyn\\_00061 :](#page-79-1)** ) is set to 0, EthTSyn shall ignore this parameter and measure the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3** – **T2**)) by using always the ingress (**T2**) and egress (**T3**) timestamp as given

If EthTSynGlobalTimeUplinkToTxSwitchResidenceTime (**[ECUC\\_EthTSyn\\_00061 :](#page-79-1)** ) is greater than 0, EthTSyn shall use this parameter as value for the inner delay of the Switch egress Ethernet path (Uplink to Tx Residence Time (**T3** – **T2**)) instead of using the measurement method described in

**7.8.3 Use case "Time Aware Bridge with GTM not as Management CPU"**

Time measurement with Switches supporting the use case "Time Aware Bridge with GTM not as Management CPU" following the given timestamping points like shown in

**[SWS\_EthTSyn\_00167]**⌈

**[\[SWS\\_EthTSyn\\_00166\]](#page-54-1)**.

**[SWS\_EthTSyn\_00059]**⌈

[Figure 14](#page-55-1) and [Figure 15.](#page-56-0)

<span id="page-55-0"></span>⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

**Bridge with GTM not as Management CPU**

56 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-55-1"></span>**Figure 14: Sync/Follow\_Up message flow with Timestamping points for Sync for Time Aware** 

57 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

3. the correctionField inside the Follow\_Up Message Header

<span id="page-56-0"></span>**Figure 15: Pdelay message flow with Timestamping points for Time Aware Bridge with GTM** 

**Note:** The pictures in [Figure 14](#page-55-1) and [Figure 15](#page-56-0) show an example Port selection as

Time measurement with Switches supporting the use case "Time Aware Bridge with GTM not as Management CPU" considers the inner Switch delay by a modification of the correctionField as well as Pdelay timestamping for requestReceiptTimestamp and responseOriginTimestamp like shown in

If the Follow\_Up message contains an AUTOSAR *TLV*, which contains a *Sub-TLV*: Time Secured it shall be checked, if the element CRC\_Time\_Flags contains

If this bit is set then the validation of the CRC\_Time\_1 element shall be done as

The data elements used for the calculation and thus validation of the *CRC*

2. the messageLength inside the Follow\_Up Message Header, if the

4. the sequenceId inside the Follow\_Up Message Header, if the element

BitMask 0x04 (i.e., the content of correctionField is *CRC* protected).

The *CRC* Validation shall be done as specified in section [7.7.2.3.](#page-46-1)

element CRC\_Time\_Flags contains BitMask 0x01

CRC\_Time\_Flags contains BitMask 0x10 5. the DataID (refer to **[\[SWS\\_EthTSyn\\_00112\]](#page-47-0)**)

shall be applied with the following order: 1. the value of CRC\_Time\_Flags

**not as Management CPU**

**[SWS\_EthTSyn\_00060]**⌈

simplification.

[Figure 16.](#page-57-0)

follows:

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

If the validation fails, the Follow\_Up message shall be dropped instead of being

If the validation is successful, the correctionField shall be modified and the element CRC\_Time\_1 inside the *Sub-TLV*: Time Secured shall be calculated due to the content of the CRC\_Time\_Flags element acc. to the section below the table in

forwarded.

**[\[SWS\\_EthTSyn\\_00100\]](#page-41-0)**.

58 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-57-0"></span>**Figure 16: Timestamping sequence for Time Aware Bridge with GTM not as Management CPU**

**Note:** The calculation in [Figure 16](#page-57-0) shows an example Port selection as simplification.

If EthTSynGlobalTimeRxToUplinkSwitchResidenceTime (**[ECUC\\_EthTSyn\\_00060 :](#page-78-2)** ) is set to 0, EthTSyn shall ignore this parameter and measure the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (**T5** – **T4**)) by using always the ingress (**T4**) and egress (**T5**) timestamp as given

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

<span id="page-57-1"></span>**[SWS\_EthTSyn\_00168]**⌈

in [Figure 16.](#page-57-0)

If EthTSynGlobalTimeRxToUplinkSwitchResidenceTime (**[ECUC\\_EthTSyn\\_00060 :](#page-78-2)** ) is greater than 0, EthTSyn shall use this parameter as value for the inner delay of the Switch ingress Ethernet path (Rx to Uplink Residence Time (**T5** – **T4**)) instead of using the measurement method described in

If EthTSynGlobalTimeRxToUplinkSwitchResidenceTime (**[ECUC\\_EthTSyn\\_00060 :](#page-78-2)** ) and

(**[ECUC\\_EthTSyn\\_00061 :](#page-79-1)** ) are set to 0, EthTSyn shall ignore both parameter and measure the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (**T7** – **T4**)) by using always the ingress (**T4**) and

If EthTSynGlobalTimeRxToUplinkSwitchResidenceTime (**[ECUC\\_EthTSyn\\_00060 :](#page-78-2)** ) and

(**[ECUC\\_EthTSyn\\_00061 :](#page-79-1)** ) are greater than 0, EthTSyn shall use the sum of both parameter for the value of the inner delay of the Switch ingress and egress Ethernet path (Rx to Uplink and Uplink to Tx Residence Time (**T7** – **T4**)) instead of using the

**Note:** A separate Uplink to Tx Residence Time (**T7** – TUplinkMmCpu) replacement by using EthTSynGlobalTimeUplinkToTxSwitchResidenceTime might be also

This chapter lists and classifies all errors, which can be detected by this software module. Each error is classified to relevance (development / production) and the related error code (unique label for the error). For development errors, this table also

On errors and exceptions, the EthTSyn module shall not modify its current module

EthTSynGlobalTimeUplinkToTxSwitchResidenceTime

EthTSynGlobalTimeUplinkToTxSwitchResidenceTime

measurement method described in **[\[SWS\\_EthTSyn\\_00169\]](#page-58-1)**.

<span id="page-58-0"></span>possible, but is not considered by the scenario given in [Figure 16.](#page-57-0)

specifies the unique values, which corresponds to the error codes.

**[SWS\_EthTSyn\_00171]**⌈

**[\[SWS\\_EthTSyn\\_00168\]](#page-57-1)**.

<span id="page-58-1"></span>**[SWS\_EthTSyn\_00169]**⌈

**[SWS\_EthTSyn\_00170]**⌈

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

egress (**T7**) timestamp as given in [Figure 16.](#page-57-0) ⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

⌋(SRS\_StbM\_20048, SRS\_StbM\_20059)

state but shall simply report the error event. ⌋(SRS\_StbM\_20051, SRS\_BSW\_00323)

**7.9 Error Classification**

**[SWS\_EthTSyn\_00029]**⌈

59 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

ETHTSYN\_E\_UNINIT 0x20

ETHTSYN\_E\_CTRL\_IDX 0x22

The detection of development errors is configurable (refer (**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** 

*Type or error Related error code Value [hex]*

EthTSyn initialization failed ETHTSYN\_E\_INIT\_FAILED 0x21

API called with invalid pointer ETHTSYN\_E\_PARAM\_POINTER 0x23 API called with invalid parameter ETHTSYN\_E\_PARAM 0x24

*Type or error Related error code Value [hex]*

Time Master conflict ETHTSYN\_E\_TMCONFLICT 0x01 Time Slave conflict ETHTSYN\_E\_TSCONFLICT 0x02

<span id="page-59-1"></span>⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00323)

<span id="page-59-0"></span>**7.9.1 Development Errors**

**[SWS\_EthTSyn\_00030]**⌈

**7.9.2 Runtime Errors**

<span id="page-59-2"></span>⌋(SRS\_BSW\_00385)

**7.9.3 Transient Faults**

<span id="page-59-3"></span>No Transient Faults defined.

**7.9.4 Production Errors**

<span id="page-59-4"></span>No Production Errors defined.

**7.9.5 Extended Production Errors**

No Extended Production Errors defined.

**[SWS\_EthTSyn\_00144]**⌈

EthTSyn shall use following runtime errors:

API service used in un-initialized

API called with invalid controller

EthTSyn shall use following development errors:

)).

state

index

60 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

<span id="page-60-0"></span>**8 API specification**

**8.1.1 Imported types** 

**[SWS\_EthTSyn\_00031]** ⌈

*Module Imported Type* ComStack\_Types BufReq\_ReturnType EthSwt EthSwt\_MgmtInfoType Eth\_GeneralTypes EthTrcv\_LinkStateType

> Eth\_BufIdxType Eth\_DataType Eth\_FrameType

StbM StbM\_MeasurementType

<span id="page-60-3"></span>⌋ (SRS\_StbM\_20048, SRS\_StbM\_20059)

Std\_Types Std\_ReturnType

**8.1.2 Type definitions**

**[SWS\_EthTSyn\_00032]** ⌈

⌋ (SRS\_StbM\_20048)

*Type:* Structure

**8.1.2.1 EthTSyn\_ConfigType**

*Name:* EthTSyn\_ConfigType

Ethernet.

**8.1.2.2 EthTSyn\_TransmissionModeType**

Eth\_TimeStampQualType Eth\_TimeStampType

StbM\_TimeBaseStatusType StbM\_TimeStampRawType StbM\_TimeStampType StbM\_UserDataType

Std\_VersionInfoType

*Element:* void implementation

StbM\_SynchronizedTimeBaseType

In this section all types included from the following files are listed:

<span id="page-60-2"></span><span id="page-60-1"></span>**8.1 API**

61 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

specific

Global Time Synchronization over Ethernet.

*Description:* This is the base type for the configuration of the Global Time Synchronization over

--

A pointer to an instance of this structure will be used in the initialization of the

The content of this structure is defined in chapter 10 Configuration specification.

**[SWS\_EthTSyn\_00033]** ⌈

⌋ (SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00034]** ⌈

<span id="page-61-0"></span>⌋ (SRS\_StbM\_20048)

**8.1.3.1 EthTSyn\_Init**

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20048)

See section [7.2](#page-17-2) for details.

**[SWS\_EthTSyn\_00036]** ⌈

**8.1.3.2 EthTSyn\_GetVersionInfo**

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_EthTSyn\_00035]** ⌈ *Service name:* EthTSyn\_Init

*Syntax:* void EthTSyn\_Init(

None

)

**8.1.3 Function definitions**

*Type:* Enumeration

*Type:* Enumeration

**8.1.2.3 EthTSyn\_SyncStateType**

*Name:* EthTSyn\_SyncStateType

*Name:* EthTSyn\_TransmissionModeType

*Range:* ETHTSYN\_TX\_OFF 0x00 Transmission Disabled

*Range:* ETHTSYN\_SYNC 0x00 Ethernet time synchronous

ETHTSYN\_UNSYNC.

*Description:* Handles the enabling and disabling of the transmission mode

ETHTSYN\_TX\_ON 0x01 Transmission Enabled

ETHTSYN\_UNSYNC 0x01 Ethernet not time synchronous ETHTSYN\_UNCERTAIN 0x02 Ethernet Sync state uncertain

*Description:* Depending on the HW, quality information regarding the evaluated Sync state

const EthTSyn\_ConfigType\* configPtr

*Parameters (in):* configPtr Pointer to selected configuration structure

*Description:* This function initializes the Time Synchronization over Ethernet.

shall discard the time synchronous information.

ETHTSYN\_NEVERSYNC 0x03 No Sync message received between EthTSyn\_Init() and current requested state.

might be supported. If not supported, the value shall be always ETHTSYN\_SYNC. For ETHTSYN\_UNSYNC and ETHTSYN\_UNCERTAIN values, the upper layer

Within this enumeration, ETHTSYN\_NEVERSYNC is having a higher priority than

62 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Service name:* EthTSyn\_GetVersionInfo

)

None

**8.1.3.3 EthTSyn\_SetTransmissionMode**

*Service name:* EthTSyn\_SetTransmissionMode

)

None

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Return value:* None

⌋ (SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00039]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20048)

the following reasons:

**[SWS\_EthTSyn\_00172]**⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void EthTSyn\_GetVersionInfo(

*Description:* Returns the version information of this module.

*Syntax:* void EthTSyn\_SetTransmissionMode( uint8 CtrlIdx,

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

EthTSyn\_TransmissionModeType Mode

CtrlIdx Index of the Ethernet controller

*Description:* This API is used to turn on and off the TX capabilities of the EthTSyn.

The function EthTSyn\_SetTransmissionMode() shall inform the DET, if

(**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** ) is set to TRUE) and if function call has failed because of

development error detection is enabled (EthTSynDevErrorDetect

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

callback functions shall be provided in the file *EthTSyn\_Cbk.h*.

Mode is invalid (ETHTSYN\_E\_PARAM)

<span id="page-62-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**8.1.4 Call-back notifications**

ETHTSYN\_TX\_ON

Mode ETHTSYN\_TX\_OFF

63 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

This is a list of functions provided for other modules. The function prototypes of the

**8.1.4.1 EthTSyn\_RxIndication**

*Service name:* EthTSyn\_RxIndication

)

None

frame.

⌋(SRS\_BSW\_00337, SRS\_BSW\_00323)

*Service name:* EthTSyn\_TxConfirmation

)

*Syntax:* void EthTSyn\_TxConfirmation(

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx

BufIdx Index of the buffer resource

**8.1.4.2 EthTSyn\_TxConfirmation**

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

*Syntax:* void EthTSyn\_RxIndication(

uint8 CtrlIdx,

uint16 LenByte

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr,

CtrlIdx Index of the Ethernet controller

FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

header is not provided).

LenByte Length of received data.

order) of received Ethernet frame

*Description:* By this API service the EthTSyn gets an indication and the data of a received

The callback function EthTSyn\_RxIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** ) is set to TRUE) and if the function call has failed because

DataPtr or PhysAddrPtr is invalid (ETHTSYN\_E\_PARAM\_POINTER)

PhysAddrPtr pointer to Physical source address (MAC address in network byte

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

**[SWS\_EthTSyn\_00040]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00041]**⌈

of the following reasons:

**[SWS\_EthTSyn\_00042]** ⌈

*Service ID[hex]:* 0x07

*Sync/Async:* Synchronous *Reentrancy:* Dont care

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

64 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Parameters (in):* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00175]**⌈

**[SWS\_EthTSyn\_00043]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

⌋ (SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00174]**⌈

**[SWS\_EthTSyn\_91000]** ⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

*Service name:* EthTSyn\_TrcvLinkStateChg

**8.1.4.3 EthTSyn\_TrcvLinkStateChg**

)

None

⌋(SRS\_BSW\_00323, SRS\_BSW\_00337)

**8.1.4.4 EthTSyn\_SwitchMgmtInfoIndication**

*Service name:* EthTSyn\_SwitchMgmtInfoIndication

*Return value:* Std\_ReturnType E\_OK: successful

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

*Syntax:* void EthTSyn\_SwitchMgmtInfoIndication( uint8 CtrlIdx, uint8\* DataPtr,

*Description:* Confirms the transmission of an Ethernet frame

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

*Syntax:* Std\_ReturnType EthTSyn\_TrcvLinkStateChg( uint8 CtrlIdx,

The function EthTSyn\_TxConfirmation() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** )

EthTrcv\_LinkStateType TrcvLinkState

CtrlIdx Index of the Ethernet controller TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN

*Description:* Allows resetting state machine in case of unexpected Link loss to avoid inconsistent Sync and Follow\_Up sequences

is set to TRUE) and if function call has failed because of the following reasons:

The function EthTSyn\_TrcvLinkStateChg() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** )

ETHTRCV\_LINK\_STATE\_ACTIVE

E\_NOT\_OK: failed

is set to TRUE) and if function call has failed because of the following reasons:

65 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EthSwt\_MgmtInfoType\* MgmtInfoPtr

MgmtInfoPtr Management information if not NULL

*Description:* Ingress Switch management info indication redirected call to upper layers who

The callback function EthTSyn\_SwitchMgmtInfoIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** ) is set to TRUE) and if the function call has failed because

Interface

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

DataPtr Data pointer where the management information belongs

)

None

⌋ (SRS\_StbM\_20048, SRS\_StbM\_20059)

registered for the call.

CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

**8.1.4.5 EthTSyn\_SwitchEgressTimeStampIndication**

*Service name:* EthTSyn\_SwitchEgressTimeStampIndication

uint8 CtrlIdx, uint8\* DataPtr,

DataPtr Data pointer

DataPtr is invalid (ETHTSYN\_E\_PARAM\_POINTER)

*Syntax:* void EthTSyn\_SwitchEgressTimeStampIndication(

EthSwt\_MgmtInfoType\* MgmtInfoPtr, Eth\_TimeStampType\* TimeStampPtr

Ethernet Interface

*Description:* Delivers to upper layers an egress timestamp value from the Switch where

MgmtInfoPtr Management information TimeStampPtr Current timestamp

CtrlIdx Index of the Ethernet controller within the context of the

MgmtInfo refers. If the HW resolution is lower than the Eth\_TimeStampType

*Service ID[hex]:* 0x0a

*Parameters (out):* None

**[SWS\_EthTSyn\_00152]**⌈

of the following reasons:

**[SWS\_EthTSyn\_91001]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

⌋ (SRS\_StbM\_20048, SRS\_StbM\_20059)

*Return value:* void --

⌋(SRS\_BSW\_00337)

*Return value:* void --

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

66 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

resolution resp. range, than the remaining bits will be filled with 0.

The callback function EthTSyn\_SwitchEgressTimeStampIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** ) is set to TRUE) and if the

function call has failed because of the following reasons: CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

**8.1.4.6 EthTSyn\_SwitchIngressTimeStampIndication**

*Service name:* EthTSyn\_SwitchIngressTimeStampIndication

uint8 CtrlIdx, uint8\* DataPtr,

DataPtr Data pointer

(ETHTSYN\_E\_PARAM\_POINTER)

⌋(SRS\_BSW\_00337, SRS\_BSW\_00323)

)

None

⌋ (SRS\_StbM\_20048, SRS\_StbM\_20059)

function call has failed because of the following reasons: CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

(ETHTSYN\_E\_PARAM\_POINTER)

⌋(SRS\_BSW\_00337, SRS\_BSW\_00323)

DataPtr, MgmtInfoPtr or TimeStampPtr is invalid

*Return value:* void --

DataPtr, MgmtInfoPtr or TimeStampPtr is invalid

*Syntax:* void EthTSyn\_SwitchIngressTimeStampIndication(

EthSwt\_MgmtInfoType\* MgmtInfoPtr, Eth\_TimeStampType\* TimeStampPtr

Ethernet Interface

*Description:* Delivers to upper layers an ingress timestamp value from the Switch where

MgmtInfoPtr Management information TimeStampPtr Current timestamp

CtrlIdx Index of the Ethernet controller within the context of the

MgmtInfo refers. If the HW resolution is lower than the Eth\_TimeStampType

resolution resp. range, than the remaining bits will be filled with 0.

The callback function EthTSyn\_SwitchIngressTimeStampIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (**[ECUC\\_EthTSyn\\_00002 :](#page-78-1)** ) is set to TRUE) and if the

**[SWS\_EthTSyn\_00177]**⌈

**[SWS\_EthTSyn\_91002]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

**[SWS\_EthTSyn\_00178]**⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

67 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

The Basic Software Scheduler directly calls these functions. The following functions shall have no return value and no parameters. All functions shall be non-reentrant.

*Description:* Main function for cyclic call / resp. Sync, Follow\_Up and Pdelay\_Req

In this section, all interfaces required by other modules are listed.

The frequency of invocations of EthTSyn\_MainFunction() is determined by the configuration parameter EthTSynMainFunctionPeriod (**[ECUC\\_EthTSyn\\_00012](#page-79-2)** 

<span id="page-67-0"></span>**8.1.5 Scheduled functions**

**8.1.5.1 EthTSyn\_MainFunction**

*Service name:* EthTSyn\_MainFunction

)

None

transmissions

*Syntax:* void EthTSyn\_MainFunction( void

**[SWS\_EthTSyn\_00044]** ⌈

*Service ID[hex]:* 0x09

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_StbM\_20048)

<span id="page-67-1"></span>⌋(SRS\_StbM\_20048)

**[SWS\_EthTSyn\_00045]**⌈

**8.1.6 Expected Interfaces**

**8.1.6.1 Mandatory Interfaces**

**8.1.6.2 Optional Interfaces**

**[SWS\_EthTSyn\_00047]** ⌈

the module.

There are no mandatory interfaces defined.

*API function Description*

*Parameters (inout):*

**[:](#page-79-2)** ).

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

68 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no

This section defines all interfaces that are required to fulfill an optional functionality of

Crc\_CalculateCRC8H2F This service makes a CRC8 calculation with the Polynomial 0x2F

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then this callout shall be called. EthIf\_EnableEgressTimeStamp Activates egress time stamping on a dedicated message object.

on Crc\_Length

Det\_ReportError Service to report development errors.

"disable" functionality, due to the fact, that the message type is

Eth\_TimeStampType resolution resp. range, the remaining bits will

frame that requires special treatment within the Switch. It has to be called between EthIf\_ProvideTxBuffer() and EthIf\_Transmit() of the

Time value to the StbM, which has been received from a bus.

Local Time of the referenced Time Base minus the time given by

Bases the status of the Offset Time Base itself and the status of

the underlying Synchronized Time Base is returned.

should be transmitted immediately in the subsequent

capability of the HW. Is the HW resolution is lower than the

It must be called within the TxConfirmation() function.

It must be called within the RxIndication() function.

always "time stamped" by network design.

EthIf\_GetCurrentTime Returns a time value out of the HW registers according to the

EthIf\_GetIngressTimeStamp Reads back the ingress time stamp on a dedicated message

EthIf\_ProvideTxBuffer Provides access to a transmit buffer of the specified Ethernet

EthIf\_SetSwitchMgmtInfo Provides additional management information along to an Ethernet

EthIf\_SwitchEnableTimeStamping Activates egress time stamping on a dedicated message object, addressed by CtrlIdx and BufIdx.

StbM\_BusSetGlobalTime Allows the Time Base Provider Modules to forward a new Global

StbM\_GetCurrentTime Returns a time value (Local Time Base derived from Global Time Base) in standard format. StbM\_GetCurrentTimeDiff Returns time difference of the nanoseconds part of the Virtual

the parameter givenTimeStamp.

EthIf\_Transmit Triggers transmission of a previously filled transmit buffer

StbM\_GetCurrentTimeRaw Returns nanosecond part of the Virtual Local Time of the referenced Time Base. StbM\_GetOffset Allows the Timesync Modules to get the current Offset Time and

StbM\_GetTimeBaseStatus Returns the detailed status of the Time Base. For Offset Time

StbM\_GetTimeBaseUpdateCounter Allows the Timesync Modules to detect, whether a Time Base

<Bus>TSyn\_MainFunction() cycle.

User Data.

⌋ (SRS\_StbM\_20048, SRS\_StbM\_20059)

EthIf\_GetEgressTimeStamp Reads back the egress time stamp on a dedicated message object.

be filled with 0.

object.

controller.

related frame.

69 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Note:** Please consider, that all sequence diagrams use case specific (Ethernet

EthTSyn EthIf Eth

EthIf\_EnableEgressTimeStamp(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType) :Std\_ReturnType

Eth\_EnableEgressTimestamp(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType) :Std\_ReturnType

[EthTSynHardwareTimestampSupport == TRUE]:

<span id="page-69-0"></span>**9 Sequence diagrams**

**9.1 EthIf\_EnableEgressTimeStamp**

**Figure 17: EthIf\_EnableEgressTimeStamp**

<span id="page-69-1"></span>controller w/o Switch).

70 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

«module» EthIf

<span id="page-70-0"></span>**9.2 Time Master Sync/Follow\_Up and Pdelay – Tx**

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_TimeStampType\*, StbM\_UserDataType\*)

StbM\_GetCurrentTimeRaw(Std\_ReturnType, [Type == Pdelay\_Req]:

[Type == (Sync && EthTimeGatewayMasterPort)]: StbM\_GetCurrentTimeDiff(Std\_ReturnType,

«module» EthTSyn

EthTSyn\_TxConfirmation(uint8, Eth\_BufIdxType)

TRUE]: EthIf\_GetEgressTimeStamp(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_TimeStampQualType\*, Eth\_TimeStampType\*)

FALSE]:

[Type == (Sync || Pdelay\_Req || Pdelay\_Resp)]:

[EthTSynHardwareTimestampSupport ==

[EthTSynHardwareTimestampSupport ==

[Type == (Sync || Pdelay\_Resp)]:

T1 = \*timeStampRawPtr givenTimeStamp = Tr,i

timeStampDiffPtr = (Ts,i - Tr,i)

«module» StbM

StbM\_SynchronizedTimeBaseType, StbM\_TimeStampRawType\*)

StbM\_SynchronizedTimeBaseType, StbM\_TimeStampRawType, StbM\_TimeStampRawType\*)

<span id="page-70-1"></span>**Figure 18: Time Master Sync/Follow\_Up and Pdelay – Tx**

71 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

For correctionField(i) calculation of Time Aware Bridges

\*timeStampPtr holds the timestamp on transmission of a Sync / Pdelay\_Resp message. Follow\_Up.correctionField = \*timeStampPtr - preciseOriginTimestamp; T3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = \*timeStampPtr.

Eth\_GetEgressTimeStamp(uint8, Eth\_BufIdxType, Eth\_TimeStampQualType\*, Eth\_TimeStampType\*)

«module» Eth

Eth\_ConvertTimeStamp( Eth\_TimeStampType\*, Eth\_TimeStampQualType\*)

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*,

Eth\_GetIngressTimeStamp(uint8, const Eth\_DataType\*, Eth\_TimeStampQualType\*, Eth\_TimeStampType\*)

Start time stamp for correctionField(i) calculation of Time Aware Bridges

One part of D = ((T4-T1) - (T3-T2)) / 2

«module» EthIf

uint16)

[Type == (Sync || Pdelay\_Req || Pdelay\_Resp)]:

[EthTSynHardwareTimestampSupport ==

[EthTSynHardwareTimestampSupport ==

[Type == (Pdelay\_Req)]:

Tr,i = \*timeStampRawPtr

timeStampDiffPtr = (T4-T1)

D = ((T4-T1) - (T3-T2)) / 2 [Type == (Pdelay\_Resp\_Follow\_Up]:

givenTimeStamp = T1

\*timeStampPtr holds the timestamp on reception of a Pdelay\_Req message. T2 = Pdelay\_Resp.requestReceiptTimestamp = \*timeStampPtr;

[Type == (Sync && EthTimeGatewaySlavePort)]:

<span id="page-71-0"></span>**9.3 Time Slave Sync/Follow\_Up and Pdelay – Rx**

«module» EthTSyn

> EthTSyn\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const uint8\*, uint16)

TRUE]: EthIf\_GetIngressTimeStamp(Std\_ReturnType,

FALSE]:

uint8, const Eth\_DataType\*, Eth\_TimeStampQualType\*, Eth\_TimeStampType\*)

«module» StbM

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_TimeStampType\*, StbM\_UserDataType\*)

StbM\_GetCurrentTimeDiff(Std\_ReturnType, [Type == (Pdelay\_Resp)]:

<span id="page-71-1"></span>**Figure 19: Time Slave Sync/Follow\_Up and Pdelay – Rx**

StbM\_GetCurrentTimeRaw(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_TimeStampRawType\*)

StbM\_SynchronizedTimeBaseType, StbM\_TimeStampRawType, StbM\_TimeStampRawType\*)

72 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» Eth

Eth\_ConvertTimeStamp( Eth\_TimeStampType\*, Eth\_TimeStampQualType\*)

<span id="page-72-0"></span>**9.4 Time measurement with Switches**

opt EthIf Tx Switch management info activation [EthIfSwitchManagementSupport == ON]

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON]

opt EthSwt Global Time Support [EthSwtGlobalTimeSupport == ON]

opt isGlobalTimeMaster

Switch-Port specific handling

> Switch-Port specific handling

ref

[EthIfSwitchManagementSupport == ON]

<span id="page-72-1"></span>**9.4.1 Time Aware Bridge with GTM as Management CPU – Tx**

StbM EthTSyn EthIf

[Type == Sync || Follow\_Up]:

EthIf\_SetSwitchMgmtInfo(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType, MgmtInfoPtr :EthSwt\_MgmtInfoType\*) :Std\_ReturnType

EthIf\_SwitchEnableTimeStamping(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType, MgmtInfo :EthSwt\_MgmtInfoType) :Std\_ReturnType

preciseOriginTimestamp; correctionField = T3-T2;

EthTSyn\_TxConfirmation(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType)

EthSwt\_MgmtInfoType, timeStampPtr :Eth\_TimeStampType)

Get Port ingress timestamp T2

Get Port egress timestamp T3

EthTSyn\_SwitchIngressTimeStampIndication(CtrlIdx :uint8, DataPtr :uint8, MgmtInfoPtr :

EthTSyn\_SwitchEgressTimeStampIndication(CtrlIdx :uint8, DataPtr :uint8, MgmtInfoPtr :EthSwt\_MgmtInfoType, timeStampPtr :Eth\_TimeStampType)

EthIf\_ProvideTxBuffer(CtrlIdx :uint8, FrameType :Eth\_FrameType, Priority :uint8, BufIdxPtr :Eth\_BufIdxType, BufPtr :uint8\*, LenBytePtr :uint16)

73 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Figure 20: Time Aware Bridge with GTM as Management CPU [Sync/Follow\_Up Tx]**

StbM\_GetCurrentTime <Master ETH Sync/Follow\_Up/Pdelay>

[Type == Sync]:

[Type == Sync]:

[Type == Follow\_Up]:

EthIf\_Transmit(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType, FrameType :Eth\_FrameType, TxConfirmation :boolean, LenByte :uint16, PhysAddrPtr :uint8)

<span id="page-73-0"></span>**9.4.2 Time Aware Bridge without GTM as Management CPU – Tx**

EthIf\_ProvideTxBuffer(CtrlIdx :uint8, FrameType :Eth\_FrameType, Priority :uint8, BufIdxPtr :Eth\_BufIdxType, BufPtr :uint8\*, LenBytePtr :uint16)

EthIf\_SwitchEnableTimeStamping(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType, MgmtInfo :EthSwt\_MgmtInfoType) :Std\_ReturnType

EthIf\_Transmit(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType, FrameType :Eth\_FrameType, TxConfirmation :boolean, LenByte :uint16, PhysAddrPtr :uint8)

EthSwt\_MgmtInfoType, timeStampPtr :Eth\_TimeStampType)

EthTSyn\_SwitchIngressTimeStampIndication(CtrlIdx :uint8, DataPtr :uint8, MgmtInfoPtr :

EthTSyn\_SwitchEgressTimeStampIndication(CtrlIdx :uint8, DataPtr :uint8, MgmtInfoPtr :EthSwt\_MgmtInfoType, timeStampPtr :Eth\_TimeStampType)

EthTSyn EthIf

EthIf\_SetSwitchMgmtInfo(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType, MgmtInfoPtr :EthSwt\_MgmtInfoType\*) :

EthTSyn\_TxConfirmation(CtrlIdx :uint8, BufIdx :Eth\_BufIdxType)

opt EthIf Tx Switch management info activation [EthIfSwitchManagementSupport == ON]

[Type == Sync || Follow\_Up]:

correctionField += (T7-T4); [Type == Follow\_Up]:

Get Port egress timestamp T7

[Type == Sync]:

opt EthSwt Global Time Support [EthSwtGlobalTimeSupport == ON]

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON]

Std\_ReturnType

74 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

**Figure 21: Time Aware Bridge without GTM as Management CPU [Sync/Follow\_Up Tx]**

AUTOSAR CP Release 4.3.1

Switch-Port specific handling

> Switch-Port specific handling

<span id="page-74-0"></span>**9.4.3 Time Aware Bridge without GTM as Management CPU – Rx**

opt EthIf Rx Switch management info indication [EthIfSwitchManagementSupport == ON]

opt EthSwt Global Time Support [EthSwtGlobalTimeSupport == ON]

measureDataPtr :StbM\_MeasurementType) :Std\_ReturnType

Switch-Port specific handling

StbM EthTSyn EthIf

EthTSyn\_RxIndication(CtrlIdx :uint8, FrameType :Eth\_FrameType, IsBroadcast :boolean, PhysAddrPtr :uint8, DataPtr :uint8, LenByte :uint16)

[Type == Follow\_Up]: StbM\_BusSetGlobalTime(timeBaseId :StbM\_SynchronizedTimeBaseType, timeStampPtr :StbM\_TimeStampType, userDataPtr :StbM\_UserDataType,

retrieve management info

Get Port ingress timestamp T4

Get Port egress timestamp T5

[Type == Sync]:

[Type == Sync]:

**Figure 22: Time Aware Bridge without GTM as Management CPU [Sync/Follow\_Up Rx]**

T0' = preciseOriginTimestamp+Pdelay+(T5-T4)

EthTSyn\_SwitchMgmtInfoIndication(CtrlIdx :uint8, DataPtr :uint8, MgmtInfoPtr :EthSwt\_MgmtInfoType)

EthTSyn\_SwitchIngressTimeStampIndication(CtrlIdx :uint8, DataPtr :uint8, MgmtInfoPtr :EthSwt\_MgmtInfoType, timeStampPtr :Eth\_TimeStampType)

EthTSyn\_SwitchEgressTimeStampIndication(CtrlIdx :uint8, DataPtr :uint8, MgmtInfoPtr :EthSwt\_MgmtInfoType, timeStampPtr :Eth\_TimeStampType)

75 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-75-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-75-2) specifies the structure (containers) and the parameters of the Global

Section [10.3](#page-102-0) specifies published information of the Global Time Synchronization over

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[5\].](#page-7-3)

The EthTSyn module shall support the configuration for Time Master, Time Slave

The following sections summarize all configuration parameters of the Global Time Synchronization over Ethernet. The detailed meaning of the parameters is described

The module supports different post-build variants (previously known as post-build

*Module Description* Configuration of the Synchronized Time-base Manager (StbM) module with respect to global time handling on Ethernet.

<span id="page-75-3"></span>selectable configuration sets), but not post-build loadable configuration.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

intend to leave section [10.1](#page-75-1) in the specification to guarantee comprehension.

<span id="page-75-0"></span>**10 Configuration specification**

Time Synchronization over Ethernet.

**10.1 How to read this chapter**

**10.2 Containers and configuration parameters**

*SWS Item* **ECUC\_EthTSyn\_00001 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name EthTSyn*

*Post-Build Variant Support* false

EthTSynGlobalTimeDomain 1..\*

**[SWS\_EthTSyn\_00051]**⌈

<span id="page-75-2"></span>and Time Gateway. ⌋(SRS\_StbM\_20052)

in chapters [7](#page-17-0) and [8.](#page-60-0)

**10.2.1 EthTSyn**

*Included Containers* 

<span id="page-75-1"></span>Ethernet.

76 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

domains and sub-domains.

EthTSynGeneral 1 This container holds the general parameters of the Ethernet-

specific Synchronized Time-base Manager

This represents the existence of a global time domain on Ethernet. The EthTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the EthTSyn exists it is assumed that at least one global time

domain exists.

77 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

upperMultiplicity = 1 EthTSynVersionInfoApi :

upperMultiplicity = 1 EthTSynDestPhyAddr :

+parameter

+destination

+parameter

+parameter

EthTSynDevErrorDetect : EcucBooleanParamDef

EthTSynGlobalTimeDomain : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthTSynMainFunctionPeriod : EcucFloatParamDef

> EthTSynMessageCompliance : EcucBooleanParamDef

EthTSynSwitchMgmtRxMessageBufferCount : EcucIntegerParamDef

EthTSynGlobalTimeUplinkToTxSwitchResidenceTime : EcucFloatParamDef

> EthTSynEthIfFrameType : EcucReferenceDef

EthTSynMasterSlaveConflictDetection : EcucBooleanParamDef

defaultValue = false

EthTSynGlobalTimeRxToUplinkSwitchResidenceTime : EcucFloatParamDef

lowerMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 0 max = INF lowerMultiplicity = 1

min = 1 max = 254 defaultValue = 10 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+container

+parameter

+parameter

+parameter

+reference

+parameter

min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

EthTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGeneral : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

78 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

EcucBooleanParamDef

EcucStringParamDef defaultValue = 01:80:C2:00:00:0E

EthIfFrameOwnerConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from EthIf)*

EthTSynHardwareTimestampSupport : EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1

Destination Physical Hardware Address (MAC-Address) of EthTSyn-gPTP Frames. Input format has to match xx:xx:xx:xx:xx:xx, where x stands for a

<span id="page-78-0"></span>**10.2.2 EthTSynGeneral**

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

<span id="page-78-1"></span>*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

<span id="page-78-2"></span>*Link time* -- *Post-build time* --

*Name* EthTSynGlobalTimeRxToUplinkSwitchResidenceTime

true: detection and notification is enabled.

false: detection and notification is disabled.

*Description* This container holds the general parameters of the Ethernet-specific Synchronized Time-base Manager

*Container Name* EthTSynGeneral

79 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This parameter is specifying the default value used for the residence time of the Ethernet Switch [Ingress to Uplink].

This value is used by the EthTSyn if the calculation of the residence time

*Pre-compile time* X All Variants

*Description* This parameter is specifying the default value used for the residence time of the Ethernet Switch [Uplink to Egress].

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-79-0"></span>*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the hardware time stamping functionality of the

<span id="page-79-2"></span>*Link time* -- *Post-build time* --

*Description* Schedule period of the main function EthTSyn\_MainFunction.

False: Timestamp is retrieved from the StbM

True: Timestamp is retrieved from the Ethernet hardware

This value is used by the EthTSyn if the calculation of the residence time

*Link time* -- *Post-build time* --

<span id="page-79-1"></span>*Link time* -- *Post-build time* --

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

80 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Unit: seconds.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-80-1"></span>*Link time* -- *Post-build time* --

*Description* Enables master / slave conflict detection and notification.

<span id="page-80-0"></span>*Link time* -- *Post-build time* --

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

81 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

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

<span id="page-81-0"></span>**10.2.3 EthTSynGlobalTimeDomain**

*SWS Item* **ECUC\_EthTSyn\_00004 :**  *Container Name* EthTSynGlobalTimeDomain

*SWS Item* **ECUC\_EthTSyn\_00005 :** 

exists.

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTSynGeneral

*Class* 

82 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Name* EthTSynGlobalTimeDomainId *Parent Container* EthTSynGlobalTimeDomain *Description* The global time domain ID.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

EthTSynPortConfig 1..\* Configuration of the EthTSyn-Ports within the

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00013 :** 

*Parent Container* EthTSynGlobalTimeDomain

*Name* EthTSynSynchronizedTimeBaseRef

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

EthTSynGlobalTimeFollowUpDataIDLis

<sup>t</sup>0..1

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

83 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

The DataIDList for Follow\_Up message ensures the

identification of data elements due to CRC

calculation process.

TimeDomain.

+destination

EthTSynSynchronizedTimeBaseRef : EcucSymbolicNameReferenceDef

EthTSynGlobalTimeFollowUpDataIDList : EcucParamConfContainerDef

> EthTSynPortConfig : EcucParamConfContainerDef

*Description* The DataIDList for Follow\_Up message ensures the identification of data elements due to CRC calculation process.

<span id="page-83-1"></span>*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

EthTSynGlobalTimeDomainId : EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 31

+subContainer

+subContainer

<span id="page-83-0"></span>**10.2.4 EthTSynGlobalTimeFollowUpDataIDList**

*Container Name* EthTSynGlobalTimeFollowUpDataIDList

*SWS Item* **ECUC\_EthTSyn\_00030 :** 

EthTSynGlobalTimeFollowUpDataIDListElemen

<sup>t</sup><sup>16</sup>

+reference

+parameter

EthTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeDomain : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

84 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Element of the DataIDList for Follow\_Up message ensures the identification of data elements due to CRC calculation process.

StbMSynchronizedTimeBase : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from StbMSynchronizedTimeBase)*

85 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* Index of the DataIDList for Follow\_Up message ensures the identification

AUTOSAR CP Release 4.3.1

EthTSynGlobalTimeFollowUpDataIDListIndex : EcucIntegerParamDef

EthTSynGlobalTimeFollowUpDataIDListValue : EcucIntegerParamDef

min = 0 max = 15

+parameter

+parameter

min = 0 max = 255

identification of data elements due to CRC calculation process.

EthTSynGlobalTimeFollowUpDataIDList : EcucParamConfContainerDef

EthTSynGlobalTimeDomain : EcucParamConfContainerDef

EthTSyn :EcucModuleDef

EthTSynGlobalTimeFollowUpDataIDListElement : EcucParamConfContainerDef

<span id="page-84-0"></span>**10.2.5 EthTSynGlobalTimeFollowUpDataIDListElement**

*Container Name* EthTSynGlobalTimeFollowUpDataIDListElement

*Name* EthTSynGlobalTimeFollowUpDataIDListIndex *Parent Container* EthTSynGlobalTimeFollowUpDataIDListElement

*Description* Element of the DataIDList for Follow\_Up message ensures the

*SWS Item* **ECUC\_EthTSyn\_00031 :** 

*SWS Item* **ECUC\_EthTSyn\_00032 :** 

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+container

lowerMultiplicity = 16 upperMultiplicity = 16

*Configuration Parameters* 

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

of data elements due to CRC calculation process.

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

<span id="page-85-0"></span>**10.2.6 EthTSynPortConfig**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant* true

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00033 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTSyn\_00063 :**  *Container Name* EthTSynPortConfig

*SWS Item* **ECUC\_EthTSyn\_00034 :** 

*Name* EthTSynFramePrio *Parent Container* EthTSynPortConfig

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynGlobalTimeFollowUpDataIDListValue *Parent Container* EthTSynGlobalTimeFollowUpDataIDListElement

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Configuration of the EthTSyn-Ports within the TimeDomain.

<span id="page-85-1"></span>*Link time* -- *Post-build time* --

*Description* This optional parameter, if present, indicates the priority of outgoing

without a priority and VLAN field.

EthTSyn messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are sent

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Value of the DataIDList for Follow\_Up message ensures the identification of data elements due to CRC calculation process.

86 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

Follow\_Up messages compared to a message before with the same PDU.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-86-1"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of a TX debounce time for Sync and

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Range* [0 .. 4] *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00048 :** 

*Parent Container* EthTSynPortConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthTSyn\_00065 :**  *Name* EthTSynGlobalTimeEthIfRef

*SWS Item* **ECUC\_EthTSyn\_00066 :** 

*Parent Container* EthTSynPortConfig

*Parent Container* EthTSynPortConfig

*Name* EthTSynGlobalTimeDebounceTime

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

global time information.

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ EthIfController ]

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynSwitchManagementEthSwitchPortRef

*Type* Symbolic name reference to [ EthSwtPort ]

*Value Configuration Class Pre-compile time* X All Variants

to an Ethernet Switch-Port.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-86-0"></span>*Link time* -- *Post-build time* --

*Description* This represents the reference to the Ethernet interface taken to fetch the

*Description* In an AVB-Bridge config, this reference is used to assign the EthTSyn-Port

*Pre-compile time* X All Variants

87 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Scope / Dependency* scope: local

*Container Name Multiplicity Scope / Dependency* 

EthTSynPdelayConfig 1 Configuration of cyclic propagation delay measurement. EthTSynPortRole 1 Specifying the Role of the EthTSyn-Port (Master or Slave).

*Included Containers* 

88 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

+destination

+destination

EthTSynGlobalTimeEthIfRef : EcucSymbolicNameReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+subContainer

+parameter

min = 0 max = 4

EthTSynFramePrio : EcucIntegerParamDef

EthTSynPortRole : EcucChoiceContainerDef

EthTSynGlobalTimeDebounceTime : EcucFloatParamDef

> EthTSynPdelayConfig : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynSwitchManagementEthSwitchPortRef : EcucSymbolicNameReferenceDef

EthTSynGlobalTimeDomain : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynPortConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

89 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

EthIfController : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from EthIf)*

EthSwtPort : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from EthSwt)*

EthTSynGlobalTimeMaster : EcucParamConfContainerDef

EthTSynGlobalTimeSlave : EcucParamConfContainerDef

defaultValue = true

EthTSynGlobalTimePdelayRespEnable : EcucBooleanParamDef

EthTSynGlobalTimePropagationDelay : EcucFloatParamDef

EthTSynGlobalTimeTxPdelayReqPeriod : EcucFloatParamDef

EthTSynPdelayRespAndRespFollowUpTimeout : EcucFloatParamDef

> EthTSynPdelayLatencyThreshold : EcucFloatParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 4 defaultValue = 0

min = 0 max = INF

min = 0 max = 4

min = 0 max = INF defaultValue = 0.00001 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+choice

+choice

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may not exist on the configured ECU.

Configuration of a time slave. Each global time domain is required to have at least one time slave. The configured ECU

> EthTSynPortConfig : EcucParamConfContainerDef

> > EthTSynPortRole : EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+choice

EthTSynGlobalTimeMaster : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

may or may not represent a time slave.

+subContainer

+reference

<span id="page-89-0"></span>**10.2.7 EthTSynPortRole**

*Multiplicity* true

EthTSynGlobalTimeMaster 0..1

EthTSynGlobalTimeSlave 0..1

*Multiplicity Configuration* 

*Post-Build Variant* 

*Container Choices* 

EthTSyn :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

*Class* 

*SWS Item* **ECUC\_EthTSyn\_00067 :** 

*Container Name Multiplicity Scope / Dependency* 

+container

*Description* Specifying the Role of the EthTSyn-Port (Master or Slave).

*Link time* -- *Post-build time* --

> EthTSynGlobalTimeDomain : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimeEthIfRef :EcucSymbolicNameReferenceDef

EthIfController : EcucParamConfContainerDef

+destination

EthIfCtrlIdx :EcucIntegerParamDef

+parameter

symbolicNameValue = true *(from EthIf)*

lowerMultiplicity = 1 upperMultiplicity = \* *(from EthIf)*

min = 0 max = 255

*SWS Item* **ECUC\_EthTSyn\_00068 :**  *Container Name* EthTSynPdelayConfig

<span id="page-89-1"></span>**10.2.8 EthTSynPdelayConfig**

*Post-Build Variant* true

*Pre-compile time* X All Variants

*Choice container Name* EthTSynPortRole

90 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* Configuration of cyclic propagation delay measurement.

AUTOSAR CP Release 4.3.1

EthTSynGlobalTimeSlave : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

*Pre-compile time* X All Variants

*Description* This parameter allows disabling Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up

transmission, if no Pdelay\_Req messages are expected. FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is disabled.

TRUE: Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is enabled.

<span id="page-90-2"></span>*Link time* -- *Post-build time* --

*Multiplicity* 

*Class* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* --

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

<span id="page-90-1"></span>*Link time* -- *Post-build time* --

*Name* EthTSynGlobalTimePdelayRespEnable

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-90-0"></span>*Link time* -- *Post-build time* --

*Description* If cyclic propagation delay measurement is enabled, this parameter

measured propagation delay is available.

represents the default value of the propagation delay until the first actually

If cyclic propagation delay measurement is disabled, this parameter

replaces a measured propagation delay by a fixed value.

91 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This represents configuration of the TX period for Pdelay\_Req messages.

A value of 0 disables the cyclic Pdelay measurement.

*Post-Build Variant Value* true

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

<span id="page-91-0"></span>**10.2.9 EthTSynGlobalTimeMaster**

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

<span id="page-91-1"></span>*Link time* -- *Post-build time* --

*Description* Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a

A value of 0 deactivates this timeout observation.

EthTSynPdelayLatencyThreshold, this value is discarded.

Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been

Configuration of the global time master. Each global time domain is required to have exactly one global time master. This master may or may

92 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

not exist on the configured ECU.

transmission takes place, after an immediate transmission before. Unit:

CRC is not supported.

CRC is supported.

*Pre-compile time* X All Variants

<span id="page-92-2"></span>*Link time* -- *Post-build time* --

*Description* Defines the time where the 1st regular cycle time based message

<span id="page-92-3"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether or not CRC is supported.

*Link time* -- *Post-build time* --

*Description* This represents configuration of the TX period. Unit: seconds

<span id="page-92-1"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRC\_NOT\_SUPPORTED This represents a configuration where

*Pre-compile time* X All Variants

CRC\_SUPPORTED This represents a configuration where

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

<span id="page-92-0"></span>scope: local

*SWS Item* **ECUC\_EthTSyn\_00010 :**  *Name* EthTSynGlobalTimeTxPeriod *Parent Container* EthTSynGlobalTimeMaster

*SWS Item* **ECUC\_EthTSyn\_00046 :**  *Name* EthTSynImmediateTimeSync

*Type* EcucFloatParamDef

*Name* EthTSynGlobalTimeTxCrcSecured

*SWS Item* **ECUC\_EthTSyn\_00047 :**  *Name* EthTSynCyclicMsgResumeTime *Parent Container* EthTSynGlobalTimeMaster

*Type* EcucFloatParamDef

seconds

*Value Configuration Class Pre-compile time* X All Variants

*Class* 

93 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter()

within EthTSyn\_MainFunction().

*Link time* -- *Post-build time* --

*Description* This represents the configuration whether or not the global time master

different busses it is connected to.

atp.StatusRevisionBegin=4.3.1

<span id="page-93-1"></span>*Link time* -- *Post-build time* --

OFS Sub-TLV is used or not.

<span id="page-93-0"></span>*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

Follow\_Up TLV OFS Sub-TLV is used.

Follow\_Up TLV OFS Sub-TLV is not used.

represents the root of a tree of global time domains.

It is possible that several global time masters exist that have set this parameter set to true because the global time masters exist once per global time domain and one ECU may start several global time domains on

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_EthTSyn\_00072 : (Obsolete)**  *Name* EthTSynIsSystemWideGlobalTimeMaster

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00038 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00036 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Name* EthTSynTLVFollowUpStatusSubTLV

*Name* EthTSynTLVFollowUpOFSSubTLV

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

94 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

true: This represents a configuration where an AUTOSAR

false: This represents a configuration where an AUTOSAR

Follow\_Up TLV UserData Sub-TLV is used.

Follow\_Up TLV UserData Sub-TLV is not used.

Follow\_Up TLV Status Sub-TLV is used.

Follow\_Up TLV Status Sub-TLV is not used.

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

Status Sub-TLV is used or not.

<span id="page-94-0"></span>*Link time* -- *Post-build time* --

Time Sub-TLV is used or not.

<span id="page-94-1"></span>*Link time* -- *Post-build time* --

UserData Sub-TLV is used or not.

*Link time* -- *Post-build time* --

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

*Description* This represents the configuration of whether an AUTOSAR Follow\_Up TLV

Follow\_Up TLV Time Sub-TLV is used.

Follow\_Up TLV Time Sub-TLV is not used.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTSynTLVFollowUpUserDataSubTLV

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

*SWS Item* **ECUC\_EthTSyn\_00035 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00037 :** 

*Parent Container* EthTSynGlobalTimeMaster

*Type* EcucBooleanParamDef

*Name* EthTSynTLVFollowUpTimeSubTLV

95 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

This container collects definitions which parts of the Follow\_Up message elements shall be used for CRC

*Included Containers* 

EthTSynCrcTimeFlagsTxSecure

<sup>d</sup>0..1

*Container Name Multiplicity Scope / Dependency* 

calculation.

96 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

EcucBooleanParamDef EthTSynTLVFollowUpOFSSubTLV :

+parameter

+parameter

EthTSynGlobalTimeTxPeriod : EcucFloatParamDef

EthTSynTLVFollowUpUserDataSubTLV :

EthTSynGlobalTimeTxCrcSecured : EcucEnumerationParamDef

EthTSynCrcTimeFlagsTxSecured : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> EthTSynImmediateTimeSync : EcucBooleanParamDef

EthTSynCyclicMsgResumeTime : EcucFloatParamDef

EthTSynIsSystemWideGlobalTimeMaster : EcucBooleanParamDef

<span id="page-96-1"></span>defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

+parameter

+subContainer

+parameter

<span id="page-96-0"></span>**10.2.10 EthTSynCrcTimeFlagsTxSecured**

*SWS Item* **ECUC\_EthTSyn\_00057 :** 

+parameter

EthTSynTLVFollowUpTimeSubTLV : EcucBooleanParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

EthTSynGlobalTimeMaster : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

97 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

EthTSynTLVFollowUpStatusSubTLV : EcucBooleanParamDef

EcucBooleanParamDef

CRC\_SUPPORTED :EcucEnumerationLiteralDef

CRC\_NOT\_SUPPORTED :EcucEnumerationLiteralDef

EthTSynCrcMessageLength :EcucBooleanParamDef

EthTSynCrcDomainNumber :EcucBooleanParamDef

EthTSynCrcCorrectionField :EcucBooleanParamDef

EthTSynCrcSourcePortIdentity :EcucBooleanParamDef

EthTSynCrcSequenceId :EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp :EcucBooleanParamDef

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+literal +literal

defaultValue = false

defaultValue = false

defaultValue = true

defaultValue = false

defaultValue = false

*Container Name* EthTSynCrcTimeFlagsTxSecured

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

*Description* This container collects definitions which parts of the Follow\_Up message elements shall be used for CRC calculation.

*Pre-compile time* X All Variants

*Description* correctionField from the Follow\_Up Message Header shall be included in

*Description* domainNumber from the Follow\_Up Message Header shall be included in

*Description* messageLength from the Follow\_Up Message Header shall be included in

<span id="page-97-2"></span>*Link time* -- *Post-build time* --

<span id="page-97-1"></span>*Link time* -- *Post-build time* --

<span id="page-97-0"></span>*Link time* -- *Post-build time* --

<span id="page-97-3"></span>*Link time* -- *Post-build time* --

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

98 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* preciseOriginTimestamp from the Follow\_Up Message Field shall be

included in CRC calculation.

<span id="page-98-2"></span>*Link time* -- *Post-build time* --

<span id="page-98-1"></span>*Link time* -- *Post-build time* --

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

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-98-0"></span>**10.2.11 EthTSynGlobalTimeSlave**

*SWS Item* **ECUC\_EthTSyn\_00009 :**  *Container Name* EthTSynGlobalTimeSlave

time slave.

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

99 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

Configuration of a time slave. Each global time domain is required to have at least one time slave. The configured ECU may or may not represent a

<span id="page-99-0"></span>*Post-build time* --

*Description* Timeout value of the Follow\_Up message (of the subsequent Sync

A value of 0 deactivates this timeout observation.

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* true

*Included Containers* 

EthTSynCrcFlagsRxValidate

*Range* [0 .. 4] *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTSyn\_00049 :**  *Name* EthTSynRxCrcValidated *Parent Container* EthTSynGlobalTimeSlave

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_EthTSyn\_00007 :** 

*Parent Container* EthTSynGlobalTimeSlave

*Type* EcucFloatParamDef

*Name* EthTSynGlobalTimeFollowUpTimeout

message).

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

*Description* Definition of whether or not validation of the CRC takes place.

<span id="page-99-1"></span>*Link time* -- *Post-build time* --

*Range* CRC\_IGNORED EthTSyn ignores any CRC inside the Sub-

TLVs. CRC\_NOT\_VALIDATED If EthTSynMessageCompliance is set to

CRC\_OPTIONAL If EthTSynMessageCompliance is set to

CRC\_VALIDATED If EthTSynMessageCompliance is set to

0x44, 0x50 or 0x60.

incorrect CRC value.

incorrect CRC value.

Follow\_Up message elements shall be included in CRC

FALSE: EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28,

FALSE: EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an

FALSE: EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an

EthTSyn rejects Follow\_Up messages with Sub-TLVs of Type 0x34, 0x51 or 0x61.

100 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

d 0..1 This container collects definitions which parts of the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

validation.

EthTSynGlobalTimeFollowUpTimeout : EcucFloatParamDef

> EthTSynRxCrcValidated : EcucEnumerationParamDef

EthTSynCrcFlagsRxValidated : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4

+parameter

+parameter

+subContainer

<span id="page-100-0"></span>**10.2.12 EthTSynCrcFlagsRxValidated**

*SWS Item* **ECUC\_EthTSyn\_00050 :**  *Container Name* EthTSynCrcFlagsRxValidated

*SWS Item* **ECUC\_EthTSyn\_00053 :**  *Name* EthTSynCrcCorrectionField *Parent Container* EthTSynCrcFlagsRxValidated

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

EthTSynGlobalTimeSlave : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

101 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Description* This container collects definitions which parts of the Follow\_Up message elements shall be included in CRC validation.

<span id="page-100-1"></span>*Pre-compile time* X All Variants

<span id="page-100-2"></span>*Link time* -- *Post-build time* -- AUTOSAR CP Release 4.3.1

EthTSynCrcCorrectionField :EcucBooleanParamDef

EthTSynCrcSourcePortIdentity :EcucBooleanParamDef

EthTSynCrcSequenceId :EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp :EcucBooleanParamDef

EthTSynCrcMessageLength :EcucBooleanParamDef

CRC\_IGNORED :EcucEnumerationLiteralDef

CRC\_NOT\_VALIDATED :EcucEnumerationLiteralDef

CRC\_VALIDATED :EcucEnumerationLiteralDef CRC\_OPTIONAL :EcucEnumerationLiteralDef

EthTSynCrcDomainNumber :EcucBooleanParamDef

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = true

defaultValue = false

+literal

+literal

+literal +literal

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

*Description* correctionField from the Follow\_Up Message Header shall be included in

*Description* domainNumber from the Follow\_Up Message Header shall be included in

*Description* messageLength from the Follow\_Up Message Header shall be included in

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-101-1"></span>*Link time* -- *Post-build time* --

<span id="page-101-0"></span>*Link time* -- *Post-build time* --

<span id="page-101-3"></span>*Link time* -- *Post-build time* --

*Description* preciseOriginTimestamp from the Follow\_Up Message Field shall be

included in CRC calculation.

<span id="page-101-2"></span>*Link time* -- *Post-build time* --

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

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00052 :**  *Name* EthTSynCrcDomainNumber *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00051 :**  *Name* EthTSynCrcMessageLength *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00056 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00055 :**  *Name* EthTSynCrcSequenceId

*Parent Container* EthTSynCrcFlagsRxValidated

*Name* EthTSynCrcPreciseOriginTimestamp

102 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -

*Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTSyn\_00054 :**  *Name* EthTSynCrcSourcePortIdentity *Parent Container* EthTSynCrcFlagsRxValidated

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-102-0"></span>**10.3 Published Information**

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

in CRC calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Description* sequenceId from the Follow\_Up Message Header shall be included in

*Description* sourcePortIdentity from the Follow\_Up Message Header shall be included

<span id="page-102-1"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

103 of 103 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet - AUTOSAR confidential -