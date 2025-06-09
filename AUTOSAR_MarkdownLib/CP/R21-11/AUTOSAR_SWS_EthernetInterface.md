Updates on 10BASE-T1S EthernetWakeOnDataLine

tag)

error reporting

Updates on

Clarification on

Config

tables

Removed section

Specification items valid (no "Draft"

"Synchronous /Asynchronous" APIs

EthIfSwitchTimeStampIndication-

Updated uptraces of Security Event

Removed SWS\_EthIf\_00248

Introduction of Security Event

EthernetWakeupOnDataline

Introduction of 10BASE-T1S

reporting (DRAFT)

Introduction of

(DRAFT)

(DRAFT)

Clarification on Return codes and

ReworkofPNCrelatedComMandNMhandling COncept

1 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**Document Change History**

**Document Title** Specification of Ethernet

Interface

**Date Release Changed by Change Description**

Release Management

Release Management

2021-11-25 R21-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 417

2020-11-30 R20-11 AUTOSAR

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

EthIf\_TransceiverInit and

to Default Error Tracer

Asynchronous API gPTP Timestamp Support Ethernet Switch Support Ethernet Wakeup Support

Change from Synchronous to

(Port Groups)

Diagnostics access APIs added

Ethernet Switch enhancements

EthIf\_ControllerInit removed

Development Error Tracer renamed

editorial changes; For details please refer to the ChangeDocumentation

Some empty pages removed

API Table for

corrected

are added in EthIf

Final to published

added as draft

transceiver

quality)

2 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**Document Change History**

**Date Release Changed by Change Description**

Release Management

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

2014-10-31 4.2.1 AUTOSAR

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

3 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

4 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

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

