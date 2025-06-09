Some empty pages removed

EthIf\_MainFunctionRx\_<PriorityProc

to explicitly distinguish between Port

essing ShortName> corrected EthSwt\_PortModeType introduced

Mode and Transceiver Mode Missing and duplicate service IDs

Missing API of EthSwt and EthTrcv

"BSWDistribution" (CONC\_643)

Changed Document Status from

Explicite link control in Ethernet

minor corrections / clarifications /

Improved transceiver tests (Signal

 Enhanced sequence charts (Ethernet switch handling)

gPTP Timestamp rework

Wireless Ethernet support

(Port Groups)

Diagnostics access APIs added

Ethernet Switch enhancements

editorial changes; For details please refer to the ChangeDocumentation

API Table for

corrected

are added in EthIf

Final to published

added as draft

transceiver

quality)

1 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Ethernet

Interface

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 417

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

EthIf\_TransceiverInit and

to Default Error Tracer

Extended UL\_RxIndication

Support of API deviation for

Introduction of Eth\_GeneralTypes.h

asynchronous implementation

EthIf\_ProvideTxBuffer and

Removed chapter(s) on change

1000MBit Ethernet support

Description of payload data in

Further post-build configurable

EthIf\_MainFunctionTx functional

 'Instance ID' removed from Version Info (concerns EthIf\_GetVersionInfo

 Additional development error in EthIf\_GetVersionInfo API

requirements improved (functionality

EthIf\_Cbk\_RxIndication adapted

Remove "Commercial Off The Shelf"

Editorial changes

Changes in API of

Editorial changes

documentation

use case VLAN support

parameters

split)

API)

Initial Release

EthIf\_SetPhysAddr

Asynchronous API gPTP Timestamp Support Ethernet Switch Support Ethernet Wakeup Support

Change from Synchronous to

EthIf\_ControllerInit removed

Development Error Tracer renamed

2 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

4 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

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

8.3.3 EthIf\_GetControllerMode [......................................................................](#page-31-0) 32 8.3.4 [EthIf\\_SetTransceiverWakeupMode](#page-32-0) ...................................................... 33 8.3.5 [EthIf\\_GetTransceiverWakeupMode](#page-34-0) ...................................................... 35 8.3.6 EthIf\_CheckWakeup [.............................................................................](#page-35-0) 36 8.3.7 EthIf\_GetPhysAddr [...............................................................................](#page-36-0) 37 8.3.8 [EthIf\\_SetPhysAddr................................................................................](#page-37-0) 38 8.3.9 [EthIf\\_UpdatePhysAddrFilter..................................................................](#page-38-0) 39 8.3.10 [EthIf\\_GetPortMacAddr.......................................................................](#page-39-0) 40 8.3.11 EthIf\_GetArlTable [..............................................................................](#page-40-0) 41 8.3.12 [EthIf\\_GetCtrlIdxList............................................................................](#page-41-0) 42 8.3.13 EthIf\_GetVlanId [.................................................................................](#page-42-0) 43 8.3.14 [EthIf\\_GetAndResetMeasurementData](#page-43-0) .............................................. 44 8.3.15 EthIf\_StoreConfiguration [...................................................................](#page-45-0) 46 8.3.16 [EthIf\\_ResetConfiguration...................................................................](#page-45-1) 46 8.3.17 [EthIf\\_GetCurrentTime........................................................................](#page-46-0) 47 8.3.18 [EthIf\\_EnableEgressTimeStamp.........................................................](#page-48-0) 49 8.3.19 [EthIf\\_GetEgressTimeStamp..............................................................](#page-49-0) 50 8.3.20 EthIf\_GetIngressTimeStamp [.............................................................](#page-50-0) 51 8.3.21 [EthIf\\_SwitchPortGroupRequestMode................................................](#page-51-0) 52 8.3.22 EthIf\_StartAllPorts [.............................................................................](#page-52-0) 53 8.3.23 EthIf\_SetSwitchMgmtInfo [..................................................................](#page-53-0) 54 8.3.24 [EthIf\\_GetRxMgmtObject....................................................................](#page-55-0) 56 8.3.25 EthIf\_GetTxMgmtObject [....................................................................](#page-55-1) 56 8.3.26 [EthIf\\_SwitchEnableTimeStamping](#page-56-0) .................................................... 57 8.3.27 [EthIf\\_VerifyConfig..............................................................................](#page-57-0) 58 8.3.28 [EthIf\\_SetForwardingMode.................................................................](#page-58-0) 59 8.3.29 EthIf\_GetTrcvSignalQuality [...............................................................](#page-59-0) 60 8.3.30 [EthIf\\_GetSwitchPortSignalQuality](#page-60-0) ..................................................... 61 8.3.31 [EthIf\\_ClearTrcvSignalQuality.............................................................](#page-61-0) 62 8.3.32 [EthIf\\_ClearSwitchPortSignalQuality...................................................](#page-62-0) 63 8.3.33 [EthIf\\_SetPhyTestMode......................................................................](#page-63-0) 64 8.3.34 EthIf\_SetPhyLoopbackMode [.............................................................](#page-64-0) 65 8.3.35 [EthIf\\_SetPhyTxMode.........................................................................](#page-65-0) 66 8.3.36 [EthIf\\_GetCableDiagnosticsResult](#page-66-0) ..................................................... 67 8.3.37 [EthIf\\_GetPhyIdentifier........................................................................](#page-67-0) 68 8.3.38 EthIf\_GetBufWRxParams [..................................................................](#page-69-0) 70 8.3.39 EthIf\_GetBufWTxParams [..................................................................](#page-70-0) 71 8.3.40 [EthIf\\_SetBufWTxParams...................................................................](#page-72-0) 73 8.3.41 EthIf\_SetRadioParams [......................................................................](#page-73-0) 74 8.3.42 [EthIf\\_SetChanRxParams...................................................................](#page-74-0) 75 8.3.43 EthIf\_SetChanTxParams [...................................................................](#page-76-0) 77 8.3.44 EthIf\_GetChanRxParams [..................................................................](#page-77-0) 78 8.3.45 [EthIf\\_ProvideTxBuffer........................................................................](#page-79-0) 80 8.3.46 EthIf\_Transmit [...................................................................................](#page-82-0) 83 8.3.47 EthIf\_GetVersionInfo [.........................................................................](#page-83-0) 84 8.3.48 EthIf\_GetSwitchPortMode [.................................................................](#page-84-0) 85 8.3.49 [EthIf\\_GetTransceiverMode................................................................](#page-84-1) 85 8.3.50 EthIf\_SwitchPortGetLinkState [...........................................................](#page-85-0) 86 8.3.51 [EthIf\\_TransceiverGetLinkState..........................................................](#page-86-0) 87 8.3.52 EthIf\_SwitchPortGetBaudRate [..........................................................](#page-87-0) 88

6 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

8.3.53 [EthIf\\_TransceiverGetBaudRate.........................................................](#page-88-0) 89 8.3.54 EthIf\_SwitchPortGetDuplexMode [......................................................](#page-89-0) 90 8.3.55 [EthIf\\_TransceiverGetDuplexMode.....................................................](#page-90-0) 91 8.3.56 [EthIf\\_SwitchPortGetCounterValues...................................................](#page-91-0) 92 8.3.57 [EthIf\\_SwitchPortGetRxStats..............................................................](#page-91-1) 92 8.3.58 EthIf\_SwitchPortGetTxStats [..............................................................](#page-92-0) 93 8.3.59 [EthIf\\_SwitchPortGetTxErrorCounterValues.......................................](#page-93-0) 94 8.3.60 [EthIf\\_SwitchPortGetMacLearningMode.............................................](#page-94-0) 95 8.3.61 [EthIf\\_GetSwitchPortIdentifier.............................................................](#page-95-0) 96 8.3.62 EthIf\_GetSwitchIdentifier [...................................................................](#page-96-0) 97 8.3.63 [EthIf\\_WritePortMirrorConfiguration....................................................](#page-97-0) 98 8.3.64 [EthIf\\_ReadPortMirrorConfiguration](#page-98-0) ................................................... 99 8.3.65 [EthIf\\_DeletePortMirrorConfiguration..................................................](#page-98-1) 99 8.3.66 EthIf\_GetPortMirrorState [.................................................................](#page-99-0) 100 8.3.67 [EthIf\\_SetPortMirrorState..................................................................](#page-100-0) 101 8.3.68 EthIf\_SetPortTestMode [...................................................................](#page-101-0) 102 8.3.69 [EthIf\\_SetPortLoopbackMode...........................................................](#page-102-0) 103 8.3.70 EthIf\_SetPortTxMode [......................................................................](#page-103-0) 104 8.3.71 [EthIf\\_GetPortCableDiagnosticsResult.............................................](#page-104-0) 105 8.3.72 EthIf\_RunPortCableDiagnostic [........................................................](#page-105-0) 106 8.3.73 [EthIf\\_RunCableDiagnostic...............................................................](#page-105-1) 106 8.3.74 [EthIf\\_SwitchGetCfgDataRaw...........................................................](#page-106-0) 107 8.3.75 [EthIf\\_SwitchGetCfgDataInfo............................................................](#page-107-0) 108 8.3.76 [EthIf\\_SwitchPortGetMaxFIFOBufferFillLevel...................................](#page-108-0) 109 8.4 [Callback notifications.................................................................................](#page-109-0) 110 8.4.1 [EthIf\\_RxIndication...............................................................................](#page-109-1) 110 8.4.2 EthIf\_TxConfirmation [..........................................................................](#page-110-0) 111 8.4.3 [EthIf\\_CtrlModeIndication.....................................................................](#page-111-0) 112 8.4.4 EthIf\_TrcvModeIndication [...................................................................](#page-112-0) 113 8.4.5 EthIf\_SwitchPortModeIndication [.........................................................](#page-113-0) 114 8.5 Scheduled functions [..................................................................................](#page-114-0) 115 8.5.1 [EthIf\\_MainFunctionRx.........................................................................](#page-114-1) 115 8.5.2 [EthIf\\_MainFunctionRx\\_<PriorityProcessing ShortName>...................](#page-114-2) 115 8.5.3 EthIf\_MainFunctionTx [.........................................................................](#page-114-3) 115 8.5.4 [EthIf\\_MainFunctionState.....................................................................](#page-115-0) 116 8.6 [Expected Interfaces...................................................................................](#page-116-0) 117 8.6.1 Mandatory Interfaces [..........................................................................](#page-116-1) 117 8.6.2 [Optional Interfaces..............................................................................](#page-116-2) 117 8.6.3 Configurable interfaces [.......................................................................](#page-118-0) 119

7 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

9 Sequence diagrams [........................................................................................](#page-122-0) 123

9.1 [Initialization................................................................................................](#page-122-1) 123 9.2 [Communication Initialization......................................................................](#page-123-0) 124 9.3 Switch Initialization [....................................................................................](#page-124-0) 125 9.4 [Data Transmission.....................................................................................](#page-125-0) 126 9.5 [Data Reception..........................................................................................](#page-126-0) 127 9.6 [Link State Change.....................................................................................](#page-127-0) 128 9.7 [Link State Change without Port Groups](#page-128-0) .................................................... 129 9.8 Link State Change with Port Groups [.........................................................](#page-129-0) 130 9.9 [Link State Change with Port Groups and Partial Network Cluster.............](#page-130-0) 131

9.10 [Switch Management support..................................................................](#page-131-0) 132

10.1 [Containers and configuration parameters](#page-133-1) .............................................. 134 10.1.1 EthIf [.................................................................................................](#page-140-0) 141 10.1.2 EthIfGeneral [....................................................................................](#page-140-1) 141 10.1.3 EthIfConfigSet [.................................................................................](#page-148-0) 149 10.1.4 [EthIfController..................................................................................](#page-149-0) 150 10.1.5 [EthIfFrameOwnerConfig..................................................................](#page-152-0) 153 10.1.6 [EthIfPhysController..........................................................................](#page-153-0) 154 10.1.7 [EthIfPhysCtrlRxMainFunctionPriorityProcessing](#page-154-0) ............................. 155 10.1.8 EthIfRxIndicationConfig [...................................................................](#page-155-0) 156 10.1.9 [EthIfSwitch.......................................................................................](#page-155-1) 156 10.1.10 [EthIfSwitchMgmtInfoIndicationConfig](#page-156-0) .............................................. 157 10.1.11 [EthIfSwitchTimeStampIndicationConfig...........................................](#page-157-0) 158 10.1.12 EthIfSwitchPortGroup [......................................................................](#page-157-1) 158 10.1.13 EthIfTransceiver [..............................................................................](#page-159-0) 160 10.1.14 EthIfTrcvLinkStateChgConfig [..........................................................](#page-160-0) 161 10.1.15 [EthIfTxConfirmationConfig...............................................................](#page-160-1) 161

10 [Configuration specification...........................................................................](#page-133-0) 134

11 Not applicable requirements [........................................................................](#page-162-0) 163

8 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

9 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Currently, chapter [5](#page-15-0) [Dependencies to other modules](#page-15-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

10 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-9-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Ethernet Interface.

This indicates the main task of the Ethernet Interface:

hardware-specific driver modules.

of the respective Ethernet controller(s).⌋ ()

and interfaces of the respective Ethernet transceiver(s).⌋ ()

interfaces of the respective Ethernet switch(es).⌋ ()

[SWS\_EthIf\_00111]⌈

[SWS\_EthIf\_00123]⌈

[SWS\_EthIf\_00228]⌈

[SWS\_EthIf\_00112]⌈

Communication Controller(s).⌋ ()

*Abstraction*.

This specification specifies the functionality, API and the configuration of the

Provide to upper layers a hardware independent interface to the Ethernet

modules) may access the underlying bus system in a uniform manner.

Communication System comprising multiple different wired or wireless Ethernet controllers and transceivers. This interface shall be uniform for all Ethernet controllers and transceivers. Thus, the upper layers (TCP/IP, EthSM, CDD, V2x

The Ethernet Interface does not directly access the Ethernet hardware (Ethernet Communication Controller and Ethernet Transceiver) but by means of one or more

In order to access the Ethernet controller(s), the Ethernet Interface shall use one or multiple Ethernet Driver modules, which abstract the specific features and interfaces

In order to access the Ethernet transceiver(s), the Ethernet Interface shall use one or multiple Ethernet Transceiver Driver modules, which abstract the specific features

In order to access the Ethernet switch(es), the Ethernet Interface shall use one or multiple Ethernet Switch Driver modules, which abstract the specific features and

Therefore, the Ethernet Interface executable code (however, not the configuration

used during runtime) shall be completely independent of the Ethernet

In the AUTOSAR Layered Software Architecture, the Ethernet Interface belongs to the *ECU Abstraction Layer*, or more precisely, to the *Communication Hardware* 

EthSwt

CDD

11 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 1: Ethernet stack module overview**

WEth WEthTrcv

EthIf

TCP/IP EthSM V2X

Note: The Ethernet Interface is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Interface can be carried out largely without detailed

knowledge of the underlying hardware.

Eth EthTrcv

12 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-11-0"></span>**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

RSSI Received Signal Strength Indicator TCP Transmission Control Protocol TCP/IP Stack Ethernet communication stack VLAN Virtual Local Area Network WEth Wireless Ethernet Driver

WEthTrcv Wireless Ethernet Transceiver Driver

Eth Ethernet Controller Driver (AUTOSAR BSW module)

MII Media Independent Interface (standardized Interface provided by Ethernet controllers to access Ethernet transceivers)

EthIf Ethernet Interface (AUTOSAR BSW module) EthSM Ethernet State Manager (AUTOSAR BSW module) EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

CBR Channel Busy Ratio CIT Channel Idle Time

IP Internet Protocol

*Abbreviation / Acronym:*

13 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-12-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-12-2"></span>[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-12-4"></span>[5] Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver.pdf

[6] Specification of Ethernet State Manager AUTOSAR\_SWS\_EthernetStateManager.pdf

AUTOSAR\_SWS\_EthernetTransceiver.pdf

[7] Specification of Ethernet Transceiver Driver

AUTOSAR\_SRS\_Ethernet.pdf

[8] Specification of TCP/IP AUTOSAR\_SWS\_TcpIp.pdf

[9] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

[10] BSW Scheduler Specification AUTOSAR\_SWS\_Scheduler.pdf

[11] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[12] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[13] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-12-3"></span>[14] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaulttErrorTracer.pdf

AUTOSAR\_SWS\_DiagnosticEventManager

[15] Specification of Diagnostics Event Manager

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[4] Requirements on Ethernet Support in AUTOSAR

<span id="page-12-1"></span>**3.1 Input documents** 

14 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [17] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

[16] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_TimeSyncOverEthernet.pdf

AUTOSAR\_SWS\_EthernetSwitchDriver.pdf

AUTOSAR\_SWS\_WirelessEthernetDriver.pdf

<span id="page-13-3"></span>[21] Wireless Ethernet Transceiver Driver

**3.2 Related standards and norms**

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-13-2"></span>[20] Wireless Ethernet Driver

[23] IEEE 802.3-2006

<span id="page-13-1"></span>[24] IEEE 802.1Q-2011

**3.3 Related specification**

[17] General Specification of Basic Software Modules

[19] AUTOSAR Specification of Ethernet Switch Driver

<span id="page-13-0"></span>AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver.pdf

[22] IEC 7498-1 The Basic Model, IEC Norm, 1994

BSW General), which is also valid for Ethernet Interface.

required specification for Ethernet Interface.

[18] AUTOSAR Specification of Global Time Synchronization over Ethernet

15 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-14-0"></span>**4 Constraints and assumptions**

and one or more Ethernet Transceiver Driver.

or Transmission Control Protocol (TCP).

<span id="page-14-2"></span>**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

The Ethernet Interface is conceptually able to access one or more Ethernet Driver

It is not possible to transmit data which exceeds the available buffer size of the used Ethernet controller. Longer data has to be transmitted using the Internet Protocol (IP)

The [Ethernet BSW stack](#page-17-1) is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

<span id="page-14-1"></span>**4.1 Limitations**

16 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-15-0"></span>**5 Dependencies to other modules**

Ethernet Communication Stack (TCP/IP Stack)

Modules that use Ethernet Interface module:

Ethernet State Manager (EthSM)

Dependencies to other Modules:

V2xGn

This chapter lists the modules interacting with the Ethernet Interface module.

but requires its preceding initialization and configuration.

The Ethernet Interface module doesn't take care of configuring Ethernet Driver

Transceiver Driver but requires its preceding initialization and configuration.

The Ethernet Interface module doesn't take care of configuring Ethernet

SWS\_EthIf\_00304, SWS\_EthIf\_00306

SWS\_EthIf\_00237, SWS\_EthIf\_00245

SWS\_EthIf\_91005, SWS\_EthIf\_91014, SWS\_EthIf\_91016, SWS\_EthIf\_91018,

SWS\_EthIf\_91003, SWS\_EthIf\_91007

SWS\_EthIf\_91020

17 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-16-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_Eth\_00106 The Ethernet Transceiver Driver shall

pre compile time.

SRS\_Eth\_00117 The Ethernet Transceiver Driver shall

hardware features

SRS\_Eth\_00125 The Ethernet Switch Driver shall

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization function

switch on/off wake up functionality at

provide access to standardized

support switch frame management

18 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Users of the Ethernet Interface identify Ethernet controller resources using an

**Figure 2: Basic Structure of the [Ethernet BSW stack](#page-17-1)**

<span id="page-17-3"></span><span id="page-17-2"></span>**7.1.1 Indexing scheme for Ethernet controller**

indexing scheme as depicted in [Figure 3.](#page-18-1)

<span id="page-17-0"></span>**7 Functional specification**

As part of the AUTOSAR Layered Software Architecture according to [\[2\],](#page-12-2) the Ethernet BSW modules also form a layered software stack. [Figure 2](#page-17-3) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several Ethernet controllers using the Ethernet Driver layer, which can be made up of

<span id="page-17-1"></span>**7.1 Ethernet BSW stack**

several Ethernet Drivers modules.

19 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 3: Ethernet Interface controller indexing scheme**

The Ethernet Interface is using an index (EthIfCtrlIdx) to abstract the access to VLANs from the underlying communication system compromised of Ethernet

Therefore the Ethernet Interface shall implement a mapping from Ethernet Interface controllers (EthIfCtrlIdx) to respective hardware ressource controllers (EthCtrlId +

Since the EthIf is not concerned with the individual EthSwtPorts which belong to the individual EthSwtes there is no indexing scheme for EthSwtPorts required in the EthIf. Any BSW module which interacts with EthSwtPorts can directly refer to the

The EthIf shall dispatch all accesses by the EthIfSwitchIdx index to the respective

<span id="page-18-1"></span>[SWS\_EthIf\_00003] ⌈

[SWS\_EthIf\_00224] ⌈

<span id="page-18-0"></span>EthTrcvId).⌋ ()

Controller and Ethernet Transceiver.

**7.1.2 Indexing scheme for Ethernet switches**

ECU configuration of the EthSwtPort for the indexing..

EthSwt driver module with the EthSwtIdx value⌋ ()

20 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-19-0"></span>**7.1.3 Ethernet Interface main function**

configurable at system configuration time.⌋()

interfaces of the Ethernet Interface module.

The Ethernet Interface shall implement main functions to be used for frame

transmission confirmation and frame reception in polling mode with a calling period

This chapter lists requirements that shall be fulfilled by Ethernet Interface module

The Ethernet Interface module shall support pre-compile time, link time and post-

The header file *EthIf.h* shall include a software and specification version number.⌋()

The Ethernet Interface module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers of related code

In case development error detection is enabled for the Ethernet Interface module: The Ethernet Interface module shall check API parameters for validity and report

The Ethernet Interface module shall implement the API functions specified by the Ethernet Interface SWS as real C-code functions and shall not implement the API as

None of the Ethernet Interface module header files shall define global variables.⌋()

The Ethernet Interface module environment comprises all modules which are calling

[SWS\_EthIf\_00004] ⌈

<span id="page-19-1"></span>**7.1.4 Requirements**

implementations.

[SWS\_EthIf\_00005] ⌈

[SWS\_EthIf\_00006] ⌈

[SWS\_EthIf\_00007] ⌈

files and header files.⌋()

detected errors to the DET.⌋()

DET API functions are specified in [\[14\].](#page-12-3)

macros for object code deliveries.⌋()

<span id="page-19-2"></span>**7.1.5 Configuration description**

[SWS\_EthIf\_00008] ⌈

[SWS\_EthIf\_00010] ⌈

[SWS\_EthIf\_00011] ⌈

build time configuration.⌋()

21 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Caveat: the virtual controller represents the untagged VLAN if no VLAN ID is set.⌋()

The Ethernet Driver and Transceiver deal only with real controllers and are not aware

The Ethernet Interface module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should contain

The MCG shall read the ECU configuration description of the Ethernet Driver and the Ethernet Interface module(s). While cluster related configuration parameters are contained in the Ethernet Interface module configuration description, Ethernet Driver related configuration data is contained in the Ethernet Driver module configuration description. The Ethernet Interface module specific configuration tool shall read both ECU module descriptions to derive the configuration data for all Ethernet Drivers

The MCG shall ensure the consistency of the generated configuration data.⌋()

The configuration of the Ethernet Interface module shall be configured at ECU configuration time. None of the communication parameters shall be configured at

The start address of post-build time configuration data shall be passed during module

An assignment of those configuration classes to configuration parameters can be

A detailed description of all Ethernet Interface related configuration parameters can be found in chapter [10](#page-133-0) of this document. Additionally, the configuration description of the Ethernet Driver (see chapter 10 of [\[5\]](#page-12-4) ) shall be evaluated for Ethernet Interface

The Ethernet Interface shall support Virtual Local Area Networks (VLAN).⌋()

The Ethernet Interface shall encapsulate Virtual Local Area Networks (VLAN) into virtual controllers (Ethernet Interface controller) representing a dedicated VLAN. All BSW modules above the Ethernet Interface shall interact based on those virtual

[SWS\_EthIf\_00012] ⌈

[SWS\_EthIf\_00117] ⌈

[SWS\_EthIf\_00118] ⌈

[SWS\_EthIf\_00013] ⌈

[SWS\_EthIf\_00014] ⌈

found in chapter [10.](#page-133-0)

<span id="page-20-0"></span>module configuration.

**7.1.6 VLAN support**

[SWS\_EthIf\_00128] ⌈

[SWS\_EthIf\_00129] ⌈

of the existence of virtual controllers.

controllers.

initialization (see chapter [8.3.1\)](#page-28-1).⌋()

runtime.⌋()

recommended configuration parameter values.⌋()

mapped to the Ethernet Interface module.⌋()

22 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIf shall delay the shutdown of an EthIfPhysController referencing a EthIfSwitch until all EthSwtPorts of the referenced switch are in state ETH\_MODE\_DOWN.⌋ ()

The Ethernet Interface shall use the buffers provided by the Ethernet Driver for VLAN

Note: Enabling wake-up support in EthIf makes only sense if the underlying EthTrcv

Switch Management enables the possibility to control an Ethernet frame regarding a Switch-Port specific ingress and egress handling as well as providing a Switch-Port

particular for EthTSyn, which requires Port specific information associated to a time

For an introduction of the basic HW architecture and interaction, please refer to [5].

**Note:** Switch management API's supporting the <Upper Layer> to gather / modify

<span id="page-21-3"></span>For more details regarding time measurement with Switches, please refer to [19].

EthIfWakeUpSupport EthIfSwitchPortGroups are requested to be ACTIVE or DOWN. The request will be handled and rated by the EthIf. EthIf has to decide either the EthIfSwichPortGroup is put to DOWN or ACTIVE state. ACTIVE-request for

EthIfSwitchPortGroup will always overrule DOWN-request for EthIfSwitchPortGroups. If a DOWN-request for a EthIfSwitchPortGroup is ready for execution, the EthIf will check the EthSwtPorts which are referenced by the EthIfSwitchPortGroup and decide

specific timestamp. This functionality is essential for other BSW modules, in

For more details regarding functional sequences, please refer to [20].

The Ethernet Interface supports wake up depending on the parameter

if the EthSwtPort can be set to DOWN state (switch off). If this is valid, the EthSwtPort is set to DOWN state after the configured switch off delay timer has

The Ethernet Interface supports wake up depending on the parameter

[SWS\_EthIf\_00130] ⌈

**7.1.7 Wake up support**

EthIfWakeUpSupport.

<span id="page-21-1"></span>supports also wake up.

**7.1.8 Switch Management support**

synchronization or path-delay measurement frame.

<span id="page-21-2"></span>Switch-Port specific communication attributes.

**7.1.10Switching of EthIfSwitchPortGroup**

**7.1.9 Global Time support**

expired.

[SWS\_EthIf\_00256]⌈

<span id="page-21-0"></span>support.⌋()

23 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Rationale: In case of using e.g. MDIO as control path for the EthSwt the

actions (e.g. switch of EthSwtPorts) have been finished.

**7.1.11 Link state accumulation of EthIfSwitchPortGroup**

reported to the BswM by calling BswM\_EthIf\_PortGroupLinkStateChg.

- All referenced EthSwtPort without a role have link down state

indicate the link state of the host port to the EthSM by calling

Otherwise its accumulated link state is link up."⌋ ()

The link state for a EthIfSwitchPortGroup is computed over all link states of the EthSwtPorts which are referenced by the EthIfSwitchPortGroup. Its status is DOWN

- Referenced EthSwtPort with the role "host port" or the role "up link port" has link

If the EthIfCtrl references a EthIfSwitch but no port group is configured, the EthIf shall

EthSM\_TrcvLinkStateChg for the EthIfController when the link state changes.⌋ ()

In case a EthIfSwitchPortGroup is not connected to any EthIfController, the EthIf shall indicate the accumulated link state of the EthIfSwitchPortGroup to the BswM by calling BswM\_EthIf\_PortGroupLinkStateChg for the EthIfSwitchPortGroup when the

link state changes (refer to SWS\_EthIf\_00259 for link state accumulation).⌋ ()

[SWS\_EthIf\_00257]⌈

[SWS\_EthIf\_00258]⌈

[SWS\_EthIf\_00259]⌈

[SWS\_EthIf\_00260]⌈

[SWS\_EthIf\_00261]⌈

[SWS\_EthIf\_00262]⌈

down state

if one of the following conditions is met:

ETH\_MODE\_ACTIVE.⌋ ()

<span id="page-22-0"></span>ETH\_MODE\_DOWN.⌋ ()

EthIfPhysController should stay in ETH\_MODE\_ACTIVE until all EthSwt controlling

If no EthIfSwitchPortGroup is configured, all EthSwtPorts belonging to a switch shall be switched on if a least one EthIfController referencing this switch is requested with

If no EthIfSwitchPortGroup is configured, all EthSwtPorts belonging to a switch shall

EthIf need to know the actual link state of the EthIfSwitchPortGroups. The link state for a EthIfSwitchPortGroup is computed over all link states of the EthSwtPorts which are referenced by the EthIfSwitchPortGroup. The execution of the computation is called the link state accumulation and the result is called the accumulated link state. The accumulated link state of the EthIfSwitchPortGroup is the actual state of the EthIfSwitchPortGroup. The actual state of EthIfSwtPortGroups referenced by a EthIfController is reported to the EthSM by calling EthSM\_TrcvLinkStateChg. The actual state of EthIfSwtPortGroups which are not referenced by any EthIfController is

be switched off if all EthIfController referencing this switch are requested with

24 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIf module was Development ETHIF\_E\_UNINIT 0x05

In case a EthIfSwitchPortGroup is connected to a EthIfController, the EthIf shall indicate the accumulated link state of the EthIfSwitchPortGroup to the EthSM by calling EthSM\_TrcvLinkStateChg for the EthIfController when the link state changes

The Ethernet Interface shall support Wireless Ethernet specific functionality,

The Wireless functions are divided in controller and transceiver specific functionality. Mainly, transmission and reception parameters are being exchanged with the EthIf

The Transceiver is being called for general configuration of the wireless radio and the

The parameter values are requested or transmitted by unique parameter identifiers.

*Type or error Relevance Related error code Value* 

ETHIF\_E\_INV\_CTRL\_IDX 0x01

ETHIF\_E\_INV\_TRCV\_IDX 0x02

ETHIF\_E\_INV\_SWT\_IDX 0x03

ETHIF\_E\_INV\_PORT\_GROUP\_IDX 0x04

Development

Development

Development

Error

Error

Error

Error

Invalid switch index Development

<span id="page-23-1"></span>They are defined within the controller and transceiver specification [\[20\]](#page-13-2) [\[21\].](#page-13-3)

The controller is being called only for buffer specific transmission and reception

<span id="page-23-0"></span>(refer to SWS\_EthIf\_00259 for link state accumulation).⌋ ()

depending on the parameter EthIfEnableWEthApi.⌋ ( )

upper module and the controller/transceiver.

 EthIf\_GetBufWRxParams EthIf\_GetBufWTxParams EthIf\_SetBufWTxParams

**7.1.12 Wireless Ethernet Support**

[SWS\_EthIf\_00340]⌈

parameters by the APIs:

wireless radio's channel by:

 EthIf\_SetRadioParams EthIf\_SetChanRxParams EthIf\_SetChanTxParams EthIf\_GetChanRxParams

**7.2 Error classification**

<span id="page-23-2"></span>**7.2.1 Development Errors**

[SWS\_EthIf\_00017] ⌈

Invalid controller

Invalid transceiver

Invalid port group

index

index

index

AUTOSAR CP R19-11

*[hex]*

ETHIF\_E\_PARAM\_POINTER 0x06

ETHIF\_E\_INV\_PARAM 0x07

ETHIF\_E\_INIT\_FAILED 0x08

25 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

not initialized Error

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-24-1"></span>There are no runtime errors.

<span id="page-24-2"></span>There are no transient faults.

<span id="page-24-3"></span>There are no production errors.

**7.2.1 Extended Production Errors**

There are no extended production errors.

**7.2.4 Production Errors**

Invalid parameter Development

Initialization failure Development

Development

Error

Error

Error

Invalid pointer in parameter list

<span id="page-24-0"></span>⌋()

26 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthSwt Eth\_GeneralTypes.h EthSwt\_MacLearningType

Eth\_GeneralTypes.h Eth\_TxStatsType

<span id="page-25-0"></span>**8 API specification**

This chapter lists all types included from the following module:

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

EcuM EcuM.h EcuM\_WakeupSourceType

Eth\_GeneralTypes.h EthTrcv\_BaudRateType

Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType

Eth\_GeneralTypes.h EthTrcv\_DuplexModeType

Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType

Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType

Eth\_GeneralTypes.h EthTrcv\_WakeupModeType

Eth\_GeneralTypes.h Eth\_BufIdxType

Eth\_GeneralTypes.h Eth\_CounterType

Eth\_GeneralTypes.h Eth\_FilterActionType

Eth\_GeneralTypes.h Eth\_DataType

Eth\_GeneralTypes.h Eth\_FrameType

Eth\_GeneralTypes.h Eth\_ModeType

Eth\_GeneralTypes.h Eth\_RxStatsType

Eth\_GeneralTypes.h Eth\_RxStatusType

Eth\_GeneralTypes.h Eth\_TimeStampType

Eth\_GeneralTypes.h Eth\_TimeStampQualType

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Eth\_GeneralTypes.h Eth\_MacVlanType

Eth\_GeneralTypes.h EthTrcv\_LinkStateType

<span id="page-25-1"></span>**8.1 Imported types**

**[SWS\_EthIf\_00023]**⌈

Eth\_GeneralTypes

Eth\_GeneralTypes.h EthSwt\_MgmtInfoType

Eth\_GeneralTypes.h EthSwt\_MgmtOwner

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Std

<span id="page-26-0"></span>⌋()

<span id="page-26-2"></span>⌋()

WEth\_GeneralTypes

**8.2 Type definitions**

<span id="page-26-1"></span>**8.2.1 EthIf\_ConfigType**

*Kind* Structure

*Available via* EthIf.h

**[SWS\_EthIf\_91101]**⌈

*Kind* Type

*Name* EthIf\_ConfigType

**8.2.2 EthIf\_SwitchPortGroupIdxType**

*Name* EthIf\_SwitchPortGroupIdxType

**[SWS\_EthIf\_00149]**⌈

Eth\_GeneralTypes.h EthSwt\_MgmtObjectType

Eth\_GeneralTypes.h EthSwt\_PortMirrorCfgType

Eth\_GeneralTypes.h EthSwt\_PortMirrorStateType

WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

WEth\_GeneralTypes.h WEth\_BufWRxParamIdType

WEth\_GeneralTypes.h WEth\_BufWTxParamIdType

Eth\_GeneralTypes.h EthSwt\_MgmtObjectValidType

27 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Implementation specific structure of the post build configuration

28 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Derived* 

*Available* 

<span id="page-27-0"></span>⌋()

*from* uint8

*via* EthIf.h

**[SWS\_EthIf\_91010]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Available* 

*Elements*

<span id="page-27-1"></span>⌋()

*via* EthIf.h

**[SWS\_EthIf\_91057]**⌈

*Kind* Structure

**8.2.3 EthIf\_MeasurementIdxType**

*Name* EthIf\_MeasurementIdxType

ETHIF\_MEAS\_DROP\_

ETHIF\_MEAS\_ RESERVED\_1

ETHIF\_MEAS\_ RESERVED\_2

ETHIF\_MEAS\_ RESERVED\_3

**8.2.4 EthIf\_SignalQualityResultType**

*Name* EthIf\_SignalQualityResultType

HighestSignalQuality

*Type* uint32

*Description* Index to select specific measurement data

*Range* 0..255 -- --

*Description* Data Type that represents the Ethernet interface switch port group index. The index is

CRTLIDX 0x01 Measurement index of dropped datagrams

0x7F reserved by AUTOSAR

EF Vendor specific range

0x02-

0x80-0x

0xF0-0x

ETHIF\_MEAS\_ALL 0xFF represents all measurement indexes

caused by invalid CrtlIdx/VLAN

FE reserved by AUTOSAR (future use)

zero based and unique for every configured switch port group.

*Comment* the highest signal quality of a link since last clear

*Comment* the lowest link signal quality of a link since last clear

Note: All functions in this chapter requires previous initialization (EthIf\_Init), except

const EthIf\_ConfigType\* CfgPtr

LowestSignalQuality

*Type* uint32

ActualSignalQuality

*Description* --

**8.3.1 EthIf\_Init**

*Syntax*

**[SWS\_EthIf\_00024]**⌈

<span id="page-28-0"></span>⌋()

*Available via* EthIf.h

**8.3 Function definitions**

*Service Name* EthIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* EthIf.h

⌋() [SWS\_EthIf\_00025] ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Type* uint32

This is a list of functions provided for upper layer modules.

void EthIf\_Init (

*Parameters (in)* CfgPtr Points to the implementation specific structure

<span id="page-28-1"></span>the following ones: EthIf\_Init, EthIf\_GetVersionInfo

)

*Description* Initializes the Ethernet Interface

*Comment* the actual signal quality

29 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

30 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

(EthIfPhysControllerIdx) if mode ETH\_MODE\_ACTIVE has been requested first time

The function shall store the access to the configuration structure for subsequent API

The function shall change the state of the component from uninitialized to

<span id="page-29-0"></span>the development error ETHIF\_E\_INIT\_FAILED.⌋()

uint8 CtrlIdx,

Eth\_ModeType CtrlMode

Interface

E\_OK: success

The function EthIf\_SetControllerMode shall forward the call to function Eth\_SetControllerMode of the corresponding Ethernet Controller Driver

for the Ethernet Interface Controller referencing the Ethernet Controller.⌋()

If development error detection is enabled: the function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise

Std\_ReturnType EthIf\_SetControllerMode (

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

E\_NOT\_OK: controller mode could not be changed

CtrlMode ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_

ACTIVE: enable the controller

calls.⌋()

initialized.⌋()

[SWS\_EthIf\_00114] ⌈

[SWS\_EthIf\_00116] ⌈

**[SWS\_EthIf\_00034]**⌈

*Service ID [hex]* 0x03

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00035] ⌈

*Return value* Std\_Return-

Type

*Description* Enables / disables the indexed controller

*Syntax*

**8.3.2 EthIf\_SetControllerMode**

*Service Name* EthIf\_SetControllerMode

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

31 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

[SWS\_EthIf\_00263]⌈

[SWS\_EthIf\_00264]⌈

[SWS\_EthIf\_00265]⌈

ETH\_MODE\_ACTIVE.⌋ ()

[SWS\_EthIf\_00411]⌈

Ethernet switch port.⌋ ()

Ethernet switch port.⌋ ()

[SWS\_EthIf\_00412]⌈

action.

changed.

mode is ETH\_MODE\_DOWN.⌋()

The function EthIf\_SetControllerMode shall forward the call to function Eth\_SetControllerMode of the corresponding Ethernet Controller Driver

Ethernet Interface Controller referencing the Ethernet Controller.⌋ ()

the callouts to upper layers when the EthIfController is disabled.

(EthIfPhysControllerIdx) if mode ETH\_MODE\_DOWN has been requested for all

Note: in case of VLAN support, it means that EthIf has to store internally the state of each EthIfController in order to filter out the requests from upper layers and disable

If EthIf\_SetController is called for an EthIfController with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control" then EthIf shall forward the call to function EthSwt\_SetSwitchPortMode for all ports of the

requested for the first EthIfSwitchPortGroup referencing the port and the current port

handled by BswM with the call of API EthIf\_SwitchPortGroupRequestMode. This can be configured within the BswM via the BswMEthIfSwitchPortGroupRequestMode

If EthIf\_SetController is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control" then EthIf shall forward the call to function EthSwt\_SetSwitchPortMode for all ports of the

A call of the EthIf\_SetControllerMode causes an asynchronous indication by calling EthIf\_CtrlModeIndication, if the mode of the referenced EthIfPhysController has

If EthIf\_SetController is called for an EthIfController with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control" and EthIf validate to call EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE (see SWS\_EthIf\_00264) for a Ethernet switch port, then EthIf shall also call function EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE for that

If EthIf\_SetController is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control" and EthIf validate to call EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN (see SWS\_EthIf\_00265) for a Ethernet switch port, then EthIf shall also call function EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN for that

respective EthIf\_SwitchPortGroup if the mode ETH\_MODE\_DOWN has been requested for all Switch Port Groups referencing the port and the current mode is

respective EthIfSwitchPortGroup if the mode ETH\_MODE\_ACTIVE has been

Note: EthIfSWitchPortGroups that shall be switched according to PNC state are

32 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

In the context of EthIf\_CtrlModeIndication the function EthTrcv\_SetTransceiverMode

shall be called if the EthIfController has a reference to a EthIfTransceiver. If

EthTrcv\_SetTransceiverMode shall be called with ETH\_MODE\_ACTIVE. If

EthTrcv\_SetTransceiverMode shall be called with ETH\_MODE\_DOWN.⌋ ()

with ETHTRCV\_LINK\_STATE\_ACTIVE. If EthIfController was called with

EthTrcv\_TransceiverLinkStateRequest shall be called if the EthIfController has a

ETH\_MODE\_ACTIVE, then EthTrcv\_TransceiverLinkStateRequest shall be called

ETH\_MODE\_DOWN, then EthTrcv\_TransceiverLinkStateRequest shall be called

In the context of EthIf\_CtrlModeIndication the function EthSwt\_SetSwitchPortMode shall be called for all EthSwtPorts of a EthIfSwitchPortGroup if the EthIfController has

a reference to a EthIfSwitchPortGroup and the reference is of type "control". If ETH\_MODE\_DOWN is requested, the EthIf has to ensure that only those EthSwtPorts are set to ETH\_MODE\_DOWN which are not requested

EthIf\_SwitchPortGroup or the reference is of type "link information" the requested modes are not forwarded. This EthIf\_SwitchPortGroups will be requested by an

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

<span id="page-31-0"></span>ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

*Syntax* Std\_ReturnType EthIf\_GetControllerMode (

uint8 CtrlIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

Rationale: In case the respective EthIfController has no reference to an

upper layer (e.g. BswM) with API EthIf\_SwitchPortGroupRequestMode.

EthIfController was called with ETH\_MODE\_ACTIVE, then

EthIfController was called with ETH\_MODE\_DOWN, then

In the context of EthIf\_CtrlModeIndication the function

with ETHTRCV\_LINK\_STATE\_DOWN.⌋ ()

reference to a EthIfTransceiver. If EthIfController was called with

ETH\_MODE\_ACTIVE by another EthIfSwitchPortGroup.⌋ ()

[SWS\_EthIf\_00266]⌈

[SWS\_EthIf\_00413]⌈

[SWS\_EthIf\_00267]⌈

[SWS\_EthIf\_00036] ⌈

[SWS\_EthIf\_00037] ⌈

**[SWS\_EthIf\_00039]**⌈

**8.3.3 EthIf\_GetControllerMode**

*Service Name* EthIf\_GetControllerMode

E\_NOT\_OK.⌋()

33 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Eth\_ModeType\* CtrlModePtr

Interface

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

*(out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled ETH\_MODE\_ ACTIVE: the controller is enabled

E\_NOT\_OK: controller could not be initialized

E\_OK: success

The function EthIf\_GetControllerMode shall forward the call to function Eth\_GetControllerMode of the corresponding Ethernet Controller Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

If development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the development

error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

)

*Service ID [hex]* 0x04

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00040] ⌈

[SWS\_EthIf\_00041] ⌈

[SWS\_EthIf\_00042] ⌈

[SWS\_EthIf\_00043] ⌈

**[SWS\_EthIf\_00233]**⌈

**8.3.4 EthIf\_SetTransceiverWakeupMode**

*Service Name* EthIf\_SetTransceiverWakeupMode

<span id="page-32-0"></span>E\_NOT\_OK.⌋()

E\_NOT\_OK.⌋()

(EthIfPhysControllerIdx).⌋()

Type

*Description* Obtains the state of the indexed controller

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

34 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Std\_ReturnType EthIf\_SetTransceiverWakeupMode (

TrcvIdx Index of the transceiver within the context of the Ethernet Interface

WUM\_CLEAR: clears transceiver wake up reason

ETHTRCV\_WUM\_DISABLE: disable transceiver wake up

ETHTRCV\_WUM\_ENABLE: enable transceiver wake up ETHTRCV\_

E\_NOT\_OK: transceiver wake up could not be changed or wake-up

EthTrcv\_WakeupModeType TrcvWakeupMode

uint8 TrcvIdx,

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* EthIf.h

[SWS\_EthIf\_00234] ⌈

[SWS\_EthIf\_00268] ⌈

[SWS\_EthIf\_00269] ⌈

ETHTRCV\_WUM\_DISABLE⌋()

ETHTRCV\_WUM\_ENABLE.⌋()

ETHTRCV\_WUM\_DISABLE.⌋()

*(in)*

⌋()

*[hex]* 0x2e

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Trcv Wakeup Mode

ReturnType

transceiver

E\_OK: success

reason could not be cleared

*Description* Enables / disables the wake up mode or clear the wake-up reason of the indexed

The function EthIf\_SetTransceiverWakeupMode shall forward the call to function EthTrcv\_SetTransceiverWakeupMode of the corresponding Ethernet Transceiver Driver (EthIfTransceiverIdx) if mode ETHTRCV\_WUM\_ENABLE has been requested

The function EthIf\_SetTransceiverWakeupMode shall forward the call to function EthTrcv\_SetTransceiverWakeupMode of the corresponding Ethernet Transceiver Driver (EthIfTransceiverIdx) if mode ETHTRCV\_WUM\_DISABLE has been requested

The function EthIf\_SetTransceiverWakeupMode shall forward the call to function EthTrcv\_SetTransceiverWakeupMode of the corresponding Ethernet Transceiver Driver (EthIfTransceiverIdx) if mode ETHTRCV\_WUM\_CLEAR has been requested

and the current state of the requested Ethernet Transceiver Driver is

and the current state of the requested Ethernet Transceiver Driver is

and the current state of the requested Ethernet Transceiver Driver is

35 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function EthIf\_GetTransceiverWakeupMode shall forward the call to function EthTrcv\_GetTransceiverWakeupMode of the corresponding Ethernet Transceiver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthIf\_GetTransceiverWakeupMode (

EthTrcv\_WakeupModeType\* TrcvWakeupModePtr

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet

ETHTRCV\_WUM\_DISABLE: transceiver wake up is disabled ETHTRCV\_WUM\_ENABLE: transceiver wake up is enabled

Type E\_NOT\_OK: transceiver wake up mode could not be obtained

Interface

*Description* Returns the wake up mode of the indexed transceiver

<span id="page-34-0"></span>parameter EthIfWakeUpSupport.⌋(SRS\_Eth\_00106)

**8.3.5 EthIf\_GetTransceiverWakeupMode**

*Service Name* EthIf\_GetTransceiverWakeupMode

TrcvWakeup ModePtr

)

uint8 TrcvIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

[SWS\_EthIf\_00235] ⌈

[SWS\_EthIf\_00236] ⌈

[SWS\_EthIf\_00237] ⌈

**[SWS\_EthIf\_00238]**⌈

*[hex]* 0x2f

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00239] ⌈

Driver (EthIfTransceiverIdx).⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

E\_NOT\_OK.⌋()

36 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

E\_OK when function has been successfully executed E\_NOT\_OK when function could not be successfully

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

If development error detection is enabled: the function shall check the parameter TrcvWakeupModePtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthIf\_CheckWakeup ( EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource source (transceiver) which initiated the wake up event

executed

*Description* Service is called by integration code to check a wakeup source.

<span id="page-35-0"></span>parameter EthIfGetTransceiverWakeupModeApi.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

[SWS\_EthIf\_00240] ⌈

[SWS\_EthIf\_00241] ⌈

[SWS\_EthIf\_00242] ⌈

[SWS\_EthIf\_00243] ⌈

**[SWS\_EthIf\_00244]**⌈

*Service ID [hex]* 0x30

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

⌋() [SWS\_EthIf\_00245] ⌈

*Return value* Std\_Return-

Type

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

**8.3.6 EthIf\_CheckWakeup**

*Service Name* EthIf\_CheckWakeup

)

E\_NOT\_OK.⌋()

E\_NOT\_OK.⌋()

37 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function EthIf\_GetPhysAddr shall forward the call to the respective Ethernet

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Ptr Physical source address (MAC address) in network byte order.

The function EthIf\_CheckWakeup shall forward the call to function EthTrcv\_CheckWakeup of the respective Ethernet Transceiver Driver.⌋(

<span id="page-36-0"></span>the configuration parameter EthIfWakeUpSupport.⌋()

void EthIf\_GetPhysAddr (

Interface

*Description* Obtains the physical source address used by the indexed controller

uint8 CtrlIdx, uint8\* PhysAddrPtr

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter WakeupSource for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return

The function EthIf\_CheckWakeup() shall be pre-compile time configurable On/Off by

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

SRS\_Eth\_00106)

E\_NOT\_OK.⌋()

E\_NOT\_OK.⌋()

[SWS\_EthIf\_00246] ⌈

[SWS\_EthIf\_00247] ⌈

[SWS\_EthIf\_00248] ⌈

**[SWS\_EthIf\_00061]**⌈

*Service ID [hex]* 0x08

*(inout)* None

*Return value* None

*Available via* EthIf.h

⌋() [SWS\_EthIf\_00062] ⌈

Controller Driver.⌋()

*Parameters (out)* PhysAddr

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

**8.3.7 EthIf\_GetPhysAddr**

*Service Name* EthIf\_GetPhysAddr

)

38 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function EthIf\_SetPhysAddr shall forward the call to the respective Ethernet

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Pointer to memory containing the physical source address (MAC

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-37-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

void EthIf\_SetPhysAddr (

const uint8\* PhysAddrPtr

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

address) in network byte order.

*Description* Sets the physical source address used by the indexed controller.

Driver.

uint8 CtrlIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the

[SWS\_EthIf\_00063] ⌈

[SWS\_EthIf\_00064] ⌈

[SWS\_EthIf\_00065] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.8 EthIf\_SetPhysAddr**

*Service Name* EthIf\_SetPhysAddr

)

PhysAddr Ptr

**[SWS\_EthIf\_00132]**⌈

*Service ID [hex]* 0x0d

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

⌋() [SWS\_EthIf\_00134] ⌈

Controller Driver.⌋()

*Sync/Async* Synchronous

*Syntax*

development error ETHIF\_E\_UNINIT.⌋()

39 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Ethernet Controller is not capable to do the filtering, the software has to do this.

E\_OK: filter was successfully changed E\_NOT\_OK: filter could not be changed

*Description* Update the physical source address to/from the indexed controller filter. If the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

Std\_ReturnType EthIf\_UpdatePhysAddrFilter (

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Action Add or remove the address from the Ethernet controllers filter.

address of the layer 2 Ethernet packet.

Pointer to memory containing the physical destination address (MAC address) in network byte order. This is the multicast destination

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-38-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 CtrlIdx,

const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

Driver.

EthIf\_Init was previously called. If the check fails, the function shall raise the

[SWS\_EthIf\_00135] ⌈

[SWS\_EthIf\_00136] ⌈

[SWS\_EthIf\_00137] ⌈

**[SWS\_EthIf\_00139]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* EthIf.h

*(in)*

*[hex]* 0x0c

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.9 EthIf\_UpdatePhysAddrFilter**

*Service Name* EthIf\_UpdatePhysAddrFilter

PhysAddr Ptr

Std\_- Return-Type

)

*Sync/Async* Synchronous

development error ETHIF\_E\_UNINIT.⌋()

40 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* MacAddrPtr MAC-address for which a switch port is searched over which the

node with this MAC-address can be reached.

E\_NOT\_OK: an error occurred, e.g. multiple ports were found

The function EthIf\_SetPhysAddrFilter shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetPortMacAddr (

const uint8\* MacAddrPtr, uint8\* SwitchIdxPtr, uint8\* PortIdxPtr

SwitchIdxPtr Pointer to the switch index

E\_OK: success

*Description* Obtains the port over which this MAC-address can be reached

PortIdxPtr Pointer to the port index

<span id="page-39-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

⌋() [SWS\_EthIf\_00140] ⌈

Controller Driver.⌋()

[SWS\_EthIf\_00141] ⌈

[SWS\_EthIf\_00142] ⌈

[SWS\_EthIf\_00143] ⌈

**[SWS\_EthIf\_00190]**⌈

*[hex]* 0x28

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(out)*

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.10EthIf\_GetPortMacAddr**

*Service Name* EthIf\_GetPortMacAddr

)

development error ETHIF\_E\_UNINIT.⌋()

41 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*(in)* switchIdx Index of the switch within the context of the Ethernet Switch Driver

In: Maximum number of elements which can be written into the arl Table Out: Number of elements which are currently available in the

Returns a pointer to the memory where the ARL table of the switch consisting of a list of structs with MAC-address, VLAN-ID and port

E\_NOT\_OK: requested switchIdx is not valid or inactive

The function EthIf\_GetPortMacAddr shall return the switch and port index over which the given MAC-address is reachable. If multiple or no ports are possible, this API call will return E\_NOT\_OK. EthSwt\_GetPortMacAddr will be called for all Ethernet Switch

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter MacAddrPtr, SwitchIdxPtr and PortIdxPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetArlTable (

Eth\_MacVlanType\* arlTableListPointer

EthSwitch module.

shall be stored.

E\_OK: success

uint16\* numberOfElements,

uint8 switchIdx,

⌋() [SWS\_EthIf\_00191] ⌈

[SWS\_EthIf\_00192] ⌈

[SWS\_EthIf\_00193] ⌈

[SWS\_EthIf\_00194] ⌈

<span id="page-40-0"></span>**8.3.11EthIf\_GetArlTable**

*Name* EthIf\_GetArlTable

)

*Reentrancy* Non Reentrant

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous /Asynchronous

numberOf Elements

arlTableList Pointer

**[SWS\_EthIf\_00196]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*[hex]* 0x29

parameter: EthIfGetPortMacAddrApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

drivers.⌋()

Obtains the address resolution table of a switch and copies the list into a user provided buffer. The function will copy all or numberOfElements into the output list. If input value of numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. arlTableListPointer may be NULL\_

The function EthIf\_GetArlTable shall return a list of structs with MAC-address, VLAN-

The function EthIf\_GetArlTable shall forward the call to function EthSwt\_GetArlTable

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter ArlTable for being valid. If the check fails, the function shall raise the development

EthIf\_Init was previously called. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetCtrlIdxList (

uint8\* NumberOfCtrlIdx, uint8\* CtrlIdxListPtr

42 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

in: maximum number of controllers in CtrlIdxListPtr, 0 to return the number of controllers but without filling CtrlIdxListPtr. out: number of

*Description*

⌋()

*Available via* EthIf.h

[SWS\_EthIf\_00197] ⌈

[SWS\_EthIf\_00254] ⌈

[SWS\_EthIf\_00198] ⌈

[SWS\_EthIf\_00199] ⌈

[SWS\_EthIf\_00200] ⌈

**[SWS\_EthIf\_91053]**⌈

*[hex]* 0x44

*(in)* None

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

**8.3.12EthIf\_GetCtrlIdxList**

*Service Name* EthIf\_GetCtrlIdxList

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

NumberOf CtrlIdx

parameter: EthIfGetArlTable.⌋()

PTR in this case.

ID and port for the indexed switch.⌋()

of the respective Ethernet Switch Driver.⌋()

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-41-0"></span>error ETHIF\_E\_PARAM\_POINTER.⌋()

43 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*(in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

active controllers.

Ptr List of active controller indexes

E\_OK: success E\_NOT\_OK: failure

*Description* Returns the number and index of all active Ethernet controllers.

The optional EthIf\_GetCtrlIdxList API shall return only the NumberOfCtrlIdx which are

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the OUT

NumberOfCtrlIdx is greater 0x00. If the check fails, the function shall raise the

parameter CtrlIdxListPtr for being valid only if the the OUT parameter

Std\_ReturnType EthIf\_GetVlanId (

Interface

*Parameters* 

*Return value*

*Available via* EthIf.h

[SWS\_EthIf\_00298]⌈

[SWS\_EthIf\_00299]⌈

[SWS\_EthIf\_00300]⌈

<span id="page-42-0"></span>**8.3.13EthIf\_GetVlanId**

*Service Name* EthIf\_GetVlanId

)

**[SWS\_EthIf\_91052]**⌈

*[hex]* 0x43

*(inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

CtrlIdxList

development error ETHIF\_E\_UNINIT.⌋ ()

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

uint8 CtrlIdx, uint16\* VlanIdPtr

Std\_- Return-Type

*(out)*

⌋()

active.⌋ ()

44 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*(out)* MeasurementDataPtr Reference to data buffer, where to copy

MeasurementIdx Data index of measurement data

MeasurementResetNeeded Flag to trigger a reset of the measurement data

measurement data

*(out)* VlanIdPtr Pointer to store the VLAN identifier (VID) of the Ethernet controller. 0

The optional EthIf\_GetVlanId API shall return the VlanId of the requested CtrlIdx.⌋ ()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter VlanId for being valid. If the check fails, the function shall raise the development error

> Std\_ReturnType EthIf\_GetAndResetMeasurementData ( EthIf\_MeasurementIdxType MeasurementIdx,

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

EthIf\_Init was previously called. If the check fails, the function shall raise the

E\_OK: success E\_NOT\_OK: failure

*Description* Returns the VLAN identifier of the requested Ethernet controller.

if the the Ethernet controller represents no virtual network (VLAN).

*Parameters* 

*Return value*

⌋()

*Available via* EthIf.h

[SWS\_EthIf\_00301]⌈

[SWS\_EthIf\_00302]⌈

[SWS\_EthIf\_00303]⌈

**[SWS\_EthIf\_91011]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x45

Std\_- Return-Type

development error ETHIF\_E\_UNINIT.⌋ ()

<span id="page-43-0"></span>**8.3.14EthIf\_GetAndResetMeasurementData**

*Name* EthIf\_GetAndResetMeasurementData

ETHIF\_E\_PARAM\_POINTER.⌋ ()

45 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function shall accept NULL\_PTR. In this case the measurement data shall not be

The function shall be pre compile time configurable On/Off by the configuration

If the VLAN is not active the Ethernet Interface shall increment the corresponding

*Return value* Std\_ReturnType E\_OK: successful

MeasurementDataPtr in this case.

*Description*

⌋()

⌋ ()

*Available via* EthIf.h

[SWS\_EthIf\_00308]⌈

[SWS\_EthIf\_00309]⌈

[SWS\_EthIf\_00310]⌈

[SWS\_EthIf\_00312]⌈

ETHIF\_MEAS\_ALL.⌋ ()

[SWS\_EthIf\_00313]⌈

[SWS\_EthIf\_00314]⌈

[SWS\_EthIf\_00316]⌈

[SWS\_EthIf\_00317]⌈

[SWS\_EthIf\_00319]⌈

copied.⌋ ()

supported.⌋ ()

measurement index.⌋ ()

E\_NOT\_OK: failed

Allows to read and reset detailed measurement data for diagnostic purposes. Get all MeasurementIdx's at once is not supported. ETHIF\_MEAS\_ALL shall only be used

to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for

EthIf\_GetAndResetMeasurementData shall return measurement data for selected

For measurement index ETHIF\_MEAS\_DROP\_CRTLIDX the function shall return the number of all dropped datagrams, caused by invalid CrtlIdx/VLAN. If the VLAN is not enabled, all received VLAN tagged datagrams are invalid and shall be counted also.

The function shall return E\_NOT\_OK if the requested measurement index is not

The function shall reset all existing measurement data to 0, if

All measurement data which counts data shall not overrun.⌋ ()

parameter: EthIfGetAndResetMeasurementDataApi.⌋ ()

measurement data and filter the message.⌋ ()

MeasurementResetNeeded is true and measurement index is set to

46 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: The function shall check that the service EthIf\_Init () was previously called. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_StoreConfiguration (

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch

*Description* Stores the configuration of the learned MAC/Port tables of a switch in a persistent

The function EthIf\_StoreConfiguration shall read a list of values of the switch.⌋()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

E\_NOT\_OK: Configuration could not be persistently stored

Driver

manner and will be used by e.g. CDD.

<span id="page-45-0"></span>development error ETHIF\_E\_NOTINIT and return E\_NOT\_OK.⌋ ()

**8.3.15EthIf\_StoreConfiguration**

*Service Name* EthIf\_StoreConfiguration

*Sync/Async* Synchronous /Asynchronous

*Return value* Std\_ReturnType E\_OK: success

parameter: EthIfStoreConfigurationApi.⌋()

<span id="page-45-1"></span>development error ETHIF\_E\_UNINIT.⌋()

**8.3.16EthIf\_ResetConfiguration**

)

*Reentrancy* Non Reentrant

uint8 SwitchIdx

**[SWS\_EthIf\_00214]**⌈

*Service ID [hex]* 0x2c

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00215] ⌈

[SWS\_EthIf\_00216] ⌈

[SWS\_EthIf\_00217] ⌈

**[SWS\_EthIf\_00219]**⌈

*Syntax*

*Parameters* 

*Parameters* 

⌋()

47 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Service Name* EthIf\_ResetConfiguration

*Sync/Async* Synchronous /Asynchronous

*Return value* Std\_ReturnType E\_OK: success

remain.

parameter: EthIfResetConfigurationApi.⌋()

<span id="page-46-0"></span>development error ETHIF\_E\_UNINIT.⌋()

**8.3.17EthIf\_GetCurrentTime**

*Service Name* EthIf\_GetCurrentTime

)

uint8 CtrlIdx,

)

*Reentrancy* Non Reentrant

uint8 SwitchIdx

Std\_ReturnType EthIf\_ResetConfiguration (

*(in)* SwitchIdx Index of the switch within the context of the Ethernet Switch

The function EthIf\_ResetConfiguration shall read a list of values of the switch.⌋()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetCurrentTime (

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

E\_NOT\_OK: configuration could not be persistently resetted

Resets the configuration of the learned MAC/Port tables of a switch in a persistent manner and will be used by e.g. CDD. The statically configured entries shall still

Driver

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*[hex]* 0x2d

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00220] ⌈

[SWS\_EthIf\_00221] ⌈

[SWS\_EthIf\_00222] ⌈

**[SWS\_EthIf\_00154]**⌈

*Syntax*

48 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* EthIf.h

[SWS\_EthIf\_00155] ⌈

[SWS\_EthIf\_00156] ⌈

[SWS\_EthIf\_00157] ⌈

[SWS\_EthIf\_00158] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

development error ETHIF\_E\_UNINIT.⌋()

parameter: EthIfGlobalTimeSupport.⌋()

[SWS\_EthIf\_00473] DRAFT ⌈

providing an EthIf satellite.⌋()

*(out)*

⌋()

*(inout)* None

*[hex]* 0x22

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(in)* CtrlIdx Index of the addresses ETH controller.

timeStampPtr current time stamp

the remaining bits will be filled with 0.

raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

*Return value* Std\_ReturnType E\_OK: successful

timeQualPtr quality of HW time stamp, e.g. based on current drift

Returns a time value out of the HW registers according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range,

Important Note: EthIf\_GetCurrentTime may be called within an exclusive area.

E\_NOT\_OK: failed

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

The function shall be pre compile time configurable On/Off by the configuration

EthIf\_GetCurrentTime API from other partitions than its main function, e.g. by

The EthIf module shall apply appropriate mechanisms to allow calls of

EthIf\_Init was previously called. If the check fails, the function shall raise the

49 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-48-0"></span>**8.3.18EthIf\_EnableEgressTimeStamp**

*Name* EthIf\_EnableEgressTimeStamp

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx

stamping

void EthIf\_EnableEgressTimeStamp (

CtrlIdx Index of the addresses ETH controller.

BufIdx Index of the message buffer, where Application expects egress time

Activates egress time stamping on a dedicated message object. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the

message type is always "time stamped" by network design.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

EthIf\_Init was previously called. If the check fails, the function shall raise the

**[SWS\_EthIf\_00160]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

[SWS\_EthIf\_00161] ⌈

[SWS\_EthIf\_00162] ⌈

[SWS\_EthIf\_00164] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

development error ETHIF\_E\_UNINIT.⌋()

parameter: EthIfGlobalTimeSupport.⌋()

*(in)*

*[hex]* 0x23

50 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-49-0"></span>**8.3.19EthIf\_GetEgressTimeStamp**

)

*Service Name* EthIf\_GetEgressTimeStamp

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

timeStampPtr current time stamp

Std\_ReturnType EthIf\_GetEgressTimeStamp (

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the address ETH controller.

egress time stamping

E\_OK: success

called within the TxConfirmation() function.

*Description* Reads back the egress time stamp on a dedicated message object. It must be

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

BufIdx Index of the message buffer, where the Upper Layer expects

timeQualPtr quality of HW time stamp, e.g. based on current drift

E\_NOT\_OK: failed to read time stamp.

**[SWS\_EthIf\_00166]**⌈

*Service ID [hex]* 0x24

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00167] ⌈

[SWS\_EthIf\_00168] ⌈

[SWS\_EthIf\_00169] ⌈

[SWS\_EthIf\_00170] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

Type

development error ETHIF\_E\_UNINIT.⌋()

*Parameters (in)*

*Parameters* 

*Parameters* 

*(out)*

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

51 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthIf\_GetIngressTimeStamp (

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the addresses ETH controller.

ingress time stamping

E\_OK: success

*Description* Reads back the ingress time stamp on a dedicated message object. It must be

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

timeStampPtr current time stamp

called within the RxIndication() function.

DataPtr Pointer to the message buffer, where Application expects

timeQualPtr quality of HW time stamp, e.g. based on current drift

E\_NOT\_OK: failed to read time stamp.

const Eth\_DataType\* DataPtr,

<span id="page-50-0"></span>parameter: EthIfGlobalTimeSupport.⌋()

**8.3.20EthIf\_GetIngressTimeStamp**

)

*Service Name* EthIf\_GetIngressTimeStamp

uint8 CtrlIdx,

**[SWS\_EthIf\_00172]**⌈

*Service ID [hex]* 0x25

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00173] ⌈

[SWS\_EthIf\_00174] ⌈

[SWS\_EthIf\_00175] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

Type

development error ETHIF\_E\_UNINIT.⌋()

*Parameters (in)*

*Parameters* 

*Parameters* 

*(out)*

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

52 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If EthIf\_SwitchPortGroupRequestMode is called with ETH\_MODE\_DOWN EthIf shall

EthIf\_SwitchPortGroup if the mode ETH\_MODE\_DOWN has been requested for all

start a timer with EthIfSwitchOffPortTimedelay for all ports of the respective

EthIfSwitchPortGroups referencing the port and the current mode is

If development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If the check fails, the function

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthIf\_SwitchPortGroupRequestMode ( EthIf\_SwitchPortGroupIdxType PortGroupIdx,

Idx Index of the port group within the context of the Ethernet Interface

PortMode ETH\_MODE\_DOWN: Disable the Ethernet switch port group ETH\_ MODE\_ACTIVE: Enable the Ethernet switch port group

E\_NOT\_OK: port group mode could not be changed

Request a mode for the EthIfSwtPortGroup. The call shall be forwarded to EthSwt by calling EthSwt\_SetSwitchPortMode for all EthSwtPorts referenced by the port

shall raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

[SWS\_EthIf\_00176] ⌈

**[SWS\_EthIf\_91102]**⌈

*[hex]* 0x06

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

PortGroup

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00270]⌈

[SWS\_EthIf\_00271]⌈

ETH\_MODE\_ACTIVE.⌋ ()

*Return value* Std\_Return-

Type

group.

*(in)*

<span id="page-51-0"></span>parameter: EthIfGlobalTimeSupport.⌋()

**8.3.21EthIf\_SwitchPortGroupRequestMode**

*Service Name* EthIf\_SwitchPortGroupRequestMode

Eth\_ModeType PortMode

E\_OK: success

53 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Std\_ReturnType EthIf\_StartAllPorts (

If the timer to switch off ports (see SWS\_EthIf\_00270) elapses for a port, EthIf shall call EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN and EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN for the corresponding

Rationale: "Delaying with EthIfSwitchOffPortTimedelay is needed to ensure that if port is connected to an ECU without switch this ECU has shut down its transceiver and if port is connected to a port of a further switch that this port is shutdown at a

EthIfSwitchPortGroups are only disabled if all prior activation requests have been

If EthIf\_SwitchPortGroupRequestMode is called with ETH\_MODE\_ACTIVE, EthIf shall forward the call to function EthSwt\_SetSwitchPortMode for all EthSwtPorts of the respective EthIfSwitchPortGroup if the requested mode and the current mode are

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check that the provided

EthIfController. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

development error ETHIF\_E\_UNINIT and return E\_NOT\_OK.⌋ ()

ETHIF\_E\_INV\_PORT\_GROUP\_IDX and return E\_NOT\_OK.⌋ ()

<span id="page-52-0"></span>EthIfController is incidentally called by BswM

*Service Name* EthIf\_StartAllPorts

void

)

parameter PortGroupIdx addresses a port group not referenced by any

Rationale: Avoid that a EthIfSwitchPortGroup which shall be controlled by

Rationale: The implementation has to ensure that EthSwtPorts within

withdrawn. This could be realized e.g. by a counter mechanism.

EthSwtPort.⌋ ()

similar point in time.

[SWS\_EthIf\_00272]⌈

[SWS\_EthIf\_00273]⌈

[SWS\_EthIf\_00274]⌈

**8.3.22EthIf\_StartAllPorts**

*Service ID [hex]* 0x07

*Parameters (in)* None

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

**[SWS\_EthIf\_91103]**⌈

*Syntax*

different.⌋ ()

E\_NOT\_OK: port mode could not be started

54 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (inout)* None

*Parameters (out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00275]⌈

these ports.⌋ ()

[SWS\_EthIf\_00276]⌈

[SWS\_EthIf\_00277]⌈

**[SWS\_EthIf\_91003]**⌈

*Service ID* 0x38

*Syntax*

**8.3.23EthIf\_SetSwitchMgmtInfo**

*Service Name* EthIf\_SetSwitchMgmtInfo

)

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

⌋()

()

*Return value* Std\_ReturnType E\_OK: success

*Description* Request to start all configured ports

If EthIf\_StartAllPorts is called, EthIf shall call EthSwt\_SetSwitchPortMode with

ETHTRCV\_LINK\_STATE\_ACTIVE for all ports which are not in a port group

referenced by EthIfController and start a timer with EthIfPortStartupActiveTime for all

If the timer to switch off all ports (see SWS\_EthIf\_00275) elapses, EthIf shall call

EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN for all EthSwtPorts which are not requested with ETH\_MODE\_ACTIVE via EthIf\_SwitchPortGroupRequestMode⌋

Rationale: "Delaying with EthIfPortStartupActiveTime is needed to ensure that NM messages with PNC information are received and the requested PNCs are activated.

Note: EthIf\_StartAllPorts could be called in context of BswM\_EcuM\_CurrentWakeup. After a wakeup occurred on the wakeup line all EthIfPortGroups shall be activated to enable communication stack to receive NM messages (PNC information). With this it

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_SetSwitchMgmtInfo (

EthSwt\_MgmtInfoType\* MgmtInfoPtr

EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN and

is possible to start the EthIfSwitchPortGroups without starting a PNC.

<span id="page-53-0"></span>development error ETHIF\_E\_UNINIT and return E\_NOT\_OK.⌋ ()

ETH\_MODE\_ACTIVE and EthSwt\_PortLinkStateRequest with

55 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

CtrlIdx Index of an Ethernet Interface controller

MgmtInfoPtr Pointer to the management information

Provides additional management information along to an Ethernet frame that requires special treatment within the Switch. It has to be called between EthIf\_

E\_NOT\_OK: Setting of management infos failed

BufIdx Ethernet Tx Buffer index

*Return value* Std\_ReturnType E\_OK: Management infos successfully set

ProvideTxBuffer() and EthIf\_Transmit() of the related frame.

The function shall be pre compile time configurable ON/OFF by the configuration

If development error detection is enabled: the function shall check that the service

If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

*[hex]*

*(in)*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00125) [SWS\_EthIf\_00279]⌈

[SWS\_EthIf\_00280]⌈

[SWS\_EthIf\_00281]⌈

CtrlIdx for being valid.

[SWS\_EthIf\_00282]⌈

BufIdx for being valid.

[SWS\_EthIf\_00283]⌈

ETHIF\_E\_INV\_PARAM.⌋()

MgmtInfoPtr for being valid.

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

()

EthIf\_Init() was previously called.

parameter: EthIfSwitchManagementSupport.⌋ ()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

56 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Std\_ReturnType EthIf\_GetTxMgmtObject (

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

If the check fails, the function shall raise the development error

uint8 CtrlIdx,

Eth\_DataType\* DataPtr,

DataPtr Ethernet data pointer

*Description* Request the MgmtObject of the (in this context) unique DataPtr.

*Parameters (out)* \*\*MgmtObjectPtr MgmtObjectPtr Pointer to the management object

Std\_ReturnType EthIf\_GetRxMgmtObject (

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

CtrlIdx Index of an Ethernet Interface controller

E\_NOT\_OK: management object could not be obtained

<span id="page-55-0"></span>ETHIF\_E\_PARAM\_POINTER.⌋()

**8.3.24EthIf\_GetRxMgmtObject**

*Service Name* EthIf\_GetRxMgmtObject

)

*Return value* Std\_ReturnType E\_OK: success

**[SWS\_EthIf\_91105]**⌈

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Available via* EthIf.h

**8.3.25EthIf\_GetTxMgmtObject**

*Service Name* EthIf\_GetTxMgmtObject

)

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

**[SWS\_EthIf\_91106]**⌈

*Service ID [hex]* 0x48

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

<span id="page-55-1"></span>⌋()

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

E\_NOT\_OK: management object could not be obtained

CtrlIdx Index of an Ethernet Interface controller

Std\_ReturnType EthIf\_SwitchEnableTimeStamping (

CtrlIdx Index of the Ethernet controller within the context of the

BufIdx Index of the message buffer, where Application expects egress

E\_OK: Time stamping on egress successfully enabled E\_NOT\_OK: Enabling of time stamping on egress has been

BufIdx Ethernet Rx Buffer index

*Parameters (out)* \*\*MgmtObjectPtr Pointer to the management object

*Description* Request the MgmtObject of the (in this context) unique BufIdx.

*Return value* Std\_ReturnType E\_OK: success

**8.3.26EthIf\_SwitchEnableTimeStamping**

)

*Service Name* EthIf\_SwitchEnableTimeStamping

uint8 CtrlIdx,

*Parameters (out)* MgmtInfo Management information

CtrlIdx and BufIdx.

Eth\_BufIdxType BufIdx,

EthSwt\_MgmtInfoType\* MgmtInfo

Ethernet Interface

time stamping

failed

57 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Activates egress time stamping on a dedicated message object, addressed by

*Parameters (in)*

<span id="page-56-0"></span>⌋()

*Syntax*

*Parameters (inout)* None

*Available via* EthIf.h

**[SWS\_EthIf\_91007]**⌈

*Service ID [hex]* 0x39

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

⌋(SRS\_Eth\_00125)

Type

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

58 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

[SWS\_EthIf\_00387]⌈

[SWS\_EthIf\_00285]⌈

[SWS\_EthIf\_00286]⌈

[SWS\_EthIf\_00287]⌈

CtrlIdx for being valid.

[SWS\_EthIf\_00288]⌈

BufIdx for being valid.

[SWS\_EthIf\_00289]⌈

BufIdx for being valid.

[SWS\_EthIf\_00290]⌈

BufIdx for being valid.

ETHIF\_E\_INV\_PARAM.⌋ ()

ETHIF\_E\_INV\_PARAM.⌋ ()

<span id="page-57-0"></span>ETHIF\_E\_INV\_PARAM.⌋ ()

**8.3.27EthIf\_VerifyConfig**

*Service Name* EthIf\_VerifyConfig

)

**[SWS\_EthIf\_91012]**⌈

*[hex]* 0x40

*Syntax*

*Service ID* 

parameter: EthIfGlobalTimeSupport.⌋ ()

Eth\_Init() was previously called.

ETHIF\_E\_INV\_CTRL\_IDX.⌋ ()

If EthIf\_SwitchEnableTimeStamping is called, the EthIf shall call EthSwt\_PortEnableTimeStamp for every port in the group.⌋ ()

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

Std\_ReturnType EthIf\_VerifyConfig (

uint8 SwitchIdx, boolean\* Result

The function shall be pre compile time configurable ON/OFF by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋ ()

59 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Driver

SwitchIdx Index of the switch within the context of the Ethernet Switch

mode True Forwarding enabled, False Forwarding disabled

*(in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*(out)* Result Result of verification, TRUE: configureation verified ok, FALSE: configuraton values found corrupted

If development error detection is enabled: the function shall check that the service

Std\_ReturnType EthIf\_SetForwardingMode (

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋ (SRS\_BSW\_00101)(SRS\_BSW\_00369)

The function shall be compile time configurable On/Off by the configuration

E\_OK: Configuration verificaton succeeded,

Forwarded to EthSwt\_VerifyConfig. EthSwt\_VerifyConfig verifies the Switch Configuration depending on the HW-Architecture, HW-capability and the intended

E\_NOT\_OK: Configuration verification not succeeded.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00304]⌈

[SWS\_EthIf\_00305]⌈

**[SWS\_EthIf\_91013]**⌈

*Service ID [hex]* 0x41

*Parameters* None

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-58-0"></span>parameter: EthIfVerifyConfigApi.⌋ ()

**8.3.28EthIf\_SetForwardingMode**

*Service Name* EthIf\_SetForwardingMode

)

uint8 SwitchIdx, boolean mode

Type

accuracy of this verification.

E\_OK: stopping of frame forwarding succeeded,

*Description* Verifies the Switch Configuration. If Configuration is not valid, Switch is

If development error detection is enabled: the function shall check that the service

Std\_ReturnType EthIf\_GetTrcvSignalQuality (

EthIf\_SignalQualityResultType\* ResultPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

be stored.

*Description* Retrieves the signal quality of the link of the given Ethernet transceiver

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋ (SRS\_BSW\_00101)(SRS\_BSW\_00369)

The function shall be compile time configurable On/Off by the configuration

E\_NOT\_OK: stopping of frame forwarding not succeeded.

60 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (out)* ResultPtr Pointer to the memory where the signal quality in percent shall

E\_OK: The signal quality retrieved successfully

E\_NOT\_OK: The signal quality not retrieved successfully

*(inout)*

⌋()

*Parameters (out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00306]⌈

[SWS\_EthIf\_00307]⌈

**[SWS\_EthIf\_91056]**⌈

*Service ID [hex]* 0x18

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

Type

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Return value* Std\_Return-

Type

reconfigured.

parameter: EthIfSetForwardingModeApi.⌋ ()

<span id="page-59-0"></span>**8.3.29EthIf\_GetTrcvSignalQuality**

*Service Name* EthIf\_GetTrcvSignalQuality

)

uint8 TrcvIdx,

61 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Ethernet Interface

⌋()

()

<span id="page-60-0"></span>⌋ ()

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* None

[SWS\_EthIf\_00391]⌈

[SWS\_EthIf\_00392] ⌈

E\_NOT\_OK.⌋ ()

[SWS\_EthIf\_00393]⌈

[SWS\_EthIf\_00394]⌈

**[SWS\_EthIf\_91058]**⌈

*[hex]* 0x1a

*Sync/Async* Synchronous

**8.3.30EthIf\_GetSwitchPortSignalQuality**

*Service Name* EthIf\_GetSwitchPortSignalQuality

)

uint8 SwitchIdx, uint8 SwitchPortIdx,

(TrcvIdx).⌋ ()

The function EthIf\_GetTrcvSignalQuality shall forward the call to function

EthTrcv\_GetTrcvSignalQuality of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

Std\_ReturnType EthIf\_GetSwitchPortSignalQuality (

EthIf\_SignalQualityResultType\* ResultPtr

*Reentrancy* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes.

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

SwitchPortIdx Index of the Ethernet switch port within the context of the

Non reentrant for the same SwitchPortIdx.

Interface

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

62 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Std\_ReturnType EthIf\_ClearTrcvSignalQuality (

*(out)* ResultPtr Pointer to the memory where the signal quality in percent shall

E\_OK: The signal quality retrieved successfully

E\_NOT\_OK: The signal quality not retrieved successfully

be stored.

*Description* Retrieves the signal quality of the link of the given Ethernet switch port

The function EthIf\_GetSwitchPortSignalQuality shall forward the call to function EthSwt\_GetPortSignalQuality of the corresponding Ethernet Switch Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_SWT\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

*(inout)*

⌋()

*Parameters* 

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00395]⌈

[SWS\_EthIf\_00396]⌈

(SwitchIdx).⌋ ()

E\_NOT\_OK.⌋ ()

[SWS\_EthIf\_00397]⌈

[SWS\_EthIf\_00399]⌈

**[SWS\_EthIf\_91059]**⌈

*Service ID [hex]* 0x19

*Sync/Async* Synchronous

**8.3.31EthIf\_ClearTrcvSignalQuality**

)

*Service Name* EthIf\_ClearTrcvSignalQuality

uint8 TrcvIdx

<span id="page-61-0"></span>⌋ ()

*Syntax*

Type

63 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Reentrancy* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes.

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Non reentrant for the same SwitchPortIdx.

Interface

Std\_ReturnType EthIf\_ClearSwitchPortSignalQuality (

Interface

*Description* Clear the stored signal quality of the link of the given Ethernet transceiver

The function EthIf\_ClearTrcvSignalQuality shall forward the call to function

EthTrcv\_ClearSignalQuality of the corresponding Ethernet Switch Driver (TrcvIdx).⌋

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

E\_OK: The signal quality cleared successfully

E\_NOT\_OK: The signal quality cleared not successfully

*Parameters* 

⌋()

()

<span id="page-62-0"></span>()

*Syntax*

*Service ID* 

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00400]⌈

[SWS\_EthIf\_00401]⌈

E\_NOT\_OK.⌋ ()

[SWS\_EthIf\_00402]⌈

**[SWS\_EthIf\_91060]**⌈

*[hex]* 0x1b

*Sync/Async* Synchronous

*Return value* Std\_Return-

Type

**8.3.32EthIf\_ClearSwitchPortSignalQuality**

*Service Name* EthIf\_ClearSwitchPortSignalQuality

)

uint8 SwitchIdx, uint8 SwitchPortIdx

SwitchPortIdx Index of the Ethernet switch port within the context of the

E\_OK: The signal quality cleared successfully

E\_NOT\_OK: The signal quality cleared not successfully

Ethernet Interface

*Description* Clear the stored signal quality of the link of the given Ethernet switch port

The function EthIf\_ClearTrcvSignalQuality shall forward the call to function

EthSwt\_ClearSignalQuality of the corresponding Ethernet Switch Driver (TrcvIdx).⌋

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_SWT\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

Std\_ReturnType EthIf\_SetPhyTestMode (

EthTrcv\_PhyTestModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

*Parameters* 

*Parameters* 

⌋()

()

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00404]⌈

[SWS\_EthIf\_00405]⌈

E\_NOT\_OK.⌋ ()

[SWS\_EthIf\_00406]⌈

**[SWS\_EthIf\_91016]**⌈

*Service ID [hex]* 0x17

*Sync/Async* Synchronous

*Syntax*

<span id="page-63-0"></span>**8.3.33EthIf\_SetPhyTestMode**

*Service Name* EthIf\_SetPhyTestMode

)

uint8 TrcvIdx,

*Return value* Std\_Return-

Type

64 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

65 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Std\_ReturnType EthIf\_SetPhyLoopbackMode (

EthTrcv\_PhyLoopbackModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

Mode Test mode to be activated

The function EthIf\_SetPhyTestMode shall forward the call to function

EthTrcv\_SetPhyTestMode of the corresponding Ethernet Transceiver Driver

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted.

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00324]⌈

[SWS\_EthIf\_00325]⌈

E\_NOT\_OK.⌋ ()

()

*Syntax*

[SWS\_EthIf\_00326]⌈

**[SWS\_EthIf\_91018]**⌈

*Service ID [hex]* 0x12

*Sync/Async* Synchronous

<span id="page-64-0"></span>**8.3.34EthIf\_SetPhyLoopbackMode**

)

*Service Name* EthIf\_SetPhyLoopbackMode

uint8 TrcvIdx,

(EthIfTransceiverIdx).⌋ ()

*Return value* Std\_Return-

Type

*Description* Activates a given test mode.

66 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Mode Loopback mode to be activated

The function EthIf\_SetPhyLoopbackMode shall forward the call to function

EthTrcv\_SetPhyLoopbackMode of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

Std\_ReturnType EthIf\_SetPhyTxMode (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

EthTrcv\_PhyTxModeType Mode

uint8 TrcvIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted.

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00327]⌈

[SWS\_EthIf\_00328]⌈

E\_NOT\_OK.⌋ ()

()

*Syntax*

[SWS\_EthIf\_00329]⌈

<span id="page-65-0"></span>**8.3.35EthIf\_SetPhyTxMode**

*Service Name* EthIf\_SetPhyTxMode

)

**[SWS\_EthIf\_91005]**⌈

*Service ID [hex]* 0x13

*Sync/Async* Synchronous

(EthIfTransceiverIdx).⌋ ()

*Return value* Std\_Return-

Type

*Description* Activates a given loopback mode.

67 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Std\_ReturnType EthIf\_GetCableDiagnosticsResult (

EthTrcv\_CableDiagResultType\* ResultPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

Mode Transmission mode to be activated

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00388]⌈

[SWS\_EthIf\_00389]⌈

E\_NOT\_OK.⌋ ()

()

*Syntax*

[SWS\_EthIf\_00390]⌈

**[SWS\_EthIf\_91014]**⌈

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

(EthIfTransceiverIdx).⌋ ()

*Return value* Std\_Return-

Type

<span id="page-66-0"></span>**8.3.36EthIf\_GetCableDiagnosticsResult**

)

*Service Name* EthIf\_GetCableDiagnosticsResult

uint8 TrcvIdx,

*Description* Activates a given transmission mode.

The function EthIf\_SetPhyTxMode shall forward the call to function

EthTrcv\_SetPhyTxMode of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

68 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Std\_ReturnType EthIf\_GetPhyIdentifier (

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

be stored

The function EthIf\_GetCableDiagnosticsResult shall forward the call to function EthTrcv\_GetCableDiagnosticsResult of the corresponding Ethernet Transceiver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

*Description* Retrieves the cable diagnostics result of a given transceiver.

*Parameters* 

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00330]⌈

[SWS\_EthIf\_00331]⌈

E\_NOT\_OK.⌋ ()

()

⌋ ()

*Syntax*

[SWS\_EthIf\_00332]⌈

[SWS\_EthIf\_00333]⌈

**[SWS\_EthIf\_91020]**⌈

<span id="page-67-0"></span>**8.3.37EthIf\_GetPhyIdentifier**

*Service Name* EthIf\_GetPhyIdentifier

)

uint8 TrcvIdx,

uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

Driver (EthIfTransceiverIdx).⌋ ()

Type

69 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

*Service ID [hex]* 0x15

*(inout)* None

OrgUniqueId

Ptr

Type

*Return value* Std\_Return-

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00334]⌈

[SWS\_EthIf\_00335]⌈

E\_NOT\_OK.⌋ ()

()

[SWS\_EthIf\_00336]⌈

[SWS\_EthIf\_00337]⌈

E\_NOT\_OK.⌋ ()

(EthIfTransceiverIdx).⌋ ()

*Parameters* 

*Parameters* 

*(out)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Identifier shall be stored.

shall be stored.

stored.

The function EthIf\_GetPhyIdentifier shall forward the call to function

EthTrcv\_GetPhyIdentifier of the corresponding Ethernet Transceiver Driver

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter OrgUniqueIdPtr for being valid. If the check fails, the function shall raise the

chapter 22.2.4.3.1 PHY Identifer.

Pointer to the memory where the Organizationally Unique

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

RevisionNrPtr Pointer to the memory where the Revision Number shall be

E\_OK: The request has been accepted

*Description* Obtains the PHY identifier of the Ethernet Interface according to IEEE 802.3-2015

70 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter ModelNrPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter

development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

RevisionNrPtr for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetBufWRxParams (

const WEth\_BufWRxParamIdType\* RxParamIds,

Ethernet Interface

RxParamIds IDs of the Parameters to read

NumParams Number of Parameters

*(out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

packet.

CtrlIdx Index of the Ethernet controller within the context of the

E\_NOT\_OK: failed reading parameters

Read out values related to the receive direction of the transceiver for a received packet. For example, this could be RSSI or Channel belonging to one single

[SWS\_EthIf\_00338]⌈

[SWS\_EthIf\_00339]⌈

E\_NOT\_OK.⌋ ()

**[SWS\_EthIf\_91002]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*Available via* EthIf.h

*(in)*

*[hex]* 0x32

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-69-0"></span>**8.3.38EthIf\_GetBufWRxParams**

)

*Service Name* EthIf\_GetBufWRxParams

uint8 CtrlIdx,

uint32\* ParamValues, uint8 NumParams

⌋ ()

71 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*(in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

[SWS\_EthIf\_00341]⌈

[SWS\_EthIf\_00342]⌈

[SWS\_EthIf\_00343]⌈

[SWS\_EthIf\_00344]⌈

[SWS\_EthIf\_00345]⌈

[SWS\_EthIf\_00346]⌈

**[SWS\_EthIf\_91054]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x31

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.39EthIf\_GetBufWTxParams**

)

*Service Name* EthIf\_GetBufWTxParams

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

The function EthIf\_GetBufWRxParams shall forward the call to function

WEth\_GetBufWRxParams of the respective Wireless Ethernet Controller Driver.⌋ ()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

RxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetBufWTxParams (

const WEth\_BufWTxParamIdType\* TxParamIds,

<span id="page-70-0"></span>Note: The function requires previous reception (EthIf\_RxIndication).

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

uint8 CtrlIdx,

uint32\* ParamValues, uint8 NumParams

EthIf\_Init was previously called. If the check fails, the function shall raise the

72 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

TxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters that are requested

*Description* Read out values related to the transmit direction of the transceiver for a transmitted

WEth\_GetBufWTxParams of the respective Wireless Ethernet Controller Driver.⌋ ()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

Note: The function requires previous transmission (EthIf\_Transmit).

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

EthIf\_Init was previously called. If the check fails, the function shall raise the

E\_NOT\_OK: failed reading parameters

packet. For example, this could be transaction ID belonging to one single packet.

*(out)* ParamValues Values of the Parameters requested

The function EthIf\_GetBufWTxParams shall forward the call to function

*Return value* Std\_ReturnType E\_OK: success

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*Available via* EthIf.h

[SWS\_EthIf\_00347]⌈

[SWS\_EthIf\_00348]⌈

[SWS\_EthIf\_00349]⌈

[SWS\_EthIf\_00350]⌈

[SWS\_EthIf\_00351]⌈

[SWS\_EthIf\_00352]⌈

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

73 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

WEth\_SetBufWTxParams of the respective Wireless Ethernet Controller Driver.⌋ ()

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-72-0"></span>**8.3.40EthIf\_SetBufWTxParams**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* EthIf\_SetBufWTxParams

uint8 CtrlIdx,

uint8 NumParams

Eth\_BufIdxType BufIdx,

const uint32\* ParamValues,

Std\_ReturnType EthIf\_SetBufWTxParams (

const WEth\_BufWTxParamIdType\* TxParamIds,

Ethernet Interface

BufIdx Index of the buffer resource

CtrlIdx Index of the Ethernet controller within the context of the

TxParamIds IDs of the Parameter that are provided to the transmit radio

ParamValues Values of the Parameters that are provided to the transmit radio

NumParams Number of Parameters that are provided to the transmit radio

E\_NOT\_OK: failed setting parameter

Set values related to the transmit direction of the transceiver for a specific buffer (packet to be sent). For example, this can be the desired transmit power or the

**[SWS\_EthIf\_91017]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00353]⌈

[SWS\_EthIf\_00354]⌈

[SWS\_EthIf\_00355]⌈

parameter: EthIfEnableWEthApi.⌋ ()

*Return value* Std\_ReturnType E\_OK: success

channel belonging to one single packet.

The function EthIf\_SetBufWTxParams shall forward the call to function

*(in)*

*[hex]* 0x33

74 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-73-0"></span>Note: The function requires previous buffer request (EthIf\_ProvideTxBuffer).

Std\_ReturnType EthIf\_SetRadioParams (

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set

ParamValue Values of the Parameters to set

NumParams Number of Parameters to set

const uint32\* ParamValue,

const WEthTrcv\_SetRadioParamIdType\* ParamIds,

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

uint8 TrcvId,

uint8 NumParams

EthIf\_Init was previously called. If the check fails, the function shall raise the

development error ETHIF\_E\_UNINIT.⌋ ()

[SWS\_EthIf\_00356]⌈

[SWS\_EthIf\_00357]⌈

[SWS\_EthIf\_00358]⌈

[SWS\_EthIf\_00359]⌈

**[SWS\_EthIf\_91026]**⌈

*[hex]* 0x34

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters (in)*

**8.3.41EthIf\_SetRadioParams**

*Service Name* EthIf\_SetRadioParams

)

E\_NOT\_OK: failed writing parameters

*Description* Set values related to a transceiver's wireless radio. For example, this could be the

WEthTrcv\_SetRadioParams of the respective Wireless Ethernet Transceiver Driver.

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

ParamValues for being valid. If the check fails, the function shall raise the

EthIf\_Init was previously called. If the check fails, the function shall raise the

selection of the radio settings (channel, ...).

The function EthIf\_SetRadioParams shall forward the call to function

75 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters* 

*Parameters* 

⌋()

⌋ ()

()

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00360]⌈

[SWS\_EthIf\_00361]⌈

[SWS\_EthIf\_00362]⌈

[SWS\_EthIf\_00363]⌈

[SWS\_EthIf\_00364]⌈

[SWS\_EthIf\_00365]⌈

**[SWS\_EthIf\_91034]**⌈

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

error ETHIF\_E\_PARAM\_POINTER.⌋ ()

**8.3.42EthIf\_SetChanRxParams**

*Service Name* EthIf\_SetChanRxParams

<span id="page-74-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

*Return value* Std\_ReturnType E\_OK: success

76 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Std\_ReturnType EthIf\_SetChanRxParams (

const uint32\* ParamValues,

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set

ParamValues Values of the Parameters to set

*Description* Set values related to the receive direction of a transceiver's wireless channel. For example, this could be a channel parameter like the frequency.

The function EthIf\_SetChanRxParams shall forward the call to function

by the configuration parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

WEthTrcv\_SetChanRxParams of the respective Wireless Ethernet Transceiver

The function EthIf\_SetChanRxParams shall be pre compile time configurable On/Off

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

NumParams Number of Parameters to set

const WEthTrcv\_SetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

uint8 TrcvId, uint8 RadioId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00366]⌈

[SWS\_EthIf\_00367]⌈

[SWS\_EthIf\_00368]⌈

[SWS\_EthIf\_00369]⌈

*(in)*

⌋()

Driver.⌋ ()

*[hex]* 0x35

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

77 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter RadioIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

RxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_SetChanTxParams (

const uint32\* ParamValues,

TrcvId Index of the transceiver

TxParamIds IDs of the Parameters to set

ParamValues Values of the Parameters to set

NumParams Number of Parameters to set

const WEthTrcv\_SetChanTxParamIdType\* TxParamIds,

RadioId Index of the Transceiver's Radio (including channel)

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

<span id="page-76-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

uint8 TrcvId, uint8 RadioId,

uint8 NumParams

()

[SWS\_EthIf\_00370]⌈

[SWS\_EthIf\_00371]⌈

[SWS\_EthIf\_00372]⌈

**[SWS\_EthIf\_91042]**⌈

*[hex]* 0x36

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters* None

**8.3.43EthIf\_SetChanTxParams**

*Service Name* EthIf\_SetChanTxParams

)

E\_NOT\_OK: failed writing parameters

*Description* Set values related to the transmit direction of a transceiver's wireless channel. For

example, this could be the bitrate of a channel.

The function EthIf\_SetChanTxParams shall forward the call to function

WEthTrcv\_SetChanTxParams of the respective Wireless Ethernet Transceiver

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter RadioIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

<span id="page-77-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

EthIf\_Init was previously called. If the check fails, the function shall raise the

78 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*(out)*

⌋()

()

Driver.⌋ ()

*Available via* EthIf.h

[SWS\_EthIf\_00373]⌈

[SWS\_EthIf\_00374]⌈

[SWS\_EthIf\_00375]⌈

[SWS\_EthIf\_00376]⌈

[SWS\_EthIf\_00377]⌈

[SWS\_EthIf\_00378]⌈

[SWS\_EthIf\_00379]⌈

**[SWS\_EthIf\_91050]**⌈

**8.3.44EthIf\_GetChanRxParams**

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

*Return value* Std\_ReturnType E\_OK: success

79 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Service Name* EthIf\_GetChanRxParams

)

uint8 TrcvId, uint8 RadioId,

uint32\* ParamValues, uint8 NumParams

Std\_ReturnType EthIf\_GetChanRxParams (

TrcvId Index of the transceiver

*(out)* ParamValues Values of the requested Parameters

The function EthIf\_GetChanRxParams shall forward the call to function

WEthTrcv\_GetChanRxParams of the respective Wireless Ethernet Transceiver

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Return value* Std\_ReturnType E\_OK: success

ParamIds IDs of the Parameters to read

NumParams Number of Parameters to read

*Description* Read values related to the receive direction of the transceiver. For example, this

const WEthTrcv\_GetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* EthIf.h

[SWS\_EthIf\_00380]⌈

[SWS\_EthIf\_00381]⌈

[SWS\_EthIf\_00382]⌈

[SWS\_EthIf\_00383]⌈

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

*(in)*

⌋()

Driver.⌋ ()

*[hex]* 0x37

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

80 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

subsequent requests

Ethernet Interface

FrameType Ethernet Frame Type (EtherType)

the VLAN tag

*(inout)* LenBytePtr in: desired length in bytes, out: granted length in bytes

*Parameters (out)* BufIdxPtr Index to the granted buffer resource. To be used for

CtrlIdx Index of the Ethernet controller within the context of the

Priority Priority value which shall be used for the 3-bit PCP field of

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter RadioIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

BufReq\_ReturnType EthIf\_ProvideTxBuffer (

RxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

<span id="page-79-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

uint8 CtrlIdx,

uint8 Priority,

uint8\*\* BufPtr, uint16\* LenBytePtr

Eth\_FrameType FrameType,

Eth\_BufIdxType\* BufIdxPtr,

()

[SWS\_EthIf\_00384]⌈

[SWS\_EthIf\_00385]⌈

[SWS\_EthIf\_00386]⌈

**[SWS\_EthIf\_00067]**⌈

*Service ID [hex]* 0x09

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

**8.3.45EthIf\_ProvideTxBuffer**

*Service Name* EthIf\_ProvideTxBuffer

)

81 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

BufPtr Pointer to the granted buffer

*Description* Provides access to a transmit buffer of the specified Ethernet controller.

- EthIf shall increment the input desired length by 4 bytes before calling the

- EthIf shall store the PCP (Priority parameter), CFI (always 0), VID (configured VLAN ID) and value of the FrameType parameter at the beginning of the buffer

- EthIf shall increment the BufPtr by 4 bytes when returning the granted buffer

The function EthIf\_ProvideTxBuffer shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the development error

error ETHIF\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

ETHIF\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT and return BUFREQ\_E\_NOT\_OK.⌋()

If CtrlIdx refers to an EthIfCtrl where no EthIfVlanID is configured, the

- EthIf shall decrement the output granted length by 4 bytes⌋()

ETHIF\_E\_INV\_CTRL\_IDX and return BUFREQ\_E\_NOT\_OK.⌋()

parameters FrameType and Priority are not used.⌋()

received from Eth\_ProvideTxBuffer).

BUFREQ\_OK: success

BUFREQ\_E\_NOT\_OK: development error detected

BUFREQ\_E\_OVFL: requested buffer too large

BUFREQ\_E\_BUSY: all buffers in use

*Return value* BufReq\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00146] ⌈

[SWS\_EthIf\_00147] ⌈

[SWS\_EthIf\_00068] ⌈

Controller Driver.⌋()

[SWS\_EthIf\_00069] ⌈

[SWS\_EthIf\_00070] ⌈

[SWS\_EthIf\_00071] ⌈

[SWS\_EthIf\_00072] ⌈

[SWS\_EthIf\_00073] ⌈

Ethernet Driver module

If VLAN is used

⌋()

Type

82 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the development

error ETHIF\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

83 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-82-0"></span>**8.3.46EthIf\_Transmit**

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

instead.⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

⌋() [SWS\_EthIf\_00250] ⌈

[SWS\_EthIf\_00076] ⌈

Controller Driver.⌋()

[SWS\_EthIf\_00077] ⌈

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Syntax*

*Service Name* EthIf\_Transmit

)

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

If CtrlIdx refers to an EthIfCtrl where an EthIfVlanID is configured, the parameters

The function EthIf\_Transmit shall forward the call to the respective Ethernet

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

FrameType is not used, and 0x8100 is provided to Eth\_Transmit

uint8 CtrlIdx,

uint16 LenByte,

84 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

void EthIf\_GetVersionInfo (

*Parameters (out)* VersionInfoPtr Version information of this module

*Description* Returns the version information of this module

development error ETHIF\_E\_PARAM\_POINTER.⌋()

Std\_VersionInfoType\* VersionInfoPtr

ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

PhysAddrPtr for being valid. If the check fails, the function shall raise the

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

E\_NOT\_OK.⌋()

[SWS\_EthIf\_00078] ⌈

[SWS\_EthIf\_00079] ⌈

[SWS\_EthIf\_00080] ⌈

**8.3.47EthIf\_GetVersionInfo**

*Service ID [hex]* 0x0b

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* EthIf.h

[SWS\_EthIf\_00127] ⌈

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* EthIf\_GetVersionInfo

)

**[SWS\_EthIf\_00082]**⌈

<span id="page-83-0"></span>E\_NOT\_OK.⌋()

*Syntax*

⌋()

85 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-84-0"></span>**8.3.48EthIf\_GetSwitchPortMode**

)

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00415]⌈ The function EthIf\_GetSwitchPortMode shall forward the call to function EthSwt\_GetSwitchPortMode of the corresponding Ethernet Switch Driver

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

uint8 CtrlIdx,

uint16 LenByte,

*Service Name* EthIf\_Transmit

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-84-1"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Return value* Std\_Return-

Type

**8.3.49EthIf\_GetTransceiverMode**

*Syntax* Std\_ReturnType EthIf\_Transmit ( uint8 CtrlIdx,

*Service Name* EthIf\_Transmit

*Sync/Async* Synchronous

*Syntax*

86 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

E\_NOT\_OK: transmission failed

[SWS\_EthIf\_00417]⌈ The function EthIf\_GetTransceiverMode shall forward the call to function EthTrcv\_GetTransceiverMode of the corresponding Ethernet Transceiver

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

uint8 CtrlIdx,

uint16 LenByte,

uint16 LenByte,

)

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Return value* Std\_Return-

<span id="page-85-0"></span>Driver (EthIfTransceiverIdx).⌋()

*Service Name* EthIf\_Transmit

**8.3.50EthIf\_SwitchPortGetLinkState**

)

Type

*Sync/Async* Synchronous

87 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-86-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

*Return value* Std\_Return-

Type

**8.3.51EthIf\_TransceiverGetLinkState**

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

E\_NOT\_OK: transmission failed

[SWS\_EthIf\_00419]⌈ The function EthIf\_SwitchPortGetLinkState shall forward the call

to function EthSwt\_GetLinkState of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

88 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Ethernet Interface

TxConfirmation Activates transmission confirmation

BufIdx Index of the buffer resource

FrameType Ethernet frame type

CtrlIdx Index of the Ethernet controller within the context of the

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00421]⌈ The function EthIf\_TransceiverGetLinkState shall forward the call to function EthTrcv\_GetLinkState of the corresponding Ethernet Transceiver

E\_NOT\_OK: transmission failed

PhysAddrPtr Physical target address (MAC address) in network byte order

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Sync/Async* Synchronous

*Return value* Std\_Return-

<span id="page-87-0"></span>Driver (EthIfTransceiverIdx).⌋()

*Service Name* EthIf\_Transmit

**8.3.52EthIf\_SwitchPortGetBaudRate**

)

Type

89 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

E\_OK: success

[SWS\_EthIf\_00423]⌈ The function EthIf\_SwitchPortGetBaudRate shall forward the call to function EthSwt\_GetBaudRate of the corresponding Ethernet Switch Driver

E\_NOT\_OK: transmission failed

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-88-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*(inout)* None

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

*Return value* Std\_Return-

Type

**8.3.53EthIf\_TransceiverGetBaudRate**

)

PhysAddrPtr Physical target address (MAC address) in network byte order

90 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

E\_NOT\_OK: transmission failed

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

⌋()

*Syntax*

*Return value* Std\_Return-

<span id="page-89-0"></span>Driver (EthIfTransceiverIdx).⌋()

*Service Name* EthIf\_Transmit

)