8.3.17 [EthIf\\_GetCurrentTime..........................................................................51](#page-50-1) 8.3.18 [EthIf\\_EnableEgressTimeStamp...........................................................53](#page-52-0) 8.3.19 [EthIf\\_GetEgressTimeStamp................................................................54](#page-53-0) 8.3.20 EthIf\_GetIngressTimeStamp [...............................................................55](#page-54-0) 8.3.21 [EthIf\\_SwitchPortGroupRequestMode..................................................56](#page-55-0) 8.3.22 [EthIf\\_StartAllPorts................................................................................58](#page-57-0) 8.3.23 EthIf\_SetSwitchMgmtInfo [....................................................................58](#page-57-1) 8.3.24 [EthIf\\_GetRxMgmtObject......................................................................60](#page-59-0) 8.3.25 EthIf\_GetTxMgmtObject [......................................................................60](#page-59-1) 8.3.26 EthIf\_SwitchEnableTimeStamping [......................................................61](#page-60-0) 8.3.27 EthIf\_VerifyConfig [................................................................................62](#page-61-0) 8.3.28 EthIf\_SetForwardingMode [...................................................................63](#page-62-0) 8.3.29 EthIf\_GetTrcvSignalQuality [.................................................................64](#page-63-0) 8.3.30 EthIf\_GetSwitchPortSignalQuality [.......................................................65](#page-64-0) 8.3.31 [EthIf\\_ClearTrcvSignalQuality...............................................................67](#page-66-0) 8.3.32 [EthIf\\_ClearSwitchPortSignalQuality](#page-67-0) ....................................................68 8.3.33 [EthIf\\_SetPhyTestMode........................................................................69](#page-68-0) 8.3.34 EthIf\_SetPhyLoopbackMode [...............................................................70](#page-69-0) 8.3.35 [EthIf\\_SetPhyTxMode...........................................................................71](#page-70-0) 8.3.36 EthIf\_GetCableDiagnosticsResult [.......................................................72](#page-71-0) 8.3.37 [EthIf\\_GetPhyIdentifier..........................................................................73](#page-72-0) 8.3.38 EthIf\_GetBufWRxParams [....................................................................74](#page-73-0) 8.3.39 EthIf\_GetBufWTxParams [....................................................................76](#page-75-0) 8.3.40 [EthIf\\_SetBufWTxParams.....................................................................77](#page-76-0) 8.3.41 EthIf\_SetRadioParams [........................................................................79](#page-78-0) 8.3.42 [EthIf\\_SetChanRxParams.....................................................................80](#page-79-0) 8.3.43 EthIf\_SetChanTxParams [.....................................................................82](#page-81-0) 8.3.44 EthIf\_GetChanRxParams [....................................................................84](#page-83-0) 8.3.45 [EthIf\\_ProvideTxBuffer..........................................................................85](#page-84-0) 8.3.46 [EthIf\\_Transmit......................................................................................88](#page-87-0) 8.3.47 [EthIf\\_GetVersionInfo............................................................................89](#page-88-0) 8.3.48 EthIf\_GetSwitchPortMode [...................................................................90](#page-89-0) 8.3.49 [EthIf\\_GetTransceiverMode..................................................................90](#page-89-1) 8.3.50 EthIf\_SwitchPortGetLinkState [.............................................................91](#page-90-0) 8.3.51 [EthIf\\_TransceiverGetLinkState............................................................92](#page-91-0) 8.3.52 EthIf\_SwitchPortGetBaudRate [............................................................93](#page-92-0) 8.3.53 [EthIf\\_TransceiverGetBaudRate...........................................................93](#page-92-1) 8.3.54 EthIf\_SwitchPortGetDuplexMode [........................................................94](#page-93-0) 8.3.55 EthIf\_TransceiverGetDuplexMode [......................................................95](#page-94-0) 8.3.56 [EthIf\\_SwitchPortGetCounterValues](#page-95-0) ....................................................96 8.3.57 [EthIf\\_SwitchPortGetRxStats................................................................96](#page-95-1) 8.3.58 EthIf\_SwitchPortGetTxStats [................................................................97](#page-96-0) 8.3.59 [EthIf\\_SwitchPortGetTxErrorCounterValues](#page-97-0) ........................................98 8.3.60 [EthIf\\_SwitchPortGetMacLearningMode](#page-98-0) ..............................................99 8.3.61 [EthIf\\_GetSwitchPortIdentifier...............................................................99](#page-98-1) 8.3.62 EthIf\_GetSwitchIdentifier [...................................................................100](#page-99-0) 8.3.63 EthIf\_WritePortMirrorConfiguration [...................................................101](#page-100-0) 8.3.64 EthIf\_ReadPortMirrorConfiguration [...................................................102](#page-101-0) 8.3.65 [EthIf\\_DeletePortMirrorConfiguration](#page-102-0) .................................................103 8.3.66 EthIf\_GetPortMirrorState [...................................................................103](#page-102-1)

6 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

8.3.67 [EthIf\\_SetPortMirrorState....................................................................104](#page-103-0) 8.3.68 [EthIf\\_SetPortTestMode......................................................................105](#page-104-0) 8.3.69 [EthIf\\_SetPortLoopbackMode.............................................................106](#page-105-0) 8.3.70 [EthIf\\_SetPortTxMode.........................................................................107](#page-106-0) 8.3.71 [EthIf\\_GetPortCableDiagnosticsResult...............................................108](#page-107-0) 8.3.72 [EthIf\\_RunPortCableDiagnostic..........................................................108](#page-107-1) 8.3.73 [EthIf\\_RunCableDiagnostic.................................................................109](#page-108-0) 8.3.74 [EthIf\\_SwitchGetCfgDataRaw.............................................................110](#page-109-0) 8.3.75 [EthIf\\_SwitchGetCfgDataInfo..............................................................111](#page-110-0) 8.3.76 [EthIf\\_SwitchPortGetMaxFIFOBufferFillLevel](#page-110-1) ....................................111 8.3.77 [EthIf\\_TransceiverGetMacMethod......................................................112](#page-111-0) 8.3.78 EthIf\_EthGetSpiStatus [.......................................................................113](#page-112-0) 8.4 Callback notifications [...................................................................................114](#page-113-0) 8.4.1 EthIf\_RxIndication [.................................................................................114](#page-113-1) 8.4.2 [EthIf\\_TxConfirmation.............................................................................116](#page-115-0) 8.4.3 [EthIf\\_CtrlModeIndication.......................................................................117](#page-116-0) 8.4.4 EthIf\_TrcvModeIndication [.....................................................................117](#page-116-1) 8.4.5 EthIf\_SwitchPortModeIndication [...........................................................118](#page-117-0) 8.4.6 EthIf\_SleepIndication [............................................................................119](#page-118-0) 8.5 [Scheduled functions.....................................................................................120](#page-119-0) 8.5.1 [EthIf\\_MainFunctionRx...........................................................................120](#page-119-1) 8.5.2 [EthIf\\_MainFunctionRx\\_<PriorityProcessing ShortName>....................120](#page-119-2) 8.5.3 EthIf\_MainFunctionTx [...........................................................................121](#page-120-0) 8.5.4 [EthIf\\_MainFunctionState.......................................................................121](#page-120-1) 8.6 Expected Interfaces [.....................................................................................123](#page-122-0) 8.6.1 [Mandatory Interfaces.............................................................................123](#page-122-1) 8.6.2 Optional Interfaces [................................................................................123](#page-122-2) 8.6.3 Configurable interfaces [.........................................................................126](#page-125-0) 9.1 Initialization [..................................................................................................129](#page-128-0) 9.2 Communication Initialization [........................................................................129](#page-128-1) 9.3 [Switch Initialization.......................................................................................131](#page-130-0) 9.4 Data Transmission [.......................................................................................132](#page-131-0) 9.5 Data Reception [............................................................................................133](#page-132-0) 9.6 Link State Change [.......................................................................................134](#page-133-0) 9.7 [Link State Change without Port Groups](#page-134-0) ......................................................135 9.8 Link State Change with Port Groups [...........................................................136](#page-135-0) 9.9 [Link State Change with Port Groups and Partial Network Cluster..............137](#page-136-0) 9.10 Switch Management support [.......................................................................138](#page-137-0) 10.1 [Containers and configuration parameters](#page-139-0) ...................................................140

7 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

8 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Currently, chapter [5](#page-14-0) [Dependencies to other modules](#page-14-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

9 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**1 Introduction and functional overview**

AUTOSAR Basic Software module Ethernet Interface.

This indicates the main task of the Ethernet Interface:

hardware-specific driver modules.

of the respective Ethernet controller(s).⌋()

and interfaces of the respective Ethernet transceiver(s).⌋()

interfaces of the respective Ethernet switch(es).⌋()

[SWS\_EthIf\_00111]⌈

[SWS\_EthIf\_00123]⌈

[SWS\_EthIf\_00228]⌈

[SWS\_EthIf\_00112]⌈

Communication Controller(s).⌋()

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

10 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**Figure 1: Ethernet stack module overview**

Note: The Ethernet Intrface is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Interface can be carried out largely without detailed

knowledge of the underlying hardware.

11 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

RSSI Received Signal Strength Indicator TCP Transmission Control Protocol TCP/IP Stack Ethernet communication stack VLAN Virtual Local Area Network WEth Wireless Ethernet Driver

WEthTrcv Wireless Ethernet Transceiver Driver

OA TC10 Open Alliance TC10 Specification (see [25])

Eth Ethernet Controller Driver (AUTOSAR BSW module)

EthSM Ethernet State Manager (AUTOSAR BSW module) EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

MII Media Independent Interface (standardized Interface provided by Ethernet controllers to access Ethernet transceivers)

EthIf Ethernet Interface (AUTOSAR BSW module)

CBR Channel Busy Ratio CIT Channel Idle Time

IP Internet Protocol

*Abbreviation / Acronym:*

12 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-11-1"></span>[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-11-3"></span>[5] Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver.pdf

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

<span id="page-11-2"></span>[14] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaulttErrorTracer.pdf

AUTOSAR\_SWS\_DiagnosticEventManager

[15] Specification of Diagnostics Event Manager

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[4] Requirements on Ethernet Support in AUTOSAR

<span id="page-11-0"></span>**3.1 Input documents** 

13 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

[25] OPEN ALIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017),

AUTOSAR provides a General Specification on Basic Software modules [17] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

[16] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_TimeSyncOverEthernet.pdf

AUTOSAR\_SWS\_EthernetSwitchDriver.pdf

AUTOSAR\_SWS\_WirelessEthernetDriver.pdf

<span id="page-12-3"></span>[21] Wireless Ethernet Transceiver Driver

**3.2 Related standards and norms**

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-12-2"></span>[20] Wireless Ethernet Driver

[23] IEEE 802.3-2006

[24] IEEE 802.1Q-2011

**3.3 Related specification**

[17] General Specification of Basic Software Modules

[19] AUTOSAR Specification of Ethernet Switch Driver

<span id="page-12-0"></span>AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver.pdf

[22] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-12-1"></span><http://www.opensig.org/Automotive-Ethernet-Specifications/>

BSW General), which is also valid for Ethernet Interface.

required specification for Ethernet Interface.

[18] AUTOSAR Specification of Global Time Synchronization over Ethernet

14 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**4 Constraints and assumptions**

and one or more Ethernet Transceiver Driver.

or Transmission Control Protocol (TCP).

<span id="page-13-1"></span>**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

The Ethernet Interface is conceptually able to access one or more Ethernet Driver

It is not possible to transmit data which exceeds the available buffer size of the used Ethernet controller. Longer data has to be transmitted using the Internet Protocol (IP)

The [Ethernet BSW stack](#page-16-0) is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

<span id="page-13-0"></span>**4.1 Limitations**

15 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-14-0"></span>**5 Dependencies to other modules**

Ethernet State Manager (EthSM)

Modules that use Ethernet Interface module:

V2xGn

Dependencies to other Modules:

This chapter lists the modules interacting with the Ethernet Interface module.

The Ethernet Interface module doesn't take care of configuring Ethernet Driver

Transceiver Driver but requires its preceding initialization and configuration.

The Ethernet Interface module doesn't take care of configuring Ethernet

Ethernet Communication Stack (TCP/IP Stack)

but requires its preceding initialization and configuration.

SWS\_EthIf\_00304, SWS\_EthIf\_00306

SWS\_EthIf\_00245, SWS\_EthIf\_00500

SWS\_EthIf\_00486, SWS\_EthIf\_00490,

SWS\_EthIf\_00474, SWS\_EthIf\_91014, SWS\_EthIf\_91016, SWS\_EthIf\_91018, SWS\_EthIf\_91020, SWS\_EthIf\_91021,

SWS\_EthIf\_91003, SWS\_EthIf\_91007

SWS\_EthIf\_00497, SWS\_EthIf\_00499,

SWS\_EthIf\_00264, SWS\_EthIf\_00266, SWS\_EthIf\_00478, SWS\_EthIf\_00479, SWS\_EthIf\_00480, SWS\_EthIf\_00481, SWS\_EthIf\_00482, SWS\_EthIf\_00483,

SWS\_EthIf\_91004

SWS\_EthIf\_91061

SWS\_EthIf\_91006

SWS\_EthIf\_00504

16 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software Module shall be

function

SRS\_Eth\_00106 The Ethernet Transceiver Driver

SRS\_Eth\_00107 The Ethernet Transceiver Driver

SRS\_Eth\_00117 The Ethernet Transceiver Driver

SRS\_Eth\_00125 The Ethernet Switch Driver shall

request.

SRS\_Eth\_00156 The Ethernet Interface shall provide

SRS\_Eth\_00157 The Ethernet Interface shall trigger

reason.

able to initialize variables and hardware in a separate initialization

shall switch on/off wake up functionality at pre compile time.

shall provide access to

standardized hardware features

support switch frame management

indication for a received sleep

requested modes for Ethernet hardware with wake-up capability even if the requested mode has

already been reached.

shall support access to the wake up

**Requirement Description Satisfied by**

RS\_Ids\_00810 Basic SW security events SWS\_EthIf\_00502, SWS\_EthIf\_00503

17 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Users of the Ethernet Interface identify Ethernet controller resources using an

**Figure 2: Basic Structure of the [Ethernet BSW stack](#page-16-0)**

<span id="page-16-2"></span><span id="page-16-1"></span>**7.1.1 Indexing scheme for Ethernet controller**

indexing scheme as depicted in [Figure 3.](#page-17-1)

<span id="page-16-3"></span>**7 Functional specification**

As part of the AUTOSAR Layered Software Architecture according to [\[2\],](#page-11-1) the Ethernet BSW modules also form a layered software stack. [Figure 2](#page-16-2) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several Ethernet controllers using the Ethernet Driver layer, which can be made up of

<span id="page-16-0"></span>**7.1 Ethernet BSW stack**

several Ethernet Drivers modules.

18 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**Figure 3: Ethernet Interface controller indexing scheme**

The Ethernet Interface is using an index (EthIfCtrlIdx) to abstract the access to VLANs from the underlying communication system compromised of Ethernet

Therefore the Ethernet Interface shall implement a mapping from Ethernet Interface controllers (EthIfCtrlIdx) to respective hardware ressource controllers (EthCtrlId +

Since the EthIf is not concerned with the individual EthSwtPorts which belong to the individual EthSwtes there is no indexing scheme for EthSwtPorts required in the EthIf. Any BSW module which interacts with EthSwtPorts can directly refer to the

The EthIf shall dispatch all accesses by the EthIfSwitchIdx index to the respective

<span id="page-17-1"></span>[SWS\_EthIf\_00003] ⌈

[SWS\_EthIf\_00224] ⌈

EthTrcvId).⌋()

Controller and Ethernet Transceiver.

<span id="page-17-0"></span>**7.1.2 Indexing scheme for Ethernet switches**

ECU configuration of the EthSwtPort for the indexing..

EthSwt driver module with the EthSwtIdx value⌋()

19 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-18-0"></span>**7.1.3 Ethernet Interface main function**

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

<span id="page-18-1"></span>**7.1.4 Requirements**

implementations.

[SWS\_EthIf\_00005] ⌈

[SWS\_EthIf\_00006] ⌈

[SWS\_EthIf\_00007] ⌈

files and header files.⌋()

detected errors to the DET.⌋()

DET API functions are specified in [\[14\].](#page-11-2)

macros for object code deliveries.⌋()

<span id="page-18-2"></span>**7.1.5 Configuration description**

[SWS\_EthIf\_00008] ⌈

[SWS\_EthIf\_00010] ⌈

[SWS\_EthIf\_00011] ⌈

build time configuration.⌋()

20 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Caveat: the virtual controller represents the untagged VLAN if no VLAN ID is set.⌋()

The Ethernet Driver and Transceiver deal only with real controllers and are not aware

The Ethernet Interface module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should contain

The MCG shall read the ECU configuration description of the Ethernet Driver and the Ethernet Interface module(s). While cluster related configuration parameters are contained in the Ethernet Interface module configuration description, Ethernet Driver related configuration data is contained in the Ethernet Driver module configuration description. The Ethernet Interface module specific configuration tool shall read both ECU module descriptions to derive the configuration data for all Ethernet Drivers

The MCG shall ensure the consistency of the generated configuration data.⌋()

The configuration of the Ethernet Interface module shall be configured at ECU configuration time. None of the communication parameters shall be configured at

The start address of post-build time configuration data shall be passed during module

An assignment of those configuration classes to configuration parameters can be

A detailed description of all Ethernet Interface related configuration parameters can be found in chapter [10](#page-139-1) of this document. Additionally, the configuration description of the Ethernet Driver (see chapter 10 of [\[5\]](#page-11-3) ) shall be evaluated for Ethernet Interface

The Ethernet Interface shall support Virtual Local Area Networks (VLAN).⌋()

The Ethernet Interface shall encapsulate Virtual Local Area Networks (VLAN) into virtual controllers (Ethernet Interface controller) representing a dedicated VLAN. All BSW modules above the Ethernet Interface shall interact based on those virtual

[SWS\_EthIf\_00012] ⌈

[SWS\_EthIf\_00117] ⌈

[SWS\_EthIf\_00118] ⌈

[SWS\_EthIf\_00013] ⌈

[SWS\_EthIf\_00014] ⌈

found in chapter [10.](#page-139-1)

<span id="page-19-0"></span>module configuration.

**7.1.6 VLAN support**

[SWS\_EthIf\_00128] ⌈

[SWS\_EthIf\_00129] ⌈

of the existence of virtual controllers.

controllers.

initialization (see chapter [8.3.1\)](#page-33-1).⌋()

runtime.⌋()

recommended configuration parameter values.⌋()

mapped to the Ethernet Interface module.⌋()

21 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The Ethernet Interface shall use the buffers provided by the Ethernet Driver for VLAN

Note: Enabling wake-up support in EthIf makes only sense if the underlying EthTrcv

Ethernet switch management enables the possibility to control an Ethernet frame regarding an Ethernet switch port specific ingress and egress handling as well as providing a Ethernet switch port specific timestamp. This functionality is essential for

information associated to a time synchronization or path-delay measurement frame.

For an introduction of the basic HW architecture and interaction, please refer to [5].

**Note:** Ethernet switch management API's supporting the <Upper Layer> to gather /

- EthIfController (representing virtual Ethernet controller to support VLANs)

At least one EthIfPhysController should be present in the configuration to interact with the Ethernet driver. EthIfController represent the connection between the physical Ethernet controller and used Ethernet hardware to communicate on and Ethernet network. This could be either an EthIfTransceiver or an EthIfSwitch or an EthIfSwitchPortGroup. If an upper layer wants to control the communication on a

EthIf\_SetControllerMode. The Ethernet Interface handle a communication request,

other BSW modules, in particular for EthTSyn, which requires Port specific

The Ethernet Interface handle the maintained Ethernet hardware due to its

- EthIfPhysController (representing physical Ethernet controller)

- EthIfSwitchPortGroups (representing groups of EthSwtPorts)

particular Ethernet network, it calls the corresponding EthIfController via

such that it takes care to forward the request to the corresponding Ethernet

For more details regarding functional sequences, please refer to [20].

<span id="page-20-2"></span>modify Ethernet switch port specific communication attributes.

- EthIfSwitch (representation of an Ethernet switch)

**7.1.9 Handling of maintained Ethernet hardware**

- EthIfTransceiver (representing PHYs)

The Ethernet Interface supports wake up depending on the parameter

[SWS\_EthIf\_00130] ⌈

**7.1.7 Wake up support**

EthIfWakeUpSupport.

<span id="page-20-1"></span>supports also wake up.

configuration:

hardware:

- EthIfTransceiver - EthIfSwitch

**7.1.8 Ethernet Switch Management support**

<span id="page-20-0"></span>support.⌋()

22 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The link state for an EthIfSwitchPortGroup is computed over all link states of the EthSwtPorts which are referenced by the EthIfSwitchPortGroup. Its status is ETHTRCV\_LINK\_STATE\_DOWN (link down) if one of the following conditions is met:

- EthIfSwitchPortGroup with reference of type "control"

For EthIfController with reference of type "link-information" to an

via a call of EthIf\_SwitchPortGroupRequestMode. This is used if

EthIfSwitchPortGroup, the Ethernet Interface supervise the link state of all

Ethernet Interface to control the communication is EthSM and the BswM, if EthIfSwitchPortGroup switching is used. Independent if an EthIfController or an EthIfSwitchPortGroup are addressed for a communication request, the upper layer

request the Ethernet Connection to be ACTIVE (ETH\_MODE\_ACTIVE or

Ethernet Inteface requests the corresponding lower layer to switch on the corresponding Ethernet hardware for an ACITVE-request or switch off the

The Ethernet Interface supports the grouping of Ethernet switch ports

EthifSwitchPotGroup to DOWN or ACTIVE state. ACTIVE-request for

DOWN state after the configured switch off delay timer has expired.

**7.1.9.1.1 Link state accumulation of EthIfSwitchPortGroup** The Ethernet Interface need to know the actual link state of the

called "accumulated link state". The accumulated link state of the

referenced by an EthIfController is reported to the EthSM by calling

referenced by any EthIfController is reported to the BswM by calling

corresponding Ethernet Hardware for a DOWN-request.

**7.1.9.1 EthIfSwitchPortGroup**

chapter ["7.1.9.2"](#page-22-0) and ["8.3.21"](#page-55-0)

BswM\_EthIf\_PortGroupLinkStateChg.

[SWS\_EthIf\_00259] ⌈

EthSwtPorts within a EthIfSwitchPortGroup and signal the accumulated link state to the corresponding upper layer (EthSM). Those EthIfSwitchPortGroups are controlled

EthIfSwitchPortGroups are controlled according to partial network requests. Partial network requests are forwarded to BswM and a particular rule in the BswM lead to an action to control the corresponding EthIfSwitchPortGroup. Thus the upper layer of the

ETH\_MODE\_WITH\_WAKEUP\_REQUEST) or DOWN (ETH\_MODE\_DOWN). The

(EthIfSwitchPortGroup). The request (either ACITVE or DOWN) will be handled and rated by the Ethernet Interface. The Ethernet Interface has to decide either to put the

EthIfSwitchPortGroup will always overrule DOWN-request for EthIfSwitchPortGroups. If a DOWN-request for an EthIfSwitchPortGroup is ready for execution, the EthIf will check the EthSwtPorts which are referenced by the EthIfSwitchPortGroup and decide if the EthSwtPort can be set to DOWN state. If this is valid, the EthSwtPort is set to

Note: Further requirements for switching of EthIfSwitchPortGroups are available in

EthIfSwitchPortGroups. The link state for an EthIfSwitchPortGroup is computed over all link states of the EthSwtPorts which are referenced by the EthIfSwitchPortGroup. The execution of the computation is called "link state accumulation" and the result is

EthIfSwitchPortGroup is the actual state of the EthIfSwitchPortGroup. The actual state of the EthIfSwitchPortGroup. The actual state of EthIfSwitchPortGroups

EthSM\_TrcvLinkStateChg. The actual state of EthIfSwitchPortGroups which are not

Referenced EthSwtPort with the role "host port" or the role "up link port" has

Otherwise its accumulated link state is ETHTRCV\_LINK\_STATE\_ACTIVE (link up).⌋

If the EthIfCtrl references a EthIfSwitch but no port group is configured, the EthIf shall indicate the link state of the host port to the EthSM by calling

In case a EthIfSwitchPortGroup is not connected to any EthIfController, the EthIf shall indicate the accumulated link state of the EthIfSwitchPortGroup to the BswM by calling BswM\_EthIf\_PortGroupLinkStateChg for the EthIfSwitchPortGroup when the

EthSM\_TrcvLinkStateChg for the EthIfController when the link state changes.⌋()

link state changes (refer to SWS\_EthIf\_00259 for link state accumulation).⌋()

<span id="page-22-0"></span>**7.1.9.2 Switching of EthIfController and the corredponding Ethernet** 

controlled independent from each other. For example, if

switch the EthIfController and the corresponding Ethernet hardware.

Switching of an EthIfController is triggered via a call of EthIf\_SetControllerMode. Switching of an EthIfController implicitly include the switching of the corresponding Ethernet hardware (PHY, Ethernet switch, Ethernet switch port). The Ethernet Interface interact with the lower layer via asynchronous callback notification (e.g. EthIf\_TrcvModeIndication). The chapter describe the interaction of the APIs used to

1. A call of the EthIf\_SetControllerMode causes an asynchronous indication by calling EthIf\_CtrlModeIndication, if the mode of the referenced

2. The requirements assume that Ethernet Controller (EthIfPhysControllerIdx) and the referenced Ethernet hardware (e.g. PHY, Ethernet Switch) are

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST has been requested

(EthIfPhysControllerIdx) has NOT indicated ETH\_MODE\_ACITVE yet, then those requests can be forwarded directly to the corresponding lower layers of the referenced Ethernet hardware. An implementation has to consider

(refer to SWS\_EthIf\_00259 for link state accumulation).⌋()

EthIfPhysController has changed.

ETH\_MODE\_ACITVE or

the following points:

In case a EthIfSwitchPortGroup is connected to a EthIfController, the EthIf shall indicate the accumulated link state of the EthIfSwitchPortGroup to the EthSM by calling EthSM\_TrcvLinkStateChg for the EthIfController when the link state changes

All referenced EthSwtPort without a role have link down state

link down state

[SWS\_EthIf\_00260]⌈

[SWS\_EthIf\_00261]⌈

[SWS\_EthIf\_00262]⌈

**hardware**

Note:

()

23 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

and Ethernet Controller Driver of the affected Ethernet Controller

 ETH\_MODE\_ACTIVE and ETH\_MODE\_DOWN are activating and deactiviating the communication capability of an Ethernet Controller, but not the control capability of connected Ethernet hardware (e.g. MDIO). The implementation has to ensure, that the control capabilities via an Ethernet controller are always available, if needed by the driver

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST is not overwritten by another call of EthIf\_SetControllerMode with ETH\_MODE\_ACTIVE, if the

request is deferred due to the EthIfPhysController has not already

The function EthIf\_SetControllerMode shall forward the call to function Eth\_SetControllerMode of the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) with ETH\_MODE\_ACTIVE, if mode ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST has been requested and the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) has NOT already

If EthIf\_SetControllerMode has been called for an EthIfController with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIfTransceiver, then EthIf shall forward the call to the following functions in the given order, if the

If EthIf\_SetControllerMode has been called for an EthIfController with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIfSwitch, then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the referenced switch if mode ETH\_MODE\_ACTIVE has been

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE

If EthIf\_SetControllerMode has been called for an EthIfController with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIfSwitchPortGroup if the mode ETH\_MODE\_ACTIVE has been requested for the first EthIfSwitchPortGroup referencing the EthSwtPort and the current EthSwtPort

2. EthTrcv\_TransceiverLinkStateRequest with

modules (e.g. Ethernet switch driver)

3. EthIf has to ensure that a request with

indicated ETH\_MODE\_ACTIVE.

current mode of the EthIfTransceiver is ETH\_MODE\_DOWN:

ETHTRCV\_LINK\_STATE\_ACTIVE

1. EthTrcv\_SetTransceiverMode with ETH\_MODE\_ACTIVE

requested and the current EthSwtPort mode is ETH\_MODE\_DOWN: 1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE

[SWS\_EthIf\_00035] ⌈

[SWS\_EthIf\_00266] ⌈

⌋( SRS\_Eth\_00157)

[SWS\_EthIf\_00478] ⌈

⌋( SRS\_Eth\_00157)

[SWS\_EthIf\_00264] ⌈

mode is ETH\_MODE\_DOWN:

indicated ETH\_MODE\_ACTIVE.⌋()

24 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE

25 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Everytime EthIf\_SetControllerMode has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective

Note: EthIfController that reference EthIfSwitfhPortGroups and the reference is of type "link-information" (see ECUC\_EthIf\_00048, then those EthIfSwitchPortGroups could be switched according to PNC states via a dedicatd rules in the BswM. The BswM rule can be configured via the BswMEthIfSwitchPortGroupRequestMode action. The BswM call the API EthIf\_SwtichPortGroupRequestMode to switch the

If EthIf\_SwitchPortGroupRequestMode has been called with ETH\_MODE\_ACTIVE, EthIf shall forward the call to the following functions in the given order for all

Everytime EthIf\_SetControllerMode has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIfController has a reference to an EthIfTransceiver, then EthIf shall forward the call to the following

1. EthTrcv\_SetTransceiverMode with

2. EthTrcv\_TransceiverLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, only if the current state is

Everytime EthIf\_SetControllerMode has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIfController has a reference to an EthIfSwitch, then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIfSwitchPortGroup,

1. EthSwt\_SetSwitchPortMode with

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, if the

1.) Call EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE, if the current

2.) Call EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, if the current link state is

⌋(SRS\_Eth\_00157)

[SWS\_EthIf\_00272] ⌈

[SWS\_EthIf\_00479] ⌈

⌋(SRS\_Eth\_00157)

[SWS\_EthIf\_00480] ⌈

⌋(SRS\_Eth\_00157)

[SWS\_EthIf\_00481] ⌈

independ of the current mode:

⌋()

corresponding EthIfSwitchPortGroup.

EthSwtPorts of the respective EthIfSwitchPortGroup:

functions in the given order, independent of the current mode:

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

current mode is ETHTRCV\_LINK\_STATE\_DOWN

EthIfSwitchPortGroup, independent of the current mode:

mode is ETH\_MODE\_DOWN.

ETHTRCV\_LINK\_STATE\_DOWN

ETHTRCV\_LINK\_STATE\_DOWN

1. EthSwt\_SetSwitchPortMode with

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, if the

Everytime EthIf\_SwitchPortGroupRequestMode has been called with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, EthIf shall forward the call for all EthSwtPorts of the respective EthIfSwitchPortGroup to the following functions in

1. EthSwt\_SetSwitchPortMode with

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, only if

Rational for SWS\_EthIf\_00479, SWS\_EthIf\_00480, SWS\_EthIf\_00481 and SWS\_EthIf\_00482: A wake-up request has always to be forwarded to the lower layer independent of the current mode to ensure that a wake-up is triggered on the network. This could be used for e.g. communication channels where the Ethernet

If EthIf\_SwitchPortGroupRequestMode is called with ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, then a running timer to delay the switch off all ports of the respective EthIfSwitchPortGroup (PortGroupIdx) shall be

EthIf shall call the function Eth\_SetControllerMode of the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) with ETH\_MODE\_DOWN, if EthIf\_SetControllerMode has been called with mode ETH\_MODE\_DOWN for all

1. In case of VLAN support, EthIf has to store internally the state of each EthIfController in order to filter out the requests from upper layers and disable

If EthIf\_SetControllerMode is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfTransceiver, then EthIf shall forward the call to the following functions in the given order, if the current mode of the

2. EthTrcv\_TransceiverLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

the callouts to upper layers when the EthIfController is disabled.

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

current mode is ETHTRCV\_LINK\_STATE\_DOWN

the given order independent of the current EthSwtPort mode:

hardware is compliant to OA TC10 (see [25])

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

current link state is ETHTRCV\_LINK\_STATE\_DOWN

Ethernet Interface Controller referencing the Ethernet Controller.⌋()

1. EthTrcv\_SetTransceiverMode with ETH\_MODE\_DOWN

⌋(SRS\_Eth\_00157)

[SWS\_EthIf\_00482] ⌈

⌋(SRS\_Eth\_00157)

[SWS\_EthIf\_00483] ⌈

[SWS\_EthIf\_00263] ⌈

[SWS\_EthIf\_00484] ⌈

[SWS\_EthIf\_00485] ⌈

EthIfTransceiver is ETH\_MODE\_ACTIVE:

Note:

⌋()

canceled.⌋(SRS\_Eth\_00157)

26 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

27 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

activated due to EthIf\_StartAllPorts (see SWS\_EthIf\_00275) which are not requested

After EthIf\_StartAllPorts has been called, EthIf shall deactivate all those ports

If EthIf\_SetControllerMode is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitch, then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts, where the current

If EthIf\_SetControllerMode is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIf\_SwitchPortGroup, but only for those EthSwtPorts where all referencing EthIfSwitchPortGroups has been requested with ETH\_MODE\_DOWN and the current mode of the EthSwtPort is

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

EthIf\_SwitchPortGroup or the reference is of type "link information" the requested modes are not forwarded. This EthIf\_SwitchPortGroups will be requested by an

The following additional Ethernet switch port handling has been introduced to support a use case for a passive wake up of an ECU where all Ethernet switch ports of the corresponding Ethernet switches shall be switched on immediately. E.g. after a

wakeup occurred. Afterwards it is checked if a PN request is received via NM frames

corresponding EthIfSwitchPortGroups are requested with ETH\_MODE\_ACTIVE and corresponding Ethernet switch ports stay active. All Ethernet switch ports where the corresponding EthIfSwitchPortGroups are not requested (due to no according PN

If EthIf\_StartAllPorts has been called, then EthIf shall forward the call to the following

1. Call EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE, if the current

2. Call EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, if

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

**7.1.9.3 Additional Ethernet switch port handling**

mode is ETH\_MODE\_DOWN.

Rationale: In case the respective EthIfController has no reference to an

upper layer (e.g. BswM) with API EthIf\_SwitchPortGroupRequestMode.

within EthIfPortStartupActiveTime. If a PN request is received, then the

request received within EthIfPortStartupActiveTime) are switched off.

functions in the given order to all EthSwtPorts of the affected EthIfSwitches:

the current link state is ETHTRCV\_LINK\_STATE\_DOWN and start a timer with EthIfPortStartupActiveTime for all these ports.

mode of the EthSwtPort is ETH\_MODE\_ACTIVE:

⌋()

⌋()

⌋()

[SWS\_EthIf\_00265]⌈

ETH\_MODE\_ACTIVE:

[SWS\_EthIf\_00275] ⌈

[SWS\_EthIf\_00276] ⌈

28 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

with ETH\_MODE\_ACTIVE within EthIfPortStartupActiveTime by calling the following

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

Rational: Delaying with EthIfPortStartTime is needed to ensure that NM messages

BswM\_EcuM\_CurrentWakeup. After a wakeup occurred on the wakeup line, all EthIfSwitchPortgroups shall be activated to enable communication stack to receive NM messages (PNC information). With this it is possible to

2. Further requirements for switching of EthSwtPorts, if an EthIfController

The Ethernet Interface has to provide a kind of communication control to support the

[SWS\_EthIf\_00504] DRAFT ⌈ If EthIf\_SetControllerMode is called for an EthIfController with ETH\_MODE\_ACTIVE\_TX\_OFFLINE and the latest accepted controller mode for this EthIfController is ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, then ETH\_MODE\_TX\_OFFLINE shall be stored as current controller mode. Otherwise the requested controller mode shall be rejected and function shall return with

Note: The transmission related APIs (see SWS\_EthIf\_00075 and SWS\_EthIf\_00067) will only forward transmission requests, if the stored communication mode is

ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.

<span id="page-27-2"></span>For more details regarding time measurement with Switches, please refer to [19].

management to support a communication mode where the transmission path for a particular EthIfController is disabled, while the reception path is still enabled (see COMM\_SILENT\_COMMUNICATION). Disabling of the transmission path is exclusively introduced in the Ethernet Interface and has no impact on the used

with PNC information are received and the requested PNCs are activated.

start the EthIfSwitchPortGroups without starting a PNC.

so-called "silent communication". Silent communication is used for mode

referencing an EthIfSwitch are available in chapter ["7.1.9.2"](#page-22-0).

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

1. EthIf\_StartAllPorts could be called in context of

functions in the given order:

<span id="page-27-0"></span>**7.1.10 Communication control**

E\_NOT\_OK.⌋( SRS\_Eth\_00157)

<span id="page-27-1"></span>**7.1.11 Global Time support**

[SWS\_EthIf\_00340]⌈

**7.1.12 Wireless Ethernet Support**

Ethernet hardware.

⌋()

Note:

29 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The Ethernet Interface shall support Wireless Ethernet specific functionality,

The Wireless functions are divided in controller and transceiver specific functionality. Mainly, transmission and reception parameters are being exchanged with the EthIf

The Transceiver is being called for general configuration of the wireless radio and the

The parameter values are requested or transmitted by unique parameter identifiers.

[SWS\_EthIf\_00502] DRAFT ⌈ If security event reporting has been enabled for the EthIf module ( EthIfEnableSecurityEventReporting = true) the respective security

The following table lists the security events which are standardized for the EthIf

*Name Description ID*

DOUBLE\_TAG An ethernet datagram was dropped due to double VLAN tag. <sup>16</sup>

ETHIF\_SEV\_DROP\_INV\_VLAN An ethernet datagram was dropped due to an invalid CrtlIdx/

An ethernet datagram was dropped due the Ethertype in not known. <sup>15</sup>

VLAN. <sup>17</sup>

same as source MAC in an incoming frame. <sup>18</sup>

Ethernet datagram was dropped because local MAC was

<span id="page-28-0"></span>They are defined within the controller and transceiver specification [\[20\]](#page-12-2) [\[21\].](#page-12-3)

events shall be reported to the IdsM via the interfaces defined in

Context data is not provided by the EthIf for the security events.

AUTOSAR\_SWS\_BSWGeneral. ⌋(RS\_Ids\_00810)

together with their trigger conditions:

The controller is being called only for buffer specific transmission and reception

depending on the parameter EthIfEnableWEthApi.⌋ ( )

upper module and the controller/transceiver.

 EthIf\_GetBufWRxParams EthIf\_GetBufWTxParams EthIf\_SetBufWTxParams

parameters by the APIs:

wireless radio's channel by:

**7.2 Security Events**

**[SWS\_EthIf\_00503]**⌈

ETHIF\_SEV\_DROP\_ UNKNOWN\_ETHERTYPE

ETHIF\_SEV\_DROP\_VLAN\_

ETHIF\_SEV\_DROP\_ETH\_

MAC\_COLLISION

⌋(RS\_Ids\_00810)

 EthIf\_SetRadioParams EthIf\_SetChanRxParams EthIf\_SetChanTxParams EthIf\_GetChanRxParams

IDX 0x04

30 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Type of error Related error code Error* 

API service called with invalid controller index ETHIF\_E\_INV\_CTRL\_IDX 0x01

API service called with invalid transceiver index ETHIF\_E\_INV\_TRCV\_IDX 0x02

API service called with invalid switch index ETHIF\_E\_INV\_SWT\_IDX 0x03

initialized ETHIF\_E\_UNINIT 0x05

list ETHIF\_E\_PARAM\_POINTER 0x06

API service called with invalid parameter ETHIF\_E\_INV\_PARAM 0x07

EthIf\_Init called with an invalid configuration pointer ETHIF\_E\_INIT\_FAILED 0x08

Invalid port index ETHIF\_E\_INV\_PORT\_IDX 0x09

API service called with invalid port group index ETHIF\_E\_INV\_PORT\_GROUP\_

<span id="page-29-0"></span>**7.3 Error classification**

<span id="page-29-1"></span>**7.3.1 Development Errors**

API service called when EthIf module was not

API service called with invalid pointer in parameter

**[SWS\_EthIf\_00017]**⌈

<span id="page-29-2"></span>⌋()

**7.3.2 Runtime Errors**

**7.3.3 Transient Faults**

<span id="page-29-3"></span>There are no runtime errors.

<span id="page-29-4"></span>There are no transient faults.

<span id="page-29-5"></span>There are no production errors.

**7.3.5 Extended Production Errors**

There are no extended production errors.

**7.3.4 Production Errors**

AUTOSAR CP R21-11

*value*

31 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthTrcv Eth\_GeneralTypes.h EthTrcv\_BaudRateType

<span id="page-30-1"></span>**8 API specification**

This chapter lists all types included from the following module:

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

EcuM EcuM.h EcuM\_WakeupSourceType

Eth.h Eth\_SpiStatusType (draft)

Eth\_GeneralTypes.h Eth\_BufIdxType

Eth\_GeneralTypes.h Eth\_CounterType

Eth\_GeneralTypes.h Eth\_FilterActionType

Eth\_GeneralTypes.h Eth\_DataType

Eth\_GeneralTypes.h Eth\_FrameType

Eth\_GeneralTypes.h Eth\_MacVlanType

Eth\_GeneralTypes.h Eth\_RxStatsType

Eth\_GeneralTypes.h Eth\_RxStatusType

Eth\_GeneralTypes.h Eth\_TimeStampType

Eth\_GeneralTypes.h Eth\_TxStatsType

Eth\_GeneralTypes.h Eth\_TimeStampQualType

Eth\_GeneralTypes.h EthSwt\_MacLearningType

Eth\_GeneralTypes.h EthSwt\_MgmtInfoType

Eth\_GeneralTypes.h EthSwt\_MgmtOwner

Eth\_GeneralTypes.h EthSwt\_MgmtObjectType

Eth\_GeneralTypes.h EthSwt\_PortMirrorCfgType

Eth\_GeneralTypes.h EthSwt\_PortMirrorStateType

Eth\_GeneralTypes.h EthSwt\_MgmtObjectValidType

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Eth\_GeneralTypes.h Eth\_ModeType (draft)

<span id="page-30-0"></span>**8.1 Imported types**

**[SWS\_EthIf\_00023]**⌈

Eth

EthSwt

Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType

Eth\_GeneralTypes.h EthTrcv\_MacMethodType (draft)

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType

Eth\_GeneralTypes.h EthTrcv\_WakeupModeType (obsolete)

Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType

Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

WEth\_GeneralTypes.h WEth\_BufWRxParamIdType

WEth\_GeneralTypes.h WEth\_BufWTxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

Std

WEth

WEthTrcv

<span id="page-31-1"></span>**8.2 Type definitions**

**8.2.1 EthIf\_ConfigType**

*Kind* Structure

*Available via* EthIf.h

*Name* EthIf\_ConfigType

**[SWS\_EthIf\_00149]**⌈

<span id="page-31-0"></span>⌋()

⌋()

Eth\_GeneralTypes.h EthTrcv\_WakeupReasonType

Eth\_GeneralTypes.h EthTrcv\_DuplexModeType

Eth\_GeneralTypes.h EthTrcv\_LinkStateType

32 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Implementation specific structure of the post build configuration

33 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-32-0"></span>**8.2.2 EthIf\_SwitchPortGroupIdxType**

*Name* EthIf\_SwitchPortGroupIdxType

**8.2.3 EthIf\_MeasurementIdxType**

*Name* EthIf\_MeasurementIdxType

ETHIF\_MEAS\_DROP\_

ETHIF\_MEAS\_ RESERVED\_1

ETHIF\_MEAS\_ RESERVED\_2

ETHIF\_MEAS\_ RESERVED\_3

**8.2.4 EthIf\_SignalQualityResultType**

*Name* EthIf\_SignalQualityResultType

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

**[SWS\_EthIf\_91101]**⌈

*Kind* Type

*from* uint8

*via* EthIf.h

**[SWS\_EthIf\_91010]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Available* 

<span id="page-32-2"></span>⌋()

*via* EthIf.h

**[SWS\_EthIf\_91057]**⌈

*Derived* 

*Available* 

<span id="page-32-1"></span>⌋()

34 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Kind* Structure

HighestSignalQuality

*Type* uint32

LowestSignalQuality

*Type* uint32

ActualSignalQuality

*Type* uint32

This is a list of functions provided for upper layer modules.

void EthIf\_Init (

*Parameters (in)* CfgPtr Points to the implementation specific structure

<span id="page-33-1"></span>the following ones: EthIf\_Init, EthIf\_GetVersionInfo

)

*Comment* the actual signal quality

*Comment* the highest signal quality of a link since last clear

*Comment* the lowest link signal quality of a link since last clear

Note: All functions in this chapter requires previous initialization (EthIf\_Init), except

const EthIf\_ConfigType\* CfgPtr

*Elements*

<span id="page-33-0"></span>⌋()

*Description* --

**8.3.1 EthIf\_Init**

*Syntax*

**[SWS\_EthIf\_00024]**⌈

*Available via* EthIf.h

**8.3 Function definitions**

*Service Name* EthIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

35 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

controller and request a wake-up on the network.

E\_NOT\_OK: controller mode could not be changed

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the

ETH\_MODE\_TX\_OFFLINE: disable transmission handling in EthIf. Please note, the according Ethernet controller is not affected

ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_ACTIVE: enable the controller

*Description* Initializes the Ethernet Interface

<span id="page-34-0"></span>the development error ETHIF\_E\_INIT\_FAILED.⌋()

uint8 CtrlIdx,

Eth\_ModeType CtrlMode

Interface

E\_OK: success

The function shall store the access to the configuration structure for subsequent API

The function shall change the state of the component from uninitialized to

If development error detection is enabled: the function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise

Std\_ReturnType EthIf\_SetControllerMode (

*Available via* EthIf.h

[SWS\_EthIf\_00025] ⌈

[SWS\_EthIf\_00114] ⌈

[SWS\_EthIf\_00116] ⌈

**[SWS\_EthIf\_00034]**⌈

*[hex]* 0x03

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*(in)*

**8.3.2 EthIf\_SetControllerMode**

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

CtrlMode

ReturnType

*Service Name* EthIf\_SetControllerMode

⌋()

calls.⌋()

initialized.⌋()

36 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Enables / disables the indexed controller

described in chapter ["7.1.9.2"](#page-22-0) and ["7.1.10"](#page-27-0)

development error ETHIF\_E\_UNINIT.⌋()

Note: Further requirements regarding the call of EthIf\_SetControllerMode are

EthIf\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

Std\_ReturnType EthIf\_GetControllerMode (

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

*(out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled ETH\_MODE\_ ACTIVE: the controller is enabled

E\_NOT\_OK: controller could not be initialized

E\_OK: success

*Available via* EthIf.h

[SWS\_EthIf\_00036] ⌈

[SWS\_EthIf\_00037] ⌈

**[SWS\_EthIf\_00039]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00040] ⌈

Type

*Description* Obtains the state of the indexed controller

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

⌋()

<span id="page-35-0"></span>ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.3 EthIf\_GetControllerMode**

*Service Name* EthIf\_GetControllerMode

)

uint8 CtrlIdx,

Eth\_ModeType\* CtrlModePtr

Interface

⌋()

37 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

be called in context of the interrupt or on task level.

affected Ethernet hardware is rejected.

Source device which initiated the wake up event. The source device

could either be a Ethernet switch or a Ethernet transceiver

E\_OK when the request to check for a wake-up of the affected

E\_NOT\_OK when the request to check for a wake-up of the

Ethernet hardware (e.g. PHY) has been accepted.

This API request the affected Ethernet hardware to check for a signaled wake-up. The used Ethernet hardware could be an Ethernet switch or Ethernet transceiver (PHY). This is used e.g. for Ethernet hardware which is compliant to the specification of Open Alliance TC10. This API is called by the integration code. The function could

The function EthIf\_GetControllerMode shall forward the call to function Eth\_GetControllerMode of the corresponding Ethernet Controller Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the development

> Std\_ReturnType EthIf\_CheckWakeup ( EcuM\_WakeupSourceType WakeupSource

EthIf\_Init was previously called. If the check fails, the function shall raise the

(EthIfPhysControllerIdx).⌋()

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-36-0"></span>error ETHIF\_E\_PARAM\_POINTER.⌋()

[SWS\_EthIf\_00041] ⌈

[SWS\_EthIf\_00042] ⌈

[SWS\_EthIf\_00043] ⌈

**[SWS\_EthIf\_00244]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*(in)*

*[hex]* 0x30

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.4 EthIf\_CheckWakeup**

*Name* EthIf\_CheckWakeup

)

*Sync/Async* Asynchronous

Wakeup Source

*Reentrancy* Reentrant

38 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

been accepted.

detected by the Ethernet PHY

E\_OK: PHY wake up reason request has

Pointer to structure of least recent wakeup event, which was

For all affected Ethernet transceiver (either referenced by EthIfTransceiver or by EthIfSwitchPortGroups) the function EthIf\_CheckWakeup shall forward the call to function EthTrcv\_CheckWakeup of the respective Ethernet Transceiver Driver.⌋(

EthIf\_CheckWakeup shall forward the call to function EthSwt\_SwitchCheckWakeup

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter WakeupSource for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetPhyWakeupReason (

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Interface

EthTrcv\_WakeupReasonType\* WakeupReasonPtr

EthIf\_Init was previously called. If the check fails, the function shall raise the

For all affected Ethernet switches (referenced by EthIfSwitch) the function

of the respective Ethernet Switch Driver.⌋( SRS\_Eth\_00106)

*Available via* EthIf.h

[SWS\_EthIf\_00245] ⌈

SRS\_Eth\_00106)

[SWS\_EthIf\_00500] ⌈

[SWS\_EthIf\_00246] ⌈

[SWS\_EthIf\_00247] ⌈

**[SWS\_EthIf\_91004]**⌈

*[hex]* 0x69

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(out)*

development error ETHIF\_E\_UNINIT.⌋()

**8.3.5 EthIf\_GetPhyWakeupReason**

)

Wakeup ReasonPtr

Type

*Service Name* EthIf\_GetPhyWakeupReason

uint8 TrcvIdx,

<span id="page-37-0"></span>development error ETHIF\_E\_INV\_PARAM.⌋()

⌋()

E\_NOT\_OK: PHY wake up reason request has not

been accepted.

(PHY) by calling EthTrcv\_GetBusWuReason(...)

The function EthIf\_GetPhyWakeupReason shall forward the call to function EthTrcv\_GetBusWuReason of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter WakeupReasonPtr for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetSwitchPortWakeupReason (

EthTrcv\_WakeupReasonType\* WakeupReasonPtr

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Available via* EthIf.h

[SWS\_EthIf\_00486] ⌈

[SWS\_EthIf\_00487] ⌈

[SWS\_EthIf\_00488] ⌈

[SWS\_EthIf\_00489] ⌈

**[SWS\_EthIf\_91005]**⌈

*[hex]* 0x67

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters (in)*

(TrcvIdx).⌋(SRS\_Eth\_00107)

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

)

<span id="page-38-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

**8.3.6 EthIf\_GetSwitchPortWakeupReason**

*Service Name* EthIf\_GetSwitchPortWakeupReason

uint8 SwitchIdx, uint8 SwitchPortIdx,

⌋(SRS\_Eth\_00107)

*Description* This function obtains the wake up reasons of the indexed Ethernet Transceiver

39 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Ethernet switch driver

Interface

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

SwitchPortIdx Index of the Ethernet switch port index in the context of the

Pointer to structure of least recent wakeup event, which was

E\_NOT\_OK: Ethernet switch port wake up reason request has

E\_OK: Ethernet switch port wake up reason request has

detected by the Ethernet switch port

been accepted.

calling EthSwt\_GetSwitchPortWakeupReason().

not been accepted.

*Description* This function obtains the wake up reasons of the indexed Ethernet switch port by

The function EthIf\_GetSwitchPortWakeupReason shall forward the call to function EthSwt\_GetSwitchPortWakeupReason of the corresponding Ethernet Switch Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_SWT\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

If development error detection is enabled: the function shall check the parameter

development error ETHIF\_E\_INV\_PORT\_IDX otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter WakeupReasonPtr for being valid. If the check fails, the function shall raise the

<span id="page-39-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

SwitchPortIdx for being valid. If the check fails, the function shall raise the

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

40 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00490] ⌈

[SWS\_EthIf\_00491] ⌈

[SWS\_EthIf\_00492] ⌈

[SWS\_EthIf\_00493] ⌈

[SWS\_EthIf\_00494] ⌈

**8.3.7 EthIf\_GetPhysAddr**

**[SWS\_EthIf\_00061]**⌈

E\_NOT\_OK.⌋()

E\_NOT\_OK.⌋()

Wakeup ReasonPtr

Type

(EthIfSwitchIdx).⌋(SRS\_Eth\_00107)

41 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Service Name* EthIf\_GetPhysAddr

)

*Service ID [hex]* 0x08

*(inout)* None

*Return value* None

*Available via* EthIf.h

[SWS\_EthIf\_00062] ⌈

Controller Driver.⌋()

[SWS\_EthIf\_00063] ⌈

[SWS\_EthIf\_00064] ⌈

[SWS\_EthIf\_00065] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.8 EthIf\_SetPhysAddr**

*Service Name* EthIf\_SetPhysAddr

**[SWS\_EthIf\_00132]**⌈

development error ETHIF\_E\_UNINIT.⌋()

*Parameters (out)* PhysAddr

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void EthIf\_GetPhysAddr (

Interface

*Description* Obtains the physical source address used by the indexed controller

The function EthIf\_GetPhysAddr shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-40-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Ptr Physical source address (MAC address) in network byte order.

uint8 CtrlIdx, uint8\* PhysAddrPtr

*Syntax*

*Parameters* 

⌋()

42 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Syntax*

void EthIf\_SetPhysAddr (

const uint8\* PhysAddrPtr

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

address) in network byte order.

*Description* Sets the physical source address used by the indexed controller.

The function EthIf\_SetPhysAddr shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-41-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

Driver.

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Pointer to memory containing the physical source address (MAC

uint8 CtrlIdx,

)

PhysAddr Ptr

*Service ID [hex]* 0x0d

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

[SWS\_EthIf\_00134] ⌈

Controller Driver.⌋()

[SWS\_EthIf\_00135] ⌈

[SWS\_EthIf\_00136] ⌈

[SWS\_EthIf\_00137] ⌈

**[SWS\_EthIf\_00139]**⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.9 EthIf\_UpdatePhysAddrFilter**

*Service Name* EthIf\_UpdatePhysAddrFilter

development error ETHIF\_E\_UNINIT.⌋()

*Sync/Async* Synchronous

43 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_UpdatePhysAddrFilter (

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Action Add or remove the address from the Ethernet controllers filter.

Ethernet Controller is not capable to do the filtering, the software has to do this.

address of the layer 2 Ethernet packet.

E\_OK: filter was successfully changed E\_NOT\_OK: filter could not be changed

The function EthIf\_SetPhysAddrFilter shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Description* Update the physical source address to/from the indexed controller filter. If the

Pointer to memory containing the physical destination address (MAC address) in network byte order. This is the multicast destination

uint8 CtrlIdx,

)

PhysAddr Ptr

Std\_- Return-Type

*Sync/Async* Synchronous

const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

Driver.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00140] ⌈

Controller Driver.⌋()

[SWS\_EthIf\_00141] ⌈

[SWS\_EthIf\_00142] ⌈

[SWS\_EthIf\_00143] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

development error ETHIF\_E\_UNINIT.⌋()

*(in)*

*[hex]* 0x0c

44 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The function EthIf\_GetPortMacAddr shall return the switch and port index over which the given MAC-address is reachable. If multiple or no ports are possible, this API call will return E\_NOT\_OK. EthSwt\_GetPortMacAddr will be called for all Ethernet Switch

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetPortMacAddr (

*Parameters (in)* MacAddrPtr MAC-address for which a switch port is searched over which the

node with this MAC-address can be reached.

E\_NOT\_OK: an error occurred, e.g. multiple ports were found

const uint8\* MacAddrPtr, uint8\* SwitchIdxPtr, uint8\* PortIdxPtr

SwitchIdxPtr Pointer to the switch index

E\_OK: success

*Description* Obtains the port over which this MAC-address can be reached

PortIdxPtr Pointer to the port index

<span id="page-43-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

**8.3.10 EthIf\_GetPortMacAddr**

*Service Name* EthIf\_GetPortMacAddr

)

**[SWS\_EthIf\_00190]**⌈

*[hex]* 0x28

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00191] ⌈

[SWS\_EthIf\_00192] ⌈

[SWS\_EthIf\_00193] ⌈

Type

parameter: EthIfGetPortMacAddrApi.⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

drivers.⌋()

45 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The function EthIf\_GetArlTable shall return a list of structs with MAC-address, VLAN-

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter MacAddrPtr, SwitchIdxPtr and PortIdxPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

Std\_ReturnType EthIf\_GetArlTable (

Eth\_MacVlanType\* arlTableListPointer

EthSwitch module.

shall be stored.

E\_OK: success

*(in)* switchIdx Index of the switch within the context of the Ethernet Switch Driver

In: Maximum number of elements which can be written into the arl Table Out: Number of elements which are currently available in the

Returns a pointer to the memory where the ARL table of the switch consisting of a list of structs with MAC-address, VLAN-ID and port

E\_NOT\_OK: requested switchIdx is not valid or inactive

Obtains the address resolution table of a switch and copies the list into a user provided buffer. The function will copy all or numberOfElements into the output list. If input value of numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. arlTableListPointer may be NULL\_

uint16\* numberOfElements,

uint8 switchIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the

development error ETHIF\_E\_UNINIT.⌋()

[SWS\_EthIf\_00194] ⌈

<span id="page-44-0"></span>**8.3.11 EthIf\_GetArlTable**

*Name* EthIf\_GetArlTable

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_Return-

Type

numberOf Elements

arlTableList Pointer

PTR in this case.

ID and port for the indexed switch.⌋()

**[SWS\_EthIf\_00196]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*Available via* EthIf.h

[SWS\_EthIf\_00197] ⌈

*(out)*

*[hex]* 0x29

46 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

in: maximum number of controllers in CtrlIdxListPtr, 0 to return the number of controllers but without filling CtrlIdxListPtr. out: number of

The function EthIf\_GetArlTable shall forward the call to function EthSwt\_GetArlTable

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter ArlTable for being valid. If the check fails, the function shall raise the development

Std\_ReturnType EthIf\_GetCtrlIdxList (

active controllers.

Ptr List of active controller indexes

E\_OK: success E\_NOT\_OK: failure

*Description* Returns the number and index of all active Ethernet controllers.

uint8\* NumberOfCtrlIdx, uint8\* CtrlIdxListPtr

EthIf\_Init was previously called. If the check fails, the function shall raise the

[SWS\_EthIf\_00254] ⌈

[SWS\_EthIf\_00198] ⌈

[SWS\_EthIf\_00199] ⌈

[SWS\_EthIf\_00200] ⌈

**8.3.12 EthIf\_GetCtrlIdxList**

*Service Name* EthIf\_GetCtrlIdxList

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

NumberOf CtrlIdx

CtrlIdxList

Std\_- Return-Type

**[SWS\_EthIf\_91053]**⌈

*[hex]* 0x44

*(in)* None

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*(out)*

parameter: EthIfGetArlTable.⌋()

of the respective Ethernet Switch Driver.⌋()

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-45-0"></span>error ETHIF\_E\_PARAM\_POINTER.⌋()

47 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*(in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

*(out)* VlanIdPtr Pointer to store the VLAN identifier (VID) of the Ethernet controller. 0

if the the Ethernet controller represents no virtual network (VLAN).

The optional EthIf\_GetCtrlIdxList API shall return only the NumberOfCtrlIdx which are

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the OUT

NumberOfCtrlIdx is greater 0x00. If the check fails, the function shall raise the

parameter CtrlIdxListPtr for being valid only if the the OUT parameter

Std\_ReturnType EthIf\_GetVlanId (

Interface

E\_OK: success E\_NOT\_OK: failure

*Description* Returns the VLAN identifier of the requested Ethernet controller.

*Available via* EthIf.h

[SWS\_EthIf\_00298]⌈

[SWS\_EthIf\_00299]⌈

[SWS\_EthIf\_00300]⌈

<span id="page-46-0"></span>**8.3.13 EthIf\_GetVlanId**

*Service Name* EthIf\_GetVlanId

)

**[SWS\_EthIf\_91052]**⌈

*[hex]* 0x43

*(inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_- Return-Type

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

development error ETHIF\_E\_UNINIT.⌋ ()

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

uint8 CtrlIdx, uint16\* VlanIdPtr

⌋()

active.⌋ ()

48 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Allows to read and reset detailed measurement data for diagnostic purposes. Get all

The optional EthIf\_GetVlanId API shall return the VlanId of the requested CtrlIdx.⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter VlanId for being valid. If the check fails, the function shall raise the development error

> Std\_ReturnType EthIf\_GetAndResetMeasurementData ( EthIf\_MeasurementIdxType MeasurementIdx,

MeasurementIdx Data index of measurement data

*(out)* MeasurementDataPtr Reference to data buffer, where to copy

*Return value* Std\_ReturnType E\_OK: successful

MeasurementResetNeeded Flag to trigger a reset of the measurement data

measurement data

E\_NOT\_OK: failed

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

EthIf\_Init was previously called. If the check fails, the function shall raise the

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

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-47-0"></span>**8.3.14 EthIf\_GetAndResetMeasurementData**

*Name* EthIf\_GetAndResetMeasurementData

ETHIF\_E\_PARAM\_POINTER.⌋()

⌋()

MeasurementIdx's at once is not supported. ETHIF\_MEAS\_ALL shall only be used

to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for

EthIf\_GetAndResetMeasurementData shall return measurement data for selected

For measurement index ETHIF\_MEAS\_DROP\_CRTLIDX the function shall return the number of all dropped datagrams, caused by invalid CrtlIdx/VLAN. If the VLAN is not enabled, all received VLAN tagged datagrams are invalid and shall be counted also.⌋

The function shall return E\_NOT\_OK if the requested measurement index is not

The function shall reset all existing measurement data to 0, if

All measurement data which counts data shall not overrun.⌋()

parameter: EthIfGetAndResetMeasurementDataApi.⌋()

measurement data and filter the message.⌋()

MeasurementResetNeeded is true and measurement index is set to

MeasurementDataPtr in this case.

*Available via* EthIf.h

[SWS\_EthIf\_00308]⌈

measurement index.⌋()

[SWS\_EthIf\_00309]⌈

[SWS\_EthIf\_00310]⌈

[SWS\_EthIf\_00312]⌈

ETHIF\_MEAS\_ALL.⌋()

[SWS\_EthIf\_00313]⌈

[SWS\_EthIf\_00314]⌈

[SWS\_EthIf\_00316]⌈

[SWS\_EthIf\_00317]⌈

copied.⌋()

supported.⌋()

⌋()

()

49 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The function shall accept NULL\_PTR. In this case the measurement data shall not be

The function shall be pre compile time configurable On/Off by the configuration

If the VLAN is not active the Ethernet Interface shall increment the corresponding

50 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: The function shall check that the service EthIf\_Init () was previously called. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_StoreConfiguration (

*(in)* SwitchIdx Index of the switch within the context of the Ethernet Switch

*Description* Trigger the storage/reset of the configuration of the learned MAC/Port tables of a switch in a persistent manner and will be used by e.g. CDD.

The function EthIf\_StoreConfiguration shall trigger to store the learned MAC/Port

The function shall be pre compile time configurable On/Off by the configuration

E\_NOT\_OK: Storage/Reset request not accepted

Driver

*Return value* Std\_ReturnType E\_OK: Storage/Reset request accepted

[SWS\_EthIf\_00319]⌈

**[SWS\_EthIf\_00214]**⌈

*[hex]* 0x2c

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00215] ⌈

[SWS\_EthIf\_00216] ⌈

[SWS\_EthIf\_00217] ⌈

tables of a Ethernet switch.⌋()

parameter: EthIfStoreConfigurationApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

<span id="page-49-0"></span>development error ETHIF\_E\_NOTINIT.⌋()

**8.3.15 EthIf\_StoreConfiguration**

)

*Service Name* EthIf\_StoreConfiguration

uint8 SwitchIdx

51 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-50-0"></span>**8.3.16 EthIf\_ResetConfiguration**

*Service Name* EthIf\_ResetConfiguration

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

uint8 SwitchIdx

Std\_ReturnType EthIf\_ResetConfiguration (

*(in)* SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_OK: Request to persistently reset the MAC/Port table was

E\_NOT\_OK: Request to persistently reset the MAC/Port table

The function shall request to reset the configuration of the learned MAC/Port tables of a Ethernet switch in a persistent manner. This could be used by e.g. a CDD. The

Driver

accepted

statically configured entries shall still remain.

was not accepted

The function EthIf\_ResetConfiguration shall trigger to reset the learned MAC/Port

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

**[SWS\_EthIf\_00219]**⌈

*[hex]* 0x2d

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

[SWS\_EthIf\_00220] ⌈

[SWS\_EthIf\_00221] ⌈

[SWS\_EthIf\_00222] ⌈

**[SWS\_EthIf\_00154]**⌈

tables of a Ethernet switch.⌋()

parameter: EthIfResetConfigurationApi.⌋()

<span id="page-50-1"></span>development error ETHIF\_E\_UNINIT.⌋()

**8.3.17 EthIf\_GetCurrentTime**

52 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Service Name* EthIf\_GetCurrentTime

)

uint8 CtrlIdx,

Std\_ReturnType EthIf\_GetCurrentTime (

*(in)* CtrlIdx Index of the addresses ETH controller.

timeStampPtr current time stamp

the remaining bits will be filled with 0.

*Return value* Std\_ReturnType E\_OK: successful

timeQualPtr quality of HW time stamp, e.g. based on current drift

Returns a time value out of the HW registers according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range,

Important Note: EthIf\_GetCurrentTime may be called within an exclusive area.

E\_NOT\_OK: failed

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

*Syntax*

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

*(out)*

⌋()

*(inout)* None

*[hex]* 0x22

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

53 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

message type is always "time stamped" by network design.

The function shall be pre compile time configurable On/Off by the configuration

EthIf\_GetCurrentTime API from other partitions than its main function, e.g. by

The EthIf module shall apply appropriate mechanisms to allow calls of

void EthIf\_EnableEgressTimeStamp (

CtrlIdx Index of the addresses ETH controller.

BufIdx Index of the message buffer, where Application expects egress time

Activates egress time stamping on a dedicated message object. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the

parameter: EthIfGlobalTimeSupport.⌋()

**8.3.18 EthIf\_EnableEgressTimeStamp**

*Name* EthIf\_EnableEgressTimeStamp

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx

stamping

[SWS\_EthIf\_00473] ⌈

**[SWS\_EthIf\_00160]**⌈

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

development error ETHIF\_E\_UNINIT.⌋()

*(in)*

*[hex]* 0x23

<span id="page-52-0"></span>providing an EthIf satellite.⌋()

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

54 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthIf\_GetEgressTimeStamp (

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the address ETH controller.

egress time stamping

E\_OK: success

called within the TxConfirmation() function.

*Description* Reads back the egress time stamp on a dedicated message object. It must be

BufIdx Index of the message buffer, where the Upper Layer expects

timeQualPtr quality of HW time stamp, e.g. based on current drift

E\_NOT\_OK: failed to read time stamp.

[SWS\_EthIf\_00162] ⌈

[SWS\_EthIf\_00164] ⌈

**[SWS\_EthIf\_00166]**⌈

*Service ID [hex]* 0x24

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00167] ⌈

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

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

<span id="page-53-0"></span>parameter: EthIfGlobalTimeSupport.⌋()

**8.3.19 EthIf\_GetEgressTimeStamp**

)

*Service Name* EthIf\_GetEgressTimeStamp

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

timeStampPtr current time stamp

55 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Reads back the ingress time stamp on a dedicated message object. It must be

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthIf\_GetIngressTimeStamp (

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the addresses ETH controller.

ingress time stamping

E\_OK: success

timeStampPtr current time stamp

called within the RxIndication() function.

DataPtr Pointer to the message buffer, where Application expects

timeQualPtr quality of HW time stamp, e.g. based on current drift

E\_NOT\_OK: failed to read time stamp.

const Eth\_DataType\* DataPtr,

raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

[SWS\_EthIf\_00168] ⌈

[SWS\_EthIf\_00169] ⌈

[SWS\_EthIf\_00170] ⌈

**[SWS\_EthIf\_00172]**⌈

*Service ID [hex]* 0x25

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

Type

*Parameters (in)*

*Parameters* 

*Parameters* 

*(out)*

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

<span id="page-54-0"></span>parameter: EthIfGlobalTimeSupport.⌋()

**8.3.20 EthIf\_GetIngressTimeStamp**

)

*Service Name* EthIf\_GetIngressTimeStamp

uint8 CtrlIdx,

56 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

E\_OK: success

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If the check fails, the function

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthIf\_SwitchPortGroupRequestMode ( EthIf\_SwitchPortGroupIdxType PortGroupIdx,

Idx Index of the port group within the context of the Ethernet Interface

port group and request for a wake-up on the network

E\_NOT\_OK: port group mode could not be changed

ETH\_MODE\_DOWN: disable the Ethernet switch port group ETH\_MODE\_ACTIVE: enable the Ethernet switch port group ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the

shall raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

[SWS\_EthIf\_00173] ⌈

[SWS\_EthIf\_00174] ⌈

[SWS\_EthIf\_00175] ⌈

[SWS\_EthIf\_00176] ⌈

**[SWS\_EthIf\_91102]**⌈

*[hex]* 0x06

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

PortGroup

PortMode

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*(in)*

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-55-0"></span>parameter: EthIfGlobalTimeSupport.⌋()

**8.3.21 EthIf\_SwitchPortGroupRequestMode**

*Service Name* EthIf\_SwitchPortGroupRequestMode

Eth\_ModeType PortMode

Request a mode for the EthIfSwtPortGroup. The call shall be forwarded to EthSwt by calling EthSwt\_SetSwitchPortMode for all EthSwtPorts referenced by the port

If EthIf\_SwitchPortGroupRequestMode is called with ETH\_MODE\_DOWN EthIf shall

EthIf\_SwitchPortGroup if the mode ETH\_MODE\_DOWN has been requested for all

If the timer to switch off ports (see SWS\_EthIf\_00270) elapses for a port, EthIf shall call the following functions in the given order for the corresponding EthSwtPort: 1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

EthIfSwitchPortGroups are only disabled if all prior activation request have been

Rationale: Delaying to switch off EthSwtPorts by EthIfSwitchOffPortTimedelay is needed to ensure a simultaneous switch-off of the Ethernet switch port and the

2. If the Ethernet hardware of the connected communication partner is an

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

parameter PortGroupIdx addresses a port group not referenced by any

1. If the Ethernet hardware of the connected communication partner is an PHY, then the EthIfSwitchOffPortTimedelay cover the time which is needed until the PHY of the connected communication partner will be switched off, due to the

Ethernet switch, then both EthSwtPorts should be switched off in the same

start a timer with EthIfSwitchOffPortTimedelay for all ports of the respective

EthIfSwitchPortGroups referencing the port and the current mode is

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

Note: The implementation has to ensure that EthSwtPorts within

withdrawn. This could be realized e.g. by a counter mechanism.

point in time to avoid link down recognition.

Ethernet hardware (PHY or another Ethernet switch) of the connected

57 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check that the provided

*Description*

⌋()

⌋()

*Available via* EthIf.h

[SWS\_EthIf\_00270]⌈

ETH\_MODE\_ACTIVE.⌋()

[SWS\_EthIf\_00271]⌈

communication partner:

NM handling.

development error ETHIF\_E\_UNINIT.⌋()

[SWS\_EthIf\_00273]⌈

[SWS\_EthIf\_00274]⌈

group.

58 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIfController. If the check fails, the function shall raise the development error

Std\_ReturnType EthIf\_StartAllPorts (

*Return value* Std\_ReturnType E\_OK: Request was accepted

*Description* Request to set all configured and affected EthSwtPorts to ETH\_MODE\_

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_SetSwitchMgmtInfo (

EthSwt\_MgmtInfoType\* MgmtInfoPtr

E\_NOT\_OK: Request was rejected

Rationale: Avoid that a EthIfSwitchPortGroup which shall be controlled by

ETHIF\_E\_INV\_PORT\_GROUP\_IDX.⌋()

**8.3.22 EthIf\_StartAllPorts**

*Service Name* EthIf\_StartAllPorts

)

**[SWS\_EthIf\_91103]**⌈

*Service ID [hex]* 0x07

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00277]⌈

**[SWS\_EthIf\_91003]**⌈

*Syntax*

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

⌋()

<span id="page-57-0"></span>EthIfController is incidentally called by BswM

void

ACTIVE

<span id="page-57-1"></span>development error ETHIF\_E\_UNINIT.⌋()

**8.3.23 EthIf\_SetSwitchMgmtInfo**

*Service Name* EthIf\_SetSwitchMgmtInfo

)

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

59 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

CtrlIdx Index of an Ethernet Interface controller

MgmtInfoPtr Pointer to the management information

Provides additional management information along to an Ethernet frame that requires special treatment within the Switch. It has to be called between EthIf\_

E\_NOT\_OK: Setting of management infos failed

BufIdx Ethernet Tx Buffer index

*Return value* Std\_ReturnType E\_OK: Management infos successfully set

ProvideTxBuffer() and EthIf\_Transmit() of the related frame.

The function shall be pre compile time configurable ON/OFF by the configuration

If development error detection is enabled: the function shall check that the service

If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00279]⌈

[SWS\_EthIf\_00280]⌈

[SWS\_EthIf\_00281]⌈

CtrlIdx for being valid.

[SWS\_EthIf\_00282]⌈

BufIdx for being valid.

ETHIF\_E\_INV\_PARAM.⌋()

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

EthIf\_Init() was previously called.

parameter: EthIfSwitchManagementSupport.⌋()

⌋(SRS\_Eth\_00125)

*(in)*

*[hex]* 0x38

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

60 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_GetTxMgmtObject (

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

If development error detection is enabled: the function shall check the parameter

Std\_ReturnType EthIf\_GetRxMgmtObject (

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

CtrlIdx Index of an Ethernet Interface controller

E\_NOT\_OK: management object could not be obtained

If the check fails, the function shall raise the development error

uint8 CtrlIdx,

Eth\_DataType\* DataPtr,

DataPtr Ethernet data pointer

*Description* Request the MgmtObject of the (in this context) unique DataPtr.

*Parameters (out)* \*\*MgmtObjectPtr MgmtObjectPtr Pointer to the management object

[SWS\_EthIf\_00283]⌈

**[SWS\_EthIf\_91105]**⌈

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Available via* EthIf.h

**[SWS\_EthIf\_91106]**⌈

*Service ID [hex]* 0x48

**8.3.25 EthIf\_GetTxMgmtObject**

*Service Name* EthIf\_GetTxMgmtObject

)

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

*Parameters (in)*

<span id="page-59-1"></span>⌋()

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

MgmtInfoPtr for being valid.

ETHIF\_E\_PARAM\_POINTER.⌋()

<span id="page-59-0"></span>**8.3.24 EthIf\_GetRxMgmtObject**

*Service Name* EthIf\_GetRxMgmtObject

)

*Return value* Std\_ReturnType E\_OK: success

E\_NOT\_OK: management object could not be obtained

61 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Activates egress time stamping on a dedicated message object, addressed by

CtrlIdx Index of an Ethernet Interface controller

Std\_ReturnType EthIf\_SwitchEnableTimeStamping (

CtrlIdx Index of the Ethernet controller within the context of the

BufIdx Index of the message buffer, where Application expects egress

E\_OK: Time stamping on egress successfully enabled E\_NOT\_OK: Enabling of time stamping on egress has been

BufIdx Ethernet Rx Buffer index

*Parameters (out)* \*\*MgmtObjectPtr Pointer to the management object

*Description* Request the MgmtObject of the (in this context) unique BufIdx.

*Return value* Std\_ReturnType E\_OK: success

**8.3.26 EthIf\_SwitchEnableTimeStamping**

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

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* EthIf.h

**[SWS\_EthIf\_91007]**⌈

*Service ID [hex]* 0x39

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

Type

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)*

<span id="page-60-0"></span>⌋()

*Syntax*

62 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

⌋(SRS\_Eth\_00125)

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

<span id="page-61-0"></span>ETHIF\_E\_INV\_PARAM.⌋()

**8.3.27 EthIf\_VerifyConfig**

**[SWS\_EthIf\_91012]**⌈

ETHIF\_E\_INV\_PARAM.⌋()

ETHIF\_E\_INV\_PARAM.⌋()

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

parameter: EthIfGlobalTimeSupport.⌋()

Eth\_Init() was previously called.

If EthIf\_SwitchEnableTimeStamping is called, the EthIf shall call EthSwt\_PortEnableTimeStamp for every port in the group.⌋()

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

The function shall be pre compile time configurable ON/OFF by the configuration

If development error detection is enabled: the function shall check that the service

If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

63 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_SetForwardingMode (

*Service Name* EthIf\_VerifyConfig

)

Std\_ReturnType EthIf\_VerifyConfig (

*(in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*(out)* Result Result of verification, TRUE: configureation verified ok, FALSE: configuraton values found corrupted

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋(SRS\_BSW\_00101)(SRS\_BSW\_00369)

The function shall be compile time configurable On/Off by the configuration

E\_OK: Configuration verificaton succeeded,

Forwarded to EthSwt\_VerifyConfig. EthSwt\_VerifyConfig verifies the Switch Configuration depending on the HW-Architecture, HW-capability and the intended

E\_NOT\_OK: Configuration verification not succeeded.

uint8 SwitchIdx, boolean\* Result

accuracy of this verification.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*[hex]* 0x40

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00304]⌈

[SWS\_EthIf\_00305]⌈

**[SWS\_EthIf\_91013]**⌈

*Syntax*

parameter: EthIfVerifyConfigApi.⌋()

<span id="page-62-0"></span>**8.3.28 EthIf\_SetForwardingMode**

*Service Name* EthIf\_SetForwardingMode

)

uint8 SwitchIdx, boolean mode

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_OK: stopping of frame forwarding succeeded,

E\_NOT\_OK: stopping of frame forwarding not succeeded.

mode True Forwarding enabled, False Forwarding disabled

Driver

*Description* Verifies the Switch Configuration. If Configuration is not valid, Switch is

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋(SRS\_BSW\_00101)(SRS\_BSW\_00369)

The function shall be compile time configurable On/Off by the configuration

64 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Std\_ReturnType EthIf\_GetTrcvSignalQuality (

EthIf\_SignalQualityResultType\* ResultPtr

*Service ID [hex]* 0x41

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00306]⌈

[SWS\_EthIf\_00307]⌈

**[SWS\_EthIf\_91056]**⌈

*Service ID [hex]* 0x18

*Sync/Async* Synchronous

*Syntax*

*Return value* Std\_Return-

Type

parameter: EthIfSetForwardingModeApi.⌋()

*Service Name* EthIf\_GetTrcvSignalQuality

)

uint8 TrcvIdx,

<span id="page-63-0"></span>**8.3.29 EthIf\_GetTrcvSignalQuality**

reconfigured.

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

65 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIf\_SignalQualityResultType\* ResultPtr

Std\_ReturnType EthIf\_GetSwitchPortSignalQuality (

Interface

be stored.

*Description* Retrieves the signal quality of the link of the given Ethernet transceiver

The function EthIf\_GetTrcvSignalQuality shall forward the call to function

EthTrcv\_GetPhySignalQuality of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Parameters (out)* ResultPtr Pointer to the memory where the signal quality in percent shall

E\_OK: The signal quality retrieved successfully

E\_NOT\_OK: The signal quality not retrieved successfully

*Parameters* 

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00391]⌈

[SWS\_EthIf\_00392] ⌈

[SWS\_EthIf\_00393]⌈

[SWS\_EthIf\_00394]⌈

**[SWS\_EthIf\_91058]**⌈

*Syntax*

(TrcvIdx).⌋()

Type

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

<span id="page-64-0"></span>error ETHIF\_E\_PARAM\_POINTER.⌋()

)

**8.3.30 EthIf\_GetSwitchPortSignalQuality**

*Service Name* EthIf\_GetSwitchPortSignalQuality

uint8 SwitchIdx, uint8 SwitchPortIdx,

66 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Reentrancy* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes.

*(out)* ResultPtr Pointer to the memory where the signal quality in percent shall

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

E\_OK: The signal quality retrieved successfully

E\_NOT\_OK: The signal quality not retrieved successfully

SwitchPortIdx Index of the Ethernet switch port within the context of the

Non reentrant for the same SwitchPortIdx.

Interface

be stored.

*Description* Retrieves the signal quality of the link of the given Ethernet switch port

The function EthIf\_GetSwitchPortSignalQuality shall forward the call to function EthSwt\_GetPortSignalQuality of the corresponding Ethernet Switch Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

development error ETHIF\_E\_INV\_PORT\_IDX otherwise (if DET is disabled) return

SwitchPortIdx for being valid. If the check fails, the function shall raise the

EthIf\_Init was previously called. If the check fails, the function shall raise the

Ethernet Interface

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00395]⌈

[SWS\_EthIf\_00396]⌈

[SWS\_EthIf\_00397]⌈

[SWS\_EthIf\_00495] ⌈

[SWS\_EthIf\_00399]⌈

E\_NOT\_OK.⌋()

(SwitchIdx).⌋()

Type

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_SWT\_IDX.⌋()

*[hex]* 0x1a

*Sync/Async* Synchronous

67 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development

Std\_ReturnType EthIf\_ClearTrcvSignalQuality (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Description* Clear the stored signal quality of the link of the given Ethernet transceiver

The function EthIf\_ClearTrcvSignalQuality shall clear the stored signal quality values

(see EthIf\_SignalQualityResultType) of the EthIfTransceiver given by TrcvIdx.⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development

EthIf\_Init was previously called. If the check fails, the function shall raise the

E\_OK: The signal quality cleared successfully

E\_NOT\_OK: The signal quality cleared not successfully

<span id="page-66-0"></span>error ETHIF\_E\_PARAM\_POINTER.⌋()

**8.3.31 EthIf\_ClearTrcvSignalQuality**

)

*Service Name* EthIf\_ClearTrcvSignalQuality

uint8 TrcvIdx

**[SWS\_EthIf\_91059]**⌈

*Service ID [hex]* 0x19

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00400]⌈

[SWS\_EthIf\_00401]⌈

[SWS\_EthIf\_00402]⌈

*Return value* Std\_Return-

Type

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

⌋()

68 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-67-0"></span>**8.3.32 EthIf\_ClearSwitchPortSignalQuality**

*Service Name* EthIf\_ClearSwitchPortSignalQuality

)

uint8 SwitchIdx, uint8 SwitchPortIdx

Std\_ReturnType EthIf\_ClearSwitchPortSignalQuality (

*Reentrancy* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes.

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

E\_OK: The signal quality cleared successfully

E\_NOT\_OK: The signal quality cleared not successfully

SwitchPortIdx Index of the Ethernet switch port within the context of the

Non reentrant for the same SwitchPortIdx.

Interface

Ethernet Interface

*Description* Clear the stored signal quality of the link of the given Ethernet switch port

The function EthIf\_ClearSwitchPortSignalQuality shall clear the stored signal quality values (see EthIf\_SignalQualityResultType) of the EthSwtPort given by SwitchIdx

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development

EthIf\_Init was previously called. If the check fails, the function shall raise the

**[SWS\_EthIf\_91060]**⌈

*[hex]* 0x1b

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00404]⌈

and SwitchPortIdx.⌋()

[SWS\_EthIf\_00405]⌈

[SWS\_EthIf\_00406]⌈

*Return value* Std\_Return-

Type

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_SWT\_IDX.⌋()

69 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter

development error ETHIF\_E\_INV\_PORT\_IDX otherwise (if DET is disabled) return

Std\_ReturnType EthIf\_SetPhyTestMode (

EthTrcv\_PhyTestModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

Mode Test mode to be activated

The function EthIf\_SetPhyTestMode shall forward the call to function

EthTrcv\_SetPhyTestMode of the corresponding Ethernet Transceiver Driver

EthIf\_Init was previously called. If the check fails, the function shall raise the

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted.

SwitchPortIdx for being valid. If the check fails, the function shall raise the

[SWS\_EthIf\_00496]⌈

**[SWS\_EthIf\_91016]**⌈

*Service ID [hex]* 0x17

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00324]⌈

(EthIfTransceiverIdx).⌋()

[SWS\_EthIf\_00325]⌈

*Return value* Std\_Return-

Type

*Description* Activates a given test mode.

development error ETHIF\_E\_UNINIT.⌋()

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

**8.3.33 EthIf\_SetPhyTestMode**

*Service Name* EthIf\_SetPhyTestMode

)

uint8 TrcvIdx,

<span id="page-68-0"></span>E\_NOT\_OK.⌋()

*Syntax*

70 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

Std\_ReturnType EthIf\_SetPhyLoopbackMode (

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted.

EthTrcv\_PhyLoopbackModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

The function EthIf\_SetPhyLoopbackMode shall forward the call to function

EthTrcv\_SetPhyLoopbackMode of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

Mode Loopback mode to be activated

[SWS\_EthIf\_00326]⌈

**[SWS\_EthIf\_91018]**⌈

*Service ID [hex]* 0x12

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00327]⌈

(EthIfTransceiverIdx).⌋()

[SWS\_EthIf\_00328]⌈

*Return value* Std\_Return-

Type

development error ETHIF\_E\_UNINIT.⌋()

*Description* Activates a given loopback mode.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

<span id="page-69-0"></span>**8.3.34 EthIf\_SetPhyLoopbackMode**

)

*Service Name* EthIf\_SetPhyLoopbackMode

uint8 TrcvIdx,

71 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

Std\_ReturnType EthIf\_SetPhyTxMode (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

Mode Transmission mode to be activated

Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

EthTrcv\_PhyTxModeType Mode

[SWS\_EthIf\_00329]⌈

*Syntax*

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

<span id="page-70-0"></span>**8.3.35 EthIf\_SetPhyTxMode**

**[SWS\_EthIf\_91061]**{DRAFT} ⌈

*Service ID [hex]* 0x13

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00388]⌈

(EthIfTransceiverIdx).⌋()

[SWS\_EthIf\_00389]⌈

*Return value* Std\_Return-

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Service Name* EthIf\_SetPhyTxMode (draft)

TrcvIdx

Type

development error ETHIF\_E\_UNINIT.⌋()

*Description* Activates a given transmission mode. **Tags:** atp.Status=draft

The function EthIf\_SetPhyTxMode shall forward the call to function

EthTrcv\_SetPhyTxMode of the corresponding Ethernet Transceiver Driver

)

uint8 TrcvIdx,

72 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

Std\_ReturnType EthIf\_GetCableDiagnosticsResult (

EthTrcv\_CableDiagResultType\* ResultPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

be stored

The function EthIf\_GetCableDiagnosticsResult shall forward the call to function EthTrcv\_GetCableDiagnosticsResult of the corresponding Ethernet Transceiver

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Description* Retrieves the cable diagnostics result of a given transceiver.

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

[SWS\_EthIf\_00390]⌈

**[SWS\_EthIf\_91014]**⌈

*Service ID [hex]* 0x14

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

[SWS\_EthIf\_00330]⌈

[SWS\_EthIf\_00331]⌈

[SWS\_EthIf\_00332]⌈

Driver (EthIfTransceiverIdx).⌋()

development error ETHIF\_E\_UNINIT.⌋()

Type

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

<span id="page-71-0"></span>**8.3.36 EthIf\_GetCableDiagnosticsResult**

)

*Service Name* EthIf\_GetCableDiagnosticsResult

uint8 TrcvIdx,

73 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Obtains the PHY identifier of the Ethernet Interface according to IEEE 802.3-2015

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development

Std\_ReturnType EthIf\_GetPhyIdentifier (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Identifier shall be stored.

shall be stored.

stored.

chapter 22.2.4.3.1 PHY Identifer.

Pointer to the memory where the Organizationally Unique

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

RevisionNrPtr Pointer to the memory where the Revision Number shall be

E\_OK: The request has been accepted

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

error ETHIF\_E\_PARAM\_POINTER.⌋()

<span id="page-72-0"></span>**8.3.37 EthIf\_GetPhyIdentifier**

*Service Name* EthIf\_GetPhyIdentifier

)

OrgUniqueId

Ptr

Type

uint8 TrcvIdx,

uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

[SWS\_EthIf\_00333]⌈

**[SWS\_EthIf\_91020]**⌈

*Service ID [hex]* 0x15

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00334]⌈

⌋(SRS\_Eth\_00117)

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

74 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The function EthIf\_GetPhyIdentifier shall forward the call to function

(EthIfTransceiverIdx).⌋()

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

error ETHIF\_E\_PARAM\_POINTER.⌋()

<span id="page-73-0"></span>**8.3.38 EthIf\_GetBufWRxParams**

)

*Service Name* EthIf\_GetBufWRxParams

development error ETHIF\_E\_PARAM\_POINTER.⌋()

development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 CtrlIdx,

uint32\* ParamValues, uint8 NumParams

[SWS\_EthIf\_00335]⌈

[SWS\_EthIf\_00336]⌈

[SWS\_EthIf\_00337]⌈

[SWS\_EthIf\_00338]⌈

[SWS\_EthIf\_00339]⌈

**[SWS\_EthIf\_91002]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x32

*Sync/Async* Synchronous

EthTrcv\_GetPhyIdentifier of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter OrgUniqueIdPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter ModelNrPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

RevisionNrPtr for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetBufWRxParams (

const WEth\_BufWRxParamIdType\* RxParamIds,

EthIf\_Init was previously called. If the check fails, the function shall raise the

CtrlIdx Index of the Ethernet controller within the context of the

E\_NOT\_OK: failed reading parameters

Read out values related to the receive direction of the transceiver for a received packet. For example, this could be RSSI or Channel belonging to one single

Ethernet Interface

RxParamIds IDs of the Parameters to read

The function EthIf\_GetBufWRxParams shall forward the call to function

WEth\_GetBufWRxParams of the respective Wireless Ethernet Controller Driver.⌋()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

RxParamIds for being valid. If the check fails, the function shall raise the

development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

NumParams Number of Parameters

*(out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

packet.

parameter: EthIfEnableWEthApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

75 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*Available via* EthIf.h

[SWS\_EthIf\_00341]⌈

[SWS\_EthIf\_00342]⌈

[SWS\_EthIf\_00343]⌈

[SWS\_EthIf\_00344]⌈

[SWS\_EthIf\_00345]⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

*(in)*

76 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

WEth\_GetBufWTxParams of the respective Wireless Ethernet Controller Driver.⌋()

The function EthIf\_GetBufWTxParams shall forward the call to function

If development error detection is enabled: the function shall check the parameter

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetBufWTxParams (

const WEth\_BufWTxParamIdType\* TxParamIds,

Ethernet Interface

TxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters that are requested

*Description* Read out values related to the transmit direction of the transceiver for a transmitted

CtrlIdx Index of the Ethernet controller within the context of the

E\_NOT\_OK: failed reading parameters

packet. For example, this could be transaction ID belonging to one single packet.

<span id="page-75-0"></span>Note: The function requires previous reception (EthIf\_RxIndication).

development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 CtrlIdx,

uint32\* ParamValues, uint8 NumParams

*(out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

[SWS\_EthIf\_00346]⌈

**[SWS\_EthIf\_91054]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* EthIf.h

[SWS\_EthIf\_00347]⌈

*(in)*

⌋()

*[hex]* 0x31

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.39 EthIf\_GetBufWTxParams**

)

*Service Name* EthIf\_GetBufWTxParams

77 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_SetBufWTxParams (

const WEth\_BufWTxParamIdType\* TxParamIds,

<span id="page-76-0"></span>Note: The function requires previous transmission (EthIf\_Transmit).

development error ETHIF\_E\_PARAM\_POINTER.⌋()

development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 CtrlIdx,

uint8 NumParams

Eth\_BufIdxType BufIdx,

const uint32\* ParamValues,

EthIf\_Init was previously called. If the check fails, the function shall raise the

[SWS\_EthIf\_00348]⌈

[SWS\_EthIf\_00349]⌈

[SWS\_EthIf\_00350]⌈

[SWS\_EthIf\_00351]⌈

[SWS\_EthIf\_00352]⌈

**[SWS\_EthIf\_91017]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x33

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.40 EthIf\_SetBufWTxParams**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* EthIf\_SetBufWTxParams

parameter: EthIfEnableWEthApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

CtrlIdx Index of the Ethernet controller within the context of the

TxParamIds IDs of the Parameter that are provided to the transmit radio

ParamValues Values of the Parameters that are provided to the transmit radio

NumParams Number of Parameters that are provided to the transmit radio

E\_NOT\_OK: failed setting parameter

Set values related to the transmit direction of the transceiver for a specific buffer (packet to be sent). For example, this can be the desired transmit power or the

Ethernet Interface

BufIdx Index of the buffer resource

78 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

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

[SWS\_EthIf\_00356]⌈

[SWS\_EthIf\_00357]⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

parameter: EthIfEnableWEthApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

*Return value* Std\_ReturnType E\_OK: success

channel belonging to one single packet.

The function EthIf\_SetBufWTxParams shall forward the call to function

WEth\_SetBufWTxParams of the respective Wireless Ethernet Controller Driver.⌋()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

*(in)*

79 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

E\_NOT\_OK: failed writing parameters

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-78-0"></span>Note: The function requires previous buffer request (EthIf\_ProvideTxBuffer).

Std\_ReturnType EthIf\_SetRadioParams (

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set

ParamValue Values of the Parameters to set

NumParams Number of Parameters to set

const uint32\* ParamValue,

const WEthTrcv\_SetRadioParamIdType\* ParamIds,

development error ETHIF\_E\_PARAM\_POINTER.⌋()

development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 TrcvId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

ETHIF\_E\_INV\_PARAM.⌋()

[SWS\_EthIf\_00358]⌈

[SWS\_EthIf\_00359]⌈

**8.3.41 EthIf\_SetRadioParams**

*Service Name* EthIf\_SetRadioParams

)

**[SWS\_EthIf\_91026]**⌈

*[hex]* 0x34

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

80 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Set values related to a transceiver's wireless radio. For example, this could be the

WEthTrcv\_SetRadioParams of the respective Wireless Ethernet Transceiver Driver.⌋

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_SetChanRxParams (

EthIf\_Init was previously called. If the check fails, the function shall raise the

selection of the radio settings (channel, ...).

The function EthIf\_SetRadioParams shall forward the call to function

*Available via* EthIf.h

[SWS\_EthIf\_00360]⌈

[SWS\_EthIf\_00361]⌈

[SWS\_EthIf\_00362]⌈

[SWS\_EthIf\_00363]⌈

[SWS\_EthIf\_00364]⌈

[SWS\_EthIf\_00365]⌈

**[SWS\_EthIf\_91034]**⌈

*Syntax*

parameter: EthIfEnableWEthApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

error ETHIF\_E\_PARAM\_POINTER.⌋()

**8.3.42 EthIf\_SetChanRxParams**

*Service Name* EthIf\_SetChanRxParams

<span id="page-79-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 TrcvId, uint8 RadioId,

⌋()

()

const WEthTrcv\_SetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

const uint32\* ParamValues,

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set

ParamValues Values of the Parameters to set

*Description* Set values related to the receive direction of a transceiver's wireless channel. For example, this could be a channel parameter like the frequency.

The function EthIf\_SetChanRxParams shall forward the call to function

by the configuration parameter: EthIfEnableWEthApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

WEthTrcv\_SetChanRxParams of the respective Wireless Ethernet Transceiver

The function EthIf\_SetChanRxParams shall be pre compile time configurable On/Off

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

NumParams Number of Parameters to set

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

)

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

Driver.⌋()

*[hex]* 0x35

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

81 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

82 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter RadioIdx for being valid. If the check fails, the function shall raise the development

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

development error ETHIF\_E\_PARAM\_POINTER.⌋()

<span id="page-81-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 TrcvId, uint8 RadioId,

uint8 NumParams

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

error ETHIF\_E\_INV\_PARAM.⌋()

**8.3.43 EthIf\_SetChanTxParams**

*Service Name* EthIf\_SetChanTxParams

)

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

E\_NOT\_OK: failed writing parameters

*Description* Set values related to the transmit direction of a transceiver's wireless channel. For

example, this could be the bitrate of a channel.

The function EthIf\_SetChanTxParams shall forward the call to function

WEthTrcv\_SetChanTxParams of the respective Wireless Ethernet Transceiver

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter RadioIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

83 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Parameters* 

⌋()

Driver.⌋()

*(out)* None

*Available via* EthIf.h

[SWS\_EthIf\_00373]⌈

[SWS\_EthIf\_00374]⌈

[SWS\_EthIf\_00375]⌈

[SWS\_EthIf\_00376]⌈

[SWS\_EthIf\_00377]⌈

[SWS\_EthIf\_00378]⌈

[SWS\_EthIf\_00379]⌈

parameter: EthIfEnableWEthApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

error ETHIF\_E\_INV\_PARAM.⌋()

*Return value* Std\_ReturnType E\_OK: success

84 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check the parameter

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType EthIf\_GetChanRxParams (

TrcvId Index of the transceiver

*(out)* ParamValues Values of the requested Parameters

The function EthIf\_GetChanRxParams shall forward the call to function

WEthTrcv\_GetChanRxParams of the respective Wireless Ethernet Transceiver

*Return value* Std\_ReturnType E\_OK: success

ParamIds IDs of the Parameters to read

NumParams Number of Parameters to read

*Description* Read values related to the receive direction of the transceiver. For example, this

const WEthTrcv\_GetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

<span id="page-83-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 TrcvId, uint8 RadioId,

uint32\* ParamValues, uint8 NumParams

**8.3.44 EthIf\_GetChanRxParams**

)

*Service Name* EthIf\_GetChanRxParams

**[SWS\_EthIf\_91050]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* EthIf.h

[SWS\_EthIf\_00380]⌈

[SWS\_EthIf\_00381]⌈

*(in)*

⌋()

Driver.⌋()

*[hex]* 0x37

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

85 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter RadioIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

BufReq\_ReturnType EthIf\_ProvideTxBuffer (

RxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

development error ETHIF\_E\_PARAM\_POINTER.⌋()

<span id="page-84-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 CtrlIdx,

uint8 Priority,

uint8\*\* BufPtr, uint16\* LenBytePtr

Eth\_FrameType FrameType,

Eth\_BufIdxType\* BufIdxPtr,

EthIf\_Init was previously called. If the check fails, the function shall raise the

parameter: EthIfEnableWEthApi.⌋()

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_INV\_TRCV\_IDX.⌋()

error ETHIF\_E\_INV\_PARAM.⌋()

[SWS\_EthIf\_00382]⌈

[SWS\_EthIf\_00383]⌈

[SWS\_EthIf\_00384]⌈

[SWS\_EthIf\_00385]⌈

[SWS\_EthIf\_00386]⌈

**[SWS\_EthIf\_00067]**⌈

*Service ID [hex]* 0x09

*Sync/Async* Synchronous

*Syntax*

**8.3.45 EthIf\_ProvideTxBuffer**

*Service Name* EthIf\_ProvideTxBuffer

)

CtrlIdx Index of the Ethernet controller within the context of the

Priority Priority value which shall be used for the 3-bit PCP field of

BUFREQ\_E\_NOT\_OK: development error detected

BUFREQ\_E\_OVFL: requested buffer too large

BufIdxPtr Index to the granted buffer resource. To be used for

BUFREQ\_E\_BUSY: all buffers in use

Ethernet Interface

FrameType Ethernet Frame Type (EtherType)

the VLAN tag

*(inout)* LenBytePtr in: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer

*Description* Provides access to a transmit buffer of the specified Ethernet controller.

- EthIf shall increment the input desired length by 4 bytes before calling the

- EthIf shall store the PCP (Priority parameter), CFI (always 0), VID (configured VLAN ID) and value of the FrameType parameter at the beginning of the buffer

- EthIf shall increment the BufPtr by 4 bytes when returning the granted buffer

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for the given EthIfController, then the function EthIf\_ProvideTxBuffer shall forward the call to the respective Ethernet Controller Driver. Otherwise the function shall reject the request for a

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

If CtrlIdx refers to an EthIfCtrl where no EthIfVlanID is configured, the

- EthIf shall decrement the output granted length by 4 bytes⌋()

If the latest accepted controller mode is equal to ETH\_MODE\_ACTIVE or

parameters FrameType and Priority are not used.⌋()

received from Eth\_ProvideTxBuffer).

transmission buffer and return with E\_NOT\_OK. ⌋()

development error ETHIF\_E\_UNINIT.⌋()

subsequent requests

BUFREQ\_OK: success

86 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters (out)*

*Return value* BufReq\_Return-

*Available via* EthIf.h

[SWS\_EthIf\_00146] ⌈

[SWS\_EthIf\_00147] ⌈

[SWS\_EthIf\_00068] ⌈

[SWS\_EthIf\_00069] ⌈

Ethernet Driver module

If VLAN is used

⌋()

Type

87 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the development

[SWS\_EthIf\_00070] ⌈

[SWS\_EthIf\_00071] ⌈

[SWS\_EthIf\_00072] ⌈

[SWS\_EthIf\_00073] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

error ETHIF\_E\_PARAM\_POINTER.⌋()

error ETHIF\_E\_PARAM\_POINTER.⌋()

ETHIF\_E\_PARAM\_POINTER.⌋()

88 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for the given EthIfController,

<span id="page-87-0"></span>**8.3.46 EthIf\_Transmit**

**[SWS\_EthIf\_00075]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

⌋()

Eth\_Transmit instead.⌋()

[SWS\_EthIf\_00076] ⌈

*(inout)* None

*Parameters (out)* None

*Available via* EthIf.h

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

[SWS\_EthIf\_00250] ⌈ If CtrlIdx refers to an EthIfCtrl where an EthIfVlanID is configured, the parameters FrameType is not used, and 0x8100 is provided to

If the latest accepted controller mode is equal to ETH\_MODE\_ACTIVE or

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

uint8 CtrlIdx,

uint16 LenByte,

89 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

then the function EthIf\_Transmit shall forward the call to the respective Ethernet Controller Driver. Otherwise the function shall reject the request for a transmission

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

void EthIf\_GetVersionInfo (

*Parameters (out)* VersionInfoPtr Version information of this module

*Description* Returns the version information of this module

Std\_VersionInfoType\* VersionInfoPtr

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-88-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

)

*Service Name* EthIf\_GetVersionInfo

EthIf\_Init was previously called. If the check fails, the function shall raise the

and return with E\_NOT\_OK.⌋()

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

ETHIF\_E\_INV\_PARAM.⌋()

**8.3.47 EthIf\_GetVersionInfo**

*Service ID [hex]* 0x0b

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* EthIf.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

development error ETHIF\_E\_UNINIT.⌋()

[SWS\_EthIf\_00077] ⌈

[SWS\_EthIf\_00078] ⌈

[SWS\_EthIf\_00079] ⌈

[SWS\_EthIf\_00080] ⌈

**[SWS\_EthIf\_00082]**⌈

*Syntax*

⌋()

90 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

[SWS\_EthIf\_00415]⌈ The function EthIf\_GetSwitchPortMode shall forward the call to function EthSwt\_GetSwitchPortMode of the corresponding Ethernet Switch Driver

[SWS\_EthIf\_00127] ⌈ If development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function

Std\_ReturnType EthIf\_GetSwitchPortMode (

Idx Index of the port at the addressed switch

or ETHSWT\_STATE\_INIT.

E\_OK: success

*Syntax* Std\_ReturnType EthIf\_GetTransceiverMode (

*Description* Obtains the mode of the indexed switch port

the given Ethernet switch is enabled

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

ETH\_MODE\_DOWN: The Ethernet switch port of the given Ethernet switch is disabled ETH\_MODE\_ACTIVE: The Ethernet switch port of

E\_NOT\_OK: The mode of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_UNINIT

<span id="page-89-0"></span>shall raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

**8.3.48 EthIf\_GetSwitchPortMode**

*Service Name* EthIf\_GetSwitchPortMode

*Sync/Async* Synchronous /Asynchronous

SwitchPort

PortMode Ptr

Std\_- Return-Type

**8.3.49 EthIf\_GetTransceiverMode**

*Service Name* EthIf\_GetTransceiverMode

)

*Reentrancy* Non Reentrant

uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType\* PortModePtr

**[SWS\_EthIf\_91107]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)*

⌋()

*(inout)* None

*Available via* EthIf.h

<span id="page-89-1"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91108]**⌈

*(in)*

*[hex]* 0x49

91 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

uint8 TrcvIdx,

)

*Service ID [hex]* 0x4a

*(inout)* None

*Return value* Std\_Return-

<span id="page-90-0"></span>Driver (EthIfTransceiverIdx).⌋()

)

*Reentrancy* Non Reentrant

**8.3.50 EthIf\_SwitchPortGetLinkState**

*Service Name* EthIf\_SwitchPortGetLinkState

*Sync/Async* Synchronous /Asynchronous

SwitchPort

uint8 SwitchIdx, uint8 SwitchPortIdx,

*Available via* EthIf.h

**[SWS\_EthIf\_91109]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x4b

Type

*Description* Obtains the state of the indexed transceiver

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Eth\_ModeType\* TrcvModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*(out)* TrcvModePtr ETH\_MODE\_DOWN: the transceiver is disabled ETH\_MODE\_ ACTIVE: the transceiver is enable

[SWS\_EthIf\_00417]⌈ The function EthIf\_GetTransceiverMode shall forward the call to function EthTrcv\_GetTransceiverMode of the corresponding Ethernet Transceiver

Std\_ReturnType EthIf\_SwitchPortGetLinkState (

EthTrcv\_LinkStateType\* LinkStatePtr

Idx Index of the port at the addressed switch

E\_NOT\_OK: transceiver could not be initialized

E\_OK: success

ETHTRCV\_LINK\_STATE\_DOWN: Switch port is disconnected ETHTRCV\_LINK\_STATE\_ACTIVE: Switch port is connected

E\_NOT\_OK: Link state of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_UNINIT

92 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

[SWS\_EthIf\_00421]⌈ The function EthIf\_TransceiverGetLinkState shall forward the call to function EthTrcv\_GetLinkState of the corresponding Ethernet Transceiver

*Parameters* 

*Return value*

*Available via* EthIf.h

<span id="page-91-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91110]**⌈

*[hex]* 0x4c

*(inout)* None

*Return value* Std\_-

*Available via* EthIf.h

Driver (EthIfTransceiverIdx).⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

LinkState Ptr

ReturnType

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

LinkState Ptr

**8.3.51 EthIf\_TransceiverGetLinkState**

*Service Name* EthIf\_TransceiverGetLinkState

)