Type

**8.3.54EthIf\_SwitchPortGetDuplexMode**

E\_OK: success

[SWS\_EthIf\_00426]⌈ The function EthIf\_TransceiverGetBaudRate shall forward the call to function EthTrcv\_GetBaudRate of the corresponding Ethernet Transceiver

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

E\_NOT\_OK: transmission failed

91 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

[SWS\_EthIf\_00430]⌈ The function EthIf\_TransceiverGetDuplexMode shall forward

the call to function EthTrcv\_GetDuplexMode of the corresponding Ethernet

[SWS\_EthIf\_00428]⌈ The function EthIf\_SwitchPortGetDuplexMode shall forward the call to function EthSwt\_GetDuplexMode of the corresponding Ethernet Switch Driver

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

*Available via* EthIf.h

**8.3.55EthIf\_TransceiverGetDuplexMode**

<span id="page-90-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

*Return value* Std\_Return-

Type

Transceiver Driver (EthIfTransceiverIdx).⌋()

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

)

⌋()

*Syntax*

92 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-91-0"></span>**8.3.56EthIf\_SwitchPortGetCounterValues**

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00432]⌈ The function EthIf\_SwitchPortGetCounterValues shall forward the call to function EthSwt\_GetCounterValues of the corresponding Ethernet Switch

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