uint8 TrcvIdx,

E\_OK: success

*Description* Obtains the link state of the indexed switch port

or ETHSWT\_STATE\_INIT.

[SWS\_EthIf\_00419]⌈ The function EthIf\_SwitchPortGetLinkState shall forward the call

Std\_ReturnType EthIf\_TransceiverGetLinkState (

EthTrcv\_LinkStateType\* LinkStatePtr

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Obtains the link state of the indexed transceiver

ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

to function EthSwt\_GetLinkState of the corresponding Ethernet Switch Driver

Std\_- Return-Type

*(out)*

⌋()

93 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_TransceiverGetBaudRate (

EthTrcv\_BaudRateType\* BaudRatePtr

<span id="page-92-0"></span>**8.3.52 EthIf\_SwitchPortGetBaudRate**

*Name* EthIf\_SwitchPortGetBaudRate

*Sync/Async* Synchronous /Asynchronous

Switch

Baud RatePtr

Std\_- Return-Type

**8.3.53 EthIf\_TransceiverGetBaudRate**

*Name* EthIf\_TransceiverGetBaudRate

uint8 TrcvIdx,

)

*Reentrancy* Non Reentrant

uint8 SwitchIdx, uint8 SwitchPortIdx,

Std\_ReturnType EthIf\_SwitchPortGetBaudRate (

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection ETHTRCV\_ BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_ RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_

E\_NOT\_OK: Baud rate of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_UNINIT or ETHSWT\_

EthTrcv\_BaudRateType\* BaudRatePtr

PortIdx Index of the port at the addressed switch

E\_OK: success

STATE\_INIT.

*Description* Obtains the baud rate of the indexed switch port

RATE\_2500MBIT: 2500MBit connection

[SWS\_EthIf\_00423]⌈ The function EthIf\_SwitchPortGetBaudRate shall forward the call to function EthSwt\_GetBaudRate of the corresponding Ethernet Switch Driver

**[SWS\_EthIf\_91111]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Available via* EthIf.h

<span id="page-92-1"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91112]**⌈

*Service* 

*Syntax*

*(out)*

⌋()

*(inout)* None

*(in)*

*[hex]* 0x4d

94 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver

RATE\_2500MBIT: 2500MBit connection

[SWS\_EthIf\_00426]⌈ The function EthIf\_TransceiverGetBaudRate shall forward the call to function EthTrcv\_GetBaudRate of the corresponding Ethernet Transceiver

Std\_ReturnType EthIf\_SwitchPortGetDuplexMode (

EthTrcv\_DuplexModeType\* DuplexModePtr

Idx Index of the port at the addressed switch

E\_NOT\_OK: transceiver could not be initialized

ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection ETHTRCV\_ BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_ RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Baud RatePtr

Std\_- Return-Type

<span id="page-93-0"></span>Driver (EthIfTransceiverIdx).⌋()

)

*Reentrancy* Non Reentrant

*Sync/Async* Synchronous /Asynchronous

SwitchPort

**8.3.54 EthIf\_SwitchPortGetDuplexMode**

*Service Name* EthIf\_SwitchPortGetDuplexMode

uint8 SwitchIdx, uint8 SwitchPortIdx,

Driver

E\_OK: success

*Description* Obtains the baud rate of the indexed transceiver

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Available via* EthIf.h

**[SWS\_EthIf\_91113]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x4f

*(out)*

⌋()

*(inout)* None

*[hex]* 0x4e

ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections ETHTRCV\_DUPLEXMODE\_FULL: full duplex connection

E\_NOT\_OK: duplex mode of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_UNINIT

95 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

E\_NOT\_OK: transceiver could not be initialized

*Parameters* 

*Parameters* 

*Return value*

*(out)*

⌋()

*(inout)* None

*Available via* EthIf.h

<span id="page-94-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91114]**⌈

*[hex]* 0x50

*(inout)* None

*Return value* Std\_-

*Available via* EthIf.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Duplex ModePtr

ReturnType

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

Duplex ModePtr

Std\_- Return-Type

**8.3.55 EthIf\_TransceiverGetDuplexMode**

*Service Name* EthIf\_TransceiverGetDuplexMode

)

uint8 TrcvIdx,

E\_OK: success

*Description* Obtains the duplex mode of the indexed switch port

or ETHSWT\_STATE\_INIT.

[SWS\_EthIf\_00428]⌈ The function EthIf\_SwitchPortGetDuplexMode shall forward the call to function EthSwt\_GetDuplexMode of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_TransceiverGetDuplexMode (

EthTrcv\_DuplexModeType\* DuplexModePtr

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Obtains the duplex mode of the indexed transceiver

96 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_SwitchPortGetRxStats (

[SWS\_EthIf\_00430]⌈ The function EthIf\_TransceiverGetDuplexMode shall forward

Std\_ReturnType EthIf\_SwitchPortGetCounterValues (

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: counter values read failure

the call to function EthTrcv\_GetDuplexMode of the corresponding Ethernet

<span id="page-95-0"></span>Transceiver Driver (EthIfTransceiverIdx).⌋()

**8.3.56 EthIf\_SwitchPortGetCounterValues**

*Service Name* EthIf\_SwitchPortGetCounterValues

*Return value* Std\_ReturnType E\_OK: success

)

uint8 SwitchIdx, uint8 SwitchPortIdx,

Eth\_CounterType\* CounterPtr

Driver

SwitchPortIdx Index of the port at the addressed switch

*(out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and

*Description* Reads a list with drop counter values of the corresponding port of the switch. The meaning of these values is described at Eth\_CounterType.

[SWS\_EthIf\_00432]⌈ The function EthIf\_SwitchPortGetCounterValues shall forward the call to function EthSwt\_GetCounterValues of the corresponding Ethernet Switch

RFC 2233.

**[SWS\_EthIf\_91115]**⌈

*[hex]* 0x51

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* EthIf.h

<span id="page-95-1"></span>Driver (EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91116]**⌈

*Syntax*

**8.3.57 EthIf\_SwitchPortGetRxStats**

*Service Name* EthIf\_SwitchPortGetRxStats

uint8 SwitchIdx, uint8 SwitchPortIdx,

*(in)*

⌋()

97 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

SwitchPortIdx Index of the port at the addressed switch

Eth\_RxStatsType\* RxStatsPtr

Idx Index of the port at the addressed switch

*(out)* RxStatsPtr List of values according to IETF RFC 2819 (Remote Network

*Description* Returns a list of statistic counters defined with Eth\_RxTatsType. The majority of

[SWS\_EthIf\_00434]⌈ The function EthIf\_SwitchPortGetRxStats shall forward the call

Std\_ReturnType EthIf\_SwitchPortGetTxStats (

these Counters are derived from the IETF RFC2819.

to function EthSwt\_GetRxStats of the corresponding Ethernet Switch Driver

Eth\_TxStatsType\* TxStatsPtr

E\_OK: success

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

)

*Reentrancy* Non Reentrant

*Sync/Async* Synchronous /Asynchronous

SwitchPort

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

<span id="page-96-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91117]**⌈

*Service ID [hex]* 0x53

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

Type

**8.3.58 EthIf\_SwitchPortGetTxStats**

*Service Name* EthIf\_SwitchPortGetTxStats

)

uint8 SwitchIdx, uint8 SwitchPortIdx,

SwitchIdx --

*[hex]* 0x52

E\_NOTOK: Tx-statistics could not be obtained

98 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

[SWS\_EthIf\_00438]⌈ The function EthIf\_SwitchPortGetTxErrorCounterValues shall forward the call to function EthSwt\_GetTxErrorCounterValues of the corresponding

*Parameters (out)* TxStatsPtr List of values to read statistic values for transmission.

[SWS\_EthIf\_00436]⌈ The function EthIf\_SwitchPortGetTxStats shall forward the call

Eth\_TxErrorCounterValuesType\* TxStatsPtr

SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* TxStatsPtr List of values to read statistic error counter values for transmission.

E\_OK: success,

*Description* List of values to read statistic error counter values for transmission from.

Std\_ReturnType EthIf\_SwitchPortGetTxErrorCounterValues (

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOTOK: Tx-statistics could not be obtained

to function EthSwt\_GetTxStats of the corresponding Ethernet Switch Driver

*Return value* Std\_ReturnType E\_OK: success

**8.3.59 EthIf\_SwitchPortGetTxErrorCounterValues**

*Service Name* EthIf\_SwitchPortGetTxErrorCounterValues

)

uint8 SwitchIdx, uint8 SwitchPortIdx,

Drive

*Available via* EthIf.h

<span id="page-97-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91118]**⌈

*Service ID [hex]* 0x54

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

Type

Ethernet Switch Driver (EthIfSwitchIdx).⌋()

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

⌋()

*Description* List of values to read statistic values for transmission.

99 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_GetSwitchPortIdentifier (

<span id="page-98-0"></span>**8.3.60 EthIf\_SwitchPortGetMacLearningMode**

*Name* EthIf\_SwitchPortGetMacLearningMode

uint8 SwitchIdx, uint8 SwitchPortIdx,

Std\_ReturnType EthIf\_SwitchPortGetMacLearningMode (

SwitchIdx Index of the switch within the context of the Ethernet Switch

shall be learned in software or hardware.

Returns the MAC learning mode, i.e. 1.) HW learning enabled, 2.) Hardware learning disabled, 3.) Software learning enabled. Note: This feature is hardware dependent,

i.e. the switch hardware needs to support the different learning modes

[SWS\_EthIf\_00440]⌈ The function EthIf\_SwitchPortGetMacLearningMode shall forward the call to function EthSwt\_GetMacLearningMode of the corresponding

Defines whether MAC addresses shall be learned and if they

E\_NOT\_OK: configuration could be persistently reset

EthSwt\_MacLearningType\* MacLearningModePtr

SwitchPortIdx Index of the port at the addressed switch

Driver

**[SWS\_EthIf\_91119]**⌈

)

*Reentrancy* Non Reentrant

*Sync/Async* Synchronous /Asynchronous

MacLearning ModePtr

*Return value* Std\_ReturnType E\_OK: success

<span id="page-98-1"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.61 EthIf\_GetSwitchPortIdentifier**

*Service Name* EthIf\_GetSwitchPortIdentifier

uint8 SwitchIdx, uint8 SwitchPortIdx, uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*Available via* EthIf.h

**[SWS\_EthIf\_91120]**⌈

*Syntax*

*(in)*

*(out)*

⌋()

*[hex]* 0x55

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

Ptr Pointer to the memory where the Revision Number shall be stored.

Pointer to the memory where the Organizationally Unique Identifier

E\_OK: organizationally unique identifier of the Ethernet transceiver

E\_NOT\_OK: organizationally unique identifier of the Ethernet transceiver could not be obtained (i.e. OUI is not available).

Idx Index of the port at the addressed switch

(OUI) shall be stored.

shall be stored.

could be read.

*Description* This function retrieves the OUI (24 bit) of the indexed Ethernet switch port.

[SWS\_EthIf\_00442]⌈ The function EthIf\_GetSwitchPortIdentifier shall forward the call to function EthSwt\_GetPortIdentifier of the corresponding Ethernet Switch Driver

100 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_GetSwitchIdentifier (

)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

<span id="page-99-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91121]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x57

*(in)*

*[hex]* 0x56

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

SwitchPort

OrgUnique IdPtr

RevisionNr

Type

**8.3.62 EthIf\_GetSwitchIdentifier**

*Name* EthIf\_GetSwitchIdentifier

)