uint8 CtrlIdx,

uint16 LenByte,

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-91-1"></span>Driver (EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

**8.3.57EthIf\_SwitchPortGetRxStats**

*Syntax* Std\_ReturnType EthIf\_Transmit ( uint8 CtrlIdx,

*Service Name* EthIf\_Transmit

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Syntax*

*Service Name* EthIf\_Transmit

)

93 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00434]⌈ The function EthIf\_SwitchPortGetRxStats shall forward the call

to function EthSwt\_GetRxStats of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

uint8 CtrlIdx,

uint16 LenByte,

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

uint16 LenByte,

)

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-92-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Return value* Std\_Return-

Type

**8.3.58EthIf\_SwitchPortGetTxStats**

)

*Service Name* EthIf\_Transmit

*Sync/Async* Synchronous

94 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-93-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

)

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00436]⌈ The function EthIf\_SwitchPortGetTxStats shall forward the call

to function EthSwt\_GetTxStats of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

**8.3.59EthIf\_SwitchPortGetTxErrorCounterValues**

uint8 CtrlIdx,

uint16 LenByte,

95 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Ethernet Interface

TxConfirmation Activates transmission confirmation

BufIdx Index of the buffer resource

FrameType Ethernet frame type

CtrlIdx Index of the Ethernet controller within the context of the

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00438]⌈ The function EthIf\_SwitchPortGetTxErrorCounterValues shall forward the call to function EthSwt\_GetTxErrorCounterValues of the corresponding