*Sync/Async* Synchronous

uint8 SwitchIdx,

uint32\* OrgUniqueIdPtr

101 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*(in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

shall be stored.

most significant bits of the OUI shall be set to 0xFFxxxxxx.

[SWS\_EthIf\_00444]⌈ The function EthIf\_GetSwitchIdentifier shall forward the call to function EthSwt\_GetSwitchIdentifier of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_WritePortMirrorConfiguration (

const EthSwt\_PortMirrorCfgType\* PortMirrorConfigurationPtr

Index of the switch within the context of the Ethernet Switch Driver, where the Ethernet switch port is located, that has to be

be read.

Pointer to the memory where the Organizationally Unique Identifier

E\_OK: organizationally unique identifier of the Ethernet switch could

E\_NOT\_OK: organizationally unique identifier of the Ethernet switch could not be read (i.e. no OUI is available for this Ethernet switch)

Obtain the Organizationally Unique Identifier that is given by the IEEE of the indexed Ethernet switch. This function shall provide the OUI of Ethernet switch. The OUI has a size of 24 bit. If a ethernet switch can provide the OUI the 8 most significant bits of the OUI shall be set to 0x00xxxxxx. If a Ethernet switch can not provide the OUI the 8

*Reentrancy* Non Reentrant

OrgUniqueId

**8.3.63 EthIf\_WritePortMirrorConfiguration**

*Name* EthIf\_WritePortMirrorConfiguration

MirroredSwitch

ConfigurationPtr --

PortMirror

uint8 MirroredSwitchIdx,

mirrored

Ptr

Type

*Return value* Std\_Return-

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Available via* EthIf.h

<span id="page-100-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91122]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Idx

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x58

*(out)*

*(inout)* None

E\_OK: the port mirror configuration for the indexed Ethernet

Ethernet switch port was not written. (i.e. indexed ethernet switch

E\_NOT\_OK: the port mirror configuration for the indexed

ETHSWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_ SUPPORTED: port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware

switch port was written.

*Description* Store the given port mirror configuration in a shadow buffer in the Ethernet switch

[SWS\_EthIf\_00446]⌈ The function EthIf\_WritePortMirrorConfiguration shall forward the call to function EthSwt\_WritePortMirrorConfiguration of the corresponding

Std\_ReturnType EthIf\_ReadPortMirrorConfiguration (

EthSwt\_PortMirrorCfgType\* PortMirrorConfigurationPtr

Index of the Ethernet switch within the context of the Ethernet Switch Driver, where the Ethernet switch ports are located, that

Pointer to the memory where the port configuration shall be

E\_OK: the port mirror configuration for the indexed Ethernet

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not red successfully. (i.e. indexed

is not available)

driver for the given MirroredSwitchIdx.

uint8 MirroredSwitchIdx,

102 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

switch port was red successfully.

Ethernet switch is not available)

have to be mirrored

stored.

*Description* Obtain the port mirror configuration of the given Ethernet switch.

*Parameters* 

*(out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_91123]**⌈

*[hex]* 0x59

)

*Reentrancy* Non Reentrant

*(in)* MirroredSwitchIdx

*Return value* Std\_ReturnType

*Sync/Async* Asynchronous Asynchronous

PortMirror ConfigurationPtr

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

⌋()

*Return value* Std\_ReturnType

<span id="page-101-0"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.64 EthIf\_ReadPortMirrorConfiguration**

*Service Name* EthIf\_ReadPortMirrorConfiguration

103 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

[SWS\_EthIf\_00450]⌈ The function EthIf\_DeletePortMirrorConfiguration shall forward the call to function EthSwt\_DeletePortMirrorConfiguration of the corresponding

[SWS\_EthIf\_00448]⌈ The function EthIf\_ReadPortMirrorConfiguration shall forward the call to function EthSwt\_ReadPortMirrorConfiguration of the corresponding

Std\_ReturnType EthIf\_DeletePortMirrorConfiguration (

*Reentrancy* Reentrant Reentrant for different MirroredSwitchIdx. Non reentrant for the same

Index of the switch within the context of the Ethernet Switch

E\_OK: Port mirror configuration was deleted successfully E\_NOT\_OK: Port mirror configuration was not deleted successfully. (e.g. the port mirroring is enabled)

Delete the stored port mirror configuration of the given MirroredSwitchIdx. If no port mirror configuration was found for the given MirroredSwitchIdx, the return value

*Available via* EthIf.h

**[SWS\_EthIf\_91124]**⌈

*[hex]* 0x5a

*Sync/Async* Synchronous

)

SwitchIdx.

Idx

MirroredSwitch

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

**[SWS\_EthIf\_91125]**⌈

*Return value* Std\_Return-

Type

shall be E\_OK.

<span id="page-102-1"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.66 EthIf\_GetPortMirrorState**

*(in)*

<span id="page-102-0"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.65 EthIf\_DeletePortMirrorConfiguration**

*Service Name* EthIf\_DeletePortMirrorConfiguration

uint8 MirroredSwitchIdx

Driver.

⌋()

104 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Service Name* EthIf\_GetPortMirrorState

)

uint8 SwitchIdx, uint8 PortIdx,

Std\_ReturnType EthIf\_GetPortMirrorState (

PortIdx Index of the port at the addressed switch

returned successfully.

not available)

EthSwt\_PortMirrorStateType\* PortMirrorStatePtr

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

given Ethernet switch port shall be stored.

*Description* Obtain the current status of the port mirroring for the indexed Ethernet switch port

[SWS\_EthIf\_00452]⌈ The function EthIf\_GetPortMirrorState shall forward the call to function EthSwt\_GetPortMirrorState of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_SetPortMirrorState (

EthSwt\_PortMirrorStateType PortMirrorState

uint8 MirroredSwitchIdx,

uint8 PortIdx,

Pointer to the memory where the port mirroring state (either PORT\_ MIRRORING\_ENABLED or PORT\_MIRRORING\_DISABLED)of the

E\_OK: the port mirroring state for the indexed Ethernet switch port

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch returned not successfully. (i.e. indexed ethernet switch port is

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*Available via* EthIf.h

<span id="page-103-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91126]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x5c

*(in)*

*(out)*

⌋()

*[hex]* 0x5b

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

PortMirror StatePtr

Std\_- Return-Type

**8.3.67 EthIf\_SetPortMirrorState**

*Service Name* EthIf\_SetPortMirrorState

)

*Sync/Async* Synchronous

Index of the Ethernet switch within the context of the Ethernet Switch Driver, where the port mirroring configuration is located that has to be

Contain the requested port mirroring state either PORT\_ MIRRORING\_ENABLED or PORT\_MIRRORING\_DISABLED

indexed Ethernet switch port was set successfully.

*Description* Request to set the given port mirroring state of the port mirror configuration for the

[SWS\_EthIf\_00454]⌈ The function EthIf\_SetPortMirrorState shall forward the call to function EthSwt\_SetPortMirrorState of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_SetPortTestMode (

EthTrcv\_PhyTestModeType Mode

Std\_ReturnType E\_OK: the requested port mirroring state for the

Ethernet switch was not set successfully. (i.e. indexed Ethernet switch

E\_NOT\_OK: the requested port mirroring state for the indexed

is not available, no port mirrior configuration is available)

enabled and disabled, repectively.

PortIdx Index of the port at the addressed switch

105 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

PortIdx Index of the port at the addressed switch

Mode Test mode to be activated

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Reentrancy* Non Reentrant

Mirrored SwitchIdx

PortMirror State

Std\_- Return-Type

given Ethernet switch.

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* EthIf.h

<span id="page-104-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91127]**⌈

*[hex]* 0x5d

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

**8.3.68 EthIf\_SetPortTestMode**

*Service Name* EthIf\_SetPortTestMode

)

uint8 SwitchIdx, uint8 PortIdx,

*(in)*

E\_OK: the port test mode for the indexed Ethernet switch port was

E\_NOT\_OK: the port test mode for the indexed Ethernet switch was

not set successfully. (i.e. indexed Ethernet switch port is not

106 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Ethernet switch port is not available)

Ethernet switch port was activated successfully.

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_OK: the port mirroring loop-back back mode for the indexed

E\_NOT\_OK: the port mirroring loop-back back mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* EthIf.h

<span id="page-105-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91128]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

Std\_- Return-Type

*(in)*

*[hex]* 0x5e

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_- Return-Type

**8.3.69 EthIf\_SetPortLoopbackMode**

*Service Name* EthIf\_SetPortLoopbackMode

)

uint8 SwitchIdx, uint8 PortIdx,

set successfully.

*Description* Activates a given test mode of the indexed Ethernet switch port.

[SWS\_EthIf\_00456]⌈ The function EthIf\_SetPortTestMode shall forward the call to function EthSwt\_SetPortTestMode of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_SetPortLoopbackMode (

EthTrcv\_PhyLoopbackModeType Mode

PortIdx Index of the port at the addressed switch

Mode Loop-back mode to be activated

available)

107 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Activates a given test loop-back mode of the indexed Ethernet switch port.

Std\_ReturnType EthIf\_SetPortTxMode (

PortIdx Index of the port at the addressed switch

Mode Transmission mode to be activated

activated successfully.

*Description* Activates a given transmission mode of the indexed Ethernet switch port.

[SWS\_EthIf\_00460]⌈ The function EthIf\_SetPortTxMode shall forward the call to function EthSwt\_SetPortTxMode of the corresponding Ethernet Switch Driver

not available)

EthTrcv\_PhyTxModeType Mode

uint8 SwitchIdx, uint8 PortIdx,

[SWS\_EthIf\_00458]⌈ The function EthIf\_SetPortLoopbackMode shall forward the call to function EthSwt\_SetPortLoopbackMode of the corresponding Ethernet Switch

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_OK: the port Tx mode for the indexed Ethernet switch port was

E\_NOT\_OK: the port Tx mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed Ethernet switch port is

*Available via* EthIf.h

<span id="page-106-0"></span>Driver (EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91129]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* EthIf.h

(EthIfSwitchIdx).⌋()

Std\_- Return-Type

*(in)*

*[hex]* 0x5f

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.70 EthIf\_SetPortTxMode**

*Service Name* EthIf\_SetPortTxMode

)

⌋()