E\_NOT\_OK: transmission failed

PhysAddrPtr Physical target address (MAC address) in network byte order

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

)

*Return value* Std\_Return-

Type

<span id="page-94-0"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.60EthIf\_SwitchPortGetMacLearningMode**

uint8 CtrlIdx,

uint16 LenByte,

96 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

E\_OK: success

[SWS\_EthIf\_00440]⌈ The function EthIf\_SwitchPortGetMacLearningMode shall forward the call to function EthSwt\_GetMacLearningMode of the corresponding

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

E\_NOT\_OK: transmission failed

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*(inout)* None

*Sync/Async* Synchronous

*Return value* Std\_Return-

Type

<span id="page-95-0"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.61EthIf\_GetSwitchPortIdentifier**

)

*Service Name* EthIf\_Transmit

PhysAddrPtr Physical target address (MAC address) in network byte order

97 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

E\_NOT\_OK: transmission failed

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-96-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

⌋()

*Syntax*

*Return value* Std\_Return-

**8.3.62EthIf\_GetSwitchIdentifier**

*Service Name* EthIf\_Transmit

)

Type

E\_OK: success

[SWS\_EthIf\_00442]⌈ The function EthIf\_GetSwitchPortIdentifier shall forward the call to function EthSwt\_GetPortIdentifier of the corresponding Ethernet Switch Driver

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

E\_NOT\_OK: transmission failed

98 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

[SWS\_EthIf\_00446]⌈ The function EthIf\_WritePortMirrorConfiguration shall forward the call to function EthSwt\_WritePortMirrorConfiguration of the corresponding

[SWS\_EthIf\_00444]⌈ The function EthIf\_GetSwitchIdentifier shall forward the call to function EthSwt\_GetSwitchIdentifier of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

uint8 CtrlIdx,

uint16 LenByte,

*Available via* EthIf.h

**8.3.63EthIf\_WritePortMirrorConfiguration**

<span id="page-97-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

*Return value* Std\_Return-

Type

Ethernet Switch Driver (EthIfSwitchIdx).⌋()

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

)

⌋()

*Syntax*

99 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-98-0"></span>**8.3.64EthIf\_ReadPortMirrorConfiguration**

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00448]⌈ The function EthIf\_ReadPortMirrorConfiguration shall forward the call to function EthSwt\_ReadPortMirrorConfiguration of the corresponding

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

uint8 CtrlIdx,

uint16 LenByte,

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Service Name* EthIf\_Transmit

*Return value* Std\_Return-

Type

<span id="page-98-1"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.65EthIf\_DeletePortMirrorConfiguration**

*Syntax* Std\_ReturnType EthIf\_Transmit ( uint8 CtrlIdx,

*Sync/Async* Synchronous

*Syntax*

*Service Name* EthIf\_Transmit

)

100 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00450]⌈ The function EthIf\_DeletePortMirrorConfiguration shall forward the call to function EthSwt\_DeletePortMirrorConfiguration of the corresponding

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

uint8 CtrlIdx,

uint16 LenByte,

uint16 LenByte,

)

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Return value* Std\_Return-

Type

<span id="page-99-0"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.66EthIf\_GetPortMirrorState**

*Service Name* EthIf\_Transmit

)

*Sync/Async* Synchronous

101 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-100-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Return value* Std\_Return-

**8.3.67EthIf\_SetPortMirrorState**

*Service Name* EthIf\_Transmit

)

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00452]⌈ The function EthIf\_GetPortMirrorState shall forward the call to function EthSwt\_GetPortMirrorState of the corresponding Ethernet Switch Driver

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

102 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Ethernet Interface

TxConfirmation Activates transmission confirmation

BufIdx Index of the buffer resource

FrameType Ethernet frame type

CtrlIdx Index of the Ethernet controller within the context of the

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00454]⌈ The function EthIf\_SetPortMirrorState shall forward the call to function EthSwt\_SetPortMirrorState of the corresponding Ethernet Switch Driver

E\_NOT\_OK: transmission failed

PhysAddrPtr Physical target address (MAC address) in network byte order

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-101-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Sync/Async* Synchronous

*Return value* Std\_Return-

**8.3.68EthIf\_SetPortTestMode**

*Service Name* EthIf\_Transmit

)

Type

103 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

E\_OK: success

[SWS\_EthIf\_00456]⌈ The function EthIf\_SetPortTestMode shall forward the call to function EthSwt\_SetPortTestMode of the corresponding Ethernet Switch Driver

E\_NOT\_OK: transmission failed

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-102-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*(inout)* None

*Sync/Async* Synchronous

*Return value* Std\_Return-

Type

**8.3.69EthIf\_SetPortLoopbackMode**

)

*Service Name* EthIf\_Transmit

PhysAddrPtr Physical target address (MAC address) in network byte order

104 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

E\_NOT\_OK: transmission failed

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-103-0"></span>Driver (EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

**8.3.70EthIf\_SetPortTxMode**

*Service Name* EthIf\_Transmit

)

⌋()

*Syntax*

*Return value* Std\_Return-

Type

E\_OK: success

[SWS\_EthIf\_00458]⌈ The function EthIf\_SetPortLoopbackMode shall forward the call to function EthSwt\_SetPortLoopbackMode of the corresponding Ethernet Switch

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

E\_NOT\_OK: transmission failed

105 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

[SWS\_EthIf\_00462]⌈ The function EthIf\_GetPortCableDiagnosticsResult shall forward the call to function EthSwt\_GetPortCableDiagnosticsResult of the corresponding

[SWS\_EthIf\_00460]⌈ The function EthIf\_SetPortTxMode shall forward the call to function EthSwt\_SetPortTxMode of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

*Available via* EthIf.h

**8.3.71EthIf\_GetPortCableDiagnosticsResult**

uint8 CtrlIdx,

uint16 LenByte,

<span id="page-104-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

*Return value* Std\_Return-

Type

Ethernet Switch Driver (EthIfSwitchIdx).⌋()

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

)

⌋()

*Syntax*

106 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-105-0"></span>**8.3.72EthIf\_RunPortCableDiagnostic**

)

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00464]⌈ If the function EthIf\_RunPortCableDiagnostic is called, EthIf shall ensure that the corresponding EthIfController is in mode ETH\_MODE\_ACTIVE

and forward the call to function EthSwt\_RunPortCableDiagnostic of the

<span id="page-105-1"></span>corresponding Ethernet Switch Driver (EthIfSwitchIdx).⌋()

*Syntax* Std\_ReturnType EthIf\_Transmit (

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

uint8 CtrlIdx,

uint16 LenByte,

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Return value* Std\_Return-

Type

**8.3.73EthIf\_RunCableDiagnostic**

*Service Name* EthIf\_Transmit

*Sync/Async* Synchronous

*Syntax*

*Service Name* EthIf\_Transmit

107 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

uint8 CtrlIdx,

uint16 LenByte,

)

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00075]**⌈

*Syntax*

*Return value* Std\_Return-

Type

**8.3.74EthIf\_SwitchGetCfgDataRaw**

*Service Name* EthIf\_Transmit

<span id="page-106-0"></span>Ethernet Transceiver Driver (EthIfTransceiverIdx).⌋()

uint8 CtrlIdx,

uint16 LenByte,

*Sync/Async* Synchronous

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00466]⌈ If the function EthIf\_RunCableDiagnostic is called, EthIf shall ensure that the corresponding EthIfController is in mode ETH\_MODE\_ACTIVE and forward the call to function EthTrcv\_RunCableDiagnostic of the corresponding

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

108 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

)

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00468]⌈ The function EthIf\_SwitchGetCfgDataRaw shall forward the call to function EthSwt\_GetCfgDataRaw of the corresponding Ethernet Switch Driver

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

uint8 CtrlIdx,

uint16 LenByte,

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-107-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Return value* Std\_Return-

Type

**8.3.75EthIf\_SwitchGetCfgDataInfo**

)

*Service Name* EthIf\_Transmit

*Sync/Async* Synchronous

CtrlIdx Index of the Ethernet controller within the context of the

PhysAddrPtr Physical target address (MAC address) in network byte order

Ethernet Interface

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00470]⌈ The function EthIf\_SwitchGetCfgDataInfo shall forward the call to function EthSwt\_GetCfgDataInfo of the corresponding Ethernet Switch Driver

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

Std\_ReturnType EthIf\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

**8.3.76EthIf\_SwitchPortGetMaxFIFOBufferFillLevel**

uint8 CtrlIdx,

uint16 LenByte,

109 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Ethernet Interface

BufIdx Index of the buffer resource

FrameType Ethernet frame type

CtrlIdx Index of the Ethernet controller within the context of the

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

<span id="page-108-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

)

*Return value* Std\_Return-

Type

110 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

CtrlIdx Index of the physical Ethernet controller within the context of the

PhysAddr Pointer to Physical source address (MAC address in network byte

TxConfirmation Activates transmission confirmation

E\_OK: success

[SWS\_EthIf\_00472]⌈ The function EthIf\_SwitchPortGetMaxFIFOBufferFillLevel shall forward the call to function EthSwt\_GetMaxFIFOBufferFillLevel of the corresponding

E\_NOT\_OK: transmission failed

PhysAddrPtr Physical target address (MAC address) in network byte order

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

*Return value* Std\_Return-

Type

<span id="page-109-0"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

<span id="page-109-1"></span>This is a list of functions provided for other modules.

void EthIf\_RxIndication (

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const Eth\_DataType\* DataPtr,

Ethernet Interface

FrameType Frame type of received Ethernet frame

Broadcast parameter to indicate a broadcast frame

uint8 CtrlIdx,

uint16 LenByte

**8.4 Callback notifications**

*Service Name* EthIf\_RxIndication

)

Is

**8.4.1 EthIf\_RxIndication**

**[SWS\_EthIf\_00085]**⌈

*Service ID [hex]* 0x10

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

111 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Ptr order) of received Ethernet frame

*Description* Handles a received frame received by the indexed controller

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

[SWS\_EthIf\_00086] ⌈

[SWS\_EthIf\_00087] ⌈

[SWS\_EthIf\_00088] ⌈

[SWS\_EthIf\_00151] ⌈

[SWS\_EthIf\_00145] ⌈

**[SWS\_EthIf\_00091]**⌈

*Syntax*

**8.4.2 EthIf\_TxConfirmation**

*Service Name* EthIf\_TxConfirmation

)

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_PARAM\_POINTER.⌋()

'IsBroadcast' to the Ethernet Interface.⌋()

<span id="page-110-0"></span>measurement data and filter the message⌋()

DataPtr Pointer to payload of received Ethernet frame.

LenByte Length (bytes) of the payload in received frame.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

If the VLAN is not active the Ethernet Interface shall increment the corresponding

The Ethernet Driver shall indicate broadcast message with the parameter