108 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_RunPortCableDiagnostic (

<span id="page-107-0"></span>**8.3.71 EthIf\_GetPortCableDiagnosticsResult**

*Service Name* EthIf\_GetPortCableDiagnosticsResult

uint8 SwitchIdx, uint8 PortIdx,

stored

Std\_ReturnType EthIf\_GetPortCableDiagnosticsResult (

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_OK:the port cable diagnostic result for the indexed Ethernet switch

E\_NOT\_OK: the port cable diagnostic result for the indexed Ethernet switch port was not obtained successfully. (i.e. indexed Ethernet

EthTrcv\_CableDiagResultType\* ResultPtr

PortIdx Index of the port at the addressed switch

*(out)* ResultPtr Pointer to the location where the cable diagnostics result shall be

port was obtained successfully.

switch port is not available)

*Description* Retrieves the cable diagnostics result of the indexed Ethernet switch port respectively the referenced Ethernet Transceiver Driver.

[SWS\_EthIf\_00462]⌈ The function EthIf\_GetPortCableDiagnosticsResult shall forward the call to function EthSwt\_GetPortCableDiagnosticsResult of the corresponding

**[SWS\_EthIf\_91130]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*Available via* EthIf.h

**[SWS\_EthIf\_91131]**⌈

*Service ID* 0x61

*Syntax*

*(in)*

*[hex]* 0x60

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_- Return-Type

<span id="page-107-1"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.72 EthIf\_RunPortCableDiagnostic**

*Service Name* EthIf\_RunPortCableDiagnostic

)

uint8 SwitchIdx, uint8 PortIdx

109 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*[hex]*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* EthIf.h

**[SWS\_EthIf\_91132]**⌈

*Service ID [hex]* 0x62

*(inout)* None

*Parameters* None

*Syntax*

*Parameters* 

*Return value* Std\_ReturnType

**8.3.73 EthIf\_RunCableDiagnostic**

*Service Name* EthIf\_RunCableDiagnostic

*Sync/Async* Asynchronous Asynchronous

)

*(in)*

⌋()

*Sync/Async* Asynchronous Asynchronous

same SwitchIdx and PortIdx.

*Reentrancy* Reentrant Reentrant for different SwitchIdx and PortIdx. Non reentrant for the

PortIdx Index of the port at the addressed switch.

Driver.

accepted

been accepted

*Description* Trigger the cable diagnostics of the given Ethernet Switch port (PortIdx) by calling EthTrcv\_RunCableDiagnostic of the referenced Ethernet transceiver.

[SWS\_EthIf\_00464]⌈ If the function EthIf\_RunPortCableDiagnostic is called, EthIf shall ensure that the corresponding EthIfController is in mode ETH\_MODE\_ACTIVE

Std\_ReturnType EthIf\_RunCableDiagnostic (

*Reentrancy* Reentrant Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver.

and forward the call to function EthSwt\_RunPortCableDiagnostic of the

<span id="page-108-0"></span>corresponding Ethernet Switch Driver (EthIfSwitchIdx).⌋()

uint8 TrcvIdx

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_OK: The trigger to run the cable diagnostic has been

E\_NOT\_OK: The trigger to run the cable diagnostic has not

E\_OK: The trigger has been accepted.

*Description* Trigger the cable diagnostics for the given Ethernet transceiver.

[SWS\_EthIf\_00466]⌈ If the function EthIf\_RunCableDiagnostic is called, EthIf shall ensure that the corresponding EthIfController is in mode ETH\_MODE\_ACTIVE and forward the call to function EthTrcv\_RunCableDiagnostic of the corresponding

Std\_ReturnType EthIf\_SwitchGetCfgDataRaw (

Switch Driver

Length Length of data in bytes that shall be copied

*(out)* BufferPtr Pointer to the location where the data shall be copied

starts

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Offset Offset of the Ethernet switch memory from where the reading

E\_OK: the data read was triggered successfully

indexed Ethernet switch is not available)

E\_NOT\_OK: the data read was not triggered successfully (i.e.

E\_NOT\_OK: The trigger has not been accepted.

110 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Retrieves the data in memory of the indexed Ethernet switch in variable length

*(out)*

⌋()

*Return value* Std\_Return-

*Available via* EthIf.h

**[SWS\_EthIf\_91133]**⌈

*Service ID [hex]* 0x63

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

Type

*Syntax*

Type

**8.3.74 EthIf\_SwitchGetCfgDataRaw**

)

*Reentrancy* Non Reentrant

*Service Name* EthIf\_SwitchGetCfgDataRaw

*Sync/Async* Asynchronous Asynchronous

<span id="page-109-0"></span>Ethernet Transceiver Driver (EthIfTransceiverIdx).⌋()

uint8 SwitchIdx, uint32 Offset, uint16 Length, uint8\* BufferPtr

111 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

[SWS\_EthIf\_00468]⌈ The function EthIf\_SwitchGetCfgDataRaw shall forward the call to function EthSwt\_GetCfgDataRaw of the corresponding Ethernet Switch Driver

Std\_ReturnType EthIf\_SwitchGetCfgDataInfo (

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

DataSizePtr Pointer to the location where the total size of the configuration

E\_OK: the data was obtained successfully

Pointer to the location where the start address of the configuration

E\_NOT\_OK: the data was not obtained successfully. (i.e. indexed

Switch Driver

data shall be copied

registers shall be copied

Ethernet switch is not available)

*Description* Retrieves the total size of data and the memory start address of the indexed

[SWS\_EthIf\_00470]⌈ The function EthIf\_SwitchGetCfgDataInfo shall forward the call to function EthSwt\_GetCfgDataInfo of the corresponding Ethernet Switch Driver

<span id="page-110-0"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91134]**⌈

*Service ID [hex]* 0x64

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

⌋()

**8.3.75 EthIf\_SwitchGetCfgDataInfo**

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*Service Name* EthIf\_SwitchGetCfgDataInfo

DataAdress

Ethernet Switch.

**8.3.76 EthIf\_SwitchPortGetMaxFIFOBufferFillLevel**

*Name* EthIf\_SwitchPortGetMaxFIFOBufferFillLevel

Ptr

Type

*Return value* Std\_Return-

*Available via* EthIf.h

<span id="page-110-1"></span>(EthIfSwitchIdx).⌋()

**[SWS\_EthIf\_91135]**⌈

*Service* 

uint8 SwitchIdx, uint32\* DataSizePtr, uint32\* DataAdressPtr

Std\_ReturnType EthIf\_SwitchPortGetMaxFIFOBufferFillLevel (

uint8 SwitchPortIdx,

uint8 SwitchPortEgressFifoIdx,

uint32\* SwitchPortEgressFifoBufferLevelPtr

*Reentrancy* Reentrant Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same

Switch Driver.

Ethernet switch.

port

be stored

obtained

E\_OK: success

SwitchPortIdx Index of the Ethernet switch within the context of the Ethernet

Index of the egress FIFO of the addressed Ethernet switch

Pointer to a memory location, where the maximum amount of allocated FIFO buffer (in bytes) since the last read out shall

E\_NOT\_OK: The maximal FIFO buffer level could not be

PortIdx Index of the Ethernet switch egress port at the addressed

The function retrieves the maximum amount of allocated FIFO buffer of the indexed Ethernet switch egress port. If the Ethernet switch hardware does not support Ethernet switch port based maximal FIFO buffer level, the content of SwitchPort EgressFifoBufferLevelPtr shall be set to 0xFFFFFFFF. This API may be called by

uint8 PortIdx,

SwitchIdx and PortIdx.

SwitchPortEgress

SwitchPortEgress FifoBufferLevelPtr

e.g. a CDD.

<span id="page-111-0"></span>Ethernet Switch Driver (EthIfSwitchIdx).⌋()

**8.3.77 EthIf\_TransceiverGetMacMethod**

*Service Name* EthIf\_TransceiverGetMacMethod

uint8\* TrcvIdx,

FifoIdx

*Return value* Std\_ReturnType

)

*Sync/Async* Asynchronous

112 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Std\_ReturnType EthIf\_TransceiverGetMacMethod (

EthTrcv\_MacMethodType\* MacModePtr

[SWS\_EthIf\_00472]⌈ The function EthIf\_SwitchPortGetMaxFIFOBufferFillLevel shall forward the call to function EthSwt\_GetMaxFIFOBufferFillLevel of the corresponding

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Available via* EthIf.h

**[SWS\_EthIf\_91021]**⌈

*Syntax*

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x65

113 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver

[SWS\_EthIf\_00474]⌈ The function EthIf\_TransceiverGetMacMethod shall forward the call to function EthTrcv\_GetMacMethod of the corresponding Ethernet Transceiver

[SWS\_EthIf\_00475] ⌈ If development error detection is enabled: the function shall check that the service EthIf\_Init was previously called. If the check fails, the function

[SWS\_EthIf\_00476] ⌈ If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise

[SWS\_EthIf\_00477] ⌈ If development error detection is enabled: the function shall check the parameter MacModePtr for being valid. If the check fails, the function shall

ETHTRCV\_MAC\_TYPE\_CSMA\_CD: Carrier-sense multiple access with collicion detection. ETHTRCV\_MAC\_TYPE\_PLCA: Physical layer

E\_NOT\_OK: transceiver request has not been accepted.

Driver

collision avoidance.

E\_OK: success.

*Description* Obtains the media access mode of the transceiver.

Driver (EthIfTransceiverIdx).⌋(SRS\_Eth\_00117)

shall raise the development error ETHIF\_E\_UNINIT.⌋()

the development error ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.78 EthIf\_EthGetSpiStatus**

**[SWS\_EthIf\_91022]**{DRAFT} ⌈

*Service Name* EthIf\_EthGetSpiStatus (draft)

<span id="page-112-0"></span>raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

*Syntax* Std\_ReturnType EthIf\_EthGetSpiStatus ( uint8\* CtrlIdx,

)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)*

*[hex]* 0x66

*(inout)* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00117)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

MacMode Ptr

Std\_- Return-Type

114 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Eth\_SpiStatusType\* SpiStatusPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet controller Driver

E\_OK: success.

[SWS\_EthIf\_00505] **DRAFT** ⌈ The function EthIf\_EthGetSpiStatus shall forward the call to function Eth\_GetSpiStatus of the corresponding Ethernet Driver (CtrlIdx).⌋()

[SWS\_EthIf\_00506] **DRAFT** ⌈ If development error detection is enabled: the function shall check that the service EthIf\_Init was previously called. If the check fails, the

[SWS\_EthIf\_00507] **DRAFT** ⌈ If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

[SWS\_EthIf\_00508] **DRAFT** ⌈ If development error detection is enabled: the function shall check the parameter SpiStatusPtr for being valid. If the check fails, the function

*Description* When MACPHY controller are used, obtains the SPI interface status.

E\_NOT\_OK: Controller request has not been accepted.

)

*Parameters (out)* SpiStatusPtr Status of the SPI interface

**Tags:** atp.Status=draft

function shall raise the development error ETHIF\_E\_UNINIT.⌋()

<span id="page-113-0"></span>shall raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

raise the development error ETHIF\_E\_INV\_CTRL\_IDX.⌋()

<span id="page-113-1"></span>This is a list of functions provided for other modules.

*Service ID [hex]* 0x6a

*(inout)* None

*Return value* Std\_Return-

*Available via* EthIf.h

**8.4 Callback notifications**

*Service Name* EthIf\_RxIndication

*Syntax* void EthIf\_RxIndication (

uint8 CtrlIdx,

**8.4.1 EthIf\_RxIndication**

**[SWS\_EthIf\_00085]**⌈

Type

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

115 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

EthIf\_Init was previously called. If the check fails, the function shall raise the

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const Eth\_DataType\* DataPtr,

Ethernet Interface

*Description* Handles a received frame received by the indexed controller

FrameType Frame type of received Ethernet frame

Broadcast parameter to indicate a broadcast frame

order) of received Ethernet frame

DataPtr Pointer to payload of received Ethernet frame.

LenByte Length (bytes) of the payload in received frame.

CtrlIdx Index of the physical Ethernet controller within the context of the

Pointer to Physical source address (MAC address in network byte

uint16 LenByte

)

Is

PhysAddr Ptr

*Service ID [hex]* 0x10

*Parameters (in)*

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

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_PARAM\_POINTER.⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

116 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIf\_TxConfirmation shall pass the Result received within EthIf\_TxConfirmation to

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

[SWS\_EthIf\_00151] ⌈

[SWS\_EthIf\_00145] ⌈

**[SWS\_EthIf\_00091]**⌈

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

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

**8.4.2 EthIf\_TxConfirmation**

*Service Name* EthIf\_TxConfirmation

)

Ctrl Idx

'IsBroadcast' to the Ethernet Interface.⌋()

<span id="page-115-0"></span>measurement data and filter the message⌋()

The Ethernet Driver shall indicate broadcast message with the parameter

void EthIf\_TxConfirmation (

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

Ethernet Interface

BufIdx Index of the transmitted buffer

transmission failed.

*Description* Confirms frame transmission by the indexed controller

the configured upper layer via <UL>\_TxConfirmation.⌋()

development error ETHIF\_E\_UNINIT.⌋()

uint8 CtrlIdx,

If the VLAN is not active the Ethernet Interface shall increment the corresponding

Index of the physical Ethernet controller within the context of the

Result E\_OK: The transmission was successful, E\_NOT\_OK: The

117 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*Description* Called asynchronously when mode has been read out. Triggered by previous Eth\_

SetControllerMode call. Can directly be called within the trigger functions.

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

void EthIf\_CtrlModeIndication (

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

Ethernet Interface

CtrlMode Notified Ethernet controller mode

CtrlIdx Index of the physical Ethernet controller within the context of the

Eth\_ModeType CtrlMode

uint8 CtrlIdx,

<span id="page-116-1"></span>The function shall call EthSM\_CtrlModeIndication.⌋()

[SWS\_EthIf\_00093] ⌈

[SWS\_EthIf\_00094] ⌈

**[SWS\_EthIf\_00231]**⌈

*[hex]* 0x0e

*Sync/Async* Synchronous

*Syntax*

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

*(in)*

⌋()

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

<span id="page-116-0"></span>ETHIF\_E\_INV\_PARAM.⌋()

**8.4.3 EthIf\_CtrlModeIndication**

)

*Service Name* EthIf\_CtrlModeIndication

118 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

SwitchPortIdx Index of the port at the addressed switch.

SwitchIdx Index of the switch within the context of the Ethernet Switch

*Service Name* EthIf\_TrcvModeIndication

)

*Sync/Async* Synchronous