void EthIf\_TxConfirmation (

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

uint8 CtrlIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the

Index of the physical Ethernet controller within the context of the

Result E\_OK: The transmission was successful, E\_NOT\_OK: The

EthIf\_TxConfirmation shall pass the Result received within EthIf\_TxConfirmation to

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

112 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

void EthIf\_CtrlModeIndication (

Eth\_ModeType CtrlMode

uint8 CtrlIdx,

*Service ID [hex]* 0x11

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* EthIf.h

[SWS\_EthIf\_00255]⌈

[SWS\_EthIf\_00092] ⌈

[SWS\_EthIf\_00093] ⌈

[SWS\_EthIf\_00094] ⌈

**[SWS\_EthIf\_00231]**⌈

*Syntax*

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

<span id="page-111-0"></span>ETHIF\_E\_INV\_PARAM.⌋()

**8.4.3 EthIf\_CtrlModeIndication**

*Service Name* EthIf\_CtrlModeIndication

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Ctrl Idx

Ethernet Interface

BufIdx Index of the transmitted buffer

transmission failed.

*Description* Confirms frame transmission by the indexed controller

the configured upper layer via <UL>\_TxConfirmation.⌋ ()

development error ETHIF\_E\_UNINIT.⌋()

113 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet

)

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

<span id="page-112-0"></span>The function shall call EthSM\_CtrlModeIndication.⌋()

uint8 TrcvIdx,

void EthIf\_TrcvModeIndication (

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

Interface

TrcvMode Notified Ethernet transceiver mode

Eth\_ModeType TrcvMode

Ethernet Interface

CtrlMode Notified Ethernet controller mode

CtrlIdx Index of the physical Ethernet controller within the context of the

*Description* Called asynchronously when mode has been read out. Triggered by previous Eth\_

SetControllerMode call. Can directly be called within the trigger functions.

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

[SWS\_EthIf\_00252] ⌈

**[SWS\_EthIf\_00232]**⌈

**8.4.4 EthIf\_TrcvModeIndication**

*Service Name* EthIf\_TrcvModeIndication

)

*Sync/Async* Synchronous

*(in)*

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*Parameters* None

*(in)*

*[hex]* 0x0f

*[hex]* 0x0e

*Sync/Async* Synchronous

Called asynchronously when a mode change has been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called

SwitchIdx Index of the switch within the context of the Ethernet Switch

The EthIf shall determine the expected notifications based on the EthSwtPort configuration. In case the EthSwtPort references an EthTrcv the EthIf expects a notification from the EthTrcv via API EthIf\_TrcvModeIndication(). Otherwise the EthIf expects a notification from the EthSwt via API EthIf\_SwitchPortModeIndication()

114 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*(out)*

<span id="page-113-0"></span>⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

*(in)*

*[hex]* 0x46

*Description*

*Return value* None

*Available via* EthIf.h

**[SWS\_EthIf\_91055]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

within the trigger function.

**8.4.5 EthIf\_SwitchPortModeIndication**

*Name* EthIf\_SwitchPortModeIndication

uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType PortMode

void EthIf\_SwitchPortModeIndication (

Driver

SwitchPortIdx Index of the port at the addressed switch.

PortMode Notified Ethernet Switch port mode.

115 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-114-0"></span>**8.5 Scheduled functions**

<span id="page-114-1"></span>**8.5.1 EthIf\_MainFunctionRx**

*Service Name* EthIf\_MainFunctionRx

)

void

polling mode.

<span id="page-114-2"></span>configuration parameter: EthIfEnableRxInterrupt.⌋()

void EthIf\_MainFunctionRx (

*Description* The function checks for new received frames and issues reception indications in

The receive frame check shall be pre compile time configurable On/Off by the

void EthIf\_MainFunctionRx\_<PriorityProcessing ShortName> (

The function checks for new received frames at the related Ethernet controller and reception queue by calling Eth\_Receive() with the respective FifoIdx. EthIf\_Main FunctionRx shall receive frames from all FIFOs that are not assigned for processing

**8.5.2 EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>**

via EthIfPhysCtrlRxMainFunctionPriorityProcessing.

*Name* EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>

**[SWS\_EthIf\_00097]**⌈

*[hex]* 0x20

[SWS\_EthIf\_00099] ⌈

**[SWS\_EthIf\_91051]**⌈

void

)

*via* EthIf\_SchM.h

**8.5.3 EthIf\_MainFunctionTx**

**[SWS\_EthIf\_00113]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

*Available* 

<span id="page-114-3"></span>⌋()

*[hex]* 0x42

*Available via* SchM\_EthIf.h

*Syntax*

⌋()

*Service ID* 

116 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* The function is polling different communication hardware (Ethernet transceiver,

Ethernet switch ports) related information, e.g. link state, signal quality.

*Service Name* EthIf\_MainFunctionTx

)

*Available via* SchM\_EthIf.h

void

void EthIf\_MainFunctionTx (

transceiver state changes.

by the configuration parameter: EthIfEnableTxInterrupt.⌋()

<span id="page-115-0"></span>configuration parameter: EthIfTrcvLinkStateChgMainReload.⌋()

void EthIf\_MainFunctionState (

*Description* The function issues transmission confirmations in polling mode. It checks also for

The transmission confirmation check shall be pre compile time configurable On/Off

The frequency of polling the transceiver state change shall be configurable by the

*Syntax*

⌋()

*Service ID* 

*[hex]* 0x21

[SWS\_EthIf\_00100] ⌈

[SWS\_EthIf\_00101] ⌈

**[SWS\_EthIf\_91104]**⌈

*[hex]* 0x05

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf\_SchM.h

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

**8.5.4 EthIf\_MainFunctionState**

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* EthIf\_MainFunctionState

void

117 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Function called by EthIf to indicate the link state change of a certain

The function EthIf\_MainFunctionState shall poll Ethernet communication hardware

For each Ethernet switch port where a link state ETHTRCV\_LINK\_STATE\_ACTIVE is yielded and references an Ethernet Transceiver the function shall poll the signal

ETHTRCV\_LINK\_STATE\_ACTIVE is yielded the function shall poll the signal quality

ActualSignalQuality. If the obtained signal quality is higher than the stored highest signal quality (HighestSignalQuality), then HighestSignalQuality shall be updated with

the obtained signal quality. If the obtained signal quality is lower than the lowest signal quality (LowestSignalQuality), then LowestSignalQuality shall be updated with

This chapter defines all interfaces required to fulfill the core functionality of the

This chapter defines all interfaces required to fulfill an optional functionality of the

Ethernet switch port group.

related information with the period of EthIfMainFunctionStatePeriod.⌋()

quality by calling EthSwt\_GetPortSignalQuality().⌋()

For each Ethernet transceiver where a link state of

The obtained signal quality value shall be stored as type of

<span id="page-116-1"></span>This chapter lists all interfaces required from other modules.

*File Description*

ControllerMode Eth.h Obtains the state of the indexed controller

BswM\_ EthIf.h

EthIf\_SignalQualityResultType. The value shall always be stored as

by calling EthTrcv\_GetPhySignalQuality().⌋()

⌋()

[SWS\_EthIf\_00407]⌈

[SWS\_EthIf\_00408]⌈

[SWS\_EthIf\_00409]⌈

[SWS\_EthIf\_00410]⌈

<span id="page-116-0"></span>the obtained signal quality.⌋()

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**8.6.2 Optional Interfaces**

**[SWS\_EthIf\_00103]**⌈

*API Function Header* 

<span id="page-116-2"></span>module.

module.

BswM\_EthIf\_- PortGroupLink-StateChg

Eth\_Get-

118 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Addr Eth.h Obtains the physical source address used by the indexed controller

Buffer Eth.h Provides access to a transmit buffer of the FIFO related to the

Eth\_Transmit Eth.h Triggers transmission of a previously filled transmit buffer

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a function offered by the

be called within the trigger functions.

LinkStateChg EthSM.h This service is called by the Ethernet Interface to report a transceiver

always "time stamped" by network design.

transmission only on specific ports.

Trcv.h Obtains the baud rate of the indexed transceiver

Trcv.h Obtains the link state of the indexed transceiver

Trcv.h Obtains the state of the indexed transceiver

Trcv.h Enables / disables the indexed transceiver

indexed transceiver

Trcv.h Obtains the duplex mode of the indexed transceiver

Called when mode has been read out. Either triggered by previous Eth If\_GetControllerMode or by EthIf\_SetControllerMode call. Can directly

Activates egress time stamping on a dedicated message object on a dedicated port of a Switch if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that the message type is

Extends the Ethernet frame prepared previously by EthSwt\_EthTx PrepareFrame() with the management information to achieve

Restarts the negotiation of the transmission parameters used by the

specified priority

Eth\_ReadMii Eth.h Reads a transceiver register

Eth\_Receive Eth.h Receive a frame from the related fifo.

ControllerMode Eth.h Enables / disables the indexed controller

Confirmation Eth.h Triggers frame transmission confirmation

receiver

link state change.

Eth\_GetPhys-

Eth\_ProvideTx-

Eth\_Set-

Eth\_Tx-

EthSM\_Ctrl-

EthSM\_Trcv-

EthSwt\_Port-EnableTime-Stamp

EthSwt\_Set-MgmtInfo

EthTrcv\_Get-BaudRate

EthTrcv\_Get-DuplexMode

EthTrcv\_Get-LinkState

EthTrcv\_Get-Transceiver-Mode

EthTrcv\_Set-Transceiver-Mode

EthTrcv\_Start-AutoNegotiation

ModeIndication EthSM.h

Eth Swt.h

Eth Swt.h

Eth

Eth

Eth

Eth

Eth

Eth Trcv.h

Read out values related to the receive direction for a received packet. For example, this could be RSSI or Channel belonging to one single packet.This API is valid only within the context of WEth\_Receive

Set values related to the transmit direction for a specific buffer (packet to be sent). For example, this can be the desired transmit power or the

Read values related to the receive direction of the transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average

Set values related to the receive direction of a transceiver's wireless channel.For example, this could be a channel parameter like the

Set values related to the transmit direction of a transceiver's wireless

Set values related to a transceiver's wireless radio. For example, this

channel. For example, this could be the bitrate of a channel.

could be the selection of the radio settings (channel, ...).

Read out values related to the transmit direction for a transmitted packet. For example, this could be transaction ID belonging to one single packet.This API is valid only within the context of WEth\_Tx

119 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

FrameType frame type of received Ethernet frame

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

WEth\_GetBufW-

WEth\_GetBufW-

WEth\_SetBufW-

WEthTrcv\_Get-ChanRxParams

WEthTrcv\_Set-ChanRxParams

WEthTrcv\_Set-ChanTxParams

WEthTrcv\_Set-RadioParams

<span id="page-118-0"></span>⌋()

*Syntax*

RxParams WEth.h

TxParams WEth.h

TxParams WEth.h

WEth Trcv.h

WEth Trcv.h

WEth Trcv.h

WEth Trcv.h

**8.6.3 Configurable interfaces**

*Service Name* <User>\_RxIndication

)

**[SWS\_EthIf\_00104]**⌈

*Service ID [hex]* 0x50

*Reentrancy* Dont care

*Sync/Async* --

*Parameters (in)*

Confirmation.

frequency.

channel belonging to one single packet.

This chapter lists all interfaces with configurable target functions. The target function

is usually a callback function. The function names are configurable.

void <User>\_RxIndication (

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr,

Interface

uint8 CtrlIdx,

uint16 LenByte

Channel Idle Time (CIT).

pointer to Physical source address (MAC address in network byte

120 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Index of the Ethernet controller within the context of the Ethernet

Is

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

EthIfRxIndicationFunction.⌋()

*Service Name* <UL>\_TxConfirmation

)

Ctrl Idx

Result --

⌋() [SWS\_EthIf\_00105] ⌈

**[SWS\_EthIf\_00106]**⌈

*Service ID [hex]* 0x51

*Reentrancy* Dont care

*(inout)* None

*Parameters (out)* None

*Return value* None

*Sync/Async* --

*Parameters (in)*

*Parameters* 

*Syntax*

PhysAddr Ptr

Broadcast parameter to indicate a broadcast frame

header is not provided).

The callback function shall be configurable by the configuration parameter:

void <UL>\_TxConfirmation (

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

uint8 CtrlIdx,

Interface

*Description* Confirms the transmission of an Ethernet frame

BufIdx Index of the buffer resource

LenByte Length of received data.

*Description* Indicates the reception of an Ethernet frame

order) of received Ethernet frame

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

121 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIfControllers not referring to an Ethernet Transceiver, i.e. no valid EthIfEthTrcvRef is configured, shall act as if the transceiver was present and the transceiver status

Upon change of link state <User>\_TrcvLinkStateChg shall be invoked for every

The callback function shall be configurable by the configuration parameter:

*Available via* configurable

EthIfTxConfirmationFunction.⌋()

*Service Name* <User>\_TrcvLinkStateChg

TrcvLink State

)

The callback function shall be configurable by the configuration parameter:

EthTrcv\_LinkStateType TrcvLinkState

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

ETHTRCV\_LINK\_STATE\_DOWN transceiver link is down ETHTRCV\_LINK\_STATE\_ACTIVE transceiver link is up

void <User>\_TrcvLinkStateChg (

Interface

*Description* Indicates the change of a transceiver state

uint8 CtrlIdx,

⌋() [SWS\_EthIf\_00107] ⌈

**[SWS\_EthIf\_00108]**⌈

*[hex]* 0x52

*Reentrancy* Don't care

*Sync/Async* --

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

EthIfTrcvLinkStateChgFunction.⌋()

was ETHTRCV\_LINK\_STATE\_ACTIVE.⌋()

⌋() [SWS\_EthIf\_00109] ⌈

[SWS\_EthIf\_00229] ⌈

[SWS\_EthIf\_00230] ⌈

Terms and definitions:

affected EthIfController.⌋()

*Syntax*

*Service ID* 

122 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Don't care:** reentrancy of interface not relevant for this module (in general it is in this

**Reentrant:** interface is reentrant

case not reentrant).

123 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-122-0"></span>**9 Sequence diagrams**

<span id="page-122-1"></span>**9.1 Initialization**

EthIf\_Initalization EthIf 1.0 fix0ec2

«module» :EcuM

Figure 4: Initialization

Name: Package: Version: Author:

and the underlying Ethernet Controller Driver.

to ease understanding of the specification.

EthIf\_Init(const EthIf\_ConfigType\*)

«module» :EthIf

The sequence diagrams show the basic operations carried out during operation. They show the interaction of the Ethernet Interface with upper layer BSW module

Please note that the sequence diagrams are an extension for illustrational purposes

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

Eth\_Init(const Eth\_ConfigType\*)

«module» :Eth

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

uint8, uint16)

AUTOSAR CP R19-11

«module» :Eth

EthTrcv\_SetTransceiverMode(TrcvIdx,

ETH\_MODE\_ACTIVE)

EthIf\_TrcvModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE): int

SetControllerMode(CtrlIdx, ETH\_MODE\_ACTIVE)

EthIf\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

124 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-123-0"></span>**9.2 Communication Initialization**

EthSM\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

Figure 5: Communication Initialization

EthIf\_SetControllerMode(CtrlIdx, ETH\_MODE\_ACTIVE)

EthIf\_CommunicationInitialization

«module» :EthIf

«module» :EthSM

Name: Package: Version: Author:

EthIf 1.0 fix0ec2 AUTOSAR CP R19-11

«module» :Eth

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

uint8, uint16)

«Module» :EthSwt

Eth\_Init(const Eth\_ConfigType\*)

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

125 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-124-0"></span>**9.3 Switch Initialization**

EthIf\_SwitchInitalization

Figure 6: Switch Initialization

EthIf\_Init(const EthIf\_ConfigType\*)

«module» :EthIf

EthSwt\_Init(const EthSwt\_ConfigType\*)

«module» :EcuM

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

AUTOSAR CP R19-11

126 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

In each call of EthIf\_MainFunctionTx the component shall call Eth\_TxConfirmation for

Note: The Ethernet Interface expects that each Ethernet Controller Driver issues

EthIf\_ TxConfirmation shall forward the confirmation to the registered call-back

confirmations for all transmitted frames using the call-back function

<span id="page-125-0"></span>**9.4 Data Transmission**

EthIf\_DataTransmission

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

> ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*, uint8\*\*, uint16\*)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

UL\_TxConfirmation(CtrlIdx,

Figure 7: Frame Transmission in Polling Mode

Bufidx)

[SWS\_EthIf\_00115]

EthIf\_TxConfirmation.

[SWS\_EthIf\_00125]

all Ethernet Controller Drivers.

functions <User>\_TxConfirmation.

uint16, const uint8\*)

UL «module»

:EthIf

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*, uint8\*\*,

TxConfirmation(void, uint8)

uint16\*)

Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

EthIf\_MainFunctionTx()

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType) AUTOSAR CP R19-11

«module» :Eth

127 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

EthIf\_MainFunctionRx()

Receive(uint8, uint8, Eth\_RxStatusType\*\*)

:EthIf

UL «module»

UL\_TxConfirmation(CtrlIdx,

<span id="page-126-0"></span>Figure 8: Frame Transmission in Interrupt Mode

UL «module»

UL\_RxIndication(CtrlIdx, DataPtr, LenByte)

BufIdx)

**9.5 Data Reception**

EthIf 1.0 fix0ec2

EthIf\_DataReception

Name: Package: Version: Author:

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

EthIf\_TransmissionInterrupt

Name: Package: Version: Author:

EthIf 1.0 fix0ec2

:EthIf

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

uint16\*\*)

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType) AUTOSAR CP R19-11

«module» :Eth

Eth\_TxIrqHdlr\_<CtrlIdx>(void)

«module» :Eth

128 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

EthTrcv\_LinkStateType\*\*)

EthTrcv\_GetLinkState(Std\_ReturnType, uint8,

Figure 9: Frame Reception in Polling Mode

Name: Package: Version: Author:

EthIf\_ReceptionInterrupt

EthIf 1.0 fix0ec2

UL «module»

UL\_RxIndication(CtrlIdx, DataPtr, LenByte)

Figure 10: Frame Reception in Interrupt Mode

UL «module»

[EthIfMainFunctionStatePeriod NOT defined]

[EthIfMainFunctionStatePeriod defined]

UL\_LinkStateChange(CtrlIdx, LinkState)

Figure 11: Link State Change

:EthIf

<span id="page-127-0"></span>**9.6 Link State Change**

EthIf\_LinkStateChange

alt

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

:EthIf

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

AUTOSAR CP R19-11

«module» :Eth

> «module» :EthTrcv

Eth\_RxIrqHdlr\_<CtrlIdx>(void)

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*)

«Module» :EthSwt

129 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-128-0"></span>**9.7 Link State Change without Port Groups**

EthIf\_EthSwt\_LinkStateChange\_NoPortGroup

External Reference

EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

«module» :EthIf

«module» :EthSM

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

> EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

Figure 12: Link State Change without Port Groups

AUTOSAR CP R19-11

130 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-129-0"></span>**9.8 Link State Change with Port Groups**

loop over all ports in goup

[EthIfMainFunctionStatePeriod NOT defined]

EthIf\_EthSwt\_LinkStateChangePortGroupControl

[EthIfMainFunctionStatePeriod defined]

EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

Figure 13: Link State Change with Port Groups

«module» :EthSM

Name: Package: Version: Author:

alt

EthIf 1.0 fix0ec2

> «module» :EthIf

> > EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

AUTOSAR CP R19-11

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*)

131 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-130-0"></span>**9.9 Link State Change with Port Groups and Partial Network** 

«module» :EthIf

External Reference

loop over all ports in goup

EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

Figure 14: Link State Change with Port Groups and Partial Network Cluster

«module» :EthSM

EthIf\_EthSwt\_LinkStateChangePortGroupPNC

BswM\_EthIf\_PortGroupLinkStateChg(EthIf\_SwitchPortGroupIdxType,

EthTrcv\_LinkStateType)

**Cluster**

«module» BswM

Name: Package: Version: Author:

EthIf 1.0 fix0ec2 AUTOSAR CP R19-11

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*)

EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

«Module» :Eth

132 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

TxMgmtObject.Ownership =

Update Tx Managenment Info

[(TxMgmtObject.Ownership ==

(Management Info Available)]:

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

TxMgmtObject.Ownership ==

EthSwt\_EthTxFinishedIndication(Std\_ReturnType, uint8, Eth\_BufIdxType)

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

EthSwt\_MainFunction()

<span id="page-131-0"></span>**9.10 Switch Management support**

«Module» :EthSwt

opt EthSwt Tx Switch management info preparation [EthSwtSwitchManagementSupport == ON]

EthSwt\_EthTxPrepareFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

EthSwt\_EthTxAdaptBufferLength(uint16\*\*)

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthSwt\_EthTxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

Eth\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

EthSwt\_SetMgmtInfo(Std\_ReturnType, uint8, Eth\_BufIdxType, const EthSwt\_MgmtInfoType\*)

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

Figure 15: Switch Management support for transmission

«Module» :EthIf

uint16\*\*)

Switch-Port specific handling

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthSwt\_GetTxMgmtObject(Std\_ReturnType, uint8, Eth\_BufIdxType, EthSwt\_MgmtObjectType\*\*\*)

opt EthSt Tx Switch management info activation [EthSwtSwitchManagementSupport == ON]

EthRxFrame

Eth Rx frame()

«Module» :Eth

«Module» :EthIf

> Switch-Port specific handling

opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> EthSwt\_GetRxMgmtObject (Std\_ReturnType, uint8, Eth\_DataType\*, EthSwt\_MgmtObjectType\*\*\*)

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

«Module» :EthSwt

opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

[IsMgmtFrameOnly == FALSE]:

IsMgmtFrameOnly = TRUE / FALSE

EthSwt\_EthRxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*, boolean\*\*)

EthSwt\_EthRxFinishedIndication (Std\_ReturnType, uint8, Eth\_BufIdxType)

RxMgmtObject.Ownership ==

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

opt EthSwt Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

Figure 16: Switch Management support for reception

RxMgmtObject.Ownership =