void EthIf\_TrcvModeIndication (

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

Interface

within the trigger function.

**8.4.5 EthIf\_SwitchPortModeIndication**

*Name* EthIf\_SwitchPortModeIndication

uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType PortMode

TrcvMode Notified Ethernet transceiver mode

void EthIf\_SwitchPortModeIndication (

Driver

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet

Called asynchronously when a mode change has been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called

Eth\_ModeType TrcvMode

uint8 TrcvIdx,

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

<span id="page-117-0"></span>⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x46

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

**[SWS\_EthIf\_91055]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*(in)*

*[hex]* 0x0f

119 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

was triggered by a Sleep.Request of the connected link partner.

This API is called by the corresponding EthTrcv, if a sleep indication was detected on the network. This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware (PHY) detect an Sleep.Indication which

*(in)* TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet

PortMode Notified Ethernet Switch port mode.

The EthIf shall determine the expected notifications based on the EthSwtPort configuration. In case the EthSwtPort references an EthTrcv the EthIf expects a notification from the EthTrcv via API EthIf\_TrcvModeIndication(). Otherwise the EthIf expects a notification from the EthSwt via API EthIf\_SwitchPortModeIndication()

*Parameters* 

*Parameters* 

*Description*

<span id="page-118-0"></span>⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

⌋(SRS\_Eth\_00156)

*[hex]* 0x68

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthIf.h

**8.4.6 EthIf\_SleepIndication**

**[SWS\_EthIf\_91006]**{DRAFT} ⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Name* EthIf\_SleepIndication (draft)

uint8 TrcvIdx

**Tags:** atp.Status=draft

void EthIf\_SleepIndication (

Interface

120 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

void EthIf\_MainFunctionRx\_<PriorityProcessing ShortName> (

The function checks for new received frames at the related Ethernet controller and reception queue by calling Eth\_Receive() with the respective FifoIdx. EthIf\_Main FunctionRx shall receive frames from all FIFOs that are not assigned for processing

[SWS\_EthIf\_00497] DRAFT ⌈

**8.5 Scheduled functions**

<span id="page-119-1"></span>**8.5.1 EthIf\_MainFunctionRx**

*Service Name* EthIf\_MainFunctionRx

)

void

polling mode.

<span id="page-119-2"></span>configuration parameter: EthIfEnableRxInterrupt.⌋()

void EthIf\_MainFunctionRx (

**[SWS\_EthIf\_00097]**⌈

*[hex]* 0x20

[SWS\_EthIf\_00099] ⌈

**[SWS\_EthIf\_91051]**⌈

void

)

*via* EthIf\_SchM.h

*Service* 

*Syntax*

*Service ID* 

*Description*

*Available* 

*[hex]* 0x42

*Available via* SchM\_EthIf.h

*Syntax*

⌋()

*Service ID* 

<span id="page-119-0"></span>SRS\_Eth\_00156)

The function shall call EthSM\_SleepIndication with the corresponding EthIfCtrl.⌋(

*Description* The function checks for new received frames and issues reception indications in

The receive frame check shall be pre compile time configurable On/Off by the

**8.5.2 EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>**

via EthIfPhysCtrlRxMainFunctionPriorityProcessing.

*Name* EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>

121 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-120-0"></span>⌋()

*Syntax*

⌋()

*Service ID* 

**8.5.3 EthIf\_MainFunctionTx**

*Service Name* EthIf\_MainFunctionTx

)

*Available via* SchM\_EthIf.h

void

void EthIf\_MainFunctionTx (

transceiver state changes.

by the configuration parameter: EthIfEnableTxInterrupt.⌋()

<span id="page-120-1"></span>configuration parameter: EthIfTrcvLinkStateChgMainReload.⌋()

void EthIf\_MainFunctionState (

*Description* The function issues transmission confirmations in polling mode. It checks also for

The transmission confirmation check shall be pre compile time configurable On/Off

The frequency of polling the transceiver state change shall be configurable by the

**[SWS\_EthIf\_00113]**⌈

*[hex]* 0x21

[SWS\_EthIf\_00100] ⌈

[SWS\_EthIf\_00101] ⌈

**[SWS\_EthIf\_91104]**⌈

*[hex]* 0x05

*(in)* None

*(inout)* None

*(out)* None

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

122 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIfSwitchOffPortTimeDelay) or the timer to keep the EthSwtPort active (requested via EthIfPortStartupActiveTime) is running. Switching-off of the

1. This shall ensure to re-trigger a wake-up on the network, if e.g. OA TC10

2. Additionally, the check shall not try to re-establish a requested mode if the

*Description* The function is polling different communication hardware (Ethernet transceiver,

The function EthIf\_MainFunctionState shall poll Ethernet communication hardware

For each Ethernet switch port where a link state ETHTRCV\_LINK\_STATE\_ACTIVE is yielded and references an Ethernet Transceiver the function shall poll the signal

ETHTRCV\_LINK\_STATE\_ACTIVE is yielded the function shall poll the signal quality

ActualSignalQuality. If the obtained signal quality is higher than the stored highest signal quality (HighestSignalQuality), then HighestSignalQuality shall be updated with

the obtained signal quality. If the obtained signal quality is lower than the lowest signal quality (LowestSignalQuality), then LowestSignalQuality shall be updated with

EthIf shall check its maintained Ethernet hardware (Ethernet switch port, Ethernet

the timer to switch off the EthSwtPort (see EthIfSwitchOffPortTimeDelay) is

 the timer to keep the EthSwtPort in ETH\_MODE\_ACTIVE (see EthIfPortStartupActiveTime) is not running and the EthSwtPort has not been

transceiver), if the Ethernet hardware has reached the requested mode and

If EthIf detects that the requested mode and / or requested link state has not reached, EthIf shall re-trigger the requested mode and link state, respectively.⌋()

related information with the period of EthIfMainFunctionStatePeriod.⌋()

quality by calling EthSwt\_GetPortSignalQuality().⌋()

For each Ethernet transceiver where a link state of

requested link state under the following conditions:

requested with ETH\_MODE\_ACTIVE

compliant hardware is used (see [25]).

timer to switch off the EthSwtPort (requested via

The obtained signal quality value shall be stored as type of

EthIf\_SignalQualityResultType. The value shall always be stored as

by calling EthTrcv\_GetPhySignalQuality().⌋()

Ethernet switch ports) related information, e.g. link state, signal quality.

*Return value* None

[SWS\_EthIf\_00407]⌈

[SWS\_EthIf\_00408]⌈

[SWS\_EthIf\_00409]⌈

[SWS\_EthIf\_00410]⌈

the obtained signal quality.⌋()

[SWS\_EthIf\_00498] DRAFT ⌈

not running AND

Note:

⌋()

*Available via* EthIf\_SchM.h

123 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

Ethernet hardware in an Ethernet switched network after

triggered but not forwarded to the Ethernet switch.

with ETHTRCV\_LINK\_STATE\_ACTIVE, but current link state is ETHTRCV\_LINK\_STATE\_DOWN) lasts as long as specified in

down was detected, the EthSM shall immediatedly be indicated via

EthIfQualifiedUnexpectedLinkDownTime. ⌋(SRS\_Eth\_00156)

<span id="page-122-0"></span>shutdown of the ECU that act as communication master, a.s.o).

<span id="page-122-1"></span>This chapter lists all interfaces required from other modules.

EthSM\_TrcvLinkStateChg without considering

For EthIfTransceiver where the referenced EthTrcv is acting as a passive

communication slave (EthTrcvActAsSlavePassiveEnabled set to TRUE), EthIf shall check for unexpected link down. If an unexpected link down (link state is requested

EthIfQualifiedUnexptecedLinkDownTime, EthIf shall trigger to release the affected communication channel by calling EthSM\_SleepIndication. If an unexpected link

Note: [SWS\_EthIf\_00499] should grant that a communication channel that act as an passive communication channel will shutdown even though the communiation master

could not transmit a sleep over the network (e.g. hardware failure, unexpected

This chapter defines all interfaces required to fulfill the core functionality of the

This chapter defines all interfaces required to fulfill an optional functionality of the

[SWS\_EthIf\_00499] DRAFT ⌈

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**8.6.2 Optional Interfaces**

*API Function Header Description*

**[SWS\_EthIf\_00103]**⌈

<span id="page-122-2"></span>module.

module.

EthIfSwitchOffPortTimeDelay expires, lead to a situation that an Ethernet switch port and the connected Ethernet hardware (PHY) of the link partner are not synchronized. Thus, first the connected PHY will be switched off and after EthIfSwitchOffPortTimeDelay the Ethernet switch port. This is acceptable since the network management has already confirmed to go to sleep. For example, if using OA TC10 compliant Ethernet hardware, the ECU which is connected to the Ethernet switch trigger a Sleep.Request on the network and bring the connected Ethernet switch ports and its own Ethernet hardware to sleep mode, due to the specified OA TC10 synchronized shutdown of the Ethernet hardware. Thus, the ECU that maintain the Ethernet switch may detect a link down on the affected Ethernet switch port, which should be ignored by the EthIf, if the switch-off of the Ethernet switch port was already

Function called by EthIf to indicate the link state change of a certain

Called when mode has been read out. Either triggered by previous Eth If\_GetControllerMode or by EthIf\_SetControllerMode call. Can directly

This API is called by the EthIf and indicate that a sleep indication was detected on the network. This API is only called if the ECU is acting as a passive communication slave on the corresponding communication channel (the referenced EthTrcv of the affected EthIfTransceiver has set EthTrcvActAsSlavePassiveEnabled to TRUE). This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware detect an Sleep.Indication which was triggered by a Sleep.Request of the connected link partner.

Activates egress time stamping on a dedicated message object on a dedicated port of a Switch if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that the message type is

Extends the Ethernet frame prepared previously by EthSwt\_EthTx PrepareFrame() with the management information to achieve

Ethernet switch port group.

ControllerMode Eth.h Obtains the communication state of the indexed controller

Addr Eth.h Obtains the physical source address used by the indexed controller

Buffer Eth.h Provides access to a transmit buffer of the FIFO related to the

ControllerMode Eth.h Enables / Disables Rx/Tx communication of the indexed controller

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a function offered by the

be called within the trigger functions.

LinkStateChg EthSM.h This service is called by the Ethernet Interface to report a transceiver

**Tags:** atp.Status=draft

link state change.

Eth\_Transmit Eth.h Triggers transmission of a previously filled transmit buffer

specified priority

Eth\_ReadMii Eth.h Reads a transceiver register

Eth\_Receive Eth.h Receive a frame from the related fifo.

Confirmation Eth.h Triggers frame transmission confirmation

receiver

124 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

transmission only on specific ports.

always "time stamped" by network design.

*File*

BswM\_ EthIf.h

BswM\_EthIf\_- PortGroupLink-StateChg

Eth\_GetPhys-

Eth\_ProvideTx-

Eth\_Get-

Eth\_Set-

Eth\_Tx-

EthSM\_Ctrl-

EthSM\_Sleep-

EthSM\_Trcv-

EthSwt\_Port-EnableTime-Stamp

EthSwt\_Set-MgmtInfo

ModeIndication EthSM.h

Indication (draft) EthSM.h

Eth Swt.h

Eth Swt.h

125 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthTrcv\_Get-BaudRate

EthTrcv\_Get-DuplexMode

EthTrcv\_Get-LinkState

EthTrcv\_Get-Transceiver-Mode

EthTrcv\_Set-Transceiver-Mode

EthTrcv\_Start-AutoNegotiation

IdsM\_Set-

IdsM\_Set-SecurityEvent-WithContextData

WEth\_GetBufW-

WEth\_GetBufW-

WEth\_SetBufW-

WEthTrcv\_Get-ChanRxParams

WEthTrcv\_Set-ChanRxParams

WEthTrcv\_Set-ChanTxParams

WEthTrcv\_Set-RadioParams

⌋()

RxParams WEth.h

TxParams WEth.h

TxParams WEth.h

WEth Trcv.h

WEth Trcv.h

WEth Trcv.h

WEth Trcv.h

Eth

Eth

Eth

Eth

Eth

Eth Trcv.h

Trcv.h Obtains the baud rate of the indexed transceiver

Trcv.h Obtains the link state of the indexed transceiver

Trcv.h Obtains the state of the indexed transceiver

Trcv.h Enables / disables the indexed transceiver

SecurityEvent IdsM.h This API is the application interface to report security events to the Ids

channel belonging to one single packet.

IdsM.h This API is the application interface to report security events with

indexed transceiver

context data to the IdsM.

Channel Idle Time (CIT).

Confirmation.

frequency.

M.

Restarts the negotiation of the transmission parameters used by the

Read out values related to the receive direction for a received packet. For example, this could be RSSI or Channel belonging to one single packet.This API is valid only within the context of WEth\_Receive

Set values related to the transmit direction for a specific buffer (packet to be sent). For example, this can be the desired transmit power or the

Read values related to the receive direction of the transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average

Set values related to the receive direction of a transceiver's wireless channel.For example, this could be a channel parameter like the

Set values related to the transmit direction of a transceiver's wireless

Set values related to a transceiver's wireless radio. For example, this

channel. For example, this could be the bitrate of a channel.

could be the selection of the radio settings (channel, ...).

Read out values related to the transmit direction for a transmitted packet. For example, this could be transaction ID belonging to one single packet.This API is valid only within the context of WEth\_Tx

Trcv.h Obtains the duplex mode of the indexed transceiver

126 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

The callback function shall be configurable by the configuration parameter:

This chapter lists all interfaces with configurable target functions. The target function

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

pointer to Physical source address (MAC address in network byte

is usually a callback function. The function names are configurable.

void <User>\_RxIndication (

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr,

Interface

LenByte Length of received data.

*Description* Indicates the reception of an Ethernet frame

FrameType frame type of received Ethernet frame

Broadcast parameter to indicate a broadcast frame

header is not provided).

order) of received Ethernet frame

uint8 CtrlIdx,

uint16 LenByte

<span id="page-125-0"></span>**8.6.3 Configurable interfaces**

*Service Name* <User>\_RxIndication

)

Is

PhysAddr Ptr

*Sync/Async* Synchronous

*Reentrancy* Dont care

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

[SWS\_EthIf\_00105] ⌈

**[SWS\_EthIf\_00106]**⌈

*Available via* configurable

EthIfRxIndicationFunction.⌋()

**[SWS\_EthIf\_00104]**⌈

*Syntax*

Index of the Ethernet controller within the context of the Ethernet

127 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

ETHTRCV\_LINK\_STATE\_DOWN transceiver link is down ETHTRCV\_LINK\_STATE\_ACTIVE transceiver link is up

*Service Name* <UL>\_TxConfirmation

)

Ctrl Idx

Result --

*Sync/Async* Synchronous

*Reentrancy* Dont care

*(inout)* None

*Parameters (out)* None

*Return value* None

[SWS\_EthIf\_00107] ⌈

**[SWS\_EthIf\_00108]**⌈

*Available via* configurable

EthIfTxConfirmationFunction.⌋()

*Service Name* <User>\_TrcvLinkStateChg

TrcvLink State

)

*Sync/Async* Synchronous

*Reentrancy* Don't care

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters* None

void <UL>\_TxConfirmation (

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

uint8 CtrlIdx,

Interface

*Description* Confirms the transmission of an Ethernet frame

The callback function shall be configurable by the configuration parameter:

EthTrcv\_LinkStateType TrcvLinkState

void <User>\_TrcvLinkStateChg (

Interface

uint8 CtrlIdx,

BufIdx Index of the buffer resource

*Syntax*

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

128 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

*(out)*

⌋()

*Return value* None

[SWS\_EthIf\_00109] ⌈

[SWS\_EthIf\_00229] ⌈

[SWS\_EthIf\_00230] ⌈

Terms and definitions:

case not reentrant).

affected EthIfController.⌋()

**Reentrant:** interface is reentrant

*Available via* configurable

EthIfTrcvLinkStateChgFunction.⌋()

was ETHTRCV\_LINK\_STATE\_ACTIVE.⌋()

*Description* Indicates the change of a transceiver state

The callback function shall be configurable by the configuration parameter:

EthIfControllers not referring to an Ethernet Transceiver, i.e. no valid EthIfEthTrcvRef is configured, shall act as if the transceiver was present and the transceiver status

**Don't care:** reentrancy of interface not relevant for this module (in general it is in this

Upon change of link state <User>\_TrcvLinkStateChg shall be invoked for every

129 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**9 Sequence diagrams**

<span id="page-128-0"></span>**9.1 Initialization**

EthIf\_Initalization EthIf 1.0 fix0ec2

«module» :EcuM

<span id="page-128-1"></span>Figure 4: Initialization

Name: Package: Version: Author:

and the underlying Ethernet Controller Driver.

to ease understanding of the specification.

EthIf\_Init(const EthIf\_ConfigType\*)

**9.2 Communication Initialization**

«module» :EthIf

The sequence diagrams show the basic operations carried out during operation. They show the interaction of the Ethernet Interface with upper layer BSW module

Please note that the sequence diagrams are an extension for illustrational purposes

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

Eth\_Init(const Eth\_ConfigType\*)

«module» :Eth

uint8, uint16)

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

AUTOSAR CP R21-11

«module» :Eth

EthIf\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

Eth\_SetControllerMode

ETH\_MODE\_ACTIVE)

(CtrlIdx,

EthTrcv\_TransceiverLinkStateRequest(TrcvIdx, ETHTRCV\_LINK\_STAT\_ACTIVE)

> EthIf\_TrcvModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE): int

ETH\_MODE\_ACTIVE)

EthTrcv\_SetTransceiverMode(TrcvIdx,

130 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

«module» :EthSM

Name: Package: Version: Author:

EthIf 1.0 fix0ec2

> EthSM\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

Figure 5: Communication Initialization

EthIf\_SetControllerMode(CtrlIdx, ETH\_MODE\_ACTIVE)

EthIf\_CommunicationInitialization

«module» :EthIf

AUTOSAR CP R21-11

«module» :Eth

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

uint8, uint16)

«Module» :EthSwt

Eth\_Init(const Eth\_ConfigType\*)

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

131 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-130-0"></span>**9.3 Switch Initialization**

EthIf\_SwitchInitalization

Figure 6: Switch Initialization

EthIf\_Init(const EthIf\_ConfigType\*)

«module» :EthIf

EthSwt\_Init(const EthSwt\_ConfigType\*)

«module» :EcuM

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

AUTOSAR CP R21-11

132 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

In each call of EthIf\_MainFunctionTx the component shall call Eth\_TxConfirmation for

Note: The Ethernet Interface expects that each Ethernet Controller Driver issues

EthIf\_ TxConfirmation shall forward the confirmation to the registered call-back

confirmations for all transmitted frames using the call-back function

<span id="page-131-0"></span>**9.4 Data Transmission**

EthIf\_DataTransmission

UL «module»

UL\_TxConfirmation(CtrlIdx,

Figure 7: Frame Transmission in Polling Mode

Bufidx)

[SWS\_EthIf\_00115]

EthIf\_TxConfirmation.

[SWS\_EthIf\_00125]

all Ethernet Controller Drivers.

functions <User>\_TxConfirmation.

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

uint16, const uint8\*)

EthIf\_ProvideTxBuffer (BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*,

EthIf 1.0 fix0ec2

uint8\*\*\*, uint16\*\*)

Name: Package: Version: Author:

:EthIf

Eth\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

uint16\*\*)

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

EthIf\_MainFunctionTx()

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

uint8)

Eth\_TxConfirmation(void,

AUTOSAR CP R21-11

«module» :Eth

133 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

:EthIf

Eth\_Receive(uint8, uint8,

EthIf\_MainFunctionRx()

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

Eth\_RxStatusType\*\*)

UL «module»

UL\_TxConfirmation(CtrlIdx,

<span id="page-132-0"></span>Figure 8: Frame Transmission in Interrupt Mode

UL «module»

UL\_RxIndication(CtrlIdx, DataPtr, LenByte)

BufIdx)

**9.5 Data Reception**

EthIf 1.0 fix0ec2

EthIf\_DataReception

Name: Package: Version: Author:

EthIf\_TransmissionInterrupt

EthIf\_ProvideTxBuffer (BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*,

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

:EthIf

uint8\*\*\*, uint16\*\*) Eth\_ProvideTxBuffer(BufReq\_ReturnType,

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

uint16\*\*)

uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

AUTOSAR CP R21-11

«module» :Eth

Eth\_TxIrqHdlr\_<CtrlIdx>(void)

«module» :Eth

134 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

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

<span id="page-133-0"></span>**9.6 Link State Change**

EthIf\_LinkStateChange

alt

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

:EthIf

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

AUTOSAR CP R21-11

«module» :Eth

> «module» :EthTrcv

Eth\_RxIrqHdlr\_<CtrlIdx>(void)

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

«Module» :EthSwt

135 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-134-0"></span>**9.7 Link State Change without Port Groups**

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

AUTOSAR CP R21-11

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

136 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-135-0"></span>**9.8 Link State Change with Port Groups**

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

> > EthIf\_MainFunctionState()

EthIf\_MainFunctionRx()

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

137 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-136-0"></span>**9.9 Link State Change with Port Groups and Partial Network** 

«module» :EthIf

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

EthIf\_MainFunctionState()

EthIf\_MainFunctionRx()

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

EthIf 1.0 fix0ec2 AUTOSAR CP R21-11

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

«Module» :Eth

EthSwt\_EthTxAdaptBufferLength(uint16\*\*)

Switch-Port specific handling

138 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthSwt\_MainFunction()

TxMgmtObject.Ownership ==

Update Tx Managenment Info

[(TxMgmtObject.Ownership ==

(Management Info Available)]:

TxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

<span id="page-137-0"></span>**9.10 Switch Management support**

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

«Module» :EthSwt

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

Eth\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

EthSwt\_EthTxPrepareFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

EthSwt\_EthTxFinishedIndication(Std\_ReturnType, uint8, Eth\_BufIdxType)

EthSwt\_SetMgmtInfo(Std\_ReturnType, uint8, Eth\_BufIdxType, const EthSwt\_MgmtInfoType\*)

EthSwt\_EthTxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

EthSwt\_GetTxMgmtObject(Std\_ReturnType, uint8, Eth\_BufIdxType, EthSwt\_MgmtObjectType\*\*\*)

Figure 15: Switch Management support for transmission

opt EthSwt Tx Switch management info preparation [EthSwtSwitchManagementSupport == ON]

«Module» :EthIf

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

> > EthSwt\_EthRxFinishedIndication (Std\_ReturnType, uint8, Eth\_BufIdxType)

RxMgmtObject.Ownership ==

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

IsMgmtFrameOnly = TRUE / FALSE

[IsMgmtFrameOnly == FALSE]:

EthSwt\_EthRxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*, boolean\*\*)

opt EthSwt Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

Figure 16: Switch Management support for reception

Update Rx Managenment Info

[(RxMgmtObject.Ownership ==

(Management Info Available)]:

RxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

EthSwt\_MainFunction()

139 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIfConfigSet: EcucParamConfContainerDef

EthIfGeneral: EcucParamConfContainerDef

140 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

<span id="page-139-1"></span>**10 Configuration specification**

comprehension.

Ethernet Interface.

EthIf: EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = 1

**Figure [10.](#page-139-1)1: Ethernet Interface**

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

<span id="page-139-0"></span>Chapter 10.3 specifies published information of the module Ethernet Interface.

The following chapters summarize all configuration parameters. The detailed

+container

+container

**10.1 Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-16-3) and Chapter [8.](#page-30-1)

containers. In order to support the specification Chapter 10.1 describes

EthIfMaxTrcvsTotal: EcucIntegerParamDef min = 1

EthIfEnableRxInterrupt: EcucBooleanParamDef

EthIfVersionInfoApi: EcucBooleanParamDef

min = 1

EthIfPublicCddHeaderFile: EcucStringParamDef maxLength = 32 minLength = 1 lowerMultiplicity = 0 upperMultiplicity = \*

EthIfGetBaudRate: EcucBooleanParamDef

defaultValue = false

EthIfGetAndResetMeasurementDataApi: EcucBooleanParamDef

EthIfGlobalTimeSupport: EcucBooleanParamDef

EthIfGetTransceiverWakeupModeApi: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef

EthIfDevErrorDetect: max = 255

defaultValue = false EthIfVersionInfoApiMacro:

max = 255 EthIfMainFunctionPeriod:

defaultValue = false EthIfTrcvLinkStateChgMainReload:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EcucBooleanParamDef defaultValue = false

EthIfEnableTxInterrupt: EcucBooleanParamDef

EcucBooleanParamDef

EcucFloatParamDef

EthIfRxIndicationIterations: EcucIntegerParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure [10.](#page-139-1)2a: Ethernet Interface general configuration structure**

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

EthIfGetCounterState: EcucBooleanParamDef

EthIfWakeUpSupport: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

EthIfStartAutoNegotiation: EcucBooleanParamDef

141 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIfGeneral: EcucParamConfContainerDef

EthIfPortStartupActiveTime: EcucFloatParamDef

EcucBooleanParamDef

defaultValue = false

EthIfSwitchManagementSupport: EcucBooleanParamDef

> EcucBooleanParamDef defaultValue = false

EthIfEnableSignalQualityApi: EcucBooleanParamDef

EthIfEnableSecurityEventReporting: EcucBooleanParamDef

defaultValue = false

min = 0.001 max = 65.535 lowerMultiplicity = 0

EthIfMainFunctionStatePeriod: upperMultiplicity = 1

upperMultiplicity = 1 EthIfSetForwardingModeApi:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = false EthIfGetVlanIdSupport:

142 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIfSwitchOffPortTimeDelay: EcucFloatParamDef

EcucFloatParamDef

EthIfVerifyConfigApi: EcucBooleanParamDef

EthIfGetCtrlIdxList: EcucBooleanParamDef

EthIfEnableWEthApi: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

EthIfSignalQualityCheckPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

**Figure [10.](#page-139-1)2b: Ethernet Interface general configuration structure (continued)**

+parameter

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0

EthIfGeneral: EcucParamConfContainerDef

EthIfFrameType: EcucIntegerParamDef min = 0 max = 65535

EthIfOwner: EcucIntegerParamDef min = 0 max = 255

EthIfRxIndicationFunction: EcucFunctionNameDef

EthIfTxConfirmationFunction: EcucFunctionNameDef

EthIfTrcvLinkStateChgFunction: EcucFunctionNameDef

EthIfFrameOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

EthIfRxIndicationConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter +subContainer

EthIfTxConfirmationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter +subContainer

EthIfTrcvLinkStateChgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+parameter

+parameter

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Figure 10.3: Ethernet Interface interface configuration structure**

+subContainer

+subContainer

+subContainer

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfConfigSet: EcucParamConfContainerDef

143 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

+destination

144 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIfSwitchRef: EcucReferenceDef requiresSymbolicNameValue = true

EthIfSwitchIdx: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

EthIfSwitchPortGroupIdx: EcucIntegerParamDef

symbolicNameValue = true

EthIfPortRef: EcucReferenceDef

requiresSymbolicNameValue = true

+literal

+literal

+destination

EthIfSwitchPortGroupRefSemantics: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.5: Ethernet Interface SwitchPortGroup configuration structure**

lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 255

+reference

**Figure 10.4: Ethernet Interface Switch configuration structure**

+parameter

+reference

+parameter

+parameter

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R21-11

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from EthSwt)*

ETHIF\_SWITCH\_PORT\_GROUP\_LINK\_INFO: EcucEnumerationLiteralDef

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from EthSwt)*

ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

EthIfPhysCtrlRxMainFunctionPeriod: EcucFloatParamDef

EthIfPhysCtrlRxIngressFifoRef: EcucReferenceDef requiresSymbolicNameValue = true

EthIfPhysCtrlRxIndicationIterations: EcucIntegerParamDef

EthIfWEthCtrlRef: EcucReferenceDef

requiresSymbolicNameValue = true

WEthCtrlConfig: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

+destination

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+parameter

+reference

145 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIfPhysCtrlRxMainFunctionPriorityProcessing: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

EthIfPhysControllerIdx: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

+subContainer

+reference

+parameter

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfEthCtrlRef: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

**Figure 10.6: Ethernet Interface physical controller configuration structure**

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R21-11

EthCtrlConfigIngressFifo: EcucParamConfContainerDef

+destination

146 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

EthIfCtrlIdx: EcucIntegerParamDef

EthIfPhysControllerRef: EcucReferenceDef requiresSymbolicNameValue = true

symbolicNameValue = true

EthIfVlanId: EcucIntegerParamDef

EthIfCtrlMtu: EcucIntegerParamDef

EthIfEthTrcvRef: EcucReferenceDef

requiresSymbolicNameValue = true

EthIfSwitchRefOrPortGroupRef: EcucChoiceReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255

min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

min = 64 max = 9000

+parameter

+parameter

+reference

+reference

**Figure 10.7: Ethernet Interface controller configuration structure**

+parameter

+reference

+parameter

EthIfMaxTxBufsTotal: EcucIntegerParamDef min = 1 max = 4294967295

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R21-11

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

147 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**Figure 10.8: Ethernet Interface transceiver configuration structure**

148 of 148 Document ID 417: AUTOSAR\_SWS\_EthernetInterface

**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_EthIf\_00999]**