[(RxMgmtObject.Ownership ==

EthSwt\_MainFunction()

(Management Info Available)]:

Update Rx Managenment Info

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

133 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

134 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-133-0"></span>**10 Configuration specification**

comprehension.

Ethernet Interface.

**Figure [10.](#page-133-0)1: Ethernet Interface**

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Interface.

The following chapters summarize all configuration parameters. The detailed

<span id="page-133-1"></span>**10.1 Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-17-0) and Chapter [8.](#page-25-0)

containers. In order to support the specification Chapter 10.1 describes

135 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure [10.](#page-133-0)2a: Ethernet Interface general configuration structure**

136 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure [10.](#page-133-0)2b: Ethernet Interface general configuration structure (continued)**

137 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 10.3: Ethernet Interface interface configuration structure**

138 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 10.4: Ethernet Interface Switch configuration structure**

**Figure 10.5: Ethernet Interface SwitchPortGroup configuration structure**

139 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 10.6: Ethernet Interface physical controller configuration structure**

140 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 10.7: Ethernet Interface controller configuration structure**

141 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* This container contains the general configuration parameters of the

Ethernet Interface.

**Figure 10.8: Ethernet Interface transceiver configuration structure**

*Module Description* Configuration of the EthIf (Ethernet Interface) module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

configuration classes. EthIfGeneral 1 This container contains the general configuration parameters of the Ethernet Interface.

EthIfConfigSet 1 Collecting container for all parameters with post-build

*SWS Item* **ECUC\_EthIf\_00049 :** 

*SWS Item* **ECUC\_EthIf\_00001 :** 

*SWS Item* **ECUC\_EthIf\_00004 :**  *Name* EthIfDevErrorDetect

*Container Name* EthIfGeneral

*Parent Container* EthIf

*Configuration Parameters* 

*Container Name Multiplicity Scope / Dependency* 

*Module Name EthIf*

*Post-Build Variant Support* true

*Included Containers* 

<span id="page-140-1"></span>**10.1.2 EthIfGeneral**

<span id="page-140-0"></span>**10.1.1 EthIf**

142 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parent Container* EthIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00005 :**  *Name* EthIfEnableRxInterrupt

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00076 :**  *Name* EthIfEnableSignalQualityApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00006 :**  *Name* EthIfEnableTxInterrupt

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00075 :**  *Name* EthIfEnableWEthApi

*Description* Enables / Disables receive interrupt.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables the transmit interrupt.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enable/disable the APIs read and clear the signal quality.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

143 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parent Container* EthIfGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00072 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00034 :**  *Name* EthIfGetBaudRate *Parent Container* EthIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00035 :**  *Name* EthIfGetCounterState

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* Enables / Disables API's for WEth / WEthTrcv

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthIfGetAndResetMeasurementDataApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables GetBaudRate API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables GetCounterState API.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables the Get and Reset Measurement Data API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

144 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Link time* --

*Description* Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

*SWS Item* **ECUC\_EthIf\_00070 :**  *Name* EthIfGetCtrlIdxList *Parent Container* EthIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00041 :** 

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00071 :**  *Name* EthIfGetVlanIdSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00039 :**  *Name* EthIfGlobalTimeSupport

*Type* EcucBooleanParamDef

*Description* Enables / Disables GetVlanId API.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* Enables / Disables GetCtrlIdxList API.

*Name* EthIfGetTransceiverWakeupModeApi

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthIf\_GetTransceiverWakeupMode API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: Only valid if EthIfWakeUpSupport is TRUE

145 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Post-build time* --

*Description* Specifies the period of main function EthIf\_MainFunctionRx and

information but the BSW scheduler.

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function EthIf\_MainFunctionState in seconds.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

be generated.

*Description* Limits the total number of transceivers.

*Value Configuration Class Pre-compile time* X All Variants

Ethernet Interface does not require this information but the BSW

dependency: If parameter is defined, then EthIf\_MainFunctionState shall

*Value Configuration Class Pre-compile time* X All Variants

EthIf\_MainFunctionTx in seconds. Ethernet Interface does not require this

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthIf\_00003 :**  *Name* EthIfMaxTrcvsTotal *Parent Container* EthIfGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00023 :**  *Name* EthIfMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthIf\_00056 :** 

*Type* EcucFloatParamDef

*Name* EthIfMainFunctionStatePeriod

scheduler.

146 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Maximum number of Ethernet frames per Ethernet controller polled from the Ethernet driver within EthIf\_MainFunctionRx.

*SWS Item* **ECUC\_EthIf\_00055 :**  *Name* EthIfPortStartupActiveTime

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Description* Denote the time delay after the mode "ETH\_MODE\_ACTIVE" of all

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines header files for callback functions which shall be included in case of CDDs. Range of characters is 1.. 32.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

by any EthIfController.

EthIfSwitchPorts are requested via EthIf\_StartAllPorts.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This is only used for ports in EthIfSwtPortGroups which are not referenced

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Parent Container* EthIfGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 0..\*

*Default value* - *maxLength* 32 *minLength* 1 *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* EthIfGeneral

*Range* 0 .. 65535

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00030 :**  *Name* EthIfRxIndicationIterations

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthIf\_00024 :**  *Name* EthIfPublicCddHeaderFile

*Type* EcucStringParamDef

*Post-Build Variant* 

*Class* 

147 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Enables/Disables the Switch management APIs to support a Switch-port specific communication attribute access.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies the period in units of seconds in which the signal quality it polled

multiple of EthIfMainFunctionStatePeriod.

in the context of EthIf\_MainfunctionState. The value shall be an integral

dependency: If this parameter is defined, the EthIf\_MainFunctionState shall be generated and parameter EthIfEnableSignalQualityApi shall be set

*Description* Enables /disables EthIf\_SetForwardingMode API.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

to TRUE.

*Description* Enables / Disables StartAutoNegotiation API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Range* [-INF .. INF]

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00062 :**  *Name* EthIfSetForwardingModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00077 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthIf\_00033 :**  *Name* EthIfStartAutoNegotiation

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00064 :** 

*Type* EcucBooleanParamDef

*Name* EthIfSwitchManagementSupport

*Name* EthIfSignalQualityCheckPeriod

148 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*SWS Item* **ECUC\_EthIf\_00009 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00063 :**  *Name* EthIfVerifyConfigApi

*Name* EthIfTrcvLinkStateChgMainReload

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables /disables EthIf\_VerifyConfig API.

*Link time* -- *Post-build time* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthIf\_00054 :** 

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Name* EthIfSwitchOffPortTimeDelay

*Value Configuration Class Pre-compile time* X All Variants

EthIfController.

*Link time* -- *Post-build time* --

*Description* Denote the time delay after the mode "ETH\_MODE\_DOWN" of a EthIfSwitchPortGroup will be executed.

Sleep state, Bus-Sleep state).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the frequency of transceiver link state change checks in each period of main function EthIf\_MainFunctionTx.

UdpNmWaitBusSleepTime)

This is only used for EthIfSwtPortGroups which are not referenced by any

The time delay shall be greater than the UdpNm timings, because UdpNm shall finish its shutdown handling. (Repeat Message State, Prepare Bus-

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: EthIfSwitchOffPortTimeDelay > (UdpNmTimeoutTime +

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

149 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00007 :**  *Name* EthIfVersionInfoApi *Parent Container* EthIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00008 :**  *Name* EthIfVersionInfoApiMacro

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00040 :**  *Name* EthIfWakeUpSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00010 :** 

*Description* Enables / Disables version info API

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configures if wakeup is supported or not.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables version info API macro implementation.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

<span id="page-148-0"></span>**10.1.3 EthIfConfigSet**

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

150 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* This parameter provides a zero-based consecutive index of the Ethernet

*Container Name* EthIfConfigSet

EthIfPhysController 1..\*

EthIfSwitchPortGroup 0..\*

EthIfTransceiver 0..\*

*SWS Item* **ECUC\_EthIf\_00025 :** 

*SWS Item* **ECUC\_EthIf\_00026 :** 

*Container Name* EthIfController *Parent Container* EthIfConfigSet

*Name* EthIfCtrlIdx *Parent Container* EthIfController

EthIfSwitchTimeStampIndicationConfi

<span id="page-149-0"></span>**10.1.4 EthIfController**

*Configuration Parameters* 

g

classes.

*Container Name Multiplicity Scope / Dependency* 

*Description* Collecting container for all parameters with post-build configuration

EthIfController 1..\* This container contains the configuration of

EthIfRxIndicationConfig 1..\* Configuration of receive callback functions. EthIfSwitch 0..\* This container contains the configuration of

EthIfSwitchMgmtInfoIndicationConfig 0..\* Configuration of Switch Management callback

EthIfTrcvLinkStateChgConfig 1..\* Specifies link state change callback function EthIfTxConfirmationConfig 0..\* Configuration of transmit indication callback

*Description* This container contains the configuration of EthIfController.

EthIfFrameOwnerConfig 1..\* Configuration of Ethernet frame owner

EthIfController.

exclusive OR.

EthIfSwitches.

function.

EthIfPhysController.

EthIfSwitchPortGroups.

EthIfSwitchPortGroups.

EthIfTransceiver.

functions.

This container contains the configuration of

This container contains the configuration of

EthIfSwitchPortGroup per PNC shall exist.

port of the slave switch shall be part of all EthIfSwitchPortGroups that contain EthSwtPorts

0..\* Configuration of Switch timestamp indications.

The usage of EthIfEthTrcvRef and EthIfWEthTrcvRefis exclusive OR.

This container contains the configuration of

The host port shall be part of all

belonging to the slave switch.

If EthIfSwitchPortGroups are controlled by PNC one

The up link port of a master switch and the up link

The usage of EthIfEthCtrlRef and EthIfWEthCtrlRef is

*Parent Container* EthIf

*Configuration Parameters* 

*Included Containers* 

Communication Controllers. Upper layer BSW modules and the EthIf itself

Note: In case a VLAN tag is used for the EthIfCtrl, the frame length of the

use this index to identify a Ethernet CC.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Specifies the maximum transmission unit (MTU) of the EthIfCtrl in [bytes].

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Ethernet frame will increase by 4 bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: EthIfVlanId

*Description* Limits the total number of transmit buffers.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* A virtual-LAN is identified by this attribute according to IEEE 802.1Q.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* EthIfCtrlMtu *Parent Container* EthIfController

*Range* 64 .. 9000

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* EthIfVlanId *Parent Container* EthIfController

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 4095

*SWS Item* **ECUC\_EthIf\_00032 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00002 :**  *Name* EthIfMaxTxBufsTotal *Parent Container* EthIfController

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_EthIf\_00029 :** 

*Type* EcucIntegerParamDef

151 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

references an EthIfSwitch or an EthIfSwitchPortGroup.

have the value ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Reference to a EthIfSwitchPortGroup. In case port groups are controlled by PNC EthIfSwitchPortGroupRefSemantics shall have the value ETHIF\_SWITCH\_PORT\_GROUP\_LINK\_INFO. In case port groups are controlled by the EhtIfController EthIfSwitchPortGroupRefSemantics shall

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a physical Ethernet controller, which is handled by the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The choice reference allows to configure either the EthIfController

*Type* Choice reference to [ EthIfSwitch , EthIfSwitchPortGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to an Ethernet transceiver, which is handled by the Ethernet

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* EthIfController

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*Parent Container* EthIfController

*SWS Item* **ECUC\_EthIf\_00048 :** 

*Name* EthIfSwitchRefOrPortGroupRef

*SWS Item* **ECUC\_EthIf\_00027 :**  *Name* EthIfPhysControllerRef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthIf\_00028 :**  *Name* EthIfEthTrcvRef *Parent Container* EthIfController

Interface.

*Type* Symbolic name reference to [ EthIfTransceiver ]

Ethernet Interface.

*Type* Symbolic name reference to [ EthIfPhysController ]

152 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

are no EthIfSwitchPortGroups defined.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Selects the owner of an Ethernet frame type. The owner is a zero based

function configured in 'EthIfRxIndicationConfig'.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

index into the callback function configuration 'EthIfRxIndicationConfig'. I.e. an Ethernet frame of type IPv4 (0x800) at index 0 will call the first callback

dependency: no reference to EthIfSwitchPortGroup is only allowed if there

*Scope / Dependency* scope: local

<span id="page-152-0"></span>**10.1.5 EthIfFrameOwnerConfig**

*SWS Item* **ECUC\_EthIf\_00011 :**  *Container Name* EthIfFrameOwnerConfig

*SWS Item* **ECUC\_EthIf\_00012 :**  *Name* EthIfFrameType

*Parent Container* EthIfFrameOwnerConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00013 :** 

*Parent Container* EthIfFrameOwnerConfig

*Type* EcucIntegerParamDef

*Description* Selects the Ethernet frame type.

*Description* Configuration of Ethernet frame owner

*Parent Container* EthIfConfigSet

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* EthIfOwner

153 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

This container contains the configuration of EthIfPhysController.

*Description* This parameter provides a zero-based consecutive index of the physical

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to a physical Ethernet controller, which is handled by a specific

*Description* Reference to a physical Wireless Ethernet controller, which is handled by a specific Wireless Ethernet controller driver.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

Ethernet controller driver.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ EthCtrlConfig ]

*Type* Symbolic name reference to [ WEthCtrlConfig ]

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

The usage of EthIfEthCtrlRef and EthIfWEthCtrlRef is exclusive OR.

Ethernet controllers. Upper layer BSW modules and the Ethernet Interface

itself use this index to identify a physical Ethernet controller.

154 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-153-0"></span>**10.1.6 EthIfPhysController**

*Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* EthIfEthCtrlRef *Parent Container* EthIfPhysController

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Included Containers* 

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_EthIf\_00073 :**  *Name* EthIfWEthCtrlRef *Parent Container* EthIfPhysController

*SWS Item* **ECUC\_EthIf\_00047 :** 

*Description* 

*Post-Build Variant* 

*SWS Item* **ECUC\_EthIf\_00045 :**  *Container Name* EthIfPhysController *Parent Container* EthIfConfigSet

*SWS Item* **ECUC\_EthIf\_00046 :**  *Name* EthIfPhysControllerIdx *Parent Container* EthIfPhysController

0..\* Configuration of ingress FIFO based main

function processing.

155 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIfPhysCtrlRxMainFunctionPriorityProcessin

*SWS Item* **ECUC\_EthIf\_00050 :** 

*SWS Item* **ECUC\_EthIf\_00052 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00051 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthIf\_00053 :** 

*Name* EthIfPhysCtrlRxIngressFifoRef

*Description* Reference to the reception FIFO.

*Name* EthIfPhysCtrlRxMainFunctionPeriod

*Name* EthIfPhysCtrlRxIndicationIterations

*Parent Container* EthIfPhysCtrlRxMainFunctionPriorityProcessing

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* EthIfPhysCtrlRxMainFunctionPriorityProcessing *Description* Specifies the period of main function in seconds.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* EthIfPhysCtrlRxMainFunctionPriorityProcessing

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ EthCtrlConfigIngressFifo ]

18446744073709551615

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* EthIfPhysController

<span id="page-154-0"></span>**10.1.7 EthIfPhysCtrlRxMainFunctionPriorityProcessing**

*Container Name* EthIfPhysCtrlRxMainFunctionPriorityProcessing

*Description* Configuration of ingress FIFO based main function processing.

*Link time* -- *Post-build time* --

*Description* Max number of Ethernet frames polled per main function invocation.

*Pre-compile time* X All Variants

g

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Range* [-INF .. INF]

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

156 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This parameter provides a zero-based consecutive index of the Ethernet

index to identify a Ethernet Switch.

Interface Switches. Upper layer BSW modules and the EthIf itself use this

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

<span id="page-155-0"></span>**10.1.8 EthIfRxIndicationConfig**

*SWS Item* **ECUC\_EthIf\_00014 :**  *Container Name* EthIfRxIndicationConfig

*SWS Item* **ECUC\_EthIf\_00015 :**  *Name* EthIfRxIndicationFunction *Parent Container* EthIfRxIndicationConfig

*Type* EcucFunctionNameDef

*Description* Configuration of receive callback functions.

*Description* Specifies receive indication callback function.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container contains the configuration of EthIfSwitches.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Parent Container* EthIfConfigSet

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

<span id="page-155-1"></span>**10.1.9 EthIfSwitch**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* --

*Scope / Dependency* scope: local

*Container Name* EthIfSwitch *Parent Container* EthIfConfigSet

*SWS Item* **ECUC\_EthIf\_00036 :** 

*SWS Item* **ECUC\_EthIf\_00037 :** 

*Name* EthIfSwitchIdx *Parent Container* EthIfSwitch

157 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-156-0"></span>*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*Name* EthIfSwitchRef *Parent Container* EthIfSwitch

*SWS Item* **ECUC\_EthIf\_00038 :** 

*Value Configuration Class Pre-compile time* X All Variants

Switch driver.

*Type* Symbolic name reference to [ EthSwtConfig ]

**10.1.10 EthIfSwitchMgmtInfoIndicationConfig**

*Container Name* EthIfSwitchMgmtInfoIndicationConfig

*Name* EthIfSwitchMgmtInfoIndicationFunction *Parent Container* EthIfSwitchMgmtInfoIndicationConfig

*Description* Configuration of Switch Management callback function.

*Link time* -- *Post-build time* --

*Description* Enables/Disables the ingress Switch management info indication

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X All Variants

redirected call to upper layers who registered for the call.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*SWS Item* **ECUC\_EthIf\_00065 :** 

*SWS Item* **ECUC\_EthIf\_00067 :** 

*Type* EcucFunctionNameDef

*Parent Container* EthIfConfigSet

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: local

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a Ethernet Switch, which is handled by a specific Ethernet

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

158 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* This container contains the configuration of EthIfSwitchPortGroups.

<span id="page-157-0"></span>**10.1.11 EthIfSwitchTimeStampIndicationConfig**

*Container Name* EthIfSwitchTimeStampIndicationConfig

*Description* Configuration of Switch timestamp indications.

*Name* EthIfSwitchEgressTimeStampIndicationFunction

*Name* EthIfSwitchIngressTimeStampIndicationFunction

*Parent Container* EthIfSwitchTimeStampIndicationConfig

*Parent Container* EthIfSwitchTimeStampIndicationConfig

*Pre-compile time* X All Variants

*Description* Enables/Disables to upper layers an egress timestamp indication function.

*Description* Enables/Disables to upper layers an ingress timestamp indication function.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_EthIf\_00066 :** 

*SWS Item* **ECUC\_EthIf\_00068 :** 

*Type* EcucFunctionNameDef

*Parent Container* EthIfConfigSet

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

<span id="page-157-1"></span>*No Included Containers* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

**10.1.12 EthIfSwitchPortGroup**

*Parent Container* EthIfConfigSet

*SWS Item* **ECUC\_EthIf\_00057 :**  *Container Name* EthIfSwitchPortGroup

*SWS Item* **ECUC\_EthIf\_00069 :** 

*Type* EcucFunctionNameDef

*Post-Build Variant* 

*Class* 

controlled by the EthIf Controller.

EthIf\_SwitchPortGroupRequestMode.

controlled by

If EthIfSwitchPortGroups are controlled by PNC one EthIfSwitchPortGroup

The up link port of a master switch and the up link port of the slave switch shall be part of all EthIfSwitchPortGroups that contain EthSwtPorts

Switch Port Groups. Upper layer BSW modules and the EthIf itself use this

The host port shall be part of all EthIfSwitchPortGroups.

per PNC shall exist.

*Value Configuration Class Pre-compile time* X All Variants

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* EthIfSwitchPortGroupRefSemantics

be interpreted.

*Type* EcucEnumerationParamDef

scope: local

*Name* EthIfPortRef

*Multiplicity* 1..\*

*Post-Build Variant Value* true

EthIfSwitchPortGroup.

*SWS Item* **ECUC\_EthIf\_00060 :** 

*Parent Container* EthIfSwitchPortGroup

*Description* Reference to an Ethernet Switch Port.

*Type* Symbolic name reference to [ EthSwtPort ]

*SWS Item* **ECUC\_EthIf\_00059 :** 

*Container* EthIfSwitchPortGroup

*Parent* 

*Multiplicity* 0..1

*Variant Value* true

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_EthIf\_00058 :**  *Name* EthIfSwitchPortGroupIdx *Parent Container* EthIfSwitchPortGroup

belonging to the slave switch.

*Description* This parameter provides a zero-based consecutive index of the Ethernet

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

index to identify an Ethernet Switch Port Group.

*Description* Defines how the EthIfSwitchRefOrPortGroupRef refering to a EthIfSwitchPortGroup shall

*Range* ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL Used in case all ports in this group are

ETHIF\_SWITCH\_PORT\_GROUP\_LINK\_INFO Used in case all ports in this group are

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: only valid if a EthIfSwitchRefOrPortGroupRef refers to the

159 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container contains the configuration of EthIfTransceiver.

*Description* This parameter provides a zero-based consecutive index of the Ethernet

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to an Ethernet transceiver, which is handled by a specific

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Ethernet transceiver driver.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ EthTrcvConfig ]

*Type* Symbolic name reference to [ WEthTrcvConfig ]

use this index to identify an Ethernet tranceiver.

The usage of EthIfEthTrcvRef and EthIfWEthTrcvRefis exclusive OR.

transceivers. Upper layer BSW modules and the Ethernet Interface itself

*Scope / Dependency* scope: local

**10.1.13 EthIfTransceiver**

*Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_EthIf\_00074 :**  *Name* EthIfWEthTrcvRef *Parent Container* EthIfTransceiver

*SWS Item* **ECUC\_EthIf\_00044 :**  *Name* EthIfEthTrcvRef *Parent Container* EthIfTransceiver

*SWS Item* **ECUC\_EthIf\_00042 :**  *Container Name* EthIfTransceiver *Parent Container* EthIfConfigSet

*SWS Item* **ECUC\_EthIf\_00043 :**  *Name* EthIfTransceiverIdx *Parent Container* EthIfTransceiver

<span id="page-159-0"></span>*No Included Containers* 

*Description* 

*Post-Build Variant* 

160 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Reference to an Wireless Ethernet transceiver, which is handled by a specific Wireless Ethernet transceiver driver.

161 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Post-Build Variant Value* true

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Scope / Dependency* scope: local

<span id="page-160-1"></span>**10.1.15 EthIfTxConfirmationConfig**

*SWS Item* **ECUC\_EthIf\_00016 :**  *Container Name* EthIfTxConfirmationConfig

*SWS Item* **ECUC\_EthIf\_00017 :**  *Name* EthIfTxConfirmationFunction *Parent Container* EthIfTxConfirmationConfig

*Type* EcucFunctionNameDef

*Parent Container* EthIfConfigSet

*Scope / Dependency* scope: ECU

<span id="page-160-0"></span>**10.1.14 EthIfTrcvLinkStateChgConfig**

*SWS Item* **ECUC\_EthIf\_00018 :** 

*SWS Item* **ECUC\_EthIf\_00019 :** 

*Type* EcucFunctionNameDef

*Parent Container* EthIfConfigSet

*Container Name* EthIfTrcvLinkStateChgConfig

*Name* EthIfTrcvLinkStateChgFunction *Parent Container* EthIfTrcvLinkStateChgConfig

*Description* Specifies link state change callback function

*Description* Specifies link state change callback function

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Configuration of transmit indication callback functions.

*Description* Specifies transmit indication callback function

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

162 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

163 of 163 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-162-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_EthIf\_00999]**